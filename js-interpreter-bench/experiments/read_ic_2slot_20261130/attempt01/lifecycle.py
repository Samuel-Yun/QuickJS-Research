"""Check record layout, prepared serialization, and secondary shape ownership."""
from common import *
from build import sources


def run(cmd, log, cwd, env=ENV):
    r = subprocess.run(cmd, cwd=cwd, env=env, capture_output=True, text=True, timeout=300)
    save(log, dict(command=cmd, cwd=str(cwd), exit_code=r.returncode, stdout=r.stdout, stderr=r.stderr))
    assert r.returncode == 0, (log, r.stderr[-2000:])
    return r


def main():
    out = HERE/'lifecycle01'
    out.mkdir(exist_ok=True)
    sizes = []
    for label in LABELS:
        work = Path(binary(label)).parent
        code = out/(label+'_layout.c')
        code.write_text('''#include <stdio.h>
#include <stddef.h>
#include <stdint.h>
typedef struct JSShape JSShape;
typedef uint32_t JSAtom;
#include "read_ic_types.h"
int main(void) {
    printf("%zu %zu %zu %zu %zu\\n", sizeof(ReadICSite),
        offsetof(ReadICSite, shape), offsetof(ReadICSite, holder_shape),
        offsetof(ReadICSite, prop_offset), offsetof(ReadICSite, atom));
    return 0;
}
''')
        executable = code.with_suffix('')
        run(['gcc', '-I', str(work), str(code), '-o', str(executable)], out/(label+'_layout_build.json'), HERE)
        result = run([str(executable)], out/(label+'_layout.json'), HERE)
        size, *offsets = [int(n) for n in result.stdout.split()]
        assert size == (24 if label == 'SPARSE' else 40) and offsets == [0, 8, 16, 20]
        sizes.append(dict(label=label, sizeof_ReadICSite=size, primary_offsets=offsets))
        objects = ['quickjs', 'dtoa', 'libregexp', 'libunicode', 'cutils']
        exe = out/(label+'_serialization')
        cmd = ['gcc', '-g', '-I', str(work), str(TESTS/'serialization.c')]
        cmd += [str(work/'.obj'/(name+'.o')) for name in objects]
        cmd += ['-lm', '-lpthread', '-ldl', '-o', str(exe)]
        run(cmd, out/(label+'_serialization_build.json'), HERE)
        result = run([str(exe)], out/(label+'_serialization.json'), HERE)
        assert result.stdout.strip() == 'PREPARED_SERIALIZATION_ROM_PASS'
        run([binary(label), '--std', str(HERE/'semantics.js')], out/(label+'_gc.json'), HERE)
    save(out/'record_sizes.json', sizes)

    work = out/'asan_ubsan'
    work.mkdir(exist_ok=True)
    for name, content in sources('READ_IC_2SLOT', 'release').items():
        p = work/name
        p.parent.mkdir(parents=True, exist_ok=True)
        if p.exists():
            assert p.read_text() == content, p
        else:
            p.write_text(content)
    if not (work/'qjs').exists():
        run(['make', '-j2', '-o', 'repl.c', 'CONFIG_ASAN=y', 'CONFIG_UBSAN=y', 'qjs'], out/'sanitizer_build.json', work)
    for script in [HERE/'semantics.js', TESTS/'property_reads.js', TESTS/'safety.js']:
        run([str(work/'qjs'), '--std', str(script)], out/(script.stem+'_sanitizer.json'), HERE,
            dict(ENV, ASAN_OPTIONS='detect_leaks=1:halt_on_error=1', UBSAN_OPTIONS='halt_on_error=1:print_stacktrace=1'))
    save(out/'gate.json', dict(status='PASS', serialization_ROM=True, GC_cycles=True, ASan_UBSan=True))
    print('LIFECYCLE_PASS', sizes, flush=True)


if __name__ == '__main__':
    main()
