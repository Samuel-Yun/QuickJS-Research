
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/tagged_poly4_20261204/attempt02/METHOD_PIC4/builds/work/release/qjs:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .plt.got:

Disassembly of section .plt.sec:

Disassembly of section .text:

0000000000026850 <JS_CallInternal>:
   26850:	push   %rbp
   26851:	mov    %rsp,%rbp
   26854:	push   %r15
   26856:	mov    %r8,%r15
   26859:	push   %r14
   2685b:	mov    %rcx,%r14
   2685e:	push   %r13
   26860:	mov    %rdx,%r13
   26863:	push   %r12
   26865:	mov    %rsi,%r12
   26868:	push   %rbx
   26869:	sub    $0x288,%rsp
   26870:	mov    0x10(%rbp),%rax
   26874:	mov    %rdi,-0x180(%rbp)
   2687b:	mov    %rsi,-0x148(%rbp)
   26882:	mov    %rax,-0x1b0(%rbp)
   26889:	mov    0x18(%rbp),%rax
   2688d:	mov    %rsi,-0x1c0(%rbp)
   26894:	mov    %rax,-0x1a0(%rbp)
   2689b:	mov    0x20(%rbp),%rax
   2689f:	mov    %rdx,-0x1b8(%rbp)
   268a6:	mov    %rcx,-0x1d0(%rbp)
   268ad:	mov    %r8,-0x1a8(%rbp)
   268b4:	mov    %r9d,-0x164(%rbp)
   268bb:	mov    %rax,-0x178(%rbp)
   268c2:	mov    %fs:0x28,%rax
   268cb:	mov    %rax,-0x38(%rbp)
   268cf:	mov    0x10(%rdi),%rax
   268d3:	mov    %rax,-0x158(%rbp)
   268da:	mov    0x1a8(%rdi),%eax
   268e0:	mov    %eax,-0x150(%rbp)
   268e6:	sub    $0x1,%eax
   268e9:	mov    %eax,0x1a8(%rdi)
   268ef:	test   %eax,%eax
   268f1:	jle    27348 <JS_CallInternal+0xaf8>
   268f7:	cmp    $0xffffffff,%r13d
   268fb:	jne    27400 <JS_CallInternal+0xbb0>
   26901:	mov    -0x148(%rbp),%rax
   26908:	movzwl 0x12(%rax),%eax
   2690c:	cmp    $0xd,%ax
   26910:	jne    27502 <JS_CallInternal+0xcb2>
   26916:	mov    -0x148(%rbp),%rax
   2691d:	mov    0x28(%rax),%rax
   26921:	mov    %rax,-0x150(%rbp)
   26928:	movzwl 0x38(%rax),%r8d
   2692d:	cmp    -0x164(%rbp),%r8d
   26934:	jg     26b27 <JS_CallInternal+0x2d7>
   2693a:	mov    0x28(%rbp),%eax
   2693d:	and    $0x2,%eax
   26940:	cmovne %r8d,%eax
   26944:	mov    -0x150(%rbp),%rdi
   2694b:	mov    -0x158(%rbp),%r15
   26952:	movzwl 0x3a(%rdi),%r10d
   26957:	movzwl 0x3e(%rdi),%esi
   2695b:	movzwl 0x40(%rdi),%edx
   2695f:	mov    %rbp,%rdi
   26962:	mov    %rsi,%rcx
   26965:	add    %r10d,%esi
   26968:	mov    %r10,%rbx
   2696b:	add    %eax,%esi
   2696d:	mov    %rdx,%r9
   26970:	movslq %esi,%rsi
   26973:	lea    (%rdx,%rsi,2),%rsi
   26977:	shl    $0x3,%rsi
   2697b:	sub    %rsi,%rdi
   2697e:	cmp    0x4d0(%r15),%rdi
   26985:	jb     27554 <JS_CallInternal+0xd04>
   2698b:	mov    -0x150(%rbp),%rdi
   26992:	add    $0x17,%rsi
   26996:	mov    %rsi,%r11
   26999:	movzbl 0x10(%rdi),%edi
   2699d:	and    $0xfffffffffffff000,%r11
   269a4:	mov    %r12,-0xf8(%rbp)
   269ab:	mov    %r13,-0xf0(%rbp)
   269b2:	mov    %edi,-0xc4(%rbp)
   269b8:	mov    -0x164(%rbp),%edi
   269be:	mov    %edi,-0xc8(%rbp)
   269c4:	mov    -0x148(%rbp),%rdi
   269cb:	mov    0x30(%rdi),%rdi
   269cf:	mov    %rdi,-0x190(%rbp)
   269d6:	mov    %rsp,%rdi
   269d9:	sub    %r11,%rdi
   269dc:	cmp    %rdi,%rsp
   269df:	je     269f6 <JS_CallInternal+0x1a6>
   269e1:	sub    $0x1000,%rsp
   269e8:	orq    $0x0,0xff8(%rsp)
   269f1:	cmp    %rdi,%rsp
   269f4:	jne    269e1 <JS_CallInternal+0x191>
   269f6:	and    $0xff0,%esi
   269fc:	sub    %rsi,%rsp
   269ff:	test   %rsi,%rsi
   26a02:	je     26a0a <JS_CallInternal+0x1ba>
   26a04:	orq    $0x0,-0x8(%rsp,%rsi,1)
   26a0a:	mov    -0x178(%rbp),%rsi
   26a11:	lea    0xf(%rsp),%rdi
   26a16:	and    $0xfffffffffffffff0,%rdi
   26a1a:	mov    %rdi,-0x1f8(%rbp)
   26a21:	mov    %rsi,-0x1c8(%rbp)
   26a28:	test   %eax,%eax
   26a2a:	jne    2d46e <JS_CallInternal+0x6c1e>
   26a30:	cltq
   26a32:	shl    $0x4,%rax
   26a36:	add    %rdi,%rax
   26a39:	mov    %rax,-0x170(%rbp)
   26a40:	mov    %rax,-0xe0(%rbp)
   26a47:	mov    -0x1c8(%rbp),%rax
   26a4e:	mov    %rax,-0xe8(%rbp)
   26a55:	test   %r10d,%r10d
   26a58:	je     26a98 <JS_CallInternal+0x248>
   26a5a:	mov    -0x170(%rbp),%rdi
   26a61:	mov    %rbx,%rsi
   26a64:	shl    $0x4,%rsi
   26a68:	mov    %rdi,%rax
   26a6b:	add    %rdi,%rsi
   26a6e:	nopl   0x0(%rax)
   26a75:	data16 cs nopw 0x0(%rax,%rax,1)
   26a80:	movq   $0x0,(%rax)
   26a87:	add    $0x10,%rax
   26a8b:	movq   $0x3,-0x8(%rax)
   26a93:	cmp    %rsi,%rax
   26a96:	jne    26a80 <JS_CallInternal+0x230>
   26a98:	shl    $0x4,%rbx
   26a9c:	shl    $0x4,%rcx
   26aa0:	add    -0x170(%rbp),%rbx
   26aa7:	lea    (%rbx,%rcx,1),%rdi
   26aab:	mov    %rdi,-0xd8(%rbp)
   26ab2:	test   %r9w,%r9w
   26ab6:	je     26ac3 <JS_CallInternal+0x273>
   26ab8:	shl    $0x3,%rdx
   26abc:	xor    %esi,%esi
   26abe:	call   11860 <memset@plt>
   26ac3:	mov    -0x158(%rbp),%rdx
   26aca:	mov    -0x150(%rbp),%rcx
   26ad1:	mov    %rbx,-0x1d8(%rbp)
   26ad8:	mov    0x4f0(%rdx),%rax
   26adf:	mov    0x18(%rcx),%r10
   26ae3:	mov    0x48(%rcx),%r14
   26ae7:	mov    -0x148(%rbp),%rcx
   26aee:	mov    %rax,-0x100(%rbp)
   26af5:	lea    -0x100(%rbp),%rax
   26afc:	mov    %rax,0x4f0(%rdx)
   26b03:	mov    %rcx,-0x1e0(%rbp)
   26b0a:	mov    %rax,-0x160(%rbp)
   26b11:	movzbl (%r10),%eax
   26b15:	lea    0xe9224(%rip),%r15        # 10fd40 <dispatch_table.87>
   26b1c:	lea    0x1(%r10),%r13
   26b20:	mov    %rax,%r12
   26b23:	jmp    *(%r15,%rax,8)
   26b27:	mov    %r8d,%eax
   26b2a:	jmp    26944 <JS_CallInternal+0xf4>
   26b2f:	endbr64
   26b33:	xchg   %ax,%ax
   26b35:	data16 cs nopw 0x0(%rax,%rax,1)
   26b40:	endbr64
   26b44:	lea    -0xb3(%r12),%eax
   26b4c:	movq   $0x0,0x8(%rbx)
   26b54:	add    $0x1,%r13
   26b58:	add    $0x10,%rbx
   26b5c:	mov    %rax,-0x10(%rbx)
   26b60:	movzbl -0x1(%r13),%eax
   26b65:	mov    %rax,%r12
   26b68:	mov    (%r15,%rax,8),%rax
   26b6c:	jmp    *%rax
   26b6e:	endbr64
   26b72:	nopl   (%rax)
   26b75:	data16 cs nopw 0x0(%rax,%rax,1)
   26b80:	endbr64
   26b84:	mov    0x4(%r13),%eax
   26b88:	movdqu -0x10(%rbx),%xmm3
   26b8d:	lea    0x9(%r13),%r10
   26b91:	mov    %r14,%rdi
   26b94:	mov    0x0(%r13),%ecx
   26b98:	mov    %r10,-0x210(%rbp)
   26b9f:	mov    %eax,-0x200(%rbp)
   26ba5:	movzbl 0x8(%r13),%eax
   26baa:	movaps %xmm3,-0x1f0(%rbp)
   26bb1:	mov    -0x1e8(%rbp),%rdx
   26bb8:	mov    %al,-0x220(%rbp)
   26bbe:	mov    -0x160(%rbp),%rax
   26bc5:	mov    %ecx,-0x230(%rbp)
   26bcb:	mov    %rdx,%r13
   26bce:	mov    %r10,0x30(%rax)
   26bd2:	mov    -0x1f0(%rbp),%rax
   26bd9:	mov    %rax,%rsi
   26bdc:	mov    %rax,-0x238(%rbp)
   26be3:	call   72b40 <JS_HasProperty>
   26be8:	mov    -0x210(%rbp),%r10
   26bef:	test   %eax,%eax
   26bf1:	js     275b0 <JS_CallInternal+0xd60>
   26bf7:	je     2d5b0 <JS_CallInternal+0x6d60>
   26bfd:	cmpb   $0x0,-0x220(%rbp)
   26c04:	jne    2d641 <JS_CallInternal+0x6df1>
   26c0a:	sub    $0x71,%r12d
   26c0e:	cmp    $0x4,%r12d
   26c12:	ja     274e5 <JS_CallInternal+0xc95>
   26c18:	lea    0xc061d(%rip),%rdx        # e723c <qjsc_repl_size+0x510>
   26c1f:	movslq (%rdx,%r12,4),%rax
   26c23:	add    %rdx,%rax
   26c26:	notrack jmp *%rax
   26c29:	endbr64
   26c2d:	endbr64
   26c31:	lea    -0xec(%r12),%r9d
   26c39:	mov    %r13,%r10
   26c3c:	movslq %r9d,%r11
   26c3f:	mov    -0x160(%rbp),%rax
   26c46:	mov    %rbx,%r13
   26c49:	xor    %ecx,%ecx
   26c4b:	shl    $0x4,%r11
   26c4f:	mov    %r10,-0x1f0(%rbp)
   26c56:	mov    $0x3,%r8d
   26c5c:	mov    %r14,%rdi
   26c5f:	sub    %r11,%r13
   26c62:	mov    %r10,0x30(%rax)
   26c66:	mov    -0x10(%r13),%rsi
   26c6a:	mov    -0x8(%r13),%rdx
   26c6e:	mov    %r11,-0x220(%rbp)
   26c75:	push   $0x0
   26c77:	push   %r13
   26c79:	push   $0x3
   26c7b:	push   $0x0
   26c7d:	mov    %r9d,-0x210(%rbp)
   26c84:	call   26850 <JS_CallInternal>
   26c89:	add    $0x20,%rsp
   26c8d:	mov    -0x1f0(%rbp),%r10
   26c94:	cmp    $0x6,%edx
   26c97:	mov    %rax,-0x130(%rbp)
   26c9e:	mov    %rdx,-0x128(%rbp)
   26ca5:	mov    %rax,-0x198(%rbp)
   26cac:	mov    %rdx,-0x188(%rbp)
   26cb3:	je     275b0 <JS_CallInternal+0xd60>
   26cb9:	cmp    $0x23,%r12d
   26cbd:	je     2737c <JS_CallInternal+0xb2c>
   26cc3:	mov    -0x210(%rbp),%r9d
   26cca:	lea    -0x10(%r13),%r12
   26cce:	add    -0x220(%rbp),%r13
   26cd5:	test   %r9d,%r9d
   26cd8:	js     26d54 <JS_CallInternal+0x504>
   26cda:	mov    %rbx,-0x210(%rbp)
   26ce1:	mov    %r14,%rbx
   26ce4:	mov    %r9d,%r14d
   26ce7:	mov    %r10,-0x1f0(%rbp)
   26cee:	jmp    26d09 <JS_CallInternal+0x4b9>
   26cf0:	nopl   0x0(%rax,%rax,1)
   26cf5:	data16 cs nopw 0x0(%rax,%rax,1)
   26d00:	add    $0x10,%r12
   26d04:	cmp    %r12,%r13
   26d07:	je     26d40 <JS_CallInternal+0x4f0>
   26d09:	mov    0x8(%r12),%rax
   26d0e:	cmp    $0xfffffff6,%eax
   26d11:	jbe    26d00 <JS_CallInternal+0x4b0>
   26d13:	mov    (%r12),%rsi
   26d17:	mov    -0x4(%rsi),%ecx
   26d1a:	lea    -0x1(%rcx),%edx
   26d1d:	mov    %edx,-0x4(%rsi)
   26d20:	test   %edx,%edx
   26d22:	jg     26d00 <JS_CallInternal+0x4b0>
   26d24:	mov    0x10(%rbx),%rdi
   26d28:	mov    %rax,%rdx
   26d2b:	add    $0x10,%r12
   26d2f:	call   1f560 <__JS_FreeValueRT>
   26d34:	cmp    %r12,%r13
   26d37:	jne    26d09 <JS_CallInternal+0x4b9>
   26d39:	nopl   0x0(%rax)
   26d40:	mov    %r14d,%r9d
   26d43:	mov    -0x1f0(%rbp),%r10
   26d4a:	mov    %rbx,%r14
   26d4d:	mov    -0x210(%rbp),%rbx
   26d54:	add    $0x1,%r9d
   26d58:	mov    -0x198(%rbp),%rcx
   26d5f:	mov    %rbx,%rax
   26d62:	lea    0x1(%r10),%r13
   26d66:	movslq %r9d,%r9
   26d69:	shl    $0x4,%r9
   26d6d:	sub    %r9,%rax
   26d70:	mov    %rcx,(%rax)
   26d73:	mov    -0x188(%rbp),%rcx
   26d7a:	lea    0x10(%rax),%rbx
   26d7e:	mov    %rcx,0x8(%rax)
   26d82:	movzbl (%r10),%eax
   26d86:	mov    %rax,%r12
   26d89:	jmp    *(%r15,%rax,8)
   26d8d:	endbr64
   26d91:	endbr64
   26d95:	mov    0x0(%r13),%eax
   26d99:	lea    0x10(%rbx),%rcx
   26d9d:	lea    0x6(%r13),%r10
   26da1:	xor    %esi,%esi
   26da3:	mov    %rcx,-0x210(%rbp)
   26daa:	mov    $0x2,%edx
   26daf:	mov    %r14,%rdi
   26db2:	mov    $0x1,%ecx
   26db7:	mov    %eax,-0x1f0(%rbp)
   26dbd:	movzwl 0x4(%r13),%eax
   26dc2:	mov    %r10,-0x220(%rbp)
   26dc9:	mov    %ax,-0x230(%rbp)
   26dd0:	call   4d5f0 <JS_NewObjectProtoClass>
   26dd5:	mov    -0x220(%rbp),%r10
   26ddc:	mov    %rdx,0x8(%rbx)
   26de0:	cmpl   $0x6,0x8(%rbx)
   26de4:	mov    %rax,(%rbx)
   26de7:	je     275a7 <JS_CallInternal+0xd57>
   26ded:	cmp    $0x78,%r12d
   26df1:	jne    2756e <JS_CallInternal+0xd1e>
   26df7:	movzwl -0x230(%rbp),%eax
   26dfe:	mov    -0x190(%rbp),%rcx
   26e05:	mov    (%rcx,%rax,8),%r12
   26e09:	addl   $0x1,-0x4(%r12)
   26e0f:	mov    (%rbx),%rsi
   26e12:	mov    -0x1f0(%rbp),%edx
   26e18:	mov    $0x22,%ecx
   26e1d:	mov    %r14,%rdi
   26e20:	mov    %r10,-0x220(%rbp)
   26e27:	call   4c060 <add_property>
   26e2c:	mov    -0x220(%rbp),%r10
   26e33:	test   %rax,%rax
   26e36:	je     30bcf <JS_CallInternal+0xa37f>
   26e3c:	mov    %r12,(%rax)
   26e3f:	mov    -0x1f0(%rbp),%esi
   26e45:	xor    %edx,%edx
   26e47:	mov    %r14,%rdi
   26e4a:	add    $0x20,%rbx
   26e4e:	add    $0x7,%r13
   26e52:	call   3d900 <__JS_AtomToValue>
   26e57:	mov    -0x210(%rbp),%rcx
   26e5e:	mov    %rax,(%rcx)
   26e61:	mov    %rdx,0x8(%rcx)
   26e65:	movzbl -0x1(%r13),%eax
   26e6a:	mov    %rax,%r12
   26e6d:	mov    (%r15,%rax,8),%rax
   26e71:	jmp    *%rax
   26e73:	endbr64
   26e77:	endbr64
   26e7b:	cmp    $0x52,%r12d
   26e7f:	sete   -0x210(%rbp)
   26e86:	je     278d9 <JS_CallInternal+0x1089>
   26e8c:	mov    0x0(%r13),%eax
   26e90:	lea    0x4(%r13),%r12
   26e94:	mov    %eax,-0x1f0(%rbp)
   26e9a:	mov    $0xfffffffe,%eax
   26e9f:	movzbl (%r12),%edx
   26ea4:	mov    $0x3,%edi
   26ea9:	movzbl -0x210(%rbp),%ecx
   26eb0:	movq   $0x0,-0x240(%rbp)
   26ebb:	sub    %ecx,%eax
   26ebd:	mov    %ecx,-0x24c(%rbp)
   26ec3:	cltq
   26ec5:	mov    %rdi,-0x258(%rbp)
   26ecc:	shl    $0x4,%rax
   26ed0:	mov    %rdi,-0x268(%rbp)
   26ed7:	movq   $0x3,-0x248(%rbp)
   26ee2:	add    %rbx,%rax
   26ee5:	mov    (%rax),%rcx
   26ee8:	mov    0x8(%rax),%rax
   26eec:	mov    %rax,-0x230(%rbp)
   26ef3:	mov    %edx,%eax
   26ef5:	and    $0x4,%eax
   26ef8:	mov    %rcx,-0x220(%rbp)
   26eff:	cmp    $0x1,%al
   26f01:	sbb    %eax,%eax
   26f03:	xor    %esi,%esi
   26f05:	and    $0xfffffffc,%eax
   26f08:	mov    %rsi,-0x260(%rbp)
   26f0f:	mov    %rsi,-0x270(%rbp)
   26f16:	add    $0x4505,%eax
   26f1b:	and    $0x3,%edx
   26f1e:	jne    2d7b9 <JS_CallInternal+0x6f69>
   26f24:	or     $0x2202,%eax
   26f29:	mov    -0x10(%rbx),%rcx
   26f2d:	lea    -0x10(%rbx),%r13
   26f31:	mov    %r14,%rdi
   26f34:	mov    %eax,-0x250(%rbp)
   26f3a:	mov    -0x10(%rbx),%rax
   26f3e:	mov    %rcx,-0x240(%rbp)
   26f45:	mov    -0x1f0(%rbp),%esi
   26f4b:	mov    %rax,-0x200(%rbp)
   26f52:	mov    -0x8(%rbx),%rcx
   26f56:	mov    0x8(%r13),%rax
   26f5a:	mov    %rcx,-0x248(%rbp)
   26f61:	mov    %rax,-0x238(%rbp)
   26f68:	call   46000 <js_get_function_name>
   26f6d:	mov    %rax,%r8
   26f70:	mov    %rdx,%r9
   26f73:	cmp    $0x6,%r9d
   26f77:	je     2ebe1 <JS_CallInternal+0x8391>
   26f7d:	sub    $0x8,%rsp
   26f81:	mov    -0x200(%rbp),%rsi
   26f88:	mov    %r14,%rdi
   26f8b:	mov    $0x3a,%ecx
   26f90:	push   $0x1
   26f92:	mov    -0x238(%rbp),%rdx
   26f99:	call   34e40 <JS_DefinePropertyValue>
   26f9e:	pop    %rsi
   26f9f:	pop    %rdi
   26fa0:	test   %eax,%eax
   26fa2:	js     2ebe1 <JS_CallInternal+0x8391>
   26fa8:	mov    -0x220(%rbp),%rcx
   26faf:	mov    -0x230(%rbp),%r8
   26fb6:	mov    %r14,%rdi
   26fb9:	mov    -0x200(%rbp),%rsi
   26fc0:	mov    -0x238(%rbp),%rdx
   26fc7:	call   21010 <js_method_set_home_object>
   26fcc:	mov    -0x250(%rbp),%eax
   26fd2:	sub    $0x8,%rsp
   26fd6:	mov    -0x1f0(%rbp),%ecx
   26fdc:	mov    -0x240(%rbp),%r8
   26fe3:	mov    -0x248(%rbp),%r9
   26fea:	mov    %r14,%rdi
   26fed:	mov    -0x220(%rbp),%rsi
   26ff4:	mov    -0x230(%rbp),%rdx
   26ffb:	push   %rax
   26ffc:	push   -0x268(%rbp)
   27002:	push   -0x270(%rbp)
   27008:	push   -0x258(%rbp)
   2700e:	push   -0x260(%rbp)
   27014:	call   33ef0 <JS_DefineProperty>
   27019:	add    $0x30,%rsp
   2701d:	mov    %eax,%ecx
   2701f:	mov    0x8(%r13),%rax
   27023:	cmp    $0xfffffff6,%eax
   27026:	jbe    2703d <JS_CallInternal+0x7ed>
   27028:	mov    0x0(%r13),%rsi
   2702c:	mov    -0x4(%rsi),%edx
   2702f:	sub    $0x1,%edx
   27032:	mov    %edx,-0x4(%rsi)
   27035:	test   %edx,%edx
   27037:	jle    2eb0d <JS_CallInternal+0x82bd>
   2703d:	cmpb   $0x0,-0x210(%rbp)
   27044:	jne    2da0b <JS_CallInternal+0x71bb>
   2704a:	mov    -0x24c(%rbp),%eax
   27050:	lea    0x1(%r12),%r10
   27055:	add    $0x1,%eax
   27058:	cltq
   2705a:	shl    $0x4,%rax
   2705e:	sub    %rax,%rbx
   27061:	test   %ecx,%ecx
   27063:	js     275b0 <JS_CallInternal+0xd60>
   27069:	movzbl 0x1(%r12),%eax
   2706f:	lea    0x2(%r12),%r13
   27074:	mov    %rax,%r12
   27077:	jmp    *(%r15,%rax,8)
   2707b:	endbr64
   2707f:	endbr64
   27083:	movzwl 0x0(%r13),%eax
   27088:	mov    -0x190(%rbp),%rcx
   2708f:	lea    0x2(%r13),%r10
   27093:	mov    (%rcx,%rax,8),%rcx
   27097:	lea    0x0(,%rax,8),%r9
   2709f:	mov    0x18(%rcx),%rax
   270a3:	mov    0x8(%rax),%rdx
   270a7:	cmp    $0x4,%edx
   270aa:	je     278ff <JS_CallInternal+0x10af>
   270b0:	cmpb   $0x0,0x12(%rcx)
   270b4:	jne    278ff <JS_CallInternal+0x10af>
   270ba:	movdqu -0x10(%rbx),%xmm0
   270bf:	mov    (%rax),%rcx
   270c2:	movups %xmm0,(%rax)
   270c5:	cmp    $0xfffffff6,%edx
   270c8:	jbe    270db <JS_CallInternal+0x88b>
   270ca:	mov    -0x4(%rcx),%eax
   270cd:	sub    $0x1,%eax
   270d0:	mov    %eax,-0x4(%rcx)
   270d3:	test   %eax,%eax
   270d5:	jle    2ebd0 <JS_CallInternal+0x8380>
   270db:	sub    $0x10,%rbx
   270df:	movzbl 0x2(%r13),%eax
   270e4:	add    $0x3,%r13
   270e8:	mov    %rax,%r12
   270eb:	mov    (%r15,%rax,8),%rax
   270ef:	jmp    *%rax
   270f1:	endbr64
   270f5:	endbr64
   270f9:	movzwl 0x0(%r13),%eax
   270fe:	mov    -0x190(%rbp),%rdx
   27105:	lea    0x2(%r13),%r10
   27109:	lea    0x0(,%rax,8),%rcx
   27111:	mov    (%rdx,%rax,8),%rax
   27115:	mov    0x18(%rax),%rax
   27119:	mov    (%rax),%rdx
   2711c:	mov    0x8(%rax),%rax
   27120:	cmp    $0x4,%eax
   27123:	je     27950 <JS_CallInternal+0x1100>
   27129:	cmp    $0xfffffff6,%eax
   2712c:	jbe    27132 <JS_CallInternal+0x8e2>
   2712e:	addl   $0x1,-0x4(%rdx)
   27132:	mov    %rdx,(%rbx)
   27135:	mov    %rax,0x8(%rbx)
   27139:	movzbl 0x2(%r13),%eax
   2713e:	add    $0x10,%rbx
   27142:	add    $0x3,%r13
   27146:	mov    %rax,%r12
   27149:	mov    (%r15,%rax,8),%rax
   2714d:	jmp    *%rax
   2714f:	endbr64
   27153:	endbr64
   27157:	sub    $0x8,%rsp
   2715b:	xor    %eax,%eax
   2715d:	cmp    $0x54,%r12d
   27161:	movzbl 0x4(%r13),%ecx
   27166:	lea    0x5(%r13),%r10
   2716a:	sete   %al
   2716d:	mov    0x0(%r13),%edx
   27171:	mov    %rbx,%rsi
   27174:	mov    %r10,-0x1f0(%rbp)
   2717b:	mov    -0x160(%rbp),%r9
   27182:	mov    %r14,%rdi
   27185:	push   %rax
   27186:	mov    -0x190(%rbp),%r8
   2718d:	call   950c0 <js_op_define_class>
   27192:	pop    %rdx
   27193:	mov    -0x1f0(%rbp),%r10
   2719a:	cmp    $0xffffffff,%eax
   2719d:	pop    %rcx
   2719e:	je     275b0 <JS_CallInternal+0xd60>
   271a4:	movzbl 0x5(%r13),%eax
   271a9:	add    $0x6,%r13
   271ad:	mov    %rax,%r12
   271b0:	mov    (%r15,%rax,8),%rax
   271b4:	jmp    *%rax
   271b6:	endbr64
   271ba:	endbr64
   271be:	movzwl 0x0(%r13),%r9d
   271c3:	mov    %rbx,%r11
   271c6:	lea    0x2(%r13),%r10
   271ca:	mov    %r14,%rdi
   271cd:	mov    -0x160(%rbp),%rcx
   271d4:	mov    %r10,-0x210(%rbp)
   271db:	mov    %r9,%rax
   271de:	mov    %r9d,-0x220(%rbp)
   271e5:	shl    $0x4,%rax
   271e9:	mov    %r10,0x30(%rcx)
   271ed:	sub    %rax,%r11
   271f0:	mov    %rax,-0x1f0(%rbp)
   271f7:	mov    -0x20(%r11),%rcx
   271fb:	mov    -0x18(%r11),%r8
   271ff:	mov    -0x10(%r11),%rsi
   27203:	mov    -0x8(%r11),%rdx
   27207:	push   $0x0
   27209:	push   %r11
   2720b:	mov    %r11,-0x230(%rbp)
   27212:	push   $0x3
   27214:	push   $0x0
   27216:	call   26850 <JS_CallInternal>
   2721b:	add    $0x20,%rsp
   2721f:	mov    -0x210(%rbp),%r10
   27226:	cmp    $0x6,%edx
   27229:	mov    %rax,-0x130(%rbp)
   27230:	mov    %rdx,-0x128(%rbp)
   27237:	mov    %rax,-0x198(%rbp)
   2723e:	mov    %rdx,-0x188(%rbp)
   27245:	je     275b0 <JS_CallInternal+0xd60>
   2724b:	cmp    $0x25,%r12d
   2724f:	je     2737c <JS_CallInternal+0xb2c>
   27255:	mov    -0x230(%rbp),%r11
   2725c:	mov    -0x1f0(%rbp),%rax
   27263:	mov    %rbx,-0x1f0(%rbp)
   2726a:	mov    %r14,%rbx
   2726d:	lea    -0x20(%r11),%r12
   27271:	lea    (%rax,%r11,1),%r14
   27275:	jmp    2728d <JS_CallInternal+0xa3d>
   27277:	nopw   0x0(%rax,%rax,1)
   27280:	add    $0x10,%r12
   27284:	cmp    %r12,%r14
   27287:	je     2d5f7 <JS_CallInternal+0x6da7>
   2728d:	mov    0x8(%r12),%rax
   27292:	cmp    $0xfffffff6,%eax
   27295:	jbe    27280 <JS_CallInternal+0xa30>
   27297:	mov    (%r12),%rcx
   2729b:	mov    -0x4(%rcx),%edx
   2729e:	sub    $0x1,%edx
   272a1:	mov    %edx,-0x4(%rcx)
   272a4:	test   %edx,%edx
   272a6:	jg     27280 <JS_CallInternal+0xa30>
   272a8:	mov    0x10(%rbx),%rdi
   272ac:	mov    %rax,%rdx
   272af:	mov    %rcx,%rsi
   272b2:	call   1f560 <__JS_FreeValueRT>
   272b7:	jmp    27280 <JS_CallInternal+0xa30>
   272b9:	endbr64
   272bd:	endbr64
   272c1:	movzwl 0x0(%r13),%r9d
   272c6:	lea    0x2(%r13),%r10
   272ca:	jmp    26c3c <JS_CallInternal+0x3ec>
   272cf:	endbr64
   272d3:	endbr64
   272d7:	movq   $0x0,-0x188(%rbp)
   272e2:	movq   $0x2,-0x198(%rbp)
   272ed:	mov    -0x160(%rbp),%rax
   272f4:	mov    %r13,0x30(%rax)
   272f8:	mov    %rbx,0x40(%rax)
   272fc:	mov    -0x160(%rbp),%rax
   27303:	mov    -0x158(%rbp),%rbx
   2730a:	mov    -0x188(%rbp),%rdx
   27311:	mov    (%rax),%rax
   27314:	mov    %rax,0x4f0(%rbx)
   2731b:	mov    -0x198(%rbp),%rax
   27322:	mov    -0x38(%rbp),%rcx
   27326:	sub    %fs:0x28,%rcx
   2732f:	jne    31c21 <JS_CallInternal+0xb3d1>
   27335:	lea    -0x28(%rbp),%rsp
   27339:	pop    %rbx
   2733a:	pop    %r12
   2733c:	pop    %r13
   2733e:	pop    %r14
   27340:	pop    %r15
   27342:	pop    %rbp
   27343:	ret
   27344:	nopl   0x0(%rax)
   27348:	call   38020 <__js_poll_interrupts>
   2734d:	test   %eax,%eax
   2734f:	je     268f7 <JS_CallInternal+0xa7>
   27355:	xor    %eax,%eax
   27357:	mov    $0x6,%edx
   2735c:	jmp    27322 <JS_CallInternal+0xad2>
   2735e:	endbr64
   27362:	mov    -0x10(%rbx),%rax
   27366:	sub    $0x10,%rbx
   2736a:	mov    %rax,-0x198(%rbp)
   27371:	mov    0x8(%rbx),%rax
   27375:	mov    %rax,-0x188(%rbp)
   2737c:	mov    -0x150(%rbp),%rax
   27383:	cmpw   $0x0,0x40(%rax)
   27388:	jne    2eb83 <JS_CallInternal+0x8333>
   2738e:	mov    -0x1f8(%rbp),%rax
   27395:	cmp    %rbx,%rax
   27398:	jae    272fc <JS_CallInternal+0xaac>
   2739e:	mov    %rax,%r12
   273a1:	jmp    273cd <JS_CallInternal+0xb7d>
   273a3:	nopl   0x0(%rax)
   273aa:	data16 cs nopw 0x0(%rax,%rax,1)
   273b5:	data16 cs nopw 0x0(%rax,%rax,1)
   273c0:	add    $0x10,%r12
   273c4:	cmp    %rbx,%r12
   273c7:	jae    272fc <JS_CallInternal+0xaac>
   273cd:	mov    0x8(%r12),%rax
   273d2:	cmp    $0xfffffff6,%eax
   273d5:	jbe    273c0 <JS_CallInternal+0xb70>
   273d7:	mov    (%r12),%rcx
   273db:	mov    -0x4(%rcx),%esi
   273de:	lea    -0x1(%rsi),%edx
   273e1:	mov    %edx,-0x4(%rcx)
   273e4:	test   %edx,%edx
   273e6:	jg     273c0 <JS_CallInternal+0xb70>
   273e8:	mov    0x10(%r14),%rdi
   273ec:	mov    %rax,%rdx
   273ef:	mov    %rcx,%rsi
   273f2:	call   1f560 <__JS_FreeValueRT>
   273f7:	jmp    273c0 <JS_CallInternal+0xb70>
   273f9:	nopl   0x0(%rax)
   27400:	testb  $0x4,0x28(%rbp)
   27404:	je     27673 <JS_CallInternal+0xe23>
   2740a:	mov    -0x148(%rbp),%rcx
   27411:	mov    0x58(%rcx),%rbx
   27415:	mov    0x68(%rcx),%rdi
   27419:	lea    0x50(%rcx),%rsi
   2741d:	mov    0x24(%rcx),%r11d
   27421:	mov    0x80(%rcx),%r10
   27428:	mov    %rsi,-0x160(%rbp)
   2742f:	mov    0x28(%rbx),%rdx
   27433:	mov    %rbx,-0x1e0(%rbp)
   2743a:	mov    0x30(%rbx),%rbx
   2743e:	mov    %rdi,-0x1f8(%rbp)
   27445:	movzwl 0x3a(%rdx),%eax
   27449:	mov    0x48(%rdx),%r14
   2744d:	mov    %rdx,-0x150(%rbp)
   27454:	mov    %rbx,-0x190(%rbp)
   2745b:	mov    0x70(%rcx),%rbx
   2745f:	mov    -0x158(%rbp),%rdx
   27466:	shl    $0x4,%rax
   2746a:	add    %rbx,%rax
   2746d:	mov    %rbx,-0x170(%rbp)
   27474:	mov    0x90(%rcx),%rbx
   2747b:	mov    %rax,-0x1d8(%rbp)
   27482:	mov    0x4f0(%rdx),%rax
   27489:	movq   $0x0,0x90(%rcx)
   27494:	mov    %rax,0x50(%rcx)
   27498:	mov    %rsi,0x4f0(%rdx)
   2749f:	test   %r11d,%r11d
   274a2:	je     27667 <JS_CallInternal+0xe17>
   274a8:	mov    -0x1f8(%rbp),%rax
   274af:	mov    %rax,-0x1c8(%rbp)
   274b6:	jmp    275b0 <JS_CallInternal+0xd60>
   274bb:	mov    -0x230(%rbp),%esi
   274c1:	xor    %edx,%edx
   274c3:	mov    %r14,%rdi
   274c6:	add    $0x10,%rbx
   274ca:	mov    %r10,-0x1f0(%rbp)
   274d1:	call   3d900 <__JS_AtomToValue>
   274d6:	mov    -0x1f0(%rbp),%r10
   274dd:	mov    %rax,-0x10(%rbx)
   274e1:	mov    %rdx,-0x8(%rbx)
   274e5:	mov    -0x200(%rbp),%eax
   274eb:	sub    $0x5,%eax
   274ee:	cltq
   274f0:	add    %rax,%r10
   274f3:	movzbl (%r10),%eax
   274f7:	lea    0x1(%r10),%r13
   274fb:	mov    %rax,%r12
   274fe:	jmp    *(%r15,%rax,8)
   27502:	mov    -0x158(%rbp),%rbx
   27509:	lea    (%rax,%rax,4),%rax
   2750d:	shl    $0x3,%rax
   27511:	add    0x458(%rbx),%rax
   27518:	mov    0x18(%rax),%rax
   2751c:	test   %rax,%rax
   2751f:	je     27673 <JS_CallInternal+0xe23>
   27525:	mov    0x28(%rbp),%ebx
   27528:	mov    -0x164(%rbp),%r9d
   2752f:	mov    %r14,%rcx
   27532:	mov    %r15,%r8
   27535:	mov    -0x180(%rbp),%rdi
   2753c:	mov    %r12,%rsi
   2753f:	mov    %r13,%rdx
   27542:	push   %rbx
   27543:	push   -0x178(%rbp)
   27549:	call   *%rax
   2754b:	pop    %r9
   2754d:	pop    %r10
   2754f:	jmp    27322 <JS_CallInternal+0xad2>
   27554:	mov    -0x180(%rbp),%rdi
   2755b:	lea    0xb5f6c(%rip),%rsi        # dd4ce <_IO_stdin_used+0x4ce>
   27562:	xor    %eax,%eax
   27564:	call   37f60 <JS_ThrowInternalError>
   27569:	jmp    27322 <JS_CallInternal+0xad2>
   2756e:	xor    %ecx,%ecx
   27570:	movzwl -0x230(%rbp),%edx
   27577:	cmp    $0x77,%r12d
   2757b:	mov    %r14,%rdi
   2757e:	mov    -0x160(%rbp),%rsi
   27585:	sete   %cl
   27588:	mov    %r10,-0x220(%rbp)
   2758f:	call   4b9f0 <get_var_ref>
   27594:	mov    -0x220(%rbp),%r10
   2759b:	test   %rax,%rax
   2759e:	mov    %rax,%r12
   275a1:	jne    26e0f <JS_CallInternal+0x5bf>
   275a7:	mov    -0x210(%rbp),%rbx
   275ae:	xchg   %ax,%ax
   275b0:	mov    -0x158(%rbp),%rax
   275b7:	mov    0x4d8(%rax),%rdi
   275be:	mov    0x4e0(%rax),%rsi
   275c5:	call   19d30 <is_backtrace_needed.isra.0>
   275ca:	test   %eax,%eax
   275cc:	jne    2e2d5 <JS_CallInternal+0x7a85>
   275d2:	mov    %r10,%r13
   275d5:	mov    -0x158(%rbp),%rax
   275dc:	cmpb   $0x0,0x4e8(%rax)
   275e3:	je     2763d <JS_CallInternal+0xded>
   275e5:	mov    -0x150(%rbp),%rax
   275ec:	movq   $0x6,-0x188(%rbp)
   275f7:	movq   $0x0,-0x198(%rbp)
   27602:	testb  $0x30,0x11(%rax)
   27606:	je     2737c <JS_CallInternal+0xb2c>
   2760c:	jmp    272ed <JS_CallInternal+0xa9d>
   27611:	mov    0x10(%r14),%rdi
   27615:	mov    %rcx,%rsi
   27618:	mov    %r12,%rdx
   2761b:	mov    %rcx,-0x1f0(%rbp)
   27622:	call   1f560 <__JS_FreeValueRT>
   27627:	mov    -0x1f0(%rbp),%rcx
   2762e:	xchg   %ax,%ax
   27630:	cmp    $0x5,%r12d
   27634:	je     2de39 <JS_CallInternal+0x75e9>
   2763a:	mov    %r15,%rbx
   2763d:	cmp    %rbx,-0x1d8(%rbp)
   27644:	jae    275e5 <JS_CallInternal+0xd95>
   27646:	mov    -0x8(%rbx),%r12
   2764a:	lea    -0x10(%rbx),%r15
   2764e:	mov    -0x10(%rbx),%rcx
   27652:	cmp    $0xfffffff6,%r12d
   27656:	jbe    27630 <JS_CallInternal+0xde0>
   27658:	mov    -0x4(%rcx),%eax
   2765b:	sub    $0x1,%eax
   2765e:	mov    %eax,-0x4(%rcx)
   27661:	test   %eax,%eax
   27663:	jg     27630 <JS_CallInternal+0xde0>
   27665:	jmp    27611 <JS_CallInternal+0xdc1>
   27667:	mov    %rdi,-0x1c8(%rbp)
   2766e:	jmp    26b11 <JS_CallInternal+0x2c1>
   27673:	mov    -0x180(%rbp),%rdi
   2767a:	lea    0xb7525(%rip),%rsi        # deba6 <_IO_stdin_used+0x1ba6>
   27681:	xor    %eax,%eax
   27683:	call   35d70 <JS_ThrowTypeError>
   27688:	jmp    27322 <JS_CallInternal+0xad2>
   2768d:	mov    -0x1f0(%rbp),%rax
   27694:	mov    -0x1e8(%rbp),%rdx
   2769b:	xor    %r8d,%r8d
   2769e:	mov    %r14,%rdi
   276a1:	mov    -0x230(%rbp),%ecx
   276a7:	mov    %r10,-0x210(%rbp)
   276ae:	mov    %rax,%rsi
   276b1:	call   507a0 <JS_DeleteProperty>
   276b6:	mov    -0x210(%rbp),%r10
   276bd:	test   %eax,%eax
   276bf:	mov    %eax,%r12d
   276c2:	js     275b0 <JS_CallInternal+0xd60>
   276c8:	mov    -0x8(%rbx),%rax
   276cc:	cmp    $0xfffffff6,%eax
   276cf:	jbe    276e6 <JS_CallInternal+0xe96>
   276d1:	mov    -0x10(%rbx),%rcx
   276d5:	mov    -0x4(%rcx),%esi
   276d8:	lea    -0x1(%rsi),%edx
   276db:	mov    %edx,-0x4(%rcx)
   276de:	test   %edx,%edx
   276e0:	jle    30a6e <JS_CallInternal+0xa21e>
   276e6:	xor    %eax,%eax
   276e8:	test   %r12d,%r12d
   276eb:	movq   $0x1,-0x8(%rbx)
   276f3:	setne  %al
   276f6:	mov    %rax,-0x10(%rbx)
   276fa:	jmp    274e5 <JS_CallInternal+0xc95>
   276ff:	mov    -0x1f0(%rbp),%rax
   27706:	mov    -0x1e8(%rbp),%rdx
   2770d:	mov    %r14,%rdi
   27710:	mov    %r10,-0x210(%rbp)
   27717:	mov    -0x230(%rbp),%ecx
   2771d:	mov    %rax,%rsi
   27720:	call   72b40 <JS_HasProperty>
   27725:	mov    -0x210(%rbp),%r10
   2772c:	test   %eax,%eax
   2772e:	jle    30b45 <JS_CallInternal+0xa2f5>
   27734:	sub    $0x8,%rsp
   27738:	mov    -0x20(%rbx),%r8
   2773c:	mov    -0x18(%rbx),%r9
   27740:	mov    %r14,%rdi
   27743:	mov    %r10,-0x210(%rbp)
   2774a:	mov    -0x1e8(%rbp),%r11
   27751:	lea    -0x20(%rbx),%r12
   27755:	mov    -0x1f0(%rbp),%r10
   2775c:	push   $0x8000
   27761:	push   %r11
   27763:	mov    -0x230(%rbp),%ecx
   27769:	mov    %r11,%rdx
   2776c:	push   %r10
   2776e:	mov    %r10,%rsi
   27771:	call   32a60 <JS_SetPropertyInternal>
   27776:	add    $0x20,%rsp
   2777a:	mov    -0x210(%rbp),%r10
   27781:	mov    %eax,%r13d
   27784:	mov    -0x8(%rbx),%rax
   27788:	cmp    $0xfffffff6,%eax
   2778b:	jbe    277a2 <JS_CallInternal+0xf52>
   2778d:	mov    -0x10(%rbx),%rcx
   27791:	mov    -0x4(%rcx),%ebx
   27794:	lea    -0x1(%rbx),%edx
   27797:	mov    %edx,-0x4(%rcx)
   2779a:	test   %edx,%edx
   2779c:	jle    30a90 <JS_CallInternal+0xa240>
   277a2:	mov    %r12,%rbx
   277a5:	test   %r13d,%r13d
   277a8:	jns    274e5 <JS_CallInternal+0xc95>
   277ae:	jmp    275b0 <JS_CallInternal+0xd60>
   277b3:	nopl   0x0(%rax,%rax,1)
   277b8:	mov    -0x1f0(%rbp),%rax
   277bf:	mov    -0x1e8(%rbp),%rdx
   277c6:	mov    %r14,%rdi
   277c9:	mov    %r10,-0x210(%rbp)
   277d0:	mov    -0x230(%rbp),%ecx
   277d6:	mov    %rax,%rsi
   277d9:	mov    %rax,%r12
   277dc:	mov    %rdx,%r13
   277df:	call   72b40 <JS_HasProperty>
   277e4:	mov    -0x210(%rbp),%r10
   277eb:	test   %eax,%eax
   277ed:	jle    30b8a <JS_CallInternal+0xa33a>
   277f3:	sub    $0x8,%rsp
   277f7:	mov    -0x230(%rbp),%ecx
   277fd:	mov    %r13,%r9
   27800:	mov    %r12,%rsi
   27803:	mov    %r10,-0x210(%rbp)
   2780a:	mov    -0x1f0(%rbp),%r8
   27811:	mov    %r13,%rdx
   27814:	mov    %r14,%rdi
   27817:	push   $0x0
   27819:	call   31d10 <JS_GetPropertyInternal>
   2781e:	pop    %r9
   27820:	pop    %r10
   27822:	cmp    $0x6,%edx
   27825:	mov    %rax,%rcx
   27828:	mov    -0x210(%rbp),%r10
   2782f:	mov    %rdx,%rax
   27832:	je     275b0 <JS_CallInternal+0xd60>
   27838:	mov    -0x8(%rbx),%rdx
   2783c:	mov    -0x10(%rbx),%rsi
   27840:	mov    %rax,-0x8(%rbx)
   27844:	mov    %rcx,-0x10(%rbx)
   27848:	cmp    $0xfffffff6,%edx
   2784b:	jbe    274e5 <JS_CallInternal+0xc95>
   27851:	mov    -0x4(%rsi),%eax
   27854:	sub    $0x1,%eax
   27857:	mov    %eax,-0x4(%rsi)
   2785a:	test   %eax,%eax
   2785c:	jg     274e5 <JS_CallInternal+0xc95>
   27862:	mov    0x10(%r14),%rdi
   27866:	mov    %r10,-0x1f0(%rbp)
   2786d:	call   1f560 <__JS_FreeValueRT>
   27872:	mov    -0x1f0(%rbp),%r10
   27879:	jmp    274e5 <JS_CallInternal+0xc95>
   2787e:	mov    -0x1f0(%rbp),%rax
   27885:	mov    -0x1e8(%rbp),%rdx
   2788c:	mov    %r14,%rdi
   2788f:	mov    %r10,-0x210(%rbp)
   27896:	mov    -0x230(%rbp),%ecx
   2789c:	mov    %rax,%rsi
   2789f:	mov    %rax,%r12
   278a2:	mov    %rdx,%r13
   278a5:	call   72b40 <JS_HasProperty>
   278aa:	mov    -0x210(%rbp),%r10
   278b1:	test   %eax,%eax
   278b3:	js     275b0 <JS_CallInternal+0xd60>
   278b9:	mov    $0x3,%eax
   278be:	mov    $0x0,%ecx
   278c3:	jne    2f047 <JS_CallInternal+0x87f7>
   278c9:	mov    %rcx,(%rbx)
   278cc:	add    $0x10,%rbx
   278d0:	mov    %rax,-0x8(%rbx)
   278d4:	jmp    274e5 <JS_CallInternal+0xc95>
   278d9:	mov    -0x20(%rbx),%rsi
   278dd:	mov    -0x18(%rbx),%rdx
   278e1:	mov    %r14,%rdi
   278e4:	call   48d30 <JS_ValueToAtom>
   278e9:	mov    %eax,-0x1f0(%rbp)
   278ef:	test   %eax,%eax
   278f1:	je     30ab2 <JS_CallInternal+0xa262>
   278f7:	mov    %r13,%r12
   278fa:	jmp    26e9a <JS_CallInternal+0x64a>
   278ff:	mov    -0x150(%rbp),%rsi
   27906:	add    0x30(%rsi),%r9
   2790a:	cmpb   $0x0,0x11(%rcx)
   2790e:	je     2f089 <JS_CallInternal+0x8839>
   27914:	cmp    $0x3a,%r12d
   27918:	je     270ba <JS_CallInternal+0x86a>
   2791e:	mov    %r10,-0x1f0(%rbp)
   27925:	mov    0x4(%r9),%esi
   27929:	mov    %r14,%rdi
   2792c:	cmp    $0x4,%edx
   2792f:	je     31993 <JS_CallInternal+0xb143>
   27935:	call   370d0 <JS_ThrowTypeErrorReadOnly.part.0>
   2793a:	mov    -0x1f0(%rbp),%r10
   27941:	jmp    275b0 <JS_CallInternal+0xd60>
   27946:	cs nopw 0x0(%rax,%rax,1)
   27950:	mov    -0x150(%rbp),%rsi
   27957:	mov    0x30(%rsi),%rax
   2795b:	add    %rcx,%rax
   2795e:	mov    0x4(%rax),%ecx
   27961:	testb  $0x8,(%rax)
   27964:	jne    318f0 <JS_CallInternal+0xb0a0>
   2796a:	mov    -0x160(%rbp),%rax
   27971:	sub    $0x8,%rsp
   27975:	sub    $0x37,%r12d
   27979:	mov    %r10,-0x1f0(%rbp)
   27980:	mov    0x180(%r14),%r8
   27987:	mov    0x188(%r14),%r9
   2798e:	mov    %r14,%rdi
   27991:	mov    %r10,0x30(%rax)
   27995:	mov    0x180(%r14),%rsi
   2799c:	mov    0x188(%r14),%rdx
   279a3:	push   %r12
   279a5:	call   31d10 <JS_GetPropertyInternal>
   279aa:	mov    -0x1f0(%rbp),%r10
   279b1:	mov    %rdx,0x8(%rbx)
   279b5:	cmpl   $0x6,0x8(%rbx)
   279b9:	mov    %rax,(%rbx)
   279bc:	pop    %rax
   279bd:	pop    %rdx
   279be:	jne    27139 <JS_CallInternal+0x8e9>
   279c4:	jmp    275b0 <JS_CallInternal+0xd60>
   279c9:	nopl   0x0(%rax)
   279d0:	endbr64
   279d4:	mov    -0x150(%rbp),%rax
   279db:	mov    %r13,%rdx
   279de:	mov    %r12d,%ecx
   279e1:	mov    %r14,%rdi
   279e4:	lea    0xb9495(%rip),%rsi        # e0e80 <_IO_stdin_used+0x3e80>
   279eb:	sub    0x18(%rax),%rdx
   279ef:	xor    %eax,%eax
   279f1:	sub    $0x1,%edx
   279f4:	call   37f60 <JS_ThrowInternalError>
   279f9:	mov    %r13,%r10
   279fc:	jmp    275b0 <JS_CallInternal+0xd60>
   27a01:	endbr64
   27a05:	mov    -0x10(%rbx),%rsi
   27a09:	mov    -0x8(%rbx),%rdx
   27a0d:	mov    %r14,%rdi
   27a10:	lea    -0x10(%rbx),%r12
   27a14:	call   262e0 <js_operator_typeof>
   27a19:	cmp    $0x1b,%eax
   27a1c:	je     27a7c <JS_CallInternal+0x122c>
   27a1e:	mov    0x8(%r12),%rdx
   27a23:	mov    (%r12),%rcx
   27a27:	cmp    $0xfffffff6,%edx
   27a2a:	jbe    27a3d <JS_CallInternal+0x11ed>
   27a2c:	mov    -0x4(%rcx),%eax
   27a2f:	sub    $0x1,%eax
   27a32:	mov    %eax,-0x4(%rcx)
   27a35:	test   %eax,%eax
   27a37:	jle    2e010 <JS_CallInternal+0x77c0>
   27a3d:	movq   $0x0,-0x10(%rbx)
   27a45:	add    $0x1,%r13
   27a49:	movq   $0x1,-0x8(%rbx)
   27a51:	movzbl -0x1(%r13),%eax
   27a56:	mov    %rax,%r12
   27a59:	mov    (%r15,%rax,8),%rax
   27a5d:	jmp    *%rax
   27a5f:	endbr64
   27a63:	mov    -0x10(%rbx),%rsi
   27a67:	mov    -0x8(%rbx),%rdx
   27a6b:	mov    %r14,%rdi
   27a6e:	lea    -0x10(%rbx),%r12
   27a72:	call   262e0 <js_operator_typeof>
   27a77:	cmp    $0x49,%eax
   27a7a:	jne    27a1e <JS_CallInternal+0x11ce>
   27a7c:	mov    0x8(%r12),%rax
   27a81:	mov    (%r12),%rdx
   27a85:	cmp    $0xfffffff6,%eax
   27a88:	jbe    27a9b <JS_CallInternal+0x124b>
   27a8a:	mov    -0x4(%rdx),%ecx
   27a8d:	sub    $0x1,%ecx
   27a90:	mov    %ecx,-0x4(%rdx)
   27a93:	test   %ecx,%ecx
   27a95:	jle    309f0 <JS_CallInternal+0xa1a0>
   27a9b:	movq   $0x1,-0x10(%rbx)
   27aa3:	add    $0x1,%r13
   27aa7:	movq   $0x1,-0x8(%rbx)
   27aaf:	movzbl -0x1(%r13),%eax
   27ab4:	mov    %rax,%r12
   27ab7:	mov    (%r15,%rax,8),%rax
   27abb:	jmp    *%rax
   27abd:	endbr64
   27ac1:	cmpl   $0x2,-0x8(%rbx)
   27ac5:	je     27a9b <JS_CallInternal+0x124b>
   27ac7:	lea    -0x10(%rbx),%r12
   27acb:	jmp    27a1e <JS_CallInternal+0x11ce>
   27ad0:	endbr64
   27ad4:	cmpl   $0x3,-0x8(%rbx)
   27ad8:	jne    27ac7 <JS_CallInternal+0x1277>
   27ada:	jmp    27a9b <JS_CallInternal+0x124b>
   27adc:	endbr64
   27ae0:	mov    -0x8(%rbx),%eax
   27ae3:	sub    $0x2,%eax
   27ae6:	cmp    $0x1,%eax
   27ae9:	ja     27ac7 <JS_CallInternal+0x1277>
   27aeb:	jmp    27a9b <JS_CallInternal+0x124b>
   27aed:	endbr64
   27af1:	movzbl 0x0(%r13),%eax
   27af6:	add    $0x1,%r13
   27afa:	mov    %rax,%r12
   27afd:	mov    (%r15,%rax,8),%rax
   27b01:	jmp    *%rax
   27b03:	endbr64
   27b07:	movq   $0x0,-0x188(%rbp)
   27b12:	movq   $0x3,-0x198(%rbp)
   27b1d:	jmp    272ed <JS_CallInternal+0xa9d>
   27b22:	endbr64
   27b26:	movq   $0x3,-0x188(%rbp)
   27b31:	movq   $0x0,-0x198(%rbp)
   27b3c:	jmp    272ed <JS_CallInternal+0xa9d>
   27b41:	endbr64
   27b45:	movq   $0x0,-0x188(%rbp)
   27b50:	movq   $0x1,-0x198(%rbp)
   27b5b:	jmp    272ed <JS_CallInternal+0xa9d>
   27b60:	endbr64
   27b64:	movq   $0x0,-0x188(%rbp)
   27b6f:	movq   $0x0,-0x198(%rbp)
   27b7a:	jmp    272ed <JS_CallInternal+0xa9d>
   27b7f:	endbr64
   27b83:	jmp    26b80 <JS_CallInternal+0x330>
   27b88:	endbr64
   27b8c:	jmp    26b80 <JS_CallInternal+0x330>
   27b91:	endbr64
   27b95:	jmp    26b80 <JS_CallInternal+0x330>
   27b9a:	endbr64
   27b9e:	mov    -0x8(%rbx),%rax
   27ba2:	cmp    $0xfffffffa,%eax
   27ba5:	jge    2dd9a <JS_CallInternal+0x754a>
   27bab:	cmp    $0xfffffff8,%eax
   27bae:	jl     2dda2 <JS_CallInternal+0x7552>
   27bb4:	movzbl 0x0(%r13),%eax
   27bb9:	add    $0x1,%r13
   27bbd:	mov    %rax,%r12
   27bc0:	mov    (%r15,%rax,8),%rax
   27bc4:	jmp    *%rax
   27bc6:	endbr64
   27bca:	cmpl   $0xffffffff,-0x8(%rbx)
   27bce:	je     27c47 <JS_CallInternal+0x13f7>
   27bd0:	mov    -0x160(%rbp),%rax
   27bd7:	mov    -0x10(%rbx),%rsi
   27bdb:	mov    %r14,%rdi
   27bde:	mov    -0x8(%rbx),%rdx
   27be2:	mov    %r13,0x30(%rax)
   27be6:	call   4dd50 <JS_ToObject>
   27beb:	mov    %r13,%r10
   27bee:	mov    %rax,-0x130(%rbp)
   27bf5:	mov    %rdx,-0x128(%rbp)
   27bfc:	mov    %rax,-0x198(%rbp)
   27c03:	mov    %rdx,-0x188(%rbp)
   27c0a:	cmp    $0x6,%edx
   27c0d:	je     275b0 <JS_CallInternal+0xd60>
   27c13:	mov    -0x8(%rbx),%rax
   27c17:	cmp    $0xfffffff6,%eax
   27c1a:	jbe    27c31 <JS_CallInternal+0x13e1>
   27c1c:	mov    -0x10(%rbx),%rcx
   27c20:	mov    -0x4(%rcx),%edx
   27c23:	sub    $0x1,%edx
   27c26:	mov    %edx,-0x4(%rcx)
   27c29:	test   %edx,%edx
   27c2b:	jle    30a5a <JS_CallInternal+0xa20a>
   27c31:	mov    -0x198(%rbp),%rax
   27c38:	mov    %rax,-0x10(%rbx)
   27c3c:	mov    -0x188(%rbp),%rax
   27c43:	mov    %rax,-0x8(%rbx)
   27c47:	movzbl 0x0(%r13),%eax
   27c4c:	add    $0x1,%r13
   27c50:	mov    %rax,%r12
   27c53:	mov    (%r15,%rax,8),%rax
   27c57:	jmp    *%rax
   27c59:	endbr64
   27c5d:	mov    -0x160(%rbp),%rax
   27c64:	lea    0x4(%r13),%r10
   27c68:	mov    0x0(%r13),%r12d
   27c6c:	mov    %r10,0x30(%rax)
   27c70:	mov    0x190(%r14),%rax
   27c77:	mov    %r12d,%edx
   27c7a:	mov    0x18(%rax),%rcx
   27c7e:	mov    0x18(%rcx),%eax
   27c81:	and    %eax,%edx
   27c83:	mov    0x38(%rcx,%rdx,4),%edx
   27c87:	test   %rdx,%rdx
   27c8a:	je     2e98e <JS_CallInternal+0x813e>
   27c90:	lea    0x3c(,%rax,4),%rsi
   27c98:	lea    -0x8(%rsi,%rdx,8),%rax
   27c9d:	add    %rcx,%rax
   27ca0:	cmp    %r12d,0x4(%rax)
   27ca4:	jne    2e980 <JS_CallInternal+0x8130>
   27caa:	xor    %eax,%eax
   27cac:	mov    %rax,(%rbx)
   27caf:	add    $0x5,%r13
   27cb3:	add    $0x10,%rbx
   27cb7:	movq   $0x1,-0x8(%rbx)
   27cbf:	movzbl -0x1(%r13),%eax
   27cc4:	mov    %rax,%r12
   27cc7:	mov    (%r15,%rax,8),%rax
   27ccb:	jmp    *%rax
   27ccd:	endbr64
   27cd1:	mov    -0x160(%rbp),%rax
   27cd8:	mov    -0x10(%rbx),%rsi
   27cdc:	mov    %r14,%rdi
   27cdf:	mov    -0x20(%rbx),%r12
   27ce3:	mov    %r13,0x30(%rax)
   27ce7:	mov    -0x18(%rbx),%rax
   27ceb:	mov    %rsi,-0x230(%rbp)
   27cf2:	mov    %rax,-0x1f0(%rbp)
   27cf9:	mov    -0x8(%rbx),%rax
   27cfd:	mov    %rax,%rdx
   27d00:	mov    %rax,-0x210(%rbp)
   27d07:	call   48d30 <JS_ValueToAtom>
   27d0c:	mov    %r13,%r10
   27d0f:	test   %eax,%eax
   27d11:	je     275b0 <JS_CallInternal+0xd60>
   27d17:	mov    -0x1f0(%rbp),%rdx
   27d1e:	mov    %eax,%ecx
   27d20:	mov    %r12,%rsi
   27d23:	mov    %r14,%rdi
   27d26:	mov    $0x8000,%r8d
   27d2c:	mov    %eax,-0x220(%rbp)
   27d32:	call   507a0 <JS_DeleteProperty>
   27d37:	mov    -0x220(%rbp),%r9d
   27d3e:	mov    %eax,%ecx
   27d40:	cmp    $0xf2,%r9d
   27d47:	jg     2e788 <JS_CallInternal+0x7f38>
   27d4d:	test   %ecx,%ecx
   27d4f:	js     30221 <JS_CallInternal+0x99d1>
   27d55:	cmpl   $0xfffffff6,-0x1f0(%rbp)
   27d5c:	jbe    27d73 <JS_CallInternal+0x1523>
   27d5e:	mov    -0x4(%r12),%eax
   27d63:	sub    $0x1,%eax
   27d66:	mov    %eax,-0x4(%r12)
   27d6b:	test   %eax,%eax
   27d6d:	jle    3032f <JS_CallInternal+0x9adf>
   27d73:	cmpl   $0xfffffff6,-0x210(%rbp)
   27d7a:	jbe    27d9a <JS_CallInternal+0x154a>
   27d7c:	mov    -0x230(%rbp),%rsi
   27d83:	mov    -0x4(%rsi),%eax
   27d86:	mov    %eax,-0x1f0(%rbp)
   27d8c:	sub    $0x1,%eax
   27d8f:	mov    %eax,-0x4(%rsi)
   27d92:	test   %eax,%eax
   27d94:	jle    2f5f0 <JS_CallInternal+0x8da0>
   27d9a:	xor    %eax,%eax
   27d9c:	test   %ecx,%ecx
   27d9e:	movq   $0x1,-0x18(%rbx)
   27da6:	setne  %al
   27da9:	sub    $0x10,%rbx
   27dad:	add    $0x1,%r13
   27db1:	mov    %rax,-0x10(%rbx)
   27db5:	movzbl -0x1(%r13),%eax
   27dba:	mov    %rax,%r12
   27dbd:	mov    (%r15,%rax,8),%rax
   27dc1:	jmp    *%rax
   27dc3:	endbr64
   27dc7:	mov    -0x8(%rbx),%rdi
   27dcb:	movzwl 0x0(%r13),%eax
   27dd0:	mov    -0x10(%rbx),%rsi
   27dd4:	cmp    $0xfffffff6,%edi
   27dd7:	jbe    27ddd <JS_CallInternal+0x158d>
   27dd9:	addl   $0x1,-0x4(%rsi)
   27ddd:	mov    -0x190(%rbp),%rcx
   27de4:	mov    (%rcx,%rax,8),%rax
   27de8:	mov    0x18(%rax),%rax
   27dec:	mov    0x8(%rax),%rdx
   27df0:	mov    (%rax),%rcx
   27df3:	mov    %rdi,0x8(%rax)
   27df7:	mov    %rsi,(%rax)
   27dfa:	cmp    $0xfffffff6,%edx
   27dfd:	jbe    27e10 <JS_CallInternal+0x15c0>
   27dff:	mov    -0x4(%rcx),%eax
   27e02:	sub    $0x1,%eax
   27e05:	mov    %eax,-0x4(%rcx)
   27e08:	test   %eax,%eax
   27e0a:	jle    2f4d6 <JS_CallInternal+0x8c86>
   27e10:	movzbl 0x2(%r13),%eax
   27e15:	add    $0x3,%r13
   27e19:	mov    %rax,%r12
   27e1c:	mov    (%r15,%rax,8),%rax
   27e20:	jmp    *%rax
   27e22:	endbr64
   27e26:	movzwl 0x0(%r13),%eax
   27e2b:	mov    -0x190(%rbp),%rcx
   27e32:	movdqu -0x10(%rbx),%xmm0
   27e37:	mov    (%rcx,%rax,8),%rax
   27e3b:	mov    0x18(%rax),%rax
   27e3f:	mov    0x8(%rax),%rdx
   27e43:	mov    (%rax),%rcx
   27e46:	movups %xmm0,(%rax)
   27e49:	cmp    $0xfffffff6,%edx
   27e4c:	jbe    27e5f <JS_CallInternal+0x160f>
   27e4e:	mov    -0x4(%rcx),%eax
   27e51:	sub    $0x1,%eax
   27e54:	mov    %eax,-0x4(%rcx)
   27e57:	test   %eax,%eax
   27e59:	jle    2f509 <JS_CallInternal+0x8cb9>
   27e5f:	movzbl 0x2(%r13),%eax
   27e64:	sub    $0x10,%rbx
   27e68:	add    $0x3,%r13
   27e6c:	mov    %rax,%r12
   27e6f:	mov    (%r15,%rax,8),%rax
   27e73:	jmp    *%rax
   27e75:	endbr64
   27e79:	movzwl 0x0(%r13),%eax
   27e7e:	mov    -0x190(%rbp),%rcx
   27e85:	mov    (%rcx,%rax,8),%rax
   27e89:	mov    0x18(%rax),%rdx
   27e8d:	mov    (%rdx),%rax
   27e90:	mov    0x8(%rdx),%rdx
   27e94:	cmp    $0xfffffff6,%edx
   27e97:	jbe    27e9d <JS_CallInternal+0x164d>
   27e99:	addl   $0x1,-0x4(%rax)
   27e9d:	mov    %rax,(%rbx)
   27ea0:	add    $0x3,%r13
   27ea4:	add    $0x10,%rbx
   27ea8:	mov    %rdx,-0x8(%rbx)
   27eac:	movzbl -0x1(%r13),%eax
   27eb1:	mov    %rax,%r12
   27eb4:	mov    (%r15,%rax,8),%rax
   27eb8:	jmp    *%rax
   27eba:	endbr64
   27ebe:	mov    -0x8(%rbx),%rsi
   27ec2:	mov    -0x10(%rbx),%rcx
   27ec6:	cmp    $0xfffffff6,%esi
   27ec9:	jbe    27ecf <JS_CallInternal+0x167f>
   27ecb:	addl   $0x1,-0x4(%rcx)
   27ecf:	mov    -0x190(%rbp),%rax
   27ed6:	mov    0x18(%rax),%rax
   27eda:	mov    0x18(%rax),%rax
   27ede:	mov    0x8(%rax),%rdx
   27ee2:	mov    (%rax),%rdi
   27ee5:	mov    %rsi,0x8(%rax)
   27ee9:	mov    %rcx,(%rax)
   27eec:	cmp    $0xfffffff6,%edx
   27eef:	jbe    27f02 <JS_CallInternal+0x16b2>
   27ef1:	mov    -0x4(%rdi),%eax
   27ef4:	sub    $0x1,%eax
   27ef7:	mov    %eax,-0x4(%rdi)
   27efa:	test   %eax,%eax
   27efc:	jle    2f51a <JS_CallInternal+0x8cca>
   27f02:	movzbl 0x0(%r13),%eax
   27f07:	add    $0x1,%r13
   27f0b:	mov    %rax,%r12
   27f0e:	mov    (%r15,%rax,8),%rax
   27f12:	jmp    *%rax
   27f14:	endbr64
   27f18:	mov    -0x8(%rbx),%rsi
   27f1c:	mov    -0x10(%rbx),%rcx
   27f20:	cmp    $0xfffffff6,%esi
   27f23:	jbe    27f29 <JS_CallInternal+0x16d9>
   27f25:	addl   $0x1,-0x4(%rcx)
   27f29:	mov    -0x190(%rbp),%rax
   27f30:	mov    0x10(%rax),%rax
   27f34:	mov    0x18(%rax),%rax
   27f38:	mov    0x8(%rax),%rdx
   27f3c:	mov    (%rax),%rdi
   27f3f:	mov    %rsi,0x8(%rax)
   27f43:	mov    %rcx,(%rax)
   27f46:	cmp    $0xfffffff6,%edx
   27f49:	jbe    27f5c <JS_CallInternal+0x170c>
   27f4b:	mov    -0x4(%rdi),%eax
   27f4e:	sub    $0x1,%eax
   27f51:	mov    %eax,-0x4(%rdi)
   27f54:	test   %eax,%eax
   27f56:	jle    2f4e7 <JS_CallInternal+0x8c97>
   27f5c:	movzbl 0x0(%r13),%eax
   27f61:	add    $0x1,%r13
   27f65:	mov    %rax,%r12
   27f68:	mov    (%r15,%rax,8),%rax
   27f6c:	jmp    *%rax
   27f6e:	endbr64
   27f72:	mov    -0x8(%rbx),%rsi
   27f76:	mov    -0x10(%rbx),%rcx
   27f7a:	cmp    $0xfffffff6,%esi
   27f7d:	jbe    27f83 <JS_CallInternal+0x1733>
   27f7f:	addl   $0x1,-0x4(%rcx)
   27f83:	mov    -0x190(%rbp),%rax
   27f8a:	mov    0x8(%rax),%rax
   27f8e:	mov    0x18(%rax),%rax
   27f92:	mov    0x8(%rax),%rdx
   27f96:	mov    (%rax),%rdi
   27f99:	mov    %rsi,0x8(%rax)
   27f9d:	mov    %rcx,(%rax)
   27fa0:	cmp    $0xfffffff6,%edx
   27fa3:	jbe    27fb6 <JS_CallInternal+0x1766>
   27fa5:	mov    -0x4(%rdi),%eax
   27fa8:	sub    $0x1,%eax
   27fab:	mov    %eax,-0x4(%rdi)
   27fae:	test   %eax,%eax
   27fb0:	jle    2f4f8 <JS_CallInternal+0x8ca8>
   27fb6:	movzbl 0x0(%r13),%eax
   27fbb:	add    $0x1,%r13
   27fbf:	mov    %rax,%r12
   27fc2:	mov    (%r15,%rax,8),%rax
   27fc6:	jmp    *%rax
   27fc8:	endbr64
   27fcc:	mov    -0x8(%rbx),%rsi
   27fd0:	mov    -0x10(%rbx),%rcx
   27fd4:	cmp    $0xfffffff6,%esi
   27fd7:	jbe    27fdd <JS_CallInternal+0x178d>
   27fd9:	addl   $0x1,-0x4(%rcx)
   27fdd:	mov    -0x190(%rbp),%rax
   27fe4:	mov    (%rax),%rax
   27fe7:	mov    0x18(%rax),%rax
   27feb:	mov    0x8(%rax),%rdx
   27fef:	mov    (%rax),%rdi
   27ff2:	mov    %rsi,0x8(%rax)
   27ff6:	mov    %rcx,(%rax)
   27ff9:	cmp    $0xfffffff6,%edx
   27ffc:	jbe    2800f <JS_CallInternal+0x17bf>
   27ffe:	mov    -0x4(%rdi),%eax
   28001:	sub    $0x1,%eax
   28004:	mov    %eax,-0x4(%rdi)
   28007:	test   %eax,%eax
   28009:	jle    2f282 <JS_CallInternal+0x8a32>
   2800f:	movzbl 0x0(%r13),%eax
   28014:	add    $0x1,%r13
   28018:	mov    %rax,%r12
   2801b:	mov    (%r15,%rax,8),%rax
   2801f:	jmp    *%rax
   28021:	endbr64
   28025:	mov    -0x190(%rbp),%rax
   2802c:	movdqu -0x10(%rbx),%xmm0
   28031:	sub    $0x10,%rbx
   28035:	mov    0x18(%rax),%rax
   28039:	mov    0x18(%rax),%rax
   2803d:	mov    0x8(%rax),%rdx
   28041:	mov    (%rax),%rcx
   28044:	movups %xmm0,(%rax)
   28047:	cmp    $0xfffffff6,%edx
   2804a:	jbe    2805d <JS_CallInternal+0x180d>
   2804c:	mov    -0x4(%rcx),%eax
   2804f:	sub    $0x1,%eax
   28052:	mov    %eax,-0x4(%rcx)
   28055:	test   %eax,%eax
   28057:	jle    2f293 <JS_CallInternal+0x8a43>
   2805d:	movzbl 0x0(%r13),%eax
   28062:	add    $0x1,%r13
   28066:	mov    %rax,%r12
   28069:	mov    (%r15,%rax,8),%rax
   2806d:	jmp    *%rax
   2806f:	endbr64
   28073:	mov    -0x190(%rbp),%rax
   2807a:	movdqu -0x10(%rbx),%xmm0
   2807f:	sub    $0x10,%rbx
   28083:	mov    0x10(%rax),%rax
   28087:	mov    0x18(%rax),%rax
   2808b:	mov    0x8(%rax),%rdx
   2808f:	mov    (%rax),%rcx
   28092:	movups %xmm0,(%rax)
   28095:	cmp    $0xfffffff6,%edx
   28098:	jbe    280ab <JS_CallInternal+0x185b>
   2809a:	mov    -0x4(%rcx),%eax
   2809d:	sub    $0x1,%eax
   280a0:	mov    %eax,-0x4(%rcx)
   280a3:	test   %eax,%eax
   280a5:	jle    2f260 <JS_CallInternal+0x8a10>
   280ab:	movzbl 0x0(%r13),%eax
   280b0:	add    $0x1,%r13
   280b4:	mov    %rax,%r12
   280b7:	mov    (%r15,%rax,8),%rax
   280bb:	jmp    *%rax
   280bd:	endbr64
   280c1:	mov    -0x190(%rbp),%rax
   280c8:	movdqu -0x10(%rbx),%xmm0
   280cd:	sub    $0x10,%rbx
   280d1:	mov    0x8(%rax),%rax
   280d5:	mov    0x18(%rax),%rax
   280d9:	mov    0x8(%rax),%rdx
   280dd:	mov    (%rax),%rcx
   280e0:	movups %xmm0,(%rax)
   280e3:	cmp    $0xfffffff6,%edx
   280e6:	jbe    280f9 <JS_CallInternal+0x18a9>
   280e8:	mov    -0x4(%rcx),%eax
   280eb:	sub    $0x1,%eax
   280ee:	mov    %eax,-0x4(%rcx)
   280f1:	test   %eax,%eax
   280f3:	jle    2f271 <JS_CallInternal+0x8a21>
   280f9:	movzbl 0x0(%r13),%eax
   280fe:	add    $0x1,%r13
   28102:	mov    %rax,%r12
   28105:	mov    (%r15,%rax,8),%rax
   28109:	jmp    *%rax
   2810b:	endbr64
   2810f:	mov    -0x190(%rbp),%rax
   28116:	movdqu -0x10(%rbx),%xmm0
   2811b:	sub    $0x10,%rbx
   2811f:	mov    (%rax),%rax
   28122:	mov    0x18(%rax),%rax
   28126:	mov    0x8(%rax),%rdx
   2812a:	mov    (%rax),%rcx
   2812d:	movups %xmm0,(%rax)
   28130:	cmp    $0xfffffff6,%edx
   28133:	jbe    28146 <JS_CallInternal+0x18f6>
   28135:	mov    -0x4(%rcx),%eax
   28138:	sub    $0x1,%eax
   2813b:	mov    %eax,-0x4(%rcx)
   2813e:	test   %eax,%eax
   28140:	jle    2f3f3 <JS_CallInternal+0x8ba3>
   28146:	movzbl 0x0(%r13),%eax
   2814b:	add    $0x1,%r13
   2814f:	mov    %rax,%r12
   28152:	mov    (%r15,%rax,8),%rax
   28156:	jmp    *%rax
   28158:	endbr64
   2815c:	mov    -0x190(%rbp),%rax
   28163:	lea    0x10(%rbx),%rcx
   28167:	mov    0x18(%rax),%rax
   2816b:	mov    0x18(%rax),%rdx
   2816f:	mov    (%rdx),%rax
   28172:	mov    0x8(%rdx),%rdx
   28176:	cmp    $0xfffffff6,%edx
   28179:	jbe    2817f <JS_CallInternal+0x192f>
   2817b:	addl   $0x1,-0x4(%rax)
   2817f:	mov    %rax,(%rbx)
   28182:	add    $0x1,%r13
   28186:	mov    %rdx,0x8(%rbx)
   2818a:	movzbl -0x1(%r13),%eax
   2818f:	mov    %rcx,%rbx
   28192:	mov    %rax,%r12
   28195:	mov    (%r15,%rax,8),%rax
   28199:	jmp    *%rax
   2819b:	endbr64
   2819f:	mov    -0x190(%rbp),%rax
   281a6:	lea    0x10(%rbx),%rcx
   281aa:	mov    0x10(%rax),%rax
   281ae:	mov    0x18(%rax),%rdx
   281b2:	mov    (%rdx),%rax
   281b5:	mov    0x8(%rdx),%rdx
   281b9:	cmp    $0xfffffff6,%edx
   281bc:	jbe    281c2 <JS_CallInternal+0x1972>
   281be:	addl   $0x1,-0x4(%rax)
   281c2:	mov    %rax,(%rbx)
   281c5:	add    $0x1,%r13
   281c9:	mov    %rdx,0x8(%rbx)
   281cd:	movzbl -0x1(%r13),%eax
   281d2:	mov    %rcx,%rbx
   281d5:	mov    %rax,%r12
   281d8:	mov    (%r15,%rax,8),%rax
   281dc:	jmp    *%rax
   281de:	endbr64
   281e2:	mov    -0x190(%rbp),%rax
   281e9:	lea    0x10(%rbx),%rcx
   281ed:	mov    0x8(%rax),%rax
   281f1:	mov    0x18(%rax),%rdx
   281f5:	mov    (%rdx),%rax
   281f8:	mov    0x8(%rdx),%rdx
   281fc:	cmp    $0xfffffff6,%edx
   281ff:	jbe    28205 <JS_CallInternal+0x19b5>
   28201:	addl   $0x1,-0x4(%rax)
   28205:	mov    %rax,(%rbx)
   28208:	add    $0x1,%r13
   2820c:	mov    %rdx,0x8(%rbx)
   28210:	movzbl -0x1(%r13),%eax
   28215:	mov    %rcx,%rbx
   28218:	mov    %rax,%r12
   2821b:	mov    (%r15,%rax,8),%rax
   2821f:	jmp    *%rax
   28221:	endbr64
   28225:	mov    -0x190(%rbp),%rax
   2822c:	lea    0x10(%rbx),%rcx
   28230:	mov    (%rax),%rax
   28233:	mov    0x18(%rax),%rdx
   28237:	mov    (%rdx),%rax
   2823a:	mov    0x8(%rdx),%rdx
   2823e:	cmp    $0xfffffff6,%edx
   28241:	jbe    28247 <JS_CallInternal+0x19f7>
   28243:	addl   $0x1,-0x4(%rax)
   28247:	mov    %rax,(%rbx)
   2824a:	add    $0x1,%r13
   2824e:	mov    %rdx,0x8(%rbx)
   28252:	movzbl -0x1(%r13),%eax
   28257:	mov    %rcx,%rbx
   2825a:	mov    %rax,%r12
   2825d:	mov    (%r15,%rax,8),%rax
   28261:	jmp    *%rax
   28263:	endbr64
   28267:	mov    -0x8(%rbx),%rcx
   2826b:	mov    -0x10(%rbx),%rdx
   2826f:	cmp    $0xfffffff6,%ecx
   28272:	jbe    28278 <JS_CallInternal+0x1a28>
   28274:	addl   $0x1,-0x4(%rdx)
   28278:	mov    -0x1c8(%rbp),%rdi
   2827f:	mov    0x38(%rdi),%rax
   28283:	mov    0x30(%rdi),%rsi
   28287:	mov    %rcx,0x38(%rdi)
   2828b:	mov    %rdx,0x30(%rdi)
   2828f:	cmp    $0xfffffff6,%eax
   28292:	jbe    282a5 <JS_CallInternal+0x1a55>
   28294:	mov    -0x4(%rsi),%ecx
   28297:	lea    -0x1(%rcx),%edx
   2829a:	mov    %edx,-0x4(%rsi)
   2829d:	test   %edx,%edx
   2829f:	jle    2f404 <JS_CallInternal+0x8bb4>
   282a5:	movzbl 0x0(%r13),%eax
   282aa:	add    $0x1,%r13
   282ae:	mov    %rax,%r12
   282b1:	mov    (%r15,%rax,8),%rax
   282b5:	jmp    *%rax
   282b7:	endbr64
   282bb:	mov    -0x8(%rbx),%rcx
   282bf:	mov    -0x10(%rbx),%rdx
   282c3:	cmp    $0xfffffff6,%ecx
   282c6:	jbe    282cc <JS_CallInternal+0x1a7c>
   282c8:	addl   $0x1,-0x4(%rdx)
   282cc:	mov    -0x1c8(%rbp),%rdi
   282d3:	mov    0x28(%rdi),%rax
   282d7:	mov    0x20(%rdi),%rsi
   282db:	mov    %rcx,0x28(%rdi)
   282df:	mov    %rdx,0x20(%rdi)
   282e3:	cmp    $0xfffffff6,%eax
   282e6:	jbe    282f9 <JS_CallInternal+0x1aa9>
   282e8:	mov    -0x4(%rsi),%ecx
   282eb:	lea    -0x1(%rcx),%edx
   282ee:	mov    %edx,-0x4(%rsi)
   282f1:	test   %edx,%edx
   282f3:	jle    2f3d1 <JS_CallInternal+0x8b81>
   282f9:	movzbl 0x0(%r13),%eax
   282fe:	add    $0x1,%r13
   28302:	mov    %rax,%r12
   28305:	mov    (%r15,%rax,8),%rax
   28309:	jmp    *%rax
   2830b:	endbr64
   2830f:	mov    -0x8(%rbx),%rcx
   28313:	mov    -0x10(%rbx),%rdx
   28317:	cmp    $0xfffffff6,%ecx
   2831a:	jbe    28320 <JS_CallInternal+0x1ad0>
   2831c:	addl   $0x1,-0x4(%rdx)
   28320:	mov    -0x1c8(%rbp),%rdi
   28327:	mov    0x18(%rdi),%rax
   2832b:	mov    0x10(%rdi),%rsi
   2832f:	mov    %rcx,0x18(%rdi)
   28333:	mov    %rdx,0x10(%rdi)
   28337:	cmp    $0xfffffff6,%eax
   2833a:	jbe    2834d <JS_CallInternal+0x1afd>
   2833c:	mov    -0x4(%rsi),%ecx
   2833f:	lea    -0x1(%rcx),%edx
   28342:	mov    %edx,-0x4(%rsi)
   28345:	test   %edx,%edx
   28347:	jle    2f3e2 <JS_CallInternal+0x8b92>
   2834d:	movzbl 0x0(%r13),%eax
   28352:	add    $0x1,%r13
   28356:	mov    %rax,%r12
   28359:	mov    (%r15,%rax,8),%rax
   2835d:	jmp    *%rax
   2835f:	endbr64
   28363:	mov    -0x8(%rbx),%rcx
   28367:	mov    -0x10(%rbx),%rdx
   2836b:	cmp    $0xfffffff6,%ecx
   2836e:	jbe    28374 <JS_CallInternal+0x1b24>
   28370:	addl   $0x1,-0x4(%rdx)
   28374:	mov    -0x1c8(%rbp),%rdi
   2837b:	mov    0x8(%rdi),%rax
   2837f:	mov    (%rdi),%rsi
   28382:	mov    %rcx,0x8(%rdi)
   28386:	mov    %rdx,(%rdi)
   28389:	cmp    $0xfffffff6,%eax
   2838c:	jbe    2839f <JS_CallInternal+0x1b4f>
   2838e:	mov    -0x4(%rsi),%ecx
   28391:	lea    -0x1(%rcx),%edx
   28394:	mov    %edx,-0x4(%rsi)
   28397:	test   %edx,%edx
   28399:	jle    2f3ac <JS_CallInternal+0x8b5c>
   2839f:	movzbl 0x0(%r13),%eax
   283a4:	add    $0x1,%r13
   283a8:	mov    %rax,%r12
   283ab:	mov    (%r15,%rax,8),%rax
   283af:	jmp    *%rax
   283b1:	endbr64
   283b5:	mov    -0x1c8(%rbp),%rsi
   283bc:	movdqu -0x10(%rbx),%xmm0
   283c1:	sub    $0x10,%rbx
   283c5:	mov    0x38(%rsi),%rax
   283c9:	mov    0x30(%rsi),%rcx
   283cd:	movups %xmm0,0x30(%rsi)
   283d1:	cmp    $0xfffffff6,%eax
   283d4:	jbe    283e7 <JS_CallInternal+0x1b97>
   283d6:	mov    -0x4(%rcx),%edx
   283d9:	sub    $0x1,%edx
   283dc:	mov    %edx,-0x4(%rcx)
   283df:	test   %edx,%edx
   283e1:	jle    2f3bd <JS_CallInternal+0x8b6d>
   283e7:	movzbl 0x0(%r13),%eax
   283ec:	add    $0x1,%r13
   283f0:	mov    %rax,%r12
   283f3:	mov    (%r15,%rax,8),%rax
   283f7:	jmp    *%rax
   283f9:	endbr64
   283fd:	mov    -0x1c8(%rbp),%rdx
   28404:	movdqu -0x10(%rbx),%xmm0
   28409:	sub    $0x10,%rbx
   2840d:	mov    0x28(%rdx),%rax
   28411:	mov    0x20(%rdx),%rcx
   28415:	movups %xmm0,0x20(%rdx)
   28419:	cmp    $0xfffffff6,%eax
   2841c:	jbe    2842f <JS_CallInternal+0x1bdf>
   2841e:	mov    -0x4(%rcx),%esi
   28421:	lea    -0x1(%rsi),%edx
   28424:	mov    %edx,-0x4(%rcx)
   28427:	test   %edx,%edx
   28429:	jle    2f384 <JS_CallInternal+0x8b34>
   2842f:	movzbl 0x0(%r13),%eax
   28434:	add    $0x1,%r13
   28438:	mov    %rax,%r12
   2843b:	mov    (%r15,%rax,8),%rax
   2843f:	jmp    *%rax
   28441:	endbr64
   28445:	mov    -0x1c8(%rbp),%rsi
   2844c:	movdqu -0x10(%rbx),%xmm0
   28451:	sub    $0x10,%rbx
   28455:	mov    0x18(%rsi),%rax
   28459:	mov    0x10(%rsi),%rcx
   2845d:	movups %xmm0,0x10(%rsi)
   28461:	cmp    $0xfffffff6,%eax
   28464:	jbe    28477 <JS_CallInternal+0x1c27>
   28466:	mov    -0x4(%rcx),%edx
   28469:	sub    $0x1,%edx
   2846c:	mov    %edx,-0x4(%rcx)
   2846f:	test   %edx,%edx
   28471:	jle    2f398 <JS_CallInternal+0x8b48>
   28477:	movzbl 0x0(%r13),%eax
   2847c:	add    $0x1,%r13
   28480:	mov    %rax,%r12
   28483:	mov    (%r15,%rax,8),%rax
   28487:	jmp    *%rax
   28489:	endbr64
   2848d:	mov    -0x1c8(%rbp),%rdx
   28494:	movdqu -0x10(%rbx),%xmm0
   28499:	sub    $0x10,%rbx
   2849d:	mov    0x8(%rdx),%rax
   284a1:	mov    (%rdx),%rcx
   284a4:	movups %xmm0,(%rdx)
   284a7:	cmp    $0xfffffff6,%eax
   284aa:	jbe    284bd <JS_CallInternal+0x1c6d>
   284ac:	mov    -0x4(%rcx),%esi
   284af:	lea    -0x1(%rsi),%edx
   284b2:	mov    %edx,-0x4(%rcx)
   284b5:	test   %edx,%edx
   284b7:	jle    2f415 <JS_CallInternal+0x8bc5>
   284bd:	movzbl 0x0(%r13),%eax
   284c2:	add    $0x1,%r13
   284c6:	mov    %rax,%r12
   284c9:	mov    (%r15,%rax,8),%rax
   284cd:	jmp    *%rax
   284cf:	endbr64
   284d3:	mov    -0x1c8(%rbp),%rdx
   284da:	lea    0x10(%rbx),%rcx
   284de:	mov    0x30(%rdx),%rax
   284e2:	mov    0x38(%rdx),%rdx
   284e6:	cmp    $0xfffffff6,%edx
   284e9:	jbe    284ef <JS_CallInternal+0x1c9f>
   284eb:	addl   $0x1,-0x4(%rax)
   284ef:	mov    %rax,(%rbx)
   284f2:	add    $0x1,%r13
   284f6:	mov    %rdx,0x8(%rbx)
   284fa:	movzbl -0x1(%r13),%eax
   284ff:	mov    %rcx,%rbx
   28502:	mov    %rax,%r12
   28505:	mov    (%r15,%rax,8),%rax
   28509:	jmp    *%rax
   2850b:	endbr64
   2850f:	mov    -0x1c8(%rbp),%rsi
   28516:	lea    0x10(%rbx),%rcx
   2851a:	mov    0x28(%rsi),%rdx
   2851e:	mov    0x20(%rsi),%rax
   28522:	cmp    $0xfffffff6,%edx
   28525:	jbe    2852b <JS_CallInternal+0x1cdb>
   28527:	addl   $0x1,-0x4(%rax)
   2852b:	mov    %rax,(%rbx)
   2852e:	add    $0x1,%r13
   28532:	mov    %rdx,0x8(%rbx)
   28536:	movzbl -0x1(%r13),%eax
   2853b:	mov    %rcx,%rbx
   2853e:	mov    %rax,%r12
   28541:	mov    (%r15,%rax,8),%rax
   28545:	jmp    *%rax
   28547:	endbr64
   2854b:	mov    -0x1c8(%rbp),%rdx
   28552:	lea    0x10(%rbx),%rcx
   28556:	mov    0x10(%rdx),%rax
   2855a:	mov    0x18(%rdx),%rdx
   2855e:	cmp    $0xfffffff6,%edx
   28561:	jbe    28567 <JS_CallInternal+0x1d17>
   28563:	addl   $0x1,-0x4(%rax)
   28567:	mov    %rax,(%rbx)
   2856a:	add    $0x1,%r13
   2856e:	mov    %rdx,0x8(%rbx)
   28572:	movzbl -0x1(%r13),%eax
   28577:	mov    %rcx,%rbx
   2857a:	mov    %rax,%r12
   2857d:	mov    (%r15,%rax,8),%rax
   28581:	jmp    *%rax
   28583:	endbr64
   28587:	mov    -0x1c8(%rbp),%rax
   2858e:	mov    (%rax),%rdx
   28591:	mov    0x8(%rax),%rax
   28595:	cmp    $0xffffffff,%eax
   28598:	je     2e5e0 <JS_CallInternal+0x7d90>
   2859e:	lea    0x10(%rbx),%rcx
   285a2:	cmp    $0xfffffff6,%eax
   285a5:	jbe    285ab <JS_CallInternal+0x1d5b>
   285a7:	addl   $0x1,-0x4(%rdx)
   285ab:	mov    %rax,0x8(%rbx)
   285af:	mov    %r13,%rax
   285b2:	lea    0x1(%r13),%r13
   285b6:	mov    %rdx,(%rbx)
   285b9:	movzbl (%rax),%eax
   285bc:	mov    %rcx,%rbx
   285bf:	mov    %rax,%r12
   285c2:	jmp    *(%r15,%rax,8)
   285c6:	endbr64
   285ca:	mov    -0x1c8(%rbp),%rsi
   285d1:	lea    0x10(%rbx),%rcx
   285d5:	mov    0x8(%rsi),%rdx
   285d9:	mov    (%rsi),%rax
   285dc:	cmp    $0xfffffff6,%edx
   285df:	jbe    285e5 <JS_CallInternal+0x1d95>
   285e1:	addl   $0x1,-0x4(%rax)
   285e5:	mov    %rax,(%rbx)
   285e8:	add    $0x1,%r13
   285ec:	mov    %rdx,0x8(%rbx)
   285f0:	movzbl -0x1(%r13),%eax
   285f5:	mov    %rcx,%rbx
   285f8:	mov    %rax,%r12
   285fb:	mov    (%r15,%rax,8),%rax
   285ff:	jmp    *%rax
   28601:	endbr64
   28605:	mov    -0x8(%rbx),%rcx
   28609:	mov    -0x10(%rbx),%rdx
   2860d:	cmp    $0xfffffff6,%ecx
   28610:	jbe    28616 <JS_CallInternal+0x1dc6>
   28612:	addl   $0x1,-0x4(%rdx)
   28616:	mov    -0x170(%rbp),%rdi
   2861d:	mov    0x38(%rdi),%rax
   28621:	mov    0x30(%rdi),%rsi
   28625:	mov    %rcx,0x38(%rdi)
   28629:	mov    %rdx,0x30(%rdi)
   2862d:	cmp    $0xfffffff6,%eax
   28630:	jbe    28643 <JS_CallInternal+0x1df3>
   28632:	mov    -0x4(%rsi),%ecx
   28635:	lea    -0x1(%rcx),%edx
   28638:	mov    %edx,-0x4(%rsi)
   2863b:	test   %edx,%edx
   2863d:	jle    2f362 <JS_CallInternal+0x8b12>
   28643:	movzbl 0x0(%r13),%eax
   28648:	add    $0x1,%r13
   2864c:	mov    %rax,%r12
   2864f:	mov    (%r15,%rax,8),%rax
   28653:	jmp    *%rax
   28655:	endbr64
   28659:	mov    -0x8(%rbx),%rcx
   2865d:	mov    -0x10(%rbx),%rdx
   28661:	cmp    $0xfffffff6,%ecx
   28664:	jbe    2866a <JS_CallInternal+0x1e1a>
   28666:	addl   $0x1,-0x4(%rdx)
   2866a:	mov    -0x170(%rbp),%rdi
   28671:	mov    0x28(%rdi),%rax
   28675:	mov    0x20(%rdi),%rsi
   28679:	mov    %rcx,0x28(%rdi)
   2867d:	mov    %rdx,0x20(%rdi)
   28681:	cmp    $0xfffffff6,%eax
   28684:	jbe    28697 <JS_CallInternal+0x1e47>
   28686:	mov    -0x4(%rsi),%ecx
   28689:	lea    -0x1(%rcx),%edx
   2868c:	mov    %edx,-0x4(%rsi)
   2868f:	test   %edx,%edx
   28691:	jle    2f373 <JS_CallInternal+0x8b23>
   28697:	movzbl 0x0(%r13),%eax
   2869c:	add    $0x1,%r13
   286a0:	mov    %rax,%r12
   286a3:	mov    (%r15,%rax,8),%rax
   286a7:	jmp    *%rax
   286a9:	endbr64
   286ad:	mov    -0x8(%rbx),%rcx
   286b1:	mov    -0x10(%rbx),%rdx
   286b5:	cmp    $0xfffffff6,%ecx
   286b8:	jbe    286be <JS_CallInternal+0x1e6e>
   286ba:	addl   $0x1,-0x4(%rdx)
   286be:	mov    -0x170(%rbp),%rdi
   286c5:	mov    0x18(%rdi),%rax
   286c9:	mov    0x10(%rdi),%rsi
   286cd:	mov    %rcx,0x18(%rdi)
   286d1:	mov    %rdx,0x10(%rdi)
   286d5:	cmp    $0xfffffff6,%eax
   286d8:	jbe    286eb <JS_CallInternal+0x1e9b>
   286da:	mov    -0x4(%rsi),%ecx
   286dd:	lea    -0x1(%rcx),%edx
   286e0:	mov    %edx,-0x4(%rsi)
   286e3:	test   %edx,%edx
   286e5:	jle    2f58c <JS_CallInternal+0x8d3c>
   286eb:	movzbl 0x0(%r13),%eax
   286f0:	add    $0x1,%r13
   286f4:	mov    %rax,%r12
   286f7:	mov    (%r15,%rax,8),%rax
   286fb:	jmp    *%rax
   286fd:	endbr64
   28701:	mov    -0x8(%rbx),%rcx
   28705:	mov    -0x10(%rbx),%rdx
   28709:	cmp    $0xfffffff6,%ecx
   2870c:	jbe    28712 <JS_CallInternal+0x1ec2>
   2870e:	addl   $0x1,-0x4(%rdx)
   28712:	mov    -0x170(%rbp),%rdi
   28719:	mov    0x8(%rdi),%rax
   2871d:	mov    (%rdi),%rsi
   28720:	mov    %rcx,0x8(%rdi)
   28724:	mov    %rdx,(%rdi)
   28727:	cmp    $0xfffffff6,%eax
   2872a:	jbe    2873d <JS_CallInternal+0x1eed>
   2872c:	mov    -0x4(%rsi),%ecx
   2872f:	lea    -0x1(%rcx),%edx
   28732:	mov    %edx,-0x4(%rsi)
   28735:	test   %edx,%edx
   28737:	jle    2f59d <JS_CallInternal+0x8d4d>
   2873d:	movzbl 0x0(%r13),%eax
   28742:	add    $0x1,%r13
   28746:	mov    %rax,%r12
   28749:	mov    (%r15,%rax,8),%rax
   2874d:	jmp    *%rax
   2874f:	endbr64
   28753:	mov    -0x170(%rbp),%rsi
   2875a:	movdqu -0x10(%rbx),%xmm0
   2875f:	sub    $0x10,%rbx
   28763:	mov    0x38(%rsi),%rax
   28767:	mov    0x30(%rsi),%rcx
   2876b:	movups %xmm0,0x30(%rsi)
   2876f:	cmp    $0xfffffff6,%eax
   28772:	jbe    28785 <JS_CallInternal+0x1f35>
   28774:	mov    -0x4(%rcx),%edx
   28777:	sub    $0x1,%edx
   2877a:	mov    %edx,-0x4(%rcx)
   2877d:	test   %edx,%edx
   2877f:	jle    2f564 <JS_CallInternal+0x8d14>
   28785:	movzbl 0x0(%r13),%eax
   2878a:	add    $0x1,%r13
   2878e:	mov    %rax,%r12
   28791:	mov    (%r15,%rax,8),%rax
   28795:	jmp    *%rax
   28797:	endbr64
   2879b:	mov    -0x170(%rbp),%rdx
   287a2:	movdqu -0x10(%rbx),%xmm0
   287a7:	sub    $0x10,%rbx
   287ab:	mov    0x28(%rdx),%rax
   287af:	mov    0x20(%rdx),%rcx
   287b3:	movups %xmm0,0x20(%rdx)
   287b7:	cmp    $0xfffffff6,%eax
   287ba:	jbe    287cd <JS_CallInternal+0x1f7d>
   287bc:	mov    -0x4(%rcx),%esi
   287bf:	lea    -0x1(%rsi),%edx
   287c2:	mov    %edx,-0x4(%rcx)
   287c5:	test   %edx,%edx
   287c7:	jle    2f578 <JS_CallInternal+0x8d28>
   287cd:	movzbl 0x0(%r13),%eax
   287d2:	add    $0x1,%r13
   287d6:	mov    %rax,%r12
   287d9:	mov    (%r15,%rax,8),%rax
   287dd:	jmp    *%rax
   287df:	endbr64
   287e3:	mov    -0x170(%rbp),%rsi
   287ea:	movdqu -0x10(%rbx),%xmm0
   287ef:	sub    $0x10,%rbx
   287f3:	mov    0x18(%rsi),%rax
   287f7:	mov    0x10(%rsi),%rcx
   287fb:	movups %xmm0,0x10(%rsi)
   287ff:	cmp    $0xfffffff6,%eax
   28802:	jbe    28815 <JS_CallInternal+0x1fc5>
   28804:	mov    -0x4(%rcx),%edx
   28807:	sub    $0x1,%edx
   2880a:	mov    %edx,-0x4(%rcx)
   2880d:	test   %edx,%edx
   2880f:	jle    2f53c <JS_CallInternal+0x8cec>
   28815:	movzbl 0x0(%r13),%eax
   2881a:	add    $0x1,%r13
   2881e:	mov    %rax,%r12
   28821:	mov    (%r15,%rax,8),%rax
   28825:	jmp    *%rax
   28827:	endbr64
   2882b:	mov    -0x170(%rbp),%rdx
   28832:	movdqu -0x10(%rbx),%xmm0
   28837:	sub    $0x10,%rbx
   2883b:	mov    0x8(%rdx),%rax
   2883f:	mov    (%rdx),%rcx
   28842:	movups %xmm0,(%rdx)
   28845:	cmp    $0xfffffff6,%eax
   28848:	jbe    2885b <JS_CallInternal+0x200b>
   2884a:	mov    -0x4(%rcx),%esi
   2884d:	lea    -0x1(%rsi),%edx
   28850:	mov    %edx,-0x4(%rcx)
   28853:	test   %edx,%edx
   28855:	jle    2f550 <JS_CallInternal+0x8d00>
   2885b:	movzbl 0x0(%r13),%eax
   28860:	add    $0x1,%r13
   28864:	mov    %rax,%r12
   28867:	mov    (%r15,%rax,8),%rax
   2886b:	jmp    *%rax
   2886d:	endbr64
   28871:	mov    -0x170(%rbp),%rdx
   28878:	lea    0x10(%rbx),%rcx
   2887c:	mov    0x30(%rdx),%rax
   28880:	mov    0x38(%rdx),%rdx
   28884:	cmp    $0xfffffff6,%edx
   28887:	jbe    2888d <JS_CallInternal+0x203d>
   28889:	addl   $0x1,-0x4(%rax)
   2888d:	mov    %rax,(%rbx)
   28890:	add    $0x1,%r13
   28894:	mov    %rdx,0x8(%rbx)
   28898:	movzbl -0x1(%r13),%eax
   2889d:	mov    %rcx,%rbx
   288a0:	mov    %rax,%r12
   288a3:	mov    (%r15,%rax,8),%rax
   288a7:	jmp    *%rax
   288a9:	endbr64
   288ad:	mov    -0x170(%rbp),%rsi
   288b4:	lea    0x10(%rbx),%rcx
   288b8:	mov    0x28(%rsi),%rdx
   288bc:	mov    0x20(%rsi),%rax
   288c0:	cmp    $0xfffffff6,%edx
   288c3:	jbe    288c9 <JS_CallInternal+0x2079>
   288c5:	addl   $0x1,-0x4(%rax)
   288c9:	mov    %rax,(%rbx)
   288cc:	add    $0x1,%r13
   288d0:	mov    %rdx,0x8(%rbx)
   288d4:	movzbl -0x1(%r13),%eax
   288d9:	mov    %rcx,%rbx
   288dc:	mov    %rax,%r12
   288df:	mov    (%r15,%rax,8),%rax
   288e3:	jmp    *%rax
   288e5:	endbr64
   288e9:	mov    -0x170(%rbp),%rdx
   288f0:	lea    0x10(%rbx),%rcx
   288f4:	mov    0x10(%rdx),%rax
   288f8:	mov    0x18(%rdx),%rdx
   288fc:	cmp    $0xfffffff6,%edx
   288ff:	jbe    28905 <JS_CallInternal+0x20b5>
   28901:	addl   $0x1,-0x4(%rax)
   28905:	mov    %rax,(%rbx)
   28908:	add    $0x1,%r13
   2890c:	mov    %rdx,0x8(%rbx)
   28910:	movzbl -0x1(%r13),%eax
   28915:	mov    %rcx,%rbx
   28918:	mov    %rax,%r12
   2891b:	mov    (%r15,%rax,8),%rax
   2891f:	jmp    *%rax
   28921:	endbr64
   28925:	mov    -0x170(%rbp),%rax
   2892c:	mov    (%rax),%rdx
   2892f:	mov    0x8(%rax),%rax
   28933:	cmp    $0xffffffff,%eax
   28936:	je     2e575 <JS_CallInternal+0x7d25>
   2893c:	lea    0x10(%rbx),%rcx
   28940:	cmp    $0xfffffff6,%eax
   28943:	jbe    28949 <JS_CallInternal+0x20f9>
   28945:	addl   $0x1,-0x4(%rdx)
   28949:	mov    %rax,0x8(%rbx)
   2894d:	mov    %r13,%rax
   28950:	lea    0x1(%r13),%r13
   28954:	mov    %rdx,(%rbx)
   28957:	movzbl (%rax),%eax
   2895a:	mov    %rcx,%rbx
   2895d:	mov    %rax,%r12
   28960:	jmp    *(%r15,%rax,8)
   28964:	endbr64
   28968:	mov    -0x170(%rbp),%rsi
   2896f:	lea    0x10(%rbx),%rcx
   28973:	mov    0x8(%rsi),%rdx
   28977:	mov    (%rsi),%rax
   2897a:	cmp    $0xfffffff6,%edx
   2897d:	jbe    28983 <JS_CallInternal+0x2133>
   2897f:	addl   $0x1,-0x4(%rax)
   28983:	mov    %rax,(%rbx)
   28986:	add    $0x1,%r13
   2898a:	mov    %rdx,0x8(%rbx)
   2898e:	movzbl -0x1(%r13),%eax
   28993:	mov    %rcx,%rbx
   28996:	mov    %rax,%r12
   28999:	mov    (%r15,%rax,8),%rax
   2899d:	jmp    *%rax
   2899f:	endbr64
   289a3:	mov    -0x8(%rbx),%rsi
   289a7:	mov    -0x10(%rbx),%rcx
   289ab:	cmp    $0xfffffff6,%esi
   289ae:	jbe    289b4 <JS_CallInternal+0x2164>
   289b0:	addl   $0x1,-0x4(%rcx)
   289b4:	movzbl 0x0(%r13),%eax
   289b9:	shl    $0x4,%rax
   289bd:	add    -0x170(%rbp),%rax
   289c4:	mov    0x8(%rax),%rdx
   289c8:	mov    (%rax),%rdi
   289cb:	mov    %rsi,0x8(%rax)
   289cf:	mov    %rcx,(%rax)
   289d2:	cmp    $0xfffffff6,%edx
   289d5:	jbe    289e8 <JS_CallInternal+0x2198>
   289d7:	mov    -0x4(%rdi),%eax
   289da:	sub    $0x1,%eax
   289dd:	mov    %eax,-0x4(%rdi)
   289e0:	test   %eax,%eax
   289e2:	jle    2f52b <JS_CallInternal+0x8cdb>
   289e8:	movzbl 0x1(%r13),%eax
   289ed:	add    $0x2,%r13
   289f1:	mov    %rax,%r12
   289f4:	mov    (%r15,%rax,8),%rax
   289f8:	jmp    *%rax
   289fa:	endbr64
   289fe:	movzbl 0x0(%r13),%eax
   28a03:	movdqu -0x10(%rbx),%xmm0
   28a08:	sub    $0x10,%rbx
   28a0c:	shl    $0x4,%rax
   28a10:	add    -0x170(%rbp),%rax
   28a17:	mov    0x8(%rax),%rdx
   28a1b:	mov    (%rax),%rcx
   28a1e:	movups %xmm0,(%rax)
   28a21:	cmp    $0xfffffff6,%edx
   28a24:	jbe    28a37 <JS_CallInternal+0x21e7>
   28a26:	mov    -0x4(%rcx),%eax
   28a29:	sub    $0x1,%eax
   28a2c:	mov    %eax,-0x4(%rcx)
   28a2f:	test   %eax,%eax
   28a31:	jle    2f4a3 <JS_CallInternal+0x8c53>
   28a37:	movzbl 0x1(%r13),%eax
   28a3c:	add    $0x2,%r13
   28a40:	mov    %rax,%r12
   28a43:	mov    (%r15,%rax,8),%rax
   28a47:	jmp    *%rax
   28a49:	endbr64
   28a4d:	movzbl 0x0(%r13),%eax
   28a52:	lea    0x10(%rbx),%rcx
   28a56:	shl    $0x4,%rax
   28a5a:	add    -0x170(%rbp),%rax
   28a61:	mov    (%rax),%rdx
   28a64:	mov    0x8(%rax),%rax
   28a68:	cmp    $0xfffffff6,%eax
   28a6b:	jbe    28a71 <JS_CallInternal+0x2221>
   28a6d:	addl   $0x1,-0x4(%rdx)
   28a71:	mov    %rdx,(%rbx)
   28a74:	add    $0x2,%r13
   28a78:	mov    %rax,0x8(%rbx)
   28a7c:	movzbl -0x1(%r13),%eax
   28a81:	mov    %rcx,%rbx
   28a84:	mov    %rax,%r12
   28a87:	mov    (%r15,%rax,8),%rax
   28a8b:	jmp    *%rax
   28a8d:	endbr64
   28a91:	mov    -0x8(%rbx),%rsi
   28a95:	movzwl 0x0(%r13),%eax
   28a9a:	mov    -0x10(%rbx),%rcx
   28a9e:	cmp    $0xfffffff6,%esi
   28aa1:	jbe    28aa7 <JS_CallInternal+0x2257>
   28aa3:	addl   $0x1,-0x4(%rcx)
   28aa7:	shl    $0x4,%rax
   28aab:	add    -0x1c8(%rbp),%rax
   28ab2:	mov    0x8(%rax),%rdx
   28ab6:	mov    (%rax),%rdi
   28ab9:	mov    %rsi,0x8(%rax)
   28abd:	mov    %rcx,(%rax)
   28ac0:	cmp    $0xfffffff6,%edx
   28ac3:	jbe    28ad6 <JS_CallInternal+0x2286>
   28ac5:	mov    -0x4(%rdi),%eax
   28ac8:	sub    $0x1,%eax
   28acb:	mov    %eax,-0x4(%rdi)
   28ace:	test   %eax,%eax
   28ad0:	jle    2f492 <JS_CallInternal+0x8c42>
   28ad6:	movzbl 0x2(%r13),%eax
   28adb:	add    $0x3,%r13
   28adf:	mov    %rax,%r12
   28ae2:	mov    (%r15,%rax,8),%rax
   28ae6:	jmp    *%rax
   28ae8:	endbr64
   28aec:	movzwl 0x0(%r13),%eax
   28af1:	movdqu -0x10(%rbx),%xmm0
   28af6:	shl    $0x4,%rax
   28afa:	add    -0x1c8(%rbp),%rax
   28b01:	mov    0x8(%rax),%rdx
   28b05:	mov    (%rax),%rcx
   28b08:	movups %xmm0,(%rax)
   28b0b:	cmp    $0xfffffff6,%edx
   28b0e:	jbe    28b21 <JS_CallInternal+0x22d1>
   28b10:	mov    -0x4(%rcx),%eax
   28b13:	sub    $0x1,%eax
   28b16:	mov    %eax,-0x4(%rcx)
   28b19:	test   %eax,%eax
   28b1b:	jle    2f4b4 <JS_CallInternal+0x8c64>
   28b21:	movzbl 0x2(%r13),%eax
   28b26:	sub    $0x10,%rbx
   28b2a:	add    $0x3,%r13
   28b2e:	mov    %rax,%r12
   28b31:	mov    (%r15,%rax,8),%rax
   28b35:	jmp    *%rax
   28b37:	endbr64
   28b3b:	movzwl 0x0(%r13),%eax
   28b40:	shl    $0x4,%rax
   28b44:	add    -0x1c8(%rbp),%rax
   28b4b:	mov    (%rax),%rdx
   28b4e:	mov    0x8(%rax),%rax
   28b52:	cmp    $0xfffffff6,%eax
   28b55:	jbe    28b5b <JS_CallInternal+0x230b>
   28b57:	addl   $0x1,-0x4(%rdx)
   28b5b:	mov    %rdx,(%rbx)
   28b5e:	add    $0x3,%r13
   28b62:	add    $0x10,%rbx
   28b66:	mov    %rax,-0x8(%rbx)
   28b6a:	movzbl -0x1(%r13),%eax
   28b6f:	mov    %rax,%r12
   28b72:	mov    (%r15,%rax,8),%rax
   28b76:	jmp    *%rax
   28b78:	endbr64
   28b7c:	mov    -0x8(%rbx),%rsi
   28b80:	movzwl 0x0(%r13),%eax
   28b85:	mov    -0x10(%rbx),%rcx
   28b89:	cmp    $0xfffffff6,%esi
   28b8c:	jbe    28b92 <JS_CallInternal+0x2342>
   28b8e:	addl   $0x1,-0x4(%rcx)
   28b92:	shl    $0x4,%rax
   28b96:	add    -0x170(%rbp),%rax
   28b9d:	mov    0x8(%rax),%rdx
   28ba1:	mov    (%rax),%rdi
   28ba4:	mov    %rsi,0x8(%rax)
   28ba8:	mov    %rcx,(%rax)
   28bab:	cmp    $0xfffffff6,%edx
   28bae:	jbe    28bc1 <JS_CallInternal+0x2371>
   28bb0:	mov    -0x4(%rdi),%eax
   28bb3:	sub    $0x1,%eax
   28bb6:	mov    %eax,-0x4(%rdi)
   28bb9:	test   %eax,%eax
   28bbb:	jle    2f4c5 <JS_CallInternal+0x8c75>
   28bc1:	movzbl 0x2(%r13),%eax
   28bc6:	add    $0x3,%r13
   28bca:	mov    %rax,%r12
   28bcd:	mov    (%r15,%rax,8),%rax
   28bd1:	jmp    *%rax
   28bd3:	endbr64
   28bd7:	movzwl 0x0(%r13),%eax
   28bdc:	movdqu -0x10(%rbx),%xmm0
   28be1:	shl    $0x4,%rax
   28be5:	add    -0x170(%rbp),%rax
   28bec:	mov    0x8(%rax),%rdx
   28bf0:	mov    (%rax),%rcx
   28bf3:	movups %xmm0,(%rax)
   28bf6:	cmp    $0xfffffff6,%edx
   28bf9:	jbe    28c0c <JS_CallInternal+0x23bc>
   28bfb:	mov    -0x4(%rcx),%eax
   28bfe:	sub    $0x1,%eax
   28c01:	mov    %eax,-0x4(%rcx)
   28c04:	test   %eax,%eax
   28c06:	jle    2f481 <JS_CallInternal+0x8c31>
   28c0c:	movzbl 0x2(%r13),%eax
   28c11:	sub    $0x10,%rbx
   28c15:	add    $0x3,%r13
   28c19:	mov    %rax,%r12
   28c1c:	mov    (%r15,%rax,8),%rax
   28c20:	jmp    *%rax
   28c22:	endbr64
   28c26:	movzwl 0x0(%r13),%eax
   28c2b:	shl    $0x4,%rax
   28c2f:	add    -0x170(%rbp),%rax
   28c36:	mov    (%rax),%rdx
   28c39:	mov    0x8(%rax),%rax
   28c3d:	cmp    $0xfffffff6,%eax
   28c40:	jbe    28c46 <JS_CallInternal+0x23f6>
   28c42:	addl   $0x1,-0x4(%rdx)
   28c46:	mov    %rdx,(%rbx)
   28c49:	add    $0x3,%r13
   28c4d:	add    $0x10,%rbx
   28c51:	mov    %rax,-0x8(%rbx)
   28c55:	movzbl -0x1(%r13),%eax
   28c5a:	mov    %rax,%r12
   28c5d:	mov    (%r15,%rax,8),%rax
   28c61:	jmp    *%rax
   28c63:	endbr64
   28c67:	mov    -0x10(%rbx),%rcx
   28c6b:	mov    -0x20(%rbx),%rsi
   28c6f:	lea    -0x10(%rbx),%r9
   28c73:	mov    %r14,%rdi
   28c76:	mov    -0x18(%rbx),%rdx
   28c7a:	mov    -0x160(%rbp),%rax
   28c81:	mov    %r9,-0x1f0(%rbp)
   28c88:	mov    -0x8(%rbx),%r8
   28c8c:	mov    %r13,0x30(%rax)
   28c90:	call   b79e0 <js_dynamic_import>
   28c95:	mov    -0x1f0(%rbp),%r9
   28c9c:	mov    %r13,%r10
   28c9f:	cmp    $0x6,%edx
   28ca2:	mov    %rdx,%r12
   28ca5:	je     275b0 <JS_CallInternal+0xd60>
   28cab:	mov    -0x18(%rbx),%rcx
   28caf:	cmp    $0xfffffff6,%ecx
   28cb2:	jbe    28cc9 <JS_CallInternal+0x2479>
   28cb4:	mov    -0x20(%rbx),%rsi
   28cb8:	mov    -0x4(%rsi),%ebx
   28cbb:	lea    -0x1(%rbx),%edx
   28cbe:	mov    %edx,-0x4(%rsi)
   28cc1:	test   %edx,%edx
   28cc3:	jle    2f69d <JS_CallInternal+0x8e4d>
   28cc9:	mov    0x8(%r9),%rcx
   28ccd:	cmp    $0xfffffff6,%ecx
   28cd0:	jbe    28ce6 <JS_CallInternal+0x2496>
   28cd2:	mov    (%r9),%rsi
   28cd5:	mov    -0x4(%rsi),%ebx
   28cd8:	lea    -0x1(%rbx),%edx
   28cdb:	mov    %edx,-0x4(%rsi)
   28cde:	test   %edx,%edx
   28ce0:	jle    2f6ca <JS_CallInternal+0x8e7a>
   28ce6:	mov    %r12,-0x8(%r9)
   28cea:	mov    %r9,%rbx
   28ced:	add    $0x1,%r13
   28cf1:	mov    %rax,-0x10(%r9)
   28cf5:	movzbl -0x1(%r13),%eax
   28cfa:	mov    %rax,%r12
   28cfd:	mov    (%r15,%rax,8),%rax
   28d01:	jmp    *%rax
   28d03:	endbr64
   28d07:	mov    -0x160(%rbp),%rax
   28d0e:	mov    -0x10(%rbx),%rsi
   28d12:	mov    %r14,%rdi
   28d15:	mov    -0x8(%rbx),%rdx
   28d19:	mov    %r13,0x30(%rax)
   28d1d:	call   26060 <JS_GetPrototype>
   28d22:	mov    %r13,%r10
   28d25:	mov    %rax,%rcx
   28d28:	mov    %rdx,%r12
   28d2b:	cmp    $0x6,%edx
   28d2e:	je     275b0 <JS_CallInternal+0xd60>
   28d34:	mov    -0x8(%rbx),%rax
   28d38:	cmp    $0xfffffff6,%eax
   28d3b:	jbe    28d52 <JS_CallInternal+0x2502>
   28d3d:	mov    -0x10(%rbx),%rsi
   28d41:	mov    -0x4(%rsi),%edx
   28d44:	sub    $0x1,%edx
   28d47:	mov    %edx,-0x4(%rsi)
   28d4a:	test   %edx,%edx
   28d4c:	jle    2f5d1 <JS_CallInternal+0x8d81>
   28d52:	mov    %r12,-0x8(%rbx)
   28d56:	add    $0x1,%r13
   28d5a:	mov    %rcx,-0x10(%rbx)
   28d5e:	movzbl -0x1(%r13),%eax
   28d63:	mov    %rax,%r12
   28d66:	mov    (%r15,%rax,8),%rax
   28d6a:	jmp    *%rax
   28d6c:	endbr64
   28d70:	mov    -0x20(%rbx),%rax
   28d74:	lea    -0x10(%rbx),%r8
   28d78:	lea    -0x20(%rbx),%r12
   28d7c:	mov    -0x10(%rbx),%rbx
   28d80:	mov    %r8,-0x220(%rbp)
   28d87:	mov    %rax,-0x210(%rbp)
   28d8e:	mov    0x8(%r12),%rax
   28d93:	mov    %rbx,-0x1f0(%rbp)
   28d9a:	mov    0x8(%r8),%rbx
   28d9e:	mov    %rax,-0x230(%rbp)
   28da5:	cmp    $0xfffffff9,%ebx
   28da8:	jne    2ea36 <JS_CallInternal+0x81e6>
   28dae:	cmp    $0xfffffff9,%eax
   28db1:	jne    2ea36 <JS_CallInternal+0x81e6>
   28db7:	mov    0x48(%r14),%rsi
   28dbb:	lea    -0xb0(%rbp),%rcx
   28dc2:	mov    $0x12,%edx
   28dc7:	mov    %r14,%rdi
   28dca:	movq   $0x0,-0xb0(%rbp)
   28dd5:	addl   $0x1,-0x4(%rsi)
   28dd9:	movq   $0x0,-0xa8(%rbp)
   28de4:	call   4c530 <JS_NewObjectFromShape>
   28de9:	mov    -0x220(%rbp),%r8
   28df0:	cmp    $0x6,%edx
   28df3:	je     2ea4e <JS_CallInternal+0x81fe>
   28df9:	movq   -0x210(%rbp),%xmm0
   28e01:	movhps -0x1f0(%rbp),%xmm0
   28e08:	movups %xmm0,0x28(%rax)
   28e0c:	mov    %rax,(%r12)
   28e10:	mov    %r13,%r10
   28e13:	mov    %r8,%rbx
   28e16:	mov    %rdx,0x8(%r12)
   28e1b:	cmpl   $0x6,-0x8(%r8)
   28e20:	je     275b0 <JS_CallInternal+0xd60>
   28e26:	movzbl 0x0(%r13),%eax
   28e2b:	add    $0x1,%r13
   28e2f:	mov    %rax,%r12
   28e32:	mov    (%r15,%rax,8),%rax
   28e36:	jmp    *%rax
   28e38:	endbr64
   28e3c:	movzwl 0x0(%r13),%eax
   28e41:	lea    0x2(%r13),%r10
   28e45:	mov    -0x10(%rbx),%rdx
   28e49:	mov    %r14,%rdi
   28e4c:	mov    -0x8(%rbx),%rcx
   28e50:	lea    -0x134(%rbp),%rsi
   28e57:	mov    %r10,-0x210(%rbp)
   28e5e:	mov    %ax,-0x220(%rbp)
   28e65:	mov    -0x160(%rbp),%rax
   28e6c:	mov    %r10,0x30(%rax)
   28e70:	lea    -0x10(%rbx),%rax
   28e74:	mov    %rax,-0x1f0(%rbp)
   28e7b:	call   8fd00 <build_arg_list>
   28e80:	mov    -0x210(%rbp),%r10
   28e87:	test   %rax,%rax
   28e8a:	mov    %rax,%r12
   28e8d:	je     275b0 <JS_CallInternal+0xd60>
   28e93:	mov    -0x18(%rbx),%rax
   28e97:	mov    -0x20(%rbx),%rdi
   28e9b:	mov    $0x1,%r8d
   28ea1:	mov    %r10,-0x188(%rbp)
   28ea8:	mov    0x170(%r14),%rdx
   28eaf:	mov    0x178(%r14),%rcx
   28eb6:	mov    %rax,%rsi
   28eb9:	mov    %rdi,-0x198(%rbp)
   28ec0:	mov    %rax,-0x210(%rbp)
   28ec7:	call   1cc20 <js_strict_eq2.isra.0>
   28ecc:	mov    -0x134(%rbp),%r11d
   28ed3:	mov    -0x188(%rbp),%r10
   28eda:	test   %eax,%eax
   28edc:	je     2e1da <JS_CallInternal+0x798a>
   28ee2:	movzwl -0x220(%rbp),%eax
   28ee9:	sub    $0x2,%eax
   28eec:	test   %r11d,%r11d
   28eef:	je     2e650 <JS_CallInternal+0x7e00>
   28ef5:	mov    (%r12),%rcx
   28ef9:	mov    0x8(%r12),%r8
   28efe:	sub    $0x8,%rsp
   28f02:	mov    %r11d,-0x220(%rbp)
   28f09:	xor    %esi,%esi
   28f0b:	mov    %r14,%rdi
   28f0e:	mov    %r10,-0x210(%rbp)
   28f15:	mov    $0x2,%r9d
   28f1b:	mov    $0x3,%edx
   28f20:	push   %rax
   28f21:	call   469a0 <JS_EvalObject>
   28f26:	mov    -0x210(%rbp),%r10
   28f2d:	mov    -0x220(%rbp),%r11d
   28f34:	mov    %rax,-0x130(%rbp)
   28f3b:	mov    %rdx,-0x128(%rbp)
   28f42:	mov    %rax,-0x198(%rbp)
   28f49:	mov    %rdx,-0x188(%rbp)
   28f50:	pop    %rcx
   28f51:	pop    %rsi
   28f52:	test   %r11d,%r11d
   28f55:	je     2d721 <JS_CallInternal+0x6ed1>
   28f5b:	mov    %r11d,%ecx
   28f5e:	mov    %rbx,-0x210(%rbp)
   28f65:	mov    %r12,%rbx
   28f68:	shl    $0x4,%rcx
   28f6c:	mov    %r13,-0x220(%rbp)
   28f73:	mov    %r10,%r13
   28f76:	mov    %r12,-0x230(%rbp)
   28f7d:	add    %rcx,%r12
   28f80:	jmp    28fad <JS_CallInternal+0x275d>
   28f82:	nopl   0x0(%rax,%rax,1)
   28f8a:	data16 cs nopw 0x0(%rax,%rax,1)
   28f95:	data16 cs nopw 0x0(%rax,%rax,1)
   28fa0:	add    $0x10,%rbx
   28fa4:	cmp    %r12,%rbx
   28fa7:	je     2d709 <JS_CallInternal+0x6eb9>
   28fad:	mov    0x8(%rbx),%rdx
   28fb1:	cmp    $0xfffffff6,%edx
   28fb4:	jbe    28fa0 <JS_CallInternal+0x2750>
   28fb6:	mov    (%rbx),%rsi
   28fb9:	mov    -0x4(%rsi),%eax
   28fbc:	sub    $0x1,%eax
   28fbf:	mov    %eax,-0x4(%rsi)
   28fc2:	test   %eax,%eax
   28fc4:	jg     28fa0 <JS_CallInternal+0x2750>
   28fc6:	mov    0x10(%r14),%rdi
   28fca:	call   1f560 <__JS_FreeValueRT>
   28fcf:	jmp    28fa0 <JS_CallInternal+0x2750>
   28fd1:	endbr64
   28fd5:	movzwl 0x0(%r13),%ecx
   28fda:	mov    %rbx,%r12
   28fdd:	lea    0x4(%r13),%r10
   28fe1:	movzwl 0x2(%r13),%edx
   28fe6:	mov    $0x1,%r8d
   28fec:	mov    %r10,-0x188(%rbp)
   28ff3:	mov    %rcx,%rax
   28ff6:	mov    %ecx,-0x1f0(%rbp)
   28ffc:	mov    0x178(%r14),%rcx
   29003:	shl    $0x4,%rax
   29007:	mov    %dx,-0x198(%rbp)
   2900e:	mov    0x170(%r14),%rdx
   29015:	sub    %rax,%r12
   29018:	mov    %rax,-0x210(%rbp)
   2901f:	mov    -0x160(%rbp),%rax
   29026:	mov    -0x10(%r12),%rdi
   2902b:	mov    %r10,0x30(%rax)
   2902f:	mov    -0x8(%r12),%rax
   29034:	mov    %rdi,-0x220(%rbp)
   2903b:	mov    %rax,%rsi
   2903e:	mov    %rax,-0x230(%rbp)
   29045:	call   1cc20 <js_strict_eq2.isra.0>
   2904a:	mov    -0x188(%rbp),%r10
   29051:	test   %eax,%eax
   29053:	je     2e4f7 <JS_CallInternal+0x7ca7>
   29059:	movzwl -0x198(%rbp),%eax
   29060:	mov    -0x1f0(%rbp),%r9d
   29067:	sub    $0x2,%eax
   2906a:	test   %r9d,%r9d
   2906d:	je     2e4ea <JS_CallInternal+0x7c9a>
   29073:	mov    (%r12),%rcx
   29077:	mov    0x8(%r12),%r8
   2907c:	sub    $0x8,%rsp
   29080:	mov    %r10,-0x220(%rbp)
   29087:	mov    %r14,%rdi
   2908a:	xor    %esi,%esi
   2908c:	push   %rax
   2908d:	mov    $0x2,%r9d
   29093:	mov    $0x3,%edx
   29098:	call   469a0 <JS_EvalObject>
   2909d:	mov    -0x220(%rbp),%r10
   290a4:	mov    %rax,-0x130(%rbp)
   290ab:	mov    %rdx,-0x128(%rbp)
   290b2:	mov    %rax,-0x198(%rbp)
   290b9:	mov    %rdx,-0x188(%rbp)
   290c0:	pop    %rdi
   290c1:	pop    %r8
   290c3:	cmpl   $0x6,-0x188(%rbp)
   290ca:	je     275b0 <JS_CallInternal+0xd60>
   290d0:	mov    -0x210(%rbp),%rcx
   290d7:	lea    -0x10(%r12),%rax
   290dc:	mov    %r13,-0x210(%rbp)
   290e3:	mov    %rbx,%r13
   290e6:	lea    (%rcx,%r12,1),%rbx
   290ea:	mov    %rax,%r12
   290ed:	jmp    2910d <JS_CallInternal+0x28bd>
   290ef:	nopw   0x0(%rax,%rax,1)
   290f5:	data16 cs nopw 0x0(%rax,%rax,1)
   29100:	add    $0x10,%r12
   29104:	cmp    %r12,%rbx
   29107:	je     2d8ba <JS_CallInternal+0x706a>
   2910d:	mov    0x8(%r12),%rdx
   29112:	cmp    $0xfffffff6,%edx
   29115:	jbe    29100 <JS_CallInternal+0x28b0>
   29117:	mov    (%r12),%rcx
   2911b:	mov    -0x4(%rcx),%eax
   2911e:	sub    $0x1,%eax
   29121:	mov    %eax,-0x4(%rcx)
   29124:	test   %eax,%eax
   29126:	jg     29100 <JS_CallInternal+0x28b0>
   29128:	mov    0x10(%r14),%rdi
   2912c:	mov    %rcx,%rsi
   2912f:	call   1f560 <__JS_FreeValueRT>
   29134:	jmp    29100 <JS_CallInternal+0x28b0>
   29136:	endbr64
   2913a:	movzbl 0x4(%r13),%eax
   2913f:	mov    0x0(%r13),%esi
   29143:	lea    0x5(%r13),%r10
   29147:	cmp    $0x4,%al
   29149:	ja     2ef71 <JS_CallInternal+0x8721>
   2914f:	lea    0xbe0fa(%rip),%rdx        # e7250 <qjsc_repl_size+0x524>
   29156:	movslq (%rdx,%rax,4),%rax
   2915a:	add    %rdx,%rax
   2915d:	notrack jmp *%rax
   29160:	lea    0xb7c31(%rip),%rsi        # e0d98 <_IO_stdin_used+0x3d98>
   29167:	mov    %r14,%rdi
   2916a:	xor    %eax,%eax
   2916c:	mov    %r10,-0x1f0(%rbp)
   29173:	call   37c60 <JS_ThrowReferenceError>
   29178:	mov    -0x1f0(%rbp),%r10
   2917f:	jmp    275b0 <JS_CallInternal+0xd60>
   29184:	lea    0xb4332(%rip),%rdx        # dd4bd <_IO_stdin_used+0x4bd>
   2918b:	test   %esi,%esi
   2918d:	jne    30d58 <JS_CallInternal+0xa508>
   29193:	lea    0xb437f(%rip),%rsi        # dd519 <_IO_stdin_used+0x519>
   2919a:	mov    %r14,%rdi
   2919d:	xor    %eax,%eax
   2919f:	mov    %r10,-0x1f0(%rbp)
   291a6:	call   37c60 <JS_ThrowReferenceError>
   291ab:	mov    -0x1f0(%rbp),%r10
   291b2:	jmp    275b0 <JS_CallInternal+0xd60>
   291b7:	mov    0x10(%r14),%rdi
   291bb:	mov    %esi,%edx
   291bd:	lea    -0x80(%rbp),%rsi
   291c1:	mov    %r10,-0x1f0(%rbp)
   291c8:	call   19310 <JS_AtomGetStrRT.constprop.0>
   291cd:	lea    0xb432f(%rip),%rsi        # dd503 <_IO_stdin_used+0x503>
   291d4:	mov    %r14,%rdi
   291d7:	mov    %rax,%rdx
   291da:	xor    %eax,%eax
   291dc:	call   35920 <JS_ThrowSyntaxError>
   291e1:	mov    -0x1f0(%rbp),%r10
   291e8:	jmp    275b0 <JS_CallInternal+0xd60>
   291ed:	mov    %r14,%rdi
   291f0:	mov    %r10,-0x1f0(%rbp)
   291f7:	call   370d0 <JS_ThrowTypeErrorReadOnly.part.0>
   291fc:	mov    -0x1f0(%rbp),%r10
   29203:	jmp    275b0 <JS_CallInternal+0xd60>
   29208:	lea    0xb7bb1(%rip),%rsi        # e0dc0 <_IO_stdin_used+0x3dc0>
   2920f:	mov    %r14,%rdi
   29212:	xor    %eax,%eax
   29214:	mov    %r10,-0x1f0(%rbp)
   2921b:	call   35d70 <JS_ThrowTypeError>
   29220:	mov    -0x1f0(%rbp),%r10
   29227:	jmp    275b0 <JS_CallInternal+0xd60>
   2922c:	endbr64
   29230:	mov    -0x10(%rbx),%rsi
   29234:	mov    -0x8(%rbx),%rdx
   29238:	mov    %r14,%rdi
   2923b:	sub    $0x10,%rbx
   2923f:	call   25f70 <JS_Throw>
   29244:	mov    %r13,%r10
   29247:	jmp    275b0 <JS_CallInternal+0xd60>
   2924c:	endbr64
   29250:	mov    -0x10(%rbx),%rcx
   29254:	mov    -0x20(%rbx),%rsi
   29258:	lea    -0x20(%rbx),%r9
   2925c:	mov    %r14,%rdi
   2925f:	mov    -0x18(%rbx),%rdx
   29263:	mov    -0x8(%rbx),%r8
   29267:	mov    %r9,-0x1f0(%rbp)
   2926e:	lea    -0x10(%rbx),%r12
   29272:	call   4f7b0 <JS_AddBrand>
   29277:	mov    -0x1f0(%rbp),%r9
   2927e:	cmp    $0xffffffff,%eax
   29281:	je     31245 <JS_CallInternal+0xa9f5>
   29287:	mov    0x8(%r9),%rax
   2928b:	cmp    $0xfffffff6,%eax
   2928e:	jbe    292a5 <JS_CallInternal+0x2a55>
   29290:	mov    -0x20(%rbx),%rcx
   29294:	mov    -0x4(%rcx),%ebx
   29297:	lea    -0x1(%rbx),%edx
   2929a:	mov    %edx,-0x4(%rcx)
   2929d:	test   %edx,%edx
   2929f:	jle    2f429 <JS_CallInternal+0x8bd9>
   292a5:	mov    0x8(%r12),%rax
   292aa:	cmp    $0xfffffff6,%eax
   292ad:	jbe    292c4 <JS_CallInternal+0x2a74>
   292af:	mov    (%r12),%rcx
   292b3:	mov    -0x4(%rcx),%ebx
   292b6:	lea    -0x1(%rbx),%edx
   292b9:	mov    %edx,-0x4(%rcx)
   292bc:	test   %edx,%edx
   292be:	jle    2f44b <JS_CallInternal+0x8bfb>
   292c4:	movzbl 0x0(%r13),%eax
   292c9:	mov    %r9,%rbx
   292cc:	add    $0x1,%r13
   292d0:	mov    %rax,%r12
   292d3:	mov    (%r15,%rax,8),%rax
   292d7:	jmp    *%rax
   292d9:	endbr64
   292dd:	mov    -0x10(%rbx),%rcx
   292e1:	mov    -0x20(%rbx),%rsi
   292e5:	mov    %r14,%rdi
   292e8:	mov    -0x18(%rbx),%rdx
   292ec:	mov    -0x8(%rbx),%r8
   292f0:	call   36120 <JS_CheckBrand>
   292f5:	cmp    $0xffffffff,%eax
   292f8:	je     31229 <JS_CallInternal+0xa9d9>
   292fe:	test   %eax,%eax
   29300:	je     31212 <JS_CallInternal+0xa9c2>
   29306:	movzbl 0x0(%r13),%eax
   2930b:	add    $0x1,%r13
   2930f:	mov    %rax,%r12
   29312:	mov    (%r15,%rax,8),%rax
   29316:	jmp    *%rax
   29318:	endbr64
   2931c:	mov    -0x160(%rbp),%rax
   29323:	mov    %r13,0x30(%rax)
   29327:	cmpl   $0x3,-0x1a0(%rbp)
   2932e:	je     30e9e <JS_CallInternal+0xa64e>
   29334:	mov    -0x148(%rbp),%rax
   2933b:	mov    -0x1b8(%rbp),%rdx
   29342:	mov    %r14,%rdi
   29345:	mov    %rax,%rsi
   29348:	mov    %rax,-0x1c0(%rbp)
   2934f:	mov    %rdx,-0x1b8(%rbp)
   29356:	call   26060 <JS_GetPrototype>
   2935b:	mov    %rax,%rsi
   2935e:	mov    %rdx,%r12
   29361:	cmp    $0x6,%edx
   29364:	je     2fa83 <JS_CallInternal+0x9233>
   2936a:	mov    -0x1a0(%rbp),%rdx
   29371:	mov    -0x1b0(%rbp),%rax
   29378:	push   $0x2
   2937a:	mov    %r14,%rdi
   2937d:	push   -0x178(%rbp)
   29383:	mov    -0x164(%rbp),%r9d
   2938a:	mov    %rdx,%r8
   2938d:	mov    %rax,%rcx
   29390:	mov    %r12,%rdx
   29393:	mov    %rsi,-0x1f0(%rbp)
   2939a:	call   9d720 <JS_CallConstructorInternal>
   2939f:	pop    %r10
   293a1:	pop    %r11
   293a3:	mov    %rax,%r8
   293a6:	mov    %rdx,%rcx
   293a9:	cmp    $0xfffffff6,%r12d
   293ad:	jbe    293c7 <JS_CallInternal+0x2b77>
   293af:	mov    -0x1f0(%rbp),%rsi
   293b6:	mov    -0x4(%rsi),%eax
   293b9:	sub    $0x1,%eax
   293bc:	mov    %eax,-0x4(%rsi)
   293bf:	test   %eax,%eax
   293c1:	jle    2f670 <JS_CallInternal+0x8e20>
   293c7:	mov    %r13,%r10
   293ca:	cmp    $0x6,%ecx
   293cd:	je     275b0 <JS_CallInternal+0xd60>
   293d3:	mov    %r8,(%rbx)
   293d6:	add    $0x1,%r13
   293da:	add    $0x10,%rbx
   293de:	mov    %rcx,-0x8(%rbx)
   293e2:	movzbl -0x1(%r13),%eax
   293e7:	mov    %rax,%r12
   293ea:	mov    (%r15,%rax,8),%rax
   293ee:	jmp    *%rax
   293f0:	endbr64
   293f4:	cmpl   $0x3,-0x1a0(%rbp)
   293fb:	je     30e9e <JS_CallInternal+0xa64e>
   29401:	movzbl 0x0(%r13),%eax
   29406:	add    $0x1,%r13
   2940a:	mov    %rax,%r12
   2940d:	mov    (%r15,%rax,8),%rax
   29411:	jmp    *%rax
   29413:	endbr64
   29417:	mov    -0x8(%rbx),%rax
   2941b:	cmp    $0xffffffff,%eax
   2941e:	je     2e44f <JS_CallInternal+0x7bff>
   29424:	cmp    $0x3,%eax
   29427:	jne    315b5 <JS_CallInternal+0xad65>
   2942d:	movq   $0x1,(%rbx)
   29434:	movq   $0x1,0x8(%rbx)
   2943c:	movzbl 0x0(%r13),%eax
   29441:	add    $0x10,%rbx
   29445:	add    $0x1,%r13
   29449:	mov    %rax,%r12
   2944c:	mov    (%r15,%rax,8),%rax
   29450:	jmp    *%rax
   29452:	endbr64
   29456:	movq   $0x3,-0x188(%rbp)
   29461:	movq   $0x0,-0x198(%rbp)
   2946c:	jmp    2737c <JS_CallInternal+0xb2c>
   29471:	endbr64
   29475:	lea    0x1(%r13),%r10
   29479:	cmpb   $0x6,0x0(%r13)
   2947e:	ja     125fc <JS_CallInternal.cold+0x1f>
   29484:	movzbl 0x0(%r13),%eax
   29489:	lea    0xbddd4(%rip),%rdx        # e7264 <qjsc_repl_size+0x538>
   29490:	movslq (%rdx,%rax,4),%rax
   29494:	add    %rdx,%rax
   29497:	notrack jmp *%rax
   2949a:	xor    %esi,%esi
   2949c:	mov    $0x1,%ecx
   294a1:	mov    $0x2,%edx
   294a6:	mov    %r14,%rdi
   294a9:	mov    %r10,-0x1f0(%rbp)
   294b0:	lea    0x10(%rbx),%rbx
   294b4:	call   4d5f0 <JS_NewObjectProtoClass>
   294b9:	mov    -0x1f0(%rbp),%r10
   294c0:	mov    %rdx,-0x8(%rbx)
   294c4:	cmpl   $0x6,-0x8(%rbx)
   294c8:	mov    %rax,-0x10(%rbx)
   294cc:	je     275b0 <JS_CallInternal+0xd60>
   294d2:	movzbl 0x1(%r13),%eax
   294d7:	add    $0x2,%r13
   294db:	mov    %rax,%r12
   294de:	mov    (%r15,%rax,8),%rax
   294e2:	jmp    *%rax
   294e4:	mov    -0x1e0(%rbp),%rax
   294eb:	mov    0x38(%rax),%rax
   294ef:	test   %rax,%rax
   294f2:	je     30ee3 <JS_CallInternal+0xa693>
   294f8:	addl   $0x1,-0x4(%rax)
   294fc:	add    $0x10,%rbx
   29500:	mov    %rax,-0x10(%rbx)
   29504:	movq   $0xffffffffffffffff,-0x8(%rbx)
   2950c:	jmp    294d2 <JS_CallInternal+0x2c82>
   2950e:	lea    0x10(%rbx),%rax
   29512:	cmpl   $0xfffffff6,-0x1a0(%rbp)
   29519:	jbe    29526 <JS_CallInternal+0x2cd6>
   2951b:	mov    -0x1b0(%rbp),%rcx
   29522:	addl   $0x1,-0x4(%rcx)
   29526:	mov    -0x1b0(%rbp),%rcx
   2952d:	mov    %rcx,(%rbx)
   29530:	mov    -0x1a0(%rbp),%rcx
   29537:	mov    %rcx,0x8(%rbx)
   2953b:	mov    %rax,%rbx
   2953e:	jmp    294d2 <JS_CallInternal+0x2c82>
   29540:	xor    %esi,%esi
   29542:	mov    %r14,%rdi
   29545:	lea    0x10(%rbx),%r12
   29549:	call   26700 <JS_GetScriptOrModuleName>
   2954e:	mov    %eax,%edx
   29550:	test   %edx,%edx
   29552:	je     30938 <JS_CallInternal+0xa0e8>
   29558:	mov    0x1b8(%r14),%rax
   2955f:	lea    0x1b0(%r14),%rcx
   29566:	cmp    %rcx,%rax
   29569:	jne    2957d <JS_CallInternal+0x2d2d>
   2956b:	jmp    30901 <JS_CallInternal+0xa0b1>
   29570:	mov    0x8(%rax),%rax
   29574:	cmp    %rcx,%rax
   29577:	je     30c38 <JS_CallInternal+0xa3e8>
   2957d:	cmp    -0x8(%rax),%edx
   29580:	jne    29570 <JS_CallInternal+0x2d20>
   29582:	sub    $0x18,%rax
   29586:	cmp    $0xf2,%edx
   2958c:	jg     30c46 <JS_CallInternal+0xa3f6>
   29592:	mov    %rax,%rsi
   29595:	mov    %r14,%rdi
   29598:	mov    %r10,-0x1f0(%rbp)
   2959f:	call   267d0 <JS_GetImportMeta>
   295a4:	mov    -0x1f0(%rbp),%r10
   295ab:	cmp    $0x6,%edx
   295ae:	mov    %rax,(%rbx)
   295b1:	mov    %rdx,0x8(%rbx)
   295b5:	mov    %r12,%rbx
   295b8:	jne    294d2 <JS_CallInternal+0x2c82>
   295be:	mov    %r12,%rbx
   295c1:	jmp    275b0 <JS_CallInternal+0xd60>
   295c6:	mov    -0x150(%rbp),%rax
   295cd:	mov    -0x160(%rbp),%rcx
   295d4:	mov    %r14,%rdi
   295d7:	mov    %r10,-0x1f0(%rbp)
   295de:	mov    -0x178(%rbp),%rdx
   295e5:	lea    0x10(%rbx),%rbx
   295e9:	movzwl 0x38(%rax),%r8d
   295ee:	mov    -0x164(%rbp),%eax
   295f4:	cmp    %eax,%r8d
   295f7:	mov    %eax,%esi
   295f9:	cmovg  %eax,%r8d
   295fd:	call   4c950 <js_build_mapped_arguments>
   29602:	mov    -0x1f0(%rbp),%r10
   29609:	mov    %rdx,-0x8(%rbx)
   2960d:	cmpl   $0x6,-0x8(%rbx)
   29611:	mov    %rax,-0x10(%rbx)
   29615:	jne    294d2 <JS_CallInternal+0x2c82>
   2961b:	jmp    275b0 <JS_CallInternal+0xd60>
   29620:	lea    0x10(%rbx),%rax
   29624:	mov    0x158(%r14),%rdx
   2962b:	movq   $0x0,-0xa8(%rbp)
   29636:	mov    %rax,-0x1f0(%rbp)
   2963d:	mov    -0x164(%rbp),%eax
   29643:	mov    %rax,-0xb0(%rbp)
   2964a:	mov    0x150(%r14),%rax
   29651:	cmp    $0xfffffff6,%edx
   29654:	jbe    2965a <JS_CallInternal+0x2e0a>
   29656:	addl   $0x1,-0x4(%rax)
   2965a:	mov    %rax,-0xa0(%rbp)
   29661:	mov    0x160(%r14),%rax
   29668:	cmpl   $0xfffffff6,0x168(%r14)
   29670:	mov    %rdx,-0x98(%rbp)
   29677:	mov    %rax,-0x90(%rbp)
   2967e:	jbe    29684 <JS_CallInternal+0x2e34>
   29680:	addl   $0x2,-0x4(%rax)
   29684:	mov    0x38(%r14),%rsi
   29688:	lea    -0xb0(%rbp),%rcx
   2968f:	mov    $0x8,%edx
   29694:	mov    %r14,%rdi
   29697:	mov    %r10,-0x210(%rbp)
   2969e:	addl   $0x1,-0x4(%rsi)
   296a2:	mov    %rax,-0x88(%rbp)
   296a9:	call   4c530 <JS_NewObjectFromShape>
   296ae:	mov    -0x210(%rbp),%r10
   296b5:	cmp    $0x6,%edx
   296b8:	mov    %rax,%rcx
   296bb:	mov    %rdx,%r12
   296be:	je     311c5 <JS_CallInternal+0xa975>
   296c4:	mov    -0x164(%rbp),%eax
   296ca:	test   %eax,%eax
   296cc:	jg     30dcf <JS_CallInternal+0xa57f>
   296d2:	movq   $0x0,0x30(%rcx)
   296da:	mov    %eax,0x38(%rcx)
   296dd:	mov    %rcx,(%rbx)
   296e0:	mov    %rdx,0x8(%rbx)
   296e4:	mov    -0x1f0(%rbp),%rbx
   296eb:	jmp    294d2 <JS_CallInternal+0x2c82>
   296f0:	mov    -0x160(%rbp),%rsi
   296f7:	lea    0x10(%rbx),%rcx
   296fb:	mov    0x10(%rsi),%rdx
   296ff:	mov    0x8(%rsi),%rax
   29703:	cmp    $0xfffffff6,%edx
   29706:	jbe    2970c <JS_CallInternal+0x2ebc>
   29708:	addl   $0x1,-0x4(%rax)
   2970c:	mov    %rax,(%rbx)
   2970f:	mov    %rdx,0x8(%rbx)
   29713:	mov    %rcx,%rbx
   29716:	jmp    294d2 <JS_CallInternal+0x2c82>
   2971b:	endbr64
   2971f:	mov    -0x28(%rbx),%rdx
   29723:	mov    -0x30(%rbx),%rcx
   29727:	mov    -0x20(%rbx),%rax
   2972b:	mov    -0x18(%rbx),%rsi
   2972f:	cmp    $0xffffffff,%edx
   29732:	jne    29788 <JS_CallInternal+0x2f38>
   29734:	cmpw   $0x1a,0x12(%rcx)
   29739:	jne    29788 <JS_CallInternal+0x2f38>
   2973b:	test   %esi,%esi
   2973d:	jne    2e254 <JS_CallInternal+0x7a04>
   29743:	cmp    0x38(%rcx),%eax
   29746:	jae    297b7 <JS_CallInternal+0x2f67>
   29748:	mov    -0x8(%rbx),%r9d
   2974c:	test   %r9d,%r9d
   2974f:	jne    297b7 <JS_CallInternal+0x2f67>
   29751:	mov    -0x10(%rbx),%rdi
   29755:	mov    0x30(%rcx),%rsi
   29759:	mov    %eax,%eax
   2975b:	mov    %edi,(%rsi,%rax,4)
   2975e:	mov    -0x4(%rcx),%eax
   29761:	sub    $0x1,%eax
   29764:	mov    %eax,-0x4(%rcx)
   29767:	test   %eax,%eax
   29769:	jle    3191d <JS_CallInternal+0xb0cd>
   2976f:	movzbl 0x0(%r13),%eax
   29774:	sub    $0x30,%rbx
   29778:	add    $0x1,%r13
   2977c:	mov    %rax,%r12
   2977f:	mov    (%r15,%rax,8),%rax
   29783:	jmp    *%rax
   29785:	nopl   (%rax)
   29788:	mov    -0x150(%rbp),%rdi
   2978f:	mov    $0x46,%edx
   29794:	mov    %r13,%rsi
   29797:	call   14dd0 <typed_deopt>
   2979c:	cmpl   $0xffffffff,-0x28(%rbx)
   297a0:	jne    2d90e <JS_CallInternal+0x70be>
   297a6:	mov    -0x18(%rbx),%r11d
   297aa:	test   %r11d,%r11d
   297ad:	jne    2e254 <JS_CallInternal+0x7a04>
   297b3:	mov    -0x20(%rbx),%rax
   297b7:	mov    -0x30(%rbx),%rdx
   297bb:	cmpw   $0x2,0x12(%rdx)
   297c0:	jne    2d904 <JS_CallInternal+0x70b4>
   297c6:	mov    0x38(%rdx),%ecx
   297c9:	cmp    %ecx,%eax
   297cb:	jae    2e88d <JS_CallInternal+0x803d>
   297d1:	mov    %eax,%eax
   297d3:	movdqu -0x10(%rbx),%xmm0
   297d8:	shl    $0x4,%rax
   297dc:	add    0x30(%rdx),%rax
   297e0:	mov    0x8(%rax),%rdx
   297e4:	mov    (%rax),%rcx
   297e7:	movups %xmm0,(%rax)
   297ea:	cmp    $0xfffffff6,%edx
   297ed:	jbe    29800 <JS_CallInternal+0x2fb0>
   297ef:	mov    -0x4(%rcx),%eax
   297f2:	sub    $0x1,%eax
   297f5:	mov    %eax,-0x4(%rcx)
   297f8:	test   %eax,%eax
   297fa:	jle    2e868 <JS_CallInternal+0x8018>
   29800:	mov    -0x28(%rbx),%rax
   29804:	sub    $0x30,%rbx
   29808:	cmp    $0xfffffff6,%eax
   2980b:	jbe    29821 <JS_CallInternal+0x2fd1>
   2980d:	mov    (%rbx),%rcx
   29810:	mov    -0x4(%rcx),%esi
   29813:	lea    -0x1(%rsi),%edx
   29816:	mov    %edx,-0x4(%rcx)
   29819:	test   %edx,%edx
   2981b:	jle    2e879 <JS_CallInternal+0x8029>
   29821:	movzbl 0x0(%r13),%eax
   29826:	add    $0x1,%r13
   2982a:	mov    %rax,%r12
   2982d:	mov    (%r15,%rax,8),%rax
   29831:	jmp    *%rax
   29833:	endbr64
   29837:	mov    -0x28(%rbx),%rdx
   2983b:	mov    -0x30(%rbx),%rcx
   2983f:	mov    -0x20(%rbx),%rax
   29843:	mov    -0x18(%rbx),%rsi
   29847:	cmp    $0xffffffff,%edx
   2984a:	jne    29788 <JS_CallInternal+0x2f38>
   29850:	cmpw   $0x17,0x12(%rcx)
   29855:	jne    29788 <JS_CallInternal+0x2f38>
   2985b:	test   %esi,%esi
   2985d:	jne    2e254 <JS_CallInternal+0x7a04>
   29863:	cmp    0x38(%rcx),%eax
   29866:	jae    297b7 <JS_CallInternal+0x2f67>
   2986c:	mov    -0x8(%rbx),%r10d
   29870:	test   %r10d,%r10d
   29873:	jne    297b7 <JS_CallInternal+0x2f67>
   29879:	mov    -0x10(%rbx),%rdi
   2987d:	mov    0x30(%rcx),%rsi
   29881:	mov    %eax,%eax
   29883:	mov    %dil,(%rsi,%rax,1)
   29887:	mov    -0x4(%rcx),%eax
   2988a:	sub    $0x1,%eax
   2988d:	mov    %eax,-0x4(%rcx)
   29890:	test   %eax,%eax
   29892:	jle    31c66 <JS_CallInternal+0xb416>
   29898:	movzbl 0x0(%r13),%eax
   2989d:	sub    $0x30,%rbx
   298a1:	add    $0x1,%r13
   298a5:	mov    %rax,%r12
   298a8:	mov    (%r15,%rax,8),%rax
   298ac:	jmp    *%rax
   298ae:	xchg   %ax,%ax
   298b0:	endbr64
   298b4:	mov    -0x160(%rbp),%rax
   298bb:	mov    -0x10(%rbx),%rsi
   298bf:	mov    %r14,%rdi
   298c2:	mov    -0x8(%rbx),%rdx
   298c6:	mov    %r13,0x30(%rax)
   298ca:	lea    -0x10(%rbx),%rax
   298ce:	mov    %rax,-0x220(%rbp)
   298d5:	call   48d30 <JS_ValueToAtom>
   298da:	mov    %eax,%r12d
   298dd:	test   %r12d,%r12d
   298e0:	je     30229 <JS_CallInternal+0x99d9>
   298e6:	sub    $0x8,%rsp
   298ea:	lea    -0x30(%rbx),%r11
   298ee:	lea    -0x20(%rbx),%rax
   298f2:	mov    -0x30(%rbx),%r8
   298f6:	mov    -0x28(%rbx),%r9
   298fa:	mov    -0x20(%rbx),%rsi
   298fe:	mov    %r12d,%ecx
   29901:	mov    %r14,%rdi
   29904:	mov    %r11,-0x200(%rbp)
   2990b:	mov    -0x18(%rbx),%rdx
   2990f:	mov    %rax,-0x1f0(%rbp)
   29916:	push   $0x0
   29918:	call   31d10 <JS_GetPropertyInternal>
   2991d:	cmp    $0xf2,%r12d
   29924:	mov    -0x200(%rbp),%r11
   2992b:	mov    %rax,-0x230(%rbp)
   29932:	mov    %rdx,-0x210(%rbp)
   29939:	pop    %rax
   2993a:	pop    %rdx
   2993b:	jg     2e7c1 <JS_CallInternal+0x7f71>
   29941:	mov    %r13,%r10
   29944:	cmpl   $0x6,-0x210(%rbp)
   2994b:	je     275b0 <JS_CallInternal+0xd60>
   29951:	mov    -0x220(%rbp),%rcx
   29958:	mov    0x8(%rcx),%rax
   2995c:	cmp    $0xfffffff6,%eax
   2995f:	jbe    29975 <JS_CallInternal+0x3125>
   29961:	mov    (%rcx),%rcx
   29964:	mov    -0x4(%rcx),%esi
   29967:	lea    -0x1(%rsi),%edx
   2996a:	mov    %edx,-0x4(%rcx)
   2996d:	test   %edx,%edx
   2996f:	jle    306f3 <JS_CallInternal+0x9ea3>
   29975:	mov    -0x1f0(%rbp),%rcx
   2997c:	mov    0x8(%rcx),%rax
   29980:	cmp    $0xfffffff6,%eax
   29983:	jbe    29999 <JS_CallInternal+0x3149>
   29985:	mov    (%rcx),%rcx
   29988:	mov    -0x4(%rcx),%esi
   2998b:	lea    -0x1(%rsi),%edx
   2998e:	mov    %edx,-0x4(%rcx)
   29991:	test   %edx,%edx
   29993:	jle    30231 <JS_CallInternal+0x99e1>
   29999:	mov    0x8(%r11),%rax
   2999d:	cmp    $0xfffffff6,%eax
   299a0:	jbe    299b6 <JS_CallInternal+0x3166>
   299a2:	mov    (%r11),%rcx
   299a5:	mov    -0x4(%rcx),%edx
   299a8:	sub    $0x1,%edx
   299ab:	mov    %edx,-0x4(%rcx)
   299ae:	test   %edx,%edx
   299b0:	jle    30253 <JS_CallInternal+0x9a03>
   299b6:	mov    -0x230(%rbp),%rax
   299bd:	add    $0x1,%r13
   299c1:	mov    %rax,-0x30(%rbx)
   299c5:	mov    -0x210(%rbp),%rax
   299cc:	mov    %rax,-0x28(%rbx)
   299d0:	movzbl -0x1(%r13),%eax
   299d5:	mov    -0x1f0(%rbp),%rbx
   299dc:	mov    %rax,%r12
   299df:	mov    (%r15,%rax,8),%rax
   299e3:	jmp    *%rax
   299e5:	endbr64
   299e9:	mov    0x58(%r14),%rax
   299ed:	mov    $0x1,%ecx
   299f2:	mov    %r14,%rdi
   299f5:	mov    0x10(%rax),%rsi
   299f9:	mov    0x18(%rax),%rdx
   299fd:	call   4d5f0 <JS_NewObjectProtoClass>
   29a02:	mov    %rax,(%rbx)
   29a05:	mov    %rdx,0x8(%rbx)
   29a09:	cmpl   $0x6,0x8(%rbx)
   29a0d:	je     2fa8b <JS_CallInternal+0x923b>
   29a13:	movzbl 0x0(%r13),%eax
   29a18:	add    $0x10,%rbx
   29a1c:	add    $0x1,%r13
   29a20:	mov    %rax,%r12
   29a23:	mov    (%r15,%rax,8),%rax
   29a27:	jmp    *%rax
   29a29:	endbr64
   29a2d:	movq   $0x1,(%rbx)
   29a34:	add    $0x1,%r13
   29a38:	add    $0x10,%rbx
   29a3c:	movq   $0x1,-0x8(%rbx)
   29a44:	movzbl -0x1(%r13),%eax
   29a49:	mov    %rax,%r12
   29a4c:	mov    (%r15,%rax,8),%rax
   29a50:	jmp    *%rax
   29a52:	endbr64
   29a56:	movq   $0x0,(%rbx)
   29a5d:	add    $0x1,%r13
   29a61:	add    $0x10,%rbx
   29a65:	movq   $0x1,-0x8(%rbx)
   29a6d:	movzbl -0x1(%r13),%eax
   29a72:	mov    %rax,%r12
   29a75:	mov    (%r15,%rax,8),%rax
   29a79:	jmp    *%rax
   29a7b:	endbr64
   29a7f:	mov    -0x150(%rbp),%rax
   29a86:	testb  $0x1,0x10(%rax)
   29a8a:	jne    29a99 <JS_CallInternal+0x3249>
   29a8c:	cmpl   $0xffffffff,-0x1a8(%rbp)
   29a93:	jne    30af1 <JS_CallInternal+0xa2a1>
   29a99:	cmpl   $0xfffffff6,-0x1a8(%rbp)
   29aa0:	jbe    29aad <JS_CallInternal+0x325d>
   29aa2:	mov    -0x1d0(%rbp),%rax
   29aa9:	addl   $0x1,-0x4(%rax)
   29aad:	mov    -0x1a8(%rbp),%rax
   29ab4:	mov    -0x1d0(%rbp),%rdx
   29abb:	mov    %rdx,(%rbx)
   29abe:	add    $0x1,%r13
   29ac2:	add    $0x10,%rbx
   29ac6:	mov    %rax,-0x8(%rbx)
   29aca:	movzbl -0x1(%r13),%eax
   29acf:	mov    %rax,%r12
   29ad2:	mov    (%r15,%rax,8),%rax
   29ad6:	jmp    *%rax
   29ad8:	endbr64
   29adc:	movq   $0x0,(%rbx)
   29ae3:	add    $0x1,%r13
   29ae7:	add    $0x10,%rbx
   29aeb:	movq   $0x2,-0x8(%rbx)
   29af3:	movzbl -0x1(%r13),%eax
   29af8:	mov    %rax,%r12
   29afb:	mov    (%r15,%rax,8),%rax
   29aff:	jmp    *%rax
   29b01:	endbr64
   29b05:	movq   $0x0,(%rbx)
   29b0c:	add    $0x1,%r13
   29b10:	add    $0x10,%rbx
   29b14:	movq   $0x3,-0x8(%rbx)
   29b1c:	movzbl -0x1(%r13),%eax
   29b21:	mov    %rax,%r12
   29b24:	mov    (%r15,%rax,8),%rax
   29b28:	jmp    *%rax
   29b2a:	endbr64
   29b2e:	mov    0x0(%r13),%esi
   29b32:	xor    %edx,%edx
   29b34:	mov    %r14,%rdi
   29b37:	add    $0x10,%rbx
   29b3b:	add    $0x5,%r13
   29b3f:	call   3d900 <__JS_AtomToValue>
   29b44:	mov    %rax,-0x10(%rbx)
   29b48:	mov    %rdx,-0x8(%rbx)
   29b4c:	movzbl -0x1(%r13),%eax
   29b51:	mov    %rax,%r12
   29b54:	mov    (%r15,%rax,8),%rax
   29b58:	jmp    *%rax
   29b5a:	endbr64
   29b5e:	mov    $0x1,%edx
   29b63:	mov    %r14,%rdi
   29b66:	add    $0x10,%rbx
   29b6a:	add    $0x1,%r13
   29b6e:	mov    $0x2f,%esi
   29b73:	call   3d900 <__JS_AtomToValue>
   29b78:	mov    %rax,-0x10(%rbx)
   29b7c:	mov    %rdx,-0x8(%rbx)
   29b80:	movzbl -0x1(%r13),%eax
   29b85:	mov    %rax,%r12
   29b88:	mov    (%r15,%rax,8),%rax
   29b8c:	jmp    *%rax
   29b8e:	endbr64
   29b92:	movzbl 0x0(%r13),%eax
   29b97:	mov    -0x150(%rbp),%rcx
   29b9e:	lea    0x1(%r13),%r10
   29ba2:	shl    $0x4,%rax
   29ba6:	add    0x50(%rcx),%rax
   29baa:	mov    (%rax),%rdx
   29bad:	mov    0x8(%rax),%rax
   29bb1:	cmp    $0xfffffff6,%eax
   29bb4:	jbe    29bba <JS_CallInternal+0x336a>
   29bb6:	addl   $0x1,-0x4(%rdx)
   29bba:	xchg   %rax,%rdx
   29bbc:	mov    -0x160(%rbp),%r8
   29bc3:	xor    %r9d,%r9d
   29bc6:	mov    %r14,%rdi
   29bc9:	mov    -0x190(%rbp),%rcx
   29bd0:	mov    %rax,%rsi
   29bd3:	mov    %r10,-0x1f0(%rbp)
   29bda:	call   513a0 <js_closure>
   29bdf:	mov    -0x1f0(%rbp),%r10
   29be6:	mov    %rdx,0x8(%rbx)
   29bea:	cmpl   $0x6,0x8(%rbx)
   29bee:	mov    %rax,(%rbx)
   29bf1:	je     2fb39 <JS_CallInternal+0x92e9>
   29bf7:	movzbl 0x1(%r13),%eax
   29bfc:	add    $0x10,%rbx
   29c00:	add    $0x2,%r13
   29c04:	mov    %rax,%r12
   29c07:	mov    (%r15,%rax,8),%rax
   29c0b:	jmp    *%rax
   29c0d:	endbr64
   29c11:	mov    -0x150(%rbp),%rcx
   29c18:	movzbl 0x0(%r13),%eax
   29c1d:	shl    $0x4,%rax
   29c21:	add    0x50(%rcx),%rax
   29c25:	lea    0x10(%rbx),%rcx
   29c29:	mov    (%rax),%rdx
   29c2c:	mov    0x8(%rax),%rax
   29c30:	cmp    $0xfffffff6,%eax
   29c33:	jbe    29c39 <JS_CallInternal+0x33e9>
   29c35:	addl   $0x1,-0x4(%rdx)
   29c39:	mov    %rdx,(%rbx)
   29c3c:	add    $0x2,%r13
   29c40:	mov    %rax,0x8(%rbx)
   29c44:	movzbl -0x1(%r13),%eax
   29c49:	mov    %rcx,%rbx
   29c4c:	mov    %rax,%r12
   29c4f:	mov    (%r15,%rax,8),%rax
   29c53:	jmp    *%rax
   29c55:	endbr64
   29c59:	mov    -0x8(%rbx),%rcx
   29c5d:	mov    -0x18(%rbx),%rsi
   29c61:	mov    -0x20(%rbx),%rdx
   29c65:	mov    -0x10(%rbx),%rax
   29c69:	mov    %ecx,%edi
   29c6b:	or     %esi,%edi
   29c6d:	jne    3055a <JS_CallInternal+0x9d0a>
   29c73:	cmp    %eax,%edx
   29c75:	movq   $0x1,-0x18(%rbx)
   29c7d:	setg   %al
   29c80:	sub    $0x10,%rbx
   29c84:	movzbl %al,%eax
   29c87:	mov    %rax,-0x10(%rbx)
   29c8b:	movzbl 0x0(%r13),%eax
   29c90:	add    $0x1,%r13
   29c94:	mov    %rax,%r12
   29c97:	mov    (%r15,%rax,8),%rax
   29c9b:	jmp    *%rax
   29c9d:	endbr64
   29ca1:	mov    -0x8(%rbx),%rcx
   29ca5:	mov    -0x18(%rbx),%rsi
   29ca9:	mov    -0x20(%rbx),%rax
   29cad:	mov    -0x10(%rbx),%rdx
   29cb1:	mov    %ecx,%edi
   29cb3:	or     %esi,%edi
   29cb5:	jne    2fe0f <JS_CallInternal+0x95bf>
   29cbb:	cmp    %edx,%eax
   29cbd:	movq   $0x1,-0x18(%rbx)
   29cc5:	setle  %al
   29cc8:	sub    $0x10,%rbx
   29ccc:	movzbl %al,%eax
   29ccf:	mov    %rax,-0x10(%rbx)
   29cd3:	movzbl 0x0(%r13),%eax
   29cd8:	add    $0x1,%r13
   29cdc:	mov    %rax,%r12
   29cdf:	mov    (%r15,%rax,8),%rax
   29ce3:	jmp    *%rax
   29ce5:	endbr64
   29ce9:	movdqu -0x20(%rbx),%xmm1
   29cee:	movdqu -0x10(%rbx),%xmm0
   29cf3:	add    $0x1,%r13
   29cf7:	movups %xmm1,-0x10(%rbx)
   29cfb:	movdqu -0x30(%rbx),%xmm1
   29d00:	movups %xmm0,-0x30(%rbx)
   29d04:	movups %xmm1,-0x20(%rbx)
   29d08:	movzbl -0x1(%r13),%eax
   29d0d:	mov    %rax,%r12
   29d10:	mov    (%r15,%rax,8),%rax
   29d14:	jmp    *%rax
   29d16:	endbr64
   29d1a:	mov    -0x18(%rbx),%rax
   29d1e:	lea    -0x20(%rbx),%r12
   29d22:	mov    -0x20(%rbx),%rcx
   29d26:	cmp    $0xfffffff6,%eax
   29d29:	jbe    29d3c <JS_CallInternal+0x34ec>
   29d2b:	mov    -0x4(%rcx),%esi
   29d2e:	lea    -0x1(%rsi),%edx
   29d31:	mov    %edx,-0x4(%rcx)
   29d34:	test   %edx,%edx
   29d36:	jle    2f46d <JS_CallInternal+0x8c1d>
   29d3c:	lea    -0x30(%rbx),%r11
   29d40:	cmpl   $0x3,-0x28(%rbx)
   29d44:	je     29d97 <JS_CallInternal+0x3547>
   29d46:	mov    -0x160(%rbp),%rax
   29d4d:	mov    0x8(%r11),%rdx
   29d51:	xor    %ecx,%ecx
   29d53:	mov    %r14,%rdi
   29d56:	mov    -0x30(%rbx),%rsi
   29d5a:	mov    %r11,-0x1f0(%rbp)
   29d61:	mov    %r13,0x30(%rax)
   29d65:	call   97350 <JS_IteratorClose>
   29d6a:	mov    -0x1f0(%rbp),%r11
   29d71:	test   %eax,%eax
   29d73:	jne    31a29 <JS_CallInternal+0xb1d9>
   29d79:	mov    0x8(%r11),%rax
   29d7d:	cmp    $0xfffffff6,%eax
   29d80:	jbe    29d97 <JS_CallInternal+0x3547>
   29d82:	mov    -0x30(%rbx),%rcx
   29d86:	mov    -0x4(%rcx),%ebx
   29d89:	lea    -0x1(%rbx),%edx
   29d8c:	mov    %edx,-0x4(%rcx)
   29d8f:	test   %edx,%edx
   29d91:	jle    30e7c <JS_CallInternal+0xa62c>
   29d97:	movzbl 0x0(%r13),%eax
   29d9c:	mov    %r11,%rbx
   29d9f:	add    $0x1,%r13
   29da3:	mov    %rax,%r12
   29da6:	mov    (%r15,%rax,8),%rax
   29daa:	jmp    *%rax
   29dac:	endbr64
   29db0:	mov    -0x160(%rbp),%rax
   29db7:	mov    -0x8(%rbx),%r12
   29dbb:	mov    %r13,0x30(%rax)
   29dbf:	mov    -0x10(%rbx),%rax
   29dc3:	cmp    $0xffffffff,%r12d
   29dc7:	jne    30f3c <JS_CallInternal+0xa6ec>
   29dcd:	lea    -0x134(%rbp),%rcx
   29dd4:	mov    %r12,%rdx
   29dd7:	mov    %rax,%rsi
   29dda:	mov    %r14,%rdi
   29ddd:	mov    %rax,-0x1f0(%rbp)
   29de4:	call   89560 <JS_IteratorGetCompleteValue>
   29de9:	mov    %rax,%rcx
   29dec:	mov    %rdx,%rax
   29def:	cmp    $0x6,%edx
   29df2:	je     2fde4 <JS_CallInternal+0x9594>
   29df8:	mov    -0x1f0(%rbp),%rsi
   29dff:	mov    -0x4(%rsi),%edx
   29e02:	sub    $0x1,%edx
   29e05:	mov    %edx,-0x4(%rsi)
   29e08:	test   %edx,%edx
   29e0a:	jle    303e8 <JS_CallInternal+0x9b98>
   29e10:	mov    -0x134(%rbp),%r9d
   29e17:	mov    %rax,-0x8(%rbx)
   29e1b:	xor    %eax,%eax
   29e1d:	movq   $0x0,-0x20(%rbx)
   29e25:	test   %r9d,%r9d
   29e28:	movq   $0x5,-0x18(%rbx)
   29e30:	setne  %al
   29e33:	mov    %rcx,-0x10(%rbx)
   29e37:	add    $0x1,%r13
   29e3b:	add    $0x10,%rbx
   29e3f:	mov    %rax,-0x10(%rbx)
   29e43:	movq   $0x1,-0x8(%rbx)
   29e4b:	movzbl -0x1(%r13),%eax
   29e50:	mov    %rax,%r12
   29e53:	mov    (%r15,%rax,8),%rax
   29e57:	jmp    *%rax
   29e59:	endbr64
   29e5d:	mov    -0x160(%rbp),%rax
   29e64:	mov    $0x1,%edx
   29e69:	mov    %rbx,%rsi
   29e6c:	mov    %r14,%rdi
   29e6f:	mov    %r13,0x30(%rax)
   29e73:	call   a37b0 <js_for_of_start>
   29e78:	test   %eax,%eax
   29e7a:	jne    3124d <JS_CallInternal+0xa9fd>
   29e80:	movq   $0x0,0x10(%rbx)
   29e88:	add    $0x1,%r13
   29e8c:	add    $0x20,%rbx
   29e90:	movq   $0x5,-0x8(%rbx)
   29e98:	movzbl -0x1(%r13),%eax
   29e9d:	mov    %rax,%r12
   29ea0:	mov    (%r15,%rax,8),%rax
   29ea4:	jmp    *%rax
   29ea6:	endbr64
   29eaa:	cmpl   $0xffffffff,-0x8(%rbx)
   29eae:	jne    2ffb3 <JS_CallInternal+0x9763>
   29eb4:	movzbl 0x0(%r13),%eax
   29eb9:	add    $0x1,%r13
   29ebd:	mov    %rax,%r12
   29ec0:	mov    (%r15,%rax,8),%rax
   29ec4:	jmp    *%rax
   29ec6:	endbr64
   29eca:	mov    -0x20(%rbx),%rsi
   29ece:	mov    -0x18(%rbx),%rdx
   29ed2:	xor    %r9d,%r9d
   29ed5:	mov    %r14,%rdi
   29ed8:	mov    -0x160(%rbp),%rax
   29edf:	mov    -0x30(%rbx),%rcx
   29ee3:	movq   $0x0,-0x290(%rbp)
   29eee:	movq   $0x3,-0x288(%rbp)
   29ef9:	mov    -0x28(%rbx),%r8
   29efd:	mov    %r13,0x30(%rax)
   29f01:	movq   $0x0,-0x10(%rbx)
   29f09:	movq   $0x3,-0x8(%rbx)
   29f11:	push   $0x2
   29f13:	push   $0x0
   29f15:	push   -0x288(%rbp)
   29f1b:	push   -0x290(%rbp)
   29f21:	call   26850 <JS_CallInternal>
   29f26:	add    $0x20,%rsp
   29f2a:	cmp    $0x6,%edx
   29f2d:	je     306eb <JS_CallInternal+0x9e9b>
   29f33:	mov    %rax,(%rbx)
   29f36:	add    $0x1,%r13
   29f3a:	add    $0x10,%rbx
   29f3e:	mov    %rdx,-0x8(%rbx)
   29f42:	movzbl -0x1(%r13),%eax
   29f47:	mov    %rax,%r12
   29f4a:	mov    (%r15,%rax,8),%rax
   29f4e:	jmp    *%rax
   29f50:	endbr64
   29f54:	jmp    26b40 <JS_CallInternal+0x2f0>
   29f59:	endbr64
   29f5d:	mov    -0x160(%rbp),%rax
   29f64:	mov    -0x18(%rbx),%r9
   29f68:	mov    %r14,%rdi
   29f6b:	mov    -0x10(%rbx),%r12
   29f6f:	mov    -0x20(%rbx),%rsi
   29f73:	mov    %r13,0x30(%rax)
   29f77:	mov    -0x8(%rbx),%r8
   29f7b:	mov    %r9,%rdx
   29f7e:	mov    %r12,%rcx
   29f81:	mov    %rsi,-0x220(%rbp)
   29f88:	mov    %r8,-0x210(%rbp)
   29f8f:	mov    %r9,-0x1f0(%rbp)
   29f96:	call   97cd0 <JS_IsInstanceOf>
   29f9b:	test   %eax,%eax
   29f9d:	js     2e021 <JS_CallInternal+0x77d1>
   29fa3:	mov    -0x1f0(%rbp),%r9
   29faa:	mov    -0x210(%rbp),%r8
   29fb1:	cmp    $0xfffffff6,%r9d
   29fb5:	jbe    29fcf <JS_CallInternal+0x377f>
   29fb7:	mov    -0x220(%rbp),%rsi
   29fbe:	mov    -0x4(%rsi),%ecx
   29fc1:	lea    -0x1(%rcx),%edx
   29fc4:	mov    %edx,-0x4(%rsi)
   29fc7:	test   %edx,%edx
   29fc9:	jle    308c2 <JS_CallInternal+0xa072>
   29fcf:	cmp    $0xfffffff6,%r8d
   29fd3:	jbe    29fea <JS_CallInternal+0x379a>
   29fd5:	mov    -0x4(%r12),%ecx
   29fda:	lea    -0x1(%rcx),%edx
   29fdd:	mov    %edx,-0x4(%r12)
   29fe2:	test   %edx,%edx
   29fe4:	jle    30a3a <JS_CallInternal+0xa1ea>
   29fea:	test   %eax,%eax
   29fec:	movq   $0x1,-0x18(%rbx)
   29ff4:	setne  %al
   29ff7:	sub    $0x10,%rbx
   29ffb:	add    $0x1,%r13
   29fff:	movzbl %al,%eax
   2a002:	mov    %rax,-0x10(%rbx)
   2a006:	movzbl -0x1(%r13),%eax
   2a00b:	mov    %rax,%r12
   2a00e:	mov    (%r15,%rax,8),%rax
   2a012:	jmp    *%rax
   2a014:	endbr64
   2a018:	mov    -0x160(%rbp),%rax
   2a01f:	mov    -0x18(%rbx),%r9
   2a023:	mov    -0x10(%rbx),%r10
   2a027:	mov    -0x8(%rbx),%r12
   2a02b:	mov    %r13,0x30(%rax)
   2a02f:	mov    -0x20(%rbx),%rax
   2a033:	mov    %rax,-0x1f0(%rbp)
   2a03a:	cmp    $0xffffffff,%r9d
   2a03e:	jne    319a4 <JS_CallInternal+0xb154>
   2a044:	cmp    $0xffffffff,%r12d
   2a048:	je     2e3f9 <JS_CallInternal+0x7ba9>
   2a04e:	mov    %r10,%rsi
   2a051:	mov    %r12,%rdx
   2a054:	mov    %r14,%rdi
   2a057:	mov    %r9,-0x220(%rbp)
   2a05e:	mov    %r10,-0x210(%rbp)
   2a065:	mov    %r12,-0x208(%rbp)
   2a06c:	call   48d30 <JS_ValueToAtom>
   2a071:	mov    -0x210(%rbp),%r10
   2a078:	mov    -0x208(%rbp),%r11
   2a07f:	test   %eax,%eax
   2a081:	mov    -0x220(%rbp),%r9
   2a088:	je     30812 <JS_CallInternal+0x9fc2>
   2a08e:	mov    -0x1f0(%rbp),%rcx
   2a095:	mov    0x18(%rcx),%rsi
   2a099:	mov    %eax,%ecx
   2a09b:	mov    0x18(%rsi),%edx
   2a09e:	and    %edx,%ecx
   2a0a0:	mov    0x38(%rsi,%rcx,4),%ecx
   2a0a4:	test   %rcx,%rcx
   2a0a7:	je     30b3e <JS_CallInternal+0xa2ee>
   2a0ad:	lea    0x3c(,%rdx,4),%rdx
   2a0b5:	lea    -0x8(%rdx,%rcx,8),%rcx
   2a0ba:	add    %rsi,%rcx
   2a0bd:	cmp    %eax,0x4(%rcx)
   2a0c0:	jne    30b30 <JS_CallInternal+0xa2e0>
   2a0c6:	mov    $0x1,%ecx
   2a0cb:	cmp    $0xf2,%eax
   2a0d0:	jg     2eca0 <JS_CallInternal+0x8450>
   2a0d6:	cmp    $0xfffffff6,%r9d
   2a0da:	jbe    2a0fa <JS_CallInternal+0x38aa>
   2a0dc:	mov    -0x1f0(%rbp),%rdx
   2a0e3:	mov    -0x4(%rdx),%eax
   2a0e6:	mov    %eax,-0x210(%rbp)
   2a0ec:	sub    $0x1,%eax
   2a0ef:	mov    %eax,-0x4(%rdx)
   2a0f2:	test   %eax,%eax
   2a0f4:	jle    2f132 <JS_CallInternal+0x88e2>
   2a0fa:	cmp    $0xfffffff6,%r12d
   2a0fe:	jbe    2a113 <JS_CallInternal+0x38c3>
   2a100:	mov    -0x4(%r10),%eax
   2a104:	sub    $0x1,%eax
   2a107:	mov    %eax,-0x4(%r10)
   2a10b:	test   %eax,%eax
   2a10d:	jle    2f1bb <JS_CallInternal+0x896b>
   2a113:	mov    %rcx,-0x20(%rbx)
   2a117:	add    $0x1,%r13
   2a11b:	sub    $0x10,%rbx
   2a11f:	movq   $0x1,-0x8(%rbx)
   2a127:	movzbl -0x1(%r13),%eax
   2a12c:	mov    %rax,%r12
   2a12f:	mov    (%r15,%rax,8),%rax
   2a133:	jmp    *%rax
   2a135:	endbr64
   2a139:	mov    -0x160(%rbp),%rax
   2a140:	mov    -0x8(%rbx),%r12
   2a144:	mov    %r13,0x30(%rax)
   2a148:	mov    -0x20(%rbx),%rax
   2a14c:	mov    %rax,-0x210(%rbp)
   2a153:	mov    -0x18(%rbx),%rax
   2a157:	mov    %rax,-0x1f0(%rbp)
   2a15e:	mov    -0x10(%rbx),%rax
   2a162:	mov    %rax,-0x220(%rbp)
   2a169:	cmp    $0xffffffff,%r12d
   2a16d:	jne    31359 <JS_CallInternal+0xab09>
   2a173:	mov    -0x210(%rbp),%rsi
   2a17a:	mov    -0x1f0(%rbp),%rdx
   2a181:	mov    %r14,%rdi
   2a184:	call   48d30 <JS_ValueToAtom>
   2a189:	mov    %eax,%ecx
   2a18b:	test   %eax,%eax
   2a18d:	je     2fa43 <JS_CallInternal+0x91f3>
   2a193:	mov    -0x220(%rbp),%rsi
   2a19a:	mov    %r12,%rdx
   2a19d:	mov    %r14,%rdi
   2a1a0:	mov    %eax,-0x230(%rbp)
   2a1a6:	call   72b40 <JS_HasProperty>
   2a1ab:	mov    -0x230(%rbp),%ecx
   2a1b1:	mov    %eax,%r8d
   2a1b4:	cmp    $0xf2,%ecx
   2a1ba:	jg     2e9fe <JS_CallInternal+0x81ae>
   2a1c0:	test   %r8d,%r8d
   2a1c3:	js     3176e <JS_CallInternal+0xaf1e>
   2a1c9:	cmpl   $0xfffffff6,-0x1f0(%rbp)
   2a1d0:	jbe    2a1f0 <JS_CallInternal+0x39a0>
   2a1d2:	mov    -0x210(%rbp),%rcx
   2a1d9:	mov    -0x4(%rcx),%eax
   2a1dc:	mov    %eax,-0x230(%rbp)
   2a1e2:	sub    $0x1,%eax
   2a1e5:	mov    %eax,-0x4(%rcx)
   2a1e8:	test   %eax,%eax
   2a1ea:	jle    2f9d5 <JS_CallInternal+0x9185>
   2a1f0:	cmp    $0xfffffff6,%r12d
   2a1f4:	jbe    2a214 <JS_CallInternal+0x39c4>
   2a1f6:	mov    -0x220(%rbp),%rcx
   2a1fd:	mov    -0x4(%rcx),%eax
   2a200:	mov    %eax,-0x1f0(%rbp)
   2a206:	sub    $0x1,%eax
   2a209:	mov    %eax,-0x4(%rcx)
   2a20c:	test   %eax,%eax
   2a20e:	jle    3030d <JS_CallInternal+0x9abd>
   2a214:	xor    %eax,%eax
   2a216:	test   %r8d,%r8d
   2a219:	movq   $0x1,-0x18(%rbx)
   2a221:	setne  %al
   2a224:	sub    $0x10,%rbx
   2a228:	add    $0x1,%r13
   2a22c:	mov    %rax,-0x10(%rbx)
   2a230:	movzbl -0x1(%r13),%eax
   2a235:	mov    %rax,%r12
   2a238:	mov    (%r15,%rax,8),%rax
   2a23c:	jmp    *%rax
   2a23e:	endbr64
   2a242:	mov    -0x8(%rbx),%r8
   2a246:	mov    -0x10(%rbx),%rsi
   2a24a:	mov    %r14,%rdi
   2a24d:	mov    %r8,%rdx
   2a250:	call   262e0 <js_operator_typeof>
   2a255:	mov    %eax,%r12d
   2a258:	cmp    $0xfffffff6,%r8d
   2a25c:	jbe    2a26f <JS_CallInternal+0x3a1f>
   2a25e:	mov    -0x4(%rsi),%eax
   2a261:	sub    $0x1,%eax
   2a264:	mov    %eax,-0x4(%rsi)
   2a267:	test   %eax,%eax
   2a269:	jle    2f2a4 <JS_CallInternal+0x8a54>
   2a26f:	mov    %r12d,%esi
   2a272:	mov    $0x1,%edx
   2a277:	mov    %r14,%rdi
   2a27a:	add    $0x1,%r13
   2a27e:	call   3d900 <__JS_AtomToValue>
   2a283:	mov    %rax,-0x10(%rbx)
   2a287:	mov    %rdx,-0x8(%rbx)
   2a28b:	movzbl -0x1(%r13),%eax
   2a290:	mov    %rax,%r12
   2a293:	mov    (%r15,%rax,8),%rax
   2a297:	jmp    *%rax
   2a299:	endbr64
   2a29d:	mov    -0x18(%rbx),%rdx
   2a2a1:	mov    -0x20(%rbx),%rdi
   2a2a5:	mov    -0x10(%rbx),%r10
   2a2a9:	mov    -0x8(%rbx),%r8
   2a2ad:	test   %edx,%edx
   2a2af:	jne    2fc58 <JS_CallInternal+0x9408>
   2a2b5:	test   %r8d,%r8d
   2a2b8:	jne    2df3c <JS_CallInternal+0x76ec>
   2a2be:	xor    %r12d,%r12d
   2a2c1:	cmp    %r10d,%edi
   2a2c4:	sete   %r12b
   2a2c8:	mov    %r12,-0x20(%rbx)
   2a2cc:	add    $0x1,%r13
   2a2d0:	sub    $0x10,%rbx
   2a2d4:	movq   $0x1,-0x8(%rbx)
   2a2dc:	movzbl -0x1(%r13),%eax
   2a2e1:	mov    %rax,%r12
   2a2e4:	mov    (%r15,%rax,8),%rax
   2a2e8:	jmp    *%rax
   2a2ea:	endbr64
   2a2ee:	mov    -0x18(%rbx),%rdx
   2a2f2:	mov    -0x20(%rbx),%rdi
   2a2f6:	mov    -0x10(%rbx),%r8
   2a2fa:	mov    -0x8(%rbx),%rcx
   2a2fe:	test   %edx,%edx
   2a300:	jne    30353 <JS_CallInternal+0x9b03>
   2a306:	test   %ecx,%ecx
   2a308:	jne    2df12 <JS_CallInternal+0x76c2>
   2a30e:	xor    %r12d,%r12d
   2a311:	cmp    %r8d,%edi
   2a314:	sete   %r12b
   2a318:	xor    $0x1,%r12d
   2a31c:	movq   $0x1,-0x18(%rbx)
   2a324:	movslq %r12d,%rax
   2a327:	mov    %rax,-0x20(%rbx)
   2a32b:	movzbl 0x0(%r13),%eax
   2a330:	sub    $0x10,%rbx
   2a334:	add    $0x1,%r13
   2a338:	mov    %rax,%r12
   2a33b:	mov    (%r15,%rax,8),%rax
   2a33f:	jmp    *%rax
   2a341:	endbr64
   2a345:	mov    -0x18(%rbx),%r12
   2a349:	mov    -0x20(%rbx),%rdx
   2a34d:	mov    -0x10(%rbx),%r10
   2a351:	mov    -0x8(%rbx),%r8
   2a355:	test   %r12d,%r12d
   2a358:	jne    305c4 <JS_CallInternal+0x9d74>
   2a35e:	test   %r8d,%r8d
   2a361:	jne    2df6c <JS_CallInternal+0x771c>
   2a367:	xor    %eax,%eax
   2a369:	cmp    %r10d,%edx
   2a36c:	setne  %al
   2a36f:	mov    %rax,-0x20(%rbx)
   2a373:	add    $0x1,%r13
   2a377:	sub    $0x10,%rbx
   2a37b:	movq   $0x1,-0x8(%rbx)
   2a383:	movzbl -0x1(%r13),%eax
   2a388:	mov    %rax,%r12
   2a38b:	mov    (%r15,%rax,8),%rax
   2a38f:	jmp    *%rax
   2a391:	endbr64
   2a395:	mov    -0x18(%rbx),%rdx
   2a399:	mov    -0x20(%rbx),%rdi
   2a39d:	mov    -0x10(%rbx),%r8
   2a3a1:	mov    -0x8(%rbx),%r12
   2a3a5:	test   %edx,%edx
   2a3a7:	jne    2f763 <JS_CallInternal+0x8f13>
   2a3ad:	test   %r12d,%r12d
   2a3b0:	jne    2de80 <JS_CallInternal+0x7630>
   2a3b6:	xor    %ecx,%ecx
   2a3b8:	cmp    %r8d,%edi
   2a3bb:	sete   %cl
   2a3be:	movslq %ecx,%rax
   2a3c1:	movq   $0x1,-0x18(%rbx)
   2a3c9:	mov    %rax,-0x20(%rbx)
   2a3cd:	movzbl 0x0(%r13),%eax
   2a3d2:	sub    $0x10,%rbx
   2a3d6:	add    $0x1,%r13
   2a3da:	mov    %rax,%r12
   2a3dd:	mov    (%r15,%rax,8),%rax
   2a3e1:	jmp    *%rax
   2a3e3:	endbr64
   2a3e7:	mov    -0x8(%rbx),%rcx
   2a3eb:	mov    -0x18(%rbx),%rsi
   2a3ef:	mov    -0x20(%rbx),%rdx
   2a3f3:	mov    -0x10(%rbx),%rax
   2a3f7:	mov    %ecx,%edi
   2a3f9:	or     %esi,%edi
   2a3fb:	jne    30267 <JS_CallInternal+0x9a17>
   2a401:	cmp    %eax,%edx
   2a403:	movq   $0x1,-0x18(%rbx)
   2a40b:	setge  %al
   2a40e:	sub    $0x10,%rbx
   2a412:	movzbl %al,%eax
   2a415:	mov    %rax,-0x10(%rbx)
   2a419:	movzbl 0x0(%r13),%eax
   2a41e:	add    $0x1,%r13
   2a422:	mov    %rax,%r12
   2a425:	mov    (%r15,%rax,8),%rax
   2a429:	jmp    *%rax
   2a42b:	endbr64
   2a42f:	mov    -0x8(%rbx),%rdx
   2a433:	mov    -0x10(%rbx),%rax
   2a437:	cmp    $0x2,%edx
   2a43a:	ja     2de11 <JS_CallInternal+0x75c1>
   2a440:	test   %eax,%eax
   2a442:	je     30ec2 <JS_CallInternal+0xa672>
   2a448:	cmp    $0x80000000,%eax
   2a44d:	je     30b23 <JS_CallInternal+0xa2d3>
   2a453:	neg    %eax
   2a455:	movq   $0x0,-0x8(%rbx)
   2a45d:	mov    %rax,-0x10(%rbx)
   2a461:	movzbl 0x0(%r13),%eax
   2a466:	add    $0x1,%r13
   2a46a:	mov    %rax,%r12
   2a46d:	mov    (%r15,%rax,8),%rax
   2a471:	jmp    *%rax
   2a473:	endbr64
   2a477:	jmp    26c2d <JS_CallInternal+0x3dd>
   2a47c:	endbr64
   2a480:	mov    0x0(%r13),%eax
   2a484:	mov    -0x150(%rbp),%rcx
   2a48b:	shl    $0x4,%rax
   2a48f:	add    0x50(%rcx),%rax
   2a493:	mov    (%rax),%rdx
   2a496:	mov    0x8(%rax),%rax
   2a49a:	cmp    $0xfffffff6,%eax
   2a49d:	jbe    2a4a3 <JS_CallInternal+0x3c53>
   2a49f:	addl   $0x1,-0x4(%rdx)
   2a4a3:	xchg   %rax,%rdx
   2a4a5:	mov    -0x160(%rbp),%r8
   2a4ac:	xor    %r9d,%r9d
   2a4af:	mov    %r14,%rdi
   2a4b2:	mov    -0x190(%rbp),%rcx
   2a4b9:	lea    0x4(%r13),%r10
   2a4bd:	mov    %rax,%rsi
   2a4c0:	mov    %r10,-0x1f0(%rbp)
   2a4c7:	call   513a0 <js_closure>
   2a4cc:	mov    -0x1f0(%rbp),%r10
   2a4d3:	mov    %rdx,0x8(%rbx)
   2a4d7:	cmpl   $0x6,0x8(%rbx)
   2a4db:	mov    %rax,(%rbx)
   2a4de:	je     2f949 <JS_CallInternal+0x90f9>
   2a4e4:	movzbl 0x4(%r13),%eax
   2a4e9:	add    $0x10,%rbx
   2a4ed:	add    $0x5,%r13
   2a4f1:	mov    %rax,%r12
   2a4f4:	mov    (%r15,%rax,8),%rax
   2a4f8:	jmp    *%rax
   2a4fa:	endbr64
   2a4fe:	sub    $0x8,%rsp
   2a502:	lea    0x4(%r13),%r10
   2a506:	mov    -0x10(%rbx),%r8
   2a50a:	mov    -0x8(%rbx),%r9
   2a50e:	mov    %r10,-0x1f0(%rbp)
   2a515:	mov    0x0(%r13),%ecx
   2a519:	mov    %r14,%rdi
   2a51c:	mov    -0x20(%rbx),%rsi
   2a520:	mov    -0x18(%rbx),%rdx
   2a524:	push   $0x4007
   2a529:	call   34e40 <JS_DefinePropertyValue>
   2a52e:	pop    %r8
   2a530:	mov    -0x1f0(%rbp),%r10
   2a537:	test   %eax,%eax
   2a539:	pop    %r9
   2a53b:	js     30141 <JS_CallInternal+0x98f1>
   2a541:	movzbl 0x4(%r13),%eax
   2a546:	sub    $0x10,%rbx
   2a54a:	add    $0x5,%r13
   2a54e:	mov    %rax,%r12
   2a551:	mov    (%r15,%rax,8),%rax
   2a555:	jmp    *%rax
   2a557:	endbr64
   2a55b:	movsbl 0x0(%r13),%eax
   2a560:	add    $0x10,%rbx
   2a564:	add    $0x2,%r13
   2a568:	movq   $0x0,-0x8(%rbx)
   2a570:	mov    %rax,-0x10(%rbx)
   2a574:	movzbl -0x1(%r13),%eax
   2a579:	mov    %rax,%r12
   2a57c:	mov    (%r15,%rax,8),%rax
   2a580:	jmp    *%rax
   2a582:	endbr64
   2a586:	mov    -0x8(%rbx),%rdx
   2a58a:	or     -0x18(%rbx),%edx
   2a58d:	mov    -0x20(%rbx),%rax
   2a591:	mov    -0x10(%rbx),%rcx
   2a595:	jne    302c0 <JS_CallInternal+0x9a70>
   2a59b:	shl    %cl,%eax
   2a59d:	movq   $0x0,-0x18(%rbx)
   2a5a5:	sub    $0x10,%rbx
   2a5a9:	mov    %rax,-0x10(%rbx)
   2a5ad:	movzbl 0x0(%r13),%eax
   2a5b2:	add    $0x1,%r13
   2a5b6:	mov    %rax,%r12
   2a5b9:	mov    (%r15,%rax,8),%rax
   2a5bd:	jmp    *%rax
   2a5bf:	endbr64
   2a5c3:	mov    -0x8(%rbx),%r8d
   2a5c7:	mov    -0x10(%rbx),%rax
   2a5cb:	test   %r8d,%r8d
   2a5ce:	jne    2e463 <JS_CallInternal+0x7c13>
   2a5d4:	not    %eax
   2a5d6:	movq   $0x0,-0x8(%rbx)
   2a5de:	mov    %rax,-0x10(%rbx)
   2a5e2:	movzbl 0x0(%r13),%eax
   2a5e7:	add    $0x1,%r13
   2a5eb:	mov    %rax,%r12
   2a5ee:	mov    (%r15,%rax,8),%rax
   2a5f2:	jmp    *%rax
   2a5f4:	endbr64
   2a5f8:	movzbl 0x0(%r13),%r12d
   2a5fd:	lea    0x1(%r13),%r10
   2a601:	shl    $0x4,%r12
   2a605:	add    -0x170(%rbp),%r12
   2a60c:	mov    0x8(%r12),%rdx
   2a611:	mov    (%r12),%rax
   2a615:	test   %edx,%edx
   2a617:	jne    2dc68 <JS_CallInternal+0x7418>
   2a61d:	cmp    $0x80000000,%eax
   2a622:	je     2dc68 <JS_CallInternal+0x7418>
   2a628:	movq   $0x0,0x8(%r12)
   2a631:	sub    $0x1,%eax
   2a634:	mov    %rax,(%r12)
   2a638:	movzbl 0x1(%r13),%eax
   2a63d:	add    $0x2,%r13
   2a641:	mov    %rax,%r12
   2a644:	mov    (%r15,%rax,8),%rax
   2a648:	jmp    *%rax
   2a64a:	endbr64
   2a64e:	movzbl 0x0(%r13),%r12d
   2a653:	lea    0x1(%r13),%r10
   2a657:	shl    $0x4,%r12
   2a65b:	add    -0x170(%rbp),%r12
   2a662:	mov    0x8(%r12),%rdx
   2a667:	mov    (%r12),%rax
   2a66b:	test   %edx,%edx
   2a66d:	jne    2dd01 <JS_CallInternal+0x74b1>
   2a673:	cmp    $0x7fffffff,%eax
   2a678:	je     2dd01 <JS_CallInternal+0x74b1>
   2a67e:	movq   $0x0,0x8(%r12)
   2a687:	add    $0x1,%eax
   2a68a:	mov    %rax,(%r12)
   2a68e:	movzbl 0x1(%r13),%eax
   2a693:	add    $0x2,%r13
   2a697:	mov    %rax,%r12
   2a69a:	mov    (%r15,%rax,8),%rax
   2a69e:	jmp    *%rax
   2a6a0:	endbr64
   2a6a4:	mov    -0x8(%rbx),%r9d
   2a6a8:	mov    -0x10(%rbx),%rax
   2a6ac:	test   %r9d,%r9d
   2a6af:	jne    2e058 <JS_CallInternal+0x7808>
   2a6b5:	cmp    $0x80000000,%eax
   2a6ba:	je     2e058 <JS_CallInternal+0x7808>
   2a6c0:	sub    $0x1,%eax
   2a6c3:	movq   $0x0,0x8(%rbx)
   2a6cb:	mov    %rax,(%rbx)
   2a6ce:	movzbl 0x0(%r13),%eax
   2a6d3:	add    $0x10,%rbx
   2a6d7:	add    $0x1,%r13
   2a6db:	mov    %rax,%r12
   2a6de:	mov    (%r15,%rax,8),%rax
   2a6e2:	jmp    *%rax
   2a6e4:	endbr64
   2a6e8:	mov    -0x8(%rbx),%r11d
   2a6ec:	mov    -0x10(%rbx),%rax
   2a6f0:	test   %r11d,%r11d
   2a6f3:	jne    2e029 <JS_CallInternal+0x77d9>
   2a6f9:	cmp    $0x80000000,%eax
   2a6fe:	je     2e029 <JS_CallInternal+0x77d9>
   2a704:	sub    $0x1,%eax
   2a707:	movq   $0x0,-0x8(%rbx)
   2a70f:	mov    %rax,-0x10(%rbx)
   2a713:	movzbl 0x0(%r13),%eax
   2a718:	add    $0x1,%r13
   2a71c:	mov    %rax,%r12
   2a71f:	mov    (%r15,%rax,8),%rax
   2a723:	jmp    *%rax
   2a725:	endbr64
   2a729:	mov    -0x8(%rbx),%r10d
   2a72d:	mov    -0x10(%rbx),%rax
   2a731:	test   %r10d,%r10d
   2a734:	jne    2e088 <JS_CallInternal+0x7838>
   2a73a:	cmp    $0x7fffffff,%eax
   2a73f:	je     2e088 <JS_CallInternal+0x7838>
   2a745:	add    $0x1,%eax
   2a748:	movq   $0x0,0x8(%rbx)
   2a750:	mov    %rax,(%rbx)
   2a753:	movzbl 0x0(%r13),%eax
   2a758:	add    $0x10,%rbx
   2a75c:	add    $0x1,%r13
   2a760:	mov    %rax,%r12
   2a763:	mov    (%r15,%rax,8),%rax
   2a767:	jmp    *%rax
   2a769:	endbr64
   2a76d:	mov    -0x8(%rbx),%edx
   2a770:	mov    -0x10(%rbx),%rax
   2a774:	test   %edx,%edx
   2a776:	jne    2dfe0 <JS_CallInternal+0x7790>
   2a77c:	cmp    $0x7fffffff,%eax
   2a781:	je     2dfe0 <JS_CallInternal+0x7790>
   2a787:	add    $0x1,%eax
   2a78a:	movq   $0x0,-0x8(%rbx)
   2a792:	mov    %rax,-0x10(%rbx)
   2a796:	movzbl 0x0(%r13),%eax
   2a79b:	add    $0x1,%r13
   2a79f:	mov    %rax,%r12
   2a7a2:	mov    (%r15,%rax,8),%rax
   2a7a6:	jmp    *%rax
   2a7a8:	endbr64
   2a7ac:	mov    -0x8(%rbx),%rdx
   2a7b0:	or     -0x18(%rbx),%edx
   2a7b3:	mov    -0x20(%rbx),%rax
   2a7b7:	mov    -0x10(%rbx),%rcx
   2a7bb:	jne    2fe4f <JS_CallInternal+0x95ff>
   2a7c1:	or     %ecx,%eax
   2a7c3:	movq   $0x0,-0x18(%rbx)
   2a7cb:	sub    $0x10,%rbx
   2a7cf:	mov    %rax,-0x10(%rbx)
   2a7d3:	movzbl 0x0(%r13),%eax
   2a7d8:	add    $0x1,%r13
   2a7dc:	mov    %rax,%r12
   2a7df:	mov    (%r15,%rax,8),%rax
   2a7e3:	jmp    *%rax
   2a7e5:	endbr64
   2a7e9:	movdqu -0x10(%rbx),%xmm0
   2a7ee:	mov    -0x18(%rbx),%rdx
   2a7f2:	mov    -0x20(%rbx),%rax
   2a7f6:	movups %xmm0,(%rbx)
   2a7f9:	cmp    $0xfffffff6,%edx
   2a7fc:	jbe    2a802 <JS_CallInternal+0x3fb2>
   2a7fe:	addl   $0x1,-0x4(%rax)
   2a802:	mov    %rax,-0x10(%rbx)
   2a806:	add    $0x1,%r13
   2a80a:	add    $0x10,%rbx
   2a80e:	mov    %rdx,-0x18(%rbx)
   2a812:	movzbl -0x1(%r13),%eax
   2a817:	mov    %rax,%r12
   2a81a:	mov    (%r15,%rax,8),%rax
   2a81e:	jmp    *%rax
   2a820:	endbr64
   2a824:	movsbq 0x0(%r13),%rax
   2a829:	lea    0x0(%r13,%rax,1),%r10
   2a82e:	mov    0x1a8(%r14),%eax
   2a835:	sub    $0x1,%eax
   2a838:	mov    %eax,0x1a8(%r14)
   2a83f:	test   %eax,%eax
   2a841:	jle    302ea <JS_CallInternal+0x9a9a>
   2a847:	movzbl (%r10),%eax
   2a84b:	lea    0x1(%r10),%r13
   2a84f:	mov    %rax,%r12
   2a852:	jmp    *(%r15,%rax,8)
   2a856:	endbr64
   2a85a:	movswq 0x0(%r13),%rax
   2a85f:	lea    0x0(%r13,%rax,1),%r10
   2a864:	mov    0x1a8(%r14),%eax
   2a86b:	sub    $0x1,%eax
   2a86e:	mov    %eax,0x1a8(%r14)
   2a875:	test   %eax,%eax
   2a877:	jle    306c8 <JS_CallInternal+0x9e78>
   2a87d:	movzbl (%r10),%eax
   2a881:	lea    0x1(%r10),%r13
   2a885:	mov    %rax,%r12
   2a888:	jmp    *(%r15,%rax,8)
   2a88c:	endbr64
   2a890:	jmp    26b40 <JS_CallInternal+0x2f0>
   2a895:	endbr64
   2a899:	mov    -0x8(%rbx),%rcx
   2a89d:	mov    -0x18(%rbx),%rsi
   2a8a1:	mov    -0x20(%rbx),%rax
   2a8a5:	mov    -0x10(%rbx),%rdx
   2a8a9:	mov    %ecx,%edi
   2a8ab:	or     %esi,%edi
   2a8ad:	jne    30430 <JS_CallInternal+0x9be0>
   2a8b3:	movslq %eax,%rcx
   2a8b6:	movslq %edx,%rsi
   2a8b9:	add    %edx,%eax
   2a8bb:	add    %rsi,%rcx
   2a8be:	movslq %eax,%rdx
   2a8c1:	cmp    %rcx,%rdx
   2a8c4:	jne    30415 <JS_CallInternal+0x9bc5>
   2a8ca:	mov    %eax,%eax
   2a8cc:	movq   $0x0,-0x18(%rbx)
   2a8d4:	mov    %rax,-0x20(%rbx)
   2a8d8:	sub    $0x10,%rbx
   2a8dc:	movzbl 0x0(%r13),%eax
   2a8e1:	add    $0x1,%r13
   2a8e5:	mov    %rax,%r12
   2a8e8:	mov    (%r15,%rax,8),%rax
   2a8ec:	jmp    *%rax
   2a8ee:	endbr64
   2a8f2:	movzbl 0x0(%r13),%edi
   2a8f7:	mov    -0x160(%rbp),%rcx
   2a8fe:	lea    0x1(%r13),%r10
   2a902:	xor    %r9d,%r9d
   2a905:	mov    %r10,-0x1f0(%rbp)
   2a90c:	mov    %edi,%edx
   2a90e:	mov    %edi,%eax
   2a910:	mov    %r10,0x30(%rcx)
   2a914:	sar    $0x2,%edx
   2a917:	and    $0x3,%eax
   2a91a:	and    $0x7,%edx
   2a91d:	not    %eax
   2a91f:	not    %edx
   2a921:	cltq
   2a923:	movslq %edx,%rdx
   2a926:	shl    $0x4,%rax
   2a92a:	shl    $0x4,%rdx
   2a92e:	add    %rbx,%rax
   2a931:	add    %rbx,%rdx
   2a934:	mov    (%rax),%rsi
   2a937:	mov    (%rdx),%rcx
   2a93a:	mov    0x8(%rdx),%r8
   2a93e:	mov    0x8(%rax),%rdx
   2a942:	mov    %edi,%eax
   2a944:	mov    %r14,%rdi
   2a947:	sar    $0x5,%eax
   2a94a:	not    %eax
   2a94c:	cltq
   2a94e:	shl    $0x4,%rax
   2a952:	push   0x8(%rbx,%rax,1)
   2a956:	push   (%rbx,%rax,1)
   2a959:	call   96940 <JS_CopyDataProperties>
   2a95e:	pop    %rcx
   2a95f:	mov    -0x1f0(%rbp),%r10
   2a966:	test   %eax,%eax
   2a968:	pop    %rsi
   2a969:	jne    275b0 <JS_CallInternal+0xd60>
   2a96f:	movzbl 0x1(%r13),%eax
   2a974:	add    $0x2,%r13
   2a978:	mov    %rax,%r12
   2a97b:	mov    (%r15,%rax,8),%rax
   2a97f:	jmp    *%rax
   2a981:	endbr64
   2a985:	mov    -0x160(%rbp),%rax
   2a98c:	mov    %rbx,%rsi
   2a98f:	mov    %r14,%rdi
   2a992:	mov    %r13,0x30(%rax)
   2a996:	call   a9410 <js_append_enumerate>
   2a99b:	test   %eax,%eax
   2a99d:	jne    317c4 <JS_CallInternal+0xaf74>
   2a9a3:	mov    -0x8(%rbx),%rax
   2a9a7:	sub    $0x10,%rbx
   2a9ab:	cmp    $0xfffffff6,%eax
   2a9ae:	jbe    2a9c4 <JS_CallInternal+0x4174>
   2a9b0:	mov    (%rbx),%rcx
   2a9b3:	mov    -0x4(%rcx),%edx
   2a9b6:	sub    $0x1,%edx
   2a9b9:	mov    %edx,-0x4(%rcx)
   2a9bc:	test   %edx,%edx
   2a9be:	jle    2efac <JS_CallInternal+0x875c>
   2a9c4:	movzbl 0x0(%r13),%eax
   2a9c9:	add    $0x1,%r13
   2a9cd:	mov    %rax,%r12
   2a9d0:	mov    (%r15,%rax,8),%rax
   2a9d4:	jmp    *%rax
   2a9d6:	endbr64
   2a9da:	mov    -0x18(%rbx),%rax
   2a9de:	mov    -0x20(%rbx),%rdx
   2a9e2:	lea    -0x10(%rbx),%r11
   2a9e6:	cmp    $0xfffffff6,%eax
   2a9e9:	jbe    2a9ef <JS_CallInternal+0x419f>
   2a9eb:	addl   $0x1,-0x4(%rdx)
   2a9ef:	xchg   %rax,%rdx
   2a9f1:	mov    -0x30(%rbx),%rsi
   2a9f5:	mov    %r14,%rdi
   2a9f8:	mov    $0x4007,%r9d
   2a9fe:	mov    %rdx,%r8
   2aa01:	mov    -0x28(%rbx),%rdx
   2aa05:	push   0x8(%r11)
   2aa09:	mov    %rax,%rcx
   2aa0c:	push   (%r11)
   2aa0f:	mov    %r11,-0x1f0(%rbp)
   2aa16:	call   48f00 <JS_DefinePropertyValueValue>
   2aa1b:	pop    %rdi
   2aa1c:	mov    -0x1f0(%rbp),%rbx
   2aa23:	mov    %r13,%r10
   2aa26:	pop    %r8
   2aa28:	test   %eax,%eax
   2aa2a:	js     275b0 <JS_CallInternal+0xd60>
   2aa30:	movzbl 0x0(%r13),%eax
   2aa35:	mov    -0x1f0(%rbp),%rbx
   2aa3c:	add    $0x1,%r13
   2aa40:	mov    %rax,%r12
   2aa43:	mov    (%r15,%rax,8),%rax
   2aa47:	jmp    *%rax
   2aa49:	endbr64
   2aa4d:	mov    -0x160(%rbp),%rax
   2aa54:	mov    %r13,0x30(%rax)
   2aa58:	cmpl   $0xffffffff,-0x28(%rbx)
   2aa5c:	jne    30fda <JS_CallInternal+0xa78a>
   2aa62:	mov    -0x20(%rbx),%rsi
   2aa66:	mov    -0x18(%rbx),%rdx
   2aa6a:	mov    %r14,%rdi
   2aa6d:	lea    -0x20(%rbx),%r12
   2aa71:	call   48d30 <JS_ValueToAtom>
   2aa76:	mov    %r13,%r10
   2aa79:	mov    %eax,%ecx
   2aa7b:	test   %eax,%eax
   2aa7d:	je     275b0 <JS_CallInternal+0xd60>
   2aa83:	sub    $0x8,%rsp
   2aa87:	lea    -0x30(%rbx),%r10
   2aa8b:	lea    -0x40(%rbx),%rax
   2aa8f:	mov    -0x10(%rbx),%r8
   2aa93:	mov    %r10,-0x220(%rbp)
   2aa9a:	mov    -0x8(%rbx),%r9
   2aa9e:	mov    %r14,%rdi
   2aaa1:	mov    -0x30(%rbx),%rsi
   2aaa5:	mov    -0x28(%rbx),%rdx
   2aaa9:	mov    %rax,-0x1f0(%rbp)
   2aab0:	push   $0x8000
   2aab5:	push   -0x38(%rbx)
   2aab8:	push   -0x40(%rbx)
   2aabb:	mov    %ecx,-0x210(%rbp)
   2aac1:	call   32a60 <JS_SetPropertyInternal>
   2aac6:	mov    -0x210(%rbp),%ecx
   2aacc:	add    $0x20,%rsp
   2aad0:	mov    -0x220(%rbp),%r10
   2aad7:	mov    %eax,%ebx
   2aad9:	cmp    $0xf2,%ecx
   2aadf:	jg     2eaa4 <JS_CallInternal+0x8254>
   2aae5:	mov    -0x1f0(%rbp),%rcx
   2aaec:	mov    0x8(%rcx),%rax
   2aaf0:	cmp    $0xfffffff6,%eax
   2aaf3:	jbe    2ab09 <JS_CallInternal+0x42b9>
   2aaf5:	mov    (%rcx),%rcx
   2aaf8:	mov    -0x4(%rcx),%esi
   2aafb:	lea    -0x1(%rsi),%edx
   2aafe:	mov    %edx,-0x4(%rcx)
   2ab01:	test   %edx,%edx
   2ab03:	jle    2fdc2 <JS_CallInternal+0x9572>
   2ab09:	mov    0x8(%r10),%rax
   2ab0d:	cmp    $0xfffffff6,%eax
   2ab10:	jbe    2ab26 <JS_CallInternal+0x42d6>
   2ab12:	mov    (%r10),%rcx
   2ab15:	mov    -0x4(%rcx),%edx
   2ab18:	sub    $0x1,%edx
   2ab1b:	mov    %edx,-0x4(%rcx)
   2ab1e:	test   %edx,%edx
   2ab20:	jle    2fd9a <JS_CallInternal+0x954a>
   2ab26:	mov    0x8(%r12),%rax
   2ab2b:	cmp    $0xfffffff6,%eax
   2ab2e:	jbe    2ab45 <JS_CallInternal+0x42f5>
   2ab30:	mov    (%r12),%rcx
   2ab34:	mov    -0x4(%rcx),%esi
   2ab37:	lea    -0x1(%rsi),%edx
   2ab3a:	mov    %edx,-0x4(%rcx)
   2ab3d:	test   %edx,%edx
   2ab3f:	jle    2fdae <JS_CallInternal+0x955e>
   2ab45:	test   %ebx,%ebx
   2ab47:	js     30fa5 <JS_CallInternal+0xa755>
   2ab4d:	movzbl 0x0(%r13),%eax
   2ab52:	mov    -0x1f0(%rbp),%rbx
   2ab59:	add    $0x1,%r13
   2ab5d:	mov    %rax,%r12
   2ab60:	mov    (%r15,%rax,8),%rax
   2ab64:	jmp    *%rax
   2ab66:	endbr64
   2ab6a:	mov    -0x160(%rbp),%rax
   2ab71:	mov    -0x20(%rbx),%rsi
   2ab75:	mov    %r14,%rdi
   2ab78:	mov    -0x18(%rbx),%rdx
   2ab7c:	mov    %r13,0x30(%rax)
   2ab80:	lea    -0x20(%rbx),%rax
   2ab84:	mov    %rax,-0x1f0(%rbp)
   2ab8b:	call   48d30 <JS_ValueToAtom>
   2ab90:	mov    %r13,%r10
   2ab93:	mov    %eax,%r12d
   2ab96:	test   %r12d,%r12d
   2ab99:	je     275b0 <JS_CallInternal+0xd60>
   2ab9f:	cmpl   $0x3,-0x28(%rbx)
   2aba3:	je     2fd17 <JS_CallInternal+0x94c7>
   2aba9:	mov    -0x30(%rbx),%rsi
   2abad:	mov    -0x28(%rbx),%rdx
   2abb1:	lea    -0x30(%rbx),%r11
   2abb5:	mov    %r12d,%ecx
   2abb8:	mov    %r14,%rdi
   2abbb:	mov    %r11,-0x210(%rbp)
   2abc2:	call   72b40 <JS_HasProperty>
   2abc7:	mov    -0x210(%rbp),%r11
   2abce:	test   %eax,%eax
   2abd0:	jle    307b0 <JS_CallInternal+0x9f60>
   2abd6:	sub    $0x8,%rsp
   2abda:	mov    -0x10(%rbx),%r8
   2abde:	mov    -0x8(%rbx),%r9
   2abe2:	mov    %r12d,%ecx
   2abe5:	mov    (%r11),%rsi
   2abe8:	mov    0x8(%r11),%rdx
   2abec:	push   $0x8000
   2abf1:	mov    %r14,%rdi
   2abf4:	push   0x8(%r11)
   2abf8:	push   (%r11)
   2abfb:	mov    %r11,-0x210(%rbp)
   2ac02:	call   32a60 <JS_SetPropertyInternal>
   2ac07:	add    $0x20,%rsp
   2ac0b:	cmp    $0xf2,%r12d
   2ac12:	mov    -0x210(%rbp),%r11
   2ac19:	mov    %eax,%ebx
   2ac1b:	jg     2eadc <JS_CallInternal+0x828c>
   2ac21:	mov    -0x1f0(%rbp),%rcx
   2ac28:	mov    0x8(%rcx),%rax
   2ac2c:	cmp    $0xfffffff6,%eax
   2ac2f:	jbe    2ac45 <JS_CallInternal+0x43f5>
   2ac31:	mov    (%rcx),%rcx
   2ac34:	mov    -0x4(%rcx),%esi
   2ac37:	lea    -0x1(%rsi),%edx
   2ac3a:	mov    %edx,-0x4(%rcx)
   2ac3d:	test   %edx,%edx
   2ac3f:	jle    2fd78 <JS_CallInternal+0x9528>
   2ac45:	mov    0x8(%r11),%rax
   2ac49:	cmp    $0xfffffff6,%eax
   2ac4c:	jbe    2ac62 <JS_CallInternal+0x4412>
   2ac4e:	mov    (%r11),%rcx
   2ac51:	mov    -0x4(%rcx),%edx
   2ac54:	sub    $0x1,%edx
   2ac57:	mov    %edx,-0x4(%rcx)
   2ac5a:	test   %edx,%edx
   2ac5c:	jle    30538 <JS_CallInternal+0x9ce8>
   2ac62:	test   %ebx,%ebx
   2ac64:	js     30841 <JS_CallInternal+0x9ff1>
   2ac6a:	movzbl 0x0(%r13),%eax
   2ac6f:	mov    %r11,%rbx
   2ac72:	add    $0x1,%r13
   2ac76:	mov    %rax,%r12
   2ac79:	mov    (%r15,%rax,8),%rax
   2ac7d:	jmp    *%rax
   2ac7f:	endbr64
   2ac83:	jmp    2979c <JS_CallInternal+0x2f4c>
   2ac88:	endbr64
   2ac8c:	movzwl 0x0(%r13),%r9d
   2ac91:	mov    %rbx,%r12
   2ac94:	lea    0x2(%r13),%r10
   2ac98:	mov    %r14,%rdi
   2ac9b:	mov    %r10,-0x210(%rbp)
   2aca2:	mov    %r9,%rax
   2aca5:	mov    %r9d,-0x1f0(%rbp)
   2acac:	shl    $0x4,%rax
   2acb0:	sub    %rax,%r12
   2acb3:	mov    %rax,-0x220(%rbp)
   2acba:	mov    -0x160(%rbp),%rax
   2acc1:	mov    -0x10(%r12),%rcx
   2acc6:	mov    -0x8(%r12),%r8
   2accb:	mov    -0x20(%r12),%rsi
   2acd0:	mov    -0x18(%r12),%rdx
   2acd5:	mov    %r10,0x30(%rax)
   2acd9:	push   $0x0
   2acdb:	push   %r12
   2acdd:	call   9d720 <JS_CallConstructorInternal>
   2ace2:	mov    -0x210(%rbp),%r10
   2ace9:	mov    %rdx,%rcx
   2acec:	mov    %rax,-0x130(%rbp)
   2acf3:	cmp    $0x6,%ecx
   2acf6:	mov    %rdx,-0x128(%rbp)
   2acfd:	mov    %rax,-0x198(%rbp)
   2ad04:	mov    %rdx,-0x188(%rbp)
   2ad0b:	pop    %rax
   2ad0c:	pop    %rdx
   2ad0d:	je     275b0 <JS_CallInternal+0xd60>
   2ad13:	lea    -0x20(%r12),%rax
   2ad18:	add    -0x220(%rbp),%r12
   2ad1f:	mov    %r13,-0x210(%rbp)
   2ad26:	mov    %rbx,%r13
   2ad29:	mov    %r12,%rbx
   2ad2c:	mov    %rax,%r12
   2ad2f:	jmp    2ad4d <JS_CallInternal+0x44fd>
   2ad31:	nopl   0x0(%rax)
   2ad35:	data16 cs nopw 0x0(%rax,%rax,1)
   2ad40:	add    $0x10,%r12
   2ad44:	cmp    %rbx,%r12
   2ad47:	je     2d826 <JS_CallInternal+0x6fd6>
   2ad4d:	mov    0x8(%r12),%rdx
   2ad52:	cmp    $0xfffffff6,%edx
   2ad55:	jbe    2ad40 <JS_CallInternal+0x44f0>
   2ad57:	mov    (%r12),%rcx
   2ad5b:	mov    -0x4(%rcx),%eax
   2ad5e:	sub    $0x1,%eax
   2ad61:	mov    %eax,-0x4(%rcx)
   2ad64:	test   %eax,%eax
   2ad66:	jg     2ad40 <JS_CallInternal+0x44f0>
   2ad68:	mov    0x10(%r14),%rdi
   2ad6c:	mov    %rcx,%rsi
   2ad6f:	call   1f560 <__JS_FreeValueRT>
   2ad74:	jmp    2ad40 <JS_CallInternal+0x44f0>
   2ad76:	endbr64
   2ad7a:	movzwl 0x0(%r13),%eax
   2ad7f:	mov    -0x150(%rbp),%rcx
   2ad86:	mov    %rbx,%r12
   2ad89:	lea    0x2(%r13),%r10
   2ad8d:	shl    $0x5,%rax
   2ad91:	add    0x70(%rcx),%rax
   2ad95:	movzwl 0x1c(%rax),%ecx
   2ad99:	mov    %rax,%r11
   2ad9c:	mov    %rcx,%rax
   2ad9f:	mov    %ecx,-0x220(%rbp)
   2ada5:	shl    $0x4,%rax
   2ada9:	sub    %rax,%r12
   2adac:	mov    %rax,-0x200(%rbp)
   2adb3:	mov    -0x160(%rbp),%rax
   2adba:	mov    -0x20(%r12),%rcx
   2adbf:	mov    -0x18(%r12),%rdi
   2adc4:	mov    -0x8(%r12),%r9
   2adc9:	mov    -0x10(%r12),%r8
   2adce:	mov    %r10,0x30(%rax)
   2add2:	mov    %rcx,-0x210(%rbp)
   2add9:	mov    %rdi,-0x1f0(%rbp)
   2ade0:	mov    %r9,-0x230(%rbp)
   2ade7:	cmpb   $0x1,0x1e(%r11)
   2adec:	jne    30040 <JS_CallInternal+0x97f0>
   2adf2:	mov    %rcx,%rax
   2adf5:	mov    -0x198(%rbp),%rcx
   2adfc:	mov    (%r11),%rsi
   2adff:	mov    %r10,-0x248(%rbp)
   2ae06:	mov    %r11,-0x240(%rbp)
   2ae0d:	mov    %rax,%rdx
   2ae10:	mov    %rcx,-0x130(%rbp)
   2ae17:	mov    -0x188(%rbp),%rcx
   2ae1e:	mov    %rcx,-0x128(%rbp)
   2ae25:	lea    -0x130(%rbp),%rcx
   2ae2c:	push   %rcx
   2ae2d:	mov    %rdi,%rcx
   2ae30:	mov    %r14,%rdi
   2ae33:	push   %r12
   2ae35:	mov    %r8,-0x238(%rbp)
   2ae3c:	call   4cde0 <plan_try>
   2ae41:	mov    -0x130(%rbp),%rcx
   2ae48:	mov    -0x238(%rbp),%r8
   2ae4f:	mov    -0x240(%rbp),%r11
   2ae56:	mov    -0x248(%rbp),%r10
   2ae5d:	mov    %rcx,-0x198(%rbp)
   2ae64:	mov    -0x128(%rbp),%rcx
   2ae6b:	mov    %rcx,-0x188(%rbp)
   2ae72:	pop    %rcx
   2ae73:	pop    %rsi
   2ae74:	test   %eax,%eax
   2ae76:	jne    2aedf <JS_CallInternal+0x468f>
   2ae78:	cmpl   $0xffffffff,0x10(%r11)
   2ae7d:	je     2ef19 <JS_CallInternal+0x86c9>
   2ae83:	sub    $0x8,%rsp
   2ae87:	mov    -0x1f0(%rbp),%rdx
   2ae8e:	mov    -0x210(%rbp),%rax
   2ae95:	mov    %r10,-0x238(%rbp)
   2ae9c:	push   %r12
   2ae9e:	mov    -0x230(%rbp),%r9
   2aea5:	mov    %r11,%rsi
   2aea8:	mov    %r14,%rdi
   2aeab:	mov    %rdx,%rcx
   2aeae:	mov    %rax,%rdx
   2aeb1:	call   9d9c0 <four_ctor_slow_and_learn>
   2aeb6:	mov    %rax,-0x130(%rbp)
   2aebd:	mov    %rax,-0x198(%rbp)
   2aec4:	xor    %eax,%eax
   2aec6:	mov    %rdx,-0x128(%rbp)
   2aecd:	mov    %rdx,-0x188(%rbp)
   2aed4:	pop    %r9
   2aed6:	pop    %r10
   2aed8:	mov    -0x238(%rbp),%r10
   2aedf:	cmpl   $0x6,-0x188(%rbp)
   2aee6:	je     2ffd7 <JS_CallInternal+0x9787>
   2aeec:	mov    -0x200(%rbp),%rcx
   2aef3:	lea    -0x20(%r12),%rax
   2aef8:	mov    %r13,-0x1f0(%rbp)
   2aeff:	mov    %rbx,%r13
   2af02:	lea    (%rcx,%r12,1),%rbx
   2af06:	mov    %rax,%r12
   2af09:	jmp    2af2d <JS_CallInternal+0x46dd>
   2af0b:	cs nopw 0x0(%rax,%rax,1)
   2af15:	data16 cs nopw 0x0(%rax,%rax,1)
   2af20:	add    $0x10,%r12
   2af24:	cmp    %r12,%rbx
   2af27:	je     2d870 <JS_CallInternal+0x7020>
   2af2d:	mov    0x8(%r12),%rdx
   2af32:	cmp    $0xfffffff6,%edx
   2af35:	jbe    2af20 <JS_CallInternal+0x46d0>
   2af37:	mov    (%r12),%rcx
   2af3b:	mov    -0x4(%rcx),%eax
   2af3e:	sub    $0x1,%eax
   2af41:	mov    %eax,-0x4(%rcx)
   2af44:	test   %eax,%eax
   2af46:	jg     2af20 <JS_CallInternal+0x46d0>
   2af48:	mov    0x10(%r14),%rdi
   2af4c:	mov    %rcx,%rsi
   2af4f:	call   1f560 <__JS_FreeValueRT>
   2af54:	jmp    2af20 <JS_CallInternal+0x46d0>
   2af56:	endbr64
   2af5a:	lea    0x2(%r13),%r10
   2af5e:	movzwl 0x0(%r13),%r9d
   2af63:	mov    -0x30(%rbx),%rsi
   2af67:	mov    %r14,%rdi
   2af6a:	mov    -0x160(%rbp),%rax
   2af71:	mov    -0x28(%rbx),%rdx
   2af75:	lea    -0x20(%rbx),%r8
   2af79:	mov    $0x2,%ecx
   2af7e:	mov    %r10,-0x210(%rbp)
   2af85:	mov    %r10,0x30(%rax)
   2af89:	mov    %r8,-0x1f0(%rbp)
   2af90:	call   affc0 <js_function_apply>
   2af95:	mov    -0x210(%rbp),%r10
   2af9c:	cmp    $0x6,%edx
   2af9f:	mov    %rax,-0x130(%rbp)
   2afa6:	mov    %rdx,-0x128(%rbp)
   2afad:	mov    %rax,-0x198(%rbp)
   2afb4:	mov    %rdx,-0x188(%rbp)
   2afbb:	je     275b0 <JS_CallInternal+0xd60>
   2afc1:	mov    -0x28(%rbx),%rax
   2afc5:	mov    -0x1f0(%rbp),%r8
   2afcc:	cmp    $0xfffffff6,%eax
   2afcf:	jbe    2afe6 <JS_CallInternal+0x4796>
   2afd1:	mov    -0x30(%rbx),%rcx
   2afd5:	mov    -0x4(%rcx),%edx
   2afd8:	sub    $0x1,%edx
   2afdb:	mov    %edx,-0x4(%rcx)
   2afde:	test   %edx,%edx
   2afe0:	jle    30661 <JS_CallInternal+0x9e11>
   2afe6:	mov    0x8(%r8),%rax
   2afea:	cmp    $0xfffffff6,%eax
   2afed:	jbe    2b003 <JS_CallInternal+0x47b3>
   2afef:	mov    (%r8),%rcx
   2aff2:	mov    -0x4(%rcx),%esi
   2aff5:	lea    -0x1(%rsi),%edx
   2aff8:	mov    %edx,-0x4(%rcx)
   2affb:	test   %edx,%edx
   2affd:	jle    2fe9d <JS_CallInternal+0x964d>
   2b003:	mov    -0x8(%rbx),%rax
   2b007:	cmp    $0xfffffff6,%eax
   2b00a:	jbe    2b021 <JS_CallInternal+0x47d1>
   2b00c:	mov    -0x10(%rbx),%rcx
   2b010:	mov    -0x4(%rcx),%edx
   2b013:	sub    $0x1,%edx
   2b016:	mov    %edx,-0x4(%rcx)
   2b019:	test   %edx,%edx
   2b01b:	jle    2febf <JS_CallInternal+0x966f>
   2b021:	mov    -0x198(%rbp),%rax
   2b028:	add    $0x3,%r13
   2b02c:	mov    %rax,-0x30(%rbx)
   2b030:	mov    -0x188(%rbp),%rax
   2b037:	mov    %rax,-0x28(%rbx)
   2b03b:	movzbl -0x1(%r13),%eax
   2b040:	mov    %r8,%rbx
   2b043:	mov    %rax,%r12
   2b046:	mov    (%r15,%rax,8),%rax
   2b04a:	jmp    *%rax
   2b04c:	endbr64
   2b050:	movdqu -0x20(%rbx),%xmm0
   2b055:	movdqu -0x30(%rbx),%xmm1
   2b05a:	add    $0x1,%r13
   2b05e:	movups %xmm1,-0x20(%rbx)
   2b062:	movups %xmm0,-0x30(%rbx)
   2b066:	movzbl -0x1(%r13),%eax
   2b06b:	mov    %rax,%r12
   2b06e:	mov    (%r15,%rax,8),%rax
   2b072:	jmp    *%rax
   2b074:	endbr64
   2b078:	movdqu -0x10(%rbx),%xmm0
   2b07d:	movups %xmm0,(%rbx)
   2b080:	movq   %xmm0,%rax
   2b085:	movdqu -0x20(%rbx),%xmm0
   2b08a:	mov    0x8(%rbx),%rdx
   2b08e:	movups %xmm0,-0x10(%rbx)
   2b092:	movdqu -0x30(%rbx),%xmm0
   2b097:	movups %xmm0,-0x20(%rbx)
   2b09b:	movdqu -0x40(%rbx),%xmm0
   2b0a0:	movups %xmm0,-0x30(%rbx)
   2b0a4:	cmp    $0xfffffff6,%edx
   2b0a7:	jbe    2b0ad <JS_CallInternal+0x485d>
   2b0a9:	addl   $0x1,-0x4(%rax)
   2b0ad:	mov    %rax,-0x40(%rbx)
   2b0b1:	add    $0x1,%r13
   2b0b5:	add    $0x10,%rbx
   2b0b9:	mov    %rdx,-0x48(%rbx)
   2b0bd:	movzbl -0x1(%r13),%eax
   2b0c2:	mov    %rax,%r12
   2b0c5:	mov    (%r15,%rax,8),%rax
   2b0c9:	jmp    *%rax
   2b0cb:	endbr64
   2b0cf:	movdqu -0x10(%rbx),%xmm0
   2b0d4:	movups %xmm0,(%rbx)
   2b0d7:	movq   %xmm0,%rax
   2b0dc:	movdqu -0x20(%rbx),%xmm0
   2b0e1:	mov    0x8(%rbx),%rdx
   2b0e5:	movups %xmm0,-0x10(%rbx)
   2b0e9:	movdqu -0x30(%rbx),%xmm0
   2b0ee:	movups %xmm0,-0x20(%rbx)
   2b0f2:	cmp    $0xfffffff6,%edx
   2b0f5:	jbe    2b0fb <JS_CallInternal+0x48ab>
   2b0f7:	addl   $0x1,-0x4(%rax)
   2b0fb:	mov    %rax,-0x30(%rbx)
   2b0ff:	add    $0x1,%r13
   2b103:	add    $0x10,%rbx
   2b107:	mov    %rdx,-0x38(%rbx)
   2b10b:	movzbl -0x1(%r13),%eax
   2b110:	mov    %rax,%r12
   2b113:	mov    (%r15,%rax,8),%rax
   2b117:	jmp    *%rax
   2b119:	endbr64
   2b11d:	movdqu -0x10(%rbx),%xmm0
   2b122:	movups %xmm0,(%rbx)
   2b125:	movq   %xmm0,%rax
   2b12a:	mov    0x8(%rbx),%rdx
   2b12e:	movdqu -0x20(%rbx),%xmm0
   2b133:	movups %xmm0,-0x10(%rbx)
   2b137:	cmp    $0xfffffff6,%edx
   2b13a:	jbe    2b140 <JS_CallInternal+0x48f0>
   2b13c:	addl   $0x1,-0x4(%rax)
   2b140:	mov    %rax,-0x20(%rbx)
   2b144:	add    $0x1,%r13
   2b148:	add    $0x10,%rbx
   2b14c:	mov    %rdx,-0x28(%rbx)
   2b150:	movzbl -0x1(%r13),%eax
   2b155:	mov    %rax,%r12
   2b158:	mov    (%r15,%rax,8),%rax
   2b15c:	jmp    *%rax
   2b15e:	endbr64
   2b162:	movdqu -0x30(%rbx),%xmm1
   2b167:	movdqu -0x40(%rbx),%xmm0
   2b16c:	add    $0x1,%r13
   2b170:	movups %xmm1,-0x40(%rbx)
   2b174:	movdqu -0x20(%rbx),%xmm1
   2b179:	movups %xmm1,-0x30(%rbx)
   2b17d:	movdqu -0x10(%rbx),%xmm1
   2b182:	movups %xmm0,-0x10(%rbx)
   2b186:	movups %xmm1,-0x20(%rbx)
   2b18a:	movzbl -0x1(%r13),%eax
   2b18f:	mov    %rax,%r12
   2b192:	mov    (%r15,%rax,8),%rax
   2b196:	jmp    *%rax
   2b198:	endbr64
   2b19c:	movdqu -0x20(%rbx),%xmm1
   2b1a1:	movdqu -0x30(%rbx),%xmm0
   2b1a6:	add    $0x1,%r13
   2b1aa:	movups %xmm1,-0x30(%rbx)
   2b1ae:	movdqu -0x10(%rbx),%xmm1
   2b1b3:	movups %xmm0,-0x10(%rbx)
   2b1b7:	movups %xmm1,-0x20(%rbx)
   2b1bb:	movzbl -0x1(%r13),%eax
   2b1c0:	mov    %rax,%r12
   2b1c3:	mov    (%r15,%rax,8),%rax
   2b1c7:	jmp    *%rax
   2b1c9:	endbr64
   2b1cd:	movdqu -0x40(%rbx),%xmm1
   2b1d2:	movdqu -0x50(%rbx),%xmm0
   2b1d7:	add    $0x1,%r13
   2b1db:	movups %xmm1,-0x50(%rbx)
   2b1df:	movdqu -0x30(%rbx),%xmm1
   2b1e4:	movups %xmm1,-0x40(%rbx)
   2b1e8:	movdqu -0x20(%rbx),%xmm1
   2b1ed:	movups %xmm1,-0x30(%rbx)
   2b1f1:	movdqu -0x10(%rbx),%xmm1
   2b1f6:	movups %xmm0,-0x10(%rbx)
   2b1fa:	movups %xmm1,-0x20(%rbx)
   2b1fe:	movzbl -0x1(%r13),%eax
   2b203:	mov    %rax,%r12
   2b206:	mov    (%r15,%rax,8),%rax
   2b20a:	jmp    *%rax
   2b20c:	endbr64
   2b210:	mov    -0x28(%rbx),%rax
   2b214:	mov    -0x30(%rbx),%rcx
   2b218:	cmp    $0xfffffff6,%eax
   2b21b:	jbe    2b22e <JS_CallInternal+0x49de>
   2b21d:	mov    -0x4(%rcx),%esi
   2b220:	lea    -0x1(%rsi),%edx
   2b223:	mov    %edx,-0x4(%rcx)
   2b226:	test   %edx,%edx
   2b228:	jle    2f24c <JS_CallInternal+0x89fc>
   2b22e:	movdqu -0x20(%rbx),%xmm0
   2b233:	add    $0x1,%r13
   2b237:	sub    $0x10,%rbx
   2b23b:	movups %xmm0,-0x20(%rbx)
   2b23f:	movdqu (%rbx),%xmm0
   2b243:	movups %xmm0,-0x10(%rbx)
   2b247:	movzbl -0x1(%r13),%eax
   2b24c:	mov    %rax,%r12
   2b24f:	mov    (%r15,%rax,8),%rax
   2b253:	jmp    *%rax
   2b255:	endbr64
   2b259:	mov    -0x18(%rbx),%rax
   2b25d:	mov    -0x20(%rbx),%rcx
   2b261:	cmp    $0xfffffff6,%eax
   2b264:	jbe    2b277 <JS_CallInternal+0x4a27>
   2b266:	mov    -0x4(%rcx),%esi
   2b269:	lea    -0x1(%rsi),%edx
   2b26c:	mov    %edx,-0x4(%rcx)
   2b26f:	test   %edx,%edx
   2b271:	jle    2f238 <JS_CallInternal+0x89e8>
   2b277:	movdqu -0x10(%rbx),%xmm0
   2b27c:	add    $0x1,%r13
   2b280:	sub    $0x10,%rbx
   2b284:	movups %xmm0,-0x10(%rbx)
   2b288:	movzbl -0x1(%r13),%eax
   2b28d:	mov    %rax,%r12
   2b290:	mov    (%r15,%rax,8),%rax
   2b294:	jmp    *%rax
   2b296:	endbr64
   2b29a:	mov    -0x8(%rbx),%rax
   2b29e:	sub    $0x10,%rbx
   2b2a2:	mov    (%rbx),%rcx
   2b2a5:	cmp    $0xfffffff6,%eax
   2b2a8:	jbe    2b2bb <JS_CallInternal+0x4a6b>
   2b2aa:	mov    -0x4(%rcx),%esi
   2b2ad:	lea    -0x1(%rsi),%edx
   2b2b0:	mov    %edx,-0x4(%rcx)
   2b2b3:	test   %edx,%edx
   2b2b5:	jle    2f224 <JS_CallInternal+0x89d4>
   2b2bb:	movzbl 0x0(%r13),%eax
   2b2c0:	add    $0x1,%r13
   2b2c4:	mov    %rax,%r12
   2b2c7:	mov    (%r15,%rax,8),%rax
   2b2cb:	jmp    *%rax
   2b2cd:	endbr64
   2b2d1:	mov    -0x164(%rbp),%ecx
   2b2d7:	movzwl 0x0(%r13),%eax
   2b2dc:	lea    0x2(%r13),%r10
   2b2e0:	mov    %r14,%rdi
   2b2e3:	mov    %r10,-0x1f0(%rbp)
   2b2ea:	cmp    %ecx,%eax
   2b2ec:	cmovg  %ecx,%eax
   2b2ef:	sub    %eax,%ecx
   2b2f1:	movslq %eax,%rdx
   2b2f4:	shl    $0x4,%rdx
   2b2f8:	mov    %ecx,%esi
   2b2fa:	add    -0x178(%rbp),%rdx
   2b301:	call   4f350 <js_create_array>
   2b306:	mov    -0x1f0(%rbp),%r10
   2b30d:	mov    %rdx,0x8(%rbx)
   2b311:	cmpl   $0x6,0x8(%rbx)
   2b315:	mov    %rax,(%rbx)
   2b318:	je     2fee1 <JS_CallInternal+0x9691>
   2b31e:	movzbl 0x2(%r13),%eax
   2b323:	add    $0x10,%rbx
   2b327:	add    $0x3,%r13
   2b32b:	mov    %rax,%r12
   2b32e:	mov    (%r15,%rax,8),%rax
   2b332:	jmp    *%rax
   2b334:	endbr64
   2b338:	mov    -0x18(%rbx),%rdx
   2b33c:	mov    -0x20(%rbx),%rax
   2b340:	cmp    $0xfffffff6,%edx
   2b343:	jbe    2b349 <JS_CallInternal+0x4af9>
   2b345:	addl   $0x1,-0x4(%rax)
   2b349:	mov    %rdx,0x8(%rbx)
   2b34d:	mov    -0x8(%rbx),%rdx
   2b351:	mov    %rax,(%rbx)
   2b354:	mov    -0x10(%rbx),%rax
   2b358:	cmp    $0xfffffff6,%edx
   2b35b:	jbe    2b361 <JS_CallInternal+0x4b11>
   2b35d:	addl   $0x1,-0x4(%rax)
   2b361:	mov    %rax,0x10(%rbx)
   2b365:	add    $0x1,%r13
   2b369:	add    $0x20,%rbx
   2b36d:	mov    %rdx,-0x8(%rbx)
   2b371:	movzbl -0x1(%r13),%eax
   2b376:	mov    %rax,%r12
   2b379:	mov    (%r15,%rax,8),%rax
   2b37d:	jmp    *%rax
   2b37f:	endbr64
   2b383:	mov    -0x28(%rbx),%rdx
   2b387:	mov    -0x30(%rbx),%rax
   2b38b:	cmp    $0xfffffff6,%edx
   2b38e:	jbe    2b394 <JS_CallInternal+0x4b44>
   2b390:	addl   $0x1,-0x4(%rax)
   2b394:	mov    %rdx,0x8(%rbx)
   2b398:	mov    -0x18(%rbx),%rdx
   2b39c:	mov    %rax,(%rbx)
   2b39f:	mov    -0x20(%rbx),%rax
   2b3a3:	cmp    $0xfffffff6,%edx
   2b3a6:	jbe    2b3ac <JS_CallInternal+0x4b5c>
   2b3a8:	addl   $0x1,-0x4(%rax)
   2b3ac:	mov    %rdx,0x18(%rbx)
   2b3b0:	mov    -0x8(%rbx),%rdx
   2b3b4:	mov    %rax,0x10(%rbx)
   2b3b8:	mov    -0x10(%rbx),%rax
   2b3bc:	cmp    $0xfffffff6,%edx
   2b3bf:	jbe    2b3c5 <JS_CallInternal+0x4b75>
   2b3c1:	addl   $0x1,-0x4(%rax)
   2b3c5:	mov    %rax,0x20(%rbx)
   2b3c9:	add    $0x1,%r13
   2b3cd:	add    $0x30,%rbx
   2b3d1:	mov    %rdx,-0x8(%rbx)
   2b3d5:	movzbl -0x1(%r13),%eax
   2b3da:	mov    %rax,%r12
   2b3dd:	mov    (%r15,%rax,8),%rax
   2b3e1:	jmp    *%rax
   2b3e3:	endbr64
   2b3e7:	mov    -0x8(%rbx),%rdx
   2b3eb:	mov    -0x10(%rbx),%rax
   2b3ef:	cmp    $0xfffffff6,%edx
   2b3f2:	jbe    2b3f8 <JS_CallInternal+0x4ba8>
   2b3f4:	addl   $0x1,-0x4(%rax)
   2b3f8:	mov    %rax,(%rbx)
   2b3fb:	add    $0x1,%r13
   2b3ff:	add    $0x10,%rbx
   2b403:	mov    %rdx,-0x8(%rbx)
   2b407:	movzbl -0x1(%r13),%eax
   2b40c:	mov    %rax,%r12
   2b40f:	mov    (%r15,%rax,8),%rax
   2b413:	jmp    *%rax
   2b415:	endbr64
   2b419:	movdqu -0x20(%rbx),%xmm2
   2b41e:	movdqu -0x40(%rbx),%xmm1
   2b423:	add    $0x1,%r13
   2b427:	movdqu -0x30(%rbx),%xmm0
   2b42c:	movups %xmm2,-0x40(%rbx)
   2b430:	movdqu -0x10(%rbx),%xmm2
   2b435:	movups %xmm1,-0x20(%rbx)
   2b439:	movups %xmm2,-0x30(%rbx)
   2b43d:	movups %xmm0,-0x10(%rbx)
   2b441:	movzbl -0x1(%r13),%eax
   2b446:	mov    %rax,%r12
   2b449:	mov    (%r15,%rax,8),%rax
   2b44d:	jmp    *%rax
   2b44f:	endbr64
   2b453:	movdqu -0x20(%rbx),%xmm0
   2b458:	movdqu -0x10(%rbx),%xmm1
   2b45d:	add    $0x1,%r13
   2b461:	movups %xmm1,-0x20(%rbx)
   2b465:	movups %xmm0,-0x10(%rbx)
   2b469:	movzbl -0x1(%r13),%eax
   2b46e:	mov    %rax,%r12
   2b471:	mov    (%r15,%rax,8),%rax
   2b475:	jmp    *%rax
   2b477:	endbr64
   2b47b:	movdqu -0x30(%rbx),%xmm1
   2b480:	movdqu -0x20(%rbx),%xmm0
   2b485:	add    $0x1,%r13
   2b489:	movups %xmm1,-0x20(%rbx)
   2b48d:	movdqu -0x40(%rbx),%xmm1
   2b492:	movups %xmm1,-0x30(%rbx)
   2b496:	movdqu -0x50(%rbx),%xmm1
   2b49b:	movups %xmm0,-0x50(%rbx)
   2b49f:	movups %xmm1,-0x40(%rbx)
   2b4a3:	movzbl -0x1(%r13),%eax
   2b4a8:	mov    %rax,%r12
   2b4ab:	mov    (%r15,%rax,8),%rax
   2b4af:	jmp    *%rax
   2b4b1:	endbr64
   2b4b5:	movdqu -0x30(%rbx),%xmm1
   2b4ba:	movdqu -0x20(%rbx),%xmm0
   2b4bf:	add    $0x1,%r13
   2b4c3:	movups %xmm1,-0x20(%rbx)
   2b4c7:	movdqu -0x40(%rbx),%xmm1
   2b4cc:	movups %xmm0,-0x40(%rbx)
   2b4d0:	movups %xmm1,-0x30(%rbx)
   2b4d4:	movzbl -0x1(%r13),%eax
   2b4d9:	mov    %rax,%r12
   2b4dc:	mov    (%r15,%rax,8),%rax
   2b4e0:	jmp    *%rax
   2b4e2:	endbr64
   2b4e6:	jmp    26c2d <JS_CallInternal+0x3dd>
   2b4eb:	endbr64
   2b4ef:	mov    0x30(%r14),%rsi
   2b4f3:	movzwl 0x0(%r13),%r9d
   2b4f8:	lea    0x2(%r13),%r10
   2b4fc:	xor    %ecx,%ecx
   2b4fe:	mov    $0x2,%edx
   2b503:	mov    %r14,%rdi
   2b506:	mov    %r10,-0x1f0(%rbp)
   2b50d:	addl   $0x1,-0x4(%rsi)
   2b511:	mov    %r9,%r8
   2b514:	shl    $0x4,%r8
   2b518:	mov    %r9d,-0x210(%rbp)
   2b51f:	sub    %r8,%rbx
   2b522:	mov    %r9,-0x220(%rbp)
   2b529:	mov    %r8,-0x198(%rbp)
   2b530:	mov    %rbx,%r12
   2b533:	call   4c530 <JS_NewObjectFromShape>
   2b538:	mov    -0x198(%rbp),%r8
   2b53f:	mov    -0x1f0(%rbp),%r10
   2b546:	cmp    $0x6,%edx
   2b549:	mov    %rdx,-0x188(%rbp)
   2b550:	mov    -0x210(%rbp),%r9d
   2b557:	mov    %rax,%rbx
   2b55a:	je     2efe2 <JS_CallInternal+0x8792>
   2b560:	test   %r9d,%r9d
   2b563:	jne    2e0b8 <JS_CallInternal+0x7868>
   2b569:	mov    %rbx,%rax
   2b56c:	mov    %rbx,-0x198(%rbp)
   2b573:	lea    0x10(%r12),%rbx
   2b578:	add    $0x3,%r13
   2b57c:	mov    %rax,(%r12)
   2b580:	mov    -0x188(%rbp),%rax
   2b587:	mov    %rax,0x8(%r12)
   2b58c:	movzbl -0x1(%r13),%eax
   2b591:	mov    %rax,%r12
   2b594:	mov    (%r15,%rax,8),%rax
   2b598:	jmp    *%rax
   2b59a:	endbr64
   2b59e:	movswl 0x0(%r13),%eax
   2b5a3:	add    $0x10,%rbx
   2b5a7:	add    $0x3,%r13
   2b5ab:	movq   $0x0,-0x8(%rbx)
   2b5b3:	mov    %rax,-0x10(%rbx)
   2b5b7:	movzbl -0x1(%r13),%eax
   2b5bc:	mov    %rax,%r12
   2b5bf:	mov    (%r15,%rax,8),%rax
   2b5c3:	jmp    *%rax
   2b5c5:	endbr64
   2b5c9:	mov    -0x8(%rbx),%rax
   2b5cd:	mov    -0x18(%rbx),%r10
   2b5d1:	mov    -0x20(%rbx),%r9
   2b5d5:	mov    -0x10(%rbx),%r11
   2b5d9:	mov    %rax,-0x1f0(%rbp)
   2b5e0:	cmp    $0xffffffff,%r10d
   2b5e4:	jne    2b650 <JS_CallInternal+0x4e00>
   2b5e6:	cmpw   $0x1a,0x12(%r9)
   2b5ec:	jne    2b650 <JS_CallInternal+0x4e00>
   2b5ee:	mov    -0x1f0(%rbp),%eax
   2b5f4:	test   %eax,%eax
   2b5f6:	jne    2e65d <JS_CallInternal+0x7e0d>
   2b5fc:	cmp    0x38(%r9),%r11d
   2b600:	jae    2b6f2 <JS_CallInternal+0x4ea2>
   2b606:	mov    0x30(%r9),%rax
   2b60a:	mov    %r11d,%r11d
   2b60d:	mov    (%rax,%r11,4),%r12d
   2b611:	mov    -0x4(%r9),%eax
   2b615:	sub    $0x1,%eax
   2b618:	mov    %eax,-0x4(%r9)
   2b61c:	test   %eax,%eax
   2b61e:	jle    3149a <JS_CallInternal+0xac4a>
   2b624:	mov    %r12,-0x20(%rbx)
   2b628:	add    $0x1,%r13
   2b62c:	sub    $0x10,%rbx
   2b630:	movq   $0x0,-0x8(%rbx)
   2b638:	movzbl -0x1(%r13),%eax
   2b63d:	mov    %rax,%r12
   2b640:	mov    (%r15,%rax,8),%rax
   2b644:	jmp    *%rax
   2b646:	cs nopw 0x0(%rax,%rax,1)
   2b650:	mov    -0x150(%rbp),%rdi
   2b657:	mov    $0x43,%edx
   2b65c:	mov    %r13,%rsi
   2b65f:	call   14dd0 <typed_deopt>
   2b664:	mov    -0x8(%rbx),%rax
   2b668:	mov    -0x18(%rbx),%r10
   2b66c:	mov    -0x20(%rbx),%r9
   2b670:	mov    -0x10(%rbx),%r11
   2b674:	mov    %rax,-0x1f0(%rbp)
   2b67b:	cmp    $0xffffffff,%r10d
   2b67f:	jne    2b73b <JS_CallInternal+0x4eeb>
   2b685:	test   %eax,%eax
   2b687:	jne    31bd0 <JS_CallInternal+0xb380>
   2b68d:	cmpw   $0x2,0x12(%r9)
   2b693:	jne    2b6f2 <JS_CallInternal+0x4ea2>
   2b695:	cmp    0x38(%r9),%r11d
   2b699:	jae    2b73b <JS_CallInternal+0x4eeb>
   2b69f:	mov    %r11d,%r11d
   2b6a2:	shl    $0x4,%r11
   2b6a6:	add    0x30(%r9),%r11
   2b6aa:	mov    0x8(%r11),%r12
   2b6ae:	mov    (%r11),%rax
   2b6b1:	cmp    $0xfffffff6,%r12d
   2b6b5:	jbe    2b6bb <JS_CallInternal+0x4e6b>
   2b6b7:	addl   $0x1,-0x4(%rax)
   2b6bb:	cmp    $0xfffffff6,%r10d
   2b6bf:	jbe    2b6d4 <JS_CallInternal+0x4e84>
   2b6c1:	mov    -0x4(%r9),%ecx
   2b6c5:	lea    -0x1(%rcx),%edx
   2b6c8:	mov    %edx,-0x4(%r9)
   2b6cc:	test   %edx,%edx
   2b6ce:	jle    2def0 <JS_CallInternal+0x76a0>
   2b6d4:	mov    %r12,-0x18(%rbx)
   2b6d8:	add    $0x1,%r13
   2b6dc:	sub    $0x10,%rbx
   2b6e0:	mov    %rax,-0x10(%rbx)
   2b6e4:	movzbl -0x1(%r13),%eax
   2b6e9:	mov    %rax,%r12
   2b6ec:	mov    (%r15,%rax,8),%rax
   2b6f0:	jmp    *%rax
   2b6f2:	cmp    $0x43,%r12d
   2b6f6:	jne    2b73b <JS_CallInternal+0x4eeb>
   2b6f8:	mov    -0x1f0(%rbp),%rdi
   2b6ff:	mov    %r9,%rdx
   2b702:	mov    %r11,%rcx
   2b705:	mov    %r13,%rsi
   2b708:	mov    %r10,-0x220(%rbp)
   2b70f:	mov    %rdi,%r8
   2b712:	mov    -0x150(%rbp),%rdi
   2b719:	mov    %r9,-0x210(%rbp)
   2b720:	call   19ea0 <typed_get_extra.isra.0>
   2b725:	mov    -0x210(%rbp),%r9
   2b72c:	mov    -0x220(%rbp),%r10
   2b733:	cmp    $0x4,%edx
   2b736:	mov    %rdx,%r12
   2b739:	jne    2b6bb <JS_CallInternal+0x4e6b>
   2b73b:	mov    -0x160(%rbp),%rax
   2b742:	mov    %r10,%rdx
   2b745:	mov    %r11,%rcx
   2b748:	mov    %r9,%rsi
   2b74b:	mov    -0x1f0(%rbp),%rdi
   2b752:	mov    %r9,-0x220(%rbp)
   2b759:	mov    %r13,0x30(%rax)
   2b75d:	mov    %rdi,%r8
   2b760:	mov    %r14,%rdi
   2b763:	mov    %r10,-0x210(%rbp)
   2b76a:	call   32350 <JS_GetPropertyValue>
   2b76f:	mov    %rdx,%r12
   2b772:	cmp    $0x6,%edx
   2b775:	je     2f1af <JS_CallInternal+0x895f>
   2b77b:	mov    -0x210(%rbp),%r10
   2b782:	mov    -0x220(%rbp),%r9
   2b789:	jmp    2b6bb <JS_CallInternal+0x4e6b>
   2b78e:	endbr64
   2b792:	mov    -0x8(%rbx),%rax
   2b796:	mov    -0x18(%rbx),%r10
   2b79a:	mov    -0x20(%rbx),%r9
   2b79e:	mov    -0x10(%rbx),%r11
   2b7a2:	mov    %rax,-0x1f0(%rbp)
   2b7a9:	cmp    $0xffffffff,%r10d
   2b7ad:	jne    2b650 <JS_CallInternal+0x4e00>
   2b7b3:	cmpw   $0x17,0x12(%r9)
   2b7b9:	jne    2b650 <JS_CallInternal+0x4e00>
   2b7bf:	mov    -0x1f0(%rbp),%eax
   2b7c5:	test   %eax,%eax
   2b7c7:	jne    2e65d <JS_CallInternal+0x7e0d>
   2b7cd:	cmp    0x38(%r9),%r11d
   2b7d1:	jae    2b6f2 <JS_CallInternal+0x4ea2>
   2b7d7:	mov    0x30(%r9),%rax
   2b7db:	mov    %r11d,%r11d
   2b7de:	movzbl (%rax,%r11,1),%r12d
   2b7e3:	mov    -0x4(%r9),%eax
   2b7e7:	sub    $0x1,%eax
   2b7ea:	mov    %eax,-0x4(%r9)
   2b7ee:	test   %eax,%eax
   2b7f0:	jle    314d9 <JS_CallInternal+0xac89>
   2b7f6:	mov    %r12,-0x20(%rbx)
   2b7fa:	add    $0x1,%r13
   2b7fe:	sub    $0x10,%rbx
   2b802:	movq   $0x0,-0x8(%rbx)
   2b80a:	movzbl -0x1(%r13),%eax
   2b80f:	mov    %rax,%r12
   2b812:	mov    (%r15,%rax,8),%rax
   2b816:	jmp    *%rax
   2b818:	endbr64
   2b81c:	jmp    26b40 <JS_CallInternal+0x2f0>
   2b821:	endbr64
   2b825:	mov    -0x8(%rbx),%rcx
   2b829:	mov    -0x18(%rbx),%rsi
   2b82d:	mov    -0x20(%rbx),%rax
   2b831:	mov    -0x10(%rbx),%rdx
   2b835:	mov    %ecx,%edi
   2b837:	or     %esi,%edi
   2b839:	jne    2f8e6 <JS_CallInternal+0x9096>
   2b83f:	cmp    %edx,%eax
   2b841:	movq   $0x1,-0x18(%rbx)
   2b849:	setl   %al
   2b84c:	sub    $0x10,%rbx
   2b850:	movzbl %al,%eax
   2b853:	mov    %rax,-0x10(%rbx)
   2b857:	movzbl 0x0(%r13),%eax
   2b85c:	add    $0x1,%r13
   2b860:	mov    %rax,%r12
   2b863:	mov    (%r15,%rax,8),%rax
   2b867:	jmp    *%rax
   2b869:	endbr64
   2b86d:	mov    -0x8(%rbx),%rdx
   2b871:	or     -0x18(%rbx),%edx
   2b874:	mov    -0x20(%rbx),%rax
   2b878:	mov    -0x10(%rbx),%rcx
   2b87c:	jne    300e0 <JS_CallInternal+0x9890>
   2b882:	xor    %ecx,%eax
   2b884:	movq   $0x0,-0x18(%rbx)
   2b88c:	sub    $0x10,%rbx
   2b890:	mov    %rax,-0x10(%rbx)
   2b894:	movzbl 0x0(%r13),%eax
   2b899:	add    $0x1,%r13
   2b89d:	mov    %rax,%r12
   2b8a0:	mov    (%r15,%rax,8),%rax
   2b8a4:	jmp    *%rax
   2b8a6:	endbr64
   2b8aa:	mov    -0x8(%rbx),%rdx
   2b8ae:	or     -0x18(%rbx),%edx
   2b8b1:	mov    -0x20(%rbx),%rax
   2b8b5:	mov    -0x10(%rbx),%rcx
   2b8b9:	jne    3059a <JS_CallInternal+0x9d4a>
   2b8bf:	sar    %cl,%eax
   2b8c1:	movq   $0x0,-0x18(%rbx)
   2b8c9:	sub    $0x10,%rbx
   2b8cd:	mov    %rax,-0x10(%rbx)
   2b8d1:	movzbl 0x0(%r13),%eax
   2b8d6:	add    $0x1,%r13
   2b8da:	mov    %rax,%r12
   2b8dd:	mov    (%r15,%rax,8),%rax
   2b8e1:	jmp    *%rax
   2b8e3:	endbr64
   2b8e7:	jmp    26b40 <JS_CallInternal+0x2f0>
   2b8ec:	endbr64
   2b8f0:	mov    -0x160(%rbp),%rax
   2b8f7:	mov    -0x10(%rbx),%rsi
   2b8fb:	mov    %r14,%rdi
   2b8fe:	mov    -0x8(%rbx),%rdx
   2b902:	mov    %r13,0x30(%rax)
   2b906:	call   726f0 <build_for_in_iterator>
   2b90b:	mov    %r13,%r10
   2b90e:	mov    %rax,-0x10(%rbx)
   2b912:	mov    %rdx,-0x8(%rbx)
   2b916:	cmpl   $0x6,-0x8(%rbx)
   2b91a:	je     275b0 <JS_CallInternal+0xd60>
   2b920:	movzbl 0x0(%r13),%eax
   2b925:	add    $0x1,%r13
   2b929:	mov    %rax,%r12
   2b92c:	mov    (%r15,%rax,8),%rax
   2b930:	jmp    *%rax
   2b932:	endbr64
   2b936:	mov    -0x8(%rbx),%r11d
   2b93a:	mov    -0x10(%rbx),%rax
   2b93e:	test   %r11d,%r11d
   2b941:	jne    2ee90 <JS_CallInternal+0x8640>
   2b947:	mov    -0x150(%rbp),%rcx
   2b94e:	cmp    0x20(%rcx),%eax
   2b951:	jae    2ee90 <JS_CallInternal+0x8640>
   2b957:	mov    -0x150(%rbp),%rcx
   2b95e:	mov    %eax,%eax
   2b960:	sub    $0x10,%rbx
   2b964:	add    0x18(%rcx),%rax
   2b968:	lea    0x1(%rax),%r13
   2b96c:	movzbl (%rax),%eax
   2b96f:	mov    %rax,%r12
   2b972:	jmp    *(%r15,%rax,8)
   2b976:	endbr64
   2b97a:	movslq 0x0(%r13),%rax
   2b97e:	mov    -0x150(%rbp),%rcx
   2b985:	lea    0x4(%r13),%rdx
   2b989:	add    $0x10,%rbx
   2b98d:	sub    0x18(%rcx),%edx
   2b990:	add    %r13,%rax
   2b993:	movq   $0x0,-0x8(%rbx)
   2b99b:	mov    %rdx,-0x10(%rbx)
   2b99f:	lea    0x1(%rax),%r13
   2b9a3:	movzbl (%rax),%eax
   2b9a6:	mov    %rax,%r12
   2b9a9:	jmp    *(%r15,%rax,8)
   2b9ad:	endbr64
   2b9b1:	movslq 0x0(%r13),%rax
   2b9b5:	mov    -0x150(%rbp),%rcx
   2b9bc:	add    $0x10,%rbx
   2b9c0:	add    %r13,%rax
   2b9c3:	sub    0x18(%rcx),%eax
   2b9c6:	movq   $0x5,-0x8(%rbx)
   2b9ce:	add    $0x5,%r13
   2b9d2:	mov    %rax,-0x10(%rbx)
   2b9d6:	movzbl -0x1(%r13),%eax
   2b9db:	mov    %rax,%r12
   2b9de:	mov    (%r15,%rax,8),%rax
   2b9e2:	jmp    *%rax
   2b9e4:	endbr64
   2b9e8:	mov    -0x8(%rbx),%rdx
   2b9ec:	mov    -0x10(%rbx),%rax
   2b9f0:	lea    0x1(%r13),%r10
   2b9f4:	cmp    $0x3,%edx
   2b9f7:	ja     2e4cc <JS_CallInternal+0x7c7c>
   2b9fd:	sub    $0x10,%rbx
   2ba01:	test   %eax,%eax
   2ba03:	jne    2ba12 <JS_CallInternal+0x51c2>
   2ba05:	movsbl 0x0(%r13),%eax
   2ba0a:	sub    $0x1,%eax
   2ba0d:	cltq
   2ba0f:	add    %rax,%r10
   2ba12:	mov    0x1a8(%r14),%eax
   2ba19:	sub    $0x1,%eax
   2ba1c:	mov    %eax,0x1a8(%r14)
   2ba23:	test   %eax,%eax
   2ba25:	jle    2f5ae <JS_CallInternal+0x8d5e>
   2ba2b:	movzbl (%r10),%eax
   2ba2f:	lea    0x1(%r10),%r13
   2ba33:	mov    %rax,%r12
   2ba36:	jmp    *(%r15,%rax,8)
   2ba3a:	endbr64
   2ba3e:	mov    -0x8(%rbx),%rdx
   2ba42:	mov    -0x10(%rbx),%rax
   2ba46:	lea    0x1(%r13),%r10
   2ba4a:	cmp    $0x3,%edx
   2ba4d:	ja     2e4ae <JS_CallInternal+0x7c5e>
   2ba53:	sub    $0x10,%rbx
   2ba57:	test   %eax,%eax
   2ba59:	je     2ba68 <JS_CallInternal+0x5218>
   2ba5b:	movsbl 0x0(%r13),%eax
   2ba60:	sub    $0x1,%eax
   2ba63:	cltq
   2ba65:	add    %rax,%r10
   2ba68:	mov    0x1a8(%r14),%eax
   2ba6f:	sub    $0x1,%eax
   2ba72:	mov    %eax,0x1a8(%r14)
   2ba79:	test   %eax,%eax
   2ba7b:	jle    2f926 <JS_CallInternal+0x90d6>
   2ba81:	movzbl (%r10),%eax
   2ba85:	lea    0x1(%r10),%r13
   2ba89:	mov    %rax,%r12
   2ba8c:	jmp    *(%r15,%rax,8)
   2ba90:	endbr64
   2ba94:	mov    -0x8(%rbx),%rdx
   2ba98:	mov    -0x10(%rbx),%rax
   2ba9c:	lea    0x4(%r13),%r10
   2baa0:	cmp    $0x3,%edx
   2baa3:	ja     2e490 <JS_CallInternal+0x7c40>
   2baa9:	sub    $0x10,%rbx
   2baad:	test   %eax,%eax
   2baaf:	jne    2babd <JS_CallInternal+0x526d>
   2bab1:	mov    0x0(%r13),%eax
   2bab5:	sub    $0x4,%eax
   2bab8:	cltq
   2baba:	add    %rax,%r10
   2babd:	mov    0x1a8(%r14),%eax
   2bac4:	sub    $0x1,%eax
   2bac7:	mov    %eax,0x1a8(%r14)
   2bace:	test   %eax,%eax
   2bad0:	jle    2fdec <JS_CallInternal+0x959c>
   2bad6:	movzbl (%r10),%eax
   2bada:	lea    0x1(%r10),%r13
   2bade:	mov    %rax,%r12
   2bae1:	jmp    *(%r15,%rax,8)
   2bae5:	endbr64
   2bae9:	movslq 0x0(%r13),%rax
   2baed:	movq   $0x7,0x8(%rbx)
   2baf5:	add    $0x5,%r13
   2baf9:	add    $0x10,%rbx
   2bafd:	mov    %rax,-0x10(%rbx)
   2bb01:	movzbl -0x1(%r13),%eax
   2bb06:	mov    %rax,%r12
   2bb09:	mov    (%r15,%rax,8),%rax
   2bb0d:	jmp    *%rax
   2bb0f:	endbr64
   2bb13:	mov    -0x8(%rbx),%rax
   2bb17:	or     -0x18(%rbx),%eax
   2bb1a:	mov    -0x20(%rbx),%rcx
   2bb1e:	mov    -0x10(%rbx),%rdx
   2bb22:	jne    2bbab <JS_CallInternal+0x535b>
   2bb28:	pxor   %xmm0,%xmm0
   2bb2c:	pxor   %xmm1,%xmm1
   2bb30:	cvtsi2sd %ecx,%xmm0
   2bb34:	cvtsi2sd %edx,%xmm1
   2bb38:	divsd  %xmm1,%xmm0
   2bb3c:	comisd 0xb793c(%rip),%xmm0        # e3480 <__PRETTY_FUNCTION__.0+0xc0>
   2bb44:	movq   %xmm0,%rax
   2bb49:	jb     2da01 <JS_CallInternal+0x71b1>
   2bb4f:	movsd  0xb7931(%rip),%xmm1        # e3488 <__PRETTY_FUNCTION__.0+0xc8>
   2bb57:	comisd %xmm0,%xmm1
   2bb5b:	jb     2da01 <JS_CallInternal+0x71b1>
   2bb61:	cvttsd2si %xmm0,%ecx
   2bb65:	pxor   %xmm7,%xmm7
   2bb69:	mov    $0x8,%edx
   2bb6e:	cvtsi2sd %ecx,%xmm7
   2bb72:	movq   %xmm7,%rsi
   2bb77:	mov    %ecx,%ecx
   2bb79:	cmp    %rsi,%rax
   2bb7c:	mov    $0x0,%esi
   2bb81:	cmove  %rsi,%rdx
   2bb85:	cmove  %rcx,%rax
   2bb89:	mov    %rax,-0x20(%rbx)
   2bb8d:	add    $0x1,%r13
   2bb91:	sub    $0x10,%rbx
   2bb95:	mov    %rdx,-0x8(%rbx)
   2bb99:	movzbl -0x1(%r13),%eax
   2bb9e:	mov    %rax,%r12
   2bba1:	mov    (%r15,%rax,8),%rax
   2bba5:	jmp    *%rax
   2bba7:	endbr64
   2bbab:	mov    -0x160(%rbp),%rax
   2bbb2:	mov    %r12d,%edx
   2bbb5:	mov    %rbx,%rsi
   2bbb8:	mov    %r14,%rdi
   2bbbb:	mov    %r13,0x30(%rax)
   2bbbf:	call   58a70 <js_binary_arith_slow>
   2bbc4:	test   %eax,%eax
   2bbc6:	jne    31671 <JS_CallInternal+0xae21>
   2bbcc:	movzbl 0x0(%r13),%eax
   2bbd1:	sub    $0x10,%rbx
   2bbd5:	add    $0x1,%r13
   2bbd9:	mov    %rax,%r12
   2bbdc:	mov    (%r15,%rax,8),%rax
   2bbe0:	jmp    *%rax
   2bbe2:	endbr64
   2bbe6:	mov    -0x8(%rbx),%rdx
   2bbea:	mov    -0x18(%rbx),%rsi
   2bbee:	mov    -0x20(%rbx),%rax
   2bbf2:	mov    -0x10(%rbx),%rcx
   2bbf6:	mov    %edx,%edi
   2bbf8:	or     %esi,%edi
   2bbfa:	jne    2f726 <JS_CallInternal+0x8ed6>
   2bc00:	movslq %eax,%rdx
   2bc03:	movslq %ecx,%rsi
   2bc06:	sub    %ecx,%eax
   2bc08:	sub    %rsi,%rdx
   2bc0b:	movslq %eax,%rcx
   2bc0e:	cmp    %rdx,%rcx
   2bc11:	jne    2f70b <JS_CallInternal+0x8ebb>
   2bc17:	mov    %eax,%eax
   2bc19:	movq   $0x0,-0x18(%rbx)
   2bc21:	mov    %rax,-0x20(%rbx)
   2bc25:	movzbl 0x0(%r13),%eax
   2bc2a:	sub    $0x10,%rbx
   2bc2e:	add    $0x1,%r13
   2bc32:	mov    %rax,%r12
   2bc35:	mov    (%r15,%rax,8),%rax
   2bc39:	jmp    *%rax
   2bc3b:	endbr64
   2bc3f:	mov    -0x8(%rbx),%rax
   2bc43:	mov    -0x18(%rbx),%rdx
   2bc47:	mov    -0x20(%rbx),%rsi
   2bc4b:	mov    -0x10(%rbx),%rcx
   2bc4f:	mov    %eax,%edi
   2bc51:	or     %edx,%edi
   2bc53:	jne    3069b <JS_CallInternal+0x9e4b>
   2bc59:	movslq %ecx,%rdx
   2bc5c:	movslq %esi,%rax
   2bc5f:	imul   %rdx,%rax
   2bc63:	movslq %eax,%rdx
   2bc66:	cmp    %rax,%rdx
   2bc69:	jne    3067c <JS_CallInternal+0x9e2c>
   2bc6f:	test   %rdx,%rdx
   2bc72:	je     30715 <JS_CallInternal+0x9ec5>
   2bc78:	and    $0xffffffff,%eax
   2bc7b:	movq   $0x0,-0x18(%rbx)
   2bc83:	sub    $0x10,%rbx
   2bc87:	mov    %rax,-0x10(%rbx)
   2bc8b:	movzbl 0x0(%r13),%eax
   2bc90:	add    $0x1,%r13
   2bc94:	mov    %rax,%r12
   2bc97:	mov    (%r15,%rax,8),%rax
   2bc9b:	jmp    *%rax
   2bc9d:	endbr64
   2bca1:	movzbl 0x0(%r13),%r12d
   2bca6:	mov    -0x8(%rbx),%rdx
   2bcaa:	lea    0x1(%r13),%r10
   2bcae:	mov    -0x10(%rbx),%rcx
   2bcb2:	shl    $0x4,%r12
   2bcb6:	add    -0x170(%rbp),%r12
   2bcbd:	mov    %edx,%esi
   2bcbf:	mov    0x8(%r12),%rax
   2bcc4:	or     %eax,%esi
   2bcc6:	jne    30478 <JS_CallInternal+0x9c28>
   2bccc:	mov    (%r12),%rax
   2bcd0:	movslq %ecx,%rsi
   2bcd3:	movslq %eax,%rdx
   2bcd6:	add    %ecx,%eax
   2bcd8:	add    %rsi,%rdx
   2bcdb:	movslq %eax,%rcx
   2bcde:	cmp    %rdx,%rcx
   2bce1:	jne    302a7 <JS_CallInternal+0x9a57>
   2bce7:	mov    %eax,%eax
   2bce9:	mov    %rax,(%r12)
   2bced:	xor    %eax,%eax
   2bcef:	mov    %rax,0x8(%r12)
   2bcf4:	sub    $0x10,%rbx
   2bcf8:	movzbl 0x1(%r13),%eax
   2bcfd:	add    $0x2,%r13
   2bd01:	mov    %rax,%r12
   2bd04:	mov    (%r15,%rax,8),%rax
   2bd08:	jmp    *%rax
   2bd0a:	endbr64
   2bd0e:	mov    -0x8(%rbx),%rax
   2bd12:	or     -0x18(%rbx),%eax
   2bd15:	mov    -0x20(%rbx),%rsi
   2bd19:	mov    -0x10(%rbx),%rdx
   2bd1d:	jne    2bbab <JS_CallInternal+0x535b>
   2bd23:	mov    %esi,%eax
   2bd25:	mov    %edx,%ecx
   2bd27:	test   %esi,%esi
   2bd29:	js     2bbab <JS_CallInternal+0x535b>
   2bd2f:	test   %edx,%edx
   2bd31:	jle    2bbab <JS_CallInternal+0x535b>
   2bd37:	cltd
   2bd38:	movq   $0x0,-0x18(%rbx)
   2bd40:	add    $0x1,%r13
   2bd44:	sub    $0x10,%rbx
   2bd48:	idiv   %ecx
   2bd4a:	movslq %edx,%rdx
   2bd4d:	mov    %rdx,-0x10(%rbx)
   2bd51:	movzbl -0x1(%r13),%eax
   2bd56:	mov    %rax,%r12
   2bd59:	mov    (%r15,%rax,8),%rax
   2bd5d:	jmp    *%rax
   2bd5f:	endbr64
   2bd63:	jmp    26b40 <JS_CallInternal+0x2f0>
   2bd68:	endbr64
   2bd6c:	jmp    26b40 <JS_CallInternal+0x2f0>
   2bd71:	endbr64
   2bd75:	jmp    26b40 <JS_CallInternal+0x2f0>
   2bd7a:	endbr64
   2bd7e:	mov    -0x150(%rbp),%rcx
   2bd85:	mov    0x0(%r13),%eax
   2bd89:	shl    $0x4,%rax
   2bd8d:	add    0x50(%rcx),%rax
   2bd91:	lea    0x10(%rbx),%rcx
   2bd95:	mov    (%rax),%rdx
   2bd98:	mov    0x8(%rax),%rax
   2bd9c:	cmp    $0xfffffff6,%eax
   2bd9f:	jbe    2bda5 <JS_CallInternal+0x5555>
   2bda1:	addl   $0x1,-0x4(%rdx)
   2bda5:	mov    %rdx,(%rbx)
   2bda8:	add    $0x5,%r13
   2bdac:	mov    %rax,0x8(%rbx)
   2bdb0:	movzbl -0x1(%r13),%eax
   2bdb5:	mov    %rcx,%rbx
   2bdb8:	mov    %rax,%r12
   2bdbb:	mov    (%r15,%rax,8),%rax
   2bdbf:	jmp    *%rax
   2bdc1:	endbr64
   2bdc5:	mov    0x0(%r13),%eax
   2bdc9:	movq   $0x0,0x8(%rbx)
   2bdd1:	add    $0x5,%r13
   2bdd5:	add    $0x10,%rbx
   2bdd9:	mov    %rax,-0x10(%rbx)
   2bddd:	movzbl -0x1(%r13),%eax
   2bde2:	mov    %rax,%r12
   2bde5:	mov    (%r15,%rax,8),%rax
   2bde9:	jmp    *%rax
   2bdeb:	endbr64
   2bdef:	mov    -0x8(%rbx),%rax
   2bdf3:	mov    0x0(%r13),%ecx
   2bdf7:	lea    0x4(%r13),%r10
   2bdfb:	mov    -0x10(%rbx),%r9
   2bdff:	cmp    $0xffffffff,%eax
   2be02:	jne    2db0d <JS_CallInternal+0x72bd>
   2be08:	mov    %r9,%r8
   2be0b:	nopl   0x0(%rax,%rax,1)
   2be10:	mov    0x18(%r8),%rdi
   2be14:	mov    0x18(%rdi),%esi
   2be17:	mov    %esi,%edx
   2be19:	and    %ecx,%edx
   2be1b:	mov    0x38(%rdi,%rdx,4),%edx
   2be1f:	test   %rdx,%rdx
   2be22:	je     2d3bd <JS_CallInternal+0x6b6d>
   2be28:	lea    0x3c(,%rsi,4),%r11
   2be30:	sub    $0x1,%rdx
   2be34:	lea    (%r11,%rdx,8),%rsi
   2be38:	add    %rdi,%rsi
   2be3b:	cmp    %ecx,0x4(%rsi)
   2be3e:	jne    2d3af <JS_CallInternal+0x6b5f>
   2be44:	mov    0x20(%r8),%rdi
   2be48:	cmpb   $0x3f,0x3(%rsi)
   2be4c:	ja     2db0d <JS_CallInternal+0x72bd>
   2be52:	shl    $0x4,%rdx
   2be56:	add    %rdx,%rdi
   2be59:	mov    0x8(%rdi),%rdx
   2be5d:	mov    (%rdi),%rax
   2be60:	cmp    $0xfffffff6,%edx
   2be63:	jbe    2be69 <JS_CallInternal+0x5619>
   2be65:	addl   $0x1,-0x4(%rax)
   2be69:	mov    %rax,(%rbx)
   2be6c:	add    $0x5,%r13
   2be70:	add    $0x10,%rbx
   2be74:	mov    %rdx,-0x8(%rbx)
   2be78:	movzbl -0x1(%r13),%eax
   2be7d:	mov    %rax,%r12
   2be80:	mov    (%r15,%rax,8),%rax
   2be84:	jmp    *%rax
   2be86:	endbr64
   2be8a:	mov    -0x8(%rbx),%rax
   2be8e:	mov    0x0(%r13),%ecx
   2be92:	lea    0x4(%r13),%r10
   2be96:	mov    -0x10(%rbx),%r9
   2be9a:	cmp    $0xffffffff,%eax
   2be9d:	jne    2dab4 <JS_CallInternal+0x7264>
   2bea3:	mov    %r9,%r8
   2bea6:	cs nopw 0x0(%rax,%rax,1)
   2beb0:	mov    0x18(%r8),%rdi
   2beb4:	mov    0x18(%rdi),%esi
   2beb7:	mov    %esi,%edx
   2beb9:	and    %ecx,%edx
   2bebb:	mov    0x38(%rdi,%rdx,4),%edx
   2bebf:	test   %rdx,%rdx
   2bec2:	je     2d38a <JS_CallInternal+0x6b3a>
   2bec8:	lea    0x3c(,%rsi,4),%r11
   2bed0:	sub    $0x1,%rdx
   2bed4:	lea    (%r11,%rdx,8),%rsi
   2bed8:	add    %rdi,%rsi
   2bedb:	cmp    %ecx,0x4(%rsi)
   2bede:	jne    2d37c <JS_CallInternal+0x6b2c>
   2bee4:	mov    0x20(%r8),%rdi
   2bee8:	cmpb   $0x3f,0x3(%rsi)
   2beec:	ja     2dab4 <JS_CallInternal+0x7264>
   2bef2:	shl    $0x4,%rdx
   2bef6:	add    %rdx,%rdi
   2bef9:	mov    0x8(%rdi),%rax
   2befd:	mov    (%rdi),%r12
   2bf00:	cmp    $0xfffffff6,%eax
   2bf03:	jbe    2bf0b <JS_CallInternal+0x56bb>
   2bf05:	addl   $0x1,-0x4(%r12)
   2bf0b:	mov    -0x8(%rbx),%rsi
   2bf0f:	cmp    $0xfffffff6,%esi
   2bf12:	jbe    2bf29 <JS_CallInternal+0x56d9>
   2bf14:	mov    -0x10(%rbx),%rcx
   2bf18:	mov    -0x4(%rcx),%edx
   2bf1b:	sub    $0x1,%edx
   2bf1e:	mov    %edx,-0x4(%rcx)
   2bf21:	test   %edx,%edx
   2bf23:	jle    2f202 <JS_CallInternal+0x89b2>
   2bf29:	mov    %r12,-0x10(%rbx)
   2bf2d:	add    $0x5,%r13
   2bf31:	mov    %rax,-0x8(%rbx)
   2bf35:	movzbl -0x1(%r13),%eax
   2bf3a:	mov    %rax,%r12
   2bf3d:	mov    (%r15,%rax,8),%rax
   2bf41:	jmp    *%rax
   2bf43:	endbr64
   2bf47:	mov    0x0(%r13),%eax
   2bf4b:	mov    -0x8(%rbx),%r8
   2bf4f:	lea    0x4(%r13),%r10
   2bf53:	mov    -0x10(%rbx),%rdx
   2bf57:	add    %r13,%rax
   2bf5a:	mov    %rax,-0x1f0(%rbp)
   2bf61:	cmp    $0xffffffff,%r8d
   2bf65:	jne    2f611 <JS_CallInternal+0x8dc1>
   2bf6b:	mov    0x18(%rdx),%r11
   2bf6f:	cmpw   $0x1,0x12(%rdx)
   2bf74:	je     2e7f2 <JS_CallInternal+0x7fa2>
   2bf7a:	mov    -0x1f0(%rbp),%rax
   2bf81:	mov    0xc(%rax),%r12d
   2bf85:	mov    %rdx,%rcx
   2bf88:	nopl   0x0(%rax,%rax,1)
   2bf90:	mov    0x18(%r11),%esi
   2bf94:	mov    %esi,%eax
   2bf96:	and    %r12d,%eax
   2bf99:	mov    0x38(%r11,%rax,4),%eax
   2bf9e:	test   %rax,%rax
   2bfa1:	je     2d41f <JS_CallInternal+0x6bcf>
   2bfa7:	lea    0x3c(,%rsi,4),%rdi
   2bfaf:	sub    $0x1,%rax
   2bfb3:	lea    (%rdi,%rax,8),%rsi
   2bfb7:	add    %r11,%rsi
   2bfba:	cmp    %r12d,0x4(%rsi)
   2bfbe:	jne    2d412 <JS_CallInternal+0x6bc2>
   2bfc4:	mov    0x20(%rcx),%rdi
   2bfc8:	cmpb   $0x3f,0x3(%rsi)
   2bfcc:	ja     2db5f <JS_CallInternal+0x730f>
   2bfd2:	shl    $0x4,%rax
   2bfd6:	add    %rax,%rdi
   2bfd9:	mov    %rax,%rsi
   2bfdc:	mov    0x8(%rdi),%r12
   2bfe0:	mov    (%rdi),%rax
   2bfe3:	cmp    $0xfffffff6,%r12d
   2bfe7:	jbe    2bfed <JS_CallInternal+0x579d>
   2bfe9:	addl   $0x1,-0x4(%rax)
   2bfed:	cmp    %rcx,%rdx
   2bff0:	je     3096b <JS_CallInternal+0xa11b>
   2bff6:	sar    $0x4,%rsi
   2bffa:	mov    0x10(%r14),%rdi
   2bffe:	mov    %rax,-0x210(%rbp)
   2c005:	mov    %esi,%r8d
   2c008:	mov    -0x1f0(%rbp),%rsi
   2c00f:	call   21fe0 <v6_proto_update.isra.0>
   2c014:	mov    -0x210(%rbp),%rax
   2c01b:	mov    %r12,0x8(%rbx)
   2c01f:	add    $0x5,%r13
   2c023:	add    $0x10,%rbx
   2c027:	mov    %rax,-0x10(%rbx)
   2c02b:	movzbl -0x1(%r13),%eax
   2c030:	mov    %rax,%r12
   2c033:	mov    (%r15,%rax,8),%rax
   2c037:	jmp    *%rax
   2c039:	endbr64
   2c03d:	mov    0x0(%r13),%eax
   2c041:	mov    -0x8(%rbx),%r12
   2c045:	lea    0x4(%r13),%r10
   2c049:	lea    0x0(%r13,%rax,1),%r11
   2c04e:	mov    -0x10(%rbx),%rax
   2c052:	cmp    $0xffffffff,%r12d
   2c056:	jne    2f9cc <JS_CallInternal+0x917c>
   2c05c:	mov    0x18(%rax),%rdi
   2c060:	cmpw   $0x1,0x12(%rax)
   2c065:	je     2e68e <JS_CallInternal+0x7e3e>
   2c06b:	mov    0xc(%r11),%ecx
   2c06f:	mov    %rax,%r8
   2c072:	nopl   (%rax)
   2c075:	data16 cs nopw 0x0(%rax,%rax,1)
   2c080:	mov    0x18(%rdi),%esi
   2c083:	mov    %esi,%edx
   2c085:	and    %ecx,%edx
   2c087:	mov    0x38(%rdi,%rdx,4),%edx
   2c08b:	test   %rdx,%rdx
   2c08e:	je     2d44d <JS_CallInternal+0x6bfd>
   2c094:	lea    0x3c(,%rsi,4),%r9
   2c09c:	sub    $0x1,%rdx
   2c0a0:	lea    (%r9,%rdx,8),%rsi
   2c0a4:	add    %rdi,%rsi
   2c0a7:	cmp    %ecx,0x4(%rsi)
   2c0aa:	jne    2d43f <JS_CallInternal+0x6bef>
   2c0b0:	mov    0x20(%r8),%r9
   2c0b4:	cmpb   $0x3f,0x3(%rsi)
   2c0b8:	ja     2dc1e <JS_CallInternal+0x73ce>
   2c0be:	mov    %rdx,%rcx
   2c0c1:	shl    $0x4,%rcx
   2c0c5:	add    %rcx,%r9
   2c0c8:	mov    0x8(%r9),%r12
   2c0cc:	mov    (%r9),%rdx
   2c0cf:	cmp    $0xfffffff6,%r12d
   2c0d3:	jbe    2c0d9 <JS_CallInternal+0x5889>
   2c0d5:	addl   $0x1,-0x4(%rdx)
   2c0d9:	cmp    %r8,%rax
   2c0dc:	je     30cf5 <JS_CallInternal+0xa4a5>
   2c0e2:	mov    %rdx,%rax
   2c0e5:	mov    -0x8(%rbx),%rsi
   2c0e9:	cmp    $0xfffffff6,%esi
   2c0ec:	jbe    2c103 <JS_CallInternal+0x58b3>
   2c0ee:	mov    -0x10(%rbx),%rcx
   2c0f2:	mov    -0x4(%rcx),%edx
   2c0f5:	sub    $0x1,%edx
   2c0f8:	mov    %edx,-0x4(%rcx)
   2c0fb:	test   %edx,%edx
   2c0fd:	jle    2f18d <JS_CallInternal+0x893d>
   2c103:	mov    %r12,-0x8(%rbx)
   2c107:	add    $0x5,%r13
   2c10b:	mov    %rax,-0x10(%rbx)
   2c10f:	movzbl -0x1(%r13),%eax
   2c114:	mov    %rax,%r12
   2c117:	mov    (%r15,%rax,8),%rax
   2c11b:	jmp    *%rax
   2c11d:	endbr64
   2c121:	mov    -0x8(%rbx),%rax
   2c125:	mov    -0x10(%rbx),%rdx
   2c129:	cmp    $0x3,%eax
   2c12c:	ja     2e3a8 <JS_CallInternal+0x7b58>
   2c132:	xor    %eax,%eax
   2c134:	test   %edx,%edx
   2c136:	setne  %al
   2c139:	test   %eax,%eax
   2c13b:	movq   $0x1,-0x8(%rbx)
   2c143:	sete   %al
   2c146:	add    $0x1,%r13
   2c14a:	movzbl %al,%eax
   2c14d:	mov    %rax,-0x10(%rbx)
   2c151:	movzbl -0x1(%r13),%eax
   2c156:	mov    %rax,%r12
   2c159:	mov    (%r15,%rax,8),%rax
   2c15d:	jmp    *%rax
   2c15f:	endbr64
   2c163:	movzbl 0x0(%r13),%r12d
   2c168:	lea    0x1(%r13),%r10
   2c16c:	mov    -0x40(%rbx),%rsi
   2c170:	mov    %r14,%rdi
   2c173:	mov    -0x160(%rbp),%rax
   2c17a:	mov    -0x38(%rbx),%rdx
   2c17e:	mov    %r10,-0x1f0(%rbp)
   2c185:	mov    %rsi,%r8
   2c188:	mov    %r10,0x30(%rax)
   2c18c:	mov    %r12d,%eax
   2c18f:	mov    %rdx,%r9
   2c192:	and    $0x1,%eax
   2c195:	cmp    $0x1,%al
   2c197:	sbb    %ecx,%ecx
   2c199:	sub    $0x8,%rsp
   2c19d:	push   $0x0
   2c19f:	and    $0xffffffef,%ecx
   2c1a2:	add    $0x17,%ecx
   2c1a5:	call   31d10 <JS_GetPropertyInternal>
   2c1aa:	pop    %rdi
   2c1ab:	mov    -0x1f0(%rbp),%r10
   2c1b2:	cmp    $0x6,%edx
   2c1b5:	mov    %rax,%rsi
   2c1b8:	pop    %r8
   2c1ba:	je     275b0 <JS_CallInternal+0xd60>
   2c1c0:	lea    -0x2(%rdx),%ecx
   2c1c3:	mov    $0x1,%eax
   2c1c8:	cmp    $0x1,%ecx
   2c1cb:	ja     2e162 <JS_CallInternal+0x7912>
   2c1d1:	mov    %rax,(%rbx)
   2c1d4:	add    $0x2,%r13
   2c1d8:	add    $0x10,%rbx
   2c1dc:	movq   $0x1,-0x8(%rbx)
   2c1e4:	movzbl -0x1(%r13),%eax
   2c1e9:	mov    %rax,%r12
   2c1ec:	mov    (%r15,%rax,8),%rax
   2c1f0:	jmp    *%rax
   2c1f2:	endbr64
   2c1f6:	mov    -0x8(%rbx),%rdx
   2c1fa:	or     -0x18(%rbx),%edx
   2c1fd:	mov    -0x20(%rbx),%rax
   2c201:	mov    -0x10(%rbx),%rcx
   2c205:	jne    30171 <JS_CallInternal+0x9921>
   2c20b:	and    %ecx,%eax
   2c20d:	movq   $0x0,-0x18(%rbx)
   2c215:	sub    $0x10,%rbx
   2c219:	mov    %rax,-0x10(%rbx)
   2c21d:	movzbl 0x0(%r13),%eax
   2c222:	add    $0x1,%r13
   2c226:	mov    %rax,%r12
   2c229:	mov    (%r15,%rax,8),%rax
   2c22d:	jmp    *%rax
   2c22f:	endbr64
   2c233:	movzwl 0x0(%r13),%eax
   2c238:	lea    0x2(%r13),%r10
   2c23c:	mov    %rax,%rcx
   2c23f:	shl    $0x4,%rax
   2c243:	add    -0x170(%rbp),%rax
   2c24a:	mov    0x8(%rax),%rdx
   2c24e:	cmp    $0x4,%edx
   2c251:	je     2fa4b <JS_CallInternal+0x91fb>
   2c257:	mov    -0x8(%rbx),%rcx
   2c25b:	mov    -0x10(%rbx),%rsi
   2c25f:	cmp    $0xfffffff6,%ecx
   2c262:	jbe    2c268 <JS_CallInternal+0x5a18>
   2c264:	addl   $0x1,-0x4(%rsi)
   2c268:	mov    (%rax),%rdi
   2c26b:	mov    %rcx,0x8(%rax)
   2c26f:	mov    %rsi,(%rax)
   2c272:	cmp    $0xfffffff6,%edx
   2c275:	jbe    2c288 <JS_CallInternal+0x5a38>
   2c277:	mov    -0x4(%rdi),%eax
   2c27a:	sub    $0x1,%eax
   2c27d:	mov    %eax,-0x4(%rdi)
   2c280:	test   %eax,%eax
   2c282:	jle    2fa72 <JS_CallInternal+0x9222>
   2c288:	movzbl 0x2(%r13),%eax
   2c28d:	add    $0x3,%r13
   2c291:	mov    %rax,%r12
   2c294:	mov    (%r15,%rax,8),%rax
   2c298:	jmp    *%rax
   2c29a:	endbr64
   2c29e:	mov    -0x28(%rbx),%rdx
   2c2a2:	mov    -0x30(%rbx),%rcx
   2c2a6:	mov    -0x20(%rbx),%rax
   2c2aa:	mov    -0x18(%rbx),%rsi
   2c2ae:	cmp    $0xffffffff,%edx
   2c2b1:	jne    29788 <JS_CallInternal+0x2f38>
   2c2b7:	cmpw   $0x20,0x12(%rcx)
   2c2bc:	jne    29788 <JS_CallInternal+0x2f38>
   2c2c2:	test   %esi,%esi
   2c2c4:	jne    2e254 <JS_CallInternal+0x7a04>
   2c2ca:	cmp    0x38(%rcx),%eax
   2c2cd:	jae    297b7 <JS_CallInternal+0x2f67>
   2c2d3:	mov    -0x8(%rbx),%rsi
   2c2d7:	cmp    $0x8,%esi
   2c2da:	je     30adc <JS_CallInternal+0xa28c>
   2c2e0:	test   %esi,%esi
   2c2e2:	jne    297b7 <JS_CallInternal+0x2f67>
   2c2e8:	mov    0x30(%rcx),%rsi
   2c2ec:	mov    %eax,%eax
   2c2ee:	pxor   %xmm0,%xmm0
   2c2f2:	cvtsi2sdl -0x10(%rbx),%xmm0
   2c2f7:	movsd  %xmm0,(%rsi,%rax,8)
   2c2fc:	cmp    $0xfffffff6,%edx
   2c2ff:	jbe    2c312 <JS_CallInternal+0x5ac2>
   2c301:	mov    -0x4(%rcx),%eax
   2c304:	sub    $0x1,%eax
   2c307:	mov    %eax,-0x4(%rcx)
   2c30a:	test   %eax,%eax
   2c30c:	jle    317b3 <JS_CallInternal+0xaf63>
   2c312:	movzbl 0x0(%r13),%eax
   2c317:	sub    $0x30,%rbx
   2c31b:	add    $0x1,%r13
   2c31f:	mov    %rax,%r12
   2c322:	mov    (%r15,%rax,8),%rax
   2c326:	jmp    *%rax
   2c328:	endbr64
   2c32c:	mov    -0x8(%rbx),%rax
   2c330:	mov    -0x10(%rbx),%rdx
   2c334:	test   $0xfffffff7,%eax
   2c339:	je     2c356 <JS_CallInternal+0x5b06>
   2c33b:	sub    $0x1,%eax
   2c33e:	cmp    $0x1,%eax
   2c341:	ja     2ec6b <JS_CallInternal+0x841b>
   2c347:	and    $0xffffffff,%edx
   2c34a:	movq   $0x0,-0x8(%rbx)
   2c352:	mov    %rdx,-0x10(%rbx)
   2c356:	movzbl 0x0(%r13),%eax
   2c35b:	add    $0x1,%r13
   2c35f:	mov    %rax,%r12
   2c362:	mov    (%r15,%rax,8),%rax
   2c366:	jmp    *%rax
   2c368:	endbr64
   2c36c:	mov    -0x8(%rbx),%rdx
   2c370:	or     -0x18(%rbx),%edx
   2c373:	mov    -0x20(%rbx),%rax
   2c377:	mov    -0x10(%rbx),%rcx
   2c37b:	jne    2fb42 <JS_CallInternal+0x92f2>
   2c381:	shr    %cl,%eax
   2c383:	test   %eax,%eax
   2c385:	js     2e1c7 <JS_CallInternal+0x7977>
   2c38b:	movd   %eax,%xmm0
   2c38f:	xor    %eax,%eax
   2c391:	mov    %rax,-0x18(%rbx)
   2c395:	sub    $0x10,%rbx
   2c399:	movsd  %xmm0,-0x10(%rbx)
   2c39e:	movzbl 0x0(%r13),%eax
   2c3a3:	add    $0x1,%r13
   2c3a7:	mov    %rax,%r12
   2c3aa:	mov    (%r15,%rax,8),%rax
   2c3ae:	jmp    *%rax
   2c3b0:	endbr64
   2c3b4:	mov    -0x18(%rbx),%rdx
   2c3b8:	mov    -0x8(%rbx),%rax
   2c3bc:	cmp    $0xffffffff,%edx
   2c3bf:	jne    3010a <JS_CallInternal+0x98ba>
   2c3c5:	test   %eax,%eax
   2c3c7:	jne    2e6c7 <JS_CallInternal+0x7e77>
   2c3cd:	mov    -0x20(%rbx),%rcx
   2c3d1:	mov    -0x10(%rbx),%rdx
   2c3d5:	cmpw   $0x2,0x12(%rcx)
   2c3da:	jne    2e73e <JS_CallInternal+0x7eee>
   2c3e0:	cmp    0x38(%rcx),%edx
   2c3e3:	jae    2e73e <JS_CallInternal+0x7eee>
   2c3e9:	mov    %edx,%eax
   2c3eb:	shl    $0x4,%rax
   2c3ef:	add    0x30(%rcx),%rax
   2c3f3:	mov    (%rax),%rdx
   2c3f6:	mov    0x8(%rax),%rax
   2c3fa:	cmp    $0xfffffff6,%eax
   2c3fd:	jbe    2c403 <JS_CallInternal+0x5bb3>
   2c3ff:	addl   $0x1,-0x4(%rdx)
   2c403:	mov    %rdx,(%rbx)
   2c406:	add    $0x1,%r13
   2c40a:	add    $0x10,%rbx
   2c40e:	mov    %rax,-0x8(%rbx)
   2c412:	movzbl -0x1(%r13),%eax
   2c417:	mov    %rax,%r12
   2c41a:	mov    (%r15,%rax,8),%rax
   2c41e:	jmp    *%rax
   2c420:	endbr64
   2c424:	mov    -0x18(%rbx),%rsi
   2c428:	mov    -0x20(%rbx),%rdx
   2c42c:	mov    -0x10(%rbx),%rax
   2c430:	mov    -0x8(%rbx),%rcx
   2c434:	cmp    $0xffffffff,%esi
   2c437:	jne    2e3ba <JS_CallInternal+0x7b6a>
   2c43d:	test   %ecx,%ecx
   2c43f:	jne    2e3ba <JS_CallInternal+0x7b6a>
   2c445:	cmpw   $0x2,0x12(%rdx)
   2c44a:	jne    2e3ba <JS_CallInternal+0x7b6a>
   2c450:	cmp    0x38(%rdx),%eax
   2c453:	jae    2e3ba <JS_CallInternal+0x7b6a>
   2c459:	mov    %eax,%eax
   2c45b:	shl    $0x4,%rax
   2c45f:	add    0x30(%rdx),%rax
   2c463:	mov    (%rax),%rdx
   2c466:	mov    0x8(%rax),%rax
   2c46a:	cmp    $0xfffffff6,%eax
   2c46d:	jbe    2c473 <JS_CallInternal+0x5c23>
   2c46f:	addl   $0x1,-0x4(%rdx)
   2c473:	mov    %rdx,-0x10(%rbx)
   2c477:	add    $0x1,%r13
   2c47b:	mov    %rax,-0x8(%rbx)
   2c47f:	movzbl -0x1(%r13),%eax
   2c484:	mov    %rax,%r12
   2c487:	mov    (%r15,%rax,8),%rax
   2c48b:	jmp    *%rax
   2c48d:	endbr64
   2c491:	mov    -0x160(%rbp),%rax
   2c498:	xor    %edx,%edx
   2c49a:	mov    %rbx,%rsi
   2c49d:	mov    %r14,%rdi
   2c4a0:	mov    %r13,0x30(%rax)
   2c4a4:	call   a37b0 <js_for_of_start>
   2c4a9:	test   %eax,%eax
   2c4ab:	jne    318b2 <JS_CallInternal+0xb062>
   2c4b1:	movq   $0x0,0x10(%rbx)
   2c4b9:	add    $0x1,%r13
   2c4bd:	add    $0x20,%rbx
   2c4c1:	movq   $0x5,-0x8(%rbx)
   2c4c9:	movzbl -0x1(%r13),%eax
   2c4ce:	mov    %rax,%r12
   2c4d1:	mov    (%r15,%rax,8),%rax
   2c4d5:	jmp    *%rax
   2c4d7:	endbr64
   2c4db:	mov    -0x160(%rbp),%rax
   2c4e2:	mov    %rbx,%rsi
   2c4e5:	mov    %r14,%rdi
   2c4e8:	mov    %r13,0x30(%rax)
   2c4ec:	call   88260 <js_for_in_next>
   2c4f1:	test   %eax,%eax
   2c4f3:	jne    31167 <JS_CallInternal+0xa917>
   2c4f9:	movzbl 0x0(%r13),%eax
   2c4fe:	add    $0x20,%rbx
   2c502:	add    $0x1,%r13
   2c506:	mov    %rax,%r12
   2c509:	mov    (%r15,%rax,8),%rax
   2c50d:	jmp    *%rax
   2c50f:	endbr64
   2c513:	mov    -0x160(%rbp),%rax
   2c51a:	movzbl 0x0(%r13),%ecx
   2c51f:	lea    0x1(%r13),%r10
   2c523:	movl   $0x1,-0x134(%rbp)
   2c52d:	mov    %r10,0x30(%rax)
   2c531:	mov    $0xfffffffd,%eax
   2c536:	sub    %ecx,%eax
   2c538:	cltq
   2c53a:	shl    $0x4,%rax
   2c53e:	lea    (%rbx,%rax,1),%r12
   2c542:	mov    0x8(%r12),%rdx
   2c547:	cmp    $0x3,%edx
   2c54a:	je     2ff6e <JS_CallInternal+0x971e>
   2c550:	mov    $0xfffffffe,%eax
   2c555:	mov    (%r12),%rsi
   2c559:	mov    %r14,%rdi
   2c55c:	lea    -0x134(%rbp),%r9
   2c563:	sub    %ecx,%eax
   2c565:	mov    %r10,-0x1f0(%rbp)
   2c56c:	cltq
   2c56e:	shl    $0x4,%rax
   2c572:	add    %rbx,%rax
   2c575:	mov    (%rax),%rcx
   2c578:	mov    0x8(%rax),%r8
   2c57c:	call   a4f20 <JS_IteratorNext.constprop.0>
   2c581:	mov    -0x1f0(%rbp),%r10
   2c588:	mov    %rax,%rcx
   2c58b:	cmp    $0x6,%edx
   2c58e:	mov    %rdx,%rax
   2c591:	mov    %rdx,%rsi
   2c594:	mov    %rcx,%rdi
   2c597:	je     2ff40 <JS_CallInternal+0x96f0>
   2c59d:	mov    -0x134(%rbp),%r8d
   2c5a4:	xor    %edx,%edx
   2c5a6:	test   %r8d,%r8d
   2c5a9:	jne    2ed27 <JS_CallInternal+0x84d7>
   2c5af:	mov    %rdi,(%rbx)
   2c5b2:	add    $0x2,%r13
   2c5b6:	add    $0x20,%rbx
   2c5ba:	mov    %rsi,-0x18(%rbx)
   2c5be:	mov    %rdx,-0x10(%rbx)
   2c5c2:	movq   $0x1,-0x8(%rbx)
   2c5ca:	movzbl -0x1(%r13),%eax
   2c5cf:	mov    %rax,%r12
   2c5d2:	mov    (%r15,%rax,8),%rax
   2c5d6:	jmp    *%rax
   2c5d8:	endbr64
   2c5dc:	mov    0x0(%r13),%esi
   2c5e0:	lea    0x4(%r13),%r10
   2c5e4:	mov    %r14,%rdi
   2c5e7:	mov    %r10,-0x1f0(%rbp)
   2c5ee:	call   38460 <JS_NewSymbolFromAtom.constprop.0>
   2c5f3:	mov    -0x1f0(%rbp),%r10
   2c5fa:	cmp    $0x6,%edx
   2c5fd:	je     275b0 <JS_CallInternal+0xd60>
   2c603:	mov    %rax,(%rbx)
   2c606:	add    $0x5,%r13
   2c60a:	add    $0x10,%rbx
   2c60e:	mov    %rdx,-0x8(%rbx)
   2c612:	movzbl -0x1(%r13),%eax
   2c617:	mov    %rax,%r12
   2c61a:	mov    (%r15,%rax,8),%rax
   2c61e:	jmp    *%rax
   2c620:	endbr64
   2c624:	mov    0x0(%r13),%eax
   2c628:	mov    -0x18(%rbx),%r11
   2c62c:	lea    0x4(%r13),%r10
   2c630:	mov    -0x20(%rbx),%r12
   2c634:	add    %r13,%rax
   2c637:	cmp    $0xffffffff,%r11d
   2c63b:	jne    2c64a <JS_CallInternal+0x5dfa>
   2c63d:	cmpw   $0x1,0x12(%r12)
   2c644:	je     2edfc <JS_CallInternal+0x85ac>
   2c64a:	sub    $0x8,%rsp
   2c64e:	mov    -0x10(%rbx),%r8
   2c652:	mov    -0x8(%rbx),%r9
   2c656:	mov    %r11,%rdx
   2c659:	mov    -0x160(%rbp),%rcx
   2c660:	mov    %r10,-0x210(%rbp)
   2c667:	mov    %r12,%rsi
   2c66a:	mov    %r14,%rdi
   2c66d:	mov    %r11,-0x1f0(%rbp)
   2c674:	mov    %r10,0x30(%rcx)
   2c678:	mov    0xc(%rax),%ecx
   2c67b:	push   $0x8000
   2c680:	push   %r11
   2c682:	push   %r12
   2c684:	call   32a60 <JS_SetPropertyInternal>
   2c689:	mov    -0x1f0(%rbp),%r11
   2c690:	add    $0x20,%rsp
   2c694:	mov    -0x210(%rbp),%r10
   2c69b:	mov    %eax,%ecx
   2c69d:	cmp    $0xfffffff6,%r11d
   2c6a1:	jbe    2c6b8 <JS_CallInternal+0x5e68>
   2c6a3:	mov    -0x4(%r12),%eax
   2c6a8:	sub    $0x1,%eax
   2c6ab:	mov    %eax,-0x4(%r12)
   2c6b0:	test   %eax,%eax
   2c6b2:	jle    2f334 <JS_CallInternal+0x8ae4>
   2c6b8:	sub    $0x20,%rbx
   2c6bc:	test   %ecx,%ecx
   2c6be:	js     275b0 <JS_CallInternal+0xd60>
   2c6c4:	movzbl 0x4(%r13),%eax
   2c6c9:	add    $0x5,%r13
   2c6cd:	mov    %rax,%r12
   2c6d0:	mov    (%r15,%rax,8),%rax
   2c6d4:	jmp    *%rax
   2c6d6:	endbr64
   2c6da:	mov    -0x8(%rbx),%rcx
   2c6de:	mov    -0x10(%rbx),%rdi
   2c6e2:	cmp    $0xffffffff,%ecx
   2c6e5:	jne    2da64 <JS_CallInternal+0x7214>
   2c6eb:	mov    %rdi,%rsi
   2c6ee:	xchg   %ax,%ax
   2c6f0:	mov    0x18(%rsi),%r8
   2c6f4:	mov    0x18(%r8),%edx
   2c6f8:	mov    %edx,%eax
   2c6fa:	and    $0x32,%eax
   2c6fd:	mov    0x38(%r8,%rax,4),%eax
   2c702:	test   %rax,%rax
   2c705:	je     2d3ee <JS_CallInternal+0x6b9e>
   2c70b:	lea    0x3c(,%rdx,4),%r9
   2c713:	sub    $0x1,%rax
   2c717:	lea    (%r9,%rax,8),%rdx
   2c71b:	add    %r8,%rdx
   2c71e:	cmpl   $0x32,0x4(%rdx)
   2c722:	jne    2d3e1 <JS_CallInternal+0x6b91>
   2c728:	mov    0x20(%rsi),%rsi
   2c72c:	cmpb   $0x3f,0x3(%rdx)
   2c730:	ja     2da64 <JS_CallInternal+0x7214>
   2c736:	shl    $0x4,%rax
   2c73a:	add    %rax,%rsi
   2c73d:	mov    0x8(%rsi),%rax
   2c741:	mov    (%rsi),%r12
   2c744:	cmp    $0xfffffff6,%eax
   2c747:	jbe    2c74f <JS_CallInternal+0x5eff>
   2c749:	addl   $0x1,-0x4(%r12)
   2c74f:	mov    -0x8(%rbx),%rsi
   2c753:	cmp    $0xfffffff6,%esi
   2c756:	jbe    2c76d <JS_CallInternal+0x5f1d>
   2c758:	mov    -0x10(%rbx),%rcx
   2c75c:	mov    -0x4(%rcx),%edx
   2c75f:	sub    $0x1,%edx
   2c762:	mov    %edx,-0x4(%rcx)
   2c765:	test   %edx,%edx
   2c767:	jle    2efc0 <JS_CallInternal+0x8770>
   2c76d:	mov    %r12,-0x10(%rbx)
   2c771:	add    $0x1,%r13
   2c775:	mov    %rax,-0x8(%rbx)
   2c779:	movzbl -0x1(%r13),%eax
   2c77e:	mov    %rax,%r12
   2c781:	mov    (%r15,%rax,8),%rax
   2c785:	jmp    *%rax
   2c787:	endbr64
   2c78b:	jmp    26d91 <JS_CallInternal+0x541>
   2c790:	endbr64
   2c794:	mov    -0x150(%rbp),%rcx
   2c79b:	movzwl 0x0(%r13),%eax
   2c7a0:	movzwl 0x38(%rcx),%edx
   2c7a4:	mov    0x28(%rcx),%r12
   2c7a8:	mov    -0x160(%rbp),%rcx
   2c7af:	add    %edx,%eax
   2c7b1:	cltq
   2c7b3:	lea    (%rax,%rax,2),%rax
   2c7b7:	lea    (%r12,%rax,4),%rax
   2c7bb:	movzwl 0xa(%rax),%r12d
   2c7c0:	lea    0x0(,%r12,8),%rsi
   2c7c8:	add    0x28(%rcx),%rsi
   2c7cc:	mov    (%rsi),%rax
   2c7cf:	test   %rax,%rax
   2c7d2:	je     2c81b <JS_CallInternal+0x5fcb>
   2c7d4:	mov    0x10(%r14),%rdi
   2c7d8:	testb  $0x4,0x3c(%rcx)
   2c7dc:	jne    2ed91 <JS_CallInternal+0x8541>
   2c7e2:	mov    0x18(%rax),%rcx
   2c7e6:	mov    (%rcx),%rdx
   2c7e9:	mov    0x8(%rcx),%rcx
   2c7ed:	cmp    $0xfffffff6,%ecx
   2c7f0:	jbe    2c7f6 <JS_CallInternal+0x5fa6>
   2c7f2:	addl   $0x1,-0x4(%rdx)
   2c7f6:	mov    %rcx,0x28(%rax)
   2c7fa:	lea    0x20(%rax),%rcx
   2c7fe:	movq   %rdx,%xmm4
   2c803:	movq   %rcx,%xmm0
   2c808:	movb   $0x1,0x10(%rax)
   2c80c:	punpcklqdq %xmm4,%xmm0
   2c810:	movups %xmm0,0x18(%rax)
   2c814:	movq   $0x0,(%rsi)
   2c81b:	movzbl 0x2(%r13),%eax
   2c820:	add    $0x3,%r13
   2c824:	mov    %rax,%r12
   2c827:	mov    (%r15,%rax,8),%rax
   2c82b:	jmp    *%rax
   2c82d:	endbr64
   2c831:	movzwl 0x0(%r13),%eax
   2c836:	lea    0x2(%r13),%r10
   2c83a:	shl    $0x4,%rax
   2c83e:	add    -0x170(%rbp),%rax
   2c845:	cmpl   $0x4,0x8(%rax)
   2c849:	jne    2fe79 <JS_CallInternal+0x9629>
   2c84f:	movdqu -0x10(%rbx),%xmm0
   2c854:	add    $0x3,%r13
   2c858:	sub    $0x10,%rbx
   2c85c:	movups %xmm0,(%rax)
   2c85f:	movzbl -0x1(%r13),%eax
   2c864:	mov    %rax,%r12
   2c867:	mov    (%r15,%rax,8),%rax
   2c86b:	jmp    *%rax
   2c86d:	endbr64
   2c871:	movslq 0x0(%r13),%rax
   2c875:	lea    0x0(%r13,%rax,1),%r10
   2c87a:	mov    0x1a8(%r14),%eax
   2c881:	sub    $0x1,%eax
   2c884:	mov    %eax,0x1a8(%r14)
   2c88b:	test   %eax,%eax
   2c88d:	jle    2fb16 <JS_CallInternal+0x92c6>
   2c893:	movzbl (%r10),%eax
   2c897:	lea    0x1(%r10),%r13
   2c89b:	mov    %rax,%r12
   2c89e:	jmp    *(%r15,%rax,8)
   2c8a2:	endbr64
   2c8a6:	mov    -0x20(%rbx),%rcx
   2c8aa:	mov    -0x10(%rbx),%rsi
   2c8ae:	mov    %r14,%rdi
   2c8b1:	add    $0x1,%r13
   2c8b5:	mov    -0x8(%rbx),%rdx
   2c8b9:	mov    -0x18(%rbx),%r8
   2c8bd:	call   21010 <js_method_set_home_object>
   2c8c2:	movzbl -0x1(%r13),%eax
   2c8c7:	mov    %rax,%r12
   2c8ca:	mov    (%r15,%rax,8),%rax
   2c8ce:	jmp    *%rax
   2c8d0:	endbr64
   2c8d4:	mov    -0x8(%rbx),%rdx
   2c8d8:	mov    -0x10(%rbx),%rax
   2c8dc:	lea    0x4(%r13),%r10
   2c8e0:	cmp    $0x3,%edx
   2c8e3:	ja     2e670 <JS_CallInternal+0x7e20>
   2c8e9:	sub    $0x10,%rbx
   2c8ed:	test   %eax,%eax
   2c8ef:	je     2c8fd <JS_CallInternal+0x60ad>
   2c8f1:	mov    0x0(%r13),%eax
   2c8f5:	sub    $0x4,%eax
   2c8f8:	cltq
   2c8fa:	add    %rax,%r10
   2c8fd:	mov    0x1a8(%r14),%eax
   2c904:	sub    $0x1,%eax
   2c907:	mov    %eax,0x1a8(%r14)
   2c90e:	test   %eax,%eax
   2c910:	jle    301fe <JS_CallInternal+0x99ae>
   2c916:	movzbl (%r10),%eax
   2c91a:	lea    0x1(%r10),%r13
   2c91e:	mov    %rax,%r12
   2c921:	jmp    *(%r15,%rax,8)
   2c925:	endbr64
   2c929:	movzwl 0x0(%r13),%eax
   2c92e:	shl    $0x4,%rax
   2c932:	add    -0x170(%rbp),%rax
   2c939:	mov    0x8(%rax),%rdx
   2c93d:	mov    (%rax),%rcx
   2c940:	movq   $0x4,0x8(%rax)
   2c948:	movq   $0x0,(%rax)
   2c94f:	cmp    $0xfffffff6,%edx
   2c952:	jbe    2c965 <JS_CallInternal+0x6115>
   2c954:	mov    -0x4(%rcx),%eax
   2c957:	sub    $0x1,%eax
   2c95a:	mov    %eax,-0x4(%rcx)
   2c95d:	test   %eax,%eax
   2c95f:	jle    2f1f1 <JS_CallInternal+0x89a1>
   2c965:	movzbl 0x2(%r13),%eax
   2c96a:	add    $0x3,%r13
   2c96e:	mov    %rax,%r12
   2c971:	mov    (%r15,%rax,8),%rax
   2c975:	jmp    *%rax
   2c977:	endbr64
   2c97b:	lea    -0x10(%rbx),%r12
   2c97f:	mov    -0x40(%rbx),%rcx
   2c983:	mov    -0x38(%rbx),%r8
   2c987:	mov    %r14,%rdi
   2c98a:	mov    -0x30(%rbx),%rsi
   2c98e:	mov    -0x28(%rbx),%rdx
   2c992:	mov    $0x1,%r9d
   2c998:	movq   $0x0,-0x280(%rbp)
   2c9a3:	mov    -0x160(%rbp),%rax
   2c9aa:	movq   $0x3,-0x278(%rbp)
   2c9b5:	mov    %r13,0x30(%rax)
   2c9b9:	push   $0x2
   2c9bb:	push   %r12
   2c9bd:	push   -0x278(%rbp)
   2c9c3:	push   -0x280(%rbp)
   2c9c9:	call   26850 <JS_CallInternal>
   2c9ce:	add    $0x20,%rsp
   2c9d2:	mov    %r13,%r10
   2c9d5:	mov    %rax,%r8
   2c9d8:	mov    %rdx,%rcx
   2c9db:	cmp    $0x6,%edx
   2c9de:	je     275b0 <JS_CallInternal+0xd60>
   2c9e4:	mov    0x8(%r12),%rax
   2c9e9:	cmp    $0xfffffff6,%eax
   2c9ec:	jbe    2ca03 <JS_CallInternal+0x61b3>
   2c9ee:	mov    -0x10(%rbx),%rsi
   2c9f2:	mov    -0x4(%rsi),%edx
   2c9f5:	sub    $0x1,%edx
   2c9f8:	mov    %edx,-0x4(%rsi)
   2c9fb:	test   %edx,%edx
   2c9fd:	jle    2fcea <JS_CallInternal+0x949a>
   2ca03:	mov    %r8,-0x10(%rbx)
   2ca07:	add    $0x1,%r13
   2ca0b:	mov    %rcx,-0x8(%rbx)
   2ca0f:	movzbl -0x1(%r13),%eax
   2ca14:	mov    %rax,%r12
   2ca17:	mov    (%r15,%rax,8),%rax
   2ca1b:	jmp    *%rax
   2ca1d:	endbr64
   2ca21:	mov    -0x10(%rbx),%r12
   2ca25:	lea    -0x10(%rbx),%rcx
   2ca29:	mov    -0x8(%rbx),%rbx
   2ca2d:	cmp    %rcx,-0x1d8(%rbp)
   2ca34:	jae    2d6df <JS_CallInternal+0x6e8f>
   2ca3a:	mov    %r13,-0x1f0(%rbp)
   2ca41:	mov    -0x1d8(%rbp),%r13
   2ca48:	mov    %r12,-0x210(%rbp)
   2ca4f:	mov    %r14,%r12
   2ca52:	mov    %rbx,%r14
   2ca55:	mov    %rcx,%rbx
   2ca58:	jmp    2ca69 <JS_CallInternal+0x6219>
   2ca5a:	nopw   0x0(%rax,%rax,1)
   2ca60:	cmp    %rbx,%r13
   2ca63:	jae    2d6c8 <JS_CallInternal+0x6e78>
   2ca69:	cmpl   $0x5,-0x8(%rbx)
   2ca6d:	je     2d6c8 <JS_CallInternal+0x6e78>
   2ca73:	mov    -0x8(%rbx),%rax
   2ca77:	sub    $0x10,%rbx
   2ca7b:	cmp    $0xfffffff6,%eax
   2ca7e:	jbe    2ca60 <JS_CallInternal+0x6210>
   2ca80:	mov    (%rbx),%rsi
   2ca83:	mov    -0x4(%rsi),%ecx
   2ca86:	lea    -0x1(%rcx),%edx
   2ca89:	mov    %edx,-0x4(%rsi)
   2ca8c:	test   %edx,%edx
   2ca8e:	jg     2ca60 <JS_CallInternal+0x6210>
   2ca90:	mov    0x10(%r12),%rdi
   2ca95:	mov    %rax,%rdx
   2ca98:	call   1f560 <__JS_FreeValueRT>
   2ca9d:	jmp    2ca60 <JS_CallInternal+0x6210>
   2ca9f:	endbr64
   2caa3:	lea    -0x20(%rbx),%rax
   2caa7:	mov    (%rax),%rdi
   2caaa:	lea    -0x10(%rbx),%r12
   2caae:	sub    $0x30,%rbx
   2cab2:	mov    0x8(%rax),%rax
   2cab6:	mov    (%rbx),%rdx
   2cab9:	mov    (%r12),%rsi
   2cabd:	mov    0x8(%r12),%rcx
   2cac2:	mov    %rdi,-0x1f0(%rbp)
   2cac9:	mov    %rax,-0x210(%rbp)
   2cad0:	cmpl   $0xffffffff,0x8(%rbx)
   2cad4:	jne    2f8a3 <JS_CallInternal+0x9053>
   2cada:	cmp    $0xfffffff8,%ecx
   2cadd:	jne    2f858 <JS_CallInternal+0x9008>
   2cae3:	mov    0x10(%r14),%rdi
   2cae7:	mov    %rdx,-0x230(%rbp)
   2caee:	mov    %rdi,-0x220(%rbp)
   2caf5:	call   18b50 <js_get_atom_index>
   2cafa:	mov    -0x230(%rbp),%rdx
   2cb01:	mov    %eax,%esi
   2cb03:	mov    0x18(%rdx),%r8
   2cb07:	mov    0x18(%r8),%ecx
   2cb0b:	and    %ecx,%eax
   2cb0d:	mov    0x38(%r8,%rax,4),%eax
   2cb12:	test   %rax,%rax
   2cb15:	je     309ce <JS_CallInternal+0xa17e>
   2cb1b:	mov    -0x220(%rbp),%rdi
   2cb22:	lea    0x3c(,%rcx,4),%rcx
   2cb2a:	sub    $0x1,%rax
   2cb2e:	lea    (%rcx,%rax,8),%r9
   2cb32:	add    %r8,%r9
   2cb35:	cmp    %esi,0x4(%r9)
   2cb39:	jne    309c0 <JS_CallInternal+0xa170>
   2cb3f:	mov    -0x1f0(%rbp),%rsi
   2cb46:	shl    $0x4,%rax
   2cb4a:	add    0x20(%rdx),%rax
   2cb4e:	mov    (%rax),%rcx
   2cb51:	mov    0x8(%rax),%rdx
   2cb55:	mov    %rsi,(%rax)
   2cb58:	mov    -0x210(%rbp),%rsi
   2cb5f:	mov    %rsi,0x8(%rax)
   2cb63:	cmp    $0xfffffff6,%edx
   2cb66:	jbe    2cb79 <JS_CallInternal+0x6329>
   2cb68:	mov    -0x4(%rcx),%eax
   2cb6b:	sub    $0x1,%eax
   2cb6e:	mov    %eax,-0x4(%rcx)
   2cb71:	test   %eax,%eax
   2cb73:	jle    2f84b <JS_CallInternal+0x8ffb>
   2cb79:	mov    0x8(%rbx),%rax
   2cb7d:	cmp    $0xfffffff6,%eax
   2cb80:	ja     2df9a <JS_CallInternal+0x774a>
   2cb86:	mov    0x8(%r12),%rax
   2cb8b:	cmp    $0xfffffff6,%eax
   2cb8e:	jbe    2cba5 <JS_CallInternal+0x6355>
   2cb90:	mov    (%r12),%rdx
   2cb94:	mov    -0x4(%rdx),%ecx
   2cb97:	sub    $0x1,%ecx
   2cb9a:	mov    %ecx,-0x4(%rdx)
   2cb9d:	test   %ecx,%ecx
   2cb9f:	jle    2f16c <JS_CallInternal+0x891c>
   2cba5:	movzbl 0x0(%r13),%eax
   2cbaa:	add    $0x1,%r13
   2cbae:	mov    %rax,%r12
   2cbb1:	mov    (%r15,%rax,8),%rax
   2cbb5:	jmp    *%rax
   2cbb7:	endbr64
   2cbbb:	lea    -0x10(%rbx),%rax
   2cbbf:	lea    -0x20(%rbx),%rcx
   2cbc3:	mov    -0x20(%rbx),%r9
   2cbc7:	mov    -0x10(%rbx),%rdx
   2cbcb:	mov    %rax,-0x1f0(%rbp)
   2cbd2:	mov    -0x8(%rbx),%r12
   2cbd6:	mov    %rcx,-0x210(%rbp)
   2cbdd:	cmpl   $0xffffffff,-0x18(%rbx)
   2cbe1:	jne    2f81d <JS_CallInternal+0x8fcd>
   2cbe7:	cmp    $0xfffffff8,%r12d
   2cbeb:	jne    2f7f0 <JS_CallInternal+0x8fa0>
   2cbf1:	mov    0x10(%r14),%rdi
   2cbf5:	mov    %rdx,%rsi
   2cbf8:	mov    %r9,-0x230(%rbp)
   2cbff:	mov    %rdx,-0x220(%rbp)
   2cc06:	mov    %rdi,-0x200(%rbp)
   2cc0d:	call   18b50 <js_get_atom_index>
   2cc12:	mov    -0x230(%rbp),%r9
   2cc19:	mov    %eax,%edi
   2cc1b:	mov    0x18(%r9),%rsi
   2cc1f:	mov    0x18(%rsi),%ecx
   2cc22:	and    %ecx,%eax
   2cc24:	mov    0x38(%rsi,%rax,4),%eax
   2cc28:	test   %rax,%rax
   2cc2b:	je     2f95f <JS_CallInternal+0x910f>
   2cc31:	mov    -0x220(%rbp),%rdx
   2cc38:	lea    0x3c(,%rcx,4),%r8
   2cc40:	sub    $0x1,%rax
   2cc44:	lea    (%r8,%rax,8),%rcx
   2cc48:	add    %rsi,%rcx
   2cc4b:	cmp    %edi,0x4(%rcx)
   2cc4e:	jne    2f952 <JS_CallInternal+0x9102>
   2cc54:	shl    $0x4,%rax
   2cc58:	add    0x20(%r9),%rax
   2cc5c:	mov    (%rax),%rcx
   2cc5f:	mov    0x8(%rax),%rax
   2cc63:	cmp    $0xfffffff6,%eax
   2cc66:	jbe    2cc6c <JS_CallInternal+0x641c>
   2cc68:	addl   $0x1,-0x4(%rcx)
   2cc6c:	mov    %eax,%r8d
   2cc6f:	cmp    $0xfffffff6,%r12d
   2cc73:	jbe    2cc86 <JS_CallInternal+0x6436>
   2cc75:	mov    -0x4(%rdx),%esi
   2cc78:	sub    $0x1,%esi
   2cc7b:	mov    %esi,-0x4(%rdx)
   2cc7e:	test   %esi,%esi
   2cc80:	jle    2f2f3 <JS_CallInternal+0x8aa3>
   2cc86:	mov    -0x210(%rbp),%rsi
   2cc8d:	mov    0x8(%rsi),%rsi
   2cc91:	cmp    $0xfffffff6,%esi
   2cc94:	jbe    2ccb1 <JS_CallInternal+0x6461>
   2cc96:	mov    -0x210(%rbp),%rdx
   2cc9d:	mov    (%rdx),%rdi
   2cca0:	mov    -0x4(%rdi),%edx
   2cca3:	sub    $0x1,%edx
   2cca6:	mov    %edx,-0x4(%rdi)
   2cca9:	test   %edx,%edx
   2ccab:	jle    2f2b5 <JS_CallInternal+0x8a65>
   2ccb1:	mov    %rcx,-0x20(%rbx)
   2ccb5:	mov    %rax,-0x18(%rbx)
   2ccb9:	cmp    $0x6,%r8d
   2ccbd:	je     2f9bd <JS_CallInternal+0x916d>
   2ccc3:	movzbl 0x0(%r13),%eax
   2ccc8:	mov    -0x1f0(%rbp),%rbx
   2cccf:	add    $0x1,%r13
   2ccd3:	mov    %rax,%r12
   2ccd6:	mov    (%r15,%rax,8),%rax
   2ccda:	jmp    *%rax
   2ccdc:	endbr64
   2cce0:	mov    -0x8(%rbx),%rcx
   2cce4:	lea    -0x20(%rbx),%rax
   2cce8:	mov    -0x30(%rbx),%r8
   2ccec:	mov    -0x20(%rbx),%rsi
   2ccf0:	mov    -0x10(%rbx),%r12
   2ccf4:	mov    %rax,-0x1f0(%rbp)
   2ccfb:	mov    %rcx,-0x210(%rbp)
   2cd02:	mov    -0x18(%rbx),%rax
   2cd06:	cmpl   $0xffffffff,-0x28(%rbx)
   2cd0a:	jne    2fa1f <JS_CallInternal+0x91cf>
   2cd10:	cmp    $0xfffffff8,%eax
   2cd13:	jne    2f9fb <JS_CallInternal+0x91ab>
   2cd19:	mov    0x10(%r14),%rdi
   2cd1d:	mov    %r8,-0x220(%rbp)
   2cd24:	call   18b50 <js_get_atom_index>
   2cd29:	mov    -0x220(%rbp),%r8
   2cd30:	mov    %eax,%esi
   2cd32:	mov    0x18(%r8),%rcx
   2cd36:	mov    %esi,%edx
   2cd38:	mov    0x18(%rcx),%eax
   2cd3b:	and    %eax,%edx
   2cd3d:	mov    0x38(%rcx,%rdx,4),%edx
   2cd41:	test   %rdx,%rdx
   2cd44:	je     2d99b <JS_CallInternal+0x714b>
   2cd4a:	lea    0x3c(,%rax,4),%rdi
   2cd52:	lea    -0x8(%rdi,%rdx,8),%rax
   2cd57:	add    %rcx,%rax
   2cd5a:	cmp    %esi,0x4(%rax)
   2cd5d:	jne    2d98d <JS_CallInternal+0x713d>
   2cd63:	lea    0xb03da(%rip),%rcx        # dd144 <_IO_stdin_used+0x144>
   2cd6a:	lea    0xb4137(%rip),%rdx        # e0ea8 <_IO_stdin_used+0x3ea8>
   2cd71:	mov    %r14,%rdi
   2cd74:	xor    %eax,%eax
   2cd76:	call   35f80 <__JS_ThrowTypeErrorAtom>
   2cd7b:	mov    %r13,%r10
   2cd7e:	cmpl   $0xfffffff6,-0x210(%rbp)
   2cd85:	jbe    2cd9c <JS_CallInternal+0x654c>
   2cd87:	mov    -0x4(%r12),%eax
   2cd8c:	sub    $0x1,%eax
   2cd8f:	mov    %eax,-0x4(%r12)
   2cd94:	test   %eax,%eax
   2cd96:	jle    3178a <JS_CallInternal+0xaf3a>
   2cd9c:	mov    -0x1f0(%rbp),%rbx
   2cda3:	mov    0x8(%rbx),%rax
   2cda7:	cmp    $0xfffffff6,%eax
   2cdaa:	jbe    275b0 <JS_CallInternal+0xd60>
   2cdb0:	mov    -0x1f0(%rbp),%rbx
   2cdb7:	mov    (%rbx),%rcx
   2cdba:	mov    -0x4(%rcx),%esi
   2cdbd:	lea    -0x1(%rsi),%edx
   2cdc0:	mov    %edx,-0x4(%rcx)
   2cdc3:	test   %edx,%edx
   2cdc5:	jg     275b0 <JS_CallInternal+0xd60>
   2cdcb:	mov    0x10(%r14),%rdi
   2cdcf:	mov    %rax,%rdx
   2cdd2:	mov    %rcx,%rsi
   2cdd5:	mov    %r10,-0x1f0(%rbp)
   2cddc:	call   1f560 <__JS_FreeValueRT>
   2cde1:	mov    -0x1f0(%rbp),%r10
   2cde8:	jmp    275b0 <JS_CallInternal+0xd60>
   2cded:	nopl   (%rax)
   2cdf0:	endbr64
   2cdf4:	mov    0x190(%r14),%rcx
   2cdfb:	mov    0x0(%r13),%r12d
   2cdff:	lea    0x4(%r13),%r10
   2ce03:	mov    -0x160(%rbp),%rax
   2ce0a:	mov    0x18(%rcx),%rsi
   2ce0e:	mov    %r10,0x30(%rax)
   2ce12:	mov    %r12d,%eax
   2ce15:	mov    0x18(%rsi),%edx
   2ce18:	and    %edx,%eax
   2ce1a:	mov    0x38(%rsi,%rax,4),%eax
   2ce1e:	test   %rax,%rax
   2ce21:	je     2eec1 <JS_CallInternal+0x8671>
   2ce27:	lea    0x3c(,%rdx,4),%rdi
   2ce2f:	sub    $0x1,%rax
   2ce33:	lea    (%rdi,%rax,8),%rdx
   2ce37:	add    %rsi,%rdx
   2ce3a:	cmp    %r12d,0x4(%rdx)
   2ce3e:	jne    2eeb4 <JS_CallInternal+0x8664>
   2ce44:	shl    $0x4,%rax
   2ce48:	add    0x20(%rcx),%rax
   2ce4c:	mov    (%rax),%rax
   2ce4f:	mov    0x18(%rax),%rax
   2ce53:	cmpl   $0x4,0x8(%rax)
   2ce57:	je     2ff7f <JS_CallInternal+0x972f>
   2ce5d:	testb  $0x8,0x3(%rdx)
   2ce61:	je     30a03 <JS_CallInternal+0xa1b3>
   2ce67:	mov    0x198(%r14),%rax
   2ce6e:	cmp    $0xfffffff6,%eax
   2ce71:	jbe    2ce77 <JS_CallInternal+0x6627>
   2ce73:	addl   $0x1,-0x4(%rcx)
   2ce77:	mov    %rcx,(%rbx)
   2ce7a:	mov    %rax,0x8(%rbx)
   2ce7e:	mov    %r12d,%esi
   2ce81:	xor    %edx,%edx
   2ce83:	mov    %r14,%rdi
   2ce86:	add    $0x20,%rbx
   2ce8a:	call   3d900 <__JS_AtomToValue>
   2ce8f:	add    $0x5,%r13
   2ce93:	mov    %rax,-0x10(%rbx)
   2ce97:	mov    %rdx,-0x8(%rbx)
   2ce9b:	movzbl -0x1(%r13),%eax
   2cea0:	mov    %rax,%r12
   2cea3:	mov    (%r15,%rax,8),%rax
   2cea7:	jmp    *%rax
   2cea9:	endbr64
   2cead:	movzwl 0x0(%r13),%eax
   2ceb2:	lea    0x2(%r13),%r10
   2ceb6:	mov    %rax,%rcx
   2ceb9:	shl    $0x4,%rax
   2cebd:	add    -0x170(%rbp),%rax
   2cec4:	mov    0x8(%rax),%rdx
   2cec8:	cmp    $0x4,%edx
   2cecb:	je     3019b <JS_CallInternal+0x994b>
   2ced1:	mov    (%rax),%rax
   2ced4:	cmp    $0xfffffff6,%edx
   2ced7:	jbe    2cedd <JS_CallInternal+0x668d>
   2ced9:	addl   $0x1,-0x4(%rax)
   2cedd:	mov    %rax,(%rbx)
   2cee0:	add    $0x3,%r13
   2cee4:	add    $0x10,%rbx
   2cee8:	mov    %rdx,-0x8(%rbx)
   2ceec:	movzbl -0x1(%r13),%eax
   2cef1:	mov    %rax,%r12
   2cef4:	mov    (%r15,%rax,8),%rax
   2cef8:	jmp    *%rax
   2cefa:	endbr64
   2cefe:	movzwl 0x0(%r13),%eax
   2cf03:	lea    0x2(%r13),%r10
   2cf07:	mov    %rax,%rcx
   2cf0a:	shl    $0x4,%rax
   2cf0e:	add    -0x170(%rbp),%rax
   2cf15:	mov    0x8(%rax),%rdx
   2cf19:	cmp    $0x4,%edx
   2cf1c:	je     3014a <JS_CallInternal+0x98fa>
   2cf22:	mov    (%rax),%rax
   2cf25:	cmp    $0xfffffff6,%edx
   2cf28:	jbe    2cf2e <JS_CallInternal+0x66de>
   2cf2a:	addl   $0x1,-0x4(%rax)
   2cf2e:	mov    %rax,(%rbx)
   2cf31:	add    $0x3,%r13
   2cf35:	add    $0x10,%rbx
   2cf39:	mov    %rdx,-0x8(%rbx)
   2cf3d:	movzbl -0x1(%r13),%eax
   2cf42:	mov    %rax,%r12
   2cf45:	mov    (%r15,%rax,8),%rax
   2cf49:	jmp    *%rax
   2cf4b:	endbr64
   2cf4f:	movzwl 0x0(%r13),%eax
   2cf54:	lea    0x2(%r13),%r10
   2cf58:	mov    %rax,%rcx
   2cf5b:	shl    $0x4,%rax
   2cf5f:	add    -0x170(%rbp),%rax
   2cf66:	mov    0x8(%rax),%rdx
   2cf6a:	cmp    $0x4,%edx
   2cf6d:	je     301c6 <JS_CallInternal+0x9976>
   2cf73:	movdqu -0x10(%rbx),%xmm0
   2cf78:	mov    (%rax),%rcx
   2cf7b:	movups %xmm0,(%rax)
   2cf7e:	cmp    $0xfffffff6,%edx
   2cf81:	jbe    2cf94 <JS_CallInternal+0x6744>
   2cf83:	mov    -0x4(%rcx),%eax
   2cf86:	sub    $0x1,%eax
   2cf89:	mov    %eax,-0x4(%rcx)
   2cf8c:	test   %eax,%eax
   2cf8e:	jle    301ed <JS_CallInternal+0x999d>
   2cf94:	movzbl 0x2(%r13),%eax
   2cf99:	sub    $0x10,%rbx
   2cf9d:	add    $0x3,%r13
   2cfa1:	mov    %rax,%r12
   2cfa4:	mov    (%r15,%rax,8),%rax
   2cfa8:	jmp    *%rax
   2cfaa:	endbr64
   2cfae:	movzwl 0x0(%r13),%ecx
   2cfb3:	mov    -0x190(%rbp),%rax
   2cfba:	lea    0x2(%r13),%r10
   2cfbe:	mov    (%rax,%rcx,8),%rax
   2cfc2:	mov    0x18(%rax),%rdx
   2cfc6:	mov    0x8(%rdx),%rax
   2cfca:	cmp    $0x4,%eax
   2cfcd:	je     2feea <JS_CallInternal+0x969a>
   2cfd3:	movdqu -0x10(%rbx),%xmm0
   2cfd8:	mov    (%rdx),%rcx
   2cfdb:	movups %xmm0,(%rdx)
   2cfde:	cmp    $0xfffffff6,%eax
   2cfe1:	jbe    2cff4 <JS_CallInternal+0x67a4>
   2cfe3:	mov    -0x4(%rcx),%edx
   2cfe6:	sub    $0x1,%edx
   2cfe9:	mov    %edx,-0x4(%rcx)
   2cfec:	test   %edx,%edx
   2cfee:	jle    2ff2c <JS_CallInternal+0x96dc>
   2cff4:	movzbl 0x2(%r13),%eax
   2cff9:	sub    $0x10,%rbx
   2cffd:	add    $0x3,%r13
   2d001:	mov    %rax,%r12
   2d004:	mov    (%r15,%rax,8),%rax
   2d008:	jmp    *%rax
   2d00a:	endbr64
   2d00e:	movzwl 0x0(%r13),%ecx
   2d013:	mov    -0x190(%rbp),%rax
   2d01a:	lea    0x2(%r13),%r10
   2d01e:	mov    (%rax,%rcx,8),%rax
   2d022:	mov    0x18(%rax),%rax
   2d026:	mov    (%rax),%rdx
   2d029:	mov    0x8(%rax),%rax
   2d02d:	cmp    $0x4,%eax
   2d030:	je     2fbab <JS_CallInternal+0x935b>
   2d036:	cmp    $0xfffffff6,%eax
   2d039:	jbe    2d03f <JS_CallInternal+0x67ef>
   2d03b:	addl   $0x1,-0x4(%rdx)
   2d03f:	mov    %rdx,(%rbx)
   2d042:	add    $0x3,%r13
   2d046:	add    $0x10,%rbx
   2d04a:	mov    %rax,-0x8(%rbx)
   2d04e:	movzbl -0x1(%r13),%eax
   2d053:	mov    %rax,%r12
   2d056:	mov    (%r15,%rax,8),%rax
   2d05a:	jmp    *%rax
   2d05c:	endbr64
   2d060:	movzwl 0x0(%r13),%edx
   2d065:	mov    -0x190(%rbp),%rax
   2d06c:	lea    0x2(%r13),%r10
   2d070:	mov    (%rax,%rdx,8),%rax
   2d074:	mov    0x18(%rax),%rax
   2d078:	cmpl   $0x4,0x8(%rax)
   2d07c:	jne    2fb69 <JS_CallInternal+0x9319>
   2d082:	movdqu -0x10(%rbx),%xmm0
   2d087:	add    $0x3,%r13
   2d08b:	sub    $0x10,%rbx
   2d08f:	movups %xmm0,(%rax)
   2d092:	movzbl -0x1(%r13),%eax
   2d097:	mov    %rax,%r12
   2d09a:	mov    (%r15,%rax,8),%rax
   2d09e:	jmp    *%rax
   2d0a0:	endbr64
   2d0a4:	mov    -0x160(%rbp),%rax
   2d0ab:	mov    -0x10(%rbx),%rsi
   2d0af:	mov    %r14,%rdi
   2d0b2:	mov    -0x8(%rbx),%rdx
   2d0b6:	mov    %r13,0x30(%rax)
   2d0ba:	call   48d30 <JS_ValueToAtom>
   2d0bf:	mov    %eax,%r12d
   2d0c2:	test   %r12d,%r12d
   2d0c5:	je     30ff3 <JS_CallInternal+0xa7a3>
   2d0cb:	mov    -0x18(%rbx),%rdx
   2d0cf:	cmp    $0x3,%edx
   2d0d2:	je     2fabf <JS_CallInternal+0x926f>
   2d0d8:	mov    -0x20(%rbx),%rsi
   2d0dc:	mov    %r12d,%ecx
   2d0df:	mov    %r14,%rdi
   2d0e2:	call   72b40 <JS_HasProperty>
   2d0e7:	test   %eax,%eax
   2d0e9:	jle    3084c <JS_CallInternal+0x9ffc>
   2d0ef:	sub    $0x8,%rsp
   2d0f3:	mov    -0x20(%rbx),%rsi
   2d0f7:	mov    -0x18(%rbx),%rdx
   2d0fb:	mov    %r12d,%ecx
   2d0fe:	push   $0x0
   2d100:	mov    %r14,%rdi
   2d103:	mov    %rsi,%r8
   2d106:	mov    %rdx,%r9
   2d109:	call   31d10 <JS_GetPropertyInternal>
   2d10e:	pop    %rsi
   2d10f:	pop    %rdi
   2d110:	mov    %rdx,%rcx
   2d113:	cmp    $0xf2,%r12d
   2d11a:	jg     2eb2a <JS_CallInternal+0x82da>
   2d120:	mov    %r13,%r10
   2d123:	cmp    $0x6,%edx
   2d126:	je     275b0 <JS_CallInternal+0xd60>
   2d12c:	mov    %rax,(%rbx)
   2d12f:	add    $0x1,%r13
   2d133:	add    $0x10,%rbx
   2d137:	mov    %rcx,-0x8(%rbx)
   2d13b:	movzbl -0x1(%r13),%eax
   2d140:	mov    %rax,%r12
   2d143:	mov    (%r15,%rax,8),%rax
   2d147:	jmp    *%rax
   2d149:	endbr64
   2d14d:	mov    -0x18(%rbx),%r11
   2d151:	mov    0x0(%r13),%ecx
   2d155:	lea    0x4(%r13),%r10
   2d159:	mov    -0x20(%rbx),%r12
   2d15d:	cmp    $0xffffffff,%r11d
   2d161:	jne    2e32e <JS_CallInternal+0x7ade>
   2d167:	mov    0x18(%r12),%rsi
   2d16c:	mov    0x18(%rsi),%eax
   2d16f:	mov    %eax,%edx
   2d171:	and    %ecx,%edx
   2d173:	mov    0x38(%rsi,%rdx,4),%edx
   2d177:	test   %rdx,%rdx
   2d17a:	je     2e32e <JS_CallInternal+0x7ade>
   2d180:	lea    0x3c(,%rax,4),%rdi
   2d188:	sub    $0x1,%rdx
   2d18c:	lea    (%rdi,%rdx,8),%rax
   2d190:	add    %rsi,%rax
   2d193:	cmp    %ecx,0x4(%rax)
   2d196:	jne    2e320 <JS_CallInternal+0x7ad0>
   2d19c:	movzbl 0x3(%rax),%eax
   2d1a0:	mov    0x20(%r12),%rsi
   2d1a5:	shr    $0x2,%al
   2d1a8:	and    $0x3a,%eax
   2d1ab:	cmp    $0x2,%al
   2d1ad:	jne    2e32e <JS_CallInternal+0x7ade>
   2d1b3:	shl    $0x4,%rdx
   2d1b7:	movdqu -0x10(%rbx),%xmm0
   2d1bc:	lea    (%rsi,%rdx,1),%rax
   2d1c0:	mov    0x8(%rax),%rdx
   2d1c4:	mov    (%rax),%rcx
   2d1c7:	movups %xmm0,(%rax)
   2d1ca:	cmp    $0xfffffff6,%edx
   2d1cd:	jbe    2d1e0 <JS_CallInternal+0x6990>
   2d1cf:	mov    -0x4(%rcx),%eax
   2d1d2:	sub    $0x1,%eax
   2d1d5:	mov    %eax,-0x4(%rcx)
   2d1d8:	test   %eax,%eax
   2d1da:	jle    30822 <JS_CallInternal+0x9fd2>
   2d1e0:	cmp    $0xfffffff6,%r11d
   2d1e4:	jbe    2d1fb <JS_CallInternal+0x69ab>
   2d1e6:	mov    -0x4(%r12),%eax
   2d1eb:	sub    $0x1,%eax
   2d1ee:	mov    %eax,-0x4(%r12)
   2d1f3:	test   %eax,%eax
   2d1f5:	jle    308ae <JS_CallInternal+0xa05e>
   2d1fb:	sub    $0x20,%rbx
   2d1ff:	movzbl 0x4(%r13),%eax
   2d204:	add    $0x5,%r13
   2d208:	mov    %rax,%r12
   2d20b:	mov    (%r15,%rax,8),%rax
   2d20f:	jmp    *%rax
   2d211:	endbr64
   2d215:	mov    -0x20(%rbx),%rcx
   2d219:	mov    -0x10(%rbx),%rsi
   2d21d:	mov    %r14,%rdi
   2d220:	mov    -0x8(%rbx),%rdx
   2d224:	mov    -0x18(%rbx),%r8
   2d228:	call   49110 <JS_DefineObjectNameComputed.constprop.0>
   2d22d:	mov    %r13,%r10
   2d230:	cmp    $0xffffffff,%eax
   2d233:	je     275b0 <JS_CallInternal+0xd60>
   2d239:	movzbl 0x0(%r13),%eax
   2d23e:	add    $0x1,%r13
   2d242:	mov    %rax,%r12
   2d245:	mov    (%r15,%rax,8),%rax
   2d249:	jmp    *%rax
   2d24b:	endbr64
   2d24f:	mov    0x0(%r13),%ecx
   2d253:	mov    -0x10(%rbx),%rsi
   2d257:	lea    0x4(%r13),%r10
   2d25b:	mov    %r14,%rdi
   2d25e:	mov    -0x8(%rbx),%rdx
   2d262:	mov    %r10,-0x1f0(%rbp)
   2d269:	call   3de50 <JS_DefineObjectName.constprop.0>
   2d26e:	mov    -0x1f0(%rbp),%r10
   2d275:	cmp    $0xffffffff,%eax
   2d278:	je     275b0 <JS_CallInternal+0xd60>
   2d27e:	movzbl 0x4(%r13),%eax
   2d283:	add    $0x5,%r13
   2d287:	mov    %rax,%r12
   2d28a:	mov    (%r15,%rax,8),%rax
   2d28e:	jmp    *%rax
   2d290:	endbr64
   2d294:	mov    -0x160(%rbp),%rax
   2d29b:	mov    -0x8(%rbx),%r12
   2d29f:	mov    -0x10(%rbx),%r10
   2d2a3:	mov    %r13,0x30(%rax)
   2d2a7:	cmp    $0xffffffff,%r12d
   2d2ab:	je     2deaa <JS_CallInternal+0x765a>
   2d2b1:	cmp    $0x2,%r12d
   2d2b5:	je     2deaa <JS_CallInternal+0x765a>
   2d2bb:	cmp    $0xfffffff6,%r12d
   2d2bf:	jbe    2d2d4 <JS_CallInternal+0x6a84>
   2d2c1:	mov    -0x4(%r10),%eax
   2d2c5:	sub    $0x1,%eax
   2d2c8:	mov    %eax,-0x4(%r10)
   2d2cc:	test   %eax,%eax
   2d2ce:	jle    2f1dd <JS_CallInternal+0x898d>
   2d2d4:	movzbl 0x0(%r13),%eax
   2d2d9:	sub    $0x10,%rbx
   2d2dd:	add    $0x1,%r13
   2d2e1:	mov    %rax,%r12
   2d2e4:	mov    (%r15,%rax,8),%rax
   2d2e8:	jmp    *%rax
   2d2ea:	endbr64
   2d2ee:	jmp    2b664 <JS_CallInternal+0x4e14>
   2d2f3:	endbr64
   2d2f7:	mov    -0x8(%rbx),%rax
   2d2fb:	mov    -0x18(%rbx),%r10
   2d2ff:	mov    -0x20(%rbx),%r9
   2d303:	mov    -0x10(%rbx),%r11
   2d307:	mov    %rax,-0x1f0(%rbp)
   2d30e:	cmp    $0xffffffff,%r10d
   2d312:	jne    2b650 <JS_CallInternal+0x4e00>
   2d318:	cmpw   $0x20,0x12(%r9)
   2d31e:	jne    2b650 <JS_CallInternal+0x4e00>
   2d324:	mov    -0x1f0(%rbp),%eax
   2d32a:	test   %eax,%eax
   2d32c:	jne    2e65d <JS_CallInternal+0x7e0d>
   2d332:	cmp    0x38(%r9),%r11d
   2d336:	jae    2b6f2 <JS_CallInternal+0x4ea2>
   2d33c:	mov    0x30(%r9),%rax
   2d340:	mov    %r11d,%r11d
   2d343:	mov    (%rax,%r11,8),%r12
   2d347:	mov    -0x4(%r9),%eax
   2d34b:	sub    $0x1,%eax
   2d34e:	mov    %eax,-0x4(%r9)
   2d352:	test   %eax,%eax
   2d354:	jle    311d8 <JS_CallInternal+0xa988>
   2d35a:	mov    %r12,-0x20(%rbx)
   2d35e:	add    $0x1,%r13
   2d362:	sub    $0x10,%rbx
   2d366:	movq   $0x8,-0x8(%rbx)
   2d36e:	movzbl -0x1(%r13),%eax
   2d373:	mov    %rax,%r12
   2d376:	mov    (%r15,%rax,8),%rax
   2d37a:	jmp    *%rax
   2d37c:	mov    (%rsi),%edx
   2d37e:	and    $0x3ffffff,%edx
   2d384:	jne    2bed0 <JS_CallInternal+0x5680>
   2d38a:	testb  $0x8,0x10(%r8)
   2d38f:	jne    2daaa <JS_CallInternal+0x725a>
   2d395:	mov    0x30(%rdi),%r8
   2d399:	test   %r8,%r8
   2d39c:	jne    2beb0 <JS_CallInternal+0x5660>
   2d3a2:	mov    $0x3,%eax
   2d3a7:	xor    %r12d,%r12d
   2d3aa:	jmp    2bf0b <JS_CallInternal+0x56bb>
   2d3af:	mov    (%rsi),%edx
   2d3b1:	and    $0x3ffffff,%edx
   2d3b7:	jne    2be30 <JS_CallInternal+0x55e0>
   2d3bd:	testb  $0x8,0x10(%r8)
   2d3c2:	jne    2db03 <JS_CallInternal+0x72b3>
   2d3c8:	mov    0x30(%rdi),%r8
   2d3cc:	test   %r8,%r8
   2d3cf:	jne    2be10 <JS_CallInternal+0x55c0>
   2d3d5:	mov    $0x3,%edx
   2d3da:	xor    %eax,%eax
   2d3dc:	jmp    2be69 <JS_CallInternal+0x5619>
   2d3e1:	mov    (%rdx),%eax
   2d3e3:	and    $0x3ffffff,%eax
   2d3e8:	jne    2c713 <JS_CallInternal+0x5ec3>
   2d3ee:	testb  $0x8,0x10(%rsi)
   2d3f2:	jne    2da5a <JS_CallInternal+0x720a>
   2d3f8:	mov    0x30(%r8),%rsi
   2d3fc:	test   %rsi,%rsi
   2d3ff:	jne    2c6f0 <JS_CallInternal+0x5ea0>
   2d405:	mov    $0x3,%eax
   2d40a:	xor    %r12d,%r12d
   2d40d:	jmp    2c74f <JS_CallInternal+0x5eff>
   2d412:	mov    (%rsi),%eax
   2d414:	and    $0x3ffffff,%eax
   2d419:	jne    2bfaf <JS_CallInternal+0x575f>
   2d41f:	testb  $0x8,0x10(%rcx)
   2d423:	jne    2db55 <JS_CallInternal+0x7305>
   2d429:	mov    0x30(%r11),%rcx
   2d42d:	test   %rcx,%rcx
   2d430:	je     2ede2 <JS_CallInternal+0x8592>
   2d436:	mov    0x18(%rcx),%r11
   2d43a:	jmp    2bf90 <JS_CallInternal+0x5740>
   2d43f:	mov    (%rsi),%edx
   2d441:	and    $0x3ffffff,%edx
   2d447:	jne    2c09c <JS_CallInternal+0x584c>
   2d44d:	testb  $0x8,0x10(%r8)
   2d452:	jne    2dc14 <JS_CallInternal+0x73c4>
   2d458:	mov    0x30(%rdi),%r8
   2d45c:	test   %r8,%r8
   2d45f:	je     2edef <JS_CallInternal+0x859f>
   2d465:	mov    0x18(%r8),%rdi
   2d469:	jmp    2c080 <JS_CallInternal+0x5830>
   2d46e:	mov    -0x164(%rbp),%esi
   2d474:	cmp    %esi,%r8d
   2d477:	mov    %esi,%r12d
   2d47a:	cmovle %r8d,%r12d
   2d47e:	test   %r12d,%r12d
   2d481:	jle    2ec98 <JS_CallInternal+0x8448>
   2d487:	movslq %r12d,%r13
   2d48a:	mov    -0x178(%rbp),%r15
   2d491:	xor    %esi,%esi
   2d493:	shl    $0x4,%r13
   2d497:	nopl   0x0(%rax,%rax,1)
   2d49f:	data16 cs nopw 0x0(%rax,%rax,1)
   2d4aa:	data16 cs nopw 0x0(%rax,%rax,1)
   2d4b5:	data16 cs nopw 0x0(%rax,%rax,1)
   2d4c0:	mov    0x8(%r15,%rsi,1),%r11
   2d4c5:	mov    (%r15,%rsi,1),%r14
   2d4c9:	cmp    $0xfffffff6,%r11d
   2d4cd:	jbe    2d4d4 <JS_CallInternal+0x6c84>
   2d4cf:	addl   $0x1,-0x4(%r14)
   2d4d4:	mov    %r14,(%rdi,%rsi,1)
   2d4d8:	mov    %r11,0x8(%rdi,%rsi,1)
   2d4dd:	add    $0x10,%rsi
   2d4e1:	cmp    %r13,%rsi
   2d4e4:	jne    2d4c0 <JS_CallInternal+0x6c70>
   2d4e6:	cmp    %r12d,%r8d
   2d4e9:	jle    2d538 <JS_CallInternal+0x6ce8>
   2d4eb:	lea    -0x1(%r8),%r11d
   2d4ef:	movslq %r12d,%r13
   2d4f2:	sub    %r12d,%r11d
   2d4f5:	mov    %r13,%rsi
   2d4f8:	add    %r13,%r11
   2d4fb:	shl    $0x4,%rsi
   2d4ff:	shl    $0x4,%r11
   2d503:	add    %rdi,%rsi
   2d506:	lea    0x10(%rdi,%r11,1),%r11
   2d50b:	cs nopw 0x0(%rax,%rax,1)
   2d515:	data16 cs nopw 0x0(%rax,%rax,1)
   2d520:	movq   $0x0,(%rsi)
   2d527:	add    $0x10,%rsi
   2d52b:	movq   $0x3,-0x8(%rsi)
   2d533:	cmp    %r11,%rsi
   2d536:	jne    2d520 <JS_CallInternal+0x6cd0>
   2d538:	mov    %r8d,-0xc8(%rbp)
   2d53f:	mov    %rdi,-0x1c8(%rbp)
   2d546:	jmp    26a30 <JS_CallInternal+0x1e0>
   2d54b:	sub    $0x8,%rsp
   2d54f:	mov    -0x230(%rbp),%ecx
   2d555:	mov    %rdx,%r9
   2d558:	mov    %rax,%rsi
   2d55b:	mov    %r10,-0x220(%rbp)
   2d562:	mov    %r14,%rdi
   2d565:	push   $0x0
   2d567:	mov    %rax,-0x210(%rbp)
   2d56e:	call   31d10 <JS_GetPropertyInternal>
   2d573:	mov    %r14,%rdi
   2d576:	mov    %rax,%rsi
   2d579:	call   22060 <JS_ToBoolFree>
   2d57e:	mov    -0x210(%rbp),%r8
   2d585:	mov    -0x220(%rbp),%r10
   2d58c:	mov    -0x4(%r8),%ecx
   2d590:	lea    -0x1(%rcx),%edx
   2d593:	test   %edx,%edx
   2d595:	mov    %edx,-0x4(%r8)
   2d599:	pop    %r11
   2d59b:	pop    %rcx
   2d59c:	jle    30f0e <JS_CallInternal+0xa6be>
   2d5a2:	test   %eax,%eax
   2d5a4:	js     275b0 <JS_CallInternal+0xd60>
   2d5aa:	je     26c0a <JS_CallInternal+0x3ba>
   2d5b0:	mov    -0x8(%rbx),%rax
   2d5b4:	sub    $0x10,%rbx
   2d5b8:	cmp    $0xfffffff6,%eax
   2d5bb:	jbe    274f3 <JS_CallInternal+0xca3>
   2d5c1:	mov    (%rbx),%rcx
   2d5c4:	mov    -0x4(%rcx),%edx
   2d5c7:	sub    $0x1,%edx
   2d5ca:	mov    %edx,-0x4(%rcx)
   2d5cd:	test   %edx,%edx
   2d5cf:	jg     274f3 <JS_CallInternal+0xca3>
   2d5d5:	mov    0x10(%r14),%rdi
   2d5d9:	mov    %rax,%rdx
   2d5dc:	mov    %rcx,%rsi
   2d5df:	mov    %r10,-0x1f0(%rbp)
   2d5e6:	call   1f560 <__JS_FreeValueRT>
   2d5eb:	mov    -0x1f0(%rbp),%r10
   2d5f2:	jmp    274f3 <JS_CallInternal+0xca3>
   2d5f7:	mov    -0x220(%rbp),%eax
   2d5fd:	mov    %rbx,%r14
   2d600:	mov    -0x1f0(%rbp),%rbx
   2d607:	add    $0x3,%r13
   2d60b:	add    $0x2,%eax
   2d60e:	cltq
   2d610:	shl    $0x4,%rax
   2d614:	sub    %rax,%rbx
   2d617:	mov    -0x198(%rbp),%rax
   2d61e:	mov    %rbx,%rdx
   2d621:	lea    0x10(%rbx),%rbx
   2d625:	mov    %rax,(%rdx)
   2d628:	mov    -0x188(%rbp),%rax
   2d62f:	mov    %rax,0x8(%rdx)
   2d633:	movzbl -0x1(%r13),%eax
   2d638:	mov    %rax,%r12
   2d63b:	mov    (%r15,%rax,8),%rax
   2d63f:	jmp    *%rax
   2d641:	sub    $0x8,%rsp
   2d645:	mov    %r13,%r9
   2d648:	mov    %r13,%rdx
   2d64b:	mov    %r14,%rdi
   2d64e:	push   $0x0
   2d650:	mov    -0x1f0(%rbp),%r8
   2d657:	mov    $0xf1,%ecx
   2d65c:	mov    -0x238(%rbp),%rsi
   2d663:	call   31d10 <JS_GetPropertyInternal>
   2d668:	pop    %rsi
   2d669:	mov    -0x210(%rbp),%r10
   2d670:	cmp    $0x6,%edx
   2d673:	mov    %rax,%r8
   2d676:	mov    %rdx,%r13
   2d679:	pop    %rdi
   2d67a:	je     275b0 <JS_CallInternal+0xd60>
   2d680:	cmp    $0xffffffff,%edx
   2d683:	je     2d54b <JS_CallInternal+0x6cfb>
   2d689:	cmp    $0xfffffff6,%edx
   2d68c:	jbe    26c0a <JS_CallInternal+0x3ba>
   2d692:	mov    -0x4(%rax),%eax
   2d695:	sub    $0x1,%eax
   2d698:	mov    %eax,-0x4(%r8)
   2d69c:	test   %eax,%eax
   2d69e:	jg     26c0a <JS_CallInternal+0x3ba>
   2d6a4:	mov    0x10(%r14),%rdi
   2d6a8:	mov    %r8,%rsi
   2d6ab:	mov    %r10,-0x210(%rbp)
   2d6b2:	call   1f560 <__JS_FreeValueRT>
   2d6b7:	mov    -0x210(%rbp),%r10
   2d6be:	jmp    26c0a <JS_CallInternal+0x3ba>
   2d6c3:	nopl   0x0(%rax,%rax,1)
   2d6c8:	mov    %rbx,%rcx
   2d6cb:	mov    -0x1f0(%rbp),%r13
   2d6d2:	mov    %r14,%rbx
   2d6d5:	mov    %r12,%r14
   2d6d8:	mov    -0x210(%rbp),%r12
   2d6df:	cmp    %rcx,-0x1d8(%rbp)
   2d6e6:	je     2f621 <JS_CallInternal+0x8dd1>
   2d6ec:	mov    %r12,-0x10(%rcx)
   2d6f0:	add    $0x1,%r13
   2d6f4:	mov    %rbx,-0x8(%rcx)
   2d6f8:	movzbl -0x1(%r13),%eax
   2d6fd:	mov    %rcx,%rbx
   2d700:	mov    %rax,%r12
   2d703:	mov    (%r15,%rax,8),%rax
   2d707:	jmp    *%rax
   2d709:	mov    %r13,%r10
   2d70c:	mov    -0x210(%rbp),%rbx
   2d713:	mov    -0x220(%rbp),%r13
   2d71a:	mov    -0x230(%rbp),%r12
   2d721:	mov    0x10(%r14),%rdi
   2d725:	mov    %r12,%rsi
   2d728:	mov    %r10,-0x210(%rbp)
   2d72f:	call   16410 <__js_free>
   2d734:	cmpl   $0x6,-0x188(%rbp)
   2d73b:	mov    -0x210(%rbp),%r10
   2d742:	je     275b0 <JS_CallInternal+0xd60>
   2d748:	mov    -0x18(%rbx),%rax
   2d74c:	cmp    $0xfffffff6,%eax
   2d74f:	jbe    2d766 <JS_CallInternal+0x6f16>
   2d751:	mov    -0x20(%rbx),%rcx
   2d755:	mov    -0x4(%rcx),%esi
   2d758:	lea    -0x1(%rsi),%edx
   2d75b:	mov    %edx,-0x4(%rcx)
   2d75e:	test   %edx,%edx
   2d760:	jle    2fa97 <JS_CallInternal+0x9247>
   2d766:	mov    -0x1f0(%rbp),%rcx
   2d76d:	mov    0x8(%rcx),%rax
   2d771:	cmp    $0xfffffff6,%eax
   2d774:	jbe    2d78a <JS_CallInternal+0x6f3a>
   2d776:	mov    (%rcx),%rcx
   2d779:	mov    -0x4(%rcx),%edx
   2d77c:	sub    $0x1,%edx
   2d77f:	mov    %edx,-0x4(%rcx)
   2d782:	test   %edx,%edx
   2d784:	jle    2faab <JS_CallInternal+0x925b>
   2d78a:	mov    -0x198(%rbp),%rax
   2d791:	add    $0x3,%r13
   2d795:	mov    %rax,-0x20(%rbx)
   2d799:	mov    -0x188(%rbp),%rax
   2d7a0:	mov    %rax,-0x18(%rbx)
   2d7a4:	movzbl -0x1(%r13),%eax
   2d7a9:	mov    -0x1f0(%rbp),%rbx
   2d7b0:	mov    %rax,%r12
   2d7b3:	mov    (%r15,%rax,8),%rax
   2d7b7:	jmp    *%rax
   2d7b9:	cmp    $0x1,%dl
   2d7bc:	je     2dbb0 <JS_CallInternal+0x7360>
   2d7c2:	or     $0x10,%ah
   2d7c5:	lea    -0x10(%rbx),%r13
   2d7c9:	movdqu -0x10(%rbx),%xmm6
   2d7ce:	mov    %r14,%rdi
   2d7d1:	mov    %eax,-0x250(%rbp)
   2d7d7:	mov    -0x10(%rbx),%rax
   2d7db:	mov    -0x1f0(%rbp),%esi
   2d7e1:	movaps %xmm6,-0x270(%rbp)
   2d7e8:	mov    %rax,-0x200(%rbp)
   2d7ef:	mov    0x8(%r13),%rax
   2d7f3:	mov    %rax,-0x238(%rbp)
   2d7fa:	call   46000 <js_get_function_name>
   2d7ff:	lea    0xaf93e(%rip),%r8        # dd144 <_IO_stdin_used+0x144>
   2d806:	lea    0xafda6(%rip),%rsi        # dd5b3 <_IO_stdin_used+0x5b3>
   2d80d:	mov    %r14,%rdi
   2d810:	mov    %rdx,%rcx
   2d813:	mov    %rax,%rdx
   2d816:	call   45e60 <JS_ConcatString3>
   2d81b:	mov    %rax,%r8
   2d81e:	mov    %rdx,%r9
   2d821:	jmp    26f73 <JS_CallInternal+0x723>
   2d826:	mov    -0x1f0(%rbp),%eax
   2d82c:	mov    %r13,%rbx
   2d82f:	mov    -0x210(%rbp),%r13
   2d836:	add    $0x2,%eax
   2d839:	add    $0x3,%r13
   2d83d:	cltq
   2d83f:	shl    $0x4,%rax
   2d843:	sub    %rax,%rbx
   2d846:	mov    -0x198(%rbp),%rax
   2d84d:	mov    %rbx,%rdx
   2d850:	lea    0x10(%rbx),%rbx
   2d854:	mov    %rax,(%rdx)
   2d857:	mov    -0x188(%rbp),%rax
   2d85e:	mov    %rax,0x8(%rdx)
   2d862:	movzbl -0x1(%r13),%eax
   2d867:	mov    %rax,%r12
   2d86a:	mov    (%r15,%rax,8),%rax
   2d86e:	jmp    *%rax
   2d870:	mov    -0x220(%rbp),%eax
   2d876:	mov    %r13,%rbx
   2d879:	mov    -0x1f0(%rbp),%r13
   2d880:	add    $0x2,%eax
   2d883:	add    $0x3,%r13
   2d887:	cltq
   2d889:	shl    $0x4,%rax
   2d88d:	sub    %rax,%rbx
   2d890:	mov    -0x198(%rbp),%rax
   2d897:	mov    %rbx,%rdx
   2d89a:	lea    0x10(%rbx),%rbx
   2d89e:	mov    %rax,(%rdx)
   2d8a1:	mov    -0x188(%rbp),%rax
   2d8a8:	mov    %rax,0x8(%rdx)
   2d8ac:	movzbl -0x1(%r13),%eax
   2d8b1:	mov    %rax,%r12
   2d8b4:	mov    (%r15,%rax,8),%rax
   2d8b8:	jmp    *%rax
   2d8ba:	mov    -0x1f0(%rbp),%eax
   2d8c0:	mov    %r13,%rbx
   2d8c3:	mov    -0x210(%rbp),%r13
   2d8ca:	add    $0x1,%eax
   2d8cd:	add    $0x5,%r13
   2d8d1:	cltq
   2d8d3:	shl    $0x4,%rax
   2d8d7:	sub    %rax,%rbx
   2d8da:	mov    -0x198(%rbp),%rax
   2d8e1:	mov    %rbx,%rdx
   2d8e4:	lea    0x10(%rbx),%rbx
   2d8e8:	mov    %rax,(%rdx)
   2d8eb:	mov    -0x188(%rbp),%rax
   2d8f2:	mov    %rax,0x8(%rdx)
   2d8f6:	movzbl -0x1(%r13),%eax
   2d8fb:	mov    %rax,%r12
   2d8fe:	mov    (%r15,%rax,8),%rax
   2d902:	jmp    *%rax
   2d904:	cmp    $0x46,%r12d
   2d908:	je     2e26d <JS_CallInternal+0x7a1d>
   2d90e:	lea    -0x30(%rbx),%r11
   2d912:	mov    -0x160(%rbp),%rax
   2d919:	lea    -0x10(%rbx),%rdi
   2d91d:	mov    (%r11),%rsi
   2d920:	mov    $0x8000,%r9d
   2d926:	mov    %r11,-0x1f0(%rbp)
   2d92d:	mov    0x8(%r11),%rdx
   2d931:	mov    %r13,0x30(%rax)
   2d935:	mov    -0x20(%rbx),%rcx
   2d939:	lea    -0x20(%rbx),%rax
   2d93d:	mov    %r11,%rbx
   2d940:	mov    0x8(%rax),%r8
   2d944:	push   0x8(%rdi)
   2d947:	push   (%rdi)
   2d949:	mov    %r14,%rdi
   2d94c:	call   33710 <JS_SetPropertyValue>
   2d951:	mov    -0x1f0(%rbp),%r11
   2d958:	pop    %r9
   2d95a:	mov    %eax,%r12d
   2d95d:	pop    %r10
   2d95f:	mov    0x8(%r11),%rax
   2d963:	cmp    $0xfffffff6,%eax
   2d966:	jbe    2d97c <JS_CallInternal+0x712c>
   2d968:	mov    (%r11),%rcx
   2d96b:	mov    -0x4(%rcx),%esi
   2d96e:	lea    -0x1(%rsi),%edx
   2d971:	mov    %edx,-0x4(%rcx)
   2d974:	test   %edx,%edx
   2d976:	jle    2ef98 <JS_CallInternal+0x8748>
   2d97c:	mov    %r13,%r10
   2d97f:	test   %r12d,%r12d
   2d982:	jns    29821 <JS_CallInternal+0x2fd1>
   2d988:	jmp    275b0 <JS_CallInternal+0xd60>
   2d98d:	mov    (%rax),%edx
   2d98f:	and    $0x3ffffff,%edx
   2d995:	jne    2cd52 <JS_CallInternal+0x6502>
   2d99b:	mov    %esi,%edx
   2d99d:	mov    $0x7,%ecx
   2d9a2:	mov    %r8,%rsi
   2d9a5:	mov    %r14,%rdi
   2d9a8:	call   4c060 <add_property>
   2d9ad:	test   %rax,%rax
   2d9b0:	je     3081a <JS_CallInternal+0x9fca>
   2d9b6:	mov    -0x210(%rbp),%rbx
   2d9bd:	mov    %r12,(%rax)
   2d9c0:	mov    %rbx,0x8(%rax)
   2d9c4:	mov    -0x1f0(%rbp),%rbx
   2d9cb:	mov    0x8(%rbx),%rax
   2d9cf:	cmp    $0xfffffff6,%eax
   2d9d2:	jbe    2d9e8 <JS_CallInternal+0x7198>
   2d9d4:	mov    (%rbx),%rcx
   2d9d7:	mov    -0x4(%rcx),%ebx
   2d9da:	lea    -0x1(%rbx),%edx
   2d9dd:	mov    %edx,-0x4(%rcx)
   2d9e0:	test   %edx,%edx
   2d9e2:	jle    2f6f7 <JS_CallInternal+0x8ea7>
   2d9e8:	movzbl 0x0(%r13),%eax
   2d9ed:	mov    -0x1f0(%rbp),%rbx
   2d9f4:	add    $0x1,%r13
   2d9f8:	mov    %rax,%r12
   2d9fb:	mov    (%r15,%rax,8),%rax
   2d9ff:	jmp    *%rax
   2da01:	mov    $0x8,%edx
   2da06:	jmp    2bb89 <JS_CallInternal+0x5339>
   2da0b:	cmpl   $0xf2,-0x1f0(%rbp)
   2da15:	jg     2ec2f <JS_CallInternal+0x83df>
   2da1b:	mov    -0x18(%rbx),%rax
   2da1f:	cmp    $0xfffffff6,%eax
   2da22:	jbe    2704a <JS_CallInternal+0x7fa>
   2da28:	mov    -0x20(%rbx),%rsi
   2da2c:	mov    -0x4(%rsi),%edx
   2da2f:	sub    $0x1,%edx
   2da32:	mov    %edx,-0x4(%rsi)
   2da35:	test   %edx,%edx
   2da37:	jg     2704a <JS_CallInternal+0x7fa>
   2da3d:	mov    0x10(%r14),%rdi
   2da41:	mov    %rax,%rdx
   2da44:	mov    %ecx,-0x1f0(%rbp)
   2da4a:	call   1f560 <__JS_FreeValueRT>
   2da4f:	mov    -0x1f0(%rbp),%ecx
   2da55:	jmp    2704a <JS_CallInternal+0x7fa>
   2da5a:	mov    %rsi,%rdi
   2da5d:	mov    $0xffffffffffffffff,%rcx
   2da64:	sub    $0x8,%rsp
   2da68:	mov    -0x10(%rbx),%r8
   2da6c:	mov    -0x8(%rbx),%r9
   2da70:	mov    %rcx,%rdx
   2da73:	mov    -0x160(%rbp),%rax
   2da7a:	mov    %rdi,%rsi
   2da7d:	mov    $0x32,%ecx
   2da82:	mov    %r14,%rdi
   2da85:	mov    %r13,0x30(%rax)
   2da89:	push   $0x0
   2da8b:	call   31d10 <JS_GetPropertyInternal>
   2da90:	pop    %r11
   2da92:	mov    %r13,%r10
   2da95:	mov    %rax,%r12
   2da98:	mov    %rdx,%rax
   2da9b:	pop    %rdx
   2da9c:	cmp    $0x6,%eax
   2da9f:	jne    2c74f <JS_CallInternal+0x5eff>
   2daa5:	jmp    275b0 <JS_CallInternal+0xd60>
   2daaa:	mov    %r8,%r9
   2daad:	mov    $0xffffffffffffffff,%rax
   2dab4:	mov    -0x160(%rbp),%rdx
   2dabb:	sub    $0x8,%rsp
   2dabf:	mov    -0x10(%rbx),%r8
   2dac3:	mov    %r14,%rdi
   2dac6:	mov    %r10,-0x1f0(%rbp)
   2dacd:	mov    %r10,0x30(%rdx)
   2dad1:	mov    %rax,%rdx
   2dad4:	mov    %r9,%rax
   2dad7:	mov    -0x8(%rbx),%r9
   2dadb:	push   $0x0
   2dadd:	mov    %rax,%rsi
   2dae0:	call   31d10 <JS_GetPropertyInternal>
   2dae5:	pop    %rdi
   2dae6:	mov    -0x1f0(%rbp),%r10
   2daed:	cmp    $0x6,%edx
   2daf0:	mov    %rax,%r12
   2daf3:	pop    %r8
   2daf5:	mov    %rdx,%rax
   2daf8:	jne    2bf0b <JS_CallInternal+0x56bb>
   2dafe:	jmp    275b0 <JS_CallInternal+0xd60>
   2db03:	mov    %r8,%r9
   2db06:	mov    $0xffffffffffffffff,%rax
   2db0d:	sub    $0x8,%rsp
   2db11:	mov    -0x10(%rbx),%r8
   2db15:	mov    %rax,%rdx
   2db18:	mov    %r9,%rax
   2db1b:	mov    -0x160(%rbp),%rsi
   2db22:	mov    %r10,-0x1f0(%rbp)
   2db29:	mov    %r14,%rdi
   2db2c:	mov    -0x8(%rbx),%r9
   2db30:	mov    %r10,0x30(%rsi)
   2db34:	mov    %rax,%rsi
   2db37:	push   $0x0
   2db39:	call   31d10 <JS_GetPropertyInternal>
   2db3e:	pop    %rcx
   2db3f:	mov    -0x1f0(%rbp),%r10
   2db46:	cmp    $0x6,%edx
   2db49:	pop    %rsi
   2db4a:	jne    2be69 <JS_CallInternal+0x5619>
   2db50:	jmp    275b0 <JS_CallInternal+0xd60>
   2db55:	mov    %rcx,%rdx
   2db58:	mov    $0xffffffffffffffff,%r8
   2db5f:	sub    $0x8,%rsp
   2db63:	mov    -0x8(%rbx),%r9
   2db67:	mov    %r12d,%ecx
   2db6a:	mov    %r14,%rdi
   2db6d:	mov    -0x160(%rbp),%rax
   2db74:	mov    %r10,-0x1f0(%rbp)
   2db7b:	mov    %r10,0x30(%rax)
   2db7f:	mov    %rdx,%rax
   2db82:	mov    %r8,%rdx
   2db85:	mov    -0x10(%rbx),%r8
   2db89:	push   $0x0
   2db8b:	mov    %rax,%rsi
   2db8e:	call   31d10 <JS_GetPropertyInternal>
   2db93:	pop    %r9
   2db95:	pop    %r10
   2db97:	cmp    $0x6,%edx
   2db9a:	mov    -0x1f0(%rbp),%r10
   2dba1:	mov    %rdx,%r12
   2dba4:	jne    2c01b <JS_CallInternal+0x57cb>
   2dbaa:	jmp    275b0 <JS_CallInternal+0xd60>
   2dbaf:	nop
   2dbb0:	or     $0x8,%ah
   2dbb3:	lea    -0x10(%rbx),%r13
   2dbb7:	movdqu -0x10(%rbx),%xmm5
   2dbbc:	mov    %r14,%rdi
   2dbbf:	mov    %eax,-0x250(%rbp)
   2dbc5:	mov    -0x10(%rbx),%rax
   2dbc9:	mov    -0x1f0(%rbp),%esi
   2dbcf:	movaps %xmm5,-0x260(%rbp)
   2dbd6:	mov    %rax,-0x200(%rbp)
   2dbdd:	mov    0x8(%r13),%rax
   2dbe1:	mov    %rax,-0x238(%rbp)
   2dbe8:	call   46000 <js_get_function_name>
   2dbed:	lea    0xaf550(%rip),%r8        # dd144 <_IO_stdin_used+0x144>
   2dbf4:	lea    0xaf9b3(%rip),%rsi        # dd5ae <_IO_stdin_used+0x5ae>
   2dbfb:	mov    %r14,%rdi
   2dbfe:	mov    %rdx,%rcx
   2dc01:	mov    %rax,%rdx
   2dc04:	call   45e60 <JS_ConcatString3>
   2dc09:	mov    %rax,%r8
   2dc0c:	mov    %rdx,%r9
   2dc0f:	jmp    26f73 <JS_CallInternal+0x723>
   2dc14:	mov    %r8,%rax
   2dc17:	mov    $0xffffffffffffffff,%r12
   2dc1e:	sub    $0x8,%rsp
   2dc22:	mov    -0x10(%rbx),%r8
   2dc26:	mov    -0x8(%rbx),%r9
   2dc2a:	mov    %rax,%rsi
   2dc2d:	mov    -0x160(%rbp),%rdx
   2dc34:	mov    %r10,-0x1f0(%rbp)
   2dc3b:	mov    %r14,%rdi
   2dc3e:	mov    %r10,0x30(%rdx)
   2dc42:	mov    %r12,%rdx
   2dc45:	push   $0x0
   2dc47:	call   31d10 <JS_GetPropertyInternal>
   2dc4c:	pop    %r11
   2dc4e:	mov    -0x1f0(%rbp),%r10
   2dc55:	mov    %rdx,%r12
   2dc58:	pop    %rdx
   2dc59:	cmp    $0x6,%r12d
   2dc5d:	jne    2c0e5 <JS_CallInternal+0x5895>
   2dc63:	jmp    275b0 <JS_CallInternal+0xd60>
   2dc68:	mov    -0x160(%rbp),%rcx
   2dc6f:	mov    %r10,0x30(%rcx)
   2dc73:	cmp    $0xfffffff6,%edx
   2dc76:	jbe    2dc7c <JS_CallInternal+0x742c>
   2dc78:	addl   $0x1,-0x4(%rax)
   2dc7c:	mov    %rdx,-0x108(%rbp)
   2dc83:	mov    %r14,%rdi
   2dc86:	lea    -0x100(%rbp),%rsi
   2dc8d:	mov    $0x8c,%edx
   2dc92:	mov    %r10,-0x1f0(%rbp)
   2dc99:	mov    %rax,-0x110(%rbp)
   2dca0:	call   54ae0 <js_unary_arith_slow>
   2dca5:	mov    -0x1f0(%rbp),%r10
   2dcac:	test   %eax,%eax
   2dcae:	jne    275b0 <JS_CallInternal+0xd60>
   2dcb4:	mov    -0x110(%rbp),%rcx
   2dcbb:	mov    (%r12),%rdx
   2dcbf:	mov    0x8(%r12),%rax
   2dcc4:	mov    %rcx,(%r12)
   2dcc8:	mov    -0x108(%rbp),%rcx
   2dccf:	mov    %rcx,0x8(%r12)
   2dcd4:	cmp    $0xfffffff6,%eax
   2dcd7:	jbe    2a638 <JS_CallInternal+0x3de8>
   2dcdd:	mov    -0x4(%rdx),%ecx
   2dce0:	sub    $0x1,%ecx
   2dce3:	mov    %ecx,-0x4(%rdx)
   2dce6:	test   %ecx,%ecx
   2dce8:	jg     2a638 <JS_CallInternal+0x3de8>
   2dcee:	xchg   %rax,%rdx
   2dcf0:	mov    0x10(%r14),%rdi
   2dcf4:	mov    %rax,%rsi
   2dcf7:	call   1f560 <__JS_FreeValueRT>
   2dcfc:	jmp    2a638 <JS_CallInternal+0x3de8>
   2dd01:	mov    -0x160(%rbp),%rcx
   2dd08:	mov    %r10,0x30(%rcx)
   2dd0c:	cmp    $0xfffffff6,%edx
   2dd0f:	jbe    2dd15 <JS_CallInternal+0x74c5>
   2dd11:	addl   $0x1,-0x4(%rax)
   2dd15:	mov    %rdx,-0x118(%rbp)
   2dd1c:	mov    %r14,%rdi
   2dd1f:	lea    -0x110(%rbp),%rsi
   2dd26:	mov    $0x8d,%edx
   2dd2b:	mov    %r10,-0x1f0(%rbp)
   2dd32:	mov    %rax,-0x120(%rbp)
   2dd39:	call   54ae0 <js_unary_arith_slow>
   2dd3e:	mov    -0x1f0(%rbp),%r10
   2dd45:	test   %eax,%eax
   2dd47:	jne    275b0 <JS_CallInternal+0xd60>
   2dd4d:	mov    -0x120(%rbp),%rcx
   2dd54:	mov    (%r12),%rdx
   2dd58:	mov    0x8(%r12),%rax
   2dd5d:	mov    %rcx,(%r12)
   2dd61:	mov    -0x118(%rbp),%rcx
   2dd68:	mov    %rcx,0x8(%r12)
   2dd6d:	cmp    $0xfffffff6,%eax
   2dd70:	jbe    2a68e <JS_CallInternal+0x3e3e>
   2dd76:	mov    -0x4(%rdx),%ecx
   2dd79:	sub    $0x1,%ecx
   2dd7c:	mov    %ecx,-0x4(%rdx)
   2dd7f:	test   %ecx,%ecx
   2dd81:	jg     2a68e <JS_CallInternal+0x3e3e>
   2dd87:	xchg   %rax,%rdx
   2dd89:	mov    0x10(%r14),%rdi
   2dd8d:	mov    %rax,%rsi
   2dd90:	call   1f560 <__JS_FreeValueRT>
   2dd95:	jmp    2a68e <JS_CallInternal+0x3e3e>
   2dd9a:	test   %eax,%eax
   2dd9c:	je     27bb4 <JS_CallInternal+0x1364>
   2dda2:	mov    -0x10(%rbx),%rsi
   2dda6:	mov    -0x8(%rbx),%rdx
   2ddaa:	mov    $0x1,%ecx
   2ddaf:	mov    %r14,%rdi
   2ddb2:	mov    -0x160(%rbp),%rax
   2ddb9:	mov    %r13,0x30(%rax)
   2ddbd:	call   456f0 <JS_ToStringInternal>
   2ddc2:	mov    %r13,%r10
   2ddc5:	mov    %rax,-0x198(%rbp)
   2ddcc:	mov    %rdx,%r12
   2ddcf:	mov    %rdx,-0x188(%rbp)
   2ddd6:	cmp    $0x6,%edx
   2ddd9:	je     275b0 <JS_CallInternal+0xd60>
   2dddf:	mov    -0x8(%rbx),%rax
   2dde3:	cmp    $0xfffffff6,%eax
   2dde6:	jbe    2ddfd <JS_CallInternal+0x75ad>
   2dde8:	mov    -0x10(%rbx),%rcx
   2ddec:	mov    -0x4(%rcx),%edx
   2ddef:	sub    $0x1,%edx
   2ddf2:	mov    %edx,-0x4(%rcx)
   2ddf5:	test   %edx,%edx
   2ddf7:	jle    30efa <JS_CallInternal+0xa6aa>
   2ddfd:	mov    -0x198(%rbp),%rax
   2de04:	mov    %r12,-0x8(%rbx)
   2de08:	mov    %rax,-0x10(%rbx)
   2de0c:	jmp    27bb4 <JS_CallInternal+0x1364>
   2de11:	cmp    $0x8,%edx
   2de14:	jne    2eb9e <JS_CallInternal+0x834e>
   2de1a:	movq   %rax,%xmm0
   2de1f:	xorpd  0xbcd79(%rip),%xmm0        # eaba0 <typed_array_size_log2+0x28>
   2de27:	movq   $0x8,-0x8(%rbx)
   2de2f:	movsd  %xmm0,-0x10(%rbx)
   2de34:	jmp    2a461 <JS_CallInternal+0x3c11>
   2de39:	test   %ecx,%ecx
   2de3b:	jne    312f2 <JS_CallInternal+0xaaa2>
   2de41:	mov    -0x18(%rbx),%rax
   2de45:	lea    -0x20(%rbx),%r12
   2de49:	cmp    $0xfffffff6,%eax
   2de4c:	jbe    2de63 <JS_CallInternal+0x7613>
   2de4e:	mov    -0x20(%rbx),%rcx
   2de52:	mov    -0x4(%rcx),%edx
   2de55:	sub    $0x1,%edx
   2de58:	mov    %edx,-0x4(%rcx)
   2de5b:	test   %edx,%edx
   2de5d:	jle    30ecf <JS_CallInternal+0xa67f>
   2de63:	mov    -0x30(%rbx),%rsi
   2de67:	mov    -0x28(%rbx),%rdx
   2de6b:	mov    $0x1,%ecx
   2de70:	mov    %r14,%rdi
   2de73:	mov    %r12,%rbx
   2de76:	call   97350 <JS_IteratorClose>
   2de7b:	jmp    2763d <JS_CallInternal+0xded>
   2de80:	cmp    $0x8,%r12d
   2de84:	jne    2e950 <JS_CallInternal+0x8100>
   2de8a:	pxor   %xmm0,%xmm0
   2de8e:	movq   %r8,%xmm7
   2de93:	xor    %eax,%eax
   2de95:	mov    %edx,%ecx
   2de97:	cvtsi2sd %edi,%xmm0
   2de9b:	ucomisd %xmm7,%xmm0
   2de9f:	setnp  %al
   2dea2:	cmove  %eax,%ecx
   2dea5:	jmp    2a3be <JS_CallInternal+0x3b6e>
   2deaa:	mov    -0x20(%rbx),%rsi
   2deae:	mov    -0x18(%rbx),%rdx
   2deb2:	mov    %r10,%rcx
   2deb5:	mov    %r12,%r8
   2deb8:	mov    $0x1,%r9d
   2debe:	mov    %r14,%rdi
   2dec1:	mov    %r10,-0x1f0(%rbp)
   2dec8:	mov    %r12,-0x1e8(%rbp)
   2decf:	call   3fa40 <JS_SetPrototypeInternal>
   2ded4:	mov    -0x1f0(%rbp),%r10
   2dedb:	test   %eax,%eax
   2dedd:	jns    2d2bb <JS_CallInternal+0x6a6b>
   2dee3:	mov    %r13,%r10
   2dee6:	jmp    275b0 <JS_CallInternal+0xd60>
   2deeb:	nopl   0x0(%rax,%rax,1)
   2def0:	mov    0x10(%r14),%rdi
   2def4:	mov    %r9,%rsi
   2def7:	mov    %r10,%rdx
   2defa:	mov    %rax,-0x1f0(%rbp)
   2df01:	call   1f560 <__JS_FreeValueRT>
   2df06:	mov    -0x1f0(%rbp),%rax
   2df0d:	jmp    2b6d4 <JS_CallInternal+0x4e84>
   2df12:	cmp    $0x8,%ecx
   2df15:	jne    2e920 <JS_CallInternal+0x80d0>
   2df1b:	pxor   %xmm0,%xmm0
   2df1f:	movq   %r8,%xmm7
   2df24:	xor    %r12d,%r12d
   2df27:	cvtsi2sd %edi,%xmm0
   2df2b:	ucomisd %xmm7,%xmm0
   2df2f:	setnp  %r12b
   2df33:	cmovne %edx,%r12d
   2df37:	jmp    2a318 <JS_CallInternal+0x3ac8>
   2df3c:	cmp    $0x8,%r8d
   2df40:	jne    2ebeb <JS_CallInternal+0x839b>
   2df46:	pxor   %xmm0,%xmm0
   2df4a:	movq   %r10,%xmm7
   2df4f:	xor    %r12d,%r12d
   2df52:	mov    $0x0,%eax
   2df57:	cvtsi2sd %edi,%xmm0
   2df5b:	ucomisd %xmm7,%xmm0
   2df5f:	setnp  %r12b
   2df63:	cmovne %rax,%r12
   2df67:	jmp    2a2c8 <JS_CallInternal+0x3a78>
   2df6c:	cmp    $0x8,%r8d
   2df70:	jne    2ec0c <JS_CallInternal+0x83bc>
   2df76:	pxor   %xmm0,%xmm0
   2df7a:	movq   %r10,%xmm7
   2df7f:	xor    %eax,%eax
   2df81:	cvtsi2sd %edx,%xmm0
   2df85:	ucomisd %xmm7,%xmm0
   2df89:	mov    $0x1,%edx
   2df8e:	setp   %al
   2df91:	cmovne %rdx,%rax
   2df95:	jmp    2a36f <JS_CallInternal+0x3b1f>
   2df9a:	xor    %ecx,%ecx
   2df9c:	mov    (%rbx),%rsi
   2df9f:	mov    -0x4(%rsi),%edx
   2dfa2:	sub    $0x1,%edx
   2dfa5:	mov    %edx,-0x4(%rsi)
   2dfa8:	test   %edx,%edx
   2dfaa:	jle    2f115 <JS_CallInternal+0x88c5>
   2dfb0:	mov    0x8(%r12),%rax
   2dfb5:	cmp    $0xfffffff6,%eax
   2dfb8:	jbe    2dfcf <JS_CallInternal+0x777f>
   2dfba:	mov    (%r12),%rdx
   2dfbe:	mov    -0x4(%rdx),%esi
   2dfc1:	sub    $0x1,%esi
   2dfc4:	mov    %esi,-0x4(%rdx)
   2dfc7:	test   %esi,%esi
   2dfc9:	jle    2f16e <JS_CallInternal+0x891e>
   2dfcf:	cmp    $0xffffffff,%ecx
   2dfd2:	jne    2cba5 <JS_CallInternal+0x6355>
   2dfd8:	mov    %r13,%r10
   2dfdb:	jmp    275b0 <JS_CallInternal+0xd60>
   2dfe0:	mov    -0x160(%rbp),%rax
   2dfe7:	mov    %r12d,%edx
   2dfea:	mov    %rbx,%rsi
   2dfed:	mov    %r14,%rdi
   2dff0:	mov    %r13,0x30(%rax)
   2dff4:	call   54ae0 <js_unary_arith_slow>
   2dff9:	test   %eax,%eax
   2dffb:	je     2a796 <JS_CallInternal+0x3f46>
   2e001:	mov    %r13,%r10
   2e004:	jmp    275b0 <JS_CallInternal+0xd60>
   2e009:	nopl   0x0(%rax)
   2e010:	mov    0x10(%r14),%rdi
   2e014:	mov    %rcx,%rsi
   2e017:	call   1f560 <__JS_FreeValueRT>
   2e01c:	jmp    27a3d <JS_CallInternal+0x11ed>
   2e021:	mov    %r13,%r10
   2e024:	jmp    275b0 <JS_CallInternal+0xd60>
   2e029:	mov    -0x160(%rbp),%rax
   2e030:	mov    %r12d,%edx
   2e033:	mov    %rbx,%rsi
   2e036:	mov    %r14,%rdi
   2e039:	mov    %r13,0x30(%rax)
   2e03d:	call   54ae0 <js_unary_arith_slow>
   2e042:	test   %eax,%eax
   2e044:	je     2a713 <JS_CallInternal+0x3ec3>
   2e04a:	mov    %r13,%r10
   2e04d:	jmp    275b0 <JS_CallInternal+0xd60>
   2e052:	nopw   0x0(%rax,%rax,1)
   2e058:	mov    -0x160(%rbp),%rax
   2e05f:	mov    %r12d,%edx
   2e062:	mov    %rbx,%rsi
   2e065:	mov    %r14,%rdi
   2e068:	mov    %r13,0x30(%rax)
   2e06c:	call   54ff0 <js_post_inc_slow>
   2e071:	test   %eax,%eax
   2e073:	je     2a6ce <JS_CallInternal+0x3e7e>
   2e079:	mov    %r13,%r10
   2e07c:	jmp    275b0 <JS_CallInternal+0xd60>
   2e081:	nopl   0x0(%rax)
   2e088:	mov    -0x160(%rbp),%rax
   2e08f:	mov    %r12d,%edx
   2e092:	mov    %rbx,%rsi
   2e095:	mov    %r14,%rdi
   2e098:	mov    %r13,0x30(%rax)
   2e09c:	call   54ff0 <js_post_inc_slow>
   2e0a1:	test   %eax,%eax
   2e0a3:	je     2a753 <JS_CallInternal+0x3f03>
   2e0a9:	mov    %r13,%r10
   2e0ac:	jmp    275b0 <JS_CallInternal+0xd60>
   2e0b1:	nopl   0x0(%rax)
   2e0b8:	mov    %r9d,%edx
   2e0bb:	mov    %rbx,%rsi
   2e0be:	mov    %r14,%rdi
   2e0c1:	mov    %r9d,-0x198(%rbp)
   2e0c8:	mov    %r8,-0x1f0(%rbp)
   2e0cf:	mov    %r10,-0x210(%rbp)
   2e0d6:	call   3f110 <expand_fast_array>
   2e0db:	mov    -0x198(%rbp),%r9d
   2e0e2:	mov    -0x1f0(%rbp),%r8
   2e0e9:	cmp    $0xffffffff,%eax
   2e0ec:	mov    -0x210(%rbp),%r10
   2e0f3:	je     30d7d <JS_CallInternal+0xa52d>
   2e0f9:	mov    %r9d,0x38(%rbx)
   2e0fd:	xor    %eax,%eax
   2e0ff:	nop
   2e100:	movdqu (%r12,%rax,1),%xmm0
   2e106:	mov    0x30(%rbx),%rdx
   2e10a:	movups %xmm0,(%rdx,%rax,1)
   2e10e:	add    $0x10,%rax
   2e112:	cmp    %r8,%rax
   2e115:	jne    2e100 <JS_CallInternal+0x78b0>
   2e117:	mov    0x20(%rbx),%rdx
   2e11b:	mov    -0x220(%rbp),%rsi
   2e122:	mov    0x8(%rdx),%rax
   2e126:	mov    (%rdx),%rcx
   2e129:	movq   $0x0,0x8(%rdx)
   2e131:	mov    %rsi,(%rdx)
   2e134:	cmp    $0xfffffff6,%eax
   2e137:	jbe    2b569 <JS_CallInternal+0x4d19>
   2e13d:	mov    -0x4(%rcx),%edx
   2e140:	sub    $0x1,%edx
   2e143:	mov    %edx,-0x4(%rcx)
   2e146:	test   %edx,%edx
   2e148:	jg     2b569 <JS_CallInternal+0x4d19>
   2e14e:	mov    0x10(%r14),%rdi
   2e152:	mov    %rax,%rdx
   2e155:	mov    %rcx,%rsi
   2e158:	call   1f560 <__JS_FreeValueRT>
   2e15d:	jmp    2b569 <JS_CallInternal+0x4d19>
   2e162:	and    $0x2,%r12d
   2e166:	je     2ed04 <JS_CallInternal+0x84b4>
   2e16c:	sub    $0x8,%rsp
   2e170:	mov    -0x40(%rbx),%rcx
   2e174:	mov    -0x38(%rbx),%r8
   2e178:	xor    %r9d,%r9d
   2e17b:	push   $0x0
   2e17d:	mov    %r14,%rdi
   2e180:	call   31c80 <JS_CallFree>
   2e185:	pop    %rcx
   2e186:	mov    -0x1f0(%rbp),%r10
   2e18d:	mov    %rdx,%r12
   2e190:	pop    %rsi
   2e191:	cmp    $0x6,%edx
   2e194:	je     275b0 <JS_CallInternal+0xd60>
   2e19a:	mov    -0x8(%rbx),%rsi
   2e19e:	cmp    $0xfffffff6,%esi
   2e1a1:	jbe    2e1b8 <JS_CallInternal+0x7968>
   2e1a3:	mov    -0x10(%rbx),%rcx
   2e1a7:	mov    -0x4(%rcx),%edx
   2e1aa:	sub    $0x1,%edx
   2e1ad:	mov    %edx,-0x4(%rcx)
   2e1b0:	test   %edx,%edx
   2e1b2:	jle    30aba <JS_CallInternal+0xa26a>
   2e1b8:	mov    %rax,-0x10(%rbx)
   2e1bc:	xor    %eax,%eax
   2e1be:	mov    %r12,-0x8(%rbx)
   2e1c2:	jmp    2c1d1 <JS_CallInternal+0x5981>
   2e1c7:	pxor   %xmm0,%xmm0
   2e1cb:	cvtsi2sd %rax,%xmm0
   2e1d0:	mov    $0x8,%eax
   2e1d5:	jmp    2c391 <JS_CallInternal+0x5b41>
   2e1da:	mov    %r10,-0x230(%rbp)
   2e1e1:	mov    %r11d,%r9d
   2e1e4:	xor    %ecx,%ecx
   2e1e6:	mov    %r14,%rdi
   2e1e9:	mov    -0x198(%rbp),%rsi
   2e1f0:	mov    -0x210(%rbp),%rdx
   2e1f7:	movq   $0x0,-0x2a0(%rbp)
   2e202:	mov    $0x3,%r8d
   2e208:	movq   $0x3,-0x298(%rbp)
   2e213:	push   $0x2
   2e215:	push   %r12
   2e217:	push   -0x298(%rbp)
   2e21d:	push   -0x2a0(%rbp)
   2e223:	mov    %r11d,-0x220(%rbp)
   2e22a:	call   26850 <JS_CallInternal>
   2e22f:	mov    -0x230(%rbp),%r10
   2e236:	mov    -0x220(%rbp),%r11d
   2e23d:	add    $0x20,%rsp
   2e241:	mov    %rax,-0x198(%rbp)
   2e248:	mov    %rdx,-0x188(%rbp)
   2e24f:	jmp    28f52 <JS_CallInternal+0x2702>
   2e254:	cmp    $0x46,%r12d
   2e258:	jne    2d90e <JS_CallInternal+0x70be>
   2e25e:	mov    -0x30(%rbx),%rax
   2e262:	cmpw   $0x2,0x12(%rax)
   2e267:	je     2d90e <JS_CallInternal+0x70be>
   2e26d:	lea    -0x30(%rbx),%r11
   2e271:	mov    -0x20(%rbx),%rcx
   2e275:	mov    -0x18(%rbx),%r8
   2e279:	mov    %r13,%rsi
   2e27c:	mov    %r11,-0x1f0(%rbp)
   2e283:	mov    -0x30(%rbx),%rdx
   2e287:	push   -0x8(%rbx)
   2e28a:	mov    -0x150(%rbp),%rdi
   2e291:	push   -0x10(%rbx)
   2e294:	call   19d80 <typed_put_extra.isra.0>
   2e299:	pop    %r11
   2e29b:	mov    -0x1f0(%rbp),%r11
   2e2a2:	test   %eax,%eax
   2e2a4:	pop    %r12
   2e2a6:	je     2d912 <JS_CallInternal+0x70c2>
   2e2ac:	mov    -0x30(%rbx),%rsi
   2e2b0:	mov    0x8(%r11),%rdx
   2e2b4:	mov    %r14,%rdi
   2e2b7:	add    $0x1,%r13
   2e2bb:	call   1f6e0 <JS_FreeValue>
   2e2c0:	movzbl -0x1(%r13),%eax
   2e2c5:	mov    -0x1f0(%rbp),%rbx
   2e2cc:	mov    %rax,%r12
   2e2cf:	mov    (%r15,%rax,8),%rax
   2e2d3:	jmp    *%rax
   2e2d5:	mov    -0x160(%rbp),%rax
   2e2dc:	sub    $0x8,%rsp
   2e2e0:	xor    %ecx,%ecx
   2e2e2:	xor    %r9d,%r9d
   2e2e5:	mov    %r10,-0x1f0(%rbp)
   2e2ec:	xor    %r8d,%r8d
   2e2ef:	mov    %r14,%rdi
   2e2f2:	mov    %r10,0x30(%rax)
   2e2f6:	mov    -0x158(%rbp),%rax
   2e2fd:	mov    0x4d8(%rax),%rsi
   2e304:	mov    0x4e0(%rax),%rdx
   2e30b:	push   $0x0
   2e30d:	call   35020 <build_backtrace>
   2e312:	pop    %rcx
   2e313:	mov    -0x1f0(%rbp),%r10
   2e31a:	pop    %rsi
   2e31b:	jmp    275d2 <JS_CallInternal+0xd82>
   2e320:	mov    (%rax),%edx
   2e322:	and    $0x3ffffff,%edx
   2e328:	jne    2d188 <JS_CallInternal+0x6938>
   2e32e:	sub    $0x8,%rsp
   2e332:	mov    -0x10(%rbx),%r8
   2e336:	mov    -0x8(%rbx),%r9
   2e33a:	mov    %r11,%rdx
   2e33d:	mov    -0x160(%rbp),%rax
   2e344:	mov    %r10,-0x210(%rbp)
   2e34b:	mov    %r12,%rsi
   2e34e:	mov    %r14,%rdi
   2e351:	mov    %r11,-0x1f0(%rbp)
   2e358:	mov    %r10,0x30(%rax)
   2e35c:	push   $0x8000
   2e361:	push   %r11
   2e363:	push   %r12
   2e365:	call   32a60 <JS_SetPropertyInternal>
   2e36a:	mov    -0x1f0(%rbp),%r11
   2e371:	add    $0x20,%rsp
   2e375:	mov    -0x210(%rbp),%r10
   2e37c:	cmp    $0xfffffff6,%r11d
   2e380:	jbe    2e397 <JS_CallInternal+0x7b47>
   2e382:	mov    -0x4(%r12),%ecx
   2e387:	lea    -0x1(%rcx),%edx
   2e38a:	mov    %edx,-0x4(%r12)
   2e38f:	test   %edx,%edx
   2e391:	jle    30cc7 <JS_CallInternal+0xa477>
   2e397:	sub    $0x20,%rbx
   2e39b:	test   %eax,%eax
   2e39d:	jns    2d1ff <JS_CallInternal+0x69af>
   2e3a3:	jmp    275b0 <JS_CallInternal+0xd60>
   2e3a8:	xchg   %rax,%rdx
   2e3aa:	mov    %r14,%rdi
   2e3ad:	mov    %rax,%rsi
   2e3b0:	call   22060 <JS_ToBoolFree>
   2e3b5:	jmp    2c139 <JS_CallInternal+0x58e9>
   2e3ba:	mov    -0x160(%rbp),%rdi
   2e3c1:	mov    %rdx,%r11
   2e3c4:	mov    %rsi,%r12
   2e3c7:	mov    %rcx,%rdx
   2e3ca:	mov    %rdx,%r8
   2e3cd:	mov    %rax,%rcx
   2e3d0:	mov    %r11,%rsi
   2e3d3:	mov    %r12,%rdx
   2e3d6:	mov    %r13,0x30(%rdi)
   2e3da:	mov    %r14,%rdi
   2e3dd:	call   32350 <JS_GetPropertyValue>
   2e3e2:	mov    %rax,%rcx
   2e3e5:	mov    %rdx,%rax
   2e3e8:	cmp    $0x6,%edx
   2e3eb:	je     31510 <JS_CallInternal+0xacc0>
   2e3f1:	mov    %rcx,%rdx
   2e3f4:	jmp    2c473 <JS_CallInternal+0x5c23>
   2e3f9:	mov    -0x1f0(%rbp),%rax
   2e400:	mov    %r9,%rdx
   2e403:	mov    %r10,%rcx
   2e406:	mov    %r12,%r8
   2e409:	mov    %r14,%rdi
   2e40c:	mov    %r9,-0x220(%rbp)
   2e413:	mov    %rax,%rsi
   2e416:	mov    %r10,-0x210(%rbp)
   2e41d:	mov    %r12,-0x208(%rbp)
   2e424:	call   36120 <JS_CheckBrand>
   2e429:	cmp    $0xffffffff,%eax
   2e42c:	je     3192e <JS_CallInternal+0xb0de>
   2e432:	mov    -0x210(%rbp),%r10
   2e439:	mov    -0x208(%rbp),%r11
   2e440:	movslq %eax,%rcx
   2e443:	mov    -0x220(%rbp),%r9
   2e44a:	jmp    2a0d6 <JS_CallInternal+0x3886>
   2e44f:	movq   $0x0,(%rbx)
   2e456:	movq   $0x1,0x8(%rbx)
   2e45e:	jmp    2943c <JS_CallInternal+0x2bec>
   2e463:	mov    -0x160(%rbp),%rax
   2e46a:	mov    %rbx,%rsi
   2e46d:	mov    %r14,%rdi
   2e470:	mov    %r13,0x30(%rax)
   2e474:	call   55070 <js_not_slow>
   2e479:	test   %eax,%eax
   2e47b:	je     2a5e2 <JS_CallInternal+0x3d92>
   2e481:	mov    %r13,%r10
   2e484:	jmp    275b0 <JS_CallInternal+0xd60>
   2e489:	nopl   0x0(%rax)
   2e490:	mov    %rax,%rsi
   2e493:	mov    %r14,%rdi
   2e496:	mov    %r10,-0x1f0(%rbp)
   2e49d:	call   22060 <JS_ToBoolFree>
   2e4a2:	mov    -0x1f0(%rbp),%r10
   2e4a9:	jmp    2baa9 <JS_CallInternal+0x5259>
   2e4ae:	mov    %rax,%rsi
   2e4b1:	mov    %r14,%rdi
   2e4b4:	mov    %r10,-0x1f0(%rbp)
   2e4bb:	call   22060 <JS_ToBoolFree>
   2e4c0:	mov    -0x1f0(%rbp),%r10
   2e4c7:	jmp    2ba53 <JS_CallInternal+0x5203>
   2e4cc:	mov    %rax,%rsi
   2e4cf:	mov    %r14,%rdi
   2e4d2:	mov    %r10,-0x1f0(%rbp)
   2e4d9:	call   22060 <JS_ToBoolFree>
   2e4de:	mov    -0x1f0(%rbp),%r10
   2e4e5:	jmp    2b9fd <JS_CallInternal+0x51ad>
   2e4ea:	xor    %ecx,%ecx
   2e4ec:	mov    $0x3,%r8d
   2e4f2:	jmp    2907c <JS_CallInternal+0x282c>
   2e4f7:	mov    %r10,-0x200(%rbp)
   2e4fe:	mov    -0x1f0(%rbp),%r9d
   2e505:	xor    %ecx,%ecx
   2e507:	mov    %r14,%rdi
   2e50a:	mov    -0x220(%rbp),%rsi
   2e511:	mov    -0x230(%rbp),%rdx
   2e518:	movq   $0x0,-0x2b0(%rbp)
   2e523:	mov    $0x3,%r8d
   2e529:	movq   $0x3,-0x2a8(%rbp)
   2e534:	push   $0x0
   2e536:	push   %r12
   2e538:	push   -0x2a8(%rbp)
   2e53e:	push   -0x2b0(%rbp)
   2e544:	call   26850 <JS_CallInternal>
   2e549:	mov    -0x200(%rbp),%r10
   2e550:	add    $0x20,%rsp
   2e554:	mov    %rax,-0x130(%rbp)
   2e55b:	mov    %rdx,-0x128(%rbp)
   2e562:	mov    %rax,-0x198(%rbp)
   2e569:	mov    %rdx,-0x188(%rbp)
   2e570:	jmp    290c3 <JS_CallInternal+0x2873>
   2e575:	mov    0x1(%r13),%ecx
   2e579:	lea    0x1(%r13,%rcx,1),%rcx
   2e57e:	cmpw   $0x1,0x12(%rdx)
   2e583:	jne    2893c <JS_CallInternal+0x20ec>
   2e589:	testb  $0x8,0x10(%rdx)
   2e58d:	jne    2893c <JS_CallInternal+0x20ec>
   2e593:	mov    (%rcx),%rsi
   2e596:	cmp    %rsi,0x18(%rdx)
   2e59a:	jne    2893c <JS_CallInternal+0x20ec>
   2e5a0:	mov    0x8(%rcx),%eax
   2e5a3:	lea    0x10(%rbx),%rcx
   2e5a7:	shl    $0x4,%rax
   2e5ab:	add    0x20(%rdx),%rax
   2e5af:	mov    (%rax),%rdx
   2e5b2:	mov    0x8(%rax),%rax
   2e5b6:	cmp    $0xfffffff6,%eax
   2e5b9:	jbe    2e5bf <JS_CallInternal+0x7d6f>
   2e5bb:	addl   $0x1,-0x4(%rdx)
   2e5bf:	mov    %rax,0x8(%rbx)
   2e5c3:	lea    0x5(%r13),%rax
   2e5c7:	mov    %rdx,(%rbx)
   2e5ca:	lea    0x1(%rax),%r13
   2e5ce:	movzbl (%rax),%eax
   2e5d1:	mov    %rcx,%rbx
   2e5d4:	mov    %rax,%r12
   2e5d7:	jmp    *(%r15,%rax,8)
   2e5db:	nopl   0x0(%rax,%rax,1)
   2e5e0:	mov    0x1(%r13),%ecx
   2e5e4:	lea    0x1(%r13,%rcx,1),%rcx
   2e5e9:	cmpw   $0x1,0x12(%rdx)
   2e5ee:	jne    2859e <JS_CallInternal+0x1d4e>
   2e5f4:	testb  $0x8,0x10(%rdx)
   2e5f8:	jne    2859e <JS_CallInternal+0x1d4e>
   2e5fe:	mov    (%rcx),%rsi
   2e601:	cmp    %rsi,0x18(%rdx)
   2e605:	jne    2859e <JS_CallInternal+0x1d4e>
   2e60b:	mov    0x8(%rcx),%eax
   2e60e:	lea    0x10(%rbx),%rcx
   2e612:	shl    $0x4,%rax
   2e616:	add    0x20(%rdx),%rax
   2e61a:	mov    (%rax),%rdx
   2e61d:	mov    0x8(%rax),%rax
   2e621:	cmp    $0xfffffff6,%eax
   2e624:	jbe    2e62a <JS_CallInternal+0x7dda>
   2e626:	addl   $0x1,-0x4(%rdx)
   2e62a:	mov    %rax,0x8(%rbx)
   2e62e:	lea    0x5(%r13),%rax
   2e632:	mov    %rdx,(%rbx)
   2e635:	lea    0x1(%rax),%r13
   2e639:	movzbl (%rax),%eax
   2e63c:	mov    %rcx,%rbx
   2e63f:	mov    %rax,%r12
   2e642:	jmp    *(%r15,%rax,8)
   2e646:	cs nopw 0x0(%rax,%rax,1)
   2e650:	xor    %ecx,%ecx
   2e652:	mov    $0x3,%r8d
   2e658:	jmp    28efe <JS_CallInternal+0x26ae>
   2e65d:	cmp    $0x43,%r12d
   2e661:	jne    2b73b <JS_CallInternal+0x4eeb>
   2e667:	jmp    2b6f8 <JS_CallInternal+0x4ea8>
   2e66c:	nopl   0x0(%rax)
   2e670:	mov    %rax,%rsi
   2e673:	mov    %r14,%rdi
   2e676:	mov    %r10,-0x1f0(%rbp)
   2e67d:	call   22060 <JS_ToBoolFree>
   2e682:	mov    -0x1f0(%rbp),%r10
   2e689:	jmp    2c8e9 <JS_CallInternal+0x6099>
   2e68e:	testb  $0x8,0x10(%rax)
   2e692:	jne    2c06b <JS_CallInternal+0x581b>
   2e698:	cmp    (%r11),%rdi
   2e69b:	jne    2c06b <JS_CallInternal+0x581b>
   2e6a1:	mov    0x8(%r11),%edx
   2e6a5:	shl    $0x4,%rdx
   2e6a9:	add    0x20(%rax),%rdx
   2e6ad:	mov    0x8(%rdx),%r12
   2e6b1:	mov    (%rdx),%rax
   2e6b4:	cmp    $0xfffffff6,%r12d
   2e6b8:	jbe    2c0e5 <JS_CallInternal+0x5895>
   2e6be:	addl   $0x1,-0x4(%rax)
   2e6c2:	jmp    2c0e5 <JS_CallInternal+0x5895>
   2e6c7:	cmp    $0xfffffffa,%eax
   2e6ca:	jge    2e6d1 <JS_CallInternal+0x7e81>
   2e6cc:	cmp    $0xfffffff8,%eax
   2e6cf:	jge    2e73e <JS_CallInternal+0x7eee>
   2e6d1:	mov    -0x10(%rbx),%rsi
   2e6d5:	mov    -0x8(%rbx),%rdx
   2e6d9:	mov    $0x1,%ecx
   2e6de:	mov    %r14,%rdi
   2e6e1:	mov    -0x160(%rbp),%rax
   2e6e8:	mov    %r13,0x30(%rax)
   2e6ec:	call   456f0 <JS_ToStringInternal>
   2e6f1:	mov    %r13,%r10
   2e6f4:	mov    %rax,-0x198(%rbp)
   2e6fb:	mov    %rdx,%r12
   2e6fe:	mov    %rdx,-0x188(%rbp)
   2e705:	cmp    $0x6,%edx
   2e708:	je     275b0 <JS_CallInternal+0xd60>
   2e70e:	mov    -0x8(%rbx),%rax
   2e712:	cmp    $0xfffffff6,%eax
   2e715:	jbe    2e72c <JS_CallInternal+0x7edc>
   2e717:	mov    -0x10(%rbx),%rcx
   2e71b:	mov    -0x4(%rcx),%esi
   2e71e:	lea    -0x1(%rsi),%edx
   2e721:	mov    %edx,-0x4(%rcx)
   2e724:	test   %edx,%edx
   2e726:	jle    31776 <JS_CallInternal+0xaf26>
   2e72c:	mov    -0x198(%rbp),%rax
   2e733:	mov    %r12,-0x8(%rbx)
   2e737:	mov    %rax,-0x10(%rbx)
   2e73b:	mov    %r12,%rax
   2e73e:	mov    -0x160(%rbp),%rcx
   2e745:	mov    -0x10(%rbx),%rdx
   2e749:	mov    %r13,0x30(%rcx)
   2e74d:	cmp    $0xfffffff6,%eax
   2e750:	jbe    2e756 <JS_CallInternal+0x7f06>
   2e752:	addl   $0x1,-0x4(%rdx)
   2e756:	xchg   %rax,%rdx
   2e758:	mov    -0x20(%rbx),%rsi
   2e75c:	mov    %r14,%rdi
   2e75f:	mov    %rdx,%r8
   2e762:	mov    -0x18(%rbx),%rdx
   2e766:	mov    %rax,%rcx
   2e769:	call   32350 <JS_GetPropertyValue>
   2e76e:	mov    %r13,%r10
   2e771:	mov    %rax,%rcx
   2e774:	mov    %rdx,%rax
   2e777:	cmp    $0x6,%edx
   2e77a:	je     275b0 <JS_CallInternal+0xd60>
   2e780:	mov    %rcx,%rdx
   2e783:	jmp    2c403 <JS_CallInternal+0x5bb3>
   2e788:	mov    0x10(%r14),%rdi
   2e78c:	mov    %r9d,%eax
   2e78f:	mov    0x448(%rdi),%rdx
   2e796:	mov    (%rdx,%rax,8),%rsi
   2e79a:	mov    -0x4(%rsi),%eax
   2e79d:	sub    $0x1,%eax
   2e7a0:	mov    %eax,-0x4(%rsi)
   2e7a3:	test   %eax,%eax
   2e7a5:	jg     27d4d <JS_CallInternal+0x14fd>
   2e7ab:	mov    %ecx,-0x220(%rbp)
   2e7b1:	call   17160 <JS_FreeAtomStruct>
   2e7b6:	mov    -0x220(%rbp),%ecx
   2e7bc:	jmp    27d4d <JS_CallInternal+0x14fd>
   2e7c1:	mov    0x10(%r14),%rdi
   2e7c5:	mov    0x448(%rdi),%rax
   2e7cc:	mov    (%rax,%r12,8),%rsi
   2e7d0:	mov    -0x4(%rsi),%eax
   2e7d3:	sub    $0x1,%eax
   2e7d6:	mov    %eax,-0x4(%rsi)
   2e7d9:	test   %eax,%eax
   2e7db:	jg     29941 <JS_CallInternal+0x30f1>
   2e7e1:	call   17160 <JS_FreeAtomStruct>
   2e7e6:	mov    -0x200(%rbp),%r11
   2e7ed:	jmp    29941 <JS_CallInternal+0x30f1>
   2e7f2:	testb  $0x8,0x10(%rdx)
   2e7f6:	jne    2bf7a <JS_CallInternal+0x572a>
   2e7fc:	mov    %rax,%rcx
   2e7ff:	mov    (%rax),%rax
   2e802:	test   $0x1,%al
   2e804:	je     3072a <JS_CallInternal+0x9eda>
   2e80a:	and    $0xfffffffffffffffc,%rax
   2e80e:	mov    0xc(%rcx),%r12d
   2e812:	cmp    %r11,(%rax)
   2e815:	jne    2bf85 <JS_CallInternal+0x5735>
   2e81b:	mov    0x10(%r14),%rcx
   2e81f:	mov    %r12d,%esi
   2e822:	and    $0x3f,%esi
   2e825:	mov    0x8a4(%rcx,%rsi,4),%ecx
   2e82c:	cmp    %ecx,0x10(%rax)
   2e82f:	jne    2bf85 <JS_CallInternal+0x5735>
   2e835:	mov    0x8(%rax),%rdx
   2e839:	mov    -0x1f0(%rbp),%rax
   2e840:	mov    0x8(%rax),%eax
   2e843:	shl    $0x4,%rax
   2e847:	add    0x20(%rdx),%rax
   2e84b:	mov    0x8(%rax),%r12
   2e84f:	mov    (%rax),%rdx
   2e852:	cmp    $0xfffffff6,%r12d
   2e856:	jbe    2e85c <JS_CallInternal+0x800c>
   2e858:	addl   $0x1,-0x4(%rdx)
   2e85c:	mov    %rdx,%rax
   2e85f:	jmp    2c01b <JS_CallInternal+0x57cb>
   2e864:	nopl   0x0(%rax)
   2e868:	mov    0x10(%r14),%rdi
   2e86c:	mov    %rcx,%rsi
   2e86f:	call   1f560 <__JS_FreeValueRT>
   2e874:	jmp    29800 <JS_CallInternal+0x2fb0>
   2e879:	mov    0x10(%r14),%rdi
   2e87d:	mov    %rax,%rdx
   2e880:	mov    %rcx,%rsi
   2e883:	call   1f560 <__JS_FreeValueRT>
   2e888:	jmp    29821 <JS_CallInternal+0x2fd1>
   2e88d:	cmp    %eax,%ecx
   2e88f:	jne    2d90e <JS_CallInternal+0x70be>
   2e895:	movzbl 0x10(%rdx),%ecx
   2e899:	test   $0x10,%cl
   2e89c:	je     2d90e <JS_CallInternal+0x70be>
   2e8a2:	and    $0x2,%ecx
   2e8a5:	je     2d90e <JS_CallInternal+0x70be>
   2e8ab:	mov    0x18(%rdx),%rdi
   2e8af:	mov    0x30(%rdi),%rcx
   2e8b3:	test   %rcx,%rcx
   2e8b6:	je     2e8c2 <JS_CallInternal+0x8072>
   2e8b8:	testb  $0x1,0x10(%rcx)
   2e8bc:	je     2d90e <JS_CallInternal+0x70be>
   2e8c2:	mov    0x20(%rdx),%rsi
   2e8c6:	lea    -0x30(%rbx),%r11
   2e8ca:	mov    0x8(%rsi),%r8d
   2e8ce:	test   %r8d,%r8d
   2e8d1:	jne    2d912 <JS_CallInternal+0x70c2>
   2e8d7:	lea    0x1(%rax),%ecx
   2e8da:	cmp    %ecx,0x28(%rdx)
   2e8dd:	jb     2d912 <JS_CallInternal+0x70c2>
   2e8e3:	cmp    %ecx,(%rsi)
   2e8e5:	jae    2e902 <JS_CallInternal+0x80b2>
   2e8e7:	mov    0x18(%rdi),%r8d
   2e8eb:	testb  $0x8,0x3f(%rdi,%r8,4)
   2e8f1:	je     2d912 <JS_CallInternal+0x70c2>
   2e8f7:	mov    %ecx,%edi
   2e8f9:	mov    %rdi,(%rsi)
   2e8fc:	xor    %edi,%edi
   2e8fe:	mov    %rdi,0x8(%rsi)
   2e902:	mov    %ecx,0x38(%rdx)
   2e905:	mov    %eax,%eax
   2e907:	movdqu -0x10(%rbx),%xmm0
   2e90c:	shl    $0x4,%rax
   2e910:	add    0x30(%rdx),%rax
   2e914:	movups %xmm0,(%rax)
   2e917:	jmp    29800 <JS_CallInternal+0x2fb0>
   2e91c:	nopl   0x0(%rax)
   2e920:	mov    -0x160(%rbp),%rax
   2e927:	mov    $0x1,%edx
   2e92c:	mov    %rbx,%rsi
   2e92f:	mov    %r14,%rdi
   2e932:	mov    %r13,0x30(%rax)
   2e936:	call   5f650 <js_eq_slow>
   2e93b:	test   %eax,%eax
   2e93d:	je     2a32b <JS_CallInternal+0x3adb>
   2e943:	mov    %r13,%r10
   2e946:	jmp    275b0 <JS_CallInternal+0xd60>
   2e94b:	nopl   0x0(%rax,%rax,1)
   2e950:	mov    -0x160(%rbp),%rax
   2e957:	xor    %edx,%edx
   2e959:	mov    %rbx,%rsi
   2e95c:	mov    %r14,%rdi
   2e95f:	mov    %r13,0x30(%rax)
   2e963:	call   5f650 <js_eq_slow>
   2e968:	test   %eax,%eax
   2e96a:	je     2a3cd <JS_CallInternal+0x3b7d>
   2e970:	mov    %r13,%r10
   2e973:	jmp    275b0 <JS_CallInternal+0xd60>
   2e978:	nopl   0x0(%rax,%rax,1)
   2e980:	mov    (%rax),%edx
   2e982:	and    $0x3ffffff,%edx
   2e988:	jne    27c98 <JS_CallInternal+0x1448>
   2e98e:	mov    0x180(%r14),%rsi
   2e995:	mov    0x188(%r14),%rdx
   2e99c:	mov    %r12d,%ecx
   2e99f:	mov    %r14,%rdi
   2e9a2:	mov    %r10,-0x1f0(%rbp)
   2e9a9:	call   72b40 <JS_HasProperty>
   2e9ae:	mov    -0x1f0(%rbp),%r10
   2e9b5:	test   %eax,%eax
   2e9b7:	js     275b0 <JS_CallInternal+0xd60>
   2e9bd:	mov    $0x1,%eax
   2e9c2:	je     27cac <JS_CallInternal+0x145c>
   2e9c8:	mov    0x180(%r14),%rsi
   2e9cf:	xor    %r8d,%r8d
   2e9d2:	mov    %r12d,%ecx
   2e9d5:	mov    %r14,%rdi
   2e9d8:	mov    0x188(%r14),%rdx
   2e9df:	call   507a0 <JS_DeleteProperty>
   2e9e4:	mov    -0x1f0(%rbp),%r10
   2e9eb:	test   %eax,%eax
   2e9ed:	js     275b0 <JS_CallInternal+0xd60>
   2e9f3:	setne  %al
   2e9f6:	movzbl %al,%eax
   2e9f9:	jmp    27cac <JS_CallInternal+0x145c>
   2e9fe:	mov    0x10(%r14),%rdi
   2ea02:	mov    0x448(%rdi),%rax
   2ea09:	mov    (%rax,%rcx,8),%rsi
   2ea0d:	mov    -0x4(%rsi),%eax
   2ea10:	sub    $0x1,%eax
   2ea13:	mov    %eax,-0x4(%rsi)
   2ea16:	test   %eax,%eax
   2ea18:	jg     2a1c0 <JS_CallInternal+0x3970>
   2ea1e:	mov    %r8d,-0x230(%rbp)
   2ea25:	call   17160 <JS_FreeAtomStruct>
   2ea2a:	mov    -0x230(%rbp),%r8d
   2ea31:	jmp    2a1c0 <JS_CallInternal+0x3970>
   2ea36:	lea    0xaeb0c(%rip),%rsi        # dd549 <_IO_stdin_used+0x549>
   2ea3d:	mov    %r14,%rdi
   2ea40:	xor    %eax,%eax
   2ea42:	call   35d70 <JS_ThrowTypeError>
   2ea47:	mov    -0x220(%rbp),%r8
   2ea4e:	cmp    $0xfffffff6,%ebx
   2ea51:	jbe    2ea71 <JS_CallInternal+0x8221>
   2ea53:	mov    -0x1f0(%rbp),%rcx
   2ea5a:	mov    -0x4(%rcx),%eax
   2ea5d:	mov    %eax,-0x220(%rbp)
   2ea63:	sub    $0x1,%eax
   2ea66:	mov    %eax,-0x4(%rcx)
   2ea69:	test   %eax,%eax
   2ea6b:	jle    3156e <JS_CallInternal+0xad1e>
   2ea71:	cmpl   $0xfffffff6,-0x230(%rbp)
   2ea78:	jbe    2ea98 <JS_CallInternal+0x8248>
   2ea7a:	mov    -0x210(%rbp),%rbx
   2ea81:	mov    -0x4(%rbx),%eax
   2ea84:	mov    %eax,-0x1f0(%rbp)
   2ea8a:	sub    $0x1,%eax
   2ea8d:	mov    %eax,-0x4(%rbx)
   2ea90:	test   %eax,%eax
   2ea92:	jle    30fb4 <JS_CallInternal+0xa764>
   2ea98:	mov    $0x6,%edx
   2ea9d:	xor    %eax,%eax
   2ea9f:	jmp    28e0c <JS_CallInternal+0x25bc>
   2eaa4:	mov    0x10(%r14),%rdi
   2eaa8:	mov    0x448(%rdi),%rax
   2eaaf:	mov    (%rax,%rcx,8),%rsi
   2eab3:	mov    -0x4(%rsi),%eax
   2eab6:	sub    $0x1,%eax
   2eab9:	mov    %eax,-0x4(%rsi)
   2eabc:	test   %eax,%eax
   2eabe:	jg     2aae5 <JS_CallInternal+0x4295>
   2eac4:	mov    %r10,-0x210(%rbp)
   2eacb:	call   17160 <JS_FreeAtomStruct>
   2ead0:	mov    -0x210(%rbp),%r10
   2ead7:	jmp    2aae5 <JS_CallInternal+0x4295>
   2eadc:	mov    0x10(%r14),%rdi
   2eae0:	mov    0x448(%rdi),%rax
   2eae7:	mov    (%rax,%r12,8),%rsi
   2eaeb:	mov    -0x4(%rsi),%eax
   2eaee:	sub    $0x1,%eax
   2eaf1:	mov    %eax,-0x4(%rsi)
   2eaf4:	test   %eax,%eax
   2eaf6:	jg     2ac21 <JS_CallInternal+0x43d1>
   2eafc:	call   17160 <JS_FreeAtomStruct>
   2eb01:	mov    -0x210(%rbp),%r11
   2eb08:	jmp    2ac21 <JS_CallInternal+0x43d1>
   2eb0d:	mov    0x10(%r14),%rdi
   2eb11:	mov    %rax,%rdx
   2eb14:	mov    %ecx,-0x220(%rbp)
   2eb1a:	call   1f560 <__JS_FreeValueRT>
   2eb1f:	mov    -0x220(%rbp),%ecx
   2eb25:	jmp    2703d <JS_CallInternal+0x7ed>
   2eb2a:	mov    0x10(%r14),%rdi
   2eb2e:	mov    0x448(%rdi),%rsi
   2eb35:	mov    (%rsi,%r12,8),%r8
   2eb39:	mov    -0x4(%r8),%esi
   2eb3d:	sub    $0x1,%esi
   2eb40:	mov    %esi,-0x4(%r8)
   2eb44:	test   %esi,%esi
   2eb46:	jg     2d120 <JS_CallInternal+0x68d0>
   2eb4c:	mov    %r8,%rsi
   2eb4f:	mov    %rdx,-0x220(%rbp)
   2eb56:	mov    %rdx,-0x210(%rbp)
   2eb5d:	mov    %rax,-0x1f0(%rbp)
   2eb64:	call   17160 <JS_FreeAtomStruct>
   2eb69:	mov    -0x220(%rbp),%rdx
   2eb70:	mov    -0x210(%rbp),%rcx
   2eb77:	mov    -0x1f0(%rbp),%rax
   2eb7e:	jmp    2d120 <JS_CallInternal+0x68d0>
   2eb83:	mov    -0x160(%rbp),%rdx
   2eb8a:	mov    -0x158(%rbp),%rdi
   2eb91:	mov    %rax,%rsi
   2eb94:	call   23c40 <close_var_refs>
   2eb99:	jmp    2738e <JS_CallInternal+0xb3e>
   2eb9e:	mov    -0x160(%rbp),%rax
   2eba5:	mov    %r12d,%edx
   2eba8:	mov    %rbx,%rsi
   2ebab:	mov    %r14,%rdi
   2ebae:	mov    %r13,0x30(%rax)
   2ebb2:	call   54ae0 <js_unary_arith_slow>
   2ebb7:	test   %eax,%eax
   2ebb9:	je     2a461 <JS_CallInternal+0x3c11>
   2ebbf:	mov    %r13,%r10
   2ebc2:	jmp    275b0 <JS_CallInternal+0xd60>
   2ebc7:	nopw   0x0(%rax,%rax,1)
   2ebd0:	mov    0x10(%r14),%rdi
   2ebd4:	mov    %rcx,%rsi
   2ebd7:	call   1f560 <__JS_FreeValueRT>
   2ebdc:	jmp    270db <JS_CallInternal+0x88b>
   2ebe1:	mov    $0xffffffff,%ecx
   2ebe6:	jmp    2701f <JS_CallInternal+0x7cf>
   2ebeb:	cmp    $0xfffffff6,%r8d
   2ebef:	jbe    2ec04 <JS_CallInternal+0x83b4>
   2ebf1:	mov    -0x4(%r10),%eax
   2ebf5:	sub    $0x1,%eax
   2ebf8:	mov    %eax,-0x4(%r10)
   2ebfc:	test   %eax,%eax
   2ebfe:	jle    31231 <JS_CallInternal+0xa9e1>
   2ec04:	xor    %r12d,%r12d
   2ec07:	jmp    2a2c8 <JS_CallInternal+0x3a78>
   2ec0c:	cmp    $0xfffffff6,%r8d
   2ec10:	jbe    2ec25 <JS_CallInternal+0x83d5>
   2ec12:	mov    -0x4(%r10),%eax
   2ec16:	sub    $0x1,%eax
   2ec19:	mov    %eax,-0x4(%r10)
   2ec1d:	test   %eax,%eax
   2ec1f:	jle    3188f <JS_CallInternal+0xb03f>
   2ec25:	mov    $0x1,%eax
   2ec2a:	jmp    2a36f <JS_CallInternal+0x3b1f>
   2ec2f:	mov    0x10(%r14),%rdi
   2ec33:	mov    -0x1f0(%rbp),%eax
   2ec39:	mov    0x448(%rdi),%rdx
   2ec40:	mov    (%rdx,%rax,8),%rsi
   2ec44:	mov    -0x4(%rsi),%eax
   2ec47:	sub    $0x1,%eax
   2ec4a:	mov    %eax,-0x4(%rsi)
   2ec4d:	test   %eax,%eax
   2ec4f:	jg     2da1b <JS_CallInternal+0x71cb>
   2ec55:	mov    %ecx,-0x1f0(%rbp)
   2ec5b:	call   17160 <JS_FreeAtomStruct>
   2ec60:	mov    -0x1f0(%rbp),%ecx
   2ec66:	jmp    2da1b <JS_CallInternal+0x71cb>
   2ec6b:	mov    -0x160(%rbp),%rax
   2ec72:	mov    %r12d,%edx
   2ec75:	mov    %rbx,%rsi
   2ec78:	mov    %r14,%rdi
   2ec7b:	mov    %r13,0x30(%rax)
   2ec7f:	call   54ae0 <js_unary_arith_slow>
   2ec84:	test   %eax,%eax
   2ec86:	je     2c356 <JS_CallInternal+0x5b06>
   2ec8c:	mov    %r13,%r10
   2ec8f:	jmp    275b0 <JS_CallInternal+0xd60>
   2ec94:	nopl   0x0(%rax)
   2ec98:	xor    %r12d,%r12d
   2ec9b:	jmp    2d4e6 <JS_CallInternal+0x6c96>
   2eca0:	mov    0x10(%r14),%rdi
   2eca4:	mov    %eax,%eax
   2eca6:	mov    0x448(%rdi),%rdx
   2ecad:	mov    (%rdx,%rax,8),%rsi
   2ecb1:	mov    -0x4(%rsi),%eax
   2ecb4:	sub    $0x1,%eax
   2ecb7:	mov    %eax,-0x4(%rsi)
   2ecba:	test   %eax,%eax
   2ecbc:	jg     2a0d6 <JS_CallInternal+0x3886>
   2ecc2:	mov    %r10,-0x230(%rbp)
   2ecc9:	mov    %r11,-0x228(%rbp)
   2ecd0:	mov    %rcx,-0x220(%rbp)
   2ecd7:	mov    %r9,-0x210(%rbp)
   2ecde:	call   17160 <JS_FreeAtomStruct>
   2ece3:	mov    -0x230(%rbp),%r10
   2ecea:	mov    -0x228(%rbp),%r11
   2ecf1:	mov    -0x220(%rbp),%rcx
   2ecf8:	mov    -0x210(%rbp),%r9
   2ecff:	jmp    2a0d6 <JS_CallInternal+0x3886>
   2ed04:	sub    $0x8,%rsp
   2ed08:	lea    -0x10(%rbx),%rax
   2ed0c:	mov    -0x40(%rbx),%rcx
   2ed10:	mov    -0x38(%rbx),%r8
   2ed14:	mov    %r10,-0x1f0(%rbp)
   2ed1b:	mov    $0x1,%r9d
   2ed21:	push   %rax
   2ed22:	jmp    2e17d <JS_CallInternal+0x792d>
   2ed27:	mov    0x8(%r12),%rsi
   2ed2c:	cmp    $0xfffffff6,%esi
   2ed2f:	jbe    2ed46 <JS_CallInternal+0x84f6>
   2ed31:	mov    (%r12),%rdi
   2ed35:	mov    -0x4(%rdi),%edx
   2ed38:	sub    $0x1,%edx
   2ed3b:	mov    %edx,-0x4(%rdi)
   2ed3e:	test   %edx,%edx
   2ed40:	jle    31625 <JS_CallInternal+0xadd5>
   2ed46:	movq   $0x0,(%r12)
   2ed4e:	movq   $0x3,0x8(%r12)
   2ed57:	test   %r8d,%r8d
   2ed5a:	js     275b0 <JS_CallInternal+0xd60>
   2ed60:	cmp    $0xfffffff6,%eax
   2ed63:	jbe    2ed76 <JS_CallInternal+0x8526>
   2ed65:	mov    -0x4(%rcx),%esi
   2ed68:	lea    -0x1(%rsi),%edx
   2ed6b:	mov    %edx,-0x4(%rcx)
   2ed6e:	test   %edx,%edx
   2ed70:	jle    317cc <JS_CallInternal+0xaf7c>
   2ed76:	mov    -0x134(%rbp),%r10d
   2ed7d:	xor    %edx,%edx
   2ed7f:	mov    $0x3,%esi
   2ed84:	test   %r10d,%r10d
   2ed87:	setne  %dl
   2ed8a:	xor    %edi,%edi
   2ed8c:	jmp    2c5af <JS_CallInternal+0x5d5f>
   2ed91:	mov    -0x54(%rcx),%edx
   2ed94:	mov    %edx,-0x1f0(%rbp)
   2ed9a:	sub    $0x1,%edx
   2ed9d:	mov    %edx,-0x54(%rcx)
   2eda0:	jne    2c7e2 <JS_CallInternal+0x5f92>
   2eda6:	cmpb   $0x2,0x4a0(%rdi)
   2edad:	je     2c7e2 <JS_CallInternal+0x5f92>
   2edb3:	lea    -0x50(%rcx),%rsi
   2edb7:	mov    %rax,-0x1f0(%rbp)
   2edbe:	call   23ba0 <async_func_free.part.0>
   2edc3:	mov    -0x160(%rbp),%rcx
   2edca:	lea    0x0(,%r12,8),%rsi
   2edd2:	mov    -0x1f0(%rbp),%rax
   2edd9:	add    0x28(%rcx),%rsi
   2eddd:	jmp    2c7e2 <JS_CallInternal+0x5f92>
   2ede2:	mov    $0x3,%r12d
   2ede8:	xor    %eax,%eax
   2edea:	jmp    2c01b <JS_CallInternal+0x57cb>
   2edef:	mov    $0x3,%r12d
   2edf5:	xor    %eax,%eax
   2edf7:	jmp    2c0e5 <JS_CallInternal+0x5895>
   2edfc:	testb  $0x8,0x10(%r12)
   2ee02:	jne    2c64a <JS_CallInternal+0x5dfa>
   2ee08:	mov    0x18(%r12),%rdx
   2ee0d:	cmp    (%rax),%rdx
   2ee10:	jne    2c64a <JS_CallInternal+0x5dfa>
   2ee16:	mov    0x8(%rax),%ecx
   2ee19:	mov    0x18(%rdx),%edi
   2ee1c:	lea    0x0(,%rcx,8),%rsi
   2ee24:	lea    0x3c(%rsi,%rdi,4),%rsi
   2ee29:	movzbl 0x3(%rdx,%rsi,1),%edx
   2ee2e:	shr    $0x2,%dl
   2ee31:	and    $0x3a,%edx
   2ee34:	cmp    $0x2,%dl
   2ee37:	jne    2c64a <JS_CallInternal+0x5dfa>
   2ee3d:	mov    %rcx,%rax
   2ee40:	movdqu -0x10(%rbx),%xmm0
   2ee45:	mov    %r14,%rdi
   2ee48:	sub    $0x20,%rbx
   2ee4c:	shl    $0x4,%rax
   2ee50:	add    0x20(%r12),%rax
   2ee55:	mov    %r11,-0x1f0(%rbp)
   2ee5c:	add    $0x5,%r13
   2ee60:	mov    (%rax),%rsi
   2ee63:	mov    0x8(%rax),%rdx
   2ee67:	movups %xmm0,(%rax)
   2ee6a:	call   1f6e0 <JS_FreeValue>
   2ee6f:	mov    -0x1f0(%rbp),%rdx
   2ee76:	mov    %r12,%rsi
   2ee79:	mov    %r14,%rdi
   2ee7c:	call   1f6e0 <JS_FreeValue>
   2ee81:	movzbl -0x1(%r13),%eax
   2ee86:	mov    %rax,%r12
   2ee89:	mov    (%r15,%rax,8),%rax
   2ee8d:	jmp    *%rax
   2ee8f:	nop
   2ee90:	lea    0xae6d4(%rip),%rsi        # dd56b <_IO_stdin_used+0x56b>
   2ee97:	mov    %r14,%rdi
   2ee9a:	xor    %eax,%eax
   2ee9c:	mov    %r13,-0x1f0(%rbp)
   2eea3:	call   37f60 <JS_ThrowInternalError>
   2eea8:	mov    -0x1f0(%rbp),%r10
   2eeaf:	jmp    275b0 <JS_CallInternal+0xd60>
   2eeb4:	mov    (%rdx),%eax
   2eeb6:	and    $0x3ffffff,%eax
   2eebb:	jne    2ce2f <JS_CallInternal+0x65df>
   2eec1:	mov    0x180(%r14),%rsi
   2eec8:	mov    0x188(%r14),%rdx
   2eecf:	mov    %r12d,%ecx
   2eed2:	mov    %r14,%rdi
   2eed5:	mov    %r10,-0x1f0(%rbp)
   2eedc:	call   72b40 <JS_HasProperty>
   2eee1:	mov    -0x1f0(%rbp),%r10
   2eee8:	test   %eax,%eax
   2eeea:	js     275b0 <JS_CallInternal+0xd60>
   2eef0:	je     308ed <JS_CallInternal+0xa09d>
   2eef6:	mov    0x188(%r14),%rdx
   2eefd:	mov    0x180(%r14),%rax
   2ef04:	cmp    $0xfffffff6,%edx
   2ef07:	jbe    2ef0d <JS_CallInternal+0x86bd>
   2ef09:	addl   $0x1,-0x4(%rax)
   2ef0d:	mov    %rax,(%rbx)
   2ef10:	mov    %rdx,0x8(%rbx)
   2ef14:	jmp    2ce7e <JS_CallInternal+0x662e>
   2ef19:	mov    -0x210(%rbp),%rax
   2ef20:	cmp    %rax,0x8(%r11)
   2ef24:	jne    2ae83 <JS_CallInternal+0x4633>
   2ef2a:	cmpl   $0xffffffff,-0x1f0(%rbp)
   2ef31:	jne    2ae83 <JS_CallInternal+0x4633>
   2ef37:	mov    -0x210(%rbp),%rax
   2ef3e:	mov    %r10,-0x238(%rbp)
   2ef45:	mov    %r8,%rcx
   2ef48:	mov    %r14,%rdi
   2ef4b:	mov    -0x1f0(%rbp),%rdx
   2ef52:	mov    -0x220(%rbp),%r9d
   2ef59:	push   $0x0
   2ef5b:	push   %r12
   2ef5d:	mov    -0x230(%rbp),%r8
   2ef64:	mov    %rax,%rsi
   2ef67:	call   9d720 <JS_CallConstructorInternal>
   2ef6c:	jmp    2aeb6 <JS_CallInternal+0x4666>
   2ef71:	movzbl %al,%edx
   2ef74:	lea    0xae5b4(%rip),%rsi        # dd52f <_IO_stdin_used+0x52f>
   2ef7b:	xor    %eax,%eax
   2ef7d:	mov    %r14,%rdi
   2ef80:	mov    %r10,-0x1f0(%rbp)
   2ef87:	call   37f60 <JS_ThrowInternalError>
   2ef8c:	mov    -0x1f0(%rbp),%r10
   2ef93:	jmp    275b0 <JS_CallInternal+0xd60>
   2ef98:	mov    0x10(%r14),%rdi
   2ef9c:	mov    %rax,%rdx
   2ef9f:	mov    %rcx,%rsi
   2efa2:	call   1f560 <__JS_FreeValueRT>
   2efa7:	jmp    2d97c <JS_CallInternal+0x712c>
   2efac:	mov    0x10(%r14),%rdi
   2efb0:	mov    %rax,%rdx
   2efb3:	mov    %rcx,%rsi
   2efb6:	call   1f560 <__JS_FreeValueRT>
   2efbb:	jmp    2a9c4 <JS_CallInternal+0x4174>
   2efc0:	mov    0x10(%r14),%rdi
   2efc4:	mov    %rsi,%rdx
   2efc7:	mov    %rcx,%rsi
   2efca:	mov    %rax,-0x1f0(%rbp)
   2efd1:	call   1f560 <__JS_FreeValueRT>
   2efd6:	mov    -0x1f0(%rbp),%rax
   2efdd:	jmp    2c76d <JS_CallInternal+0x5f1d>
   2efe2:	test   %r9d,%r9d
   2efe5:	je     2f029 <JS_CallInternal+0x87d9>
   2efe7:	mov    %r12,%rbx
   2efea:	lea    (%r8,%r12,1),%r13
   2efee:	mov    %r10,%r15
   2eff1:	jmp    2effc <JS_CallInternal+0x87ac>
   2eff3:	add    $0x10,%rbx
   2eff7:	cmp    %rbx,%r13
   2effa:	je     2f026 <JS_CallInternal+0x87d6>
   2effc:	mov    0x8(%rbx),%rax
   2f000:	cmp    $0xfffffff6,%eax
   2f003:	jbe    2eff3 <JS_CallInternal+0x87a3>
   2f005:	mov    (%rbx),%rcx
   2f008:	mov    -0x4(%rcx),%edx
   2f00b:	sub    $0x1,%edx
   2f00e:	mov    %edx,-0x4(%rcx)
   2f011:	test   %edx,%edx
   2f013:	jg     2eff3 <JS_CallInternal+0x87a3>
   2f015:	mov    0x10(%r14),%rdi
   2f019:	mov    %rax,%rdx
   2f01c:	mov    %rcx,%rsi
   2f01f:	call   1f560 <__JS_FreeValueRT>
   2f024:	jmp    2eff3 <JS_CallInternal+0x87a3>
   2f026:	mov    %r15,%r10
   2f029:	movq   $0x6,-0x188(%rbp)
   2f034:	mov    %r12,%rbx
   2f037:	movq   $0x0,-0x198(%rbp)
   2f042:	jmp    275b0 <JS_CallInternal+0xd60>
   2f047:	sub    $0x8,%rsp
   2f04b:	mov    -0x230(%rbp),%ecx
   2f051:	mov    %r14,%rdi
   2f054:	mov    %r13,%r9
   2f057:	push   $0x0
   2f059:	mov    -0x1f0(%rbp),%r8
   2f060:	mov    %r12,%rsi
   2f063:	mov    %r13,%rdx
   2f066:	call   31d10 <JS_GetPropertyInternal>
   2f06b:	pop    %rdi
   2f06c:	mov    -0x210(%rbp),%r10
   2f073:	cmp    $0x6,%edx
   2f076:	mov    %rax,%rcx
   2f079:	pop    %r8
   2f07b:	mov    %rdx,%rax
   2f07e:	jne    278c9 <JS_CallInternal+0x1079>
   2f084:	jmp    275b0 <JS_CallInternal+0xd60>
   2f089:	mov    -0x160(%rbp),%rax
   2f090:	mov    0x4(%r9),%ecx
   2f094:	mov    %r14,%rdi
   2f097:	mov    %r10,-0x210(%rbp)
   2f09e:	mov    0x180(%r14),%rsi
   2f0a5:	mov    0x188(%r14),%rdx
   2f0ac:	mov    %r9,-0x1f0(%rbp)
   2f0b3:	mov    %r10,0x30(%rax)
   2f0b7:	call   72b40 <JS_HasProperty>
   2f0bc:	mov    -0x210(%rbp),%r10
   2f0c3:	test   %eax,%eax
   2f0c5:	js     275b0 <JS_CallInternal+0xd60>
   2f0cb:	mov    -0x1f0(%rbp),%r9
   2f0d2:	jne    2fbed <JS_CallInternal+0x939d>
   2f0d8:	mov    0x10(%r14),%rax
   2f0dc:	mov    0x4f0(%rax),%rax
   2f0e3:	test   %rax,%rax
   2f0e6:	je     2fbed <JS_CallInternal+0x939d>
   2f0ec:	testb  $0x1,0x3c(%rax)
   2f0f0:	je     2fbed <JS_CallInternal+0x939d>
   2f0f6:	mov    0x4(%r9),%esi
   2f0fa:	mov    %r14,%rdi
   2f0fd:	mov    %r10,-0x1f0(%rbp)
   2f104:	call   37da0 <JS_ThrowReferenceErrorNotDefined>
   2f109:	mov    -0x1f0(%rbp),%r10
   2f110:	jmp    275b0 <JS_CallInternal+0xd60>
   2f115:	mov    0x10(%r14),%rdi
   2f119:	mov    %rax,%rdx
   2f11c:	mov    %ecx,-0x1f0(%rbp)
   2f122:	call   1f560 <__JS_FreeValueRT>
   2f127:	mov    -0x1f0(%rbp),%ecx
   2f12d:	jmp    2dfb0 <JS_CallInternal+0x7760>
   2f132:	mov    %rdx,%rax
   2f135:	mov    0x10(%r14),%rdi
   2f139:	mov    %r9,%rdx
   2f13c:	mov    %r10,-0x220(%rbp)
   2f143:	mov    %rax,%rsi
   2f146:	mov    %rcx,-0x210(%rbp)
   2f14d:	mov    %r11,-0x218(%rbp)
   2f154:	call   1f560 <__JS_FreeValueRT>
   2f159:	mov    -0x220(%rbp),%r10
   2f160:	mov    -0x210(%rbp),%rcx
   2f167:	jmp    2a0fa <JS_CallInternal+0x38aa>
   2f16c:	xor    %ecx,%ecx
   2f16e:	xchg   %rax,%rdx
   2f170:	mov    0x10(%r14),%rdi
   2f174:	mov    %ecx,-0x1f0(%rbp)
   2f17a:	mov    %rax,%rsi
   2f17d:	call   1f560 <__JS_FreeValueRT>
   2f182:	mov    -0x1f0(%rbp),%ecx
   2f188:	jmp    2dfcf <JS_CallInternal+0x777f>
   2f18d:	mov    0x10(%r14),%rdi
   2f191:	mov    %rsi,%rdx
   2f194:	mov    %rcx,%rsi
   2f197:	mov    %rax,-0x1f0(%rbp)
   2f19e:	call   1f560 <__JS_FreeValueRT>
   2f1a3:	mov    -0x1f0(%rbp),%rax
   2f1aa:	jmp    2c103 <JS_CallInternal+0x58b3>
   2f1af:	mov    %r13,%r10
   2f1b2:	sub    $0x10,%rbx
   2f1b6:	jmp    275b0 <JS_CallInternal+0xd60>
   2f1bb:	mov    0x10(%r14),%rdi
   2f1bf:	mov    %r10,%rsi
   2f1c2:	mov    %r12,%rdx
   2f1c5:	mov    %rcx,-0x1f0(%rbp)
   2f1cc:	call   1f560 <__JS_FreeValueRT>
   2f1d1:	mov    -0x1f0(%rbp),%rcx
   2f1d8:	jmp    2a113 <JS_CallInternal+0x38c3>
   2f1dd:	mov    0x10(%r14),%rdi
   2f1e1:	mov    %r10,%rsi
   2f1e4:	mov    %r12,%rdx
   2f1e7:	call   1f560 <__JS_FreeValueRT>
   2f1ec:	jmp    2d2d4 <JS_CallInternal+0x6a84>
   2f1f1:	mov    0x10(%r14),%rdi
   2f1f5:	mov    %rcx,%rsi
   2f1f8:	call   1f560 <__JS_FreeValueRT>
   2f1fd:	jmp    2c965 <JS_CallInternal+0x6115>
   2f202:	mov    0x10(%r14),%rdi
   2f206:	mov    %rsi,%rdx
   2f209:	mov    %rcx,%rsi
   2f20c:	mov    %rax,-0x1f0(%rbp)
   2f213:	call   1f560 <__JS_FreeValueRT>
   2f218:	mov    -0x1f0(%rbp),%rax
   2f21f:	jmp    2bf29 <JS_CallInternal+0x56d9>
   2f224:	mov    0x10(%r14),%rdi
   2f228:	mov    %rax,%rdx
   2f22b:	mov    %rcx,%rsi
   2f22e:	call   1f560 <__JS_FreeValueRT>
   2f233:	jmp    2b2bb <JS_CallInternal+0x4a6b>
   2f238:	mov    0x10(%r14),%rdi
   2f23c:	mov    %rax,%rdx
   2f23f:	mov    %rcx,%rsi
   2f242:	call   1f560 <__JS_FreeValueRT>
   2f247:	jmp    2b277 <JS_CallInternal+0x4a27>
   2f24c:	mov    0x10(%r14),%rdi
   2f250:	mov    %rax,%rdx
   2f253:	mov    %rcx,%rsi
   2f256:	call   1f560 <__JS_FreeValueRT>
   2f25b:	jmp    2b22e <JS_CallInternal+0x49de>
   2f260:	mov    0x10(%r14),%rdi
   2f264:	mov    %rcx,%rsi
   2f267:	call   1f560 <__JS_FreeValueRT>
   2f26c:	jmp    280ab <JS_CallInternal+0x185b>
   2f271:	mov    0x10(%r14),%rdi
   2f275:	mov    %rcx,%rsi
   2f278:	call   1f560 <__JS_FreeValueRT>
   2f27d:	jmp    280f9 <JS_CallInternal+0x18a9>
   2f282:	mov    %rdi,%rsi
   2f285:	mov    0x10(%r14),%rdi
   2f289:	call   1f560 <__JS_FreeValueRT>
   2f28e:	jmp    2800f <JS_CallInternal+0x17bf>
   2f293:	mov    0x10(%r14),%rdi
   2f297:	mov    %rcx,%rsi
   2f29a:	call   1f560 <__JS_FreeValueRT>
   2f29f:	jmp    2805d <JS_CallInternal+0x180d>
   2f2a4:	mov    0x10(%r14),%rdi
   2f2a8:	mov    %r8,%rdx
   2f2ab:	call   1f560 <__JS_FreeValueRT>
   2f2b0:	jmp    2a26f <JS_CallInternal+0x3a1f>
   2f2b5:	mov    %rsi,%rdx
   2f2b8:	mov    %rdi,%rsi
   2f2bb:	mov    0x10(%r14),%rdi
   2f2bf:	mov    %r8d,-0x230(%rbp)
   2f2c6:	mov    %rax,-0x220(%rbp)
   2f2cd:	mov    %rcx,-0x210(%rbp)
   2f2d4:	call   1f560 <__JS_FreeValueRT>
   2f2d9:	mov    -0x230(%rbp),%r8d
   2f2e0:	mov    -0x220(%rbp),%rax
   2f2e7:	mov    -0x210(%rbp),%rcx
   2f2ee:	jmp    2ccb1 <JS_CallInternal+0x6461>
   2f2f3:	mov    %rax,-0x230(%rbp)
   2f2fa:	mov    0x10(%r14),%rdi
   2f2fe:	mov    %rdx,%rax
   2f301:	mov    %r12,%rdx
   2f304:	mov    %rax,%rsi
   2f307:	mov    %r8d,-0x200(%rbp)
   2f30e:	mov    %rcx,-0x220(%rbp)
   2f315:	call   1f560 <__JS_FreeValueRT>
   2f31a:	mov    -0x200(%rbp),%r8d
   2f321:	mov    -0x230(%rbp),%rax
   2f328:	mov    -0x220(%rbp),%rcx
   2f32f:	jmp    2cc86 <JS_CallInternal+0x6436>
   2f334:	mov    0x10(%r14),%rdi
   2f338:	mov    %r11,%rdx
   2f33b:	mov    %r12,%rsi
   2f33e:	mov    %ecx,-0x210(%rbp)
   2f344:	mov    %r10,-0x1f0(%rbp)
   2f34b:	call   1f560 <__JS_FreeValueRT>
   2f350:	mov    -0x210(%rbp),%ecx
   2f356:	mov    -0x1f0(%rbp),%r10
   2f35d:	jmp    2c6b8 <JS_CallInternal+0x5e68>
   2f362:	mov    0x10(%r14),%rdi
   2f366:	mov    %rax,%rdx
   2f369:	call   1f560 <__JS_FreeValueRT>
   2f36e:	jmp    28643 <JS_CallInternal+0x1df3>
   2f373:	mov    0x10(%r14),%rdi
   2f377:	mov    %rax,%rdx
   2f37a:	call   1f560 <__JS_FreeValueRT>
   2f37f:	jmp    28697 <JS_CallInternal+0x1e47>
   2f384:	mov    0x10(%r14),%rdi
   2f388:	mov    %rax,%rdx
   2f38b:	mov    %rcx,%rsi
   2f38e:	call   1f560 <__JS_FreeValueRT>
   2f393:	jmp    2842f <JS_CallInternal+0x1bdf>
   2f398:	mov    0x10(%r14),%rdi
   2f39c:	mov    %rax,%rdx
   2f39f:	mov    %rcx,%rsi
   2f3a2:	call   1f560 <__JS_FreeValueRT>
   2f3a7:	jmp    28477 <JS_CallInternal+0x1c27>
   2f3ac:	mov    0x10(%r14),%rdi
   2f3b0:	mov    %rax,%rdx
   2f3b3:	call   1f560 <__JS_FreeValueRT>
   2f3b8:	jmp    2839f <JS_CallInternal+0x1b4f>
   2f3bd:	mov    0x10(%r14),%rdi
   2f3c1:	mov    %rax,%rdx
   2f3c4:	mov    %rcx,%rsi
   2f3c7:	call   1f560 <__JS_FreeValueRT>
   2f3cc:	jmp    283e7 <JS_CallInternal+0x1b97>
   2f3d1:	mov    0x10(%r14),%rdi
   2f3d5:	mov    %rax,%rdx
   2f3d8:	call   1f560 <__JS_FreeValueRT>
   2f3dd:	jmp    282f9 <JS_CallInternal+0x1aa9>
   2f3e2:	mov    0x10(%r14),%rdi
   2f3e6:	mov    %rax,%rdx
   2f3e9:	call   1f560 <__JS_FreeValueRT>
   2f3ee:	jmp    2834d <JS_CallInternal+0x1afd>
   2f3f3:	mov    0x10(%r14),%rdi
   2f3f7:	mov    %rcx,%rsi
   2f3fa:	call   1f560 <__JS_FreeValueRT>
   2f3ff:	jmp    28146 <JS_CallInternal+0x18f6>
   2f404:	mov    0x10(%r14),%rdi
   2f408:	mov    %rax,%rdx
   2f40b:	call   1f560 <__JS_FreeValueRT>
   2f410:	jmp    282a5 <JS_CallInternal+0x1a55>
   2f415:	mov    0x10(%r14),%rdi
   2f419:	mov    %rax,%rdx
   2f41c:	mov    %rcx,%rsi
   2f41f:	call   1f560 <__JS_FreeValueRT>
   2f424:	jmp    284bd <JS_CallInternal+0x1c6d>
   2f429:	mov    0x10(%r14),%rdi
   2f42d:	mov    %rax,%rdx
   2f430:	mov    %rcx,%rsi
   2f433:	mov    %r9,-0x1f0(%rbp)
   2f43a:	call   1f560 <__JS_FreeValueRT>
   2f43f:	mov    -0x1f0(%rbp),%r9
   2f446:	jmp    292a5 <JS_CallInternal+0x2a55>
   2f44b:	mov    0x10(%r14),%rdi
   2f44f:	mov    %rax,%rdx
   2f452:	mov    %rcx,%rsi
   2f455:	mov    %r9,-0x1f0(%rbp)
   2f45c:	call   1f560 <__JS_FreeValueRT>
   2f461:	mov    -0x1f0(%rbp),%r9
   2f468:	jmp    292c4 <JS_CallInternal+0x2a74>
   2f46d:	mov    0x10(%r14),%rdi
   2f471:	mov    %rax,%rdx
   2f474:	mov    %rcx,%rsi
   2f477:	call   1f560 <__JS_FreeValueRT>
   2f47c:	jmp    29d3c <JS_CallInternal+0x34ec>
   2f481:	mov    0x10(%r14),%rdi
   2f485:	mov    %rcx,%rsi
   2f488:	call   1f560 <__JS_FreeValueRT>
   2f48d:	jmp    28c0c <JS_CallInternal+0x23bc>
   2f492:	mov    %rdi,%rsi
   2f495:	mov    0x10(%r14),%rdi
   2f499:	call   1f560 <__JS_FreeValueRT>
   2f49e:	jmp    28ad6 <JS_CallInternal+0x2286>
   2f4a3:	mov    0x10(%r14),%rdi
   2f4a7:	mov    %rcx,%rsi
   2f4aa:	call   1f560 <__JS_FreeValueRT>
   2f4af:	jmp    28a37 <JS_CallInternal+0x21e7>
   2f4b4:	mov    0x10(%r14),%rdi
   2f4b8:	mov    %rcx,%rsi
   2f4bb:	call   1f560 <__JS_FreeValueRT>
   2f4c0:	jmp    28b21 <JS_CallInternal+0x22d1>
   2f4c5:	mov    %rdi,%rsi
   2f4c8:	mov    0x10(%r14),%rdi
   2f4cc:	call   1f560 <__JS_FreeValueRT>
   2f4d1:	jmp    28bc1 <JS_CallInternal+0x2371>
   2f4d6:	mov    0x10(%r14),%rdi
   2f4da:	mov    %rcx,%rsi
   2f4dd:	call   1f560 <__JS_FreeValueRT>
   2f4e2:	jmp    27e10 <JS_CallInternal+0x15c0>
   2f4e7:	mov    %rdi,%rsi
   2f4ea:	mov    0x10(%r14),%rdi
   2f4ee:	call   1f560 <__JS_FreeValueRT>
   2f4f3:	jmp    27f5c <JS_CallInternal+0x170c>
   2f4f8:	mov    %rdi,%rsi
   2f4fb:	mov    0x10(%r14),%rdi
   2f4ff:	call   1f560 <__JS_FreeValueRT>
   2f504:	jmp    27fb6 <JS_CallInternal+0x1766>
   2f509:	mov    0x10(%r14),%rdi
   2f50d:	mov    %rcx,%rsi
   2f510:	call   1f560 <__JS_FreeValueRT>
   2f515:	jmp    27e5f <JS_CallInternal+0x160f>
   2f51a:	mov    %rdi,%rsi
   2f51d:	mov    0x10(%r14),%rdi
   2f521:	call   1f560 <__JS_FreeValueRT>
   2f526:	jmp    27f02 <JS_CallInternal+0x16b2>
   2f52b:	mov    %rdi,%rsi
   2f52e:	mov    0x10(%r14),%rdi
   2f532:	call   1f560 <__JS_FreeValueRT>
   2f537:	jmp    289e8 <JS_CallInternal+0x2198>
   2f53c:	mov    0x10(%r14),%rdi
   2f540:	mov    %rax,%rdx
   2f543:	mov    %rcx,%rsi
   2f546:	call   1f560 <__JS_FreeValueRT>
   2f54b:	jmp    28815 <JS_CallInternal+0x1fc5>
   2f550:	mov    0x10(%r14),%rdi
   2f554:	mov    %rax,%rdx
   2f557:	mov    %rcx,%rsi
   2f55a:	call   1f560 <__JS_FreeValueRT>
   2f55f:	jmp    2885b <JS_CallInternal+0x200b>
   2f564:	mov    0x10(%r14),%rdi
   2f568:	mov    %rax,%rdx
   2f56b:	mov    %rcx,%rsi
   2f56e:	call   1f560 <__JS_FreeValueRT>
   2f573:	jmp    28785 <JS_CallInternal+0x1f35>
   2f578:	mov    0x10(%r14),%rdi
   2f57c:	mov    %rax,%rdx
   2f57f:	mov    %rcx,%rsi
   2f582:	call   1f560 <__JS_FreeValueRT>
   2f587:	jmp    287cd <JS_CallInternal+0x1f7d>
   2f58c:	mov    0x10(%r14),%rdi
   2f590:	mov    %rax,%rdx
   2f593:	call   1f560 <__JS_FreeValueRT>
   2f598:	jmp    286eb <JS_CallInternal+0x1e9b>
   2f59d:	mov    0x10(%r14),%rdi
   2f5a1:	mov    %rax,%rdx
   2f5a4:	call   1f560 <__JS_FreeValueRT>
   2f5a9:	jmp    2873d <JS_CallInternal+0x1eed>
   2f5ae:	mov    %r14,%rdi
   2f5b1:	mov    %r10,-0x1f0(%rbp)
   2f5b8:	call   38020 <__js_poll_interrupts>
   2f5bd:	mov    -0x1f0(%rbp),%r10
   2f5c4:	test   %eax,%eax
   2f5c6:	je     2ba2b <JS_CallInternal+0x51db>
   2f5cc:	jmp    275b0 <JS_CallInternal+0xd60>
   2f5d1:	mov    0x10(%r14),%rdi
   2f5d5:	mov    %rax,%rdx
   2f5d8:	mov    %rcx,-0x1f0(%rbp)
   2f5df:	call   1f560 <__JS_FreeValueRT>
   2f5e4:	mov    -0x1f0(%rbp),%rcx
   2f5eb:	jmp    28d52 <JS_CallInternal+0x2502>
   2f5f0:	mov    -0x210(%rbp),%rdx
   2f5f7:	mov    0x10(%r14),%rdi
   2f5fb:	mov    %ecx,-0x1f0(%rbp)
   2f601:	call   1f560 <__JS_FreeValueRT>
   2f606:	mov    -0x1f0(%rbp),%ecx
   2f60c:	jmp    27d9a <JS_CallInternal+0x154a>
   2f611:	mov    -0x1f0(%rbp),%rax
   2f618:	mov    0xc(%rax),%r12d
   2f61c:	jmp    2db5f <JS_CallInternal+0x730f>
   2f621:	xor    %eax,%eax
   2f623:	lea    0xadf53(%rip),%rsi        # dd57d <_IO_stdin_used+0x57d>
   2f62a:	mov    %r14,%rdi
   2f62d:	mov    %rcx,-0x210(%rbp)
   2f634:	mov    %r13,-0x1f0(%rbp)
   2f63b:	call   37f60 <JS_ThrowInternalError>
   2f640:	cmp    $0xfffffff6,%ebx
   2f643:	mov    -0x1f0(%rbp),%r10
   2f64a:	mov    -0x210(%rbp),%rcx
   2f651:	jbe    2f668 <JS_CallInternal+0x8e18>
   2f653:	mov    -0x4(%r12),%eax
   2f658:	sub    $0x1,%eax
   2f65b:	mov    %eax,-0x4(%r12)
   2f660:	test   %eax,%eax
   2f662:	jle    31c44 <JS_CallInternal+0xb3f4>
   2f668:	mov    %rcx,%rbx
   2f66b:	jmp    275b0 <JS_CallInternal+0xd60>
   2f670:	mov    0x10(%r14),%rdi
   2f674:	mov    %rdx,-0x210(%rbp)
   2f67b:	mov    %r12,%rdx
   2f67e:	mov    %r8,-0x1f0(%rbp)
   2f685:	call   1f560 <__JS_FreeValueRT>
   2f68a:	mov    -0x210(%rbp),%rcx
   2f691:	mov    -0x1f0(%rbp),%r8
   2f698:	jmp    293c7 <JS_CallInternal+0x2b77>
   2f69d:	mov    0x10(%r14),%rdi
   2f6a1:	mov    %rcx,%rdx
   2f6a4:	mov    %rax,-0x210(%rbp)
   2f6ab:	mov    %r9,-0x1f0(%rbp)
   2f6b2:	call   1f560 <__JS_FreeValueRT>
   2f6b7:	mov    -0x210(%rbp),%rax
   2f6be:	mov    -0x1f0(%rbp),%r9
   2f6c5:	jmp    28cc9 <JS_CallInternal+0x2479>
   2f6ca:	mov    0x10(%r14),%rdi
   2f6ce:	mov    %rcx,%rdx
   2f6d1:	mov    %rax,-0x210(%rbp)
   2f6d8:	mov    %r9,-0x1f0(%rbp)
   2f6df:	call   1f560 <__JS_FreeValueRT>
   2f6e4:	mov    -0x210(%rbp),%rax
   2f6eb:	mov    -0x1f0(%rbp),%r9
   2f6f2:	jmp    28ce6 <JS_CallInternal+0x2496>
   2f6f7:	mov    0x10(%r14),%rdi
   2f6fb:	mov    %rax,%rdx
   2f6fe:	mov    %rcx,%rsi
   2f701:	call   1f560 <__JS_FreeValueRT>
   2f706:	jmp    2d9e8 <JS_CallInternal+0x7198>
   2f70b:	pxor   %xmm0,%xmm0
   2f70f:	movq   $0x8,-0x18(%rbx)
   2f717:	cvtsi2sd %rdx,%xmm0
   2f71c:	movsd  %xmm0,-0x20(%rbx)
   2f721:	jmp    2bc25 <JS_CallInternal+0x53d5>
   2f726:	cmp    $0x8,%esi
   2f729:	je     317e0 <JS_CallInternal+0xaf90>
   2f72f:	cmp    $0x8,%edx
   2f732:	jne    2bbab <JS_CallInternal+0x535b>
   2f738:	test   %esi,%esi
   2f73a:	jne    2bbab <JS_CallInternal+0x535b>
   2f740:	pxor   %xmm0,%xmm0
   2f744:	cvtsi2sd %eax,%xmm0
   2f748:	movq   %rcx,%xmm1
   2f74d:	subsd  %xmm1,%xmm0
   2f751:	movq   $0x8,-0x18(%rbx)
   2f759:	movsd  %xmm0,-0x20(%rbx)
   2f75e:	jmp    2bc25 <JS_CallInternal+0x53d5>
   2f763:	cmp    $0x8,%edx
   2f766:	je     3129a <JS_CallInternal+0xaa4a>
   2f76c:	cmp    $0xffffffff,%edx
   2f76f:	je     31255 <JS_CallInternal+0xaa05>
   2f775:	lea    -0x2(%rdx),%eax
   2f778:	cmp    $0x1,%eax
   2f77b:	jbe    312c5 <JS_CallInternal+0xaa75>
   2f781:	cmp    $0xfffffff9,%edx
   2f784:	jne    2e950 <JS_CallInternal+0x8100>
   2f78a:	cmp    $0xfffffff9,%r12d
   2f78e:	jne    2e950 <JS_CallInternal+0x8100>
   2f794:	mov    %r8,%rsi
   2f797:	mov    %r8,-0x220(%rbp)
   2f79e:	mov    %rdi,-0x210(%rbp)
   2f7a5:	mov    %rdx,-0x230(%rbp)
   2f7ac:	call   1a070 <js_string_eq.isra.0>
   2f7b1:	mov    -0x230(%rbp),%rdx
   2f7b8:	mov    %r14,%rdi
   2f7bb:	mov    %eax,-0x1f0(%rbp)
   2f7c1:	mov    -0x210(%rbp),%rax
   2f7c8:	mov    %rax,%rsi
   2f7cb:	call   1f6e0 <JS_FreeValue>
   2f7d0:	mov    -0x220(%rbp),%r8
   2f7d7:	mov    %r8,%rsi
   2f7da:	mov    %r12,%rdx
   2f7dd:	mov    %r14,%rdi
   2f7e0:	call   1f6e0 <JS_FreeValue>
   2f7e5:	mov    -0x1f0(%rbp),%ecx
   2f7eb:	jmp    2a3be <JS_CallInternal+0x3b6e>
   2f7f0:	lea    0xaddaa(%rip),%rsi        # dd5a1 <_IO_stdin_used+0x5a1>
   2f7f7:	mov    %r14,%rdi
   2f7fa:	xor    %eax,%eax
   2f7fc:	call   35d70 <JS_ThrowTypeError>
   2f801:	mov    %rax,%rcx
   2f804:	mov    %rdx,%rax
   2f807:	mov    -0x1f0(%rbp),%rdx
   2f80e:	mov    %eax,%r8d
   2f811:	mov    0x8(%rdx),%r12
   2f815:	mov    (%rdx),%rdx
   2f818:	jmp    2cc6f <JS_CallInternal+0x641f>
   2f81d:	lea    0xadd6f(%rip),%rsi        # dd593 <_IO_stdin_used+0x593>
   2f824:	mov    %r14,%rdi
   2f827:	xor    %eax,%eax
   2f829:	call   35d70 <JS_ThrowTypeError>
   2f82e:	mov    -0x1f0(%rbp),%rsi
   2f835:	mov    %rax,%rcx
   2f838:	mov    %rdx,%rax
   2f83b:	mov    -0x10(%rbx),%rdx
   2f83f:	mov    0x8(%rsi),%r12
   2f843:	mov    %eax,%r8d
   2f846:	jmp    2cc6f <JS_CallInternal+0x641f>
   2f84b:	mov    %rcx,%rsi
   2f84e:	call   1f560 <__JS_FreeValueRT>
   2f853:	jmp    2cb79 <JS_CallInternal+0x6329>
   2f858:	lea    0xadd42(%rip),%rsi        # dd5a1 <_IO_stdin_used+0x5a1>
   2f85f:	mov    %r14,%rdi
   2f862:	xor    %eax,%eax
   2f864:	call   35d70 <JS_ThrowTypeError>
   2f869:	cmpl   $0xfffffff6,-0x210(%rbp)
   2f870:	jbe    2f890 <JS_CallInternal+0x9040>
   2f872:	mov    -0x1f0(%rbp),%rcx
   2f879:	mov    -0x4(%rcx),%eax
   2f87c:	mov    %eax,-0x220(%rbp)
   2f882:	sub    $0x1,%eax
   2f885:	mov    %eax,-0x4(%rcx)
   2f888:	test   %eax,%eax
   2f88a:	jle    311ad <JS_CallInternal+0xa95d>
   2f890:	mov    0x8(%rbx),%rax
   2f894:	cmp    $0xfffffff6,%eax
   2f897:	jbe    2f8b6 <JS_CallInternal+0x9066>
   2f899:	mov    $0xffffffff,%ecx
   2f89e:	jmp    2df9c <JS_CallInternal+0x774c>
   2f8a3:	lea    0xadce9(%rip),%rsi        # dd593 <_IO_stdin_used+0x593>
   2f8aa:	mov    %r14,%rdi
   2f8ad:	xor    %eax,%eax
   2f8af:	call   35d70 <JS_ThrowTypeError>
   2f8b4:	jmp    2f869 <JS_CallInternal+0x9019>
   2f8b6:	mov    0x8(%r12),%rax
   2f8bb:	cmp    $0xfffffff6,%eax
   2f8be:	jbe    2dfd8 <JS_CallInternal+0x7788>
   2f8c4:	mov    (%r12),%rdx
   2f8c8:	mov    %r13,%r10
   2f8cb:	mov    -0x4(%rdx),%ecx
   2f8ce:	sub    $0x1,%ecx
   2f8d1:	mov    %ecx,-0x4(%rdx)
   2f8d4:	test   %ecx,%ecx
   2f8d6:	jg     275b0 <JS_CallInternal+0xd60>
   2f8dc:	mov    $0xffffffff,%ecx
   2f8e1:	jmp    2f16e <JS_CallInternal+0x891e>
   2f8e6:	cmp    $0x8,%esi
   2f8e9:	je     3182e <JS_CallInternal+0xafde>
   2f8ef:	test   %esi,%esi
   2f8f1:	jne    2f8fc <JS_CallInternal+0x90ac>
   2f8f3:	cmp    $0x8,%ecx
   2f8f6:	je     318a3 <JS_CallInternal+0xb053>
   2f8fc:	mov    -0x160(%rbp),%rax
   2f903:	mov    %r12d,%edx
   2f906:	mov    %rbx,%rsi
   2f909:	mov    %r14,%rdi
   2f90c:	mov    %r13,0x30(%rax)
   2f910:	call   5f0f0 <js_relational_slow>
   2f915:	test   %eax,%eax
   2f917:	jne    318e8 <JS_CallInternal+0xb098>
   2f91d:	sub    $0x10,%rbx
   2f921:	jmp    2b857 <JS_CallInternal+0x5007>
   2f926:	mov    %r14,%rdi
   2f929:	mov    %r10,-0x1f0(%rbp)
   2f930:	call   38020 <__js_poll_interrupts>
   2f935:	mov    -0x1f0(%rbp),%r10
   2f93c:	test   %eax,%eax
   2f93e:	je     2ba81 <JS_CallInternal+0x5231>
   2f944:	jmp    275b0 <JS_CallInternal+0xd60>
   2f949:	add    $0x10,%rbx
   2f94d:	jmp    275b0 <JS_CallInternal+0xd60>
   2f952:	mov    (%rcx),%eax
   2f954:	and    $0x3ffffff,%eax
   2f959:	jne    2cc40 <JS_CallInternal+0x63f0>
   2f95f:	mov    %edi,%edx
   2f961:	mov    -0x200(%rbp),%rdi
   2f968:	lea    -0x80(%rbp),%rsi
   2f96c:	call   19310 <JS_AtomGetStrRT.constprop.0>
   2f971:	lea    0xb14e0(%rip),%rsi        # e0e58 <_IO_stdin_used+0x3e58>
   2f978:	mov    %r14,%rdi
   2f97b:	mov    %rax,%rdx
   2f97e:	xor    %eax,%eax
   2f980:	call   35d70 <JS_ThrowTypeError>
   2f985:	mov    -0x1f0(%rbp),%rax
   2f98c:	mov    0x8(%rax),%r12
   2f990:	cmp    $0xfffffff6,%r12d
   2f994:	ja     30e60 <JS_CallInternal+0xa610>
   2f99a:	mov    -0x210(%rbp),%rax
   2f9a1:	mov    0x8(%rax),%rsi
   2f9a5:	cmp    $0xfffffff6,%esi
   2f9a8:	ja     3119b <JS_CallInternal+0xa94b>
   2f9ae:	xor    %r10d,%r10d
   2f9b1:	movq   $0x6,-0x18(%rbx)
   2f9b9:	mov    %r10,-0x20(%rbx)
   2f9bd:	mov    -0x1f0(%rbp),%rbx
   2f9c4:	mov    %r13,%r10
   2f9c7:	jmp    275b0 <JS_CallInternal+0xd60>
   2f9cc:	mov    0xc(%r11),%ecx
   2f9d0:	jmp    2dc1e <JS_CallInternal+0x73ce>
   2f9d5:	mov    -0x1f0(%rbp),%rdx
   2f9dc:	mov    0x10(%r14),%rdi
   2f9e0:	mov    %rcx,%rsi
   2f9e3:	mov    %r8d,-0x230(%rbp)
   2f9ea:	call   1f560 <__JS_FreeValueRT>
   2f9ef:	mov    -0x230(%rbp),%r8d
   2f9f6:	jmp    2a1f0 <JS_CallInternal+0x39a0>
   2f9fb:	lea    0xadb9f(%rip),%rsi        # dd5a1 <_IO_stdin_used+0x5a1>
   2fa02:	mov    %r14,%rdi
   2fa05:	xor    %eax,%eax
   2fa07:	mov    %r13,-0x220(%rbp)
   2fa0e:	call   35d70 <JS_ThrowTypeError>
   2fa13:	mov    -0x220(%rbp),%r10
   2fa1a:	jmp    2cd7e <JS_CallInternal+0x652e>
   2fa1f:	lea    0xadb6d(%rip),%rsi        # dd593 <_IO_stdin_used+0x593>
   2fa26:	mov    %r14,%rdi
   2fa29:	xor    %eax,%eax
   2fa2b:	mov    %r13,-0x220(%rbp)
   2fa32:	call   35d70 <JS_ThrowTypeError>
   2fa37:	mov    -0x220(%rbp),%r10
   2fa3e:	jmp    2cd7e <JS_CallInternal+0x652e>
   2fa43:	mov    %r13,%r10
   2fa46:	jmp    275b0 <JS_CallInternal+0xd60>
   2fa4b:	mov    -0x150(%rbp),%rsi
   2fa52:	movzwl %cx,%edx
   2fa55:	xor    %ecx,%ecx
   2fa57:	mov    %r14,%rdi
   2fa5a:	mov    %r10,-0x1f0(%rbp)
   2fa61:	call   37e00 <JS_ThrowReferenceErrorUninitialized2.isra.0>
   2fa66:	mov    -0x1f0(%rbp),%r10
   2fa6d:	jmp    275b0 <JS_CallInternal+0xd60>
   2fa72:	mov    %rdi,%rsi
   2fa75:	mov    0x10(%r14),%rdi
   2fa79:	call   1f560 <__JS_FreeValueRT>
   2fa7e:	jmp    2c288 <JS_CallInternal+0x5a38>
   2fa83:	mov    %r13,%r10
   2fa86:	jmp    275b0 <JS_CallInternal+0xd60>
   2fa8b:	mov    %r13,%r10
   2fa8e:	add    $0x10,%rbx
   2fa92:	jmp    275b0 <JS_CallInternal+0xd60>
   2fa97:	mov    0x10(%r14),%rdi
   2fa9b:	mov    %rax,%rdx
   2fa9e:	mov    %rcx,%rsi
   2faa1:	call   1f560 <__JS_FreeValueRT>
   2faa6:	jmp    2d766 <JS_CallInternal+0x6f16>
   2faab:	mov    0x10(%r14),%rdi
   2faaf:	mov    %rax,%rdx
   2fab2:	mov    %rcx,%rsi
   2fab5:	call   1f560 <__JS_FreeValueRT>
   2faba:	jmp    2d78a <JS_CallInternal+0x6f3a>
   2fabf:	mov    0x10(%r14),%rdi
   2fac3:	lea    -0x80(%rbp),%rsi
   2fac7:	mov    %r12d,%edx
   2faca:	mov    %r13,-0x1f0(%rbp)
   2fad1:	call   19310 <JS_AtomGetStrRT.constprop.0>
   2fad6:	lea    0xadaf1(%rip),%rsi        # dd5ce <_IO_stdin_used+0x5ce>
   2fadd:	mov    %r14,%rdi
   2fae0:	mov    %rax,%rdx
   2fae3:	xor    %eax,%eax
   2fae5:	call   37c60 <JS_ThrowReferenceError>
   2faea:	cmp    $0xf2,%r12d
   2faf1:	mov    -0x1f0(%rbp),%r10
   2faf8:	jle    275b0 <JS_CallInternal+0xd60>
   2fafe:	mov    0x10(%r14),%rdi
   2fb02:	mov    %r12d,%esi
   2fb05:	call   1b870 <JS_FreeAtom.part.0.isra.0>
   2fb0a:	mov    -0x1f0(%rbp),%r10
   2fb11:	jmp    275b0 <JS_CallInternal+0xd60>
   2fb16:	mov    %r14,%rdi
   2fb19:	mov    %r10,-0x1f0(%rbp)
   2fb20:	call   38020 <__js_poll_interrupts>
   2fb25:	mov    -0x1f0(%rbp),%r10
   2fb2c:	test   %eax,%eax
   2fb2e:	je     2c893 <JS_CallInternal+0x6043>
   2fb34:	jmp    275b0 <JS_CallInternal+0xd60>
   2fb39:	add    $0x10,%rbx
   2fb3d:	jmp    275b0 <JS_CallInternal+0xd60>
   2fb42:	mov    -0x160(%rbp),%rax
   2fb49:	mov    %rbx,%rsi
   2fb4c:	mov    %r14,%rdi
   2fb4f:	mov    %r13,0x30(%rax)
   2fb53:	call   55220 <js_shr_slow>
   2fb58:	test   %eax,%eax
   2fb5a:	jne    31c77 <JS_CallInternal+0xb427>
   2fb60:	sub    $0x10,%rbx
   2fb64:	jmp    2c39e <JS_CallInternal+0x5b4e>
   2fb69:	mov    -0x150(%rbp),%rax
   2fb70:	mov    0x30(%rax),%rax
   2fb74:	mov    0x4(%rax,%rdx,8),%eax
   2fb78:	lea    0xad93e(%rip),%rdx        # dd4bd <_IO_stdin_used+0x4bd>
   2fb7f:	test   %eax,%eax
   2fb81:	jne    31590 <JS_CallInternal+0xad40>
   2fb87:	lea    0xad98b(%rip),%rsi        # dd519 <_IO_stdin_used+0x519>
   2fb8e:	mov    %r14,%rdi
   2fb91:	xor    %eax,%eax
   2fb93:	mov    %r10,-0x1f0(%rbp)
   2fb9a:	call   37c60 <JS_ThrowReferenceError>
   2fb9f:	mov    -0x1f0(%rbp),%r10
   2fba6:	jmp    275b0 <JS_CallInternal+0xd60>
   2fbab:	mov    -0x150(%rbp),%rax
   2fbb2:	lea    0xad904(%rip),%rdx        # dd4bd <_IO_stdin_used+0x4bd>
   2fbb9:	mov    0x30(%rax),%rax
   2fbbd:	mov    0x4(%rax,%rcx,8),%eax
   2fbc1:	test   %eax,%eax
   2fbc3:	jne    31679 <JS_CallInternal+0xae29>
   2fbc9:	lea    0xad949(%rip),%rsi        # dd519 <_IO_stdin_used+0x519>
   2fbd0:	mov    %r14,%rdi
   2fbd3:	xor    %eax,%eax
   2fbd5:	mov    %r10,-0x1f0(%rbp)
   2fbdc:	call   37c60 <JS_ThrowReferenceError>
   2fbe1:	mov    -0x1f0(%rbp),%r10
   2fbe8:	jmp    275b0 <JS_CallInternal+0xd60>
   2fbed:	sub    $0x8,%rsp
   2fbf1:	mov    -0x10(%rbx),%rsi
   2fbf5:	mov    -0x8(%rbx),%rdi
   2fbf9:	sub    $0x10,%rbx
   2fbfd:	mov    %r10,-0x1f0(%rbp)
   2fc04:	mov    0x4(%r9),%ecx
   2fc08:	mov    0x180(%r14),%rax
   2fc0f:	mov    0x188(%r14),%rdx
   2fc16:	mov    %rsi,%r8
   2fc19:	mov    %rdi,%r9
   2fc1c:	push   $0x8000
   2fc21:	mov    %r14,%rdi
   2fc24:	push   0x188(%r14)
   2fc2b:	mov    %rax,%rsi
   2fc2e:	push   0x180(%r14)
   2fc35:	call   32a60 <JS_SetPropertyInternal>
   2fc3a:	add    $0x20,%rsp
   2fc3e:	mov    -0x1f0(%rbp),%r10
   2fc45:	test   %eax,%eax
   2fc47:	jns    270df <JS_CallInternal+0x88f>
   2fc4d:	jmp    275b0 <JS_CallInternal+0xd60>
   2fc52:	nopw   0x0(%rax,%rax,1)
   2fc58:	cmp    $0x8,%edx
   2fc5b:	je     3146a <JS_CallInternal+0xac1a>
   2fc61:	cmp    $0xffffffff,%edx
   2fc64:	je     3141d <JS_CallInternal+0xabcd>
   2fc6a:	lea    -0x2(%rdx),%eax
   2fc6d:	cmp    $0x1,%eax
   2fc70:	jbe    31c26 <JS_CallInternal+0xb3d6>
   2fc76:	cmp    $0xfffffff9,%edx
   2fc79:	jne    30ffb <JS_CallInternal+0xa7ab>
   2fc7f:	cmp    $0xfffffff9,%r8d
   2fc83:	jne    30ffb <JS_CallInternal+0xa7ab>
   2fc89:	mov    %r10,%rsi
   2fc8c:	mov    %r10,-0x210(%rbp)
   2fc93:	mov    %r8,-0x230(%rbp)
   2fc9a:	mov    %rdx,-0x220(%rbp)
   2fca1:	mov    %rdi,-0x1f0(%rbp)
   2fca8:	call   1a070 <js_string_eq.isra.0>
   2fcad:	mov    -0x220(%rbp),%rdx
   2fcb4:	mov    %r14,%rdi
   2fcb7:	movslq %eax,%r12
   2fcba:	mov    -0x1f0(%rbp),%rax
   2fcc1:	mov    %rax,%rsi
   2fcc4:	call   1f6e0 <JS_FreeValue>
   2fcc9:	mov    -0x210(%rbp),%r10
   2fcd0:	mov    -0x230(%rbp),%r11
   2fcd7:	mov    %r14,%rdi
   2fcda:	mov    %r10,%rsi
   2fcdd:	mov    %r11,%rdx
   2fce0:	call   1f6e0 <JS_FreeValue>
   2fce5:	jmp    2a2c8 <JS_CallInternal+0x3a78>
   2fcea:	mov    0x10(%r14),%rdi
   2fcee:	mov    %rax,%rdx
   2fcf1:	mov    %rcx,-0x210(%rbp)
   2fcf8:	mov    %r8,-0x1f0(%rbp)
   2fcff:	call   1f560 <__JS_FreeValueRT>
   2fd04:	mov    -0x210(%rbp),%rcx
   2fd0b:	mov    -0x1f0(%rbp),%r8
   2fd12:	jmp    2ca03 <JS_CallInternal+0x61b3>
   2fd17:	mov    0x10(%r14),%rax
   2fd1b:	mov    0x4f0(%rax),%rax
   2fd22:	test   %rax,%rax
   2fd25:	je     30ca3 <JS_CallInternal+0xa453>
   2fd2b:	testb  $0x1,0x3c(%rax)
   2fd2f:	je     30ca3 <JS_CallInternal+0xa453>
   2fd35:	mov    %r12d,%esi
   2fd38:	mov    %r14,%rdi
   2fd3b:	mov    %r13,-0x1f0(%rbp)
   2fd42:	call   37da0 <JS_ThrowReferenceErrorNotDefined>
   2fd47:	cmp    $0xf2,%r12d
   2fd4e:	mov    -0x1f0(%rbp),%r10
   2fd55:	jle    275b0 <JS_CallInternal+0xd60>
   2fd5b:	mov    0x10(%r14),%rdi
   2fd5f:	mov    %r12d,%esi
   2fd62:	call   1b870 <JS_FreeAtom.part.0.isra.0>
   2fd67:	mov    -0x1f0(%rbp),%r10
   2fd6e:	jmp    275b0 <JS_CallInternal+0xd60>
   2fd73:	nopl   0x0(%rax,%rax,1)
   2fd78:	mov    0x10(%r14),%rdi
   2fd7c:	mov    %rax,%rdx
   2fd7f:	mov    %rcx,%rsi
   2fd82:	mov    %r11,-0x1f0(%rbp)
   2fd89:	call   1f560 <__JS_FreeValueRT>
   2fd8e:	mov    -0x1f0(%rbp),%r11
   2fd95:	jmp    2ac45 <JS_CallInternal+0x43f5>
   2fd9a:	mov    0x10(%r14),%rdi
   2fd9e:	mov    %rax,%rdx
   2fda1:	mov    %rcx,%rsi
   2fda4:	call   1f560 <__JS_FreeValueRT>
   2fda9:	jmp    2ab26 <JS_CallInternal+0x42d6>
   2fdae:	mov    0x10(%r14),%rdi
   2fdb2:	mov    %rax,%rdx
   2fdb5:	mov    %rcx,%rsi
   2fdb8:	call   1f560 <__JS_FreeValueRT>
   2fdbd:	jmp    2ab45 <JS_CallInternal+0x42f5>
   2fdc2:	mov    0x10(%r14),%rdi
   2fdc6:	mov    %rax,%rdx
   2fdc9:	mov    %rcx,%rsi
   2fdcc:	mov    %r10,-0x210(%rbp)
   2fdd3:	call   1f560 <__JS_FreeValueRT>
   2fdd8:	mov    -0x210(%rbp),%r10
   2fddf:	jmp    2ab09 <JS_CallInternal+0x42b9>
   2fde4:	mov    %r13,%r10
   2fde7:	jmp    275b0 <JS_CallInternal+0xd60>
   2fdec:	mov    %r14,%rdi
   2fdef:	mov    %r10,-0x1f0(%rbp)
   2fdf6:	call   38020 <__js_poll_interrupts>
   2fdfb:	mov    -0x1f0(%rbp),%r10
   2fe02:	test   %eax,%eax
   2fe04:	je     2bad6 <JS_CallInternal+0x5286>
   2fe0a:	jmp    275b0 <JS_CallInternal+0xd60>
   2fe0f:	cmp    $0x8,%esi
   2fe12:	je     31372 <JS_CallInternal+0xab22>
   2fe18:	cmp    $0x8,%ecx
   2fe1b:	jne    2fe25 <JS_CallInternal+0x95d5>
   2fe1d:	test   %esi,%esi
   2fe1f:	je     30f55 <JS_CallInternal+0xa705>
   2fe25:	mov    -0x160(%rbp),%rax
   2fe2c:	mov    %r12d,%edx
   2fe2f:	mov    %rbx,%rsi
   2fe32:	mov    %r14,%rdi
   2fe35:	mov    %r13,0x30(%rax)
   2fe39:	call   5f0f0 <js_relational_slow>
   2fe3e:	test   %eax,%eax
   2fe40:	jne    3190d <JS_CallInternal+0xb0bd>
   2fe46:	sub    $0x10,%rbx
   2fe4a:	jmp    29cd3 <JS_CallInternal+0x3483>
   2fe4f:	mov    -0x160(%rbp),%rax
   2fe56:	mov    %r12d,%edx
   2fe59:	mov    %rbx,%rsi
   2fe5c:	mov    %r14,%rdi
   2fe5f:	mov    %r13,0x30(%rax)
   2fe63:	call   553f0 <js_binary_logic_slow>
   2fe68:	test   %eax,%eax
   2fe6a:	jne    31bc0 <JS_CallInternal+0xb370>
   2fe70:	sub    $0x10,%rbx
   2fe74:	jmp    2a7d3 <JS_CallInternal+0x3f83>
   2fe79:	lea    0xb0f68(%rip),%rsi        # e0de8 <_IO_stdin_used+0x3de8>
   2fe80:	mov    %r14,%rdi
   2fe83:	xor    %eax,%eax
   2fe85:	mov    %r10,-0x1f0(%rbp)
   2fe8c:	call   37c60 <JS_ThrowReferenceError>
   2fe91:	mov    -0x1f0(%rbp),%r10
   2fe98:	jmp    275b0 <JS_CallInternal+0xd60>
   2fe9d:	mov    0x10(%r14),%rdi
   2fea1:	mov    %rax,%rdx
   2fea4:	mov    %rcx,%rsi
   2fea7:	mov    %r8,-0x1f0(%rbp)
   2feae:	call   1f560 <__JS_FreeValueRT>
   2feb3:	mov    -0x1f0(%rbp),%r8
   2feba:	jmp    2b003 <JS_CallInternal+0x47b3>
   2febf:	mov    0x10(%r14),%rdi
   2fec3:	mov    %rax,%rdx
   2fec6:	mov    %rcx,%rsi
   2fec9:	mov    %r8,-0x1f0(%rbp)
   2fed0:	call   1f560 <__JS_FreeValueRT>
   2fed5:	mov    -0x1f0(%rbp),%r8
   2fedc:	jmp    2b021 <JS_CallInternal+0x47d1>
   2fee1:	add    $0x10,%rbx
   2fee5:	jmp    275b0 <JS_CallInternal+0xd60>
   2feea:	mov    -0x150(%rbp),%rax
   2fef1:	lea    0xad5c5(%rip),%rdx        # dd4bd <_IO_stdin_used+0x4bd>
   2fef8:	mov    0x30(%rax),%rax
   2fefc:	mov    0x4(%rax,%rcx,8),%eax
   2ff00:	test   %eax,%eax
   2ff02:	jne    30f80 <JS_CallInternal+0xa730>
   2ff08:	lea    0xad60a(%rip),%rsi        # dd519 <_IO_stdin_used+0x519>
   2ff0f:	mov    %r14,%rdi
   2ff12:	xor    %eax,%eax
   2ff14:	mov    %r10,-0x1f0(%rbp)
   2ff1b:	call   37c60 <JS_ThrowReferenceError>
   2ff20:	mov    -0x1f0(%rbp),%r10
   2ff27:	jmp    275b0 <JS_CallInternal+0xd60>
   2ff2c:	mov    0x10(%r14),%rdi
   2ff30:	mov    %rax,%rdx
   2ff33:	mov    %rcx,%rsi
   2ff36:	call   1f560 <__JS_FreeValueRT>
   2ff3b:	jmp    2cff4 <JS_CallInternal+0x67a4>
   2ff40:	movl   $0xffffffff,-0x134(%rbp)
   2ff4a:	mov    0x8(%r12),%rsi
   2ff4f:	cmp    $0xfffffff6,%esi
   2ff52:	ja     30c98 <JS_CallInternal+0xa448>
   2ff58:	movq   $0x0,(%r12)
   2ff60:	movq   $0x3,0x8(%r12)
   2ff69:	jmp    275b0 <JS_CallInternal+0xd60>
   2ff6e:	mov    $0x1,%edx
   2ff73:	mov    $0x3,%esi
   2ff78:	xor    %edi,%edi
   2ff7a:	jmp    2c5af <JS_CallInternal+0x5d5f>
   2ff7f:	lea    0xad537(%rip),%rdx        # dd4bd <_IO_stdin_used+0x4bd>
   2ff86:	test   %r12d,%r12d
   2ff89:	jne    31141 <JS_CallInternal+0xa8f1>
   2ff8f:	lea    0xad583(%rip),%rsi        # dd519 <_IO_stdin_used+0x519>
   2ff96:	mov    %r14,%rdi
   2ff99:	xor    %eax,%eax
   2ff9b:	mov    %r10,-0x1f0(%rbp)
   2ffa2:	call   37c60 <JS_ThrowReferenceError>
   2ffa7:	mov    -0x1f0(%rbp),%r10
   2ffae:	jmp    275b0 <JS_CallInternal+0xd60>
   2ffb3:	lea    0xb0e56(%rip),%rsi        # e0e10 <_IO_stdin_used+0x3e10>
   2ffba:	mov    %r14,%rdi
   2ffbd:	xor    %eax,%eax
   2ffbf:	mov    %r13,-0x1f0(%rbp)
   2ffc6:	call   35d70 <JS_ThrowTypeError>
   2ffcb:	mov    -0x1f0(%rbp),%r10
   2ffd2:	jmp    275b0 <JS_CallInternal+0xd60>
   2ffd7:	test   %eax,%eax
   2ffd9:	je     275b0 <JS_CallInternal+0xd60>
   2ffdf:	mov    0x10(%r14),%rax
   2ffe3:	xor    %r8d,%r8d
   2ffe6:	mov    0x4d8(%rax),%rcx
   2ffed:	mov    0x4e0(%rax),%rdx
   2fff4:	mov    %r8,0x4d8(%rax)
   2fffb:	movq   $0x4,0x4e0(%rax)
   30006:	mov    %rcx,%rdi
   30009:	mov    %rdx,%rsi
   3000c:	mov    %rcx,%r12
   3000f:	mov    %rdx,%r13
   30012:	call   19d30 <is_backtrace_needed.isra.0>
   30017:	test   %eax,%eax
   30019:	jne    31beb <JS_CallInternal+0xb39b>
   3001f:	mov    %r13,%rdx
   30022:	mov    %r12,%rsi
   30025:	mov    %r14,%rdi
   30028:	mov    %r10,-0x1f0(%rbp)
   3002f:	call   25f70 <JS_Throw>
   30034:	mov    -0x1f0(%rbp),%r13
   3003b:	jmp    275d5 <JS_CallInternal+0xd85>
   30040:	jbe    2ae78 <JS_CallInternal+0x4628>
   30046:	mov    -0x198(%rbp),%rcx
   3004d:	mov    -0x1f0(%rbp),%rdx
   30054:	mov    %r10,-0x248(%rbp)
   3005b:	mov    %r11,%rsi
   3005e:	mov    -0x210(%rbp),%rax
   30065:	mov    -0x230(%rbp),%r9
   3006c:	mov    %r14,%rdi
   3006f:	mov    %rcx,-0x130(%rbp)
   30076:	mov    -0x188(%rbp),%rcx
   3007d:	mov    %rcx,-0x128(%rbp)
   30084:	lea    -0x130(%rbp),%rcx
   3008b:	push   %rcx
   3008c:	mov    %rdx,%rcx
   3008f:	mov    %rax,%rdx
   30092:	push   %r12
   30094:	mov    %r8,-0x240(%rbp)
   3009b:	mov    %r11,-0x238(%rbp)
   300a2:	call   4d0e0 <ctor_ext_try>
   300a7:	mov    -0x130(%rbp),%rcx
   300ae:	mov    -0x248(%rbp),%r10
   300b5:	mov    -0x240(%rbp),%r8
   300bc:	mov    %rcx,-0x198(%rbp)
   300c3:	mov    -0x128(%rbp),%rcx
   300ca:	mov    %rcx,-0x188(%rbp)
   300d1:	pop    %r11
   300d3:	mov    -0x238(%rbp),%r11
   300da:	pop    %rdx
   300db:	jmp    2ae74 <JS_CallInternal+0x4624>
   300e0:	mov    -0x160(%rbp),%rax
   300e7:	mov    %r12d,%edx
   300ea:	mov    %rbx,%rsi
   300ed:	mov    %r14,%rdi
   300f0:	mov    %r13,0x30(%rax)
   300f4:	call   553f0 <js_binary_logic_slow>
   300f9:	test   %eax,%eax
   300fb:	jne    31c19 <JS_CallInternal+0xb3c9>
   30101:	sub    $0x10,%rbx
   30105:	jmp    2b894 <JS_CallInternal+0x5044>
   3010a:	cmp    $0xfffffffa,%eax
   3010d:	jge    30bf1 <JS_CallInternal+0xa3a1>
   30113:	cmp    $0xfffffff8,%eax
   30116:	jge    2e73e <JS_CallInternal+0x7eee>
   3011c:	sub    $0x2,%edx
   3011f:	cmp    $0x1,%edx
   30122:	ja     2e6d1 <JS_CallInternal+0x7e81>
   30128:	lea    0xad489(%rip),%rsi        # dd5b8 <_IO_stdin_used+0x5b8>
   3012f:	mov    %r14,%rdi
   30132:	xor    %eax,%eax
   30134:	call   35d70 <JS_ThrowTypeError>
   30139:	mov    %r13,%r10
   3013c:	jmp    275b0 <JS_CallInternal+0xd60>
   30141:	sub    $0x10,%rbx
   30145:	jmp    275b0 <JS_CallInternal+0xd60>
   3014a:	mov    -0x150(%rbp),%rsi
   30151:	movzwl %cx,%edx
   30154:	xor    %ecx,%ecx
   30156:	mov    %r14,%rdi
   30159:	mov    %r10,-0x1f0(%rbp)
   30160:	call   37e00 <JS_ThrowReferenceErrorUninitialized2.isra.0>
   30165:	mov    -0x1f0(%rbp),%r10
   3016c:	jmp    275b0 <JS_CallInternal+0xd60>
   30171:	mov    -0x160(%rbp),%rax
   30178:	mov    %r12d,%edx
   3017b:	mov    %rbx,%rsi
   3017e:	mov    %r14,%rdi
   30181:	mov    %r13,0x30(%rax)
   30185:	call   553f0 <js_binary_logic_slow>
   3018a:	test   %eax,%eax
   3018c:	jne    31a73 <JS_CallInternal+0xb223>
   30192:	sub    $0x10,%rbx
   30196:	jmp    2c21d <JS_CallInternal+0x59cd>
   3019b:	mov    -0x150(%rbp),%rsi
   301a2:	mov    -0x180(%rbp),%rdi
   301a9:	movzwl %cx,%edx
   301ac:	xor    %ecx,%ecx
   301ae:	mov    %r10,-0x1f0(%rbp)
   301b5:	call   37e00 <JS_ThrowReferenceErrorUninitialized2.isra.0>
   301ba:	mov    -0x1f0(%rbp),%r10
   301c1:	jmp    275b0 <JS_CallInternal+0xd60>
   301c6:	mov    -0x150(%rbp),%rsi
   301cd:	movzwl %cx,%edx
   301d0:	xor    %ecx,%ecx
   301d2:	mov    %r14,%rdi
   301d5:	mov    %r10,-0x1f0(%rbp)
   301dc:	call   37e00 <JS_ThrowReferenceErrorUninitialized2.isra.0>
   301e1:	mov    -0x1f0(%rbp),%r10
   301e8:	jmp    275b0 <JS_CallInternal+0xd60>
   301ed:	mov    0x10(%r14),%rdi
   301f1:	mov    %rcx,%rsi
   301f4:	call   1f560 <__JS_FreeValueRT>
   301f9:	jmp    2cf94 <JS_CallInternal+0x6744>
   301fe:	mov    %r14,%rdi
   30201:	mov    %r10,-0x1f0(%rbp)
   30208:	call   38020 <__js_poll_interrupts>
   3020d:	mov    -0x1f0(%rbp),%r10
   30214:	test   %eax,%eax
   30216:	je     2c916 <JS_CallInternal+0x60c6>
   3021c:	jmp    275b0 <JS_CallInternal+0xd60>
   30221:	mov    %r13,%r10
   30224:	jmp    275b0 <JS_CallInternal+0xd60>
   30229:	mov    %r13,%r10
   3022c:	jmp    275b0 <JS_CallInternal+0xd60>
   30231:	mov    0x10(%r14),%rdi
   30235:	mov    %rax,%rdx
   30238:	mov    %rcx,%rsi
   3023b:	mov    %r11,-0x220(%rbp)
   30242:	call   1f560 <__JS_FreeValueRT>
   30247:	mov    -0x220(%rbp),%r11
   3024e:	jmp    29999 <JS_CallInternal+0x3149>
   30253:	mov    0x10(%r14),%rdi
   30257:	mov    %rax,%rdx
   3025a:	mov    %rcx,%rsi
   3025d:	call   1f560 <__JS_FreeValueRT>
   30262:	jmp    299b6 <JS_CallInternal+0x3166>
   30267:	cmp    $0x8,%esi
   3026a:	je     31527 <JS_CallInternal+0xacd7>
   30270:	cmp    $0x8,%ecx
   30273:	jne    3027d <JS_CallInternal+0x9a2d>
   30275:	test   %esi,%esi
   30277:	je     3155f <JS_CallInternal+0xad0f>
   3027d:	mov    -0x160(%rbp),%rax
   30284:	mov    %r12d,%edx
   30287:	mov    %rbx,%rsi
   3028a:	mov    %r14,%rdi
   3028d:	mov    %r13,0x30(%rax)
   30291:	call   5f0f0 <js_relational_slow>
   30296:	test   %eax,%eax
   30298:	jne    3195c <JS_CallInternal+0xb10c>
   3029e:	sub    $0x10,%rbx
   302a2:	jmp    2a419 <JS_CallInternal+0x3bc9>
   302a7:	pxor   %xmm0,%xmm0
   302ab:	mov    $0x8,%eax
   302b0:	cvtsi2sd %rdx,%xmm0
   302b5:	movsd  %xmm0,(%r12)
   302bb:	jmp    2bcef <JS_CallInternal+0x549f>
   302c0:	mov    -0x160(%rbp),%rax
   302c7:	mov    %r12d,%edx
   302ca:	mov    %rbx,%rsi
   302cd:	mov    %r14,%rdi
   302d0:	mov    %r13,0x30(%rax)
   302d4:	call   553f0 <js_binary_logic_slow>
   302d9:	test   %eax,%eax
   302db:	jne    31bc8 <JS_CallInternal+0xb378>
   302e1:	sub    $0x10,%rbx
   302e5:	jmp    2a5ad <JS_CallInternal+0x3d5d>
   302ea:	mov    %r14,%rdi
   302ed:	mov    %r10,-0x1f0(%rbp)
   302f4:	call   38020 <__js_poll_interrupts>
   302f9:	mov    -0x1f0(%rbp),%r10
   30300:	test   %eax,%eax
   30302:	je     2a847 <JS_CallInternal+0x3ff7>
   30308:	jmp    275b0 <JS_CallInternal+0xd60>
   3030d:	mov    0x10(%r14),%rdi
   30311:	mov    %r12,%rdx
   30314:	mov    %rcx,%rsi
   30317:	mov    %r8d,-0x1f0(%rbp)
   3031e:	call   1f560 <__JS_FreeValueRT>
   30323:	mov    -0x1f0(%rbp),%r8d
   3032a:	jmp    2a214 <JS_CallInternal+0x39c4>
   3032f:	mov    -0x1f0(%rbp),%rdx
   30336:	mov    0x10(%r14),%rdi
   3033a:	mov    %r12,%rsi
   3033d:	mov    %ecx,-0x220(%rbp)
   30343:	call   1f560 <__JS_FreeValueRT>
   30348:	mov    -0x220(%rbp),%ecx
   3034e:	jmp    27d73 <JS_CallInternal+0x1523>
   30353:	cmp    $0x8,%edx
   30356:	je     3111b <JS_CallInternal+0xa8cb>
   3035c:	cmp    $0xffffffff,%edx
   3035f:	je     310c1 <JS_CallInternal+0xa871>
   30365:	lea    -0x2(%rdx),%eax
   30368:	cmp    $0x1,%eax
   3036b:	jbe    31090 <JS_CallInternal+0xa840>
   30371:	cmp    $0xfffffff9,%edx
   30374:	jne    2e920 <JS_CallInternal+0x80d0>
   3037a:	cmp    $0xfffffff9,%ecx
   3037d:	jne    2e920 <JS_CallInternal+0x80d0>
   30383:	mov    %r8,%rsi
   30386:	mov    %r8,-0x210(%rbp)
   3038d:	mov    %rdi,-0x1f0(%rbp)
   30394:	mov    %rcx,-0x220(%rbp)
   3039b:	mov    %rdx,-0x230(%rbp)
   303a2:	call   1a070 <js_string_eq.isra.0>
   303a7:	mov    -0x230(%rbp),%rdx
   303ae:	mov    %r14,%rdi
   303b1:	mov    %eax,%r12d
   303b4:	mov    -0x1f0(%rbp),%rax
   303bb:	mov    %rax,%rsi
   303be:	call   1f6e0 <JS_FreeValue>
   303c3:	mov    -0x210(%rbp),%r8
   303ca:	mov    -0x220(%rbp),%r9
   303d1:	mov    %r14,%rdi
   303d4:	mov    %r8,%rsi
   303d7:	mov    %r9,%rdx
   303da:	call   1f6e0 <JS_FreeValue>
   303df:	jmp    2a318 <JS_CallInternal+0x3ac8>
   303e4:	nopl   0x0(%rax)
   303e8:	mov    0x10(%r14),%rdi
   303ec:	mov    %r12,%rdx
   303ef:	mov    %rax,-0x210(%rbp)
   303f6:	mov    %rcx,-0x1f0(%rbp)
   303fd:	call   1f560 <__JS_FreeValueRT>
   30402:	mov    -0x210(%rbp),%rax
   30409:	mov    -0x1f0(%rbp),%rcx
   30410:	jmp    29e10 <JS_CallInternal+0x35c0>
   30415:	pxor   %xmm0,%xmm0
   30419:	movq   $0x8,-0x18(%rbx)
   30421:	cvtsi2sd %rcx,%xmm0
   30426:	movsd  %xmm0,-0x20(%rbx)
   3042b:	jmp    2a8d8 <JS_CallInternal+0x4088>
   30430:	cmp    $0x8,%esi
   30433:	je     31401 <JS_CallInternal+0xabb1>
   30439:	cmp    $0x8,%ecx
   3043c:	je     313d6 <JS_CallInternal+0xab86>
   30442:	lea    0x7(%rsi),%edi
   30445:	cmp    $0x1,%edi
   30448:	jbe    31395 <JS_CallInternal+0xab45>
   3044e:	mov    -0x160(%rbp),%rax
   30455:	mov    %rbx,%rsi
   30458:	mov    %r14,%rdi
   3045b:	mov    %r13,0x30(%rax)
   3045f:	call   59c20 <js_add_slow>
   30464:	test   %eax,%eax
   30466:	je     2a8d8 <JS_CallInternal+0x4088>
   3046c:	mov    %r13,%r10
   3046f:	jmp    275b0 <JS_CallInternal+0xd60>
   30474:	nopl   0x0(%rax)
   30478:	cmp    $0x8,%eax
   3047b:	je     31073 <JS_CallInternal+0xa823>
   30481:	cmp    $0xfffffff9,%eax
   30484:	je     30bfe <JS_CallInternal+0xa3ae>
   3048a:	mov    -0x160(%rbp),%rsi
   30491:	mov    %r10,0x30(%rsi)
   30495:	mov    (%r12),%rsi
   30499:	cmp    $0xfffffff6,%eax
   3049c:	ja     30c16 <JS_CallInternal+0xa3c6>
   304a2:	mov    %rsi,-0xb0(%rbp)
   304a9:	mov    %r14,%rdi
   304ac:	sub    $0x10,%rbx
   304b0:	lea    -0x90(%rbp),%rsi
   304b7:	mov    %r10,-0x1f0(%rbp)
   304be:	mov    %rcx,-0xa0(%rbp)
   304c5:	mov    %rdx,-0x98(%rbp)
   304cc:	mov    %rax,-0xa8(%rbp)
   304d3:	call   59c20 <js_add_slow>
   304d8:	mov    -0x1f0(%rbp),%r10
   304df:	test   %eax,%eax
   304e1:	jne    275b0 <JS_CallInternal+0xd60>
   304e7:	mov    -0xb0(%rbp),%rdx
   304ee:	mov    (%r12),%rcx
   304f2:	mov    0x8(%r12),%rax
   304f7:	mov    %rdx,(%r12)
   304fb:	mov    -0xa8(%rbp),%rdx
   30502:	mov    %rdx,0x8(%r12)
   30507:	cmp    $0xfffffff6,%eax
   3050a:	jbe    2bcf8 <JS_CallInternal+0x54a8>
   30510:	mov    -0x4(%rcx),%edx
   30513:	sub    $0x1,%edx
   30516:	mov    %edx,-0x4(%rcx)
   30519:	test   %edx,%edx
   3051b:	jg     2bcf8 <JS_CallInternal+0x54a8>
   30521:	mov    0x10(%r14),%rdi
   30525:	mov    %rax,%rdx
   30528:	mov    %rcx,%rsi
   3052b:	call   1f560 <__JS_FreeValueRT>
   30530:	jmp    2bcf8 <JS_CallInternal+0x54a8>
   30535:	nopl   (%rax)
   30538:	mov    0x10(%r14),%rdi
   3053c:	mov    %rax,%rdx
   3053f:	mov    %rcx,%rsi
   30542:	mov    %r11,-0x1f0(%rbp)
   30549:	call   1f560 <__JS_FreeValueRT>
   3054e:	mov    -0x1f0(%rbp),%r11
   30555:	jmp    2ac62 <JS_CallInternal+0x4412>
   3055a:	cmp    $0x8,%esi
   3055d:	je     315d2 <JS_CallInternal+0xad82>
   30563:	cmp    $0x8,%ecx
   30566:	jne    30570 <JS_CallInternal+0x9d20>
   30568:	test   %esi,%esi
   3056a:	je     314ae <JS_CallInternal+0xac5e>
   30570:	mov    -0x160(%rbp),%rax
   30577:	mov    %r12d,%edx
   3057a:	mov    %rbx,%rsi
   3057d:	mov    %r14,%rdi
   30580:	mov    %r13,0x30(%rax)
   30584:	call   5f0f0 <js_relational_slow>
   30589:	test   %eax,%eax
   3058b:	jne    31915 <JS_CallInternal+0xb0c5>
   30591:	sub    $0x10,%rbx
   30595:	jmp    29c8b <JS_CallInternal+0x343b>
   3059a:	mov    -0x160(%rbp),%rax
   305a1:	mov    %r12d,%edx
   305a4:	mov    %rbx,%rsi
   305a7:	mov    %r14,%rdi
   305aa:	mov    %r13,0x30(%rax)
   305ae:	call   553f0 <js_binary_logic_slow>
   305b3:	test   %eax,%eax
   305b5:	jne    31ac2 <JS_CallInternal+0xb272>
   305bb:	sub    $0x10,%rbx
   305bf:	jmp    2b8d1 <JS_CallInternal+0x5081>
   305c4:	cmp    $0x8,%r12d
   305c8:	je     31740 <JS_CallInternal+0xaef0>
   305ce:	cmp    $0xffffffff,%r12d
   305d2:	je     316f8 <JS_CallInternal+0xaea8>
   305d8:	lea    -0x2(%r12),%eax
   305dd:	cmp    $0x1,%eax
   305e0:	jbe    31936 <JS_CallInternal+0xb0e6>
   305e6:	cmp    $0xfffffff9,%r12d
   305ea:	jne    3169e <JS_CallInternal+0xae4e>
   305f0:	cmp    $0xfffffff9,%r8d
   305f4:	jne    3169e <JS_CallInternal+0xae4e>
   305fa:	mov    %r10,%rsi
   305fd:	mov    %rdx,%rdi
   30600:	mov    %r10,-0x220(%rbp)
   30607:	mov    %r8,-0x230(%rbp)
   3060e:	mov    %rdx,-0x210(%rbp)
   30615:	call   1a070 <js_string_eq.isra.0>
   3061a:	mov    %r12,%rdx
   3061d:	mov    %r14,%rdi
   30620:	mov    %eax,-0x1f0(%rbp)
   30626:	mov    -0x210(%rbp),%rax
   3062d:	mov    %rax,%rsi
   30630:	call   1f6e0 <JS_FreeValue>
   30635:	mov    -0x220(%rbp),%r10
   3063c:	mov    -0x230(%rbp),%r11
   30643:	mov    %r10,%rsi
   30646:	mov    %r11,%rdx
   30649:	mov    %r14,%rdi
   3064c:	call   1f6e0 <JS_FreeValue>
   30651:	mov    -0x1f0(%rbp),%eax
   30657:	xor    $0x1,%eax
   3065a:	cltq
   3065c:	jmp    2a36f <JS_CallInternal+0x3b1f>
   30661:	mov    0x10(%r14),%rdi
   30665:	mov    %rax,%rdx
   30668:	mov    %rcx,%rsi
   3066b:	call   1f560 <__JS_FreeValueRT>
   30670:	mov    -0x1f0(%rbp),%r8
   30677:	jmp    2afe6 <JS_CallInternal+0x4796>
   3067c:	pxor   %xmm0,%xmm0
   30680:	cvtsi2sd %rax,%xmm0
   30685:	movq   $0x8,-0x18(%rbx)
   3068d:	sub    $0x10,%rbx
   30691:	movsd  %xmm0,-0x10(%rbx)
   30696:	jmp    2bc8b <JS_CallInternal+0x543b>
   3069b:	cmp    $0x8,%edx
   3069e:	je     314ed <JS_CallInternal+0xac9d>
   306a4:	cmp    $0x8,%eax
   306a7:	jne    2bbab <JS_CallInternal+0x535b>
   306ad:	test   %edx,%edx
   306af:	jne    2bbab <JS_CallInternal+0x535b>
   306b5:	pxor   %xmm1,%xmm1
   306b9:	cvtsi2sd %esi,%xmm1
   306bd:	movq   %rcx,%xmm0
   306c2:	mulsd  %xmm1,%xmm0
   306c6:	jmp    30685 <JS_CallInternal+0x9e35>
   306c8:	mov    %r14,%rdi
   306cb:	mov    %r10,-0x1f0(%rbp)
   306d2:	call   38020 <__js_poll_interrupts>
   306d7:	mov    -0x1f0(%rbp),%r10
   306de:	test   %eax,%eax
   306e0:	je     2a87d <JS_CallInternal+0x402d>
   306e6:	jmp    275b0 <JS_CallInternal+0xd60>
   306eb:	mov    %r13,%r10
   306ee:	jmp    275b0 <JS_CallInternal+0xd60>
   306f3:	mov    0x10(%r14),%rdi
   306f7:	mov    %rax,%rdx
   306fa:	mov    %rcx,%rsi
   306fd:	mov    %r11,-0x220(%rbp)
   30704:	call   1f560 <__JS_FreeValueRT>
   30709:	mov    -0x220(%rbp),%r11
   30710:	jmp    29975 <JS_CallInternal+0x3125>
   30715:	or     %esi,%ecx
   30717:	jns    2bc78 <JS_CallInternal+0x5428>
   3071d:	movsd  0xba47b(%rip),%xmm0        # eaba0 <typed_array_size_log2+0x28>
   30725:	jmp    30685 <JS_CallInternal+0x9e35>
   3072a:	cmp    %rax,%r11
   3072d:	je     2e839 <JS_CallInternal+0x7fe9>
   30733:	mov    -0x1f0(%rbp),%rcx
   3073a:	mov    0xc(%rcx),%r12d
   3073e:	test   $0x2,%al
   30740:	je     2bf85 <JS_CallInternal+0x5735>
   30746:	and    $0xfffffffffffffffc,%rax
   3074a:	mov    0x10(%r14),%rdi
   3074e:	mov    %r12d,%ecx
   30751:	mov    %r10,-0x230(%rbp)
   30758:	mov    %rax,%rsi
   3075b:	mov    %r8,-0x220(%rbp)
   30762:	mov    %rdx,-0x210(%rbp)
   30769:	call   14a30 <rdi_poly_probe>
   3076e:	mov    -0x210(%rbp),%rdx
   30775:	mov    -0x220(%rbp),%r8
   3077c:	test   %rax,%rax
   3077f:	mov    -0x230(%rbp),%r10
   30786:	mov    %rax,%rcx
   30789:	je     2bf85 <JS_CallInternal+0x5735>
   3078f:	mov    0x8(%rcx),%r12
   30793:	mov    (%rax),%rax
   30796:	cmp    $0xfffffff6,%r12d
   3079a:	jbe    2c01b <JS_CallInternal+0x57cb>
   307a0:	addl   $0x1,-0x4(%rax)
   307a4:	jmp    2c01b <JS_CallInternal+0x57cb>
   307a9:	nopl   0x0(%rax)
   307b0:	jne    31964 <JS_CallInternal+0xb114>
   307b6:	mov    0x10(%r14),%rax
   307ba:	mov    0x4f0(%rax),%rax
   307c1:	test   %rax,%rax
   307c4:	je     2abd6 <JS_CallInternal+0x4386>
   307ca:	testb  $0x1,0x3c(%rax)
   307ce:	je     2abd6 <JS_CallInternal+0x4386>
   307d4:	mov    %r12d,%esi
   307d7:	mov    %r14,%rdi
   307da:	mov    %r13,-0x1f0(%rbp)
   307e1:	call   37da0 <JS_ThrowReferenceErrorNotDefined>
   307e6:	cmp    $0xf2,%r12d
   307ed:	mov    -0x1f0(%rbp),%r10
   307f4:	jle    275b0 <JS_CallInternal+0xd60>
   307fa:	mov    0x10(%r14),%rdi
   307fe:	mov    %r12d,%esi
   30801:	call   1b870 <JS_FreeAtom.part.0.isra.0>
   30806:	mov    -0x1f0(%rbp),%r10
   3080d:	jmp    275b0 <JS_CallInternal+0xd60>
   30812:	mov    %r13,%r10
   30815:	jmp    275b0 <JS_CallInternal+0xd60>
   3081a:	mov    %r13,%r10
   3081d:	jmp    2cd7e <JS_CallInternal+0x652e>
   30822:	mov    0x10(%r14),%rdi
   30826:	mov    %rcx,%rsi
   30829:	mov    %r11,-0x1f0(%rbp)
   30830:	call   1f560 <__JS_FreeValueRT>
   30835:	mov    -0x1f0(%rbp),%r11
   3083c:	jmp    2d1e0 <JS_CallInternal+0x6990>
   30841:	mov    %r13,%r10
   30844:	mov    %r11,%rbx
   30847:	jmp    275b0 <JS_CallInternal+0xd60>
   3084c:	jne    31b91 <JS_CallInternal+0xb341>
   30852:	mov    0x10(%r14),%rdi
   30856:	mov    0x4f0(%rdi),%rax
   3085d:	test   %rax,%rax
   30860:	je     30c1f <JS_CallInternal+0xa3cf>
   30866:	testb  $0x1,0x3c(%rax)
   3086a:	je     30c1f <JS_CallInternal+0xa3cf>
   30870:	mov    %r12d,%esi
   30873:	mov    %r14,%rdi
   30876:	mov    %r13,-0x1f0(%rbp)
   3087d:	call   37da0 <JS_ThrowReferenceErrorNotDefined>
   30882:	cmp    $0xf2,%r12d
   30889:	mov    -0x1f0(%rbp),%r10
   30890:	jle    275b0 <JS_CallInternal+0xd60>
   30896:	mov    0x10(%r14),%rdi
   3089a:	mov    %r12d,%esi
   3089d:	call   1b870 <JS_FreeAtom.part.0.isra.0>
   308a2:	mov    -0x1f0(%rbp),%r10
   308a9:	jmp    275b0 <JS_CallInternal+0xd60>
   308ae:	mov    0x10(%r14),%rdi
   308b2:	mov    %r11,%rdx
   308b5:	mov    %r12,%rsi
   308b8:	call   1f560 <__JS_FreeValueRT>
   308bd:	jmp    2d1fb <JS_CallInternal+0x69ab>
   308c2:	mov    0x10(%r14),%rdi
   308c6:	mov    %r9,%rdx
   308c9:	mov    %eax,-0x210(%rbp)
   308cf:	mov    %r8,-0x1f0(%rbp)
   308d6:	call   1f560 <__JS_FreeValueRT>
   308db:	mov    -0x210(%rbp),%eax
   308e1:	mov    -0x1f0(%rbp),%r8
   308e8:	jmp    29fcf <JS_CallInternal+0x377f>
   308ed:	movq   $0x0,(%rbx)
   308f4:	movq   $0x3,0x8(%rbx)
   308fc:	jmp    2ce7e <JS_CallInternal+0x662e>
   30901:	cmp    $0xf2,%edx
   30907:	jle    30938 <JS_CallInternal+0xa0e8>
   30909:	mov    0x10(%r14),%rdi
   3090d:	mov    0x448(%rdi),%rax
   30914:	mov    (%rax,%rdx,8),%rsi
   30918:	mov    -0x4(%rsi),%eax
   3091b:	sub    $0x1,%eax
   3091e:	mov    %eax,-0x4(%rsi)
   30921:	test   %eax,%eax
   30923:	jg     30938 <JS_CallInternal+0xa0e8>
   30925:	mov    %r10,-0x1f0(%rbp)
   3092c:	call   17160 <JS_FreeAtomStruct>
   30931:	mov    -0x1f0(%rbp),%r10
   30938:	lea    0xb03b9(%rip),%rsi        # e0cf8 <_IO_stdin_used+0x3cf8>
   3093f:	mov    %r14,%rdi
   30942:	xor    %eax,%eax
   30944:	mov    %r10,-0x1f0(%rbp)
   3094b:	call   35d70 <JS_ThrowTypeError>
   30950:	movq   $0x0,(%rbx)
   30957:	mov    -0x1f0(%rbp),%r10
   3095e:	movq   $0x6,0x8(%rbx)
   30966:	jmp    295be <JS_CallInternal+0x2d6e>
   3096b:	cmpw   $0x1,0x12(%rdx)
   30970:	jne    2c01b <JS_CallInternal+0x57cb>
   30976:	testb  $0x8,0x10(%rdx)
   3097a:	jne    2c01b <JS_CallInternal+0x57cb>
   30980:	cmpb   $0x0,0x10(%r11)
   30985:	je     2c01b <JS_CallInternal+0x57cb>
   3098b:	sar    $0x4,%rsi
   3098f:	mov    0x10(%r14),%rdi
   30993:	xor    %r9d,%r9d
   30996:	xor    %ecx,%ecx
   30998:	mov    %esi,%r8d
   3099b:	mov    -0x1f0(%rbp),%rsi
   309a2:	mov    %r11,%rdx
   309a5:	mov    %rax,-0x210(%rbp)
   309ac:	call   21c60 <rdi_update_method.isra.0>
   309b1:	mov    -0x210(%rbp),%rax
   309b8:	jmp    2c01b <JS_CallInternal+0x57cb>
   309bd:	nopl   (%rax)
   309c0:	mov    (%r9),%eax
   309c3:	and    $0x3ffffff,%eax
   309c8:	jne    2cb2a <JS_CallInternal+0x62da>
   309ce:	lea    0xac76f(%rip),%rcx        # dd144 <_IO_stdin_used+0x144>
   309d5:	mov    %r14,%rdi
   309d8:	xor    %eax,%eax
   309da:	lea    0xb0477(%rip),%rdx        # e0e58 <_IO_stdin_used+0x3e58>
   309e1:	call   35f80 <__JS_ThrowTypeErrorAtom>
   309e6:	jmp    2f869 <JS_CallInternal+0x9019>
   309eb:	nopl   0x0(%rax,%rax,1)
   309f0:	xchg   %rax,%rdx
   309f2:	mov    0x10(%r14),%rdi
   309f6:	mov    %rax,%rsi
   309f9:	call   1f560 <__JS_FreeValueRT>
   309fe:	jmp    27a9b <JS_CallInternal+0x124b>
   30a03:	mov    0x10(%r14),%rdi
   30a07:	lea    -0x80(%rbp),%rsi
   30a0b:	mov    %r12d,%edx
   30a0e:	mov    %r10,-0x1f0(%rbp)
   30a15:	call   19310 <JS_AtomGetStrRT.constprop.0>
   30a1a:	lea    0xacb38(%rip),%rsi        # dd559 <_IO_stdin_used+0x559>
   30a21:	mov    %r14,%rdi
   30a24:	mov    %rax,%rdx
   30a27:	xor    %eax,%eax
   30a29:	call   35d70 <JS_ThrowTypeError>
   30a2e:	mov    -0x1f0(%rbp),%r10
   30a35:	jmp    275b0 <JS_CallInternal+0xd60>
   30a3a:	mov    0x10(%r14),%rdi
   30a3e:	mov    %r12,%rsi
   30a41:	mov    %r8,%rdx
   30a44:	mov    %eax,-0x1f0(%rbp)
   30a4a:	call   1f560 <__JS_FreeValueRT>
   30a4f:	mov    -0x1f0(%rbp),%eax
   30a55:	jmp    29fea <JS_CallInternal+0x379a>
   30a5a:	mov    0x10(%r14),%rdi
   30a5e:	mov    %rax,%rdx
   30a61:	mov    %rcx,%rsi
   30a64:	call   1f560 <__JS_FreeValueRT>
   30a69:	jmp    27c31 <JS_CallInternal+0x13e1>
   30a6e:	mov    0x10(%r14),%rdi
   30a72:	mov    %rax,%rdx
   30a75:	mov    %rcx,%rsi
   30a78:	mov    %r10,-0x1f0(%rbp)
   30a7f:	call   1f560 <__JS_FreeValueRT>
   30a84:	mov    -0x1f0(%rbp),%r10
   30a8b:	jmp    276e6 <JS_CallInternal+0xe96>
   30a90:	mov    0x10(%r14),%rdi
   30a94:	mov    %rax,%rdx
   30a97:	mov    %rcx,%rsi
   30a9a:	mov    %r10,-0x1f0(%rbp)
   30aa1:	call   1f560 <__JS_FreeValueRT>
   30aa6:	mov    -0x1f0(%rbp),%r10
   30aad:	jmp    277a2 <JS_CallInternal+0xf52>
   30ab2:	mov    %r13,%r10
   30ab5:	jmp    275b0 <JS_CallInternal+0xd60>
   30aba:	mov    0x10(%r14),%rdi
   30abe:	mov    %rsi,%rdx
   30ac1:	mov    %rcx,%rsi
   30ac4:	mov    %rax,-0x1f0(%rbp)
   30acb:	call   1f560 <__JS_FreeValueRT>
   30ad0:	mov    -0x1f0(%rbp),%rax
   30ad7:	jmp    2e1b8 <JS_CallInternal+0x7968>
   30adc:	movsd  -0x10(%rbx),%xmm0
   30ae1:	mov    0x30(%rcx),%rsi
   30ae5:	mov    %eax,%eax
   30ae7:	movsd  %xmm0,(%rsi,%rax,8)
   30aec:	jmp    2c2fc <JS_CallInternal+0x5aac>
   30af1:	mov    -0x1a8(%rbp),%eax
   30af7:	sub    $0x2,%eax
   30afa:	cmp    $0x1,%eax
   30afd:	ja     315f5 <JS_CallInternal+0xada5>
   30b03:	mov    0x188(%r14),%rax
   30b0a:	mov    0x180(%r14),%rdx
   30b11:	cmp    $0xfffffff6,%eax
   30b14:	jbe    29abb <JS_CallInternal+0x326b>
   30b1a:	addl   $0x1,-0x4(%rdx)
   30b1e:	jmp    29abb <JS_CallInternal+0x326b>
   30b23:	movsd  0xb294d(%rip),%xmm0        # e3478 <__PRETTY_FUNCTION__.0+0xb8>
   30b2b:	jmp    2de27 <JS_CallInternal+0x75d7>
   30b30:	mov    (%rcx),%ecx
   30b32:	and    $0x3ffffff,%ecx
   30b38:	jne    2a0b5 <JS_CallInternal+0x3865>
   30b3e:	xor    %ecx,%ecx
   30b40:	jmp    2a0cb <JS_CallInternal+0x387b>
   30b45:	jne    275b0 <JS_CallInternal+0xd60>
   30b4b:	mov    0x10(%r14),%rax
   30b4f:	mov    0x4f0(%rax),%rax
   30b56:	test   %rax,%rax
   30b59:	je     27734 <JS_CallInternal+0xee4>
   30b5f:	testb  $0x1,0x3c(%rax)
   30b63:	je     27734 <JS_CallInternal+0xee4>
   30b69:	mov    -0x230(%rbp),%esi
   30b6f:	mov    %r14,%rdi
   30b72:	mov    %r10,-0x1f0(%rbp)
   30b79:	call   37da0 <JS_ThrowReferenceErrorNotDefined>
   30b7e:	mov    -0x1f0(%rbp),%r10
   30b85:	jmp    275b0 <JS_CallInternal+0xd60>
   30b8a:	jne    275b0 <JS_CallInternal+0xd60>
   30b90:	mov    0x10(%r14),%rax
   30b94:	mov    0x4f0(%rax),%rax
   30b9b:	test   %rax,%rax
   30b9e:	je     31067 <JS_CallInternal+0xa817>
   30ba4:	testb  $0x1,0x3c(%rax)
   30ba8:	je     31067 <JS_CallInternal+0xa817>
   30bae:	mov    -0x230(%rbp),%esi
   30bb4:	mov    %r14,%rdi
   30bb7:	mov    %r10,-0x1f0(%rbp)
   30bbe:	call   37da0 <JS_ThrowReferenceErrorNotDefined>
   30bc3:	mov    -0x1f0(%rbp),%r10
   30bca:	jmp    275b0 <JS_CallInternal+0xd60>
   30bcf:	mov    -0x158(%rbp),%rdi
   30bd6:	mov    %r12,%rsi
   30bd9:	mov    %r10,-0x1f0(%rbp)
   30be0:	call   23f80 <free_var_ref>
   30be5:	mov    -0x1f0(%rbp),%r10
   30bec:	jmp    275a7 <JS_CallInternal+0xd57>
   30bf1:	test   %eax,%eax
   30bf3:	jne    3011c <JS_CallInternal+0x98cc>
   30bf9:	jmp    2e73e <JS_CallInternal+0x7eee>
   30bfe:	cmp    $0xfffffff9,%edx
   30c01:	je     31aca <JS_CallInternal+0xb27a>
   30c07:	mov    -0x160(%rbp),%rsi
   30c0e:	mov    %r10,0x30(%rsi)
   30c12:	mov    (%r12),%rsi
   30c16:	addl   $0x1,-0x4(%rsi)
   30c1a:	jmp    304a2 <JS_CallInternal+0x9c52>
   30c1f:	cmp    $0xf2,%r12d
   30c26:	jg     311ec <JS_CallInternal+0xa99c>
   30c2c:	xor    %eax,%eax
   30c2e:	mov    $0x3,%ecx
   30c33:	jmp    2d12c <JS_CallInternal+0x68dc>
   30c38:	cmp    $0xf2,%edx
   30c3e:	jle    30938 <JS_CallInternal+0xa0e8>
   30c44:	xor    %eax,%eax
   30c46:	mov    0x10(%r14),%rdi
   30c4a:	mov    0x448(%rdi),%rcx
   30c51:	mov    (%rcx,%rdx,8),%rsi
   30c55:	mov    -0x4(%rsi),%ecx
   30c58:	lea    -0x1(%rcx),%edx
   30c5b:	mov    %edx,-0x4(%rsi)
   30c5e:	test   %edx,%edx
   30c60:	jg     30c83 <JS_CallInternal+0xa433>
   30c62:	mov    %rax,-0x210(%rbp)
   30c69:	mov    %r10,-0x1f0(%rbp)
   30c70:	call   17160 <JS_FreeAtomStruct>
   30c75:	mov    -0x210(%rbp),%rax
   30c7c:	mov    -0x1f0(%rbp),%r10
   30c83:	test   %rax,%rax
   30c86:	jne    29592 <JS_CallInternal+0x2d42>
   30c8c:	jmp    30938 <JS_CallInternal+0xa0e8>
   30c91:	nopl   0x0(%rax)
   30c98:	mov    $0xffffffff,%r8d
   30c9e:	jmp    2ed31 <JS_CallInternal+0x84e1>
   30ca3:	mov    0x188(%r14),%rdx
   30caa:	mov    0x180(%r14),%rax
   30cb1:	cmp    $0xfffffff6,%edx
   30cb4:	jbe    30cba <JS_CallInternal+0xa46a>
   30cb6:	addl   $0x1,-0x4(%rax)
   30cba:	mov    %rax,-0x30(%rbx)
   30cbe:	mov    %rdx,-0x28(%rbx)
   30cc2:	jmp    2aba9 <JS_CallInternal+0x4359>
   30cc7:	mov    0x10(%r14),%rdi
   30ccb:	mov    %r11,%rdx
   30cce:	mov    %r12,%rsi
   30cd1:	mov    %eax,-0x210(%rbp)
   30cd7:	mov    %r10,-0x1f0(%rbp)
   30cde:	call   1f560 <__JS_FreeValueRT>
   30ce3:	mov    -0x210(%rbp),%eax
   30ce9:	mov    -0x1f0(%rbp),%r10
   30cf0:	jmp    2e397 <JS_CallInternal+0x7b47>
   30cf5:	cmpw   $0x1,0x12(%rax)
   30cfa:	jne    2c0e2 <JS_CallInternal+0x5892>
   30d00:	testb  $0x8,0x10(%rax)
   30d04:	jne    2c0e2 <JS_CallInternal+0x5892>
   30d0a:	cmpb   $0x0,0x10(%rdi)
   30d0e:	je     2c0e2 <JS_CallInternal+0x5892>
   30d14:	mov    (%r11),%rsi
   30d17:	sar    $0x4,%rcx
   30d1b:	test   $0x1,%dil
   30d1f:	jne    125dd <JS_CallInternal.cold>
   30d25:	addl   $0x1,-0x4(%rdi)
   30d29:	mov    %rdi,(%r11)
   30d2c:	mov    %ecx,0x8(%r11)
   30d30:	test   %rsi,%rsi
   30d33:	je     2c0e2 <JS_CallInternal+0x5892>
   30d39:	mov    0x10(%r14),%rdi
   30d3d:	mov    %rdx,-0x1f0(%rbp)
   30d44:	call   211f0 <js_free_shape>
   30d49:	mov    -0x1f0(%rbp),%rdx
   30d50:	jmp    2c0e2 <JS_CallInternal+0x5892>
   30d55:	nopl   (%rax)
   30d58:	mov    0x10(%r14),%rdi
   30d5c:	mov    %esi,%edx
   30d5e:	lea    -0x80(%rbp),%rsi
   30d62:	mov    %r10,-0x1f0(%rbp)
   30d69:	call   19310 <JS_AtomGetStrRT.constprop.0>
   30d6e:	mov    -0x1f0(%rbp),%r10
   30d75:	mov    %rax,%rdx
   30d78:	jmp    29193 <JS_CallInternal+0x2943>
   30d7d:	cmpl   $0xfffffff6,-0x188(%rbp)
   30d84:	jbe    2efe7 <JS_CallInternal+0x8797>
   30d8a:	mov    -0x4(%rbx),%eax
   30d8d:	sub    $0x1,%eax
   30d90:	mov    %eax,-0x4(%rbx)
   30d93:	test   %eax,%eax
   30d95:	jg     2efe7 <JS_CallInternal+0x8797>
   30d9b:	mov    -0x188(%rbp),%rdx
   30da2:	mov    0x10(%r14),%rdi
   30da6:	mov    %rbx,%rsi
   30da9:	mov    %r10,-0x1f0(%rbp)
   30db0:	mov    %r8,-0x198(%rbp)
   30db7:	call   1f560 <__JS_FreeValueRT>
   30dbc:	mov    -0x198(%rbp),%r8
   30dc3:	mov    -0x1f0(%rbp),%r10
   30dca:	jmp    2efe7 <JS_CallInternal+0x8797>
   30dcf:	movslq -0x164(%rbp),%rsi
   30dd6:	mov    0x10(%r14),%rdi
   30dda:	mov    %rcx,-0x230(%rbp)
   30de1:	mov    %r10,-0x220(%rbp)
   30de8:	shl    $0x4,%rsi
   30dec:	mov    %rsi,-0x210(%rbp)
   30df3:	call   162a0 <__js_malloc>
   30df8:	mov    -0x178(%rbp),%r9
   30dff:	mov    -0x210(%rbp),%rsi
   30e06:	mov    %rax,%rdx
   30e09:	xor    %eax,%eax
   30e0b:	mov    -0x220(%rbp),%r10
   30e12:	mov    -0x230(%rbp),%rcx
   30e19:	test   %rdx,%rdx
   30e1c:	je     319ec <JS_CallInternal+0xb19c>
   30e22:	mov    0x8(%r9,%rax,1),%r8
   30e27:	mov    (%r9,%rax,1),%rdi
   30e2b:	cmp    $0xfffffff6,%r8d
   30e2f:	jbe    30e35 <JS_CallInternal+0xa5e5>
   30e31:	addl   $0x1,-0x4(%rdi)
   30e35:	mov    %rdi,(%rdx,%rax,1)
   30e39:	mov    %r8,0x8(%rdx,%rax,1)
   30e3e:	add    $0x10,%rax
   30e42:	cmp    %rsi,%rax
   30e45:	jne    30e22 <JS_CallInternal+0xa5d2>
   30e47:	mov    -0x164(%rbp),%eax
   30e4d:	mov    %rdx,0x30(%rcx)
   30e51:	mov    %eax,0x38(%rcx)
   30e54:	mov    %rcx,(%rbx)
   30e57:	mov    %r12,0x8(%rbx)
   30e5b:	jmp    296e4 <JS_CallInternal+0x2e94>
   30e60:	mov    -0x1f0(%rbp),%rax
   30e67:	mov    $0x6,%r8d
   30e6d:	xor    %ecx,%ecx
   30e6f:	mov    (%rax),%rdx
   30e72:	mov    $0x6,%eax
   30e77:	jmp    2cc75 <JS_CallInternal+0x6425>
   30e7c:	mov    0x10(%r14),%rdi
   30e80:	mov    %rax,%rdx
   30e83:	mov    %rcx,%rsi
   30e86:	mov    %r11,-0x1f0(%rbp)
   30e8d:	call   1f560 <__JS_FreeValueRT>
   30e92:	mov    -0x1f0(%rbp),%r11
   30e99:	jmp    29d97 <JS_CallInternal+0x3547>
   30e9e:	lea    0xafec3(%rip),%rsi        # e0d68 <_IO_stdin_used+0x3d68>
   30ea5:	mov    %r14,%rdi
   30ea8:	xor    %eax,%eax
   30eaa:	mov    %r13,-0x1f0(%rbp)
   30eb1:	call   35d70 <JS_ThrowTypeError>
   30eb6:	mov    -0x1f0(%rbp),%r10
   30ebd:	jmp    275b0 <JS_CallInternal+0xd60>
   30ec2:	movsd  0xb9cd6(%rip),%xmm0        # eaba0 <typed_array_size_log2+0x28>
   30eca:	jmp    2de27 <JS_CallInternal+0x75d7>
   30ecf:	mov    0x10(%r14),%rdi
   30ed3:	mov    %rax,%rdx
   30ed6:	mov    %rcx,%rsi
   30ed9:	call   1f560 <__JS_FreeValueRT>
   30ede:	jmp    2de63 <JS_CallInternal+0x7613>
   30ee3:	xor    %edi,%edi
   30ee5:	movq   $0x3,0x8(%rbx)
   30eed:	add    $0x10,%rbx
   30ef1:	mov    %rdi,-0x10(%rbx)
   30ef5:	jmp    294d2 <JS_CallInternal+0x2c82>
   30efa:	mov    0x10(%r14),%rdi
   30efe:	mov    %rax,%rdx
   30f01:	mov    %rcx,%rsi
   30f04:	call   1f560 <__JS_FreeValueRT>
   30f09:	jmp    2ddfd <JS_CallInternal+0x75ad>
   30f0e:	mov    0x10(%r14),%rdi
   30f12:	mov    %r8,%rsi
   30f15:	mov    %r13,%rdx
   30f18:	mov    %eax,-0x220(%rbp)
   30f1e:	mov    %r10,-0x210(%rbp)
   30f25:	call   1f560 <__JS_FreeValueRT>
   30f2a:	mov    -0x220(%rbp),%eax
   30f30:	mov    -0x210(%rbp),%r10
   30f37:	jmp    2d5a2 <JS_CallInternal+0x6d52>
   30f3c:	lea    0xafecd(%rip),%rsi        # e0e10 <_IO_stdin_used+0x3e10>
   30f43:	mov    %r14,%rdi
   30f46:	xor    %eax,%eax
   30f48:	call   35d70 <JS_ThrowTypeError>
   30f4d:	mov    %r13,%r10
   30f50:	jmp    275b0 <JS_CallInternal+0xd60>
   30f55:	pxor   %xmm0,%xmm0
   30f59:	cvtsi2sd %eax,%xmm0
   30f5d:	movq   %rdx,%xmm1
   30f62:	xor    %eax,%eax
   30f64:	comisd %xmm0,%xmm1
   30f68:	movq   $0x1,-0x18(%rbx)
   30f70:	setae  %al
   30f73:	sub    $0x10,%rbx
   30f77:	mov    %rax,-0x10(%rbx)
   30f7b:	jmp    29cd3 <JS_CallInternal+0x3483>
   30f80:	mov    0x10(%r14),%rdi
   30f84:	mov    %eax,%edx
   30f86:	lea    -0x80(%rbp),%rsi
   30f8a:	mov    %r10,-0x1f0(%rbp)
   30f91:	call   19310 <JS_AtomGetStrRT.constprop.0>
   30f96:	mov    -0x1f0(%rbp),%r10
   30f9d:	mov    %rax,%rdx
   30fa0:	jmp    2ff08 <JS_CallInternal+0x96b8>
   30fa5:	mov    -0x1f0(%rbp),%rbx
   30fac:	mov    %r13,%r10
   30faf:	jmp    275b0 <JS_CallInternal+0xd60>
   30fb4:	mov    -0x230(%rbp),%rdx
   30fbb:	mov    0x10(%r14),%rdi
   30fbf:	mov    %rbx,%rsi
   30fc2:	mov    %r8,-0x1f0(%rbp)
   30fc9:	call   1f560 <__JS_FreeValueRT>
   30fce:	mov    -0x1f0(%rbp),%r8
   30fd5:	jmp    2ea98 <JS_CallInternal+0x8248>
   30fda:	lea    0xac5b2(%rip),%rsi        # dd593 <_IO_stdin_used+0x593>
   30fe1:	mov    %r14,%rdi
   30fe4:	xor    %eax,%eax
   30fe6:	call   35d70 <JS_ThrowTypeError>
   30feb:	mov    %r13,%r10
   30fee:	jmp    275b0 <JS_CallInternal+0xd60>
   30ff3:	mov    %r13,%r10
   30ff6:	jmp    275b0 <JS_CallInternal+0xd60>
   30ffb:	mov    %r8,%r11
   30ffe:	mov    %rdx,%r12
   31001:	xor    %r8d,%r8d
   31004:	mov    %r10,%rdx
   31007:	mov    %r11,%rcx
   3100a:	mov    %r12,%rsi
   3100d:	mov    %r10,-0x220(%rbp)
   31014:	mov    %r11,-0x218(%rbp)
   3101b:	mov    %rdi,-0x210(%rbp)
   31022:	call   1cc20 <js_strict_eq2.isra.0>
   31027:	mov    -0x210(%rbp),%rsi
   3102e:	mov    %r12,%rdx
   31031:	mov    %r14,%rdi
   31034:	mov    %eax,-0x1f0(%rbp)
   3103a:	call   1f6e0 <JS_FreeValue>
   3103f:	mov    -0x220(%rbp),%r10
   31046:	mov    -0x218(%rbp),%r11
   3104d:	mov    %r14,%rdi
   31050:	mov    %r10,%rsi
   31053:	mov    %r11,%rdx
   31056:	call   1f6e0 <JS_FreeValue>
   3105b:	movslq -0x1f0(%rbp),%r12
   31062:	jmp    2a2c8 <JS_CallInternal+0x3a78>
   31067:	mov    $0x3,%eax
   3106c:	xor    %ecx,%ecx
   3106e:	jmp    27838 <JS_CallInternal+0xfe8>
   31073:	cmp    $0x8,%edx
   31076:	je     31a7b <JS_CallInternal+0xb22b>
   3107c:	mov    -0x160(%rbp),%rsi
   31083:	mov    %r10,0x30(%rsi)
   31087:	mov    (%r12),%rsi
   3108b:	jmp    304a2 <JS_CallInternal+0x9c52>
   31090:	lea    -0x2(%rcx),%eax
   31093:	cmp    $0x1,%eax
   31096:	jbe    31a9e <JS_CallInternal+0xb24e>
   3109c:	cmp    $0xffffffff,%ecx
   3109f:	jne    2e920 <JS_CallInternal+0x80d0>
   310a5:	movzbl 0x11(%r8),%r12d
   310aa:	mov    %r8,%rsi
   310ad:	mov    %rcx,%rdx
   310b0:	mov    %r14,%rdi
   310b3:	and    $0x1,%r12d
   310b7:	call   1f6e0 <JS_FreeValue>
   310bc:	jmp    2a318 <JS_CallInternal+0x3ac8>
   310c1:	lea    -0x2(%rcx),%eax
   310c4:	cmp    $0x1,%eax
   310c7:	jbe    31aa9 <JS_CallInternal+0xb259>
   310cd:	cmp    $0xffffffff,%ecx
   310d0:	jne    2e920 <JS_CallInternal+0x80d0>
   310d6:	cmp    %r8,%rdi
   310d9:	mov    %rdi,%rsi
   310dc:	mov    %r14,%rdi
   310df:	mov    %r8,-0x1f0(%rbp)
   310e6:	sete   %r12b
   310ea:	mov    %rcx,-0x210(%rbp)
   310f1:	call   1f6e0 <JS_FreeValue>
   310f6:	mov    -0x1f0(%rbp),%r8
   310fd:	mov    %r14,%rdi
   31100:	movzbl %r12b,%r12d
   31104:	mov    -0x210(%rbp),%r9
   3110b:	mov    %r8,%rsi
   3110e:	mov    %r9,%rdx
   31111:	call   1f6e0 <JS_FreeValue>
   31116:	jmp    2a318 <JS_CallInternal+0x3ac8>
   3111b:	test   %ecx,%ecx
   3111d:	jne    3116f <JS_CallInternal+0xa91f>
   3111f:	pxor   %xmm0,%xmm0
   31123:	movq   %rdi,%xmm4
   31128:	xor    %r12d,%r12d
   3112b:	cvtsi2sd %r8d,%xmm0
   31130:	ucomisd %xmm4,%xmm0
   31134:	setnp  %r12b
   31138:	cmovne %ecx,%r12d
   3113c:	jmp    2a318 <JS_CallInternal+0x3ac8>
   31141:	mov    0x10(%r14),%rdi
   31145:	mov    %r12d,%edx
   31148:	lea    -0x80(%rbp),%rsi
   3114c:	mov    %r10,-0x1f0(%rbp)
   31153:	call   19310 <JS_AtomGetStrRT.constprop.0>
   31158:	mov    -0x1f0(%rbp),%r10
   3115f:	mov    %rax,%rdx
   31162:	jmp    2ff8f <JS_CallInternal+0x973f>
   31167:	mov    %r13,%r10
   3116a:	jmp    275b0 <JS_CallInternal+0xd60>
   3116f:	cmp    $0x8,%ecx
   31172:	jne    2e920 <JS_CallInternal+0x80d0>
   31178:	movq   %rdi,%xmm5
   3117d:	movq   %r8,%xmm6
   31182:	xor    %r12d,%r12d
   31185:	mov    $0x0,%eax
   3118a:	ucomisd %xmm6,%xmm5
   3118e:	setnp  %r12b
   31192:	cmovne %eax,%r12d
   31196:	jmp    2a318 <JS_CallInternal+0x3ac8>
   3119b:	mov    $0x6,%r8d
   311a1:	mov    $0x6,%eax
   311a6:	xor    %ecx,%ecx
   311a8:	jmp    2cc96 <JS_CallInternal+0x6446>
   311ad:	mov    -0x210(%rbp),%rdx
   311b4:	mov    0x10(%r14),%rdi
   311b8:	mov    %rcx,%rsi
   311bb:	call   1f560 <__JS_FreeValueRT>
   311c0:	jmp    2f890 <JS_CallInternal+0x9040>
   311c5:	mov    %rax,(%rbx)
   311c8:	mov    %rdx,0x8(%rbx)
   311cc:	mov    -0x1f0(%rbp),%rbx
   311d3:	jmp    275b0 <JS_CallInternal+0xd60>
   311d8:	mov    0x10(%r14),%rdi
   311dc:	mov    %r9,%rsi
   311df:	mov    %r10,%rdx
   311e2:	call   1f560 <__JS_FreeValueRT>
   311e7:	jmp    2d35a <JS_CallInternal+0x6b0a>
   311ec:	mov    0x448(%rdi),%rax
   311f3:	mov    (%rax,%r12,8),%rsi
   311f7:	mov    -0x4(%rsi),%eax
   311fa:	sub    $0x1,%eax
   311fd:	mov    %eax,-0x4(%rsi)
   31200:	test   %eax,%eax
   31202:	jg     30c2c <JS_CallInternal+0xa3dc>
   31208:	call   17160 <JS_FreeAtomStruct>
   3120d:	jmp    30c2c <JS_CallInternal+0xa3dc>
   31212:	lea    0xac2d2(%rip),%rsi        # dd4eb <_IO_stdin_used+0x4eb>
   31219:	mov    %r14,%rdi
   3121c:	call   35d70 <JS_ThrowTypeError>
   31221:	mov    %r13,%r10
   31224:	jmp    275b0 <JS_CallInternal+0xd60>
   31229:	mov    %r13,%r10
   3122c:	jmp    275b0 <JS_CallInternal+0xd60>
   31231:	mov    0x10(%r14),%rdi
   31235:	mov    %r10,%rsi
   31238:	mov    %r8,%rdx
   3123b:	call   1f560 <__JS_FreeValueRT>
   31240:	jmp    2ec04 <JS_CallInternal+0x83b4>
   31245:	mov    %r13,%r10
   31248:	jmp    275b0 <JS_CallInternal+0xd60>
   3124d:	mov    %r13,%r10
   31250:	jmp    275b0 <JS_CallInternal+0xd60>
   31255:	lea    -0x2(%r12),%eax
   3125a:	cmp    $0x1,%eax
   3125d:	jbe    319bd <JS_CallInternal+0xb16d>
   31263:	cmp    $0xffffffff,%r12d
   31267:	jne    2e950 <JS_CallInternal+0x8100>
   3126d:	cmp    %r8,%rdi
   31270:	mov    %rdi,%rsi
   31273:	mov    %r14,%rdi
   31276:	mov    %r8,-0x210(%rbp)
   3127d:	sete   %cl
   31280:	movzbl %cl,%ecx
   31283:	mov    %ecx,-0x1f0(%rbp)
   31289:	call   1f6e0 <JS_FreeValue>
   3128e:	mov    -0x210(%rbp),%r8
   31295:	jmp    2f7d7 <JS_CallInternal+0x8f87>
   3129a:	test   %r12d,%r12d
   3129d:	jne    3132f <JS_CallInternal+0xaadf>
   312a3:	pxor   %xmm0,%xmm0
   312a7:	movq   %rdi,%xmm4
   312ac:	xor    %eax,%eax
   312ae:	mov    %r12d,%ecx
   312b1:	cvtsi2sd %r8d,%xmm0
   312b6:	ucomisd %xmm4,%xmm0
   312ba:	setnp  %al
   312bd:	cmove  %eax,%ecx
   312c0:	jmp    2a3be <JS_CallInternal+0x3b6e>
   312c5:	lea    -0x2(%r12),%eax
   312ca:	cmp    $0x1,%eax
   312cd:	jbe    319e2 <JS_CallInternal+0xb192>
   312d3:	cmp    $0xffffffff,%r12d
   312d7:	jne    2e950 <JS_CallInternal+0x8100>
   312dd:	movzbl 0x11(%r8),%eax
   312e2:	mov    %eax,%ecx
   312e4:	and    $0x1,%ecx
   312e7:	mov    %ecx,-0x1f0(%rbp)
   312ed:	jmp    2f7d7 <JS_CallInternal+0x8f87>
   312f2:	mov    -0x158(%rbp),%rax
   312f9:	xor    %edx,%edx
   312fb:	movslq %ecx,%rcx
   312fe:	movdqu 0x4d8(%rax),%xmm0
   31306:	movups %xmm0,-0x10(%rbx)
   3130a:	mov    %rdx,0x4d8(%rax)
   31311:	movq   $0x4,0x4e0(%rax)
   3131c:	mov    -0x150(%rbp),%rax
   31323:	add    0x18(%rax),%rcx
   31327:	mov    %rcx,%r10
   3132a:	jmp    26b11 <JS_CallInternal+0x2c1>
   3132f:	cmp    $0x8,%r12d
   31333:	jne    2e950 <JS_CallInternal+0x8100>
   31339:	movq   %rdi,%xmm5
   3133e:	movq   %r8,%xmm6
   31343:	xor    %eax,%eax
   31345:	mov    $0x0,%ecx
   3134a:	ucomisd %xmm6,%xmm5
   3134e:	setnp  %al
   31351:	cmove  %eax,%ecx
   31354:	jmp    2a3be <JS_CallInternal+0x3b6e>
   31359:	lea    0xac282(%rip),%rsi        # dd5e2 <_IO_stdin_used+0x5e2>
   31360:	mov    %r14,%rdi
   31363:	xor    %eax,%eax
   31365:	call   35d70 <JS_ThrowTypeError>
   3136a:	mov    %r13,%r10
   3136d:	jmp    275b0 <JS_CallInternal+0xd60>
   31372:	movq   %rax,%xmm0
   31377:	cmp    $0x8,%ecx
   3137a:	je     30f5d <JS_CallInternal+0xa70d>
   31380:	test   %ecx,%ecx
   31382:	jne    2fe25 <JS_CallInternal+0x95d5>
   31388:	pxor   %xmm1,%xmm1
   3138c:	cvtsi2sd %edx,%xmm1
   31390:	jmp    30f62 <JS_CallInternal+0xa712>
   31395:	lea    0x7(%rcx),%edi
   31398:	cmp    $0x1,%edi
   3139b:	ja     3044e <JS_CallInternal+0x9bfe>
   313a1:	xchg   %rcx,%rdx
   313a4:	mov    %rsi,%r12
   313a7:	mov    %r14,%rdi
   313aa:	mov    %rax,%rsi
   313ad:	mov    %rdx,%r8
   313b0:	mov    %r12,%rdx
   313b3:	lea    -0x10(%rbx),%rbx
   313b7:	call   46090 <JS_ConcatString>
   313bc:	mov    %r13,%r10
   313bf:	mov    %rdx,-0x8(%rbx)
   313c3:	cmpl   $0x6,-0x8(%rbx)
   313c7:	mov    %rax,-0x10(%rbx)
   313cb:	jne    2a8dc <JS_CallInternal+0x408c>
   313d1:	jmp    275b0 <JS_CallInternal+0xd60>
   313d6:	test   %esi,%esi
   313d8:	jne    3044e <JS_CallInternal+0x9bfe>
   313de:	pxor   %xmm1,%xmm1
   313e2:	cvtsi2sd %eax,%xmm1
   313e6:	movq   %rdx,%xmm0
   313eb:	addsd  %xmm1,%xmm0
   313ef:	movq   $0x8,-0x18(%rbx)
   313f7:	movsd  %xmm0,-0x20(%rbx)
   313fc:	jmp    2a8d8 <JS_CallInternal+0x4088>
   31401:	movq   %rax,%xmm1
   31406:	cmp    $0x8,%ecx
   31409:	je     313e6 <JS_CallInternal+0xab96>
   3140b:	test   %ecx,%ecx
   3140d:	jne    3044e <JS_CallInternal+0x9bfe>
   31413:	pxor   %xmm0,%xmm0
   31417:	cvtsi2sd %edx,%xmm0
   3141b:	jmp    313eb <JS_CallInternal+0xab9b>
   3141d:	xor    %r12d,%r12d
   31420:	cmp    $0xffffffff,%r8d
   31424:	jne    31430 <JS_CallInternal+0xabe0>
   31426:	xor    %r12d,%r12d
   31429:	cmp    %r10,%rdi
   3142c:	sete   %r12b
   31430:	mov    %rdi,%rsi
   31433:	mov    %r14,%rdi
   31436:	mov    %r10,-0x1f0(%rbp)
   3143d:	mov    %r8,-0x210(%rbp)
   31444:	call   1f6e0 <JS_FreeValue>
   31449:	mov    -0x1f0(%rbp),%r10
   31450:	mov    -0x210(%rbp),%r11
   31457:	mov    %r14,%rdi
   3145a:	mov    %r10,%rsi
   3145d:	mov    %r11,%rdx
   31460:	call   1f6e0 <JS_FreeValue>
   31465:	jmp    2a2c8 <JS_CallInternal+0x3a78>
   3146a:	test   %r8d,%r8d
   3146d:	jne    31866 <JS_CallInternal+0xb016>
   31473:	pxor   %xmm0,%xmm0
   31477:	movq   %rdi,%xmm4
   3147c:	xor    %r12d,%r12d
   3147f:	mov    $0x0,%eax
   31484:	cvtsi2sd %r10d,%xmm0
   31489:	ucomisd %xmm4,%xmm0
   3148d:	setnp  %r12b
   31491:	cmovne %rax,%r12
   31495:	jmp    2a2c8 <JS_CallInternal+0x3a78>
   3149a:	mov    0x10(%r14),%rdi
   3149e:	mov    %r9,%rsi
   314a1:	mov    %r10,%rdx
   314a4:	call   1f560 <__JS_FreeValueRT>
   314a9:	jmp    2b624 <JS_CallInternal+0x4dd4>
   314ae:	pxor   %xmm1,%xmm1
   314b2:	cvtsi2sd %edx,%xmm1
   314b6:	movq   %rax,%xmm0
   314bb:	xor    %eax,%eax
   314bd:	comisd %xmm0,%xmm1
   314c1:	movq   $0x1,-0x18(%rbx)
   314c9:	seta   %al
   314cc:	sub    $0x10,%rbx
   314d0:	mov    %rax,-0x10(%rbx)
   314d4:	jmp    29c8b <JS_CallInternal+0x343b>
   314d9:	mov    0x10(%r14),%rdi
   314dd:	mov    %r9,%rsi
   314e0:	mov    %r10,%rdx
   314e3:	call   1f560 <__JS_FreeValueRT>
   314e8:	jmp    2b7f6 <JS_CallInternal+0x4fa6>
   314ed:	movq   %rsi,%xmm1
   314f2:	cmp    $0x8,%eax
   314f5:	je     306bd <JS_CallInternal+0x9e6d>
   314fb:	test   %eax,%eax
   314fd:	jne    2bbab <JS_CallInternal+0x535b>
   31503:	pxor   %xmm0,%xmm0
   31507:	cvtsi2sd %ecx,%xmm0
   3150b:	jmp    306c2 <JS_CallInternal+0x9e72>
   31510:	xor    %r8d,%r8d
   31513:	movq   $0x3,-0x8(%rbx)
   3151b:	mov    %r13,%r10
   3151e:	mov    %r8,-0x10(%rbx)
   31522:	jmp    275b0 <JS_CallInternal+0xd60>
   31527:	movq   %rdx,%xmm1
   3152c:	cmp    $0x8,%ecx
   3152f:	je     31567 <JS_CallInternal+0xad17>
   31531:	test   %ecx,%ecx
   31533:	jne    3027d <JS_CallInternal+0x9a2d>
   31539:	pxor   %xmm0,%xmm0
   3153d:	cvtsi2sd %eax,%xmm0
   31541:	xor    %eax,%eax
   31543:	comisd %xmm0,%xmm1
   31547:	movq   $0x1,-0x18(%rbx)
   3154f:	setae  %al
   31552:	sub    $0x10,%rbx
   31556:	mov    %rax,-0x10(%rbx)
   3155a:	jmp    2a419 <JS_CallInternal+0x3bc9>
   3155f:	pxor   %xmm1,%xmm1
   31563:	cvtsi2sd %edx,%xmm1
   31567:	movq   %rax,%xmm0
   3156c:	jmp    31541 <JS_CallInternal+0xacf1>
   3156e:	mov    0x10(%r14),%rdi
   31572:	mov    %rbx,%rdx
   31575:	mov    %rcx,%rsi
   31578:	mov    %r8,-0x220(%rbp)
   3157f:	call   1f560 <__JS_FreeValueRT>
   31584:	mov    -0x220(%rbp),%r8
   3158b:	jmp    2ea71 <JS_CallInternal+0x8221>
   31590:	mov    0x10(%r14),%rdi
   31594:	mov    %eax,%edx
   31596:	lea    -0x80(%rbp),%rsi
   3159a:	mov    %r10,-0x1f0(%rbp)
   315a1:	call   19310 <JS_AtomGetStrRT.constprop.0>
   315a6:	mov    -0x1f0(%rbp),%r10
   315ad:	mov    %rax,%rdx
   315b0:	jmp    2fb87 <JS_CallInternal+0x9337>
   315b5:	mov    -0x180(%rbp),%rdi
   315bc:	lea    0xaf765(%rip),%rsi        # e0d28 <_IO_stdin_used+0x3d28>
   315c3:	xor    %eax,%eax
   315c5:	call   35d70 <JS_ThrowTypeError>
   315ca:	mov    %r13,%r10
   315cd:	jmp    275b0 <JS_CallInternal+0xd60>
   315d2:	movq   %rdx,%xmm1
   315d7:	cmp    $0x8,%ecx
   315da:	je     314b6 <JS_CallInternal+0xac66>
   315e0:	test   %ecx,%ecx
   315e2:	jne    30570 <JS_CallInternal+0x9d20>
   315e8:	pxor   %xmm0,%xmm0
   315ec:	cvtsi2sd %eax,%xmm0
   315f0:	jmp    314bb <JS_CallInternal+0xac6b>
   315f5:	mov    -0x1d0(%rbp),%rax
   315fc:	mov    -0x1a8(%rbp),%rdx
   31603:	mov    %r14,%rdi
   31606:	mov    %rax,%rsi
   31609:	call   4dd50 <JS_ToObject>
   3160e:	mov    %rax,%rcx
   31611:	mov    %rdx,%rax
   31614:	cmp    $0x6,%edx
   31617:	je     318e0 <JS_CallInternal+0xb090>
   3161d:	mov    %rcx,%rdx
   31620:	jmp    29abb <JS_CallInternal+0x326b>
   31625:	mov    %rsi,%rdx
   31628:	mov    %rdi,%rsi
   3162b:	mov    0x10(%r14),%rdi
   3162f:	mov    %rax,-0x230(%rbp)
   31636:	mov    %rcx,-0x220(%rbp)
   3163d:	mov    %r8d,-0x210(%rbp)
   31644:	mov    %r10,-0x1f0(%rbp)
   3164b:	call   1f560 <__JS_FreeValueRT>
   31650:	mov    -0x230(%rbp),%rax
   31657:	mov    -0x220(%rbp),%rcx
   3165e:	mov    -0x210(%rbp),%r8d
   31665:	mov    -0x1f0(%rbp),%r10
   3166c:	jmp    2ed46 <JS_CallInternal+0x84f6>
   31671:	mov    %r13,%r10
   31674:	jmp    275b0 <JS_CallInternal+0xd60>
   31679:	mov    0x10(%r14),%rdi
   3167d:	mov    %eax,%edx
   3167f:	lea    -0x80(%rbp),%rsi
   31683:	mov    %r10,-0x1f0(%rbp)
   3168a:	call   19310 <JS_AtomGetStrRT.constprop.0>
   3168f:	mov    -0x1f0(%rbp),%r10
   31696:	mov    %rax,%rdx
   31699:	jmp    2fbc9 <JS_CallInternal+0x9379>
   3169e:	mov    %r8,%r11
   316a1:	mov    %rdx,%rax
   316a4:	mov    %rdx,%rdi
   316a7:	xor    %r8d,%r8d
   316aa:	mov    %r10,%rdx
   316ad:	mov    %r11,%rcx
   316b0:	mov    %r12,%rsi
   316b3:	mov    %r10,-0x220(%rbp)
   316ba:	mov    %r11,-0x218(%rbp)
   316c1:	mov    %rax,-0x210(%rbp)
   316c8:	call   1cc20 <js_strict_eq2.isra.0>
   316cd:	mov    -0x210(%rbp),%rsi
   316d4:	mov    %r12,%rdx
   316d7:	mov    %r14,%rdi
   316da:	mov    %eax,-0x1f0(%rbp)
   316e0:	call   1f6e0 <JS_FreeValue>
   316e5:	mov    -0x220(%rbp),%r10
   316ec:	mov    -0x218(%rbp),%r11
   316f3:	jmp    30643 <JS_CallInternal+0x9df3>
   316f8:	xor    %ecx,%ecx
   316fa:	cmp    $0xffffffff,%r8d
   316fe:	jne    31708 <JS_CallInternal+0xaeb8>
   31700:	xor    %ecx,%ecx
   31702:	cmp    %r10,%rdx
   31705:	sete   %cl
   31708:	mov    %rdx,%rax
   3170b:	mov    %r14,%rdi
   3170e:	mov    %r12,%rdx
   31711:	mov    %r10,-0x210(%rbp)
   31718:	mov    %rax,%rsi
   3171b:	mov    %r8,-0x220(%rbp)
   31722:	mov    %ecx,-0x1f0(%rbp)
   31728:	call   1f6e0 <JS_FreeValue>
   3172d:	mov    -0x210(%rbp),%r10
   31734:	mov    -0x220(%rbp),%r11
   3173b:	jmp    30643 <JS_CallInternal+0x9df3>
   31740:	test   %r8d,%r8d
   31743:	jne    31803 <JS_CallInternal+0xafb3>
   31749:	movq   %rdx,%xmm4
   3174e:	pxor   %xmm0,%xmm0
   31752:	xor    %eax,%eax
   31754:	mov    $0x1,%edx
   31759:	cvtsi2sd %r10d,%xmm0
   3175e:	ucomisd %xmm4,%xmm0
   31762:	setp   %al
   31765:	cmovne %rdx,%rax
   31769:	jmp    2a36f <JS_CallInternal+0x3b1f>
   3176e:	mov    %r13,%r10
   31771:	jmp    275b0 <JS_CallInternal+0xd60>
   31776:	mov    0x10(%r14),%rdi
   3177a:	mov    %rax,%rdx
   3177d:	mov    %rcx,%rsi
   31780:	call   1f560 <__JS_FreeValueRT>
   31785:	jmp    2e72c <JS_CallInternal+0x7edc>
   3178a:	mov    -0x210(%rbp),%r13
   31791:	mov    0x10(%r14),%rdi
   31795:	mov    %r12,%rsi
   31798:	mov    %r10,-0x220(%rbp)
   3179f:	mov    %r13,%rdx
   317a2:	call   1f560 <__JS_FreeValueRT>
   317a7:	mov    -0x220(%rbp),%r10
   317ae:	jmp    2cd9c <JS_CallInternal+0x654c>
   317b3:	mov    0x10(%r14),%rdi
   317b7:	mov    %rcx,%rsi
   317ba:	call   1f560 <__JS_FreeValueRT>
   317bf:	jmp    2c312 <JS_CallInternal+0x5ac2>
   317c4:	mov    %r13,%r10
   317c7:	jmp    275b0 <JS_CallInternal+0xd60>
   317cc:	mov    0x10(%r14),%rdi
   317d0:	mov    %rax,%rdx
   317d3:	mov    %rcx,%rsi
   317d6:	call   1f560 <__JS_FreeValueRT>
   317db:	jmp    2ed76 <JS_CallInternal+0x8526>
   317e0:	movq   %rax,%xmm0
   317e5:	cmp    $0x8,%edx
   317e8:	je     2f748 <JS_CallInternal+0x8ef8>
   317ee:	test   %edx,%edx
   317f0:	jne    2bbab <JS_CallInternal+0x535b>
   317f6:	pxor   %xmm1,%xmm1
   317fa:	cvtsi2sd %ecx,%xmm1
   317fe:	jmp    2f74d <JS_CallInternal+0x8efd>
   31803:	cmp    $0x8,%r8d
   31807:	jne    318ba <JS_CallInternal+0xb06a>
   3180d:	movq   %rdx,%xmm5
   31812:	movq   %r10,%xmm6
   31817:	xor    %eax,%eax
   31819:	mov    $0x1,%edx
   3181e:	ucomisd %xmm6,%xmm5
   31822:	setp   %al
   31825:	cmovne %rdx,%rax
   31829:	jmp    2a36f <JS_CallInternal+0x3b1f>
   3182e:	movq   %rax,%xmm0
   31833:	cmp    $0x8,%ecx
   31836:	je     318ab <JS_CallInternal+0xb05b>
   31838:	test   %ecx,%ecx
   3183a:	jne    2f8fc <JS_CallInternal+0x90ac>
   31840:	pxor   %xmm1,%xmm1
   31844:	cvtsi2sd %edx,%xmm1
   31848:	xor    %eax,%eax
   3184a:	comisd %xmm0,%xmm1
   3184e:	movq   $0x1,-0x18(%rbx)
   31856:	seta   %al
   31859:	sub    $0x10,%rbx
   3185d:	mov    %rax,-0x10(%rbx)
   31861:	jmp    2b857 <JS_CallInternal+0x5007>
   31866:	cmp    $0x8,%r8d
   3186a:	jne    318cd <JS_CallInternal+0xb07d>
   3186c:	movq   %rdi,%xmm5
   31871:	movq   %r10,%xmm6
   31876:	xor    %r12d,%r12d
   31879:	mov    $0x0,%eax
   3187e:	ucomisd %xmm6,%xmm5
   31882:	setnp  %r12b
   31886:	cmovne %rax,%r12
   3188a:	jmp    2a2c8 <JS_CallInternal+0x3a78>
   3188f:	mov    0x10(%r14),%rdi
   31893:	mov    %r10,%rsi
   31896:	mov    %r8,%rdx
   31899:	call   1f560 <__JS_FreeValueRT>
   3189e:	jmp    2ec25 <JS_CallInternal+0x83d5>
   318a3:	pxor   %xmm0,%xmm0
   318a7:	cvtsi2sd %eax,%xmm0
   318ab:	movq   %rdx,%xmm1
   318b0:	jmp    31848 <JS_CallInternal+0xaff8>
   318b2:	mov    %r13,%r10
   318b5:	jmp    275b0 <JS_CallInternal+0xd60>
   318ba:	mov    %r10,%rsi
   318bd:	mov    %r8,%rdx
   318c0:	mov    %r14,%rdi
   318c3:	call   1f6e0 <JS_FreeValue>
   318c8:	jmp    2ec25 <JS_CallInternal+0x83d5>
   318cd:	mov    %r10,%rsi
   318d0:	mov    %r8,%rdx
   318d3:	mov    %r14,%rdi
   318d6:	call   1f6e0 <JS_FreeValue>
   318db:	jmp    2ec04 <JS_CallInternal+0x83b4>
   318e0:	mov    %r13,%r10
   318e3:	jmp    275b0 <JS_CallInternal+0xd60>
   318e8:	mov    %r13,%r10
   318eb:	jmp    275b0 <JS_CallInternal+0xd60>
   318f0:	mov    %ecx,%esi
   318f2:	mov    %r14,%rdi
   318f5:	mov    %r10,-0x1f0(%rbp)
   318fc:	call   37d20 <JS_ThrowReferenceErrorUninitialized>
   31901:	mov    -0x1f0(%rbp),%r10
   31908:	jmp    275b0 <JS_CallInternal+0xd60>
   3190d:	mov    %r13,%r10
   31910:	jmp    275b0 <JS_CallInternal+0xd60>
   31915:	mov    %r13,%r10
   31918:	jmp    275b0 <JS_CallInternal+0xd60>
   3191d:	mov    0x10(%r14),%rdi
   31921:	mov    %rcx,%rsi
   31924:	call   1f560 <__JS_FreeValueRT>
   31929:	jmp    2976f <JS_CallInternal+0x2f1f>
   3192e:	mov    %r13,%r10
   31931:	jmp    275b0 <JS_CallInternal+0xd60>
   31936:	mov    %r10,%rsi
   31939:	mov    %r8,%rdx
   3193c:	mov    %r14,%rdi
   3193f:	mov    %r8,-0x1f0(%rbp)
   31946:	call   1f6e0 <JS_FreeValue>
   3194b:	xor    %eax,%eax
   3194d:	cmp    -0x1f0(%rbp),%r12d
   31954:	setne  %al
   31957:	jmp    2a36f <JS_CallInternal+0x3b1f>
   3195c:	mov    %r13,%r10
   3195f:	jmp    275b0 <JS_CallInternal+0xd60>
   31964:	mov    %r13,%r10
   31967:	cmp    $0xf2,%r12d
   3196e:	jle    275b0 <JS_CallInternal+0xd60>
   31974:	mov    0x10(%r14),%rdi
   31978:	mov    %r12d,%esi
   3197b:	mov    %r13,-0x1f0(%rbp)
   31982:	call   1b870 <JS_FreeAtom.part.0.isra.0>
   31987:	mov    -0x1f0(%rbp),%r10
   3198e:	jmp    275b0 <JS_CallInternal+0xd60>
   31993:	call   37d20 <JS_ThrowReferenceErrorUninitialized>
   31998:	mov    -0x1f0(%rbp),%r10
   3199f:	jmp    275b0 <JS_CallInternal+0xd60>
   319a4:	lea    0xabc37(%rip),%rsi        # dd5e2 <_IO_stdin_used+0x5e2>
   319ab:	mov    %r14,%rdi
   319ae:	xor    %eax,%eax
   319b0:	call   35d70 <JS_ThrowTypeError>
   319b5:	mov    %r13,%r10
   319b8:	jmp    275b0 <JS_CallInternal+0xd60>
   319bd:	movzbl 0x11(%rdi),%eax
   319c1:	mov    %rdi,%rsi
   319c4:	mov    %r14,%rdi
   319c7:	mov    %eax,%ecx
   319c9:	and    $0x1,%ecx
   319cc:	mov    %ecx,-0x1f0(%rbp)
   319d2:	call   1f6e0 <JS_FreeValue>
   319d7:	mov    -0x1f0(%rbp),%ecx
   319dd:	jmp    2a3be <JS_CallInternal+0x3b6e>
   319e2:	mov    $0x1,%ecx
   319e7:	jmp    2a3be <JS_CallInternal+0x3b6e>
   319ec:	mov    0x10(%r14),%r13
   319f0:	cmpb   $0x0,0x4e9(%r13)
   319f8:	je     31a34 <JS_CallInternal+0xb1e4>
   319fa:	mov    %rcx,%rsi
   319fd:	mov    %r12,%rdx
   31a00:	mov    %r14,%rdi
   31a03:	mov    %r10,-0x210(%rbp)
   31a0a:	call   1f6e0 <JS_FreeValue>
   31a0f:	xor    %r8d,%r8d
   31a12:	movq   $0x6,0x8(%rbx)
   31a1a:	mov    -0x210(%rbp),%r10
   31a21:	mov    %r8,(%rbx)
   31a24:	jmp    311cc <JS_CallInternal+0xa97c>
   31a29:	mov    %r12,%rbx
   31a2c:	mov    %r13,%r10
   31a2f:	jmp    275b0 <JS_CallInternal+0xd60>
   31a34:	movb   $0x1,0x4e9(%r13)
   31a3c:	lea    0xaba9a(%rip),%rsi        # dd4dd <_IO_stdin_used+0x4dd>
   31a43:	mov    %r14,%rdi
   31a46:	xor    %eax,%eax
   31a48:	mov    %rcx,-0x220(%rbp)
   31a4f:	mov    %r10,-0x210(%rbp)
   31a56:	call   37f60 <JS_ThrowInternalError>
   31a5b:	movb   $0x0,0x4e9(%r13)
   31a63:	mov    -0x220(%rbp),%rcx
   31a6a:	mov    -0x210(%rbp),%r10
   31a71:	jmp    319fa <JS_CallInternal+0xb1aa>
   31a73:	mov    %r13,%r10
   31a76:	jmp    275b0 <JS_CallInternal+0xd60>
   31a7b:	movq   %rcx,%xmm0
   31a80:	addsd  (%r12),%xmm0
   31a86:	sub    $0x10,%rbx
   31a8a:	movq   $0x8,0x8(%r12)
   31a93:	movsd  %xmm0,(%r12)
   31a99:	jmp    2bcf8 <JS_CallInternal+0x54a8>
   31a9e:	mov    $0x1,%r12d
   31aa4:	jmp    2a318 <JS_CallInternal+0x3ac8>
   31aa9:	movzbl 0x11(%rdi),%r12d
   31aae:	mov    %rdi,%rsi
   31ab1:	mov    %r14,%rdi
   31ab4:	and    $0x1,%r12d
   31ab8:	call   1f6e0 <JS_FreeValue>
   31abd:	jmp    2a318 <JS_CallInternal+0x3ac8>
   31ac2:	mov    %r13,%r10
   31ac5:	jmp    275b0 <JS_CallInternal+0xd60>
   31aca:	mov    -0x160(%rbp),%rax
   31ad1:	mov    %rdx,%r9
   31ad4:	mov    %rcx,%r8
   31ad7:	mov    %rcx,%rdx
   31ada:	mov    (%r12),%rsi
   31ade:	mov    %r9,%rcx
   31ae1:	mov    %r14,%rdi
   31ae4:	sub    $0x10,%rbx
   31ae8:	mov    %r10,0x30(%rax)
   31aec:	mov    %r10,-0x210(%rbp)
   31af3:	mov    %r8,-0x1f0(%rbp)
   31afa:	mov    %r9,-0x1e8(%rbp)
   31b01:	call   16c10 <JS_ConcatStringInPlace>
   31b06:	mov    -0x1f0(%rbp),%r8
   31b0d:	mov    -0x1e8(%rbp),%r9
   31b14:	test   %eax,%eax
   31b16:	mov    -0x210(%rbp),%r10
   31b1d:	jne    31b7e <JS_CallInternal+0xb32e>
   31b1f:	mov    0x8(%r12),%rdx
   31b24:	mov    (%r12),%rax
   31b28:	cmp    $0xfffffff6,%edx
   31b2b:	jbe    31b31 <JS_CallInternal+0xb2e1>
   31b2d:	addl   $0x1,-0x4(%rax)
   31b31:	mov    %r8,%rcx
   31b34:	mov    %rax,%rsi
   31b37:	mov    %r9,%r8
   31b3a:	mov    %r14,%rdi
   31b3d:	mov    %r10,-0x1f0(%rbp)
   31b44:	call   46090 <JS_ConcatString>
   31b49:	mov    -0x1f0(%rbp),%r10
   31b50:	cmp    $0x6,%edx
   31b53:	mov    %rax,%rcx
   31b56:	mov    %rdx,%rax
   31b59:	je     275b0 <JS_CallInternal+0xd60>
   31b5f:	mov    (%r12),%rsi
   31b63:	mov    0x8(%r12),%rdx
   31b68:	mov    %rcx,(%r12)
   31b6c:	mov    %r14,%rdi
   31b6f:	mov    %rax,0x8(%r12)
   31b74:	call   1f6e0 <JS_FreeValue>
   31b79:	jmp    2bcf8 <JS_CallInternal+0x54a8>
   31b7e:	mov    %r8,%rsi
   31b81:	mov    %r9,%rdx
   31b84:	mov    %r14,%rdi
   31b87:	call   1f6e0 <JS_FreeValue>
   31b8c:	jmp    2bcf8 <JS_CallInternal+0x54a8>
   31b91:	mov    %r13,%r10
   31b94:	cmp    $0xf2,%r12d
   31b9b:	jle    275b0 <JS_CallInternal+0xd60>
   31ba1:	mov    0x10(%r14),%rdi
   31ba5:	mov    %r12d,%esi
   31ba8:	mov    %r13,-0x1f0(%rbp)
   31baf:	call   1b870 <JS_FreeAtom.part.0.isra.0>
   31bb4:	mov    -0x1f0(%rbp),%r10
   31bbb:	jmp    275b0 <JS_CallInternal+0xd60>
   31bc0:	mov    %r13,%r10
   31bc3:	jmp    275b0 <JS_CallInternal+0xd60>
   31bc8:	mov    %r13,%r10
   31bcb:	jmp    275b0 <JS_CallInternal+0xd60>
   31bd0:	cmp    $0x43,%r12d
   31bd4:	jne    2b73b <JS_CallInternal+0x4eeb>
   31bda:	cmpw   $0x2,0x12(%r9)
   31be0:	jne    2b6f8 <JS_CallInternal+0x4ea8>
   31be6:	jmp    2b73b <JS_CallInternal+0x4eeb>
   31beb:	mov    %r10,-0x1f0(%rbp)
   31bf2:	mov    %r12,%rsi
   31bf5:	mov    %r14,%rdi
   31bf8:	xor    %r9d,%r9d
   31bfb:	push   %rcx
   31bfc:	xor    %r8d,%r8d
   31bff:	xor    %ecx,%ecx
   31c01:	mov    %r13,%rdx
   31c04:	push   $0x0
   31c06:	call   35020 <build_backtrace>
   31c0b:	pop    %rsi
   31c0c:	mov    -0x1f0(%rbp),%r10
   31c13:	pop    %rdi
   31c14:	jmp    3001f <JS_CallInternal+0x97cf>
   31c19:	mov    %r13,%r10
   31c1c:	jmp    275b0 <JS_CallInternal+0xd60>
   31c21:	call   11cd0 <__stack_chk_fail@plt>
   31c26:	cmp    %r8d,%edx
   31c29:	mov    %r10,%rsi
   31c2c:	mov    %r8,%rdx
   31c2f:	mov    %r14,%rdi
   31c32:	sete   %r12b
   31c36:	call   1f6e0 <JS_FreeValue>
   31c3b:	movzbl %r12b,%r12d
   31c3f:	jmp    2a2c8 <JS_CallInternal+0x3a78>
   31c44:	mov    0x10(%r14),%rdi
   31c48:	mov    %r12,%rsi
   31c4b:	mov    %rbx,%rdx
   31c4e:	call   1f560 <__JS_FreeValueRT>
   31c53:	mov    -0x210(%rbp),%rcx
   31c5a:	mov    -0x1f0(%rbp),%r10
   31c61:	jmp    2f668 <JS_CallInternal+0x8e18>
   31c66:	mov    0x10(%r14),%rdi
   31c6a:	mov    %rcx,%rsi
   31c6d:	call   1f560 <__JS_FreeValueRT>
   31c72:	jmp    29898 <JS_CallInternal+0x3048>
   31c77:	mov    %r13,%r10
   31c7a:	jmp    275b0 <JS_CallInternal+0xd60>

Disassembly of section .fini:
