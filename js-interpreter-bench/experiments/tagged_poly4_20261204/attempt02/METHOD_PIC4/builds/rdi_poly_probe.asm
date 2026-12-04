
METHOD_PIC4/builds/work/release/qjs:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .plt.got:

Disassembly of section .plt.sec:

Disassembly of section .text:

0000000000014a30 <rdi_poly_probe>:
   14a30:	movzbl 0x60(%rsi),%eax
   14a34:	mov    %rdi,%r9
   14a37:	mov    %rdx,%r10
   14a3a:	mov    %rsi,%rdi
   14a3d:	test   %al,%al
   14a3f:	je     14a5a <rdi_poly_probe+0x2a>
   14a41:	mov    0x18(%r10),%r8
   14a45:	movzbl %al,%edx
   14a48:	xor    %eax,%eax
   14a4a:	cmp    %r8,(%rsi)
   14a4d:	je     14a60 <rdi_poly_probe+0x30>
   14a4f:	add    $0x1,%eax
   14a52:	add    $0x18,%rsi
   14a56:	cmp    %edx,%eax
   14a58:	jb     14a4a <rdi_poly_probe+0x1a>
   14a5a:	xor    %edx,%edx
   14a5c:	mov    %rdx,%rax
   14a5f:	ret
   14a60:	lea    (%rax,%rax,2),%rdx
   14a64:	lea    (%rdi,%rdx,8),%r8
   14a68:	mov    0x8(%r8),%rsi
   14a6c:	test   %rsi,%rsi
   14a6f:	je     14aa0 <rdi_poly_probe+0x70>
   14a71:	and    $0x3f,%ecx
   14a74:	xor    %edx,%edx
   14a76:	mov    0x8a4(%r9,%rcx,4),%ecx
   14a7e:	cmp    %ecx,0x14(%r8)
   14a82:	jne    14a94 <rdi_poly_probe+0x64>
   14a84:	lea    (%rax,%rax,2),%rax
   14a88:	mov    0x10(%rdi,%rax,8),%edx
   14a8c:	shl    $0x4,%rdx
   14a90:	add    0x20(%rsi),%rdx
   14a94:	mov    %rdx,%rax
   14a97:	ret
   14a98:	nopl   0x0(%rax,%rax,1)
   14aa0:	mov    %r10,%rsi
   14aa3:	jmp    14a84 <rdi_poly_probe+0x54>

Disassembly of section .fini:
