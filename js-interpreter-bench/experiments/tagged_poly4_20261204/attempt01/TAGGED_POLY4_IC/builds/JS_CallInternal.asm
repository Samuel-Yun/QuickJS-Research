
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/tagged_poly4_20261204/attempt01/TAGGED_POLY4_IC/builds/work/release/qjs:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .plt.got:

Disassembly of section .plt.sec:

Disassembly of section .text:

00000000000268d0 <JS_CallInternal>:
   268d0:	push   %rbp
   268d1:	mov    %rsp,%rbp
   268d4:	push   %r15
   268d6:	mov    %r8,%r15
   268d9:	push   %r14
   268db:	mov    %rcx,%r14
   268de:	push   %r13
   268e0:	mov    %rdx,%r13
   268e3:	push   %r12
   268e5:	mov    %rsi,%r12
   268e8:	push   %rbx
   268e9:	sub    $0x288,%rsp
   268f0:	mov    0x10(%rbp),%rax
   268f4:	mov    %rdi,-0x180(%rbp)
   268fb:	mov    %rsi,-0x148(%rbp)
   26902:	mov    %rax,-0x1b0(%rbp)
   26909:	mov    0x18(%rbp),%rax
   2690d:	mov    %rsi,-0x1c0(%rbp)
   26914:	mov    %rax,-0x1a0(%rbp)
   2691b:	mov    0x20(%rbp),%rax
   2691f:	mov    %rdx,-0x1b8(%rbp)
   26926:	mov    %rcx,-0x1d0(%rbp)
   2692d:	mov    %r8,-0x1a8(%rbp)
   26934:	mov    %r9d,-0x164(%rbp)
   2693b:	mov    %rax,-0x178(%rbp)
   26942:	mov    %fs:0x28,%rax
   2694b:	mov    %rax,-0x38(%rbp)
   2694f:	mov    0x10(%rdi),%rax
   26953:	mov    %rax,-0x158(%rbp)
   2695a:	mov    0x1a8(%rdi),%eax
   26960:	mov    %eax,-0x150(%rbp)
   26966:	sub    $0x1,%eax
   26969:	mov    %eax,0x1a8(%rdi)
   2696f:	test   %eax,%eax
   26971:	jle    26ef8 <JS_CallInternal+0x628>
   26977:	cmp    $0xffffffff,%r13d
   2697b:	jne    270a0 <JS_CallInternal+0x7d0>
   26981:	mov    -0x148(%rbp),%rax
   26988:	movzwl 0x12(%rax),%eax
   2698c:	cmp    $0xd,%ax
   26990:	jne    271a2 <JS_CallInternal+0x8d2>
   26996:	mov    -0x148(%rbp),%rax
   2699d:	mov    0x28(%rax),%rax
   269a1:	mov    %rax,-0x150(%rbp)
   269a8:	movzwl 0x38(%rax),%r8d
   269ad:	cmp    -0x164(%rbp),%r8d
   269b4:	jg     26ba7 <JS_CallInternal+0x2d7>
   269ba:	mov    0x28(%rbp),%eax
   269bd:	and    $0x2,%eax
   269c0:	cmovne %r8d,%eax
   269c4:	mov    -0x150(%rbp),%rdi
   269cb:	mov    -0x158(%rbp),%r15
   269d2:	movzwl 0x3a(%rdi),%r10d
   269d7:	movzwl 0x3e(%rdi),%esi
   269db:	movzwl 0x40(%rdi),%edx
   269df:	mov    %rbp,%rdi
   269e2:	mov    %rsi,%rcx
   269e5:	add    %r10d,%esi
   269e8:	mov    %r10,%rbx
   269eb:	add    %eax,%esi
   269ed:	mov    %rdx,%r9
   269f0:	movslq %esi,%rsi
   269f3:	lea    (%rdx,%rsi,2),%rsi
   269f7:	shl    $0x3,%rsi
   269fb:	sub    %rsi,%rdi
   269fe:	cmp    0x4d0(%r15),%rdi
   26a05:	jb     271f3 <JS_CallInternal+0x923>
   26a0b:	mov    -0x150(%rbp),%rdi
   26a12:	add    $0x17,%rsi
   26a16:	mov    %rsi,%r11
   26a19:	movzbl 0x10(%rdi),%edi
   26a1d:	and    $0xfffffffffffff000,%r11
   26a24:	mov    %r12,-0xf8(%rbp)
   26a2b:	mov    %r13,-0xf0(%rbp)
   26a32:	mov    %edi,-0xc4(%rbp)
   26a38:	mov    -0x164(%rbp),%edi
   26a3e:	mov    %edi,-0xc8(%rbp)
   26a44:	mov    -0x148(%rbp),%rdi
   26a4b:	mov    0x30(%rdi),%rdi
   26a4f:	mov    %rdi,-0x190(%rbp)
   26a56:	mov    %rsp,%rdi
   26a59:	sub    %r11,%rdi
   26a5c:	cmp    %rdi,%rsp
   26a5f:	je     26a76 <JS_CallInternal+0x1a6>
   26a61:	sub    $0x1000,%rsp
   26a68:	orq    $0x0,0xff8(%rsp)
   26a71:	cmp    %rdi,%rsp
   26a74:	jne    26a61 <JS_CallInternal+0x191>
   26a76:	and    $0xff0,%esi
   26a7c:	sub    %rsi,%rsp
   26a7f:	test   %rsi,%rsi
   26a82:	je     26a8a <JS_CallInternal+0x1ba>
   26a84:	orq    $0x0,-0x8(%rsp,%rsi,1)
   26a8a:	mov    -0x178(%rbp),%rsi
   26a91:	lea    0xf(%rsp),%rdi
   26a96:	and    $0xfffffffffffffff0,%rdi
   26a9a:	mov    %rdi,-0x1f8(%rbp)
   26aa1:	mov    %rsi,-0x1c8(%rbp)
   26aa8:	test   %eax,%eax
   26aaa:	jne    2d2d0 <JS_CallInternal+0x6a00>
   26ab0:	cltq
   26ab2:	shl    $0x4,%rax
   26ab6:	add    %rdi,%rax
   26ab9:	mov    %rax,-0x170(%rbp)
   26ac0:	mov    %rax,-0xe0(%rbp)
   26ac7:	mov    -0x1c8(%rbp),%rax
   26ace:	mov    %rax,-0xe8(%rbp)
   26ad5:	test   %r10d,%r10d
   26ad8:	je     26b18 <JS_CallInternal+0x248>
   26ada:	mov    -0x170(%rbp),%rdi
   26ae1:	mov    %rbx,%rsi
   26ae4:	shl    $0x4,%rsi
   26ae8:	mov    %rdi,%rax
   26aeb:	add    %rdi,%rsi
   26aee:	nopl   0x0(%rax)
   26af5:	data16 cs nopw 0x0(%rax,%rax,1)
   26b00:	movq   $0x0,(%rax)
   26b07:	add    $0x10,%rax
   26b0b:	movq   $0x3,-0x8(%rax)
   26b13:	cmp    %rsi,%rax
   26b16:	jne    26b00 <JS_CallInternal+0x230>
   26b18:	shl    $0x4,%rbx
   26b1c:	shl    $0x4,%rcx
   26b20:	add    -0x170(%rbp),%rbx
   26b27:	lea    (%rbx,%rcx,1),%rdi
   26b2b:	mov    %rdi,-0xd8(%rbp)
   26b32:	test   %r9w,%r9w
   26b36:	je     26b43 <JS_CallInternal+0x273>
   26b38:	shl    $0x3,%rdx
   26b3c:	xor    %esi,%esi
   26b3e:	call   11860 <memset@plt>
   26b43:	mov    -0x158(%rbp),%rdx
   26b4a:	mov    -0x150(%rbp),%rcx
   26b51:	mov    %rbx,-0x1d8(%rbp)
   26b58:	mov    0x4f0(%rdx),%rax
   26b5f:	mov    0x18(%rcx),%r10
   26b63:	mov    0x48(%rcx),%r14
   26b67:	mov    -0x148(%rbp),%rcx
   26b6e:	mov    %rax,-0x100(%rbp)
   26b75:	lea    -0x100(%rbp),%rax
   26b7c:	mov    %rax,0x4f0(%rdx)
   26b83:	mov    %rcx,-0x1e0(%rbp)
   26b8a:	mov    %rax,-0x160(%rbp)
   26b91:	movzbl (%r10),%eax
   26b95:	lea    0xe91a4(%rip),%r15        # 10fd40 <dispatch_table.86>
   26b9c:	lea    0x1(%r10),%r13
   26ba0:	mov    %rax,%r12
   26ba3:	jmp    *(%r15,%rax,8)
   26ba7:	mov    %r8d,%eax
   26baa:	jmp    269c4 <JS_CallInternal+0xf4>
   26baf:	endbr64
   26bb3:	xchg   %ax,%ax
   26bb5:	data16 cs nopw 0x0(%rax,%rax,1)
   26bc0:	endbr64
   26bc4:	lea    -0xb3(%r12),%eax
   26bcc:	movq   $0x0,0x8(%rbx)
   26bd4:	add    $0x1,%r13
   26bd8:	add    $0x10,%rbx
   26bdc:	mov    %rax,-0x10(%rbx)
   26be0:	movzbl -0x1(%r13),%eax
   26be5:	mov    %rax,%r12
   26be8:	mov    (%r15,%rax,8),%rax
   26bec:	jmp    *%rax
   26bee:	endbr64
   26bf2:	nopl   (%rax)
   26bf5:	data16 cs nopw 0x0(%rax,%rax,1)
   26c00:	endbr64
   26c04:	mov    0x4(%r13),%eax
   26c08:	movdqu -0x10(%rbx),%xmm3
   26c0d:	lea    0x9(%r13),%r10
   26c11:	mov    %r14,%rdi
   26c14:	mov    0x0(%r13),%ecx
   26c18:	mov    %r10,-0x210(%rbp)
   26c1f:	mov    %eax,-0x200(%rbp)
   26c25:	movzbl 0x8(%r13),%eax
   26c2a:	movaps %xmm3,-0x1f0(%rbp)
   26c31:	mov    -0x1e8(%rbp),%rdx
   26c38:	mov    %al,-0x220(%rbp)
   26c3e:	mov    -0x160(%rbp),%rax
   26c45:	mov    %ecx,-0x230(%rbp)
   26c4b:	mov    %rdx,%r13
   26c4e:	mov    %r10,0x30(%rax)
   26c52:	mov    -0x1f0(%rbp),%rax
   26c59:	mov    %rax,%rsi
   26c5c:	mov    %rax,-0x238(%rbp)
   26c63:	call   72840 <JS_HasProperty>
   26c68:	mov    -0x210(%rbp),%r10
   26c6f:	test   %eax,%eax
   26c71:	js     27000 <JS_CallInternal+0x730>
   26c77:	je     2d3f0 <JS_CallInternal+0x6b20>
   26c7d:	cmpb   $0x0,-0x220(%rbp)
   26c84:	jne    2d481 <JS_CallInternal+0x6bb1>
   26c8a:	sub    $0x71,%r12d
   26c8e:	cmp    $0x4,%r12d
   26c92:	ja     27185 <JS_CallInternal+0x8b5>
   26c98:	lea    0xc055d(%rip),%rdx        # e71fc <qjsc_repl_size+0x510>
   26c9f:	movslq (%rdx,%r12,4),%rax
   26ca3:	add    %rdx,%rax
   26ca6:	notrack jmp *%rax
   26ca9:	endbr64
   26cad:	endbr64
   26cb1:	lea    -0xec(%r12),%r9d
   26cb9:	mov    %r13,%r10
   26cbc:	movslq %r9d,%r11
   26cbf:	mov    -0x160(%rbp),%rax
   26cc6:	mov    %rbx,%r13
   26cc9:	xor    %ecx,%ecx
   26ccb:	shl    $0x4,%r11
   26ccf:	mov    %r10,-0x1f0(%rbp)
   26cd6:	mov    $0x3,%r8d
   26cdc:	mov    %r14,%rdi
   26cdf:	sub    %r11,%r13
   26ce2:	mov    %r10,0x30(%rax)
   26ce6:	mov    -0x10(%r13),%rsi
   26cea:	mov    -0x8(%r13),%rdx
   26cee:	mov    %r11,-0x220(%rbp)
   26cf5:	push   $0x0
   26cf7:	push   %r13
   26cf9:	push   $0x3
   26cfb:	push   $0x0
   26cfd:	mov    %r9d,-0x210(%rbp)
   26d04:	call   268d0 <JS_CallInternal>
   26d09:	add    $0x20,%rsp
   26d0d:	mov    -0x1f0(%rbp),%r10
   26d14:	cmp    $0x6,%edx
   26d17:	mov    %rax,-0x130(%rbp)
   26d1e:	mov    %rdx,-0x128(%rbp)
   26d25:	mov    %rax,-0x198(%rbp)
   26d2c:	mov    %rdx,-0x188(%rbp)
   26d33:	je     27000 <JS_CallInternal+0x730>
   26d39:	cmp    $0x23,%r12d
   26d3d:	je     26f4c <JS_CallInternal+0x67c>
   26d43:	mov    -0x210(%rbp),%r9d
   26d4a:	lea    -0x10(%r13),%r12
   26d4e:	add    -0x220(%rbp),%r13
   26d55:	test   %r9d,%r9d
   26d58:	js     26dd4 <JS_CallInternal+0x504>
   26d5a:	mov    %rbx,-0x210(%rbp)
   26d61:	mov    %r14,%rbx
   26d64:	mov    %r9d,%r14d
   26d67:	mov    %r10,-0x1f0(%rbp)
   26d6e:	jmp    26d89 <JS_CallInternal+0x4b9>
   26d70:	nopl   0x0(%rax,%rax,1)
   26d75:	data16 cs nopw 0x0(%rax,%rax,1)
   26d80:	add    $0x10,%r12
   26d84:	cmp    %r12,%r13
   26d87:	je     26dc0 <JS_CallInternal+0x4f0>
   26d89:	mov    0x8(%r12),%rax
   26d8e:	cmp    $0xfffffff6,%eax
   26d91:	jbe    26d80 <JS_CallInternal+0x4b0>
   26d93:	mov    (%r12),%rsi
   26d97:	mov    -0x4(%rsi),%ecx
   26d9a:	lea    -0x1(%rcx),%edx
   26d9d:	mov    %edx,-0x4(%rsi)
   26da0:	test   %edx,%edx
   26da2:	jg     26d80 <JS_CallInternal+0x4b0>
   26da4:	mov    0x10(%rbx),%rdi
   26da8:	mov    %rax,%rdx
   26dab:	add    $0x10,%r12
   26daf:	call   1f4e0 <__JS_FreeValueRT>
   26db4:	cmp    %r12,%r13
   26db7:	jne    26d89 <JS_CallInternal+0x4b9>
   26db9:	nopl   0x0(%rax)
   26dc0:	mov    %r14d,%r9d
   26dc3:	mov    -0x1f0(%rbp),%r10
   26dca:	mov    %rbx,%r14
   26dcd:	mov    -0x210(%rbp),%rbx
   26dd4:	add    $0x1,%r9d
   26dd8:	mov    -0x198(%rbp),%rcx
   26ddf:	mov    %rbx,%rax
   26de2:	lea    0x1(%r10),%r13
   26de6:	movslq %r9d,%r9
   26de9:	shl    $0x4,%r9
   26ded:	sub    %r9,%rax
   26df0:	mov    %rcx,(%rax)
   26df3:	mov    -0x188(%rbp),%rcx
   26dfa:	lea    0x10(%rax),%rbx
   26dfe:	mov    %rcx,0x8(%rax)
   26e02:	movzbl (%r10),%eax
   26e06:	mov    %rax,%r12
   26e09:	jmp    *(%r15,%rax,8)
   26e0d:	endbr64
   26e11:	endbr64
   26e15:	mov    0x0(%r13),%eax
   26e19:	lea    0x10(%rbx),%rcx
   26e1d:	lea    0x6(%r13),%r10
   26e21:	xor    %esi,%esi
   26e23:	mov    %rcx,-0x210(%rbp)
   26e2a:	mov    $0x2,%edx
   26e2f:	mov    %r14,%rdi
   26e32:	mov    $0x1,%ecx
   26e37:	mov    %eax,-0x1f0(%rbp)
   26e3d:	movzwl 0x4(%r13),%eax
   26e42:	mov    %r10,-0x220(%rbp)
   26e49:	mov    %ax,-0x230(%rbp)
   26e50:	call   4d2f0 <JS_NewObjectProtoClass>
   26e55:	mov    -0x220(%rbp),%r10
   26e5c:	mov    %rdx,0x8(%rbx)
   26e60:	cmpl   $0x6,0x8(%rbx)
   26e64:	mov    %rax,(%rbx)
   26e67:	je     26ff2 <JS_CallInternal+0x722>
   26e6d:	cmp    $0x78,%r12d
   26e71:	jne    26fb9 <JS_CallInternal+0x6e9>
   26e77:	movzwl -0x230(%rbp),%eax
   26e7e:	mov    -0x190(%rbp),%rcx
   26e85:	mov    (%rcx,%rax,8),%r12
   26e89:	addl   $0x1,-0x4(%r12)
   26e8f:	mov    (%rbx),%rsi
   26e92:	mov    -0x1f0(%rbp),%edx
   26e98:	mov    $0x22,%ecx
   26e9d:	mov    %r14,%rdi
   26ea0:	mov    %r10,-0x220(%rbp)
   26ea7:	call   4bd60 <add_property>
   26eac:	mov    -0x220(%rbp),%r10
   26eb3:	test   %rax,%rax
   26eb6:	je     30bbd <JS_CallInternal+0xa2ed>
   26ebc:	mov    %r12,(%rax)
   26ebf:	mov    -0x1f0(%rbp),%esi
   26ec5:	xor    %edx,%edx
   26ec7:	mov    %r14,%rdi
   26eca:	add    $0x20,%rbx
   26ece:	add    $0x7,%r13
   26ed2:	call   3d600 <__JS_AtomToValue>
   26ed7:	mov    -0x210(%rbp),%rcx
   26ede:	mov    %rax,(%rcx)
   26ee1:	mov    %rdx,0x8(%rcx)
   26ee5:	movzbl -0x1(%r13),%eax
   26eea:	mov    %rax,%r12
   26eed:	mov    (%r15,%rax,8),%rax
   26ef1:	jmp    *%rax
   26ef3:	nopl   0x0(%rax,%rax,1)
   26ef8:	call   37d20 <__js_poll_interrupts>
   26efd:	test   %eax,%eax
   26eff:	je     26977 <JS_CallInternal+0xa7>
   26f05:	xor    %eax,%eax
   26f07:	mov    $0x6,%edx
   26f0c:	mov    -0x38(%rbp),%rcx
   26f10:	sub    %fs:0x28,%rcx
   26f19:	jne    3168b <JS_CallInternal+0xadbb>
   26f1f:	lea    -0x28(%rbp),%rsp
   26f23:	pop    %rbx
   26f24:	pop    %r12
   26f26:	pop    %r13
   26f28:	pop    %r14
   26f2a:	pop    %r15
   26f2c:	pop    %rbp
   26f2d:	ret
   26f2e:	endbr64
   26f32:	mov    -0x10(%rbx),%rax
   26f36:	sub    $0x10,%rbx
   26f3a:	mov    %rax,-0x198(%rbp)
   26f41:	mov    0x8(%rbx),%rax
   26f45:	mov    %rax,-0x188(%rbp)
   26f4c:	mov    -0x150(%rbp),%rax
   26f53:	cmpw   $0x0,0x40(%rax)
   26f58:	jne    2e98c <JS_CallInternal+0x80bc>
   26f5e:	mov    -0x1f8(%rbp),%r12
   26f65:	cmp    %rbx,%r12
   26f68:	jb     26f8d <JS_CallInternal+0x6bd>
   26f6a:	jmp    2706f <JS_CallInternal+0x79f>
   26f6f:	nopw   0x0(%rax,%rax,1)
   26f75:	data16 cs nopw 0x0(%rax,%rax,1)
   26f80:	add    $0x10,%r12
   26f84:	cmp    %rbx,%r12
   26f87:	jae    2706f <JS_CallInternal+0x79f>
   26f8d:	mov    0x8(%r12),%rax
   26f92:	cmp    $0xfffffff6,%eax
   26f95:	jbe    26f80 <JS_CallInternal+0x6b0>
   26f97:	mov    (%r12),%rcx
   26f9b:	mov    -0x4(%rcx),%esi
   26f9e:	lea    -0x1(%rsi),%edx
   26fa1:	mov    %edx,-0x4(%rcx)
   26fa4:	test   %edx,%edx
   26fa6:	jg     26f80 <JS_CallInternal+0x6b0>
   26fa8:	mov    0x10(%r14),%rdi
   26fac:	mov    %rax,%rdx
   26faf:	mov    %rcx,%rsi
   26fb2:	call   1f4e0 <__JS_FreeValueRT>
   26fb7:	jmp    26f80 <JS_CallInternal+0x6b0>
   26fb9:	xor    %ecx,%ecx
   26fbb:	movzwl -0x230(%rbp),%edx
   26fc2:	cmp    $0x77,%r12d
   26fc6:	mov    %r14,%rdi
   26fc9:	mov    -0x160(%rbp),%rsi
   26fd0:	sete   %cl
   26fd3:	mov    %r10,-0x220(%rbp)
   26fda:	call   4b6f0 <get_var_ref>
   26fdf:	mov    -0x220(%rbp),%r10
   26fe6:	test   %rax,%rax
   26fe9:	mov    %rax,%r12
   26fec:	jne    26e8f <JS_CallInternal+0x5bf>
   26ff2:	mov    -0x210(%rbp),%rbx
   26ff9:	nopl   0x0(%rax)
   27000:	mov    -0x158(%rbp),%rax
   27007:	mov    0x4d8(%rax),%rdi
   2700e:	mov    0x4e0(%rax),%rsi
   27015:	call   19cb0 <is_backtrace_needed.isra.0>
   2701a:	test   %eax,%eax
   2701c:	jne    2e34a <JS_CallInternal+0x7a7a>
   27022:	mov    %r10,%r13
   27025:	mov    -0x158(%rbp),%rax
   2702c:	cmpb   $0x0,0x4e8(%rax)
   27033:	je     2723d <JS_CallInternal+0x96d>
   27039:	mov    -0x150(%rbp),%rax
   27040:	movq   $0x6,-0x188(%rbp)
   2704b:	movq   $0x0,-0x198(%rbp)
   27056:	testb  $0x30,0x11(%rax)
   2705a:	je     26f4c <JS_CallInternal+0x67c>
   27060:	mov    -0x160(%rbp),%rax
   27067:	mov    %r13,0x30(%rax)
   2706b:	mov    %rbx,0x40(%rax)
   2706f:	mov    -0x160(%rbp),%rax
   27076:	mov    -0x158(%rbp),%rcx
   2707d:	mov    -0x188(%rbp),%rdx
   27084:	mov    (%rax),%rax
   27087:	mov    %rax,0x4f0(%rcx)
   2708e:	mov    -0x198(%rbp),%rax
   27095:	jmp    26f0c <JS_CallInternal+0x63c>
   2709a:	nopw   0x0(%rax,%rax,1)
   270a0:	testb  $0x4,0x28(%rbp)
   270a4:	je     27277 <JS_CallInternal+0x9a7>
   270aa:	mov    -0x148(%rbp),%rcx
   270b1:	mov    0x58(%rcx),%rbx
   270b5:	mov    0x68(%rcx),%rdi
   270b9:	lea    0x50(%rcx),%rsi
   270bd:	mov    0x24(%rcx),%r9d
   270c1:	mov    0x80(%rcx),%r10
   270c8:	mov    %rsi,-0x160(%rbp)
   270cf:	mov    0x28(%rbx),%rdx
   270d3:	mov    %rbx,-0x1e0(%rbp)
   270da:	mov    0x30(%rbx),%rbx
   270de:	mov    %rdi,-0x1f8(%rbp)
   270e5:	movzwl 0x3a(%rdx),%eax
   270e9:	mov    0x48(%rdx),%r14
   270ed:	mov    %rdx,-0x150(%rbp)
   270f4:	mov    %rbx,-0x190(%rbp)
   270fb:	mov    0x70(%rcx),%rbx
   270ff:	mov    -0x158(%rbp),%rdx
   27106:	shl    $0x4,%rax
   2710a:	add    %rbx,%rax
   2710d:	mov    %rbx,-0x170(%rbp)
   27114:	mov    0x90(%rcx),%rbx
   2711b:	mov    %rax,-0x1d8(%rbp)
   27122:	mov    0x4f0(%rdx),%rax
   27129:	movq   $0x0,0x90(%rcx)
   27134:	mov    %rax,0x50(%rcx)
   27138:	mov    %rsi,0x4f0(%rdx)
   2713f:	test   %r9d,%r9d
   27142:	je     2726b <JS_CallInternal+0x99b>
   27148:	mov    -0x1f8(%rbp),%rax
   2714f:	mov    %rax,-0x1c8(%rbp)
   27156:	jmp    27000 <JS_CallInternal+0x730>
   2715b:	mov    -0x230(%rbp),%esi
   27161:	xor    %edx,%edx
   27163:	mov    %r14,%rdi
   27166:	add    $0x10,%rbx
   2716a:	mov    %r10,-0x1f0(%rbp)
   27171:	call   3d600 <__JS_AtomToValue>
   27176:	mov    -0x1f0(%rbp),%r10
   2717d:	mov    %rax,-0x10(%rbx)
   27181:	mov    %rdx,-0x8(%rbx)
   27185:	mov    -0x200(%rbp),%eax
   2718b:	sub    $0x5,%eax
   2718e:	cltq
   27190:	add    %rax,%r10
   27193:	movzbl (%r10),%eax
   27197:	lea    0x1(%r10),%r13
   2719b:	mov    %rax,%r12
   2719e:	jmp    *(%r15,%rax,8)
   271a2:	mov    -0x158(%rbp),%rbx
   271a9:	lea    (%rax,%rax,4),%rax
   271ad:	shl    $0x3,%rax
   271b1:	add    0x458(%rbx),%rax
   271b8:	mov    0x18(%rax),%rax
   271bc:	test   %rax,%rax
   271bf:	je     27277 <JS_CallInternal+0x9a7>
   271c5:	mov    0x28(%rbp),%ebx
   271c8:	mov    -0x180(%rbp),%rdi
   271cf:	mov    %r15,%r8
   271d2:	mov    %r14,%rcx
   271d5:	mov    -0x164(%rbp),%r9d
   271dc:	mov    %r12,%rsi
   271df:	mov    %r13,%rdx
   271e2:	push   %rbx
   271e3:	push   -0x178(%rbp)
   271e9:	call   *%rax
   271eb:	pop    %rdi
   271ec:	pop    %r8
   271ee:	jmp    26f0c <JS_CallInternal+0x63c>
   271f3:	mov    -0x180(%rbp),%rdi
   271fa:	lea    0xb62cd(%rip),%rsi        # dd4ce <_IO_stdin_used+0x4ce>
   27201:	xor    %eax,%eax
   27203:	call   37c60 <JS_ThrowInternalError>
   27208:	jmp    26f0c <JS_CallInternal+0x63c>
   2720d:	mov    0x10(%r14),%rdi
   27211:	mov    %rcx,%rsi
   27214:	mov    %r12,%rdx
   27217:	mov    %rcx,-0x1f0(%rbp)
   2721e:	call   1f4e0 <__JS_FreeValueRT>
   27223:	mov    -0x1f0(%rbp),%rcx
   2722a:	nopw   0x0(%rax,%rax,1)
   27230:	cmp    $0x5,%r12d
   27234:	je     2dc27 <JS_CallInternal+0x7357>
   2723a:	mov    %r15,%rbx
   2723d:	cmp    %rbx,-0x1d8(%rbp)
   27244:	jae    27039 <JS_CallInternal+0x769>
   2724a:	mov    -0x8(%rbx),%r12
   2724e:	lea    -0x10(%rbx),%r15
   27252:	mov    -0x10(%rbx),%rcx
   27256:	cmp    $0xfffffff6,%r12d
   2725a:	jbe    27230 <JS_CallInternal+0x960>
   2725c:	mov    -0x4(%rcx),%eax
   2725f:	sub    $0x1,%eax
   27262:	mov    %eax,-0x4(%rcx)
   27265:	test   %eax,%eax
   27267:	jg     27230 <JS_CallInternal+0x960>
   27269:	jmp    2720d <JS_CallInternal+0x93d>
   2726b:	mov    %rdi,-0x1c8(%rbp)
   27272:	jmp    26b91 <JS_CallInternal+0x2c1>
   27277:	mov    -0x180(%rbp),%rdi
   2727e:	lea    0xb7915(%rip),%rsi        # deb9a <_IO_stdin_used+0x1b9a>
   27285:	xor    %eax,%eax
   27287:	call   35a80 <JS_ThrowTypeError>
   2728c:	jmp    26f0c <JS_CallInternal+0x63c>
   27291:	mov    -0x1f0(%rbp),%rax
   27298:	mov    -0x1e8(%rbp),%rdx
   2729f:	xor    %r8d,%r8d
   272a2:	mov    %r14,%rdi
   272a5:	mov    -0x230(%rbp),%ecx
   272ab:	mov    %r10,-0x210(%rbp)
   272b2:	mov    %rax,%rsi
   272b5:	call   504a0 <JS_DeleteProperty>
   272ba:	mov    -0x210(%rbp),%r10
   272c1:	test   %eax,%eax
   272c3:	mov    %eax,%r12d
   272c6:	js     27000 <JS_CallInternal+0x730>
   272cc:	mov    -0x8(%rbx),%rax
   272d0:	cmp    $0xfffffff6,%eax
   272d3:	jbe    272ea <JS_CallInternal+0xa1a>
   272d5:	mov    -0x10(%rbx),%rcx
   272d9:	mov    -0x4(%rcx),%edx
   272dc:	sub    $0x1,%edx
   272df:	mov    %edx,-0x4(%rcx)
   272e2:	test   %edx,%edx
   272e4:	jle    3090d <JS_CallInternal+0xa03d>
   272ea:	xor    %eax,%eax
   272ec:	test   %r12d,%r12d
   272ef:	movq   $0x1,-0x8(%rbx)
   272f7:	setne  %al
   272fa:	mov    %rax,-0x10(%rbx)
   272fe:	jmp    27185 <JS_CallInternal+0x8b5>
   27303:	mov    -0x1f0(%rbp),%rax
   2730a:	mov    -0x1e8(%rbp),%rdx
   27311:	mov    %r14,%rdi
   27314:	mov    %r10,-0x210(%rbp)
   2731b:	mov    -0x230(%rbp),%ecx
   27321:	mov    %rax,%rsi
   27324:	call   72840 <JS_HasProperty>
   27329:	mov    -0x210(%rbp),%r10
   27330:	test   %eax,%eax
   27332:	jle    3092f <JS_CallInternal+0xa05f>
   27338:	sub    $0x8,%rsp
   2733c:	mov    -0x20(%rbx),%r8
   27340:	mov    -0x18(%rbx),%r9
   27344:	mov    %r14,%rdi
   27347:	mov    %r10,-0x210(%rbp)
   2734e:	mov    -0x1e8(%rbp),%r11
   27355:	lea    -0x20(%rbx),%r12
   27359:	mov    -0x1f0(%rbp),%r10
   27360:	push   $0x8000
   27365:	push   %r11
   27367:	mov    -0x230(%rbp),%ecx
   2736d:	mov    %r11,%rdx
   27370:	push   %r10
   27372:	mov    %r10,%rsi
   27375:	call   32770 <JS_SetPropertyInternal>
   2737a:	add    $0x20,%rsp
   2737e:	mov    -0x210(%rbp),%r10
   27385:	mov    %eax,%r13d
   27388:	mov    -0x8(%rbx),%rax
   2738c:	cmp    $0xfffffff6,%eax
   2738f:	jbe    273a6 <JS_CallInternal+0xad6>
   27391:	mov    -0x10(%rbx),%rcx
   27395:	mov    -0x4(%rcx),%ebx
   27398:	lea    -0x1(%rbx),%edx
   2739b:	mov    %edx,-0x4(%rcx)
   2739e:	test   %edx,%edx
   273a0:	jle    30974 <JS_CallInternal+0xa0a4>
   273a6:	mov    %r12,%rbx
   273a9:	test   %r13d,%r13d
   273ac:	jns    27185 <JS_CallInternal+0x8b5>
   273b2:	jmp    27000 <JS_CallInternal+0x730>
   273b7:	nopw   0x0(%rax,%rax,1)
   273c0:	mov    -0x1f0(%rbp),%rax
   273c7:	mov    -0x1e8(%rbp),%rdx
   273ce:	mov    %r14,%rdi
   273d1:	mov    %r10,-0x210(%rbp)
   273d8:	mov    -0x230(%rbp),%ecx
   273de:	mov    %rax,%rsi
   273e1:	mov    %rax,%r12
   273e4:	mov    %rdx,%r13
   273e7:	call   72840 <JS_HasProperty>
   273ec:	mov    -0x210(%rbp),%r10
   273f3:	test   %eax,%eax
   273f5:	jle    308a6 <JS_CallInternal+0x9fd6>
   273fb:	sub    $0x8,%rsp
   273ff:	mov    -0x230(%rbp),%ecx
   27405:	mov    %r13,%r9
   27408:	mov    %r12,%rsi
   2740b:	mov    %r10,-0x210(%rbp)
   27412:	mov    -0x1f0(%rbp),%r8
   27419:	mov    %r13,%rdx
   2741c:	mov    %r14,%rdi
   2741f:	push   $0x0
   27421:	call   31a20 <JS_GetPropertyInternal>
   27426:	pop    %r9
   27428:	pop    %r10
   2742a:	cmp    $0x6,%edx
   2742d:	mov    %rax,%rcx
   27430:	mov    -0x210(%rbp),%r10
   27437:	mov    %rdx,%rax
   2743a:	je     27000 <JS_CallInternal+0x730>
   27440:	mov    -0x8(%rbx),%rdx
   27444:	mov    -0x10(%rbx),%rsi
   27448:	mov    %rax,-0x8(%rbx)
   2744c:	mov    %rcx,-0x10(%rbx)
   27450:	cmp    $0xfffffff6,%edx
   27453:	jbe    27185 <JS_CallInternal+0x8b5>
   27459:	mov    -0x4(%rsi),%eax
   2745c:	sub    $0x1,%eax
   2745f:	mov    %eax,-0x4(%rsi)
   27462:	test   %eax,%eax
   27464:	jg     27185 <JS_CallInternal+0x8b5>
   2746a:	mov    0x10(%r14),%rdi
   2746e:	mov    %r10,-0x1f0(%rbp)
   27475:	call   1f4e0 <__JS_FreeValueRT>
   2747a:	mov    -0x1f0(%rbp),%r10
   27481:	jmp    27185 <JS_CallInternal+0x8b5>
   27486:	mov    -0x1f0(%rbp),%rax
   2748d:	mov    -0x1e8(%rbp),%rdx
   27494:	mov    %r14,%rdi
   27497:	mov    %r10,-0x210(%rbp)
   2749e:	mov    -0x230(%rbp),%ecx
   274a4:	mov    %rax,%rsi
   274a7:	mov    %rax,%r12
   274aa:	mov    %rdx,%r13
   274ad:	call   72840 <JS_HasProperty>
   274b2:	mov    -0x210(%rbp),%r10
   274b9:	test   %eax,%eax
   274bb:	js     27000 <JS_CallInternal+0x730>
   274c1:	mov    $0x3,%eax
   274c6:	mov    $0x0,%ecx
   274cb:	jne    2eec4 <JS_CallInternal+0x85f4>
   274d1:	mov    %rcx,(%rbx)
   274d4:	add    $0x10,%rbx
   274d8:	mov    %rax,-0x8(%rbx)
   274dc:	jmp    27185 <JS_CallInternal+0x8b5>
   274e1:	endbr64
   274e5:	endbr64
   274e9:	movzwl 0x0(%r13),%eax
   274ee:	mov    -0x190(%rbp),%rcx
   274f5:	lea    0x2(%r13),%r10
   274f9:	mov    (%rcx,%rax,8),%rcx
   274fd:	lea    0x0(,%rax,8),%r9
   27505:	mov    0x18(%rcx),%rax
   27509:	mov    0x8(%rax),%rdx
   2750d:	cmp    $0x4,%edx
   27510:	je     2df82 <JS_CallInternal+0x76b2>
   27516:	cmpb   $0x0,0x12(%rcx)
   2751a:	jne    2df82 <JS_CallInternal+0x76b2>
   27520:	movdqu -0x10(%rbx),%xmm0
   27525:	mov    (%rax),%rcx
   27528:	movups %xmm0,(%rax)
   2752b:	cmp    $0xfffffff6,%edx
   2752e:	jbe    27541 <JS_CallInternal+0xc71>
   27530:	mov    -0x4(%rcx),%eax
   27533:	sub    $0x1,%eax
   27536:	mov    %eax,-0x4(%rcx)
   27539:	test   %eax,%eax
   2753b:	jle    2ea5a <JS_CallInternal+0x818a>
   27541:	sub    $0x10,%rbx
   27545:	movzbl 0x2(%r13),%eax
   2754a:	add    $0x3,%r13
   2754e:	mov    %rax,%r12
   27551:	mov    (%r15,%rax,8),%rax
   27555:	jmp    *%rax
   27557:	endbr64
   2755b:	endbr64
   2755f:	movzwl 0x0(%r13),%eax
   27564:	mov    -0x190(%rbp),%rsi
   2756b:	lea    0x2(%r13),%r10
   2756f:	lea    0x0(,%rax,8),%rcx
   27577:	mov    (%rsi,%rax,8),%rax
   2757b:	mov    0x18(%rax),%rax
   2757f:	mov    (%rax),%rdx
   27582:	mov    0x8(%rax),%rax
   27586:	cmp    $0x4,%eax
   27589:	je     2eb23 <JS_CallInternal+0x8253>
   2758f:	cmp    $0xfffffff6,%eax
   27592:	jbe    27598 <JS_CallInternal+0xcc8>
   27594:	addl   $0x1,-0x4(%rdx)
   27598:	mov    %rdx,(%rbx)
   2759b:	mov    %rax,0x8(%rbx)
   2759f:	movzbl 0x2(%r13),%eax
   275a4:	add    $0x10,%rbx
   275a8:	add    $0x3,%r13
   275ac:	mov    %rax,%r12
   275af:	mov    (%r15,%rax,8),%rax
   275b3:	jmp    *%rax
   275b5:	endbr64
   275b9:	endbr64
   275bd:	movzwl 0x0(%r13),%r9d
   275c2:	mov    %rbx,%r11
   275c5:	lea    0x2(%r13),%r10
   275c9:	mov    %r14,%rdi
   275cc:	mov    -0x160(%rbp),%rcx
   275d3:	mov    %r10,-0x210(%rbp)
   275da:	mov    %r9,%rax
   275dd:	mov    %r9d,-0x220(%rbp)
   275e4:	shl    $0x4,%rax
   275e8:	mov    %r10,0x30(%rcx)
   275ec:	sub    %rax,%r11
   275ef:	mov    %rax,-0x1f0(%rbp)
   275f6:	mov    -0x20(%r11),%rcx
   275fa:	mov    -0x18(%r11),%r8
   275fe:	mov    -0x10(%r11),%rsi
   27602:	mov    -0x8(%r11),%rdx
   27606:	push   $0x0
   27608:	push   %r11
   2760a:	mov    %r11,-0x230(%rbp)
   27611:	push   $0x3
   27613:	push   $0x0
   27615:	call   268d0 <JS_CallInternal>
   2761a:	add    $0x20,%rsp
   2761e:	mov    -0x210(%rbp),%r10
   27625:	cmp    $0x6,%edx
   27628:	mov    %rax,-0x130(%rbp)
   2762f:	mov    %rdx,-0x128(%rbp)
   27636:	mov    %rax,-0x198(%rbp)
   2763d:	mov    %rdx,-0x188(%rbp)
   27644:	je     27000 <JS_CallInternal+0x730>
   2764a:	cmp    $0x25,%r12d
   2764e:	je     26f4c <JS_CallInternal+0x67c>
   27654:	mov    -0x230(%rbp),%r11
   2765b:	mov    -0x1f0(%rbp),%rax
   27662:	mov    %rbx,-0x1f0(%rbp)
   27669:	mov    %r14,%rbx
   2766c:	lea    -0x20(%r11),%r12
   27670:	lea    (%rax,%r11,1),%r14
   27674:	jmp    2768d <JS_CallInternal+0xdbd>
   27676:	cs nopw 0x0(%rax,%rax,1)
   27680:	add    $0x10,%r12
   27684:	cmp    %r12,%r14
   27687:	je     2d437 <JS_CallInternal+0x6b67>
   2768d:	mov    0x8(%r12),%rax
   27692:	cmp    $0xfffffff6,%eax
   27695:	jbe    27680 <JS_CallInternal+0xdb0>
   27697:	mov    (%r12),%rcx
   2769b:	mov    -0x4(%rcx),%edx
   2769e:	sub    $0x1,%edx
   276a1:	mov    %edx,-0x4(%rcx)
   276a4:	test   %edx,%edx
   276a6:	jg     27680 <JS_CallInternal+0xdb0>
   276a8:	mov    0x10(%rbx),%rdi
   276ac:	mov    %rax,%rdx
   276af:	mov    %rcx,%rsi
   276b2:	call   1f4e0 <__JS_FreeValueRT>
   276b7:	jmp    27680 <JS_CallInternal+0xdb0>
   276b9:	endbr64
   276bd:	endbr64
   276c1:	movzwl 0x0(%r13),%r9d
   276c6:	lea    0x2(%r13),%r10
   276ca:	jmp    26cbc <JS_CallInternal+0x3ec>
   276cf:	endbr64
   276d3:	endbr64
   276d7:	sub    $0x8,%rsp
   276db:	xor    %eax,%eax
   276dd:	cmp    $0x54,%r12d
   276e1:	movzbl 0x4(%r13),%ecx
   276e6:	lea    0x5(%r13),%r10
   276ea:	sete   %al
   276ed:	mov    0x0(%r13),%edx
   276f1:	mov    %rbx,%rsi
   276f4:	mov    %r10,-0x1f0(%rbp)
   276fb:	mov    -0x160(%rbp),%r9
   27702:	mov    %r14,%rdi
   27705:	push   %rax
   27706:	mov    -0x190(%rbp),%r8
   2770d:	call   95080 <js_op_define_class>
   27712:	pop    %rdx
   27713:	mov    -0x1f0(%rbp),%r10
   2771a:	cmp    $0xffffffff,%eax
   2771d:	pop    %rcx
   2771e:	je     27000 <JS_CallInternal+0x730>
   27724:	movzbl 0x5(%r13),%eax
   27729:	add    $0x6,%r13
   2772d:	mov    %rax,%r12
   27730:	mov    (%r15,%rax,8),%rax
   27734:	jmp    *%rax
   27736:	endbr64
   2773a:	endbr64
   2773e:	cmp    $0x52,%r12d
   27742:	sete   -0x210(%rbp)
   27749:	je     2dd76 <JS_CallInternal+0x74a6>
   2774f:	mov    0x0(%r13),%eax
   27753:	lea    0x4(%r13),%r12
   27757:	mov    %eax,-0x1f0(%rbp)
   2775d:	mov    $0xfffffffe,%eax
   27762:	movzbl (%r12),%edx
   27767:	mov    $0x3,%edi
   2776c:	movzbl -0x210(%rbp),%ecx
   27773:	movq   $0x0,-0x240(%rbp)
   2777e:	sub    %ecx,%eax
   27780:	mov    %ecx,-0x24c(%rbp)
   27786:	cltq
   27788:	mov    %rdi,-0x258(%rbp)
   2778f:	shl    $0x4,%rax
   27793:	mov    %rdi,-0x268(%rbp)
   2779a:	movq   $0x3,-0x248(%rbp)
   277a5:	add    %rbx,%rax
   277a8:	mov    (%rax),%rcx
   277ab:	mov    0x8(%rax),%rax
   277af:	mov    %rax,-0x230(%rbp)
   277b6:	mov    %edx,%eax
   277b8:	and    $0x4,%eax
   277bb:	mov    %rcx,-0x220(%rbp)
   277c2:	cmp    $0x1,%al
   277c4:	sbb    %eax,%eax
   277c6:	xor    %esi,%esi
   277c8:	and    $0xfffffffc,%eax
   277cb:	mov    %rsi,-0x260(%rbp)
   277d2:	mov    %rsi,-0x270(%rbp)
   277d9:	add    $0x4505,%eax
   277de:	and    $0x3,%edx
   277e1:	jne    2d5f9 <JS_CallInternal+0x6d29>
   277e7:	or     $0x2202,%eax
   277ec:	mov    -0x10(%rbx),%rcx
   277f0:	lea    -0x10(%rbx),%r13
   277f4:	mov    %r14,%rdi
   277f7:	mov    %eax,-0x250(%rbp)
   277fd:	mov    -0x10(%rbx),%rax
   27801:	mov    %rcx,-0x240(%rbp)
   27808:	mov    -0x1f0(%rbp),%esi
   2780e:	mov    %rax,-0x200(%rbp)
   27815:	mov    -0x8(%rbx),%rcx
   27819:	mov    0x8(%r13),%rax
   2781d:	mov    %rcx,-0x248(%rbp)
   27824:	mov    %rax,-0x238(%rbp)
   2782b:	call   45d00 <js_get_function_name>
   27830:	mov    %rax,%r8
   27833:	mov    %rdx,%r9
   27836:	cmp    $0x6,%r9d
   2783a:	je     2ea50 <JS_CallInternal+0x8180>
   27840:	sub    $0x8,%rsp
   27844:	mov    -0x200(%rbp),%rsi
   2784b:	mov    %r14,%rdi
   2784e:	mov    $0x3a,%ecx
   27853:	push   $0x1
   27855:	mov    -0x238(%rbp),%rdx
   2785c:	call   34b50 <JS_DefinePropertyValue>
   27861:	pop    %rsi
   27862:	pop    %rdi
   27863:	test   %eax,%eax
   27865:	js     2ea50 <JS_CallInternal+0x8180>
   2786b:	mov    -0x220(%rbp),%rcx
   27872:	mov    -0x230(%rbp),%r8
   27879:	mov    %r14,%rdi
   2787c:	mov    -0x200(%rbp),%rsi
   27883:	mov    -0x238(%rbp),%rdx
   2788a:	call   20f90 <js_method_set_home_object>
   2788f:	mov    -0x250(%rbp),%eax
   27895:	sub    $0x8,%rsp
   27899:	mov    -0x1f0(%rbp),%ecx
   2789f:	mov    -0x240(%rbp),%r8
   278a6:	mov    -0x248(%rbp),%r9
   278ad:	mov    %r14,%rdi
   278b0:	mov    -0x220(%rbp),%rsi
   278b7:	mov    -0x230(%rbp),%rdx
   278be:	push   %rax
   278bf:	push   -0x268(%rbp)
   278c5:	push   -0x270(%rbp)
   278cb:	push   -0x258(%rbp)
   278d1:	push   -0x260(%rbp)
   278d7:	call   33c00 <JS_DefineProperty>
   278dc:	add    $0x30,%rsp
   278e0:	mov    %eax,%ecx
   278e2:	mov    0x8(%r13),%rax
   278e6:	cmp    $0xfffffff6,%eax
   278e9:	jbe    27900 <JS_CallInternal+0x1030>
   278eb:	mov    0x0(%r13),%rsi
   278ef:	mov    -0x4(%rsi),%edx
   278f2:	sub    $0x1,%edx
   278f5:	mov    %edx,-0x4(%rsi)
   278f8:	test   %edx,%edx
   278fa:	jle    2e96f <JS_CallInternal+0x809f>
   27900:	cmpb   $0x0,-0x210(%rbp)
   27907:	jne    2d841 <JS_CallInternal+0x6f71>
   2790d:	mov    -0x24c(%rbp),%eax
   27913:	lea    0x1(%r12),%r10
   27918:	add    $0x1,%eax
   2791b:	cltq
   2791d:	shl    $0x4,%rax
   27921:	sub    %rax,%rbx
   27924:	test   %ecx,%ecx
   27926:	js     27000 <JS_CallInternal+0x730>
   2792c:	movzbl 0x1(%r12),%eax
   27932:	lea    0x2(%r12),%r13
   27937:	mov    %rax,%r12
   2793a:	jmp    *(%r15,%rax,8)
   2793e:	endbr64
   27942:	endbr64
   27946:	movq   $0x0,-0x188(%rbp)
   27951:	movq   $0x2,-0x198(%rbp)
   2795c:	jmp    27060 <JS_CallInternal+0x790>
   27961:	endbr64
   27965:	movzwl 0x0(%r13),%eax
   2796a:	mov    -0x150(%rbp),%rcx
   27971:	mov    %rbx,%r12
   27974:	lea    0x2(%r13),%r10
   27978:	shl    $0x5,%rax
   2797c:	add    0x70(%rcx),%rax
   27980:	movzwl 0x1c(%rax),%ecx
   27984:	mov    %rax,%r11
   27987:	mov    %rcx,%rax
   2798a:	mov    %ecx,-0x220(%rbp)
   27990:	shl    $0x4,%rax
   27994:	sub    %rax,%r12
   27997:	mov    %rax,-0x200(%rbp)
   2799e:	mov    -0x160(%rbp),%rax
   279a5:	mov    -0x20(%r12),%rcx
   279aa:	mov    -0x18(%r12),%rdi
   279af:	mov    -0x8(%r12),%r9
   279b4:	mov    -0x10(%r12),%r8
   279b9:	mov    %r10,0x30(%rax)
   279bd:	mov    %rcx,-0x210(%rbp)
   279c4:	mov    %rdi,-0x1f0(%rbp)
   279cb:	mov    %r9,-0x230(%rbp)
   279d2:	cmpb   $0x1,0x1e(%r11)
   279d7:	jne    2fb20 <JS_CallInternal+0x9250>
   279dd:	mov    %rcx,%rax
   279e0:	mov    -0x198(%rbp),%rcx
   279e7:	mov    (%r11),%rsi
   279ea:	mov    %r10,-0x248(%rbp)
   279f1:	mov    %r11,-0x240(%rbp)
   279f8:	mov    %rax,%rdx
   279fb:	mov    %rcx,-0x130(%rbp)
   27a02:	mov    -0x188(%rbp),%rcx
   27a09:	mov    %rcx,-0x128(%rbp)
   27a10:	lea    -0x130(%rbp),%rcx
   27a17:	push   %rcx
   27a18:	mov    %rdi,%rcx
   27a1b:	mov    %r14,%rdi
   27a1e:	push   %r12
   27a20:	mov    %r8,-0x238(%rbp)
   27a27:	call   4cae0 <plan_try>
   27a2c:	mov    -0x130(%rbp),%rcx
   27a33:	mov    -0x238(%rbp),%r8
   27a3a:	mov    -0x248(%rbp),%r10
   27a41:	mov    %rcx,-0x198(%rbp)
   27a48:	mov    -0x128(%rbp),%rcx
   27a4f:	mov    %rcx,-0x188(%rbp)
   27a56:	pop    %r11
   27a58:	mov    -0x240(%rbp),%r11
   27a5f:	pop    %rdx
   27a60:	test   %eax,%eax
   27a62:	jne    27aca <JS_CallInternal+0x11fa>
   27a64:	cmpl   $0xffffffff,0x10(%r11)
   27a69:	je     2ed9f <JS_CallInternal+0x84cf>
   27a6f:	sub    $0x8,%rsp
   27a73:	mov    -0x1f0(%rbp),%rdx
   27a7a:	mov    -0x210(%rbp),%rax
   27a81:	mov    %r10,-0x238(%rbp)
   27a88:	push   %r12
   27a8a:	mov    -0x230(%rbp),%r9
   27a91:	mov    %r11,%rsi
   27a94:	mov    %r14,%rdi
   27a97:	mov    %rdx,%rcx
   27a9a:	mov    %rax,%rdx
   27a9d:	call   9d980 <four_ctor_slow_and_learn>
   27aa2:	mov    -0x238(%rbp),%r10
   27aa9:	mov    %rax,-0x130(%rbp)
   27ab0:	mov    %rax,-0x198(%rbp)
   27ab7:	xor    %eax,%eax
   27ab9:	mov    %rdx,-0x128(%rbp)
   27ac0:	mov    %rdx,-0x188(%rbp)
   27ac7:	pop    %rdi
   27ac8:	pop    %r8
   27aca:	cmpl   $0x6,-0x188(%rbp)
   27ad1:	je     2f94b <JS_CallInternal+0x907b>
   27ad7:	mov    -0x200(%rbp),%rcx
   27ade:	lea    -0x20(%r12),%rax
   27ae3:	mov    %r13,-0x1f0(%rbp)
   27aea:	mov    %rbx,%r13
   27aed:	lea    (%rcx,%r12,1),%rbx
   27af1:	mov    %rax,%r12
   27af4:	jmp    27b0d <JS_CallInternal+0x123d>
   27af6:	cs nopw 0x0(%rax,%rax,1)
   27b00:	add    $0x10,%r12
   27b04:	cmp    %r12,%rbx
   27b07:	je     2d666 <JS_CallInternal+0x6d96>
   27b0d:	mov    0x8(%r12),%rdx
   27b12:	cmp    $0xfffffff6,%edx
   27b15:	jbe    27b00 <JS_CallInternal+0x1230>
   27b17:	mov    (%r12),%rcx
   27b1b:	mov    -0x4(%rcx),%eax
   27b1e:	sub    $0x1,%eax
   27b21:	mov    %eax,-0x4(%rcx)
   27b24:	test   %eax,%eax
   27b26:	jg     27b00 <JS_CallInternal+0x1230>
   27b28:	mov    0x10(%r14),%rdi
   27b2c:	mov    %rcx,%rsi
   27b2f:	call   1f4e0 <__JS_FreeValueRT>
   27b34:	jmp    27b00 <JS_CallInternal+0x1230>
   27b36:	endbr64
   27b3a:	mov    -0x8(%rbx),%rax
   27b3e:	mov    -0x18(%rbx),%r10
   27b42:	mov    -0x20(%rbx),%r9
   27b46:	mov    -0x10(%rbx),%r11
   27b4a:	mov    %rax,-0x1f0(%rbp)
   27b51:	cmp    $0xffffffff,%r10d
   27b55:	jne    27bc0 <JS_CallInternal+0x12f0>
   27b57:	cmpw   $0x17,0x12(%r9)
   27b5d:	jne    27bc0 <JS_CallInternal+0x12f0>
   27b5f:	mov    -0x1f0(%rbp),%eax
   27b65:	test   %eax,%eax
   27b67:	jne    2e120 <JS_CallInternal+0x7850>
   27b6d:	cmp    0x38(%r9),%r11d
   27b71:	jae    27c62 <JS_CallInternal+0x1392>
   27b77:	mov    0x30(%r9),%rax
   27b7b:	mov    %r11d,%r11d
   27b7e:	movzbl (%rax,%r11,1),%r12d
   27b83:	mov    -0x4(%r9),%eax
   27b87:	sub    $0x1,%eax
   27b8a:	mov    %eax,-0x4(%r9)
   27b8e:	test   %eax,%eax
   27b90:	jle    31472 <JS_CallInternal+0xaba2>
   27b96:	mov    %r12,-0x20(%rbx)
   27b9a:	add    $0x1,%r13
   27b9e:	sub    $0x10,%rbx
   27ba2:	movq   $0x0,-0x8(%rbx)
   27baa:	movzbl -0x1(%r13),%eax
   27baf:	mov    %rax,%r12
   27bb2:	mov    (%r15,%rax,8),%rax
   27bb6:	jmp    *%rax
   27bb8:	nopl   0x0(%rax,%rax,1)
   27bc0:	mov    -0x150(%rbp),%rdi
   27bc7:	mov    $0x43,%edx
   27bcc:	mov    %r13,%rsi
   27bcf:	call   14d50 <typed_deopt>
   27bd4:	mov    -0x8(%rbx),%rax
   27bd8:	mov    -0x18(%rbx),%r10
   27bdc:	mov    -0x20(%rbx),%r9
   27be0:	mov    -0x10(%rbx),%r11
   27be4:	mov    %rax,-0x1f0(%rbp)
   27beb:	cmp    $0xffffffff,%r10d
   27bef:	jne    27cab <JS_CallInternal+0x13db>
   27bf5:	test   %eax,%eax
   27bf7:	jne    31856 <JS_CallInternal+0xaf86>
   27bfd:	cmpw   $0x2,0x12(%r9)
   27c03:	jne    27c62 <JS_CallInternal+0x1392>
   27c05:	cmp    0x38(%r9),%r11d
   27c09:	jae    27cab <JS_CallInternal+0x13db>
   27c0f:	mov    %r11d,%r11d
   27c12:	shl    $0x4,%r11
   27c16:	add    0x30(%r9),%r11
   27c1a:	mov    0x8(%r11),%r12
   27c1e:	mov    (%r11),%rax
   27c21:	cmp    $0xfffffff6,%r12d
   27c25:	jbe    27c2b <JS_CallInternal+0x135b>
   27c27:	addl   $0x1,-0x4(%rax)
   27c2b:	cmp    $0xfffffff6,%r10d
   27c2f:	jbe    27c44 <JS_CallInternal+0x1374>
   27c31:	mov    -0x4(%r9),%ecx
   27c35:	lea    -0x1(%rcx),%edx
   27c38:	mov    %edx,-0x4(%r9)
   27c3c:	test   %edx,%edx
   27c3e:	jle    2dc6e <JS_CallInternal+0x739e>
   27c44:	mov    %r12,-0x18(%rbx)
   27c48:	add    $0x1,%r13
   27c4c:	sub    $0x10,%rbx
   27c50:	mov    %rax,-0x10(%rbx)
   27c54:	movzbl -0x1(%r13),%eax
   27c59:	mov    %rax,%r12
   27c5c:	mov    (%r15,%rax,8),%rax
   27c60:	jmp    *%rax
   27c62:	cmp    $0x43,%r12d
   27c66:	jne    27cab <JS_CallInternal+0x13db>
   27c68:	mov    -0x1f0(%rbp),%rdi
   27c6f:	mov    %r9,%rdx
   27c72:	mov    %r11,%rcx
   27c75:	mov    %r13,%rsi
   27c78:	mov    %r10,-0x220(%rbp)
   27c7f:	mov    %rdi,%r8
   27c82:	mov    -0x150(%rbp),%rdi
   27c89:	mov    %r9,-0x210(%rbp)
   27c90:	call   19e20 <typed_get_extra.isra.0>
   27c95:	mov    -0x210(%rbp),%r9
   27c9c:	mov    -0x220(%rbp),%r10
   27ca3:	cmp    $0x4,%edx
   27ca6:	mov    %rdx,%r12
   27ca9:	jne    27c2b <JS_CallInternal+0x135b>
   27cab:	mov    -0x160(%rbp),%rax
   27cb2:	mov    %r10,%rdx
   27cb5:	mov    %r11,%rcx
   27cb8:	mov    %r9,%rsi
   27cbb:	mov    -0x1f0(%rbp),%rdi
   27cc2:	mov    %r9,-0x220(%rbp)
   27cc9:	mov    %r13,0x30(%rax)
   27ccd:	mov    %rdi,%r8
   27cd0:	mov    %r14,%rdi
   27cd3:	mov    %r10,-0x210(%rbp)
   27cda:	call   32060 <JS_GetPropertyValue>
   27cdf:	mov    %rdx,%r12
   27ce2:	cmp    $0x6,%edx
   27ce5:	je     2f08d <JS_CallInternal+0x87bd>
   27ceb:	mov    -0x210(%rbp),%r10
   27cf2:	mov    -0x220(%rbp),%r9
   27cf9:	jmp    27c2b <JS_CallInternal+0x135b>
   27cfe:	endbr64
   27d02:	mov    -0x8(%rbx),%rax
   27d06:	mov    -0x18(%rbx),%r10
   27d0a:	mov    -0x20(%rbx),%r9
   27d0e:	mov    -0x10(%rbx),%r11
   27d12:	mov    %rax,-0x1f0(%rbp)
   27d19:	cmp    $0xffffffff,%r10d
   27d1d:	jne    27bc0 <JS_CallInternal+0x12f0>
   27d23:	cmpw   $0x20,0x12(%r9)
   27d29:	jne    27bc0 <JS_CallInternal+0x12f0>
   27d2f:	mov    -0x1f0(%rbp),%eax
   27d35:	test   %eax,%eax
   27d37:	jne    2e120 <JS_CallInternal+0x7850>
   27d3d:	cmp    0x38(%r9),%r11d
   27d41:	jae    27c62 <JS_CallInternal+0x1392>
   27d47:	mov    0x30(%r9),%rax
   27d4b:	mov    %r11d,%r11d
   27d4e:	mov    (%rax,%r11,8),%r12
   27d52:	mov    -0x4(%r9),%eax
   27d56:	sub    $0x1,%eax
   27d59:	mov    %eax,-0x4(%r9)
   27d5d:	test   %eax,%eax
   27d5f:	jle    31442 <JS_CallInternal+0xab72>
   27d65:	mov    %r12,-0x20(%rbx)
   27d69:	add    $0x1,%r13
   27d6d:	sub    $0x10,%rbx
   27d71:	movq   $0x8,-0x8(%rbx)
   27d79:	movzbl -0x1(%r13),%eax
   27d7e:	mov    %rax,%r12
   27d81:	mov    (%r15,%rax,8),%rax
   27d85:	jmp    *%rax
   27d87:	endbr64
   27d8b:	mov    -0x8(%rbx),%rax
   27d8f:	mov    -0x18(%rbx),%r10
   27d93:	mov    -0x20(%rbx),%r9
   27d97:	mov    -0x10(%rbx),%r11
   27d9b:	mov    %rax,-0x1f0(%rbp)
   27da2:	cmp    $0xffffffff,%r10d
   27da6:	jne    27bc0 <JS_CallInternal+0x12f0>
   27dac:	cmpw   $0x1a,0x12(%r9)
   27db2:	jne    27bc0 <JS_CallInternal+0x12f0>
   27db8:	mov    -0x1f0(%rbp),%eax
   27dbe:	test   %eax,%eax
   27dc0:	jne    2e120 <JS_CallInternal+0x7850>
   27dc6:	cmp    0x38(%r9),%r11d
   27dca:	jae    27c62 <JS_CallInternal+0x1392>
   27dd0:	mov    0x30(%r9),%rax
   27dd4:	mov    %r11d,%r11d
   27dd7:	mov    (%rax,%r11,4),%r12d
   27ddb:	mov    -0x4(%r9),%eax
   27ddf:	sub    $0x1,%eax
   27de2:	mov    %eax,-0x4(%r9)
   27de6:	test   %eax,%eax
   27de8:	jle    310cc <JS_CallInternal+0xa7fc>
   27dee:	mov    %r12,-0x20(%rbx)
   27df2:	add    $0x1,%r13
   27df6:	sub    $0x10,%rbx
   27dfa:	movq   $0x0,-0x8(%rbx)
   27e02:	movzbl -0x1(%r13),%eax
   27e07:	mov    %rax,%r12
   27e0a:	mov    (%r15,%rax,8),%rax
   27e0e:	jmp    *%rax
   27e10:	endbr64
   27e14:	mov    -0x20(%rbx),%rcx
   27e18:	mov    -0x10(%rbx),%rsi
   27e1c:	mov    %r14,%rdi
   27e1f:	add    $0x1,%r13
   27e23:	mov    -0x8(%rbx),%rdx
   27e27:	mov    -0x18(%rbx),%r8
   27e2b:	call   20f90 <js_method_set_home_object>
   27e30:	movzbl -0x1(%r13),%eax
   27e35:	mov    %rax,%r12
   27e38:	mov    (%r15,%rax,8),%rax
   27e3c:	jmp    *%rax
   27e3e:	endbr64
   27e42:	mov    0x30(%r14),%rsi
   27e46:	movzwl 0x0(%r13),%r9d
   27e4b:	lea    0x2(%r13),%r10
   27e4f:	xor    %ecx,%ecx
   27e51:	mov    $0x2,%edx
   27e56:	mov    %r14,%rdi
   27e59:	mov    %r10,-0x1f0(%rbp)
   27e60:	addl   $0x1,-0x4(%rsi)
   27e64:	mov    %r9,%r8
   27e67:	shl    $0x4,%r8
   27e6b:	mov    %r9d,-0x210(%rbp)
   27e72:	sub    %r8,%rbx
   27e75:	mov    %r9,-0x220(%rbp)
   27e7c:	mov    %r8,-0x198(%rbp)
   27e83:	mov    %rbx,%r12
   27e86:	call   4c230 <JS_NewObjectFromShape>
   27e8b:	mov    -0x198(%rbp),%r8
   27e92:	mov    -0x1f0(%rbp),%r10
   27e99:	cmp    $0x6,%edx
   27e9c:	mov    %rdx,-0x188(%rbp)
   27ea3:	mov    -0x210(%rbp),%r9d
   27eaa:	mov    %rax,%rbx
   27ead:	je     2f1f0 <JS_CallInternal+0x8920>
   27eb3:	test   %r9d,%r9d
   27eb6:	jne    2ded7 <JS_CallInternal+0x7607>
   27ebc:	mov    %rbx,%rax
   27ebf:	mov    %rbx,-0x198(%rbp)
   27ec6:	lea    0x10(%r12),%rbx
   27ecb:	add    $0x3,%r13
   27ecf:	mov    %rax,(%r12)
   27ed3:	mov    -0x188(%rbp),%rax
   27eda:	mov    %rax,0x8(%r12)
   27edf:	movzbl -0x1(%r13),%eax
   27ee4:	mov    %rax,%r12
   27ee7:	mov    (%r15,%rax,8),%rax
   27eeb:	jmp    *%rax
   27eed:	endbr64
   27ef1:	mov    -0x150(%rbp),%rax
   27ef8:	mov    %r13,%rdx
   27efb:	mov    %r12d,%ecx
   27efe:	mov    %r14,%rdi
   27f01:	lea    0xb8f40(%rip),%rsi        # e0e48 <_IO_stdin_used+0x3e48>
   27f08:	sub    0x18(%rax),%rdx
   27f0c:	xor    %eax,%eax
   27f0e:	sub    $0x1,%edx
   27f11:	call   37c60 <JS_ThrowInternalError>
   27f16:	mov    %r13,%r10
   27f19:	jmp    27000 <JS_CallInternal+0x730>
   27f1e:	endbr64
   27f22:	mov    -0x28(%rbx),%rdx
   27f26:	mov    -0x30(%rbx),%rcx
   27f2a:	mov    -0x20(%rbx),%rax
   27f2e:	mov    -0x18(%rbx),%rsi
   27f32:	cmp    $0xffffffff,%edx
   27f35:	jne    27fa0 <JS_CallInternal+0x16d0>
   27f37:	cmpw   $0x20,0x12(%rcx)
   27f3c:	jne    27fa0 <JS_CallInternal+0x16d0>
   27f3e:	test   %esi,%esi
   27f40:	jne    2e130 <JS_CallInternal+0x7860>
   27f46:	cmp    0x38(%rcx),%eax
   27f49:	jae    27fcf <JS_CallInternal+0x16ff>
   27f4f:	mov    -0x8(%rbx),%rsi
   27f53:	cmp    $0x8,%esi
   27f56:	je     30bdf <JS_CallInternal+0xa30f>
   27f5c:	test   %esi,%esi
   27f5e:	jne    27fcf <JS_CallInternal+0x16ff>
   27f60:	mov    0x30(%rcx),%rsi
   27f64:	mov    %eax,%eax
   27f66:	pxor   %xmm0,%xmm0
   27f6a:	cvtsi2sdl -0x10(%rbx),%xmm0
   27f6f:	movsd  %xmm0,(%rsi,%rax,8)
   27f74:	cmp    $0xfffffff6,%edx
   27f77:	jbe    27f8a <JS_CallInternal+0x16ba>
   27f79:	mov    -0x4(%rcx),%eax
   27f7c:	sub    $0x1,%eax
   27f7f:	mov    %eax,-0x4(%rcx)
   27f82:	test   %eax,%eax
   27f84:	jle    30e0e <JS_CallInternal+0xa53e>
   27f8a:	movzbl 0x0(%r13),%eax
   27f8f:	sub    $0x30,%rbx
   27f93:	add    $0x1,%r13
   27f97:	mov    %rax,%r12
   27f9a:	mov    (%r15,%rax,8),%rax
   27f9e:	jmp    *%rax
   27fa0:	mov    -0x150(%rbp),%rdi
   27fa7:	mov    $0x46,%edx
   27fac:	mov    %r13,%rsi
   27faf:	call   14d50 <typed_deopt>
   27fb4:	cmpl   $0xffffffff,-0x28(%rbx)
   27fb8:	jne    2d74e <JS_CallInternal+0x6e7e>
   27fbe:	mov    -0x18(%rbx),%r11d
   27fc2:	test   %r11d,%r11d
   27fc5:	jne    2e130 <JS_CallInternal+0x7860>
   27fcb:	mov    -0x20(%rbx),%rax
   27fcf:	mov    -0x30(%rbx),%rdx
   27fd3:	cmpw   $0x2,0x12(%rdx)
   27fd8:	jne    2d744 <JS_CallInternal+0x6e74>
   27fde:	mov    0x38(%rdx),%ecx
   27fe1:	cmp    %ecx,%eax
   27fe3:	jae    2e729 <JS_CallInternal+0x7e59>
   27fe9:	mov    %eax,%eax
   27feb:	movdqu -0x10(%rbx),%xmm0
   27ff0:	shl    $0x4,%rax
   27ff4:	add    0x30(%rdx),%rax
   27ff8:	mov    0x8(%rax),%rdx
   27ffc:	mov    (%rax),%rcx
   27fff:	movups %xmm0,(%rax)
   28002:	cmp    $0xfffffff6,%edx
   28005:	jbe    28018 <JS_CallInternal+0x1748>
   28007:	mov    -0x4(%rcx),%eax
   2800a:	sub    $0x1,%eax
   2800d:	mov    %eax,-0x4(%rcx)
   28010:	test   %eax,%eax
   28012:	jle    2e49f <JS_CallInternal+0x7bcf>
   28018:	mov    -0x28(%rbx),%rax
   2801c:	sub    $0x30,%rbx
   28020:	cmp    $0xfffffff6,%eax
   28023:	jbe    28039 <JS_CallInternal+0x1769>
   28025:	mov    (%rbx),%rcx
   28028:	mov    -0x4(%rcx),%esi
   2802b:	lea    -0x1(%rsi),%edx
   2802e:	mov    %edx,-0x4(%rcx)
   28031:	test   %edx,%edx
   28033:	jle    2e4b0 <JS_CallInternal+0x7be0>
   28039:	movzbl 0x0(%r13),%eax
   2803e:	add    $0x1,%r13
   28042:	mov    %rax,%r12
   28045:	mov    (%r15,%rax,8),%rax
   28049:	jmp    *%rax
   2804b:	endbr64
   2804f:	mov    -0x28(%rbx),%rdx
   28053:	mov    -0x30(%rbx),%rcx
   28057:	mov    -0x20(%rbx),%rax
   2805b:	mov    -0x18(%rbx),%rsi
   2805f:	cmp    $0xffffffff,%edx
   28062:	jne    27fa0 <JS_CallInternal+0x16d0>
   28068:	cmpw   $0x1a,0x12(%rcx)
   2806d:	jne    27fa0 <JS_CallInternal+0x16d0>
   28073:	test   %esi,%esi
   28075:	jne    2e130 <JS_CallInternal+0x7860>
   2807b:	cmp    0x38(%rcx),%eax
   2807e:	jae    27fcf <JS_CallInternal+0x16ff>
   28084:	mov    -0x8(%rbx),%r9d
   28088:	test   %r9d,%r9d
   2808b:	jne    27fcf <JS_CallInternal+0x16ff>
   28091:	mov    -0x10(%rbx),%rdi
   28095:	mov    0x30(%rcx),%rsi
   28099:	mov    %eax,%eax
   2809b:	mov    %edi,(%rsi,%rax,4)
   2809e:	mov    -0x4(%rcx),%eax
   280a1:	sub    $0x1,%eax
   280a4:	mov    %eax,-0x4(%rcx)
   280a7:	test   %eax,%eax
   280a9:	jle    31965 <JS_CallInternal+0xb095>
   280af:	movzbl 0x0(%r13),%eax
   280b4:	sub    $0x30,%rbx
   280b8:	add    $0x1,%r13
   280bc:	mov    %rax,%r12
   280bf:	mov    (%r15,%rax,8),%rax
   280c3:	jmp    *%rax
   280c5:	nopl   (%rax)
   280c8:	endbr64
   280cc:	mov    -0x28(%rbx),%rdx
   280d0:	mov    -0x30(%rbx),%rcx
   280d4:	mov    -0x20(%rbx),%rax
   280d8:	mov    -0x18(%rbx),%rsi
   280dc:	cmp    $0xffffffff,%edx
   280df:	jne    27fa0 <JS_CallInternal+0x16d0>
   280e5:	cmpw   $0x17,0x12(%rcx)
   280ea:	jne    27fa0 <JS_CallInternal+0x16d0>
   280f0:	test   %esi,%esi
   280f2:	jne    2e130 <JS_CallInternal+0x7860>
   280f8:	cmp    0x38(%rcx),%eax
   280fb:	jae    27fcf <JS_CallInternal+0x16ff>
   28101:	mov    -0x8(%rbx),%r10d
   28105:	test   %r10d,%r10d
   28108:	jne    27fcf <JS_CallInternal+0x16ff>
   2810e:	mov    -0x10(%rbx),%rdi
   28112:	mov    0x30(%rcx),%rsi
   28116:	mov    %eax,%eax
   28118:	mov    %dil,(%rsi,%rax,1)
   2811c:	mov    -0x4(%rcx),%eax
   2811f:	sub    $0x1,%eax
   28122:	mov    %eax,-0x4(%rcx)
   28125:	test   %eax,%eax
   28127:	jle    31976 <JS_CallInternal+0xb0a6>
   2812d:	movzbl 0x0(%r13),%eax
   28132:	sub    $0x30,%rbx
   28136:	add    $0x1,%r13
   2813a:	mov    %rax,%r12
   2813d:	mov    (%r15,%rax,8),%rax
   28141:	jmp    *%rax
   28143:	nopl   0x0(%rax,%rax,1)
   28148:	endbr64
   2814c:	mov    -0x160(%rbp),%rax
   28153:	mov    -0x10(%rbx),%rsi
   28157:	mov    %r14,%rdi
   2815a:	mov    -0x8(%rbx),%rdx
   2815e:	mov    %r13,0x30(%rax)
   28162:	lea    -0x10(%rbx),%rax
   28166:	mov    %rax,-0x220(%rbp)
   2816d:	call   48a30 <JS_ValueToAtom>
   28172:	mov    %eax,%r12d
   28175:	test   %r12d,%r12d
   28178:	je     30043 <JS_CallInternal+0x9773>
   2817e:	sub    $0x8,%rsp
   28182:	lea    -0x30(%rbx),%r11
   28186:	lea    -0x20(%rbx),%rax
   2818a:	mov    -0x30(%rbx),%r8
   2818e:	mov    -0x28(%rbx),%r9
   28192:	mov    -0x20(%rbx),%rsi
   28196:	mov    %r12d,%ecx
   28199:	mov    %r14,%rdi
   2819c:	mov    %r11,-0x200(%rbp)
   281a3:	mov    -0x18(%rbx),%rdx
   281a7:	mov    %rax,-0x1f0(%rbp)
   281ae:	push   $0x0
   281b0:	call   31a20 <JS_GetPropertyInternal>
   281b5:	cmp    $0xf2,%r12d
   281bc:	mov    -0x200(%rbp),%r11
   281c3:	mov    %rax,-0x230(%rbp)
   281ca:	mov    %rdx,-0x210(%rbp)
   281d1:	pop    %rax
   281d2:	pop    %rdx
   281d3:	jg     2e4c4 <JS_CallInternal+0x7bf4>
   281d9:	mov    %r13,%r10
   281dc:	cmpl   $0x6,-0x210(%rbp)
   281e3:	je     27000 <JS_CallInternal+0x730>
   281e9:	mov    -0x220(%rbp),%rcx
   281f0:	mov    0x8(%rcx),%rax
   281f4:	cmp    $0xfffffff6,%eax
   281f7:	jbe    2820d <JS_CallInternal+0x193d>
   281f9:	mov    (%rcx),%rcx
   281fc:	mov    -0x4(%rcx),%esi
   281ff:	lea    -0x1(%rsi),%edx
   28202:	mov    %edx,-0x4(%rcx)
   28205:	test   %edx,%edx
   28207:	jle    302eb <JS_CallInternal+0x9a1b>
   2820d:	mov    -0x1f0(%rbp),%rcx
   28214:	mov    0x8(%rcx),%rax
   28218:	cmp    $0xfffffff6,%eax
   2821b:	jbe    28231 <JS_CallInternal+0x1961>
   2821d:	mov    (%rcx),%rcx
   28220:	mov    -0x4(%rcx),%edx
   28223:	sub    $0x1,%edx
   28226:	mov    %edx,-0x4(%rcx)
   28229:	test   %edx,%edx
   2822b:	jle    302b5 <JS_CallInternal+0x99e5>
   28231:	mov    0x8(%r11),%rax
   28235:	cmp    $0xfffffff6,%eax
   28238:	jbe    2824e <JS_CallInternal+0x197e>
   2823a:	mov    (%r11),%rcx
   2823d:	mov    -0x4(%rcx),%esi
   28240:	lea    -0x1(%rsi),%edx
   28243:	mov    %edx,-0x4(%rcx)
   28246:	test   %edx,%edx
   28248:	jle    302d7 <JS_CallInternal+0x9a07>
   2824e:	mov    -0x230(%rbp),%rax
   28255:	add    $0x1,%r13
   28259:	mov    %rax,-0x30(%rbx)
   2825d:	mov    -0x210(%rbp),%rax
   28264:	mov    %rax,-0x28(%rbx)
   28268:	movzbl -0x1(%r13),%eax
   2826d:	mov    -0x1f0(%rbp),%rbx
   28274:	mov    %rax,%r12
   28277:	mov    (%r15,%rax,8),%rax
   2827b:	jmp    *%rax
   2827d:	endbr64
   28281:	mov    -0x160(%rbp),%rax
   28288:	mov    -0x10(%rbx),%rsi
   2828c:	mov    %r14,%rdi
   2828f:	mov    -0x8(%rbx),%rdx
   28293:	mov    %r13,0x30(%rax)
   28297:	call   48a30 <JS_ValueToAtom>
   2829c:	mov    %eax,%r12d
   2829f:	test   %r12d,%r12d
   282a2:	je     3123c <JS_CallInternal+0xa96c>
   282a8:	mov    -0x18(%rbx),%rdx
   282ac:	cmp    $0x3,%edx
   282af:	je     3004b <JS_CallInternal+0x977b>
   282b5:	mov    -0x20(%rbx),%rsi
   282b9:	mov    %r12d,%ecx
   282bc:	mov    %r14,%rdi
   282bf:	call   72840 <JS_HasProperty>
   282c4:	test   %eax,%eax
   282c6:	jle    30652 <JS_CallInternal+0x9d82>
   282cc:	sub    $0x8,%rsp
   282d0:	mov    -0x20(%rbx),%rsi
   282d4:	mov    -0x18(%rbx),%rdx
   282d8:	mov    %r12d,%ecx
   282db:	push   $0x0
   282dd:	mov    %r14,%rdi
   282e0:	mov    %rsi,%r8
   282e3:	mov    %rdx,%r9
   282e6:	call   31a20 <JS_GetPropertyInternal>
   282eb:	pop    %rsi
   282ec:	pop    %rdi
   282ed:	mov    %rdx,%rcx
   282f0:	cmp    $0xf2,%r12d
   282f7:	jg     2e916 <JS_CallInternal+0x8046>
   282fd:	mov    %r13,%r10
   28300:	cmp    $0x6,%edx
   28303:	je     27000 <JS_CallInternal+0x730>
   28309:	mov    %rax,(%rbx)
   2830c:	add    $0x1,%r13
   28310:	add    $0x10,%rbx
   28314:	mov    %rcx,-0x8(%rbx)
   28318:	movzbl -0x1(%r13),%eax
   2831d:	mov    %rax,%r12
   28320:	mov    (%r15,%rax,8),%rax
   28324:	jmp    *%rax
   28326:	endbr64
   2832a:	mov    -0x18(%rbx),%rdx
   2832e:	mov    -0x8(%rbx),%rax
   28332:	cmp    $0xffffffff,%edx
   28335:	jne    30494 <JS_CallInternal+0x9bc4>
   2833b:	test   %eax,%eax
   2833d:	jne    2e4f5 <JS_CallInternal+0x7c25>
   28343:	mov    -0x20(%rbx),%rcx
   28347:	mov    -0x10(%rbx),%rdx
   2834b:	cmpw   $0x2,0x12(%rcx)
   28350:	jne    2e56c <JS_CallInternal+0x7c9c>
   28356:	cmp    0x38(%rcx),%edx
   28359:	jae    2e56c <JS_CallInternal+0x7c9c>
   2835f:	mov    %edx,%eax
   28361:	shl    $0x4,%rax
   28365:	add    0x30(%rcx),%rax
   28369:	mov    (%rax),%rdx
   2836c:	mov    0x8(%rax),%rax
   28370:	cmp    $0xfffffff6,%eax
   28373:	jbe    28379 <JS_CallInternal+0x1aa9>
   28375:	addl   $0x1,-0x4(%rdx)
   28379:	mov    %rdx,(%rbx)
   2837c:	add    $0x1,%r13
   28380:	add    $0x10,%rbx
   28384:	mov    %rax,-0x8(%rbx)
   28388:	movzbl -0x1(%r13),%eax
   2838d:	mov    %rax,%r12
   28390:	mov    (%r15,%rax,8),%rax
   28394:	jmp    *%rax
   28396:	endbr64
   2839a:	mov    -0x18(%rbx),%rsi
   2839e:	mov    -0x20(%rbx),%rdx
   283a2:	mov    -0x10(%rbx),%rax
   283a6:	mov    -0x8(%rbx),%rcx
   283aa:	cmp    $0xffffffff,%esi
   283ad:	jne    2e1b1 <JS_CallInternal+0x78e1>
   283b3:	test   %ecx,%ecx
   283b5:	jne    2e1b1 <JS_CallInternal+0x78e1>
   283bb:	cmpw   $0x2,0x12(%rdx)
   283c0:	jne    2e1b1 <JS_CallInternal+0x78e1>
   283c6:	cmp    0x38(%rdx),%eax
   283c9:	jae    2e1b1 <JS_CallInternal+0x78e1>
   283cf:	mov    %eax,%eax
   283d1:	shl    $0x4,%rax
   283d5:	add    0x30(%rdx),%rax
   283d9:	mov    (%rax),%rdx
   283dc:	mov    0x8(%rax),%rax
   283e0:	cmp    $0xfffffff6,%eax
   283e3:	jbe    283e9 <JS_CallInternal+0x1b19>
   283e5:	addl   $0x1,-0x4(%rdx)
   283e9:	mov    %rdx,-0x10(%rbx)
   283ed:	add    $0x1,%r13
   283f1:	mov    %rax,-0x8(%rbx)
   283f5:	movzbl -0x1(%r13),%eax
   283fa:	mov    %rax,%r12
   283fd:	mov    (%r15,%rax,8),%rax
   28401:	jmp    *%rax
   28403:	endbr64
   28407:	jmp    27bd4 <JS_CallInternal+0x1304>
   2840c:	endbr64
   28410:	mov    -0x160(%rbp),%rax
   28417:	mov    -0x8(%rbx),%r12
   2841b:	mov    -0x10(%rbx),%r10
   2841f:	mov    %r13,0x30(%rax)
   28423:	cmp    $0xffffffff,%r12d
   28427:	je     2dc90 <JS_CallInternal+0x73c0>
   2842d:	cmp    $0x2,%r12d
   28431:	je     2dc90 <JS_CallInternal+0x73c0>
   28437:	cmp    $0xfffffff6,%r12d
   2843b:	jbe    28450 <JS_CallInternal+0x1b80>
   2843d:	mov    -0x4(%r10),%eax
   28441:	sub    $0x1,%eax
   28444:	mov    %eax,-0x4(%r10)
   28448:	test   %eax,%eax
   2844a:	jle    2ee0b <JS_CallInternal+0x853b>
   28450:	movzbl 0x0(%r13),%eax
   28455:	sub    $0x10,%rbx
   28459:	add    $0x1,%r13
   2845d:	mov    %rax,%r12
   28460:	mov    (%r15,%rax,8),%rax
   28464:	jmp    *%rax
   28466:	endbr64
   2846a:	mov    0x0(%r13),%ecx
   2846e:	mov    -0x10(%rbx),%rsi
   28472:	lea    0x4(%r13),%r10
   28476:	mov    %r14,%rdi
   28479:	mov    -0x8(%rbx),%rdx
   2847d:	mov    %r10,-0x1f0(%rbp)
   28484:	call   3db50 <JS_DefineObjectName.constprop.0>
   28489:	mov    -0x1f0(%rbp),%r10
   28490:	cmp    $0xffffffff,%eax
   28493:	je     27000 <JS_CallInternal+0x730>
   28499:	movzbl 0x4(%r13),%eax
   2849e:	add    $0x5,%r13
   284a2:	mov    %rax,%r12
   284a5:	mov    (%r15,%rax,8),%rax
   284a9:	jmp    *%rax
   284ab:	endbr64
   284af:	sub    $0x8,%rsp
   284b3:	lea    0x4(%r13),%r10
   284b7:	mov    -0x10(%rbx),%r8
   284bb:	mov    -0x8(%rbx),%r9
   284bf:	mov    %r10,-0x1f0(%rbp)
   284c6:	mov    0x0(%r13),%ecx
   284ca:	mov    %r14,%rdi
   284cd:	mov    -0x20(%rbx),%rsi
   284d1:	mov    -0x18(%rbx),%rdx
   284d5:	push   $0x4007
   284da:	call   34b50 <JS_DefinePropertyValue>
   284df:	pop    %r8
   284e1:	mov    -0x1f0(%rbp),%r10
   284e8:	test   %eax,%eax
   284ea:	pop    %r9
   284ec:	js     3048b <JS_CallInternal+0x9bbb>
   284f2:	movzbl 0x4(%r13),%eax
   284f7:	sub    $0x10,%rbx
   284fb:	add    $0x5,%r13
   284ff:	mov    %rax,%r12
   28502:	mov    (%r15,%rax,8),%rax
   28506:	jmp    *%rax
   28508:	endbr64
   2850c:	mov    -0x20(%rbx),%rcx
   28510:	mov    -0x10(%rbx),%rsi
   28514:	mov    %r14,%rdi
   28517:	mov    -0x8(%rbx),%rdx
   2851b:	mov    -0x18(%rbx),%r8
   2851f:	call   48e10 <JS_DefineObjectNameComputed.constprop.0>
   28524:	mov    %r13,%r10
   28527:	cmp    $0xffffffff,%eax
   2852a:	je     27000 <JS_CallInternal+0x730>
   28530:	movzbl 0x0(%r13),%eax
   28535:	add    $0x1,%r13
   28539:	mov    %rax,%r12
   2853c:	mov    (%r15,%rax,8),%rax
   28540:	jmp    *%rax
   28542:	endbr64
   28546:	mov    -0x8(%rbx),%rcx
   2854a:	lea    -0x20(%rbx),%rax
   2854e:	mov    -0x30(%rbx),%r8
   28552:	mov    -0x20(%rbx),%rsi
   28556:	mov    -0x10(%rbx),%r12
   2855a:	mov    %rax,-0x1f0(%rbp)
   28561:	mov    %rcx,-0x210(%rbp)
   28568:	mov    -0x18(%rbx),%rax
   2856c:	cmpl   $0xffffffff,-0x28(%rbx)
   28570:	jne    30467 <JS_CallInternal+0x9b97>
   28576:	cmp    $0xfffffff8,%eax
   28579:	jne    2fdfe <JS_CallInternal+0x952e>
   2857f:	mov    0x10(%r14),%rdi
   28583:	mov    %r8,-0x220(%rbp)
   2858a:	call   18ab0 <js_get_atom_index>
   2858f:	mov    -0x220(%rbp),%r8
   28596:	mov    %eax,%esi
   28598:	mov    0x18(%r8),%rcx
   2859c:	mov    %esi,%edx
   2859e:	mov    0x18(%rcx),%eax
   285a1:	and    %eax,%edx
   285a3:	mov    0x38(%rcx,%rdx,4),%edx
   285a7:	test   %rdx,%rdx
   285aa:	je     2d7db <JS_CallInternal+0x6f0b>
   285b0:	lea    0x3c(,%rax,4),%rdi
   285b8:	lea    -0x8(%rdi,%rdx,8),%rax
   285bd:	add    %rcx,%rax
   285c0:	cmp    %esi,0x4(%rax)
   285c3:	jne    2d7cd <JS_CallInternal+0x6efd>
   285c9:	lea    0xb4b74(%rip),%rcx        # dd144 <_IO_stdin_used+0x144>
   285d0:	lea    0xb8899(%rip),%rdx        # e0e70 <_IO_stdin_used+0x3e70>
   285d7:	mov    %r14,%rdi
   285da:	xor    %eax,%eax
   285dc:	call   35c90 <__JS_ThrowTypeErrorAtom>
   285e1:	mov    %r13,%r10
   285e4:	cmpl   $0xfffffff6,-0x210(%rbp)
   285eb:	jbe    28602 <JS_CallInternal+0x1d32>
   285ed:	mov    -0x4(%r12),%eax
   285f2:	sub    $0x1,%eax
   285f5:	mov    %eax,-0x4(%r12)
   285fa:	test   %eax,%eax
   285fc:	jle    30bf4 <JS_CallInternal+0xa324>
   28602:	mov    -0x1f0(%rbp),%rbx
   28609:	mov    0x8(%rbx),%rax
   2860d:	cmp    $0xfffffff6,%eax
   28610:	jbe    27000 <JS_CallInternal+0x730>
   28616:	mov    -0x1f0(%rbp),%rbx
   2861d:	mov    (%rbx),%rcx
   28620:	mov    -0x4(%rcx),%esi
   28623:	lea    -0x1(%rsi),%edx
   28626:	mov    %edx,-0x4(%rcx)
   28629:	test   %edx,%edx
   2862b:	jg     27000 <JS_CallInternal+0x730>
   28631:	mov    0x10(%r14),%rdi
   28635:	mov    %rax,%rdx
   28638:	mov    %rcx,%rsi
   2863b:	mov    %r10,-0x1f0(%rbp)
   28642:	call   1f4e0 <__JS_FreeValueRT>
   28647:	mov    -0x1f0(%rbp),%r10
   2864e:	jmp    27000 <JS_CallInternal+0x730>
   28653:	nopl   0x0(%rax,%rax,1)
   28658:	endbr64
   2865c:	lea    -0x20(%rbx),%rax
   28660:	mov    (%rax),%rdi
   28663:	lea    -0x10(%rbx),%r12
   28667:	sub    $0x30,%rbx
   2866b:	mov    0x8(%rax),%rax
   2866f:	mov    (%rbx),%rdx
   28672:	mov    (%r12),%rsi
   28676:	mov    0x8(%r12),%rcx
   2867b:	mov    %rdi,-0x1f0(%rbp)
   28682:	mov    %rax,-0x210(%rbp)
   28689:	cmpl   $0xffffffff,0x8(%rbx)
   2868d:	jne    2fd05 <JS_CallInternal+0x9435>
   28693:	cmp    $0xfffffff8,%ecx
   28696:	jne    2f782 <JS_CallInternal+0x8eb2>
   2869c:	mov    0x10(%r14),%rdi
   286a0:	mov    %rdx,-0x230(%rbp)
   286a7:	mov    %rdi,-0x220(%rbp)
   286ae:	call   18ab0 <js_get_atom_index>
   286b3:	mov    -0x230(%rbp),%rdx
   286ba:	mov    %eax,%esi
   286bc:	mov    0x18(%rdx),%r8
   286c0:	mov    0x18(%r8),%ecx
   286c4:	and    %ecx,%eax
   286c6:	mov    0x38(%r8,%rax,4),%eax
   286cb:	test   %rax,%rax
   286ce:	je     305cf <JS_CallInternal+0x9cff>
   286d4:	mov    -0x220(%rbp),%rdi
   286db:	lea    0x3c(,%rcx,4),%rcx
   286e3:	sub    $0x1,%rax
   286e7:	lea    (%rcx,%rax,8),%r9
   286eb:	add    %r8,%r9
   286ee:	cmp    %esi,0x4(%r9)
   286f2:	jne    305c1 <JS_CallInternal+0x9cf1>
   286f8:	mov    -0x1f0(%rbp),%rsi
   286ff:	shl    $0x4,%rax
   28703:	add    0x20(%rdx),%rax
   28707:	mov    (%rax),%rcx
   2870a:	mov    0x8(%rax),%rdx
   2870e:	mov    %rsi,(%rax)
   28711:	mov    -0x210(%rbp),%rsi
   28718:	mov    %rsi,0x8(%rax)
   2871c:	cmp    $0xfffffff6,%edx
   2871f:	jbe    28732 <JS_CallInternal+0x1e62>
   28721:	mov    -0x4(%rcx),%eax
   28724:	sub    $0x1,%eax
   28727:	mov    %eax,-0x4(%rcx)
   2872a:	test   %eax,%eax
   2872c:	jle    2fd1b <JS_CallInternal+0x944b>
   28732:	mov    0x8(%rbx),%rax
   28736:	cmp    $0xfffffff6,%eax
   28739:	ja     2dd30 <JS_CallInternal+0x7460>
   2873f:	mov    0x8(%r12),%rax
   28744:	cmp    $0xfffffff6,%eax
   28747:	jbe    2875e <JS_CallInternal+0x1e8e>
   28749:	mov    (%r12),%rdx
   2874d:	mov    -0x4(%rdx),%ecx
   28750:	sub    $0x1,%ecx
   28753:	mov    %ecx,-0x4(%rdx)
   28756:	test   %ecx,%ecx
   28758:	jle    2f06c <JS_CallInternal+0x879c>
   2875e:	movzbl 0x0(%r13),%eax
   28763:	add    $0x1,%r13
   28767:	mov    %rax,%r12
   2876a:	mov    (%r15,%rax,8),%rax
   2876e:	jmp    *%rax
   28770:	endbr64
   28774:	lea    -0x10(%rbx),%rax
   28778:	lea    -0x20(%rbx),%rcx
   2877c:	mov    -0x20(%rbx),%r9
   28780:	mov    -0x10(%rbx),%rdx
   28784:	mov    %rax,-0x1f0(%rbp)
   2878b:	mov    -0x8(%rbx),%r12
   2878f:	mov    %rcx,-0x210(%rbp)
   28796:	cmpl   $0xffffffff,-0x18(%rbx)
   2879a:	jne    2f754 <JS_CallInternal+0x8e84>
   287a0:	cmp    $0xfffffff8,%r12d
   287a4:	jne    2f727 <JS_CallInternal+0x8e57>
   287aa:	mov    0x10(%r14),%rdi
   287ae:	mov    %rdx,%rsi
   287b1:	mov    %r9,-0x230(%rbp)
   287b8:	mov    %rdx,-0x220(%rbp)
   287bf:	mov    %rdi,-0x200(%rbp)
   287c6:	call   18ab0 <js_get_atom_index>
   287cb:	mov    -0x230(%rbp),%r9
   287d2:	mov    %eax,%edi
   287d4:	mov    0x18(%r9),%rsi
   287d8:	mov    0x18(%rsi),%ecx
   287db:	and    %ecx,%eax
   287dd:	mov    0x38(%rsi,%rax,4),%eax
   287e1:	test   %rax,%rax
   287e4:	je     2fc60 <JS_CallInternal+0x9390>
   287ea:	mov    -0x220(%rbp),%rdx
   287f1:	lea    0x3c(,%rcx,4),%r8
   287f9:	sub    $0x1,%rax
   287fd:	lea    (%r8,%rax,8),%rcx
   28801:	add    %rsi,%rcx
   28804:	cmp    %edi,0x4(%rcx)
   28807:	jne    2fc53 <JS_CallInternal+0x9383>
   2880d:	shl    $0x4,%rax
   28811:	add    0x20(%r9),%rax
   28815:	mov    (%rax),%rcx
   28818:	mov    0x8(%rax),%rax
   2881c:	cmp    $0xfffffff6,%eax
   2881f:	jbe    28825 <JS_CallInternal+0x1f55>
   28821:	addl   $0x1,-0x4(%rcx)
   28825:	mov    %eax,%r8d
   28828:	cmp    $0xfffffff6,%r12d
   2882c:	jbe    2883f <JS_CallInternal+0x1f6f>
   2882e:	mov    -0x4(%rdx),%esi
   28831:	sub    $0x1,%esi
   28834:	mov    %esi,-0x4(%rdx)
   28837:	test   %esi,%esi
   28839:	jle    2f13e <JS_CallInternal+0x886e>
   2883f:	mov    -0x210(%rbp),%rsi
   28846:	mov    0x8(%rsi),%rsi
   2884a:	cmp    $0xfffffff6,%esi
   2884d:	jbe    2886a <JS_CallInternal+0x1f9a>
   2884f:	mov    -0x210(%rbp),%rdx
   28856:	mov    (%rdx),%rdi
   28859:	mov    -0x4(%rdi),%edx
   2885c:	sub    $0x1,%edx
   2885f:	mov    %edx,-0x4(%rdi)
   28862:	test   %edx,%edx
   28864:	jle    2f17f <JS_CallInternal+0x88af>
   2886a:	mov    %rcx,-0x20(%rbx)
   2886e:	mov    %rax,-0x18(%rbx)
   28872:	cmp    $0x6,%r8d
   28876:	je     2fcbe <JS_CallInternal+0x93ee>
   2887c:	movzbl 0x0(%r13),%eax
   28881:	mov    -0x1f0(%rbp),%rbx
   28888:	add    $0x1,%r13
   2888c:	mov    %rax,%r12
   2888f:	mov    (%r15,%rax,8),%rax
   28893:	jmp    *%rax
   28895:	endbr64
   28899:	mov    0x0(%r13),%esi
   2889d:	lea    0x4(%r13),%r10
   288a1:	mov    %r14,%rdi
   288a4:	mov    %r10,-0x1f0(%rbp)
   288ab:	call   38160 <JS_NewSymbolFromAtom.constprop.0>
   288b0:	mov    -0x1f0(%rbp),%r10
   288b7:	cmp    $0x6,%edx
   288ba:	je     27000 <JS_CallInternal+0x730>
   288c0:	mov    %rax,(%rbx)
   288c3:	add    $0x5,%r13
   288c7:	add    $0x10,%rbx
   288cb:	mov    %rdx,-0x8(%rbx)
   288cf:	movzbl -0x1(%r13),%eax
   288d4:	mov    %rax,%r12
   288d7:	mov    (%r15,%rax,8),%rax
   288db:	jmp    *%rax
   288dd:	endbr64
   288e1:	movzwl 0x0(%r13),%eax
   288e6:	shl    $0x4,%rax
   288ea:	add    -0x170(%rbp),%rax
   288f1:	mov    (%rax),%rdx
   288f4:	mov    0x8(%rax),%rax
   288f8:	cmp    $0xfffffff6,%eax
   288fb:	jbe    28901 <JS_CallInternal+0x2031>
   288fd:	addl   $0x1,-0x4(%rdx)
   28901:	mov    %rdx,(%rbx)
   28904:	add    $0x3,%r13
   28908:	add    $0x10,%rbx
   2890c:	mov    %rax,-0x8(%rbx)
   28910:	movzbl -0x1(%r13),%eax
   28915:	mov    %rax,%r12
   28918:	mov    (%r15,%rax,8),%rax
   2891c:	jmp    *%rax
   2891e:	endbr64
   28922:	movzwl 0x0(%r13),%eax
   28927:	movdqu -0x10(%rbx),%xmm0
   2892c:	shl    $0x4,%rax
   28930:	add    -0x1c8(%rbp),%rax
   28937:	mov    0x8(%rax),%rdx
   2893b:	mov    (%rax),%rcx
   2893e:	movups %xmm0,(%rax)
   28941:	cmp    $0xfffffff6,%edx
   28944:	jbe    28957 <JS_CallInternal+0x2087>
   28946:	mov    -0x4(%rcx),%eax
   28949:	sub    $0x1,%eax
   2894c:	mov    %eax,-0x4(%rcx)
   2894f:	test   %eax,%eax
   28951:	jle    2f1bd <JS_CallInternal+0x88ed>
   28957:	movzbl 0x2(%r13),%eax
   2895c:	sub    $0x10,%rbx
   28960:	add    $0x3,%r13
   28964:	mov    %rax,%r12
   28967:	mov    (%r15,%rax,8),%rax
   2896b:	jmp    *%rax
   2896d:	endbr64
   28971:	movzwl 0x0(%r13),%eax
   28976:	shl    $0x4,%rax
   2897a:	add    -0x1c8(%rbp),%rax
   28981:	mov    (%rax),%rdx
   28984:	mov    0x8(%rax),%rax
   28988:	cmp    $0xfffffff6,%eax
   2898b:	jbe    28991 <JS_CallInternal+0x20c1>
   2898d:	addl   $0x1,-0x4(%rdx)
   28991:	mov    %rdx,(%rbx)
   28994:	add    $0x3,%r13
   28998:	add    $0x10,%rbx
   2899c:	mov    %rax,-0x8(%rbx)
   289a0:	movzbl -0x1(%r13),%eax
   289a5:	mov    %rax,%r12
   289a8:	mov    (%r15,%rax,8),%rax
   289ac:	jmp    *%rax
   289ae:	endbr64
   289b2:	mov    -0x8(%rbx),%rsi
   289b6:	movzwl 0x0(%r13),%eax
   289bb:	mov    -0x10(%rbx),%rcx
   289bf:	cmp    $0xfffffff6,%esi
   289c2:	jbe    289c8 <JS_CallInternal+0x20f8>
   289c4:	addl   $0x1,-0x4(%rcx)
   289c8:	shl    $0x4,%rax
   289cc:	add    -0x170(%rbp),%rax
   289d3:	mov    0x8(%rax),%rdx
   289d7:	mov    (%rax),%rdi
   289da:	mov    %rsi,0x8(%rax)
   289de:	mov    %rcx,(%rax)
   289e1:	cmp    $0xfffffff6,%edx
   289e4:	jbe    289f7 <JS_CallInternal+0x2127>
   289e6:	mov    -0x4(%rdi),%eax
   289e9:	sub    $0x1,%eax
   289ec:	mov    %eax,-0x4(%rdi)
   289ef:	test   %eax,%eax
   289f1:	jle    2f1ce <JS_CallInternal+0x88fe>
   289f7:	movzbl 0x2(%r13),%eax
   289fc:	add    $0x3,%r13
   28a00:	mov    %rax,%r12
   28a03:	mov    (%r15,%rax,8),%rax
   28a07:	jmp    *%rax
   28a09:	endbr64
   28a0d:	movzwl 0x0(%r13),%eax
   28a12:	movdqu -0x10(%rbx),%xmm0
   28a17:	shl    $0x4,%rax
   28a1b:	add    -0x170(%rbp),%rax
   28a22:	mov    0x8(%rax),%rdx
   28a26:	mov    (%rax),%rcx
   28a29:	movups %xmm0,(%rax)
   28a2c:	cmp    $0xfffffff6,%edx
   28a2f:	jbe    28a42 <JS_CallInternal+0x2172>
   28a31:	mov    -0x4(%rcx),%eax
   28a34:	sub    $0x1,%eax
   28a37:	mov    %eax,-0x4(%rcx)
   28a3a:	test   %eax,%eax
   28a3c:	jle    2f1df <JS_CallInternal+0x890f>
   28a42:	movzbl 0x2(%r13),%eax
   28a47:	sub    $0x10,%rbx
   28a4b:	add    $0x3,%r13
   28a4f:	mov    %rax,%r12
   28a52:	mov    (%r15,%rax,8),%rax
   28a56:	jmp    *%rax
   28a58:	endbr64
   28a5c:	mov    -0x10(%rbx),%rcx
   28a60:	mov    -0x20(%rbx),%rsi
   28a64:	lea    -0x10(%rbx),%r9
   28a68:	mov    %r14,%rdi
   28a6b:	mov    -0x18(%rbx),%rdx
   28a6f:	mov    -0x160(%rbp),%rax
   28a76:	mov    %r9,-0x1f0(%rbp)
   28a7d:	mov    -0x8(%rbx),%r8
   28a81:	mov    %r13,0x30(%rax)
   28a85:	call   b79a0 <js_dynamic_import>
   28a8a:	mov    -0x1f0(%rbp),%r9
   28a91:	mov    %r13,%r10
   28a94:	cmp    $0x6,%edx
   28a97:	mov    %rdx,%r12
   28a9a:	je     27000 <JS_CallInternal+0x730>
   28aa0:	mov    -0x18(%rbx),%rcx
   28aa4:	cmp    $0xfffffff6,%ecx
   28aa7:	jbe    28abe <JS_CallInternal+0x21ee>
   28aa9:	mov    -0x20(%rbx),%rsi
   28aad:	mov    -0x4(%rsi),%ebx
   28ab0:	lea    -0x1(%rbx),%edx
   28ab3:	mov    %edx,-0x4(%rsi)
   28ab6:	test   %edx,%edx
   28ab8:	jle    2fbf9 <JS_CallInternal+0x9329>
   28abe:	mov    0x8(%r9),%rcx
   28ac2:	cmp    $0xfffffff6,%ecx
   28ac5:	jbe    28adb <JS_CallInternal+0x220b>
   28ac7:	mov    (%r9),%rsi
   28aca:	mov    -0x4(%rsi),%ebx
   28acd:	lea    -0x1(%rbx),%edx
   28ad0:	mov    %edx,-0x4(%rsi)
   28ad3:	test   %edx,%edx
   28ad5:	jle    2fc26 <JS_CallInternal+0x9356>
   28adb:	mov    %r12,-0x8(%r9)
   28adf:	mov    %r9,%rbx
   28ae2:	add    $0x1,%r13
   28ae6:	mov    %rax,-0x10(%r9)
   28aea:	movzbl -0x1(%r13),%eax
   28aef:	mov    %rax,%r12
   28af2:	mov    (%r15,%rax,8),%rax
   28af6:	jmp    *%rax
   28af8:	endbr64
   28afc:	movzwl 0x0(%r13),%eax
   28b01:	lea    0x2(%r13),%r10
   28b05:	mov    -0x10(%rbx),%rdx
   28b09:	mov    %r14,%rdi
   28b0c:	mov    -0x8(%rbx),%rcx
   28b10:	lea    -0x134(%rbp),%rsi
   28b17:	mov    %r10,-0x210(%rbp)
   28b1e:	mov    %ax,-0x220(%rbp)
   28b25:	mov    -0x160(%rbp),%rax
   28b2c:	mov    %r10,0x30(%rax)
   28b30:	lea    -0x10(%rbx),%rax
   28b34:	mov    %rax,-0x1f0(%rbp)
   28b3b:	call   8fcc0 <build_arg_list>
   28b40:	mov    -0x210(%rbp),%r10
   28b47:	test   %rax,%rax
   28b4a:	mov    %rax,%r12
   28b4d:	je     27000 <JS_CallInternal+0x730>
   28b53:	mov    -0x18(%rbx),%rax
   28b57:	mov    -0x20(%rbx),%rdi
   28b5b:	mov    $0x1,%r8d
   28b61:	mov    %r10,-0x188(%rbp)
   28b68:	mov    0x170(%r14),%rdx
   28b6f:	mov    0x178(%r14),%rcx
   28b76:	mov    %rax,%rsi
   28b79:	mov    %rdi,-0x198(%rbp)
   28b80:	mov    %rax,-0x210(%rbp)
   28b87:	call   1cba0 <js_strict_eq2.isra.0>
   28b8c:	mov    -0x134(%rbp),%r11d
   28b93:	mov    -0x188(%rbp),%r10
   28b9a:	test   %eax,%eax
   28b9c:	je     2e26d <JS_CallInternal+0x799d>
   28ba2:	movzwl -0x220(%rbp),%eax
   28ba9:	sub    $0x2,%eax
   28bac:	test   %r11d,%r11d
   28baf:	je     2e260 <JS_CallInternal+0x7990>
   28bb5:	mov    (%r12),%rcx
   28bb9:	mov    0x8(%r12),%r8
   28bbe:	sub    $0x8,%rsp
   28bc2:	mov    %r11d,-0x220(%rbp)
   28bc9:	xor    %esi,%esi
   28bcb:	mov    %r14,%rdi
   28bce:	mov    %r10,-0x210(%rbp)
   28bd5:	mov    $0x2,%r9d
   28bdb:	mov    $0x3,%edx
   28be0:	push   %rax
   28be1:	call   466a0 <JS_EvalObject>
   28be6:	mov    %rax,-0x130(%rbp)
   28bed:	mov    %rdx,-0x128(%rbp)
   28bf4:	mov    %rax,-0x198(%rbp)
   28bfb:	mov    %rdx,-0x188(%rbp)
   28c02:	pop    %r10
   28c04:	mov    -0x210(%rbp),%r10
   28c0b:	pop    %r11
   28c0d:	mov    -0x220(%rbp),%r11d
   28c14:	test   %r11d,%r11d
   28c17:	je     2d561 <JS_CallInternal+0x6c91>
   28c1d:	mov    %r11d,%ecx
   28c20:	mov    %rbx,-0x210(%rbp)
   28c27:	mov    %r12,%rbx
   28c2a:	shl    $0x4,%rcx
   28c2e:	mov    %r12,-0x220(%rbp)
   28c35:	mov    %r13,-0x230(%rbp)
   28c3c:	add    %rcx,%r12
   28c3f:	mov    %r10,%r13
   28c42:	jmp    28c6d <JS_CallInternal+0x239d>
   28c44:	nopw   0x0(%rax,%rax,1)
   28c4a:	data16 cs nopw 0x0(%rax,%rax,1)
   28c55:	data16 cs nopw 0x0(%rax,%rax,1)
   28c60:	add    $0x10,%rbx
   28c64:	cmp    %r12,%rbx
   28c67:	je     2d549 <JS_CallInternal+0x6c79>
   28c6d:	mov    0x8(%rbx),%rdx
   28c71:	cmp    $0xfffffff6,%edx
   28c74:	jbe    28c60 <JS_CallInternal+0x2390>
   28c76:	mov    (%rbx),%rsi
   28c79:	mov    -0x4(%rsi),%eax
   28c7c:	sub    $0x1,%eax
   28c7f:	mov    %eax,-0x4(%rsi)
   28c82:	test   %eax,%eax
   28c84:	jg     28c60 <JS_CallInternal+0x2390>
   28c86:	mov    0x10(%r14),%rdi
   28c8a:	call   1f4e0 <__JS_FreeValueRT>
   28c8f:	jmp    28c60 <JS_CallInternal+0x2390>
   28c91:	endbr64
   28c95:	mov    -0x160(%rbp),%rax
   28c9c:	mov    -0x10(%rbx),%rsi
   28ca0:	mov    %r14,%rdi
   28ca3:	mov    -0x8(%rbx),%rdx
   28ca7:	mov    %r13,0x30(%rax)
   28cab:	call   260e0 <JS_GetPrototype>
   28cb0:	mov    %r13,%r10
   28cb3:	mov    %rax,%rcx
   28cb6:	mov    %rdx,%r12
   28cb9:	cmp    $0x6,%edx
   28cbc:	je     27000 <JS_CallInternal+0x730>
   28cc2:	mov    -0x8(%rbx),%rax
   28cc6:	cmp    $0xfffffff6,%eax
   28cc9:	jbe    28ce0 <JS_CallInternal+0x2410>
   28ccb:	mov    -0x10(%rbx),%rsi
   28ccf:	mov    -0x4(%rsi),%edx
   28cd2:	sub    $0x1,%edx
   28cd5:	mov    %edx,-0x4(%rsi)
   28cd8:	test   %edx,%edx
   28cda:	jle    2fb01 <JS_CallInternal+0x9231>
   28ce0:	mov    %r12,-0x8(%rbx)
   28ce4:	add    $0x1,%r13
   28ce8:	mov    %rcx,-0x10(%rbx)
   28cec:	movzbl -0x1(%r13),%eax
   28cf1:	mov    %rax,%r12
   28cf4:	mov    (%r15,%rax,8),%rax
   28cf8:	jmp    *%rax
   28cfa:	endbr64
   28cfe:	mov    -0x20(%rbx),%rax
   28d02:	lea    -0x10(%rbx),%r8
   28d06:	lea    -0x20(%rbx),%r12
   28d0a:	mov    -0x10(%rbx),%rbx
   28d0e:	mov    %r8,-0x220(%rbp)
   28d15:	mov    %rax,-0x1f0(%rbp)
   28d1c:	mov    0x8(%r12),%rax
   28d21:	mov    %rbx,-0x210(%rbp)
   28d28:	mov    0x8(%r8),%rbx
   28d2c:	mov    %rax,-0x230(%rbp)
   28d33:	cmp    $0xfffffff9,%ebx
   28d36:	jne    2e7f8 <JS_CallInternal+0x7f28>
   28d3c:	cmp    $0xfffffff9,%eax
   28d3f:	jne    2e7f8 <JS_CallInternal+0x7f28>
   28d45:	mov    0x48(%r14),%rsi
   28d49:	lea    -0xb0(%rbp),%rcx
   28d50:	mov    $0x12,%edx
   28d55:	mov    %r14,%rdi
   28d58:	movq   $0x0,-0xb0(%rbp)
   28d63:	addl   $0x1,-0x4(%rsi)
   28d67:	movq   $0x0,-0xa8(%rbp)
   28d72:	call   4c230 <JS_NewObjectFromShape>
   28d77:	mov    -0x220(%rbp),%r8
   28d7e:	cmp    $0x6,%edx
   28d81:	je     2e810 <JS_CallInternal+0x7f40>
   28d87:	movq   -0x1f0(%rbp),%xmm0
   28d8f:	movhps -0x210(%rbp),%xmm0
   28d96:	movups %xmm0,0x28(%rax)
   28d9a:	mov    %rax,(%r12)
   28d9e:	mov    %r13,%r10
   28da1:	mov    %r8,%rbx
   28da4:	mov    %rdx,0x8(%r12)
   28da9:	cmpl   $0x6,-0x8(%r8)
   28dae:	je     27000 <JS_CallInternal+0x730>
   28db4:	movzbl 0x0(%r13),%eax
   28db9:	add    $0x1,%r13
   28dbd:	mov    %rax,%r12
   28dc0:	mov    (%r15,%rax,8),%rax
   28dc4:	jmp    *%rax
   28dc6:	endbr64
   28dca:	movzbl 0x4(%r13),%eax
   28dcf:	mov    0x0(%r13),%esi
   28dd3:	lea    0x5(%r13),%r10
   28dd7:	cmp    $0x4,%al
   28dd9:	ja     2ed78 <JS_CallInternal+0x84a8>
   28ddf:	lea    0xbe42a(%rip),%rdx        # e7210 <qjsc_repl_size+0x524>
   28de6:	movslq (%rdx,%rax,4),%rax
   28dea:	add    %rdx,%rax
   28ded:	notrack jmp *%rax
   28df0:	lea    0xb7f91(%rip),%rsi        # e0d88 <_IO_stdin_used+0x3d88>
   28df7:	mov    %r14,%rdi
   28dfa:	xor    %eax,%eax
   28dfc:	mov    %r10,-0x1f0(%rbp)
   28e03:	call   37960 <JS_ThrowReferenceError>
   28e08:	mov    -0x1f0(%rbp),%r10
   28e0f:	jmp    27000 <JS_CallInternal+0x730>
   28e14:	lea    0xb46a2(%rip),%rdx        # dd4bd <_IO_stdin_used+0x4bd>
   28e1b:	test   %esi,%esi
   28e1d:	jne    30a9b <JS_CallInternal+0xa1cb>
   28e23:	lea    0xb46ef(%rip),%rsi        # dd519 <_IO_stdin_used+0x519>
   28e2a:	mov    %r14,%rdi
   28e2d:	xor    %eax,%eax
   28e2f:	mov    %r10,-0x1f0(%rbp)
   28e36:	call   37960 <JS_ThrowReferenceError>
   28e3b:	mov    -0x1f0(%rbp),%r10
   28e42:	jmp    27000 <JS_CallInternal+0x730>
   28e47:	mov    0x10(%r14),%rdi
   28e4b:	mov    %esi,%edx
   28e4d:	lea    -0x80(%rbp),%rsi
   28e51:	mov    %r10,-0x1f0(%rbp)
   28e58:	call   19290 <JS_AtomGetStrRT.constprop.0>
   28e5d:	lea    0xb469f(%rip),%rsi        # dd503 <_IO_stdin_used+0x503>
   28e64:	mov    %r14,%rdi
   28e67:	mov    %rax,%rdx
   28e6a:	xor    %eax,%eax
   28e6c:	call   35630 <JS_ThrowSyntaxError>
   28e71:	mov    -0x1f0(%rbp),%r10
   28e78:	jmp    27000 <JS_CallInternal+0x730>
   28e7d:	mov    %r14,%rdi
   28e80:	mov    %r10,-0x1f0(%rbp)
   28e87:	call   36dd0 <JS_ThrowTypeErrorReadOnly.part.0>
   28e8c:	mov    -0x1f0(%rbp),%r10
   28e93:	jmp    27000 <JS_CallInternal+0x730>
   28e98:	lea    0xb7f11(%rip),%rsi        # e0db0 <_IO_stdin_used+0x3db0>
   28e9f:	mov    %r14,%rdi
   28ea2:	xor    %eax,%eax
   28ea4:	mov    %r10,-0x1f0(%rbp)
   28eab:	call   35a80 <JS_ThrowTypeError>
   28eb0:	mov    -0x1f0(%rbp),%r10
   28eb7:	jmp    27000 <JS_CallInternal+0x730>
   28ebc:	endbr64
   28ec0:	movzwl 0x0(%r13),%ecx
   28ec5:	mov    %rbx,%r12
   28ec8:	lea    0x4(%r13),%r10
   28ecc:	movzwl 0x2(%r13),%edx
   28ed1:	mov    $0x1,%r8d
   28ed7:	mov    %r10,-0x188(%rbp)
   28ede:	mov    %rcx,%rax
   28ee1:	mov    %ecx,-0x1f0(%rbp)
   28ee7:	mov    0x178(%r14),%rcx
   28eee:	shl    $0x4,%rax
   28ef2:	mov    %dx,-0x198(%rbp)
   28ef9:	mov    0x170(%r14),%rdx
   28f00:	sub    %rax,%r12
   28f03:	mov    %rax,-0x210(%rbp)
   28f0a:	mov    -0x160(%rbp),%rax
   28f11:	mov    -0x10(%r12),%rdi
   28f16:	mov    %r10,0x30(%rax)
   28f1a:	mov    -0x8(%r12),%rax
   28f1f:	mov    %rdi,-0x220(%rbp)
   28f26:	mov    %rax,%rsi
   28f29:	mov    %rax,-0x230(%rbp)
   28f30:	call   1cba0 <js_strict_eq2.isra.0>
   28f35:	mov    -0x188(%rbp),%r10
   28f3c:	test   %eax,%eax
   28f3e:	je     2e3c7 <JS_CallInternal+0x7af7>
   28f44:	movzwl -0x198(%rbp),%eax
   28f4b:	mov    -0x1f0(%rbp),%ecx
   28f51:	sub    $0x2,%eax
   28f54:	test   %ecx,%ecx
   28f56:	je     2e2e7 <JS_CallInternal+0x7a17>
   28f5c:	mov    (%r12),%rcx
   28f60:	mov    0x8(%r12),%r8
   28f65:	sub    $0x8,%rsp
   28f69:	mov    %r10,-0x220(%rbp)
   28f70:	xor    %esi,%esi
   28f72:	mov    %r14,%rdi
   28f75:	push   %rax
   28f76:	mov    $0x2,%r9d
   28f7c:	mov    $0x3,%edx
   28f81:	call   466a0 <JS_EvalObject>
   28f86:	mov    -0x220(%rbp),%r10
   28f8d:	mov    %rax,-0x130(%rbp)
   28f94:	mov    %rdx,-0x128(%rbp)
   28f9b:	mov    %rax,-0x198(%rbp)
   28fa2:	mov    %rdx,-0x188(%rbp)
   28fa9:	pop    %rax
   28faa:	pop    %rdx
   28fab:	cmpl   $0x6,-0x188(%rbp)
   28fb2:	je     27000 <JS_CallInternal+0x730>
   28fb8:	mov    -0x210(%rbp),%rcx
   28fbf:	lea    -0x10(%r12),%rax
   28fc4:	mov    %r13,-0x210(%rbp)
   28fcb:	mov    %rbx,%r13
   28fce:	lea    (%rcx,%r12,1),%rbx
   28fd2:	mov    %rax,%r12
   28fd5:	jmp    28fed <JS_CallInternal+0x271d>
   28fd7:	nopw   0x0(%rax,%rax,1)
   28fe0:	add    $0x10,%r12
   28fe4:	cmp    %r12,%rbx
   28fe7:	je     2d6b0 <JS_CallInternal+0x6de0>
   28fed:	mov    0x8(%r12),%rdx
   28ff2:	cmp    $0xfffffff6,%edx
   28ff5:	jbe    28fe0 <JS_CallInternal+0x2710>
   28ff7:	mov    (%r12),%rcx
   28ffb:	mov    -0x4(%rcx),%eax
   28ffe:	sub    $0x1,%eax
   29001:	mov    %eax,-0x4(%rcx)
   29004:	test   %eax,%eax
   29006:	jg     28fe0 <JS_CallInternal+0x2710>
   29008:	mov    0x10(%r14),%rdi
   2900c:	mov    %rcx,%rsi
   2900f:	call   1f4e0 <__JS_FreeValueRT>
   29014:	jmp    28fe0 <JS_CallInternal+0x2710>
   29016:	endbr64
   2901a:	mov    -0x10(%rbx),%rsi
   2901e:	mov    -0x8(%rbx),%rdx
   29022:	mov    %r14,%rdi
   29025:	sub    $0x10,%rbx
   29029:	call   25ff0 <JS_Throw>
   2902e:	mov    %r13,%r10
   29031:	jmp    27000 <JS_CallInternal+0x730>
   29036:	endbr64
   2903a:	mov    -0x8(%rbx),%rcx
   2903e:	mov    -0x10(%rbx),%rdx
   29042:	cmp    $0xfffffff6,%ecx
   29045:	jbe    2904b <JS_CallInternal+0x277b>
   29047:	addl   $0x1,-0x4(%rdx)
   2904b:	mov    -0x170(%rbp),%rdi
   29052:	mov    0x28(%rdi),%rax
   29056:	mov    0x20(%rdi),%rsi
   2905a:	mov    %rcx,0x28(%rdi)
   2905e:	mov    %rdx,0x20(%rdi)
   29062:	cmp    $0xfffffff6,%eax
   29065:	jbe    29078 <JS_CallInternal+0x27a8>
   29067:	mov    -0x4(%rsi),%ecx
   2906a:	lea    -0x1(%rcx),%edx
   2906d:	mov    %edx,-0x4(%rsi)
   29070:	test   %edx,%edx
   29072:	jle    2f099 <JS_CallInternal+0x87c9>
   29078:	movzbl 0x0(%r13),%eax
   2907d:	add    $0x1,%r13
   29081:	mov    %rax,%r12
   29084:	mov    (%r15,%rax,8),%rax
   29088:	jmp    *%rax
   2908a:	endbr64
   2908e:	mov    -0x8(%rbx),%rcx
   29092:	mov    -0x10(%rbx),%rdx
   29096:	cmp    $0xfffffff6,%ecx
   29099:	jbe    2909f <JS_CallInternal+0x27cf>
   2909b:	addl   $0x1,-0x4(%rdx)
   2909f:	mov    -0x170(%rbp),%rdi
   290a6:	mov    0x18(%rdi),%rax
   290aa:	mov    0x10(%rdi),%rsi
   290ae:	mov    %rcx,0x18(%rdi)
   290b2:	mov    %rdx,0x10(%rdi)
   290b6:	cmp    $0xfffffff6,%eax
   290b9:	jbe    290cc <JS_CallInternal+0x27fc>
   290bb:	mov    -0x4(%rsi),%ecx
   290be:	lea    -0x1(%rcx),%edx
   290c1:	mov    %edx,-0x4(%rsi)
   290c4:	test   %edx,%edx
   290c6:	jle    2f0aa <JS_CallInternal+0x87da>
   290cc:	movzbl 0x0(%r13),%eax
   290d1:	add    $0x1,%r13
   290d5:	mov    %rax,%r12
   290d8:	mov    (%r15,%rax,8),%rax
   290dc:	jmp    *%rax
   290de:	endbr64
   290e2:	mov    -0x8(%rbx),%rcx
   290e6:	mov    -0x10(%rbx),%rdx
   290ea:	cmp    $0xfffffff6,%ecx
   290ed:	jbe    290f3 <JS_CallInternal+0x2823>
   290ef:	addl   $0x1,-0x4(%rdx)
   290f3:	mov    -0x170(%rbp),%rdi
   290fa:	mov    0x8(%rdi),%rax
   290fe:	mov    (%rdi),%rsi
   29101:	mov    %rcx,0x8(%rdi)
   29105:	mov    %rdx,(%rdi)
   29108:	cmp    $0xfffffff6,%eax
   2910b:	jbe    2911e <JS_CallInternal+0x284e>
   2910d:	mov    -0x4(%rsi),%ecx
   29110:	lea    -0x1(%rcx),%edx
   29113:	mov    %edx,-0x4(%rsi)
   29116:	test   %edx,%edx
   29118:	jle    2f0e3 <JS_CallInternal+0x8813>
   2911e:	movzbl 0x0(%r13),%eax
   29123:	add    $0x1,%r13
   29127:	mov    %rax,%r12
   2912a:	mov    (%r15,%rax,8),%rax
   2912e:	jmp    *%rax
   29130:	endbr64
   29134:	mov    -0x170(%rbp),%rdx
   2913b:	movdqu -0x10(%rbx),%xmm0
   29140:	sub    $0x10,%rbx
   29144:	mov    0x38(%rdx),%rax
   29148:	mov    0x30(%rdx),%rcx
   2914c:	movups %xmm0,0x30(%rdx)
   29150:	cmp    $0xfffffff6,%eax
   29153:	jbe    29166 <JS_CallInternal+0x2896>
   29155:	mov    -0x4(%rcx),%esi
   29158:	lea    -0x1(%rsi),%edx
   2915b:	mov    %edx,-0x4(%rcx)
   2915e:	test   %edx,%edx
   29160:	jle    2f0f4 <JS_CallInternal+0x8824>
   29166:	movzbl 0x0(%r13),%eax
   2916b:	add    $0x1,%r13
   2916f:	mov    %rax,%r12
   29172:	mov    (%r15,%rax,8),%rax
   29176:	jmp    *%rax
   29178:	endbr64
   2917c:	mov    -0x170(%rbp),%rsi
   29183:	movdqu -0x10(%rbx),%xmm0
   29188:	sub    $0x10,%rbx
   2918c:	mov    0x28(%rsi),%rax
   29190:	mov    0x20(%rsi),%rcx
   29194:	movups %xmm0,0x20(%rsi)
   29198:	cmp    $0xfffffff6,%eax
   2919b:	jbe    291ae <JS_CallInternal+0x28de>
   2919d:	mov    -0x4(%rcx),%edx
   291a0:	sub    $0x1,%edx
   291a3:	mov    %edx,-0x4(%rcx)
   291a6:	test   %edx,%edx
   291a8:	jle    2f0bb <JS_CallInternal+0x87eb>
   291ae:	movzbl 0x0(%r13),%eax
   291b3:	add    $0x1,%r13
   291b7:	mov    %rax,%r12
   291ba:	mov    (%r15,%rax,8),%rax
   291be:	jmp    *%rax
   291c0:	endbr64
   291c4:	mov    -0x170(%rbp),%rdx
   291cb:	movdqu -0x10(%rbx),%xmm0
   291d0:	sub    $0x10,%rbx
   291d4:	mov    0x18(%rdx),%rax
   291d8:	mov    0x10(%rdx),%rcx
   291dc:	movups %xmm0,0x10(%rdx)
   291e0:	cmp    $0xfffffff6,%eax
   291e3:	jbe    291f6 <JS_CallInternal+0x2926>
   291e5:	mov    -0x4(%rcx),%esi
   291e8:	lea    -0x1(%rsi),%edx
   291eb:	mov    %edx,-0x4(%rcx)
   291ee:	test   %edx,%edx
   291f0:	jle    2f0cf <JS_CallInternal+0x87ff>
   291f6:	movzbl 0x0(%r13),%eax
   291fb:	add    $0x1,%r13
   291ff:	mov    %rax,%r12
   29202:	mov    (%r15,%rax,8),%rax
   29206:	jmp    *%rax
   29208:	endbr64
   2920c:	mov    -0x170(%rbp),%rsi
   29213:	movdqu -0x10(%rbx),%xmm0
   29218:	sub    $0x10,%rbx
   2921c:	mov    0x8(%rsi),%rax
   29220:	mov    (%rsi),%rcx
   29223:	movups %xmm0,(%rsi)
   29226:	cmp    $0xfffffff6,%eax
   29229:	jbe    2923c <JS_CallInternal+0x296c>
   2922b:	mov    -0x4(%rcx),%edx
   2922e:	sub    $0x1,%edx
   29231:	mov    %edx,-0x4(%rcx)
   29234:	test   %edx,%edx
   29236:	jle    2f108 <JS_CallInternal+0x8838>
   2923c:	movzbl 0x0(%r13),%eax
   29241:	add    $0x1,%r13
   29245:	mov    %rax,%r12
   29248:	mov    (%r15,%rax,8),%rax
   2924c:	jmp    *%rax
   2924e:	endbr64
   29252:	mov    -0x170(%rbp),%rdx
   29259:	lea    0x10(%rbx),%rcx
   2925d:	mov    0x30(%rdx),%rax
   29261:	mov    0x38(%rdx),%rdx
   29265:	cmp    $0xfffffff6,%edx
   29268:	jbe    2926e <JS_CallInternal+0x299e>
   2926a:	addl   $0x1,-0x4(%rax)
   2926e:	mov    %rax,(%rbx)
   29271:	add    $0x1,%r13
   29275:	mov    %rdx,0x8(%rbx)
   29279:	movzbl -0x1(%r13),%eax
   2927e:	mov    %rcx,%rbx
   29281:	mov    %rax,%r12
   29284:	mov    (%r15,%rax,8),%rax
   29288:	jmp    *%rax
   2928a:	endbr64
   2928e:	mov    -0x170(%rbp),%rsi
   29295:	lea    0x10(%rbx),%rcx
   29299:	mov    0x28(%rsi),%rdx
   2929d:	mov    0x20(%rsi),%rax
   292a1:	cmp    $0xfffffff6,%edx
   292a4:	jbe    292aa <JS_CallInternal+0x29da>
   292a6:	addl   $0x1,-0x4(%rax)
   292aa:	mov    %rax,(%rbx)
   292ad:	add    $0x1,%r13
   292b1:	mov    %rdx,0x8(%rbx)
   292b5:	movzbl -0x1(%r13),%eax
   292ba:	mov    %rcx,%rbx
   292bd:	mov    %rax,%r12
   292c0:	mov    (%r15,%rax,8),%rax
   292c4:	jmp    *%rax
   292c6:	endbr64
   292ca:	mov    -0x170(%rbp),%rsi
   292d1:	lea    0x10(%rbx),%rcx
   292d5:	mov    0x18(%rsi),%rdx
   292d9:	mov    0x10(%rsi),%rax
   292dd:	cmp    $0xfffffff6,%edx
   292e0:	jbe    292e6 <JS_CallInternal+0x2a16>
   292e2:	addl   $0x1,-0x4(%rax)
   292e6:	mov    %rax,(%rbx)
   292e9:	add    $0x1,%r13
   292ed:	mov    %rdx,0x8(%rbx)
   292f1:	movzbl -0x1(%r13),%eax
   292f6:	mov    %rcx,%rbx
   292f9:	mov    %rax,%r12
   292fc:	mov    (%r15,%rax,8),%rax
   29300:	jmp    *%rax
   29302:	endbr64
   29306:	mov    -0x170(%rbp),%rax
   2930d:	mov    (%rax),%rdx
   29310:	mov    0x8(%rax),%rax
   29314:	cmp    $0xffffffff,%eax
   29317:	je     2e0b0 <JS_CallInternal+0x77e0>
   2931d:	lea    0x10(%rbx),%rcx
   29321:	cmp    $0xfffffff6,%eax
   29324:	jbe    2932a <JS_CallInternal+0x2a5a>
   29326:	addl   $0x1,-0x4(%rdx)
   2932a:	mov    %rax,0x8(%rbx)
   2932e:	mov    %r13,%rax
   29331:	lea    0x1(%r13),%r13
   29335:	mov    %rdx,(%rbx)
   29338:	movzbl (%rax),%eax
   2933b:	mov    %rcx,%rbx
   2933e:	mov    %rax,%r12
   29341:	jmp    *(%r15,%rax,8)
   29345:	endbr64
   29349:	mov    -0x170(%rbp),%rsi
   29350:	lea    0x10(%rbx),%rcx
   29354:	mov    0x8(%rsi),%rdx
   29358:	mov    (%rsi),%rax
   2935b:	cmp    $0xfffffff6,%edx
   2935e:	jbe    29364 <JS_CallInternal+0x2a94>
   29360:	addl   $0x1,-0x4(%rax)
   29364:	mov    %rax,(%rbx)
   29367:	add    $0x1,%r13
   2936b:	mov    %rdx,0x8(%rbx)
   2936f:	movzbl -0x1(%r13),%eax
   29374:	mov    %rcx,%rbx
   29377:	mov    %rax,%r12
   2937a:	mov    (%r15,%rax,8),%rax
   2937e:	jmp    *%rax
   29380:	endbr64
   29384:	mov    -0x8(%rbx),%rsi
   29388:	mov    -0x10(%rbx),%rcx
   2938c:	cmp    $0xfffffff6,%esi
   2938f:	jbe    29395 <JS_CallInternal+0x2ac5>
   29391:	addl   $0x1,-0x4(%rcx)
   29395:	movzbl 0x0(%r13),%eax
   2939a:	shl    $0x4,%rax
   2939e:	add    -0x170(%rbp),%rax
   293a5:	mov    0x8(%rax),%rdx
   293a9:	mov    (%rax),%rdi
   293ac:	mov    %rsi,0x8(%rax)
   293b0:	mov    %rcx,(%rax)
   293b3:	cmp    $0xfffffff6,%edx
   293b6:	jbe    293c9 <JS_CallInternal+0x2af9>
   293b8:	mov    -0x4(%rdi),%eax
   293bb:	sub    $0x1,%eax
   293be:	mov    %eax,-0x4(%rdi)
   293c1:	test   %eax,%eax
   293c3:	jle    2f11c <JS_CallInternal+0x884c>
   293c9:	movzbl 0x1(%r13),%eax
   293ce:	add    $0x2,%r13
   293d2:	mov    %rax,%r12
   293d5:	mov    (%r15,%rax,8),%rax
   293d9:	jmp    *%rax
   293db:	endbr64
   293df:	movzbl 0x0(%r13),%eax
   293e4:	movdqu -0x10(%rbx),%xmm0
   293e9:	sub    $0x10,%rbx
   293ed:	shl    $0x4,%rax
   293f1:	add    -0x170(%rbp),%rax
   293f8:	mov    0x8(%rax),%rdx
   293fc:	mov    (%rax),%rcx
   293ff:	movups %xmm0,(%rax)
   29402:	cmp    $0xfffffff6,%edx
   29405:	jbe    29418 <JS_CallInternal+0x2b48>
   29407:	mov    -0x4(%rcx),%eax
   2940a:	sub    $0x1,%eax
   2940d:	mov    %eax,-0x4(%rcx)
   29410:	test   %eax,%eax
   29412:	jle    2f12d <JS_CallInternal+0x885d>
   29418:	movzbl 0x1(%r13),%eax
   2941d:	add    $0x2,%r13
   29421:	mov    %rax,%r12
   29424:	mov    (%r15,%rax,8),%rax
   29428:	jmp    *%rax
   2942a:	endbr64
   2942e:	movzbl 0x0(%r13),%eax
   29433:	lea    0x10(%rbx),%rcx
   29437:	shl    $0x4,%rax
   2943b:	add    -0x170(%rbp),%rax
   29442:	mov    (%rax),%rdx
   29445:	mov    0x8(%rax),%rax
   29449:	cmp    $0xfffffff6,%eax
   2944c:	jbe    29452 <JS_CallInternal+0x2b82>
   2944e:	addl   $0x1,-0x4(%rdx)
   29452:	mov    %rdx,(%rbx)
   29455:	add    $0x2,%r13
   29459:	mov    %rax,0x8(%rbx)
   2945d:	movzbl -0x1(%r13),%eax
   29462:	mov    %rcx,%rbx
   29465:	mov    %rax,%r12
   29468:	mov    (%r15,%rax,8),%rax
   2946c:	jmp    *%rax
   2946e:	endbr64
   29472:	mov    -0x8(%rbx),%rsi
   29476:	movzwl 0x0(%r13),%eax
   2947b:	mov    -0x10(%rbx),%rcx
   2947f:	cmp    $0xfffffff6,%esi
   29482:	jbe    29488 <JS_CallInternal+0x2bb8>
   29484:	addl   $0x1,-0x4(%rcx)
   29488:	shl    $0x4,%rax
   2948c:	add    -0x1c8(%rbp),%rax
   29493:	mov    0x8(%rax),%rdx
   29497:	mov    (%rax),%rdi
   2949a:	mov    %rsi,0x8(%rax)
   2949e:	mov    %rcx,(%rax)
   294a1:	cmp    $0xfffffff6,%edx
   294a4:	jbe    294b7 <JS_CallInternal+0x2be7>
   294a6:	mov    -0x4(%rdi),%eax
   294a9:	sub    $0x1,%eax
   294ac:	mov    %eax,-0x4(%rdi)
   294af:	test   %eax,%eax
   294b1:	jle    2f2f1 <JS_CallInternal+0x8a21>
   294b7:	movzbl 0x2(%r13),%eax
   294bc:	add    $0x3,%r13
   294c0:	mov    %rax,%r12
   294c3:	mov    (%r15,%rax,8),%rax
   294c7:	jmp    *%rax
   294c9:	endbr64
   294cd:	movzwl 0x0(%r13),%edx
   294d2:	mov    -0x190(%rbp),%rax
   294d9:	lea    0x2(%r13),%r10
   294dd:	mov    (%rax,%rdx,8),%rax
   294e1:	mov    0x18(%rax),%rax
   294e5:	cmpl   $0x4,0x8(%rax)
   294e9:	jne    2f448 <JS_CallInternal+0x8b78>
   294ef:	movdqu -0x10(%rbx),%xmm0
   294f4:	add    $0x3,%r13
   294f8:	sub    $0x10,%rbx
   294fc:	movups %xmm0,(%rax)
   294ff:	movzbl -0x1(%r13),%eax
   29504:	mov    %rax,%r12
   29507:	mov    (%r15,%rax,8),%rax
   2950b:	jmp    *%rax
   2950d:	endbr64
   29511:	movzwl 0x0(%r13),%ecx
   29516:	mov    -0x190(%rbp),%rax
   2951d:	lea    0x2(%r13),%r10
   29521:	mov    (%rax,%rcx,8),%rax
   29525:	mov    0x18(%rax),%rdx
   29529:	mov    0x8(%rdx),%rax
   2952d:	cmp    $0x4,%eax
   29530:	je     2fd28 <JS_CallInternal+0x9458>
   29536:	movdqu -0x10(%rbx),%xmm0
   2953b:	mov    (%rdx),%rcx
   2953e:	movups %xmm0,(%rdx)
   29541:	cmp    $0xfffffff6,%eax
   29544:	jbe    29557 <JS_CallInternal+0x2c87>
   29546:	mov    -0x4(%rcx),%edx
   29549:	sub    $0x1,%edx
   2954c:	mov    %edx,-0x4(%rcx)
   2954f:	test   %edx,%edx
   29551:	jle    2fd6a <JS_CallInternal+0x949a>
   29557:	movzbl 0x2(%r13),%eax
   2955c:	sub    $0x10,%rbx
   29560:	add    $0x3,%r13
   29564:	mov    %rax,%r12
   29567:	mov    (%r15,%rax,8),%rax
   2956b:	jmp    *%rax
   2956d:	endbr64
   29571:	mov    -0x8(%rbx),%rcx
   29575:	mov    -0x18(%rbx),%rsi
   29579:	mov    -0x20(%rbx),%rdx
   2957d:	mov    -0x10(%rbx),%rax
   29581:	mov    %ecx,%edi
   29583:	or     %esi,%edi
   29585:	jne    303c9 <JS_CallInternal+0x9af9>
   2958b:	cmp    %eax,%edx
   2958d:	movq   $0x1,-0x18(%rbx)
   29595:	setge  %al
   29598:	sub    $0x10,%rbx
   2959c:	movzbl %al,%eax
   2959f:	mov    %rax,-0x10(%rbx)
   295a3:	movzbl 0x0(%r13),%eax
   295a8:	add    $0x1,%r13
   295ac:	mov    %rax,%r12
   295af:	mov    (%r15,%rax,8),%rax
   295b3:	jmp    *%rax
   295b5:	endbr64
   295b9:	mov    -0x8(%rbx),%rcx
   295bd:	mov    -0x18(%rbx),%rsi
   295c1:	mov    -0x20(%rbx),%rdx
   295c5:	mov    -0x10(%rbx),%rax
   295c9:	mov    %ecx,%edi
   295cb:	or     %esi,%edi
   295cd:	jne    2fd7e <JS_CallInternal+0x94ae>
   295d3:	cmp    %eax,%edx
   295d5:	movq   $0x1,-0x18(%rbx)
   295dd:	setg   %al
   295e0:	sub    $0x10,%rbx
   295e4:	movzbl %al,%eax
   295e7:	mov    %rax,-0x10(%rbx)
   295eb:	movzbl 0x0(%r13),%eax
   295f0:	add    $0x1,%r13
   295f4:	mov    %rax,%r12
   295f7:	mov    (%r15,%rax,8),%rax
   295fb:	jmp    *%rax
   295fd:	endbr64
   29601:	mov    -0x8(%rbx),%rcx
   29605:	mov    -0x18(%rbx),%rsi
   29609:	mov    -0x20(%rbx),%rax
   2960d:	mov    -0x10(%rbx),%rdx
   29611:	mov    %ecx,%edi
   29613:	or     %esi,%edi
   29615:	jne    2f3e5 <JS_CallInternal+0x8b15>
   2961b:	cmp    %edx,%eax
   2961d:	movq   $0x1,-0x18(%rbx)
   29625:	setle  %al
   29628:	sub    $0x10,%rbx
   2962c:	movzbl %al,%eax
   2962f:	mov    %rax,-0x10(%rbx)
   29633:	movzbl 0x0(%r13),%eax
   29638:	add    $0x1,%r13
   2963c:	mov    %rax,%r12
   2963f:	mov    (%r15,%rax,8),%rax
   29643:	jmp    *%rax
   29645:	endbr64
   29649:	mov    -0x28(%rbx),%rdx
   2964d:	mov    -0x30(%rbx),%rax
   29651:	cmp    $0xfffffff6,%edx
   29654:	jbe    2965a <JS_CallInternal+0x2d8a>
   29656:	addl   $0x1,-0x4(%rax)
   2965a:	mov    %rdx,0x8(%rbx)
   2965e:	mov    -0x18(%rbx),%rdx
   29662:	mov    %rax,(%rbx)
   29665:	mov    -0x20(%rbx),%rax
   29669:	cmp    $0xfffffff6,%edx
   2966c:	jbe    29672 <JS_CallInternal+0x2da2>
   2966e:	addl   $0x1,-0x4(%rax)
   29672:	mov    %rdx,0x18(%rbx)
   29676:	mov    -0x8(%rbx),%rdx
   2967a:	mov    %rax,0x10(%rbx)
   2967e:	mov    -0x10(%rbx),%rax
   29682:	cmp    $0xfffffff6,%edx
   29685:	jbe    2968b <JS_CallInternal+0x2dbb>
   29687:	addl   $0x1,-0x4(%rax)
   2968b:	mov    %rax,0x20(%rbx)
   2968f:	add    $0x1,%r13
   29693:	add    $0x30,%rbx
   29697:	mov    %rdx,-0x8(%rbx)
   2969b:	movzbl -0x1(%r13),%eax
   296a0:	mov    %rax,%r12
   296a3:	mov    (%r15,%rax,8),%rax
   296a7:	jmp    *%rax
   296a9:	endbr64
   296ad:	movzbl 0x0(%r13),%r12d
   296b2:	lea    0x1(%r13),%r10
   296b6:	mov    -0x40(%rbx),%rsi
   296ba:	mov    %r14,%rdi
   296bd:	mov    -0x160(%rbp),%rax
   296c4:	mov    -0x38(%rbx),%rdx
   296c8:	mov    %r10,-0x1f0(%rbp)
   296cf:	mov    %rsi,%r8
   296d2:	mov    %r10,0x30(%rax)
   296d6:	mov    %r12d,%eax
   296d9:	mov    %rdx,%r9
   296dc:	and    $0x1,%eax
   296df:	cmp    $0x1,%al
   296e1:	sbb    %ecx,%ecx
   296e3:	sub    $0x8,%rsp
   296e7:	push   $0x0
   296e9:	and    $0xffffffef,%ecx
   296ec:	add    $0x17,%ecx
   296ef:	call   31a20 <JS_GetPropertyInternal>
   296f4:	pop    %r11
   296f6:	mov    -0x1f0(%rbp),%r10
   296fd:	cmp    $0x6,%edx
   29700:	mov    %rax,%rsi
   29703:	pop    %rax
   29704:	je     27000 <JS_CallInternal+0x730>
   2970a:	lea    -0x2(%rdx),%ecx
   2970d:	mov    $0x1,%eax
   29712:	cmp    $0x1,%ecx
   29715:	ja     2de70 <JS_CallInternal+0x75a0>
   2971b:	mov    %rax,(%rbx)
   2971e:	add    $0x2,%r13
   29722:	add    $0x10,%rbx
   29726:	movq   $0x1,-0x8(%rbx)
   2972e:	movzbl -0x1(%r13),%eax
   29733:	mov    %rax,%r12
   29736:	mov    (%r15,%rax,8),%rax
   2973a:	jmp    *%rax
   2973c:	endbr64
   29740:	lea    -0x10(%rbx),%r12
   29744:	mov    -0x40(%rbx),%rcx
   29748:	mov    -0x38(%rbx),%r8
   2974c:	mov    %r14,%rdi
   2974f:	mov    -0x30(%rbx),%rsi
   29753:	mov    -0x28(%rbx),%rdx
   29757:	mov    $0x1,%r9d
   2975d:	movq   $0x0,-0x280(%rbp)
   29768:	mov    -0x160(%rbp),%rax
   2976f:	movq   $0x3,-0x278(%rbp)
   2977a:	mov    %r13,0x30(%rax)
   2977e:	push   $0x2
   29780:	push   %r12
   29782:	push   -0x278(%rbp)
   29788:	push   -0x280(%rbp)
   2978e:	call   268d0 <JS_CallInternal>
   29793:	add    $0x20,%rsp
   29797:	mov    %r13,%r10
   2979a:	mov    %rax,%r8
   2979d:	mov    %rdx,%rcx
   297a0:	cmp    $0x6,%edx
   297a3:	je     27000 <JS_CallInternal+0x730>
   297a9:	mov    0x8(%r12),%rax
   297ae:	cmp    $0xfffffff6,%eax
   297b1:	jbe    297c8 <JS_CallInternal+0x2ef8>
   297b3:	mov    -0x10(%rbx),%rsi
   297b7:	mov    -0x4(%rsi),%edx
   297ba:	sub    $0x1,%edx
   297bd:	mov    %edx,-0x4(%rsi)
   297c0:	test   %edx,%edx
   297c2:	jle    3036c <JS_CallInternal+0x9a9c>
   297c8:	mov    %r8,-0x10(%rbx)
   297cc:	add    $0x1,%r13
   297d0:	mov    %rcx,-0x8(%rbx)
   297d4:	movzbl -0x1(%r13),%eax
   297d9:	mov    %rax,%r12
   297dc:	mov    (%r15,%rax,8),%rax
   297e0:	jmp    *%rax
   297e2:	endbr64
   297e6:	mov    -0x190(%rbp),%rax
   297ed:	lea    0x10(%rbx),%rcx
   297f1:	mov    0x8(%rax),%rax
   297f5:	mov    0x18(%rax),%rdx
   297f9:	mov    (%rdx),%rax
   297fc:	mov    0x8(%rdx),%rdx
   29800:	cmp    $0xfffffff6,%edx
   29803:	jbe    29809 <JS_CallInternal+0x2f39>
   29805:	addl   $0x1,-0x4(%rax)
   29809:	mov    %rax,(%rbx)
   2980c:	add    $0x1,%r13
   29810:	mov    %rdx,0x8(%rbx)
   29814:	movzbl -0x1(%r13),%eax
   29819:	mov    %rcx,%rbx
   2981c:	mov    %rax,%r12
   2981f:	mov    (%r15,%rax,8),%rax
   29823:	jmp    *%rax
   29825:	endbr64
   29829:	mov    -0x190(%rbp),%rax
   29830:	lea    0x10(%rbx),%rcx
   29834:	mov    (%rax),%rax
   29837:	mov    0x18(%rax),%rdx
   2983b:	mov    (%rdx),%rax
   2983e:	mov    0x8(%rdx),%rdx
   29842:	cmp    $0xfffffff6,%edx
   29845:	jbe    2984b <JS_CallInternal+0x2f7b>
   29847:	addl   $0x1,-0x4(%rax)
   2984b:	mov    %rax,(%rbx)
   2984e:	add    $0x1,%r13
   29852:	mov    %rdx,0x8(%rbx)
   29856:	movzbl -0x1(%r13),%eax
   2985b:	mov    %rcx,%rbx
   2985e:	mov    %rax,%r12
   29861:	mov    (%r15,%rax,8),%rax
   29865:	jmp    *%rax
   29867:	endbr64
   2986b:	mov    -0x8(%rbx),%rcx
   2986f:	mov    -0x10(%rbx),%rdx
   29873:	cmp    $0xfffffff6,%ecx
   29876:	jbe    2987c <JS_CallInternal+0x2fac>
   29878:	addl   $0x1,-0x4(%rdx)
   2987c:	mov    -0x1c8(%rbp),%rdi
   29883:	mov    0x38(%rdi),%rax
   29887:	mov    0x30(%rdi),%rsi
   2988b:	mov    %rcx,0x38(%rdi)
   2988f:	mov    %rdx,0x30(%rdi)
   29893:	cmp    $0xfffffff6,%eax
   29896:	jbe    298a9 <JS_CallInternal+0x2fd9>
   29898:	mov    -0x4(%rsi),%ecx
   2989b:	lea    -0x1(%rcx),%edx
   2989e:	mov    %edx,-0x4(%rsi)
   298a1:	test   %edx,%edx
   298a3:	jle    2ee7a <JS_CallInternal+0x85aa>
   298a9:	movzbl 0x0(%r13),%eax
   298ae:	add    $0x1,%r13
   298b2:	mov    %rax,%r12
   298b5:	mov    (%r15,%rax,8),%rax
   298b9:	jmp    *%rax
   298bb:	endbr64
   298bf:	mov    -0x8(%rbx),%rcx
   298c3:	mov    -0x10(%rbx),%rdx
   298c7:	cmp    $0xfffffff6,%ecx
   298ca:	jbe    298d0 <JS_CallInternal+0x3000>
   298cc:	addl   $0x1,-0x4(%rdx)
   298d0:	mov    -0x1c8(%rbp),%rdi
   298d7:	mov    0x28(%rdi),%rax
   298db:	mov    0x20(%rdi),%rsi
   298df:	mov    %rcx,0x28(%rdi)
   298e3:	mov    %rdx,0x20(%rdi)
   298e7:	cmp    $0xfffffff6,%eax
   298ea:	jbe    298fd <JS_CallInternal+0x302d>
   298ec:	mov    -0x4(%rsi),%ecx
   298ef:	lea    -0x1(%rcx),%edx
   298f2:	mov    %edx,-0x4(%rsi)
   298f5:	test   %edx,%edx
   298f7:	jle    2ee69 <JS_CallInternal+0x8599>
   298fd:	movzbl 0x0(%r13),%eax
   29902:	add    $0x1,%r13
   29906:	mov    %rax,%r12
   29909:	mov    (%r15,%rax,8),%rax
   2990d:	jmp    *%rax
   2990f:	endbr64
   29913:	mov    -0x8(%rbx),%rcx
   29917:	mov    -0x10(%rbx),%rdx
   2991b:	cmp    $0xfffffff6,%ecx
   2991e:	jbe    29924 <JS_CallInternal+0x3054>
   29920:	addl   $0x1,-0x4(%rdx)
   29924:	mov    -0x1c8(%rbp),%rdi
   2992b:	mov    0x18(%rdi),%rax
   2992f:	mov    0x10(%rdi),%rsi
   29933:	mov    %rcx,0x18(%rdi)
   29937:	mov    %rdx,0x10(%rdi)
   2993b:	cmp    $0xfffffff6,%eax
   2993e:	jbe    29951 <JS_CallInternal+0x3081>
   29940:	mov    -0x4(%rsi),%ecx
   29943:	lea    -0x1(%rcx),%edx
   29946:	mov    %edx,-0x4(%rsi)
   29949:	test   %edx,%edx
   2994b:	jle    2ee58 <JS_CallInternal+0x8588>
   29951:	movzbl 0x0(%r13),%eax
   29956:	add    $0x1,%r13
   2995a:	mov    %rax,%r12
   2995d:	mov    (%r15,%rax,8),%rax
   29961:	jmp    *%rax
   29963:	endbr64
   29967:	mov    -0x8(%rbx),%rcx
   2996b:	mov    -0x10(%rbx),%rdx
   2996f:	cmp    $0xfffffff6,%ecx
   29972:	jbe    29978 <JS_CallInternal+0x30a8>
   29974:	addl   $0x1,-0x4(%rdx)
   29978:	mov    -0x1c8(%rbp),%rdi
   2997f:	mov    0x8(%rdi),%rax
   29983:	mov    (%rdi),%rsi
   29986:	mov    %rcx,0x8(%rdi)
   2998a:	mov    %rdx,(%rdi)
   2998d:	cmp    $0xfffffff6,%eax
   29990:	jbe    299a3 <JS_CallInternal+0x30d3>
   29992:	mov    -0x4(%rsi),%ecx
   29995:	lea    -0x1(%rcx),%edx
   29998:	mov    %edx,-0x4(%rsi)
   2999b:	test   %edx,%edx
   2999d:	jle    2ee47 <JS_CallInternal+0x8577>
   299a3:	movzbl 0x0(%r13),%eax
   299a8:	add    $0x1,%r13
   299ac:	mov    %rax,%r12
   299af:	mov    (%r15,%rax,8),%rax
   299b3:	jmp    *%rax
   299b5:	endbr64
   299b9:	mov    -0x1c8(%rbp),%rdx
   299c0:	movdqu -0x10(%rbx),%xmm0
   299c5:	sub    $0x10,%rbx
   299c9:	mov    0x38(%rdx),%rax
   299cd:	mov    0x30(%rdx),%rcx
   299d1:	movups %xmm0,0x30(%rdx)
   299d5:	cmp    $0xfffffff6,%eax
   299d8:	jbe    299eb <JS_CallInternal+0x311b>
   299da:	mov    -0x4(%rcx),%esi
   299dd:	lea    -0x1(%rsi),%edx
   299e0:	mov    %edx,-0x4(%rcx)
   299e3:	test   %edx,%edx
   299e5:	jle    2ee33 <JS_CallInternal+0x8563>
   299eb:	movzbl 0x0(%r13),%eax
   299f0:	add    $0x1,%r13
   299f4:	mov    %rax,%r12
   299f7:	mov    (%r15,%rax,8),%rax
   299fb:	jmp    *%rax
   299fd:	endbr64
   29a01:	mov    -0x1c8(%rbp),%rsi
   29a08:	movdqu -0x10(%rbx),%xmm0
   29a0d:	sub    $0x10,%rbx
   29a11:	mov    0x28(%rsi),%rax
   29a15:	mov    0x20(%rsi),%rcx
   29a19:	movups %xmm0,0x20(%rsi)
   29a1d:	cmp    $0xfffffff6,%eax
   29a20:	jbe    29a33 <JS_CallInternal+0x3163>
   29a22:	mov    -0x4(%rcx),%edx
   29a25:	sub    $0x1,%edx
   29a28:	mov    %edx,-0x4(%rcx)
   29a2b:	test   %edx,%edx
   29a2d:	jle    2ee9f <JS_CallInternal+0x85cf>
   29a33:	movzbl 0x0(%r13),%eax
   29a38:	add    $0x1,%r13
   29a3c:	mov    %rax,%r12
   29a3f:	mov    (%r15,%rax,8),%rax
   29a43:	jmp    *%rax
   29a45:	endbr64
   29a49:	mov    -0x1c8(%rbp),%rdx
   29a50:	movdqu -0x10(%rbx),%xmm0
   29a55:	sub    $0x10,%rbx
   29a59:	mov    0x18(%rdx),%rax
   29a5d:	mov    0x10(%rdx),%rcx
   29a61:	movups %xmm0,0x10(%rdx)
   29a65:	cmp    $0xfffffff6,%eax
   29a68:	jbe    29a7b <JS_CallInternal+0x31ab>
   29a6a:	mov    -0x4(%rcx),%esi
   29a6d:	lea    -0x1(%rsi),%edx
   29a70:	mov    %edx,-0x4(%rcx)
   29a73:	test   %edx,%edx
   29a75:	jle    2ee8b <JS_CallInternal+0x85bb>
   29a7b:	movzbl 0x0(%r13),%eax
   29a80:	add    $0x1,%r13
   29a84:	mov    %rax,%r12
   29a87:	mov    (%r15,%rax,8),%rax
   29a8b:	jmp    *%rax
   29a8d:	endbr64
   29a91:	mov    -0x1c8(%rbp),%rsi
   29a98:	movdqu -0x10(%rbx),%xmm0
   29a9d:	sub    $0x10,%rbx
   29aa1:	mov    0x8(%rsi),%rax
   29aa5:	mov    (%rsi),%rcx
   29aa8:	movups %xmm0,(%rsi)
   29aab:	cmp    $0xfffffff6,%eax
   29aae:	jbe    29ac1 <JS_CallInternal+0x31f1>
   29ab0:	mov    -0x4(%rcx),%edx
   29ab3:	sub    $0x1,%edx
   29ab6:	mov    %edx,-0x4(%rcx)
   29ab9:	test   %edx,%edx
   29abb:	jle    2f3bd <JS_CallInternal+0x8aed>
   29ac1:	movzbl 0x0(%r13),%eax
   29ac6:	add    $0x1,%r13
   29aca:	mov    %rax,%r12
   29acd:	mov    (%r15,%rax,8),%rax
   29ad1:	jmp    *%rax
   29ad3:	endbr64
   29ad7:	mov    -0x1c8(%rbp),%rdx
   29ade:	lea    0x10(%rbx),%rcx
   29ae2:	mov    0x30(%rdx),%rax
   29ae6:	mov    0x38(%rdx),%rdx
   29aea:	cmp    $0xfffffff6,%edx
   29aed:	jbe    29af3 <JS_CallInternal+0x3223>
   29aef:	addl   $0x1,-0x4(%rax)
   29af3:	mov    %rax,(%rbx)
   29af6:	add    $0x1,%r13
   29afa:	mov    %rdx,0x8(%rbx)
   29afe:	movzbl -0x1(%r13),%eax
   29b03:	mov    %rcx,%rbx
   29b06:	mov    %rax,%r12
   29b09:	mov    (%r15,%rax,8),%rax
   29b0d:	jmp    *%rax
   29b0f:	endbr64
   29b13:	mov    -0x1c8(%rbp),%rsi
   29b1a:	lea    0x10(%rbx),%rcx
   29b1e:	mov    0x28(%rsi),%rdx
   29b22:	mov    0x20(%rsi),%rax
   29b26:	cmp    $0xfffffff6,%edx
   29b29:	jbe    29b2f <JS_CallInternal+0x325f>
   29b2b:	addl   $0x1,-0x4(%rax)
   29b2f:	mov    %rax,(%rbx)
   29b32:	add    $0x1,%r13
   29b36:	mov    %rdx,0x8(%rbx)
   29b3a:	movzbl -0x1(%r13),%eax
   29b3f:	mov    %rcx,%rbx
   29b42:	mov    %rax,%r12
   29b45:	mov    (%r15,%rax,8),%rax
   29b49:	jmp    *%rax
   29b4b:	endbr64
   29b4f:	mov    -0x1c8(%rbp),%rdx
   29b56:	lea    0x10(%rbx),%rcx
   29b5a:	mov    0x10(%rdx),%rax
   29b5e:	mov    0x18(%rdx),%rdx
   29b62:	cmp    $0xfffffff6,%edx
   29b65:	jbe    29b6b <JS_CallInternal+0x329b>
   29b67:	addl   $0x1,-0x4(%rax)
   29b6b:	mov    %rax,(%rbx)
   29b6e:	add    $0x1,%r13
   29b72:	mov    %rdx,0x8(%rbx)
   29b76:	movzbl -0x1(%r13),%eax
   29b7b:	mov    %rcx,%rbx
   29b7e:	mov    %rax,%r12
   29b81:	mov    (%r15,%rax,8),%rax
   29b85:	jmp    *%rax
   29b87:	endbr64
   29b8b:	mov    -0x1c8(%rbp),%rax
   29b92:	mov    (%rax),%rdx
   29b95:	mov    0x8(%rax),%rax
   29b99:	cmp    $0xffffffff,%eax
   29b9c:	je     2e1f0 <JS_CallInternal+0x7920>
   29ba2:	lea    0x10(%rbx),%rcx
   29ba6:	cmp    $0xfffffff6,%eax
   29ba9:	jbe    29baf <JS_CallInternal+0x32df>
   29bab:	addl   $0x1,-0x4(%rdx)
   29baf:	mov    %rax,0x8(%rbx)
   29bb3:	mov    %r13,%rax
   29bb6:	lea    0x1(%r13),%r13
   29bba:	mov    %rdx,(%rbx)
   29bbd:	movzbl (%rax),%eax
   29bc0:	mov    %rcx,%rbx
   29bc3:	mov    %rax,%r12
   29bc6:	jmp    *(%r15,%rax,8)
   29bca:	endbr64
   29bce:	mov    -0x1c8(%rbp),%rsi
   29bd5:	lea    0x10(%rbx),%rcx
   29bd9:	mov    0x8(%rsi),%rdx
   29bdd:	mov    (%rsi),%rax
   29be0:	cmp    $0xfffffff6,%edx
   29be3:	jbe    29be9 <JS_CallInternal+0x3319>
   29be5:	addl   $0x1,-0x4(%rax)
   29be9:	mov    %rax,(%rbx)
   29bec:	add    $0x1,%r13
   29bf0:	mov    %rdx,0x8(%rbx)
   29bf4:	movzbl -0x1(%r13),%eax
   29bf9:	mov    %rcx,%rbx
   29bfc:	mov    %rax,%r12
   29bff:	mov    (%r15,%rax,8),%rax
   29c03:	jmp    *%rax
   29c05:	endbr64
   29c09:	mov    -0x8(%rbx),%rcx
   29c0d:	mov    -0x10(%rbx),%rdx
   29c11:	cmp    $0xfffffff6,%ecx
   29c14:	jbe    29c1a <JS_CallInternal+0x334a>
   29c16:	addl   $0x1,-0x4(%rdx)
   29c1a:	mov    -0x170(%rbp),%rdi
   29c21:	mov    0x38(%rdi),%rax
   29c25:	mov    0x30(%rdi),%rsi
   29c29:	mov    %rcx,0x38(%rdi)
   29c2d:	mov    %rdx,0x30(%rdi)
   29c31:	cmp    $0xfffffff6,%eax
   29c34:	jbe    29c47 <JS_CallInternal+0x3377>
   29c36:	mov    -0x4(%rsi),%ecx
   29c39:	lea    -0x1(%rcx),%edx
   29c3c:	mov    %edx,-0x4(%rsi)
   29c3f:	test   %edx,%edx
   29c41:	jle    2f38a <JS_CallInternal+0x8aba>
   29c47:	movzbl 0x0(%r13),%eax
   29c4c:	add    $0x1,%r13
   29c50:	mov    %rax,%r12
   29c53:	mov    (%r15,%rax,8),%rax
   29c57:	jmp    *%rax
   29c59:	endbr64
   29c5d:	mov    -0x8(%rbx),%rsi
   29c61:	mov    -0x10(%rbx),%rcx
   29c65:	cmp    $0xfffffff6,%esi
   29c68:	jbe    29c6e <JS_CallInternal+0x339e>
   29c6a:	addl   $0x1,-0x4(%rcx)
   29c6e:	mov    -0x190(%rbp),%rax
   29c75:	mov    0x8(%rax),%rax
   29c79:	mov    0x18(%rax),%rax
   29c7d:	mov    0x8(%rax),%rdx
   29c81:	mov    (%rax),%rdi
   29c84:	mov    %rsi,0x8(%rax)
   29c88:	mov    %rcx,(%rax)
   29c8b:	cmp    $0xfffffff6,%edx
   29c8e:	jbe    29ca1 <JS_CallInternal+0x33d1>
   29c90:	mov    -0x4(%rdi),%eax
   29c93:	sub    $0x1,%eax
   29c96:	mov    %eax,-0x4(%rdi)
   29c99:	test   %eax,%eax
   29c9b:	jle    2f379 <JS_CallInternal+0x8aa9>
   29ca1:	movzbl 0x0(%r13),%eax
   29ca6:	add    $0x1,%r13
   29caa:	mov    %rax,%r12
   29cad:	mov    (%r15,%rax,8),%rax
   29cb1:	jmp    *%rax
   29cb3:	endbr64
   29cb7:	mov    -0x8(%rbx),%rsi
   29cbb:	mov    -0x10(%rbx),%rcx
   29cbf:	cmp    $0xfffffff6,%esi
   29cc2:	jbe    29cc8 <JS_CallInternal+0x33f8>
   29cc4:	addl   $0x1,-0x4(%rcx)
   29cc8:	mov    -0x190(%rbp),%rax
   29ccf:	mov    (%rax),%rax
   29cd2:	mov    0x18(%rax),%rax
   29cd6:	mov    0x8(%rax),%rdx
   29cda:	mov    (%rax),%rdi
   29cdd:	mov    %rsi,0x8(%rax)
   29ce1:	mov    %rcx,(%rax)
   29ce4:	cmp    $0xfffffff6,%edx
   29ce7:	jbe    29cfa <JS_CallInternal+0x342a>
   29ce9:	mov    -0x4(%rdi),%eax
   29cec:	sub    $0x1,%eax
   29cef:	mov    %eax,-0x4(%rdi)
   29cf2:	test   %eax,%eax
   29cf4:	jle    2f368 <JS_CallInternal+0x8a98>
   29cfa:	movzbl 0x0(%r13),%eax
   29cff:	add    $0x1,%r13
   29d03:	mov    %rax,%r12
   29d06:	mov    (%r15,%rax,8),%rax
   29d0a:	jmp    *%rax
   29d0c:	endbr64
   29d10:	mov    -0x190(%rbp),%rax
   29d17:	movdqu -0x10(%rbx),%xmm0
   29d1c:	sub    $0x10,%rbx
   29d20:	mov    0x18(%rax),%rax
   29d24:	mov    0x18(%rax),%rax
   29d28:	mov    0x8(%rax),%rdx
   29d2c:	mov    (%rax),%rcx
   29d2f:	movups %xmm0,(%rax)
   29d32:	cmp    $0xfffffff6,%edx
   29d35:	jbe    29d48 <JS_CallInternal+0x3478>
   29d37:	mov    -0x4(%rcx),%eax
   29d3a:	sub    $0x1,%eax
   29d3d:	mov    %eax,-0x4(%rcx)
   29d40:	test   %eax,%eax
   29d42:	jle    2f357 <JS_CallInternal+0x8a87>
   29d48:	movzbl 0x0(%r13),%eax
   29d4d:	add    $0x1,%r13
   29d51:	mov    %rax,%r12
   29d54:	mov    (%r15,%rax,8),%rax
   29d58:	jmp    *%rax
   29d5a:	endbr64
   29d5e:	mov    -0x190(%rbp),%rax
   29d65:	movdqu -0x10(%rbx),%xmm0
   29d6a:	sub    $0x10,%rbx
   29d6e:	mov    0x10(%rax),%rax
   29d72:	mov    0x18(%rax),%rax
   29d76:	mov    0x8(%rax),%rdx
   29d7a:	mov    (%rax),%rcx
   29d7d:	movups %xmm0,(%rax)
   29d80:	cmp    $0xfffffff6,%edx
   29d83:	jbe    29d96 <JS_CallInternal+0x34c6>
   29d85:	mov    -0x4(%rcx),%eax
   29d88:	sub    $0x1,%eax
   29d8b:	mov    %eax,-0x4(%rcx)
   29d8e:	test   %eax,%eax
   29d90:	jle    2f3ac <JS_CallInternal+0x8adc>
   29d96:	movzbl 0x0(%r13),%eax
   29d9b:	add    $0x1,%r13
   29d9f:	mov    %rax,%r12
   29da2:	mov    (%r15,%rax,8),%rax
   29da6:	jmp    *%rax
   29da8:	endbr64
   29dac:	mov    -0x190(%rbp),%rax
   29db3:	movdqu -0x10(%rbx),%xmm0
   29db8:	sub    $0x10,%rbx
   29dbc:	mov    0x8(%rax),%rax
   29dc0:	mov    0x18(%rax),%rax
   29dc4:	mov    0x8(%rax),%rdx
   29dc8:	mov    (%rax),%rcx
   29dcb:	movups %xmm0,(%rax)
   29dce:	cmp    $0xfffffff6,%edx
   29dd1:	jbe    29de4 <JS_CallInternal+0x3514>
   29dd3:	mov    -0x4(%rcx),%eax
   29dd6:	sub    $0x1,%eax
   29dd9:	mov    %eax,-0x4(%rcx)
   29ddc:	test   %eax,%eax
   29dde:	jle    2f39b <JS_CallInternal+0x8acb>
   29de4:	movzbl 0x0(%r13),%eax
   29de9:	add    $0x1,%r13
   29ded:	mov    %rax,%r12
   29df0:	mov    (%r15,%rax,8),%rax
   29df4:	jmp    *%rax
   29df6:	endbr64
   29dfa:	mov    -0x190(%rbp),%rax
   29e01:	movdqu -0x10(%rbx),%xmm0
   29e06:	sub    $0x10,%rbx
   29e0a:	mov    (%rax),%rax
   29e0d:	mov    0x18(%rax),%rax
   29e11:	mov    0x8(%rax),%rdx
   29e15:	mov    (%rax),%rcx
   29e18:	movups %xmm0,(%rax)
   29e1b:	cmp    $0xfffffff6,%edx
   29e1e:	jbe    29e31 <JS_CallInternal+0x3561>
   29e20:	mov    -0x4(%rcx),%eax
   29e23:	sub    $0x1,%eax
   29e26:	mov    %eax,-0x4(%rcx)
   29e29:	test   %eax,%eax
   29e2b:	jle    2f324 <JS_CallInternal+0x8a54>
   29e31:	movzbl 0x0(%r13),%eax
   29e36:	add    $0x1,%r13
   29e3a:	mov    %rax,%r12
   29e3d:	mov    (%r15,%rax,8),%rax
   29e41:	jmp    *%rax
   29e43:	endbr64
   29e47:	mov    -0x190(%rbp),%rax
   29e4e:	lea    0x10(%rbx),%rcx
   29e52:	mov    0x18(%rax),%rax
   29e56:	mov    0x18(%rax),%rdx
   29e5a:	mov    (%rdx),%rax
   29e5d:	mov    0x8(%rdx),%rdx
   29e61:	cmp    $0xfffffff6,%edx
   29e64:	jbe    29e6a <JS_CallInternal+0x359a>
   29e66:	addl   $0x1,-0x4(%rax)
   29e6a:	mov    %rax,(%rbx)
   29e6d:	add    $0x1,%r13
   29e71:	mov    %rdx,0x8(%rbx)
   29e75:	movzbl -0x1(%r13),%eax
   29e7a:	mov    %rcx,%rbx
   29e7d:	mov    %rax,%r12
   29e80:	mov    (%r15,%rax,8),%rax
   29e84:	jmp    *%rax
   29e86:	endbr64
   29e8a:	mov    -0x190(%rbp),%rax
   29e91:	lea    0x10(%rbx),%rcx
   29e95:	mov    0x10(%rax),%rax
   29e99:	mov    0x18(%rax),%rdx
   29e9d:	mov    (%rdx),%rax
   29ea0:	mov    0x8(%rdx),%rdx
   29ea4:	cmp    $0xfffffff6,%edx
   29ea7:	jbe    29ead <JS_CallInternal+0x35dd>
   29ea9:	addl   $0x1,-0x4(%rax)
   29ead:	mov    %rax,(%rbx)
   29eb0:	add    $0x1,%r13
   29eb4:	mov    %rdx,0x8(%rbx)
   29eb8:	movzbl -0x1(%r13),%eax
   29ebd:	mov    %rcx,%rbx
   29ec0:	mov    %rax,%r12
   29ec3:	mov    (%r15,%rax,8),%rax
   29ec7:	jmp    *%rax
   29ec9:	endbr64
   29ecd:	movzwl 0x0(%r13),%eax
   29ed2:	mov    -0x190(%rbp),%rcx
   29ed9:	movdqu -0x10(%rbx),%xmm0
   29ede:	mov    (%rcx,%rax,8),%rax
   29ee2:	mov    0x18(%rax),%rax
   29ee6:	mov    0x8(%rax),%rdx
   29eea:	mov    (%rax),%rcx
   29eed:	movups %xmm0,(%rax)
   29ef0:	cmp    $0xfffffff6,%edx
   29ef3:	jbe    29f06 <JS_CallInternal+0x3636>
   29ef5:	mov    -0x4(%rcx),%eax
   29ef8:	sub    $0x1,%eax
   29efb:	mov    %eax,-0x4(%rcx)
   29efe:	test   %eax,%eax
   29f00:	jle    2f313 <JS_CallInternal+0x8a43>
   29f06:	movzbl 0x2(%r13),%eax
   29f0b:	sub    $0x10,%rbx
   29f0f:	add    $0x3,%r13
   29f13:	mov    %rax,%r12
   29f16:	mov    (%r15,%rax,8),%rax
   29f1a:	jmp    *%rax
   29f1c:	endbr64
   29f20:	movzwl 0x0(%r13),%eax
   29f25:	mov    -0x190(%rbp),%rcx
   29f2c:	mov    (%rcx,%rax,8),%rax
   29f30:	mov    0x18(%rax),%rdx
   29f34:	mov    (%rdx),%rax
   29f37:	mov    0x8(%rdx),%rdx
   29f3b:	cmp    $0xfffffff6,%edx
   29f3e:	jbe    29f44 <JS_CallInternal+0x3674>
   29f40:	addl   $0x1,-0x4(%rax)
   29f44:	mov    %rax,(%rbx)
   29f47:	add    $0x3,%r13
   29f4b:	add    $0x10,%rbx
   29f4f:	mov    %rdx,-0x8(%rbx)
   29f53:	movzbl -0x1(%r13),%eax
   29f58:	mov    %rax,%r12
   29f5b:	mov    (%r15,%rax,8),%rax
   29f5f:	jmp    *%rax
   29f61:	endbr64
   29f65:	mov    -0x8(%rbx),%rsi
   29f69:	mov    -0x10(%rbx),%rcx
   29f6d:	cmp    $0xfffffff6,%esi
   29f70:	jbe    29f76 <JS_CallInternal+0x36a6>
   29f72:	addl   $0x1,-0x4(%rcx)
   29f76:	mov    -0x190(%rbp),%rax
   29f7d:	mov    0x18(%rax),%rax
   29f81:	mov    0x18(%rax),%rax
   29f85:	mov    0x8(%rax),%rdx
   29f89:	mov    (%rax),%rdi
   29f8c:	mov    %rsi,0x8(%rax)
   29f90:	mov    %rcx,(%rax)
   29f93:	cmp    $0xfffffff6,%edx
   29f96:	jbe    29fa9 <JS_CallInternal+0x36d9>
   29f98:	mov    -0x4(%rdi),%eax
   29f9b:	sub    $0x1,%eax
   29f9e:	mov    %eax,-0x4(%rdi)
   29fa1:	test   %eax,%eax
   29fa3:	jle    2f335 <JS_CallInternal+0x8a65>
   29fa9:	movzbl 0x0(%r13),%eax
   29fae:	add    $0x1,%r13
   29fb2:	mov    %rax,%r12
   29fb5:	mov    (%r15,%rax,8),%rax
   29fb9:	jmp    *%rax
   29fbb:	endbr64
   29fbf:	movzwl 0x0(%r13),%ecx
   29fc4:	mov    -0x190(%rbp),%rax
   29fcb:	lea    0x2(%r13),%r10
   29fcf:	mov    (%rax,%rcx,8),%rax
   29fd3:	mov    0x18(%rax),%rax
   29fd7:	mov    (%rax),%rdx
   29fda:	mov    0x8(%rax),%rax
   29fde:	cmp    $0x4,%eax
   29fe1:	je     2f4b4 <JS_CallInternal+0x8be4>
   29fe7:	cmp    $0xfffffff6,%eax
   29fea:	jbe    29ff0 <JS_CallInternal+0x3720>
   29fec:	addl   $0x1,-0x4(%rdx)
   29ff0:	mov    %rdx,(%rbx)
   29ff3:	add    $0x3,%r13
   29ff7:	add    $0x10,%rbx
   29ffb:	mov    %rax,-0x8(%rbx)
   29fff:	movzbl -0x1(%r13),%eax
   2a004:	mov    %rax,%r12
   2a007:	mov    (%r15,%rax,8),%rax
   2a00b:	jmp    *%rax
   2a00d:	endbr64
   2a011:	mov    -0x8(%rbx),%rdi
   2a015:	movzwl 0x0(%r13),%eax
   2a01a:	mov    -0x10(%rbx),%rsi
   2a01e:	cmp    $0xfffffff6,%edi
   2a021:	jbe    2a027 <JS_CallInternal+0x3757>
   2a023:	addl   $0x1,-0x4(%rsi)
   2a027:	mov    -0x190(%rbp),%rcx
   2a02e:	mov    (%rcx,%rax,8),%rax
   2a032:	mov    0x18(%rax),%rax
   2a036:	mov    0x8(%rax),%rdx
   2a03a:	mov    (%rax),%rcx
   2a03d:	mov    %rdi,0x8(%rax)
   2a041:	mov    %rsi,(%rax)
   2a044:	cmp    $0xfffffff6,%edx
   2a047:	jbe    2a05a <JS_CallInternal+0x378a>
   2a049:	mov    -0x4(%rcx),%eax
   2a04c:	sub    $0x1,%eax
   2a04f:	mov    %eax,-0x4(%rcx)
   2a052:	test   %eax,%eax
   2a054:	jle    2f302 <JS_CallInternal+0x8a32>
   2a05a:	movzbl 0x2(%r13),%eax
   2a05f:	add    $0x3,%r13
   2a063:	mov    %rax,%r12
   2a066:	mov    (%r15,%rax,8),%rax
   2a06a:	jmp    *%rax
   2a06c:	endbr64
   2a070:	mov    -0x8(%rbx),%rsi
   2a074:	mov    -0x10(%rbx),%rcx
   2a078:	cmp    $0xfffffff6,%esi
   2a07b:	jbe    2a081 <JS_CallInternal+0x37b1>
   2a07d:	addl   $0x1,-0x4(%rcx)
   2a081:	mov    -0x190(%rbp),%rax
   2a088:	mov    0x10(%rax),%rax
   2a08c:	mov    0x18(%rax),%rax
   2a090:	mov    0x8(%rax),%rdx
   2a094:	mov    (%rax),%rdi
   2a097:	mov    %rsi,0x8(%rax)
   2a09b:	mov    %rcx,(%rax)
   2a09e:	cmp    $0xfffffff6,%edx
   2a0a1:	jbe    2a0b4 <JS_CallInternal+0x37e4>
   2a0a3:	mov    -0x4(%rdi),%eax
   2a0a6:	sub    $0x1,%eax
   2a0a9:	mov    %eax,-0x4(%rdi)
   2a0ac:	test   %eax,%eax
   2a0ae:	jle    2f346 <JS_CallInternal+0x8a76>
   2a0b4:	movzbl 0x0(%r13),%eax
   2a0b9:	add    $0x1,%r13
   2a0bd:	mov    %rax,%r12
   2a0c0:	mov    (%r15,%rax,8),%rax
   2a0c4:	jmp    *%rax
   2a0c6:	endbr64
   2a0ca:	jmp    26cad <JS_CallInternal+0x3dd>
   2a0cf:	endbr64
   2a0d3:	jmp    26cad <JS_CallInternal+0x3dd>
   2a0d8:	endbr64
   2a0dc:	mov    0x0(%r13),%eax
   2a0e0:	mov    -0x150(%rbp),%rcx
   2a0e7:	shl    $0x4,%rax
   2a0eb:	add    0x50(%rcx),%rax
   2a0ef:	mov    (%rax),%rdx
   2a0f2:	mov    0x8(%rax),%rax
   2a0f6:	cmp    $0xfffffff6,%eax
   2a0f9:	jbe    2a0ff <JS_CallInternal+0x382f>
   2a0fb:	addl   $0x1,-0x4(%rdx)
   2a0ff:	xchg   %rax,%rdx
   2a101:	mov    -0x160(%rbp),%r8
   2a108:	xor    %r9d,%r9d
   2a10b:	mov    %r14,%rdi
   2a10e:	mov    -0x190(%rbp),%rcx
   2a115:	lea    0x4(%r13),%r10
   2a119:	mov    %rax,%rsi
   2a11c:	mov    %r10,-0x1f0(%rbp)
   2a123:	call   510a0 <js_closure>
   2a128:	mov    -0x1f0(%rbp),%r10
   2a12f:	mov    %rdx,0x8(%rbx)
   2a133:	cmpl   $0x6,0x8(%rbx)
   2a137:	mov    %rax,(%rbx)
   2a13a:	je     2f7f3 <JS_CallInternal+0x8f23>
   2a140:	movzbl 0x4(%r13),%eax
   2a145:	add    $0x10,%rbx
   2a149:	add    $0x5,%r13
   2a14d:	mov    %rax,%r12
   2a150:	mov    (%r15,%rax,8),%rax
   2a154:	jmp    *%rax
   2a156:	endbr64
   2a15a:	movdqu -0x20(%rbx),%xmm2
   2a15f:	movdqu -0x40(%rbx),%xmm1
   2a164:	add    $0x1,%r13
   2a168:	movdqu -0x30(%rbx),%xmm0
   2a16d:	movups %xmm2,-0x40(%rbx)
   2a171:	movdqu -0x10(%rbx),%xmm2
   2a176:	movups %xmm1,-0x20(%rbx)
   2a17a:	movups %xmm2,-0x30(%rbx)
   2a17e:	movups %xmm0,-0x10(%rbx)
   2a182:	movzbl -0x1(%r13),%eax
   2a187:	mov    %rax,%r12
   2a18a:	mov    (%r15,%rax,8),%rax
   2a18e:	jmp    *%rax
   2a190:	endbr64
   2a194:	movdqu -0x20(%rbx),%xmm0
   2a199:	movdqu -0x10(%rbx),%xmm1
   2a19e:	add    $0x1,%r13
   2a1a2:	movups %xmm1,-0x20(%rbx)
   2a1a6:	movups %xmm0,-0x10(%rbx)
   2a1aa:	movzbl -0x1(%r13),%eax
   2a1af:	mov    %rax,%r12
   2a1b2:	mov    (%r15,%rax,8),%rax
   2a1b6:	jmp    *%rax
   2a1b8:	endbr64
   2a1bc:	movdqu -0x30(%rbx),%xmm1
   2a1c1:	movdqu -0x20(%rbx),%xmm0
   2a1c6:	add    $0x1,%r13
   2a1ca:	movups %xmm1,-0x20(%rbx)
   2a1ce:	movdqu -0x40(%rbx),%xmm1
   2a1d3:	movups %xmm1,-0x30(%rbx)
   2a1d7:	movdqu -0x50(%rbx),%xmm1
   2a1dc:	movups %xmm0,-0x50(%rbx)
   2a1e0:	movups %xmm1,-0x40(%rbx)
   2a1e4:	movzbl -0x1(%r13),%eax
   2a1e9:	mov    %rax,%r12
   2a1ec:	mov    (%r15,%rax,8),%rax
   2a1f0:	jmp    *%rax
   2a1f2:	endbr64
   2a1f6:	movdqu -0x30(%rbx),%xmm1
   2a1fb:	movdqu -0x20(%rbx),%xmm0
   2a200:	add    $0x1,%r13
   2a204:	movups %xmm1,-0x20(%rbx)
   2a208:	movdqu -0x40(%rbx),%xmm1
   2a20d:	movups %xmm0,-0x40(%rbx)
   2a211:	movups %xmm1,-0x30(%rbx)
   2a215:	movzbl -0x1(%r13),%eax
   2a21a:	mov    %rax,%r12
   2a21d:	mov    (%r15,%rax,8),%rax
   2a221:	jmp    *%rax
   2a223:	endbr64
   2a227:	movdqu -0x20(%rbx),%xmm1
   2a22c:	movdqu -0x10(%rbx),%xmm0
   2a231:	add    $0x1,%r13
   2a235:	movups %xmm1,-0x10(%rbx)
   2a239:	movdqu -0x30(%rbx),%xmm1
   2a23e:	movups %xmm0,-0x30(%rbx)
   2a242:	movups %xmm1,-0x20(%rbx)
   2a246:	movzbl -0x1(%r13),%eax
   2a24b:	mov    %rax,%r12
   2a24e:	mov    (%r15,%rax,8),%rax
   2a252:	jmp    *%rax
   2a254:	endbr64
   2a258:	movdqu -0x40(%rbx),%xmm1
   2a25d:	movdqu -0x50(%rbx),%xmm0
   2a262:	add    $0x1,%r13
   2a266:	movups %xmm1,-0x50(%rbx)
   2a26a:	movdqu -0x30(%rbx),%xmm1
   2a26f:	movups %xmm1,-0x40(%rbx)
   2a273:	movdqu -0x20(%rbx),%xmm1
   2a278:	movups %xmm1,-0x30(%rbx)
   2a27c:	movdqu -0x10(%rbx),%xmm1
   2a281:	movups %xmm0,-0x10(%rbx)
   2a285:	movups %xmm1,-0x20(%rbx)
   2a289:	movzbl -0x1(%r13),%eax
   2a28e:	mov    %rax,%r12
   2a291:	mov    (%r15,%rax,8),%rax
   2a295:	jmp    *%rax
   2a297:	endbr64
   2a29b:	movdqu -0x30(%rbx),%xmm1
   2a2a0:	movdqu -0x40(%rbx),%xmm0
   2a2a5:	add    $0x1,%r13
   2a2a9:	movups %xmm1,-0x40(%rbx)
   2a2ad:	movdqu -0x20(%rbx),%xmm1
   2a2b2:	movups %xmm1,-0x30(%rbx)
   2a2b6:	movdqu -0x10(%rbx),%xmm1
   2a2bb:	movups %xmm0,-0x10(%rbx)
   2a2bf:	movups %xmm1,-0x20(%rbx)
   2a2c3:	movzbl -0x1(%r13),%eax
   2a2c8:	mov    %rax,%r12
   2a2cb:	mov    (%r15,%rax,8),%rax
   2a2cf:	jmp    *%rax
   2a2d1:	endbr64
   2a2d5:	movdqu -0x20(%rbx),%xmm1
   2a2da:	movdqu -0x30(%rbx),%xmm0
   2a2df:	add    $0x1,%r13
   2a2e3:	movups %xmm1,-0x30(%rbx)
   2a2e7:	movdqu -0x10(%rbx),%xmm1
   2a2ec:	movups %xmm0,-0x10(%rbx)
   2a2f0:	movups %xmm1,-0x20(%rbx)
   2a2f4:	movzbl -0x1(%r13),%eax
   2a2f9:	mov    %rax,%r12
   2a2fc:	mov    (%r15,%rax,8),%rax
   2a300:	jmp    *%rax
   2a302:	endbr64
   2a306:	movdqu -0x20(%rbx),%xmm0
   2a30b:	movdqu -0x30(%rbx),%xmm1
   2a310:	add    $0x1,%r13
   2a314:	movups %xmm1,-0x20(%rbx)
   2a318:	movups %xmm0,-0x30(%rbx)
   2a31c:	movzbl -0x1(%r13),%eax
   2a321:	mov    %rax,%r12
   2a324:	mov    (%r15,%rax,8),%rax
   2a328:	jmp    *%rax
   2a32a:	endbr64
   2a32e:	movdqu -0x10(%rbx),%xmm0
   2a333:	movups %xmm0,(%rbx)
   2a336:	movq   %xmm0,%rax
   2a33b:	movdqu -0x20(%rbx),%xmm0
   2a340:	mov    0x8(%rbx),%rdx
   2a344:	movups %xmm0,-0x10(%rbx)
   2a348:	movdqu -0x30(%rbx),%xmm0
   2a34d:	movups %xmm0,-0x20(%rbx)
   2a351:	movdqu -0x40(%rbx),%xmm0
   2a356:	movups %xmm0,-0x30(%rbx)
   2a35a:	cmp    $0xfffffff6,%edx
   2a35d:	jbe    2a363 <JS_CallInternal+0x3a93>
   2a35f:	addl   $0x1,-0x4(%rax)
   2a363:	mov    %rax,-0x40(%rbx)
   2a367:	add    $0x1,%r13
   2a36b:	add    $0x10,%rbx
   2a36f:	mov    %rdx,-0x48(%rbx)
   2a373:	movzbl -0x1(%r13),%eax
   2a378:	mov    %rax,%r12
   2a37b:	mov    (%r15,%rax,8),%rax
   2a37f:	jmp    *%rax
   2a381:	endbr64
   2a385:	movdqu -0x10(%rbx),%xmm0
   2a38a:	movups %xmm0,(%rbx)
   2a38d:	movq   %xmm0,%rax
   2a392:	movdqu -0x20(%rbx),%xmm0
   2a397:	mov    0x8(%rbx),%rdx
   2a39b:	movups %xmm0,-0x10(%rbx)
   2a39f:	movdqu -0x30(%rbx),%xmm0
   2a3a4:	movups %xmm0,-0x20(%rbx)
   2a3a8:	cmp    $0xfffffff6,%edx
   2a3ab:	jbe    2a3b1 <JS_CallInternal+0x3ae1>
   2a3ad:	addl   $0x1,-0x4(%rax)
   2a3b1:	mov    %rax,-0x30(%rbx)
   2a3b5:	add    $0x1,%r13
   2a3b9:	add    $0x10,%rbx
   2a3bd:	mov    %rdx,-0x38(%rbx)
   2a3c1:	movzbl -0x1(%r13),%eax
   2a3c6:	mov    %rax,%r12
   2a3c9:	mov    (%r15,%rax,8),%rax
   2a3cd:	jmp    *%rax
   2a3cf:	endbr64
   2a3d3:	movdqu -0x10(%rbx),%xmm0
   2a3d8:	movups %xmm0,(%rbx)
   2a3db:	movq   %xmm0,%rax
   2a3e0:	mov    0x8(%rbx),%rdx
   2a3e4:	movdqu -0x20(%rbx),%xmm0
   2a3e9:	movups %xmm0,-0x10(%rbx)
   2a3ed:	cmp    $0xfffffff6,%edx
   2a3f0:	jbe    2a3f6 <JS_CallInternal+0x3b26>
   2a3f2:	addl   $0x1,-0x4(%rax)
   2a3f6:	mov    %rax,-0x20(%rbx)
   2a3fa:	add    $0x1,%r13
   2a3fe:	add    $0x10,%rbx
   2a402:	mov    %rdx,-0x28(%rbx)
   2a406:	movzbl -0x1(%r13),%eax
   2a40b:	mov    %rax,%r12
   2a40e:	mov    (%r15,%rax,8),%rax
   2a412:	jmp    *%rax
   2a414:	endbr64
   2a418:	movdqu -0x10(%rbx),%xmm0
   2a41d:	mov    -0x18(%rbx),%rdx
   2a421:	mov    -0x20(%rbx),%rax
   2a425:	movups %xmm0,(%rbx)
   2a428:	cmp    $0xfffffff6,%edx
   2a42b:	jbe    2a431 <JS_CallInternal+0x3b61>
   2a42d:	addl   $0x1,-0x4(%rax)
   2a431:	mov    %rax,-0x10(%rbx)
   2a435:	add    $0x1,%r13
   2a439:	add    $0x10,%rbx
   2a43d:	mov    %rdx,-0x18(%rbx)
   2a441:	movzbl -0x1(%r13),%eax
   2a446:	mov    %rax,%r12
   2a449:	mov    (%r15,%rax,8),%rax
   2a44d:	jmp    *%rax
   2a44f:	endbr64
   2a453:	mov    -0x10(%rbx),%rcx
   2a457:	mov    -0x20(%rbx),%rsi
   2a45b:	lea    -0x20(%rbx),%r9
   2a45f:	mov    %r14,%rdi
   2a462:	mov    -0x18(%rbx),%rdx
   2a466:	mov    -0x8(%rbx),%r8
   2a46a:	mov    %r9,-0x1f0(%rbp)
   2a471:	lea    -0x10(%rbx),%r12
   2a475:	call   4f4b0 <JS_AddBrand>
   2a47a:	mov    -0x1f0(%rbp),%r9
   2a481:	cmp    $0xffffffff,%eax
   2a484:	je     31456 <JS_CallInternal+0xab86>
   2a48a:	mov    0x8(%r9),%rax
   2a48e:	cmp    $0xfffffff6,%eax
   2a491:	jbe    2a4a8 <JS_CallInternal+0x3bd8>
   2a493:	mov    -0x20(%rbx),%rcx
   2a497:	mov    -0x4(%rcx),%ebx
   2a49a:	lea    -0x1(%rbx),%edx
   2a49d:	mov    %edx,-0x4(%rcx)
   2a4a0:	test   %edx,%edx
   2a4a2:	jle    2f277 <JS_CallInternal+0x89a7>
   2a4a8:	mov    0x8(%r12),%rax
   2a4ad:	cmp    $0xfffffff6,%eax
   2a4b0:	jbe    2a4c7 <JS_CallInternal+0x3bf7>
   2a4b2:	mov    (%r12),%rcx
   2a4b6:	mov    -0x4(%rcx),%ebx
   2a4b9:	lea    -0x1(%rbx),%edx
   2a4bc:	mov    %edx,-0x4(%rcx)
   2a4bf:	test   %edx,%edx
   2a4c1:	jle    2f255 <JS_CallInternal+0x8985>
   2a4c7:	movzbl 0x0(%r13),%eax
   2a4cc:	mov    %r9,%rbx
   2a4cf:	add    $0x1,%r13
   2a4d3:	mov    %rax,%r12
   2a4d6:	mov    (%r15,%rax,8),%rax
   2a4da:	jmp    *%rax
   2a4dc:	endbr64
   2a4e0:	mov    -0x10(%rbx),%rcx
   2a4e4:	mov    -0x20(%rbx),%rsi
   2a4e8:	mov    %r14,%rdi
   2a4eb:	mov    -0x18(%rbx),%rdx
   2a4ef:	mov    -0x8(%rbx),%r8
   2a4f3:	call   35e30 <JS_CheckBrand>
   2a4f8:	cmp    $0xffffffff,%eax
   2a4fb:	je     3125b <JS_CallInternal+0xa98b>
   2a501:	test   %eax,%eax
   2a503:	je     31244 <JS_CallInternal+0xa974>
   2a509:	movzbl 0x0(%r13),%eax
   2a50e:	add    $0x1,%r13
   2a512:	mov    %rax,%r12
   2a515:	mov    (%r15,%rax,8),%rax
   2a519:	jmp    *%rax
   2a51b:	endbr64
   2a51f:	mov    -0x160(%rbp),%rax
   2a526:	mov    %r13,0x30(%rax)
   2a52a:	cmpl   $0x3,-0x1a0(%rbp)
   2a531:	je     307c4 <JS_CallInternal+0x9ef4>
   2a537:	mov    -0x148(%rbp),%rax
   2a53e:	mov    -0x1b8(%rbp),%rdx
   2a545:	mov    %r14,%rdi
   2a548:	mov    %rax,%rsi
   2a54b:	mov    %rax,-0x1c0(%rbp)
   2a552:	mov    %rdx,-0x1b8(%rbp)
   2a559:	call   260e0 <JS_GetPrototype>
   2a55e:	mov    %rax,%rsi
   2a561:	mov    %rdx,%r12
   2a564:	cmp    $0x6,%edx
   2a567:	je     2f7fc <JS_CallInternal+0x8f2c>
   2a56d:	mov    -0x1a0(%rbp),%rdx
   2a574:	mov    -0x1b0(%rbp),%rax
   2a57b:	push   $0x2
   2a57d:	mov    %r14,%rdi
   2a580:	push   -0x178(%rbp)
   2a586:	mov    -0x164(%rbp),%r9d
   2a58d:	mov    %rdx,%r8
   2a590:	mov    %rax,%rcx
   2a593:	mov    %r12,%rdx
   2a596:	mov    %rsi,-0x1f0(%rbp)
   2a59d:	call   9d6e0 <JS_CallConstructorInternal>
   2a5a2:	pop    %rsi
   2a5a3:	pop    %rdi
   2a5a4:	mov    %rax,%r8
   2a5a7:	mov    %rdx,%rcx
   2a5aa:	cmp    $0xfffffff6,%r12d
   2a5ae:	jbe    2a5c8 <JS_CallInternal+0x3cf8>
   2a5b0:	mov    -0x1f0(%rbp),%rsi
   2a5b7:	mov    -0x4(%rsi),%eax
   2a5ba:	sub    $0x1,%eax
   2a5bd:	mov    %eax,-0x4(%rsi)
   2a5c0:	test   %eax,%eax
   2a5c2:	jle    2f86d <JS_CallInternal+0x8f9d>
   2a5c8:	mov    %r13,%r10
   2a5cb:	cmp    $0x6,%ecx
   2a5ce:	je     27000 <JS_CallInternal+0x730>
   2a5d4:	mov    %r8,(%rbx)
   2a5d7:	add    $0x1,%r13
   2a5db:	add    $0x10,%rbx
   2a5df:	mov    %rcx,-0x8(%rbx)
   2a5e3:	movzbl -0x1(%r13),%eax
   2a5e8:	mov    %rax,%r12
   2a5eb:	mov    (%r15,%rax,8),%rax
   2a5ef:	jmp    *%rax
   2a5f1:	endbr64
   2a5f5:	cmpl   $0x3,-0x1a0(%rbp)
   2a5fc:	je     307c4 <JS_CallInternal+0x9ef4>
   2a602:	movzbl 0x0(%r13),%eax
   2a607:	add    $0x1,%r13
   2a60b:	mov    %rax,%r12
   2a60e:	mov    (%r15,%rax,8),%rax
   2a612:	jmp    *%rax
   2a614:	endbr64
   2a618:	movzwl 0x0(%r13),%r9d
   2a61d:	mov    %rbx,%r12
   2a620:	lea    0x2(%r13),%r10
   2a624:	mov    %r14,%rdi
   2a627:	mov    %r10,-0x210(%rbp)
   2a62e:	mov    %r9,%rax
   2a631:	mov    %r9d,-0x1f0(%rbp)
   2a638:	shl    $0x4,%rax
   2a63c:	sub    %rax,%r12
   2a63f:	mov    %rax,-0x220(%rbp)
   2a646:	mov    -0x160(%rbp),%rax
   2a64d:	mov    -0x8(%r12),%r8
   2a652:	mov    -0x10(%r12),%rcx
   2a657:	mov    -0x20(%r12),%rsi
   2a65c:	mov    -0x18(%r12),%rdx
   2a661:	mov    %r10,0x30(%rax)
   2a665:	push   $0x0
   2a667:	push   %r12
   2a669:	call   9d6e0 <JS_CallConstructorInternal>
   2a66e:	mov    -0x210(%rbp),%r10
   2a675:	cmp    $0x6,%edx
   2a678:	mov    %rax,-0x130(%rbp)
   2a67f:	mov    %rdx,-0x128(%rbp)
   2a686:	mov    %rax,-0x198(%rbp)
   2a68d:	mov    %rdx,-0x188(%rbp)
   2a694:	pop    %r8
   2a696:	pop    %r9
   2a698:	je     27000 <JS_CallInternal+0x730>
   2a69e:	lea    -0x20(%r12),%rax
   2a6a3:	add    -0x220(%rbp),%r12
   2a6aa:	mov    %r13,-0x210(%rbp)
   2a6b1:	mov    %rbx,%r13
   2a6b4:	mov    %r12,%rbx
   2a6b7:	mov    %rax,%r12
   2a6ba:	jmp    2a6cd <JS_CallInternal+0x3dfd>
   2a6bc:	nopl   0x0(%rax)
   2a6c0:	add    $0x10,%r12
   2a6c4:	cmp    %r12,%rbx
   2a6c7:	je     2d6fa <JS_CallInternal+0x6e2a>
   2a6cd:	mov    0x8(%r12),%rdx
   2a6d2:	cmp    $0xfffffff6,%edx
   2a6d5:	jbe    2a6c0 <JS_CallInternal+0x3df0>
   2a6d7:	mov    (%r12),%rcx
   2a6db:	mov    -0x4(%rcx),%eax
   2a6de:	sub    $0x1,%eax
   2a6e1:	mov    %eax,-0x4(%rcx)
   2a6e4:	test   %eax,%eax
   2a6e6:	jg     2a6c0 <JS_CallInternal+0x3df0>
   2a6e8:	mov    0x10(%r14),%rdi
   2a6ec:	mov    %rcx,%rsi
   2a6ef:	call   1f4e0 <__JS_FreeValueRT>
   2a6f4:	jmp    2a6c0 <JS_CallInternal+0x3df0>
   2a6f6:	endbr64
   2a6fa:	mov    -0x8(%rbx),%rax
   2a6fe:	cmp    $0xffffffff,%eax
   2a701:	je     2e3b3 <JS_CallInternal+0x7ae3>
   2a707:	cmp    $0x3,%eax
   2a70a:	jne    310e0 <JS_CallInternal+0xa810>
   2a710:	movq   $0x1,(%rbx)
   2a717:	movq   $0x1,0x8(%rbx)
   2a71f:	movzbl 0x0(%r13),%eax
   2a724:	add    $0x10,%rbx
   2a728:	add    $0x1,%r13
   2a72c:	mov    %rax,%r12
   2a72f:	mov    (%r15,%rax,8),%rax
   2a733:	jmp    *%rax
   2a735:	endbr64
   2a739:	movq   $0x3,-0x188(%rbp)
   2a744:	movq   $0x0,-0x198(%rbp)
   2a74f:	jmp    26f4c <JS_CallInternal+0x67c>
   2a754:	endbr64
   2a758:	lea    0x2(%r13),%r10
   2a75c:	movzwl 0x0(%r13),%r9d
   2a761:	mov    -0x30(%rbx),%rsi
   2a765:	mov    %r14,%rdi
   2a768:	mov    -0x160(%rbp),%rax
   2a76f:	mov    -0x28(%rbx),%rdx
   2a773:	lea    -0x20(%rbx),%r8
   2a777:	mov    $0x2,%ecx
   2a77c:	mov    %r10,-0x210(%rbp)
   2a783:	mov    %r10,0x30(%rax)
   2a787:	mov    %r8,-0x1f0(%rbp)
   2a78e:	call   aff80 <js_function_apply>
   2a793:	mov    -0x210(%rbp),%r10
   2a79a:	cmp    $0x6,%edx
   2a79d:	mov    %rax,-0x130(%rbp)
   2a7a4:	mov    %rdx,-0x128(%rbp)
   2a7ab:	mov    %rax,-0x198(%rbp)
   2a7b2:	mov    %rdx,-0x188(%rbp)
   2a7b9:	je     27000 <JS_CallInternal+0x730>
   2a7bf:	mov    -0x28(%rbx),%rax
   2a7c3:	mov    -0x1f0(%rbp),%r8
   2a7ca:	cmp    $0xfffffff6,%eax
   2a7cd:	jbe    2a7e4 <JS_CallInternal+0x3f14>
   2a7cf:	mov    -0x30(%rbx),%rcx
   2a7d3:	mov    -0x4(%rcx),%esi
   2a7d6:	lea    -0x1(%rsi),%edx
   2a7d9:	mov    %edx,-0x4(%rcx)
   2a7dc:	test   %edx,%edx
   2a7de:	jle    2f89a <JS_CallInternal+0x8fca>
   2a7e4:	mov    0x8(%r8),%rax
   2a7e8:	cmp    $0xfffffff6,%eax
   2a7eb:	jbe    2a801 <JS_CallInternal+0x3f31>
   2a7ed:	mov    (%r8),%rcx
   2a7f0:	mov    -0x4(%rcx),%edx
   2a7f3:	sub    $0x1,%edx
   2a7f6:	mov    %edx,-0x4(%rcx)
   2a7f9:	test   %edx,%edx
   2a7fb:	jle    2f8b5 <JS_CallInternal+0x8fe5>
   2a801:	mov    -0x8(%rbx),%rax
   2a805:	cmp    $0xfffffff6,%eax
   2a808:	jbe    2a81f <JS_CallInternal+0x3f4f>
   2a80a:	mov    -0x10(%rbx),%rcx
   2a80e:	mov    -0x4(%rcx),%esi
   2a811:	lea    -0x1(%rsi),%edx
   2a814:	mov    %edx,-0x4(%rcx)
   2a817:	test   %edx,%edx
   2a819:	jle    2f8d7 <JS_CallInternal+0x9007>
   2a81f:	mov    -0x198(%rbp),%rax
   2a826:	add    $0x3,%r13
   2a82a:	mov    %rax,-0x30(%rbx)
   2a82e:	mov    -0x188(%rbp),%rax
   2a835:	mov    %rax,-0x28(%rbx)
   2a839:	movzbl -0x1(%r13),%eax
   2a83e:	mov    %r8,%rbx
   2a841:	mov    %rax,%r12
   2a844:	mov    (%r15,%rax,8),%rax
   2a848:	jmp    *%rax
   2a84a:	endbr64
   2a84e:	movzbl 0x0(%r13),%eax
   2a853:	mov    -0x150(%rbp),%rcx
   2a85a:	lea    0x1(%r13),%r10
   2a85e:	shl    $0x4,%rax
   2a862:	add    0x50(%rcx),%rax
   2a866:	mov    (%rax),%rdx
   2a869:	mov    0x8(%rax),%rax
   2a86d:	cmp    $0xfffffff6,%eax
   2a870:	jbe    2a876 <JS_CallInternal+0x3fa6>
   2a872:	addl   $0x1,-0x4(%rdx)
   2a876:	xchg   %rax,%rdx
   2a878:	mov    -0x160(%rbp),%r8
   2a87f:	xor    %r9d,%r9d
   2a882:	mov    %r14,%rdi
   2a885:	mov    -0x190(%rbp),%rcx
   2a88c:	mov    %rax,%rsi
   2a88f:	mov    %r10,-0x1f0(%rbp)
   2a896:	call   510a0 <js_closure>
   2a89b:	mov    -0x1f0(%rbp),%r10
   2a8a2:	mov    %rdx,0x8(%rbx)
   2a8a6:	cmpl   $0x6,0x8(%rbx)
   2a8aa:	mov    %rax,(%rbx)
   2a8ad:	je     300b6 <JS_CallInternal+0x97e6>
   2a8b3:	movzbl 0x1(%r13),%eax
   2a8b8:	add    $0x10,%rbx
   2a8bc:	add    $0x2,%r13
   2a8c0:	mov    %rax,%r12
   2a8c3:	mov    (%r15,%rax,8),%rax
   2a8c7:	jmp    *%rax
   2a8c9:	endbr64
   2a8cd:	mov    -0x150(%rbp),%rcx
   2a8d4:	movzbl 0x0(%r13),%eax
   2a8d9:	shl    $0x4,%rax
   2a8dd:	add    0x50(%rcx),%rax
   2a8e1:	lea    0x10(%rbx),%rcx
   2a8e5:	mov    (%rax),%rdx
   2a8e8:	mov    0x8(%rax),%rax
   2a8ec:	cmp    $0xfffffff6,%eax
   2a8ef:	jbe    2a8f5 <JS_CallInternal+0x4025>
   2a8f1:	addl   $0x1,-0x4(%rdx)
   2a8f5:	mov    %rdx,(%rbx)
   2a8f8:	add    $0x2,%r13
   2a8fc:	mov    %rax,0x8(%rbx)
   2a900:	movzbl -0x1(%r13),%eax
   2a905:	mov    %rcx,%rbx
   2a908:	mov    %rax,%r12
   2a90b:	mov    (%r15,%rax,8),%rax
   2a90f:	jmp    *%rax
   2a911:	endbr64
   2a915:	movswl 0x0(%r13),%eax
   2a91a:	add    $0x10,%rbx
   2a91e:	add    $0x3,%r13
   2a922:	movq   $0x0,-0x8(%rbx)
   2a92a:	mov    %rax,-0x10(%rbx)
   2a92e:	movzbl -0x1(%r13),%eax
   2a933:	mov    %rax,%r12
   2a936:	mov    (%r15,%rax,8),%rax
   2a93a:	jmp    *%rax
   2a93c:	endbr64
   2a940:	movsbl 0x0(%r13),%eax
   2a945:	add    $0x10,%rbx
   2a949:	add    $0x2,%r13
   2a94d:	movq   $0x0,-0x8(%rbx)
   2a955:	mov    %rax,-0x10(%rbx)
   2a959:	movzbl -0x1(%r13),%eax
   2a95e:	mov    %rax,%r12
   2a961:	mov    (%r15,%rax,8),%rax
   2a965:	jmp    *%rax
   2a967:	endbr64
   2a96b:	jmp    26bc0 <JS_CallInternal+0x2f0>
   2a970:	endbr64
   2a974:	jmp    26bc0 <JS_CallInternal+0x2f0>
   2a979:	endbr64
   2a97d:	jmp    26bc0 <JS_CallInternal+0x2f0>
   2a982:	endbr64
   2a986:	jmp    26bc0 <JS_CallInternal+0x2f0>
   2a98b:	endbr64
   2a98f:	jmp    26bc0 <JS_CallInternal+0x2f0>
   2a994:	endbr64
   2a998:	jmp    26bc0 <JS_CallInternal+0x2f0>
   2a99d:	endbr64
   2a9a1:	jmp    26bc0 <JS_CallInternal+0x2f0>
   2a9a6:	endbr64
   2a9aa:	mov    -0x150(%rbp),%rcx
   2a9b1:	mov    0x0(%r13),%eax
   2a9b5:	shl    $0x4,%rax
   2a9b9:	add    0x50(%rcx),%rax
   2a9bd:	lea    0x10(%rbx),%rcx
   2a9c1:	mov    (%rax),%rdx
   2a9c4:	mov    0x8(%rax),%rax
   2a9c8:	cmp    $0xfffffff6,%eax
   2a9cb:	jbe    2a9d1 <JS_CallInternal+0x4101>
   2a9cd:	addl   $0x1,-0x4(%rdx)
   2a9d1:	mov    %rdx,(%rbx)
   2a9d4:	add    $0x5,%r13
   2a9d8:	mov    %rax,0x8(%rbx)
   2a9dc:	movzbl -0x1(%r13),%eax
   2a9e1:	mov    %rcx,%rbx
   2a9e4:	mov    %rax,%r12
   2a9e7:	mov    (%r15,%rax,8),%rax
   2a9eb:	jmp    *%rax
   2a9ed:	endbr64
   2a9f1:	movslq 0x0(%r13),%rax
   2a9f5:	movq   $0x7,0x8(%rbx)
   2a9fd:	add    $0x5,%r13
   2aa01:	add    $0x10,%rbx
   2aa05:	mov    %rax,-0x10(%rbx)
   2aa09:	movzbl -0x1(%r13),%eax
   2aa0e:	mov    %rax,%r12
   2aa11:	mov    (%r15,%rax,8),%rax
   2aa15:	jmp    *%rax
   2aa17:	endbr64
   2aa1b:	mov    0x0(%r13),%eax
   2aa1f:	movq   $0x0,0x8(%rbx)
   2aa27:	add    $0x5,%r13
   2aa2b:	add    $0x10,%rbx
   2aa2f:	mov    %rax,-0x10(%rbx)
   2aa33:	movzbl -0x1(%r13),%eax
   2aa38:	mov    %rax,%r12
   2aa3b:	mov    (%r15,%rax,8),%rax
   2aa3f:	jmp    *%rax
   2aa41:	endbr64
   2aa45:	mov    0x58(%r14),%rax
   2aa49:	mov    $0x1,%ecx
   2aa4e:	mov    %r14,%rdi
   2aa51:	mov    0x10(%rax),%rsi
   2aa55:	mov    0x18(%rax),%rdx
   2aa59:	call   4d2f0 <JS_NewObjectProtoClass>
   2aa5e:	mov    %rax,(%rbx)
   2aa61:	mov    %rdx,0x8(%rbx)
   2aa65:	cmpl   $0x6,0x8(%rbx)
   2aa69:	je     2fccd <JS_CallInternal+0x93fd>
   2aa6f:	movzbl 0x0(%r13),%eax
   2aa74:	add    $0x10,%rbx
   2aa78:	add    $0x1,%r13
   2aa7c:	mov    %rax,%r12
   2aa7f:	mov    (%r15,%rax,8),%rax
   2aa83:	jmp    *%rax
   2aa85:	endbr64
   2aa89:	movq   $0x1,(%rbx)
   2aa90:	add    $0x1,%r13
   2aa94:	add    $0x10,%rbx
   2aa98:	movq   $0x1,-0x8(%rbx)
   2aaa0:	movzbl -0x1(%r13),%eax
   2aaa5:	mov    %rax,%r12
   2aaa8:	mov    (%r15,%rax,8),%rax
   2aaac:	jmp    *%rax
   2aaae:	endbr64
   2aab2:	movq   $0x0,(%rbx)
   2aab9:	add    $0x1,%r13
   2aabd:	add    $0x10,%rbx
   2aac1:	movq   $0x1,-0x8(%rbx)
   2aac9:	movzbl -0x1(%r13),%eax
   2aace:	mov    %rax,%r12
   2aad1:	mov    (%r15,%rax,8),%rax
   2aad5:	jmp    *%rax
   2aad7:	endbr64
   2aadb:	mov    -0x150(%rbp),%rax
   2aae2:	testb  $0x1,0x10(%rax)
   2aae6:	jne    2aaf5 <JS_CallInternal+0x4225>
   2aae8:	cmpl   $0xffffffff,-0x1a8(%rbp)
   2aaef:	jne    30b12 <JS_CallInternal+0xa242>
   2aaf5:	cmpl   $0xfffffff6,-0x1a8(%rbp)
   2aafc:	jbe    2ab09 <JS_CallInternal+0x4239>
   2aafe:	mov    -0x1d0(%rbp),%rax
   2ab05:	addl   $0x1,-0x4(%rax)
   2ab09:	mov    -0x1a8(%rbp),%rax
   2ab10:	mov    -0x1d0(%rbp),%rdx
   2ab17:	mov    %rdx,(%rbx)
   2ab1a:	add    $0x1,%r13
   2ab1e:	add    $0x10,%rbx
   2ab22:	mov    %rax,-0x8(%rbx)
   2ab26:	movzbl -0x1(%r13),%eax
   2ab2b:	mov    %rax,%r12
   2ab2e:	mov    (%r15,%rax,8),%rax
   2ab32:	jmp    *%rax
   2ab34:	endbr64
   2ab38:	movq   $0x0,(%rbx)
   2ab3f:	add    $0x1,%r13
   2ab43:	add    $0x10,%rbx
   2ab47:	movq   $0x2,-0x8(%rbx)
   2ab4f:	movzbl -0x1(%r13),%eax
   2ab54:	mov    %rax,%r12
   2ab57:	mov    (%r15,%rax,8),%rax
   2ab5b:	jmp    *%rax
   2ab5d:	endbr64
   2ab61:	movq   $0x0,(%rbx)
   2ab68:	add    $0x1,%r13
   2ab6c:	add    $0x10,%rbx
   2ab70:	movq   $0x3,-0x8(%rbx)
   2ab78:	movzbl -0x1(%r13),%eax
   2ab7d:	mov    %rax,%r12
   2ab80:	mov    (%r15,%rax,8),%rax
   2ab84:	jmp    *%rax
   2ab86:	endbr64
   2ab8a:	mov    0x0(%r13),%esi
   2ab8e:	xor    %edx,%edx
   2ab90:	mov    %r14,%rdi
   2ab93:	add    $0x10,%rbx
   2ab97:	add    $0x5,%r13
   2ab9b:	call   3d600 <__JS_AtomToValue>
   2aba0:	mov    %rax,-0x10(%rbx)
   2aba4:	mov    %rdx,-0x8(%rbx)
   2aba8:	movzbl -0x1(%r13),%eax
   2abad:	mov    %rax,%r12
   2abb0:	mov    (%r15,%rax,8),%rax
   2abb4:	jmp    *%rax
   2abb6:	endbr64
   2abba:	mov    $0x1,%edx
   2abbf:	mov    %r14,%rdi
   2abc2:	add    $0x10,%rbx
   2abc6:	add    $0x1,%r13
   2abca:	mov    $0x2f,%esi
   2abcf:	call   3d600 <__JS_AtomToValue>
   2abd4:	mov    %rax,-0x10(%rbx)
   2abd8:	mov    %rdx,-0x8(%rbx)
   2abdc:	movzbl -0x1(%r13),%eax
   2abe1:	mov    %rax,%r12
   2abe4:	mov    (%r15,%rax,8),%rax
   2abe8:	jmp    *%rax
   2abea:	endbr64
   2abee:	mov    -0x18(%rbx),%rax
   2abf2:	mov    -0x20(%rbx),%rcx
   2abf6:	cmp    $0xfffffff6,%eax
   2abf9:	jbe    2ac0c <JS_CallInternal+0x433c>
   2abfb:	mov    -0x4(%rcx),%esi
   2abfe:	lea    -0x1(%rsi),%edx
   2ac01:	mov    %edx,-0x4(%rcx)
   2ac04:	test   %edx,%edx
   2ac06:	jle    2f2dd <JS_CallInternal+0x8a0d>
   2ac0c:	movdqu -0x10(%rbx),%xmm0
   2ac11:	add    $0x1,%r13
   2ac15:	sub    $0x10,%rbx
   2ac19:	movups %xmm0,-0x10(%rbx)
   2ac1d:	movzbl -0x1(%r13),%eax
   2ac22:	mov    %rax,%r12
   2ac25:	mov    (%r15,%rax,8),%rax
   2ac29:	jmp    *%rax
   2ac2b:	endbr64
   2ac2f:	jmp    26c00 <JS_CallInternal+0x330>
   2ac34:	endbr64
   2ac38:	jmp    26c00 <JS_CallInternal+0x330>
   2ac3d:	endbr64
   2ac41:	jmp    26c00 <JS_CallInternal+0x330>
   2ac46:	endbr64
   2ac4a:	mov    -0x8(%rbx),%rax
   2ac4e:	cmp    $0xfffffffa,%eax
   2ac51:	jge    2db56 <JS_CallInternal+0x7286>
   2ac57:	cmp    $0xfffffff8,%eax
   2ac5a:	jl     2db5e <JS_CallInternal+0x728e>
   2ac60:	movzbl 0x0(%r13),%eax
   2ac65:	add    $0x1,%r13
   2ac69:	mov    %rax,%r12
   2ac6c:	mov    (%r15,%rax,8),%rax
   2ac70:	jmp    *%rax
   2ac72:	endbr64
   2ac76:	cmpl   $0xffffffff,-0x8(%rbx)
   2ac7a:	je     2acf3 <JS_CallInternal+0x4423>
   2ac7c:	mov    -0x160(%rbp),%rax
   2ac83:	mov    -0x10(%rbx),%rsi
   2ac87:	mov    %r14,%rdi
   2ac8a:	mov    -0x8(%rbx),%rdx
   2ac8e:	mov    %r13,0x30(%rax)
   2ac92:	call   4da50 <JS_ToObject>
   2ac97:	mov    %r13,%r10
   2ac9a:	mov    %rax,-0x130(%rbp)
   2aca1:	mov    %rdx,-0x128(%rbp)
   2aca8:	mov    %rax,-0x198(%rbp)
   2acaf:	mov    %rdx,-0x188(%rbp)
   2acb6:	cmp    $0x6,%edx
   2acb9:	je     27000 <JS_CallInternal+0x730>
   2acbf:	mov    -0x8(%rbx),%rax
   2acc3:	cmp    $0xfffffff6,%eax
   2acc6:	jbe    2acdd <JS_CallInternal+0x440d>
   2acc8:	mov    -0x10(%rbx),%rcx
   2accc:	mov    -0x4(%rcx),%edx
   2accf:	sub    $0x1,%edx
   2acd2:	mov    %edx,-0x4(%rcx)
   2acd5:	test   %edx,%edx
   2acd7:	jle    30b9e <JS_CallInternal+0xa2ce>
   2acdd:	mov    -0x198(%rbp),%rax
   2ace4:	mov    %rax,-0x10(%rbx)
   2ace8:	mov    -0x188(%rbp),%rax
   2acef:	mov    %rax,-0x8(%rbx)
   2acf3:	movzbl 0x0(%r13),%eax
   2acf8:	add    $0x1,%r13
   2acfc:	mov    %rax,%r12
   2acff:	mov    (%r15,%rax,8),%rax
   2ad03:	jmp    *%rax
   2ad05:	endbr64
   2ad09:	mov    -0x160(%rbp),%rax
   2ad10:	lea    0x4(%r13),%r10
   2ad14:	mov    0x0(%r13),%r12d
   2ad18:	mov    %r10,0x30(%rax)
   2ad1c:	mov    0x190(%r14),%rax
   2ad23:	mov    %r12d,%edx
   2ad26:	mov    0x18(%rax),%rcx
   2ad2a:	mov    0x18(%rcx),%eax
   2ad2d:	and    %eax,%edx
   2ad2f:	mov    0x38(%rcx,%rdx,4),%edx
   2ad33:	test   %rdx,%rdx
   2ad36:	je     2e8a6 <JS_CallInternal+0x7fd6>
   2ad3c:	lea    0x3c(,%rax,4),%rsi
   2ad44:	lea    -0x8(%rsi,%rdx,8),%rax
   2ad49:	add    %rcx,%rax
   2ad4c:	cmp    %r12d,0x4(%rax)
   2ad50:	jne    2e898 <JS_CallInternal+0x7fc8>
   2ad56:	xor    %eax,%eax
   2ad58:	mov    %rax,(%rbx)
   2ad5b:	add    $0x5,%r13
   2ad5f:	add    $0x10,%rbx
   2ad63:	movq   $0x1,-0x8(%rbx)
   2ad6b:	movzbl -0x1(%r13),%eax
   2ad70:	mov    %rax,%r12
   2ad73:	mov    (%r15,%rax,8),%rax
   2ad77:	jmp    *%rax
   2ad79:	endbr64
   2ad7d:	mov    -0x160(%rbp),%rax
   2ad84:	mov    -0x10(%rbx),%rsi
   2ad88:	mov    %r14,%rdi
   2ad8b:	mov    -0x20(%rbx),%r12
   2ad8f:	mov    %r13,0x30(%rax)
   2ad93:	mov    -0x18(%rbx),%rax
   2ad97:	mov    %rsi,-0x230(%rbp)
   2ad9e:	mov    %rax,-0x1f0(%rbp)
   2ada5:	mov    -0x8(%rbx),%rax
   2ada9:	mov    %rax,%rdx
   2adac:	mov    %rax,-0x210(%rbp)
   2adb3:	call   48a30 <JS_ValueToAtom>
   2adb8:	mov    %r13,%r10
   2adbb:	test   %eax,%eax
   2adbd:	je     27000 <JS_CallInternal+0x730>
   2adc3:	mov    -0x1f0(%rbp),%rdx
   2adca:	mov    %eax,%ecx
   2adcc:	mov    %r12,%rsi
   2adcf:	mov    %r14,%rdi
   2add2:	mov    $0x8000,%r8d
   2add8:	mov    %eax,-0x220(%rbp)
   2adde:	call   504a0 <JS_DeleteProperty>
   2ade3:	mov    -0x220(%rbp),%r9d
   2adea:	mov    %eax,%ecx
   2adec:	cmp    $0xf2,%r9d
   2adf3:	jg     2e620 <JS_CallInternal+0x7d50>
   2adf9:	test   %ecx,%ecx
   2adfb:	js     2fcfd <JS_CallInternal+0x942d>
   2ae01:	cmpl   $0xfffffff6,-0x1f0(%rbp)
   2ae08:	jbe    2ae1f <JS_CallInternal+0x454f>
   2ae0a:	mov    -0x4(%r12),%eax
   2ae0f:	sub    $0x1,%eax
   2ae12:	mov    %eax,-0x4(%r12)
   2ae17:	test   %eax,%eax
   2ae19:	jle    2fcd9 <JS_CallInternal+0x9409>
   2ae1f:	cmpl   $0xfffffff6,-0x210(%rbp)
   2ae26:	jbe    2ae46 <JS_CallInternal+0x4576>
   2ae28:	mov    -0x230(%rbp),%rdx
   2ae2f:	mov    -0x4(%rdx),%eax
   2ae32:	mov    %eax,-0x1f0(%rbp)
   2ae38:	sub    $0x1,%eax
   2ae3b:	mov    %eax,-0x4(%rdx)
   2ae3e:	test   %eax,%eax
   2ae40:	jle    2fada <JS_CallInternal+0x920a>
   2ae46:	xor    %eax,%eax
   2ae48:	test   %ecx,%ecx
   2ae4a:	movq   $0x1,-0x18(%rbx)
   2ae52:	setne  %al
   2ae55:	sub    $0x10,%rbx
   2ae59:	add    $0x1,%r13
   2ae5d:	mov    %rax,-0x10(%rbx)
   2ae61:	movzbl -0x1(%r13),%eax
   2ae66:	mov    %rax,%r12
   2ae69:	mov    (%r15,%rax,8),%rax
   2ae6d:	jmp    *%rax
   2ae6f:	endbr64
   2ae73:	mov    -0x8(%rbx),%r8
   2ae77:	mov    -0x10(%rbx),%rsi
   2ae7b:	mov    %r14,%rdi
   2ae7e:	mov    %r8,%rdx
   2ae81:	call   26360 <js_operator_typeof>
   2ae86:	mov    %eax,%r12d
   2ae89:	cmp    $0xfffffff6,%r8d
   2ae8d:	jbe    2aea0 <JS_CallInternal+0x45d0>
   2ae8f:	mov    -0x4(%rsi),%eax
   2ae92:	sub    $0x1,%eax
   2ae95:	mov    %eax,-0x4(%rsi)
   2ae98:	test   %eax,%eax
   2ae9a:	jle    2f03e <JS_CallInternal+0x876e>
   2aea0:	mov    %r12d,%esi
   2aea3:	mov    $0x1,%edx
   2aea8:	mov    %r14,%rdi
   2aeab:	add    $0x1,%r13
   2aeaf:	call   3d600 <__JS_AtomToValue>
   2aeb4:	mov    %rax,-0x10(%rbx)
   2aeb8:	mov    %rdx,-0x8(%rbx)
   2aebc:	movzbl -0x1(%r13),%eax
   2aec1:	mov    %rax,%r12
   2aec4:	mov    (%r15,%rax,8),%rax
   2aec8:	jmp    *%rax
   2aeca:	endbr64
   2aece:	mov    -0x160(%rbp),%rax
   2aed5:	mov    -0x18(%rbx),%r9
   2aed9:	mov    %r14,%rdi
   2aedc:	mov    -0x10(%rbx),%r12
   2aee0:	mov    -0x20(%rbx),%rsi
   2aee4:	mov    %r13,0x30(%rax)
   2aee8:	mov    -0x8(%rbx),%r8
   2aeec:	mov    %r9,%rdx
   2aeef:	mov    %r12,%rcx
   2aef2:	mov    %rsi,-0x220(%rbp)
   2aef9:	mov    %r8,-0x210(%rbp)
   2af00:	mov    %r9,-0x1f0(%rbp)
   2af07:	call   97c90 <JS_IsInstanceOf>
   2af0c:	test   %eax,%eax
   2af0e:	js     2ddc8 <JS_CallInternal+0x74f8>
   2af14:	mov    -0x1f0(%rbp),%r9
   2af1b:	mov    -0x210(%rbp),%r8
   2af22:	cmp    $0xfffffff6,%r9d
   2af26:	jbe    2af40 <JS_CallInternal+0x4670>
   2af28:	mov    -0x220(%rbp),%rsi
   2af2f:	mov    -0x4(%rsi),%ecx
   2af32:	lea    -0x1(%rcx),%edx
   2af35:	mov    %edx,-0x4(%rsi)
   2af38:	test   %edx,%edx
   2af3a:	jle    306e9 <JS_CallInternal+0x9e19>
   2af40:	cmp    $0xfffffff6,%r8d
   2af44:	jbe    2af5b <JS_CallInternal+0x468b>
   2af46:	mov    -0x4(%r12),%ecx
   2af4b:	lea    -0x1(%rcx),%edx
   2af4e:	mov    %edx,-0x4(%r12)
   2af53:	test   %edx,%edx
   2af55:	jle    306b4 <JS_CallInternal+0x9de4>
   2af5b:	test   %eax,%eax
   2af5d:	movq   $0x1,-0x18(%rbx)
   2af65:	setne  %al
   2af68:	sub    $0x10,%rbx
   2af6c:	add    $0x1,%r13
   2af70:	movzbl %al,%eax
   2af73:	mov    %rax,-0x10(%rbx)
   2af77:	movzbl -0x1(%r13),%eax
   2af7c:	mov    %rax,%r12
   2af7f:	mov    (%r15,%rax,8),%rax
   2af83:	jmp    *%rax
   2af85:	endbr64
   2af89:	mov    -0x160(%rbp),%rax
   2af90:	mov    -0x18(%rbx),%r9
   2af94:	mov    -0x10(%rbx),%r10
   2af98:	mov    -0x8(%rbx),%r12
   2af9c:	mov    %r13,0x30(%rax)
   2afa0:	mov    -0x20(%rbx),%rax
   2afa4:	mov    %rax,-0x1f0(%rbp)
   2afab:	cmp    $0xffffffff,%r9d
   2afaf:	jne    31804 <JS_CallInternal+0xaf34>
   2afb5:	cmp    $0xffffffff,%r12d
   2afb9:	je     2e2f4 <JS_CallInternal+0x7a24>
   2afbf:	mov    %r10,%rsi
   2afc2:	mov    %r12,%rdx
   2afc5:	mov    %r14,%rdi
   2afc8:	mov    %r9,-0x220(%rbp)
   2afcf:	mov    %r10,-0x210(%rbp)
   2afd6:	mov    %r12,-0x208(%rbp)
   2afdd:	call   48a30 <JS_ValueToAtom>
   2afe2:	mov    -0x210(%rbp),%r10
   2afe9:	mov    -0x208(%rbp),%r11
   2aff0:	test   %eax,%eax
   2aff2:	mov    -0x220(%rbp),%r9
   2aff9:	je     3077e <JS_CallInternal+0x9eae>
   2afff:	mov    -0x1f0(%rbp),%rcx
   2b006:	mov    0x18(%rcx),%rsi
   2b00a:	mov    %eax,%ecx
   2b00c:	mov    0x18(%rsi),%edx
   2b00f:	and    %edx,%ecx
   2b011:	mov    0x38(%rsi,%rcx,4),%ecx
   2b015:	test   %rcx,%rcx
   2b018:	je     308f9 <JS_CallInternal+0xa029>
   2b01e:	lea    0x3c(,%rdx,4),%rdx
   2b026:	lea    -0x8(%rdx,%rcx,8),%rcx
   2b02b:	add    %rsi,%rcx
   2b02e:	cmp    %eax,0x4(%rcx)
   2b031:	jne    308eb <JS_CallInternal+0xa01b>
   2b037:	mov    $0x1,%ecx
   2b03c:	cmp    $0xf2,%eax
   2b041:	jg     2ea6b <JS_CallInternal+0x819b>
   2b047:	cmp    $0xfffffff6,%r9d
   2b04b:	jbe    2b06b <JS_CallInternal+0x479b>
   2b04d:	mov    -0x1f0(%rbp),%rsi
   2b054:	mov    -0x4(%rsi),%eax
   2b057:	mov    %eax,-0x210(%rbp)
   2b05d:	sub    $0x1,%eax
   2b060:	mov    %eax,-0x4(%rsi)
   2b063:	test   %eax,%eax
   2b065:	jle    2efe8 <JS_CallInternal+0x8718>
   2b06b:	cmp    $0xfffffff6,%r12d
   2b06f:	jbe    2b084 <JS_CallInternal+0x47b4>
   2b071:	mov    -0x4(%r10),%eax
   2b075:	sub    $0x1,%eax
   2b078:	mov    %eax,-0x4(%r10)
   2b07c:	test   %eax,%eax
   2b07e:	jle    2f01c <JS_CallInternal+0x874c>
   2b084:	mov    %rcx,-0x20(%rbx)
   2b088:	add    $0x1,%r13
   2b08c:	sub    $0x10,%rbx
   2b090:	movq   $0x1,-0x8(%rbx)
   2b098:	movzbl -0x1(%r13),%eax
   2b09d:	mov    %rax,%r12
   2b0a0:	mov    (%r15,%rax,8),%rax
   2b0a4:	jmp    *%rax
   2b0a6:	endbr64
   2b0aa:	mov    -0x160(%rbp),%rax
   2b0b1:	mov    -0x8(%rbx),%r12
   2b0b5:	mov    %r13,0x30(%rax)
   2b0b9:	mov    -0x20(%rbx),%rax
   2b0bd:	mov    %rax,-0x210(%rbp)
   2b0c4:	mov    -0x18(%rbx),%rax
   2b0c8:	mov    %rax,-0x1f0(%rbp)
   2b0cf:	mov    -0x10(%rbx),%rax
   2b0d3:	mov    %rax,-0x220(%rbp)
   2b0da:	cmp    $0xffffffff,%r12d
   2b0de:	jne    30c71 <JS_CallInternal+0xa3a1>
   2b0e4:	mov    -0x210(%rbp),%rsi
   2b0eb:	mov    -0x1f0(%rbp),%rdx
   2b0f2:	mov    %r14,%rdi
   2b0f5:	call   48a30 <JS_ValueToAtom>
   2b0fa:	mov    %eax,%ecx
   2b0fc:	test   %eax,%eax
   2b0fe:	je     30260 <JS_CallInternal+0x9990>
   2b104:	mov    -0x220(%rbp),%rsi
   2b10b:	mov    %r12,%rdx
   2b10e:	mov    %r14,%rdi
   2b111:	mov    %eax,-0x230(%rbp)
   2b117:	call   72840 <JS_HasProperty>
   2b11c:	mov    -0x230(%rbp),%ecx
   2b122:	mov    %eax,%r8d
   2b125:	cmp    $0xf2,%ecx
   2b12b:	jg     2e7c0 <JS_CallInternal+0x7ef0>
   2b131:	test   %r8d,%r8d
   2b134:	js     30cd1 <JS_CallInternal+0xa401>
   2b13a:	cmpl   $0xfffffff6,-0x1f0(%rbp)
   2b141:	jbe    2b161 <JS_CallInternal+0x4891>
   2b143:	mov    -0x210(%rbp),%rcx
   2b14a:	mov    -0x4(%rcx),%eax
   2b14d:	mov    %eax,-0x230(%rbp)
   2b153:	sub    $0x1,%eax
   2b156:	mov    %eax,-0x4(%rcx)
   2b159:	test   %eax,%eax
   2b15b:	jle    30268 <JS_CallInternal+0x9998>
   2b161:	cmp    $0xfffffff6,%r12d
   2b165:	jbe    2b185 <JS_CallInternal+0x48b5>
   2b167:	mov    -0x220(%rbp),%rcx
   2b16e:	mov    -0x4(%rcx),%eax
   2b171:	mov    %eax,-0x1f0(%rbp)
   2b177:	sub    $0x1,%eax
   2b17a:	mov    %eax,-0x4(%rcx)
   2b17d:	test   %eax,%eax
   2b17f:	jle    2f929 <JS_CallInternal+0x9059>
   2b185:	xor    %eax,%eax
   2b187:	test   %r8d,%r8d
   2b18a:	movq   $0x1,-0x18(%rbx)
   2b192:	setne  %al
   2b195:	sub    $0x10,%rbx
   2b199:	add    $0x1,%r13
   2b19d:	mov    %rax,-0x10(%rbx)
   2b1a1:	movzbl -0x1(%r13),%eax
   2b1a6:	mov    %rax,%r12
   2b1a9:	mov    (%r15,%rax,8),%rax
   2b1ad:	jmp    *%rax
   2b1af:	endbr64
   2b1b3:	mov    -0x18(%rbx),%r12
   2b1b7:	mov    -0x20(%rbx),%rdx
   2b1bb:	mov    -0x10(%rbx),%r10
   2b1bf:	mov    -0x8(%rbx),%r8
   2b1c3:	test   %r12d,%r12d
   2b1c6:	jne    2fe22 <JS_CallInternal+0x9552>
   2b1cc:	test   %r8d,%r8d
   2b1cf:	jne    2dcd8 <JS_CallInternal+0x7408>
   2b1d5:	xor    %eax,%eax
   2b1d7:	cmp    %r10d,%edx
   2b1da:	setne  %al
   2b1dd:	mov    %rax,-0x20(%rbx)
   2b1e1:	add    $0x1,%r13
   2b1e5:	sub    $0x10,%rbx
   2b1e9:	movq   $0x1,-0x8(%rbx)
   2b1f1:	movzbl -0x1(%r13),%eax
   2b1f6:	mov    %rax,%r12
   2b1f9:	mov    (%r15,%rax,8),%rax
   2b1fd:	jmp    *%rax
   2b1ff:	endbr64
   2b203:	mov    -0x18(%rbx),%rdx
   2b207:	mov    -0x20(%rbx),%rdi
   2b20b:	mov    -0x10(%rbx),%r10
   2b20f:	mov    -0x8(%rbx),%r8
   2b213:	test   %edx,%edx
   2b215:	jne    2f4f6 <JS_CallInternal+0x8c26>
   2b21b:	test   %r8d,%r8d
   2b21e:	jne    2dbf7 <JS_CallInternal+0x7327>
   2b224:	xor    %r12d,%r12d
   2b227:	cmp    %r10d,%edi
   2b22a:	sete   %r12b
   2b22e:	mov    %r12,-0x20(%rbx)
   2b232:	add    $0x1,%r13
   2b236:	sub    $0x10,%rbx
   2b23a:	movq   $0x1,-0x8(%rbx)
   2b242:	movzbl -0x1(%r13),%eax
   2b247:	mov    %rax,%r12
   2b24a:	mov    (%r15,%rax,8),%rax
   2b24e:	jmp    *%rax
   2b250:	endbr64
   2b254:	mov    -0x8(%rbx),%rdx
   2b258:	mov    -0x10(%rbx),%rax
   2b25c:	cmp    $0xfffffff6,%edx
   2b25f:	jbe    2b265 <JS_CallInternal+0x4995>
   2b261:	addl   $0x1,-0x4(%rax)
   2b265:	mov    %rax,(%rbx)
   2b268:	add    $0x1,%r13
   2b26c:	add    $0x10,%rbx
   2b270:	mov    %rdx,-0x8(%rbx)
   2b274:	movzbl -0x1(%r13),%eax
   2b279:	mov    %rax,%r12
   2b27c:	mov    (%r15,%rax,8),%rax
   2b280:	jmp    *%rax
   2b282:	endbr64
   2b286:	mov    -0x28(%rbx),%rax
   2b28a:	mov    -0x30(%rbx),%rcx
   2b28e:	cmp    $0xfffffff6,%eax
   2b291:	jbe    2b2a4 <JS_CallInternal+0x49d4>
   2b293:	mov    -0x4(%rcx),%edx
   2b296:	sub    $0x1,%edx
   2b299:	mov    %edx,-0x4(%rcx)
   2b29c:	test   %edx,%edx
   2b29e:	jle    2efd4 <JS_CallInternal+0x8704>
   2b2a4:	movdqu -0x20(%rbx),%xmm0
   2b2a9:	add    $0x1,%r13
   2b2ad:	sub    $0x10,%rbx
   2b2b1:	movups %xmm0,-0x20(%rbx)
   2b2b5:	movdqu (%rbx),%xmm0
   2b2b9:	movups %xmm0,-0x10(%rbx)
   2b2bd:	movzbl -0x1(%r13),%eax
   2b2c2:	mov    %rax,%r12
   2b2c5:	mov    (%r15,%rax,8),%rax
   2b2c9:	jmp    *%rax
   2b2cb:	endbr64
   2b2cf:	mov    -0x18(%rbx),%r11
   2b2d3:	mov    0x0(%r13),%ecx
   2b2d7:	lea    0x4(%r13),%r10
   2b2db:	mov    -0x20(%rbx),%r12
   2b2df:	cmp    $0xffffffff,%r11d
   2b2e3:	jne    2e02e <JS_CallInternal+0x775e>
   2b2e9:	mov    0x18(%r12),%rsi
   2b2ee:	mov    0x18(%rsi),%eax
   2b2f1:	mov    %eax,%edx
   2b2f3:	and    %ecx,%edx
   2b2f5:	mov    0x38(%rsi,%rdx,4),%edx
   2b2f9:	test   %rdx,%rdx
   2b2fc:	je     2e02e <JS_CallInternal+0x775e>
   2b302:	lea    0x3c(,%rax,4),%rdi
   2b30a:	sub    $0x1,%rdx
   2b30e:	lea    (%rdi,%rdx,8),%rax
   2b312:	add    %rsi,%rax
   2b315:	cmp    %ecx,0x4(%rax)
   2b318:	jne    2e020 <JS_CallInternal+0x7750>
   2b31e:	movzbl 0x3(%rax),%eax
   2b322:	mov    0x20(%r12),%rsi
   2b327:	shr    $0x2,%al
   2b32a:	and    $0x3a,%eax
   2b32d:	cmp    $0x2,%al
   2b32f:	jne    2e02e <JS_CallInternal+0x775e>
   2b335:	shl    $0x4,%rdx
   2b339:	movdqu -0x10(%rbx),%xmm0
   2b33e:	lea    (%rsi,%rdx,1),%rax
   2b342:	mov    0x8(%rax),%rdx
   2b346:	mov    (%rax),%rcx
   2b349:	movups %xmm0,(%rax)
   2b34c:	cmp    $0xfffffff6,%edx
   2b34f:	jbe    2b362 <JS_CallInternal+0x4a92>
   2b351:	mov    -0x4(%rcx),%eax
   2b354:	sub    $0x1,%eax
   2b357:	mov    %eax,-0x4(%rcx)
   2b35a:	test   %eax,%eax
   2b35c:	jle    307a5 <JS_CallInternal+0x9ed5>
   2b362:	cmp    $0xfffffff6,%r11d
   2b366:	jbe    2b37d <JS_CallInternal+0x4aad>
   2b368:	mov    -0x4(%r12),%eax
   2b36d:	sub    $0x1,%eax
   2b370:	mov    %eax,-0x4(%r12)
   2b375:	test   %eax,%eax
   2b377:	jle    305ad <JS_CallInternal+0x9cdd>
   2b37d:	sub    $0x20,%rbx
   2b381:	movzbl 0x4(%r13),%eax
   2b386:	add    $0x5,%r13
   2b38a:	mov    %rax,%r12
   2b38d:	mov    (%r15,%rax,8),%rax
   2b391:	jmp    *%rax
   2b393:	endbr64
   2b397:	mov    -0x8(%rbx),%rax
   2b39b:	mov    0x0(%r13),%ecx
   2b39f:	lea    0x4(%r13),%r10
   2b3a3:	mov    -0x10(%rbx),%r9
   2b3a7:	cmp    $0xffffffff,%eax
   2b3aa:	jne    2d946 <JS_CallInternal+0x7076>
   2b3b0:	mov    %r9,%r8
   2b3b3:	xchg   %ax,%ax
   2b3b5:	data16 cs nopw 0x0(%rax,%rax,1)
   2b3c0:	mov    0x18(%r8),%rdi
   2b3c4:	mov    0x18(%rdi),%esi
   2b3c7:	mov    %esi,%edx
   2b3c9:	and    %ecx,%edx
   2b3cb:	mov    0x38(%rdi,%rdx,4),%edx
   2b3cf:	test   %rdx,%rdx
   2b3d2:	je     2d2a7 <JS_CallInternal+0x69d7>
   2b3d8:	lea    0x3c(,%rsi,4),%r11
   2b3e0:	sub    $0x1,%rdx
   2b3e4:	lea    (%r11,%rdx,8),%rsi
   2b3e8:	add    %rdi,%rsi
   2b3eb:	cmp    0x4(%rsi),%ecx
   2b3ee:	jne    2d299 <JS_CallInternal+0x69c9>
   2b3f4:	mov    0x20(%r8),%rdi
   2b3f8:	cmpb   $0x3f,0x3(%rsi)
   2b3fc:	ja     2d946 <JS_CallInternal+0x7076>
   2b402:	shl    $0x4,%rdx
   2b406:	add    %rdx,%rdi
   2b409:	mov    0x8(%rdi),%rax
   2b40d:	mov    (%rdi),%r12
   2b410:	cmp    $0xfffffff6,%eax
   2b413:	jbe    2b41b <JS_CallInternal+0x4b4b>
   2b415:	addl   $0x1,-0x4(%r12)
   2b41b:	mov    -0x8(%rbx),%rsi
   2b41f:	cmp    $0xfffffff6,%esi
   2b422:	jbe    2b439 <JS_CallInternal+0x4b69>
   2b424:	mov    -0x10(%rbx),%rcx
   2b428:	mov    -0x4(%rcx),%edx
   2b42b:	sub    $0x1,%edx
   2b42e:	mov    %edx,-0x4(%rcx)
   2b431:	test   %edx,%edx
   2b433:	jle    2f2bb <JS_CallInternal+0x89eb>
   2b439:	mov    %r12,-0x10(%rbx)
   2b43d:	add    $0x5,%r13
   2b441:	mov    %rax,-0x8(%rbx)
   2b445:	movzbl -0x1(%r13),%eax
   2b44a:	mov    %rax,%r12
   2b44d:	mov    (%r15,%rax,8),%rax
   2b451:	jmp    *%rax
   2b453:	endbr64
   2b457:	mov    0x0(%r13),%esi
   2b45b:	mov    -0x10(%rbx),%rax
   2b45f:	lea    0x4(%r13),%r10
   2b463:	add    %r13,%rsi
   2b466:	cmpl   $0xffffffff,-0x8(%rbx)
   2b46a:	jne    2b477 <JS_CallInternal+0x4ba7>
   2b46c:	cmpw   $0x1,0x12(%rax)
   2b471:	je     2e5b6 <JS_CallInternal+0x7ce6>
   2b477:	mov    -0x160(%rbp),%rcx
   2b47e:	mov    %r10,%r8
   2b481:	mov    %rbx,%rdx
   2b484:	mov    %r14,%rdi
   2b487:	mov    $0x1,%r9d
   2b48d:	mov    %r10,-0x1f0(%rbp)
   2b494:	call   89260 <rdi_read_miss>
   2b499:	mov    -0x1f0(%rbp),%r10
   2b4a0:	cmp    $0x6,%edx
   2b4a3:	je     27000 <JS_CallInternal+0x730>
   2b4a9:	mov    %rax,(%rbx)
   2b4ac:	add    $0x5,%r13
   2b4b0:	add    $0x10,%rbx
   2b4b4:	mov    %rdx,-0x8(%rbx)
   2b4b8:	movzbl -0x1(%r13),%eax
   2b4bd:	mov    %rax,%r12
   2b4c0:	mov    (%r15,%rax,8),%rax
   2b4c4:	jmp    *%rax
   2b4c6:	endbr64
   2b4ca:	mov    0x0(%r13),%esi
   2b4ce:	mov    -0x10(%rbx),%rax
   2b4d2:	lea    0x4(%r13),%r10
   2b4d6:	add    %r13,%rsi
   2b4d9:	cmpl   $0xffffffff,-0x8(%rbx)
   2b4dd:	jne    2b4ea <JS_CallInternal+0x4c1a>
   2b4df:	cmpw   $0x1,0x12(%rax)
   2b4e4:	je     2e659 <JS_CallInternal+0x7d89>
   2b4ea:	mov    -0x160(%rbp),%rcx
   2b4f1:	xor    %r9d,%r9d
   2b4f4:	mov    %r10,%r8
   2b4f7:	mov    %rbx,%rdx
   2b4fa:	mov    %r14,%rdi
   2b4fd:	mov    %r10,-0x1f0(%rbp)
   2b504:	call   89260 <rdi_read_miss>
   2b509:	mov    -0x1f0(%rbp),%r10
   2b510:	cmp    $0x6,%edx
   2b513:	mov    %rdx,%r12
   2b516:	je     27000 <JS_CallInternal+0x730>
   2b51c:	mov    -0x8(%rbx),%rsi
   2b520:	cmp    $0xfffffff6,%esi
   2b523:	jbe    2b53a <JS_CallInternal+0x4c6a>
   2b525:	mov    -0x10(%rbx),%rcx
   2b529:	mov    -0x4(%rcx),%edx
   2b52c:	sub    $0x1,%edx
   2b52f:	mov    %edx,-0x4(%rcx)
   2b532:	test   %edx,%edx
   2b534:	jle    2f7d1 <JS_CallInternal+0x8f01>
   2b53a:	mov    %r12,-0x8(%rbx)
   2b53e:	add    $0x5,%r13
   2b542:	mov    %rax,-0x10(%rbx)
   2b546:	movzbl -0x1(%r13),%eax
   2b54b:	mov    %rax,%r12
   2b54e:	mov    (%r15,%rax,8),%rax
   2b552:	jmp    *%rax
   2b554:	endbr64
   2b558:	mov    -0x8(%rbx),%rax
   2b55c:	mov    -0x10(%rbx),%rdx
   2b560:	cmp    $0x3,%eax
   2b563:	ja     2dfe3 <JS_CallInternal+0x7713>
   2b569:	xor    %eax,%eax
   2b56b:	test   %edx,%edx
   2b56d:	setne  %al
   2b570:	test   %eax,%eax
   2b572:	movq   $0x1,-0x8(%rbx)
   2b57a:	sete   %al
   2b57d:	add    $0x1,%r13
   2b581:	movzbl %al,%eax
   2b584:	mov    %rax,-0x10(%rbx)
   2b588:	movzbl -0x1(%r13),%eax
   2b58d:	mov    %rax,%r12
   2b590:	mov    (%r15,%rax,8),%rax
   2b594:	jmp    *%rax
   2b596:	endbr64
   2b59a:	mov    -0x8(%rbx),%rcx
   2b59e:	mov    -0x10(%rbx),%rdi
   2b5a2:	cmp    $0xffffffff,%ecx
   2b5a5:	jne    2d8f6 <JS_CallInternal+0x7026>
   2b5ab:	mov    %rdi,%rsi
   2b5ae:	xchg   %ax,%ax
   2b5b0:	mov    0x18(%rsi),%r8
   2b5b4:	mov    0x18(%r8),%edx
   2b5b8:	mov    %edx,%eax
   2b5ba:	and    $0x32,%eax
   2b5bd:	mov    0x38(%r8,%rax,4),%eax
   2b5c2:	test   %rax,%rax
   2b5c5:	je     2d243 <JS_CallInternal+0x6973>
   2b5cb:	lea    0x3c(,%rdx,4),%r9
   2b5d3:	sub    $0x1,%rax
   2b5d7:	lea    (%r9,%rax,8),%rdx
   2b5db:	add    %r8,%rdx
   2b5de:	cmpl   $0x32,0x4(%rdx)
   2b5e2:	jne    2d236 <JS_CallInternal+0x6966>
   2b5e8:	mov    0x20(%rsi),%rsi
   2b5ec:	cmpb   $0x3f,0x3(%rdx)
   2b5f0:	ja     2d8f6 <JS_CallInternal+0x7026>
   2b5f6:	shl    $0x4,%rax
   2b5fa:	add    %rax,%rsi
   2b5fd:	mov    0x8(%rsi),%rax
   2b601:	mov    (%rsi),%r12
   2b604:	cmp    $0xfffffff6,%eax
   2b607:	jbe    2b60f <JS_CallInternal+0x4d3f>
   2b609:	addl   $0x1,-0x4(%r12)
   2b60f:	mov    -0x8(%rbx),%rsi
   2b613:	cmp    $0xfffffff6,%esi
   2b616:	jbe    2b62d <JS_CallInternal+0x4d5d>
   2b618:	mov    -0x10(%rbx),%rcx
   2b61c:	mov    -0x4(%rcx),%edx
   2b61f:	sub    $0x1,%edx
   2b622:	mov    %edx,-0x4(%rcx)
   2b625:	test   %edx,%edx
   2b627:	jle    2f299 <JS_CallInternal+0x89c9>
   2b62d:	mov    %r12,-0x10(%rbx)
   2b631:	add    $0x1,%r13
   2b635:	mov    %rax,-0x8(%rbx)
   2b639:	movzbl -0x1(%r13),%eax
   2b63e:	mov    %rax,%r12
   2b641:	mov    (%r15,%rax,8),%rax
   2b645:	jmp    *%rax
   2b647:	endbr64
   2b64b:	mov    0x0(%r13),%eax
   2b64f:	mov    -0x18(%rbx),%r11
   2b653:	lea    0x4(%r13),%r10
   2b657:	mov    -0x20(%rbx),%r12
   2b65b:	add    %r13,%rax
   2b65e:	cmp    $0xffffffff,%r11d
   2b662:	jne    2b671 <JS_CallInternal+0x4da1>
   2b664:	cmpw   $0x1,0x12(%r12)
   2b66b:	je     2ece2 <JS_CallInternal+0x8412>
   2b671:	sub    $0x8,%rsp
   2b675:	mov    -0x10(%rbx),%r8
   2b679:	mov    -0x8(%rbx),%r9
   2b67d:	mov    %r11,%rdx
   2b680:	mov    -0x160(%rbp),%rcx
   2b687:	mov    %r10,-0x210(%rbp)
   2b68e:	mov    %r12,%rsi
   2b691:	mov    %r14,%rdi
   2b694:	mov    %r11,-0x1f0(%rbp)
   2b69b:	mov    %r10,0x30(%rcx)
   2b69f:	mov    0xc(%rax),%ecx
   2b6a2:	push   $0x8000
   2b6a7:	push   %r11
   2b6a9:	push   %r12
   2b6ab:	call   32770 <JS_SetPropertyInternal>
   2b6b0:	mov    -0x1f0(%rbp),%r11
   2b6b7:	add    $0x20,%rsp
   2b6bb:	mov    -0x210(%rbp),%r10
   2b6c2:	mov    %eax,%ecx
   2b6c4:	cmp    $0xfffffff6,%r11d
   2b6c8:	jbe    2b6df <JS_CallInternal+0x4e0f>
   2b6ca:	mov    -0x4(%r12),%eax
   2b6cf:	sub    $0x1,%eax
   2b6d2:	mov    %eax,-0x4(%r12)
   2b6d7:	test   %eax,%eax
   2b6d9:	jle    2efa6 <JS_CallInternal+0x86d6>
   2b6df:	sub    $0x20,%rbx
   2b6e3:	test   %ecx,%ecx
   2b6e5:	js     27000 <JS_CallInternal+0x730>
   2b6eb:	movzbl 0x4(%r13),%eax
   2b6f0:	add    $0x5,%r13
   2b6f4:	mov    %rax,%r12
   2b6f7:	mov    (%r15,%rax,8),%rax
   2b6fb:	jmp    *%rax
   2b6fd:	endbr64
   2b701:	mov    -0x8(%rbx),%rax
   2b705:	mov    0x0(%r13),%ecx
   2b709:	lea    0x4(%r13),%r10
   2b70d:	mov    -0x10(%rbx),%r9
   2b711:	cmp    $0xffffffff,%eax
   2b714:	jne    2d8a4 <JS_CallInternal+0x6fd4>
   2b71a:	mov    %r9,%r8
   2b71d:	nopl   (%rax)
   2b720:	mov    0x18(%r8),%rdi
   2b724:	mov    0x18(%rdi),%esi
   2b727:	mov    %esi,%edx
   2b729:	and    %ecx,%edx
   2b72b:	mov    0x38(%rdi,%rdx,4),%edx
   2b72f:	test   %rdx,%rdx
   2b732:	je     2d275 <JS_CallInternal+0x69a5>
   2b738:	lea    0x3c(,%rsi,4),%r11
   2b740:	sub    $0x1,%rdx
   2b744:	lea    (%r11,%rdx,8),%rsi
   2b748:	add    %rdi,%rsi
   2b74b:	cmp    %ecx,0x4(%rsi)
   2b74e:	jne    2d267 <JS_CallInternal+0x6997>
   2b754:	mov    0x20(%r8),%rdi
   2b758:	cmpb   $0x3f,0x3(%rsi)
   2b75c:	ja     2d8a4 <JS_CallInternal+0x6fd4>
   2b762:	shl    $0x4,%rdx
   2b766:	add    %rdx,%rdi
   2b769:	mov    0x8(%rdi),%rdx
   2b76d:	mov    (%rdi),%rax
   2b770:	cmp    $0xfffffff6,%edx
   2b773:	jbe    2b779 <JS_CallInternal+0x4ea9>
   2b775:	addl   $0x1,-0x4(%rax)
   2b779:	mov    %rax,(%rbx)
   2b77c:	add    $0x5,%r13
   2b780:	add    $0x10,%rbx
   2b784:	mov    %rdx,-0x8(%rbx)
   2b788:	movzbl -0x1(%r13),%eax
   2b78d:	mov    %rax,%r12
   2b790:	mov    (%r15,%rax,8),%rax
   2b794:	jmp    *%rax
   2b796:	endbr64
   2b79a:	mov    -0x8(%rbx),%rdx
   2b79e:	mov    -0x10(%rbx),%rax
   2b7a2:	lea    0x1(%r13),%r10
   2b7a6:	cmp    $0x3,%edx
   2b7a9:	ja     2e481 <JS_CallInternal+0x7bb1>
   2b7af:	sub    $0x10,%rbx
   2b7b3:	test   %eax,%eax
   2b7b5:	je     2b7c4 <JS_CallInternal+0x4ef4>
   2b7b7:	movsbl 0x0(%r13),%eax
   2b7bc:	sub    $0x1,%eax
   2b7bf:	cltq
   2b7c1:	add    %rax,%r10
   2b7c4:	mov    0x1a8(%r14),%eax
   2b7cb:	sub    $0x1,%eax
   2b7ce:	mov    %eax,0x1a8(%r14)
   2b7d5:	test   %eax,%eax
   2b7d7:	jle    2ffd0 <JS_CallInternal+0x9700>
   2b7dd:	movzbl (%r10),%eax
   2b7e1:	lea    0x1(%r10),%r13
   2b7e5:	mov    %rax,%r12
   2b7e8:	jmp    *(%r15,%rax,8)
   2b7ec:	endbr64
   2b7f0:	mov    -0x8(%rbx),%rdx
   2b7f4:	mov    -0x10(%rbx),%rax
   2b7f8:	lea    0x4(%r13),%r10
   2b7fc:	cmp    $0x3,%edx
   2b7ff:	ja     2e463 <JS_CallInternal+0x7b93>
   2b805:	sub    $0x10,%rbx
   2b809:	test   %eax,%eax
   2b80b:	jne    2b819 <JS_CallInternal+0x4f49>
   2b80d:	mov    0x0(%r13),%eax
   2b811:	sub    $0x4,%eax
   2b814:	cltq
   2b816:	add    %rax,%r10
   2b819:	mov    0x1a8(%r14),%eax
   2b820:	sub    $0x1,%eax
   2b823:	mov    %eax,0x1a8(%r14)
   2b82a:	test   %eax,%eax
   2b82c:	jle    2f425 <JS_CallInternal+0x8b55>
   2b832:	movzbl (%r10),%eax
   2b836:	lea    0x1(%r10),%r13
   2b83a:	mov    %rax,%r12
   2b83d:	jmp    *(%r15,%rax,8)
   2b841:	endbr64
   2b845:	mov    -0x164(%rbp),%ecx
   2b84b:	movzwl 0x0(%r13),%eax
   2b850:	lea    0x2(%r13),%r10
   2b854:	mov    %r14,%rdi
   2b857:	mov    %r10,-0x1f0(%rbp)
   2b85e:	cmp    %ecx,%eax
   2b860:	cmovg  %ecx,%eax
   2b863:	sub    %eax,%ecx
   2b865:	movslq %eax,%rdx
   2b868:	shl    $0x4,%rdx
   2b86c:	mov    %ecx,%esi
   2b86e:	add    -0x178(%rbp),%rdx
   2b875:	call   4f050 <js_create_array>
   2b87a:	mov    -0x1f0(%rbp),%r10
   2b881:	mov    %rdx,0x8(%rbx)
   2b885:	cmpl   $0x6,0x8(%rbx)
   2b889:	mov    %rax,(%rbx)
   2b88c:	je     2f588 <JS_CallInternal+0x8cb8>
   2b892:	movzbl 0x2(%r13),%eax
   2b897:	add    $0x10,%rbx
   2b89b:	add    $0x3,%r13
   2b89f:	mov    %rax,%r12
   2b8a2:	mov    (%r15,%rax,8),%rax
   2b8a6:	jmp    *%rax
   2b8a8:	endbr64
   2b8ac:	mov    -0x8(%rbx),%edx
   2b8af:	mov    -0x10(%rbx),%rax
   2b8b3:	test   %edx,%edx
   2b8b5:	jne    2dd9c <JS_CallInternal+0x74cc>
   2b8bb:	cmp    $0x7fffffff,%eax
   2b8c0:	je     2dd9c <JS_CallInternal+0x74cc>
   2b8c6:	add    $0x1,%eax
   2b8c9:	movq   $0x0,-0x8(%rbx)
   2b8d1:	mov    %rax,-0x10(%rbx)
   2b8d5:	movzbl 0x0(%r13),%eax
   2b8da:	add    $0x1,%r13
   2b8de:	mov    %rax,%r12
   2b8e1:	mov    (%r15,%rax,8),%rax
   2b8e5:	jmp    *%rax
   2b8e7:	endbr64
   2b8eb:	mov    -0x18(%rbx),%rdx
   2b8ef:	mov    -0x20(%rbx),%rax
   2b8f3:	cmp    $0xfffffff6,%edx
   2b8f6:	jbe    2b8fc <JS_CallInternal+0x502c>
   2b8f8:	addl   $0x1,-0x4(%rax)
   2b8fc:	mov    %rdx,0x8(%rbx)
   2b900:	mov    -0x8(%rbx),%rdx
   2b904:	mov    %rax,(%rbx)
   2b907:	mov    -0x10(%rbx),%rax
   2b90b:	cmp    $0xfffffff6,%edx
   2b90e:	jbe    2b914 <JS_CallInternal+0x5044>
   2b910:	addl   $0x1,-0x4(%rax)
   2b914:	mov    %rax,0x10(%rbx)
   2b918:	add    $0x1,%r13
   2b91c:	add    $0x20,%rbx
   2b920:	mov    %rdx,-0x8(%rbx)
   2b924:	movzbl -0x1(%r13),%eax
   2b929:	mov    %rax,%r12
   2b92c:	mov    (%r15,%rax,8),%rax
   2b930:	jmp    *%rax
   2b932:	endbr64
   2b936:	mov    -0x160(%rbp),%rax
   2b93d:	movzbl 0x0(%r13),%ecx
   2b942:	lea    0x1(%r13),%r10
   2b946:	movl   $0x1,-0x134(%rbp)
   2b950:	mov    %r10,0x30(%rax)
   2b954:	mov    $0xfffffffd,%eax
   2b959:	sub    %ecx,%eax
   2b95b:	cltq
   2b95d:	shl    $0x4,%rax
   2b961:	lea    (%rbx,%rax,1),%r12
   2b965:	mov    0x8(%r12),%rdx
   2b96a:	cmp    $0x3,%edx
   2b96d:	je     2f6d2 <JS_CallInternal+0x8e02>
   2b973:	mov    $0xfffffffe,%eax
   2b978:	mov    (%r12),%rsi
   2b97c:	mov    %r14,%rdi
   2b97f:	lea    -0x134(%rbp),%r9
   2b986:	sub    %ecx,%eax
   2b988:	mov    %r10,-0x1f0(%rbp)
   2b98f:	cltq
   2b991:	shl    $0x4,%rax
   2b995:	add    %rbx,%rax
   2b998:	mov    (%rax),%rcx
   2b99b:	mov    0x8(%rax),%r8
   2b99f:	call   a4ee0 <JS_IteratorNext.constprop.0>
   2b9a4:	mov    -0x1f0(%rbp),%r10
   2b9ab:	mov    %rax,%rcx
   2b9ae:	cmp    $0x6,%edx
   2b9b1:	mov    %rdx,%rax
   2b9b4:	mov    %rdx,%rsi
   2b9b7:	mov    %rcx,%rdi
   2b9ba:	je     2f648 <JS_CallInternal+0x8d78>
   2b9c0:	mov    -0x134(%rbp),%r8d
   2b9c7:	xor    %edx,%edx
   2b9c9:	test   %r8d,%r8d
   2b9cc:	jne    2eba0 <JS_CallInternal+0x82d0>
   2b9d2:	mov    %rdi,(%rbx)
   2b9d5:	add    $0x2,%r13
   2b9d9:	add    $0x20,%rbx
   2b9dd:	mov    %rsi,-0x18(%rbx)
   2b9e1:	mov    %rdx,-0x10(%rbx)
   2b9e5:	movq   $0x1,-0x8(%rbx)
   2b9ed:	movzbl -0x1(%r13),%eax
   2b9f2:	mov    %rax,%r12
   2b9f5:	mov    (%r15,%rax,8),%rax
   2b9f9:	jmp    *%rax
   2b9fb:	endbr64
   2b9ff:	mov    -0x160(%rbp),%rax
   2ba06:	xor    %edx,%edx
   2ba08:	mov    %rbx,%rsi
   2ba0b:	mov    %r14,%rdi
   2ba0e:	mov    %r13,0x30(%rax)
   2ba12:	call   a3770 <js_for_of_start>
   2ba17:	test   %eax,%eax
   2ba19:	jne    30fc6 <JS_CallInternal+0xa6f6>
   2ba1f:	movq   $0x0,0x10(%rbx)
   2ba27:	add    $0x1,%r13
   2ba2b:	add    $0x20,%rbx
   2ba2f:	movq   $0x5,-0x8(%rbx)
   2ba37:	movzbl -0x1(%r13),%eax
   2ba3c:	mov    %rax,%r12
   2ba3f:	mov    (%r15,%rax,8),%rax
   2ba43:	jmp    *%rax
   2ba45:	endbr64
   2ba49:	mov    -0x160(%rbp),%rax
   2ba50:	mov    %rbx,%rsi
   2ba53:	mov    %r14,%rdi
   2ba56:	mov    %r13,0x30(%rax)
   2ba5a:	call   87f60 <js_for_in_next>
   2ba5f:	test   %eax,%eax
   2ba61:	jne    31183 <JS_CallInternal+0xa8b3>
   2ba67:	movzbl 0x0(%r13),%eax
   2ba6c:	add    $0x20,%rbx
   2ba70:	add    $0x1,%r13
   2ba74:	mov    %rax,%r12
   2ba77:	mov    (%r15,%rax,8),%rax
   2ba7b:	jmp    *%rax
   2ba7d:	endbr64
   2ba81:	mov    -0x8(%rbx),%rax
   2ba85:	sub    $0x10,%rbx
   2ba89:	mov    (%rbx),%rcx
   2ba8c:	cmp    $0xfffffff6,%eax
   2ba8f:	jbe    2baa2 <JS_CallInternal+0x51d2>
   2ba91:	mov    -0x4(%rcx),%esi
   2ba94:	lea    -0x1(%rsi),%edx
   2ba97:	mov    %edx,-0x4(%rcx)
   2ba9a:	test   %edx,%edx
   2ba9c:	jle    2f3d1 <JS_CallInternal+0x8b01>
   2baa2:	movzbl 0x0(%r13),%eax
   2baa7:	add    $0x1,%r13
   2baab:	mov    %rax,%r12
   2baae:	mov    (%r15,%rax,8),%rax
   2bab2:	jmp    *%rax
   2bab4:	endbr64
   2bab8:	mov    -0x10(%rbx),%rsi
   2babc:	mov    -0x8(%rbx),%rdx
   2bac0:	mov    %r14,%rdi
   2bac3:	lea    -0x10(%rbx),%r12
   2bac7:	call   26360 <js_operator_typeof>
   2bacc:	cmp    $0x1b,%eax
   2bacf:	je     2bc46 <JS_CallInternal+0x5376>
   2bad5:	mov    0x8(%r12),%rdx
   2bada:	mov    (%r12),%rcx
   2bade:	cmp    $0xfffffff6,%edx
   2bae1:	jbe    2baf4 <JS_CallInternal+0x5224>
   2bae3:	mov    -0x4(%rcx),%eax
   2bae6:	sub    $0x1,%eax
   2bae9:	mov    %eax,-0x4(%rcx)
   2baec:	test   %eax,%eax
   2baee:	jle    2ddd0 <JS_CallInternal+0x7500>
   2baf4:	movq   $0x0,-0x10(%rbx)
   2bafc:	add    $0x1,%r13
   2bb00:	movq   $0x1,-0x8(%rbx)
   2bb08:	movzbl -0x1(%r13),%eax
   2bb0d:	mov    %rax,%r12
   2bb10:	mov    (%r15,%rax,8),%rax
   2bb14:	jmp    *%rax
   2bb16:	endbr64
   2bb1a:	mov    -0x18(%rbx),%rdx
   2bb1e:	mov    -0x20(%rbx),%rdi
   2bb22:	mov    -0x10(%rbx),%r8
   2bb26:	mov    -0x8(%rbx),%rcx
   2bb2a:	test   %edx,%edx
   2bb2c:	jne    2febf <JS_CallInternal+0x95ef>
   2bb32:	test   %ecx,%ecx
   2bb34:	jne    2dd06 <JS_CallInternal+0x7436>
   2bb3a:	xor    %r12d,%r12d
   2bb3d:	cmp    %r8d,%edi
   2bb40:	sete   %r12b
   2bb44:	xor    $0x1,%r12d
   2bb48:	movq   $0x1,-0x18(%rbx)
   2bb50:	movslq %r12d,%rax
   2bb53:	mov    %rax,-0x20(%rbx)
   2bb57:	movzbl 0x0(%r13),%eax
   2bb5c:	sub    $0x10,%rbx
   2bb60:	add    $0x1,%r13
   2bb64:	mov    %rax,%r12
   2bb67:	mov    (%r15,%rax,8),%rax
   2bb6b:	jmp    *%rax
   2bb6d:	endbr64
   2bb71:	mov    -0x18(%rbx),%rdx
   2bb75:	mov    -0x20(%rbx),%rdi
   2bb79:	mov    -0x10(%rbx),%r8
   2bb7d:	mov    -0x8(%rbx),%r12
   2bb81:	test   %edx,%edx
   2bb83:	jne    2f9d6 <JS_CallInternal+0x9106>
   2bb89:	test   %r12d,%r12d
   2bb8c:	jne    2dbcd <JS_CallInternal+0x72fd>
   2bb92:	xor    %ecx,%ecx
   2bb94:	cmp    %r8d,%edi
   2bb97:	sete   %cl
   2bb9a:	movslq %ecx,%rax
   2bb9d:	movq   $0x1,-0x18(%rbx)
   2bba5:	mov    %rax,-0x20(%rbx)
   2bba9:	movzbl 0x0(%r13),%eax
   2bbae:	sub    $0x10,%rbx
   2bbb2:	add    $0x1,%r13
   2bbb6:	mov    %rax,%r12
   2bbb9:	mov    (%r15,%rax,8),%rax
   2bbbd:	jmp    *%rax
   2bbbf:	endbr64
   2bbc3:	mov    -0x8(%rbx),%eax
   2bbc6:	sub    $0x2,%eax
   2bbc9:	cmp    $0x1,%eax
   2bbcc:	jbe    2bbe1 <JS_CallInternal+0x5311>
   2bbce:	lea    -0x10(%rbx),%r12
   2bbd2:	jmp    2bad5 <JS_CallInternal+0x5205>
   2bbd7:	endbr64
   2bbdb:	cmpl   $0x3,-0x8(%rbx)
   2bbdf:	jne    2bbce <JS_CallInternal+0x52fe>
   2bbe1:	movq   $0x1,-0x10(%rbx)
   2bbe9:	add    $0x1,%r13
   2bbed:	movq   $0x1,-0x8(%rbx)
   2bbf5:	movzbl -0x1(%r13),%eax
   2bbfa:	mov    %rax,%r12
   2bbfd:	mov    (%r15,%rax,8),%rax
   2bc01:	jmp    *%rax
   2bc03:	endbr64
   2bc07:	movzbl 0x0(%r13),%eax
   2bc0c:	add    $0x1,%r13
   2bc10:	mov    %rax,%r12
   2bc13:	mov    (%r15,%rax,8),%rax
   2bc17:	jmp    *%rax
   2bc19:	endbr64
   2bc1d:	cmpl   $0x2,-0x8(%rbx)
   2bc21:	jne    2bbce <JS_CallInternal+0x52fe>
   2bc23:	jmp    2bbe1 <JS_CallInternal+0x5311>
   2bc25:	endbr64
   2bc29:	mov    -0x10(%rbx),%rsi
   2bc2d:	mov    -0x8(%rbx),%rdx
   2bc31:	mov    %r14,%rdi
   2bc34:	lea    -0x10(%rbx),%r12
   2bc38:	call   26360 <js_operator_typeof>
   2bc3d:	cmp    $0x49,%eax
   2bc40:	jne    2bad5 <JS_CallInternal+0x5205>
   2bc46:	mov    0x8(%r12),%rax
   2bc4b:	mov    (%r12),%rdx
   2bc4f:	cmp    $0xfffffff6,%eax
   2bc52:	jbe    2bbe1 <JS_CallInternal+0x5311>
   2bc54:	mov    -0x4(%rdx),%ecx
   2bc57:	sub    $0x1,%ecx
   2bc5a:	mov    %ecx,-0x4(%rdx)
   2bc5d:	test   %ecx,%ecx
   2bc5f:	jg     2bbe1 <JS_CallInternal+0x5311>
   2bc61:	xchg   %rax,%rdx
   2bc63:	mov    0x10(%r14),%rdi
   2bc67:	mov    %rax,%rsi
   2bc6a:	call   1f4e0 <__JS_FreeValueRT>
   2bc6f:	jmp    2bbe1 <JS_CallInternal+0x5311>
   2bc74:	nopl   0x0(%rax)
   2bc78:	endbr64
   2bc7c:	movq   $0x0,-0x188(%rbp)
   2bc87:	movq   $0x1,-0x198(%rbp)
   2bc92:	jmp    27060 <JS_CallInternal+0x790>
   2bc97:	endbr64
   2bc9b:	movq   $0x0,-0x188(%rbp)
   2bca6:	movq   $0x0,-0x198(%rbp)
   2bcb1:	jmp    27060 <JS_CallInternal+0x790>
   2bcb6:	endbr64
   2bcba:	movq   $0x0,-0x188(%rbp)
   2bcc5:	movq   $0x3,-0x198(%rbp)
   2bcd0:	jmp    27060 <JS_CallInternal+0x790>
   2bcd5:	endbr64
   2bcd9:	movq   $0x3,-0x188(%rbp)
   2bce4:	movq   $0x0,-0x198(%rbp)
   2bcef:	jmp    27060 <JS_CallInternal+0x790>
   2bcf4:	endbr64
   2bcf8:	mov    -0x8(%rbx),%rdx
   2bcfc:	or     -0x18(%rbx),%edx
   2bcff:	mov    -0x20(%rbx),%rax
   2bd03:	mov    -0x10(%rbx),%rcx
   2bd07:	jne    304cb <JS_CallInternal+0x9bfb>
   2bd0d:	shr    %cl,%eax
   2bd0f:	test   %eax,%eax
   2bd11:	js     2dfd0 <JS_CallInternal+0x7700>
   2bd17:	movd   %eax,%xmm0
   2bd1b:	xor    %eax,%eax
   2bd1d:	mov    %rax,-0x18(%rbx)
   2bd21:	sub    $0x10,%rbx
   2bd25:	movsd  %xmm0,-0x10(%rbx)
   2bd2a:	movzbl 0x0(%r13),%eax
   2bd2f:	add    $0x1,%r13
   2bd33:	mov    %rax,%r12
   2bd36:	mov    (%r15,%rax,8),%rax
   2bd3a:	jmp    *%rax
   2bd3c:	endbr64
   2bd40:	mov    -0x8(%rbx),%rdx
   2bd44:	or     -0x18(%rbx),%edx
   2bd47:	mov    -0x20(%rbx),%rax
   2bd4b:	mov    -0x10(%rbx),%rcx
   2bd4f:	jne    30409 <JS_CallInternal+0x9b39>
   2bd55:	shl    %cl,%eax
   2bd57:	movq   $0x0,-0x18(%rbx)
   2bd5f:	sub    $0x10,%rbx
   2bd63:	mov    %rax,-0x10(%rbx)
   2bd67:	movzbl 0x0(%r13),%eax
   2bd6c:	add    $0x1,%r13
   2bd70:	mov    %rax,%r12
   2bd73:	mov    (%r15,%rax,8),%rax
   2bd77:	jmp    *%rax
   2bd79:	endbr64
   2bd7d:	mov    -0x8(%rbx),%r8d
   2bd81:	mov    -0x10(%rbx),%rax
   2bd85:	test   %r8d,%r8d
   2bd88:	jne    2dff5 <JS_CallInternal+0x7725>
   2bd8e:	not    %eax
   2bd90:	movq   $0x0,-0x8(%rbx)
   2bd98:	mov    %rax,-0x10(%rbx)
   2bd9c:	movzbl 0x0(%r13),%eax
   2bda1:	add    $0x1,%r13
   2bda5:	mov    %rax,%r12
   2bda8:	mov    (%r15,%rax,8),%rax
   2bdac:	jmp    *%rax
   2bdae:	endbr64
   2bdb2:	movzbl 0x0(%r13),%r12d
   2bdb7:	lea    0x1(%r13),%r10
   2bdbb:	shl    $0x4,%r12
   2bdbf:	add    -0x170(%rbp),%r12
   2bdc6:	mov    0x8(%r12),%rdx
   2bdcb:	mov    (%r12),%rax
   2bdcf:	test   %edx,%edx
   2bdd1:	jne    2d9fc <JS_CallInternal+0x712c>
   2bdd7:	cmp    $0x7fffffff,%eax
   2bddc:	je     2d9fc <JS_CallInternal+0x712c>
   2bde2:	movq   $0x0,0x8(%r12)
   2bdeb:	add    $0x1,%eax
   2bdee:	mov    %rax,(%r12)
   2bdf2:	movzbl 0x1(%r13),%eax
   2bdf7:	add    $0x2,%r13
   2bdfb:	mov    %rax,%r12
   2bdfe:	mov    (%r15,%rax,8),%rax
   2be02:	jmp    *%rax
   2be04:	endbr64
   2be08:	movzbl 0x0(%r13),%r12d
   2be0d:	lea    0x1(%r13),%r10
   2be11:	shl    $0x4,%r12
   2be15:	add    -0x170(%rbp),%r12
   2be1c:	mov    0x8(%r12),%rdx
   2be21:	mov    (%r12),%rax
   2be25:	test   %edx,%edx
   2be27:	jne    2da95 <JS_CallInternal+0x71c5>
   2be2d:	cmp    $0x80000000,%eax
   2be32:	je     2da95 <JS_CallInternal+0x71c5>
   2be38:	movq   $0x0,0x8(%r12)
   2be41:	sub    $0x1,%eax
   2be44:	mov    %rax,(%r12)
   2be48:	movzbl 0x1(%r13),%eax
   2be4d:	add    $0x2,%r13
   2be51:	mov    %rax,%r12
   2be54:	mov    (%r15,%rax,8),%rax
   2be58:	jmp    *%rax
   2be5a:	endbr64
   2be5e:	mov    -0x8(%rbx),%r10d
   2be62:	mov    -0x10(%rbx),%rax
   2be66:	test   %r10d,%r10d
   2be69:	jne    2de40 <JS_CallInternal+0x7570>
   2be6f:	cmp    $0x7fffffff,%eax
   2be74:	je     2de40 <JS_CallInternal+0x7570>
   2be7a:	add    $0x1,%eax
   2be7d:	movq   $0x0,0x8(%rbx)
   2be85:	mov    %rax,(%rbx)
   2be88:	movzbl 0x0(%r13),%eax
   2be8d:	add    $0x10,%rbx
   2be91:	add    $0x1,%r13
   2be95:	mov    %rax,%r12
   2be98:	mov    (%r15,%rax,8),%rax
   2be9c:	jmp    *%rax
   2be9e:	endbr64
   2bea2:	mov    -0x8(%rbx),%r9d
   2bea6:	mov    -0x10(%rbx),%rax
   2beaa:	test   %r9d,%r9d
   2bead:	jne    2de10 <JS_CallInternal+0x7540>
   2beb3:	cmp    $0x80000000,%eax
   2beb8:	je     2de10 <JS_CallInternal+0x7540>
   2bebe:	sub    $0x1,%eax
   2bec1:	movq   $0x0,0x8(%rbx)
   2bec9:	mov    %rax,(%rbx)
   2becc:	movzbl 0x0(%r13),%eax
   2bed1:	add    $0x10,%rbx
   2bed5:	add    $0x1,%r13
   2bed9:	mov    %rax,%r12
   2bedc:	mov    (%r15,%rax,8),%rax
   2bee0:	jmp    *%rax
   2bee2:	endbr64
   2bee6:	mov    -0x8(%rbx),%r11d
   2beea:	mov    -0x10(%rbx),%rax
   2beee:	test   %r11d,%r11d
   2bef1:	jne    2dde1 <JS_CallInternal+0x7511>
   2bef7:	cmp    $0x80000000,%eax
   2befc:	je     2dde1 <JS_CallInternal+0x7511>
   2bf02:	sub    $0x1,%eax
   2bf05:	movq   $0x0,-0x8(%rbx)
   2bf0d:	mov    %rax,-0x10(%rbx)
   2bf11:	movzbl 0x0(%r13),%eax
   2bf16:	add    $0x1,%r13
   2bf1a:	mov    %rax,%r12
   2bf1d:	mov    (%r15,%rax,8),%rax
   2bf21:	jmp    *%rax
   2bf23:	endbr64
   2bf27:	mov    -0x8(%rbx),%rdx
   2bf2b:	or     -0x18(%rbx),%edx
   2bf2e:	mov    -0x20(%rbx),%rax
   2bf32:	mov    -0x10(%rbx),%rcx
   2bf36:	jne    2f48a <JS_CallInternal+0x8bba>
   2bf3c:	xor    %ecx,%eax
   2bf3e:	movq   $0x0,-0x18(%rbx)
   2bf46:	sub    $0x10,%rbx
   2bf4a:	mov    %rax,-0x10(%rbx)
   2bf4e:	movzbl 0x0(%r13),%eax
   2bf53:	add    $0x1,%r13
   2bf57:	mov    %rax,%r12
   2bf5a:	mov    (%r15,%rax,8),%rax
   2bf5e:	jmp    *%rax
   2bf60:	endbr64
   2bf64:	lea    0x1(%r13),%r10
   2bf68:	cmpb   $0x6,0x0(%r13)
   2bf6d:	ja     125dd <JS_CallInternal.cold>
   2bf73:	movzbl 0x0(%r13),%eax
   2bf78:	lea    0xbb2a5(%rip),%rdx        # e7224 <qjsc_repl_size+0x538>
   2bf7f:	movslq (%rdx,%rax,4),%rax
   2bf83:	add    %rdx,%rax
   2bf86:	notrack jmp *%rax
   2bf89:	xor    %esi,%esi
   2bf8b:	mov    $0x1,%ecx
   2bf90:	mov    $0x2,%edx
   2bf95:	mov    %r14,%rdi
   2bf98:	mov    %r10,-0x1f0(%rbp)
   2bf9f:	lea    0x10(%rbx),%rbx
   2bfa3:	call   4d2f0 <JS_NewObjectProtoClass>
   2bfa8:	mov    -0x1f0(%rbp),%r10
   2bfaf:	mov    %rdx,-0x8(%rbx)
   2bfb3:	cmpl   $0x6,-0x8(%rbx)
   2bfb7:	mov    %rax,-0x10(%rbx)
   2bfbb:	je     27000 <JS_CallInternal+0x730>
   2bfc1:	movzbl 0x1(%r13),%eax
   2bfc6:	add    $0x2,%r13
   2bfca:	mov    %rax,%r12
   2bfcd:	mov    (%r15,%rax,8),%rax
   2bfd1:	jmp    *%rax
   2bfd3:	mov    -0x1e0(%rbp),%rax
   2bfda:	mov    0x38(%rax),%rax
   2bfde:	test   %rax,%rax
   2bfe1:	je     30d7c <JS_CallInternal+0xa4ac>
   2bfe7:	addl   $0x1,-0x4(%rax)
   2bfeb:	add    $0x10,%rbx
   2bfef:	mov    %rax,-0x10(%rbx)
   2bff3:	movq   $0xffffffffffffffff,-0x8(%rbx)
   2bffb:	jmp    2bfc1 <JS_CallInternal+0x56f1>
   2bffd:	lea    0x10(%rbx),%rax
   2c001:	cmpl   $0xfffffff6,-0x1a0(%rbp)
   2c008:	jbe    2c015 <JS_CallInternal+0x5745>
   2c00a:	mov    -0x1b0(%rbp),%rcx
   2c011:	addl   $0x1,-0x4(%rcx)
   2c015:	mov    -0x1b0(%rbp),%rcx
   2c01c:	mov    %rcx,(%rbx)
   2c01f:	mov    -0x1a0(%rbp),%rcx
   2c026:	mov    %rcx,0x8(%rbx)
   2c02a:	mov    %rax,%rbx
   2c02d:	jmp    2bfc1 <JS_CallInternal+0x56f1>
   2c02f:	mov    -0x160(%rbp),%rsi
   2c036:	lea    0x10(%rbx),%rcx
   2c03a:	mov    0x10(%rsi),%rdx
   2c03e:	mov    0x8(%rsi),%rax
   2c042:	cmp    $0xfffffff6,%edx
   2c045:	jbe    2c04b <JS_CallInternal+0x577b>
   2c047:	addl   $0x1,-0x4(%rax)
   2c04b:	mov    %rax,(%rbx)
   2c04e:	mov    %rdx,0x8(%rbx)
   2c052:	mov    %rcx,%rbx
   2c055:	jmp    2bfc1 <JS_CallInternal+0x56f1>
   2c05a:	mov    -0x150(%rbp),%rax
   2c061:	mov    -0x160(%rbp),%rcx
   2c068:	mov    %r14,%rdi
   2c06b:	mov    %r10,-0x1f0(%rbp)
   2c072:	mov    -0x178(%rbp),%rdx
   2c079:	lea    0x10(%rbx),%rbx
   2c07d:	movzwl 0x38(%rax),%r8d
   2c082:	mov    -0x164(%rbp),%eax
   2c088:	cmp    %eax,%r8d
   2c08b:	mov    %eax,%esi
   2c08d:	cmovg  %eax,%r8d
   2c091:	call   4c650 <js_build_mapped_arguments>
   2c096:	mov    -0x1f0(%rbp),%r10
   2c09d:	mov    %rdx,-0x8(%rbx)
   2c0a1:	cmpl   $0x6,-0x8(%rbx)
   2c0a5:	mov    %rax,-0x10(%rbx)
   2c0a9:	jne    2bfc1 <JS_CallInternal+0x56f1>
   2c0af:	jmp    27000 <JS_CallInternal+0x730>
   2c0b4:	lea    0x10(%rbx),%rax
   2c0b8:	mov    0x158(%r14),%rdx
   2c0bf:	movq   $0x0,-0xa8(%rbp)
   2c0ca:	mov    %rax,-0x1f0(%rbp)
   2c0d1:	mov    -0x164(%rbp),%eax
   2c0d7:	mov    %rax,-0xb0(%rbp)
   2c0de:	mov    0x150(%r14),%rax
   2c0e5:	cmp    $0xfffffff6,%edx
   2c0e8:	jbe    2c0ee <JS_CallInternal+0x581e>
   2c0ea:	addl   $0x1,-0x4(%rax)
   2c0ee:	mov    %rax,-0xa0(%rbp)
   2c0f5:	mov    0x160(%r14),%rax
   2c0fc:	cmpl   $0xfffffff6,0x168(%r14)
   2c104:	mov    %rdx,-0x98(%rbp)
   2c10b:	mov    %rax,-0x90(%rbp)
   2c112:	jbe    2c118 <JS_CallInternal+0x5848>
   2c114:	addl   $0x2,-0x4(%rax)
   2c118:	mov    0x38(%r14),%rsi
   2c11c:	lea    -0xb0(%rbp),%rcx
   2c123:	mov    $0x8,%edx
   2c128:	mov    %r14,%rdi
   2c12b:	mov    %r10,-0x210(%rbp)
   2c132:	addl   $0x1,-0x4(%rsi)
   2c136:	mov    %rax,-0x88(%rbp)
   2c13d:	call   4c230 <JS_NewObjectFromShape>
   2c142:	mov    -0x210(%rbp),%r10
   2c149:	cmp    $0x6,%edx
   2c14c:	mov    %rax,%rcx
   2c14f:	mov    %rdx,%r12
   2c152:	je     30d69 <JS_CallInternal+0xa499>
   2c158:	mov    -0x164(%rbp),%eax
   2c15e:	test   %eax,%eax
   2c160:	jg     30996 <JS_CallInternal+0xa0c6>
   2c166:	movq   $0x0,0x30(%rcx)
   2c16e:	mov    %eax,0x38(%rcx)
   2c171:	mov    %rcx,(%rbx)
   2c174:	mov    %rdx,0x8(%rbx)
   2c178:	mov    -0x1f0(%rbp),%rbx
   2c17f:	jmp    2bfc1 <JS_CallInternal+0x56f1>
   2c184:	xor    %esi,%esi
   2c186:	mov    %r14,%rdi
   2c189:	lea    0x10(%rbx),%r12
   2c18d:	call   26780 <JS_GetScriptOrModuleName>
   2c192:	mov    %eax,%edx
   2c194:	test   %edx,%edx
   2c196:	je     3074b <JS_CallInternal+0x9e7b>
   2c19c:	mov    0x1b8(%r14),%rax
   2c1a3:	lea    0x1b0(%r14),%rcx
   2c1aa:	cmp    %rcx,%rax
   2c1ad:	jne    2c1cd <JS_CallInternal+0x58fd>
   2c1af:	jmp    30714 <JS_CallInternal+0x9e44>
   2c1b4:	nop
   2c1b5:	data16 cs nopw 0x0(%rax,%rax,1)
   2c1c0:	mov    0x8(%rax),%rax
   2c1c4:	cmp    %rcx,%rax
   2c1c7:	je     30818 <JS_CallInternal+0x9f48>
   2c1cd:	cmp    -0x8(%rax),%edx
   2c1d0:	jne    2c1c0 <JS_CallInternal+0x58f0>
   2c1d2:	sub    $0x18,%rax
   2c1d6:	cmp    $0xf2,%edx
   2c1dc:	jg     30826 <JS_CallInternal+0x9f56>
   2c1e2:	mov    %rax,%rsi
   2c1e5:	mov    %r14,%rdi
   2c1e8:	mov    %r10,-0x1f0(%rbp)
   2c1ef:	call   26850 <JS_GetImportMeta>
   2c1f4:	mov    -0x1f0(%rbp),%r10
   2c1fb:	cmp    $0x6,%edx
   2c1fe:	mov    %rax,(%rbx)
   2c201:	mov    %rdx,0x8(%rbx)
   2c205:	mov    %r12,%rbx
   2c208:	jne    2bfc1 <JS_CallInternal+0x56f1>
   2c20e:	mov    %r12,%rbx
   2c211:	jmp    27000 <JS_CallInternal+0x730>
   2c216:	cs nopw 0x0(%rax,%rax,1)
   2c220:	endbr64
   2c224:	jmp    26e11 <JS_CallInternal+0x541>
   2c229:	endbr64
   2c22d:	mov    -0x150(%rbp),%rcx
   2c234:	movzwl 0x0(%r13),%eax
   2c239:	movzwl 0x38(%rcx),%edx
   2c23d:	mov    0x28(%rcx),%rdi
   2c241:	mov    -0x160(%rbp),%rcx
   2c248:	add    %edx,%eax
   2c24a:	cltq
   2c24c:	lea    (%rax,%rax,2),%rax
   2c250:	lea    (%rdi,%rax,4),%rax
   2c254:	movzwl 0xa(%rax),%r12d
   2c259:	lea    0x0(,%r12,8),%rsi
   2c261:	add    0x28(%rcx),%rsi
   2c265:	mov    (%rsi),%rax
   2c268:	test   %rax,%rax
   2c26b:	je     2c2b4 <JS_CallInternal+0x59e4>
   2c26d:	mov    0x10(%r14),%rdi
   2c271:	testb  $0x4,0x3c(%rcx)
   2c275:	jne    2ec2c <JS_CallInternal+0x835c>
   2c27b:	mov    0x18(%rax),%rcx
   2c27f:	mov    (%rcx),%rdx
   2c282:	mov    0x8(%rcx),%rcx
   2c286:	cmp    $0xfffffff6,%ecx
   2c289:	jbe    2c28f <JS_CallInternal+0x59bf>
   2c28b:	addl   $0x1,-0x4(%rdx)
   2c28f:	mov    %rcx,0x28(%rax)
   2c293:	lea    0x20(%rax),%rcx
   2c297:	movq   %rdx,%xmm4
   2c29c:	movq   %rcx,%xmm0
   2c2a1:	movb   $0x1,0x10(%rax)
   2c2a5:	punpcklqdq %xmm4,%xmm0
   2c2a9:	movups %xmm0,0x18(%rax)
   2c2ad:	movq   $0x0,(%rsi)
   2c2b4:	movzbl 0x2(%r13),%eax
   2c2b9:	add    $0x3,%r13
   2c2bd:	mov    %rax,%r12
   2c2c0:	mov    (%r15,%rax,8),%rax
   2c2c4:	jmp    *%rax
   2c2c6:	endbr64
   2c2ca:	movzwl 0x0(%r13),%eax
   2c2cf:	lea    0x2(%r13),%r10
   2c2d3:	shl    $0x4,%rax
   2c2d7:	add    -0x170(%rbp),%rax
   2c2de:	cmpl   $0x4,0x8(%rax)
   2c2e2:	jne    30433 <JS_CallInternal+0x9b63>
   2c2e8:	movdqu -0x10(%rbx),%xmm0
   2c2ed:	add    $0x3,%r13
   2c2f1:	sub    $0x10,%rbx
   2c2f5:	movups %xmm0,(%rax)
   2c2f8:	movzbl -0x1(%r13),%eax
   2c2fd:	mov    %rax,%r12
   2c300:	mov    (%r15,%rax,8),%rax
   2c304:	jmp    *%rax
   2c306:	endbr64
   2c30a:	movzwl 0x0(%r13),%eax
   2c30f:	lea    0x2(%r13),%r10
   2c313:	mov    %rax,%rcx
   2c316:	shl    $0x4,%rax
   2c31a:	add    -0x170(%rbp),%rax
   2c321:	mov    0x8(%rax),%rdx
   2c325:	cmp    $0x4,%edx
   2c328:	je     2fbc1 <JS_CallInternal+0x92f1>
   2c32e:	mov    -0x8(%rbx),%rcx
   2c332:	mov    -0x10(%rbx),%rsi
   2c336:	cmp    $0xfffffff6,%ecx
   2c339:	jbe    2c33f <JS_CallInternal+0x5a6f>
   2c33b:	addl   $0x1,-0x4(%rsi)
   2c33f:	mov    (%rax),%rdi
   2c342:	mov    %rcx,0x8(%rax)
   2c346:	mov    %rsi,(%rax)
   2c349:	cmp    $0xfffffff6,%edx
   2c34c:	jbe    2c35f <JS_CallInternal+0x5a8f>
   2c34e:	mov    -0x4(%rdi),%eax
   2c351:	sub    $0x1,%eax
   2c354:	mov    %eax,-0x4(%rdi)
   2c357:	test   %eax,%eax
   2c359:	jle    2fbe8 <JS_CallInternal+0x9318>
   2c35f:	movzbl 0x2(%r13),%eax
   2c364:	add    $0x3,%r13
   2c368:	mov    %rax,%r12
   2c36b:	mov    (%r15,%rax,8),%rax
   2c36f:	jmp    *%rax
   2c371:	endbr64
   2c375:	movzbl 0x0(%r13),%r12d
   2c37a:	mov    -0x8(%rbx),%rdx
   2c37e:	lea    0x1(%r13),%r10
   2c382:	mov    -0x10(%rbx),%rcx
   2c386:	shl    $0x4,%r12
   2c38a:	add    -0x170(%rbp),%r12
   2c391:	mov    %edx,%esi
   2c393:	mov    0x8(%r12),%rax
   2c398:	or     %eax,%esi
   2c39a:	jne    3015c <JS_CallInternal+0x988c>
   2c3a0:	mov    (%r12),%rax
   2c3a4:	movslq %ecx,%rsi
   2c3a7:	movslq %eax,%rdx
   2c3aa:	add    %ecx,%eax
   2c3ac:	add    %rsi,%rdx
   2c3af:	movslq %eax,%rcx
   2c3b2:	cmp    %rdx,%rcx
   2c3b5:	jne    2ff50 <JS_CallInternal+0x9680>
   2c3bb:	mov    %eax,%eax
   2c3bd:	mov    %rax,(%r12)
   2c3c1:	xor    %eax,%eax
   2c3c3:	mov    %rax,0x8(%r12)
   2c3c8:	sub    $0x10,%rbx
   2c3cc:	movzbl 0x1(%r13),%eax
   2c3d1:	add    $0x2,%r13
   2c3d5:	mov    %rax,%r12
   2c3d8:	mov    (%r15,%rax,8),%rax
   2c3dc:	jmp    *%rax
   2c3de:	endbr64
   2c3e2:	mov    -0x8(%rbx),%rcx
   2c3e6:	mov    -0x18(%rbx),%rsi
   2c3ea:	mov    -0x20(%rbx),%rax
   2c3ee:	mov    -0x10(%rbx),%rdx
   2c3f2:	mov    %ecx,%edi
   2c3f4:	or     %esi,%edi
   2c3f6:	jne    2ff84 <JS_CallInternal+0x96b4>
   2c3fc:	movslq %eax,%rcx
   2c3ff:	movslq %edx,%rsi
   2c402:	add    %edx,%eax
   2c404:	add    %rsi,%rcx
   2c407:	movslq %eax,%rdx
   2c40a:	cmp    %rcx,%rdx
   2c40d:	jne    2ff69 <JS_CallInternal+0x9699>
   2c413:	mov    %eax,%eax
   2c415:	movq   $0x0,-0x18(%rbx)
   2c41d:	mov    %rax,-0x20(%rbx)
   2c421:	sub    $0x10,%rbx
   2c425:	movzbl 0x0(%r13),%eax
   2c42a:	add    $0x1,%r13
   2c42e:	mov    %rax,%r12
   2c431:	mov    (%r15,%rax,8),%rax
   2c435:	jmp    *%rax
   2c437:	endbr64
   2c43b:	movzbl 0x0(%r13),%edi
   2c440:	mov    -0x160(%rbp),%rcx
   2c447:	lea    0x1(%r13),%r10
   2c44b:	xor    %r9d,%r9d
   2c44e:	mov    %r10,-0x1f0(%rbp)
   2c455:	mov    %edi,%edx
   2c457:	mov    %edi,%eax
   2c459:	mov    %r10,0x30(%rcx)
   2c45d:	sar    $0x2,%edx
   2c460:	and    $0x3,%eax
   2c463:	and    $0x7,%edx
   2c466:	not    %eax
   2c468:	not    %edx
   2c46a:	cltq
   2c46c:	movslq %edx,%rdx
   2c46f:	shl    $0x4,%rax
   2c473:	shl    $0x4,%rdx
   2c477:	add    %rbx,%rax
   2c47a:	add    %rbx,%rdx
   2c47d:	mov    (%rax),%rsi
   2c480:	mov    (%rdx),%rcx
   2c483:	mov    0x8(%rdx),%r8
   2c487:	mov    0x8(%rax),%rdx
   2c48b:	mov    %edi,%eax
   2c48d:	mov    %r14,%rdi
   2c490:	sar    $0x5,%eax
   2c493:	not    %eax
   2c495:	cltq
   2c497:	shl    $0x4,%rax
   2c49b:	push   0x8(%rbx,%rax,1)
   2c49f:	push   (%rbx,%rax,1)
   2c4a2:	call   96900 <JS_CopyDataProperties>
   2c4a7:	pop    %rcx
   2c4a8:	mov    -0x1f0(%rbp),%r10
   2c4af:	test   %eax,%eax
   2c4b1:	pop    %rsi
   2c4b2:	jne    27000 <JS_CallInternal+0x730>
   2c4b8:	movzbl 0x1(%r13),%eax
   2c4bd:	add    $0x2,%r13
   2c4c1:	mov    %rax,%r12
   2c4c4:	mov    (%r15,%rax,8),%rax
   2c4c8:	jmp    *%rax
   2c4ca:	endbr64
   2c4ce:	mov    -0x160(%rbp),%rax
   2c4d5:	mov    %rbx,%rsi
   2c4d8:	mov    %r14,%rdi
   2c4db:	mov    %r13,0x30(%rax)
   2c4df:	call   a93d0 <js_append_enumerate>
   2c4e4:	test   %eax,%eax
   2c4e6:	jne    30fce <JS_CallInternal+0xa6fe>
   2c4ec:	mov    -0x8(%rbx),%rax
   2c4f0:	sub    $0x10,%rbx
   2c4f4:	cmp    $0xfffffff6,%eax
   2c4f7:	jbe    2c50d <JS_CallInternal+0x5c3d>
   2c4f9:	mov    (%rbx),%rcx
   2c4fc:	mov    -0x4(%rcx),%esi
   2c4ff:	lea    -0x1(%rsi),%edx
   2c502:	mov    %edx,-0x4(%rcx)
   2c505:	test   %edx,%edx
   2c507:	jle    2ee1f <JS_CallInternal+0x854f>
   2c50d:	movzbl 0x0(%r13),%eax
   2c512:	add    $0x1,%r13
   2c516:	mov    %rax,%r12
   2c519:	mov    (%r15,%rax,8),%rax
   2c51d:	jmp    *%rax
   2c51f:	endbr64
   2c523:	mov    -0x8(%rbx),%rcx
   2c527:	mov    -0x18(%rbx),%rsi
   2c52b:	mov    -0x20(%rbx),%rax
   2c52f:	mov    -0x10(%rbx),%rdx
   2c533:	mov    %ecx,%edi
   2c535:	or     %esi,%edi
   2c537:	jne    2fdbe <JS_CallInternal+0x94ee>
   2c53d:	cmp    %edx,%eax
   2c53f:	movq   $0x1,-0x18(%rbx)
   2c547:	setl   %al
   2c54a:	sub    $0x10,%rbx
   2c54e:	movzbl %al,%eax
   2c551:	mov    %rax,-0x10(%rbx)
   2c555:	movzbl 0x0(%r13),%eax
   2c55a:	add    $0x1,%r13
   2c55e:	mov    %rax,%r12
   2c561:	mov    (%r15,%rax,8),%rax
   2c565:	jmp    *%rax
   2c567:	endbr64
   2c56b:	mov    -0x8(%rbx),%rdx
   2c56f:	or     -0x18(%rbx),%edx
   2c572:	mov    -0x20(%rbx),%rax
   2c576:	mov    -0x10(%rbx),%rcx
   2c57a:	jne    2f61e <JS_CallInternal+0x8d4e>
   2c580:	and    %ecx,%eax
   2c582:	movq   $0x0,-0x18(%rbx)
   2c58a:	sub    $0x10,%rbx
   2c58e:	mov    %rax,-0x10(%rbx)
   2c592:	movzbl 0x0(%r13),%eax
   2c597:	add    $0x1,%r13
   2c59b:	mov    %rax,%r12
   2c59e:	mov    (%r15,%rax,8),%rax
   2c5a2:	jmp    *%rax
   2c5a4:	endbr64
   2c5a8:	mov    -0x8(%rbx),%rax
   2c5ac:	or     -0x18(%rbx),%eax
   2c5af:	mov    -0x20(%rbx),%rsi
   2c5b3:	mov    -0x10(%rbx),%rdx
   2c5b7:	jne    2c5f1 <JS_CallInternal+0x5d21>
   2c5b9:	mov    %esi,%eax
   2c5bb:	mov    %edx,%ecx
   2c5bd:	test   %esi,%esi
   2c5bf:	js     2c5f1 <JS_CallInternal+0x5d21>
   2c5c1:	test   %edx,%edx
   2c5c3:	jle    2c5f1 <JS_CallInternal+0x5d21>
   2c5c5:	cltd
   2c5c6:	movq   $0x0,-0x18(%rbx)
   2c5ce:	add    $0x1,%r13
   2c5d2:	sub    $0x10,%rbx
   2c5d6:	idiv   %ecx
   2c5d8:	movslq %edx,%rdx
   2c5db:	mov    %rdx,-0x10(%rbx)
   2c5df:	movzbl -0x1(%r13),%eax
   2c5e4:	mov    %rax,%r12
   2c5e7:	mov    (%r15,%rax,8),%rax
   2c5eb:	jmp    *%rax
   2c5ed:	endbr64
   2c5f1:	mov    -0x160(%rbp),%rax
   2c5f8:	mov    %r12d,%edx
   2c5fb:	mov    %rbx,%rsi
   2c5fe:	mov    %r14,%rdi
   2c601:	mov    %r13,0x30(%rax)
   2c605:	call   58770 <js_binary_arith_slow>
   2c60a:	test   %eax,%eax
   2c60c:	jne    30da7 <JS_CallInternal+0xa4d7>
   2c612:	movzbl 0x0(%r13),%eax
   2c617:	sub    $0x10,%rbx
   2c61b:	add    $0x1,%r13
   2c61f:	mov    %rax,%r12
   2c622:	mov    (%r15,%rax,8),%rax
   2c626:	jmp    *%rax
   2c628:	endbr64
   2c62c:	mov    -0x8(%rbx),%rdx
   2c630:	or     -0x18(%rbx),%edx
   2c633:	mov    -0x20(%rbx),%rax
   2c637:	mov    -0x10(%rbx),%rcx
   2c63b:	jne    3010b <JS_CallInternal+0x983b>
   2c641:	or     %ecx,%eax
   2c643:	movq   $0x0,-0x18(%rbx)
   2c64b:	sub    $0x10,%rbx
   2c64f:	mov    %rax,-0x10(%rbx)
   2c653:	movzbl 0x0(%r13),%eax
   2c658:	add    $0x1,%r13
   2c65c:	mov    %rax,%r12
   2c65f:	mov    (%r15,%rax,8),%rax
   2c663:	jmp    *%rax
   2c665:	endbr64
   2c669:	mov    -0x18(%rbx),%rax
   2c66d:	mov    -0x20(%rbx),%rdx
   2c671:	lea    -0x10(%rbx),%r11
   2c675:	cmp    $0xfffffff6,%eax
   2c678:	jbe    2c67e <JS_CallInternal+0x5dae>
   2c67a:	addl   $0x1,-0x4(%rdx)
   2c67e:	xchg   %rax,%rdx
   2c680:	mov    -0x30(%rbx),%rsi
   2c684:	mov    %r14,%rdi
   2c687:	mov    $0x4007,%r9d
   2c68d:	mov    %rdx,%r8
   2c690:	mov    -0x28(%rbx),%rdx
   2c694:	push   0x8(%r11)
   2c698:	mov    %rax,%rcx
   2c69b:	push   (%r11)
   2c69e:	mov    %r11,-0x1f0(%rbp)
   2c6a5:	call   48c00 <JS_DefinePropertyValueValue>
   2c6aa:	pop    %rdi
   2c6ab:	mov    -0x1f0(%rbp),%rbx
   2c6b2:	mov    %r13,%r10
   2c6b5:	pop    %r8
   2c6b7:	test   %eax,%eax
   2c6b9:	js     27000 <JS_CallInternal+0x730>
   2c6bf:	movzbl 0x0(%r13),%eax
   2c6c4:	mov    -0x1f0(%rbp),%rbx
   2c6cb:	add    $0x1,%r13
   2c6cf:	mov    %rax,%r12
   2c6d2:	mov    (%r15,%rax,8),%rax
   2c6d6:	jmp    *%rax
   2c6d8:	endbr64
   2c6dc:	mov    -0x8(%rbx),%rdx
   2c6e0:	or     -0x18(%rbx),%edx
   2c6e3:	mov    -0x20(%rbx),%rax
   2c6e7:	mov    -0x10(%rbx),%rcx
   2c6eb:	jne    300bf <JS_CallInternal+0x97ef>
   2c6f1:	sar    %cl,%eax
   2c6f3:	movq   $0x0,-0x18(%rbx)
   2c6fb:	sub    $0x10,%rbx
   2c6ff:	mov    %rax,-0x10(%rbx)
   2c703:	movzbl 0x0(%r13),%eax
   2c708:	add    $0x1,%r13
   2c70c:	mov    %rax,%r12
   2c70f:	mov    (%r15,%rax,8),%rax
   2c713:	jmp    *%rax
   2c715:	endbr64
   2c719:	mov    -0x8(%rbx),%rax
   2c71d:	mov    -0x10(%rbx),%rdx
   2c721:	test   $0xfffffff7,%eax
   2c726:	je     2c743 <JS_CallInternal+0x5e73>
   2c728:	sub    $0x1,%eax
   2c72b:	cmp    $0x1,%eax
   2c72e:	ja     2ead7 <JS_CallInternal+0x8207>
   2c734:	and    $0xffffffff,%edx
   2c737:	movq   $0x0,-0x8(%rbx)
   2c73f:	mov    %rdx,-0x10(%rbx)
   2c743:	movzbl 0x0(%r13),%eax
   2c748:	add    $0x1,%r13
   2c74c:	mov    %rax,%r12
   2c74f:	mov    (%r15,%rax,8),%rax
   2c753:	jmp    *%rax
   2c755:	endbr64
   2c759:	mov    -0x160(%rbp),%rax
   2c760:	mov    -0x20(%rbx),%rsi
   2c764:	mov    %r14,%rdi
   2c767:	mov    -0x18(%rbx),%rdx
   2c76b:	mov    %r13,0x30(%rax)
   2c76f:	lea    -0x20(%rbx),%rax
   2c773:	mov    %rax,-0x1f0(%rbp)
   2c77a:	call   48a30 <JS_ValueToAtom>
   2c77f:	mov    %r13,%r10
   2c782:	mov    %eax,%r12d
   2c785:	test   %r12d,%r12d
   2c788:	je     27000 <JS_CallInternal+0x730>
   2c78e:	cmpl   $0x3,-0x28(%rbx)
   2c792:	je     2f676 <JS_CallInternal+0x8da6>
   2c798:	mov    -0x30(%rbx),%rsi
   2c79c:	mov    -0x28(%rbx),%rdx
   2c7a0:	lea    -0x30(%rbx),%r11
   2c7a4:	mov    %r12d,%ecx
   2c7a7:	mov    %r14,%rdi
   2c7aa:	mov    %r11,-0x210(%rbp)
   2c7b1:	call   72840 <JS_HasProperty>
   2c7b6:	mov    -0x210(%rbp),%r11
   2c7bd:	test   %eax,%eax
   2c7bf:	jle    305f0 <JS_CallInternal+0x9d20>
   2c7c5:	sub    $0x8,%rsp
   2c7c9:	mov    -0x10(%rbx),%r8
   2c7cd:	mov    -0x8(%rbx),%r9
   2c7d1:	mov    %r12d,%ecx
   2c7d4:	mov    (%r11),%rsi
   2c7d7:	mov    0x8(%r11),%rdx
   2c7db:	push   $0x8000
   2c7e0:	mov    %r14,%rdi
   2c7e3:	push   0x8(%r11)
   2c7e7:	push   (%r11)
   2c7ea:	mov    %r11,-0x210(%rbp)
   2c7f1:	call   32770 <JS_SetPropertyInternal>
   2c7f6:	add    $0x20,%rsp
   2c7fa:	cmp    $0xf2,%r12d
   2c801:	mov    -0x210(%rbp),%r11
   2c808:	mov    %eax,%ebx
   2c80a:	jg     2e6c0 <JS_CallInternal+0x7df0>
   2c810:	mov    -0x1f0(%rbp),%rcx
   2c817:	mov    0x8(%rcx),%rax
   2c81b:	cmp    $0xfffffff6,%eax
   2c81e:	jbe    2c834 <JS_CallInternal+0x5f64>
   2c820:	mov    (%rcx),%rcx
   2c823:	mov    -0x4(%rcx),%edx
   2c826:	sub    $0x1,%edx
   2c829:	mov    %edx,-0x4(%rcx)
   2c82c:	test   %edx,%edx
   2c82e:	jle    2f705 <JS_CallInternal+0x8e35>
   2c834:	mov    0x8(%r11),%rax
   2c838:	cmp    $0xfffffff6,%eax
   2c83b:	jbe    2c851 <JS_CallInternal+0x5f81>
   2c83d:	mov    (%r11),%rcx
   2c840:	mov    -0x4(%rcx),%esi
   2c843:	lea    -0x1(%rsi),%edx
   2c846:	mov    %edx,-0x4(%rcx)
   2c849:	test   %edx,%edx
   2c84b:	jle    300e9 <JS_CallInternal+0x9819>
   2c851:	test   %ebx,%ebx
   2c853:	js     30786 <JS_CallInternal+0x9eb6>
   2c859:	movzbl 0x0(%r13),%eax
   2c85e:	mov    %r11,%rbx
   2c861:	add    $0x1,%r13
   2c865:	mov    %rax,%r12
   2c868:	mov    (%r15,%rax,8),%rax
   2c86c:	jmp    *%rax
   2c86e:	endbr64
   2c872:	jmp    27fb4 <JS_CallInternal+0x16e4>
   2c877:	endbr64
   2c87b:	mov    -0x8(%rbx),%rax
   2c87f:	mov    -0x18(%rbx),%rdx
   2c883:	mov    -0x20(%rbx),%rsi
   2c887:	mov    -0x10(%rbx),%rcx
   2c88b:	mov    %eax,%edi
   2c88d:	or     %edx,%edi
   2c88f:	jne    30399 <JS_CallInternal+0x9ac9>
   2c895:	movslq %ecx,%rdx
   2c898:	movslq %esi,%rax
   2c89b:	imul   %rdx,%rax
   2c89f:	movslq %eax,%rdx
   2c8a2:	cmp    %rax,%rdx
   2c8a5:	jne    30219 <JS_CallInternal+0x9949>
   2c8ab:	test   %rdx,%rdx
   2c8ae:	je     306d4 <JS_CallInternal+0x9e04>
   2c8b4:	and    $0xffffffff,%eax
   2c8b7:	movq   $0x0,-0x18(%rbx)
   2c8bf:	sub    $0x10,%rbx
   2c8c3:	mov    %rax,-0x10(%rbx)
   2c8c7:	movzbl 0x0(%r13),%eax
   2c8cc:	add    $0x1,%r13
   2c8d0:	mov    %rax,%r12
   2c8d3:	mov    (%r15,%rax,8),%rax
   2c8d7:	jmp    *%rax
   2c8d9:	endbr64
   2c8dd:	mov    -0x8(%rbx),%rdx
   2c8e1:	mov    -0x18(%rbx),%rsi
   2c8e5:	mov    -0x20(%rbx),%rax
   2c8e9:	mov    -0x10(%rbx),%rcx
   2c8ed:	mov    %edx,%edi
   2c8ef:	or     %esi,%edi
   2c8f1:	jne    2f5e1 <JS_CallInternal+0x8d11>
   2c8f7:	movslq %eax,%rdx
   2c8fa:	movslq %ecx,%rsi
   2c8fd:	sub    %ecx,%eax
   2c8ff:	sub    %rsi,%rdx
   2c902:	movslq %eax,%rcx
   2c905:	cmp    %rdx,%rcx
   2c908:	jne    2f5c6 <JS_CallInternal+0x8cf6>
   2c90e:	mov    %eax,%eax
   2c910:	movq   $0x0,-0x18(%rbx)
   2c918:	mov    %rax,-0x20(%rbx)
   2c91c:	movzbl 0x0(%r13),%eax
   2c921:	sub    $0x10,%rbx
   2c925:	add    $0x1,%r13
   2c929:	mov    %rax,%r12
   2c92c:	mov    (%r15,%rax,8),%rax
   2c930:	jmp    *%rax
   2c932:	endbr64
   2c936:	mov    -0x8(%rbx),%rax
   2c93a:	or     -0x18(%rbx),%eax
   2c93d:	mov    -0x20(%rbx),%rcx
   2c941:	mov    -0x10(%rbx),%rdx
   2c945:	jne    2c5f1 <JS_CallInternal+0x5d21>
   2c94b:	pxor   %xmm0,%xmm0
   2c94f:	pxor   %xmm1,%xmm1
   2c953:	cvtsi2sd %ecx,%xmm0
   2c957:	cvtsi2sd %edx,%xmm1
   2c95b:	divsd  %xmm1,%xmm0
   2c95f:	comisd 0xb6ad9(%rip),%xmm0        # e3440 <__PRETTY_FUNCTION__.0+0xc0>
   2c967:	movq   %xmm0,%rax
   2c96c:	jb     2d890 <JS_CallInternal+0x6fc0>
   2c972:	movsd  0xb6ace(%rip),%xmm1        # e3448 <__PRETTY_FUNCTION__.0+0xc8>
   2c97a:	comisd %xmm0,%xmm1
   2c97e:	jb     2d890 <JS_CallInternal+0x6fc0>
   2c984:	cvttsd2si %xmm0,%ecx
   2c988:	pxor   %xmm7,%xmm7
   2c98c:	mov    $0x8,%edx
   2c991:	cvtsi2sd %ecx,%xmm7
   2c995:	movq   %xmm7,%rsi
   2c99a:	mov    %ecx,%ecx
   2c99c:	cmp    %rsi,%rax
   2c99f:	mov    $0x0,%esi
   2c9a4:	cmove  %rsi,%rdx
   2c9a8:	cmove  %rcx,%rax
   2c9ac:	mov    %rax,-0x20(%rbx)
   2c9b0:	add    $0x1,%r13
   2c9b4:	sub    $0x10,%rbx
   2c9b8:	mov    %rdx,-0x8(%rbx)
   2c9bc:	movzbl -0x1(%r13),%eax
   2c9c1:	mov    %rax,%r12
   2c9c4:	mov    (%r15,%rax,8),%rax
   2c9c8:	jmp    *%rax
   2c9ca:	endbr64
   2c9ce:	mov    -0x160(%rbp),%rax
   2c9d5:	mov    %r13,0x30(%rax)
   2c9d9:	cmpl   $0xffffffff,-0x28(%rbx)
   2c9dd:	jne    31543 <JS_CallInternal+0xac73>
   2c9e3:	mov    -0x20(%rbx),%rsi
   2c9e7:	mov    -0x18(%rbx),%rdx
   2c9eb:	mov    %r14,%rdi
   2c9ee:	lea    -0x20(%rbx),%r12
   2c9f2:	call   48a30 <JS_ValueToAtom>
   2c9f7:	mov    %r13,%r10
   2c9fa:	mov    %eax,%ecx
   2c9fc:	test   %eax,%eax
   2c9fe:	je     27000 <JS_CallInternal+0x730>
   2ca04:	sub    $0x8,%rsp
   2ca08:	lea    -0x30(%rbx),%r10
   2ca0c:	lea    -0x40(%rbx),%rax
   2ca10:	mov    -0x10(%rbx),%r8
   2ca14:	mov    %r10,-0x220(%rbp)
   2ca1b:	mov    -0x8(%rbx),%r9
   2ca1f:	mov    %r14,%rdi
   2ca22:	mov    -0x30(%rbx),%rsi
   2ca26:	mov    -0x28(%rbx),%rdx
   2ca2a:	mov    %rax,-0x1f0(%rbp)
   2ca31:	push   $0x8000
   2ca36:	push   -0x38(%rbx)
   2ca39:	push   -0x40(%rbx)
   2ca3c:	mov    %ecx,-0x210(%rbp)
   2ca42:	call   32770 <JS_SetPropertyInternal>
   2ca47:	mov    -0x210(%rbp),%ecx
   2ca4d:	add    $0x20,%rsp
   2ca51:	mov    -0x220(%rbp),%r10
   2ca58:	mov    %eax,%ebx
   2ca5a:	cmp    $0xf2,%ecx
   2ca60:	jg     2e6f1 <JS_CallInternal+0x7e21>
   2ca66:	mov    -0x1f0(%rbp),%rcx
   2ca6d:	mov    0x8(%rcx),%rax
   2ca71:	cmp    $0xfffffff6,%eax
   2ca74:	jbe    2ca8a <JS_CallInternal+0x61ba>
   2ca76:	mov    (%rcx),%rcx
   2ca79:	mov    -0x4(%rcx),%edx
   2ca7c:	sub    $0x1,%edx
   2ca7f:	mov    %edx,-0x4(%rcx)
   2ca82:	test   %edx,%edx
   2ca84:	jle    2f6e3 <JS_CallInternal+0x8e13>
   2ca8a:	mov    0x8(%r10),%rax
   2ca8e:	cmp    $0xfffffff6,%eax
   2ca91:	jbe    2caa7 <JS_CallInternal+0x61d7>
   2ca93:	mov    (%r10),%rcx
   2ca96:	mov    -0x4(%rcx),%esi
   2ca99:	lea    -0x1(%rsi),%edx
   2ca9c:	mov    %edx,-0x4(%rcx)
   2ca9f:	test   %edx,%edx
   2caa1:	jle    30238 <JS_CallInternal+0x9968>
   2caa7:	mov    0x8(%r12),%rax
   2caac:	cmp    $0xfffffff6,%eax
   2caaf:	jbe    2cac6 <JS_CallInternal+0x61f6>
   2cab1:	mov    (%r12),%rcx
   2cab5:	mov    -0x4(%rcx),%edx
   2cab8:	sub    $0x1,%edx
   2cabb:	mov    %edx,-0x4(%rcx)
   2cabe:	test   %edx,%edx
   2cac0:	jle    3024c <JS_CallInternal+0x997c>
   2cac6:	test   %ebx,%ebx
   2cac8:	js     3118b <JS_CallInternal+0xa8bb>
   2cace:	movzbl 0x0(%r13),%eax
   2cad3:	mov    -0x1f0(%rbp),%rbx
   2cada:	add    $0x1,%r13
   2cade:	mov    %rax,%r12
   2cae1:	mov    (%r15,%rax,8),%rax
   2cae5:	jmp    *%rax
   2cae7:	endbr64
   2caeb:	mov    -0x8(%rbx),%rdx
   2caef:	mov    -0x10(%rbx),%rax
   2caf3:	cmp    $0x2,%edx
   2caf6:	ja     2db2e <JS_CallInternal+0x725e>
   2cafc:	test   %eax,%eax
   2cafe:	je     30b44 <JS_CallInternal+0xa274>
   2cb04:	cmp    $0x80000000,%eax
   2cb09:	je     30900 <JS_CallInternal+0xa030>
   2cb0f:	neg    %eax
   2cb11:	movq   $0x0,-0x8(%rbx)
   2cb19:	mov    %rax,-0x10(%rbx)
   2cb1d:	movzbl 0x0(%r13),%eax
   2cb22:	add    $0x1,%r13
   2cb26:	mov    %rax,%r12
   2cb29:	mov    (%r15,%rax,8),%rax
   2cb2d:	jmp    *%rax
   2cb2f:	endbr64
   2cb33:	cmpl   $0xffffffff,-0x8(%rbx)
   2cb37:	jne    2f591 <JS_CallInternal+0x8cc1>
   2cb3d:	movzbl 0x0(%r13),%eax
   2cb42:	add    $0x1,%r13
   2cb46:	mov    %rax,%r12
   2cb49:	mov    (%r15,%rax,8),%rax
   2cb4d:	jmp    *%rax
   2cb4f:	endbr64
   2cb53:	mov    -0x160(%rbp),%rax
   2cb5a:	mov    -0x8(%rbx),%r12
   2cb5e:	mov    %r13,0x30(%rax)
   2cb62:	mov    -0x10(%rbx),%rax
   2cb66:	cmp    $0xffffffff,%r12d
   2cb6a:	jne    30fad <JS_CallInternal+0xa6dd>
   2cb70:	lea    -0x134(%rbp),%rcx
   2cb77:	mov    %r12,%rdx
   2cb7a:	mov    %rax,%rsi
   2cb7d:	mov    %r14,%rdi
   2cb80:	mov    %rax,-0x1f0(%rbp)
   2cb87:	call   894f0 <JS_IteratorGetCompleteValue>
   2cb8c:	mov    %rax,%rcx
   2cb8f:	mov    %rdx,%rax
   2cb92:	cmp    $0x6,%edx
   2cb95:	je     30457 <JS_CallInternal+0x9b87>
   2cb9b:	mov    -0x1f0(%rbp),%rsi
   2cba2:	mov    -0x4(%rsi),%edx
   2cba5:	sub    $0x1,%edx
   2cba8:	mov    %edx,-0x4(%rsi)
   2cbab:	test   %edx,%edx
   2cbad:	jle    2fff3 <JS_CallInternal+0x9723>
   2cbb3:	mov    -0x134(%rbp),%edx
   2cbb9:	mov    %rax,-0x8(%rbx)
   2cbbd:	xor    %eax,%eax
   2cbbf:	movq   $0x0,-0x20(%rbx)
   2cbc7:	test   %edx,%edx
   2cbc9:	movq   $0x5,-0x18(%rbx)
   2cbd1:	setne  %al
   2cbd4:	mov    %rcx,-0x10(%rbx)
   2cbd8:	add    $0x1,%r13
   2cbdc:	add    $0x10,%rbx
   2cbe0:	mov    %rax,-0x10(%rbx)
   2cbe4:	movq   $0x1,-0x8(%rbx)
   2cbec:	movzbl -0x1(%r13),%eax
   2cbf1:	mov    %rax,%r12
   2cbf4:	mov    (%r15,%rax,8),%rax
   2cbf8:	jmp    *%rax
   2cbfa:	endbr64
   2cbfe:	mov    -0x160(%rbp),%rax
   2cc05:	mov    $0x1,%edx
   2cc0a:	mov    %rbx,%rsi
   2cc0d:	mov    %r14,%rdi
   2cc10:	mov    %r13,0x30(%rax)
   2cc14:	call   a3770 <js_for_of_start>
   2cc19:	test   %eax,%eax
   2cc1b:	jne    30d1a <JS_CallInternal+0xa44a>
   2cc21:	movq   $0x0,0x10(%rbx)
   2cc29:	add    $0x1,%r13
   2cc2d:	add    $0x20,%rbx
   2cc31:	movq   $0x5,-0x8(%rbx)
   2cc39:	movzbl -0x1(%r13),%eax
   2cc3e:	mov    %rax,%r12
   2cc41:	mov    (%r15,%rax,8),%rax
   2cc45:	jmp    *%rax
   2cc47:	endbr64
   2cc4b:	movswq 0x0(%r13),%rax
   2cc50:	lea    0x0(%r13,%rax,1),%r10
   2cc55:	mov    0x1a8(%r14),%eax
   2cc5c:	sub    $0x1,%eax
   2cc5f:	mov    %eax,0x1a8(%r14)
   2cc66:	test   %eax,%eax
   2cc68:	jle    2f827 <JS_CallInternal+0x8f57>
   2cc6e:	movzbl (%r10),%eax
   2cc72:	lea    0x1(%r10),%r13
   2cc76:	mov    %rax,%r12
   2cc79:	jmp    *(%r15,%rax,8)
   2cc7d:	endbr64
   2cc81:	mov    -0x8(%rbx),%esi
   2cc84:	mov    -0x10(%rbx),%rax
   2cc88:	test   %esi,%esi
   2cc8a:	jne    2ec08 <JS_CallInternal+0x8338>
   2cc90:	mov    -0x150(%rbp),%rcx
   2cc97:	cmp    0x20(%rcx),%eax
   2cc9a:	jae    2ec08 <JS_CallInternal+0x8338>
   2cca0:	mov    -0x150(%rbp),%rcx
   2cca7:	mov    %eax,%eax
   2cca9:	sub    $0x10,%rbx
   2ccad:	add    0x18(%rcx),%rax
   2ccb1:	lea    0x1(%rax),%r13
   2ccb5:	movzbl (%rax),%eax
   2ccb8:	mov    %rax,%r12
   2ccbb:	jmp    *(%r15,%rax,8)
   2ccbf:	endbr64
   2ccc3:	movzwl 0x0(%r13),%eax
   2ccc8:	lea    0x2(%r13),%r10
   2cccc:	mov    %rax,%rcx
   2cccf:	shl    $0x4,%rax
   2ccd3:	add    -0x170(%rbp),%rax
   2ccda:	mov    0x8(%rax),%rdx
   2ccde:	cmp    $0x4,%edx
   2cce1:	je     30135 <JS_CallInternal+0x9865>
   2cce7:	movdqu -0x10(%rbx),%xmm0
   2ccec:	mov    (%rax),%rcx
   2ccef:	movups %xmm0,(%rax)
   2ccf2:	cmp    $0xfffffff6,%edx
   2ccf5:	jbe    2cd08 <JS_CallInternal+0x6438>
   2ccf7:	mov    -0x4(%rcx),%eax
   2ccfa:	sub    $0x1,%eax
   2ccfd:	mov    %eax,-0x4(%rcx)
   2cd00:	test   %eax,%eax
   2cd02:	jle    2f5b5 <JS_CallInternal+0x8ce5>
   2cd08:	movzbl 0x2(%r13),%eax
   2cd0d:	sub    $0x10,%rbx
   2cd11:	add    $0x3,%r13
   2cd15:	mov    %rax,%r12
   2cd18:	mov    (%r15,%rax,8),%rax
   2cd1c:	jmp    *%rax
   2cd1e:	endbr64
   2cd22:	mov    -0x10(%rbx),%r12
   2cd26:	lea    -0x10(%rbx),%rcx
   2cd2a:	mov    -0x8(%rbx),%rbx
   2cd2e:	cmp    %rcx,-0x1d8(%rbp)
   2cd35:	jae    2d51f <JS_CallInternal+0x6c4f>
   2cd3b:	mov    %r13,-0x1f0(%rbp)
   2cd42:	mov    -0x1d8(%rbp),%r13
   2cd49:	mov    %r12,-0x210(%rbp)
   2cd50:	mov    %r14,%r12
   2cd53:	mov    %rbx,%r14
   2cd56:	mov    %rcx,%rbx
   2cd59:	jmp    2cd69 <JS_CallInternal+0x6499>
   2cd5b:	nopl   0x0(%rax,%rax,1)
   2cd60:	cmp    %rbx,%r13
   2cd63:	jae    2d508 <JS_CallInternal+0x6c38>
   2cd69:	cmpl   $0x5,-0x8(%rbx)
   2cd6d:	je     2d508 <JS_CallInternal+0x6c38>
   2cd73:	mov    -0x8(%rbx),%rax
   2cd77:	sub    $0x10,%rbx
   2cd7b:	cmp    $0xfffffff6,%eax
   2cd7e:	jbe    2cd60 <JS_CallInternal+0x6490>
   2cd80:	mov    (%rbx),%rsi
   2cd83:	mov    -0x4(%rsi),%ecx
   2cd86:	lea    -0x1(%rcx),%edx
   2cd89:	mov    %edx,-0x4(%rsi)
   2cd8c:	test   %edx,%edx
   2cd8e:	jg     2cd60 <JS_CallInternal+0x6490>
   2cd90:	mov    0x10(%r12),%rdi
   2cd95:	mov    %rax,%rdx
   2cd98:	call   1f4e0 <__JS_FreeValueRT>
   2cd9d:	jmp    2cd60 <JS_CallInternal+0x6490>
   2cd9f:	endbr64
   2cda3:	mov    -0x18(%rbx),%rax
   2cda7:	lea    -0x20(%rbx),%r12
   2cdab:	mov    -0x20(%rbx),%rcx
   2cdaf:	cmp    $0xfffffff6,%eax
   2cdb2:	jbe    2cdc5 <JS_CallInternal+0x64f5>
   2cdb4:	mov    -0x4(%rcx),%edx
   2cdb7:	sub    $0x1,%edx
   2cdba:	mov    %edx,-0x4(%rcx)
   2cdbd:	test   %edx,%edx
   2cdbf:	jle    2ef06 <JS_CallInternal+0x8636>
   2cdc5:	lea    -0x30(%rbx),%r11
   2cdc9:	cmpl   $0x3,-0x28(%rbx)
   2cdcd:	je     2ce20 <JS_CallInternal+0x6550>
   2cdcf:	mov    -0x160(%rbp),%rax
   2cdd6:	mov    0x8(%r11),%rdx
   2cdda:	xor    %ecx,%ecx
   2cddc:	mov    %r14,%rdi
   2cddf:	mov    -0x30(%rbx),%rsi
   2cde3:	mov    %r11,-0x1f0(%rbp)
   2cdea:	mov    %r13,0x30(%rax)
   2cdee:	call   97310 <JS_IteratorClose>
   2cdf3:	mov    -0x1f0(%rbp),%r11
   2cdfa:	test   %eax,%eax
   2cdfc:	jne    3192b <JS_CallInternal+0xb05b>
   2ce02:	mov    0x8(%r11),%rax
   2ce06:	cmp    $0xfffffff6,%eax
   2ce09:	jbe    2ce20 <JS_CallInternal+0x6550>
   2ce0b:	mov    -0x30(%rbx),%rcx
   2ce0f:	mov    -0x4(%rcx),%ebx
   2ce12:	lea    -0x1(%rbx),%edx
   2ce15:	mov    %edx,-0x4(%rcx)
   2ce18:	test   %edx,%edx
   2ce1a:	jle    30a60 <JS_CallInternal+0xa190>
   2ce20:	movzbl 0x0(%r13),%eax
   2ce25:	mov    %r11,%rbx
   2ce28:	add    $0x1,%r13
   2ce2c:	mov    %rax,%r12
   2ce2f:	mov    (%r15,%rax,8),%rax
   2ce33:	jmp    *%rax
   2ce35:	endbr64
   2ce39:	mov    -0x20(%rbx),%rsi
   2ce3d:	mov    -0x18(%rbx),%rdx
   2ce41:	xor    %r9d,%r9d
   2ce44:	mov    %r14,%rdi
   2ce47:	mov    -0x160(%rbp),%rax
   2ce4e:	mov    -0x30(%rbx),%rcx
   2ce52:	movq   $0x0,-0x290(%rbp)
   2ce5d:	movq   $0x3,-0x288(%rbp)
   2ce68:	mov    -0x28(%rbx),%r8
   2ce6c:	mov    %r13,0x30(%rax)
   2ce70:	movq   $0x0,-0x10(%rbx)
   2ce78:	movq   $0x3,-0x8(%rbx)
   2ce80:	push   $0x2
   2ce82:	push   $0x0
   2ce84:	push   -0x288(%rbp)
   2ce8a:	push   -0x290(%rbp)
   2ce90:	call   268d0 <JS_CallInternal>
   2ce95:	add    $0x20,%rsp
   2ce99:	cmp    $0x6,%edx
   2ce9c:	je     3045f <JS_CallInternal+0x9b8f>
   2cea2:	mov    %rax,(%rbx)
   2cea5:	add    $0x1,%r13
   2cea9:	add    $0x10,%rbx
   2cead:	mov    %rdx,-0x8(%rbx)
   2ceb1:	movzbl -0x1(%r13),%eax
   2ceb6:	mov    %rax,%r12
   2ceb9:	mov    (%r15,%rax,8),%rax
   2cebd:	jmp    *%rax
   2cebf:	endbr64
   2cec3:	mov    -0x160(%rbp),%rax
   2ceca:	mov    -0x10(%rbx),%rsi
   2cece:	mov    %r14,%rdi
   2ced1:	mov    -0x8(%rbx),%rdx
   2ced5:	mov    %r13,0x30(%rax)
   2ced9:	call   723f0 <build_for_in_iterator>
   2cede:	mov    %r13,%r10
   2cee1:	mov    %rax,-0x10(%rbx)
   2cee5:	mov    %rdx,-0x8(%rbx)
   2cee9:	cmpl   $0x6,-0x8(%rbx)
   2ceed:	je     27000 <JS_CallInternal+0x730>
   2cef3:	movzbl 0x0(%r13),%eax
   2cef8:	add    $0x1,%r13
   2cefc:	mov    %rax,%r12
   2ceff:	mov    (%r15,%rax,8),%rax
   2cf03:	jmp    *%rax
   2cf05:	endbr64
   2cf09:	mov    -0x8(%rbx),%rdx
   2cf0d:	mov    -0x10(%rbx),%rax
   2cf11:	lea    0x4(%r13),%r10
   2cf15:	cmp    $0x3,%edx
   2cf18:	ja     2e445 <JS_CallInternal+0x7b75>
   2cf1e:	sub    $0x10,%rbx
   2cf22:	test   %eax,%eax
   2cf24:	je     2cf32 <JS_CallInternal+0x6662>
   2cf26:	mov    0x0(%r13),%eax
   2cf2a:	sub    $0x4,%eax
   2cf2d:	cltq
   2cf2f:	add    %rax,%r10
   2cf32:	mov    0x1a8(%r14),%eax
   2cf39:	sub    $0x1,%eax
   2cf3c:	mov    %eax,0x1a8(%r14)
   2cf43:	test   %eax,%eax
   2cf45:	jle    30020 <JS_CallInternal+0x9750>
   2cf4b:	movzbl (%r10),%eax
   2cf4f:	lea    0x1(%r10),%r13
   2cf53:	mov    %rax,%r12
   2cf56:	jmp    *(%r15,%rax,8)
   2cf5a:	endbr64
   2cf5e:	movsbq 0x0(%r13),%rax
   2cf63:	lea    0x0(%r13,%rax,1),%r10
   2cf68:	mov    0x1a8(%r14),%eax
   2cf6f:	sub    $0x1,%eax
   2cf72:	mov    %eax,0x1a8(%r14)
   2cf79:	test   %eax,%eax
   2cf7b:	jle    2f804 <JS_CallInternal+0x8f34>
   2cf81:	movzbl (%r10),%eax
   2cf85:	lea    0x1(%r10),%r13
   2cf89:	mov    %rax,%r12
   2cf8c:	jmp    *(%r15,%rax,8)
   2cf90:	endbr64
   2cf94:	movslq 0x0(%r13),%rax
   2cf98:	mov    -0x150(%rbp),%rcx
   2cf9f:	add    $0x10,%rbx
   2cfa3:	add    %r13,%rax
   2cfa6:	sub    0x18(%rcx),%eax
   2cfa9:	movq   $0x5,-0x8(%rbx)
   2cfb1:	add    $0x5,%r13
   2cfb5:	mov    %rax,-0x10(%rbx)
   2cfb9:	movzbl -0x1(%r13),%eax
   2cfbe:	mov    %rax,%r12
   2cfc1:	mov    (%r15,%rax,8),%rax
   2cfc5:	jmp    *%rax
   2cfc7:	endbr64
   2cfcb:	movzwl 0x0(%r13),%eax
   2cfd0:	lea    0x2(%r13),%r10
   2cfd4:	mov    %rax,%rcx
   2cfd7:	shl    $0x4,%rax
   2cfdb:	add    -0x170(%rbp),%rax
   2cfe2:	mov    0x8(%rax),%rdx
   2cfe6:	cmp    $0x4,%edx
   2cfe9:	je     3028e <JS_CallInternal+0x99be>
   2cfef:	mov    (%rax),%rax
   2cff2:	cmp    $0xfffffff6,%edx
   2cff5:	jbe    2cffb <JS_CallInternal+0x672b>
   2cff7:	addl   $0x1,-0x4(%rax)
   2cffb:	mov    %rax,(%rbx)
   2cffe:	add    $0x3,%r13
   2d002:	add    $0x10,%rbx
   2d006:	mov    %rdx,-0x8(%rbx)
   2d00a:	movzbl -0x1(%r13),%eax
   2d00f:	mov    %rax,%r12
   2d012:	mov    (%r15,%rax,8),%rax
   2d016:	jmp    *%rax
   2d018:	endbr64
   2d01c:	movzwl 0x0(%r13),%eax
   2d021:	shl    $0x4,%rax
   2d025:	add    -0x170(%rbp),%rax
   2d02c:	mov    0x8(%rax),%rdx
   2d030:	mov    (%rax),%rcx
   2d033:	movq   $0x4,0x8(%rax)
   2d03b:	movq   $0x0,(%rax)
   2d042:	cmp    $0xfffffff6,%edx
   2d045:	jbe    2d058 <JS_CallInternal+0x6788>
   2d047:	mov    -0x4(%rcx),%eax
   2d04a:	sub    $0x1,%eax
   2d04d:	mov    %eax,-0x4(%rcx)
   2d050:	test   %eax,%eax
   2d052:	jle    2eeb3 <JS_CallInternal+0x85e3>
   2d058:	movzbl 0x2(%r13),%eax
   2d05d:	add    $0x3,%r13
   2d061:	mov    %rax,%r12
   2d064:	mov    (%r15,%rax,8),%rax
   2d068:	jmp    *%rax
   2d06a:	endbr64
   2d06e:	movzwl 0x0(%r13),%eax
   2d073:	lea    0x2(%r13),%r10
   2d077:	mov    %rax,%rcx
   2d07a:	shl    $0x4,%rax
   2d07e:	add    -0x170(%rbp),%rax
   2d085:	mov    0x8(%rax),%rdx
   2d089:	cmp    $0x4,%edx
   2d08c:	je     3030d <JS_CallInternal+0x9a3d>
   2d092:	mov    (%rax),%rax
   2d095:	cmp    $0xfffffff6,%edx
   2d098:	jbe    2d09e <JS_CallInternal+0x67ce>
   2d09a:	addl   $0x1,-0x4(%rax)
   2d09e:	mov    %rax,(%rbx)
   2d0a1:	add    $0x3,%r13
   2d0a5:	add    $0x10,%rbx
   2d0a9:	mov    %rdx,-0x8(%rbx)
   2d0ad:	movzbl -0x1(%r13),%eax
   2d0b2:	mov    %rax,%r12
   2d0b5:	mov    (%r15,%rax,8),%rax
   2d0b9:	jmp    *%rax
   2d0bb:	endbr64
   2d0bf:	mov    0x190(%r14),%rcx
   2d0c6:	mov    0x0(%r13),%r12d
   2d0ca:	lea    0x4(%r13),%r10
   2d0ce:	mov    -0x160(%rbp),%rax
   2d0d5:	mov    0x18(%rcx),%rsi
   2d0d9:	mov    %r10,0x30(%rax)
   2d0dd:	mov    %r12d,%eax
   2d0e0:	mov    0x18(%rsi),%edx
   2d0e3:	and    %edx,%eax
   2d0e5:	mov    0x38(%rsi,%rax,4),%eax
   2d0e9:	test   %rax,%rax
   2d0ec:	je     2ec8a <JS_CallInternal+0x83ba>
   2d0f2:	lea    0x3c(,%rdx,4),%rdi
   2d0fa:	sub    $0x1,%rax
   2d0fe:	lea    (%rdi,%rax,8),%rdx
   2d102:	add    %rsi,%rdx
   2d105:	cmp    %r12d,0x4(%rdx)
   2d109:	jne    2ec7d <JS_CallInternal+0x83ad>
   2d10f:	shl    $0x4,%rax
   2d113:	add    0x20(%rcx),%rax
   2d117:	mov    (%rax),%rax
   2d11a:	mov    0x18(%rax),%rax
   2d11e:	cmpl   $0x4,0x8(%rax)
   2d122:	je     30338 <JS_CallInternal+0x9a68>
   2d128:	testb  $0x8,0x3(%rdx)
   2d12c:	je     30560 <JS_CallInternal+0x9c90>
   2d132:	mov    0x198(%r14),%rax
   2d139:	cmp    $0xfffffff6,%eax
   2d13c:	jbe    2d142 <JS_CallInternal+0x6872>
   2d13e:	addl   $0x1,-0x4(%rcx)
   2d142:	mov    %rcx,(%rbx)
   2d145:	mov    %rax,0x8(%rbx)
   2d149:	mov    %r12d,%esi
   2d14c:	xor    %edx,%edx
   2d14e:	mov    %r14,%rdi
   2d151:	add    $0x20,%rbx
   2d155:	call   3d600 <__JS_AtomToValue>
   2d15a:	add    $0x5,%r13
   2d15e:	mov    %rax,-0x10(%rbx)
   2d162:	mov    %rdx,-0x8(%rbx)
   2d166:	movzbl -0x1(%r13),%eax
   2d16b:	mov    %rax,%r12
   2d16e:	mov    (%r15,%rax,8),%rax
   2d172:	jmp    *%rax
   2d174:	endbr64
   2d178:	movslq 0x0(%r13),%rax
   2d17c:	lea    0x0(%r13,%rax,1),%r10
   2d181:	mov    0x1a8(%r14),%eax
   2d188:	sub    $0x1,%eax
   2d18b:	mov    %eax,0x1a8(%r14)
   2d192:	test   %eax,%eax
   2d194:	jle    2f84a <JS_CallInternal+0x8f7a>
   2d19a:	movzbl (%r10),%eax
   2d19e:	lea    0x1(%r10),%r13
   2d1a2:	mov    %rax,%r12
   2d1a5:	jmp    *(%r15,%rax,8)
   2d1a9:	endbr64
   2d1ad:	movslq 0x0(%r13),%rax
   2d1b1:	mov    -0x150(%rbp),%rcx
   2d1b8:	lea    0x4(%r13),%rdx
   2d1bc:	add    $0x10,%rbx
   2d1c0:	sub    0x18(%rcx),%edx
   2d1c3:	add    %r13,%rax
   2d1c6:	movq   $0x0,-0x8(%rbx)
   2d1ce:	mov    %rdx,-0x10(%rbx)
   2d1d2:	lea    0x1(%rax),%r13
   2d1d6:	movzbl (%rax),%eax
   2d1d9:	mov    %rax,%r12
   2d1dc:	jmp    *(%r15,%rax,8)
   2d1e0:	endbr64
   2d1e4:	mov    -0x8(%rbx),%rdx
   2d1e8:	mov    -0x10(%rbx),%rax
   2d1ec:	lea    0x1(%r13),%r10
   2d1f0:	cmp    $0x3,%edx
   2d1f3:	ja     2e395 <JS_CallInternal+0x7ac5>
   2d1f9:	sub    $0x10,%rbx
   2d1fd:	test   %eax,%eax
   2d1ff:	jne    2d20e <JS_CallInternal+0x693e>
   2d201:	movsbl 0x0(%r13),%eax
   2d206:	sub    $0x1,%eax
   2d209:	cltq
   2d20b:	add    %rax,%r10
   2d20e:	mov    0x1a8(%r14),%eax
   2d215:	sub    $0x1,%eax
   2d218:	mov    %eax,0x1a8(%r14)
   2d21f:	test   %eax,%eax
   2d221:	jle    2f9b3 <JS_CallInternal+0x90e3>
   2d227:	movzbl (%r10),%eax
   2d22b:	lea    0x1(%r10),%r13
   2d22f:	mov    %rax,%r12
   2d232:	jmp    *(%r15,%rax,8)
   2d236:	mov    (%rdx),%eax
   2d238:	and    $0x3ffffff,%eax
   2d23d:	jne    2b5d3 <JS_CallInternal+0x4d03>
   2d243:	testb  $0x8,0x10(%rsi)
   2d247:	jne    2d8ec <JS_CallInternal+0x701c>
   2d24d:	mov    0x30(%r8),%rsi
   2d251:	test   %rsi,%rsi
   2d254:	jne    2b5b0 <JS_CallInternal+0x4ce0>
   2d25a:	mov    $0x3,%eax
   2d25f:	xor    %r12d,%r12d
   2d262:	jmp    2b60f <JS_CallInternal+0x4d3f>
   2d267:	mov    (%rsi),%edx
   2d269:	and    $0x3ffffff,%edx
   2d26f:	jne    2b740 <JS_CallInternal+0x4e70>
   2d275:	testb  $0x8,0x10(%r8)
   2d27a:	jne    2d89a <JS_CallInternal+0x6fca>
   2d280:	mov    0x30(%rdi),%r8
   2d284:	test   %r8,%r8
   2d287:	jne    2b720 <JS_CallInternal+0x4e50>
   2d28d:	mov    $0x3,%edx
   2d292:	xor    %eax,%eax
   2d294:	jmp    2b779 <JS_CallInternal+0x4ea9>
   2d299:	mov    (%rsi),%edx
   2d29b:	and    $0x3ffffff,%edx
   2d2a1:	jne    2b3e0 <JS_CallInternal+0x4b10>
   2d2a7:	testb  $0x8,0x10(%r8)
   2d2ac:	jne    2d93c <JS_CallInternal+0x706c>
   2d2b2:	mov    0x30(%rdi),%r8
   2d2b6:	test   %r8,%r8
   2d2b9:	jne    2b3c0 <JS_CallInternal+0x4af0>
   2d2bf:	mov    $0x3,%eax
   2d2c4:	xor    %r12d,%r12d
   2d2c7:	jmp    2b41b <JS_CallInternal+0x4b4b>
   2d2cc:	nopl   0x0(%rax)
   2d2d0:	mov    -0x164(%rbp),%esi
   2d2d6:	cmp    %esi,%r8d
   2d2d9:	mov    %esi,%r12d
   2d2dc:	cmovle %r8d,%r12d
   2d2e0:	test   %r12d,%r12d
   2d2e3:	jle    2eacf <JS_CallInternal+0x81ff>
   2d2e9:	movslq %r12d,%r13
   2d2ec:	mov    -0x178(%rbp),%r15
   2d2f3:	xor    %esi,%esi
   2d2f5:	shl    $0x4,%r13
   2d2f9:	nopl   0x0(%rax)
   2d300:	mov    0x8(%r15,%rsi,1),%r11
   2d305:	mov    (%r15,%rsi,1),%r14
   2d309:	cmp    $0xfffffff6,%r11d
   2d30d:	jbe    2d314 <JS_CallInternal+0x6a44>
   2d30f:	addl   $0x1,-0x4(%r14)
   2d314:	mov    %r14,(%rdi,%rsi,1)
   2d318:	mov    %r11,0x8(%rdi,%rsi,1)
   2d31d:	add    $0x10,%rsi
   2d321:	cmp    %r13,%rsi
   2d324:	jne    2d300 <JS_CallInternal+0x6a30>
   2d326:	cmp    %r12d,%r8d
   2d329:	jle    2d378 <JS_CallInternal+0x6aa8>
   2d32b:	lea    -0x1(%r8),%r11d
   2d32f:	movslq %r12d,%r13
   2d332:	sub    %r12d,%r11d
   2d335:	mov    %r13,%rsi
   2d338:	add    %r13,%r11
   2d33b:	shl    $0x4,%rsi
   2d33f:	shl    $0x4,%r11
   2d343:	add    %rdi,%rsi
   2d346:	lea    0x10(%rdi,%r11,1),%r11
   2d34b:	cs nopw 0x0(%rax,%rax,1)
   2d355:	data16 cs nopw 0x0(%rax,%rax,1)
   2d360:	movq   $0x0,(%rsi)
   2d367:	add    $0x10,%rsi
   2d36b:	movq   $0x3,-0x8(%rsi)
   2d373:	cmp    %r11,%rsi
   2d376:	jne    2d360 <JS_CallInternal+0x6a90>
   2d378:	mov    %r8d,-0xc8(%rbp)
   2d37f:	mov    %rdi,-0x1c8(%rbp)
   2d386:	jmp    26ab0 <JS_CallInternal+0x1e0>
   2d38b:	sub    $0x8,%rsp
   2d38f:	mov    -0x230(%rbp),%ecx
   2d395:	mov    %rdx,%r9
   2d398:	mov    %rax,%rsi
   2d39b:	mov    %r10,-0x220(%rbp)
   2d3a2:	mov    %r14,%rdi
   2d3a5:	push   $0x0
   2d3a7:	mov    %rax,-0x210(%rbp)
   2d3ae:	call   31a20 <JS_GetPropertyInternal>
   2d3b3:	mov    %r14,%rdi
   2d3b6:	mov    %rax,%rsi
   2d3b9:	call   22210 <JS_ToBoolFree>
   2d3be:	mov    -0x210(%rbp),%r8
   2d3c5:	mov    -0x220(%rbp),%r10
   2d3cc:	mov    -0x4(%r8),%ecx
   2d3d0:	lea    -0x1(%rcx),%edx
   2d3d3:	test   %edx,%edx
   2d3d5:	mov    %edx,-0x4(%r8)
   2d3d9:	pop    %r11
   2d3db:	pop    %rcx
   2d3dc:	jle    30de0 <JS_CallInternal+0xa510>
   2d3e2:	test   %eax,%eax
   2d3e4:	js     27000 <JS_CallInternal+0x730>
   2d3ea:	je     26c8a <JS_CallInternal+0x3ba>
   2d3f0:	mov    -0x8(%rbx),%rax
   2d3f4:	sub    $0x10,%rbx
   2d3f8:	cmp    $0xfffffff6,%eax
   2d3fb:	jbe    27193 <JS_CallInternal+0x8c3>
   2d401:	mov    (%rbx),%rcx
   2d404:	mov    -0x4(%rcx),%edx
   2d407:	sub    $0x1,%edx
   2d40a:	mov    %edx,-0x4(%rcx)
   2d40d:	test   %edx,%edx
   2d40f:	jg     27193 <JS_CallInternal+0x8c3>
   2d415:	mov    0x10(%r14),%rdi
   2d419:	mov    %rax,%rdx
   2d41c:	mov    %rcx,%rsi
   2d41f:	mov    %r10,-0x1f0(%rbp)
   2d426:	call   1f4e0 <__JS_FreeValueRT>
   2d42b:	mov    -0x1f0(%rbp),%r10
   2d432:	jmp    27193 <JS_CallInternal+0x8c3>
   2d437:	mov    -0x220(%rbp),%eax
   2d43d:	mov    %rbx,%r14
   2d440:	mov    -0x1f0(%rbp),%rbx
   2d447:	add    $0x3,%r13
   2d44b:	add    $0x2,%eax
   2d44e:	cltq
   2d450:	shl    $0x4,%rax
   2d454:	sub    %rax,%rbx
   2d457:	mov    -0x198(%rbp),%rax
   2d45e:	mov    %rbx,%rdx
   2d461:	lea    0x10(%rbx),%rbx
   2d465:	mov    %rax,(%rdx)
   2d468:	mov    -0x188(%rbp),%rax
   2d46f:	mov    %rax,0x8(%rdx)
   2d473:	movzbl -0x1(%r13),%eax
   2d478:	mov    %rax,%r12
   2d47b:	mov    (%r15,%rax,8),%rax
   2d47f:	jmp    *%rax
   2d481:	sub    $0x8,%rsp
   2d485:	mov    %r13,%r9
   2d488:	mov    %r13,%rdx
   2d48b:	mov    %r14,%rdi
   2d48e:	push   $0x0
   2d490:	mov    -0x1f0(%rbp),%r8
   2d497:	mov    $0xf1,%ecx
   2d49c:	mov    -0x238(%rbp),%rsi
   2d4a3:	call   31a20 <JS_GetPropertyInternal>
   2d4a8:	pop    %rsi
   2d4a9:	mov    -0x210(%rbp),%r10
   2d4b0:	cmp    $0x6,%edx
   2d4b3:	mov    %rax,%r8
   2d4b6:	mov    %rdx,%r13
   2d4b9:	pop    %rdi
   2d4ba:	je     27000 <JS_CallInternal+0x730>
   2d4c0:	cmp    $0xffffffff,%edx
   2d4c3:	je     2d38b <JS_CallInternal+0x6abb>
   2d4c9:	cmp    $0xfffffff6,%edx
   2d4cc:	jbe    26c8a <JS_CallInternal+0x3ba>
   2d4d2:	mov    -0x4(%rax),%eax
   2d4d5:	sub    $0x1,%eax
   2d4d8:	mov    %eax,-0x4(%r8)
   2d4dc:	test   %eax,%eax
   2d4de:	jg     26c8a <JS_CallInternal+0x3ba>
   2d4e4:	mov    0x10(%r14),%rdi
   2d4e8:	mov    %r8,%rsi
   2d4eb:	mov    %r10,-0x210(%rbp)
   2d4f2:	call   1f4e0 <__JS_FreeValueRT>
   2d4f7:	mov    -0x210(%rbp),%r10
   2d4fe:	jmp    26c8a <JS_CallInternal+0x3ba>
   2d503:	nopl   0x0(%rax,%rax,1)
   2d508:	mov    %rbx,%rcx
   2d50b:	mov    -0x1f0(%rbp),%r13
   2d512:	mov    %r14,%rbx
   2d515:	mov    %r12,%r14
   2d518:	mov    -0x210(%rbp),%r12
   2d51f:	cmp    %rcx,-0x1d8(%rbp)
   2d526:	je     2fa63 <JS_CallInternal+0x9193>
   2d52c:	mov    %r12,-0x10(%rcx)
   2d530:	add    $0x1,%r13
   2d534:	mov    %rbx,-0x8(%rcx)
   2d538:	movzbl -0x1(%r13),%eax
   2d53d:	mov    %rcx,%rbx
   2d540:	mov    %rax,%r12
   2d543:	mov    (%r15,%rax,8),%rax
   2d547:	jmp    *%rax
   2d549:	mov    %r13,%r10
   2d54c:	mov    -0x210(%rbp),%rbx
   2d553:	mov    -0x220(%rbp),%r12
   2d55a:	mov    -0x230(%rbp),%r13
   2d561:	mov    0x10(%r14),%rdi
   2d565:	mov    %r12,%rsi
   2d568:	mov    %r10,-0x210(%rbp)
   2d56f:	call   16390 <__js_free>
   2d574:	cmpl   $0x6,-0x188(%rbp)
   2d57b:	mov    -0x210(%rbp),%r10
   2d582:	je     27000 <JS_CallInternal+0x730>
   2d588:	mov    -0x18(%rbx),%rax
   2d58c:	cmp    $0xfffffff6,%eax
   2d58f:	jbe    2d5a6 <JS_CallInternal+0x6cd6>
   2d591:	mov    -0x20(%rbx),%rcx
   2d595:	mov    -0x4(%rcx),%edx
   2d598:	sub    $0x1,%edx
   2d59b:	mov    %edx,-0x4(%rcx)
   2d59e:	test   %edx,%edx
   2d5a0:	jle    2fab2 <JS_CallInternal+0x91e2>
   2d5a6:	mov    -0x1f0(%rbp),%rcx
   2d5ad:	mov    0x8(%rcx),%rax
   2d5b1:	cmp    $0xfffffff6,%eax
   2d5b4:	jbe    2d5ca <JS_CallInternal+0x6cfa>
   2d5b6:	mov    (%rcx),%rcx
   2d5b9:	mov    -0x4(%rcx),%esi
   2d5bc:	lea    -0x1(%rsi),%edx
   2d5bf:	mov    %edx,-0x4(%rcx)
   2d5c2:	test   %edx,%edx
   2d5c4:	jle    2fac6 <JS_CallInternal+0x91f6>
   2d5ca:	mov    -0x198(%rbp),%rax
   2d5d1:	add    $0x3,%r13
   2d5d5:	mov    %rax,-0x20(%rbx)
   2d5d9:	mov    -0x188(%rbp),%rax
   2d5e0:	mov    %rax,-0x18(%rbx)
   2d5e4:	movzbl -0x1(%r13),%eax
   2d5e9:	mov    -0x1f0(%rbp),%rbx
   2d5f0:	mov    %rax,%r12
   2d5f3:	mov    (%r15,%rax,8),%rax
   2d5f7:	jmp    *%rax
   2d5f9:	cmp    $0x1,%dl
   2d5fc:	je     2d998 <JS_CallInternal+0x70c8>
   2d602:	or     $0x10,%ah
   2d605:	lea    -0x10(%rbx),%r13
   2d609:	movdqu -0x10(%rbx),%xmm6
   2d60e:	mov    %r14,%rdi
   2d611:	mov    %eax,-0x250(%rbp)
   2d617:	mov    -0x10(%rbx),%rax
   2d61b:	mov    -0x1f0(%rbp),%esi
   2d621:	movaps %xmm6,-0x270(%rbp)
   2d628:	mov    %rax,-0x200(%rbp)
   2d62f:	mov    0x8(%r13),%rax
   2d633:	mov    %rax,-0x238(%rbp)
   2d63a:	call   45d00 <js_get_function_name>
   2d63f:	lea    0xafafe(%rip),%r8        # dd144 <_IO_stdin_used+0x144>
   2d646:	lea    0xaff5a(%rip),%rsi        # dd5a7 <_IO_stdin_used+0x5a7>
   2d64d:	mov    %r14,%rdi
   2d650:	mov    %rdx,%rcx
   2d653:	mov    %rax,%rdx
   2d656:	call   45b60 <JS_ConcatString3>
   2d65b:	mov    %rax,%r8
   2d65e:	mov    %rdx,%r9
   2d661:	jmp    27836 <JS_CallInternal+0xf66>
   2d666:	mov    -0x220(%rbp),%eax
   2d66c:	mov    %r13,%rbx
   2d66f:	mov    -0x1f0(%rbp),%r13
   2d676:	add    $0x2,%eax
   2d679:	add    $0x3,%r13
   2d67d:	cltq
   2d67f:	shl    $0x4,%rax
   2d683:	sub    %rax,%rbx
   2d686:	mov    -0x198(%rbp),%rax
   2d68d:	mov    %rbx,%rdx
   2d690:	lea    0x10(%rbx),%rbx
   2d694:	mov    %rax,(%rdx)
   2d697:	mov    -0x188(%rbp),%rax
   2d69e:	mov    %rax,0x8(%rdx)
   2d6a2:	movzbl -0x1(%r13),%eax
   2d6a7:	mov    %rax,%r12
   2d6aa:	mov    (%r15,%rax,8),%rax
   2d6ae:	jmp    *%rax
   2d6b0:	mov    -0x1f0(%rbp),%eax
   2d6b6:	mov    %r13,%rbx
   2d6b9:	mov    -0x210(%rbp),%r13
   2d6c0:	add    $0x1,%eax
   2d6c3:	add    $0x5,%r13
   2d6c7:	cltq
   2d6c9:	shl    $0x4,%rax
   2d6cd:	sub    %rax,%rbx
   2d6d0:	mov    -0x198(%rbp),%rax
   2d6d7:	mov    %rbx,%rdx
   2d6da:	lea    0x10(%rbx),%rbx
   2d6de:	mov    %rax,(%rdx)
   2d6e1:	mov    -0x188(%rbp),%rax
   2d6e8:	mov    %rax,0x8(%rdx)
   2d6ec:	movzbl -0x1(%r13),%eax
   2d6f1:	mov    %rax,%r12
   2d6f4:	mov    (%r15,%rax,8),%rax
   2d6f8:	jmp    *%rax
   2d6fa:	mov    -0x1f0(%rbp),%eax
   2d700:	mov    %r13,%rbx
   2d703:	mov    -0x210(%rbp),%r13
   2d70a:	add    $0x2,%eax
   2d70d:	add    $0x3,%r13
   2d711:	cltq
   2d713:	shl    $0x4,%rax
   2d717:	sub    %rax,%rbx
   2d71a:	mov    -0x198(%rbp),%rax
   2d721:	mov    %rbx,%rdx
   2d724:	lea    0x10(%rbx),%rbx
   2d728:	mov    %rax,(%rdx)
   2d72b:	mov    -0x188(%rbp),%rax
   2d732:	mov    %rax,0x8(%rdx)
   2d736:	movzbl -0x1(%r13),%eax
   2d73b:	mov    %rax,%r12
   2d73e:	mov    (%r15,%rax,8),%rax
   2d742:	jmp    *%rax
   2d744:	cmp    $0x46,%r12d
   2d748:	je     2e149 <JS_CallInternal+0x7879>
   2d74e:	lea    -0x30(%rbx),%r11
   2d752:	mov    -0x160(%rbp),%rax
   2d759:	lea    -0x10(%rbx),%rdi
   2d75d:	mov    (%r11),%rsi
   2d760:	mov    $0x8000,%r9d
   2d766:	mov    %r11,-0x1f0(%rbp)
   2d76d:	mov    0x8(%r11),%rdx
   2d771:	mov    %r13,0x30(%rax)
   2d775:	mov    -0x20(%rbx),%rcx
   2d779:	lea    -0x20(%rbx),%rax
   2d77d:	mov    %r11,%rbx
   2d780:	mov    0x8(%rax),%r8
   2d784:	push   0x8(%rdi)
   2d787:	push   (%rdi)
   2d789:	mov    %r14,%rdi
   2d78c:	call   33420 <JS_SetPropertyValue>
   2d791:	mov    -0x1f0(%rbp),%r11
   2d798:	pop    %r9
   2d79a:	mov    %eax,%r12d
   2d79d:	pop    %r10
   2d79f:	mov    0x8(%r11),%rax
   2d7a3:	cmp    $0xfffffff6,%eax
   2d7a6:	jbe    2d7bc <JS_CallInternal+0x6eec>
   2d7a8:	mov    (%r11),%rcx
   2d7ab:	mov    -0x4(%rcx),%esi
   2d7ae:	lea    -0x1(%rsi),%edx
   2d7b1:	mov    %edx,-0x4(%rcx)
   2d7b4:	test   %edx,%edx
   2d7b6:	jle    2edf7 <JS_CallInternal+0x8527>
   2d7bc:	mov    %r13,%r10
   2d7bf:	test   %r12d,%r12d
   2d7c2:	jns    28039 <JS_CallInternal+0x1769>
   2d7c8:	jmp    27000 <JS_CallInternal+0x730>
   2d7cd:	mov    (%rax),%edx
   2d7cf:	and    $0x3ffffff,%edx
   2d7d5:	jne    285b8 <JS_CallInternal+0x1ce8>
   2d7db:	mov    %esi,%edx
   2d7dd:	mov    $0x7,%ecx
   2d7e2:	mov    %r8,%rsi
   2d7e5:	mov    %r14,%rdi
   2d7e8:	call   4bd60 <add_property>
   2d7ed:	test   %rax,%rax
   2d7f0:	je     30597 <JS_CallInternal+0x9cc7>
   2d7f6:	mov    -0x210(%rbp),%rbx
   2d7fd:	mov    %r12,(%rax)
   2d800:	mov    %rbx,0x8(%rax)
   2d804:	mov    -0x1f0(%rbp),%rbx
   2d80b:	mov    0x8(%rbx),%rax
   2d80f:	cmp    $0xfffffff6,%eax
   2d812:	jbe    2d828 <JS_CallInternal+0x6f58>
   2d814:	mov    (%rbx),%rcx
   2d817:	mov    -0x4(%rcx),%ebx
   2d81a:	lea    -0x1(%rbx),%edx
   2d81d:	mov    %edx,-0x4(%rcx)
   2d820:	test   %edx,%edx
   2d822:	jle    300a2 <JS_CallInternal+0x97d2>
   2d828:	movzbl 0x0(%r13),%eax
   2d82d:	mov    -0x1f0(%rbp),%rbx
   2d834:	add    $0x1,%r13
   2d838:	mov    %rax,%r12
   2d83b:	mov    (%r15,%rax,8),%rax
   2d83f:	jmp    *%rax
   2d841:	cmpl   $0xf2,-0x1f0(%rbp)
   2d84b:	jg     2e9f3 <JS_CallInternal+0x8123>
   2d851:	mov    -0x18(%rbx),%rax
   2d855:	cmp    $0xfffffff6,%eax
   2d858:	jbe    2790d <JS_CallInternal+0x103d>
   2d85e:	mov    -0x20(%rbx),%rsi
   2d862:	mov    -0x4(%rsi),%edx
   2d865:	sub    $0x1,%edx
   2d868:	mov    %edx,-0x4(%rsi)
   2d86b:	test   %edx,%edx
   2d86d:	jg     2790d <JS_CallInternal+0x103d>
   2d873:	mov    0x10(%r14),%rdi
   2d877:	mov    %rax,%rdx
   2d87a:	mov    %ecx,-0x1f0(%rbp)
   2d880:	call   1f4e0 <__JS_FreeValueRT>
   2d885:	mov    -0x1f0(%rbp),%ecx
   2d88b:	jmp    2790d <JS_CallInternal+0x103d>
   2d890:	mov    $0x8,%edx
   2d895:	jmp    2c9ac <JS_CallInternal+0x60dc>
   2d89a:	mov    %r8,%r9
   2d89d:	mov    $0xffffffffffffffff,%rax
   2d8a4:	mov    -0x160(%rbp),%rdx
   2d8ab:	sub    $0x8,%rsp
   2d8af:	mov    -0x10(%rbx),%r8
   2d8b3:	mov    %r14,%rdi
   2d8b6:	mov    %r10,-0x1f0(%rbp)
   2d8bd:	mov    %r10,0x30(%rdx)
   2d8c1:	mov    %rax,%rdx
   2d8c4:	mov    %r9,%rax
   2d8c7:	mov    -0x8(%rbx),%r9
   2d8cb:	push   $0x0
   2d8cd:	mov    %rax,%rsi
   2d8d0:	call   31a20 <JS_GetPropertyInternal>
   2d8d5:	pop    %rcx
   2d8d6:	mov    -0x1f0(%rbp),%r10
   2d8dd:	cmp    $0x6,%edx
   2d8e0:	pop    %rsi
   2d8e1:	jne    2b779 <JS_CallInternal+0x4ea9>
   2d8e7:	jmp    27000 <JS_CallInternal+0x730>
   2d8ec:	mov    %rsi,%rdi
   2d8ef:	mov    $0xffffffffffffffff,%rcx
   2d8f6:	sub    $0x8,%rsp
   2d8fa:	mov    -0x10(%rbx),%r8
   2d8fe:	mov    -0x8(%rbx),%r9
   2d902:	mov    %rcx,%rdx
   2d905:	mov    -0x160(%rbp),%rax
   2d90c:	mov    %rdi,%rsi
   2d90f:	mov    $0x32,%ecx
   2d914:	mov    %r14,%rdi
   2d917:	mov    %r13,0x30(%rax)
   2d91b:	push   $0x0
   2d91d:	call   31a20 <JS_GetPropertyInternal>
   2d922:	pop    %r11
   2d924:	mov    %r13,%r10
   2d927:	mov    %rax,%r12
   2d92a:	mov    %rdx,%rax
   2d92d:	pop    %rdx
   2d92e:	cmp    $0x6,%eax
   2d931:	jne    2b60f <JS_CallInternal+0x4d3f>
   2d937:	jmp    27000 <JS_CallInternal+0x730>
   2d93c:	mov    %r8,%r9
   2d93f:	mov    $0xffffffffffffffff,%rax
   2d946:	sub    $0x8,%rsp
   2d94a:	mov    -0x10(%rbx),%r8
   2d94e:	mov    %rax,%rdx
   2d951:	mov    %r9,%rax
   2d954:	mov    -0x160(%rbp),%rsi
   2d95b:	mov    %r10,-0x1f0(%rbp)
   2d962:	mov    %r14,%rdi
   2d965:	mov    -0x8(%rbx),%r9
   2d969:	mov    %r10,0x30(%rsi)
   2d96d:	mov    %rax,%rsi
   2d970:	push   $0x0
   2d972:	call   31a20 <JS_GetPropertyInternal>
   2d977:	pop    %rdi
   2d978:	mov    -0x1f0(%rbp),%r10
   2d97f:	cmp    $0x6,%edx
   2d982:	mov    %rax,%r12
   2d985:	pop    %r8
   2d987:	mov    %rdx,%rax
   2d98a:	jne    2b41b <JS_CallInternal+0x4b4b>
   2d990:	jmp    27000 <JS_CallInternal+0x730>
   2d995:	nopl   (%rax)
   2d998:	or     $0x8,%ah
   2d99b:	lea    -0x10(%rbx),%r13
   2d99f:	movdqu -0x10(%rbx),%xmm5
   2d9a4:	mov    %r14,%rdi
   2d9a7:	mov    %eax,-0x250(%rbp)
   2d9ad:	mov    -0x10(%rbx),%rax
   2d9b1:	mov    -0x1f0(%rbp),%esi
   2d9b7:	movaps %xmm5,-0x260(%rbp)
   2d9be:	mov    %rax,-0x200(%rbp)
   2d9c5:	mov    0x8(%r13),%rax
   2d9c9:	mov    %rax,-0x238(%rbp)
   2d9d0:	call   45d00 <js_get_function_name>
   2d9d5:	lea    0xaf768(%rip),%r8        # dd144 <_IO_stdin_used+0x144>
   2d9dc:	lea    0xafbbf(%rip),%rsi        # dd5a2 <_IO_stdin_used+0x5a2>
   2d9e3:	mov    %r14,%rdi
   2d9e6:	mov    %rdx,%rcx
   2d9e9:	mov    %rax,%rdx
   2d9ec:	call   45b60 <JS_ConcatString3>
   2d9f1:	mov    %rax,%r8
   2d9f4:	mov    %rdx,%r9
   2d9f7:	jmp    27836 <JS_CallInternal+0xf66>
   2d9fc:	mov    -0x160(%rbp),%rcx
   2da03:	mov    %r10,0x30(%rcx)
   2da07:	cmp    $0xfffffff6,%edx
   2da0a:	jbe    2da10 <JS_CallInternal+0x7140>
   2da0c:	addl   $0x1,-0x4(%rax)
   2da10:	mov    %rdx,-0x118(%rbp)
   2da17:	mov    %r14,%rdi
   2da1a:	lea    -0x110(%rbp),%rsi
   2da21:	mov    $0x8d,%edx
   2da26:	mov    %r10,-0x1f0(%rbp)
   2da2d:	mov    %rax,-0x120(%rbp)
   2da34:	call   547e0 <js_unary_arith_slow>
   2da39:	mov    -0x1f0(%rbp),%r10
   2da40:	test   %eax,%eax
   2da42:	jne    27000 <JS_CallInternal+0x730>
   2da48:	mov    -0x120(%rbp),%rcx
   2da4f:	mov    (%r12),%rdx
   2da53:	mov    0x8(%r12),%rax
   2da58:	mov    %rcx,(%r12)
   2da5c:	mov    -0x118(%rbp),%rcx
   2da63:	mov    %rcx,0x8(%r12)
   2da68:	cmp    $0xfffffff6,%eax
   2da6b:	jbe    2bdf2 <JS_CallInternal+0x5522>
   2da71:	mov    -0x4(%rdx),%ecx
   2da74:	sub    $0x1,%ecx
   2da77:	mov    %ecx,-0x4(%rdx)
   2da7a:	test   %ecx,%ecx
   2da7c:	jg     2bdf2 <JS_CallInternal+0x5522>
   2da82:	xchg   %rax,%rdx
   2da84:	mov    0x10(%r14),%rdi
   2da88:	mov    %rax,%rsi
   2da8b:	call   1f4e0 <__JS_FreeValueRT>
   2da90:	jmp    2bdf2 <JS_CallInternal+0x5522>
   2da95:	mov    -0x160(%rbp),%rcx
   2da9c:	mov    %r10,0x30(%rcx)
   2daa0:	cmp    $0xfffffff6,%edx
   2daa3:	jbe    2daa9 <JS_CallInternal+0x71d9>
   2daa5:	addl   $0x1,-0x4(%rax)
   2daa9:	mov    %rdx,-0x108(%rbp)
   2dab0:	mov    %r14,%rdi
   2dab3:	lea    -0x100(%rbp),%rsi
   2daba:	mov    $0x8c,%edx
   2dabf:	mov    %r10,-0x1f0(%rbp)
   2dac6:	mov    %rax,-0x110(%rbp)
   2dacd:	call   547e0 <js_unary_arith_slow>
   2dad2:	mov    -0x1f0(%rbp),%r10
   2dad9:	test   %eax,%eax
   2dadb:	jne    27000 <JS_CallInternal+0x730>
   2dae1:	mov    -0x110(%rbp),%rcx
   2dae8:	mov    (%r12),%rdx
   2daec:	mov    0x8(%r12),%rax
   2daf1:	mov    %rcx,(%r12)
   2daf5:	mov    -0x108(%rbp),%rcx
   2dafc:	mov    %rcx,0x8(%r12)
   2db01:	cmp    $0xfffffff6,%eax
   2db04:	jbe    2be48 <JS_CallInternal+0x5578>
   2db0a:	mov    -0x4(%rdx),%ecx
   2db0d:	sub    $0x1,%ecx
   2db10:	mov    %ecx,-0x4(%rdx)
   2db13:	test   %ecx,%ecx
   2db15:	jg     2be48 <JS_CallInternal+0x5578>
   2db1b:	xchg   %rax,%rdx
   2db1d:	mov    0x10(%r14),%rdi
   2db21:	mov    %rax,%rsi
   2db24:	call   1f4e0 <__JS_FreeValueRT>
   2db29:	jmp    2be48 <JS_CallInternal+0x5578>
   2db2e:	cmp    $0x8,%edx
   2db31:	jne    2e9a7 <JS_CallInternal+0x80d7>
   2db37:	movq   %rax,%xmm0
   2db3c:	xorpd  0xbcffc(%rip),%xmm0        # eab40 <typed_array_size_log2+0x28>
   2db44:	movq   $0x8,-0x8(%rbx)
   2db4c:	movsd  %xmm0,-0x10(%rbx)
   2db51:	jmp    2cb1d <JS_CallInternal+0x624d>
   2db56:	test   %eax,%eax
   2db58:	je     2ac60 <JS_CallInternal+0x4390>
   2db5e:	mov    -0x10(%rbx),%rsi
   2db62:	mov    -0x8(%rbx),%rdx
   2db66:	mov    $0x1,%ecx
   2db6b:	mov    %r14,%rdi
   2db6e:	mov    -0x160(%rbp),%rax
   2db75:	mov    %r13,0x30(%rax)
   2db79:	call   453f0 <JS_ToStringInternal>
   2db7e:	mov    %r13,%r10
   2db81:	mov    %rax,-0x198(%rbp)
   2db88:	mov    %rdx,%r12
   2db8b:	mov    %rdx,-0x188(%rbp)
   2db92:	cmp    $0x6,%edx
   2db95:	je     27000 <JS_CallInternal+0x730>
   2db9b:	mov    -0x8(%rbx),%rax
   2db9f:	cmp    $0xfffffff6,%eax
   2dba2:	jbe    2dbb9 <JS_CallInternal+0x72e9>
   2dba4:	mov    -0x10(%rbx),%rcx
   2dba8:	mov    -0x4(%rcx),%edx
   2dbab:	sub    $0x1,%edx
   2dbae:	mov    %edx,-0x4(%rcx)
   2dbb1:	test   %edx,%edx
   2dbb3:	jle    311b1 <JS_CallInternal+0xa8e1>
   2dbb9:	mov    -0x198(%rbp),%rax
   2dbc0:	mov    %r12,-0x8(%rbx)
   2dbc4:	mov    %rax,-0x10(%rbx)
   2dbc8:	jmp    2ac60 <JS_CallInternal+0x4390>
   2dbcd:	cmp    $0x8,%r12d
   2dbd1:	jne    2e698 <JS_CallInternal+0x7dc8>
   2dbd7:	pxor   %xmm0,%xmm0
   2dbdb:	movq   %r8,%xmm7
   2dbe0:	xor    %eax,%eax
   2dbe2:	mov    %edx,%ecx
   2dbe4:	cvtsi2sd %edi,%xmm0
   2dbe8:	ucomisd %xmm7,%xmm0
   2dbec:	setnp  %al
   2dbef:	cmove  %eax,%ecx
   2dbf2:	jmp    2bb9a <JS_CallInternal+0x52ca>
   2dbf7:	cmp    $0x8,%r8d
   2dbfb:	jne    2ea2f <JS_CallInternal+0x815f>
   2dc01:	pxor   %xmm0,%xmm0
   2dc05:	movq   %r10,%xmm7
   2dc0a:	xor    %r12d,%r12d
   2dc0d:	mov    $0x0,%eax
   2dc12:	cvtsi2sd %edi,%xmm0
   2dc16:	ucomisd %xmm7,%xmm0
   2dc1a:	setnp  %r12b
   2dc1e:	cmovne %rax,%r12
   2dc22:	jmp    2b22e <JS_CallInternal+0x495e>
   2dc27:	test   %ecx,%ecx
   2dc29:	jne    30e67 <JS_CallInternal+0xa597>
   2dc2f:	mov    -0x18(%rbx),%rax
   2dc33:	lea    -0x20(%rbx),%r12
   2dc37:	cmp    $0xfffffff6,%eax
   2dc3a:	jbe    2dc51 <JS_CallInternal+0x7381>
   2dc3c:	mov    -0x20(%rbx),%rcx
   2dc40:	mov    -0x4(%rcx),%esi
   2dc43:	lea    -0x1(%rsi),%edx
   2dc46:	mov    %edx,-0x4(%rcx)
   2dc49:	test   %edx,%edx
   2dc4b:	jle    307e8 <JS_CallInternal+0x9f18>
   2dc51:	mov    -0x30(%rbx),%rsi
   2dc55:	mov    -0x28(%rbx),%rdx
   2dc59:	mov    $0x1,%ecx
   2dc5e:	mov    %r14,%rdi
   2dc61:	mov    %r12,%rbx
   2dc64:	call   97310 <JS_IteratorClose>
   2dc69:	jmp    2723d <JS_CallInternal+0x96d>
   2dc6e:	mov    0x10(%r14),%rdi
   2dc72:	mov    %r9,%rsi
   2dc75:	mov    %r10,%rdx
   2dc78:	mov    %rax,-0x1f0(%rbp)
   2dc7f:	call   1f4e0 <__JS_FreeValueRT>
   2dc84:	mov    -0x1f0(%rbp),%rax
   2dc8b:	jmp    27c44 <JS_CallInternal+0x1374>
   2dc90:	mov    -0x20(%rbx),%rsi
   2dc94:	mov    -0x18(%rbx),%rdx
   2dc98:	mov    %r10,%rcx
   2dc9b:	mov    %r12,%r8
   2dc9e:	mov    $0x1,%r9d
   2dca4:	mov    %r14,%rdi
   2dca7:	mov    %r10,-0x1f0(%rbp)
   2dcae:	mov    %r12,-0x1e8(%rbp)
   2dcb5:	call   3f740 <JS_SetPrototypeInternal>
   2dcba:	mov    -0x1f0(%rbp),%r10
   2dcc1:	test   %eax,%eax
   2dcc3:	jns    28437 <JS_CallInternal+0x1b67>
   2dcc9:	mov    %r13,%r10
   2dccc:	jmp    27000 <JS_CallInternal+0x730>
   2dcd1:	nopl   0x0(%rax)
   2dcd8:	cmp    $0x8,%r8d
   2dcdc:	jne    2e9d0 <JS_CallInternal+0x8100>
   2dce2:	pxor   %xmm0,%xmm0
   2dce6:	movq   %r10,%xmm7
   2dceb:	xor    %eax,%eax
   2dced:	cvtsi2sd %edx,%xmm0
   2dcf1:	ucomisd %xmm7,%xmm0
   2dcf5:	mov    $0x1,%edx
   2dcfa:	setp   %al
   2dcfd:	cmovne %rdx,%rax
   2dd01:	jmp    2b1dd <JS_CallInternal+0x490d>
   2dd06:	cmp    $0x8,%ecx
   2dd09:	jne    2e866 <JS_CallInternal+0x7f96>
   2dd0f:	pxor   %xmm0,%xmm0
   2dd13:	movq   %r8,%xmm7
   2dd18:	xor    %r12d,%r12d
   2dd1b:	cvtsi2sd %edi,%xmm0
   2dd1f:	ucomisd %xmm7,%xmm0
   2dd23:	setnp  %r12b
   2dd27:	cmovne %edx,%r12d
   2dd2b:	jmp    2bb44 <JS_CallInternal+0x5274>
   2dd30:	xor    %ecx,%ecx
   2dd32:	mov    (%rbx),%rsi
   2dd35:	mov    -0x4(%rsi),%edx
   2dd38:	sub    $0x1,%edx
   2dd3b:	mov    %edx,-0x4(%rsi)
   2dd3e:	test   %edx,%edx
   2dd40:	jle    2f04f <JS_CallInternal+0x877f>
   2dd46:	mov    0x8(%r12),%rax
   2dd4b:	cmp    $0xfffffff6,%eax
   2dd4e:	jbe    2dd65 <JS_CallInternal+0x7495>
   2dd50:	mov    (%r12),%rdx
   2dd54:	mov    -0x4(%rdx),%esi
   2dd57:	sub    $0x1,%esi
   2dd5a:	mov    %esi,-0x4(%rdx)
   2dd5d:	test   %esi,%esi
   2dd5f:	jle    2f06e <JS_CallInternal+0x879e>
   2dd65:	cmp    $0xffffffff,%ecx
   2dd68:	jne    2875e <JS_CallInternal+0x1e8e>
   2dd6e:	mov    %r13,%r10
   2dd71:	jmp    27000 <JS_CallInternal+0x730>
   2dd76:	mov    -0x20(%rbx),%rsi
   2dd7a:	mov    -0x18(%rbx),%rdx
   2dd7e:	mov    %r14,%rdi
   2dd81:	call   48a30 <JS_ValueToAtom>
   2dd86:	mov    %eax,-0x1f0(%rbp)
   2dd8c:	test   %eax,%eax
   2dd8e:	je     30b51 <JS_CallInternal+0xa281>
   2dd94:	mov    %r13,%r12
   2dd97:	jmp    2775d <JS_CallInternal+0xe8d>
   2dd9c:	mov    -0x160(%rbp),%rax
   2dda3:	mov    %r12d,%edx
   2dda6:	mov    %rbx,%rsi
   2dda9:	mov    %r14,%rdi
   2ddac:	mov    %r13,0x30(%rax)
   2ddb0:	call   547e0 <js_unary_arith_slow>
   2ddb5:	test   %eax,%eax
   2ddb7:	je     2b8d5 <JS_CallInternal+0x5005>
   2ddbd:	mov    %r13,%r10
   2ddc0:	jmp    27000 <JS_CallInternal+0x730>
   2ddc5:	nopl   (%rax)
   2ddc8:	mov    %r13,%r10
   2ddcb:	jmp    27000 <JS_CallInternal+0x730>
   2ddd0:	mov    0x10(%r14),%rdi
   2ddd4:	mov    %rcx,%rsi
   2ddd7:	call   1f4e0 <__JS_FreeValueRT>
   2dddc:	jmp    2baf4 <JS_CallInternal+0x5224>
   2dde1:	mov    -0x160(%rbp),%rax
   2dde8:	mov    %r12d,%edx
   2ddeb:	mov    %rbx,%rsi
   2ddee:	mov    %r14,%rdi
   2ddf1:	mov    %r13,0x30(%rax)
   2ddf5:	call   547e0 <js_unary_arith_slow>
   2ddfa:	test   %eax,%eax
   2ddfc:	je     2bf11 <JS_CallInternal+0x5641>
   2de02:	mov    %r13,%r10
   2de05:	jmp    27000 <JS_CallInternal+0x730>
   2de0a:	nopw   0x0(%rax,%rax,1)
   2de10:	mov    -0x160(%rbp),%rax
   2de17:	mov    %r12d,%edx
   2de1a:	mov    %rbx,%rsi
   2de1d:	mov    %r14,%rdi
   2de20:	mov    %r13,0x30(%rax)
   2de24:	call   54cf0 <js_post_inc_slow>
   2de29:	test   %eax,%eax
   2de2b:	je     2becc <JS_CallInternal+0x55fc>
   2de31:	mov    %r13,%r10
   2de34:	jmp    27000 <JS_CallInternal+0x730>
   2de39:	nopl   0x0(%rax)
   2de40:	mov    -0x160(%rbp),%rax
   2de47:	mov    %r12d,%edx
   2de4a:	mov    %rbx,%rsi
   2de4d:	mov    %r14,%rdi
   2de50:	mov    %r13,0x30(%rax)
   2de54:	call   54cf0 <js_post_inc_slow>
   2de59:	test   %eax,%eax
   2de5b:	je     2be88 <JS_CallInternal+0x55b8>
   2de61:	mov    %r13,%r10
   2de64:	jmp    27000 <JS_CallInternal+0x730>
   2de69:	nopl   0x0(%rax)
   2de70:	and    $0x2,%r12d
   2de74:	je     2eb00 <JS_CallInternal+0x8230>
   2de7a:	sub    $0x8,%rsp
   2de7e:	mov    -0x40(%rbx),%rcx
   2de82:	mov    -0x38(%rbx),%r8
   2de86:	xor    %r9d,%r9d
   2de89:	push   $0x0
   2de8b:	mov    %r14,%rdi
   2de8e:	call   31990 <JS_CallFree>
   2de93:	pop    %r9
   2de95:	pop    %r10
   2de97:	mov    %rdx,%r12
   2de9a:	mov    -0x1f0(%rbp),%r10
   2dea1:	cmp    $0x6,%edx
   2dea4:	je     27000 <JS_CallInternal+0x730>
   2deaa:	mov    -0x8(%rbx),%rsi
   2deae:	cmp    $0xfffffff6,%esi
   2deb1:	jbe    2dec8 <JS_CallInternal+0x75f8>
   2deb3:	mov    -0x10(%rbx),%rcx
   2deb7:	mov    -0x4(%rcx),%edx
   2deba:	sub    $0x1,%edx
   2debd:	mov    %edx,-0x4(%rcx)
   2dec0:	test   %edx,%edx
   2dec2:	jle    30a27 <JS_CallInternal+0xa157>
   2dec8:	mov    %rax,-0x10(%rbx)
   2decc:	xor    %eax,%eax
   2dece:	mov    %r12,-0x8(%rbx)
   2ded2:	jmp    2971b <JS_CallInternal+0x2e4b>
   2ded7:	mov    %r9d,%edx
   2deda:	mov    %rbx,%rsi
   2dedd:	mov    %r14,%rdi
   2dee0:	mov    %r9d,-0x198(%rbp)
   2dee7:	mov    %r8,-0x1f0(%rbp)
   2deee:	mov    %r10,-0x210(%rbp)
   2def5:	call   3ee10 <expand_fast_array>
   2defa:	mov    -0x198(%rbp),%r9d
   2df01:	mov    -0x1f0(%rbp),%r8
   2df08:	cmp    $0xffffffff,%eax
   2df0b:	mov    -0x210(%rbp),%r10
   2df12:	je     30ac0 <JS_CallInternal+0xa1f0>
   2df18:	mov    %r9d,0x38(%rbx)
   2df1c:	xor    %eax,%eax
   2df1e:	xchg   %ax,%ax
   2df20:	movdqu (%r12,%rax,1),%xmm0
   2df26:	mov    0x30(%rbx),%rdx
   2df2a:	movups %xmm0,(%rdx,%rax,1)
   2df2e:	add    $0x10,%rax
   2df32:	cmp    %rax,%r8
   2df35:	jne    2df20 <JS_CallInternal+0x7650>
   2df37:	mov    0x20(%rbx),%rdx
   2df3b:	mov    -0x220(%rbp),%rsi
   2df42:	mov    0x8(%rdx),%rax
   2df46:	mov    (%rdx),%rcx
   2df49:	movq   $0x0,0x8(%rdx)
   2df51:	mov    %rsi,(%rdx)
   2df54:	cmp    $0xfffffff6,%eax
   2df57:	jbe    27ebc <JS_CallInternal+0x15ec>
   2df5d:	mov    -0x4(%rcx),%edx
   2df60:	sub    $0x1,%edx
   2df63:	mov    %edx,-0x4(%rcx)
   2df66:	test   %edx,%edx
   2df68:	jg     27ebc <JS_CallInternal+0x15ec>
   2df6e:	mov    0x10(%r14),%rdi
   2df72:	mov    %rax,%rdx
   2df75:	mov    %rcx,%rsi
   2df78:	call   1f4e0 <__JS_FreeValueRT>
   2df7d:	jmp    27ebc <JS_CallInternal+0x15ec>
   2df82:	mov    -0x150(%rbp),%rsi
   2df89:	add    0x30(%rsi),%r9
   2df8d:	cmpb   $0x0,0x11(%rcx)
   2df91:	je     2ef1a <JS_CallInternal+0x864a>
   2df97:	cmp    $0x3a,%r12d
   2df9b:	je     27520 <JS_CallInternal+0xc50>
   2dfa1:	mov    %r10,-0x1f0(%rbp)
   2dfa8:	mov    0x4(%r9),%esi
   2dfac:	mov    %r14,%rdi
   2dfaf:	cmp    $0x4,%edx
   2dfb2:	je     318ad <JS_CallInternal+0xafdd>
   2dfb8:	call   36dd0 <JS_ThrowTypeErrorReadOnly.part.0>
   2dfbd:	mov    -0x1f0(%rbp),%r10
   2dfc4:	jmp    27000 <JS_CallInternal+0x730>
   2dfc9:	nopl   0x0(%rax)
   2dfd0:	pxor   %xmm0,%xmm0
   2dfd4:	cvtsi2sd %rax,%xmm0
   2dfd9:	mov    $0x8,%eax
   2dfde:	jmp    2bd1d <JS_CallInternal+0x544d>
   2dfe3:	xchg   %rax,%rdx
   2dfe5:	mov    %r14,%rdi
   2dfe8:	mov    %rax,%rsi
   2dfeb:	call   22210 <JS_ToBoolFree>
   2dff0:	jmp    2b570 <JS_CallInternal+0x4ca0>
   2dff5:	mov    -0x160(%rbp),%rax
   2dffc:	mov    %rbx,%rsi
   2dfff:	mov    %r14,%rdi
   2e002:	mov    %r13,0x30(%rax)
   2e006:	call   54d70 <js_not_slow>
   2e00b:	test   %eax,%eax
   2e00d:	je     2bd9c <JS_CallInternal+0x54cc>
   2e013:	mov    %r13,%r10
   2e016:	jmp    27000 <JS_CallInternal+0x730>
   2e01b:	nopl   0x0(%rax,%rax,1)
   2e020:	mov    (%rax),%edx
   2e022:	and    $0x3ffffff,%edx
   2e028:	jne    2b30a <JS_CallInternal+0x4a3a>
   2e02e:	sub    $0x8,%rsp
   2e032:	mov    -0x10(%rbx),%r8
   2e036:	mov    -0x8(%rbx),%r9
   2e03a:	mov    %r11,%rdx
   2e03d:	mov    -0x160(%rbp),%rax
   2e044:	mov    %r10,-0x210(%rbp)
   2e04b:	mov    %r12,%rsi
   2e04e:	mov    %r14,%rdi
   2e051:	mov    %r11,-0x1f0(%rbp)
   2e058:	mov    %r10,0x30(%rax)
   2e05c:	push   $0x8000
   2e061:	push   %r11
   2e063:	push   %r12
   2e065:	call   32770 <JS_SetPropertyInternal>
   2e06a:	mov    -0x1f0(%rbp),%r11
   2e071:	add    $0x20,%rsp
   2e075:	mov    -0x210(%rbp),%r10
   2e07c:	cmp    $0xfffffff6,%r11d
   2e080:	jbe    2e097 <JS_CallInternal+0x77c7>
   2e082:	mov    -0x4(%r12),%ecx
   2e087:	lea    -0x1(%rcx),%edx
   2e08a:	mov    %edx,-0x4(%r12)
   2e08f:	test   %edx,%edx
   2e091:	jle    30878 <JS_CallInternal+0x9fa8>
   2e097:	sub    $0x20,%rbx
   2e09b:	test   %eax,%eax
   2e09d:	jns    2b381 <JS_CallInternal+0x4ab1>
   2e0a3:	jmp    27000 <JS_CallInternal+0x730>
   2e0a8:	nopl   0x0(%rax,%rax,1)
   2e0b0:	mov    0x1(%r13),%ecx
   2e0b4:	lea    0x1(%r13,%rcx,1),%rcx
   2e0b9:	cmpw   $0x1,0x12(%rdx)
   2e0be:	jne    2931d <JS_CallInternal+0x2a4d>
   2e0c4:	testb  $0x8,0x10(%rdx)
   2e0c8:	jne    2931d <JS_CallInternal+0x2a4d>
   2e0ce:	mov    (%rcx),%rsi
   2e0d1:	cmp    %rsi,0x18(%rdx)
   2e0d5:	jne    2931d <JS_CallInternal+0x2a4d>
   2e0db:	mov    0x8(%rcx),%eax
   2e0de:	lea    0x10(%rbx),%rcx
   2e0e2:	shl    $0x4,%rax
   2e0e6:	add    0x20(%rdx),%rax
   2e0ea:	mov    (%rax),%rdx
   2e0ed:	mov    0x8(%rax),%rax
   2e0f1:	cmp    $0xfffffff6,%eax
   2e0f4:	jbe    2e0fa <JS_CallInternal+0x782a>
   2e0f6:	addl   $0x1,-0x4(%rdx)
   2e0fa:	mov    %rax,0x8(%rbx)
   2e0fe:	lea    0x5(%r13),%rax
   2e102:	mov    %rdx,(%rbx)
   2e105:	lea    0x1(%rax),%r13
   2e109:	movzbl (%rax),%eax
   2e10c:	mov    %rcx,%rbx
   2e10f:	mov    %rax,%r12
   2e112:	jmp    *(%r15,%rax,8)
   2e116:	cs nopw 0x0(%rax,%rax,1)
   2e120:	cmp    $0x43,%r12d
   2e124:	jne    27cab <JS_CallInternal+0x13db>
   2e12a:	jmp    27c68 <JS_CallInternal+0x1398>
   2e12f:	nop
   2e130:	cmp    $0x46,%r12d
   2e134:	jne    2d74e <JS_CallInternal+0x6e7e>
   2e13a:	mov    -0x30(%rbx),%rax
   2e13e:	cmpw   $0x2,0x12(%rax)
   2e143:	je     2d74e <JS_CallInternal+0x6e7e>
   2e149:	lea    -0x30(%rbx),%r11
   2e14d:	mov    -0x20(%rbx),%rcx
   2e151:	mov    -0x18(%rbx),%r8
   2e155:	mov    %r13,%rsi
   2e158:	mov    %r11,-0x1f0(%rbp)
   2e15f:	mov    -0x30(%rbx),%rdx
   2e163:	push   -0x8(%rbx)
   2e166:	mov    -0x150(%rbp),%rdi
   2e16d:	push   -0x10(%rbx)
   2e170:	call   19d00 <typed_put_extra.isra.0>
   2e175:	pop    %r11
   2e177:	mov    -0x1f0(%rbp),%r11
   2e17e:	test   %eax,%eax
   2e180:	pop    %r12
   2e182:	je     2d752 <JS_CallInternal+0x6e82>
   2e188:	mov    -0x30(%rbx),%rsi
   2e18c:	mov    0x8(%r11),%rdx
   2e190:	mov    %r14,%rdi
   2e193:	add    $0x1,%r13
   2e197:	call   1f660 <JS_FreeValue>
   2e19c:	movzbl -0x1(%r13),%eax
   2e1a1:	mov    -0x1f0(%rbp),%rbx
   2e1a8:	mov    %rax,%r12
   2e1ab:	mov    (%r15,%rax,8),%rax
   2e1af:	jmp    *%rax
   2e1b1:	mov    -0x160(%rbp),%rdi
   2e1b8:	mov    %rdx,%r11
   2e1bb:	mov    %rsi,%r12
   2e1be:	mov    %rcx,%rdx
   2e1c1:	mov    %rdx,%r8
   2e1c4:	mov    %rax,%rcx
   2e1c7:	mov    %r11,%rsi
   2e1ca:	mov    %r12,%rdx
   2e1cd:	mov    %r13,0x30(%rdi)
   2e1d1:	mov    %r14,%rdi
   2e1d4:	call   32060 <JS_GetPropertyValue>
   2e1d9:	mov    %rax,%rcx
   2e1dc:	mov    %rdx,%rax
   2e1df:	cmp    $0x6,%edx
   2e1e2:	je     3119a <JS_CallInternal+0xa8ca>
   2e1e8:	mov    %rcx,%rdx
   2e1eb:	jmp    283e9 <JS_CallInternal+0x1b19>
   2e1f0:	mov    0x1(%r13),%ecx
   2e1f4:	lea    0x1(%r13,%rcx,1),%rcx
   2e1f9:	cmpw   $0x1,0x12(%rdx)
   2e1fe:	jne    29ba2 <JS_CallInternal+0x32d2>
   2e204:	testb  $0x8,0x10(%rdx)
   2e208:	jne    29ba2 <JS_CallInternal+0x32d2>
   2e20e:	mov    (%rcx),%rsi
   2e211:	cmp    %rsi,0x18(%rdx)
   2e215:	jne    29ba2 <JS_CallInternal+0x32d2>
   2e21b:	mov    0x8(%rcx),%eax
   2e21e:	lea    0x10(%rbx),%rcx
   2e222:	shl    $0x4,%rax
   2e226:	add    0x20(%rdx),%rax
   2e22a:	mov    (%rax),%rdx
   2e22d:	mov    0x8(%rax),%rax
   2e231:	cmp    $0xfffffff6,%eax
   2e234:	jbe    2e23a <JS_CallInternal+0x796a>
   2e236:	addl   $0x1,-0x4(%rdx)
   2e23a:	mov    %rax,0x8(%rbx)
   2e23e:	lea    0x5(%r13),%rax
   2e242:	mov    %rdx,(%rbx)
   2e245:	lea    0x1(%rax),%r13
   2e249:	movzbl (%rax),%eax
   2e24c:	mov    %rcx,%rbx
   2e24f:	mov    %rax,%r12
   2e252:	jmp    *(%r15,%rax,8)
   2e256:	cs nopw 0x0(%rax,%rax,1)
   2e260:	xor    %ecx,%ecx
   2e262:	mov    $0x3,%r8d
   2e268:	jmp    28bbe <JS_CallInternal+0x22ee>
   2e26d:	mov    %r10,-0x230(%rbp)
   2e274:	mov    %r11d,%r9d
   2e277:	xor    %ecx,%ecx
   2e279:	mov    %r14,%rdi
   2e27c:	mov    -0x198(%rbp),%rsi
   2e283:	mov    -0x210(%rbp),%rdx
   2e28a:	movq   $0x0,-0x2a0(%rbp)
   2e295:	mov    $0x3,%r8d
   2e29b:	movq   $0x3,-0x298(%rbp)
   2e2a6:	push   $0x2
   2e2a8:	push   %r12
   2e2aa:	push   -0x298(%rbp)
   2e2b0:	push   -0x2a0(%rbp)
   2e2b6:	mov    %r11d,-0x220(%rbp)
   2e2bd:	call   268d0 <JS_CallInternal>
   2e2c2:	mov    -0x230(%rbp),%r10
   2e2c9:	mov    -0x220(%rbp),%r11d
   2e2d0:	add    $0x20,%rsp
   2e2d4:	mov    %rax,-0x198(%rbp)
   2e2db:	mov    %rdx,-0x188(%rbp)
   2e2e2:	jmp    28c14 <JS_CallInternal+0x2344>
   2e2e7:	xor    %ecx,%ecx
   2e2e9:	mov    $0x3,%r8d
   2e2ef:	jmp    28f65 <JS_CallInternal+0x2695>
   2e2f4:	mov    -0x1f0(%rbp),%rax
   2e2fb:	mov    %r9,%rdx
   2e2fe:	mov    %r10,%rcx
   2e301:	mov    %r12,%r8
   2e304:	mov    %r14,%rdi
   2e307:	mov    %r9,-0x220(%rbp)
   2e30e:	mov    %rax,%rsi
   2e311:	mov    %r10,-0x210(%rbp)
   2e318:	mov    %r12,-0x208(%rbp)
   2e31f:	call   35e30 <JS_CheckBrand>
   2e324:	cmp    $0xffffffff,%eax
   2e327:	je     31923 <JS_CallInternal+0xb053>
   2e32d:	mov    -0x210(%rbp),%r10
   2e334:	mov    -0x208(%rbp),%r11
   2e33b:	movslq %eax,%rcx
   2e33e:	mov    -0x220(%rbp),%r9
   2e345:	jmp    2b047 <JS_CallInternal+0x4777>
   2e34a:	mov    -0x160(%rbp),%rax
   2e351:	sub    $0x8,%rsp
   2e355:	xor    %ecx,%ecx
   2e357:	xor    %r9d,%r9d
   2e35a:	mov    %r10,-0x1f0(%rbp)
   2e361:	xor    %r8d,%r8d
   2e364:	mov    %r14,%rdi
   2e367:	mov    %r10,0x30(%rax)
   2e36b:	mov    -0x158(%rbp),%rax
   2e372:	mov    0x4d8(%rax),%rsi
   2e379:	mov    0x4e0(%rax),%rdx
   2e380:	push   $0x0
   2e382:	call   34d30 <build_backtrace>
   2e387:	pop    %rcx
   2e388:	mov    -0x1f0(%rbp),%r10
   2e38f:	pop    %rsi
   2e390:	jmp    27022 <JS_CallInternal+0x752>
   2e395:	mov    %rax,%rsi
   2e398:	mov    %r14,%rdi
   2e39b:	mov    %r10,-0x1f0(%rbp)
   2e3a2:	call   22210 <JS_ToBoolFree>
   2e3a7:	mov    -0x1f0(%rbp),%r10
   2e3ae:	jmp    2d1f9 <JS_CallInternal+0x6929>
   2e3b3:	movq   $0x0,(%rbx)
   2e3ba:	movq   $0x1,0x8(%rbx)
   2e3c2:	jmp    2a71f <JS_CallInternal+0x3e4f>
   2e3c7:	mov    %r10,-0x200(%rbp)
   2e3ce:	mov    -0x1f0(%rbp),%r9d
   2e3d5:	xor    %ecx,%ecx
   2e3d7:	mov    %r14,%rdi
   2e3da:	mov    -0x220(%rbp),%rsi
   2e3e1:	mov    -0x230(%rbp),%rdx
   2e3e8:	movq   $0x0,-0x2b0(%rbp)
   2e3f3:	mov    $0x3,%r8d
   2e3f9:	movq   $0x3,-0x2a8(%rbp)
   2e404:	push   $0x0
   2e406:	push   %r12
   2e408:	push   -0x2a8(%rbp)
   2e40e:	push   -0x2b0(%rbp)
   2e414:	call   268d0 <JS_CallInternal>
   2e419:	mov    -0x200(%rbp),%r10
   2e420:	add    $0x20,%rsp
   2e424:	mov    %rax,-0x130(%rbp)
   2e42b:	mov    %rdx,-0x128(%rbp)
   2e432:	mov    %rax,-0x198(%rbp)
   2e439:	mov    %rdx,-0x188(%rbp)
   2e440:	jmp    28fab <JS_CallInternal+0x26db>
   2e445:	mov    %rax,%rsi
   2e448:	mov    %r14,%rdi
   2e44b:	mov    %r10,-0x1f0(%rbp)
   2e452:	call   22210 <JS_ToBoolFree>
   2e457:	mov    -0x1f0(%rbp),%r10
   2e45e:	jmp    2cf1e <JS_CallInternal+0x664e>
   2e463:	mov    %rax,%rsi
   2e466:	mov    %r14,%rdi
   2e469:	mov    %r10,-0x1f0(%rbp)
   2e470:	call   22210 <JS_ToBoolFree>
   2e475:	mov    -0x1f0(%rbp),%r10
   2e47c:	jmp    2b805 <JS_CallInternal+0x4f35>
   2e481:	mov    %rax,%rsi
   2e484:	mov    %r14,%rdi
   2e487:	mov    %r10,-0x1f0(%rbp)
   2e48e:	call   22210 <JS_ToBoolFree>
   2e493:	mov    -0x1f0(%rbp),%r10
   2e49a:	jmp    2b7af <JS_CallInternal+0x4edf>
   2e49f:	mov    0x10(%r14),%rdi
   2e4a3:	mov    %rcx,%rsi
   2e4a6:	call   1f4e0 <__JS_FreeValueRT>
   2e4ab:	jmp    28018 <JS_CallInternal+0x1748>
   2e4b0:	mov    0x10(%r14),%rdi
   2e4b4:	mov    %rax,%rdx
   2e4b7:	mov    %rcx,%rsi
   2e4ba:	call   1f4e0 <__JS_FreeValueRT>
   2e4bf:	jmp    28039 <JS_CallInternal+0x1769>
   2e4c4:	mov    0x10(%r14),%rdi
   2e4c8:	mov    0x448(%rdi),%rax
   2e4cf:	mov    (%rax,%r12,8),%rsi
   2e4d3:	mov    -0x4(%rsi),%eax
   2e4d6:	sub    $0x1,%eax
   2e4d9:	mov    %eax,-0x4(%rsi)
   2e4dc:	test   %eax,%eax
   2e4de:	jg     281d9 <JS_CallInternal+0x1909>
   2e4e4:	call   170e0 <JS_FreeAtomStruct>
   2e4e9:	mov    -0x200(%rbp),%r11
   2e4f0:	jmp    281d9 <JS_CallInternal+0x1909>
   2e4f5:	cmp    $0xfffffffa,%eax
   2e4f8:	jge    2e4ff <JS_CallInternal+0x7c2f>
   2e4fa:	cmp    $0xfffffff8,%eax
   2e4fd:	jge    2e56c <JS_CallInternal+0x7c9c>
   2e4ff:	mov    -0x10(%rbx),%rsi
   2e503:	mov    -0x8(%rbx),%rdx
   2e507:	mov    $0x1,%ecx
   2e50c:	mov    %r14,%rdi
   2e50f:	mov    -0x160(%rbp),%rax
   2e516:	mov    %r13,0x30(%rax)
   2e51a:	call   453f0 <JS_ToStringInternal>
   2e51f:	mov    %r13,%r10
   2e522:	mov    %rax,-0x198(%rbp)
   2e529:	mov    %rdx,%r12
   2e52c:	mov    %rdx,-0x188(%rbp)
   2e533:	cmp    $0x6,%edx
   2e536:	je     27000 <JS_CallInternal+0x730>
   2e53c:	mov    -0x8(%rbx),%rax
   2e540:	cmp    $0xfffffff6,%eax
   2e543:	jbe    2e55a <JS_CallInternal+0x7c8a>
   2e545:	mov    -0x10(%rbx),%rcx
   2e549:	mov    -0x4(%rcx),%esi
   2e54c:	lea    -0x1(%rsi),%edx
   2e54f:	mov    %edx,-0x4(%rcx)
   2e552:	test   %edx,%edx
   2e554:	jle    30d93 <JS_CallInternal+0xa4c3>
   2e55a:	mov    -0x198(%rbp),%rax
   2e561:	mov    %r12,-0x8(%rbx)
   2e565:	mov    %rax,-0x10(%rbx)
   2e569:	mov    %r12,%rax
   2e56c:	mov    -0x160(%rbp),%rcx
   2e573:	mov    -0x10(%rbx),%rdx
   2e577:	mov    %r13,0x30(%rcx)
   2e57b:	cmp    $0xfffffff6,%eax
   2e57e:	jbe    2e584 <JS_CallInternal+0x7cb4>
   2e580:	addl   $0x1,-0x4(%rdx)
   2e584:	xchg   %rax,%rdx
   2e586:	mov    -0x20(%rbx),%rsi
   2e58a:	mov    %r14,%rdi
   2e58d:	mov    %rdx,%r8
   2e590:	mov    -0x18(%rbx),%rdx
   2e594:	mov    %rax,%rcx
   2e597:	call   32060 <JS_GetPropertyValue>
   2e59c:	mov    %r13,%r10
   2e59f:	mov    %rax,%rcx
   2e5a2:	mov    %rdx,%rax
   2e5a5:	cmp    $0x6,%edx
   2e5a8:	je     27000 <JS_CallInternal+0x730>
   2e5ae:	mov    %rcx,%rdx
   2e5b1:	jmp    28379 <JS_CallInternal+0x1aa9>
   2e5b6:	testb  $0x8,0x10(%rax)
   2e5ba:	jne    2b477 <JS_CallInternal+0x4ba7>
   2e5c0:	mov    (%rsi),%rdx
   2e5c3:	mov    0x18(%rax),%rcx
   2e5c7:	test   $0x1,%dl
   2e5ca:	je     3059f <JS_CallInternal+0x9ccf>
   2e5d0:	and    $0xfffffffffffffffc,%rdx
   2e5d4:	cmp    %rcx,(%rdx)
   2e5d7:	jne    2b477 <JS_CallInternal+0x4ba7>
   2e5dd:	mov    0xc(%rsi),%eax
   2e5e0:	mov    0x10(%r14),%rcx
   2e5e4:	and    $0x3f,%eax
   2e5e7:	mov    0x8a4(%rcx,%rax,4),%eax
   2e5ee:	cmp    %eax,0x10(%rdx)
   2e5f1:	jne    2b477 <JS_CallInternal+0x4ba7>
   2e5f7:	mov    0x8(%rdx),%rax
   2e5fb:	mov    0x8(%rsi),%edx
   2e5fe:	shl    $0x4,%rdx
   2e602:	add    0x20(%rax),%rdx
   2e606:	mov    (%rdx),%rax
   2e609:	mov    0x8(%rdx),%rdx
   2e60d:	cmp    $0xfffffff6,%edx
   2e610:	jbe    2b4a9 <JS_CallInternal+0x4bd9>
   2e616:	addl   $0x1,-0x4(%rax)
   2e61a:	jmp    2b4a9 <JS_CallInternal+0x4bd9>
   2e61f:	nop
   2e620:	mov    0x10(%r14),%rdi
   2e624:	mov    %r9d,%eax
   2e627:	mov    0x448(%rdi),%rdx
   2e62e:	mov    (%rdx,%rax,8),%rsi
   2e632:	mov    -0x4(%rsi),%eax
   2e635:	sub    $0x1,%eax
   2e638:	mov    %eax,-0x4(%rsi)
   2e63b:	test   %eax,%eax
   2e63d:	jg     2adf9 <JS_CallInternal+0x4529>
   2e643:	mov    %ecx,-0x220(%rbp)
   2e649:	call   170e0 <JS_FreeAtomStruct>
   2e64e:	mov    -0x220(%rbp),%ecx
   2e654:	jmp    2adf9 <JS_CallInternal+0x4529>
   2e659:	testb  $0x8,0x10(%rax)
   2e65d:	jne    2b4ea <JS_CallInternal+0x4c1a>
   2e663:	mov    (%rsi),%rcx
   2e666:	cmp    %rcx,0x18(%rax)
   2e66a:	jne    2b4ea <JS_CallInternal+0x4c1a>
   2e670:	mov    0x8(%rsi),%edx
   2e673:	shl    $0x4,%rdx
   2e677:	add    0x20(%rax),%rdx
   2e67b:	mov    0x8(%rdx),%r12
   2e67f:	mov    (%rdx),%rax
   2e682:	cmp    $0xfffffff6,%r12d
   2e686:	jbe    2b51c <JS_CallInternal+0x4c4c>
   2e68c:	addl   $0x1,-0x4(%rax)
   2e690:	jmp    2b51c <JS_CallInternal+0x4c4c>
   2e695:	nopl   (%rax)
   2e698:	mov    -0x160(%rbp),%rax
   2e69f:	xor    %edx,%edx
   2e6a1:	mov    %rbx,%rsi
   2e6a4:	mov    %r14,%rdi
   2e6a7:	mov    %r13,0x30(%rax)
   2e6ab:	call   5f350 <js_eq_slow>
   2e6b0:	test   %eax,%eax
   2e6b2:	je     2bba9 <JS_CallInternal+0x52d9>
   2e6b8:	mov    %r13,%r10
   2e6bb:	jmp    27000 <JS_CallInternal+0x730>
   2e6c0:	mov    0x10(%r14),%rdi
   2e6c4:	mov    0x448(%rdi),%rax
   2e6cb:	mov    (%rax,%r12,8),%rsi
   2e6cf:	mov    -0x4(%rsi),%eax
   2e6d2:	sub    $0x1,%eax
   2e6d5:	mov    %eax,-0x4(%rsi)
   2e6d8:	test   %eax,%eax
   2e6da:	jg     2c810 <JS_CallInternal+0x5f40>
   2e6e0:	call   170e0 <JS_FreeAtomStruct>
   2e6e5:	mov    -0x210(%rbp),%r11
   2e6ec:	jmp    2c810 <JS_CallInternal+0x5f40>
   2e6f1:	mov    0x10(%r14),%rdi
   2e6f5:	mov    0x448(%rdi),%rax
   2e6fc:	mov    (%rax,%rcx,8),%rsi
   2e700:	mov    -0x4(%rsi),%eax
   2e703:	sub    $0x1,%eax
   2e706:	mov    %eax,-0x4(%rsi)
   2e709:	test   %eax,%eax
   2e70b:	jg     2ca66 <JS_CallInternal+0x6196>
   2e711:	mov    %r10,-0x210(%rbp)
   2e718:	call   170e0 <JS_FreeAtomStruct>
   2e71d:	mov    -0x210(%rbp),%r10
   2e724:	jmp    2ca66 <JS_CallInternal+0x6196>
   2e729:	cmp    %eax,%ecx
   2e72b:	jne    2d74e <JS_CallInternal+0x6e7e>
   2e731:	movzbl 0x10(%rdx),%ecx
   2e735:	test   $0x10,%cl
   2e738:	je     2d74e <JS_CallInternal+0x6e7e>
   2e73e:	and    $0x2,%ecx
   2e741:	je     2d74e <JS_CallInternal+0x6e7e>
   2e747:	mov    0x18(%rdx),%rdi
   2e74b:	mov    0x30(%rdi),%rcx
   2e74f:	test   %rcx,%rcx
   2e752:	je     2e75e <JS_CallInternal+0x7e8e>
   2e754:	testb  $0x1,0x10(%rcx)
   2e758:	je     2d74e <JS_CallInternal+0x6e7e>
   2e75e:	mov    0x20(%rdx),%rsi
   2e762:	lea    -0x30(%rbx),%r11
   2e766:	mov    0x8(%rsi),%r8d
   2e76a:	test   %r8d,%r8d
   2e76d:	jne    2d752 <JS_CallInternal+0x6e82>
   2e773:	lea    0x1(%rax),%ecx
   2e776:	cmp    %ecx,0x28(%rdx)
   2e779:	jb     2d752 <JS_CallInternal+0x6e82>
   2e77f:	cmp    %ecx,(%rsi)
   2e781:	jae    2e79e <JS_CallInternal+0x7ece>
   2e783:	mov    0x18(%rdi),%r8d
   2e787:	testb  $0x8,0x3f(%rdi,%r8,4)
   2e78d:	je     2d752 <JS_CallInternal+0x6e82>
   2e793:	mov    %ecx,%edi
   2e795:	mov    %rdi,(%rsi)
   2e798:	xor    %edi,%edi
   2e79a:	mov    %rdi,0x8(%rsi)
   2e79e:	mov    %ecx,0x38(%rdx)
   2e7a1:	mov    %eax,%eax
   2e7a3:	movdqu -0x10(%rbx),%xmm0
   2e7a8:	shl    $0x4,%rax
   2e7ac:	add    0x30(%rdx),%rax
   2e7b0:	movups %xmm0,(%rax)
   2e7b3:	jmp    28018 <JS_CallInternal+0x1748>
   2e7b8:	nopl   0x0(%rax,%rax,1)
   2e7c0:	mov    0x10(%r14),%rdi
   2e7c4:	mov    0x448(%rdi),%rax
   2e7cb:	mov    (%rax,%rcx,8),%rsi
   2e7cf:	mov    -0x4(%rsi),%eax
   2e7d2:	sub    $0x1,%eax
   2e7d5:	mov    %eax,-0x4(%rsi)
   2e7d8:	test   %eax,%eax
   2e7da:	jg     2b131 <JS_CallInternal+0x4861>
   2e7e0:	mov    %r8d,-0x230(%rbp)
   2e7e7:	call   170e0 <JS_FreeAtomStruct>
   2e7ec:	mov    -0x230(%rbp),%r8d
   2e7f3:	jmp    2b131 <JS_CallInternal+0x4861>
   2e7f8:	lea    0xaed4a(%rip),%rsi        # dd549 <_IO_stdin_used+0x549>
   2e7ff:	mov    %r14,%rdi
   2e802:	xor    %eax,%eax
   2e804:	call   35a80 <JS_ThrowTypeError>
   2e809:	mov    -0x220(%rbp),%r8
   2e810:	cmp    $0xfffffff6,%ebx
   2e813:	jbe    2e833 <JS_CallInternal+0x7f63>
   2e815:	mov    -0x210(%rbp),%rcx
   2e81c:	mov    -0x4(%rcx),%eax
   2e81f:	mov    %eax,-0x220(%rbp)
   2e825:	sub    $0x1,%eax
   2e828:	mov    %eax,-0x4(%rcx)
   2e82b:	test   %eax,%eax
   2e82d:	jle    30e1f <JS_CallInternal+0xa54f>
   2e833:	cmpl   $0xfffffff6,-0x230(%rbp)
   2e83a:	jbe    2e85a <JS_CallInternal+0x7f8a>
   2e83c:	mov    -0x1f0(%rbp),%rbx
   2e843:	mov    -0x4(%rbx),%eax
   2e846:	mov    %eax,-0x210(%rbp)
   2e84c:	sub    $0x1,%eax
   2e84f:	mov    %eax,-0x4(%rbx)
   2e852:	test   %eax,%eax
   2e854:	jle    30e41 <JS_CallInternal+0xa571>
   2e85a:	mov    $0x6,%edx
   2e85f:	xor    %eax,%eax
   2e861:	jmp    28d9a <JS_CallInternal+0x24ca>
   2e866:	mov    -0x160(%rbp),%rax
   2e86d:	mov    $0x1,%edx
   2e872:	mov    %rbx,%rsi
   2e875:	mov    %r14,%rdi
   2e878:	mov    %r13,0x30(%rax)
   2e87c:	call   5f350 <js_eq_slow>
   2e881:	test   %eax,%eax
   2e883:	je     2bb57 <JS_CallInternal+0x5287>
   2e889:	mov    %r13,%r10
   2e88c:	jmp    27000 <JS_CallInternal+0x730>
   2e891:	nopl   0x0(%rax)
   2e898:	mov    (%rax),%edx
   2e89a:	and    $0x3ffffff,%edx
   2e8a0:	jne    2ad44 <JS_CallInternal+0x4474>
   2e8a6:	mov    0x180(%r14),%rsi
   2e8ad:	mov    0x188(%r14),%rdx
   2e8b4:	mov    %r12d,%ecx
   2e8b7:	mov    %r14,%rdi
   2e8ba:	mov    %r10,-0x1f0(%rbp)
   2e8c1:	call   72840 <JS_HasProperty>
   2e8c6:	mov    -0x1f0(%rbp),%r10
   2e8cd:	test   %eax,%eax
   2e8cf:	js     27000 <JS_CallInternal+0x730>
   2e8d5:	mov    $0x1,%eax
   2e8da:	je     2ad58 <JS_CallInternal+0x4488>
   2e8e0:	mov    0x180(%r14),%rsi
   2e8e7:	xor    %r8d,%r8d
   2e8ea:	mov    %r12d,%ecx
   2e8ed:	mov    %r14,%rdi
   2e8f0:	mov    0x188(%r14),%rdx
   2e8f7:	call   504a0 <JS_DeleteProperty>
   2e8fc:	mov    -0x1f0(%rbp),%r10
   2e903:	test   %eax,%eax
   2e905:	js     27000 <JS_CallInternal+0x730>
   2e90b:	setne  %al
   2e90e:	movzbl %al,%eax
   2e911:	jmp    2ad58 <JS_CallInternal+0x4488>
   2e916:	mov    0x10(%r14),%rdi
   2e91a:	mov    0x448(%rdi),%rsi
   2e921:	mov    (%rsi,%r12,8),%r8
   2e925:	mov    -0x4(%r8),%esi
   2e929:	sub    $0x1,%esi
   2e92c:	mov    %esi,-0x4(%r8)
   2e930:	test   %esi,%esi
   2e932:	jg     282fd <JS_CallInternal+0x1a2d>
   2e938:	mov    %r8,%rsi
   2e93b:	mov    %rdx,-0x220(%rbp)
   2e942:	mov    %rdx,-0x210(%rbp)
   2e949:	mov    %rax,-0x1f0(%rbp)
   2e950:	call   170e0 <JS_FreeAtomStruct>
   2e955:	mov    -0x220(%rbp),%rdx
   2e95c:	mov    -0x210(%rbp),%rcx
   2e963:	mov    -0x1f0(%rbp),%rax
   2e96a:	jmp    282fd <JS_CallInternal+0x1a2d>
   2e96f:	mov    0x10(%r14),%rdi
   2e973:	mov    %rax,%rdx
   2e976:	mov    %ecx,-0x220(%rbp)
   2e97c:	call   1f4e0 <__JS_FreeValueRT>
   2e981:	mov    -0x220(%rbp),%ecx
   2e987:	jmp    27900 <JS_CallInternal+0x1030>
   2e98c:	mov    -0x160(%rbp),%rdx
   2e993:	mov    -0x158(%rbp),%rdi
   2e99a:	mov    %rax,%rsi
   2e99d:	call   23cc0 <close_var_refs>
   2e9a2:	jmp    26f5e <JS_CallInternal+0x68e>
   2e9a7:	mov    -0x160(%rbp),%rax
   2e9ae:	mov    %r12d,%edx
   2e9b1:	mov    %rbx,%rsi
   2e9b4:	mov    %r14,%rdi
   2e9b7:	mov    %r13,0x30(%rax)
   2e9bb:	call   547e0 <js_unary_arith_slow>
   2e9c0:	test   %eax,%eax
   2e9c2:	je     2cb1d <JS_CallInternal+0x624d>
   2e9c8:	mov    %r13,%r10
   2e9cb:	jmp    27000 <JS_CallInternal+0x730>
   2e9d0:	cmp    $0xfffffff6,%r8d
   2e9d4:	jbe    2e9e9 <JS_CallInternal+0x8119>
   2e9d6:	mov    -0x4(%r10),%eax
   2e9da:	sub    $0x1,%eax
   2e9dd:	mov    %eax,-0x4(%r10)
   2e9e1:	test   %eax,%eax
   2e9e3:	jle    3132f <JS_CallInternal+0xaa5f>
   2e9e9:	mov    $0x1,%eax
   2e9ee:	jmp    2b1dd <JS_CallInternal+0x490d>
   2e9f3:	mov    0x10(%r14),%rdi
   2e9f7:	mov    -0x1f0(%rbp),%eax
   2e9fd:	mov    0x448(%rdi),%rdx
   2ea04:	mov    (%rdx,%rax,8),%rsi
   2ea08:	mov    -0x4(%rsi),%eax
   2ea0b:	sub    $0x1,%eax
   2ea0e:	mov    %eax,-0x4(%rsi)
   2ea11:	test   %eax,%eax
   2ea13:	jg     2d851 <JS_CallInternal+0x6f81>
   2ea19:	mov    %ecx,-0x1f0(%rbp)
   2ea1f:	call   170e0 <JS_FreeAtomStruct>
   2ea24:	mov    -0x1f0(%rbp),%ecx
   2ea2a:	jmp    2d851 <JS_CallInternal+0x6f81>
   2ea2f:	cmp    $0xfffffff6,%r8d
   2ea33:	jbe    2ea48 <JS_CallInternal+0x8178>
   2ea35:	mov    -0x4(%r10),%eax
   2ea39:	sub    $0x1,%eax
   2ea3c:	mov    %eax,-0x4(%r10)
   2ea40:	test   %eax,%eax
   2ea42:	jle    3145e <JS_CallInternal+0xab8e>
   2ea48:	xor    %r12d,%r12d
   2ea4b:	jmp    2b22e <JS_CallInternal+0x495e>
   2ea50:	mov    $0xffffffff,%ecx
   2ea55:	jmp    278e2 <JS_CallInternal+0x1012>
   2ea5a:	mov    0x10(%r14),%rdi
   2ea5e:	mov    %rcx,%rsi
   2ea61:	call   1f4e0 <__JS_FreeValueRT>
   2ea66:	jmp    27541 <JS_CallInternal+0xc71>
   2ea6b:	mov    0x10(%r14),%rdi
   2ea6f:	mov    %eax,%eax
   2ea71:	mov    0x448(%rdi),%rdx
   2ea78:	mov    (%rdx,%rax,8),%rsi
   2ea7c:	mov    -0x4(%rsi),%eax
   2ea7f:	sub    $0x1,%eax
   2ea82:	mov    %eax,-0x4(%rsi)
   2ea85:	test   %eax,%eax
   2ea87:	jg     2b047 <JS_CallInternal+0x4777>
   2ea8d:	mov    %r10,-0x230(%rbp)
   2ea94:	mov    %r11,-0x228(%rbp)
   2ea9b:	mov    %r9,-0x220(%rbp)
   2eaa2:	mov    %rcx,-0x210(%rbp)
   2eaa9:	call   170e0 <JS_FreeAtomStruct>
   2eaae:	mov    -0x230(%rbp),%r10
   2eab5:	mov    -0x228(%rbp),%r11
   2eabc:	mov    -0x220(%rbp),%r9
   2eac3:	mov    -0x210(%rbp),%rcx
   2eaca:	jmp    2b047 <JS_CallInternal+0x4777>
   2eacf:	xor    %r12d,%r12d
   2ead2:	jmp    2d326 <JS_CallInternal+0x6a56>
   2ead7:	mov    -0x160(%rbp),%rax
   2eade:	mov    %r12d,%edx
   2eae1:	mov    %rbx,%rsi
   2eae4:	mov    %r14,%rdi
   2eae7:	mov    %r13,0x30(%rax)
   2eaeb:	call   547e0 <js_unary_arith_slow>
   2eaf0:	test   %eax,%eax
   2eaf2:	je     2c743 <JS_CallInternal+0x5e73>
   2eaf8:	mov    %r13,%r10
   2eafb:	jmp    27000 <JS_CallInternal+0x730>
   2eb00:	sub    $0x8,%rsp
   2eb04:	lea    -0x10(%rbx),%rax
   2eb08:	mov    -0x40(%rbx),%rcx
   2eb0c:	mov    -0x38(%rbx),%r8
   2eb10:	mov    %r10,-0x1f0(%rbp)
   2eb17:	mov    $0x1,%r9d
   2eb1d:	push   %rax
   2eb1e:	jmp    2de8b <JS_CallInternal+0x75bb>
   2eb23:	mov    -0x150(%rbp),%rsi
   2eb2a:	mov    0x30(%rsi),%rax
   2eb2e:	add    %rcx,%rax
   2eb31:	mov    0x4(%rax),%ecx
   2eb34:	testb  $0x8,(%rax)
   2eb37:	jne    31757 <JS_CallInternal+0xae87>
   2eb3d:	mov    -0x160(%rbp),%rax
   2eb44:	sub    $0x8,%rsp
   2eb48:	sub    $0x37,%r12d
   2eb4c:	mov    %r10,-0x1f0(%rbp)
   2eb53:	mov    0x180(%r14),%r8
   2eb5a:	mov    0x188(%r14),%r9
   2eb61:	mov    %r14,%rdi
   2eb64:	mov    %r10,0x30(%rax)
   2eb68:	mov    0x180(%r14),%rsi
   2eb6f:	mov    0x188(%r14),%rdx
   2eb76:	push   %r12
   2eb78:	call   31a20 <JS_GetPropertyInternal>
   2eb7d:	mov    -0x1f0(%rbp),%r10
   2eb84:	mov    %rdx,0x8(%rbx)
   2eb88:	cmpl   $0x6,0x8(%rbx)
   2eb8c:	mov    %rax,(%rbx)
   2eb8f:	pop    %r8
   2eb91:	pop    %r9
   2eb93:	jne    2759f <JS_CallInternal+0xccf>
   2eb99:	jmp    27000 <JS_CallInternal+0x730>
   2eb9e:	xchg   %ax,%ax
   2eba0:	mov    0x8(%r12),%rsi
   2eba5:	cmp    $0xfffffff6,%esi
   2eba8:	jbe    2ebbf <JS_CallInternal+0x82ef>
   2ebaa:	mov    (%r12),%rdi
   2ebae:	mov    -0x4(%rdi),%edx
   2ebb1:	sub    $0x1,%edx
   2ebb4:	mov    %edx,-0x4(%rdi)
   2ebb7:	test   %edx,%edx
   2ebb9:	jle    312cf <JS_CallInternal+0xa9ff>
   2ebbf:	movq   $0x0,(%r12)
   2ebc7:	movq   $0x3,0x8(%r12)
   2ebd0:	test   %r8d,%r8d
   2ebd3:	js     27000 <JS_CallInternal+0x730>
   2ebd9:	cmp    $0xfffffff6,%eax
   2ebdc:	jbe    2ebef <JS_CallInternal+0x831f>
   2ebde:	mov    -0x4(%rcx),%esi
   2ebe1:	lea    -0x1(%rsi),%edx
   2ebe4:	mov    %edx,-0x4(%rcx)
   2ebe7:	test   %edx,%edx
   2ebe9:	jle    3131b <JS_CallInternal+0xaa4b>
   2ebef:	mov    -0x134(%rbp),%ecx
   2ebf5:	xor    %edx,%edx
   2ebf7:	mov    $0x3,%esi
   2ebfc:	test   %ecx,%ecx
   2ebfe:	setne  %dl
   2ec01:	xor    %edi,%edi
   2ec03:	jmp    2b9d2 <JS_CallInternal+0x5102>
   2ec08:	lea    0xae95c(%rip),%rsi        # dd56b <_IO_stdin_used+0x56b>
   2ec0f:	mov    %r14,%rdi
   2ec12:	xor    %eax,%eax
   2ec14:	mov    %r13,-0x1f0(%rbp)
   2ec1b:	call   37c60 <JS_ThrowInternalError>
   2ec20:	mov    -0x1f0(%rbp),%r10
   2ec27:	jmp    27000 <JS_CallInternal+0x730>
   2ec2c:	mov    -0x54(%rcx),%edx
   2ec2f:	mov    %edx,-0x1f0(%rbp)
   2ec35:	sub    $0x1,%edx
   2ec38:	mov    %edx,-0x54(%rcx)
   2ec3b:	jne    2c27b <JS_CallInternal+0x59ab>
   2ec41:	cmpb   $0x2,0x4a0(%rdi)
   2ec48:	je     2c27b <JS_CallInternal+0x59ab>
   2ec4e:	lea    -0x50(%rcx),%rsi
   2ec52:	mov    %rax,-0x1f0(%rbp)
   2ec59:	call   23c20 <async_func_free.part.0>
   2ec5e:	mov    -0x160(%rbp),%rcx
   2ec65:	lea    0x0(,%r12,8),%rsi
   2ec6d:	mov    -0x1f0(%rbp),%rax
   2ec74:	add    0x28(%rcx),%rsi
   2ec78:	jmp    2c27b <JS_CallInternal+0x59ab>
   2ec7d:	mov    (%rdx),%eax
   2ec7f:	and    $0x3ffffff,%eax
   2ec84:	jne    2d0fa <JS_CallInternal+0x682a>
   2ec8a:	mov    0x180(%r14),%rsi
   2ec91:	mov    0x188(%r14),%rdx
   2ec98:	mov    %r12d,%ecx
   2ec9b:	mov    %r14,%rdi
   2ec9e:	mov    %r10,-0x1f0(%rbp)
   2eca5:	call   72840 <JS_HasProperty>
   2ecaa:	mov    -0x1f0(%rbp),%r10
   2ecb1:	test   %eax,%eax
   2ecb3:	js     27000 <JS_CallInternal+0x730>
   2ecb9:	je     30791 <JS_CallInternal+0x9ec1>
   2ecbf:	mov    0x188(%r14),%rdx
   2ecc6:	mov    0x180(%r14),%rax
   2eccd:	cmp    $0xfffffff6,%edx
   2ecd0:	jbe    2ecd6 <JS_CallInternal+0x8406>
   2ecd2:	addl   $0x1,-0x4(%rax)
   2ecd6:	mov    %rax,(%rbx)
   2ecd9:	mov    %rdx,0x8(%rbx)
   2ecdd:	jmp    2d149 <JS_CallInternal+0x6879>
   2ece2:	testb  $0x8,0x10(%r12)
   2ece8:	jne    2b671 <JS_CallInternal+0x4da1>
   2ecee:	mov    0x18(%r12),%rdx
   2ecf3:	cmp    (%rax),%rdx
   2ecf6:	jne    2b671 <JS_CallInternal+0x4da1>
   2ecfc:	mov    0x8(%rax),%ecx
   2ecff:	mov    0x18(%rdx),%edi
   2ed02:	lea    0x0(,%rcx,8),%rsi
   2ed0a:	lea    0x3c(%rsi,%rdi,4),%rsi
   2ed0f:	movzbl 0x3(%rdx,%rsi,1),%edx
   2ed14:	shr    $0x2,%dl
   2ed17:	and    $0x3a,%edx
   2ed1a:	cmp    $0x2,%dl
   2ed1d:	jne    2b671 <JS_CallInternal+0x4da1>
   2ed23:	mov    %rcx,%rax
   2ed26:	movdqu -0x10(%rbx),%xmm0
   2ed2b:	mov    %r14,%rdi
   2ed2e:	sub    $0x20,%rbx
   2ed32:	shl    $0x4,%rax
   2ed36:	add    0x20(%r12),%rax
   2ed3b:	mov    %r11,-0x1f0(%rbp)
   2ed42:	add    $0x5,%r13
   2ed46:	mov    (%rax),%rsi
   2ed49:	mov    0x8(%rax),%rdx
   2ed4d:	movups %xmm0,(%rax)
   2ed50:	call   1f660 <JS_FreeValue>
   2ed55:	mov    -0x1f0(%rbp),%rdx
   2ed5c:	mov    %r12,%rsi
   2ed5f:	mov    %r14,%rdi
   2ed62:	call   1f660 <JS_FreeValue>
   2ed67:	movzbl -0x1(%r13),%eax
   2ed6c:	mov    %rax,%r12
   2ed6f:	mov    (%r15,%rax,8),%rax
   2ed73:	jmp    *%rax
   2ed75:	nopl   (%rax)
   2ed78:	movzbl %al,%edx
   2ed7b:	lea    0xae7ad(%rip),%rsi        # dd52f <_IO_stdin_used+0x52f>
   2ed82:	xor    %eax,%eax
   2ed84:	mov    %r14,%rdi
   2ed87:	mov    %r10,-0x1f0(%rbp)
   2ed8e:	call   37c60 <JS_ThrowInternalError>
   2ed93:	mov    -0x1f0(%rbp),%r10
   2ed9a:	jmp    27000 <JS_CallInternal+0x730>
   2ed9f:	mov    -0x210(%rbp),%rax
   2eda6:	cmp    %rax,0x8(%r11)
   2edaa:	jne    27a6f <JS_CallInternal+0x119f>
   2edb0:	cmpl   $0xffffffff,-0x1f0(%rbp)
   2edb7:	jne    27a6f <JS_CallInternal+0x119f>
   2edbd:	mov    -0x210(%rbp),%rax
   2edc4:	mov    %r10,-0x238(%rbp)
   2edcb:	mov    %r8,%rcx
   2edce:	mov    %r14,%rdi
   2edd1:	mov    -0x1f0(%rbp),%rdx
   2edd8:	mov    -0x220(%rbp),%r9d
   2eddf:	push   $0x0
   2ede1:	push   %r12
   2ede3:	mov    -0x230(%rbp),%r8
   2edea:	mov    %rax,%rsi
   2eded:	call   9d6e0 <JS_CallConstructorInternal>
   2edf2:	jmp    27aa2 <JS_CallInternal+0x11d2>
   2edf7:	mov    0x10(%r14),%rdi
   2edfb:	mov    %rax,%rdx
   2edfe:	mov    %rcx,%rsi
   2ee01:	call   1f4e0 <__JS_FreeValueRT>
   2ee06:	jmp    2d7bc <JS_CallInternal+0x6eec>
   2ee0b:	mov    0x10(%r14),%rdi
   2ee0f:	mov    %r10,%rsi
   2ee12:	mov    %r12,%rdx
   2ee15:	call   1f4e0 <__JS_FreeValueRT>
   2ee1a:	jmp    28450 <JS_CallInternal+0x1b80>
   2ee1f:	mov    0x10(%r14),%rdi
   2ee23:	mov    %rax,%rdx
   2ee26:	mov    %rcx,%rsi
   2ee29:	call   1f4e0 <__JS_FreeValueRT>
   2ee2e:	jmp    2c50d <JS_CallInternal+0x5c3d>
   2ee33:	mov    0x10(%r14),%rdi
   2ee37:	mov    %rax,%rdx
   2ee3a:	mov    %rcx,%rsi
   2ee3d:	call   1f4e0 <__JS_FreeValueRT>
   2ee42:	jmp    299eb <JS_CallInternal+0x311b>
   2ee47:	mov    0x10(%r14),%rdi
   2ee4b:	mov    %rax,%rdx
   2ee4e:	call   1f4e0 <__JS_FreeValueRT>
   2ee53:	jmp    299a3 <JS_CallInternal+0x30d3>
   2ee58:	mov    0x10(%r14),%rdi
   2ee5c:	mov    %rax,%rdx
   2ee5f:	call   1f4e0 <__JS_FreeValueRT>
   2ee64:	jmp    29951 <JS_CallInternal+0x3081>
   2ee69:	mov    0x10(%r14),%rdi
   2ee6d:	mov    %rax,%rdx
   2ee70:	call   1f4e0 <__JS_FreeValueRT>
   2ee75:	jmp    298fd <JS_CallInternal+0x302d>
   2ee7a:	mov    0x10(%r14),%rdi
   2ee7e:	mov    %rax,%rdx
   2ee81:	call   1f4e0 <__JS_FreeValueRT>
   2ee86:	jmp    298a9 <JS_CallInternal+0x2fd9>
   2ee8b:	mov    0x10(%r14),%rdi
   2ee8f:	mov    %rax,%rdx
   2ee92:	mov    %rcx,%rsi
   2ee95:	call   1f4e0 <__JS_FreeValueRT>
   2ee9a:	jmp    29a7b <JS_CallInternal+0x31ab>
   2ee9f:	mov    0x10(%r14),%rdi
   2eea3:	mov    %rax,%rdx
   2eea6:	mov    %rcx,%rsi
   2eea9:	call   1f4e0 <__JS_FreeValueRT>
   2eeae:	jmp    29a33 <JS_CallInternal+0x3163>
   2eeb3:	mov    0x10(%r14),%rdi
   2eeb7:	mov    %rcx,%rsi
   2eeba:	call   1f4e0 <__JS_FreeValueRT>
   2eebf:	jmp    2d058 <JS_CallInternal+0x6788>
   2eec4:	sub    $0x8,%rsp
   2eec8:	mov    -0x230(%rbp),%ecx
   2eece:	mov    %r14,%rdi
   2eed1:	mov    %r13,%r9
   2eed4:	push   $0x0
   2eed6:	mov    -0x1f0(%rbp),%r8
   2eedd:	mov    %r12,%rsi
   2eee0:	mov    %r13,%rdx
   2eee3:	call   31a20 <JS_GetPropertyInternal>
   2eee8:	pop    %rdi
   2eee9:	mov    -0x210(%rbp),%r10
   2eef0:	cmp    $0x6,%edx
   2eef3:	mov    %rax,%rcx
   2eef6:	pop    %r8
   2eef8:	mov    %rdx,%rax
   2eefb:	jne    274d1 <JS_CallInternal+0xc01>
   2ef01:	jmp    27000 <JS_CallInternal+0x730>
   2ef06:	mov    0x10(%r14),%rdi
   2ef0a:	mov    %rax,%rdx
   2ef0d:	mov    %rcx,%rsi
   2ef10:	call   1f4e0 <__JS_FreeValueRT>
   2ef15:	jmp    2cdc5 <JS_CallInternal+0x64f5>
   2ef1a:	mov    -0x160(%rbp),%rax
   2ef21:	mov    0x4(%r9),%ecx
   2ef25:	mov    %r14,%rdi
   2ef28:	mov    %r10,-0x210(%rbp)
   2ef2f:	mov    0x180(%r14),%rsi
   2ef36:	mov    0x188(%r14),%rdx
   2ef3d:	mov    %r9,-0x1f0(%rbp)
   2ef44:	mov    %r10,0x30(%rax)
   2ef48:	call   72840 <JS_HasProperty>
   2ef4d:	mov    -0x210(%rbp),%r10
   2ef54:	test   %eax,%eax
   2ef56:	js     27000 <JS_CallInternal+0x730>
   2ef5c:	mov    -0x1f0(%rbp),%r9
   2ef63:	jne    304f2 <JS_CallInternal+0x9c22>
   2ef69:	mov    0x10(%r14),%rax
   2ef6d:	mov    0x4f0(%rax),%rax
   2ef74:	test   %rax,%rax
   2ef77:	je     304f2 <JS_CallInternal+0x9c22>
   2ef7d:	testb  $0x1,0x3c(%rax)
   2ef81:	je     304f2 <JS_CallInternal+0x9c22>
   2ef87:	mov    0x4(%r9),%esi
   2ef8b:	mov    %r14,%rdi
   2ef8e:	mov    %r10,-0x1f0(%rbp)
   2ef95:	call   37aa0 <JS_ThrowReferenceErrorNotDefined>
   2ef9a:	mov    -0x1f0(%rbp),%r10
   2efa1:	jmp    27000 <JS_CallInternal+0x730>
   2efa6:	mov    0x10(%r14),%rdi
   2efaa:	mov    %r11,%rdx
   2efad:	mov    %r12,%rsi
   2efb0:	mov    %ecx,-0x210(%rbp)
   2efb6:	mov    %r10,-0x1f0(%rbp)
   2efbd:	call   1f4e0 <__JS_FreeValueRT>
   2efc2:	mov    -0x210(%rbp),%ecx
   2efc8:	mov    -0x1f0(%rbp),%r10
   2efcf:	jmp    2b6df <JS_CallInternal+0x4e0f>
   2efd4:	mov    0x10(%r14),%rdi
   2efd8:	mov    %rax,%rdx
   2efdb:	mov    %rcx,%rsi
   2efde:	call   1f4e0 <__JS_FreeValueRT>
   2efe3:	jmp    2b2a4 <JS_CallInternal+0x49d4>
   2efe8:	mov    0x10(%r14),%rdi
   2efec:	mov    %r9,%rdx
   2efef:	mov    %r10,-0x220(%rbp)
   2eff6:	mov    %rcx,-0x210(%rbp)
   2effd:	mov    %r11,-0x218(%rbp)
   2f004:	call   1f4e0 <__JS_FreeValueRT>
   2f009:	mov    -0x220(%rbp),%r10
   2f010:	mov    -0x210(%rbp),%rcx
   2f017:	jmp    2b06b <JS_CallInternal+0x479b>
   2f01c:	mov    0x10(%r14),%rdi
   2f020:	mov    %r10,%rsi
   2f023:	mov    %r12,%rdx
   2f026:	mov    %rcx,-0x1f0(%rbp)
   2f02d:	call   1f4e0 <__JS_FreeValueRT>
   2f032:	mov    -0x1f0(%rbp),%rcx
   2f039:	jmp    2b084 <JS_CallInternal+0x47b4>
   2f03e:	mov    0x10(%r14),%rdi
   2f042:	mov    %r8,%rdx
   2f045:	call   1f4e0 <__JS_FreeValueRT>
   2f04a:	jmp    2aea0 <JS_CallInternal+0x45d0>
   2f04f:	mov    0x10(%r14),%rdi
   2f053:	mov    %rax,%rdx
   2f056:	mov    %ecx,-0x1f0(%rbp)
   2f05c:	call   1f4e0 <__JS_FreeValueRT>
   2f061:	mov    -0x1f0(%rbp),%ecx
   2f067:	jmp    2dd46 <JS_CallInternal+0x7476>
   2f06c:	xor    %ecx,%ecx
   2f06e:	xchg   %rax,%rdx
   2f070:	mov    0x10(%r14),%rdi
   2f074:	mov    %ecx,-0x1f0(%rbp)
   2f07a:	mov    %rax,%rsi
   2f07d:	call   1f4e0 <__JS_FreeValueRT>
   2f082:	mov    -0x1f0(%rbp),%ecx
   2f088:	jmp    2dd65 <JS_CallInternal+0x7495>
   2f08d:	mov    %r13,%r10
   2f090:	sub    $0x10,%rbx
   2f094:	jmp    27000 <JS_CallInternal+0x730>
   2f099:	mov    0x10(%r14),%rdi
   2f09d:	mov    %rax,%rdx
   2f0a0:	call   1f4e0 <__JS_FreeValueRT>
   2f0a5:	jmp    29078 <JS_CallInternal+0x27a8>
   2f0aa:	mov    0x10(%r14),%rdi
   2f0ae:	mov    %rax,%rdx
   2f0b1:	call   1f4e0 <__JS_FreeValueRT>
   2f0b6:	jmp    290cc <JS_CallInternal+0x27fc>
   2f0bb:	mov    0x10(%r14),%rdi
   2f0bf:	mov    %rax,%rdx
   2f0c2:	mov    %rcx,%rsi
   2f0c5:	call   1f4e0 <__JS_FreeValueRT>
   2f0ca:	jmp    291ae <JS_CallInternal+0x28de>
   2f0cf:	mov    0x10(%r14),%rdi
   2f0d3:	mov    %rax,%rdx
   2f0d6:	mov    %rcx,%rsi
   2f0d9:	call   1f4e0 <__JS_FreeValueRT>
   2f0de:	jmp    291f6 <JS_CallInternal+0x2926>
   2f0e3:	mov    0x10(%r14),%rdi
   2f0e7:	mov    %rax,%rdx
   2f0ea:	call   1f4e0 <__JS_FreeValueRT>
   2f0ef:	jmp    2911e <JS_CallInternal+0x284e>
   2f0f4:	mov    0x10(%r14),%rdi
   2f0f8:	mov    %rax,%rdx
   2f0fb:	mov    %rcx,%rsi
   2f0fe:	call   1f4e0 <__JS_FreeValueRT>
   2f103:	jmp    29166 <JS_CallInternal+0x2896>
   2f108:	mov    0x10(%r14),%rdi
   2f10c:	mov    %rax,%rdx
   2f10f:	mov    %rcx,%rsi
   2f112:	call   1f4e0 <__JS_FreeValueRT>
   2f117:	jmp    2923c <JS_CallInternal+0x296c>
   2f11c:	mov    %rdi,%rsi
   2f11f:	mov    0x10(%r14),%rdi
   2f123:	call   1f4e0 <__JS_FreeValueRT>
   2f128:	jmp    293c9 <JS_CallInternal+0x2af9>
   2f12d:	mov    0x10(%r14),%rdi
   2f131:	mov    %rcx,%rsi
   2f134:	call   1f4e0 <__JS_FreeValueRT>
   2f139:	jmp    29418 <JS_CallInternal+0x2b48>
   2f13e:	mov    %rax,-0x220(%rbp)
   2f145:	mov    0x10(%r14),%rdi
   2f149:	mov    %rdx,%rax
   2f14c:	mov    %r12,%rdx
   2f14f:	mov    %rax,%rsi
   2f152:	mov    %r8d,-0x200(%rbp)
   2f159:	mov    %rcx,-0x230(%rbp)
   2f160:	call   1f4e0 <__JS_FreeValueRT>
   2f165:	mov    -0x200(%rbp),%r8d
   2f16c:	mov    -0x230(%rbp),%rcx
   2f173:	mov    -0x220(%rbp),%rax
   2f17a:	jmp    2883f <JS_CallInternal+0x1f6f>
   2f17f:	mov    %rsi,%rdx
   2f182:	mov    %rdi,%rsi
   2f185:	mov    0x10(%r14),%rdi
   2f189:	mov    %r8d,-0x230(%rbp)
   2f190:	mov    %rcx,-0x220(%rbp)
   2f197:	mov    %rax,-0x210(%rbp)
   2f19e:	call   1f4e0 <__JS_FreeValueRT>
   2f1a3:	mov    -0x230(%rbp),%r8d
   2f1aa:	mov    -0x220(%rbp),%rcx
   2f1b1:	mov    -0x210(%rbp),%rax
   2f1b8:	jmp    2886a <JS_CallInternal+0x1f9a>
   2f1bd:	mov    0x10(%r14),%rdi
   2f1c1:	mov    %rcx,%rsi
   2f1c4:	call   1f4e0 <__JS_FreeValueRT>
   2f1c9:	jmp    28957 <JS_CallInternal+0x2087>
   2f1ce:	mov    %rdi,%rsi
   2f1d1:	mov    0x10(%r14),%rdi
   2f1d5:	call   1f4e0 <__JS_FreeValueRT>
   2f1da:	jmp    289f7 <JS_CallInternal+0x2127>
   2f1df:	mov    0x10(%r14),%rdi
   2f1e3:	mov    %rcx,%rsi
   2f1e6:	call   1f4e0 <__JS_FreeValueRT>
   2f1eb:	jmp    28a42 <JS_CallInternal+0x2172>
   2f1f0:	test   %r9d,%r9d
   2f1f3:	je     2f237 <JS_CallInternal+0x8967>
   2f1f5:	mov    %r12,%rbx
   2f1f8:	lea    (%r8,%r12,1),%r13
   2f1fc:	mov    %r10,%r15
   2f1ff:	jmp    2f20a <JS_CallInternal+0x893a>
   2f201:	add    $0x10,%rbx
   2f205:	cmp    %rbx,%r13
   2f208:	je     2f234 <JS_CallInternal+0x8964>
   2f20a:	mov    0x8(%rbx),%rax
   2f20e:	cmp    $0xfffffff6,%eax
   2f211:	jbe    2f201 <JS_CallInternal+0x8931>
   2f213:	mov    (%rbx),%rcx
   2f216:	mov    -0x4(%rcx),%esi
   2f219:	lea    -0x1(%rsi),%edx
   2f21c:	mov    %edx,-0x4(%rcx)
   2f21f:	test   %edx,%edx
   2f221:	jg     2f201 <JS_CallInternal+0x8931>
   2f223:	mov    0x10(%r14),%rdi
   2f227:	mov    %rax,%rdx
   2f22a:	mov    %rcx,%rsi
   2f22d:	call   1f4e0 <__JS_FreeValueRT>
   2f232:	jmp    2f201 <JS_CallInternal+0x8931>
   2f234:	mov    %r15,%r10
   2f237:	movq   $0x6,-0x188(%rbp)
   2f242:	mov    %r12,%rbx
   2f245:	movq   $0x0,-0x198(%rbp)
   2f250:	jmp    27000 <JS_CallInternal+0x730>
   2f255:	mov    0x10(%r14),%rdi
   2f259:	mov    %rax,%rdx
   2f25c:	mov    %rcx,%rsi
   2f25f:	mov    %r9,-0x1f0(%rbp)
   2f266:	call   1f4e0 <__JS_FreeValueRT>
   2f26b:	mov    -0x1f0(%rbp),%r9
   2f272:	jmp    2a4c7 <JS_CallInternal+0x3bf7>
   2f277:	mov    0x10(%r14),%rdi
   2f27b:	mov    %rax,%rdx
   2f27e:	mov    %rcx,%rsi
   2f281:	mov    %r9,-0x1f0(%rbp)
   2f288:	call   1f4e0 <__JS_FreeValueRT>
   2f28d:	mov    -0x1f0(%rbp),%r9
   2f294:	jmp    2a4a8 <JS_CallInternal+0x3bd8>
   2f299:	mov    0x10(%r14),%rdi
   2f29d:	mov    %rsi,%rdx
   2f2a0:	mov    %rcx,%rsi
   2f2a3:	mov    %rax,-0x1f0(%rbp)
   2f2aa:	call   1f4e0 <__JS_FreeValueRT>
   2f2af:	mov    -0x1f0(%rbp),%rax
   2f2b6:	jmp    2b62d <JS_CallInternal+0x4d5d>
   2f2bb:	mov    0x10(%r14),%rdi
   2f2bf:	mov    %rsi,%rdx
   2f2c2:	mov    %rcx,%rsi
   2f2c5:	mov    %rax,-0x1f0(%rbp)
   2f2cc:	call   1f4e0 <__JS_FreeValueRT>
   2f2d1:	mov    -0x1f0(%rbp),%rax
   2f2d8:	jmp    2b439 <JS_CallInternal+0x4b69>
   2f2dd:	mov    0x10(%r14),%rdi
   2f2e1:	mov    %rax,%rdx
   2f2e4:	mov    %rcx,%rsi
   2f2e7:	call   1f4e0 <__JS_FreeValueRT>
   2f2ec:	jmp    2ac0c <JS_CallInternal+0x433c>
   2f2f1:	mov    %rdi,%rsi
   2f2f4:	mov    0x10(%r14),%rdi
   2f2f8:	call   1f4e0 <__JS_FreeValueRT>
   2f2fd:	jmp    294b7 <JS_CallInternal+0x2be7>
   2f302:	mov    0x10(%r14),%rdi
   2f306:	mov    %rcx,%rsi
   2f309:	call   1f4e0 <__JS_FreeValueRT>
   2f30e:	jmp    2a05a <JS_CallInternal+0x378a>
   2f313:	mov    0x10(%r14),%rdi
   2f317:	mov    %rcx,%rsi
   2f31a:	call   1f4e0 <__JS_FreeValueRT>
   2f31f:	jmp    29f06 <JS_CallInternal+0x3636>
   2f324:	mov    0x10(%r14),%rdi
   2f328:	mov    %rcx,%rsi
   2f32b:	call   1f4e0 <__JS_FreeValueRT>
   2f330:	jmp    29e31 <JS_CallInternal+0x3561>
   2f335:	mov    %rdi,%rsi
   2f338:	mov    0x10(%r14),%rdi
   2f33c:	call   1f4e0 <__JS_FreeValueRT>
   2f341:	jmp    29fa9 <JS_CallInternal+0x36d9>
   2f346:	mov    %rdi,%rsi
   2f349:	mov    0x10(%r14),%rdi
   2f34d:	call   1f4e0 <__JS_FreeValueRT>
   2f352:	jmp    2a0b4 <JS_CallInternal+0x37e4>
   2f357:	mov    0x10(%r14),%rdi
   2f35b:	mov    %rcx,%rsi
   2f35e:	call   1f4e0 <__JS_FreeValueRT>
   2f363:	jmp    29d48 <JS_CallInternal+0x3478>
   2f368:	mov    %rdi,%rsi
   2f36b:	mov    0x10(%r14),%rdi
   2f36f:	call   1f4e0 <__JS_FreeValueRT>
   2f374:	jmp    29cfa <JS_CallInternal+0x342a>
   2f379:	mov    %rdi,%rsi
   2f37c:	mov    0x10(%r14),%rdi
   2f380:	call   1f4e0 <__JS_FreeValueRT>
   2f385:	jmp    29ca1 <JS_CallInternal+0x33d1>
   2f38a:	mov    0x10(%r14),%rdi
   2f38e:	mov    %rax,%rdx
   2f391:	call   1f4e0 <__JS_FreeValueRT>
   2f396:	jmp    29c47 <JS_CallInternal+0x3377>
   2f39b:	mov    0x10(%r14),%rdi
   2f39f:	mov    %rcx,%rsi
   2f3a2:	call   1f4e0 <__JS_FreeValueRT>
   2f3a7:	jmp    29de4 <JS_CallInternal+0x3514>
   2f3ac:	mov    0x10(%r14),%rdi
   2f3b0:	mov    %rcx,%rsi
   2f3b3:	call   1f4e0 <__JS_FreeValueRT>
   2f3b8:	jmp    29d96 <JS_CallInternal+0x34c6>
   2f3bd:	mov    0x10(%r14),%rdi
   2f3c1:	mov    %rax,%rdx
   2f3c4:	mov    %rcx,%rsi
   2f3c7:	call   1f4e0 <__JS_FreeValueRT>
   2f3cc:	jmp    29ac1 <JS_CallInternal+0x31f1>
   2f3d1:	mov    0x10(%r14),%rdi
   2f3d5:	mov    %rax,%rdx
   2f3d8:	mov    %rcx,%rsi
   2f3db:	call   1f4e0 <__JS_FreeValueRT>
   2f3e0:	jmp    2baa2 <JS_CallInternal+0x51d2>
   2f3e5:	cmp    $0x8,%esi
   2f3e8:	je     31263 <JS_CallInternal+0xa993>
   2f3ee:	cmp    $0x8,%ecx
   2f3f1:	jne    2f3fb <JS_CallInternal+0x8b2b>
   2f3f3:	test   %esi,%esi
   2f3f5:	je     3129b <JS_CallInternal+0xa9cb>
   2f3fb:	mov    -0x160(%rbp),%rax
   2f402:	mov    %r12d,%edx
   2f405:	mov    %rbx,%rsi
   2f408:	mov    %r14,%rdi
   2f40b:	mov    %r13,0x30(%rax)
   2f40f:	call   5edf0 <js_relational_slow>
   2f414:	test   %eax,%eax
   2f416:	jne    31774 <JS_CallInternal+0xaea4>
   2f41c:	sub    $0x10,%rbx
   2f420:	jmp    29633 <JS_CallInternal+0x2d63>
   2f425:	mov    %r14,%rdi
   2f428:	mov    %r10,-0x1f0(%rbp)
   2f42f:	call   37d20 <__js_poll_interrupts>
   2f434:	mov    -0x1f0(%rbp),%r10
   2f43b:	test   %eax,%eax
   2f43d:	je     2b832 <JS_CallInternal+0x4f62>
   2f443:	jmp    27000 <JS_CallInternal+0x730>
   2f448:	mov    -0x150(%rbp),%rax
   2f44f:	mov    0x30(%rax),%rax
   2f453:	mov    0x4(%rax,%rdx,8),%eax
   2f457:	lea    0xae05f(%rip),%rdx        # dd4bd <_IO_stdin_used+0x4bd>
   2f45e:	test   %eax,%eax
   2f460:	jne    312aa <JS_CallInternal+0xa9da>
   2f466:	lea    0xae0ac(%rip),%rsi        # dd519 <_IO_stdin_used+0x519>
   2f46d:	mov    %r14,%rdi
   2f470:	xor    %eax,%eax
   2f472:	mov    %r10,-0x1f0(%rbp)
   2f479:	call   37960 <JS_ThrowReferenceError>
   2f47e:	mov    -0x1f0(%rbp),%r10
   2f485:	jmp    27000 <JS_CallInternal+0x730>
   2f48a:	mov    -0x160(%rbp),%rax
   2f491:	mov    %r12d,%edx
   2f494:	mov    %rbx,%rsi
   2f497:	mov    %r14,%rdi
   2f49a:	mov    %r13,0x30(%rax)
   2f49e:	call   550f0 <js_binary_logic_slow>
   2f4a3:	test   %eax,%eax
   2f4a5:	jne    317ab <JS_CallInternal+0xaedb>
   2f4ab:	sub    $0x10,%rbx
   2f4af:	jmp    2bf4e <JS_CallInternal+0x567e>
   2f4b4:	mov    -0x150(%rbp),%rax
   2f4bb:	lea    0xadffb(%rip),%rdx        # dd4bd <_IO_stdin_used+0x4bd>
   2f4c2:	mov    0x30(%rax),%rax
   2f4c6:	mov    0x4(%rax,%rcx,8),%eax
   2f4ca:	test   %eax,%eax
   2f4cc:	jne    3115e <JS_CallInternal+0xa88e>
   2f4d2:	lea    0xae040(%rip),%rsi        # dd519 <_IO_stdin_used+0x519>
   2f4d9:	mov    %r14,%rdi
   2f4dc:	xor    %eax,%eax
   2f4de:	mov    %r10,-0x1f0(%rbp)
   2f4e5:	call   37960 <JS_ThrowReferenceError>
   2f4ea:	mov    -0x1f0(%rbp),%r10
   2f4f1:	jmp    27000 <JS_CallInternal+0x730>
   2f4f6:	cmp    $0x8,%edx
   2f4f9:	je     31049 <JS_CallInternal+0xa779>
   2f4ff:	cmp    $0xffffffff,%edx
   2f502:	je     30ffc <JS_CallInternal+0xa72c>
   2f508:	lea    -0x2(%rdx),%eax
   2f50b:	cmp    $0x1,%eax
   2f50e:	jbe    3162e <JS_CallInternal+0xad5e>
   2f514:	cmp    $0xfffffff9,%edx
   2f517:	jne    30f41 <JS_CallInternal+0xa671>
   2f51d:	cmp    $0xfffffff9,%r8d
   2f521:	jne    30f41 <JS_CallInternal+0xa671>
   2f527:	mov    %r10,%rsi
   2f52a:	mov    %r10,-0x210(%rbp)
   2f531:	mov    %r8,-0x230(%rbp)
   2f538:	mov    %rdx,-0x220(%rbp)
   2f53f:	mov    %rdi,-0x1f0(%rbp)
   2f546:	call   19ff0 <js_string_eq.isra.0>
   2f54b:	mov    -0x220(%rbp),%rdx
   2f552:	mov    %r14,%rdi
   2f555:	movslq %eax,%r12
   2f558:	mov    -0x1f0(%rbp),%rax
   2f55f:	mov    %rax,%rsi
   2f562:	call   1f660 <JS_FreeValue>
   2f567:	mov    -0x210(%rbp),%r10
   2f56e:	mov    -0x230(%rbp),%r11
   2f575:	mov    %r14,%rdi
   2f578:	mov    %r10,%rsi
   2f57b:	mov    %r11,%rdx
   2f57e:	call   1f660 <JS_FreeValue>
   2f583:	jmp    2b22e <JS_CallInternal+0x495e>
   2f588:	add    $0x10,%rbx
   2f58c:	jmp    27000 <JS_CallInternal+0x730>
   2f591:	lea    0xb1868(%rip),%rsi        # e0e00 <_IO_stdin_used+0x3e00>
   2f598:	mov    %r14,%rdi
   2f59b:	xor    %eax,%eax
   2f59d:	mov    %r13,-0x1f0(%rbp)
   2f5a4:	call   35a80 <JS_ThrowTypeError>
   2f5a9:	mov    -0x1f0(%rbp),%r10
   2f5b0:	jmp    27000 <JS_CallInternal+0x730>
   2f5b5:	mov    0x10(%r14),%rdi
   2f5b9:	mov    %rcx,%rsi
   2f5bc:	call   1f4e0 <__JS_FreeValueRT>
   2f5c1:	jmp    2cd08 <JS_CallInternal+0x6438>
   2f5c6:	pxor   %xmm0,%xmm0
   2f5ca:	movq   $0x8,-0x18(%rbx)
   2f5d2:	cvtsi2sd %rdx,%xmm0
   2f5d7:	movsd  %xmm0,-0x20(%rbx)
   2f5dc:	jmp    2c91c <JS_CallInternal+0x604c>
   2f5e1:	cmp    $0x8,%esi
   2f5e4:	je     310fd <JS_CallInternal+0xa82d>
   2f5ea:	cmp    $0x8,%edx
   2f5ed:	jne    2c5f1 <JS_CallInternal+0x5d21>
   2f5f3:	test   %esi,%esi
   2f5f5:	jne    2c5f1 <JS_CallInternal+0x5d21>
   2f5fb:	pxor   %xmm0,%xmm0
   2f5ff:	cvtsi2sd %eax,%xmm0
   2f603:	movq   %rcx,%xmm1
   2f608:	subsd  %xmm1,%xmm0
   2f60c:	movq   $0x8,-0x18(%rbx)
   2f614:	movsd  %xmm0,-0x20(%rbx)
   2f619:	jmp    2c91c <JS_CallInternal+0x604c>
   2f61e:	mov    -0x160(%rbp),%rax
   2f625:	mov    %r12d,%edx
   2f628:	mov    %rbx,%rsi
   2f62b:	mov    %r14,%rdi
   2f62e:	mov    %r13,0x30(%rax)
   2f632:	call   550f0 <js_binary_logic_slow>
   2f637:	test   %eax,%eax
   2f639:	jne    3167b <JS_CallInternal+0xadab>
   2f63f:	sub    $0x10,%rbx
   2f643:	jmp    2c592 <JS_CallInternal+0x5cc2>
   2f648:	movl   $0xffffffff,-0x134(%rbp)
   2f652:	mov    0x8(%r12),%rsi
   2f657:	cmp    $0xfffffff6,%esi
   2f65a:	ja     30bb2 <JS_CallInternal+0xa2e2>
   2f660:	movq   $0x0,(%r12)
   2f668:	movq   $0x3,0x8(%r12)
   2f671:	jmp    27000 <JS_CallInternal+0x730>
   2f676:	mov    0x10(%r14),%rax
   2f67a:	mov    0x4f0(%rax),%rax
   2f681:	test   %rax,%rax
   2f684:	je     30b59 <JS_CallInternal+0xa289>
   2f68a:	testb  $0x1,0x3c(%rax)
   2f68e:	je     30b59 <JS_CallInternal+0xa289>
   2f694:	mov    %r12d,%esi
   2f697:	mov    %r14,%rdi
   2f69a:	mov    %r13,-0x1f0(%rbp)
   2f6a1:	call   37aa0 <JS_ThrowReferenceErrorNotDefined>
   2f6a6:	cmp    $0xf2,%r12d
   2f6ad:	mov    -0x1f0(%rbp),%r10
   2f6b4:	jle    27000 <JS_CallInternal+0x730>
   2f6ba:	mov    0x10(%r14),%rdi
   2f6be:	mov    %r12d,%esi
   2f6c1:	call   1b7f0 <JS_FreeAtom.part.0.isra.0>
   2f6c6:	mov    -0x1f0(%rbp),%r10
   2f6cd:	jmp    27000 <JS_CallInternal+0x730>
   2f6d2:	mov    $0x1,%edx
   2f6d7:	mov    $0x3,%esi
   2f6dc:	xor    %edi,%edi
   2f6de:	jmp    2b9d2 <JS_CallInternal+0x5102>
   2f6e3:	mov    0x10(%r14),%rdi
   2f6e7:	mov    %rax,%rdx
   2f6ea:	mov    %rcx,%rsi
   2f6ed:	mov    %r10,-0x210(%rbp)
   2f6f4:	call   1f4e0 <__JS_FreeValueRT>
   2f6f9:	mov    -0x210(%rbp),%r10
   2f700:	jmp    2ca8a <JS_CallInternal+0x61ba>
   2f705:	mov    0x10(%r14),%rdi
   2f709:	mov    %rax,%rdx
   2f70c:	mov    %rcx,%rsi
   2f70f:	mov    %r11,-0x1f0(%rbp)
   2f716:	call   1f4e0 <__JS_FreeValueRT>
   2f71b:	mov    -0x1f0(%rbp),%r11
   2f722:	jmp    2c834 <JS_CallInternal+0x5f64>
   2f727:	lea    0xade67(%rip),%rsi        # dd595 <_IO_stdin_used+0x595>
   2f72e:	mov    %r14,%rdi
   2f731:	xor    %eax,%eax
   2f733:	call   35a80 <JS_ThrowTypeError>
   2f738:	mov    %rax,%rcx
   2f73b:	mov    %rdx,%rax
   2f73e:	mov    -0x1f0(%rbp),%rdx
   2f745:	mov    %eax,%r8d
   2f748:	mov    0x8(%rdx),%r12
   2f74c:	mov    (%rdx),%rdx
   2f74f:	jmp    28828 <JS_CallInternal+0x1f58>
   2f754:	lea    0xade2c(%rip),%rsi        # dd587 <_IO_stdin_used+0x587>
   2f75b:	mov    %r14,%rdi
   2f75e:	xor    %eax,%eax
   2f760:	call   35a80 <JS_ThrowTypeError>
   2f765:	mov    -0x1f0(%rbp),%rsi
   2f76c:	mov    %rax,%rcx
   2f76f:	mov    %rdx,%rax
   2f772:	mov    -0x10(%rbx),%rdx
   2f776:	mov    0x8(%rsi),%r12
   2f77a:	mov    %eax,%r8d
   2f77d:	jmp    28828 <JS_CallInternal+0x1f58>
   2f782:	lea    0xade0c(%rip),%rsi        # dd595 <_IO_stdin_used+0x595>
   2f789:	mov    %r14,%rdi
   2f78c:	xor    %eax,%eax
   2f78e:	call   35a80 <JS_ThrowTypeError>
   2f793:	cmpl   $0xfffffff6,-0x210(%rbp)
   2f79a:	jbe    2f7ba <JS_CallInternal+0x8eea>
   2f79c:	mov    -0x1f0(%rbp),%rcx
   2f7a3:	mov    -0x4(%rcx),%eax
   2f7a6:	mov    %eax,-0x220(%rbp)
   2f7ac:	sub    $0x1,%eax
   2f7af:	mov    %eax,-0x4(%rcx)
   2f7b2:	test   %eax,%eax
   2f7b4:	jle    31120 <JS_CallInternal+0xa850>
   2f7ba:	mov    0x8(%rbx),%rax
   2f7be:	cmp    $0xfffffff6,%eax
   2f7c1:	jbe    2f8f9 <JS_CallInternal+0x9029>
   2f7c7:	mov    $0xffffffff,%ecx
   2f7cc:	jmp    2dd32 <JS_CallInternal+0x7462>
   2f7d1:	mov    0x10(%r14),%rdi
   2f7d5:	mov    %rsi,%rdx
   2f7d8:	mov    %rcx,%rsi
   2f7db:	mov    %rax,-0x1f0(%rbp)
   2f7e2:	call   1f4e0 <__JS_FreeValueRT>
   2f7e7:	mov    -0x1f0(%rbp),%rax
   2f7ee:	jmp    2b53a <JS_CallInternal+0x4c6a>
   2f7f3:	add    $0x10,%rbx
   2f7f7:	jmp    27000 <JS_CallInternal+0x730>
   2f7fc:	mov    %r13,%r10
   2f7ff:	jmp    27000 <JS_CallInternal+0x730>
   2f804:	mov    %r14,%rdi
   2f807:	mov    %r10,-0x1f0(%rbp)
   2f80e:	call   37d20 <__js_poll_interrupts>
   2f813:	mov    -0x1f0(%rbp),%r10
   2f81a:	test   %eax,%eax
   2f81c:	je     2cf81 <JS_CallInternal+0x66b1>
   2f822:	jmp    27000 <JS_CallInternal+0x730>
   2f827:	mov    %r14,%rdi
   2f82a:	mov    %r10,-0x1f0(%rbp)
   2f831:	call   37d20 <__js_poll_interrupts>
   2f836:	mov    -0x1f0(%rbp),%r10
   2f83d:	test   %eax,%eax
   2f83f:	je     2cc6e <JS_CallInternal+0x639e>
   2f845:	jmp    27000 <JS_CallInternal+0x730>
   2f84a:	mov    %r14,%rdi
   2f84d:	mov    %r10,-0x1f0(%rbp)
   2f854:	call   37d20 <__js_poll_interrupts>
   2f859:	mov    -0x1f0(%rbp),%r10
   2f860:	test   %eax,%eax
   2f862:	je     2d19a <JS_CallInternal+0x68ca>
   2f868:	jmp    27000 <JS_CallInternal+0x730>
   2f86d:	mov    0x10(%r14),%rdi
   2f871:	mov    %rdx,-0x210(%rbp)
   2f878:	mov    %r12,%rdx
   2f87b:	mov    %r8,-0x1f0(%rbp)
   2f882:	call   1f4e0 <__JS_FreeValueRT>
   2f887:	mov    -0x210(%rbp),%rcx
   2f88e:	mov    -0x1f0(%rbp),%r8
   2f895:	jmp    2a5c8 <JS_CallInternal+0x3cf8>
   2f89a:	mov    0x10(%r14),%rdi
   2f89e:	mov    %rax,%rdx
   2f8a1:	mov    %rcx,%rsi
   2f8a4:	call   1f4e0 <__JS_FreeValueRT>
   2f8a9:	mov    -0x1f0(%rbp),%r8
   2f8b0:	jmp    2a7e4 <JS_CallInternal+0x3f14>
   2f8b5:	mov    0x10(%r14),%rdi
   2f8b9:	mov    %rax,%rdx
   2f8bc:	mov    %rcx,%rsi
   2f8bf:	mov    %r8,-0x1f0(%rbp)
   2f8c6:	call   1f4e0 <__JS_FreeValueRT>
   2f8cb:	mov    -0x1f0(%rbp),%r8
   2f8d2:	jmp    2a801 <JS_CallInternal+0x3f31>
   2f8d7:	mov    0x10(%r14),%rdi
   2f8db:	mov    %rax,%rdx
   2f8de:	mov    %rcx,%rsi
   2f8e1:	mov    %r8,-0x1f0(%rbp)
   2f8e8:	call   1f4e0 <__JS_FreeValueRT>
   2f8ed:	mov    -0x1f0(%rbp),%r8
   2f8f4:	jmp    2a81f <JS_CallInternal+0x3f4f>
   2f8f9:	mov    0x8(%r12),%rax
   2f8fe:	cmp    $0xfffffff6,%eax
   2f901:	jbe    2dd6e <JS_CallInternal+0x749e>
   2f907:	mov    (%r12),%rdx
   2f90b:	mov    %r13,%r10
   2f90e:	mov    -0x4(%rdx),%ecx
   2f911:	sub    $0x1,%ecx
   2f914:	mov    %ecx,-0x4(%rdx)
   2f917:	test   %ecx,%ecx
   2f919:	jg     27000 <JS_CallInternal+0x730>
   2f91f:	mov    $0xffffffff,%ecx
   2f924:	jmp    2f06e <JS_CallInternal+0x879e>
   2f929:	mov    0x10(%r14),%rdi
   2f92d:	mov    %r12,%rdx
   2f930:	mov    %rcx,%rsi
   2f933:	mov    %r8d,-0x1f0(%rbp)
   2f93a:	call   1f4e0 <__JS_FreeValueRT>
   2f93f:	mov    -0x1f0(%rbp),%r8d
   2f946:	jmp    2b185 <JS_CallInternal+0x48b5>
   2f94b:	test   %eax,%eax
   2f94d:	je     27000 <JS_CallInternal+0x730>
   2f953:	mov    0x10(%r14),%rax
   2f957:	xor    %esi,%esi
   2f959:	mov    0x4d8(%rax),%rcx
   2f960:	mov    0x4e0(%rax),%rdx
   2f967:	mov    %rsi,0x4d8(%rax)
   2f96e:	movq   $0x4,0x4e0(%rax)
   2f979:	mov    %rcx,%rdi
   2f97c:	mov    %rdx,%rsi
   2f97f:	mov    %rcx,%r12
   2f982:	mov    %rdx,%r13
   2f985:	call   19cb0 <is_backtrace_needed.isra.0>
   2f98a:	test   %eax,%eax
   2f98c:	jne    31825 <JS_CallInternal+0xaf55>
   2f992:	mov    %r13,%rdx
   2f995:	mov    %r12,%rsi
   2f998:	mov    %r14,%rdi
   2f99b:	mov    %r10,-0x1f0(%rbp)
   2f9a2:	call   25ff0 <JS_Throw>
   2f9a7:	mov    -0x1f0(%rbp),%r13
   2f9ae:	jmp    27025 <JS_CallInternal+0x755>
   2f9b3:	mov    %r14,%rdi
   2f9b6:	mov    %r10,-0x1f0(%rbp)
   2f9bd:	call   37d20 <__js_poll_interrupts>
   2f9c2:	mov    -0x1f0(%rbp),%r10
   2f9c9:	test   %eax,%eax
   2f9cb:	je     2d227 <JS_CallInternal+0x6957>
   2f9d1:	jmp    27000 <JS_CallInternal+0x730>
   2f9d6:	cmp    $0x8,%edx
   2f9d9:	je     30f16 <JS_CallInternal+0xa646>
   2f9df:	cmp    $0xffffffff,%edx
   2f9e2:	je     30ed1 <JS_CallInternal+0xa601>
   2f9e8:	lea    -0x2(%rdx),%eax
   2f9eb:	cmp    $0x1,%eax
   2f9ee:	jbe    30ea4 <JS_CallInternal+0xa5d4>
   2f9f4:	cmp    $0xfffffff9,%edx
   2f9f7:	jne    2e698 <JS_CallInternal+0x7dc8>
   2f9fd:	cmp    $0xfffffff9,%r12d
   2fa01:	jne    2e698 <JS_CallInternal+0x7dc8>
   2fa07:	mov    %r8,%rsi
   2fa0a:	mov    %r8,-0x220(%rbp)
   2fa11:	mov    %rdi,-0x210(%rbp)
   2fa18:	mov    %rdx,-0x230(%rbp)
   2fa1f:	call   19ff0 <js_string_eq.isra.0>
   2fa24:	mov    -0x230(%rbp),%rdx
   2fa2b:	mov    %r14,%rdi
   2fa2e:	mov    %eax,-0x1f0(%rbp)
   2fa34:	mov    -0x210(%rbp),%rax
   2fa3b:	mov    %rax,%rsi
   2fa3e:	call   1f660 <JS_FreeValue>
   2fa43:	mov    -0x220(%rbp),%r8
   2fa4a:	mov    %r8,%rsi
   2fa4d:	mov    %r12,%rdx
   2fa50:	mov    %r14,%rdi
   2fa53:	call   1f660 <JS_FreeValue>
   2fa58:	mov    -0x1f0(%rbp),%ecx
   2fa5e:	jmp    2bb9a <JS_CallInternal+0x52ca>
   2fa63:	xor    %eax,%eax
   2fa65:	lea    0xadb11(%rip),%rsi        # dd57d <_IO_stdin_used+0x57d>
   2fa6c:	mov    %r14,%rdi
   2fa6f:	mov    %rcx,-0x210(%rbp)
   2fa76:	mov    %r13,-0x1f0(%rbp)
   2fa7d:	call   37c60 <JS_ThrowInternalError>
   2fa82:	cmp    $0xfffffff6,%ebx
   2fa85:	mov    -0x1f0(%rbp),%r10
   2fa8c:	mov    -0x210(%rbp),%rcx
   2fa93:	jbe    2faaa <JS_CallInternal+0x91da>
   2fa95:	mov    -0x4(%r12),%eax
   2fa9a:	sub    $0x1,%eax
   2fa9d:	mov    %eax,-0x4(%r12)
   2faa2:	test   %eax,%eax
   2faa4:	jle    315d8 <JS_CallInternal+0xad08>
   2faaa:	mov    %rcx,%rbx
   2faad:	jmp    27000 <JS_CallInternal+0x730>
   2fab2:	mov    0x10(%r14),%rdi
   2fab6:	mov    %rax,%rdx
   2fab9:	mov    %rcx,%rsi
   2fabc:	call   1f4e0 <__JS_FreeValueRT>
   2fac1:	jmp    2d5a6 <JS_CallInternal+0x6cd6>
   2fac6:	mov    0x10(%r14),%rdi
   2faca:	mov    %rax,%rdx
   2facd:	mov    %rcx,%rsi
   2fad0:	call   1f4e0 <__JS_FreeValueRT>
   2fad5:	jmp    2d5ca <JS_CallInternal+0x6cfa>
   2fada:	mov    %rdx,%rax
   2fadd:	mov    0x10(%r14),%rdi
   2fae1:	mov    -0x210(%rbp),%rdx
   2fae8:	mov    %ecx,-0x1f0(%rbp)
   2faee:	mov    %rax,%rsi
   2faf1:	call   1f4e0 <__JS_FreeValueRT>
   2faf6:	mov    -0x1f0(%rbp),%ecx
   2fafc:	jmp    2ae46 <JS_CallInternal+0x4576>
   2fb01:	mov    0x10(%r14),%rdi
   2fb05:	mov    %rax,%rdx
   2fb08:	mov    %rcx,-0x1f0(%rbp)
   2fb0f:	call   1f4e0 <__JS_FreeValueRT>
   2fb14:	mov    -0x1f0(%rbp),%rcx
   2fb1b:	jmp    28ce0 <JS_CallInternal+0x2410>
   2fb20:	jbe    27a64 <JS_CallInternal+0x1194>
   2fb26:	mov    -0x198(%rbp),%rcx
   2fb2d:	mov    -0x1f0(%rbp),%rdx
   2fb34:	mov    %r10,-0x248(%rbp)
   2fb3b:	mov    %r11,%rsi
   2fb3e:	mov    -0x210(%rbp),%rax
   2fb45:	mov    -0x230(%rbp),%r9
   2fb4c:	mov    %r14,%rdi
   2fb4f:	mov    %rcx,-0x130(%rbp)
   2fb56:	mov    -0x188(%rbp),%rcx
   2fb5d:	mov    %rcx,-0x128(%rbp)
   2fb64:	lea    -0x130(%rbp),%rcx
   2fb6b:	push   %rcx
   2fb6c:	mov    %rdx,%rcx
   2fb6f:	mov    %rax,%rdx
   2fb72:	push   %r12
   2fb74:	mov    %r8,-0x240(%rbp)
   2fb7b:	mov    %r11,-0x238(%rbp)
   2fb82:	call   4cde0 <ctor_ext_try>
   2fb87:	mov    -0x130(%rbp),%rcx
   2fb8e:	mov    -0x240(%rbp),%r8
   2fb95:	mov    -0x238(%rbp),%r11
   2fb9c:	mov    %rcx,-0x198(%rbp)
   2fba3:	mov    -0x128(%rbp),%rcx
   2fbaa:	mov    %rcx,-0x188(%rbp)
   2fbb1:	pop    %r9
   2fbb3:	pop    %r10
   2fbb5:	mov    -0x248(%rbp),%r10
   2fbbc:	jmp    27a60 <JS_CallInternal+0x1190>
   2fbc1:	mov    -0x150(%rbp),%rsi
   2fbc8:	movzwl %cx,%edx
   2fbcb:	xor    %ecx,%ecx
   2fbcd:	mov    %r14,%rdi
   2fbd0:	mov    %r10,-0x1f0(%rbp)
   2fbd7:	call   37b00 <JS_ThrowReferenceErrorUninitialized2.isra.0>
   2fbdc:	mov    -0x1f0(%rbp),%r10
   2fbe3:	jmp    27000 <JS_CallInternal+0x730>
   2fbe8:	mov    %rdi,%rsi
   2fbeb:	mov    0x10(%r14),%rdi
   2fbef:	call   1f4e0 <__JS_FreeValueRT>
   2fbf4:	jmp    2c35f <JS_CallInternal+0x5a8f>
   2fbf9:	mov    0x10(%r14),%rdi
   2fbfd:	mov    %rcx,%rdx
   2fc00:	mov    %rax,-0x210(%rbp)
   2fc07:	mov    %r9,-0x1f0(%rbp)
   2fc0e:	call   1f4e0 <__JS_FreeValueRT>
   2fc13:	mov    -0x210(%rbp),%rax
   2fc1a:	mov    -0x1f0(%rbp),%r9
   2fc21:	jmp    28abe <JS_CallInternal+0x21ee>
   2fc26:	mov    0x10(%r14),%rdi
   2fc2a:	mov    %rcx,%rdx
   2fc2d:	mov    %rax,-0x210(%rbp)
   2fc34:	mov    %r9,-0x1f0(%rbp)
   2fc3b:	call   1f4e0 <__JS_FreeValueRT>
   2fc40:	mov    -0x210(%rbp),%rax
   2fc47:	mov    -0x1f0(%rbp),%r9
   2fc4e:	jmp    28adb <JS_CallInternal+0x220b>
   2fc53:	mov    (%rcx),%eax
   2fc55:	and    $0x3ffffff,%eax
   2fc5a:	jne    287f9 <JS_CallInternal+0x1f29>
   2fc60:	mov    %edi,%edx
   2fc62:	mov    -0x200(%rbp),%rdi
   2fc69:	lea    -0x80(%rbp),%rsi
   2fc6d:	call   19290 <JS_AtomGetStrRT.constprop.0>
   2fc72:	lea    0xb11a7(%rip),%rsi        # e0e20 <_IO_stdin_used+0x3e20>
   2fc79:	mov    %r14,%rdi
   2fc7c:	mov    %rax,%rdx
   2fc7f:	xor    %eax,%eax
   2fc81:	call   35a80 <JS_ThrowTypeError>
   2fc86:	mov    -0x1f0(%rbp),%rax
   2fc8d:	mov    0x8(%rax),%r12
   2fc91:	cmp    $0xfffffff6,%r12d
   2fc95:	ja     307fc <JS_CallInternal+0x9f2c>
   2fc9b:	mov    -0x210(%rbp),%rax
   2fca2:	mov    0x8(%rax),%rsi
   2fca6:	cmp    $0xfffffff6,%esi
   2fca9:	ja     313e9 <JS_CallInternal+0xab19>
   2fcaf:	xor    %r10d,%r10d
   2fcb2:	movq   $0x6,-0x18(%rbx)
   2fcba:	mov    %r10,-0x20(%rbx)
   2fcbe:	mov    -0x1f0(%rbp),%rbx
   2fcc5:	mov    %r13,%r10
   2fcc8:	jmp    27000 <JS_CallInternal+0x730>
   2fccd:	mov    %r13,%r10
   2fcd0:	add    $0x10,%rbx
   2fcd4:	jmp    27000 <JS_CallInternal+0x730>
   2fcd9:	mov    -0x1f0(%rbp),%rdx
   2fce0:	mov    0x10(%r14),%rdi
   2fce4:	mov    %r12,%rsi
   2fce7:	mov    %ecx,-0x220(%rbp)
   2fced:	call   1f4e0 <__JS_FreeValueRT>
   2fcf2:	mov    -0x220(%rbp),%ecx
   2fcf8:	jmp    2ae1f <JS_CallInternal+0x454f>
   2fcfd:	mov    %r13,%r10
   2fd00:	jmp    27000 <JS_CallInternal+0x730>
   2fd05:	lea    0xad87b(%rip),%rsi        # dd587 <_IO_stdin_used+0x587>
   2fd0c:	mov    %r14,%rdi
   2fd0f:	xor    %eax,%eax
   2fd11:	call   35a80 <JS_ThrowTypeError>
   2fd16:	jmp    2f793 <JS_CallInternal+0x8ec3>
   2fd1b:	mov    %rcx,%rsi
   2fd1e:	call   1f4e0 <__JS_FreeValueRT>
   2fd23:	jmp    28732 <JS_CallInternal+0x1e62>
   2fd28:	mov    -0x150(%rbp),%rax
   2fd2f:	lea    0xad787(%rip),%rdx        # dd4bd <_IO_stdin_used+0x4bd>
   2fd36:	mov    0x30(%rax),%rax
   2fd3a:	mov    0x4(%rax,%rcx,8),%eax
   2fd3e:	test   %eax,%eax
   2fd40:	jne    30daf <JS_CallInternal+0xa4df>
   2fd46:	lea    0xad7cc(%rip),%rsi        # dd519 <_IO_stdin_used+0x519>
   2fd4d:	mov    %r14,%rdi
   2fd50:	xor    %eax,%eax
   2fd52:	mov    %r10,-0x1f0(%rbp)
   2fd59:	call   37960 <JS_ThrowReferenceError>
   2fd5e:	mov    -0x1f0(%rbp),%r10
   2fd65:	jmp    27000 <JS_CallInternal+0x730>
   2fd6a:	mov    0x10(%r14),%rdi
   2fd6e:	mov    %rax,%rdx
   2fd71:	mov    %rcx,%rsi
   2fd74:	call   1f4e0 <__JS_FreeValueRT>
   2fd79:	jmp    29557 <JS_CallInternal+0x2c87>
   2fd7e:	cmp    $0x8,%esi
   2fd81:	je     3150b <JS_CallInternal+0xac3b>
   2fd87:	cmp    $0x8,%ecx
   2fd8a:	jne    2fd94 <JS_CallInternal+0x94c4>
   2fd8c:	test   %esi,%esi
   2fd8e:	je     3155c <JS_CallInternal+0xac8c>
   2fd94:	mov    -0x160(%rbp),%rax
   2fd9b:	mov    %r12d,%edx
   2fd9e:	mov    %rbx,%rsi
   2fda1:	mov    %r14,%rdi
   2fda4:	mov    %r13,0x30(%rax)
   2fda8:	call   5edf0 <js_relational_slow>
   2fdad:	test   %eax,%eax
   2fdaf:	jne    31626 <JS_CallInternal+0xad56>
   2fdb5:	sub    $0x10,%rbx
   2fdb9:	jmp    295eb <JS_CallInternal+0x2d1b>
   2fdbe:	cmp    $0x8,%esi
   2fdc1:	je     313fb <JS_CallInternal+0xab2b>
   2fdc7:	test   %esi,%esi
   2fdc9:	jne    2fdd4 <JS_CallInternal+0x9504>
   2fdcb:	cmp    $0x8,%ecx
   2fdce:	je     31433 <JS_CallInternal+0xab63>
   2fdd4:	mov    -0x160(%rbp),%rax
   2fddb:	mov    %r12d,%edx
   2fdde:	mov    %rbx,%rsi
   2fde1:	mov    %r14,%rdi
   2fde4:	mov    %r13,0x30(%rax)
   2fde8:	call   5edf0 <js_relational_slow>
   2fded:	test   %eax,%eax
   2fdef:	jne    31908 <JS_CallInternal+0xb038>
   2fdf5:	sub    $0x10,%rbx
   2fdf9:	jmp    2c555 <JS_CallInternal+0x5c85>
   2fdfe:	lea    0xad790(%rip),%rsi        # dd595 <_IO_stdin_used+0x595>
   2fe05:	mov    %r14,%rdi
   2fe08:	xor    %eax,%eax
   2fe0a:	mov    %r13,-0x220(%rbp)
   2fe11:	call   35a80 <JS_ThrowTypeError>
   2fe16:	mov    -0x220(%rbp),%r10
   2fe1d:	jmp    285e4 <JS_CallInternal+0x1d14>
   2fe22:	cmp    $0x8,%r12d
   2fe26:	je     313bb <JS_CallInternal+0xaaeb>
   2fe2c:	cmp    $0xffffffff,%r12d
   2fe30:	je     31373 <JS_CallInternal+0xaaa3>
   2fe36:	lea    -0x2(%r12),%eax
   2fe3b:	cmp    $0x1,%eax
   2fe3e:	jbe    317b3 <JS_CallInternal+0xaee3>
   2fe44:	cmp    $0xfffffff9,%r12d
   2fe48:	jne    311e2 <JS_CallInternal+0xa912>
   2fe4e:	cmp    $0xfffffff9,%r8d
   2fe52:	jne    311e2 <JS_CallInternal+0xa912>
   2fe58:	mov    %r10,%rsi
   2fe5b:	mov    %rdx,%rdi
   2fe5e:	mov    %r10,-0x220(%rbp)
   2fe65:	mov    %r8,-0x230(%rbp)
   2fe6c:	mov    %rdx,-0x210(%rbp)
   2fe73:	call   19ff0 <js_string_eq.isra.0>
   2fe78:	mov    %r12,%rdx
   2fe7b:	mov    %r14,%rdi
   2fe7e:	mov    %eax,-0x1f0(%rbp)
   2fe84:	mov    -0x210(%rbp),%rax
   2fe8b:	mov    %rax,%rsi
   2fe8e:	call   1f660 <JS_FreeValue>
   2fe93:	mov    -0x220(%rbp),%r10
   2fe9a:	mov    -0x230(%rbp),%r11
   2fea1:	mov    %r10,%rsi
   2fea4:	mov    %r11,%rdx
   2fea7:	mov    %r14,%rdi
   2feaa:	call   1f660 <JS_FreeValue>
   2feaf:	mov    -0x1f0(%rbp),%eax
   2feb5:	xor    $0x1,%eax
   2feb8:	cltq
   2feba:	jmp    2b1dd <JS_CallInternal+0x490d>
   2febf:	cmp    $0x8,%edx
   2fec2:	je     3156b <JS_CallInternal+0xac9b>
   2fec8:	cmp    $0xffffffff,%edx
   2fecb:	je     314b1 <JS_CallInternal+0xabe1>
   2fed1:	lea    -0x2(%rdx),%eax
   2fed4:	cmp    $0x1,%eax
   2fed7:	jbe    30c40 <JS_CallInternal+0xa370>
   2fedd:	cmp    $0xfffffff9,%edx
   2fee0:	jne    2e866 <JS_CallInternal+0x7f96>
   2fee6:	cmp    $0xfffffff9,%ecx
   2fee9:	jne    2e866 <JS_CallInternal+0x7f96>
   2feef:	mov    %r8,%rsi
   2fef2:	mov    %r8,-0x210(%rbp)
   2fef9:	mov    %rdi,-0x1f0(%rbp)
   2ff00:	mov    %rcx,-0x220(%rbp)
   2ff07:	mov    %rdx,-0x230(%rbp)
   2ff0e:	call   19ff0 <js_string_eq.isra.0>
   2ff13:	mov    -0x230(%rbp),%rdx
   2ff1a:	mov    %r14,%rdi
   2ff1d:	mov    %eax,%r12d
   2ff20:	mov    -0x1f0(%rbp),%rax
   2ff27:	mov    %rax,%rsi
   2ff2a:	call   1f660 <JS_FreeValue>
   2ff2f:	mov    -0x210(%rbp),%r8
   2ff36:	mov    -0x220(%rbp),%r9
   2ff3d:	mov    %r14,%rdi
   2ff40:	mov    %r8,%rsi
   2ff43:	mov    %r9,%rdx
   2ff46:	call   1f660 <JS_FreeValue>
   2ff4b:	jmp    2bb44 <JS_CallInternal+0x5274>
   2ff50:	pxor   %xmm0,%xmm0
   2ff54:	mov    $0x8,%eax
   2ff59:	cvtsi2sd %rdx,%xmm0
   2ff5e:	movsd  %xmm0,(%r12)
   2ff64:	jmp    2c3c3 <JS_CallInternal+0x5af3>
   2ff69:	pxor   %xmm0,%xmm0
   2ff6d:	movq   $0x8,-0x18(%rbx)
   2ff75:	cvtsi2sd %rcx,%xmm0
   2ff7a:	movsd  %xmm0,-0x20(%rbx)
   2ff7f:	jmp    2c421 <JS_CallInternal+0x5b51>
   2ff84:	cmp    $0x8,%esi
   2ff87:	je     30d4d <JS_CallInternal+0xa47d>
   2ff8d:	cmp    $0x8,%ecx
   2ff90:	je     30d22 <JS_CallInternal+0xa452>
   2ff96:	lea    0x7(%rsi),%edi
   2ff99:	cmp    $0x1,%edi
   2ff9c:	jbe    30cd9 <JS_CallInternal+0xa409>
   2ffa2:	mov    -0x160(%rbp),%rax
   2ffa9:	mov    %rbx,%rsi
   2ffac:	mov    %r14,%rdi
   2ffaf:	mov    %r13,0x30(%rax)
   2ffb3:	call   59920 <js_add_slow>
   2ffb8:	test   %eax,%eax
   2ffba:	je     2c421 <JS_CallInternal+0x5b51>
   2ffc0:	mov    %r13,%r10
   2ffc3:	jmp    27000 <JS_CallInternal+0x730>
   2ffc8:	nopl   0x0(%rax,%rax,1)
   2ffd0:	mov    %r14,%rdi
   2ffd3:	mov    %r10,-0x1f0(%rbp)
   2ffda:	call   37d20 <__js_poll_interrupts>
   2ffdf:	mov    -0x1f0(%rbp),%r10
   2ffe6:	test   %eax,%eax
   2ffe8:	je     2b7dd <JS_CallInternal+0x4f0d>
   2ffee:	jmp    27000 <JS_CallInternal+0x730>
   2fff3:	mov    0x10(%r14),%rdi
   2fff7:	mov    %r12,%rdx
   2fffa:	mov    %rax,-0x210(%rbp)
   30001:	mov    %rcx,-0x1f0(%rbp)
   30008:	call   1f4e0 <__JS_FreeValueRT>
   3000d:	mov    -0x210(%rbp),%rax
   30014:	mov    -0x1f0(%rbp),%rcx
   3001b:	jmp    2cbb3 <JS_CallInternal+0x62e3>
   30020:	mov    %r14,%rdi
   30023:	mov    %r10,-0x1f0(%rbp)
   3002a:	call   37d20 <__js_poll_interrupts>
   3002f:	mov    -0x1f0(%rbp),%r10
   30036:	test   %eax,%eax
   30038:	je     2cf4b <JS_CallInternal+0x667b>
   3003e:	jmp    27000 <JS_CallInternal+0x730>
   30043:	mov    %r13,%r10
   30046:	jmp    27000 <JS_CallInternal+0x730>
   3004b:	mov    0x10(%r14),%rdi
   3004f:	lea    -0x80(%rbp),%rsi
   30053:	mov    %r12d,%edx
   30056:	mov    %r13,-0x1f0(%rbp)
   3005d:	call   19290 <JS_AtomGetStrRT.constprop.0>
   30062:	lea    0xad559(%rip),%rsi        # dd5c2 <_IO_stdin_used+0x5c2>
   30069:	mov    %r14,%rdi
   3006c:	mov    %rax,%rdx
   3006f:	xor    %eax,%eax
   30071:	call   37960 <JS_ThrowReferenceError>
   30076:	cmp    $0xf2,%r12d
   3007d:	mov    -0x1f0(%rbp),%r10
   30084:	jle    27000 <JS_CallInternal+0x730>
   3008a:	mov    0x10(%r14),%rdi
   3008e:	mov    %r12d,%esi
   30091:	call   1b7f0 <JS_FreeAtom.part.0.isra.0>
   30096:	mov    -0x1f0(%rbp),%r10
   3009d:	jmp    27000 <JS_CallInternal+0x730>
   300a2:	mov    0x10(%r14),%rdi
   300a6:	mov    %rax,%rdx
   300a9:	mov    %rcx,%rsi
   300ac:	call   1f4e0 <__JS_FreeValueRT>
   300b1:	jmp    2d828 <JS_CallInternal+0x6f58>
   300b6:	add    $0x10,%rbx
   300ba:	jmp    27000 <JS_CallInternal+0x730>
   300bf:	mov    -0x160(%rbp),%rax
   300c6:	mov    %r12d,%edx
   300c9:	mov    %rbx,%rsi
   300cc:	mov    %r14,%rdi
   300cf:	mov    %r13,0x30(%rax)
   300d3:	call   550f0 <js_binary_logic_slow>
   300d8:	test   %eax,%eax
   300da:	jne    317fc <JS_CallInternal+0xaf2c>
   300e0:	sub    $0x10,%rbx
   300e4:	jmp    2c703 <JS_CallInternal+0x5e33>
   300e9:	mov    0x10(%r14),%rdi
   300ed:	mov    %rax,%rdx
   300f0:	mov    %rcx,%rsi
   300f3:	mov    %r11,-0x1f0(%rbp)
   300fa:	call   1f4e0 <__JS_FreeValueRT>
   300ff:	mov    -0x1f0(%rbp),%r11
   30106:	jmp    2c851 <JS_CallInternal+0x5f81>
   3010b:	mov    -0x160(%rbp),%rax
   30112:	mov    %r12d,%edx
   30115:	mov    %rbx,%rsi
   30118:	mov    %r14,%rdi
   3011b:	mov    %r13,0x30(%rax)
   3011f:	call   550f0 <js_binary_logic_slow>
   30124:	test   %eax,%eax
   30126:	jne    318be <JS_CallInternal+0xafee>
   3012c:	sub    $0x10,%rbx
   30130:	jmp    2c653 <JS_CallInternal+0x5d83>
   30135:	mov    -0x150(%rbp),%rsi
   3013c:	movzwl %cx,%edx
   3013f:	xor    %ecx,%ecx
   30141:	mov    %r14,%rdi
   30144:	mov    %r10,-0x1f0(%rbp)
   3014b:	call   37b00 <JS_ThrowReferenceErrorUninitialized2.isra.0>
   30150:	mov    -0x1f0(%rbp),%r10
   30157:	jmp    27000 <JS_CallInternal+0x730>
   3015c:	cmp    $0x8,%eax
   3015f:	je     311c5 <JS_CallInternal+0xa8f5>
   30165:	cmp    $0xfffffff9,%eax
   30168:	je     30b7d <JS_CallInternal+0xa2ad>
   3016e:	mov    -0x160(%rbp),%rsi
   30175:	mov    %r10,0x30(%rsi)
   30179:	mov    (%r12),%rsi
   3017d:	cmp    $0xfffffff6,%eax
   30180:	ja     30b95 <JS_CallInternal+0xa2c5>
   30186:	mov    %rsi,-0xb0(%rbp)
   3018d:	mov    %r14,%rdi
   30190:	sub    $0x10,%rbx
   30194:	lea    -0x90(%rbp),%rsi
   3019b:	mov    %r10,-0x1f0(%rbp)
   301a2:	mov    %rcx,-0xa0(%rbp)
   301a9:	mov    %rdx,-0x98(%rbp)
   301b0:	mov    %rax,-0xa8(%rbp)
   301b7:	call   59920 <js_add_slow>
   301bc:	mov    -0x1f0(%rbp),%r10
   301c3:	test   %eax,%eax
   301c5:	jne    27000 <JS_CallInternal+0x730>
   301cb:	mov    -0xb0(%rbp),%rdx
   301d2:	mov    (%r12),%rcx
   301d6:	mov    0x8(%r12),%rax
   301db:	mov    %rdx,(%r12)
   301df:	mov    -0xa8(%rbp),%rdx
   301e6:	mov    %rdx,0x8(%r12)
   301eb:	cmp    $0xfffffff6,%eax
   301ee:	jbe    2c3cc <JS_CallInternal+0x5afc>
   301f4:	mov    -0x4(%rcx),%edx
   301f7:	sub    $0x1,%edx
   301fa:	mov    %edx,-0x4(%rcx)
   301fd:	test   %edx,%edx
   301ff:	jg     2c3cc <JS_CallInternal+0x5afc>
   30205:	mov    0x10(%r14),%rdi
   30209:	mov    %rax,%rdx
   3020c:	mov    %rcx,%rsi
   3020f:	call   1f4e0 <__JS_FreeValueRT>
   30214:	jmp    2c3cc <JS_CallInternal+0x5afc>
   30219:	pxor   %xmm0,%xmm0
   3021d:	cvtsi2sd %rax,%xmm0
   30222:	movq   $0x8,-0x18(%rbx)
   3022a:	sub    $0x10,%rbx
   3022e:	movsd  %xmm0,-0x10(%rbx)
   30233:	jmp    2c8c7 <JS_CallInternal+0x5ff7>
   30238:	mov    0x10(%r14),%rdi
   3023c:	mov    %rax,%rdx
   3023f:	mov    %rcx,%rsi
   30242:	call   1f4e0 <__JS_FreeValueRT>
   30247:	jmp    2caa7 <JS_CallInternal+0x61d7>
   3024c:	mov    0x10(%r14),%rdi
   30250:	mov    %rax,%rdx
   30253:	mov    %rcx,%rsi
   30256:	call   1f4e0 <__JS_FreeValueRT>
   3025b:	jmp    2cac6 <JS_CallInternal+0x61f6>
   30260:	mov    %r13,%r10
   30263:	jmp    27000 <JS_CallInternal+0x730>
   30268:	mov    -0x1f0(%rbp),%rdx
   3026f:	mov    0x10(%r14),%rdi
   30273:	mov    %rcx,%rsi
   30276:	mov    %r8d,-0x230(%rbp)
   3027d:	call   1f4e0 <__JS_FreeValueRT>
   30282:	mov    -0x230(%rbp),%r8d
   30289:	jmp    2b161 <JS_CallInternal+0x4891>
   3028e:	mov    -0x150(%rbp),%rsi
   30295:	movzwl %cx,%edx
   30298:	xor    %ecx,%ecx
   3029a:	mov    %r14,%rdi
   3029d:	mov    %r10,-0x1f0(%rbp)
   302a4:	call   37b00 <JS_ThrowReferenceErrorUninitialized2.isra.0>
   302a9:	mov    -0x1f0(%rbp),%r10
   302b0:	jmp    27000 <JS_CallInternal+0x730>
   302b5:	mov    0x10(%r14),%rdi
   302b9:	mov    %rax,%rdx
   302bc:	mov    %rcx,%rsi
   302bf:	mov    %r11,-0x220(%rbp)
   302c6:	call   1f4e0 <__JS_FreeValueRT>
   302cb:	mov    -0x220(%rbp),%r11
   302d2:	jmp    28231 <JS_CallInternal+0x1961>
   302d7:	mov    0x10(%r14),%rdi
   302db:	mov    %rax,%rdx
   302de:	mov    %rcx,%rsi
   302e1:	call   1f4e0 <__JS_FreeValueRT>
   302e6:	jmp    2824e <JS_CallInternal+0x197e>
   302eb:	mov    0x10(%r14),%rdi
   302ef:	mov    %rax,%rdx
   302f2:	mov    %rcx,%rsi
   302f5:	mov    %r11,-0x220(%rbp)
   302fc:	call   1f4e0 <__JS_FreeValueRT>
   30301:	mov    -0x220(%rbp),%r11
   30308:	jmp    2820d <JS_CallInternal+0x193d>
   3030d:	mov    -0x150(%rbp),%rsi
   30314:	mov    -0x180(%rbp),%rdi
   3031b:	movzwl %cx,%edx
   3031e:	xor    %ecx,%ecx
   30320:	mov    %r10,-0x1f0(%rbp)
   30327:	call   37b00 <JS_ThrowReferenceErrorUninitialized2.isra.0>
   3032c:	mov    -0x1f0(%rbp),%r10
   30333:	jmp    27000 <JS_CallInternal+0x730>
   30338:	lea    0xad17e(%rip),%rdx        # dd4bd <_IO_stdin_used+0x4bd>
   3033f:	test   %r12d,%r12d
   30342:	jne    30fd6 <JS_CallInternal+0xa706>
   30348:	lea    0xad1ca(%rip),%rsi        # dd519 <_IO_stdin_used+0x519>
   3034f:	mov    %r14,%rdi
   30352:	xor    %eax,%eax
   30354:	mov    %r10,-0x1f0(%rbp)
   3035b:	call   37960 <JS_ThrowReferenceError>
   30360:	mov    -0x1f0(%rbp),%r10
   30367:	jmp    27000 <JS_CallInternal+0x730>
   3036c:	mov    0x10(%r14),%rdi
   30370:	mov    %rax,%rdx
   30373:	mov    %rcx,-0x210(%rbp)
   3037a:	mov    %r8,-0x1f0(%rbp)
   30381:	call   1f4e0 <__JS_FreeValueRT>
   30386:	mov    -0x210(%rbp),%rcx
   3038d:	mov    -0x1f0(%rbp),%r8
   30394:	jmp    297c8 <JS_CallInternal+0x2ef8>
   30399:	cmp    $0x8,%edx
   3039c:	je     30c1d <JS_CallInternal+0xa34d>
   303a2:	cmp    $0x8,%eax
   303a5:	jne    2c5f1 <JS_CallInternal+0x5d21>
   303ab:	test   %edx,%edx
   303ad:	jne    2c5f1 <JS_CallInternal+0x5d21>
   303b3:	pxor   %xmm1,%xmm1
   303b7:	cvtsi2sd %esi,%xmm1
   303bb:	movq   %rcx,%xmm0
   303c0:	mulsd  %xmm1,%xmm0
   303c4:	jmp    30222 <JS_CallInternal+0x9952>
   303c9:	cmp    $0x8,%esi
   303cc:	je     30c8a <JS_CallInternal+0xa3ba>
   303d2:	cmp    $0x8,%ecx
   303d5:	jne    303df <JS_CallInternal+0x9b0f>
   303d7:	test   %esi,%esi
   303d9:	je     30cc2 <JS_CallInternal+0xa3f2>
   303df:	mov    -0x160(%rbp),%rax
   303e6:	mov    %r12d,%edx
   303e9:	mov    %rbx,%rsi
   303ec:	mov    %r14,%rdi
   303ef:	mov    %r13,0x30(%rax)
   303f3:	call   5edf0 <js_relational_slow>
   303f8:	test   %eax,%eax
   303fa:	jne    31683 <JS_CallInternal+0xadb3>
   30400:	sub    $0x10,%rbx
   30404:	jmp    295a3 <JS_CallInternal+0x2cd3>
   30409:	mov    -0x160(%rbp),%rax
   30410:	mov    %r12d,%edx
   30413:	mov    %rbx,%rsi
   30416:	mov    %r14,%rdi
   30419:	mov    %r13,0x30(%rax)
   3041d:	call   550f0 <js_binary_logic_slow>
   30422:	test   %eax,%eax
   30424:	jne    3181d <JS_CallInternal+0xaf4d>
   3042a:	sub    $0x10,%rbx
   3042e:	jmp    2bd67 <JS_CallInternal+0x5497>
   30433:	lea    0xb099e(%rip),%rsi        # e0dd8 <_IO_stdin_used+0x3dd8>
   3043a:	mov    %r14,%rdi
   3043d:	xor    %eax,%eax
   3043f:	mov    %r10,-0x1f0(%rbp)
   30446:	call   37960 <JS_ThrowReferenceError>
   3044b:	mov    -0x1f0(%rbp),%r10
   30452:	jmp    27000 <JS_CallInternal+0x730>
   30457:	mov    %r13,%r10
   3045a:	jmp    27000 <JS_CallInternal+0x730>
   3045f:	mov    %r13,%r10
   30462:	jmp    27000 <JS_CallInternal+0x730>
   30467:	lea    0xad119(%rip),%rsi        # dd587 <_IO_stdin_used+0x587>
   3046e:	mov    %r14,%rdi
   30471:	xor    %eax,%eax
   30473:	mov    %r13,-0x220(%rbp)
   3047a:	call   35a80 <JS_ThrowTypeError>
   3047f:	mov    -0x220(%rbp),%r10
   30486:	jmp    285e4 <JS_CallInternal+0x1d14>
   3048b:	sub    $0x10,%rbx
   3048f:	jmp    27000 <JS_CallInternal+0x730>
   30494:	cmp    $0xfffffffa,%eax
   30497:	jge    30a49 <JS_CallInternal+0xa179>
   3049d:	cmp    $0xfffffff8,%eax
   304a0:	jge    2e56c <JS_CallInternal+0x7c9c>
   304a6:	sub    $0x2,%edx
   304a9:	cmp    $0x1,%edx
   304ac:	ja     2e4ff <JS_CallInternal+0x7c2f>
   304b2:	lea    0xad0f3(%rip),%rsi        # dd5ac <_IO_stdin_used+0x5ac>
   304b9:	mov    %r14,%rdi
   304bc:	xor    %eax,%eax
   304be:	call   35a80 <JS_ThrowTypeError>
   304c3:	mov    %r13,%r10
   304c6:	jmp    27000 <JS_CallInternal+0x730>
   304cb:	mov    -0x160(%rbp),%rax
   304d2:	mov    %rbx,%rsi
   304d5:	mov    %r14,%rdi
   304d8:	mov    %r13,0x30(%rax)
   304dc:	call   54f20 <js_shr_slow>
   304e1:	test   %eax,%eax
   304e3:	jne    31910 <JS_CallInternal+0xb040>
   304e9:	sub    $0x10,%rbx
   304ed:	jmp    2bd2a <JS_CallInternal+0x545a>
   304f2:	sub    $0x8,%rsp
   304f6:	mov    -0x10(%rbx),%rsi
   304fa:	mov    -0x8(%rbx),%rdi
   304fe:	sub    $0x10,%rbx
   30502:	mov    %r10,-0x1f0(%rbp)
   30509:	mov    0x4(%r9),%ecx
   3050d:	mov    0x180(%r14),%rax
   30514:	mov    0x188(%r14),%rdx
   3051b:	mov    %rsi,%r8
   3051e:	mov    %rdi,%r9
   30521:	push   $0x8000
   30526:	mov    %r14,%rdi
   30529:	push   0x188(%r14)
   30530:	mov    %rax,%rsi
   30533:	push   0x180(%r14)
   3053a:	call   32770 <JS_SetPropertyInternal>
   3053f:	add    $0x20,%rsp
   30543:	mov    -0x1f0(%rbp),%r10
   3054a:	test   %eax,%eax
   3054c:	jns    27545 <JS_CallInternal+0xc75>
   30552:	jmp    27000 <JS_CallInternal+0x730>
   30557:	nopw   0x0(%rax,%rax,1)
   30560:	mov    0x10(%r14),%rdi
   30564:	lea    -0x80(%rbp),%rsi
   30568:	mov    %r12d,%edx
   3056b:	mov    %r10,-0x1f0(%rbp)
   30572:	call   19290 <JS_AtomGetStrRT.constprop.0>
   30577:	lea    0xacfdb(%rip),%rsi        # dd559 <_IO_stdin_used+0x559>
   3057e:	mov    %r14,%rdi
   30581:	mov    %rax,%rdx
   30584:	xor    %eax,%eax
   30586:	call   35a80 <JS_ThrowTypeError>
   3058b:	mov    -0x1f0(%rbp),%r10
   30592:	jmp    27000 <JS_CallInternal+0x730>
   30597:	mov    %r13,%r10
   3059a:	jmp    285e4 <JS_CallInternal+0x1d14>
   3059f:	cmp    %rdx,%rcx
   305a2:	jne    2b477 <JS_CallInternal+0x4ba7>
   305a8:	jmp    2e5fb <JS_CallInternal+0x7d2b>
   305ad:	mov    0x10(%r14),%rdi
   305b1:	mov    %r11,%rdx
   305b4:	mov    %r12,%rsi
   305b7:	call   1f4e0 <__JS_FreeValueRT>
   305bc:	jmp    2b37d <JS_CallInternal+0x4aad>
   305c1:	mov    (%r9),%eax
   305c4:	and    $0x3ffffff,%eax
   305c9:	jne    286e3 <JS_CallInternal+0x1e13>
   305cf:	lea    0xacb6e(%rip),%rcx        # dd144 <_IO_stdin_used+0x144>
   305d6:	mov    %r14,%rdi
   305d9:	xor    %eax,%eax
   305db:	lea    0xb083e(%rip),%rdx        # e0e20 <_IO_stdin_used+0x3e20>
   305e2:	call   35c90 <__JS_ThrowTypeErrorAtom>
   305e7:	jmp    2f793 <JS_CallInternal+0x8ec3>
   305ec:	nopl   0x0(%rax)
   305f0:	jne    3177c <JS_CallInternal+0xaeac>
   305f6:	mov    0x10(%r14),%rax
   305fa:	mov    0x4f0(%rax),%rax
   30601:	test   %rax,%rax
   30604:	je     2c7c5 <JS_CallInternal+0x5ef5>
   3060a:	testb  $0x1,0x3c(%rax)
   3060e:	je     2c7c5 <JS_CallInternal+0x5ef5>
   30614:	mov    %r12d,%esi
   30617:	mov    %r14,%rdi
   3061a:	mov    %r13,-0x1f0(%rbp)
   30621:	call   37aa0 <JS_ThrowReferenceErrorNotDefined>
   30626:	cmp    $0xf2,%r12d
   3062d:	mov    -0x1f0(%rbp),%r10
   30634:	jle    27000 <JS_CallInternal+0x730>
   3063a:	mov    0x10(%r14),%rdi
   3063e:	mov    %r12d,%esi
   30641:	call   1b7f0 <JS_FreeAtom.part.0.isra.0>
   30646:	mov    -0x1f0(%rbp),%r10
   3064d:	jmp    27000 <JS_CallInternal+0x730>
   30652:	jne    31936 <JS_CallInternal+0xb066>
   30658:	mov    0x10(%r14),%rdi
   3065c:	mov    0x4f0(%rdi),%rax
   30663:	test   %rax,%rax
   30666:	je     30a82 <JS_CallInternal+0xa1b2>
   3066c:	testb  $0x1,0x3c(%rax)
   30670:	je     30a82 <JS_CallInternal+0xa1b2>
   30676:	mov    %r12d,%esi
   30679:	mov    %r14,%rdi
   3067c:	mov    %r13,-0x1f0(%rbp)
   30683:	call   37aa0 <JS_ThrowReferenceErrorNotDefined>
   30688:	cmp    $0xf2,%r12d
   3068f:	mov    -0x1f0(%rbp),%r10
   30696:	jle    27000 <JS_CallInternal+0x730>
   3069c:	mov    0x10(%r14),%rdi
   306a0:	mov    %r12d,%esi
   306a3:	call   1b7f0 <JS_FreeAtom.part.0.isra.0>
   306a8:	mov    -0x1f0(%rbp),%r10
   306af:	jmp    27000 <JS_CallInternal+0x730>
   306b4:	mov    0x10(%r14),%rdi
   306b8:	mov    %r12,%rsi
   306bb:	mov    %r8,%rdx
   306be:	mov    %eax,-0x1f0(%rbp)
   306c4:	call   1f4e0 <__JS_FreeValueRT>
   306c9:	mov    -0x1f0(%rbp),%eax
   306cf:	jmp    2af5b <JS_CallInternal+0x468b>
   306d4:	or     %esi,%ecx
   306d6:	jns    2c8b4 <JS_CallInternal+0x5fe4>
   306dc:	movsd  0xba45c(%rip),%xmm0        # eab40 <typed_array_size_log2+0x28>
   306e4:	jmp    30222 <JS_CallInternal+0x9952>
   306e9:	mov    0x10(%r14),%rdi
   306ed:	mov    %r9,%rdx
   306f0:	mov    %eax,-0x210(%rbp)
   306f6:	mov    %r8,-0x1f0(%rbp)
   306fd:	call   1f4e0 <__JS_FreeValueRT>
   30702:	mov    -0x210(%rbp),%eax
   30708:	mov    -0x1f0(%rbp),%r8
   3070f:	jmp    2af40 <JS_CallInternal+0x4670>
   30714:	cmp    $0xf2,%edx
   3071a:	jle    3074b <JS_CallInternal+0x9e7b>
   3071c:	mov    0x10(%r14),%rdi
   30720:	mov    0x448(%rdi),%rax
   30727:	mov    (%rax,%rdx,8),%rsi
   3072b:	mov    -0x4(%rsi),%eax
   3072e:	sub    $0x1,%eax
   30731:	mov    %eax,-0x4(%rsi)
   30734:	test   %eax,%eax
   30736:	jg     3074b <JS_CallInternal+0x9e7b>
   30738:	mov    %r10,-0x1f0(%rbp)
   3073f:	call   170e0 <JS_FreeAtomStruct>
   30744:	mov    -0x1f0(%rbp),%r10
   3074b:	lea    0xb0596(%rip),%rsi        # e0ce8 <_IO_stdin_used+0x3ce8>
   30752:	mov    %r14,%rdi
   30755:	xor    %eax,%eax
   30757:	mov    %r10,-0x1f0(%rbp)
   3075e:	call   35a80 <JS_ThrowTypeError>
   30763:	movq   $0x0,(%rbx)
   3076a:	mov    -0x1f0(%rbp),%r10
   30771:	movq   $0x6,0x8(%rbx)
   30779:	jmp    2c20e <JS_CallInternal+0x593e>
   3077e:	mov    %r13,%r10
   30781:	jmp    27000 <JS_CallInternal+0x730>
   30786:	mov    %r13,%r10
   30789:	mov    %r11,%rbx
   3078c:	jmp    27000 <JS_CallInternal+0x730>
   30791:	movq   $0x0,(%rbx)
   30798:	movq   $0x3,0x8(%rbx)
   307a0:	jmp    2d149 <JS_CallInternal+0x6879>
   307a5:	mov    0x10(%r14),%rdi
   307a9:	mov    %rcx,%rsi
   307ac:	mov    %r11,-0x1f0(%rbp)
   307b3:	call   1f4e0 <__JS_FreeValueRT>
   307b8:	mov    -0x1f0(%rbp),%r11
   307bf:	jmp    2b362 <JS_CallInternal+0x4a92>
   307c4:	lea    0xb058d(%rip),%rsi        # e0d58 <_IO_stdin_used+0x3d58>
   307cb:	mov    %r14,%rdi
   307ce:	xor    %eax,%eax
   307d0:	mov    %r13,-0x1f0(%rbp)
   307d7:	call   35a80 <JS_ThrowTypeError>
   307dc:	mov    -0x1f0(%rbp),%r10
   307e3:	jmp    27000 <JS_CallInternal+0x730>
   307e8:	mov    0x10(%r14),%rdi
   307ec:	mov    %rax,%rdx
   307ef:	mov    %rcx,%rsi
   307f2:	call   1f4e0 <__JS_FreeValueRT>
   307f7:	jmp    2dc51 <JS_CallInternal+0x7381>
   307fc:	mov    -0x1f0(%rbp),%rax
   30803:	mov    $0x6,%r8d
   30809:	xor    %ecx,%ecx
   3080b:	mov    (%rax),%rdx
   3080e:	mov    $0x6,%eax
   30813:	jmp    2882e <JS_CallInternal+0x1f5e>
   30818:	cmp    $0xf2,%edx
   3081e:	jle    3074b <JS_CallInternal+0x9e7b>
   30824:	xor    %eax,%eax
   30826:	mov    0x10(%r14),%rdi
   3082a:	mov    0x448(%rdi),%rcx
   30831:	mov    (%rcx,%rdx,8),%rsi
   30835:	mov    -0x4(%rsi),%ecx
   30838:	lea    -0x1(%rcx),%edx
   3083b:	mov    %edx,-0x4(%rsi)
   3083e:	test   %edx,%edx
   30840:	jg     30863 <JS_CallInternal+0x9f93>
   30842:	mov    %rax,-0x210(%rbp)
   30849:	mov    %r10,-0x1f0(%rbp)
   30850:	call   170e0 <JS_FreeAtomStruct>
   30855:	mov    -0x210(%rbp),%rax
   3085c:	mov    -0x1f0(%rbp),%r10
   30863:	test   %rax,%rax
   30866:	jne    2c1e2 <JS_CallInternal+0x5912>
   3086c:	jmp    3074b <JS_CallInternal+0x9e7b>
   30871:	nopl   0x0(%rax)
   30878:	mov    0x10(%r14),%rdi
   3087c:	mov    %r11,%rdx
   3087f:	mov    %r12,%rsi
   30882:	mov    %eax,-0x210(%rbp)
   30888:	mov    %r10,-0x1f0(%rbp)
   3088f:	call   1f4e0 <__JS_FreeValueRT>
   30894:	mov    -0x210(%rbp),%eax
   3089a:	mov    -0x1f0(%rbp),%r10
   308a1:	jmp    2e097 <JS_CallInternal+0x77c7>
   308a6:	jne    27000 <JS_CallInternal+0x730>
   308ac:	mov    0x10(%r14),%rax
   308b0:	mov    0x4f0(%rax),%rax
   308b7:	test   %rax,%rax
   308ba:	je     30dd4 <JS_CallInternal+0xa504>
   308c0:	testb  $0x1,0x3c(%rax)
   308c4:	je     30dd4 <JS_CallInternal+0xa504>
   308ca:	mov    -0x230(%rbp),%esi
   308d0:	mov    %r14,%rdi
   308d3:	mov    %r10,-0x1f0(%rbp)
   308da:	call   37aa0 <JS_ThrowReferenceErrorNotDefined>
   308df:	mov    -0x1f0(%rbp),%r10
   308e6:	jmp    27000 <JS_CallInternal+0x730>
   308eb:	mov    (%rcx),%ecx
   308ed:	and    $0x3ffffff,%ecx
   308f3:	jne    2b026 <JS_CallInternal+0x4756>
   308f9:	xor    %ecx,%ecx
   308fb:	jmp    2b03c <JS_CallInternal+0x476c>
   30900:	movsd  0xb2b30(%rip),%xmm0        # e3438 <__PRETTY_FUNCTION__.0+0xb8>
   30908:	jmp    2db44 <JS_CallInternal+0x7274>
   3090d:	mov    0x10(%r14),%rdi
   30911:	mov    %rax,%rdx
   30914:	mov    %rcx,%rsi
   30917:	mov    %r10,-0x1f0(%rbp)
   3091e:	call   1f4e0 <__JS_FreeValueRT>
   30923:	mov    -0x1f0(%rbp),%r10
   3092a:	jmp    272ea <JS_CallInternal+0xa1a>
   3092f:	jne    27000 <JS_CallInternal+0x730>
   30935:	mov    0x10(%r14),%rax
   30939:	mov    0x4f0(%rax),%rax
   30940:	test   %rax,%rax
   30943:	je     27338 <JS_CallInternal+0xa68>
   30949:	testb  $0x1,0x3c(%rax)
   3094d:	je     27338 <JS_CallInternal+0xa68>
   30953:	mov    -0x230(%rbp),%esi
   30959:	mov    %r14,%rdi
   3095c:	mov    %r10,-0x1f0(%rbp)
   30963:	call   37aa0 <JS_ThrowReferenceErrorNotDefined>
   30968:	mov    -0x1f0(%rbp),%r10
   3096f:	jmp    27000 <JS_CallInternal+0x730>
   30974:	mov    0x10(%r14),%rdi
   30978:	mov    %rax,%rdx
   3097b:	mov    %rcx,%rsi
   3097e:	mov    %r10,-0x1f0(%rbp)
   30985:	call   1f4e0 <__JS_FreeValueRT>
   3098a:	mov    -0x1f0(%rbp),%r10
   30991:	jmp    273a6 <JS_CallInternal+0xad6>
   30996:	movslq -0x164(%rbp),%rsi
   3099d:	mov    0x10(%r14),%rdi
   309a1:	mov    %rcx,-0x230(%rbp)
   309a8:	mov    %r10,-0x220(%rbp)
   309af:	shl    $0x4,%rsi
   309b3:	mov    %rsi,-0x210(%rbp)
   309ba:	call   16220 <__js_malloc>
   309bf:	mov    -0x178(%rbp),%r9
   309c6:	mov    -0x210(%rbp),%rsi
   309cd:	mov    %rax,%rdx
   309d0:	xor    %eax,%eax
   309d2:	mov    -0x220(%rbp),%r10
   309d9:	mov    -0x230(%rbp),%rcx
   309e0:	test   %rdx,%rdx
   309e3:	je     31871 <JS_CallInternal+0xafa1>
   309e9:	mov    0x8(%r9,%rax,1),%r8
   309ee:	mov    (%r9,%rax,1),%rdi
   309f2:	cmp    $0xfffffff6,%r8d
   309f6:	jbe    309fc <JS_CallInternal+0xa12c>
   309f8:	addl   $0x1,-0x4(%rdi)
   309fc:	mov    %rdi,(%rdx,%rax,1)
   30a00:	mov    %r8,0x8(%rdx,%rax,1)
   30a05:	add    $0x10,%rax
   30a09:	cmp    %rax,%rsi
   30a0c:	jne    309e9 <JS_CallInternal+0xa119>
   30a0e:	mov    -0x164(%rbp),%eax
   30a14:	mov    %rdx,0x30(%rcx)
   30a18:	mov    %eax,0x38(%rcx)
   30a1b:	mov    %rcx,(%rbx)
   30a1e:	mov    %r12,0x8(%rbx)
   30a22:	jmp    2c178 <JS_CallInternal+0x58a8>
   30a27:	mov    0x10(%r14),%rdi
   30a2b:	mov    %rsi,%rdx
   30a2e:	mov    %rcx,%rsi
   30a31:	mov    %rax,-0x1f0(%rbp)
   30a38:	call   1f4e0 <__JS_FreeValueRT>
   30a3d:	mov    -0x1f0(%rbp),%rax
   30a44:	jmp    2dec8 <JS_CallInternal+0x75f8>
   30a49:	test   %eax,%eax
   30a4b:	jne    304a6 <JS_CallInternal+0x9bd6>
   30a51:	jmp    2e56c <JS_CallInternal+0x7c9c>
   30a56:	cs nopw 0x0(%rax,%rax,1)
   30a60:	mov    0x10(%r14),%rdi
   30a64:	mov    %rax,%rdx
   30a67:	mov    %rcx,%rsi
   30a6a:	mov    %r11,-0x1f0(%rbp)
   30a71:	call   1f4e0 <__JS_FreeValueRT>
   30a76:	mov    -0x1f0(%rbp),%r11
   30a7d:	jmp    2ce20 <JS_CallInternal+0x6550>
   30a82:	cmp    $0xf2,%r12d
   30a89:	jg     31138 <JS_CallInternal+0xa868>
   30a8f:	xor    %eax,%eax
   30a91:	mov    $0x3,%ecx
   30a96:	jmp    28309 <JS_CallInternal+0x1a39>
   30a9b:	mov    0x10(%r14),%rdi
   30a9f:	mov    %esi,%edx
   30aa1:	lea    -0x80(%rbp),%rsi
   30aa5:	mov    %r10,-0x1f0(%rbp)
   30aac:	call   19290 <JS_AtomGetStrRT.constprop.0>
   30ab1:	mov    -0x1f0(%rbp),%r10
   30ab8:	mov    %rax,%rdx
   30abb:	jmp    28e23 <JS_CallInternal+0x2553>
   30ac0:	cmpl   $0xfffffff6,-0x188(%rbp)
   30ac7:	jbe    2f1f5 <JS_CallInternal+0x8925>
   30acd:	mov    -0x4(%rbx),%eax
   30ad0:	sub    $0x1,%eax
   30ad3:	mov    %eax,-0x4(%rbx)
   30ad6:	test   %eax,%eax
   30ad8:	jg     2f1f5 <JS_CallInternal+0x8925>
   30ade:	mov    -0x188(%rbp),%rdx
   30ae5:	mov    0x10(%r14),%rdi
   30ae9:	mov    %rbx,%rsi
   30aec:	mov    %r10,-0x1f0(%rbp)
   30af3:	mov    %r8,-0x198(%rbp)
   30afa:	call   1f4e0 <__JS_FreeValueRT>
   30aff:	mov    -0x198(%rbp),%r8
   30b06:	mov    -0x1f0(%rbp),%r10
   30b0d:	jmp    2f1f5 <JS_CallInternal+0x8925>
   30b12:	mov    -0x1a8(%rbp),%eax
   30b18:	sub    $0x2,%eax
   30b1b:	cmp    $0x1,%eax
   30b1e:	ja     31343 <JS_CallInternal+0xaa73>
   30b24:	mov    0x188(%r14),%rax
   30b2b:	mov    0x180(%r14),%rdx
   30b32:	cmp    $0xfffffff6,%eax
   30b35:	jbe    2ab17 <JS_CallInternal+0x4247>
   30b3b:	addl   $0x1,-0x4(%rdx)
   30b3f:	jmp    2ab17 <JS_CallInternal+0x4247>
   30b44:	movsd  0xb9ff4(%rip),%xmm0        # eab40 <typed_array_size_log2+0x28>
   30b4c:	jmp    2db44 <JS_CallInternal+0x7274>
   30b51:	mov    %r13,%r10
   30b54:	jmp    27000 <JS_CallInternal+0x730>
   30b59:	mov    0x188(%r14),%rdx
   30b60:	mov    0x180(%r14),%rax
   30b67:	cmp    $0xfffffff6,%edx
   30b6a:	jbe    30b70 <JS_CallInternal+0xa2a0>
   30b6c:	addl   $0x1,-0x4(%rax)
   30b70:	mov    %rax,-0x30(%rbx)
   30b74:	mov    %rdx,-0x28(%rbx)
   30b78:	jmp    2c798 <JS_CallInternal+0x5ec8>
   30b7d:	cmp    $0xfffffff9,%edx
   30b80:	je     31690 <JS_CallInternal+0xadc0>
   30b86:	mov    -0x160(%rbp),%rsi
   30b8d:	mov    %r10,0x30(%rsi)
   30b91:	mov    (%r12),%rsi
   30b95:	addl   $0x1,-0x4(%rsi)
   30b99:	jmp    30186 <JS_CallInternal+0x98b6>
   30b9e:	mov    0x10(%r14),%rdi
   30ba2:	mov    %rax,%rdx
   30ba5:	mov    %rcx,%rsi
   30ba8:	call   1f4e0 <__JS_FreeValueRT>
   30bad:	jmp    2acdd <JS_CallInternal+0x440d>
   30bb2:	mov    $0xffffffff,%r8d
   30bb8:	jmp    2ebaa <JS_CallInternal+0x82da>
   30bbd:	mov    -0x158(%rbp),%rdi
   30bc4:	mov    %r12,%rsi
   30bc7:	mov    %r10,-0x1f0(%rbp)
   30bce:	call   24000 <free_var_ref>
   30bd3:	mov    -0x1f0(%rbp),%r10
   30bda:	jmp    26ff2 <JS_CallInternal+0x722>
   30bdf:	movsd  -0x10(%rbx),%xmm0
   30be4:	mov    0x30(%rcx),%rsi
   30be8:	mov    %eax,%eax
   30bea:	movsd  %xmm0,(%rsi,%rax,8)
   30bef:	jmp    27f74 <JS_CallInternal+0x16a4>
   30bf4:	mov    -0x210(%rbp),%r13
   30bfb:	mov    0x10(%r14),%rdi
   30bff:	mov    %r12,%rsi
   30c02:	mov    %r10,-0x220(%rbp)
   30c09:	mov    %r13,%rdx
   30c0c:	call   1f4e0 <__JS_FreeValueRT>
   30c11:	mov    -0x220(%rbp),%r10
   30c18:	jmp    28602 <JS_CallInternal+0x1d32>
   30c1d:	movq   %rsi,%xmm1
   30c22:	cmp    $0x8,%eax
   30c25:	je     303bb <JS_CallInternal+0x9aeb>
   30c2b:	test   %eax,%eax
   30c2d:	jne    2c5f1 <JS_CallInternal+0x5d21>
   30c33:	pxor   %xmm0,%xmm0
   30c37:	cvtsi2sd %ecx,%xmm0
   30c3b:	jmp    303c0 <JS_CallInternal+0x9af0>
   30c40:	lea    -0x2(%rcx),%eax
   30c43:	cmp    $0x1,%eax
   30c46:	jbe    31918 <JS_CallInternal+0xb048>
   30c4c:	cmp    $0xffffffff,%ecx
   30c4f:	jne    2e866 <JS_CallInternal+0x7f96>
   30c55:	movzbl 0x11(%r8),%r12d
   30c5a:	mov    %r8,%rsi
   30c5d:	mov    %rcx,%rdx
   30c60:	mov    %r14,%rdi
   30c63:	and    $0x1,%r12d
   30c67:	call   1f660 <JS_FreeValue>
   30c6c:	jmp    2bb44 <JS_CallInternal+0x5274>
   30c71:	lea    0xac95e(%rip),%rsi        # dd5d6 <_IO_stdin_used+0x5d6>
   30c78:	mov    %r14,%rdi
   30c7b:	xor    %eax,%eax
   30c7d:	call   35a80 <JS_ThrowTypeError>
   30c82:	mov    %r13,%r10
   30c85:	jmp    27000 <JS_CallInternal+0x730>
   30c8a:	movq   %rdx,%xmm1
   30c8f:	cmp    $0x8,%ecx
   30c92:	je     30cca <JS_CallInternal+0xa3fa>
   30c94:	test   %ecx,%ecx
   30c96:	jne    303df <JS_CallInternal+0x9b0f>
   30c9c:	pxor   %xmm0,%xmm0
   30ca0:	cvtsi2sd %eax,%xmm0
   30ca4:	xor    %eax,%eax
   30ca6:	comisd %xmm0,%xmm1
   30caa:	movq   $0x1,-0x18(%rbx)
   30cb2:	setae  %al
   30cb5:	sub    $0x10,%rbx
   30cb9:	mov    %rax,-0x10(%rbx)
   30cbd:	jmp    295a3 <JS_CallInternal+0x2cd3>
   30cc2:	pxor   %xmm1,%xmm1
   30cc6:	cvtsi2sd %edx,%xmm1
   30cca:	movq   %rax,%xmm0
   30ccf:	jmp    30ca4 <JS_CallInternal+0xa3d4>
   30cd1:	mov    %r13,%r10
   30cd4:	jmp    27000 <JS_CallInternal+0x730>
   30cd9:	lea    0x7(%rcx),%edi
   30cdc:	cmp    $0x1,%edi
   30cdf:	ja     2ffa2 <JS_CallInternal+0x96d2>
   30ce5:	xchg   %rcx,%rdx
   30ce8:	mov    %rsi,%r12
   30ceb:	mov    %r14,%rdi
   30cee:	mov    %rax,%rsi
   30cf1:	mov    %rdx,%r8
   30cf4:	mov    %r12,%rdx
   30cf7:	lea    -0x10(%rbx),%rbx
   30cfb:	call   45d90 <JS_ConcatString>
   30d00:	mov    %r13,%r10
   30d03:	mov    %rdx,-0x8(%rbx)
   30d07:	cmpl   $0x6,-0x8(%rbx)
   30d0b:	mov    %rax,-0x10(%rbx)
   30d0f:	jne    2c425 <JS_CallInternal+0x5b55>
   30d15:	jmp    27000 <JS_CallInternal+0x730>
   30d1a:	mov    %r13,%r10
   30d1d:	jmp    27000 <JS_CallInternal+0x730>
   30d22:	test   %esi,%esi
   30d24:	jne    2ffa2 <JS_CallInternal+0x96d2>
   30d2a:	pxor   %xmm1,%xmm1
   30d2e:	cvtsi2sd %eax,%xmm1
   30d32:	movq   %rdx,%xmm0
   30d37:	addsd  %xmm1,%xmm0
   30d3b:	movq   $0x8,-0x18(%rbx)
   30d43:	movsd  %xmm0,-0x20(%rbx)
   30d48:	jmp    2c421 <JS_CallInternal+0x5b51>
   30d4d:	movq   %rax,%xmm1
   30d52:	cmp    $0x8,%ecx
   30d55:	je     30d32 <JS_CallInternal+0xa462>
   30d57:	test   %ecx,%ecx
   30d59:	jne    2ffa2 <JS_CallInternal+0x96d2>
   30d5f:	pxor   %xmm0,%xmm0
   30d63:	cvtsi2sd %edx,%xmm0
   30d67:	jmp    30d37 <JS_CallInternal+0xa467>
   30d69:	mov    %rax,(%rbx)
   30d6c:	mov    %rdx,0x8(%rbx)
   30d70:	mov    -0x1f0(%rbp),%rbx
   30d77:	jmp    27000 <JS_CallInternal+0x730>
   30d7c:	xor    %ecx,%ecx
   30d7e:	movq   $0x3,0x8(%rbx)
   30d86:	add    $0x10,%rbx
   30d8a:	mov    %rcx,-0x10(%rbx)
   30d8e:	jmp    2bfc1 <JS_CallInternal+0x56f1>
   30d93:	mov    0x10(%r14),%rdi
   30d97:	mov    %rax,%rdx
   30d9a:	mov    %rcx,%rsi
   30d9d:	call   1f4e0 <__JS_FreeValueRT>
   30da2:	jmp    2e55a <JS_CallInternal+0x7c8a>
   30da7:	mov    %r13,%r10
   30daa:	jmp    27000 <JS_CallInternal+0x730>
   30daf:	mov    0x10(%r14),%rdi
   30db3:	mov    %eax,%edx
   30db5:	lea    -0x80(%rbp),%rsi
   30db9:	mov    %r10,-0x1f0(%rbp)
   30dc0:	call   19290 <JS_AtomGetStrRT.constprop.0>
   30dc5:	mov    -0x1f0(%rbp),%r10
   30dcc:	mov    %rax,%rdx
   30dcf:	jmp    2fd46 <JS_CallInternal+0x9476>
   30dd4:	mov    $0x3,%eax
   30dd9:	xor    %ecx,%ecx
   30ddb:	jmp    27440 <JS_CallInternal+0xb70>
   30de0:	mov    0x10(%r14),%rdi
   30de4:	mov    %r8,%rsi
   30de7:	mov    %r13,%rdx
   30dea:	mov    %eax,-0x220(%rbp)
   30df0:	mov    %r10,-0x210(%rbp)
   30df7:	call   1f4e0 <__JS_FreeValueRT>
   30dfc:	mov    -0x220(%rbp),%eax
   30e02:	mov    -0x210(%rbp),%r10
   30e09:	jmp    2d3e2 <JS_CallInternal+0x6b12>
   30e0e:	mov    0x10(%r14),%rdi
   30e12:	mov    %rcx,%rsi
   30e15:	call   1f4e0 <__JS_FreeValueRT>
   30e1a:	jmp    27f8a <JS_CallInternal+0x16ba>
   30e1f:	mov    0x10(%r14),%rdi
   30e23:	mov    %rbx,%rdx
   30e26:	mov    %rcx,%rsi
   30e29:	mov    %r8,-0x220(%rbp)
   30e30:	call   1f4e0 <__JS_FreeValueRT>
   30e35:	mov    -0x220(%rbp),%r8
   30e3c:	jmp    2e833 <JS_CallInternal+0x7f63>
   30e41:	mov    -0x230(%rbp),%rdx
   30e48:	mov    0x10(%r14),%rdi
   30e4c:	mov    %rbx,%rsi
   30e4f:	mov    %r8,-0x210(%rbp)
   30e56:	call   1f4e0 <__JS_FreeValueRT>
   30e5b:	mov    -0x210(%rbp),%r8
   30e62:	jmp    2e85a <JS_CallInternal+0x7f8a>
   30e67:	mov    -0x158(%rbp),%rax
   30e6e:	xor    %edx,%edx
   30e70:	movslq %ecx,%rcx
   30e73:	movdqu 0x4d8(%rax),%xmm0
   30e7b:	movups %xmm0,-0x10(%rbx)
   30e7f:	mov    %rdx,0x4d8(%rax)
   30e86:	movq   $0x4,0x4e0(%rax)
   30e91:	mov    -0x150(%rbp),%rax
   30e98:	add    0x18(%rax),%rcx
   30e9c:	mov    %rcx,%r10
   30e9f:	jmp    26b91 <JS_CallInternal+0x2c1>
   30ea4:	lea    -0x2(%r12),%eax
   30ea9:	cmp    $0x1,%eax
   30eac:	jbe    3164c <JS_CallInternal+0xad7c>
   30eb2:	cmp    $0xffffffff,%r12d
   30eb6:	jne    2e698 <JS_CallInternal+0x7dc8>
   30ebc:	movzbl 0x11(%r8),%eax
   30ec1:	mov    %eax,%ecx
   30ec3:	and    $0x1,%ecx
   30ec6:	mov    %ecx,-0x1f0(%rbp)
   30ecc:	jmp    2fa4a <JS_CallInternal+0x917a>
   30ed1:	lea    -0x2(%r12),%eax
   30ed6:	cmp    $0x1,%eax
   30ed9:	jbe    31656 <JS_CallInternal+0xad86>
   30edf:	cmp    $0xffffffff,%r12d
   30ee3:	jne    2e698 <JS_CallInternal+0x7dc8>
   30ee9:	cmp    %r8,%rdi
   30eec:	mov    %rdi,%rsi
   30eef:	mov    %r14,%rdi
   30ef2:	mov    %r8,-0x210(%rbp)
   30ef9:	sete   %cl
   30efc:	movzbl %cl,%ecx
   30eff:	mov    %ecx,-0x1f0(%rbp)
   30f05:	call   1f660 <JS_FreeValue>
   30f0a:	mov    -0x210(%rbp),%r8
   30f11:	jmp    2fa4a <JS_CallInternal+0x917a>
   30f16:	test   %r12d,%r12d
   30f19:	jne    31075 <JS_CallInternal+0xa7a5>
   30f1f:	pxor   %xmm0,%xmm0
   30f23:	movq   %rdi,%xmm4
   30f28:	xor    %eax,%eax
   30f2a:	mov    %r12d,%ecx
   30f2d:	cvtsi2sd %r8d,%xmm0
   30f32:	ucomisd %xmm4,%xmm0
   30f36:	setnp  %al
   30f39:	cmove  %eax,%ecx
   30f3c:	jmp    2bb9a <JS_CallInternal+0x52ca>
   30f41:	mov    %r8,%r11
   30f44:	mov    %rdx,%r12
   30f47:	xor    %r8d,%r8d
   30f4a:	mov    %r10,%rdx
   30f4d:	mov    %r11,%rcx
   30f50:	mov    %r12,%rsi
   30f53:	mov    %r10,-0x220(%rbp)
   30f5a:	mov    %r11,-0x218(%rbp)
   30f61:	mov    %rdi,-0x210(%rbp)
   30f68:	call   1cba0 <js_strict_eq2.isra.0>
   30f6d:	mov    -0x210(%rbp),%rsi
   30f74:	mov    %r12,%rdx
   30f77:	mov    %r14,%rdi
   30f7a:	mov    %eax,-0x1f0(%rbp)
   30f80:	call   1f660 <JS_FreeValue>
   30f85:	mov    -0x220(%rbp),%r10
   30f8c:	mov    -0x218(%rbp),%r11
   30f93:	mov    %r14,%rdi
   30f96:	mov    %r10,%rsi
   30f99:	mov    %r11,%rdx
   30f9c:	call   1f660 <JS_FreeValue>
   30fa1:	movslq -0x1f0(%rbp),%r12
   30fa8:	jmp    2b22e <JS_CallInternal+0x495e>
   30fad:	lea    0xafe4c(%rip),%rsi        # e0e00 <_IO_stdin_used+0x3e00>
   30fb4:	mov    %r14,%rdi
   30fb7:	xor    %eax,%eax
   30fb9:	call   35a80 <JS_ThrowTypeError>
   30fbe:	mov    %r13,%r10
   30fc1:	jmp    27000 <JS_CallInternal+0x730>
   30fc6:	mov    %r13,%r10
   30fc9:	jmp    27000 <JS_CallInternal+0x730>
   30fce:	mov    %r13,%r10
   30fd1:	jmp    27000 <JS_CallInternal+0x730>
   30fd6:	mov    0x10(%r14),%rdi
   30fda:	mov    %r12d,%edx
   30fdd:	lea    -0x80(%rbp),%rsi
   30fe1:	mov    %r10,-0x1f0(%rbp)
   30fe8:	call   19290 <JS_AtomGetStrRT.constprop.0>
   30fed:	mov    -0x1f0(%rbp),%r10
   30ff4:	mov    %rax,%rdx
   30ff7:	jmp    30348 <JS_CallInternal+0x9a78>
   30ffc:	xor    %r12d,%r12d
   30fff:	cmp    $0xffffffff,%r8d
   31003:	jne    3100f <JS_CallInternal+0xa73f>
   31005:	xor    %r12d,%r12d
   31008:	cmp    %r10,%rdi
   3100b:	sete   %r12b
   3100f:	mov    %rdi,%rsi
   31012:	mov    %r14,%rdi
   31015:	mov    %r10,-0x1f0(%rbp)
   3101c:	mov    %r8,-0x210(%rbp)
   31023:	call   1f660 <JS_FreeValue>
   31028:	mov    -0x1f0(%rbp),%r10
   3102f:	mov    -0x210(%rbp),%r11
   31036:	mov    %r14,%rdi
   31039:	mov    %r10,%rsi
   3103c:	mov    %r11,%rdx
   3103f:	call   1f660 <JS_FreeValue>
   31044:	jmp    2b22e <JS_CallInternal+0x495e>
   31049:	test   %r8d,%r8d
   3104c:	jne    3109f <JS_CallInternal+0xa7cf>
   3104e:	pxor   %xmm0,%xmm0
   31052:	movq   %rdi,%xmm4
   31057:	xor    %r12d,%r12d
   3105a:	mov    $0x0,%eax
   3105f:	cvtsi2sd %r10d,%xmm0
   31064:	ucomisd %xmm4,%xmm0
   31068:	setnp  %r12b
   3106c:	cmovne %rax,%r12
   31070:	jmp    2b22e <JS_CallInternal+0x495e>
   31075:	cmp    $0x8,%r12d
   31079:	jne    2e698 <JS_CallInternal+0x7dc8>
   3107f:	movq   %rdi,%xmm5
   31084:	movq   %r8,%xmm6
   31089:	xor    %eax,%eax
   3108b:	mov    $0x0,%ecx
   31090:	ucomisd %xmm6,%xmm5
   31094:	setnp  %al
   31097:	cmove  %eax,%ecx
   3109a:	jmp    2bb9a <JS_CallInternal+0x52ca>
   3109f:	cmp    $0x8,%r8d
   310a3:	jne    31613 <JS_CallInternal+0xad43>
   310a9:	movq   %rdi,%xmm5
   310ae:	movq   %r10,%xmm6
   310b3:	xor    %r12d,%r12d
   310b6:	mov    $0x0,%eax
   310bb:	ucomisd %xmm6,%xmm5
   310bf:	setnp  %r12b
   310c3:	cmovne %rax,%r12
   310c7:	jmp    2b22e <JS_CallInternal+0x495e>
   310cc:	mov    0x10(%r14),%rdi
   310d0:	mov    %r9,%rsi
   310d3:	mov    %r10,%rdx
   310d6:	call   1f4e0 <__JS_FreeValueRT>
   310db:	jmp    27dee <JS_CallInternal+0x151e>
   310e0:	mov    -0x180(%rbp),%rdi
   310e7:	lea    0xafc2a(%rip),%rsi        # e0d18 <_IO_stdin_used+0x3d18>
   310ee:	xor    %eax,%eax
   310f0:	call   35a80 <JS_ThrowTypeError>
   310f5:	mov    %r13,%r10
   310f8:	jmp    27000 <JS_CallInternal+0x730>
   310fd:	movq   %rax,%xmm0
   31102:	cmp    $0x8,%edx
   31105:	je     2f603 <JS_CallInternal+0x8d33>
   3110b:	test   %edx,%edx
   3110d:	jne    2c5f1 <JS_CallInternal+0x5d21>
   31113:	pxor   %xmm1,%xmm1
   31117:	cvtsi2sd %ecx,%xmm1
   3111b:	jmp    2f608 <JS_CallInternal+0x8d38>
   31120:	mov    -0x210(%rbp),%rdx
   31127:	mov    0x10(%r14),%rdi
   3112b:	mov    %rcx,%rsi
   3112e:	call   1f4e0 <__JS_FreeValueRT>
   31133:	jmp    2f7ba <JS_CallInternal+0x8eea>
   31138:	mov    0x448(%rdi),%rax
   3113f:	mov    (%rax,%r12,8),%rsi
   31143:	mov    -0x4(%rsi),%eax
   31146:	sub    $0x1,%eax
   31149:	mov    %eax,-0x4(%rsi)
   3114c:	test   %eax,%eax
   3114e:	jg     30a8f <JS_CallInternal+0xa1bf>
   31154:	call   170e0 <JS_FreeAtomStruct>
   31159:	jmp    30a8f <JS_CallInternal+0xa1bf>
   3115e:	mov    0x10(%r14),%rdi
   31162:	mov    %eax,%edx
   31164:	lea    -0x80(%rbp),%rsi
   31168:	mov    %r10,-0x1f0(%rbp)
   3116f:	call   19290 <JS_AtomGetStrRT.constprop.0>
   31174:	mov    -0x1f0(%rbp),%r10
   3117b:	mov    %rax,%rdx
   3117e:	jmp    2f4d2 <JS_CallInternal+0x8c02>
   31183:	mov    %r13,%r10
   31186:	jmp    27000 <JS_CallInternal+0x730>
   3118b:	mov    -0x1f0(%rbp),%rbx
   31192:	mov    %r13,%r10
   31195:	jmp    27000 <JS_CallInternal+0x730>
   3119a:	xor    %r8d,%r8d
   3119d:	movq   $0x3,-0x8(%rbx)
   311a5:	mov    %r13,%r10
   311a8:	mov    %r8,-0x10(%rbx)
   311ac:	jmp    27000 <JS_CallInternal+0x730>
   311b1:	mov    0x10(%r14),%rdi
   311b5:	mov    %rax,%rdx
   311b8:	mov    %rcx,%rsi
   311bb:	call   1f4e0 <__JS_FreeValueRT>
   311c0:	jmp    2dbb9 <JS_CallInternal+0x72e9>
   311c5:	cmp    $0x8,%edx
   311c8:	je     317d9 <JS_CallInternal+0xaf09>
   311ce:	mov    -0x160(%rbp),%rsi
   311d5:	mov    %r10,0x30(%rsi)
   311d9:	mov    (%r12),%rsi
   311dd:	jmp    30186 <JS_CallInternal+0x98b6>
   311e2:	mov    %r8,%r11
   311e5:	mov    %rdx,%rax
   311e8:	mov    %rdx,%rdi
   311eb:	xor    %r8d,%r8d
   311ee:	mov    %r10,%rdx
   311f1:	mov    %r11,%rcx
   311f4:	mov    %r12,%rsi
   311f7:	mov    %r10,-0x220(%rbp)
   311fe:	mov    %r11,-0x218(%rbp)
   31205:	mov    %rax,-0x210(%rbp)
   3120c:	call   1cba0 <js_strict_eq2.isra.0>
   31211:	mov    -0x210(%rbp),%rsi
   31218:	mov    %r12,%rdx
   3121b:	mov    %r14,%rdi
   3121e:	mov    %eax,-0x1f0(%rbp)
   31224:	call   1f660 <JS_FreeValue>
   31229:	mov    -0x220(%rbp),%r10
   31230:	mov    -0x218(%rbp),%r11
   31237:	jmp    2fea1 <JS_CallInternal+0x95d1>
   3123c:	mov    %r13,%r10
   3123f:	jmp    27000 <JS_CallInternal+0x730>
   31244:	lea    0xac2a0(%rip),%rsi        # dd4eb <_IO_stdin_used+0x4eb>
   3124b:	mov    %r14,%rdi
   3124e:	call   35a80 <JS_ThrowTypeError>
   31253:	mov    %r13,%r10
   31256:	jmp    27000 <JS_CallInternal+0x730>
   3125b:	mov    %r13,%r10
   3125e:	jmp    27000 <JS_CallInternal+0x730>
   31263:	movq   %rax,%xmm0
   31268:	cmp    $0x8,%ecx
   3126b:	je     312a3 <JS_CallInternal+0xa9d3>
   3126d:	test   %ecx,%ecx
   3126f:	jne    2f3fb <JS_CallInternal+0x8b2b>
   31275:	pxor   %xmm1,%xmm1
   31279:	cvtsi2sd %edx,%xmm1
   3127d:	xor    %eax,%eax
   3127f:	comisd %xmm0,%xmm1
   31283:	movq   $0x1,-0x18(%rbx)
   3128b:	setae  %al
   3128e:	sub    $0x10,%rbx
   31292:	mov    %rax,-0x10(%rbx)
   31296:	jmp    29633 <JS_CallInternal+0x2d63>
   3129b:	pxor   %xmm0,%xmm0
   3129f:	cvtsi2sd %eax,%xmm0
   312a3:	movq   %rdx,%xmm1
   312a8:	jmp    3127d <JS_CallInternal+0xa9ad>
   312aa:	mov    0x10(%r14),%rdi
   312ae:	mov    %eax,%edx
   312b0:	lea    -0x80(%rbp),%rsi
   312b4:	mov    %r10,-0x1f0(%rbp)
   312bb:	call   19290 <JS_AtomGetStrRT.constprop.0>
   312c0:	mov    -0x1f0(%rbp),%r10
   312c7:	mov    %rax,%rdx
   312ca:	jmp    2f466 <JS_CallInternal+0x8b96>
   312cf:	mov    %rsi,%rdx
   312d2:	mov    %rdi,%rsi
   312d5:	mov    0x10(%r14),%rdi
   312d9:	mov    %rax,-0x230(%rbp)
   312e0:	mov    %rcx,-0x220(%rbp)
   312e7:	mov    %r8d,-0x210(%rbp)
   312ee:	mov    %r10,-0x1f0(%rbp)
   312f5:	call   1f4e0 <__JS_FreeValueRT>
   312fa:	mov    -0x230(%rbp),%rax
   31301:	mov    -0x220(%rbp),%rcx
   31308:	mov    -0x210(%rbp),%r8d
   3130f:	mov    -0x1f0(%rbp),%r10
   31316:	jmp    2ebbf <JS_CallInternal+0x82ef>
   3131b:	mov    0x10(%r14),%rdi
   3131f:	mov    %rax,%rdx
   31322:	mov    %rcx,%rsi
   31325:	call   1f4e0 <__JS_FreeValueRT>
   3132a:	jmp    2ebef <JS_CallInternal+0x831f>
   3132f:	mov    0x10(%r14),%rdi
   31333:	mov    %r10,%rsi
   31336:	mov    %r8,%rdx
   31339:	call   1f4e0 <__JS_FreeValueRT>
   3133e:	jmp    2e9e9 <JS_CallInternal+0x8119>
   31343:	mov    -0x1d0(%rbp),%rax
   3134a:	mov    -0x1a8(%rbp),%rdx
   31351:	mov    %r14,%rdi
   31354:	mov    %rax,%rsi
   31357:	call   4da50 <JS_ToObject>
   3135c:	mov    %rax,%rcx
   3135f:	mov    %rdx,%rax
   31362:	cmp    $0x6,%edx
   31365:	je     315d0 <JS_CallInternal+0xad00>
   3136b:	mov    %rcx,%rdx
   3136e:	jmp    2ab17 <JS_CallInternal+0x4247>
   31373:	xor    %ecx,%ecx
   31375:	cmp    $0xffffffff,%r8d
   31379:	jne    31383 <JS_CallInternal+0xaab3>
   3137b:	xor    %ecx,%ecx
   3137d:	cmp    %r10,%rdx
   31380:	sete   %cl
   31383:	mov    %rdx,%rax
   31386:	mov    %r14,%rdi
   31389:	mov    %r12,%rdx
   3138c:	mov    %r10,-0x210(%rbp)
   31393:	mov    %rax,%rsi
   31396:	mov    %r8,-0x220(%rbp)
   3139d:	mov    %ecx,-0x1f0(%rbp)
   313a3:	call   1f660 <JS_FreeValue>
   313a8:	mov    -0x210(%rbp),%r10
   313af:	mov    -0x220(%rbp),%r11
   313b6:	jmp    2fea1 <JS_CallInternal+0x95d1>
   313bb:	test   %r8d,%r8d
   313be:	jne    31486 <JS_CallInternal+0xabb6>
   313c4:	movq   %rdx,%xmm4
   313c9:	pxor   %xmm0,%xmm0
   313cd:	xor    %eax,%eax
   313cf:	mov    $0x1,%edx
   313d4:	cvtsi2sd %r10d,%xmm0
   313d9:	ucomisd %xmm4,%xmm0
   313dd:	setp   %al
   313e0:	cmovne %rdx,%rax
   313e4:	jmp    2b1dd <JS_CallInternal+0x490d>
   313e9:	mov    $0x6,%r8d
   313ef:	xor    %ecx,%ecx
   313f1:	mov    $0x6,%eax
   313f6:	jmp    2884f <JS_CallInternal+0x1f7f>
   313fb:	movq   %rax,%xmm0
   31400:	cmp    $0x8,%ecx
   31403:	je     3143b <JS_CallInternal+0xab6b>
   31405:	test   %ecx,%ecx
   31407:	jne    2fdd4 <JS_CallInternal+0x9504>
   3140d:	pxor   %xmm1,%xmm1
   31411:	cvtsi2sd %edx,%xmm1
   31415:	xor    %eax,%eax
   31417:	comisd %xmm0,%xmm1
   3141b:	movq   $0x1,-0x18(%rbx)
   31423:	seta   %al
   31426:	sub    $0x10,%rbx
   3142a:	mov    %rax,-0x10(%rbx)
   3142e:	jmp    2c555 <JS_CallInternal+0x5c85>
   31433:	pxor   %xmm0,%xmm0
   31437:	cvtsi2sd %eax,%xmm0
   3143b:	movq   %rdx,%xmm1
   31440:	jmp    31415 <JS_CallInternal+0xab45>
   31442:	mov    0x10(%r14),%rdi
   31446:	mov    %r9,%rsi
   31449:	mov    %r10,%rdx
   3144c:	call   1f4e0 <__JS_FreeValueRT>
   31451:	jmp    27d65 <JS_CallInternal+0x1495>
   31456:	mov    %r13,%r10
   31459:	jmp    27000 <JS_CallInternal+0x730>
   3145e:	mov    0x10(%r14),%rdi
   31462:	mov    %r10,%rsi
   31465:	mov    %r8,%rdx
   31468:	call   1f4e0 <__JS_FreeValueRT>
   3146d:	jmp    2ea48 <JS_CallInternal+0x8178>
   31472:	mov    0x10(%r14),%rdi
   31476:	mov    %r9,%rsi
   31479:	mov    %r10,%rdx
   3147c:	call   1f4e0 <__JS_FreeValueRT>
   31481:	jmp    27b96 <JS_CallInternal+0x12c6>
   31486:	cmp    $0x8,%r8d
   3148a:	jne    315bd <JS_CallInternal+0xaced>
   31490:	movq   %rdx,%xmm5
   31495:	movq   %r10,%xmm6
   3149a:	xor    %eax,%eax
   3149c:	mov    $0x1,%edx
   314a1:	ucomisd %xmm6,%xmm5
   314a5:	setp   %al
   314a8:	cmovne %rdx,%rax
   314ac:	jmp    2b1dd <JS_CallInternal+0x490d>
   314b1:	lea    -0x2(%rcx),%eax
   314b4:	cmp    $0x1,%eax
   314b7:	jbe    315fa <JS_CallInternal+0xad2a>
   314bd:	cmp    $0xffffffff,%ecx
   314c0:	jne    2e866 <JS_CallInternal+0x7f96>
   314c6:	cmp    %r8,%rdi
   314c9:	mov    %rdi,%rsi
   314cc:	mov    %r14,%rdi
   314cf:	mov    %r8,-0x1f0(%rbp)
   314d6:	sete   %r12b
   314da:	mov    %rcx,-0x210(%rbp)
   314e1:	call   1f660 <JS_FreeValue>
   314e6:	mov    -0x1f0(%rbp),%r8
   314ed:	mov    %r14,%rdi
   314f0:	movzbl %r12b,%r12d
   314f4:	mov    -0x210(%rbp),%r9
   314fb:	mov    %r8,%rsi
   314fe:	mov    %r9,%rdx
   31501:	call   1f660 <JS_FreeValue>
   31506:	jmp    2bb44 <JS_CallInternal+0x5274>
   3150b:	movq   %rdx,%xmm1
   31510:	cmp    $0x8,%ecx
   31513:	je     31564 <JS_CallInternal+0xac94>
   31515:	test   %ecx,%ecx
   31517:	jne    2fd94 <JS_CallInternal+0x94c4>
   3151d:	pxor   %xmm0,%xmm0
   31521:	cvtsi2sd %eax,%xmm0
   31525:	xor    %eax,%eax
   31527:	comisd %xmm0,%xmm1
   3152b:	movq   $0x1,-0x18(%rbx)
   31533:	seta   %al
   31536:	sub    $0x10,%rbx
   3153a:	mov    %rax,-0x10(%rbx)
   3153e:	jmp    295eb <JS_CallInternal+0x2d1b>
   31543:	lea    0xac03d(%rip),%rsi        # dd587 <_IO_stdin_used+0x587>
   3154a:	mov    %r14,%rdi
   3154d:	xor    %eax,%eax
   3154f:	call   35a80 <JS_ThrowTypeError>
   31554:	mov    %r13,%r10
   31557:	jmp    27000 <JS_CallInternal+0x730>
   3155c:	pxor   %xmm1,%xmm1
   31560:	cvtsi2sd %edx,%xmm1
   31564:	movq   %rax,%xmm0
   31569:	jmp    31525 <JS_CallInternal+0xac55>
   3156b:	test   %ecx,%ecx
   3156d:	jne    31591 <JS_CallInternal+0xacc1>
   3156f:	pxor   %xmm0,%xmm0
   31573:	movq   %rdi,%xmm4
   31578:	xor    %r12d,%r12d
   3157b:	cvtsi2sd %r8d,%xmm0
   31580:	ucomisd %xmm4,%xmm0
   31584:	setnp  %r12b
   31588:	cmovne %ecx,%r12d
   3158c:	jmp    2bb44 <JS_CallInternal+0x5274>
   31591:	cmp    $0x8,%ecx
   31594:	jne    2e866 <JS_CallInternal+0x7f96>
   3159a:	movq   %rdi,%xmm5
   3159f:	movq   %r8,%xmm6
   315a4:	xor    %r12d,%r12d
   315a7:	mov    $0x0,%eax
   315ac:	ucomisd %xmm6,%xmm5
   315b0:	setnp  %r12b
   315b4:	cmovne %eax,%r12d
   315b8:	jmp    2bb44 <JS_CallInternal+0x5274>
   315bd:	mov    %r10,%rsi
   315c0:	mov    %r8,%rdx
   315c3:	mov    %r14,%rdi
   315c6:	call   1f660 <JS_FreeValue>
   315cb:	jmp    2e9e9 <JS_CallInternal+0x8119>
   315d0:	mov    %r13,%r10
   315d3:	jmp    27000 <JS_CallInternal+0x730>
   315d8:	mov    0x10(%r14),%rdi
   315dc:	mov    %r12,%rsi
   315df:	mov    %rbx,%rdx
   315e2:	call   1f4e0 <__JS_FreeValueRT>
   315e7:	mov    -0x210(%rbp),%rcx
   315ee:	mov    -0x1f0(%rbp),%r10
   315f5:	jmp    2faaa <JS_CallInternal+0x91da>
   315fa:	movzbl 0x11(%rdi),%r12d
   315ff:	mov    %rdi,%rsi
   31602:	mov    %r14,%rdi
   31605:	and    $0x1,%r12d
   31609:	call   1f660 <JS_FreeValue>
   3160e:	jmp    2bb44 <JS_CallInternal+0x5274>
   31613:	mov    %r10,%rsi
   31616:	mov    %r8,%rdx
   31619:	mov    %r14,%rdi
   3161c:	call   1f660 <JS_FreeValue>
   31621:	jmp    2ea48 <JS_CallInternal+0x8178>
   31626:	mov    %r13,%r10
   31629:	jmp    27000 <JS_CallInternal+0x730>
   3162e:	cmp    %r8d,%edx
   31631:	mov    %r10,%rsi
   31634:	mov    %r8,%rdx
   31637:	mov    %r14,%rdi
   3163a:	sete   %r12b
   3163e:	call   1f660 <JS_FreeValue>
   31643:	movzbl %r12b,%r12d
   31647:	jmp    2b22e <JS_CallInternal+0x495e>
   3164c:	mov    $0x1,%ecx
   31651:	jmp    2bb9a <JS_CallInternal+0x52ca>
   31656:	movzbl 0x11(%rdi),%eax
   3165a:	mov    %rdi,%rsi
   3165d:	mov    %r14,%rdi
   31660:	mov    %eax,%ecx
   31662:	and    $0x1,%ecx
   31665:	mov    %ecx,-0x1f0(%rbp)
   3166b:	call   1f660 <JS_FreeValue>
   31670:	mov    -0x1f0(%rbp),%ecx
   31676:	jmp    2bb9a <JS_CallInternal+0x52ca>
   3167b:	mov    %r13,%r10
   3167e:	jmp    27000 <JS_CallInternal+0x730>
   31683:	mov    %r13,%r10
   31686:	jmp    27000 <JS_CallInternal+0x730>
   3168b:	call   11cd0 <__stack_chk_fail@plt>
   31690:	mov    -0x160(%rbp),%rax
   31697:	mov    %rdx,%r9
   3169a:	mov    %rcx,%r8
   3169d:	mov    %rcx,%rdx
   316a0:	mov    (%r12),%rsi
   316a4:	mov    %r9,%rcx
   316a7:	mov    %r14,%rdi
   316aa:	sub    $0x10,%rbx
   316ae:	mov    %r10,0x30(%rax)
   316b2:	mov    %r10,-0x210(%rbp)
   316b9:	mov    %r8,-0x1f0(%rbp)
   316c0:	mov    %r9,-0x1e8(%rbp)
   316c7:	call   16b90 <JS_ConcatStringInPlace>
   316cc:	mov    -0x1f0(%rbp),%r8
   316d3:	mov    -0x1e8(%rbp),%r9
   316da:	test   %eax,%eax
   316dc:	mov    -0x210(%rbp),%r10
   316e3:	jne    31744 <JS_CallInternal+0xae74>
   316e5:	mov    0x8(%r12),%rdx
   316ea:	mov    (%r12),%rax
   316ee:	cmp    $0xfffffff6,%edx
   316f1:	jbe    316f7 <JS_CallInternal+0xae27>
   316f3:	addl   $0x1,-0x4(%rax)
   316f7:	mov    %r8,%rcx
   316fa:	mov    %rax,%rsi
   316fd:	mov    %r9,%r8
   31700:	mov    %r14,%rdi
   31703:	mov    %r10,-0x1f0(%rbp)
   3170a:	call   45d90 <JS_ConcatString>
   3170f:	mov    -0x1f0(%rbp),%r10
   31716:	cmp    $0x6,%edx
   31719:	mov    %rax,%rcx
   3171c:	mov    %rdx,%rax
   3171f:	je     27000 <JS_CallInternal+0x730>
   31725:	mov    (%r12),%rsi
   31729:	mov    0x8(%r12),%rdx
   3172e:	mov    %rcx,(%r12)
   31732:	mov    %r14,%rdi
   31735:	mov    %rax,0x8(%r12)
   3173a:	call   1f660 <JS_FreeValue>
   3173f:	jmp    2c3cc <JS_CallInternal+0x5afc>
   31744:	mov    %r8,%rsi
   31747:	mov    %r9,%rdx
   3174a:	mov    %r14,%rdi
   3174d:	call   1f660 <JS_FreeValue>
   31752:	jmp    2c3cc <JS_CallInternal+0x5afc>
   31757:	mov    %ecx,%esi
   31759:	mov    %r14,%rdi
   3175c:	mov    %r10,-0x1f0(%rbp)
   31763:	call   37a20 <JS_ThrowReferenceErrorUninitialized>
   31768:	mov    -0x1f0(%rbp),%r10
   3176f:	jmp    27000 <JS_CallInternal+0x730>
   31774:	mov    %r13,%r10
   31777:	jmp    27000 <JS_CallInternal+0x730>
   3177c:	mov    %r13,%r10
   3177f:	cmp    $0xf2,%r12d
   31786:	jle    27000 <JS_CallInternal+0x730>
   3178c:	mov    0x10(%r14),%rdi
   31790:	mov    %r12d,%esi
   31793:	mov    %r13,-0x1f0(%rbp)
   3179a:	call   1b7f0 <JS_FreeAtom.part.0.isra.0>
   3179f:	mov    -0x1f0(%rbp),%r10
   317a6:	jmp    27000 <JS_CallInternal+0x730>
   317ab:	mov    %r13,%r10
   317ae:	jmp    27000 <JS_CallInternal+0x730>
   317b3:	mov    %r10,%rsi
   317b6:	mov    %r8,%rdx
   317b9:	mov    %r14,%rdi
   317bc:	mov    %r8,-0x1f0(%rbp)
   317c3:	call   1f660 <JS_FreeValue>
   317c8:	xor    %eax,%eax
   317ca:	cmp    -0x1f0(%rbp),%r12d
   317d1:	setne  %al
   317d4:	jmp    2b1dd <JS_CallInternal+0x490d>
   317d9:	movq   %rcx,%xmm0
   317de:	addsd  (%r12),%xmm0
   317e4:	sub    $0x10,%rbx
   317e8:	movq   $0x8,0x8(%r12)
   317f1:	movsd  %xmm0,(%r12)
   317f7:	jmp    2c3cc <JS_CallInternal+0x5afc>
   317fc:	mov    %r13,%r10
   317ff:	jmp    27000 <JS_CallInternal+0x730>
   31804:	lea    0xabdcb(%rip),%rsi        # dd5d6 <_IO_stdin_used+0x5d6>
   3180b:	mov    %r14,%rdi
   3180e:	xor    %eax,%eax
   31810:	call   35a80 <JS_ThrowTypeError>
   31815:	mov    %r13,%r10
   31818:	jmp    27000 <JS_CallInternal+0x730>
   3181d:	mov    %r13,%r10
   31820:	jmp    27000 <JS_CallInternal+0x730>
   31825:	mov    %r10,-0x1f0(%rbp)
   3182c:	xor    %r9d,%r9d
   3182f:	xor    %r8d,%r8d
   31832:	xor    %ecx,%ecx
   31834:	push   %r10
   31836:	mov    %r12,%rsi
   31839:	mov    %r13,%rdx
   3183c:	mov    %r14,%rdi
   3183f:	push   $0x0
   31841:	call   34d30 <build_backtrace>
   31846:	pop    %r11
   31848:	mov    -0x1f0(%rbp),%r10
   3184f:	pop    %r15
   31851:	jmp    2f992 <JS_CallInternal+0x90c2>
   31856:	cmp    $0x43,%r12d
   3185a:	jne    27cab <JS_CallInternal+0x13db>
   31860:	cmpw   $0x2,0x12(%r9)
   31866:	jne    27c68 <JS_CallInternal+0x1398>
   3186c:	jmp    27cab <JS_CallInternal+0x13db>
   31871:	mov    0x10(%r14),%r13
   31875:	cmpb   $0x0,0x4e9(%r13)
   3187d:	je     318c6 <JS_CallInternal+0xaff6>
   3187f:	mov    %rcx,%rsi
   31882:	mov    %r12,%rdx
   31885:	mov    %r14,%rdi
   31888:	mov    %r10,-0x210(%rbp)
   3188f:	call   1f660 <JS_FreeValue>
   31894:	xor    %esi,%esi
   31896:	movq   $0x6,0x8(%rbx)
   3189e:	mov    -0x210(%rbp),%r10
   318a5:	mov    %rsi,(%rbx)
   318a8:	jmp    30d70 <JS_CallInternal+0xa4a0>
   318ad:	call   37a20 <JS_ThrowReferenceErrorUninitialized>
   318b2:	mov    -0x1f0(%rbp),%r10
   318b9:	jmp    27000 <JS_CallInternal+0x730>
   318be:	mov    %r13,%r10
   318c1:	jmp    27000 <JS_CallInternal+0x730>
   318c6:	movb   $0x1,0x4e9(%r13)
   318ce:	lea    0xabc08(%rip),%rsi        # dd4dd <_IO_stdin_used+0x4dd>
   318d5:	mov    %r14,%rdi
   318d8:	xor    %eax,%eax
   318da:	mov    %rcx,-0x220(%rbp)
   318e1:	mov    %r10,-0x210(%rbp)
   318e8:	call   37c60 <JS_ThrowInternalError>
   318ed:	movb   $0x0,0x4e9(%r13)
   318f5:	mov    -0x220(%rbp),%rcx
   318fc:	mov    -0x210(%rbp),%r10
   31903:	jmp    3187f <JS_CallInternal+0xafaf>
   31908:	mov    %r13,%r10
   3190b:	jmp    27000 <JS_CallInternal+0x730>
   31910:	mov    %r13,%r10
   31913:	jmp    27000 <JS_CallInternal+0x730>
   31918:	mov    $0x1,%r12d
   3191e:	jmp    2bb44 <JS_CallInternal+0x5274>
   31923:	mov    %r13,%r10
   31926:	jmp    27000 <JS_CallInternal+0x730>
   3192b:	mov    %r12,%rbx
   3192e:	mov    %r13,%r10
   31931:	jmp    27000 <JS_CallInternal+0x730>
   31936:	mov    %r13,%r10
   31939:	cmp    $0xf2,%r12d
   31940:	jle    27000 <JS_CallInternal+0x730>
   31946:	mov    0x10(%r14),%rdi
   3194a:	mov    %r12d,%esi
   3194d:	mov    %r13,-0x1f0(%rbp)
   31954:	call   1b7f0 <JS_FreeAtom.part.0.isra.0>
   31959:	mov    -0x1f0(%rbp),%r10
   31960:	jmp    27000 <JS_CallInternal+0x730>
   31965:	mov    0x10(%r14),%rdi
   31969:	mov    %rcx,%rsi
   3196c:	call   1f4e0 <__JS_FreeValueRT>
   31971:	jmp    280af <JS_CallInternal+0x17df>
   31976:	mov    0x10(%r14),%rdi
   3197a:	mov    %rcx,%rsi
   3197d:	call   1f4e0 <__JS_FreeValueRT>
   31982:	jmp    2812d <JS_CallInternal+0x185d>

Disassembly of section .fini:
