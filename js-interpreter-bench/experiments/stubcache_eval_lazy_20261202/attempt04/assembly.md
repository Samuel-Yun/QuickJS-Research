# JS_CallInternal Release 反汇编

| 版本 | 固定栈保留 | 指令数 | 跳转指令数 |
|---|---:|---:|---:|
| ORTHO_INIT_NEST | 0x288 | 10745 | 1710 |
| TYPED_EVAL_LAZY_v3 | 0x288 | 10762 | 1715 |
| TYPED_EVAL_LAZY_v4 | 0x288 | 10681 | 1702 |

## ORTHO_INIT_NEST

```asm
   26190:	push   %rbp
   26191:	mov    %rsp,%rbp
   26194:	push   %r15
   26196:	mov    %r8,%r15
   26199:	push   %r14
   2619b:	mov    %rcx,%r14
   2619e:	push   %r13
   261a0:	mov    %rdx,%r13
   261a3:	push   %r12
   261a5:	mov    %rsi,%r12
   261a8:	push   %rbx
   261a9:	sub    $0x288,%rsp
   261b0:	mov    0x10(%rbp),%rax
   261b4:	mov    %rdi,-0x180(%rbp)
   261bb:	mov    %rsi,-0x148(%rbp)
   261c2:	mov    %rax,-0x1b0(%rbp)
   261c9:	mov    0x18(%rbp),%rax
   261cd:	mov    %rsi,-0x1c0(%rbp)
   261d4:	mov    %rax,-0x1a0(%rbp)
   261db:	mov    0x20(%rbp),%rax
   261df:	mov    %rdx,-0x1b8(%rbp)
   261e6:	mov    %rcx,-0x1d0(%rbp)
   261ed:	mov    %r8,-0x1a8(%rbp)
   261f4:	mov    %r9d,-0x164(%rbp)
```

## TYPED_EVAL_LAZY_v3

```asm
   26350:	push   %rbp
   26351:	mov    %rsp,%rbp
   26354:	push   %r15
   26356:	mov    %r8,%r15
   26359:	push   %r14
   2635b:	mov    %rcx,%r14
   2635e:	push   %r13
   26360:	mov    %rdx,%r13
   26363:	push   %r12
   26365:	mov    %rsi,%r12
   26368:	push   %rbx
   26369:	sub    $0x288,%rsp
   26370:	mov    0x10(%rbp),%rax
   26374:	mov    %rdi,-0x180(%rbp)
   2637b:	mov    %rsi,-0x148(%rbp)
   26382:	mov    %rax,-0x1b0(%rbp)
   26389:	mov    0x18(%rbp),%rax
   2638d:	mov    %rsi,-0x1c0(%rbp)
   26394:	mov    %rax,-0x1a0(%rbp)
   2639b:	mov    0x20(%rbp),%rax
   2639f:	mov    %rdx,-0x1b8(%rbp)
   263a6:	mov    %rcx,-0x1d0(%rbp)
   263ad:	mov    %r8,-0x1a8(%rbp)
   263b4:	mov    %r9d,-0x164(%rbp)
```

```asm
   2b1e8:	mov    %r10,-0x220(%rbp)
   2b1ef:	mov    %rdi,%r8
   2b1f2:	mov    -0x150(%rbp),%rdi
   2b1f9:	mov    %r9,-0x210(%rbp)
   2b200:	call   19da0 <typed_get_extra.isra.0>
   2b205:	mov    -0x210(%rbp),%r9
   2b20c:	mov    -0x220(%rbp),%r10
   2b213:	cmp    $0x4,%edx
   2b216:	mov    %rdx,%r12
   2b219:	jne    2b19b <JS_CallInternal+0x4e4b>
   2b21b:	mov    -0x160(%rbp),%rax
```

```asm
   2dd4f:	mov    -0x30(%rbx),%rdx
   2dd53:	push   -0x8(%rbx)
   2dd56:	mov    -0x150(%rbp),%rdi
   2dd5d:	push   -0x10(%rbx)
   2dd60:	call   19c80 <typed_put_extra.isra.0>
   2dd65:	pop    %rsi
   2dd66:	mov    -0x1f0(%rbp),%r11
   2dd6d:	test   %eax,%eax
   2dd6f:	pop    %rdi
   2dd70:	je     2d3be <JS_CallInternal+0x706e>
   2dd76:	mov    -0x30(%rbx),%rsi
```

## TYPED_EVAL_LAZY_v4

```asm
   26110:	push   %rbp
   26111:	mov    %rsp,%rbp
   26114:	push   %r15
   26116:	mov    %r8,%r15
   26119:	push   %r14
   2611b:	mov    %rcx,%r14
   2611e:	push   %r13
   26120:	mov    %rdx,%r13
   26123:	push   %r12
   26125:	mov    %rsi,%r12
   26128:	push   %rbx
   26129:	sub    $0x288,%rsp
   26130:	mov    0x10(%rbp),%rax
   26134:	mov    %rdi,-0x180(%rbp)
   2613b:	mov    %rsi,-0x148(%rbp)
   26142:	mov    %rax,-0x1b0(%rbp)
   26149:	mov    0x18(%rbp),%rax
   2614d:	mov    %rsi,-0x1c0(%rbp)
   26154:	mov    %rax,-0x1a0(%rbp)
   2615b:	mov    0x20(%rbp),%rax
   2615f:	mov    %rdx,-0x1b8(%rbp)
   26166:	mov    %rcx,-0x1d0(%rbp)
   2616d:	mov    %r8,-0x1a8(%rbp)
   26174:	mov    %r9d,-0x164(%rbp)
```

```asm
   27492:	mov    -0x150(%rbp),%rsi
   27499:	mov    %r14,%rdi
   2749c:	mov    %r10,-0x210(%rbp)
   274a3:	mov    %r11,-0x1f0(%rbp)
   274aa:	call   31fc0 <js_get_array_el_slow>
   274af:	mov    %rdx,%r13
   274b2:	cmp    $0x6,%edx
   274b5:	je     2eb49 <JS_CallInternal+0x8a39>
   274bb:	mov    -0x1f0(%rbp),%r11
   274c2:	mov    -0x210(%rbp),%r10
   274c9:	mov    %rax,%rcx
```

```asm
   27810:	mov    %r12,%rdx
   27813:	mov    -0x150(%rbp),%rsi
   2781a:	mov    %r14,%rdi
   2781d:	sub    $0x30,%rbx
   27821:	call   33810 <js_put_array_el_slow>
   27826:	mov    %eax,%r13d
   27829:	mov    0x8(%rbx),%rax
   2782d:	cmp    $0xfffffff6,%eax
   27830:	jbe    27846 <JS_CallInternal+0x1736>
   27832:	mov    (%rbx),%rcx
   27835:	mov    -0x4(%rcx),%esi
```
