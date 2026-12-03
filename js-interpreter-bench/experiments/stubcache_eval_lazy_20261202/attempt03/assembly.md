# JS_CallInternal 的 Release 反汇编

栈帧字段是函数序言的固定栈保留大小，不计逐个 push 或运行时动态分配。

| 版本 | 固定栈保留 | 反汇编指令数 |
|---|---:|---:|
| ORTHO_INIT_NEST | 0x288 | 10745 |
| TYPED_EVAL_LAZY | 0x298 | 10762 |
| STUBCACHE_V8_v2 | 0x2b8 | 10870 |
| TYPED_EVAL_LAZY_v3 | 0x288 | 10762 |
| STUBCACHE_V8_v3 | 0x288 | 10837 |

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
```

## TYPED_EVAL_LAZY

```asm
   26390:	push   %rbp
   26391:	mov    %rsp,%rbp
   26394:	push   %r15
   26396:	mov    %r8,%r15
   26399:	push   %r14
   2639b:	mov    %rcx,%r14
   2639e:	push   %r13
   263a0:	mov    %rdx,%r13
   263a3:	push   %r12
   263a5:	mov    %rsi,%r12
   263a8:	push   %rbx
   263a9:	sub    $0x298,%rsp
   263b0:	mov    0x10(%rbp),%rax
   263b4:	mov    %rdi,-0x190(%rbp)
   263bb:	mov    %rsi,-0x158(%rbp)
   263c2:	mov    %rax,-0x1c0(%rbp)
   263c9:	mov    0x18(%rbp),%rax
   263cd:	mov    %rsi,-0x1d0(%rbp)
   263d4:	mov    %rax,-0x1b0(%rbp)
   263db:	mov    0x20(%rbp),%rax
   263df:	mov    %rdx,-0x1c8(%rbp)
   263e6:	mov    %rcx,-0x1e0(%rbp)
```

```asm
   2b29b:	mov    -0x160(%rbp),%rdi
   2b2a2:	mov    %r11,-0x230(%rbp)
   2b2a9:	movq   $0x0,-0x130(%rbp)
   2b2b4:	movq   $0x0,-0x128(%rbp)
   2b2bf:	call   19da0 <typed_get_extra.isra.0>
   2b2c4:	mov    -0x230(%rbp),%r11
   2b2cb:	mov    -0x240(%rbp),%r10
   2b2d2:	test   %eax,%eax
   2b2d4:	jne    30b2e <JS_CallInternal+0xa79e>
   2b2da:	mov    -0x170(%rbp),%rax
   2b2e1:	mov    -0x220(%rbp),%rdi
```

## STUBCACHE_V8_v2

```asm
   26910:	push   %rbp
   26911:	mov    %rsp,%rbp
   26914:	push   %r15
   26916:	mov    %r8,%r15
   26919:	push   %r14
   2691b:	mov    %rcx,%r14
   2691e:	push   %r13
   26920:	mov    %rdx,%r13
   26923:	push   %r12
   26925:	mov    %rsi,%r12
   26928:	push   %rbx
   26929:	sub    $0x2b8,%rsp
   26930:	mov    0x10(%rbp),%rax
   26934:	mov    %rdi,-0x1b0(%rbp)
   2693b:	mov    %rsi,-0x178(%rbp)
   26942:	mov    %rax,-0x1f8(%rbp)
   26949:	mov    0x18(%rbp),%rax
   2694d:	mov    %rsi,-0x1f0(%rbp)
   26954:	mov    %rax,-0x1d0(%rbp)
   2695b:	mov    0x20(%rbp),%rax
   2695f:	mov    %rdx,-0x1e8(%rbp)
   26966:	mov    %rcx,-0x200(%rbp)
```

```asm
   2b81b:	mov    -0x180(%rbp),%rdi
   2b822:	mov    %r11,-0x250(%rbp)
   2b829:	movq   $0x0,-0x130(%rbp)
   2b834:	movq   $0x0,-0x128(%rbp)
   2b83f:	call   19ce0 <typed_get_extra.isra.0>
   2b844:	mov    -0x250(%rbp),%r11
   2b84b:	mov    -0x260(%rbp),%r10
   2b852:	test   %eax,%eax
   2b854:	jne    31697 <JS_CallInternal+0xad87>
   2b85a:	mov    -0x190(%rbp),%rax
   2b861:	mov    -0x240(%rbp),%rdi
```

```asm
   2bd9e:	movq   $0x0,-0x140(%rbp)
   2bda9:	movq   $0x0,-0x138(%rbp)
   2bdb4:	mov    %edx,-0x250(%rbp)
   2bdba:	mov    %r9,-0x220(%rbp)
   2bdc1:	call   1a0d0 <stub_cache_probe.isra.0>
   2bdc6:	test   %eax,%eax
   2bdc8:	je     2e061 <JS_CallInternal+0x7751>
   2bdce:	mov    -0x140(%rbp),%rax
   2bdd5:	mov    -0x138(%rbp),%r11
   2bddc:	mov    %rax,-0x220(%rbp)
   2bde3:	mov    -0x220(%rbp),%rax
```

```asm
   2be7b:	movq   $0x0,-0x150(%rbp)
   2be86:	movq   $0x0,-0x148(%rbp)
   2be91:	mov    %edx,-0x250(%rbp)
   2be97:	mov    %r9,-0x240(%rbp)
   2be9e:	call   1a0d0 <stub_cache_probe.isra.0>
   2bea3:	test   %eax,%eax
   2bea5:	je     2dde3 <JS_CallInternal+0x74d3>
   2beab:	mov    -0x150(%rbp),%r10
   2beb2:	mov    -0x148(%rbp),%r11
   2beb9:	mov    -0x8(%rbx),%rax
   2bebd:	cmp    $0xfffffff6,%eax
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

## STUBCACHE_V8_v3

```asm
   26910:	push   %rbp
   26911:	mov    %rsp,%rbp
   26914:	push   %r15
   26916:	mov    %r8,%r15
   26919:	push   %r14
   2691b:	mov    %rcx,%r14
   2691e:	push   %r13
   26920:	mov    %rdx,%r13
   26923:	push   %r12
   26925:	mov    %rsi,%r12
   26928:	push   %rbx
   26929:	sub    $0x288,%rsp
   26930:	mov    0x10(%rbp),%rax
   26934:	mov    %rdi,-0x180(%rbp)
   2693b:	mov    %rsi,-0x148(%rbp)
   26942:	mov    %rax,-0x1b0(%rbp)
   26949:	mov    0x18(%rbp),%rax
   2694d:	mov    %rsi,-0x1c0(%rbp)
   26954:	mov    %rax,-0x1a0(%rbp)
   2695b:	mov    0x20(%rbp),%rax
   2695f:	mov    %rdx,-0x1b8(%rbp)
   26966:	mov    %rcx,-0x1d0(%rbp)
```

```asm
   2b819:	mov    %r10,-0x220(%rbp)
   2b820:	mov    %rdi,%r8
   2b823:	mov    -0x150(%rbp),%rdi
   2b82a:	mov    %r9,-0x210(%rbp)
   2b831:	call   19ce0 <typed_get_extra.isra.0>
   2b836:	mov    -0x210(%rbp),%r9
   2b83d:	mov    -0x220(%rbp),%r10
   2b844:	cmp    $0x4,%edx
   2b847:	mov    %rdx,%r13
   2b84a:	jne    2b7cb <JS_CallInternal+0x4ebb>
   2b850:	mov    -0x160(%rbp),%rax
```

```asm
   2c0b3:	mov    %r9,-0x200(%rbp)
   2c0ba:	mov    %r10,-0x230(%rbp)
   2c0c1:	mov    %r8,-0x220(%rbp)
   2c0c8:	mov    %rsi,-0x1f0(%rbp)
   2c0cf:	call   1a0c0 <stub_cache_probe.isra.0>
   2c0d4:	mov    -0x1f0(%rbp),%rsi
   2c0db:	mov    -0x220(%rbp),%r8
   2c0e2:	cmp    $0x4,%edx
   2c0e5:	mov    -0x230(%rbp),%r10
   2c0ec:	mov    -0x200(%rbp),%r9
   2c0f3:	mov    %rdx,%r11
```

```asm
   2c184:	mov    %r9,-0x200(%rbp)
   2c18b:	mov    %r8,-0x230(%rbp)
   2c192:	mov    %r10,-0x220(%rbp)
   2c199:	mov    %rsi,-0x210(%rbp)
   2c1a0:	call   1a0c0 <stub_cache_probe.isra.0>
   2c1a5:	mov    -0x210(%rbp),%rsi
   2c1ac:	mov    -0x220(%rbp),%r10
   2c1b3:	cmp    $0x4,%edx
   2c1b6:	mov    -0x230(%rbp),%r8
   2c1bd:	mov    -0x200(%rbp),%r9
   2c1c4:	mov    %rdx,%r11
```
