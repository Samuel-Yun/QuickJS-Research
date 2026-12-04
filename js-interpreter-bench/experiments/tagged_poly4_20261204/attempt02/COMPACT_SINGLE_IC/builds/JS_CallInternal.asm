
/home/wssy/workspace/QuickJS-Research/js-interpreter-bench/experiments/tagged_poly4_20261204/attempt02/COMPACT_SINGLE_IC/builds/work/release/qjs:     file format elf64-x86-64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .plt.got:

Disassembly of section .plt.sec:

Disassembly of section .text:

00000000000263d0 <JS_CallInternal>:
   263d0:	push   %rbp
   263d1:	mov    %rsp,%rbp
   263d4:	push   %r15
   263d6:	mov    %r8,%r15
   263d9:	push   %r14
   263db:	mov    %rcx,%r14
   263de:	push   %r13
   263e0:	mov    %rdx,%r13
   263e3:	push   %r12
   263e5:	mov    %rsi,%r12
   263e8:	push   %rbx
   263e9:	sub    $0x288,%rsp
   263f0:	mov    0x10(%rbp),%rax
   263f4:	mov    %rdi,-0x180(%rbp)
   263fb:	mov    %rsi,-0x148(%rbp)
   26402:	mov    %rax,-0x1b0(%rbp)
   26409:	mov    0x18(%rbp),%rax
   2640d:	mov    %rsi,-0x1c0(%rbp)
   26414:	mov    %rax,-0x1a0(%rbp)
   2641b:	mov    0x20(%rbp),%rax
   2641f:	mov    %rdx,-0x1b8(%rbp)
   26426:	mov    %rcx,-0x1d0(%rbp)
   2642d:	mov    %r8,-0x1a8(%rbp)
   26434:	mov    %r9d,-0x164(%rbp)
   2643b:	mov    %rax,-0x178(%rbp)
   26442:	mov    %fs:0x28,%rax
   2644b:	mov    %rax,-0x38(%rbp)
   2644f:	mov    0x10(%rdi),%rax
   26453:	mov    %rax,-0x158(%rbp)
   2645a:	mov    0x1a8(%rdi),%eax
   26460:	mov    %eax,-0x150(%rbp)
   26466:	sub    $0x1,%eax
   26469:	mov    %eax,0x1a8(%rdi)
   2646f:	test   %eax,%eax
   26471:	jle    26ec8 <JS_CallInternal+0xaf8>
   26477:	cmp    $0xffffffff,%r13d
   2647b:	jne    26f60 <JS_CallInternal+0xb90>
   26481:	mov    -0x148(%rbp),%rax
   26488:	movzwl 0x12(%rax),%eax
   2648c:	cmp    $0xd,%ax
   26490:	jne    27062 <JS_CallInternal+0xc92>
   26496:	mov    -0x148(%rbp),%rax
   2649d:	mov    0x28(%rax),%rax
   264a1:	mov    %rax,-0x150(%rbp)
   264a8:	movzwl 0x38(%rax),%r8d
   264ad:	cmp    -0x164(%rbp),%r8d
   264b4:	jg     266a7 <JS_CallInternal+0x2d7>
   264ba:	mov    0x28(%rbp),%eax
   264bd:	and    $0x2,%eax
   264c0:	cmovne %r8d,%eax
   264c4:	mov    -0x150(%rbp),%rdi
   264cb:	mov    -0x158(%rbp),%r15
   264d2:	movzwl 0x3a(%rdi),%r10d
   264d7:	movzwl 0x3e(%rdi),%esi
   264db:	movzwl 0x40(%rdi),%edx
   264df:	mov    %rbp,%rdi
   264e2:	mov    %rsi,%rcx
   264e5:	add    %r10d,%esi
   264e8:	mov    %r10,%rbx
   264eb:	add    %eax,%esi
   264ed:	mov    %rdx,%r9
   264f0:	movslq %esi,%rsi
   264f3:	lea    (%rdx,%rsi,2),%rsi
   264f7:	shl    $0x3,%rsi
   264fb:	sub    %rsi,%rdi
   264fe:	cmp    0x4d0(%r15),%rdi
   26505:	jb     270b4 <JS_CallInternal+0xce4>
   2650b:	mov    -0x150(%rbp),%rdi
   26512:	add    $0x17,%rsi
   26516:	mov    %rsi,%r11
   26519:	movzbl 0x10(%rdi),%edi
   2651d:	and    $0xfffffffffffff000,%r11
   26524:	mov    %r12,-0xf8(%rbp)
   2652b:	mov    %r13,-0xf0(%rbp)
   26532:	mov    %edi,-0xc4(%rbp)
   26538:	mov    -0x164(%rbp),%edi
   2653e:	mov    %edi,-0xc8(%rbp)
   26544:	mov    -0x148(%rbp),%rdi
   2654b:	mov    0x30(%rdi),%rdi
   2654f:	mov    %rdi,-0x190(%rbp)
   26556:	mov    %rsp,%rdi
   26559:	sub    %r11,%rdi
   2655c:	cmp    %rdi,%rsp
   2655f:	je     26576 <JS_CallInternal+0x1a6>
   26561:	sub    $0x1000,%rsp
   26568:	orq    $0x0,0xff8(%rsp)
   26571:	cmp    %rdi,%rsp
   26574:	jne    26561 <JS_CallInternal+0x191>
   26576:	and    $0xff0,%esi
   2657c:	sub    %rsi,%rsp
   2657f:	test   %rsi,%rsi
   26582:	je     2658a <JS_CallInternal+0x1ba>
   26584:	orq    $0x0,-0x8(%rsp,%rsi,1)
   2658a:	mov    -0x178(%rbp),%rsi
   26591:	lea    0xf(%rsp),%rdi
   26596:	and    $0xfffffffffffffff0,%rdi
   2659a:	mov    %rdi,-0x1f8(%rbp)
   265a1:	mov    %rsi,-0x1c8(%rbp)
   265a8:	test   %eax,%eax
   265aa:	jne    2cfb0 <JS_CallInternal+0x6be0>
   265b0:	cltq
   265b2:	shl    $0x4,%rax
   265b6:	add    %rdi,%rax
   265b9:	mov    %rax,-0x170(%rbp)
   265c0:	mov    %rax,-0xe0(%rbp)
   265c7:	mov    -0x1c8(%rbp),%rax
   265ce:	mov    %rax,-0xe8(%rbp)
   265d5:	test   %r10d,%r10d
   265d8:	je     26618 <JS_CallInternal+0x248>
   265da:	mov    -0x170(%rbp),%rdi
   265e1:	mov    %rbx,%rsi
   265e4:	shl    $0x4,%rsi
   265e8:	mov    %rdi,%rax
   265eb:	add    %rdi,%rsi
   265ee:	nopl   0x0(%rax)
   265f5:	data16 cs nopw 0x0(%rax,%rax,1)
   26600:	movq   $0x0,(%rax)
   26607:	add    $0x10,%rax
   2660b:	movq   $0x3,-0x8(%rax)
   26613:	cmp    %rsi,%rax
   26616:	jne    26600 <JS_CallInternal+0x230>
   26618:	shl    $0x4,%rbx
   2661c:	shl    $0x4,%rcx
   26620:	add    -0x170(%rbp),%rbx
   26627:	lea    (%rbx,%rcx,1),%rdi
   2662b:	mov    %rdi,-0xd8(%rbp)
   26632:	test   %r9w,%r9w
   26636:	je     26643 <JS_CallInternal+0x273>
   26638:	shl    $0x3,%rdx
   2663c:	xor    %esi,%esi
   2663e:	call   11860 <memset@plt>
   26643:	mov    -0x158(%rbp),%rdx
   2664a:	mov    -0x150(%rbp),%rcx
   26651:	mov    %rbx,-0x1d8(%rbp)
   26658:	mov    0x4f0(%rdx),%rax
   2665f:	mov    0x18(%rcx),%r10
   26663:	mov    0x48(%rcx),%r14
   26667:	mov    -0x148(%rbp),%rcx
   2666e:	mov    %rax,-0x100(%rbp)
   26675:	lea    -0x100(%rbp),%rax
   2667c:	mov    %rax,0x4f0(%rdx)
   26683:	mov    %rcx,-0x1e0(%rbp)
   2668a:	mov    %rax,-0x160(%rbp)
   26691:	movzbl (%r10),%eax
   26695:	lea    0xe86a4(%rip),%r15        # 10ed40 <dispatch_table.89>
   2669c:	lea    0x1(%r10),%r13
   266a0:	mov    %rax,%r12
   266a3:	jmp    *(%r15,%rax,8)
   266a7:	mov    %r8d,%eax
   266aa:	jmp    264c4 <JS_CallInternal+0xf4>
   266af:	endbr64
   266b3:	xchg   %ax,%ax
   266b5:	data16 cs nopw 0x0(%rax,%rax,1)
   266c0:	endbr64
   266c4:	lea    -0xb3(%r12),%eax
   266cc:	movq   $0x0,0x8(%rbx)
   266d4:	add    $0x1,%r13
   266d8:	add    $0x10,%rbx
   266dc:	mov    %rax,-0x10(%rbx)
   266e0:	movzbl -0x1(%r13),%eax
   266e5:	mov    %rax,%r12
   266e8:	mov    (%r15,%rax,8),%rax
   266ec:	jmp    *%rax
   266ee:	endbr64
   266f2:	nopl   (%rax)
   266f5:	data16 cs nopw 0x0(%rax,%rax,1)
   26700:	endbr64
   26704:	mov    0x4(%r13),%eax
   26708:	movdqu -0x10(%rbx),%xmm3
   2670d:	lea    0x9(%r13),%r10
   26711:	mov    %r14,%rdi
   26714:	mov    0x0(%r13),%ecx
   26718:	mov    %r10,-0x210(%rbp)
   2671f:	mov    %eax,-0x200(%rbp)
   26725:	movzbl 0x8(%r13),%eax
   2672a:	movaps %xmm3,-0x1f0(%rbp)
   26731:	mov    -0x1e8(%rbp),%rdx
   26738:	mov    %al,-0x220(%rbp)
   2673e:	mov    -0x160(%rbp),%rax
   26745:	mov    %ecx,-0x230(%rbp)
   2674b:	mov    %rdx,%r13
   2674e:	mov    %r10,0x30(%rax)
   26752:	mov    -0x1f0(%rbp),%rax
   26759:	mov    %rax,%rsi
   2675c:	mov    %rax,-0x238(%rbp)
   26763:	call   72680 <JS_HasProperty>
   26768:	mov    -0x210(%rbp),%r10
   2676f:	test   %eax,%eax
   26771:	js     27110 <JS_CallInternal+0xd40>
   26777:	je     2d0f0 <JS_CallInternal+0x6d20>
   2677d:	cmpb   $0x0,-0x220(%rbp)
   26784:	jne    2d181 <JS_CallInternal+0x6db1>
   2678a:	sub    $0x71,%r12d
   2678e:	cmp    $0x4,%r12d
   26792:	ja     27045 <JS_CallInternal+0xc75>
   26798:	lea    0xbfadd(%rip),%rdx        # e627c <qjsc_repl_size+0x510>
   2679f:	movslq (%rdx,%r12,4),%rax
   267a3:	add    %rdx,%rax
   267a6:	notrack jmp *%rax
   267a9:	endbr64
   267ad:	endbr64
   267b1:	lea    -0xec(%r12),%r9d
   267b9:	mov    %r13,%r10
   267bc:	movslq %r9d,%r11
   267bf:	mov    -0x160(%rbp),%rax
   267c6:	mov    %rbx,%r13
   267c9:	xor    %ecx,%ecx
   267cb:	shl    $0x4,%r11
   267cf:	mov    %r10,-0x1f0(%rbp)
   267d6:	mov    $0x3,%r8d
   267dc:	mov    %r14,%rdi
   267df:	sub    %r11,%r13
   267e2:	mov    %r10,0x30(%rax)
   267e6:	mov    -0x10(%r13),%rsi
   267ea:	mov    -0x8(%r13),%rdx
   267ee:	mov    %r11,-0x220(%rbp)
   267f5:	push   $0x0
   267f7:	push   %r13
   267f9:	push   $0x3
   267fb:	push   $0x0
   267fd:	mov    %r9d,-0x210(%rbp)
   26804:	call   263d0 <JS_CallInternal>
   26809:	add    $0x20,%rsp
   2680d:	mov    -0x1f0(%rbp),%r10
   26814:	cmp    $0x6,%edx
   26817:	mov    %rax,-0x130(%rbp)
   2681e:	mov    %rdx,-0x128(%rbp)
   26825:	mov    %rax,-0x198(%rbp)
   2682c:	mov    %rdx,-0x188(%rbp)
   26833:	je     27110 <JS_CallInternal+0xd40>
   26839:	cmp    $0x23,%r12d
   2683d:	je     26efc <JS_CallInternal+0xb2c>
   26843:	mov    -0x210(%rbp),%r9d
   2684a:	lea    -0x10(%r13),%r12
   2684e:	add    -0x220(%rbp),%r13
   26855:	test   %r9d,%r9d
   26858:	js     268d4 <JS_CallInternal+0x504>
   2685a:	mov    %rbx,-0x210(%rbp)
   26861:	mov    %r14,%rbx
   26864:	mov    %r9d,%r14d
   26867:	mov    %r10,-0x1f0(%rbp)
   2686e:	jmp    26889 <JS_CallInternal+0x4b9>
   26870:	nopl   0x0(%rax,%rax,1)
   26875:	data16 cs nopw 0x0(%rax,%rax,1)
   26880:	add    $0x10,%r12
   26884:	cmp    %r13,%r12
   26887:	je     268c0 <JS_CallInternal+0x4f0>
   26889:	mov    0x8(%r12),%rax
   2688e:	cmp    $0xfffffff6,%eax
   26891:	jbe    26880 <JS_CallInternal+0x4b0>
   26893:	mov    (%r12),%rsi
   26897:	mov    -0x4(%rsi),%ecx
   2689a:	lea    -0x1(%rcx),%edx
   2689d:	mov    %edx,-0x4(%rsi)
   268a0:	test   %edx,%edx
   268a2:	jg     26880 <JS_CallInternal+0x4b0>
   268a4:	mov    0x10(%rbx),%rdi
   268a8:	mov    %rax,%rdx
   268ab:	add    $0x10,%r12
   268af:	call   1f4a0 <__JS_FreeValueRT>
   268b4:	cmp    %r13,%r12
   268b7:	jne    26889 <JS_CallInternal+0x4b9>
   268b9:	nopl   0x0(%rax)
   268c0:	mov    %r14d,%r9d
   268c3:	mov    -0x1f0(%rbp),%r10
   268ca:	mov    %rbx,%r14
   268cd:	mov    -0x210(%rbp),%rbx
   268d4:	add    $0x1,%r9d
   268d8:	mov    -0x198(%rbp),%rcx
   268df:	mov    %rbx,%rax
   268e2:	lea    0x1(%r10),%r13
   268e6:	movslq %r9d,%r9
   268e9:	shl    $0x4,%r9
   268ed:	sub    %r9,%rax
   268f0:	mov    %rcx,(%rax)
   268f3:	mov    -0x188(%rbp),%rcx
   268fa:	lea    0x10(%rax),%rbx
   268fe:	mov    %rcx,0x8(%rax)
   26902:	movzbl (%r10),%eax
   26906:	mov    %rax,%r12
   26909:	jmp    *(%r15,%rax,8)
   2690d:	endbr64
   26911:	endbr64
   26915:	mov    0x0(%r13),%eax
   26919:	lea    0x10(%rbx),%rcx
   2691d:	lea    0x6(%r13),%r10
   26921:	xor    %esi,%esi
   26923:	mov    %rcx,-0x210(%rbp)
   2692a:	mov    $0x2,%edx
   2692f:	mov    %r14,%rdi
   26932:	mov    $0x1,%ecx
   26937:	mov    %eax,-0x1f0(%rbp)
   2693d:	movzwl 0x4(%r13),%eax
   26942:	mov    %r10,-0x220(%rbp)
   26949:	mov    %ax,-0x230(%rbp)
   26950:	call   4d130 <JS_NewObjectProtoClass>
   26955:	mov    -0x220(%rbp),%r10
   2695c:	mov    %rdx,0x8(%rbx)
   26960:	cmpl   $0x6,0x8(%rbx)
   26964:	mov    %rax,(%rbx)
   26967:	je     27107 <JS_CallInternal+0xd37>
   2696d:	cmp    $0x78,%r12d
   26971:	jne    270ce <JS_CallInternal+0xcfe>
   26977:	movzwl -0x230(%rbp),%eax
   2697e:	mov    -0x190(%rbp),%rcx
   26985:	mov    (%rcx,%rax,8),%r12
   26989:	addl   $0x1,-0x4(%r12)
   2698f:	mov    (%rbx),%rsi
   26992:	mov    -0x1f0(%rbp),%edx
   26998:	mov    $0x22,%ecx
   2699d:	mov    %r14,%rdi
   269a0:	mov    %r10,-0x220(%rbp)
   269a7:	call   4bba0 <add_property>
   269ac:	mov    -0x220(%rbp),%r10
   269b3:	test   %rax,%rax
   269b6:	je     306a8 <JS_CallInternal+0xa2d8>
   269bc:	mov    %r12,(%rax)
   269bf:	mov    -0x1f0(%rbp),%esi
   269c5:	xor    %edx,%edx
   269c7:	mov    %r14,%rdi
   269ca:	add    $0x20,%rbx
   269ce:	add    $0x7,%r13
   269d2:	call   3d440 <__JS_AtomToValue>
   269d7:	mov    -0x210(%rbp),%rcx
   269de:	mov    %rax,(%rcx)
   269e1:	mov    %rdx,0x8(%rcx)
   269e5:	movzbl -0x1(%r13),%eax
   269ea:	mov    %rax,%r12
   269ed:	mov    (%r15,%rax,8),%rax
   269f1:	jmp    *%rax
   269f3:	endbr64
   269f7:	endbr64
   269fb:	cmp    $0x52,%r12d
   269ff:	sete   -0x210(%rbp)
   26a06:	je     27439 <JS_CallInternal+0x1069>
   26a0c:	mov    0x0(%r13),%eax
   26a10:	lea    0x4(%r13),%r12
   26a14:	mov    %eax,-0x1f0(%rbp)
   26a1a:	mov    $0xfffffffe,%eax
   26a1f:	movzbl (%r12),%edx
   26a24:	mov    $0x3,%edi
   26a29:	movzbl -0x210(%rbp),%ecx
   26a30:	movq   $0x0,-0x240(%rbp)
   26a3b:	sub    %ecx,%eax
   26a3d:	mov    %ecx,-0x24c(%rbp)
   26a43:	cltq
   26a45:	mov    %rdi,-0x258(%rbp)
   26a4c:	shl    $0x4,%rax
   26a50:	mov    %rdi,-0x268(%rbp)
   26a57:	movq   $0x3,-0x248(%rbp)
   26a62:	add    %rbx,%rax
   26a65:	mov    (%rax),%rcx
   26a68:	mov    0x8(%rax),%rax
   26a6c:	mov    %rax,-0x230(%rbp)
   26a73:	mov    %edx,%eax
   26a75:	and    $0x4,%eax
   26a78:	mov    %rcx,-0x220(%rbp)
   26a7f:	cmp    $0x1,%al
   26a81:	sbb    %eax,%eax
   26a83:	xor    %esi,%esi
   26a85:	and    $0xfffffffc,%eax
   26a88:	mov    %rsi,-0x260(%rbp)
   26a8f:	mov    %rsi,-0x270(%rbp)
   26a96:	add    $0x4505,%eax
   26a9b:	and    $0x3,%edx
   26a9e:	jne    2d2f9 <JS_CallInternal+0x6f29>
   26aa4:	or     $0x2202,%eax
   26aa9:	mov    -0x10(%rbx),%rcx
   26aad:	lea    -0x10(%rbx),%r13
   26ab1:	mov    %r14,%rdi
   26ab4:	mov    %eax,-0x250(%rbp)
   26aba:	mov    -0x10(%rbx),%rax
   26abe:	mov    %rcx,-0x240(%rbp)
   26ac5:	mov    -0x1f0(%rbp),%esi
   26acb:	mov    %rax,-0x200(%rbp)
   26ad2:	mov    -0x8(%rbx),%rcx
   26ad6:	mov    0x8(%r13),%rax
   26ada:	mov    %rcx,-0x248(%rbp)
   26ae1:	mov    %rax,-0x238(%rbp)
   26ae8:	call   45b40 <js_get_function_name>
   26aed:	mov    %rax,%r8
   26af0:	mov    %rdx,%r9
   26af3:	cmp    $0x6,%r9d
   26af7:	je     2e711 <JS_CallInternal+0x8341>
   26afd:	sub    $0x8,%rsp
   26b01:	mov    -0x200(%rbp),%rsi
   26b08:	mov    %r14,%rdi
   26b0b:	mov    $0x3a,%ecx
   26b10:	push   $0x1
   26b12:	mov    -0x238(%rbp),%rdx
   26b19:	call   34980 <JS_DefinePropertyValue>
   26b1e:	pop    %rsi
   26b1f:	pop    %rdi
   26b20:	test   %eax,%eax
   26b22:	js     2e711 <JS_CallInternal+0x8341>
   26b28:	mov    -0x220(%rbp),%rcx
   26b2f:	mov    -0x230(%rbp),%r8
   26b36:	mov    %r14,%rdi
   26b39:	mov    -0x200(%rbp),%rsi
   26b40:	mov    -0x238(%rbp),%rdx
   26b47:	call   20f50 <js_method_set_home_object>
   26b4c:	mov    -0x250(%rbp),%eax
   26b52:	sub    $0x8,%rsp
   26b56:	mov    -0x1f0(%rbp),%ecx
   26b5c:	mov    -0x240(%rbp),%r8
   26b63:	mov    -0x248(%rbp),%r9
   26b6a:	mov    %r14,%rdi
   26b6d:	mov    -0x220(%rbp),%rsi
   26b74:	mov    -0x230(%rbp),%rdx
   26b7b:	push   %rax
   26b7c:	push   -0x268(%rbp)
   26b82:	push   -0x270(%rbp)
   26b88:	push   -0x258(%rbp)
   26b8e:	push   -0x260(%rbp)
   26b94:	call   33a30 <JS_DefineProperty>
   26b99:	add    $0x30,%rsp
   26b9d:	mov    %eax,%ecx
   26b9f:	mov    0x8(%r13),%rax
   26ba3:	cmp    $0xfffffff6,%eax
   26ba6:	jbe    26bbd <JS_CallInternal+0x7ed>
   26ba8:	mov    0x0(%r13),%rsi
   26bac:	mov    -0x4(%rsi),%edx
   26baf:	sub    $0x1,%edx
   26bb2:	mov    %edx,-0x4(%rsi)
   26bb5:	test   %edx,%edx
   26bb7:	jle    2e63d <JS_CallInternal+0x826d>
   26bbd:	cmpb   $0x0,-0x210(%rbp)
   26bc4:	jne    2d54b <JS_CallInternal+0x717b>
   26bca:	mov    -0x24c(%rbp),%eax
   26bd0:	lea    0x1(%r12),%r10
   26bd5:	add    $0x1,%eax
   26bd8:	cltq
   26bda:	shl    $0x4,%rax
   26bde:	sub    %rax,%rbx
   26be1:	test   %ecx,%ecx
   26be3:	js     27110 <JS_CallInternal+0xd40>
   26be9:	movzbl 0x1(%r12),%eax
   26bef:	lea    0x2(%r12),%r13
   26bf4:	mov    %rax,%r12
   26bf7:	jmp    *(%r15,%rax,8)
   26bfb:	endbr64
   26bff:	endbr64
   26c03:	movzwl 0x0(%r13),%eax
   26c08:	mov    -0x190(%rbp),%rcx
   26c0f:	lea    0x2(%r13),%r10
   26c13:	mov    (%rcx,%rax,8),%rcx
   26c17:	lea    0x0(,%rax,8),%r9
   26c1f:	mov    0x18(%rcx),%rax
   26c23:	mov    0x8(%rax),%rdx
   26c27:	cmp    $0x4,%edx
   26c2a:	je     2745f <JS_CallInternal+0x108f>
   26c30:	cmpb   $0x0,0x12(%rcx)
   26c34:	jne    2745f <JS_CallInternal+0x108f>
   26c3a:	movdqu -0x10(%rbx),%xmm0
   26c3f:	mov    (%rax),%rcx
   26c42:	movups %xmm0,(%rax)
   26c45:	cmp    $0xfffffff6,%edx
   26c48:	jbe    26c5b <JS_CallInternal+0x88b>
   26c4a:	mov    -0x4(%rcx),%eax
   26c4d:	sub    $0x1,%eax
   26c50:	mov    %eax,-0x4(%rcx)
   26c53:	test   %eax,%eax
   26c55:	jle    2e700 <JS_CallInternal+0x8330>
   26c5b:	sub    $0x10,%rbx
   26c5f:	movzbl 0x2(%r13),%eax
   26c64:	add    $0x3,%r13
   26c68:	mov    %rax,%r12
   26c6b:	mov    (%r15,%rax,8),%rax
   26c6f:	jmp    *%rax
   26c71:	endbr64
   26c75:	endbr64
   26c79:	movzwl 0x0(%r13),%eax
   26c7e:	mov    -0x190(%rbp),%rdx
   26c85:	lea    0x2(%r13),%r10
   26c89:	lea    0x0(,%rax,8),%rcx
   26c91:	mov    (%rdx,%rax,8),%rax
   26c95:	mov    0x18(%rax),%rax
   26c99:	mov    (%rax),%rdx
   26c9c:	mov    0x8(%rax),%rax
   26ca0:	cmp    $0x4,%eax
   26ca3:	je     274b0 <JS_CallInternal+0x10e0>
   26ca9:	cmp    $0xfffffff6,%eax
   26cac:	jbe    26cb2 <JS_CallInternal+0x8e2>
   26cae:	addl   $0x1,-0x4(%rdx)
   26cb2:	mov    %rdx,(%rbx)
   26cb5:	mov    %rax,0x8(%rbx)
   26cb9:	movzbl 0x2(%r13),%eax
   26cbe:	add    $0x10,%rbx
   26cc2:	add    $0x3,%r13
   26cc6:	mov    %rax,%r12
   26cc9:	mov    (%r15,%rax,8),%rax
   26ccd:	jmp    *%rax
   26ccf:	endbr64
   26cd3:	endbr64
   26cd7:	sub    $0x8,%rsp
   26cdb:	xor    %eax,%eax
   26cdd:	cmp    $0x54,%r12d
   26ce1:	movzbl 0x4(%r13),%ecx
   26ce6:	lea    0x5(%r13),%r10
   26cea:	sete   %al
   26ced:	mov    0x0(%r13),%edx
   26cf1:	mov    %rbx,%rsi
   26cf4:	mov    %r10,-0x1f0(%rbp)
   26cfb:	mov    -0x160(%rbp),%r9
   26d02:	mov    %r14,%rdi
   26d05:	push   %rax
   26d06:	mov    -0x190(%rbp),%r8
   26d0d:	call   94c00 <js_op_define_class>
   26d12:	pop    %rdx
   26d13:	mov    -0x1f0(%rbp),%r10
   26d1a:	cmp    $0xffffffff,%eax
   26d1d:	pop    %rcx
   26d1e:	je     27110 <JS_CallInternal+0xd40>
   26d24:	movzbl 0x5(%r13),%eax
   26d29:	add    $0x6,%r13
   26d2d:	mov    %rax,%r12
   26d30:	mov    (%r15,%rax,8),%rax
   26d34:	jmp    *%rax
   26d36:	endbr64
   26d3a:	endbr64
   26d3e:	movzwl 0x0(%r13),%r9d
   26d43:	mov    %rbx,%r11
   26d46:	lea    0x2(%r13),%r10
   26d4a:	mov    %r14,%rdi
   26d4d:	mov    -0x160(%rbp),%rcx
   26d54:	mov    %r10,-0x210(%rbp)
   26d5b:	mov    %r9,%rax
   26d5e:	mov    %r9d,-0x220(%rbp)
   26d65:	shl    $0x4,%rax
   26d69:	mov    %r10,0x30(%rcx)
   26d6d:	sub    %rax,%r11
   26d70:	mov    %rax,-0x1f0(%rbp)
   26d77:	mov    -0x20(%r11),%rcx
   26d7b:	mov    -0x18(%r11),%r8
   26d7f:	mov    -0x10(%r11),%rsi
   26d83:	mov    -0x8(%r11),%rdx
   26d87:	push   $0x0
   26d89:	push   %r11
   26d8b:	mov    %r11,-0x230(%rbp)
   26d92:	push   $0x3
   26d94:	push   $0x0
   26d96:	call   263d0 <JS_CallInternal>
   26d9b:	add    $0x20,%rsp
   26d9f:	mov    -0x210(%rbp),%r10
   26da6:	cmp    $0x6,%edx
   26da9:	mov    %rax,-0x130(%rbp)
   26db0:	mov    %rdx,-0x128(%rbp)
   26db7:	mov    %rax,-0x198(%rbp)
   26dbe:	mov    %rdx,-0x188(%rbp)
   26dc5:	je     27110 <JS_CallInternal+0xd40>
   26dcb:	cmp    $0x25,%r12d
   26dcf:	je     26efc <JS_CallInternal+0xb2c>
   26dd5:	mov    -0x230(%rbp),%r11
   26ddc:	mov    -0x1f0(%rbp),%rax
   26de3:	mov    %rbx,-0x1f0(%rbp)
   26dea:	mov    %r14,%rbx
   26ded:	lea    -0x20(%r11),%r12
   26df1:	lea    (%rax,%r11,1),%r14
   26df5:	jmp    26e0d <JS_CallInternal+0xa3d>
   26df7:	nopw   0x0(%rax,%rax,1)
   26e00:	add    $0x10,%r12
   26e04:	cmp    %r14,%r12
   26e07:	je     2d137 <JS_CallInternal+0x6d67>
   26e0d:	mov    0x8(%r12),%rax
   26e12:	cmp    $0xfffffff6,%eax
   26e15:	jbe    26e00 <JS_CallInternal+0xa30>
   26e17:	mov    (%r12),%rcx
   26e1b:	mov    -0x4(%rcx),%esi
   26e1e:	lea    -0x1(%rsi),%edx
   26e21:	mov    %edx,-0x4(%rcx)
   26e24:	test   %edx,%edx
   26e26:	jg     26e00 <JS_CallInternal+0xa30>
   26e28:	mov    0x10(%rbx),%rdi
   26e2c:	mov    %rax,%rdx
   26e2f:	mov    %rcx,%rsi
   26e32:	call   1f4a0 <__JS_FreeValueRT>
   26e37:	jmp    26e00 <JS_CallInternal+0xa30>
   26e39:	endbr64
   26e3d:	endbr64
   26e41:	movzwl 0x0(%r13),%r9d
   26e46:	lea    0x2(%r13),%r10
   26e4a:	jmp    267bc <JS_CallInternal+0x3ec>
   26e4f:	endbr64
   26e53:	endbr64
   26e57:	movq   $0x0,-0x188(%rbp)
   26e62:	movq   $0x2,-0x198(%rbp)
   26e6d:	mov    -0x160(%rbp),%rax
   26e74:	mov    %r13,0x30(%rax)
   26e78:	mov    %rbx,0x40(%rax)
   26e7c:	mov    -0x160(%rbp),%rax
   26e83:	mov    -0x158(%rbp),%rbx
   26e8a:	mov    -0x188(%rbp),%rdx
   26e91:	mov    (%rax),%rax
   26e94:	mov    %rax,0x4f0(%rbx)
   26e9b:	mov    -0x198(%rbp),%rax
   26ea2:	mov    -0x38(%rbp),%rcx
   26ea6:	sub    %fs:0x28,%rcx
   26eaf:	jne    316ab <JS_CallInternal+0xb2db>
   26eb5:	lea    -0x28(%rbp),%rsp
   26eb9:	pop    %rbx
   26eba:	pop    %r12
   26ebc:	pop    %r13
   26ebe:	pop    %r14
   26ec0:	pop    %r15
   26ec2:	pop    %rbp
   26ec3:	ret
   26ec4:	nopl   0x0(%rax)
   26ec8:	call   37b60 <__js_poll_interrupts>
   26ecd:	test   %eax,%eax
   26ecf:	je     26477 <JS_CallInternal+0xa7>
   26ed5:	xor    %eax,%eax
   26ed7:	mov    $0x6,%edx
   26edc:	jmp    26ea2 <JS_CallInternal+0xad2>
   26ede:	endbr64
   26ee2:	mov    -0x10(%rbx),%rax
   26ee6:	sub    $0x10,%rbx
   26eea:	mov    %rax,-0x198(%rbp)
   26ef1:	mov    0x8(%rbx),%rax
   26ef5:	mov    %rax,-0x188(%rbp)
   26efc:	mov    -0x150(%rbp),%rax
   26f03:	cmpw   $0x0,0x40(%rax)
   26f08:	jne    2e6b3 <JS_CallInternal+0x82e3>
   26f0e:	mov    -0x1f8(%rbp),%r12
   26f15:	cmp    %rbx,%r12
   26f18:	jb     26f2d <JS_CallInternal+0xb5d>
   26f1a:	jmp    26e7c <JS_CallInternal+0xaac>
   26f1f:	nop
   26f20:	add    $0x10,%r12
   26f24:	cmp    %rbx,%r12
   26f27:	jae    26e7c <JS_CallInternal+0xaac>
   26f2d:	mov    0x8(%r12),%rax
   26f32:	cmp    $0xfffffff6,%eax
   26f35:	jbe    26f20 <JS_CallInternal+0xb50>
   26f37:	mov    (%r12),%rcx
   26f3b:	mov    -0x4(%rcx),%esi
   26f3e:	lea    -0x1(%rsi),%edx
   26f41:	mov    %edx,-0x4(%rcx)
   26f44:	test   %edx,%edx
   26f46:	jg     26f20 <JS_CallInternal+0xb50>
   26f48:	mov    0x10(%r14),%rdi
   26f4c:	mov    %rax,%rdx
   26f4f:	mov    %rcx,%rsi
   26f52:	call   1f4a0 <__JS_FreeValueRT>
   26f57:	jmp    26f20 <JS_CallInternal+0xb50>
   26f59:	nopl   0x0(%rax)
   26f60:	testb  $0x4,0x28(%rbp)
   26f64:	je     271d3 <JS_CallInternal+0xe03>
   26f6a:	mov    -0x148(%rbp),%rcx
   26f71:	mov    0x58(%rcx),%rbx
   26f75:	mov    0x68(%rcx),%rdi
   26f79:	lea    0x50(%rcx),%rdx
   26f7d:	mov    0x24(%rcx),%r11d
   26f81:	mov    0x80(%rcx),%r10
   26f88:	mov    %rdx,-0x160(%rbp)
   26f8f:	mov    0x28(%rbx),%rsi
   26f93:	mov    %rbx,-0x1e0(%rbp)
   26f9a:	mov    0x30(%rbx),%rbx
   26f9e:	mov    %rdi,-0x1f8(%rbp)
   26fa5:	movzwl 0x3a(%rsi),%eax
   26fa9:	mov    0x48(%rsi),%r14
   26fad:	mov    %rsi,-0x150(%rbp)
   26fb4:	mov    %rbx,-0x190(%rbp)
   26fbb:	mov    0x70(%rcx),%rbx
   26fbf:	mov    -0x158(%rbp),%rsi
   26fc6:	shl    $0x4,%rax
   26fca:	add    %rbx,%rax
   26fcd:	mov    %rbx,-0x170(%rbp)
   26fd4:	mov    0x90(%rcx),%rbx
   26fdb:	mov    %rax,-0x1d8(%rbp)
   26fe2:	mov    0x4f0(%rsi),%rax
   26fe9:	movq   $0x0,0x90(%rcx)
   26ff4:	mov    %rax,0x50(%rcx)
   26ff8:	mov    %rdx,0x4f0(%rsi)
   26fff:	test   %r11d,%r11d
   27002:	je     271c7 <JS_CallInternal+0xdf7>
   27008:	mov    -0x1f8(%rbp),%rax
   2700f:	mov    %rax,-0x1c8(%rbp)
   27016:	jmp    27110 <JS_CallInternal+0xd40>
   2701b:	mov    -0x230(%rbp),%esi
   27021:	xor    %edx,%edx
   27023:	mov    %r14,%rdi
   27026:	add    $0x10,%rbx
   2702a:	mov    %r10,-0x1f0(%rbp)
   27031:	call   3d440 <__JS_AtomToValue>
   27036:	mov    -0x1f0(%rbp),%r10
   2703d:	mov    %rax,-0x10(%rbx)
   27041:	mov    %rdx,-0x8(%rbx)
   27045:	mov    -0x200(%rbp),%eax
   2704b:	sub    $0x5,%eax
   2704e:	cltq
   27050:	add    %rax,%r10
   27053:	movzbl (%r10),%eax
   27057:	lea    0x1(%r10),%r13
   2705b:	mov    %rax,%r12
   2705e:	jmp    *(%r15,%rax,8)
   27062:	mov    -0x158(%rbp),%rbx
   27069:	lea    (%rax,%rax,4),%rax
   2706d:	shl    $0x3,%rax
   27071:	add    0x458(%rbx),%rax
   27078:	mov    0x18(%rax),%rax
   2707c:	test   %rax,%rax
   2707f:	je     271d3 <JS_CallInternal+0xe03>
   27085:	mov    0x28(%rbp),%ebx
   27088:	mov    -0x164(%rbp),%r9d
   2708f:	mov    %r14,%rcx
   27092:	mov    %r15,%r8
   27095:	mov    -0x180(%rbp),%rdi
   2709c:	mov    %r12,%rsi
   2709f:	mov    %r13,%rdx
   270a2:	push   %rbx
   270a3:	push   -0x178(%rbp)
   270a9:	call   *%rax
   270ab:	pop    %r9
   270ad:	pop    %r10
   270af:	jmp    26ea2 <JS_CallInternal+0xad2>
   270b4:	mov    -0x180(%rbp),%rdi
   270bb:	lea    0xb5416(%rip),%rsi        # dc4d8 <_IO_stdin_used+0x4d8>
   270c2:	xor    %eax,%eax
   270c4:	call   37aa0 <JS_ThrowInternalError>
   270c9:	jmp    26ea2 <JS_CallInternal+0xad2>
   270ce:	xor    %ecx,%ecx
   270d0:	movzwl -0x230(%rbp),%edx
   270d7:	cmp    $0x77,%r12d
   270db:	mov    %r14,%rdi
   270de:	mov    -0x160(%rbp),%rsi
   270e5:	sete   %cl
   270e8:	mov    %r10,-0x220(%rbp)
   270ef:	call   4b530 <get_var_ref>
   270f4:	mov    -0x220(%rbp),%r10
   270fb:	test   %rax,%rax
   270fe:	mov    %rax,%r12
   27101:	jne    2698f <JS_CallInternal+0x5bf>
   27107:	mov    -0x210(%rbp),%rbx
   2710e:	xchg   %ax,%ax
   27110:	mov    -0x158(%rbp),%rax
   27117:	mov    0x4d8(%rax),%rdi
   2711e:	mov    0x4e0(%rax),%rsi
   27125:	call   19c70 <is_backtrace_needed.isra.0>
   2712a:	test   %eax,%eax
   2712c:	jne    2de15 <JS_CallInternal+0x7a45>
   27132:	mov    %r10,%r13
   27135:	mov    -0x158(%rbp),%rax
   2713c:	cmpb   $0x0,0x4e8(%rax)
   27143:	je     2719d <JS_CallInternal+0xdcd>
   27145:	mov    -0x150(%rbp),%rax
   2714c:	movq   $0x6,-0x188(%rbp)
   27157:	movq   $0x0,-0x198(%rbp)
   27162:	testb  $0x30,0x11(%rax)
   27166:	je     26efc <JS_CallInternal+0xb2c>
   2716c:	jmp    26e6d <JS_CallInternal+0xa9d>
   27171:	mov    0x10(%r14),%rdi
   27175:	mov    %rcx,%rsi
   27178:	mov    %r12,%rdx
   2717b:	mov    %rcx,-0x1f0(%rbp)
   27182:	call   1f4a0 <__JS_FreeValueRT>
   27187:	mov    -0x1f0(%rbp),%rcx
   2718e:	xchg   %ax,%ax
   27190:	cmp    $0x5,%r12d
   27194:	je     2d979 <JS_CallInternal+0x75a9>
   2719a:	mov    %r15,%rbx
   2719d:	cmp    %rbx,-0x1d8(%rbp)
   271a4:	jae    27145 <JS_CallInternal+0xd75>
   271a6:	mov    -0x8(%rbx),%r12
   271aa:	lea    -0x10(%rbx),%r15
   271ae:	mov    -0x10(%rbx),%rcx
   271b2:	cmp    $0xfffffff6,%r12d
   271b6:	jbe    27190 <JS_CallInternal+0xdc0>
   271b8:	mov    -0x4(%rcx),%eax
   271bb:	sub    $0x1,%eax
   271be:	mov    %eax,-0x4(%rcx)
   271c1:	test   %eax,%eax
   271c3:	jg     27190 <JS_CallInternal+0xdc0>
   271c5:	jmp    27171 <JS_CallInternal+0xda1>
   271c7:	mov    %rdi,-0x1c8(%rbp)
   271ce:	jmp    26691 <JS_CallInternal+0x2c1>
   271d3:	mov    -0x180(%rbp),%rdi
   271da:	lea    0xb69e3(%rip),%rsi        # ddbc4 <_IO_stdin_used+0x1bc4>
   271e1:	xor    %eax,%eax
   271e3:	call   358b0 <JS_ThrowTypeError>
   271e8:	jmp    26ea2 <JS_CallInternal+0xad2>
   271ed:	mov    -0x1f0(%rbp),%rax
   271f4:	mov    -0x1e8(%rbp),%rdx
   271fb:	xor    %r8d,%r8d
   271fe:	mov    %r14,%rdi
   27201:	mov    -0x230(%rbp),%ecx
   27207:	mov    %r10,-0x210(%rbp)
   2720e:	mov    %rax,%rsi
   27211:	call   502e0 <JS_DeleteProperty>
   27216:	mov    -0x210(%rbp),%r10
   2721d:	test   %eax,%eax
   2721f:	mov    %eax,%r12d
   27222:	js     27110 <JS_CallInternal+0xd40>
   27228:	mov    -0x8(%rbx),%rax
   2722c:	cmp    $0xfffffff6,%eax
   2722f:	jbe    27246 <JS_CallInternal+0xe76>
   27231:	mov    -0x10(%rbx),%rcx
   27235:	mov    -0x4(%rcx),%edx
   27238:	sub    $0x1,%edx
   2723b:	mov    %edx,-0x4(%rcx)
   2723e:	test   %edx,%edx
   27240:	jle    3093e <JS_CallInternal+0xa56e>
   27246:	xor    %eax,%eax
   27248:	test   %r12d,%r12d
   2724b:	movq   $0x1,-0x8(%rbx)
   27253:	setne  %al
   27256:	mov    %rax,-0x10(%rbx)
   2725a:	jmp    27045 <JS_CallInternal+0xc75>
   2725f:	mov    -0x1f0(%rbp),%rax
   27266:	mov    -0x1e8(%rbp),%rdx
   2726d:	mov    %r14,%rdi
   27270:	mov    %r10,-0x210(%rbp)
   27277:	mov    -0x230(%rbp),%ecx
   2727d:	mov    %rax,%rsi
   27280:	call   72680 <JS_HasProperty>
   27285:	mov    -0x210(%rbp),%r10
   2728c:	test   %eax,%eax
   2728e:	jle    30729 <JS_CallInternal+0xa359>
   27294:	sub    $0x8,%rsp
   27298:	mov    -0x20(%rbx),%r8
   2729c:	mov    -0x18(%rbx),%r9
   272a0:	mov    %r14,%rdi
   272a3:	mov    %r10,-0x210(%rbp)
   272aa:	mov    -0x1e8(%rbp),%r11
   272b1:	lea    -0x20(%rbx),%r12
   272b5:	mov    -0x1f0(%rbp),%r10
   272bc:	push   $0x8000
   272c1:	push   %r11
   272c3:	mov    -0x230(%rbp),%ecx
   272c9:	mov    %r11,%rdx
   272cc:	push   %r10
   272ce:	mov    %r10,%rsi
   272d1:	call   325a0 <JS_SetPropertyInternal>
   272d6:	add    $0x20,%rsp
   272da:	mov    -0x210(%rbp),%r10
   272e1:	mov    %eax,%r13d
   272e4:	mov    -0x8(%rbx),%rax
   272e8:	cmp    $0xfffffff6,%eax
   272eb:	jbe    27302 <JS_CallInternal+0xf32>
   272ed:	mov    -0x10(%rbx),%rcx
   272f1:	mov    -0x4(%rcx),%ebx
   272f4:	lea    -0x1(%rbx),%edx
   272f7:	mov    %edx,-0x4(%rcx)
   272fa:	test   %edx,%edx
   272fc:	jle    30960 <JS_CallInternal+0xa590>
   27302:	mov    %r12,%rbx
   27305:	test   %r13d,%r13d
   27308:	jns    27045 <JS_CallInternal+0xc75>
   2730e:	jmp    27110 <JS_CallInternal+0xd40>
   27313:	nopl   0x0(%rax,%rax,1)
   27318:	mov    -0x1f0(%rbp),%rax
   2731f:	mov    -0x1e8(%rbp),%rdx
   27326:	mov    %r14,%rdi
   27329:	mov    %r10,-0x210(%rbp)
   27330:	mov    -0x230(%rbp),%ecx
   27336:	mov    %rax,%rsi
   27339:	mov    %rax,%r12
   2733c:	mov    %rdx,%r13
   2733f:	call   72680 <JS_HasProperty>
   27344:	mov    -0x210(%rbp),%r10
   2734b:	test   %eax,%eax
   2734d:	jle    3076e <JS_CallInternal+0xa39e>
   27353:	sub    $0x8,%rsp
   27357:	mov    -0x230(%rbp),%ecx
   2735d:	mov    %r13,%r9
   27360:	mov    %r12,%rsi
   27363:	mov    %r10,-0x210(%rbp)
   2736a:	mov    -0x1f0(%rbp),%r8
   27371:	mov    %r13,%rdx
   27374:	mov    %r14,%rdi
   27377:	push   $0x0
   27379:	call   31850 <JS_GetPropertyInternal>
   2737e:	pop    %r9
   27380:	pop    %r10
   27382:	cmp    $0x6,%edx
   27385:	mov    %rax,%rcx
   27388:	mov    -0x210(%rbp),%r10
   2738f:	mov    %rdx,%rax
   27392:	je     27110 <JS_CallInternal+0xd40>
   27398:	mov    -0x8(%rbx),%rdx
   2739c:	mov    -0x10(%rbx),%rsi
   273a0:	mov    %rax,-0x8(%rbx)
   273a4:	mov    %rcx,-0x10(%rbx)
   273a8:	cmp    $0xfffffff6,%edx
   273ab:	jbe    27045 <JS_CallInternal+0xc75>
   273b1:	mov    -0x4(%rsi),%eax
   273b4:	sub    $0x1,%eax
   273b7:	mov    %eax,-0x4(%rsi)
   273ba:	test   %eax,%eax
   273bc:	jg     27045 <JS_CallInternal+0xc75>
   273c2:	mov    0x10(%r14),%rdi
   273c6:	mov    %r10,-0x1f0(%rbp)
   273cd:	call   1f4a0 <__JS_FreeValueRT>
   273d2:	mov    -0x1f0(%rbp),%r10
   273d9:	jmp    27045 <JS_CallInternal+0xc75>
   273de:	mov    -0x1f0(%rbp),%rax
   273e5:	mov    -0x1e8(%rbp),%rdx
   273ec:	mov    %r14,%rdi
   273ef:	mov    %r10,-0x210(%rbp)
   273f6:	mov    -0x230(%rbp),%ecx
   273fc:	mov    %rax,%rsi
   273ff:	mov    %rax,%r12
   27402:	mov    %rdx,%r13
   27405:	call   72680 <JS_HasProperty>
   2740a:	mov    -0x210(%rbp),%r10
   27411:	test   %eax,%eax
   27413:	js     27110 <JS_CallInternal+0xd40>
   27419:	mov    $0x3,%eax
   2741e:	mov    $0x0,%ecx
   27423:	jne    2eb77 <JS_CallInternal+0x87a7>
   27429:	mov    %rcx,(%rbx)
   2742c:	add    $0x10,%rbx
   27430:	mov    %rax,-0x8(%rbx)
   27434:	jmp    27045 <JS_CallInternal+0xc75>
   27439:	mov    -0x20(%rbx),%rsi
   2743d:	mov    -0x18(%rbx),%rdx
   27441:	mov    %r14,%rdi
   27444:	call   48870 <JS_ValueToAtom>
   27449:	mov    %eax,-0x1f0(%rbp)
   2744f:	test   %eax,%eax
   27451:	je     30982 <JS_CallInternal+0xa5b2>
   27457:	mov    %r13,%r12
   2745a:	jmp    26a1a <JS_CallInternal+0x64a>
   2745f:	mov    -0x150(%rbp),%rsi
   27466:	add    0x30(%rsi),%r9
   2746a:	cmpb   $0x0,0x11(%rcx)
   2746e:	je     2ebb9 <JS_CallInternal+0x87e9>
   27474:	cmp    $0x3a,%r12d
   27478:	je     26c3a <JS_CallInternal+0x86a>
   2747e:	mov    %r10,-0x1f0(%rbp)
   27485:	mov    0x4(%r9),%esi
   27489:	mov    %r14,%rdi
   2748c:	cmp    $0x4,%edx
   2748f:	je     3155d <JS_CallInternal+0xb18d>
   27495:	call   36c10 <JS_ThrowTypeErrorReadOnly.part.0>
   2749a:	mov    -0x1f0(%rbp),%r10
   274a1:	jmp    27110 <JS_CallInternal+0xd40>
   274a6:	cs nopw 0x0(%rax,%rax,1)
   274b0:	mov    -0x150(%rbp),%rsi
   274b7:	mov    0x30(%rsi),%rax
   274bb:	add    %rcx,%rax
   274be:	mov    0x4(%rax),%ecx
   274c1:	testb  $0x8,(%rax)
   274c4:	jne    3174c <JS_CallInternal+0xb37c>
   274ca:	mov    -0x160(%rbp),%rax
   274d1:	sub    $0x8,%rsp
   274d5:	sub    $0x37,%r12d
   274d9:	mov    %r10,-0x1f0(%rbp)
   274e0:	mov    0x180(%r14),%r8
   274e7:	mov    0x188(%r14),%r9
   274ee:	mov    %r14,%rdi
   274f1:	mov    %r10,0x30(%rax)
   274f5:	mov    0x180(%r14),%rsi
   274fc:	mov    0x188(%r14),%rdx
   27503:	push   %r12
   27505:	call   31850 <JS_GetPropertyInternal>
   2750a:	mov    -0x1f0(%rbp),%r10
   27511:	mov    %rdx,0x8(%rbx)
   27515:	cmpl   $0x6,0x8(%rbx)
   27519:	mov    %rax,(%rbx)
   2751c:	pop    %rax
   2751d:	pop    %rdx
   2751e:	jne    26cb9 <JS_CallInternal+0x8e9>
   27524:	jmp    27110 <JS_CallInternal+0xd40>
   27529:	nopl   0x0(%rax)
   27530:	endbr64
   27534:	mov    -0x150(%rbp),%rax
   2753b:	mov    %r13,%rdx
   2753e:	mov    %r12d,%ecx
   27541:	mov    %r14,%rdi
   27544:	lea    0xb897d(%rip),%rsi        # dfec8 <_IO_stdin_used+0x3ec8>
   2754b:	sub    0x18(%rax),%rdx
   2754f:	xor    %eax,%eax
   27551:	sub    $0x1,%edx
   27554:	call   37aa0 <JS_ThrowInternalError>
   27559:	mov    %r13,%r10
   2755c:	jmp    27110 <JS_CallInternal+0xd40>
   27561:	endbr64
   27565:	mov    -0x10(%rbx),%rsi
   27569:	mov    -0x8(%rbx),%rdx
   2756d:	mov    %r14,%rdi
   27570:	lea    -0x10(%rbx),%r12
   27574:	call   25e60 <js_operator_typeof>
   27579:	cmp    $0x1b,%eax
   2757c:	je     275dc <JS_CallInternal+0x120c>
   2757e:	mov    0x8(%r12),%rdx
   27583:	mov    (%r12),%rcx
   27587:	cmp    $0xfffffff6,%edx
   2758a:	jbe    2759d <JS_CallInternal+0x11cd>
   2758c:	mov    -0x4(%rcx),%eax
   2758f:	sub    $0x1,%eax
   27592:	mov    %eax,-0x4(%rcx)
   27595:	test   %eax,%eax
   27597:	jle    2db50 <JS_CallInternal+0x7780>
   2759d:	movq   $0x0,-0x10(%rbx)
   275a5:	add    $0x1,%r13
   275a9:	movq   $0x1,-0x8(%rbx)
   275b1:	movzbl -0x1(%r13),%eax
   275b6:	mov    %rax,%r12
   275b9:	mov    (%r15,%rax,8),%rax
   275bd:	jmp    *%rax
   275bf:	endbr64
   275c3:	mov    -0x10(%rbx),%rsi
   275c7:	mov    -0x8(%rbx),%rdx
   275cb:	mov    %r14,%rdi
   275ce:	lea    -0x10(%rbx),%r12
   275d2:	call   25e60 <js_operator_typeof>
   275d7:	cmp    $0x49,%eax
   275da:	jne    2757e <JS_CallInternal+0x11ae>
   275dc:	mov    0x8(%r12),%rax
   275e1:	mov    (%r12),%rdx
   275e5:	cmp    $0xfffffff6,%eax
   275e8:	jbe    275fb <JS_CallInternal+0x122b>
   275ea:	mov    -0x4(%rdx),%ecx
   275ed:	sub    $0x1,%ecx
   275f0:	mov    %ecx,-0x4(%rdx)
   275f3:	test   %ecx,%ecx
   275f5:	jle    302e0 <JS_CallInternal+0x9f10>
   275fb:	movq   $0x1,-0x10(%rbx)
   27603:	add    $0x1,%r13
   27607:	movq   $0x1,-0x8(%rbx)
   2760f:	movzbl -0x1(%r13),%eax
   27614:	mov    %rax,%r12
   27617:	mov    (%r15,%rax,8),%rax
   2761b:	jmp    *%rax
   2761d:	endbr64
   27621:	cmpl   $0x2,-0x8(%rbx)
   27625:	je     275fb <JS_CallInternal+0x122b>
   27627:	lea    -0x10(%rbx),%r12
   2762b:	jmp    2757e <JS_CallInternal+0x11ae>
   27630:	endbr64
   27634:	cmpl   $0x3,-0x8(%rbx)
   27638:	jne    27627 <JS_CallInternal+0x1257>
   2763a:	jmp    275fb <JS_CallInternal+0x122b>
   2763c:	endbr64
   27640:	mov    -0x8(%rbx),%eax
   27643:	sub    $0x2,%eax
   27646:	cmp    $0x1,%eax
   27649:	ja     27627 <JS_CallInternal+0x1257>
   2764b:	jmp    275fb <JS_CallInternal+0x122b>
   2764d:	endbr64
   27651:	movzbl 0x0(%r13),%eax
   27656:	add    $0x1,%r13
   2765a:	mov    %rax,%r12
   2765d:	mov    (%r15,%rax,8),%rax
   27661:	jmp    *%rax
   27663:	endbr64
   27667:	movq   $0x0,-0x188(%rbp)
   27672:	movq   $0x3,-0x198(%rbp)
   2767d:	jmp    26e6d <JS_CallInternal+0xa9d>
   27682:	endbr64
   27686:	movq   $0x3,-0x188(%rbp)
   27691:	movq   $0x0,-0x198(%rbp)
   2769c:	jmp    26e6d <JS_CallInternal+0xa9d>
   276a1:	endbr64
   276a5:	movq   $0x0,-0x188(%rbp)
   276b0:	movq   $0x1,-0x198(%rbp)
   276bb:	jmp    26e6d <JS_CallInternal+0xa9d>
   276c0:	endbr64
   276c4:	movq   $0x0,-0x188(%rbp)
   276cf:	movq   $0x0,-0x198(%rbp)
   276da:	jmp    26e6d <JS_CallInternal+0xa9d>
   276df:	endbr64
   276e3:	jmp    26700 <JS_CallInternal+0x330>
   276e8:	endbr64
   276ec:	jmp    26700 <JS_CallInternal+0x330>
   276f1:	endbr64
   276f5:	jmp    26700 <JS_CallInternal+0x330>
   276fa:	endbr64
   276fe:	mov    -0x8(%rbx),%rax
   27702:	cmp    $0xfffffffa,%eax
   27705:	jge    2d8da <JS_CallInternal+0x750a>
   2770b:	cmp    $0xfffffff8,%eax
   2770e:	jl     2d8e2 <JS_CallInternal+0x7512>
   27714:	movzbl 0x0(%r13),%eax
   27719:	add    $0x1,%r13
   2771d:	mov    %rax,%r12
   27720:	mov    (%r15,%rax,8),%rax
   27724:	jmp    *%rax
   27726:	endbr64
   2772a:	cmpl   $0xffffffff,-0x8(%rbx)
   2772e:	je     277a7 <JS_CallInternal+0x13d7>
   27730:	mov    -0x160(%rbp),%rax
   27737:	mov    -0x10(%rbx),%rsi
   2773b:	mov    %r14,%rdi
   2773e:	mov    -0x8(%rbx),%rdx
   27742:	mov    %r13,0x30(%rax)
   27746:	call   4d890 <JS_ToObject>
   2774b:	mov    %r13,%r10
   2774e:	mov    %rax,-0x130(%rbp)
   27755:	mov    %rdx,-0x128(%rbp)
   2775c:	mov    %rax,-0x198(%rbp)
   27763:	mov    %rdx,-0x188(%rbp)
   2776a:	cmp    $0x6,%edx
   2776d:	je     27110 <JS_CallInternal+0xd40>
   27773:	mov    -0x8(%rbx),%rax
   27777:	cmp    $0xfffffff6,%eax
   2777a:	jbe    27791 <JS_CallInternal+0x13c1>
   2777c:	mov    -0x10(%rbx),%rcx
   27780:	mov    -0x4(%rcx),%edx
   27783:	sub    $0x1,%edx
   27786:	mov    %edx,-0x4(%rcx)
   27789:	test   %edx,%edx
   2778b:	jle    3092a <JS_CallInternal+0xa55a>
   27791:	mov    -0x198(%rbp),%rax
   27798:	mov    %rax,-0x10(%rbx)
   2779c:	mov    -0x188(%rbp),%rax
   277a3:	mov    %rax,-0x8(%rbx)
   277a7:	movzbl 0x0(%r13),%eax
   277ac:	add    $0x1,%r13
   277b0:	mov    %rax,%r12
   277b3:	mov    (%r15,%rax,8),%rax
   277b7:	jmp    *%rax
   277b9:	endbr64
   277bd:	mov    -0x160(%rbp),%rax
   277c4:	lea    0x4(%r13),%r10
   277c8:	mov    0x0(%r13),%r12d
   277cc:	mov    %r10,0x30(%rax)
   277d0:	mov    0x190(%r14),%rax
   277d7:	mov    %r12d,%edx
   277da:	mov    0x18(%rax),%rcx
   277de:	mov    0x18(%rcx),%eax
   277e1:	and    %eax,%edx
   277e3:	mov    0x38(%rcx,%rdx,4),%edx
   277e7:	test   %rdx,%rdx
   277ea:	je     2e4be <JS_CallInternal+0x80ee>
   277f0:	lea    0x3c(,%rax,4),%rsi
   277f8:	lea    -0x8(%rsi,%rdx,8),%rax
   277fd:	add    %rcx,%rax
   27800:	cmp    %r12d,0x4(%rax)
   27804:	jne    2e4b0 <JS_CallInternal+0x80e0>
   2780a:	xor    %eax,%eax
   2780c:	mov    %rax,(%rbx)
   2780f:	add    $0x5,%r13
   27813:	add    $0x10,%rbx
   27817:	movq   $0x1,-0x8(%rbx)
   2781f:	movzbl -0x1(%r13),%eax
   27824:	mov    %rax,%r12
   27827:	mov    (%r15,%rax,8),%rax
   2782b:	jmp    *%rax
   2782d:	endbr64
   27831:	mov    -0x160(%rbp),%rax
   27838:	mov    -0x10(%rbx),%rsi
   2783c:	mov    %r14,%rdi
   2783f:	mov    -0x20(%rbx),%r12
   27843:	mov    %r13,0x30(%rax)
   27847:	mov    -0x18(%rbx),%rax
   2784b:	mov    %rsi,-0x230(%rbp)
   27852:	mov    %rax,-0x1f0(%rbp)
   27859:	mov    -0x8(%rbx),%rax
   2785d:	mov    %rax,%rdx
   27860:	mov    %rax,-0x210(%rbp)
   27867:	call   48870 <JS_ValueToAtom>
   2786c:	mov    %r13,%r10
   2786f:	test   %eax,%eax
   27871:	je     27110 <JS_CallInternal+0xd40>
   27877:	mov    -0x1f0(%rbp),%rdx
   2787e:	mov    %eax,%ecx
   27880:	mov    %r12,%rsi
   27883:	mov    %r14,%rdi
   27886:	mov    $0x8000,%r8d
   2788c:	mov    %eax,-0x220(%rbp)
   27892:	call   502e0 <JS_DeleteProperty>
   27897:	mov    -0x220(%rbp),%r9d
   2789e:	mov    %eax,%ecx
   278a0:	cmp    $0xf2,%r9d
   278a7:	jg     2e2c8 <JS_CallInternal+0x7ef8>
   278ad:	test   %ecx,%ecx
   278af:	js     2ff19 <JS_CallInternal+0x9b49>
   278b5:	cmpl   $0xfffffff6,-0x1f0(%rbp)
   278bc:	jbe    278d3 <JS_CallInternal+0x1503>
   278be:	mov    -0x4(%r12),%eax
   278c3:	sub    $0x1,%eax
   278c6:	mov    %eax,-0x4(%r12)
   278cb:	test   %eax,%eax
   278cd:	jle    2fc5c <JS_CallInternal+0x988c>
   278d3:	cmpl   $0xfffffff6,-0x210(%rbp)
   278da:	jbe    278fa <JS_CallInternal+0x152a>
   278dc:	mov    -0x230(%rbp),%rdx
   278e3:	mov    -0x4(%rdx),%eax
   278e6:	mov    %eax,-0x1f0(%rbp)
   278ec:	sub    $0x1,%eax
   278ef:	mov    %eax,-0x4(%rdx)
   278f2:	test   %eax,%eax
   278f4:	jle    2f120 <JS_CallInternal+0x8d50>
   278fa:	xor    %eax,%eax
   278fc:	test   %ecx,%ecx
   278fe:	movq   $0x1,-0x18(%rbx)
   27906:	setne  %al
   27909:	sub    $0x10,%rbx
   2790d:	add    $0x1,%r13
   27911:	mov    %rax,-0x10(%rbx)
   27915:	movzbl -0x1(%r13),%eax
   2791a:	mov    %rax,%r12
   2791d:	mov    (%r15,%rax,8),%rax
   27921:	jmp    *%rax
   27923:	endbr64
   27927:	mov    -0x8(%rbx),%rdi
   2792b:	movzwl 0x0(%r13),%eax
   27930:	mov    -0x10(%rbx),%rsi
   27934:	cmp    $0xfffffff6,%edi
   27937:	jbe    2793d <JS_CallInternal+0x156d>
   27939:	addl   $0x1,-0x4(%rsi)
   2793d:	mov    -0x190(%rbp),%rcx
   27944:	mov    (%rcx,%rax,8),%rax
   27948:	mov    0x18(%rax),%rax
   2794c:	mov    0x8(%rax),%rdx
   27950:	mov    (%rax),%rcx
   27953:	mov    %rdi,0x8(%rax)
   27957:	mov    %rsi,(%rax)
   2795a:	cmp    $0xfffffff6,%edx
   2795d:	jbe    27970 <JS_CallInternal+0x15a0>
   2795f:	mov    -0x4(%rcx),%eax
   27962:	sub    $0x1,%eax
   27965:	mov    %eax,-0x4(%rcx)
   27968:	test   %eax,%eax
   2796a:	jle    2f006 <JS_CallInternal+0x8c36>
   27970:	movzbl 0x2(%r13),%eax
   27975:	add    $0x3,%r13
   27979:	mov    %rax,%r12
   2797c:	mov    (%r15,%rax,8),%rax
   27980:	jmp    *%rax
   27982:	endbr64
   27986:	movzwl 0x0(%r13),%eax
   2798b:	mov    -0x190(%rbp),%rcx
   27992:	movdqu -0x10(%rbx),%xmm0
   27997:	mov    (%rcx,%rax,8),%rax
   2799b:	mov    0x18(%rax),%rax
   2799f:	mov    0x8(%rax),%rdx
   279a3:	mov    (%rax),%rcx
   279a6:	movups %xmm0,(%rax)
   279a9:	cmp    $0xfffffff6,%edx
   279ac:	jbe    279bf <JS_CallInternal+0x15ef>
   279ae:	mov    -0x4(%rcx),%eax
   279b1:	sub    $0x1,%eax
   279b4:	mov    %eax,-0x4(%rcx)
   279b7:	test   %eax,%eax
   279b9:	jle    2f039 <JS_CallInternal+0x8c69>
   279bf:	movzbl 0x2(%r13),%eax
   279c4:	sub    $0x10,%rbx
   279c8:	add    $0x3,%r13
   279cc:	mov    %rax,%r12
   279cf:	mov    (%r15,%rax,8),%rax
   279d3:	jmp    *%rax
   279d5:	endbr64
   279d9:	movzwl 0x0(%r13),%eax
   279de:	mov    -0x190(%rbp),%rcx
   279e5:	mov    (%rcx,%rax,8),%rax
   279e9:	mov    0x18(%rax),%rdx
   279ed:	mov    (%rdx),%rax
   279f0:	mov    0x8(%rdx),%rdx
   279f4:	cmp    $0xfffffff6,%edx
   279f7:	jbe    279fd <JS_CallInternal+0x162d>
   279f9:	addl   $0x1,-0x4(%rax)
   279fd:	mov    %rax,(%rbx)
   27a00:	add    $0x3,%r13
   27a04:	add    $0x10,%rbx
   27a08:	mov    %rdx,-0x8(%rbx)
   27a0c:	movzbl -0x1(%r13),%eax
   27a11:	mov    %rax,%r12
   27a14:	mov    (%r15,%rax,8),%rax
   27a18:	jmp    *%rax
   27a1a:	endbr64
   27a1e:	mov    -0x8(%rbx),%rsi
   27a22:	mov    -0x10(%rbx),%rcx
   27a26:	cmp    $0xfffffff6,%esi
   27a29:	jbe    27a2f <JS_CallInternal+0x165f>
   27a2b:	addl   $0x1,-0x4(%rcx)
   27a2f:	mov    -0x190(%rbp),%rax
   27a36:	mov    0x18(%rax),%rax
   27a3a:	mov    0x18(%rax),%rax
   27a3e:	mov    0x8(%rax),%rdx
   27a42:	mov    (%rax),%rdi
   27a45:	mov    %rsi,0x8(%rax)
   27a49:	mov    %rcx,(%rax)
   27a4c:	cmp    $0xfffffff6,%edx
   27a4f:	jbe    27a62 <JS_CallInternal+0x1692>
   27a51:	mov    -0x4(%rdi),%eax
   27a54:	sub    $0x1,%eax
   27a57:	mov    %eax,-0x4(%rdi)
   27a5a:	test   %eax,%eax
   27a5c:	jle    2f04a <JS_CallInternal+0x8c7a>
   27a62:	movzbl 0x0(%r13),%eax
   27a67:	add    $0x1,%r13
   27a6b:	mov    %rax,%r12
   27a6e:	mov    (%r15,%rax,8),%rax
   27a72:	jmp    *%rax
   27a74:	endbr64
   27a78:	mov    -0x8(%rbx),%rsi
   27a7c:	mov    -0x10(%rbx),%rcx
   27a80:	cmp    $0xfffffff6,%esi
   27a83:	jbe    27a89 <JS_CallInternal+0x16b9>
   27a85:	addl   $0x1,-0x4(%rcx)
   27a89:	mov    -0x190(%rbp),%rax
   27a90:	mov    0x10(%rax),%rax
   27a94:	mov    0x18(%rax),%rax
   27a98:	mov    0x8(%rax),%rdx
   27a9c:	mov    (%rax),%rdi
   27a9f:	mov    %rsi,0x8(%rax)
   27aa3:	mov    %rcx,(%rax)
   27aa6:	cmp    $0xfffffff6,%edx
   27aa9:	jbe    27abc <JS_CallInternal+0x16ec>
   27aab:	mov    -0x4(%rdi),%eax
   27aae:	sub    $0x1,%eax
   27ab1:	mov    %eax,-0x4(%rdi)
   27ab4:	test   %eax,%eax
   27ab6:	jle    2f017 <JS_CallInternal+0x8c47>
   27abc:	movzbl 0x0(%r13),%eax
   27ac1:	add    $0x1,%r13
   27ac5:	mov    %rax,%r12
   27ac8:	mov    (%r15,%rax,8),%rax
   27acc:	jmp    *%rax
   27ace:	endbr64
   27ad2:	mov    -0x8(%rbx),%rsi
   27ad6:	mov    -0x10(%rbx),%rcx
   27ada:	cmp    $0xfffffff6,%esi
   27add:	jbe    27ae3 <JS_CallInternal+0x1713>
   27adf:	addl   $0x1,-0x4(%rcx)
   27ae3:	mov    -0x190(%rbp),%rax
   27aea:	mov    0x8(%rax),%rax
   27aee:	mov    0x18(%rax),%rax
   27af2:	mov    0x8(%rax),%rdx
   27af6:	mov    (%rax),%rdi
   27af9:	mov    %rsi,0x8(%rax)
   27afd:	mov    %rcx,(%rax)
   27b00:	cmp    $0xfffffff6,%edx
   27b03:	jbe    27b16 <JS_CallInternal+0x1746>
   27b05:	mov    -0x4(%rdi),%eax
   27b08:	sub    $0x1,%eax
   27b0b:	mov    %eax,-0x4(%rdi)
   27b0e:	test   %eax,%eax
   27b10:	jle    2f028 <JS_CallInternal+0x8c58>
   27b16:	movzbl 0x0(%r13),%eax
   27b1b:	add    $0x1,%r13
   27b1f:	mov    %rax,%r12
   27b22:	mov    (%r15,%rax,8),%rax
   27b26:	jmp    *%rax
   27b28:	endbr64
   27b2c:	mov    -0x8(%rbx),%rsi
   27b30:	mov    -0x10(%rbx),%rcx
   27b34:	cmp    $0xfffffff6,%esi
   27b37:	jbe    27b3d <JS_CallInternal+0x176d>
   27b39:	addl   $0x1,-0x4(%rcx)
   27b3d:	mov    -0x190(%rbp),%rax
   27b44:	mov    (%rax),%rax
   27b47:	mov    0x18(%rax),%rax
   27b4b:	mov    0x8(%rax),%rdx
   27b4f:	mov    (%rax),%rdi
   27b52:	mov    %rsi,0x8(%rax)
   27b56:	mov    %rcx,(%rax)
   27b59:	cmp    $0xfffffff6,%edx
   27b5c:	jbe    27b6f <JS_CallInternal+0x179f>
   27b5e:	mov    -0x4(%rdi),%eax
   27b61:	sub    $0x1,%eax
   27b64:	mov    %eax,-0x4(%rdi)
   27b67:	test   %eax,%eax
   27b69:	jle    2edc6 <JS_CallInternal+0x89f6>
   27b6f:	movzbl 0x0(%r13),%eax
   27b74:	add    $0x1,%r13
   27b78:	mov    %rax,%r12
   27b7b:	mov    (%r15,%rax,8),%rax
   27b7f:	jmp    *%rax
   27b81:	endbr64
   27b85:	mov    -0x190(%rbp),%rax
   27b8c:	movdqu -0x10(%rbx),%xmm0
   27b91:	sub    $0x10,%rbx
   27b95:	mov    0x18(%rax),%rax
   27b99:	mov    0x18(%rax),%rax
   27b9d:	mov    0x8(%rax),%rdx
   27ba1:	mov    (%rax),%rcx
   27ba4:	movups %xmm0,(%rax)
   27ba7:	cmp    $0xfffffff6,%edx
   27baa:	jbe    27bbd <JS_CallInternal+0x17ed>
   27bac:	mov    -0x4(%rcx),%eax
   27baf:	sub    $0x1,%eax
   27bb2:	mov    %eax,-0x4(%rcx)
   27bb5:	test   %eax,%eax
   27bb7:	jle    2edd7 <JS_CallInternal+0x8a07>
   27bbd:	movzbl 0x0(%r13),%eax
   27bc2:	add    $0x1,%r13
   27bc6:	mov    %rax,%r12
   27bc9:	mov    (%r15,%rax,8),%rax
   27bcd:	jmp    *%rax
   27bcf:	endbr64
   27bd3:	mov    -0x190(%rbp),%rax
   27bda:	movdqu -0x10(%rbx),%xmm0
   27bdf:	sub    $0x10,%rbx
   27be3:	mov    0x10(%rax),%rax
   27be7:	mov    0x18(%rax),%rax
   27beb:	mov    0x8(%rax),%rdx
   27bef:	mov    (%rax),%rcx
   27bf2:	movups %xmm0,(%rax)
   27bf5:	cmp    $0xfffffff6,%edx
   27bf8:	jbe    27c0b <JS_CallInternal+0x183b>
   27bfa:	mov    -0x4(%rcx),%eax
   27bfd:	sub    $0x1,%eax
   27c00:	mov    %eax,-0x4(%rcx)
   27c03:	test   %eax,%eax
   27c05:	jle    2eda4 <JS_CallInternal+0x89d4>
   27c0b:	movzbl 0x0(%r13),%eax
   27c10:	add    $0x1,%r13
   27c14:	mov    %rax,%r12
   27c17:	mov    (%r15,%rax,8),%rax
   27c1b:	jmp    *%rax
   27c1d:	endbr64
   27c21:	mov    -0x190(%rbp),%rax
   27c28:	movdqu -0x10(%rbx),%xmm0
   27c2d:	sub    $0x10,%rbx
   27c31:	mov    0x8(%rax),%rax
   27c35:	mov    0x18(%rax),%rax
   27c39:	mov    0x8(%rax),%rdx
   27c3d:	mov    (%rax),%rcx
   27c40:	movups %xmm0,(%rax)
   27c43:	cmp    $0xfffffff6,%edx
   27c46:	jbe    27c59 <JS_CallInternal+0x1889>
   27c48:	mov    -0x4(%rcx),%eax
   27c4b:	sub    $0x1,%eax
   27c4e:	mov    %eax,-0x4(%rcx)
   27c51:	test   %eax,%eax
   27c53:	jle    2edb5 <JS_CallInternal+0x89e5>
   27c59:	movzbl 0x0(%r13),%eax
   27c5e:	add    $0x1,%r13
   27c62:	mov    %rax,%r12
   27c65:	mov    (%r15,%rax,8),%rax
   27c69:	jmp    *%rax
   27c6b:	endbr64
   27c6f:	mov    -0x190(%rbp),%rax
   27c76:	movdqu -0x10(%rbx),%xmm0
   27c7b:	sub    $0x10,%rbx
   27c7f:	mov    (%rax),%rax
   27c82:	mov    0x18(%rax),%rax
   27c86:	mov    0x8(%rax),%rdx
   27c8a:	mov    (%rax),%rcx
   27c8d:	movups %xmm0,(%rax)
   27c90:	cmp    $0xfffffff6,%edx
   27c93:	jbe    27ca6 <JS_CallInternal+0x18d6>
   27c95:	mov    -0x4(%rcx),%eax
   27c98:	sub    $0x1,%eax
   27c9b:	mov    %eax,-0x4(%rcx)
   27c9e:	test   %eax,%eax
   27ca0:	jle    2ef37 <JS_CallInternal+0x8b67>
   27ca6:	movzbl 0x0(%r13),%eax
   27cab:	add    $0x1,%r13
   27caf:	mov    %rax,%r12
   27cb2:	mov    (%r15,%rax,8),%rax
   27cb6:	jmp    *%rax
   27cb8:	endbr64
   27cbc:	mov    -0x190(%rbp),%rax
   27cc3:	lea    0x10(%rbx),%rcx
   27cc7:	mov    0x18(%rax),%rax
   27ccb:	mov    0x18(%rax),%rdx
   27ccf:	mov    (%rdx),%rax
   27cd2:	mov    0x8(%rdx),%rdx
   27cd6:	cmp    $0xfffffff6,%edx
   27cd9:	jbe    27cdf <JS_CallInternal+0x190f>
   27cdb:	addl   $0x1,-0x4(%rax)
   27cdf:	mov    %rax,(%rbx)
   27ce2:	add    $0x1,%r13
   27ce6:	mov    %rdx,0x8(%rbx)
   27cea:	movzbl -0x1(%r13),%eax
   27cef:	mov    %rcx,%rbx
   27cf2:	mov    %rax,%r12
   27cf5:	mov    (%r15,%rax,8),%rax
   27cf9:	jmp    *%rax
   27cfb:	endbr64
   27cff:	mov    -0x190(%rbp),%rax
   27d06:	lea    0x10(%rbx),%rcx
   27d0a:	mov    0x10(%rax),%rax
   27d0e:	mov    0x18(%rax),%rdx
   27d12:	mov    (%rdx),%rax
   27d15:	mov    0x8(%rdx),%rdx
   27d19:	cmp    $0xfffffff6,%edx
   27d1c:	jbe    27d22 <JS_CallInternal+0x1952>
   27d1e:	addl   $0x1,-0x4(%rax)
   27d22:	mov    %rax,(%rbx)
   27d25:	add    $0x1,%r13
   27d29:	mov    %rdx,0x8(%rbx)
   27d2d:	movzbl -0x1(%r13),%eax
   27d32:	mov    %rcx,%rbx
   27d35:	mov    %rax,%r12
   27d38:	mov    (%r15,%rax,8),%rax
   27d3c:	jmp    *%rax
   27d3e:	endbr64
   27d42:	mov    -0x190(%rbp),%rax
   27d49:	lea    0x10(%rbx),%rcx
   27d4d:	mov    0x8(%rax),%rax
   27d51:	mov    0x18(%rax),%rdx
   27d55:	mov    (%rdx),%rax
   27d58:	mov    0x8(%rdx),%rdx
   27d5c:	cmp    $0xfffffff6,%edx
   27d5f:	jbe    27d65 <JS_CallInternal+0x1995>
   27d61:	addl   $0x1,-0x4(%rax)
   27d65:	mov    %rax,(%rbx)
   27d68:	add    $0x1,%r13
   27d6c:	mov    %rdx,0x8(%rbx)
   27d70:	movzbl -0x1(%r13),%eax
   27d75:	mov    %rcx,%rbx
   27d78:	mov    %rax,%r12
   27d7b:	mov    (%r15,%rax,8),%rax
   27d7f:	jmp    *%rax
   27d81:	endbr64
   27d85:	mov    -0x190(%rbp),%rax
   27d8c:	lea    0x10(%rbx),%rcx
   27d90:	mov    (%rax),%rax
   27d93:	mov    0x18(%rax),%rdx
   27d97:	mov    (%rdx),%rax
   27d9a:	mov    0x8(%rdx),%rdx
   27d9e:	cmp    $0xfffffff6,%edx
   27da1:	jbe    27da7 <JS_CallInternal+0x19d7>
   27da3:	addl   $0x1,-0x4(%rax)
   27da7:	mov    %rax,(%rbx)
   27daa:	add    $0x1,%r13
   27dae:	mov    %rdx,0x8(%rbx)
   27db2:	movzbl -0x1(%r13),%eax
   27db7:	mov    %rcx,%rbx
   27dba:	mov    %rax,%r12
   27dbd:	mov    (%r15,%rax,8),%rax
   27dc1:	jmp    *%rax
   27dc3:	endbr64
   27dc7:	mov    -0x8(%rbx),%rcx
   27dcb:	mov    -0x10(%rbx),%rdx
   27dcf:	cmp    $0xfffffff6,%ecx
   27dd2:	jbe    27dd8 <JS_CallInternal+0x1a08>
   27dd4:	addl   $0x1,-0x4(%rdx)
   27dd8:	mov    -0x1c8(%rbp),%rdi
   27ddf:	mov    0x38(%rdi),%rax
   27de3:	mov    0x30(%rdi),%rsi
   27de7:	mov    %rcx,0x38(%rdi)
   27deb:	mov    %rdx,0x30(%rdi)
   27def:	cmp    $0xfffffff6,%eax
   27df2:	jbe    27e05 <JS_CallInternal+0x1a35>
   27df4:	mov    -0x4(%rsi),%ecx
   27df7:	lea    -0x1(%rcx),%edx
   27dfa:	mov    %edx,-0x4(%rsi)
   27dfd:	test   %edx,%edx
   27dff:	jle    2ef48 <JS_CallInternal+0x8b78>
   27e05:	movzbl 0x0(%r13),%eax
   27e0a:	add    $0x1,%r13
   27e0e:	mov    %rax,%r12
   27e11:	mov    (%r15,%rax,8),%rax
   27e15:	jmp    *%rax
   27e17:	endbr64
   27e1b:	mov    -0x8(%rbx),%rcx
   27e1f:	mov    -0x10(%rbx),%rdx
   27e23:	cmp    $0xfffffff6,%ecx
   27e26:	jbe    27e2c <JS_CallInternal+0x1a5c>
   27e28:	addl   $0x1,-0x4(%rdx)
   27e2c:	mov    -0x1c8(%rbp),%rdi
   27e33:	mov    0x28(%rdi),%rax
   27e37:	mov    0x20(%rdi),%rsi
   27e3b:	mov    %rcx,0x28(%rdi)
   27e3f:	mov    %rdx,0x20(%rdi)
   27e43:	cmp    $0xfffffff6,%eax
   27e46:	jbe    27e59 <JS_CallInternal+0x1a89>
   27e48:	mov    -0x4(%rsi),%ecx
   27e4b:	lea    -0x1(%rcx),%edx
   27e4e:	mov    %edx,-0x4(%rsi)
   27e51:	test   %edx,%edx
   27e53:	jle    2ef15 <JS_CallInternal+0x8b45>
   27e59:	movzbl 0x0(%r13),%eax
   27e5e:	add    $0x1,%r13
   27e62:	mov    %rax,%r12
   27e65:	mov    (%r15,%rax,8),%rax
   27e69:	jmp    *%rax
   27e6b:	endbr64
   27e6f:	mov    -0x8(%rbx),%rcx
   27e73:	mov    -0x10(%rbx),%rdx
   27e77:	cmp    $0xfffffff6,%ecx
   27e7a:	jbe    27e80 <JS_CallInternal+0x1ab0>
   27e7c:	addl   $0x1,-0x4(%rdx)
   27e80:	mov    -0x1c8(%rbp),%rdi
   27e87:	mov    0x18(%rdi),%rax
   27e8b:	mov    0x10(%rdi),%rsi
   27e8f:	mov    %rcx,0x18(%rdi)
   27e93:	mov    %rdx,0x10(%rdi)
   27e97:	cmp    $0xfffffff6,%eax
   27e9a:	jbe    27ead <JS_CallInternal+0x1add>
   27e9c:	mov    -0x4(%rsi),%ecx
   27e9f:	lea    -0x1(%rcx),%edx
   27ea2:	mov    %edx,-0x4(%rsi)
   27ea5:	test   %edx,%edx
   27ea7:	jle    2ef26 <JS_CallInternal+0x8b56>
   27ead:	movzbl 0x0(%r13),%eax
   27eb2:	add    $0x1,%r13
   27eb6:	mov    %rax,%r12
   27eb9:	mov    (%r15,%rax,8),%rax
   27ebd:	jmp    *%rax
   27ebf:	endbr64
   27ec3:	mov    -0x8(%rbx),%rcx
   27ec7:	mov    -0x10(%rbx),%rdx
   27ecb:	cmp    $0xfffffff6,%ecx
   27ece:	jbe    27ed4 <JS_CallInternal+0x1b04>
   27ed0:	addl   $0x1,-0x4(%rdx)
   27ed4:	mov    -0x1c8(%rbp),%rdi
   27edb:	mov    0x8(%rdi),%rax
   27edf:	mov    (%rdi),%rsi
   27ee2:	mov    %rcx,0x8(%rdi)
   27ee6:	mov    %rdx,(%rdi)
   27ee9:	cmp    $0xfffffff6,%eax
   27eec:	jbe    27eff <JS_CallInternal+0x1b2f>
   27eee:	mov    -0x4(%rsi),%ecx
   27ef1:	lea    -0x1(%rcx),%edx
   27ef4:	mov    %edx,-0x4(%rsi)
   27ef7:	test   %edx,%edx
   27ef9:	jle    2eef0 <JS_CallInternal+0x8b20>
   27eff:	movzbl 0x0(%r13),%eax
   27f04:	add    $0x1,%r13
   27f08:	mov    %rax,%r12
   27f0b:	mov    (%r15,%rax,8),%rax
   27f0f:	jmp    *%rax
   27f11:	endbr64
   27f15:	mov    -0x1c8(%rbp),%rdx
   27f1c:	movdqu -0x10(%rbx),%xmm0
   27f21:	sub    $0x10,%rbx
   27f25:	mov    0x38(%rdx),%rax
   27f29:	mov    0x30(%rdx),%rcx
   27f2d:	movups %xmm0,0x30(%rdx)
   27f31:	cmp    $0xfffffff6,%eax
   27f34:	jbe    27f47 <JS_CallInternal+0x1b77>
   27f36:	mov    -0x4(%rcx),%edx
   27f39:	sub    $0x1,%edx
   27f3c:	mov    %edx,-0x4(%rcx)
   27f3f:	test   %edx,%edx
   27f41:	jle    2ef01 <JS_CallInternal+0x8b31>
   27f47:	movzbl 0x0(%r13),%eax
   27f4c:	add    $0x1,%r13
   27f50:	mov    %rax,%r12
   27f53:	mov    (%r15,%rax,8),%rax
   27f57:	jmp    *%rax
   27f59:	endbr64
   27f5d:	mov    -0x1c8(%rbp),%rsi
   27f64:	movdqu -0x10(%rbx),%xmm0
   27f69:	sub    $0x10,%rbx
   27f6d:	mov    0x28(%rsi),%rax
   27f71:	mov    0x20(%rsi),%rcx
   27f75:	movups %xmm0,0x20(%rsi)
   27f79:	cmp    $0xfffffff6,%eax
   27f7c:	jbe    27f8f <JS_CallInternal+0x1bbf>
   27f7e:	mov    -0x4(%rcx),%esi
   27f81:	lea    -0x1(%rsi),%edx
   27f84:	mov    %edx,-0x4(%rcx)
   27f87:	test   %edx,%edx
   27f89:	jle    2eec8 <JS_CallInternal+0x8af8>
   27f8f:	movzbl 0x0(%r13),%eax
   27f94:	add    $0x1,%r13
   27f98:	mov    %rax,%r12
   27f9b:	mov    (%r15,%rax,8),%rax
   27f9f:	jmp    *%rax
   27fa1:	endbr64
   27fa5:	mov    -0x1c8(%rbp),%rdx
   27fac:	movdqu -0x10(%rbx),%xmm0
   27fb1:	sub    $0x10,%rbx
   27fb5:	mov    0x18(%rdx),%rax
   27fb9:	mov    0x10(%rdx),%rcx
   27fbd:	movups %xmm0,0x10(%rdx)
   27fc1:	cmp    $0xfffffff6,%eax
   27fc4:	jbe    27fd7 <JS_CallInternal+0x1c07>
   27fc6:	mov    -0x4(%rcx),%edx
   27fc9:	sub    $0x1,%edx
   27fcc:	mov    %edx,-0x4(%rcx)
   27fcf:	test   %edx,%edx
   27fd1:	jle    2eedc <JS_CallInternal+0x8b0c>
   27fd7:	movzbl 0x0(%r13),%eax
   27fdc:	add    $0x1,%r13
   27fe0:	mov    %rax,%r12
   27fe3:	mov    (%r15,%rax,8),%rax
   27fe7:	jmp    *%rax
   27fe9:	endbr64
   27fed:	mov    -0x1c8(%rbp),%rsi
   27ff4:	movdqu -0x10(%rbx),%xmm0
   27ff9:	sub    $0x10,%rbx
   27ffd:	mov    0x8(%rsi),%rax
   28001:	mov    (%rsi),%rcx
   28004:	movups %xmm0,(%rsi)
   28007:	cmp    $0xfffffff6,%eax
   2800a:	jbe    2801d <JS_CallInternal+0x1c4d>
   2800c:	mov    -0x4(%rcx),%esi
   2800f:	lea    -0x1(%rsi),%edx
   28012:	mov    %edx,-0x4(%rcx)
   28015:	test   %edx,%edx
   28017:	jle    2ef59 <JS_CallInternal+0x8b89>
   2801d:	movzbl 0x0(%r13),%eax
   28022:	add    $0x1,%r13
   28026:	mov    %rax,%r12
   28029:	mov    (%r15,%rax,8),%rax
   2802d:	jmp    *%rax
   2802f:	endbr64
   28033:	mov    -0x1c8(%rbp),%rdx
   2803a:	lea    0x10(%rbx),%rcx
   2803e:	mov    0x30(%rdx),%rax
   28042:	mov    0x38(%rdx),%rdx
   28046:	cmp    $0xfffffff6,%edx
   28049:	jbe    2804f <JS_CallInternal+0x1c7f>
   2804b:	addl   $0x1,-0x4(%rax)
   2804f:	mov    %rax,(%rbx)
   28052:	add    $0x1,%r13
   28056:	mov    %rdx,0x8(%rbx)
   2805a:	movzbl -0x1(%r13),%eax
   2805f:	mov    %rcx,%rbx
   28062:	mov    %rax,%r12
   28065:	mov    (%r15,%rax,8),%rax
   28069:	jmp    *%rax
   2806b:	endbr64
   2806f:	mov    -0x1c8(%rbp),%rsi
   28076:	lea    0x10(%rbx),%rcx
   2807a:	mov    0x28(%rsi),%rdx
   2807e:	mov    0x20(%rsi),%rax
   28082:	cmp    $0xfffffff6,%edx
   28085:	jbe    2808b <JS_CallInternal+0x1cbb>
   28087:	addl   $0x1,-0x4(%rax)
   2808b:	mov    %rax,(%rbx)
   2808e:	add    $0x1,%r13
   28092:	mov    %rdx,0x8(%rbx)
   28096:	movzbl -0x1(%r13),%eax
   2809b:	mov    %rcx,%rbx
   2809e:	mov    %rax,%r12
   280a1:	mov    (%r15,%rax,8),%rax
   280a5:	jmp    *%rax
   280a7:	endbr64
   280ab:	mov    -0x1c8(%rbp),%rdx
   280b2:	lea    0x10(%rbx),%rcx
   280b6:	mov    0x10(%rdx),%rax
   280ba:	mov    0x18(%rdx),%rdx
   280be:	cmp    $0xfffffff6,%edx
   280c1:	jbe    280c7 <JS_CallInternal+0x1cf7>
   280c3:	addl   $0x1,-0x4(%rax)
   280c7:	mov    %rax,(%rbx)
   280ca:	add    $0x1,%r13
   280ce:	mov    %rdx,0x8(%rbx)
   280d2:	movzbl -0x1(%r13),%eax
   280d7:	mov    %rcx,%rbx
   280da:	mov    %rax,%r12
   280dd:	mov    (%r15,%rax,8),%rax
   280e1:	jmp    *%rax
   280e3:	endbr64
   280e7:	mov    -0x1c8(%rbp),%rax
   280ee:	mov    (%rax),%rdx
   280f1:	mov    0x8(%rax),%rax
   280f5:	cmp    $0xffffffff,%eax
   280f8:	je     2e120 <JS_CallInternal+0x7d50>
   280fe:	lea    0x10(%rbx),%rcx
   28102:	cmp    $0xfffffff6,%eax
   28105:	jbe    2810b <JS_CallInternal+0x1d3b>
   28107:	addl   $0x1,-0x4(%rdx)
   2810b:	mov    %rax,0x8(%rbx)
   2810f:	mov    %r13,%rax
   28112:	lea    0x1(%r13),%r13
   28116:	mov    %rdx,(%rbx)
   28119:	movzbl (%rax),%eax
   2811c:	mov    %rcx,%rbx
   2811f:	mov    %rax,%r12
   28122:	jmp    *(%r15,%rax,8)
   28126:	endbr64
   2812a:	mov    -0x1c8(%rbp),%rsi
   28131:	lea    0x10(%rbx),%rcx
   28135:	mov    0x8(%rsi),%rdx
   28139:	mov    (%rsi),%rax
   2813c:	cmp    $0xfffffff6,%edx
   2813f:	jbe    28145 <JS_CallInternal+0x1d75>
   28141:	addl   $0x1,-0x4(%rax)
   28145:	mov    %rax,(%rbx)
   28148:	add    $0x1,%r13
   2814c:	mov    %rdx,0x8(%rbx)
   28150:	movzbl -0x1(%r13),%eax
   28155:	mov    %rcx,%rbx
   28158:	mov    %rax,%r12
   2815b:	mov    (%r15,%rax,8),%rax
   2815f:	jmp    *%rax
   28161:	endbr64
   28165:	mov    -0x8(%rbx),%rcx
   28169:	mov    -0x10(%rbx),%rdx
   2816d:	cmp    $0xfffffff6,%ecx
   28170:	jbe    28176 <JS_CallInternal+0x1da6>
   28172:	addl   $0x1,-0x4(%rdx)
   28176:	mov    -0x170(%rbp),%rdi
   2817d:	mov    0x38(%rdi),%rax
   28181:	mov    0x30(%rdi),%rsi
   28185:	mov    %rcx,0x38(%rdi)
   28189:	mov    %rdx,0x30(%rdi)
   2818d:	cmp    $0xfffffff6,%eax
   28190:	jbe    281a3 <JS_CallInternal+0x1dd3>
   28192:	mov    -0x4(%rsi),%ecx
   28195:	lea    -0x1(%rcx),%edx
   28198:	mov    %edx,-0x4(%rsi)
   2819b:	test   %edx,%edx
   2819d:	jle    2eea6 <JS_CallInternal+0x8ad6>
   281a3:	movzbl 0x0(%r13),%eax
   281a8:	add    $0x1,%r13
   281ac:	mov    %rax,%r12
   281af:	mov    (%r15,%rax,8),%rax
   281b3:	jmp    *%rax
   281b5:	endbr64
   281b9:	mov    -0x8(%rbx),%rcx
   281bd:	mov    -0x10(%rbx),%rdx
   281c1:	cmp    $0xfffffff6,%ecx
   281c4:	jbe    281ca <JS_CallInternal+0x1dfa>
   281c6:	addl   $0x1,-0x4(%rdx)
   281ca:	mov    -0x170(%rbp),%rdi
   281d1:	mov    0x28(%rdi),%rax
   281d5:	mov    0x20(%rdi),%rsi
   281d9:	mov    %rcx,0x28(%rdi)
   281dd:	mov    %rdx,0x20(%rdi)
   281e1:	cmp    $0xfffffff6,%eax
   281e4:	jbe    281f7 <JS_CallInternal+0x1e27>
   281e6:	mov    -0x4(%rsi),%ecx
   281e9:	lea    -0x1(%rcx),%edx
   281ec:	mov    %edx,-0x4(%rsi)
   281ef:	test   %edx,%edx
   281f1:	jle    2eeb7 <JS_CallInternal+0x8ae7>
   281f7:	movzbl 0x0(%r13),%eax
   281fc:	add    $0x1,%r13
   28200:	mov    %rax,%r12
   28203:	mov    (%r15,%rax,8),%rax
   28207:	jmp    *%rax
   28209:	endbr64
   2820d:	mov    -0x8(%rbx),%rcx
   28211:	mov    -0x10(%rbx),%rdx
   28215:	cmp    $0xfffffff6,%ecx
   28218:	jbe    2821e <JS_CallInternal+0x1e4e>
   2821a:	addl   $0x1,-0x4(%rdx)
   2821e:	mov    -0x170(%rbp),%rdi
   28225:	mov    0x18(%rdi),%rax
   28229:	mov    0x10(%rdi),%rsi
   2822d:	mov    %rcx,0x18(%rdi)
   28231:	mov    %rdx,0x10(%rdi)
   28235:	cmp    $0xfffffff6,%eax
   28238:	jbe    2824b <JS_CallInternal+0x1e7b>
   2823a:	mov    -0x4(%rsi),%ecx
   2823d:	lea    -0x1(%rcx),%edx
   28240:	mov    %edx,-0x4(%rsi)
   28243:	test   %edx,%edx
   28245:	jle    2f0bc <JS_CallInternal+0x8cec>
   2824b:	movzbl 0x0(%r13),%eax
   28250:	add    $0x1,%r13
   28254:	mov    %rax,%r12
   28257:	mov    (%r15,%rax,8),%rax
   2825b:	jmp    *%rax
   2825d:	endbr64
   28261:	mov    -0x8(%rbx),%rcx
   28265:	mov    -0x10(%rbx),%rdx
   28269:	cmp    $0xfffffff6,%ecx
   2826c:	jbe    28272 <JS_CallInternal+0x1ea2>
   2826e:	addl   $0x1,-0x4(%rdx)
   28272:	mov    -0x170(%rbp),%rdi
   28279:	mov    0x8(%rdi),%rax
   2827d:	mov    (%rdi),%rsi
   28280:	mov    %rcx,0x8(%rdi)
   28284:	mov    %rdx,(%rdi)
   28287:	cmp    $0xfffffff6,%eax
   2828a:	jbe    2829d <JS_CallInternal+0x1ecd>
   2828c:	mov    -0x4(%rsi),%ecx
   2828f:	lea    -0x1(%rcx),%edx
   28292:	mov    %edx,-0x4(%rsi)
   28295:	test   %edx,%edx
   28297:	jle    2f0cd <JS_CallInternal+0x8cfd>
   2829d:	movzbl 0x0(%r13),%eax
   282a2:	add    $0x1,%r13
   282a6:	mov    %rax,%r12
   282a9:	mov    (%r15,%rax,8),%rax
   282ad:	jmp    *%rax
   282af:	endbr64
   282b3:	mov    -0x170(%rbp),%rdx
   282ba:	movdqu -0x10(%rbx),%xmm0
   282bf:	sub    $0x10,%rbx
   282c3:	mov    0x38(%rdx),%rax
   282c7:	mov    0x30(%rdx),%rcx
   282cb:	movups %xmm0,0x30(%rdx)
   282cf:	cmp    $0xfffffff6,%eax
   282d2:	jbe    282e5 <JS_CallInternal+0x1f15>
   282d4:	mov    -0x4(%rcx),%edx
   282d7:	sub    $0x1,%edx
   282da:	mov    %edx,-0x4(%rcx)
   282dd:	test   %edx,%edx
   282df:	jle    2f094 <JS_CallInternal+0x8cc4>
   282e5:	movzbl 0x0(%r13),%eax
   282ea:	add    $0x1,%r13
   282ee:	mov    %rax,%r12
   282f1:	mov    (%r15,%rax,8),%rax
   282f5:	jmp    *%rax
   282f7:	endbr64
   282fb:	mov    -0x170(%rbp),%rsi
   28302:	movdqu -0x10(%rbx),%xmm0
   28307:	sub    $0x10,%rbx
   2830b:	mov    0x28(%rsi),%rax
   2830f:	mov    0x20(%rsi),%rcx
   28313:	movups %xmm0,0x20(%rsi)
   28317:	cmp    $0xfffffff6,%eax
   2831a:	jbe    2832d <JS_CallInternal+0x1f5d>
   2831c:	mov    -0x4(%rcx),%esi
   2831f:	lea    -0x1(%rsi),%edx
   28322:	mov    %edx,-0x4(%rcx)
   28325:	test   %edx,%edx
   28327:	jle    2f0a8 <JS_CallInternal+0x8cd8>
   2832d:	movzbl 0x0(%r13),%eax
   28332:	add    $0x1,%r13
   28336:	mov    %rax,%r12
   28339:	mov    (%r15,%rax,8),%rax
   2833d:	jmp    *%rax
   2833f:	endbr64
   28343:	mov    -0x170(%rbp),%rdx
   2834a:	movdqu -0x10(%rbx),%xmm0
   2834f:	sub    $0x10,%rbx
   28353:	mov    0x18(%rdx),%rax
   28357:	mov    0x10(%rdx),%rcx
   2835b:	movups %xmm0,0x10(%rdx)
   2835f:	cmp    $0xfffffff6,%eax
   28362:	jbe    28375 <JS_CallInternal+0x1fa5>
   28364:	mov    -0x4(%rcx),%edx
   28367:	sub    $0x1,%edx
   2836a:	mov    %edx,-0x4(%rcx)
   2836d:	test   %edx,%edx
   2836f:	jle    2f06c <JS_CallInternal+0x8c9c>
   28375:	movzbl 0x0(%r13),%eax
   2837a:	add    $0x1,%r13
   2837e:	mov    %rax,%r12
   28381:	mov    (%r15,%rax,8),%rax
   28385:	jmp    *%rax
   28387:	endbr64
   2838b:	mov    -0x170(%rbp),%rdx
   28392:	movdqu -0x10(%rbx),%xmm0
   28397:	sub    $0x10,%rbx
   2839b:	mov    0x8(%rdx),%rax
   2839f:	mov    (%rdx),%rcx
   283a2:	movups %xmm0,(%rdx)
   283a5:	cmp    $0xfffffff6,%eax
   283a8:	jbe    283bb <JS_CallInternal+0x1feb>
   283aa:	mov    -0x4(%rcx),%esi
   283ad:	lea    -0x1(%rsi),%edx
   283b0:	mov    %edx,-0x4(%rcx)
   283b3:	test   %edx,%edx
   283b5:	jle    2f080 <JS_CallInternal+0x8cb0>
   283bb:	movzbl 0x0(%r13),%eax
   283c0:	add    $0x1,%r13
   283c4:	mov    %rax,%r12
   283c7:	mov    (%r15,%rax,8),%rax
   283cb:	jmp    *%rax
   283cd:	endbr64
   283d1:	mov    -0x170(%rbp),%rdx
   283d8:	lea    0x10(%rbx),%rcx
   283dc:	mov    0x30(%rdx),%rax
   283e0:	mov    0x38(%rdx),%rdx
   283e4:	cmp    $0xfffffff6,%edx
   283e7:	jbe    283ed <JS_CallInternal+0x201d>
   283e9:	addl   $0x1,-0x4(%rax)
   283ed:	mov    %rax,(%rbx)
   283f0:	add    $0x1,%r13
   283f4:	mov    %rdx,0x8(%rbx)
   283f8:	movzbl -0x1(%r13),%eax
   283fd:	mov    %rcx,%rbx
   28400:	mov    %rax,%r12
   28403:	mov    (%r15,%rax,8),%rax
   28407:	jmp    *%rax
   28409:	endbr64
   2840d:	mov    -0x170(%rbp),%rsi
   28414:	lea    0x10(%rbx),%rcx
   28418:	mov    0x28(%rsi),%rdx
   2841c:	mov    0x20(%rsi),%rax
   28420:	cmp    $0xfffffff6,%edx
   28423:	jbe    28429 <JS_CallInternal+0x2059>
   28425:	addl   $0x1,-0x4(%rax)
   28429:	mov    %rax,(%rbx)
   2842c:	add    $0x1,%r13
   28430:	mov    %rdx,0x8(%rbx)
   28434:	movzbl -0x1(%r13),%eax
   28439:	mov    %rcx,%rbx
   2843c:	mov    %rax,%r12
   2843f:	mov    (%r15,%rax,8),%rax
   28443:	jmp    *%rax
   28445:	endbr64
   28449:	mov    -0x170(%rbp),%rsi
   28450:	lea    0x10(%rbx),%rcx
   28454:	mov    0x18(%rsi),%rdx
   28458:	mov    0x10(%rsi),%rax
   2845c:	cmp    $0xfffffff6,%edx
   2845f:	jbe    28465 <JS_CallInternal+0x2095>
   28461:	addl   $0x1,-0x4(%rax)
   28465:	mov    %rax,(%rbx)
   28468:	add    $0x1,%r13
   2846c:	mov    %rdx,0x8(%rbx)
   28470:	movzbl -0x1(%r13),%eax
   28475:	mov    %rcx,%rbx
   28478:	mov    %rax,%r12
   2847b:	mov    (%r15,%rax,8),%rax
   2847f:	jmp    *%rax
   28481:	endbr64
   28485:	mov    -0x170(%rbp),%rax
   2848c:	mov    (%rax),%rdx
   2848f:	mov    0x8(%rax),%rax
   28493:	cmp    $0xffffffff,%eax
   28496:	je     2e0b5 <JS_CallInternal+0x7ce5>
   2849c:	lea    0x10(%rbx),%rcx
   284a0:	cmp    $0xfffffff6,%eax
   284a3:	jbe    284a9 <JS_CallInternal+0x20d9>
   284a5:	addl   $0x1,-0x4(%rdx)
   284a9:	mov    %rax,0x8(%rbx)
   284ad:	mov    %r13,%rax
   284b0:	lea    0x1(%r13),%r13
   284b4:	mov    %rdx,(%rbx)
   284b7:	movzbl (%rax),%eax
   284ba:	mov    %rcx,%rbx
   284bd:	mov    %rax,%r12
   284c0:	jmp    *(%r15,%rax,8)
   284c4:	endbr64
   284c8:	mov    -0x170(%rbp),%rsi
   284cf:	lea    0x10(%rbx),%rcx
   284d3:	mov    0x8(%rsi),%rdx
   284d7:	mov    (%rsi),%rax
   284da:	cmp    $0xfffffff6,%edx
   284dd:	jbe    284e3 <JS_CallInternal+0x2113>
   284df:	addl   $0x1,-0x4(%rax)
   284e3:	mov    %rax,(%rbx)
   284e6:	add    $0x1,%r13
   284ea:	mov    %rdx,0x8(%rbx)
   284ee:	movzbl -0x1(%r13),%eax
   284f3:	mov    %rcx,%rbx
   284f6:	mov    %rax,%r12
   284f9:	mov    (%r15,%rax,8),%rax
   284fd:	jmp    *%rax
   284ff:	endbr64
   28503:	mov    -0x8(%rbx),%rsi
   28507:	mov    -0x10(%rbx),%rcx
   2850b:	cmp    $0xfffffff6,%esi
   2850e:	jbe    28514 <JS_CallInternal+0x2144>
   28510:	addl   $0x1,-0x4(%rcx)
   28514:	movzbl 0x0(%r13),%eax
   28519:	shl    $0x4,%rax
   2851d:	add    -0x170(%rbp),%rax
   28524:	mov    0x8(%rax),%rdx
   28528:	mov    (%rax),%rdi
   2852b:	mov    %rsi,0x8(%rax)
   2852f:	mov    %rcx,(%rax)
   28532:	cmp    $0xfffffff6,%edx
   28535:	jbe    28548 <JS_CallInternal+0x2178>
   28537:	mov    -0x4(%rdi),%eax
   2853a:	sub    $0x1,%eax
   2853d:	mov    %eax,-0x4(%rdi)
   28540:	test   %eax,%eax
   28542:	jle    2f05b <JS_CallInternal+0x8c8b>
   28548:	movzbl 0x1(%r13),%eax
   2854d:	add    $0x2,%r13
   28551:	mov    %rax,%r12
   28554:	mov    (%r15,%rax,8),%rax
   28558:	jmp    *%rax
   2855a:	endbr64
   2855e:	movzbl 0x0(%r13),%eax
   28563:	movdqu -0x10(%rbx),%xmm0
   28568:	sub    $0x10,%rbx
   2856c:	shl    $0x4,%rax
   28570:	add    -0x170(%rbp),%rax
   28577:	mov    0x8(%rax),%rdx
   2857b:	mov    (%rax),%rcx
   2857e:	movups %xmm0,(%rax)
   28581:	cmp    $0xfffffff6,%edx
   28584:	jbe    28597 <JS_CallInternal+0x21c7>
   28586:	mov    -0x4(%rcx),%eax
   28589:	sub    $0x1,%eax
   2858c:	mov    %eax,-0x4(%rcx)
   2858f:	test   %eax,%eax
   28591:	jle    2efd3 <JS_CallInternal+0x8c03>
   28597:	movzbl 0x1(%r13),%eax
   2859c:	add    $0x2,%r13
   285a0:	mov    %rax,%r12
   285a3:	mov    (%r15,%rax,8),%rax
   285a7:	jmp    *%rax
   285a9:	endbr64
   285ad:	movzbl 0x0(%r13),%eax
   285b2:	lea    0x10(%rbx),%rcx
   285b6:	shl    $0x4,%rax
   285ba:	add    -0x170(%rbp),%rax
   285c1:	mov    (%rax),%rdx
   285c4:	mov    0x8(%rax),%rax
   285c8:	cmp    $0xfffffff6,%eax
   285cb:	jbe    285d1 <JS_CallInternal+0x2201>
   285cd:	addl   $0x1,-0x4(%rdx)
   285d1:	mov    %rdx,(%rbx)
   285d4:	add    $0x2,%r13
   285d8:	mov    %rax,0x8(%rbx)
   285dc:	movzbl -0x1(%r13),%eax
   285e1:	mov    %rcx,%rbx
   285e4:	mov    %rax,%r12
   285e7:	mov    (%r15,%rax,8),%rax
   285eb:	jmp    *%rax
   285ed:	endbr64
   285f1:	mov    -0x8(%rbx),%rsi
   285f5:	movzwl 0x0(%r13),%eax
   285fa:	mov    -0x10(%rbx),%rcx
   285fe:	cmp    $0xfffffff6,%esi
   28601:	jbe    28607 <JS_CallInternal+0x2237>
   28603:	addl   $0x1,-0x4(%rcx)
   28607:	shl    $0x4,%rax
   2860b:	add    -0x1c8(%rbp),%rax
   28612:	mov    0x8(%rax),%rdx
   28616:	mov    (%rax),%rdi
   28619:	mov    %rsi,0x8(%rax)
   2861d:	mov    %rcx,(%rax)
   28620:	cmp    $0xfffffff6,%edx
   28623:	jbe    28636 <JS_CallInternal+0x2266>
   28625:	mov    -0x4(%rdi),%eax
   28628:	sub    $0x1,%eax
   2862b:	mov    %eax,-0x4(%rdi)
   2862e:	test   %eax,%eax
   28630:	jle    2efc2 <JS_CallInternal+0x8bf2>
   28636:	movzbl 0x2(%r13),%eax
   2863b:	add    $0x3,%r13
   2863f:	mov    %rax,%r12
   28642:	mov    (%r15,%rax,8),%rax
   28646:	jmp    *%rax
   28648:	endbr64
   2864c:	movzwl 0x0(%r13),%eax
   28651:	movdqu -0x10(%rbx),%xmm0
   28656:	shl    $0x4,%rax
   2865a:	add    -0x1c8(%rbp),%rax
   28661:	mov    0x8(%rax),%rdx
   28665:	mov    (%rax),%rcx
   28668:	movups %xmm0,(%rax)
   2866b:	cmp    $0xfffffff6,%edx
   2866e:	jbe    28681 <JS_CallInternal+0x22b1>
   28670:	mov    -0x4(%rcx),%eax
   28673:	sub    $0x1,%eax
   28676:	mov    %eax,-0x4(%rcx)
   28679:	test   %eax,%eax
   2867b:	jle    2efe4 <JS_CallInternal+0x8c14>
   28681:	movzbl 0x2(%r13),%eax
   28686:	sub    $0x10,%rbx
   2868a:	add    $0x3,%r13
   2868e:	mov    %rax,%r12
   28691:	mov    (%r15,%rax,8),%rax
   28695:	jmp    *%rax
   28697:	endbr64
   2869b:	movzwl 0x0(%r13),%eax
   286a0:	shl    $0x4,%rax
   286a4:	add    -0x1c8(%rbp),%rax
   286ab:	mov    (%rax),%rdx
   286ae:	mov    0x8(%rax),%rax
   286b2:	cmp    $0xfffffff6,%eax
   286b5:	jbe    286bb <JS_CallInternal+0x22eb>
   286b7:	addl   $0x1,-0x4(%rdx)
   286bb:	mov    %rdx,(%rbx)
   286be:	add    $0x3,%r13
   286c2:	add    $0x10,%rbx
   286c6:	mov    %rax,-0x8(%rbx)
   286ca:	movzbl -0x1(%r13),%eax
   286cf:	mov    %rax,%r12
   286d2:	mov    (%r15,%rax,8),%rax
   286d6:	jmp    *%rax
   286d8:	endbr64
   286dc:	mov    -0x8(%rbx),%rsi
   286e0:	movzwl 0x0(%r13),%eax
   286e5:	mov    -0x10(%rbx),%rcx
   286e9:	cmp    $0xfffffff6,%esi
   286ec:	jbe    286f2 <JS_CallInternal+0x2322>
   286ee:	addl   $0x1,-0x4(%rcx)
   286f2:	shl    $0x4,%rax
   286f6:	add    -0x170(%rbp),%rax
   286fd:	mov    0x8(%rax),%rdx
   28701:	mov    (%rax),%rdi
   28704:	mov    %rsi,0x8(%rax)
   28708:	mov    %rcx,(%rax)
   2870b:	cmp    $0xfffffff6,%edx
   2870e:	jbe    28721 <JS_CallInternal+0x2351>
   28710:	mov    -0x4(%rdi),%eax
   28713:	sub    $0x1,%eax
   28716:	mov    %eax,-0x4(%rdi)
   28719:	test   %eax,%eax
   2871b:	jle    2eff5 <JS_CallInternal+0x8c25>
   28721:	movzbl 0x2(%r13),%eax
   28726:	add    $0x3,%r13
   2872a:	mov    %rax,%r12
   2872d:	mov    (%r15,%rax,8),%rax
   28731:	jmp    *%rax
   28733:	endbr64
   28737:	movzwl 0x0(%r13),%eax
   2873c:	movdqu -0x10(%rbx),%xmm0
   28741:	shl    $0x4,%rax
   28745:	add    -0x170(%rbp),%rax
   2874c:	mov    0x8(%rax),%rdx
   28750:	mov    (%rax),%rcx
   28753:	movups %xmm0,(%rax)
   28756:	cmp    $0xfffffff6,%edx
   28759:	jbe    2876c <JS_CallInternal+0x239c>
   2875b:	mov    -0x4(%rcx),%eax
   2875e:	sub    $0x1,%eax
   28761:	mov    %eax,-0x4(%rcx)
   28764:	test   %eax,%eax
   28766:	jle    2efb1 <JS_CallInternal+0x8be1>
   2876c:	movzbl 0x2(%r13),%eax
   28771:	sub    $0x10,%rbx
   28775:	add    $0x3,%r13
   28779:	mov    %rax,%r12
   2877c:	mov    (%r15,%rax,8),%rax
   28780:	jmp    *%rax
   28782:	endbr64
   28786:	movzwl 0x0(%r13),%eax
   2878b:	shl    $0x4,%rax
   2878f:	add    -0x170(%rbp),%rax
   28796:	mov    (%rax),%rdx
   28799:	mov    0x8(%rax),%rax
   2879d:	cmp    $0xfffffff6,%eax
   287a0:	jbe    287a6 <JS_CallInternal+0x23d6>
   287a2:	addl   $0x1,-0x4(%rdx)
   287a6:	mov    %rdx,(%rbx)
   287a9:	add    $0x3,%r13
   287ad:	add    $0x10,%rbx
   287b1:	mov    %rax,-0x8(%rbx)
   287b5:	movzbl -0x1(%r13),%eax
   287ba:	mov    %rax,%r12
   287bd:	mov    (%r15,%rax,8),%rax
   287c1:	jmp    *%rax
   287c3:	endbr64
   287c7:	mov    -0x10(%rbx),%rcx
   287cb:	mov    -0x20(%rbx),%rsi
   287cf:	lea    -0x10(%rbx),%r9
   287d3:	mov    %r14,%rdi
   287d6:	mov    -0x18(%rbx),%rdx
   287da:	mov    -0x160(%rbp),%rax
   287e1:	mov    %r9,-0x1f0(%rbp)
   287e8:	mov    -0x8(%rbx),%r8
   287ec:	mov    %r13,0x30(%rax)
   287f0:	call   b7520 <js_dynamic_import>
   287f5:	mov    -0x1f0(%rbp),%r9
   287fc:	mov    %r13,%r10
   287ff:	cmp    $0x6,%edx
   28802:	mov    %rdx,%r12
   28805:	je     27110 <JS_CallInternal+0xd40>
   2880b:	mov    -0x18(%rbx),%rcx
   2880f:	cmp    $0xfffffff6,%ecx
   28812:	jbe    28829 <JS_CallInternal+0x2459>
   28814:	mov    -0x20(%rbx),%rsi
   28818:	mov    -0x4(%rsi),%ebx
   2881b:	lea    -0x1(%rbx),%edx
   2881e:	mov    %edx,-0x4(%rsi)
   28821:	test   %edx,%edx
   28823:	jle    2f1bd <JS_CallInternal+0x8ded>
   28829:	mov    0x8(%r9),%rcx
   2882d:	cmp    $0xfffffff6,%ecx
   28830:	jbe    28846 <JS_CallInternal+0x2476>
   28832:	mov    (%r9),%rsi
   28835:	mov    -0x4(%rsi),%ebx
   28838:	lea    -0x1(%rbx),%edx
   2883b:	mov    %edx,-0x4(%rsi)
   2883e:	test   %edx,%edx
   28840:	jle    2f239 <JS_CallInternal+0x8e69>
   28846:	mov    %r12,-0x8(%r9)
   2884a:	mov    %r9,%rbx
   2884d:	add    $0x1,%r13
   28851:	mov    %rax,-0x10(%r9)
   28855:	movzbl -0x1(%r13),%eax
   2885a:	mov    %rax,%r12
   2885d:	mov    (%r15,%rax,8),%rax
   28861:	jmp    *%rax
   28863:	endbr64
   28867:	mov    -0x160(%rbp),%rax
   2886e:	mov    -0x10(%rbx),%rsi
   28872:	mov    %r14,%rdi
   28875:	mov    -0x8(%rbx),%rdx
   28879:	mov    %r13,0x30(%rax)
   2887d:	call   25be0 <JS_GetPrototype>
   28882:	mov    %r13,%r10
   28885:	mov    %rax,%rcx
   28888:	mov    %rdx,%r12
   2888b:	cmp    $0x6,%edx
   2888e:	je     27110 <JS_CallInternal+0xd40>
   28894:	mov    -0x8(%rbx),%rax
   28898:	cmp    $0xfffffff6,%eax
   2889b:	jbe    288b2 <JS_CallInternal+0x24e2>
   2889d:	mov    -0x10(%rbx),%rsi
   288a1:	mov    -0x4(%rsi),%edx
   288a4:	sub    $0x1,%edx
   288a7:	mov    %edx,-0x4(%rsi)
   288aa:	test   %edx,%edx
   288ac:	jle    2f101 <JS_CallInternal+0x8d31>
   288b2:	mov    %r12,-0x8(%rbx)
   288b6:	add    $0x1,%r13
   288ba:	mov    %rcx,-0x10(%rbx)
   288be:	movzbl -0x1(%r13),%eax
   288c3:	mov    %rax,%r12
   288c6:	mov    (%r15,%rax,8),%rax
   288ca:	jmp    *%rax
   288cc:	endbr64
   288d0:	mov    -0x20(%rbx),%rax
   288d4:	lea    -0x10(%rbx),%r8
   288d8:	lea    -0x20(%rbx),%r12
   288dc:	mov    -0x10(%rbx),%rbx
   288e0:	mov    %r8,-0x220(%rbp)
   288e7:	mov    %rax,-0x210(%rbp)
   288ee:	mov    0x8(%r12),%rax
   288f3:	mov    %rbx,-0x1f0(%rbp)
   288fa:	mov    0x8(%r8),%rbx
   288fe:	mov    %rax,-0x230(%rbp)
   28905:	cmp    $0xfffffff9,%ebx
   28908:	jne    2e566 <JS_CallInternal+0x8196>
   2890e:	cmp    $0xfffffff9,%eax
   28911:	jne    2e566 <JS_CallInternal+0x8196>
   28917:	mov    0x48(%r14),%rsi
   2891b:	lea    -0xb0(%rbp),%rcx
   28922:	mov    $0x12,%edx
   28927:	mov    %r14,%rdi
   2892a:	movq   $0x0,-0xb0(%rbp)
   28935:	addl   $0x1,-0x4(%rsi)
   28939:	movq   $0x0,-0xa8(%rbp)
   28944:	call   4c070 <JS_NewObjectFromShape>
   28949:	mov    -0x220(%rbp),%r8
   28950:	cmp    $0x6,%edx
   28953:	je     2e57e <JS_CallInternal+0x81ae>
   28959:	movq   -0x210(%rbp),%xmm0
   28961:	movhps -0x1f0(%rbp),%xmm0
   28968:	movups %xmm0,0x28(%rax)
   2896c:	mov    %rax,(%r12)
   28970:	mov    %r13,%r10
   28973:	mov    %r8,%rbx
   28976:	mov    %rdx,0x8(%r12)
   2897b:	cmpl   $0x6,-0x8(%r8)
   28980:	je     27110 <JS_CallInternal+0xd40>
   28986:	movzbl 0x0(%r13),%eax
   2898b:	add    $0x1,%r13
   2898f:	mov    %rax,%r12
   28992:	mov    (%r15,%rax,8),%rax
   28996:	jmp    *%rax
   28998:	endbr64
   2899c:	movzwl 0x0(%r13),%eax
   289a1:	lea    0x2(%r13),%r10
   289a5:	mov    -0x10(%rbx),%rdx
   289a9:	mov    %r14,%rdi
   289ac:	mov    -0x8(%rbx),%rcx
   289b0:	lea    -0x134(%rbp),%rsi
   289b7:	mov    %r10,-0x210(%rbp)
   289be:	mov    %ax,-0x220(%rbp)
   289c5:	mov    -0x160(%rbp),%rax
   289cc:	mov    %r10,0x30(%rax)
   289d0:	lea    -0x10(%rbx),%rax
   289d4:	mov    %rax,-0x1f0(%rbp)
   289db:	call   8f840 <build_arg_list>
   289e0:	mov    -0x210(%rbp),%r10
   289e7:	test   %rax,%rax
   289ea:	mov    %rax,%r12
   289ed:	je     27110 <JS_CallInternal+0xd40>
   289f3:	mov    -0x18(%rbx),%rax
   289f7:	mov    -0x20(%rbx),%rdi
   289fb:	mov    $0x1,%r8d
   28a01:	mov    %r10,-0x188(%rbp)
   28a08:	mov    0x170(%r14),%rdx
   28a0f:	mov    0x178(%r14),%rcx
   28a16:	mov    %rax,%rsi
   28a19:	mov    %rdi,-0x198(%rbp)
   28a20:	mov    %rax,-0x210(%rbp)
   28a27:	call   1cb40 <js_strict_eq2.isra.0>
   28a2c:	mov    -0x134(%rbp),%r11d
   28a33:	mov    -0x188(%rbp),%r10
   28a3a:	test   %eax,%eax
   28a3c:	je     2dd1a <JS_CallInternal+0x794a>
   28a42:	movzwl -0x220(%rbp),%eax
   28a49:	sub    $0x2,%eax
   28a4c:	test   %r11d,%r11d
   28a4f:	je     2e190 <JS_CallInternal+0x7dc0>
   28a55:	mov    (%r12),%rcx
   28a59:	mov    0x8(%r12),%r8
   28a5e:	sub    $0x8,%rsp
   28a62:	mov    %r11d,-0x220(%rbp)
   28a69:	xor    %esi,%esi
   28a6b:	mov    %r14,%rdi
   28a6e:	mov    %r10,-0x210(%rbp)
   28a75:	mov    $0x2,%r9d
   28a7b:	mov    $0x3,%edx
   28a80:	push   %rax
   28a81:	call   464e0 <JS_EvalObject>
   28a86:	mov    -0x210(%rbp),%r10
   28a8d:	mov    -0x220(%rbp),%r11d
   28a94:	mov    %rax,-0x130(%rbp)
   28a9b:	mov    %rdx,-0x128(%rbp)
   28aa2:	mov    %rax,-0x198(%rbp)
   28aa9:	mov    %rdx,-0x188(%rbp)
   28ab0:	pop    %rcx
   28ab1:	pop    %rsi
   28ab2:	test   %r11d,%r11d
   28ab5:	je     2d261 <JS_CallInternal+0x6e91>
   28abb:	mov    %r11d,%ecx
   28abe:	mov    %rbx,-0x210(%rbp)
   28ac5:	mov    %r12,%rbx
   28ac8:	shl    $0x4,%rcx
   28acc:	mov    %r13,-0x220(%rbp)
   28ad3:	mov    %r10,%r13
   28ad6:	mov    %r12,-0x230(%rbp)
   28add:	add    %rcx,%r12
   28ae0:	jmp    28b0d <JS_CallInternal+0x273d>
   28ae2:	nopl   0x0(%rax,%rax,1)
   28aea:	data16 cs nopw 0x0(%rax,%rax,1)
   28af5:	data16 cs nopw 0x0(%rax,%rax,1)
   28b00:	add    $0x10,%rbx
   28b04:	cmp    %rbx,%r12
   28b07:	je     2d249 <JS_CallInternal+0x6e79>
   28b0d:	mov    0x8(%rbx),%rdx
   28b11:	cmp    $0xfffffff6,%edx
   28b14:	jbe    28b00 <JS_CallInternal+0x2730>
   28b16:	mov    (%rbx),%rsi
   28b19:	mov    -0x4(%rsi),%eax
   28b1c:	sub    $0x1,%eax
   28b1f:	mov    %eax,-0x4(%rsi)
   28b22:	test   %eax,%eax
   28b24:	jg     28b00 <JS_CallInternal+0x2730>
   28b26:	mov    0x10(%r14),%rdi
   28b2a:	call   1f4a0 <__JS_FreeValueRT>
   28b2f:	jmp    28b00 <JS_CallInternal+0x2730>
   28b31:	endbr64
   28b35:	movzwl 0x0(%r13),%ecx
   28b3a:	mov    %rbx,%r12
   28b3d:	lea    0x4(%r13),%r10
   28b41:	movzwl 0x2(%r13),%edx
   28b46:	mov    $0x1,%r8d
   28b4c:	mov    %r10,-0x188(%rbp)
   28b53:	mov    %rcx,%rax
   28b56:	mov    %ecx,-0x1f0(%rbp)
   28b5c:	mov    0x178(%r14),%rcx
   28b63:	shl    $0x4,%rax
   28b67:	mov    %dx,-0x198(%rbp)
   28b6e:	mov    0x170(%r14),%rdx
   28b75:	sub    %rax,%r12
   28b78:	mov    %rax,-0x210(%rbp)
   28b7f:	mov    -0x160(%rbp),%rax
   28b86:	mov    -0x10(%r12),%rdi
   28b8b:	mov    %r10,0x30(%rax)
   28b8f:	mov    -0x8(%r12),%rax
   28b94:	mov    %rdi,-0x220(%rbp)
   28b9b:	mov    %rax,%rsi
   28b9e:	mov    %rax,-0x230(%rbp)
   28ba5:	call   1cb40 <js_strict_eq2.isra.0>
   28baa:	mov    -0x188(%rbp),%r10
   28bb1:	test   %eax,%eax
   28bb3:	je     2e037 <JS_CallInternal+0x7c67>
   28bb9:	movzwl -0x198(%rbp),%eax
   28bc0:	mov    -0x1f0(%rbp),%r9d
   28bc7:	sub    $0x2,%eax
   28bca:	test   %r9d,%r9d
   28bcd:	je     2e02a <JS_CallInternal+0x7c5a>
   28bd3:	mov    (%r12),%rcx
   28bd7:	mov    0x8(%r12),%r8
   28bdc:	sub    $0x8,%rsp
   28be0:	mov    %r10,-0x220(%rbp)
   28be7:	mov    %r14,%rdi
   28bea:	xor    %esi,%esi
   28bec:	push   %rax
   28bed:	mov    $0x2,%r9d
   28bf3:	mov    $0x3,%edx
   28bf8:	call   464e0 <JS_EvalObject>
   28bfd:	mov    -0x220(%rbp),%r10
   28c04:	mov    %rax,-0x130(%rbp)
   28c0b:	mov    %rdx,-0x128(%rbp)
   28c12:	mov    %rax,-0x198(%rbp)
   28c19:	mov    %rdx,-0x188(%rbp)
   28c20:	pop    %rdi
   28c21:	pop    %r8
   28c23:	cmpl   $0x6,-0x188(%rbp)
   28c2a:	je     27110 <JS_CallInternal+0xd40>
   28c30:	mov    -0x210(%rbp),%rcx
   28c37:	lea    -0x10(%r12),%rax
   28c3c:	mov    %r13,-0x210(%rbp)
   28c43:	mov    %rbx,%r13
   28c46:	lea    (%rcx,%r12,1),%rbx
   28c4a:	mov    %rax,%r12
   28c4d:	jmp    28c6d <JS_CallInternal+0x289d>
   28c4f:	nopw   0x0(%rax,%rax,1)
   28c55:	data16 cs nopw 0x0(%rax,%rax,1)
   28c60:	add    $0x10,%r12
   28c64:	cmp    %r12,%rbx
   28c67:	je     2d3fa <JS_CallInternal+0x702a>
   28c6d:	mov    0x8(%r12),%rdx
   28c72:	cmp    $0xfffffff6,%edx
   28c75:	jbe    28c60 <JS_CallInternal+0x2890>
   28c77:	mov    (%r12),%rcx
   28c7b:	mov    -0x4(%rcx),%eax
   28c7e:	sub    $0x1,%eax
   28c81:	mov    %eax,-0x4(%rcx)
   28c84:	test   %eax,%eax
   28c86:	jg     28c60 <JS_CallInternal+0x2890>
   28c88:	mov    0x10(%r14),%rdi
   28c8c:	mov    %rcx,%rsi
   28c8f:	call   1f4a0 <__JS_FreeValueRT>
   28c94:	jmp    28c60 <JS_CallInternal+0x2890>
   28c96:	endbr64
   28c9a:	movzbl 0x4(%r13),%eax
   28c9f:	mov    0x0(%r13),%esi
   28ca3:	lea    0x5(%r13),%r10
   28ca7:	cmp    $0x4,%al
   28ca9:	ja     2eaa1 <JS_CallInternal+0x86d1>
   28caf:	lea    0xbd5da(%rip),%rdx        # e6290 <qjsc_repl_size+0x524>
   28cb6:	movslq (%rdx,%rax,4),%rax
   28cba:	add    %rdx,%rax
   28cbd:	notrack jmp *%rax
   28cc0:	lea    0xb7119(%rip),%rsi        # dfde0 <_IO_stdin_used+0x3de0>
   28cc7:	mov    %r14,%rdi
   28cca:	xor    %eax,%eax
   28ccc:	mov    %r10,-0x1f0(%rbp)
   28cd3:	call   377a0 <JS_ThrowReferenceError>
   28cd8:	mov    -0x1f0(%rbp),%r10
   28cdf:	jmp    27110 <JS_CallInternal+0xd40>
   28ce4:	lea    0xb37dc(%rip),%rdx        # dc4c7 <_IO_stdin_used+0x4c7>
   28ceb:	test   %esi,%esi
   28ced:	jne    30874 <JS_CallInternal+0xa4a4>
   28cf3:	lea    0xb3829(%rip),%rsi        # dc523 <_IO_stdin_used+0x523>
   28cfa:	mov    %r14,%rdi
   28cfd:	xor    %eax,%eax
   28cff:	mov    %r10,-0x1f0(%rbp)
   28d06:	call   377a0 <JS_ThrowReferenceError>
   28d0b:	mov    -0x1f0(%rbp),%r10
   28d12:	jmp    27110 <JS_CallInternal+0xd40>
   28d17:	mov    0x10(%r14),%rdi
   28d1b:	mov    %esi,%edx
   28d1d:	lea    -0x80(%rbp),%rsi
   28d21:	mov    %r10,-0x1f0(%rbp)
   28d28:	call   19250 <JS_AtomGetStrRT.constprop.0>
   28d2d:	lea    0xb37d9(%rip),%rsi        # dc50d <_IO_stdin_used+0x50d>
   28d34:	mov    %r14,%rdi
   28d37:	mov    %rax,%rdx
   28d3a:	xor    %eax,%eax
   28d3c:	call   35460 <JS_ThrowSyntaxError>
   28d41:	mov    -0x1f0(%rbp),%r10
   28d48:	jmp    27110 <JS_CallInternal+0xd40>
   28d4d:	mov    %r14,%rdi
   28d50:	mov    %r10,-0x1f0(%rbp)
   28d57:	call   36c10 <JS_ThrowTypeErrorReadOnly.part.0>
   28d5c:	mov    -0x1f0(%rbp),%r10
   28d63:	jmp    27110 <JS_CallInternal+0xd40>
   28d68:	lea    0xb7099(%rip),%rsi        # dfe08 <_IO_stdin_used+0x3e08>
   28d6f:	mov    %r14,%rdi
   28d72:	xor    %eax,%eax
   28d74:	mov    %r10,-0x1f0(%rbp)
   28d7b:	call   358b0 <JS_ThrowTypeError>
   28d80:	mov    -0x1f0(%rbp),%r10
   28d87:	jmp    27110 <JS_CallInternal+0xd40>
   28d8c:	endbr64
   28d90:	mov    -0x10(%rbx),%rsi
   28d94:	mov    -0x8(%rbx),%rdx
   28d98:	mov    %r14,%rdi
   28d9b:	sub    $0x10,%rbx
   28d9f:	call   25af0 <JS_Throw>
   28da4:	mov    %r13,%r10
   28da7:	jmp    27110 <JS_CallInternal+0xd40>
   28dac:	endbr64
   28db0:	mov    -0x10(%rbx),%rcx
   28db4:	mov    -0x20(%rbx),%rsi
   28db8:	lea    -0x20(%rbx),%r9
   28dbc:	mov    %r14,%rdi
   28dbf:	mov    -0x18(%rbx),%rdx
   28dc3:	mov    -0x8(%rbx),%r8
   28dc7:	mov    %r9,-0x1f0(%rbp)
   28dce:	lea    -0x10(%rbx),%r12
   28dd2:	call   4f2f0 <JS_AddBrand>
   28dd7:	mov    -0x1f0(%rbp),%r9
   28dde:	cmp    $0xffffffff,%eax
   28de1:	je     313a8 <JS_CallInternal+0xafd8>
   28de7:	mov    0x8(%r9),%rax
   28deb:	cmp    $0xfffffff6,%eax
   28dee:	jbe    28e05 <JS_CallInternal+0x2a35>
   28df0:	mov    -0x20(%rbx),%rcx
   28df4:	mov    -0x4(%rcx),%ebx
   28df7:	lea    -0x1(%rbx),%edx
   28dfa:	mov    %edx,-0x4(%rcx)
   28dfd:	test   %edx,%edx
   28dff:	jle    2ef6d <JS_CallInternal+0x8b9d>
   28e05:	mov    0x8(%r12),%rax
   28e0a:	cmp    $0xfffffff6,%eax
   28e0d:	jbe    28e24 <JS_CallInternal+0x2a54>
   28e0f:	mov    (%r12),%rcx
   28e13:	mov    -0x4(%rcx),%ebx
   28e16:	lea    -0x1(%rbx),%edx
   28e19:	mov    %edx,-0x4(%rcx)
   28e1c:	test   %edx,%edx
   28e1e:	jle    2ef8f <JS_CallInternal+0x8bbf>
   28e24:	movzbl 0x0(%r13),%eax
   28e29:	mov    %r9,%rbx
   28e2c:	add    $0x1,%r13
   28e30:	mov    %rax,%r12
   28e33:	mov    (%r15,%rax,8),%rax
   28e37:	jmp    *%rax
   28e39:	endbr64
   28e3d:	mov    -0x10(%rbx),%rcx
   28e41:	mov    -0x20(%rbx),%rsi
   28e45:	mov    %r14,%rdi
   28e48:	mov    -0x18(%rbx),%rdx
   28e4c:	mov    -0x8(%rbx),%r8
   28e50:	call   35c60 <JS_CheckBrand>
   28e55:	cmp    $0xffffffff,%eax
   28e58:	je     313a0 <JS_CallInternal+0xafd0>
   28e5e:	test   %eax,%eax
   28e60:	je     30dca <JS_CallInternal+0xa9fa>
   28e66:	movzbl 0x0(%r13),%eax
   28e6b:	add    $0x1,%r13
   28e6f:	mov    %rax,%r12
   28e72:	mov    (%r15,%rax,8),%rax
   28e76:	jmp    *%rax
   28e78:	endbr64
   28e7c:	mov    -0x160(%rbp),%rax
   28e83:	mov    %r13,0x30(%rax)
   28e87:	cmpl   $0x3,-0x1a0(%rbp)
   28e8e:	je     30850 <JS_CallInternal+0xa480>
   28e94:	mov    -0x148(%rbp),%rax
   28e9b:	mov    -0x1b8(%rbp),%rdx
   28ea2:	mov    %r14,%rdi
   28ea5:	mov    %rax,%rsi
   28ea8:	mov    %rax,-0x1c0(%rbp)
   28eaf:	mov    %rdx,-0x1b8(%rbp)
   28eb6:	call   25be0 <JS_GetPrototype>
   28ebb:	mov    %rax,%rsi
   28ebe:	mov    %rdx,%r12
   28ec1:	cmp    $0x6,%edx
   28ec4:	je     2f5a9 <JS_CallInternal+0x91d9>
   28eca:	mov    -0x1a0(%rbp),%rdx
   28ed1:	mov    -0x1b0(%rbp),%rax
   28ed8:	push   $0x2
   28eda:	mov    %r14,%rdi
   28edd:	push   -0x178(%rbp)
   28ee3:	mov    -0x164(%rbp),%r9d
   28eea:	mov    %rdx,%r8
   28eed:	mov    %rax,%rcx
   28ef0:	mov    %r12,%rdx
   28ef3:	mov    %rsi,-0x1f0(%rbp)
   28efa:	call   9d260 <JS_CallConstructorInternal>
   28eff:	pop    %r10
   28f01:	pop    %r11
   28f03:	mov    %rax,%r8
   28f06:	mov    %rdx,%rcx
   28f09:	cmp    $0xfffffff6,%r12d
   28f0d:	jbe    28f27 <JS_CallInternal+0x2b57>
   28f0f:	mov    -0x1f0(%rbp),%rsi
   28f16:	mov    -0x4(%rsi),%eax
   28f19:	sub    $0x1,%eax
   28f1c:	mov    %eax,-0x4(%rsi)
   28f1f:	test   %eax,%eax
   28f21:	jle    2f150 <JS_CallInternal+0x8d80>
   28f27:	mov    %r13,%r10
   28f2a:	cmp    $0x6,%ecx
   28f2d:	je     27110 <JS_CallInternal+0xd40>
   28f33:	mov    %r8,(%rbx)
   28f36:	add    $0x1,%r13
   28f3a:	add    $0x10,%rbx
   28f3e:	mov    %rcx,-0x8(%rbx)
   28f42:	movzbl -0x1(%r13),%eax
   28f47:	mov    %rax,%r12
   28f4a:	mov    (%r15,%rax,8),%rax
   28f4e:	jmp    *%rax
   28f50:	endbr64
   28f54:	cmpl   $0x3,-0x1a0(%rbp)
   28f5b:	je     30850 <JS_CallInternal+0xa480>
   28f61:	movzbl 0x0(%r13),%eax
   28f66:	add    $0x1,%r13
   28f6a:	mov    %rax,%r12
   28f6d:	mov    (%r15,%rax,8),%rax
   28f71:	jmp    *%rax
   28f73:	endbr64
   28f77:	mov    -0x8(%rbx),%rax
   28f7b:	cmp    $0xffffffff,%eax
   28f7e:	je     2df8f <JS_CallInternal+0x7bbf>
   28f84:	cmp    $0x3,%eax
   28f87:	jne    30d35 <JS_CallInternal+0xa965>
   28f8d:	movq   $0x1,(%rbx)
   28f94:	movq   $0x1,0x8(%rbx)
   28f9c:	movzbl 0x0(%r13),%eax
   28fa1:	add    $0x10,%rbx
   28fa5:	add    $0x1,%r13
   28fa9:	mov    %rax,%r12
   28fac:	mov    (%r15,%rax,8),%rax
   28fb0:	jmp    *%rax
   28fb2:	endbr64
   28fb6:	movq   $0x3,-0x188(%rbp)
   28fc1:	movq   $0x0,-0x198(%rbp)
   28fcc:	jmp    26efc <JS_CallInternal+0xb2c>
   28fd1:	endbr64
   28fd5:	lea    0x1(%r13),%r10
   28fd9:	cmpb   $0x6,0x0(%r13)
   28fde:	ja     1263a <JS_CallInternal.cold+0x3e>
   28fe4:	movzbl 0x0(%r13),%eax
   28fe9:	lea    0xbd2b4(%rip),%rdx        # e62a4 <qjsc_repl_size+0x538>
   28ff0:	movslq (%rdx,%rax,4),%rax
   28ff4:	add    %rdx,%rax
   28ff7:	notrack jmp *%rax
   28ffa:	xor    %esi,%esi
   28ffc:	mov    $0x1,%ecx
   29001:	mov    $0x2,%edx
   29006:	mov    %r14,%rdi
   29009:	mov    %r10,-0x1f0(%rbp)
   29010:	lea    0x10(%rbx),%rbx
   29014:	call   4d130 <JS_NewObjectProtoClass>
   29019:	mov    -0x1f0(%rbp),%r10
   29020:	mov    %rdx,-0x8(%rbx)
   29024:	cmpl   $0x6,-0x8(%rbx)
   29028:	mov    %rax,-0x10(%rbx)
   2902c:	je     27110 <JS_CallInternal+0xd40>
   29032:	movzbl 0x1(%r13),%eax
   29037:	add    $0x2,%r13
   2903b:	mov    %rax,%r12
   2903e:	mov    (%r15,%rax,8),%rax
   29042:	jmp    *%rax
   29044:	mov    -0x1e0(%rbp),%rax
   2904b:	mov    0x38(%rax),%rax
   2904f:	test   %rax,%rax
   29052:	je     30f71 <JS_CallInternal+0xaba1>
   29058:	addl   $0x1,-0x4(%rax)
   2905c:	add    $0x10,%rbx
   29060:	mov    %rax,-0x10(%rbx)
   29064:	movq   $0xffffffffffffffff,-0x8(%rbx)
   2906c:	jmp    29032 <JS_CallInternal+0x2c62>
   2906e:	lea    0x10(%rbx),%rax
   29072:	cmpl   $0xfffffff6,-0x1a0(%rbp)
   29079:	jbe    29086 <JS_CallInternal+0x2cb6>
   2907b:	mov    -0x1b0(%rbp),%rcx
   29082:	addl   $0x1,-0x4(%rcx)
   29086:	mov    -0x1b0(%rbp),%rcx
   2908d:	mov    %rcx,(%rbx)
   29090:	mov    -0x1a0(%rbp),%rcx
   29097:	mov    %rcx,0x8(%rbx)
   2909b:	mov    %rax,%rbx
   2909e:	jmp    29032 <JS_CallInternal+0x2c62>
   290a0:	xor    %esi,%esi
   290a2:	mov    %r14,%rdi
   290a5:	lea    0x10(%rbx),%r12
   290a9:	call   26280 <JS_GetScriptOrModuleName>
   290ae:	mov    %eax,%edx
   290b0:	test   %edx,%edx
   290b2:	je     304b8 <JS_CallInternal+0xa0e8>
   290b8:	mov    0x1b8(%r14),%rax
   290bf:	lea    0x1b0(%r14),%rcx
   290c6:	cmp    %rcx,%rax
   290c9:	jne    290dd <JS_CallInternal+0x2d0d>
   290cb:	jmp    30481 <JS_CallInternal+0xa0b1>
   290d0:	mov    0x8(%rax),%rax
   290d4:	cmp    %rcx,%rax
   290d7:	je     307f0 <JS_CallInternal+0xa420>
   290dd:	cmp    -0x8(%rax),%edx
   290e0:	jne    290d0 <JS_CallInternal+0x2d00>
   290e2:	sub    $0x18,%rax
   290e6:	cmp    $0xf2,%edx
   290ec:	jg     307fe <JS_CallInternal+0xa42e>
   290f2:	mov    %rax,%rsi
   290f5:	mov    %r14,%rdi
   290f8:	mov    %r10,-0x1f0(%rbp)
   290ff:	call   26350 <JS_GetImportMeta>
   29104:	mov    -0x1f0(%rbp),%r10
   2910b:	cmp    $0x6,%edx
   2910e:	mov    %rax,(%rbx)
   29111:	mov    %rdx,0x8(%rbx)
   29115:	mov    %r12,%rbx
   29118:	jne    29032 <JS_CallInternal+0x2c62>
   2911e:	mov    %r12,%rbx
   29121:	jmp    27110 <JS_CallInternal+0xd40>
   29126:	mov    -0x150(%rbp),%rax
   2912d:	mov    -0x160(%rbp),%rcx
   29134:	mov    %r14,%rdi
   29137:	mov    %r10,-0x1f0(%rbp)
   2913e:	mov    -0x178(%rbp),%rdx
   29145:	lea    0x10(%rbx),%rbx
   29149:	movzwl 0x38(%rax),%r8d
   2914e:	mov    -0x164(%rbp),%eax
   29154:	cmp    %eax,%r8d
   29157:	mov    %eax,%esi
   29159:	cmovg  %eax,%r8d
   2915d:	call   4c490 <js_build_mapped_arguments>
   29162:	mov    -0x1f0(%rbp),%r10
   29169:	mov    %rdx,-0x8(%rbx)
   2916d:	cmpl   $0x6,-0x8(%rbx)
   29171:	mov    %rax,-0x10(%rbx)
   29175:	jne    29032 <JS_CallInternal+0x2c62>
   2917b:	jmp    27110 <JS_CallInternal+0xd40>
   29180:	lea    0x10(%rbx),%rax
   29184:	mov    0x158(%r14),%rdx
   2918b:	movq   $0x0,-0xa8(%rbp)
   29196:	mov    %rax,-0x1f0(%rbp)
   2919d:	mov    -0x164(%rbp),%eax
   291a3:	mov    %rax,-0xb0(%rbp)
   291aa:	mov    0x150(%r14),%rax
   291b1:	cmp    $0xfffffff6,%edx
   291b4:	jbe    291ba <JS_CallInternal+0x2dea>
   291b6:	addl   $0x1,-0x4(%rax)
   291ba:	mov    %rax,-0xa0(%rbp)
   291c1:	mov    0x160(%r14),%rax
   291c8:	cmpl   $0xfffffff6,0x168(%r14)
   291d0:	mov    %rdx,-0x98(%rbp)
   291d7:	mov    %rax,-0x90(%rbp)
   291de:	jbe    291e4 <JS_CallInternal+0x2e14>
   291e0:	addl   $0x2,-0x4(%rax)
   291e4:	mov    0x38(%r14),%rsi
   291e8:	lea    -0xb0(%rbp),%rcx
   291ef:	mov    $0x8,%edx
   291f4:	mov    %r14,%rdi
   291f7:	mov    %r10,-0x210(%rbp)
   291fe:	addl   $0x1,-0x4(%rsi)
   29202:	mov    %rax,-0x88(%rbp)
   29209:	call   4c070 <JS_NewObjectFromShape>
   2920e:	mov    -0x210(%rbp),%r10
   29215:	cmp    $0x6,%edx
   29218:	mov    %rax,%rcx
   2921b:	mov    %rdx,%r12
   2921e:	je     3110c <JS_CallInternal+0xad3c>
   29224:	mov    -0x164(%rbp),%eax
   2922a:	test   %eax,%eax
   2922c:	jg     30899 <JS_CallInternal+0xa4c9>
   29232:	movq   $0x0,0x30(%rcx)
   2923a:	mov    %eax,0x38(%rcx)
   2923d:	mov    %rcx,(%rbx)
   29240:	mov    %rdx,0x8(%rbx)
   29244:	mov    -0x1f0(%rbp),%rbx
   2924b:	jmp    29032 <JS_CallInternal+0x2c62>
   29250:	mov    -0x160(%rbp),%rsi
   29257:	lea    0x10(%rbx),%rcx
   2925b:	mov    0x10(%rsi),%rdx
   2925f:	mov    0x8(%rsi),%rax
   29263:	cmp    $0xfffffff6,%edx
   29266:	jbe    2926c <JS_CallInternal+0x2e9c>
   29268:	addl   $0x1,-0x4(%rax)
   2926c:	mov    %rax,(%rbx)
   2926f:	mov    %rdx,0x8(%rbx)
   29273:	mov    %rcx,%rbx
   29276:	jmp    29032 <JS_CallInternal+0x2c62>
   2927b:	endbr64
   2927f:	mov    -0x28(%rbx),%rdx
   29283:	mov    -0x30(%rbx),%rcx
   29287:	mov    -0x20(%rbx),%rax
   2928b:	mov    -0x18(%rbx),%rsi
   2928f:	cmp    $0xffffffff,%edx
   29292:	jne    292e8 <JS_CallInternal+0x2f18>
   29294:	cmpw   $0x1a,0x12(%rcx)
   29299:	jne    292e8 <JS_CallInternal+0x2f18>
   2929b:	test   %esi,%esi
   2929d:	jne    2dd94 <JS_CallInternal+0x79c4>
   292a3:	cmp    0x38(%rcx),%eax
   292a6:	jae    29317 <JS_CallInternal+0x2f47>
   292a8:	mov    -0x8(%rbx),%r9d
   292ac:	test   %r9d,%r9d
   292af:	jne    29317 <JS_CallInternal+0x2f47>
   292b1:	mov    -0x10(%rbx),%rdi
   292b5:	mov    0x30(%rcx),%rsi
   292b9:	mov    %eax,%eax
   292bb:	mov    %edi,(%rsi,%rax,4)
   292be:	mov    -0x4(%rcx),%eax
   292c1:	sub    $0x1,%eax
   292c4:	mov    %eax,-0x4(%rcx)
   292c7:	test   %eax,%eax
   292c9:	jle    31400 <JS_CallInternal+0xb030>
   292cf:	movzbl 0x0(%r13),%eax
   292d4:	sub    $0x30,%rbx
   292d8:	add    $0x1,%r13
   292dc:	mov    %rax,%r12
   292df:	mov    (%r15,%rax,8),%rax
   292e3:	jmp    *%rax
   292e5:	nopl   (%rax)
   292e8:	mov    -0x150(%rbp),%rdi
   292ef:	mov    $0x46,%edx
   292f4:	mov    %r13,%rsi
   292f7:	call   14d90 <typed_deopt>
   292fc:	cmpl   $0xffffffff,-0x28(%rbx)
   29300:	jne    2d44e <JS_CallInternal+0x707e>
   29306:	mov    -0x18(%rbx),%r11d
   2930a:	test   %r11d,%r11d
   2930d:	jne    2dd94 <JS_CallInternal+0x79c4>
   29313:	mov    -0x20(%rbx),%rax
   29317:	mov    -0x30(%rbx),%rdx
   2931b:	cmpw   $0x2,0x12(%rdx)
   29320:	jne    2d444 <JS_CallInternal+0x7074>
   29326:	mov    0x38(%rdx),%ecx
   29329:	cmp    %ecx,%eax
   2932b:	jae    2e3c5 <JS_CallInternal+0x7ff5>
   29331:	mov    %eax,%eax
   29333:	movdqu -0x10(%rbx),%xmm0
   29338:	shl    $0x4,%rax
   2933c:	add    0x30(%rdx),%rax
   29340:	mov    0x8(%rax),%rdx
   29344:	mov    (%rax),%rcx
   29347:	movups %xmm0,(%rax)
   2934a:	cmp    $0xfffffff6,%edx
   2934d:	jbe    29360 <JS_CallInternal+0x2f90>
   2934f:	mov    -0x4(%rcx),%eax
   29352:	sub    $0x1,%eax
   29355:	mov    %eax,-0x4(%rcx)
   29358:	test   %eax,%eax
   2935a:	jle    2e3b4 <JS_CallInternal+0x7fe4>
   29360:	mov    -0x28(%rbx),%rax
   29364:	sub    $0x30,%rbx
   29368:	cmp    $0xfffffff6,%eax
   2936b:	jbe    29381 <JS_CallInternal+0x2fb1>
   2936d:	mov    (%rbx),%rcx
   29370:	mov    -0x4(%rcx),%esi
   29373:	lea    -0x1(%rsi),%edx
   29376:	mov    %edx,-0x4(%rcx)
   29379:	test   %edx,%edx
   2937b:	jle    2e3a0 <JS_CallInternal+0x7fd0>
   29381:	movzbl 0x0(%r13),%eax
   29386:	add    $0x1,%r13
   2938a:	mov    %rax,%r12
   2938d:	mov    (%r15,%rax,8),%rax
   29391:	jmp    *%rax
   29393:	endbr64
   29397:	mov    -0x28(%rbx),%rdx
   2939b:	mov    -0x30(%rbx),%rcx
   2939f:	mov    -0x20(%rbx),%rax
   293a3:	mov    -0x18(%rbx),%rsi
   293a7:	cmp    $0xffffffff,%edx
   293aa:	jne    292e8 <JS_CallInternal+0x2f18>
   293b0:	cmpw   $0x17,0x12(%rcx)
   293b5:	jne    292e8 <JS_CallInternal+0x2f18>
   293bb:	test   %esi,%esi
   293bd:	jne    2dd94 <JS_CallInternal+0x79c4>
   293c3:	cmp    0x38(%rcx),%eax
   293c6:	jae    29317 <JS_CallInternal+0x2f47>
   293cc:	mov    -0x8(%rbx),%r10d
   293d0:	test   %r10d,%r10d
   293d3:	jne    29317 <JS_CallInternal+0x2f47>
   293d9:	mov    -0x10(%rbx),%rdi
   293dd:	mov    0x30(%rcx),%rsi
   293e1:	mov    %eax,%eax
   293e3:	mov    %dil,(%rsi,%rax,1)
   293e7:	mov    -0x4(%rcx),%eax
   293ea:	sub    $0x1,%eax
   293ed:	mov    %eax,-0x4(%rcx)
   293f0:	test   %eax,%eax
   293f2:	jle    3169a <JS_CallInternal+0xb2ca>
   293f8:	movzbl 0x0(%r13),%eax
   293fd:	sub    $0x30,%rbx
   29401:	add    $0x1,%r13
   29405:	mov    %rax,%r12
   29408:	mov    (%r15,%rax,8),%rax
   2940c:	jmp    *%rax
   2940e:	xchg   %ax,%ax
   29410:	endbr64
   29414:	mov    -0x160(%rbp),%rax
   2941b:	mov    -0x10(%rbx),%rsi
   2941f:	mov    %r14,%rdi
   29422:	mov    -0x8(%rbx),%rdx
   29426:	mov    %r13,0x30(%rax)
   2942a:	lea    -0x10(%rbx),%rax
   2942e:	mov    %rax,-0x220(%rbp)
   29435:	call   48870 <JS_ValueToAtom>
   2943a:	mov    %eax,%r12d
   2943d:	test   %r12d,%r12d
   29440:	je     2ff21 <JS_CallInternal+0x9b51>
   29446:	sub    $0x8,%rsp
   2944a:	lea    -0x30(%rbx),%r11
   2944e:	lea    -0x20(%rbx),%rax
   29452:	mov    -0x30(%rbx),%r8
   29456:	mov    -0x28(%rbx),%r9
   2945a:	mov    -0x20(%rbx),%rsi
   2945e:	mov    %r12d,%ecx
   29461:	mov    %r14,%rdi
   29464:	mov    %r11,-0x200(%rbp)
   2946b:	mov    -0x18(%rbx),%rdx
   2946f:	mov    %rax,-0x1f0(%rbp)
   29476:	push   $0x0
   29478:	call   31850 <JS_GetPropertyInternal>
   2947d:	cmp    $0xf2,%r12d
   29484:	mov    -0x200(%rbp),%r11
   2948b:	mov    %rax,-0x230(%rbp)
   29492:	mov    %rdx,-0x210(%rbp)
   29499:	pop    %rax
   2949a:	pop    %rdx
   2949b:	jg     2e301 <JS_CallInternal+0x7f31>
   294a1:	mov    %r13,%r10
   294a4:	cmpl   $0x6,-0x210(%rbp)
   294ab:	je     27110 <JS_CallInternal+0xd40>
   294b1:	mov    -0x220(%rbp),%rcx
   294b8:	mov    0x8(%rcx),%rax
   294bc:	cmp    $0xfffffff6,%eax
   294bf:	jbe    294d5 <JS_CallInternal+0x3105>
   294c1:	mov    (%rcx),%rcx
   294c4:	mov    -0x4(%rcx),%esi
   294c7:	lea    -0x1(%rsi),%edx
   294ca:	mov    %edx,-0x4(%rcx)
   294cd:	test   %edx,%edx
   294cf:	jle    2fdc8 <JS_CallInternal+0x99f8>
   294d5:	mov    -0x1f0(%rbp),%rcx
   294dc:	mov    0x8(%rcx),%rax
   294e0:	cmp    $0xfffffff6,%eax
   294e3:	jbe    294f9 <JS_CallInternal+0x3129>
   294e5:	mov    (%rcx),%rcx
   294e8:	mov    -0x4(%rcx),%edx
   294eb:	sub    $0x1,%edx
   294ee:	mov    %edx,-0x4(%rcx)
   294f1:	test   %edx,%edx
   294f3:	jle    2ff29 <JS_CallInternal+0x9b59>
   294f9:	mov    0x8(%r11),%rax
   294fd:	cmp    $0xfffffff6,%eax
   29500:	jbe    29516 <JS_CallInternal+0x3146>
   29502:	mov    (%r11),%rcx
   29505:	mov    -0x4(%rcx),%esi
   29508:	lea    -0x1(%rsi),%edx
   2950b:	mov    %edx,-0x4(%rcx)
   2950e:	test   %edx,%edx
   29510:	jle    2ff4b <JS_CallInternal+0x9b7b>
   29516:	mov    -0x230(%rbp),%rax
   2951d:	add    $0x1,%r13
   29521:	mov    %rax,-0x30(%rbx)
   29525:	mov    -0x210(%rbp),%rax
   2952c:	mov    %rax,-0x28(%rbx)
   29530:	movzbl -0x1(%r13),%eax
   29535:	mov    -0x1f0(%rbp),%rbx
   2953c:	mov    %rax,%r12
   2953f:	mov    (%r15,%rax,8),%rax
   29543:	jmp    *%rax
   29545:	endbr64
   29549:	mov    0x58(%r14),%rax
   2954d:	mov    $0x1,%ecx
   29552:	mov    %r14,%rdi
   29555:	mov    0x10(%rax),%rsi
   29559:	mov    0x18(%rax),%rdx
   2955d:	call   4d130 <JS_NewObjectProtoClass>
   29562:	mov    %rax,(%rbx)
   29565:	mov    %rdx,0x8(%rbx)
   29569:	cmpl   $0x6,0x8(%rbx)
   2956d:	je     2f5b1 <JS_CallInternal+0x91e1>
   29573:	movzbl 0x0(%r13),%eax
   29578:	add    $0x10,%rbx
   2957c:	add    $0x1,%r13
   29580:	mov    %rax,%r12
   29583:	mov    (%r15,%rax,8),%rax
   29587:	jmp    *%rax
   29589:	endbr64
   2958d:	movq   $0x1,(%rbx)
   29594:	add    $0x1,%r13
   29598:	add    $0x10,%rbx
   2959c:	movq   $0x1,-0x8(%rbx)
   295a4:	movzbl -0x1(%r13),%eax
   295a9:	mov    %rax,%r12
   295ac:	mov    (%r15,%rax,8),%rax
   295b0:	jmp    *%rax
   295b2:	endbr64
   295b6:	movq   $0x0,(%rbx)
   295bd:	add    $0x1,%r13
   295c1:	add    $0x10,%rbx
   295c5:	movq   $0x1,-0x8(%rbx)
   295cd:	movzbl -0x1(%r13),%eax
   295d2:	mov    %rax,%r12
   295d5:	mov    (%r15,%rax,8),%rax
   295d9:	jmp    *%rax
   295db:	endbr64
   295df:	mov    -0x150(%rbp),%rax
   295e6:	testb  $0x1,0x10(%rax)
   295ea:	jne    295f9 <JS_CallInternal+0x3229>
   295ec:	cmpl   $0xffffffff,-0x1a8(%rbp)
   295f3:	jne    305cc <JS_CallInternal+0xa1fc>
   295f9:	cmpl   $0xfffffff6,-0x1a8(%rbp)
   29600:	jbe    2960d <JS_CallInternal+0x323d>
   29602:	mov    -0x1d0(%rbp),%rax
   29609:	addl   $0x1,-0x4(%rax)
   2960d:	mov    -0x1a8(%rbp),%rax
   29614:	mov    -0x1d0(%rbp),%rdx
   2961b:	mov    %rdx,(%rbx)
   2961e:	add    $0x1,%r13
   29622:	add    $0x10,%rbx
   29626:	mov    %rax,-0x8(%rbx)
   2962a:	movzbl -0x1(%r13),%eax
   2962f:	mov    %rax,%r12
   29632:	mov    (%r15,%rax,8),%rax
   29636:	jmp    *%rax
   29638:	endbr64
   2963c:	movq   $0x0,(%rbx)
   29643:	add    $0x1,%r13
   29647:	add    $0x10,%rbx
   2964b:	movq   $0x2,-0x8(%rbx)
   29653:	movzbl -0x1(%r13),%eax
   29658:	mov    %rax,%r12
   2965b:	mov    (%r15,%rax,8),%rax
   2965f:	jmp    *%rax
   29661:	endbr64
   29665:	movq   $0x0,(%rbx)
   2966c:	add    $0x1,%r13
   29670:	add    $0x10,%rbx
   29674:	movq   $0x3,-0x8(%rbx)
   2967c:	movzbl -0x1(%r13),%eax
   29681:	mov    %rax,%r12
   29684:	mov    (%r15,%rax,8),%rax
   29688:	jmp    *%rax
   2968a:	endbr64
   2968e:	mov    0x0(%r13),%esi
   29692:	xor    %edx,%edx
   29694:	mov    %r14,%rdi
   29697:	add    $0x10,%rbx
   2969b:	add    $0x5,%r13
   2969f:	call   3d440 <__JS_AtomToValue>
   296a4:	mov    %rax,-0x10(%rbx)
   296a8:	mov    %rdx,-0x8(%rbx)
   296ac:	movzbl -0x1(%r13),%eax
   296b1:	mov    %rax,%r12
   296b4:	mov    (%r15,%rax,8),%rax
   296b8:	jmp    *%rax
   296ba:	endbr64
   296be:	mov    $0x1,%edx
   296c3:	mov    %r14,%rdi
   296c6:	add    $0x10,%rbx
   296ca:	add    $0x1,%r13
   296ce:	mov    $0x2f,%esi
   296d3:	call   3d440 <__JS_AtomToValue>
   296d8:	mov    %rax,-0x10(%rbx)
   296dc:	mov    %rdx,-0x8(%rbx)
   296e0:	movzbl -0x1(%r13),%eax
   296e5:	mov    %rax,%r12
   296e8:	mov    (%r15,%rax,8),%rax
   296ec:	jmp    *%rax
   296ee:	endbr64
   296f2:	movzbl 0x0(%r13),%eax
   296f7:	mov    -0x150(%rbp),%rcx
   296fe:	lea    0x1(%r13),%r10
   29702:	shl    $0x4,%rax
   29706:	add    0x50(%rcx),%rax
   2970a:	mov    (%rax),%rdx
   2970d:	mov    0x8(%rax),%rax
   29711:	cmp    $0xfffffff6,%eax
   29714:	jbe    2971a <JS_CallInternal+0x334a>
   29716:	addl   $0x1,-0x4(%rdx)
   2971a:	xchg   %rax,%rdx
   2971c:	mov    -0x160(%rbp),%r8
   29723:	xor    %r9d,%r9d
   29726:	mov    %r14,%rdi
   29729:	mov    -0x190(%rbp),%rcx
   29730:	mov    %rax,%rsi
   29733:	mov    %r10,-0x1f0(%rbp)
   2973a:	call   50ee0 <js_closure>
   2973f:	mov    -0x1f0(%rbp),%r10
   29746:	mov    %rdx,0x8(%rbx)
   2974a:	cmpl   $0x6,0x8(%rbx)
   2974e:	mov    %rax,(%rbx)
   29751:	je     2f6f5 <JS_CallInternal+0x9325>
   29757:	movzbl 0x1(%r13),%eax
   2975c:	add    $0x10,%rbx
   29760:	add    $0x2,%r13
   29764:	mov    %rax,%r12
   29767:	mov    (%r15,%rax,8),%rax
   2976b:	jmp    *%rax
   2976d:	endbr64
   29771:	mov    -0x150(%rbp),%rcx
   29778:	movzbl 0x0(%r13),%eax
   2977d:	shl    $0x4,%rax
   29781:	add    0x50(%rcx),%rax
   29785:	lea    0x10(%rbx),%rcx
   29789:	mov    (%rax),%rdx
   2978c:	mov    0x8(%rax),%rax
   29790:	cmp    $0xfffffff6,%eax
   29793:	jbe    29799 <JS_CallInternal+0x33c9>
   29795:	addl   $0x1,-0x4(%rdx)
   29799:	mov    %rdx,(%rbx)
   2979c:	add    $0x2,%r13
   297a0:	mov    %rax,0x8(%rbx)
   297a4:	movzbl -0x1(%r13),%eax
   297a9:	mov    %rcx,%rbx
   297ac:	mov    %rax,%r12
   297af:	mov    (%r15,%rax,8),%rax
   297b3:	jmp    *%rax
   297b5:	endbr64
   297b9:	mov    -0x8(%rbx),%rcx
   297bd:	mov    -0x18(%rbx),%rsi
   297c1:	mov    -0x20(%rbx),%rdx
   297c5:	mov    -0x10(%rbx),%rax
   297c9:	mov    %ecx,%edi
   297cb:	or     %esi,%edi
   297cd:	jne    2f785 <JS_CallInternal+0x93b5>
   297d3:	cmp    %eax,%edx
   297d5:	movq   $0x1,-0x18(%rbx)
   297dd:	setg   %al
   297e0:	sub    $0x10,%rbx
   297e4:	movzbl %al,%eax
   297e7:	mov    %rax,-0x10(%rbx)
   297eb:	movzbl 0x0(%r13),%eax
   297f0:	add    $0x1,%r13
   297f4:	mov    %rax,%r12
   297f7:	mov    (%r15,%rax,8),%rax
   297fb:	jmp    *%rax
   297fd:	endbr64
   29801:	mov    -0x8(%rbx),%rcx
   29805:	mov    -0x18(%rbx),%rsi
   29809:	mov    -0x20(%rbx),%rax
   2980d:	mov    -0x10(%rbx),%rdx
   29811:	mov    %ecx,%edi
   29813:	or     %esi,%edi
   29815:	jne    2fa78 <JS_CallInternal+0x96a8>
   2981b:	cmp    %edx,%eax
   2981d:	movq   $0x1,-0x18(%rbx)
   29825:	setle  %al
   29828:	sub    $0x10,%rbx
   2982c:	movzbl %al,%eax
   2982f:	mov    %rax,-0x10(%rbx)
   29833:	movzbl 0x0(%r13),%eax
   29838:	add    $0x1,%r13
   2983c:	mov    %rax,%r12
   2983f:	mov    (%r15,%rax,8),%rax
   29843:	jmp    *%rax
   29845:	endbr64
   29849:	movdqu -0x20(%rbx),%xmm1
   2984e:	movdqu -0x10(%rbx),%xmm0
   29853:	add    $0x1,%r13
   29857:	movups %xmm1,-0x10(%rbx)
   2985b:	movdqu -0x30(%rbx),%xmm1
   29860:	movups %xmm0,-0x30(%rbx)
   29864:	movups %xmm1,-0x20(%rbx)
   29868:	movzbl -0x1(%r13),%eax
   2986d:	mov    %rax,%r12
   29870:	mov    (%r15,%rax,8),%rax
   29874:	jmp    *%rax
   29876:	endbr64
   2987a:	mov    -0x18(%rbx),%rax
   2987e:	lea    -0x20(%rbx),%r12
   29882:	mov    -0x20(%rbx),%rcx
   29886:	cmp    $0xfffffff6,%eax
   29889:	jbe    2989c <JS_CallInternal+0x34cc>
   2988b:	mov    -0x4(%rcx),%esi
   2988e:	lea    -0x1(%rsi),%edx
   29891:	mov    %edx,-0x4(%rcx)
   29894:	test   %edx,%edx
   29896:	jle    2ecdf <JS_CallInternal+0x890f>
   2989c:	lea    -0x30(%rbx),%r11
   298a0:	cmpl   $0x3,-0x28(%rbx)
   298a4:	je     298f7 <JS_CallInternal+0x3527>
   298a6:	mov    -0x160(%rbp),%rax
   298ad:	mov    0x8(%r11),%rdx
   298b1:	xor    %ecx,%ecx
   298b3:	mov    %r14,%rdi
   298b6:	mov    -0x30(%rbx),%rsi
   298ba:	mov    %r11,-0x1f0(%rbp)
   298c1:	mov    %r13,0x30(%rax)
   298c5:	call   96e90 <JS_IteratorClose>
   298ca:	mov    -0x1f0(%rbp),%r11
   298d1:	test   %eax,%eax
   298d3:	jne    3153f <JS_CallInternal+0xb16f>
   298d9:	mov    0x8(%r11),%rax
   298dd:	cmp    $0xfffffff6,%eax
   298e0:	jbe    298f7 <JS_CallInternal+0x3527>
   298e2:	mov    -0x30(%rbx),%rcx
   298e6:	mov    -0x4(%rcx),%ebx
   298e9:	lea    -0x1(%rbx),%edx
   298ec:	mov    %edx,-0x4(%rcx)
   298ef:	test   %edx,%edx
   298f1:	jle    305aa <JS_CallInternal+0xa1da>
   298f7:	movzbl 0x0(%r13),%eax
   298fc:	mov    %r11,%rbx
   298ff:	add    $0x1,%r13
   29903:	mov    %rax,%r12
   29906:	mov    (%r15,%rax,8),%rax
   2990a:	jmp    *%rax
   2990c:	endbr64
   29910:	mov    -0x160(%rbp),%rax
   29917:	mov    -0x8(%rbx),%r12
   2991b:	mov    %r13,0x30(%rax)
   2991f:	mov    -0x10(%rbx),%rax
   29923:	cmp    $0xffffffff,%r12d
   29927:	jne    31017 <JS_CallInternal+0xac47>
   2992d:	lea    -0x134(%rbp),%rcx
   29934:	mov    %r12,%rdx
   29937:	mov    %rax,%rsi
   2993a:	mov    %r14,%rdi
   2993d:	mov    %rax,-0x1f0(%rbp)
   29944:	call   890a0 <JS_IteratorGetCompleteValue>
   29949:	mov    %rax,%rcx
   2994c:	mov    %rdx,%rax
   2994f:	cmp    $0x6,%edx
   29952:	je     2f356 <JS_CallInternal+0x8f86>
   29958:	mov    -0x1f0(%rbp),%rsi
   2995f:	mov    -0x4(%rsi),%edx
   29962:	sub    $0x1,%edx
   29965:	mov    %edx,-0x4(%rsi)
   29968:	test   %edx,%edx
   2996a:	jle    2fd30 <JS_CallInternal+0x9960>
   29970:	mov    -0x134(%rbp),%r9d
   29977:	mov    %rax,-0x8(%rbx)
   2997b:	xor    %eax,%eax
   2997d:	movq   $0x0,-0x20(%rbx)
   29985:	test   %r9d,%r9d
   29988:	movq   $0x5,-0x18(%rbx)
   29990:	setne  %al
   29993:	mov    %rcx,-0x10(%rbx)
   29997:	add    $0x1,%r13
   2999b:	add    $0x10,%rbx
   2999f:	mov    %rax,-0x10(%rbx)
   299a3:	movq   $0x1,-0x8(%rbx)
   299ab:	movzbl -0x1(%r13),%eax
   299b0:	mov    %rax,%r12
   299b3:	mov    (%r15,%rax,8),%rax
   299b7:	jmp    *%rax
   299b9:	endbr64
   299bd:	mov    -0x160(%rbp),%rax
   299c4:	mov    $0x1,%edx
   299c9:	mov    %rbx,%rsi
   299cc:	mov    %r14,%rdi
   299cf:	mov    %r13,0x30(%rax)
   299d3:	call   a32f0 <js_for_of_start>
   299d8:	test   %eax,%eax
   299da:	jne    30b42 <JS_CallInternal+0xa772>
   299e0:	movq   $0x0,0x10(%rbx)
   299e8:	add    $0x1,%r13
   299ec:	add    $0x20,%rbx
   299f0:	movq   $0x5,-0x8(%rbx)
   299f8:	movzbl -0x1(%r13),%eax
   299fd:	mov    %rax,%r12
   29a00:	mov    (%r15,%rax,8),%rax
   29a04:	jmp    *%rax
   29a06:	endbr64
   29a0a:	cmpl   $0xffffffff,-0x8(%rbx)
   29a0e:	jne    2fe56 <JS_CallInternal+0x9a86>
   29a14:	movzbl 0x0(%r13),%eax
   29a19:	add    $0x1,%r13
   29a1d:	mov    %rax,%r12
   29a20:	mov    (%r15,%rax,8),%rax
   29a24:	jmp    *%rax
   29a26:	endbr64
   29a2a:	mov    -0x20(%rbx),%rsi
   29a2e:	mov    -0x18(%rbx),%rdx
   29a32:	xor    %r9d,%r9d
   29a35:	mov    %r14,%rdi
   29a38:	mov    -0x160(%rbp),%rax
   29a3f:	mov    -0x30(%rbx),%rcx
   29a43:	movq   $0x0,-0x290(%rbp)
   29a4e:	movq   $0x3,-0x288(%rbp)
   29a59:	mov    -0x28(%rbx),%r8
   29a5d:	mov    %r13,0x30(%rax)
   29a61:	movq   $0x0,-0x10(%rbx)
   29a69:	movq   $0x3,-0x8(%rbx)
   29a71:	push   $0x2
   29a73:	push   $0x0
   29a75:	push   -0x288(%rbp)
   29a7b:	push   -0x290(%rbp)
   29a81:	call   263d0 <JS_CallInternal>
   29a86:	add    $0x20,%rsp
   29a8a:	cmp    $0x6,%edx
   29a8d:	je     2f290 <JS_CallInternal+0x8ec0>
   29a93:	mov    %rax,(%rbx)
   29a96:	add    $0x1,%r13
   29a9a:	add    $0x10,%rbx
   29a9e:	mov    %rdx,-0x8(%rbx)
   29aa2:	movzbl -0x1(%r13),%eax
   29aa7:	mov    %rax,%r12
   29aaa:	mov    (%r15,%rax,8),%rax
   29aae:	jmp    *%rax
   29ab0:	endbr64
   29ab4:	jmp    266c0 <JS_CallInternal+0x2f0>
   29ab9:	endbr64
   29abd:	mov    -0x160(%rbp),%rax
   29ac4:	mov    -0x18(%rbx),%r9
   29ac8:	mov    %r14,%rdi
   29acb:	mov    -0x10(%rbx),%r12
   29acf:	mov    -0x20(%rbx),%rsi
   29ad3:	mov    %r13,0x30(%rax)
   29ad7:	mov    -0x8(%rbx),%r8
   29adb:	mov    %r9,%rdx
   29ade:	mov    %r12,%rcx
   29ae1:	mov    %rsi,-0x220(%rbp)
   29ae8:	mov    %r8,-0x210(%rbp)
   29aef:	mov    %r9,-0x1f0(%rbp)
   29af6:	call   97810 <JS_IsInstanceOf>
   29afb:	test   %eax,%eax
   29afd:	js     2db61 <JS_CallInternal+0x7791>
   29b03:	mov    -0x1f0(%rbp),%r9
   29b0a:	mov    -0x210(%rbp),%r8
   29b11:	cmp    $0xfffffff6,%r9d
   29b15:	jbe    29b2f <JS_CallInternal+0x375f>
   29b17:	mov    -0x220(%rbp),%rsi
   29b1e:	mov    -0x4(%rsi),%ecx
   29b21:	lea    -0x1(%rcx),%edx
   29b24:	mov    %edx,-0x4(%rsi)
   29b27:	test   %edx,%edx
   29b29:	jle    302f3 <JS_CallInternal+0x9f23>
   29b2f:	cmp    $0xfffffff6,%r8d
   29b33:	jbe    29b4a <JS_CallInternal+0x377a>
   29b35:	mov    -0x4(%r12),%ecx
   29b3a:	lea    -0x1(%rcx),%edx
   29b3d:	mov    %edx,-0x4(%r12)
   29b42:	test   %edx,%edx
   29b44:	jle    302c0 <JS_CallInternal+0x9ef0>
   29b4a:	test   %eax,%eax
   29b4c:	movq   $0x1,-0x18(%rbx)
   29b54:	setne  %al
   29b57:	sub    $0x10,%rbx
   29b5b:	add    $0x1,%r13
   29b5f:	movzbl %al,%eax
   29b62:	mov    %rax,-0x10(%rbx)
   29b66:	movzbl -0x1(%r13),%eax
   29b6b:	mov    %rax,%r12
   29b6e:	mov    (%r15,%rax,8),%rax
   29b72:	jmp    *%rax
   29b74:	endbr64
   29b78:	mov    -0x160(%rbp),%rax
   29b7f:	mov    -0x18(%rbx),%r9
   29b83:	mov    -0x10(%rbx),%r10
   29b87:	mov    -0x8(%rbx),%r12
   29b8b:	mov    %r13,0x30(%rax)
   29b8f:	mov    -0x20(%rbx),%rax
   29b93:	mov    %rax,-0x1f0(%rbp)
   29b9a:	cmp    $0xffffffff,%r9d
   29b9e:	jne    3156e <JS_CallInternal+0xb19e>
   29ba4:	cmp    $0xffffffff,%r12d
   29ba8:	je     2df39 <JS_CallInternal+0x7b69>
   29bae:	mov    %r10,%rsi
   29bb1:	mov    %r12,%rdx
   29bb4:	mov    %r14,%rdi
   29bb7:	mov    %r9,-0x220(%rbp)
   29bbe:	mov    %r10,-0x210(%rbp)
   29bc5:	mov    %r12,-0x208(%rbp)
   29bcc:	call   48870 <JS_ValueToAtom>
   29bd1:	mov    -0x210(%rbp),%r10
   29bd8:	mov    -0x208(%rbp),%r11
   29bdf:	test   %eax,%eax
   29be1:	mov    -0x220(%rbp),%r9
   29be8:	je     302a2 <JS_CallInternal+0x9ed2>
   29bee:	mov    -0x1f0(%rbp),%rcx
   29bf5:	mov    0x18(%rcx),%rsi
   29bf9:	mov    %eax,%ecx
   29bfb:	mov    0x18(%rsi),%edx
   29bfe:	and    %edx,%ecx
   29c00:	mov    0x38(%rsi,%rcx,4),%ecx
   29c04:	test   %rcx,%rcx
   29c07:	je     309ba <JS_CallInternal+0xa5ea>
   29c0d:	lea    0x3c(,%rdx,4),%rdx
   29c15:	lea    -0x8(%rdx,%rcx,8),%rcx
   29c1a:	add    %rsi,%rcx
   29c1d:	cmp    %eax,0x4(%rcx)
   29c20:	jne    309ac <JS_CallInternal+0xa5dc>
   29c26:	mov    $0x1,%ecx
   29c2b:	cmp    $0xf2,%eax
   29c30:	jg     2e7d0 <JS_CallInternal+0x8400>
   29c36:	cmp    $0xfffffff6,%r9d
   29c3a:	jbe    29c5a <JS_CallInternal+0x388a>
   29c3c:	mov    -0x1f0(%rbp),%rdx
   29c43:	mov    -0x4(%rdx),%eax
   29c46:	mov    %eax,-0x210(%rbp)
   29c4c:	sub    $0x1,%eax
   29c4f:	mov    %eax,-0x4(%rdx)
   29c52:	test   %eax,%eax
   29c54:	jle    2ec62 <JS_CallInternal+0x8892>
   29c5a:	cmp    $0xfffffff6,%r12d
   29c5e:	jbe    29c73 <JS_CallInternal+0x38a3>
   29c60:	mov    -0x4(%r10),%eax
   29c64:	sub    $0x1,%eax
   29c67:	mov    %eax,-0x4(%r10)
   29c6b:	test   %eax,%eax
   29c6d:	jle    2ecff <JS_CallInternal+0x892f>
   29c73:	mov    %rcx,-0x20(%rbx)
   29c77:	add    $0x1,%r13
   29c7b:	sub    $0x10,%rbx
   29c7f:	movq   $0x1,-0x8(%rbx)
   29c87:	movzbl -0x1(%r13),%eax
   29c8c:	mov    %rax,%r12
   29c8f:	mov    (%r15,%rax,8),%rax
   29c93:	jmp    *%rax
   29c95:	endbr64
   29c99:	mov    -0x160(%rbp),%rax
   29ca0:	mov    -0x8(%rbx),%r12
   29ca4:	mov    %r13,0x30(%rax)
   29ca8:	mov    -0x20(%rbx),%rax
   29cac:	mov    %rax,-0x210(%rbp)
   29cb3:	mov    -0x18(%rbx),%rax
   29cb7:	mov    %rax,-0x1f0(%rbp)
   29cbe:	mov    -0x10(%rbx),%rax
   29cc2:	mov    %rax,-0x220(%rbp)
   29cc9:	cmp    $0xffffffff,%r12d
   29ccd:	jne    31189 <JS_CallInternal+0xadb9>
   29cd3:	mov    -0x210(%rbp),%rsi
   29cda:	mov    -0x1f0(%rbp),%rdx
   29ce1:	mov    %r14,%rdi
   29ce4:	call   48870 <JS_ValueToAtom>
   29ce9:	mov    %eax,%ecx
   29ceb:	test   %eax,%eax
   29ced:	je     2fade <JS_CallInternal+0x970e>
   29cf3:	mov    -0x220(%rbp),%rsi
   29cfa:	mov    %r12,%rdx
   29cfd:	mov    %r14,%rdi
   29d00:	mov    %eax,-0x230(%rbp)
   29d06:	call   72680 <JS_HasProperty>
   29d0b:	mov    -0x230(%rbp),%ecx
   29d11:	mov    %eax,%r8d
   29d14:	cmp    $0xf2,%ecx
   29d1a:	jg     2e52e <JS_CallInternal+0x815e>
   29d20:	test   %r8d,%r8d
   29d23:	js     31181 <JS_CallInternal+0xadb1>
   29d29:	cmpl   $0xfffffff6,-0x1f0(%rbp)
   29d30:	jbe    29d50 <JS_CallInternal+0x3980>
   29d32:	mov    -0x210(%rbp),%rcx
   29d39:	mov    -0x4(%rcx),%eax
   29d3c:	mov    %eax,-0x230(%rbp)
   29d42:	sub    $0x1,%eax
   29d45:	mov    %eax,-0x4(%rcx)
   29d48:	test   %eax,%eax
   29d4a:	jle    2fab8 <JS_CallInternal+0x96e8>
   29d50:	cmp    $0xfffffff6,%r12d
   29d54:	jbe    29d74 <JS_CallInternal+0x39a4>
   29d56:	mov    -0x220(%rbp),%rcx
   29d5d:	mov    -0x4(%rcx),%eax
   29d60:	mov    %eax,-0x1f0(%rbp)
   29d66:	sub    $0x1,%eax
   29d69:	mov    %eax,-0x4(%rcx)
   29d6c:	test   %eax,%eax
   29d6e:	jle    2fc3a <JS_CallInternal+0x986a>
   29d74:	xor    %eax,%eax
   29d76:	test   %r8d,%r8d
   29d79:	movq   $0x1,-0x18(%rbx)
   29d81:	setne  %al
   29d84:	sub    $0x10,%rbx
   29d88:	add    $0x1,%r13
   29d8c:	mov    %rax,-0x10(%rbx)
   29d90:	movzbl -0x1(%r13),%eax
   29d95:	mov    %rax,%r12
   29d98:	mov    (%r15,%rax,8),%rax
   29d9c:	jmp    *%rax
   29d9e:	endbr64
   29da2:	mov    -0x8(%rbx),%r8
   29da6:	mov    -0x10(%rbx),%rsi
   29daa:	mov    %r14,%rdi
   29dad:	mov    %r8,%rdx
   29db0:	call   25e60 <js_operator_typeof>
   29db5:	mov    %eax,%r12d
   29db8:	cmp    $0xfffffff6,%r8d
   29dbc:	jbe    29dcf <JS_CallInternal+0x39ff>
   29dbe:	mov    -0x4(%rsi),%eax
   29dc1:	sub    $0x1,%eax
   29dc4:	mov    %eax,-0x4(%rsi)
   29dc7:	test   %eax,%eax
   29dc9:	jle    2ede8 <JS_CallInternal+0x8a18>
   29dcf:	mov    %r12d,%esi
   29dd2:	mov    $0x1,%edx
   29dd7:	mov    %r14,%rdi
   29dda:	add    $0x1,%r13
   29dde:	call   3d440 <__JS_AtomToValue>
   29de3:	mov    %rax,-0x10(%rbx)
   29de7:	mov    %rdx,-0x8(%rbx)
   29deb:	movzbl -0x1(%r13),%eax
   29df0:	mov    %rax,%r12
   29df3:	mov    (%r15,%rax,8),%rax
   29df7:	jmp    *%rax
   29df9:	endbr64
   29dfd:	mov    -0x18(%rbx),%rdx
   29e01:	mov    -0x20(%rbx),%rdi
   29e05:	mov    -0x10(%rbx),%r10
   29e09:	mov    -0x8(%rbx),%r8
   29e0d:	test   %edx,%edx
   29e0f:	jne    2f663 <JS_CallInternal+0x9293>
   29e15:	test   %r8d,%r8d
   29e18:	jne    2da7c <JS_CallInternal+0x76ac>
   29e1e:	xor    %r12d,%r12d
   29e21:	cmp    %r10d,%edi
   29e24:	sete   %r12b
   29e28:	mov    %r12,-0x20(%rbx)
   29e2c:	add    $0x1,%r13
   29e30:	sub    $0x10,%rbx
   29e34:	movq   $0x1,-0x8(%rbx)
   29e3c:	movzbl -0x1(%r13),%eax
   29e41:	mov    %rax,%r12
   29e44:	mov    (%r15,%rax,8),%rax
   29e48:	jmp    *%rax
   29e4a:	endbr64
   29e4e:	mov    -0x18(%rbx),%rdx
   29e52:	mov    -0x20(%rbx),%rdi
   29e56:	mov    -0x10(%rbx),%r8
   29e5a:	mov    -0x8(%rbx),%rcx
   29e5e:	test   %edx,%edx
   29e60:	jne    2fc9b <JS_CallInternal+0x98cb>
   29e66:	test   %ecx,%ecx
   29e68:	jne    2da52 <JS_CallInternal+0x7682>
   29e6e:	xor    %r12d,%r12d
   29e71:	cmp    %r8d,%edi
   29e74:	sete   %r12b
   29e78:	xor    $0x1,%r12d
   29e7c:	movq   $0x1,-0x18(%rbx)
   29e84:	movslq %r12d,%rax
   29e87:	mov    %rax,-0x20(%rbx)
   29e8b:	movzbl 0x0(%r13),%eax
   29e90:	sub    $0x10,%rbx
   29e94:	add    $0x1,%r13
   29e98:	mov    %rax,%r12
   29e9b:	mov    (%r15,%rax,8),%rax
   29e9f:	jmp    *%rax
   29ea1:	endbr64
   29ea5:	mov    -0x18(%rbx),%r12
   29ea9:	mov    -0x20(%rbx),%rdx
   29ead:	mov    -0x10(%rbx),%r10
   29eb1:	mov    -0x8(%rbx),%r8
   29eb5:	test   %r12d,%r12d
   29eb8:	jne    2f7c5 <JS_CallInternal+0x93f5>
   29ebe:	test   %r8d,%r8d
   29ec1:	jne    2daac <JS_CallInternal+0x76dc>
   29ec7:	xor    %eax,%eax
   29ec9:	cmp    %r10d,%edx
   29ecc:	setne  %al
   29ecf:	mov    %rax,-0x20(%rbx)
   29ed3:	add    $0x1,%r13
   29ed7:	sub    $0x10,%rbx
   29edb:	movq   $0x1,-0x8(%rbx)
   29ee3:	movzbl -0x1(%r13),%eax
   29ee8:	mov    %rax,%r12
   29eeb:	mov    (%r15,%rax,8),%rax
   29eef:	jmp    *%rax
   29ef1:	endbr64
   29ef5:	mov    -0x18(%rbx),%rdx
   29ef9:	mov    -0x20(%rbx),%rdi
   29efd:	mov    -0x10(%rbx),%r8
   29f01:	mov    -0x8(%rbx),%r12
   29f05:	test   %edx,%edx
   29f07:	jne    2fae6 <JS_CallInternal+0x9716>
   29f0d:	test   %r12d,%r12d
   29f10:	jne    2d9c0 <JS_CallInternal+0x75f0>
   29f16:	xor    %ecx,%ecx
   29f18:	cmp    %r8d,%edi
   29f1b:	sete   %cl
   29f1e:	movslq %ecx,%rax
   29f21:	movq   $0x1,-0x18(%rbx)
   29f29:	mov    %rax,-0x20(%rbx)
   29f2d:	movzbl 0x0(%r13),%eax
   29f32:	sub    $0x10,%rbx
   29f36:	add    $0x1,%r13
   29f3a:	mov    %rax,%r12
   29f3d:	mov    (%r15,%rax,8),%rax
   29f41:	jmp    *%rax
   29f43:	endbr64
   29f47:	mov    -0x8(%rbx),%rcx
   29f4b:	mov    -0x18(%rbx),%rsi
   29f4f:	mov    -0x20(%rbx),%rdx
   29f53:	mov    -0x10(%rbx),%rax
   29f57:	mov    %ecx,%edi
   29f59:	or     %esi,%edi
   29f5b:	jne    2ff5f <JS_CallInternal+0x9b8f>
   29f61:	cmp    %eax,%edx
   29f63:	movq   $0x1,-0x18(%rbx)
   29f6b:	setge  %al
   29f6e:	sub    $0x10,%rbx
   29f72:	movzbl %al,%eax
   29f75:	mov    %rax,-0x10(%rbx)
   29f79:	movzbl 0x0(%r13),%eax
   29f7e:	add    $0x1,%r13
   29f82:	mov    %rax,%r12
   29f85:	mov    (%r15,%rax,8),%rax
   29f89:	jmp    *%rax
   29f8b:	endbr64
   29f8f:	mov    -0x8(%rbx),%rdx
   29f93:	mov    -0x10(%rbx),%rax
   29f97:	cmp    $0x2,%edx
   29f9a:	ja     2d951 <JS_CallInternal+0x7581>
   29fa0:	test   %eax,%eax
   29fa2:	je     307b3 <JS_CallInternal+0xa3e3>
   29fa8:	cmp    $0x80000000,%eax
   29fad:	je     306f8 <JS_CallInternal+0xa328>
   29fb3:	neg    %eax
   29fb5:	movq   $0x0,-0x8(%rbx)
   29fbd:	mov    %rax,-0x10(%rbx)
   29fc1:	movzbl 0x0(%r13),%eax
   29fc6:	add    $0x1,%r13
   29fca:	mov    %rax,%r12
   29fcd:	mov    (%r15,%rax,8),%rax
   29fd1:	jmp    *%rax
   29fd3:	endbr64
   29fd7:	jmp    267ad <JS_CallInternal+0x3dd>
   29fdc:	endbr64
   29fe0:	mov    0x0(%r13),%eax
   29fe4:	mov    -0x150(%rbp),%rcx
   29feb:	shl    $0x4,%rax
   29fef:	add    0x50(%rcx),%rax
   29ff3:	mov    (%rax),%rdx
   29ff6:	mov    0x8(%rax),%rax
   29ffa:	cmp    $0xfffffff6,%eax
   29ffd:	jbe    2a003 <JS_CallInternal+0x3c33>
   29fff:	addl   $0x1,-0x4(%rdx)
   2a003:	xchg   %rax,%rdx
   2a005:	mov    -0x160(%rbp),%r8
   2a00c:	xor    %r9d,%r9d
   2a00f:	mov    %r14,%rdi
   2a012:	mov    -0x190(%rbp),%rcx
   2a019:	lea    0x4(%r13),%r10
   2a01d:	mov    %rax,%rsi
   2a020:	mov    %r10,-0x1f0(%rbp)
   2a027:	call   50ee0 <js_closure>
   2a02c:	mov    -0x1f0(%rbp),%r10
   2a033:	mov    %rdx,0x8(%rbx)
   2a037:	cmpl   $0x6,0x8(%rbx)
   2a03b:	mov    %rax,(%rbx)
   2a03e:	je     2f35e <JS_CallInternal+0x8f8e>
   2a044:	movzbl 0x4(%r13),%eax
   2a049:	add    $0x10,%rbx
   2a04d:	add    $0x5,%r13
   2a051:	mov    %rax,%r12
   2a054:	mov    (%r15,%rax,8),%rax
   2a058:	jmp    *%rax
   2a05a:	endbr64
   2a05e:	sub    $0x8,%rsp
   2a062:	lea    0x4(%r13),%r10
   2a066:	mov    -0x10(%rbx),%r8
   2a06a:	mov    -0x8(%rbx),%r9
   2a06e:	mov    %r10,-0x1f0(%rbp)
   2a075:	mov    0x0(%r13),%ecx
   2a079:	mov    %r14,%rdi
   2a07c:	mov    -0x20(%rbx),%rsi
   2a080:	mov    -0x18(%rbx),%rdx
   2a084:	push   $0x4007
   2a089:	call   34980 <JS_DefinePropertyValue>
   2a08e:	pop    %r8
   2a090:	mov    -0x1f0(%rbp),%r10
   2a097:	test   %eax,%eax
   2a099:	pop    %r9
   2a09b:	js     2f862 <JS_CallInternal+0x9492>
   2a0a1:	movzbl 0x4(%r13),%eax
   2a0a6:	sub    $0x10,%rbx
   2a0aa:	add    $0x5,%r13
   2a0ae:	mov    %rax,%r12
   2a0b1:	mov    (%r15,%rax,8),%rax
   2a0b5:	jmp    *%rax
   2a0b7:	endbr64
   2a0bb:	movsbl 0x0(%r13),%eax
   2a0c0:	add    $0x10,%rbx
   2a0c4:	add    $0x2,%r13
   2a0c8:	movq   $0x0,-0x8(%rbx)
   2a0d0:	mov    %rax,-0x10(%rbx)
   2a0d4:	movzbl -0x1(%r13),%eax
   2a0d9:	mov    %rax,%r12
   2a0dc:	mov    (%r15,%rax,8),%rax
   2a0e0:	jmp    *%rax
   2a0e2:	endbr64
   2a0e6:	mov    -0x8(%rbx),%rdx
   2a0ea:	or     -0x18(%rbx),%edx
   2a0ed:	mov    -0x20(%rbx),%rax
   2a0f1:	mov    -0x10(%rbx),%rcx
   2a0f5:	jne    2fbed <JS_CallInternal+0x981d>
   2a0fb:	shl    %cl,%eax
   2a0fd:	movq   $0x0,-0x18(%rbx)
   2a105:	sub    $0x10,%rbx
   2a109:	mov    %rax,-0x10(%rbx)
   2a10d:	movzbl 0x0(%r13),%eax
   2a112:	add    $0x1,%r13
   2a116:	mov    %rax,%r12
   2a119:	mov    (%r15,%rax,8),%rax
   2a11d:	jmp    *%rax
   2a11f:	endbr64
   2a123:	mov    -0x8(%rbx),%r8d
   2a127:	mov    -0x10(%rbx),%rax
   2a12b:	test   %r8d,%r8d
   2a12e:	jne    2dfa3 <JS_CallInternal+0x7bd3>
   2a134:	not    %eax
   2a136:	movq   $0x0,-0x8(%rbx)
   2a13e:	mov    %rax,-0x10(%rbx)
   2a142:	movzbl 0x0(%r13),%eax
   2a147:	add    $0x1,%r13
   2a14b:	mov    %rax,%r12
   2a14e:	mov    (%r15,%rax,8),%rax
   2a152:	jmp    *%rax
   2a154:	endbr64
   2a158:	movzbl 0x0(%r13),%r12d
   2a15d:	lea    0x1(%r13),%r10
   2a161:	shl    $0x4,%r12
   2a165:	add    -0x170(%rbp),%r12
   2a16c:	mov    0x8(%r12),%rdx
   2a171:	mov    (%r12),%rax
   2a175:	test   %edx,%edx
   2a177:	jne    2d7a8 <JS_CallInternal+0x73d8>
   2a17d:	cmp    $0x80000000,%eax
   2a182:	je     2d7a8 <JS_CallInternal+0x73d8>
   2a188:	movq   $0x0,0x8(%r12)
   2a191:	sub    $0x1,%eax
   2a194:	mov    %rax,(%r12)
   2a198:	movzbl 0x1(%r13),%eax
   2a19d:	add    $0x2,%r13
   2a1a1:	mov    %rax,%r12
   2a1a4:	mov    (%r15,%rax,8),%rax
   2a1a8:	jmp    *%rax
   2a1aa:	endbr64
   2a1ae:	movzbl 0x0(%r13),%r12d
   2a1b3:	lea    0x1(%r13),%r10
   2a1b7:	shl    $0x4,%r12
   2a1bb:	add    -0x170(%rbp),%r12
   2a1c2:	mov    0x8(%r12),%rdx
   2a1c7:	mov    (%r12),%rax
   2a1cb:	test   %edx,%edx
   2a1cd:	jne    2d841 <JS_CallInternal+0x7471>
   2a1d3:	cmp    $0x7fffffff,%eax
   2a1d8:	je     2d841 <JS_CallInternal+0x7471>
   2a1de:	movq   $0x0,0x8(%r12)
   2a1e7:	add    $0x1,%eax
   2a1ea:	mov    %rax,(%r12)
   2a1ee:	movzbl 0x1(%r13),%eax
   2a1f3:	add    $0x2,%r13
   2a1f7:	mov    %rax,%r12
   2a1fa:	mov    (%r15,%rax,8),%rax
   2a1fe:	jmp    *%rax
   2a200:	endbr64
   2a204:	mov    -0x8(%rbx),%r9d
   2a208:	mov    -0x10(%rbx),%rax
   2a20c:	test   %r9d,%r9d
   2a20f:	jne    2db98 <JS_CallInternal+0x77c8>
   2a215:	cmp    $0x80000000,%eax
   2a21a:	je     2db98 <JS_CallInternal+0x77c8>
   2a220:	sub    $0x1,%eax
   2a223:	movq   $0x0,0x8(%rbx)
   2a22b:	mov    %rax,(%rbx)
   2a22e:	movzbl 0x0(%r13),%eax
   2a233:	add    $0x10,%rbx
   2a237:	add    $0x1,%r13
   2a23b:	mov    %rax,%r12
   2a23e:	mov    (%r15,%rax,8),%rax
   2a242:	jmp    *%rax
   2a244:	endbr64
   2a248:	mov    -0x8(%rbx),%r11d
   2a24c:	mov    -0x10(%rbx),%rax
   2a250:	test   %r11d,%r11d
   2a253:	jne    2db69 <JS_CallInternal+0x7799>
   2a259:	cmp    $0x80000000,%eax
   2a25e:	je     2db69 <JS_CallInternal+0x7799>
   2a264:	sub    $0x1,%eax
   2a267:	movq   $0x0,-0x8(%rbx)
   2a26f:	mov    %rax,-0x10(%rbx)
   2a273:	movzbl 0x0(%r13),%eax
   2a278:	add    $0x1,%r13
   2a27c:	mov    %rax,%r12
   2a27f:	mov    (%r15,%rax,8),%rax
   2a283:	jmp    *%rax
   2a285:	endbr64
   2a289:	mov    -0x8(%rbx),%r10d
   2a28d:	mov    -0x10(%rbx),%rax
   2a291:	test   %r10d,%r10d
   2a294:	jne    2dbc8 <JS_CallInternal+0x77f8>
   2a29a:	cmp    $0x7fffffff,%eax
   2a29f:	je     2dbc8 <JS_CallInternal+0x77f8>
   2a2a5:	add    $0x1,%eax
   2a2a8:	movq   $0x0,0x8(%rbx)
   2a2b0:	mov    %rax,(%rbx)
   2a2b3:	movzbl 0x0(%r13),%eax
   2a2b8:	add    $0x10,%rbx
   2a2bc:	add    $0x1,%r13
   2a2c0:	mov    %rax,%r12
   2a2c3:	mov    (%r15,%rax,8),%rax
   2a2c7:	jmp    *%rax
   2a2c9:	endbr64
   2a2cd:	mov    -0x8(%rbx),%edx
   2a2d0:	mov    -0x10(%rbx),%rax
   2a2d4:	test   %edx,%edx
   2a2d6:	jne    2db20 <JS_CallInternal+0x7750>
   2a2dc:	cmp    $0x7fffffff,%eax
   2a2e1:	je     2db20 <JS_CallInternal+0x7750>
   2a2e7:	add    $0x1,%eax
   2a2ea:	movq   $0x0,-0x8(%rbx)
   2a2f2:	mov    %rax,-0x10(%rbx)
   2a2f6:	movzbl 0x0(%r13),%eax
   2a2fb:	add    $0x1,%r13
   2a2ff:	mov    %rax,%r12
   2a302:	mov    (%r15,%rax,8),%rax
   2a306:	jmp    *%rax
   2a308:	endbr64
   2a30c:	mov    -0x8(%rbx),%rdx
   2a310:	or     -0x18(%rbx),%edx
   2a313:	mov    -0x20(%rbx),%rax
   2a317:	mov    -0x10(%rbx),%rcx
   2a31b:	jne    2f498 <JS_CallInternal+0x90c8>
   2a321:	or     %ecx,%eax
   2a323:	movq   $0x0,-0x18(%rbx)
   2a32b:	sub    $0x10,%rbx
   2a32f:	mov    %rax,-0x10(%rbx)
   2a333:	movzbl 0x0(%r13),%eax
   2a338:	add    $0x1,%r13
   2a33c:	mov    %rax,%r12
   2a33f:	mov    (%r15,%rax,8),%rax
   2a343:	jmp    *%rax
   2a345:	endbr64
   2a349:	movdqu -0x10(%rbx),%xmm0
   2a34e:	mov    -0x18(%rbx),%rdx
   2a352:	mov    -0x20(%rbx),%rax
   2a356:	movups %xmm0,(%rbx)
   2a359:	cmp    $0xfffffff6,%edx
   2a35c:	jbe    2a362 <JS_CallInternal+0x3f92>
   2a35e:	addl   $0x1,-0x4(%rax)
   2a362:	mov    %rax,-0x10(%rbx)
   2a366:	add    $0x1,%r13
   2a36a:	add    $0x10,%rbx
   2a36e:	mov    %rdx,-0x18(%rbx)
   2a372:	movzbl -0x1(%r13),%eax
   2a377:	mov    %rax,%r12
   2a37a:	mov    (%r15,%rax,8),%rax
   2a37e:	jmp    *%rax
   2a380:	endbr64
   2a384:	movsbq 0x0(%r13),%rax
   2a389:	lea    0x0(%r13,%rax,1),%r10
   2a38e:	mov    0x1a8(%r14),%eax
   2a395:	sub    $0x1,%eax
   2a398:	mov    %eax,0x1a8(%r14)
   2a39f:	test   %eax,%eax
   2a3a1:	jle    2fc17 <JS_CallInternal+0x9847>
   2a3a7:	movzbl (%r10),%eax
   2a3ab:	lea    0x1(%r10),%r13
   2a3af:	mov    %rax,%r12
   2a3b2:	jmp    *(%r15,%rax,8)
   2a3b6:	endbr64
   2a3ba:	movswq 0x0(%r13),%rax
   2a3bf:	lea    0x0(%r13,%rax,1),%r10
   2a3c4:	mov    0x1a8(%r14),%eax
   2a3cb:	sub    $0x1,%eax
   2a3ce:	mov    %eax,0x1a8(%r14)
   2a3d5:	test   %eax,%eax
   2a3d7:	jle    2f298 <JS_CallInternal+0x8ec8>
   2a3dd:	movzbl (%r10),%eax
   2a3e1:	lea    0x1(%r10),%r13
   2a3e5:	mov    %rax,%r12
   2a3e8:	jmp    *(%r15,%rax,8)
   2a3ec:	endbr64
   2a3f0:	jmp    266c0 <JS_CallInternal+0x2f0>
   2a3f5:	endbr64
   2a3f9:	mov    -0x8(%rbx),%rcx
   2a3fd:	mov    -0x18(%rbx),%rsi
   2a401:	mov    -0x20(%rbx),%rax
   2a405:	mov    -0x10(%rbx),%rdx
   2a409:	mov    %ecx,%edi
   2a40b:	or     %esi,%edi
   2a40d:	jne    3015a <JS_CallInternal+0x9d8a>
   2a413:	movslq %eax,%rcx
   2a416:	movslq %edx,%rsi
   2a419:	add    %edx,%eax
   2a41b:	add    %rsi,%rcx
   2a41e:	movslq %eax,%rdx
   2a421:	cmp    %rcx,%rdx
   2a424:	jne    30019 <JS_CallInternal+0x9c49>
   2a42a:	mov    %eax,%eax
   2a42c:	movq   $0x0,-0x18(%rbx)
   2a434:	mov    %rax,-0x20(%rbx)
   2a438:	sub    $0x10,%rbx
   2a43c:	movzbl 0x0(%r13),%eax
   2a441:	add    $0x1,%r13
   2a445:	mov    %rax,%r12
   2a448:	mov    (%r15,%rax,8),%rax
   2a44c:	jmp    *%rax
   2a44e:	endbr64
   2a452:	movzbl 0x0(%r13),%edi
   2a457:	mov    -0x160(%rbp),%rcx
   2a45e:	lea    0x1(%r13),%r10
   2a462:	xor    %r9d,%r9d
   2a465:	mov    %r10,-0x1f0(%rbp)
   2a46c:	mov    %edi,%edx
   2a46e:	mov    %edi,%eax
   2a470:	mov    %r10,0x30(%rcx)
   2a474:	sar    $0x2,%edx
   2a477:	and    $0x3,%eax
   2a47a:	and    $0x7,%edx
   2a47d:	not    %eax
   2a47f:	not    %edx
   2a481:	cltq
   2a483:	movslq %edx,%rdx
   2a486:	shl    $0x4,%rax
   2a48a:	shl    $0x4,%rdx
   2a48e:	add    %rbx,%rax
   2a491:	add    %rbx,%rdx
   2a494:	mov    (%rax),%rsi
   2a497:	mov    (%rdx),%rcx
   2a49a:	mov    0x8(%rdx),%r8
   2a49e:	mov    0x8(%rax),%rdx
   2a4a2:	mov    %edi,%eax
   2a4a4:	mov    %r14,%rdi
   2a4a7:	sar    $0x5,%eax
   2a4aa:	not    %eax
   2a4ac:	cltq
   2a4ae:	shl    $0x4,%rax
   2a4b2:	push   0x8(%rbx,%rax,1)
   2a4b6:	push   (%rbx,%rax,1)
   2a4b9:	call   96480 <JS_CopyDataProperties>
   2a4be:	pop    %rcx
   2a4bf:	mov    -0x1f0(%rbp),%r10
   2a4c6:	test   %eax,%eax
   2a4c8:	pop    %rsi
   2a4c9:	jne    27110 <JS_CallInternal+0xd40>
   2a4cf:	movzbl 0x1(%r13),%eax
   2a4d4:	add    $0x2,%r13
   2a4d8:	mov    %rax,%r12
   2a4db:	mov    (%r15,%rax,8),%rax
   2a4df:	jmp    *%rax
   2a4e1:	endbr64
   2a4e5:	mov    -0x160(%rbp),%rax
   2a4ec:	mov    %rbx,%rsi
   2a4ef:	mov    %r14,%rdi
   2a4f2:	mov    %r13,0x30(%rax)
   2a4f6:	call   a8f50 <js_append_enumerate>
   2a4fb:	test   %eax,%eax
   2a4fd:	jne    30e2c <JS_CallInternal+0xaa5c>
   2a503:	mov    -0x8(%rbx),%rax
   2a507:	sub    $0x10,%rbx
   2a50b:	cmp    $0xfffffff6,%eax
   2a50e:	jbe    2a524 <JS_CallInternal+0x4154>
   2a510:	mov    (%rbx),%rcx
   2a513:	mov    -0x4(%rcx),%esi
   2a516:	lea    -0x1(%rsi),%edx
   2a519:	mov    %edx,-0x4(%rcx)
   2a51c:	test   %edx,%edx
   2a51e:	jle    2eadc <JS_CallInternal+0x870c>
   2a524:	movzbl 0x0(%r13),%eax
   2a529:	add    $0x1,%r13
   2a52d:	mov    %rax,%r12
   2a530:	mov    (%r15,%rax,8),%rax
   2a534:	jmp    *%rax
   2a536:	endbr64
   2a53a:	mov    -0x18(%rbx),%rax
   2a53e:	mov    -0x20(%rbx),%rdx
   2a542:	lea    -0x10(%rbx),%r11
   2a546:	cmp    $0xfffffff6,%eax
   2a549:	jbe    2a54f <JS_CallInternal+0x417f>
   2a54b:	addl   $0x1,-0x4(%rdx)
   2a54f:	xchg   %rax,%rdx
   2a551:	mov    -0x30(%rbx),%rsi
   2a555:	mov    %r14,%rdi
   2a558:	mov    $0x4007,%r9d
   2a55e:	mov    %rdx,%r8
   2a561:	mov    -0x28(%rbx),%rdx
   2a565:	push   0x8(%r11)
   2a569:	mov    %rax,%rcx
   2a56c:	push   (%r11)
   2a56f:	mov    %r11,-0x1f0(%rbp)
   2a576:	call   48a40 <JS_DefinePropertyValueValue>
   2a57b:	pop    %rdi
   2a57c:	mov    -0x1f0(%rbp),%rbx
   2a583:	mov    %r13,%r10
   2a586:	pop    %r8
   2a588:	test   %eax,%eax
   2a58a:	js     27110 <JS_CallInternal+0xd40>
   2a590:	movzbl 0x0(%r13),%eax
   2a595:	mov    -0x1f0(%rbp),%rbx
   2a59c:	add    $0x1,%r13
   2a5a0:	mov    %rax,%r12
   2a5a3:	mov    (%r15,%rax,8),%rax
   2a5a7:	jmp    *%rax
   2a5a9:	endbr64
   2a5ad:	mov    -0x160(%rbp),%rax
   2a5b4:	mov    %r13,0x30(%rax)
   2a5b8:	cmpl   $0xffffffff,-0x28(%rbx)
   2a5bc:	jne    310d7 <JS_CallInternal+0xad07>
   2a5c2:	mov    -0x20(%rbx),%rsi
   2a5c6:	mov    -0x18(%rbx),%rdx
   2a5ca:	mov    %r14,%rdi
   2a5cd:	lea    -0x20(%rbx),%r12
   2a5d1:	call   48870 <JS_ValueToAtom>
   2a5d6:	mov    %r13,%r10
   2a5d9:	mov    %eax,%ecx
   2a5db:	test   %eax,%eax
   2a5dd:	je     27110 <JS_CallInternal+0xd40>
   2a5e3:	sub    $0x8,%rsp
   2a5e7:	lea    -0x30(%rbx),%r10
   2a5eb:	lea    -0x40(%rbx),%rax
   2a5ef:	mov    -0x10(%rbx),%r8
   2a5f3:	mov    %r10,-0x220(%rbp)
   2a5fa:	mov    -0x8(%rbx),%r9
   2a5fe:	mov    %r14,%rdi
   2a601:	mov    -0x30(%rbx),%rsi
   2a605:	mov    -0x28(%rbx),%rdx
   2a609:	mov    %rax,-0x1f0(%rbp)
   2a610:	push   $0x8000
   2a615:	push   -0x38(%rbx)
   2a618:	push   -0x40(%rbx)
   2a61b:	mov    %ecx,-0x210(%rbp)
   2a621:	call   325a0 <JS_SetPropertyInternal>
   2a626:	mov    -0x210(%rbp),%ecx
   2a62c:	add    $0x20,%rsp
   2a630:	mov    -0x220(%rbp),%r10
   2a637:	mov    %eax,%ebx
   2a639:	cmp    $0xf2,%ecx
   2a63f:	jg     2e5d4 <JS_CallInternal+0x8204>
   2a645:	mov    -0x1f0(%rbp),%rcx
   2a64c:	mov    0x8(%rcx),%rax
   2a650:	cmp    $0xfffffff6,%eax
   2a653:	jbe    2a669 <JS_CallInternal+0x4299>
   2a655:	mov    (%rcx),%rcx
   2a658:	mov    -0x4(%rcx),%edx
   2a65b:	sub    $0x1,%edx
   2a65e:	mov    %edx,-0x4(%rcx)
   2a661:	test   %edx,%edx
   2a663:	jle    2f334 <JS_CallInternal+0x8f64>
   2a669:	mov    0x8(%r10),%rax
   2a66d:	cmp    $0xfffffff6,%eax
   2a670:	jbe    2a686 <JS_CallInternal+0x42b6>
   2a672:	mov    (%r10),%rcx
   2a675:	mov    -0x4(%rcx),%esi
   2a678:	lea    -0x1(%rsi),%edx
   2a67b:	mov    %edx,-0x4(%rcx)
   2a67e:	test   %edx,%edx
   2a680:	jle    2f912 <JS_CallInternal+0x9542>
   2a686:	mov    0x8(%r12),%rax
   2a68b:	cmp    $0xfffffff6,%eax
   2a68e:	jbe    2a6a5 <JS_CallInternal+0x42d5>
   2a690:	mov    (%r12),%rcx
   2a694:	mov    -0x4(%rcx),%edx
   2a697:	sub    $0x1,%edx
   2a69a:	mov    %edx,-0x4(%rcx)
   2a69d:	test   %edx,%edx
   2a69f:	jle    2f926 <JS_CallInternal+0x9556>
   2a6a5:	test   %ebx,%ebx
   2a6a7:	js     31008 <JS_CallInternal+0xac38>
   2a6ad:	movzbl 0x0(%r13),%eax
   2a6b2:	mov    -0x1f0(%rbp),%rbx
   2a6b9:	add    $0x1,%r13
   2a6bd:	mov    %rax,%r12
   2a6c0:	mov    (%r15,%rax,8),%rax
   2a6c4:	jmp    *%rax
   2a6c6:	endbr64
   2a6ca:	mov    -0x160(%rbp),%rax
   2a6d1:	mov    -0x20(%rbx),%rsi
   2a6d5:	mov    %r14,%rdi
   2a6d8:	mov    -0x18(%rbx),%rdx
   2a6dc:	mov    %r13,0x30(%rax)
   2a6e0:	lea    -0x20(%rbx),%rax
   2a6e4:	mov    %rax,-0x1f0(%rbp)
   2a6eb:	call   48870 <JS_ValueToAtom>
   2a6f0:	mov    %r13,%r10
   2a6f3:	mov    %eax,%r12d
   2a6f6:	test   %r12d,%r12d
   2a6f9:	je     27110 <JS_CallInternal+0xd40>
   2a6ff:	cmpl   $0x3,-0x28(%rbx)
   2a703:	je     2f88e <JS_CallInternal+0x94be>
   2a709:	mov    -0x30(%rbx),%rsi
   2a70d:	mov    -0x28(%rbx),%rdx
   2a711:	lea    -0x30(%rbx),%r11
   2a715:	mov    %r12d,%ecx
   2a718:	mov    %r14,%rdi
   2a71b:	mov    %r11,-0x210(%rbp)
   2a722:	call   72680 <JS_HasProperty>
   2a727:	mov    -0x210(%rbp),%r11
   2a72e:	test   %eax,%eax
   2a730:	jle    30240 <JS_CallInternal+0x9e70>
   2a736:	sub    $0x8,%rsp
   2a73a:	mov    -0x10(%rbx),%r8
   2a73e:	mov    -0x8(%rbx),%r9
   2a742:	mov    %r12d,%ecx
   2a745:	mov    (%r11),%rsi
   2a748:	mov    0x8(%r11),%rdx
   2a74c:	push   $0x8000
   2a751:	mov    %r14,%rdi
   2a754:	push   0x8(%r11)
   2a758:	push   (%r11)
   2a75b:	mov    %r11,-0x210(%rbp)
   2a762:	call   325a0 <JS_SetPropertyInternal>
   2a767:	add    $0x20,%rsp
   2a76b:	cmp    $0xf2,%r12d
   2a772:	mov    -0x210(%rbp),%r11
   2a779:	mov    %eax,%ebx
   2a77b:	jg     2e60c <JS_CallInternal+0x823c>
   2a781:	mov    -0x1f0(%rbp),%rcx
   2a788:	mov    0x8(%rcx),%rax
   2a78c:	cmp    $0xfffffff6,%eax
   2a78f:	jbe    2a7a5 <JS_CallInternal+0x43d5>
   2a791:	mov    (%rcx),%rcx
   2a794:	mov    -0x4(%rcx),%edx
   2a797:	sub    $0x1,%edx
   2a79a:	mov    %edx,-0x4(%rcx)
   2a79d:	test   %edx,%edx
   2a79f:	jle    2f8f0 <JS_CallInternal+0x9520>
   2a7a5:	mov    0x8(%r11),%rax
   2a7a9:	cmp    $0xfffffff6,%eax
   2a7ac:	jbe    2a7c2 <JS_CallInternal+0x43f2>
   2a7ae:	mov    (%r11),%rcx
   2a7b1:	mov    -0x4(%rcx),%esi
   2a7b4:	lea    -0x1(%rsi),%edx
   2a7b7:	mov    %edx,-0x4(%rcx)
   2a7ba:	test   %edx,%edx
   2a7bc:	jle    2f763 <JS_CallInternal+0x9393>
   2a7c2:	test   %ebx,%ebx
   2a7c4:	js     30567 <JS_CallInternal+0xa197>
   2a7ca:	movzbl 0x0(%r13),%eax
   2a7cf:	mov    %r11,%rbx
   2a7d2:	add    $0x1,%r13
   2a7d6:	mov    %rax,%r12
   2a7d9:	mov    (%r15,%rax,8),%rax
   2a7dd:	jmp    *%rax
   2a7df:	endbr64
   2a7e3:	jmp    292fc <JS_CallInternal+0x2f2c>
   2a7e8:	endbr64
   2a7ec:	movzwl 0x0(%r13),%r9d
   2a7f1:	mov    %rbx,%r12
   2a7f4:	lea    0x2(%r13),%r10
   2a7f8:	mov    %r14,%rdi
   2a7fb:	mov    %r10,-0x210(%rbp)
   2a802:	mov    %r9,%rax
   2a805:	mov    %r9d,-0x1f0(%rbp)
   2a80c:	shl    $0x4,%rax
   2a810:	sub    %rax,%r12
   2a813:	mov    %rax,-0x220(%rbp)
   2a81a:	mov    -0x160(%rbp),%rax
   2a821:	mov    -0x10(%r12),%rcx
   2a826:	mov    -0x8(%r12),%r8
   2a82b:	mov    -0x20(%r12),%rsi
   2a830:	mov    -0x18(%r12),%rdx
   2a835:	mov    %r10,0x30(%rax)
   2a839:	push   $0x0
   2a83b:	push   %r12
   2a83d:	call   9d260 <JS_CallConstructorInternal>
   2a842:	mov    -0x210(%rbp),%r10
   2a849:	mov    %rdx,%rcx
   2a84c:	mov    %rax,-0x130(%rbp)
   2a853:	cmp    $0x6,%ecx
   2a856:	mov    %rdx,-0x128(%rbp)
   2a85d:	mov    %rax,-0x198(%rbp)
   2a864:	mov    %rdx,-0x188(%rbp)
   2a86b:	pop    %rax
   2a86c:	pop    %rdx
   2a86d:	je     27110 <JS_CallInternal+0xd40>
   2a873:	lea    -0x20(%r12),%rax
   2a878:	add    -0x220(%rbp),%r12
   2a87f:	mov    %r13,-0x210(%rbp)
   2a886:	mov    %rbx,%r13
   2a889:	mov    %r12,%rbx
   2a88c:	mov    %rax,%r12
   2a88f:	jmp    2a8ad <JS_CallInternal+0x44dd>
   2a891:	nopl   0x0(%rax)
   2a895:	data16 cs nopw 0x0(%rax,%rax,1)
   2a8a0:	add    $0x10,%r12
   2a8a4:	cmp    %r12,%rbx
   2a8a7:	je     2d366 <JS_CallInternal+0x6f96>
   2a8ad:	mov    0x8(%r12),%rdx
   2a8b2:	cmp    $0xfffffff6,%edx
   2a8b5:	jbe    2a8a0 <JS_CallInternal+0x44d0>
   2a8b7:	mov    (%r12),%rcx
   2a8bb:	mov    -0x4(%rcx),%eax
   2a8be:	sub    $0x1,%eax
   2a8c1:	mov    %eax,-0x4(%rcx)
   2a8c4:	test   %eax,%eax
   2a8c6:	jg     2a8a0 <JS_CallInternal+0x44d0>
   2a8c8:	mov    0x10(%r14),%rdi
   2a8cc:	mov    %rcx,%rsi
   2a8cf:	call   1f4a0 <__JS_FreeValueRT>
   2a8d4:	jmp    2a8a0 <JS_CallInternal+0x44d0>
   2a8d6:	endbr64
   2a8da:	movzwl 0x0(%r13),%eax
   2a8df:	mov    -0x150(%rbp),%rcx
   2a8e6:	mov    %rbx,%r12
   2a8e9:	lea    0x2(%r13),%r10
   2a8ed:	shl    $0x5,%rax
   2a8f1:	add    0x70(%rcx),%rax
   2a8f5:	movzwl 0x1c(%rax),%ecx
   2a8f9:	mov    %rax,%r11
   2a8fc:	mov    %rcx,%rax
   2a8ff:	mov    %ecx,-0x220(%rbp)
   2a905:	shl    $0x4,%rax
   2a909:	sub    %rax,%r12
   2a90c:	mov    %rax,-0x200(%rbp)
   2a913:	mov    -0x160(%rbp),%rax
   2a91a:	mov    -0x20(%r12),%rcx
   2a91f:	mov    -0x18(%r12),%rdi
   2a924:	mov    -0x8(%r12),%r9
   2a929:	mov    -0x10(%r12),%r8
   2a92e:	mov    %r10,0x30(%rax)
   2a932:	mov    %rcx,-0x1f0(%rbp)
   2a939:	mov    %rdi,-0x210(%rbp)
   2a940:	mov    %r9,-0x230(%rbp)
   2a947:	cmpb   $0x1,0x1e(%r11)
   2a94c:	jne    301a0 <JS_CallInternal+0x9dd0>
   2a952:	mov    %rcx,%rax
   2a955:	mov    -0x198(%rbp),%rcx
   2a95c:	mov    (%r11),%rsi
   2a95f:	mov    %r10,-0x248(%rbp)
   2a966:	mov    %r11,-0x240(%rbp)
   2a96d:	mov    %rax,%rdx
   2a970:	mov    %rcx,-0x130(%rbp)
   2a977:	mov    -0x188(%rbp),%rcx
   2a97e:	mov    %rcx,-0x128(%rbp)
   2a985:	lea    -0x130(%rbp),%rcx
   2a98c:	push   %rcx
   2a98d:	mov    %rdi,%rcx
   2a990:	mov    %r14,%rdi
   2a993:	push   %r12
   2a995:	mov    %r8,-0x238(%rbp)
   2a99c:	call   4c920 <plan_try>
   2a9a1:	mov    -0x130(%rbp),%rcx
   2a9a8:	mov    -0x238(%rbp),%r8
   2a9af:	mov    -0x240(%rbp),%r11
   2a9b6:	mov    -0x248(%rbp),%r10
   2a9bd:	mov    %rcx,-0x198(%rbp)
   2a9c4:	mov    -0x128(%rbp),%rcx
   2a9cb:	mov    %rcx,-0x188(%rbp)
   2a9d2:	pop    %rcx
   2a9d3:	pop    %rsi
   2a9d4:	test   %eax,%eax
   2a9d6:	jne    2aa3f <JS_CallInternal+0x466f>
   2a9d8:	cmpl   $0xffffffff,0x10(%r11)
   2a9dd:	je     2ea49 <JS_CallInternal+0x8679>
   2a9e3:	sub    $0x8,%rsp
   2a9e7:	mov    -0x210(%rbp),%rdx
   2a9ee:	mov    -0x1f0(%rbp),%rax
   2a9f5:	mov    %r10,-0x238(%rbp)
   2a9fc:	push   %r12
   2a9fe:	mov    -0x230(%rbp),%r9
   2aa05:	mov    %r11,%rsi
   2aa08:	mov    %r14,%rdi
   2aa0b:	mov    %rdx,%rcx
   2aa0e:	mov    %rax,%rdx
   2aa11:	call   9d500 <four_ctor_slow_and_learn>
   2aa16:	mov    %rax,-0x130(%rbp)
   2aa1d:	mov    %rax,-0x198(%rbp)
   2aa24:	xor    %eax,%eax
   2aa26:	mov    %rdx,-0x128(%rbp)
   2aa2d:	mov    %rdx,-0x188(%rbp)
   2aa34:	pop    %r9
   2aa36:	pop    %r10
   2aa38:	mov    -0x238(%rbp),%r10
   2aa3f:	cmpl   $0x6,-0x188(%rbp)
   2aa46:	je     300f1 <JS_CallInternal+0x9d21>
   2aa4c:	mov    -0x200(%rbp),%rcx
   2aa53:	lea    -0x20(%r12),%rax
   2aa58:	mov    %r13,-0x1f0(%rbp)
   2aa5f:	mov    %rbx,%r13
   2aa62:	lea    (%rcx,%r12,1),%rbx
   2aa66:	mov    %rax,%r12
   2aa69:	jmp    2aa8d <JS_CallInternal+0x46bd>
   2aa6b:	cs nopw 0x0(%rax,%rax,1)
   2aa75:	data16 cs nopw 0x0(%rax,%rax,1)
   2aa80:	add    $0x10,%r12
   2aa84:	cmp    %rbx,%r12
   2aa87:	je     2d3b0 <JS_CallInternal+0x6fe0>
   2aa8d:	mov    0x8(%r12),%rdx
   2aa92:	cmp    $0xfffffff6,%edx
   2aa95:	jbe    2aa80 <JS_CallInternal+0x46b0>
   2aa97:	mov    (%r12),%rcx
   2aa9b:	mov    -0x4(%rcx),%eax
   2aa9e:	sub    $0x1,%eax
   2aaa1:	mov    %eax,-0x4(%rcx)
   2aaa4:	test   %eax,%eax
   2aaa6:	jg     2aa80 <JS_CallInternal+0x46b0>
   2aaa8:	mov    0x10(%r14),%rdi
   2aaac:	mov    %rcx,%rsi
   2aaaf:	call   1f4a0 <__JS_FreeValueRT>
   2aab4:	jmp    2aa80 <JS_CallInternal+0x46b0>
   2aab6:	endbr64
   2aaba:	lea    0x2(%r13),%r10
   2aabe:	movzwl 0x0(%r13),%r9d
   2aac3:	mov    -0x30(%rbx),%rsi
   2aac7:	mov    %r14,%rdi
   2aaca:	mov    -0x160(%rbp),%rax
   2aad1:	mov    -0x28(%rbx),%rdx
   2aad5:	lea    -0x20(%rbx),%r8
   2aad9:	mov    $0x2,%ecx
   2aade:	mov    %r10,-0x210(%rbp)
   2aae5:	mov    %r10,0x30(%rax)
   2aae9:	mov    %r8,-0x1f0(%rbp)
   2aaf0:	call   afb00 <js_function_apply>
   2aaf5:	mov    -0x210(%rbp),%r10
   2aafc:	cmp    $0x6,%edx
   2aaff:	mov    %rax,-0x130(%rbp)
   2ab06:	mov    %rdx,-0x128(%rbp)
   2ab0d:	mov    %rax,-0x198(%rbp)
   2ab14:	mov    %rdx,-0x188(%rbp)
   2ab1b:	je     27110 <JS_CallInternal+0xd40>
   2ab21:	mov    -0x28(%rbx),%rax
   2ab25:	mov    -0x1f0(%rbp),%r8
   2ab2c:	cmp    $0xfffffff6,%eax
   2ab2f:	jbe    2ab46 <JS_CallInternal+0x4776>
   2ab31:	mov    -0x30(%rbx),%rcx
   2ab35:	mov    -0x4(%rcx),%edx
   2ab38:	sub    $0x1,%edx
   2ab3b:	mov    %edx,-0x4(%rcx)
   2ab3e:	test   %edx,%edx
   2ab40:	jle    2fc80 <JS_CallInternal+0x98b0>
   2ab46:	mov    0x8(%r8),%rax
   2ab4a:	cmp    $0xfffffff6,%eax
   2ab4d:	jbe    2ab63 <JS_CallInternal+0x4793>
   2ab4f:	mov    (%r8),%rcx
   2ab52:	mov    -0x4(%rcx),%esi
   2ab55:	lea    -0x1(%rsi),%edx
   2ab58:	mov    %edx,-0x4(%rcx)
   2ab5b:	test   %edx,%edx
   2ab5d:	jle    2f4cb <JS_CallInternal+0x90fb>
   2ab63:	mov    -0x8(%rbx),%rax
   2ab67:	cmp    $0xfffffff6,%eax
   2ab6a:	jbe    2ab81 <JS_CallInternal+0x47b1>
   2ab6c:	mov    -0x10(%rbx),%rcx
   2ab70:	mov    -0x4(%rcx),%edx
   2ab73:	sub    $0x1,%edx
   2ab76:	mov    %edx,-0x4(%rcx)
   2ab79:	test   %edx,%edx
   2ab7b:	jle    2f4ed <JS_CallInternal+0x911d>
   2ab81:	mov    -0x198(%rbp),%rax
   2ab88:	add    $0x3,%r13
   2ab8c:	mov    %rax,-0x30(%rbx)
   2ab90:	mov    -0x188(%rbp),%rax
   2ab97:	mov    %rax,-0x28(%rbx)
   2ab9b:	movzbl -0x1(%r13),%eax
   2aba0:	mov    %r8,%rbx
   2aba3:	mov    %rax,%r12
   2aba6:	mov    (%r15,%rax,8),%rax
   2abaa:	jmp    *%rax
   2abac:	endbr64
   2abb0:	movdqu -0x20(%rbx),%xmm0
   2abb5:	movdqu -0x30(%rbx),%xmm1
   2abba:	add    $0x1,%r13
   2abbe:	movups %xmm1,-0x20(%rbx)
   2abc2:	movups %xmm0,-0x30(%rbx)
   2abc6:	movzbl -0x1(%r13),%eax
   2abcb:	mov    %rax,%r12
   2abce:	mov    (%r15,%rax,8),%rax
   2abd2:	jmp    *%rax
   2abd4:	endbr64
   2abd8:	movdqu -0x10(%rbx),%xmm0
   2abdd:	movups %xmm0,(%rbx)
   2abe0:	movq   %xmm0,%rax
   2abe5:	movdqu -0x20(%rbx),%xmm0
   2abea:	mov    0x8(%rbx),%rdx
   2abee:	movups %xmm0,-0x10(%rbx)
   2abf2:	movdqu -0x30(%rbx),%xmm0
   2abf7:	movups %xmm0,-0x20(%rbx)
   2abfb:	movdqu -0x40(%rbx),%xmm0
   2ac00:	movups %xmm0,-0x30(%rbx)
   2ac04:	cmp    $0xfffffff6,%edx
   2ac07:	jbe    2ac0d <JS_CallInternal+0x483d>
   2ac09:	addl   $0x1,-0x4(%rax)
   2ac0d:	mov    %rax,-0x40(%rbx)
   2ac11:	add    $0x1,%r13
   2ac15:	add    $0x10,%rbx
   2ac19:	mov    %rdx,-0x48(%rbx)
   2ac1d:	movzbl -0x1(%r13),%eax
   2ac22:	mov    %rax,%r12
   2ac25:	mov    (%r15,%rax,8),%rax
   2ac29:	jmp    *%rax
   2ac2b:	endbr64
   2ac2f:	movdqu -0x10(%rbx),%xmm0
   2ac34:	movups %xmm0,(%rbx)
   2ac37:	movq   %xmm0,%rax
   2ac3c:	movdqu -0x20(%rbx),%xmm0
   2ac41:	mov    0x8(%rbx),%rdx
   2ac45:	movups %xmm0,-0x10(%rbx)
   2ac49:	movdqu -0x30(%rbx),%xmm0
   2ac4e:	movups %xmm0,-0x20(%rbx)
   2ac52:	cmp    $0xfffffff6,%edx
   2ac55:	jbe    2ac5b <JS_CallInternal+0x488b>
   2ac57:	addl   $0x1,-0x4(%rax)
   2ac5b:	mov    %rax,-0x30(%rbx)
   2ac5f:	add    $0x1,%r13
   2ac63:	add    $0x10,%rbx
   2ac67:	mov    %rdx,-0x38(%rbx)
   2ac6b:	movzbl -0x1(%r13),%eax
   2ac70:	mov    %rax,%r12
   2ac73:	mov    (%r15,%rax,8),%rax
   2ac77:	jmp    *%rax
   2ac79:	endbr64
   2ac7d:	movdqu -0x10(%rbx),%xmm0
   2ac82:	movups %xmm0,(%rbx)
   2ac85:	movq   %xmm0,%rax
   2ac8a:	mov    0x8(%rbx),%rdx
   2ac8e:	movdqu -0x20(%rbx),%xmm0
   2ac93:	movups %xmm0,-0x10(%rbx)
   2ac97:	cmp    $0xfffffff6,%edx
   2ac9a:	jbe    2aca0 <JS_CallInternal+0x48d0>
   2ac9c:	addl   $0x1,-0x4(%rax)
   2aca0:	mov    %rax,-0x20(%rbx)
   2aca4:	add    $0x1,%r13
   2aca8:	add    $0x10,%rbx
   2acac:	mov    %rdx,-0x28(%rbx)
   2acb0:	movzbl -0x1(%r13),%eax
   2acb5:	mov    %rax,%r12
   2acb8:	mov    (%r15,%rax,8),%rax
   2acbc:	jmp    *%rax
   2acbe:	endbr64
   2acc2:	movdqu -0x30(%rbx),%xmm1
   2acc7:	movdqu -0x40(%rbx),%xmm0
   2accc:	add    $0x1,%r13
   2acd0:	movups %xmm1,-0x40(%rbx)
   2acd4:	movdqu -0x20(%rbx),%xmm1
   2acd9:	movups %xmm1,-0x30(%rbx)
   2acdd:	movdqu -0x10(%rbx),%xmm1
   2ace2:	movups %xmm0,-0x10(%rbx)
   2ace6:	movups %xmm1,-0x20(%rbx)
   2acea:	movzbl -0x1(%r13),%eax
   2acef:	mov    %rax,%r12
   2acf2:	mov    (%r15,%rax,8),%rax
   2acf6:	jmp    *%rax
   2acf8:	endbr64
   2acfc:	movdqu -0x20(%rbx),%xmm1
   2ad01:	movdqu -0x30(%rbx),%xmm0
   2ad06:	add    $0x1,%r13
   2ad0a:	movups %xmm1,-0x30(%rbx)
   2ad0e:	movdqu -0x10(%rbx),%xmm1
   2ad13:	movups %xmm0,-0x10(%rbx)
   2ad17:	movups %xmm1,-0x20(%rbx)
   2ad1b:	movzbl -0x1(%r13),%eax
   2ad20:	mov    %rax,%r12
   2ad23:	mov    (%r15,%rax,8),%rax
   2ad27:	jmp    *%rax
   2ad29:	endbr64
   2ad2d:	movdqu -0x40(%rbx),%xmm1
   2ad32:	movdqu -0x50(%rbx),%xmm0
   2ad37:	add    $0x1,%r13
   2ad3b:	movups %xmm1,-0x50(%rbx)
   2ad3f:	movdqu -0x30(%rbx),%xmm1
   2ad44:	movups %xmm1,-0x40(%rbx)
   2ad48:	movdqu -0x20(%rbx),%xmm1
   2ad4d:	movups %xmm1,-0x30(%rbx)
   2ad51:	movdqu -0x10(%rbx),%xmm1
   2ad56:	movups %xmm0,-0x10(%rbx)
   2ad5a:	movups %xmm1,-0x20(%rbx)
   2ad5e:	movzbl -0x1(%r13),%eax
   2ad63:	mov    %rax,%r12
   2ad66:	mov    (%r15,%rax,8),%rax
   2ad6a:	jmp    *%rax
   2ad6c:	endbr64
   2ad70:	mov    -0x28(%rbx),%rax
   2ad74:	mov    -0x30(%rbx),%rcx
   2ad78:	cmp    $0xfffffff6,%eax
   2ad7b:	jbe    2ad8e <JS_CallInternal+0x49be>
   2ad7d:	mov    -0x4(%rcx),%esi
   2ad80:	lea    -0x1(%rsi),%edx
   2ad83:	mov    %edx,-0x4(%rcx)
   2ad86:	test   %edx,%edx
   2ad88:	jle    2ed90 <JS_CallInternal+0x89c0>
   2ad8e:	movdqu -0x20(%rbx),%xmm0
   2ad93:	add    $0x1,%r13
   2ad97:	sub    $0x10,%rbx
   2ad9b:	movups %xmm0,-0x20(%rbx)
   2ad9f:	movdqu (%rbx),%xmm0
   2ada3:	movups %xmm0,-0x10(%rbx)
   2ada7:	movzbl -0x1(%r13),%eax
   2adac:	mov    %rax,%r12
   2adaf:	mov    (%r15,%rax,8),%rax
   2adb3:	jmp    *%rax
   2adb5:	endbr64
   2adb9:	mov    -0x18(%rbx),%rax
   2adbd:	mov    -0x20(%rbx),%rcx
   2adc1:	cmp    $0xfffffff6,%eax
   2adc4:	jbe    2add7 <JS_CallInternal+0x4a07>
   2adc6:	mov    -0x4(%rcx),%esi
   2adc9:	lea    -0x1(%rsi),%edx
   2adcc:	mov    %edx,-0x4(%rcx)
   2adcf:	test   %edx,%edx
   2add1:	jle    2ed7c <JS_CallInternal+0x89ac>
   2add7:	movdqu -0x10(%rbx),%xmm0
   2addc:	add    $0x1,%r13
   2ade0:	sub    $0x10,%rbx
   2ade4:	movups %xmm0,-0x10(%rbx)
   2ade8:	movzbl -0x1(%r13),%eax
   2aded:	mov    %rax,%r12
   2adf0:	mov    (%r15,%rax,8),%rax
   2adf4:	jmp    *%rax
   2adf6:	endbr64
   2adfa:	mov    -0x8(%rbx),%rax
   2adfe:	sub    $0x10,%rbx
   2ae02:	mov    (%rbx),%rcx
   2ae05:	cmp    $0xfffffff6,%eax
   2ae08:	jbe    2ae1b <JS_CallInternal+0x4a4b>
   2ae0a:	mov    -0x4(%rcx),%esi
   2ae0d:	lea    -0x1(%rsi),%edx
   2ae10:	mov    %edx,-0x4(%rcx)
   2ae13:	test   %edx,%edx
   2ae15:	jle    2ed68 <JS_CallInternal+0x8998>
   2ae1b:	movzbl 0x0(%r13),%eax
   2ae20:	add    $0x1,%r13
   2ae24:	mov    %rax,%r12
   2ae27:	mov    (%r15,%rax,8),%rax
   2ae2b:	jmp    *%rax
   2ae2d:	endbr64
   2ae31:	mov    -0x164(%rbp),%ecx
   2ae37:	movzwl 0x0(%r13),%eax
   2ae3c:	lea    0x2(%r13),%r10
   2ae40:	mov    %r14,%rdi
   2ae43:	mov    %r10,-0x1f0(%rbp)
   2ae4a:	cmp    %ecx,%eax
   2ae4c:	cmovg  %ecx,%eax
   2ae4f:	sub    %eax,%ecx
   2ae51:	movslq %eax,%rdx
   2ae54:	shl    $0x4,%rdx
   2ae58:	mov    %ecx,%esi
   2ae5a:	add    -0x178(%rbp),%rdx
   2ae61:	call   4ee90 <js_create_array>
   2ae66:	mov    -0x1f0(%rbp),%r10
   2ae6d:	mov    %rdx,0x8(%rbx)
   2ae71:	cmpl   $0x6,0x8(%rbx)
   2ae75:	mov    %rax,(%rbx)
   2ae78:	je     2f4c2 <JS_CallInternal+0x90f2>
   2ae7e:	movzbl 0x2(%r13),%eax
   2ae83:	add    $0x10,%rbx
   2ae87:	add    $0x3,%r13
   2ae8b:	mov    %rax,%r12
   2ae8e:	mov    (%r15,%rax,8),%rax
   2ae92:	jmp    *%rax
   2ae94:	endbr64
   2ae98:	mov    -0x18(%rbx),%rdx
   2ae9c:	mov    -0x20(%rbx),%rax
   2aea0:	cmp    $0xfffffff6,%edx
   2aea3:	jbe    2aea9 <JS_CallInternal+0x4ad9>
   2aea5:	addl   $0x1,-0x4(%rax)
   2aea9:	mov    %rdx,0x8(%rbx)
   2aead:	mov    -0x8(%rbx),%rdx
   2aeb1:	mov    %rax,(%rbx)
   2aeb4:	mov    -0x10(%rbx),%rax
   2aeb8:	cmp    $0xfffffff6,%edx
   2aebb:	jbe    2aec1 <JS_CallInternal+0x4af1>
   2aebd:	addl   $0x1,-0x4(%rax)
   2aec1:	mov    %rax,0x10(%rbx)
   2aec5:	add    $0x1,%r13
   2aec9:	add    $0x20,%rbx
   2aecd:	mov    %rdx,-0x8(%rbx)
   2aed1:	movzbl -0x1(%r13),%eax
   2aed6:	mov    %rax,%r12
   2aed9:	mov    (%r15,%rax,8),%rax
   2aedd:	jmp    *%rax
   2aedf:	endbr64
   2aee3:	mov    -0x28(%rbx),%rdx
   2aee7:	mov    -0x30(%rbx),%rax
   2aeeb:	cmp    $0xfffffff6,%edx
   2aeee:	jbe    2aef4 <JS_CallInternal+0x4b24>
   2aef0:	addl   $0x1,-0x4(%rax)
   2aef4:	mov    %rdx,0x8(%rbx)
   2aef8:	mov    -0x18(%rbx),%rdx
   2aefc:	mov    %rax,(%rbx)
   2aeff:	mov    -0x20(%rbx),%rax
   2af03:	cmp    $0xfffffff6,%edx
   2af06:	jbe    2af0c <JS_CallInternal+0x4b3c>
   2af08:	addl   $0x1,-0x4(%rax)
   2af0c:	mov    %rdx,0x18(%rbx)
   2af10:	mov    -0x8(%rbx),%rdx
   2af14:	mov    %rax,0x10(%rbx)
   2af18:	mov    -0x10(%rbx),%rax
   2af1c:	cmp    $0xfffffff6,%edx
   2af1f:	jbe    2af25 <JS_CallInternal+0x4b55>
   2af21:	addl   $0x1,-0x4(%rax)
   2af25:	mov    %rax,0x20(%rbx)
   2af29:	add    $0x1,%r13
   2af2d:	add    $0x30,%rbx
   2af31:	mov    %rdx,-0x8(%rbx)
   2af35:	movzbl -0x1(%r13),%eax
   2af3a:	mov    %rax,%r12
   2af3d:	mov    (%r15,%rax,8),%rax
   2af41:	jmp    *%rax
   2af43:	endbr64
   2af47:	mov    -0x8(%rbx),%rdx
   2af4b:	mov    -0x10(%rbx),%rax
   2af4f:	cmp    $0xfffffff6,%edx
   2af52:	jbe    2af58 <JS_CallInternal+0x4b88>
   2af54:	addl   $0x1,-0x4(%rax)
   2af58:	mov    %rax,(%rbx)
   2af5b:	add    $0x1,%r13
   2af5f:	add    $0x10,%rbx
   2af63:	mov    %rdx,-0x8(%rbx)
   2af67:	movzbl -0x1(%r13),%eax
   2af6c:	mov    %rax,%r12
   2af6f:	mov    (%r15,%rax,8),%rax
   2af73:	jmp    *%rax
   2af75:	endbr64
   2af79:	movdqu -0x20(%rbx),%xmm2
   2af7e:	movdqu -0x40(%rbx),%xmm1
   2af83:	add    $0x1,%r13
   2af87:	movdqu -0x30(%rbx),%xmm0
   2af8c:	movups %xmm2,-0x40(%rbx)
   2af90:	movdqu -0x10(%rbx),%xmm2
   2af95:	movups %xmm1,-0x20(%rbx)
   2af99:	movups %xmm2,-0x30(%rbx)
   2af9d:	movups %xmm0,-0x10(%rbx)
   2afa1:	movzbl -0x1(%r13),%eax
   2afa6:	mov    %rax,%r12
   2afa9:	mov    (%r15,%rax,8),%rax
   2afad:	jmp    *%rax
   2afaf:	endbr64
   2afb3:	movdqu -0x20(%rbx),%xmm0
   2afb8:	movdqu -0x10(%rbx),%xmm1
   2afbd:	add    $0x1,%r13
   2afc1:	movups %xmm1,-0x20(%rbx)
   2afc5:	movups %xmm0,-0x10(%rbx)
   2afc9:	movzbl -0x1(%r13),%eax
   2afce:	mov    %rax,%r12
   2afd1:	mov    (%r15,%rax,8),%rax
   2afd5:	jmp    *%rax
   2afd7:	endbr64
   2afdb:	movdqu -0x30(%rbx),%xmm1
   2afe0:	movdqu -0x20(%rbx),%xmm0
   2afe5:	add    $0x1,%r13
   2afe9:	movups %xmm1,-0x20(%rbx)
   2afed:	movdqu -0x40(%rbx),%xmm1
   2aff2:	movups %xmm1,-0x30(%rbx)
   2aff6:	movdqu -0x50(%rbx),%xmm1
   2affb:	movups %xmm0,-0x50(%rbx)
   2afff:	movups %xmm1,-0x40(%rbx)
   2b003:	movzbl -0x1(%r13),%eax
   2b008:	mov    %rax,%r12
   2b00b:	mov    (%r15,%rax,8),%rax
   2b00f:	jmp    *%rax
   2b011:	endbr64
   2b015:	movdqu -0x30(%rbx),%xmm1
   2b01a:	movdqu -0x20(%rbx),%xmm0
   2b01f:	add    $0x1,%r13
   2b023:	movups %xmm1,-0x20(%rbx)
   2b027:	movdqu -0x40(%rbx),%xmm1
   2b02c:	movups %xmm0,-0x40(%rbx)
   2b030:	movups %xmm1,-0x30(%rbx)
   2b034:	movzbl -0x1(%r13),%eax
   2b039:	mov    %rax,%r12
   2b03c:	mov    (%r15,%rax,8),%rax
   2b040:	jmp    *%rax
   2b042:	endbr64
   2b046:	jmp    267ad <JS_CallInternal+0x3dd>
   2b04b:	endbr64
   2b04f:	mov    0x30(%r14),%rsi
   2b053:	movzwl 0x0(%r13),%r9d
   2b058:	lea    0x2(%r13),%r10
   2b05c:	xor    %ecx,%ecx
   2b05e:	mov    $0x2,%edx
   2b063:	mov    %r14,%rdi
   2b066:	mov    %r10,-0x1f0(%rbp)
   2b06d:	addl   $0x1,-0x4(%rsi)
   2b071:	mov    %r9,%r8
   2b074:	shl    $0x4,%r8
   2b078:	mov    %r9d,-0x210(%rbp)
   2b07f:	sub    %r8,%rbx
   2b082:	mov    %r9,-0x220(%rbp)
   2b089:	mov    %r8,-0x198(%rbp)
   2b090:	mov    %rbx,%r12
   2b093:	call   4c070 <JS_NewObjectFromShape>
   2b098:	mov    -0x198(%rbp),%r8
   2b09f:	mov    -0x1f0(%rbp),%r10
   2b0a6:	cmp    $0x6,%edx
   2b0a9:	mov    %rdx,-0x188(%rbp)
   2b0b0:	mov    -0x210(%rbp),%r9d
   2b0b7:	mov    %rax,%rbx
   2b0ba:	je     2eb12 <JS_CallInternal+0x8742>
   2b0c0:	test   %r9d,%r9d
   2b0c3:	jne    2dbf8 <JS_CallInternal+0x7828>
   2b0c9:	mov    %rbx,%rax
   2b0cc:	mov    %rbx,-0x198(%rbp)
   2b0d3:	lea    0x10(%r12),%rbx
   2b0d8:	add    $0x3,%r13
   2b0dc:	mov    %rax,(%r12)
   2b0e0:	mov    -0x188(%rbp),%rax
   2b0e7:	mov    %rax,0x8(%r12)
   2b0ec:	movzbl -0x1(%r13),%eax
   2b0f1:	mov    %rax,%r12
   2b0f4:	mov    (%r15,%rax,8),%rax
   2b0f8:	jmp    *%rax
   2b0fa:	endbr64
   2b0fe:	movswl 0x0(%r13),%eax
   2b103:	add    $0x10,%rbx
   2b107:	add    $0x3,%r13
   2b10b:	movq   $0x0,-0x8(%rbx)
   2b113:	mov    %rax,-0x10(%rbx)
   2b117:	movzbl -0x1(%r13),%eax
   2b11c:	mov    %rax,%r12
   2b11f:	mov    (%r15,%rax,8),%rax
   2b123:	jmp    *%rax
   2b125:	endbr64
   2b129:	mov    -0x8(%rbx),%rax
   2b12d:	mov    -0x18(%rbx),%r10
   2b131:	mov    -0x20(%rbx),%r9
   2b135:	mov    -0x10(%rbx),%r11
   2b139:	mov    %rax,-0x1f0(%rbp)
   2b140:	cmp    $0xffffffff,%r10d
   2b144:	jne    2b1b0 <JS_CallInternal+0x4de0>
   2b146:	cmpw   $0x1a,0x12(%r9)
   2b14c:	jne    2b1b0 <JS_CallInternal+0x4de0>
   2b14e:	mov    -0x1f0(%rbp),%eax
   2b154:	test   %eax,%eax
   2b156:	jne    2e19d <JS_CallInternal+0x7dcd>
   2b15c:	cmp    0x38(%r9),%r11d
   2b160:	jae    2b252 <JS_CallInternal+0x4e82>
   2b166:	mov    0x30(%r9),%rax
   2b16a:	mov    %r11d,%r11d
   2b16d:	mov    (%rax,%r11,4),%r12d
   2b171:	mov    -0x4(%r9),%eax
   2b175:	sub    $0x1,%eax
   2b178:	mov    %eax,-0x4(%r9)
   2b17c:	test   %eax,%eax
   2b17e:	jle    30d8b <JS_CallInternal+0xa9bb>
   2b184:	mov    %r12,-0x20(%rbx)
   2b188:	add    $0x1,%r13
   2b18c:	sub    $0x10,%rbx
   2b190:	movq   $0x0,-0x8(%rbx)
   2b198:	movzbl -0x1(%r13),%eax
   2b19d:	mov    %rax,%r12
   2b1a0:	mov    (%r15,%rax,8),%rax
   2b1a4:	jmp    *%rax
   2b1a6:	cs nopw 0x0(%rax,%rax,1)
   2b1b0:	mov    -0x150(%rbp),%rdi
   2b1b7:	mov    $0x43,%edx
   2b1bc:	mov    %r13,%rsi
   2b1bf:	call   14d90 <typed_deopt>
   2b1c4:	mov    -0x8(%rbx),%rax
   2b1c8:	mov    -0x18(%rbx),%r10
   2b1cc:	mov    -0x20(%rbx),%r9
   2b1d0:	mov    -0x10(%rbx),%r11
   2b1d4:	mov    %rax,-0x1f0(%rbp)
   2b1db:	cmp    $0xffffffff,%r10d
   2b1df:	jne    2b29b <JS_CallInternal+0x4ecb>
   2b1e5:	test   %eax,%eax
   2b1e7:	jne    3170b <JS_CallInternal+0xb33b>
   2b1ed:	cmpw   $0x2,0x12(%r9)
   2b1f3:	jne    2b252 <JS_CallInternal+0x4e82>
   2b1f5:	cmp    0x38(%r9),%r11d
   2b1f9:	jae    2b29b <JS_CallInternal+0x4ecb>
   2b1ff:	mov    %r11d,%r11d
   2b202:	shl    $0x4,%r11
   2b206:	add    0x30(%r9),%r11
   2b20a:	mov    0x8(%r11),%r12
   2b20e:	mov    (%r11),%rax
   2b211:	cmp    $0xfffffff6,%r12d
   2b215:	jbe    2b21b <JS_CallInternal+0x4e4b>
   2b217:	addl   $0x1,-0x4(%rax)
   2b21b:	cmp    $0xfffffff6,%r10d
   2b21f:	jbe    2b234 <JS_CallInternal+0x4e64>
   2b221:	mov    -0x4(%r9),%ecx
   2b225:	lea    -0x1(%rcx),%edx
   2b228:	mov    %edx,-0x4(%r9)
   2b22c:	test   %edx,%edx
   2b22e:	jle    2da30 <JS_CallInternal+0x7660>
   2b234:	mov    %r12,-0x18(%rbx)
   2b238:	add    $0x1,%r13
   2b23c:	sub    $0x10,%rbx
   2b240:	mov    %rax,-0x10(%rbx)
   2b244:	movzbl -0x1(%r13),%eax
   2b249:	mov    %rax,%r12
   2b24c:	mov    (%r15,%rax,8),%rax
   2b250:	jmp    *%rax
   2b252:	cmp    $0x43,%r12d
   2b256:	jne    2b29b <JS_CallInternal+0x4ecb>
   2b258:	mov    -0x1f0(%rbp),%rdi
   2b25f:	mov    %r9,%rdx
   2b262:	mov    %r11,%rcx
   2b265:	mov    %r13,%rsi
   2b268:	mov    %r10,-0x220(%rbp)
   2b26f:	mov    %rdi,%r8
   2b272:	mov    -0x150(%rbp),%rdi
   2b279:	mov    %r9,-0x210(%rbp)
   2b280:	call   19de0 <typed_get_extra.isra.0>
   2b285:	mov    -0x210(%rbp),%r9
   2b28c:	mov    -0x220(%rbp),%r10
   2b293:	cmp    $0x4,%edx
   2b296:	mov    %rdx,%r12
   2b299:	jne    2b21b <JS_CallInternal+0x4e4b>
   2b29b:	mov    -0x160(%rbp),%rax
   2b2a2:	mov    %r10,%rdx
   2b2a5:	mov    %r11,%rcx
   2b2a8:	mov    %r9,%rsi
   2b2ab:	mov    -0x1f0(%rbp),%rdi
   2b2b2:	mov    %r9,-0x220(%rbp)
   2b2b9:	mov    %r13,0x30(%rax)
   2b2bd:	mov    %rdi,%r8
   2b2c0:	mov    %r14,%rdi
   2b2c3:	mov    %r10,-0x210(%rbp)
   2b2ca:	call   31e90 <JS_GetPropertyValue>
   2b2cf:	mov    %rdx,%r12
   2b2d2:	cmp    $0x6,%edx
   2b2d5:	je     2ecf3 <JS_CallInternal+0x8923>
   2b2db:	mov    -0x210(%rbp),%r10
   2b2e2:	mov    -0x220(%rbp),%r9
   2b2e9:	jmp    2b21b <JS_CallInternal+0x4e4b>
   2b2ee:	endbr64
   2b2f2:	mov    -0x8(%rbx),%rax
   2b2f6:	mov    -0x18(%rbx),%r10
   2b2fa:	mov    -0x20(%rbx),%r9
   2b2fe:	mov    -0x10(%rbx),%r11
   2b302:	mov    %rax,-0x1f0(%rbp)
   2b309:	cmp    $0xffffffff,%r10d
   2b30d:	jne    2b1b0 <JS_CallInternal+0x4de0>
   2b313:	cmpw   $0x17,0x12(%r9)
   2b319:	jne    2b1b0 <JS_CallInternal+0x4de0>
   2b31f:	mov    -0x1f0(%rbp),%eax
   2b325:	test   %eax,%eax
   2b327:	jne    2e19d <JS_CallInternal+0x7dcd>
   2b32d:	cmp    0x38(%r9),%r11d
   2b331:	jae    2b252 <JS_CallInternal+0x4e82>
   2b337:	mov    0x30(%r9),%rax
   2b33b:	mov    %r11d,%r11d
   2b33e:	movzbl (%rax,%r11,1),%r12d
   2b343:	mov    -0x4(%r9),%eax
   2b347:	sub    $0x1,%eax
   2b34a:	mov    %eax,-0x4(%r9)
   2b34e:	test   %eax,%eax
   2b350:	jle    31038 <JS_CallInternal+0xac68>
   2b356:	mov    %r12,-0x20(%rbx)
   2b35a:	add    $0x1,%r13
   2b35e:	sub    $0x10,%rbx
   2b362:	movq   $0x0,-0x8(%rbx)
   2b36a:	movzbl -0x1(%r13),%eax
   2b36f:	mov    %rax,%r12
   2b372:	mov    (%r15,%rax,8),%rax
   2b376:	jmp    *%rax
   2b378:	endbr64
   2b37c:	jmp    266c0 <JS_CallInternal+0x2f0>
   2b381:	endbr64
   2b385:	mov    -0x8(%rbx),%rcx
   2b389:	mov    -0x18(%rbx),%rsi
   2b38d:	mov    -0x20(%rbx),%rax
   2b391:	mov    -0x10(%rbx),%rdx
   2b395:	mov    %ecx,%edi
   2b397:	or     %esi,%edi
   2b399:	jne    2f17d <JS_CallInternal+0x8dad>
   2b39f:	cmp    %edx,%eax
   2b3a1:	movq   $0x1,-0x18(%rbx)
   2b3a9:	setl   %al
   2b3ac:	sub    $0x10,%rbx
   2b3b0:	movzbl %al,%eax
   2b3b3:	mov    %rax,-0x10(%rbx)
   2b3b7:	movzbl 0x0(%r13),%eax
   2b3bc:	add    $0x1,%r13
   2b3c0:	mov    %rax,%r12
   2b3c3:	mov    (%r15,%rax,8),%rax
   2b3c7:	jmp    *%rax
   2b3c9:	endbr64
   2b3cd:	mov    -0x8(%rbx),%rdx
   2b3d1:	or     -0x18(%rbx),%edx
   2b3d4:	mov    -0x20(%rbx),%rax
   2b3d8:	mov    -0x10(%rbx),%rcx
   2b3dc:	jne    2ffb8 <JS_CallInternal+0x9be8>
   2b3e2:	xor    %ecx,%eax
   2b3e4:	movq   $0x0,-0x18(%rbx)
   2b3ec:	sub    $0x10,%rbx
   2b3f0:	mov    %rax,-0x10(%rbx)
   2b3f4:	movzbl 0x0(%r13),%eax
   2b3f9:	add    $0x1,%r13
   2b3fd:	mov    %rax,%r12
   2b400:	mov    (%r15,%rax,8),%rax
   2b404:	jmp    *%rax
   2b406:	endbr64
   2b40a:	mov    -0x8(%rbx),%rdx
   2b40e:	or     -0x18(%rbx),%edx
   2b411:	mov    -0x20(%rbx),%rax
   2b415:	mov    -0x10(%rbx),%rcx
   2b419:	jne    2f266 <JS_CallInternal+0x8e96>
   2b41f:	sar    %cl,%eax
   2b421:	movq   $0x0,-0x18(%rbx)
   2b429:	sub    $0x10,%rbx
   2b42d:	mov    %rax,-0x10(%rbx)
   2b431:	movzbl 0x0(%r13),%eax
   2b436:	add    $0x1,%r13
   2b43a:	mov    %rax,%r12
   2b43d:	mov    (%r15,%rax,8),%rax
   2b441:	jmp    *%rax
   2b443:	endbr64
   2b447:	jmp    266c0 <JS_CallInternal+0x2f0>
   2b44c:	endbr64
   2b450:	mov    -0x160(%rbp),%rax
   2b457:	mov    -0x10(%rbx),%rsi
   2b45b:	mov    %r14,%rdi
   2b45e:	mov    -0x8(%rbx),%rdx
   2b462:	mov    %r13,0x30(%rax)
   2b466:	call   72230 <build_for_in_iterator>
   2b46b:	mov    %r13,%r10
   2b46e:	mov    %rax,-0x10(%rbx)
   2b472:	mov    %rdx,-0x8(%rbx)
   2b476:	cmpl   $0x6,-0x8(%rbx)
   2b47a:	je     27110 <JS_CallInternal+0xd40>
   2b480:	movzbl 0x0(%r13),%eax
   2b485:	add    $0x1,%r13
   2b489:	mov    %rax,%r12
   2b48c:	mov    (%r15,%rax,8),%rax
   2b490:	jmp    *%rax
   2b492:	endbr64
   2b496:	mov    -0x8(%rbx),%r11d
   2b49a:	mov    -0x10(%rbx),%rax
   2b49e:	test   %r11d,%r11d
   2b4a1:	jne    2e9c0 <JS_CallInternal+0x85f0>
   2b4a7:	mov    -0x150(%rbp),%rcx
   2b4ae:	cmp    0x20(%rcx),%eax
   2b4b1:	jae    2e9c0 <JS_CallInternal+0x85f0>
   2b4b7:	mov    -0x150(%rbp),%rcx
   2b4be:	mov    %eax,%eax
   2b4c0:	sub    $0x10,%rbx
   2b4c4:	add    0x18(%rcx),%rax
   2b4c8:	lea    0x1(%rax),%r13
   2b4cc:	movzbl (%rax),%eax
   2b4cf:	mov    %rax,%r12
   2b4d2:	jmp    *(%r15,%rax,8)
   2b4d6:	endbr64
   2b4da:	movslq 0x0(%r13),%rax
   2b4de:	mov    -0x150(%rbp),%rcx
   2b4e5:	lea    0x4(%r13),%rdx
   2b4e9:	add    $0x10,%rbx
   2b4ed:	sub    0x18(%rcx),%edx
   2b4f0:	add    %r13,%rax
   2b4f3:	movq   $0x0,-0x8(%rbx)
   2b4fb:	mov    %rdx,-0x10(%rbx)
   2b4ff:	lea    0x1(%rax),%r13
   2b503:	movzbl (%rax),%eax
   2b506:	mov    %rax,%r12
   2b509:	jmp    *(%r15,%rax,8)
   2b50d:	endbr64
   2b511:	movslq 0x0(%r13),%rax
   2b515:	mov    -0x150(%rbp),%rcx
   2b51c:	add    $0x10,%rbx
   2b520:	add    %r13,%rax
   2b523:	sub    0x18(%rcx),%eax
   2b526:	movq   $0x5,-0x8(%rbx)
   2b52e:	add    $0x5,%r13
   2b532:	mov    %rax,-0x10(%rbx)
   2b536:	movzbl -0x1(%r13),%eax
   2b53b:	mov    %rax,%r12
   2b53e:	mov    (%r15,%rax,8),%rax
   2b542:	jmp    *%rax
   2b544:	endbr64
   2b548:	mov    -0x8(%rbx),%rdx
   2b54c:	mov    -0x10(%rbx),%rax
   2b550:	lea    0x1(%r13),%r10
   2b554:	cmp    $0x3,%edx
   2b557:	ja     2e00c <JS_CallInternal+0x7c3c>
   2b55d:	sub    $0x10,%rbx
   2b561:	test   %eax,%eax
   2b563:	jne    2b572 <JS_CallInternal+0x51a2>
   2b565:	movsbl 0x0(%r13),%eax
   2b56a:	sub    $0x1,%eax
   2b56d:	cltq
   2b56f:	add    %rax,%r10
   2b572:	mov    0x1a8(%r14),%eax
   2b579:	sub    $0x1,%eax
   2b57c:	mov    %eax,0x1a8(%r14)
   2b583:	test   %eax,%eax
   2b585:	jle    2f0de <JS_CallInternal+0x8d0e>
   2b58b:	movzbl (%r10),%eax
   2b58f:	lea    0x1(%r10),%r13
   2b593:	mov    %rax,%r12
   2b596:	jmp    *(%r15,%rax,8)
   2b59a:	endbr64
   2b59e:	mov    -0x8(%rbx),%rdx
   2b5a2:	mov    -0x10(%rbx),%rax
   2b5a6:	lea    0x1(%r13),%r10
   2b5aa:	cmp    $0x3,%edx
   2b5ad:	ja     2dfee <JS_CallInternal+0x7c1e>
   2b5b3:	sub    $0x10,%rbx
   2b5b7:	test   %eax,%eax
   2b5b9:	je     2b5c8 <JS_CallInternal+0x51f8>
   2b5bb:	movsbl 0x0(%r13),%eax
   2b5c0:	sub    $0x1,%eax
   2b5c3:	cltq
   2b5c5:	add    %rax,%r10
   2b5c8:	mov    0x1a8(%r14),%eax
   2b5cf:	sub    $0x1,%eax
   2b5d2:	mov    %eax,0x1a8(%r14)
   2b5d9:	test   %eax,%eax
   2b5db:	jle    2f86b <JS_CallInternal+0x949b>
   2b5e1:	movzbl (%r10),%eax
   2b5e5:	lea    0x1(%r10),%r13
   2b5e9:	mov    %rax,%r12
   2b5ec:	jmp    *(%r15,%rax,8)
   2b5f0:	endbr64
   2b5f4:	mov    -0x8(%rbx),%rdx
   2b5f8:	mov    -0x10(%rbx),%rax
   2b5fc:	lea    0x4(%r13),%r10
   2b600:	cmp    $0x3,%edx
   2b603:	ja     2dfd0 <JS_CallInternal+0x7c00>
   2b609:	sub    $0x10,%rbx
   2b60d:	test   %eax,%eax
   2b60f:	jne    2b61d <JS_CallInternal+0x524d>
   2b611:	mov    0x0(%r13),%eax
   2b615:	sub    $0x4,%eax
   2b618:	cltq
   2b61a:	add    %rax,%r10
   2b61d:	mov    0x1a8(%r14),%eax
   2b624:	sub    $0x1,%eax
   2b627:	mov    %eax,0x1a8(%r14)
   2b62e:	test   %eax,%eax
   2b630:	jle    2f50f <JS_CallInternal+0x913f>
   2b636:	movzbl (%r10),%eax
   2b63a:	lea    0x1(%r10),%r13
   2b63e:	mov    %rax,%r12
   2b641:	jmp    *(%r15,%rax,8)
   2b645:	endbr64
   2b649:	movslq 0x0(%r13),%rax
   2b64d:	movq   $0x7,0x8(%rbx)
   2b655:	add    $0x5,%r13
   2b659:	add    $0x10,%rbx
   2b65d:	mov    %rax,-0x10(%rbx)
   2b661:	movzbl -0x1(%r13),%eax
   2b666:	mov    %rax,%r12
   2b669:	mov    (%r15,%rax,8),%rax
   2b66d:	jmp    *%rax
   2b66f:	endbr64
   2b673:	mov    -0x8(%rbx),%rax
   2b677:	or     -0x18(%rbx),%eax
   2b67a:	mov    -0x20(%rbx),%rcx
   2b67e:	mov    -0x10(%rbx),%rdx
   2b682:	jne    2b70b <JS_CallInternal+0x533b>
   2b688:	pxor   %xmm0,%xmm0
   2b68c:	pxor   %xmm1,%xmm1
   2b690:	cvtsi2sd %ecx,%xmm0
   2b694:	cvtsi2sd %edx,%xmm1
   2b698:	divsd  %xmm1,%xmm0
   2b69c:	comisd 0xb6e1c(%rip),%xmm0        # e24c0 <__PRETTY_FUNCTION__.0+0xc0>
   2b6a4:	movq   %xmm0,%rax
   2b6a9:	jb     2d541 <JS_CallInternal+0x7171>
   2b6af:	movsd  0xb6e11(%rip),%xmm1        # e24c8 <__PRETTY_FUNCTION__.0+0xc8>
   2b6b7:	comisd %xmm0,%xmm1
   2b6bb:	jb     2d541 <JS_CallInternal+0x7171>
   2b6c1:	cvttsd2si %xmm0,%ecx
   2b6c5:	pxor   %xmm7,%xmm7
   2b6c9:	mov    $0x8,%edx
   2b6ce:	cvtsi2sd %ecx,%xmm7
   2b6d2:	movq   %xmm7,%rsi
   2b6d7:	mov    %ecx,%ecx
   2b6d9:	cmp    %rsi,%rax
   2b6dc:	mov    $0x0,%esi
   2b6e1:	cmove  %rsi,%rdx
   2b6e5:	cmove  %rcx,%rax
   2b6e9:	mov    %rax,-0x20(%rbx)
   2b6ed:	add    $0x1,%r13
   2b6f1:	sub    $0x10,%rbx
   2b6f5:	mov    %rdx,-0x8(%rbx)
   2b6f9:	movzbl -0x1(%r13),%eax
   2b6fe:	mov    %rax,%r12
   2b701:	mov    (%r15,%rax,8),%rax
   2b705:	jmp    *%rax
   2b707:	endbr64
   2b70b:	mov    -0x160(%rbp),%rax
   2b712:	mov    %r12d,%edx
   2b715:	mov    %rbx,%rsi
   2b718:	mov    %r14,%rdi
   2b71b:	mov    %r13,0x30(%rax)
   2b71f:	call   585b0 <js_binary_arith_slow>
   2b724:	test   %eax,%eax
   2b726:	jne    31030 <JS_CallInternal+0xac60>
   2b72c:	movzbl 0x0(%r13),%eax
   2b731:	sub    $0x10,%rbx
   2b735:	add    $0x1,%r13
   2b739:	mov    %rax,%r12
   2b73c:	mov    (%r15,%rax,8),%rax
   2b740:	jmp    *%rax
   2b742:	endbr64
   2b746:	mov    -0x8(%rbx),%rdx
   2b74a:	mov    -0x18(%rbx),%rsi
   2b74e:	mov    -0x20(%rbx),%rax
   2b752:	mov    -0x10(%rbx),%rcx
   2b756:	mov    %edx,%edi
   2b758:	or     %esi,%edi
   2b75a:	jne    2fe19 <JS_CallInternal+0x9a49>
   2b760:	movslq %eax,%rdx
   2b763:	movslq %ecx,%rsi
   2b766:	sub    %ecx,%eax
   2b768:	sub    %rsi,%rdx
   2b76b:	movslq %eax,%rcx
   2b76e:	cmp    %rdx,%rcx
   2b771:	jne    2fdfe <JS_CallInternal+0x9a2e>
   2b777:	mov    %eax,%eax
   2b779:	movq   $0x0,-0x18(%rbx)
   2b781:	mov    %rax,-0x20(%rbx)
   2b785:	movzbl 0x0(%r13),%eax
   2b78a:	sub    $0x10,%rbx
   2b78e:	add    $0x1,%r13
   2b792:	mov    %rax,%r12
   2b795:	mov    (%r15,%rax,8),%rax
   2b799:	jmp    *%rax
   2b79b:	endbr64
   2b79f:	mov    -0x8(%rbx),%rax
   2b7a3:	mov    -0x18(%rbx),%rdx
   2b7a7:	mov    -0x20(%rbx),%rsi
   2b7ab:	mov    -0x10(%rbx),%rcx
   2b7af:	mov    %eax,%edi
   2b7b1:	or     %edx,%edi
   2b7b3:	jne    2f2da <JS_CallInternal+0x8f0a>
   2b7b9:	movslq %ecx,%rdx
   2b7bc:	movslq %esi,%rax
   2b7bf:	imul   %rdx,%rax
   2b7c3:	movslq %eax,%rdx
   2b7c6:	cmp    %rax,%rdx
   2b7c9:	jne    2f2bb <JS_CallInternal+0x8eeb>
   2b7cf:	test   %rdx,%rdx
   2b7d2:	je     304eb <JS_CallInternal+0xa11b>
   2b7d8:	and    $0xffffffff,%eax
   2b7db:	movq   $0x0,-0x18(%rbx)
   2b7e3:	sub    $0x10,%rbx
   2b7e7:	mov    %rax,-0x10(%rbx)
   2b7eb:	movzbl 0x0(%r13),%eax
   2b7f0:	add    $0x1,%r13
   2b7f4:	mov    %rax,%r12
   2b7f7:	mov    (%r15,%rax,8),%rax
   2b7fb:	jmp    *%rax
   2b7fd:	endbr64
   2b801:	movzbl 0x0(%r13),%r12d
   2b806:	mov    -0x8(%rbx),%rdx
   2b80a:	lea    0x1(%r13),%r10
   2b80e:	mov    -0x10(%rbx),%rcx
   2b812:	shl    $0x4,%r12
   2b816:	add    -0x170(%rbp),%r12
   2b81d:	mov    %edx,%esi
   2b81f:	mov    0x8(%r12),%rax
   2b824:	or     %eax,%esi
   2b826:	jne    30034 <JS_CallInternal+0x9c64>
   2b82c:	mov    (%r12),%rax
   2b830:	movslq %ecx,%rsi
   2b833:	movslq %eax,%rdx
   2b836:	add    %ecx,%eax
   2b838:	add    %rsi,%rdx
   2b83b:	movslq %eax,%rcx
   2b83e:	cmp    %rdx,%rcx
   2b841:	jne    2ff9f <JS_CallInternal+0x9bcf>
   2b847:	mov    %eax,%eax
   2b849:	mov    %rax,(%r12)
   2b84d:	xor    %eax,%eax
   2b84f:	mov    %rax,0x8(%r12)
   2b854:	sub    $0x10,%rbx
   2b858:	movzbl 0x1(%r13),%eax
   2b85d:	add    $0x2,%r13
   2b861:	mov    %rax,%r12
   2b864:	mov    (%r15,%rax,8),%rax
   2b868:	jmp    *%rax
   2b86a:	endbr64
   2b86e:	mov    -0x8(%rbx),%rax
   2b872:	or     -0x18(%rbx),%eax
   2b875:	mov    -0x20(%rbx),%rsi
   2b879:	mov    -0x10(%rbx),%rdx
   2b87d:	jne    2b70b <JS_CallInternal+0x533b>
   2b883:	mov    %esi,%eax
   2b885:	mov    %edx,%ecx
   2b887:	test   %esi,%esi
   2b889:	js     2b70b <JS_CallInternal+0x533b>
   2b88f:	test   %edx,%edx
   2b891:	jle    2b70b <JS_CallInternal+0x533b>
   2b897:	cltd
   2b898:	movq   $0x0,-0x18(%rbx)
   2b8a0:	add    $0x1,%r13
   2b8a4:	sub    $0x10,%rbx
   2b8a8:	idiv   %ecx
   2b8aa:	movslq %edx,%rdx
   2b8ad:	mov    %rdx,-0x10(%rbx)
   2b8b1:	movzbl -0x1(%r13),%eax
   2b8b6:	mov    %rax,%r12
   2b8b9:	mov    (%r15,%rax,8),%rax
   2b8bd:	jmp    *%rax
   2b8bf:	endbr64
   2b8c3:	jmp    266c0 <JS_CallInternal+0x2f0>
   2b8c8:	endbr64
   2b8cc:	jmp    266c0 <JS_CallInternal+0x2f0>
   2b8d1:	endbr64
   2b8d5:	jmp    266c0 <JS_CallInternal+0x2f0>
   2b8da:	endbr64
   2b8de:	mov    -0x150(%rbp),%rcx
   2b8e5:	mov    0x0(%r13),%eax
   2b8e9:	shl    $0x4,%rax
   2b8ed:	add    0x50(%rcx),%rax
   2b8f1:	lea    0x10(%rbx),%rcx
   2b8f5:	mov    (%rax),%rdx
   2b8f8:	mov    0x8(%rax),%rax
   2b8fc:	cmp    $0xfffffff6,%eax
   2b8ff:	jbe    2b905 <JS_CallInternal+0x5535>
   2b901:	addl   $0x1,-0x4(%rdx)
   2b905:	mov    %rdx,(%rbx)
   2b908:	add    $0x5,%r13
   2b90c:	mov    %rax,0x8(%rbx)
   2b910:	movzbl -0x1(%r13),%eax
   2b915:	mov    %rcx,%rbx
   2b918:	mov    %rax,%r12
   2b91b:	mov    (%r15,%rax,8),%rax
   2b91f:	jmp    *%rax
   2b921:	endbr64
   2b925:	mov    0x0(%r13),%eax
   2b929:	movq   $0x0,0x8(%rbx)
   2b931:	add    $0x5,%r13
   2b935:	add    $0x10,%rbx
   2b939:	mov    %rax,-0x10(%rbx)
   2b93d:	movzbl -0x1(%r13),%eax
   2b942:	mov    %rax,%r12
   2b945:	mov    (%r15,%rax,8),%rax
   2b949:	jmp    *%rax
   2b94b:	endbr64
   2b94f:	mov    -0x8(%rbx),%rax
   2b953:	mov    0x0(%r13),%ecx
   2b957:	lea    0x4(%r13),%r10
   2b95b:	mov    -0x10(%rbx),%r9
   2b95f:	cmp    $0xffffffff,%eax
   2b962:	jne    2d64d <JS_CallInternal+0x727d>
   2b968:	mov    %r9,%r8
   2b96b:	nopl   0x0(%rax,%rax,1)
   2b970:	mov    0x18(%r8),%rdi
   2b974:	mov    0x18(%rdi),%esi
   2b977:	mov    %esi,%edx
   2b979:	and    %ecx,%edx
   2b97b:	mov    0x38(%rdi,%rdx,4),%edx
   2b97f:	test   %rdx,%rdx
   2b982:	je     2cefd <JS_CallInternal+0x6b2d>
   2b988:	lea    0x3c(,%rsi,4),%r11
   2b990:	sub    $0x1,%rdx
   2b994:	lea    (%r11,%rdx,8),%rsi
   2b998:	add    %rdi,%rsi
   2b99b:	cmp    %ecx,0x4(%rsi)
   2b99e:	jne    2ceef <JS_CallInternal+0x6b1f>
   2b9a4:	mov    0x20(%r8),%rdi
   2b9a8:	cmpb   $0x3f,0x3(%rsi)
   2b9ac:	ja     2d64d <JS_CallInternal+0x727d>
   2b9b2:	shl    $0x4,%rdx
   2b9b6:	add    %rdx,%rdi
   2b9b9:	mov    0x8(%rdi),%rdx
   2b9bd:	mov    (%rdi),%rax
   2b9c0:	cmp    $0xfffffff6,%edx
   2b9c3:	jbe    2b9c9 <JS_CallInternal+0x55f9>
   2b9c5:	addl   $0x1,-0x4(%rax)
   2b9c9:	mov    %rax,(%rbx)
   2b9cc:	add    $0x5,%r13
   2b9d0:	add    $0x10,%rbx
   2b9d4:	mov    %rdx,-0x8(%rbx)
   2b9d8:	movzbl -0x1(%r13),%eax
   2b9dd:	mov    %rax,%r12
   2b9e0:	mov    (%r15,%rax,8),%rax
   2b9e4:	jmp    *%rax
   2b9e6:	endbr64
   2b9ea:	mov    -0x8(%rbx),%rax
   2b9ee:	mov    0x0(%r13),%ecx
   2b9f2:	lea    0x4(%r13),%r10
   2b9f6:	mov    -0x10(%rbx),%r9
   2b9fa:	cmp    $0xffffffff,%eax
   2b9fd:	jne    2d5f4 <JS_CallInternal+0x7224>
   2ba03:	mov    %r9,%r8
   2ba06:	cs nopw 0x0(%rax,%rax,1)
   2ba10:	mov    0x18(%r8),%rdi
   2ba14:	mov    0x18(%rdi),%esi
   2ba17:	mov    %esi,%edx
   2ba19:	and    %ecx,%edx
   2ba1b:	mov    0x38(%rdi,%rdx,4),%edx
   2ba1f:	test   %rdx,%rdx
   2ba22:	je     2ceca <JS_CallInternal+0x6afa>
   2ba28:	lea    0x3c(,%rsi,4),%r11
   2ba30:	sub    $0x1,%rdx
   2ba34:	lea    (%r11,%rdx,8),%rsi
   2ba38:	add    %rdi,%rsi
   2ba3b:	cmp    %ecx,0x4(%rsi)
   2ba3e:	jne    2cebc <JS_CallInternal+0x6aec>
   2ba44:	mov    0x20(%r8),%rdi
   2ba48:	cmpb   $0x3f,0x3(%rsi)
   2ba4c:	ja     2d5f4 <JS_CallInternal+0x7224>
   2ba52:	shl    $0x4,%rdx
   2ba56:	add    %rdx,%rdi
   2ba59:	mov    0x8(%rdi),%rax
   2ba5d:	mov    (%rdi),%r12
   2ba60:	cmp    $0xfffffff6,%eax
   2ba63:	jbe    2ba6b <JS_CallInternal+0x569b>
   2ba65:	addl   $0x1,-0x4(%r12)
   2ba6b:	mov    -0x8(%rbx),%rsi
   2ba6f:	cmp    $0xfffffff6,%esi
   2ba72:	jbe    2ba89 <JS_CallInternal+0x56b9>
   2ba74:	mov    -0x10(%rbx),%rcx
   2ba78:	mov    -0x4(%rcx),%edx
   2ba7b:	sub    $0x1,%edx
   2ba7e:	mov    %edx,-0x4(%rcx)
   2ba81:	test   %edx,%edx
   2ba83:	jle    2ed46 <JS_CallInternal+0x8976>
   2ba89:	mov    %r12,-0x10(%rbx)
   2ba8d:	add    $0x5,%r13
   2ba91:	mov    %rax,-0x8(%rbx)
   2ba95:	movzbl -0x1(%r13),%eax
   2ba9a:	mov    %rax,%r12
   2ba9d:	mov    (%r15,%rax,8),%rax
   2baa1:	jmp    *%rax
   2baa3:	endbr64
   2baa7:	mov    0x0(%r13),%eax
   2baab:	mov    -0x8(%rbx),%r12
   2baaf:	lea    0x4(%r13),%r10
   2bab3:	lea    0x0(%r13,%rax,1),%r11
   2bab8:	mov    -0x10(%rbx),%rax
   2babc:	cmp    $0xffffffff,%r12d
   2bac0:	jne    2f147 <JS_CallInternal+0x8d77>
   2bac6:	mov    0x18(%rax),%rsi
   2baca:	cmpw   $0x1,0x12(%rax)
   2bacf:	je     2e332 <JS_CallInternal+0x7f62>
   2bad5:	mov    0xc(%r11),%ecx
   2bad9:	mov    %rax,%r9
   2badc:	nopl   0x0(%rax)
   2bae0:	mov    0x18(%rsi),%edi
   2bae3:	mov    %edi,%edx
   2bae5:	and    %ecx,%edx
   2bae7:	mov    0x38(%rsi,%rdx,4),%edx
   2baeb:	test   %rdx,%rdx
   2baee:	je     2cf60 <JS_CallInternal+0x6b90>
   2baf4:	lea    0x3c(,%rdi,4),%r8
   2bafc:	sub    $0x1,%rdx
   2bb00:	lea    (%r8,%rdx,8),%rdi
   2bb04:	add    %rsi,%rdi
   2bb07:	cmp    %ecx,0x4(%rdi)
   2bb0a:	jne    2cf52 <JS_CallInternal+0x6b82>
   2bb10:	mov    0x20(%r9),%r8
   2bb14:	cmpb   $0x3f,0x3(%rdi)
   2bb18:	ja     2d69f <JS_CallInternal+0x72cf>
   2bb1e:	shl    $0x4,%rdx
   2bb22:	add    %rdx,%r8
   2bb25:	mov    (%r8),%rcx
   2bb28:	mov    0x8(%r8),%r12
   2bb2c:	mov    %rcx,-0x1f0(%rbp)
   2bb33:	cmp    $0xfffffff6,%r12d
   2bb37:	jbe    2bb3d <JS_CallInternal+0x576d>
   2bb39:	addl   $0x1,-0x4(%rcx)
   2bb3d:	cmp    %r9,%rax
   2bb40:	je     303b3 <JS_CallInternal+0x9fe3>
   2bb46:	sar    $0x4,%rdx
   2bb4a:	mov    0x10(%r14),%rdi
   2bb4e:	mov    %r9,%rcx
   2bb51:	mov    %r11,%rsi
   2bb54:	mov    %edx,%r8d
   2bb57:	mov    %rax,%rdx
   2bb5a:	call   23ba0 <v6_proto_update.isra.0>
   2bb5f:	mov    -0x1f0(%rbp),%rax
   2bb66:	mov    %r12,0x8(%rbx)
   2bb6a:	add    $0x5,%r13
   2bb6e:	add    $0x10,%rbx
   2bb72:	mov    %rax,-0x10(%rbx)
   2bb76:	movzbl -0x1(%r13),%eax
   2bb7b:	mov    %rax,%r12
   2bb7e:	mov    (%r15,%rax,8),%rax
   2bb82:	jmp    *%rax
   2bb84:	endbr64
   2bb88:	mov    0x0(%r13),%eax
   2bb8c:	mov    -0x8(%rbx),%r12
   2bb90:	lea    0x4(%r13),%r10
   2bb94:	lea    0x0(%r13,%rax,1),%r11
   2bb99:	mov    -0x10(%rbx),%rax
   2bb9d:	cmp    $0xffffffff,%r12d
   2bba1:	jne    2f3e1 <JS_CallInternal+0x9011>
   2bba7:	mov    0x18(%rax),%rdi
   2bbab:	cmpw   $0x1,0x12(%rax)
   2bbb0:	je     2e1ce <JS_CallInternal+0x7dfe>
   2bbb6:	mov    0xc(%r11),%ecx
   2bbba:	mov    %rax,%r8
   2bbbd:	nopl   (%rax)
   2bbc0:	mov    0x18(%rdi),%esi
   2bbc3:	mov    %esi,%edx
   2bbc5:	and    %ecx,%edx
   2bbc7:	mov    0x38(%rdi,%rdx,4),%edx
   2bbcb:	test   %rdx,%rdx
   2bbce:	je     2cf8f <JS_CallInternal+0x6bbf>
   2bbd4:	lea    0x3c(,%rsi,4),%r9
   2bbdc:	sub    $0x1,%rdx
   2bbe0:	lea    (%r9,%rdx,8),%rsi
   2bbe4:	add    %rdi,%rsi
   2bbe7:	cmp    %ecx,0x4(%rsi)
   2bbea:	jne    2cf81 <JS_CallInternal+0x6bb1>
   2bbf0:	mov    0x20(%r8),%r9
   2bbf4:	cmpb   $0x3f,0x3(%rsi)
   2bbf8:	ja     2d75e <JS_CallInternal+0x738e>
   2bbfe:	mov    %rdx,%rcx
   2bc01:	shl    $0x4,%rcx
   2bc05:	add    %rcx,%r9
   2bc08:	mov    0x8(%r9),%r12
   2bc0c:	mov    (%r9),%rdx
   2bc0f:	cmp    $0xfffffff6,%r12d
   2bc13:	jbe    2bc19 <JS_CallInternal+0x5849>
   2bc15:	addl   $0x1,-0x4(%rdx)
   2bc19:	cmp    %r8,%rax
   2bc1c:	je     30641 <JS_CallInternal+0xa271>
   2bc22:	mov    %rdx,%rax
   2bc25:	mov    -0x8(%rbx),%rsi
   2bc29:	cmp    $0xfffffff6,%esi
   2bc2c:	jbe    2bc43 <JS_CallInternal+0x5873>
   2bc2e:	mov    -0x10(%rbx),%rcx
   2bc32:	mov    -0x4(%rcx),%edx
   2bc35:	sub    $0x1,%edx
   2bc38:	mov    %edx,-0x4(%rcx)
   2bc3b:	test   %edx,%edx
   2bc3d:	jle    2ecbd <JS_CallInternal+0x88ed>
   2bc43:	mov    %r12,-0x8(%rbx)
   2bc47:	add    $0x5,%r13
   2bc4b:	mov    %rax,-0x10(%rbx)
   2bc4f:	movzbl -0x1(%r13),%eax
   2bc54:	mov    %rax,%r12
   2bc57:	mov    (%r15,%rax,8),%rax
   2bc5b:	jmp    *%rax
   2bc5d:	endbr64
   2bc61:	mov    -0x8(%rbx),%rax
   2bc65:	mov    -0x10(%rbx),%rdx
   2bc69:	cmp    $0x3,%eax
   2bc6c:	ja     2dee8 <JS_CallInternal+0x7b18>
   2bc72:	xor    %eax,%eax
   2bc74:	test   %edx,%edx
   2bc76:	setne  %al
   2bc79:	test   %eax,%eax
   2bc7b:	movq   $0x1,-0x8(%rbx)
   2bc83:	sete   %al
   2bc86:	add    $0x1,%r13
   2bc8a:	movzbl %al,%eax
   2bc8d:	mov    %rax,-0x10(%rbx)
   2bc91:	movzbl -0x1(%r13),%eax
   2bc96:	mov    %rax,%r12
   2bc99:	mov    (%r15,%rax,8),%rax
   2bc9d:	jmp    *%rax
   2bc9f:	endbr64
   2bca3:	movzbl 0x0(%r13),%r12d
   2bca8:	lea    0x1(%r13),%r10
   2bcac:	mov    -0x40(%rbx),%rsi
   2bcb0:	mov    %r14,%rdi
   2bcb3:	mov    -0x160(%rbp),%rax
   2bcba:	mov    -0x38(%rbx),%rdx
   2bcbe:	mov    %r10,-0x1f0(%rbp)
   2bcc5:	mov    %rsi,%r8
   2bcc8:	mov    %r10,0x30(%rax)
   2bccc:	mov    %r12d,%eax
   2bccf:	mov    %rdx,%r9
   2bcd2:	and    $0x1,%eax
   2bcd5:	cmp    $0x1,%al
   2bcd7:	sbb    %ecx,%ecx
   2bcd9:	sub    $0x8,%rsp
   2bcdd:	push   $0x0
   2bcdf:	and    $0xffffffef,%ecx
   2bce2:	add    $0x17,%ecx
   2bce5:	call   31850 <JS_GetPropertyInternal>
   2bcea:	pop    %rdi
   2bceb:	mov    -0x1f0(%rbp),%r10
   2bcf2:	cmp    $0x6,%edx
   2bcf5:	mov    %rax,%rsi
   2bcf8:	pop    %r8
   2bcfa:	je     27110 <JS_CallInternal+0xd40>
   2bd00:	lea    -0x2(%rdx),%ecx
   2bd03:	mov    $0x1,%eax
   2bd08:	cmp    $0x1,%ecx
   2bd0b:	ja     2dca2 <JS_CallInternal+0x78d2>
   2bd11:	mov    %rax,(%rbx)
   2bd14:	add    $0x2,%r13
   2bd18:	add    $0x10,%rbx
   2bd1c:	movq   $0x1,-0x8(%rbx)
   2bd24:	movzbl -0x1(%r13),%eax
   2bd29:	mov    %rax,%r12
   2bd2c:	mov    (%r15,%rax,8),%rax
   2bd30:	jmp    *%rax
   2bd32:	endbr64
   2bd36:	mov    -0x8(%rbx),%rdx
   2bd3a:	or     -0x18(%rbx),%edx
   2bd3d:	mov    -0x20(%rbx),%rax
   2bd41:	mov    -0x10(%rbx),%rcx
   2bd45:	jne    2fea1 <JS_CallInternal+0x9ad1>
   2bd4b:	and    %ecx,%eax
   2bd4d:	movq   $0x0,-0x18(%rbx)
   2bd55:	sub    $0x10,%rbx
   2bd59:	mov    %rax,-0x10(%rbx)
   2bd5d:	movzbl 0x0(%r13),%eax
   2bd62:	add    $0x1,%r13
   2bd66:	mov    %rax,%r12
   2bd69:	mov    (%r15,%rax,8),%rax
   2bd6d:	jmp    *%rax
   2bd6f:	endbr64
   2bd73:	movzwl 0x0(%r13),%eax
   2bd78:	lea    0x2(%r13),%r10
   2bd7c:	mov    %rax,%rcx
   2bd7f:	shl    $0x4,%rax
   2bd83:	add    -0x170(%rbp),%rax
   2bd8a:	mov    0x8(%rax),%rdx
   2bd8e:	cmp    $0x4,%edx
   2bd91:	je     2f571 <JS_CallInternal+0x91a1>
   2bd97:	mov    -0x8(%rbx),%rcx
   2bd9b:	mov    -0x10(%rbx),%rsi
   2bd9f:	cmp    $0xfffffff6,%ecx
   2bda2:	jbe    2bda8 <JS_CallInternal+0x59d8>
   2bda4:	addl   $0x1,-0x4(%rsi)
   2bda8:	mov    (%rax),%rdi
   2bdab:	mov    %rcx,0x8(%rax)
   2bdaf:	mov    %rsi,(%rax)
   2bdb2:	cmp    $0xfffffff6,%edx
   2bdb5:	jbe    2bdc8 <JS_CallInternal+0x59f8>
   2bdb7:	mov    -0x4(%rdi),%eax
   2bdba:	sub    $0x1,%eax
   2bdbd:	mov    %eax,-0x4(%rdi)
   2bdc0:	test   %eax,%eax
   2bdc2:	jle    2f598 <JS_CallInternal+0x91c8>
   2bdc8:	movzbl 0x2(%r13),%eax
   2bdcd:	add    $0x3,%r13
   2bdd1:	mov    %rax,%r12
   2bdd4:	mov    (%r15,%rax,8),%rax
   2bdd8:	jmp    *%rax
   2bdda:	endbr64
   2bdde:	mov    -0x28(%rbx),%rdx
   2bde2:	mov    -0x30(%rbx),%rcx
   2bde6:	mov    -0x20(%rbx),%rax
   2bdea:	mov    -0x18(%rbx),%rsi
   2bdee:	cmp    $0xffffffff,%edx
   2bdf1:	jne    292e8 <JS_CallInternal+0x2f18>
   2bdf7:	cmpw   $0x20,0x12(%rcx)
   2bdfc:	jne    292e8 <JS_CallInternal+0x2f18>
   2be02:	test   %esi,%esi
   2be04:	jne    2dd94 <JS_CallInternal+0x79c4>
   2be0a:	cmp    0x38(%rcx),%eax
   2be0d:	jae    29317 <JS_CallInternal+0x2f47>
   2be13:	mov    -0x8(%rbx),%rsi
   2be17:	cmp    $0x8,%esi
   2be1a:	je     305fe <JS_CallInternal+0xa22e>
   2be20:	test   %esi,%esi
   2be22:	jne    29317 <JS_CallInternal+0x2f47>
   2be28:	mov    0x30(%rcx),%rsi
   2be2c:	mov    %eax,%eax
   2be2e:	pxor   %xmm0,%xmm0
   2be32:	cvtsi2sdl -0x10(%rbx),%xmm0
   2be37:	movsd  %xmm0,(%rsi,%rax,8)
   2be3c:	cmp    $0xfffffff6,%edx
   2be3f:	jbe    2be52 <JS_CallInternal+0x5a82>
   2be41:	mov    -0x4(%rcx),%eax
   2be44:	sub    $0x1,%eax
   2be47:	mov    %eax,-0x4(%rcx)
   2be4a:	test   %eax,%eax
   2be4c:	jle    30b1d <JS_CallInternal+0xa74d>
   2be52:	movzbl 0x0(%r13),%eax
   2be57:	sub    $0x30,%rbx
   2be5b:	add    $0x1,%r13
   2be5f:	mov    %rax,%r12
   2be62:	mov    (%r15,%rax,8),%rax
   2be66:	jmp    *%rax
   2be68:	endbr64
   2be6c:	mov    -0x8(%rbx),%rax
   2be70:	mov    -0x10(%rbx),%rdx
   2be74:	test   $0xfffffff7,%eax
   2be79:	je     2be96 <JS_CallInternal+0x5ac6>
   2be7b:	sub    $0x1,%eax
   2be7e:	cmp    $0x1,%eax
   2be81:	ja     2e79b <JS_CallInternal+0x83cb>
   2be87:	and    $0xffffffff,%edx
   2be8a:	movq   $0x0,-0x8(%rbx)
   2be92:	mov    %rdx,-0x10(%rbx)
   2be96:	movzbl 0x0(%r13),%eax
   2be9b:	add    $0x1,%r13
   2be9f:	mov    %rax,%r12
   2bea2:	mov    (%r15,%rax,8),%rax
   2bea6:	jmp    *%rax
   2bea8:	endbr64
   2beac:	mov    -0x8(%rbx),%rdx
   2beb0:	or     -0x18(%rbx),%edx
   2beb3:	mov    -0x20(%rbx),%rax
   2beb7:	mov    -0x10(%rbx),%rcx
   2bebb:	jne    2f63c <JS_CallInternal+0x926c>
   2bec1:	shr    %cl,%eax
   2bec3:	test   %eax,%eax
   2bec5:	js     2dd07 <JS_CallInternal+0x7937>
   2becb:	movd   %eax,%xmm0
   2becf:	xor    %eax,%eax
   2bed1:	mov    %rax,-0x18(%rbx)
   2bed5:	sub    $0x10,%rbx
   2bed9:	movsd  %xmm0,-0x10(%rbx)
   2bede:	movzbl 0x0(%r13),%eax
   2bee3:	add    $0x1,%r13
   2bee7:	mov    %rax,%r12
   2beea:	mov    (%r15,%rax,8),%rax
   2beee:	jmp    *%rax
   2bef0:	endbr64
   2bef4:	mov    -0x18(%rbx),%rdx
   2bef8:	mov    -0x8(%rbx),%rax
   2befc:	cmp    $0xffffffff,%edx
   2beff:	jne    2ffe2 <JS_CallInternal+0x9c12>
   2bf05:	test   %eax,%eax
   2bf07:	jne    2e207 <JS_CallInternal+0x7e37>
   2bf0d:	mov    -0x20(%rbx),%rcx
   2bf11:	mov    -0x10(%rbx),%rdx
   2bf15:	cmpw   $0x2,0x12(%rcx)
   2bf1a:	jne    2e27e <JS_CallInternal+0x7eae>
   2bf20:	cmp    0x38(%rcx),%edx
   2bf23:	jae    2e27e <JS_CallInternal+0x7eae>
   2bf29:	mov    %edx,%eax
   2bf2b:	shl    $0x4,%rax
   2bf2f:	add    0x30(%rcx),%rax
   2bf33:	mov    (%rax),%rdx
   2bf36:	mov    0x8(%rax),%rax
   2bf3a:	cmp    $0xfffffff6,%eax
   2bf3d:	jbe    2bf43 <JS_CallInternal+0x5b73>
   2bf3f:	addl   $0x1,-0x4(%rdx)
   2bf43:	mov    %rdx,(%rbx)
   2bf46:	add    $0x1,%r13
   2bf4a:	add    $0x10,%rbx
   2bf4e:	mov    %rax,-0x8(%rbx)
   2bf52:	movzbl -0x1(%r13),%eax
   2bf57:	mov    %rax,%r12
   2bf5a:	mov    (%r15,%rax,8),%rax
   2bf5e:	jmp    *%rax
   2bf60:	endbr64
   2bf64:	mov    -0x18(%rbx),%rsi
   2bf68:	mov    -0x20(%rbx),%rdx
   2bf6c:	mov    -0x10(%rbx),%rax
   2bf70:	mov    -0x8(%rbx),%rcx
   2bf74:	cmp    $0xffffffff,%esi
   2bf77:	jne    2defa <JS_CallInternal+0x7b2a>
   2bf7d:	test   %ecx,%ecx
   2bf7f:	jne    2defa <JS_CallInternal+0x7b2a>
   2bf85:	cmpw   $0x2,0x12(%rdx)
   2bf8a:	jne    2defa <JS_CallInternal+0x7b2a>
   2bf90:	cmp    0x38(%rdx),%eax
   2bf93:	jae    2defa <JS_CallInternal+0x7b2a>
   2bf99:	mov    %eax,%eax
   2bf9b:	shl    $0x4,%rax
   2bf9f:	add    0x30(%rdx),%rax
   2bfa3:	mov    (%rax),%rdx
   2bfa6:	mov    0x8(%rax),%rax
   2bfaa:	cmp    $0xfffffff6,%eax
   2bfad:	jbe    2bfb3 <JS_CallInternal+0x5be3>
   2bfaf:	addl   $0x1,-0x4(%rdx)
   2bfb3:	mov    %rdx,-0x10(%rbx)
   2bfb7:	add    $0x1,%r13
   2bfbb:	mov    %rax,-0x8(%rbx)
   2bfbf:	movzbl -0x1(%r13),%eax
   2bfc4:	mov    %rax,%r12
   2bfc7:	mov    (%r15,%rax,8),%rax
   2bfcb:	jmp    *%rax
   2bfcd:	endbr64
   2bfd1:	mov    -0x160(%rbp),%rax
   2bfd8:	xor    %edx,%edx
   2bfda:	mov    %rbx,%rsi
   2bfdd:	mov    %r14,%rdi
   2bfe0:	mov    %r13,0x30(%rax)
   2bfe4:	call   a32f0 <js_for_of_start>
   2bfe9:	test   %eax,%eax
   2bfeb:	jne    31104 <JS_CallInternal+0xad34>
   2bff1:	movq   $0x0,0x10(%rbx)
   2bff9:	add    $0x1,%r13
   2bffd:	add    $0x20,%rbx
   2c001:	movq   $0x5,-0x8(%rbx)
   2c009:	movzbl -0x1(%r13),%eax
   2c00e:	mov    %rax,%r12
   2c011:	mov    (%r15,%rax,8),%rax
   2c015:	jmp    *%rax
   2c017:	endbr64
   2c01b:	mov    -0x160(%rbp),%rax
   2c022:	mov    %rbx,%rsi
   2c025:	mov    %r14,%rdi
   2c028:	mov    %r13,0x30(%rax)
   2c02c:	call   87da0 <js_for_in_next>
   2c031:	test   %eax,%eax
   2c033:	jne    311e9 <JS_CallInternal+0xae19>
   2c039:	movzbl 0x0(%r13),%eax
   2c03e:	add    $0x20,%rbx
   2c042:	add    $0x1,%r13
   2c046:	mov    %rax,%r12
   2c049:	mov    (%r15,%rax,8),%rax
   2c04d:	jmp    *%rax
   2c04f:	endbr64
   2c053:	mov    -0x160(%rbp),%rax
   2c05a:	movzbl 0x0(%r13),%ecx
   2c05f:	lea    0x1(%r13),%r10
   2c063:	movl   $0x1,-0x134(%rbp)
   2c06d:	mov    %r10,0x30(%rax)
   2c071:	mov    $0xfffffffd,%eax
   2c076:	sub    %ecx,%eax
   2c078:	cltq
   2c07a:	shl    $0x4,%rax
   2c07e:	lea    (%rbx,%rax,1),%r12
   2c082:	mov    0x8(%r12),%rdx
   2c087:	cmp    $0x3,%edx
   2c08a:	je     2f560 <JS_CallInternal+0x9190>
   2c090:	mov    $0xfffffffe,%eax
   2c095:	mov    (%r12),%rsi
   2c099:	mov    %r14,%rdi
   2c09c:	lea    -0x134(%rbp),%r9
   2c0a3:	sub    %ecx,%eax
   2c0a5:	mov    %r10,-0x1f0(%rbp)
   2c0ac:	cltq
   2c0ae:	shl    $0x4,%rax
   2c0b2:	add    %rbx,%rax
   2c0b5:	mov    (%rax),%rcx
   2c0b8:	mov    0x8(%rax),%r8
   2c0bc:	call   a4a60 <JS_IteratorNext.constprop.0>
   2c0c1:	mov    -0x1f0(%rbp),%r10
   2c0c8:	mov    %rax,%rcx
   2c0cb:	cmp    $0x6,%edx
   2c0ce:	mov    %rdx,%rax
   2c0d1:	mov    %rdx,%rsi
   2c0d4:	mov    %rcx,%rdi
   2c0d7:	je     2f532 <JS_CallInternal+0x9162>
   2c0dd:	mov    -0x134(%rbp),%r8d
   2c0e4:	xor    %edx,%edx
   2c0e6:	test   %r8d,%r8d
   2c0e9:	jne    2e857 <JS_CallInternal+0x8487>
   2c0ef:	mov    %rdi,(%rbx)
   2c0f2:	add    $0x2,%r13
   2c0f6:	add    $0x20,%rbx
   2c0fa:	mov    %rsi,-0x18(%rbx)
   2c0fe:	mov    %rdx,-0x10(%rbx)
   2c102:	movq   $0x1,-0x8(%rbx)
   2c10a:	movzbl -0x1(%r13),%eax
   2c10f:	mov    %rax,%r12
   2c112:	mov    (%r15,%rax,8),%rax
   2c116:	jmp    *%rax
   2c118:	endbr64
   2c11c:	mov    0x0(%r13),%esi
   2c120:	lea    0x4(%r13),%r10
   2c124:	mov    %r14,%rdi
   2c127:	mov    %r10,-0x1f0(%rbp)
   2c12e:	call   37fa0 <JS_NewSymbolFromAtom.constprop.0>
   2c133:	mov    -0x1f0(%rbp),%r10
   2c13a:	cmp    $0x6,%edx
   2c13d:	je     27110 <JS_CallInternal+0xd40>
   2c143:	mov    %rax,(%rbx)
   2c146:	add    $0x5,%r13
   2c14a:	add    $0x10,%rbx
   2c14e:	mov    %rdx,-0x8(%rbx)
   2c152:	movzbl -0x1(%r13),%eax
   2c157:	mov    %rax,%r12
   2c15a:	mov    (%r15,%rax,8),%rax
   2c15e:	jmp    *%rax
   2c160:	endbr64
   2c164:	mov    0x0(%r13),%eax
   2c168:	mov    -0x18(%rbx),%r11
   2c16c:	lea    0x4(%r13),%r10
   2c170:	mov    -0x20(%rbx),%r12
   2c174:	add    %r13,%rax
   2c177:	cmp    $0xffffffff,%r11d
   2c17b:	jne    2c18a <JS_CallInternal+0x5dba>
   2c17d:	cmpw   $0x1,0x12(%r12)
   2c184:	je     2e92c <JS_CallInternal+0x855c>
   2c18a:	sub    $0x8,%rsp
   2c18e:	mov    -0x10(%rbx),%r8
   2c192:	mov    -0x8(%rbx),%r9
   2c196:	mov    %r11,%rdx
   2c199:	mov    -0x160(%rbp),%rcx
   2c1a0:	mov    %r10,-0x210(%rbp)
   2c1a7:	mov    %r12,%rsi
   2c1aa:	mov    %r14,%rdi
   2c1ad:	mov    %r11,-0x1f0(%rbp)
   2c1b4:	mov    %r10,0x30(%rcx)
   2c1b8:	mov    0xc(%rax),%ecx
   2c1bb:	push   $0x8000
   2c1c0:	push   %r11
   2c1c2:	push   %r12
   2c1c4:	call   325a0 <JS_SetPropertyInternal>
   2c1c9:	mov    -0x1f0(%rbp),%r11
   2c1d0:	add    $0x20,%rsp
   2c1d4:	mov    -0x210(%rbp),%r10
   2c1db:	mov    %eax,%ecx
   2c1dd:	cmp    $0xfffffff6,%r11d
   2c1e1:	jbe    2c1f8 <JS_CallInternal+0x5e28>
   2c1e3:	mov    -0x4(%r12),%eax
   2c1e8:	sub    $0x1,%eax
   2c1eb:	mov    %eax,-0x4(%r12)
   2c1f0:	test   %eax,%eax
   2c1f2:	jle    2ee78 <JS_CallInternal+0x8aa8>
   2c1f8:	sub    $0x20,%rbx
   2c1fc:	test   %ecx,%ecx
   2c1fe:	js     27110 <JS_CallInternal+0xd40>
   2c204:	movzbl 0x4(%r13),%eax
   2c209:	add    $0x5,%r13
   2c20d:	mov    %rax,%r12
   2c210:	mov    (%r15,%rax,8),%rax
   2c214:	jmp    *%rax
   2c216:	endbr64
   2c21a:	mov    -0x8(%rbx),%rcx
   2c21e:	mov    -0x10(%rbx),%rdi
   2c222:	cmp    $0xffffffff,%ecx
   2c225:	jne    2d5a4 <JS_CallInternal+0x71d4>
   2c22b:	mov    %rdi,%rsi
   2c22e:	xchg   %ax,%ax
   2c230:	mov    0x18(%rsi),%r8
   2c234:	mov    0x18(%r8),%edx
   2c238:	mov    %edx,%eax
   2c23a:	and    $0x32,%eax
   2c23d:	mov    0x38(%r8,%rax,4),%eax
   2c242:	test   %rax,%rax
   2c245:	je     2cf2e <JS_CallInternal+0x6b5e>
   2c24b:	lea    0x3c(,%rdx,4),%r9
   2c253:	sub    $0x1,%rax
   2c257:	lea    (%r9,%rax,8),%rdx
   2c25b:	add    %r8,%rdx
   2c25e:	cmpl   $0x32,0x4(%rdx)
   2c262:	jne    2cf21 <JS_CallInternal+0x6b51>
   2c268:	mov    0x20(%rsi),%rsi
   2c26c:	cmpb   $0x3f,0x3(%rdx)
   2c270:	ja     2d5a4 <JS_CallInternal+0x71d4>
   2c276:	shl    $0x4,%rax
   2c27a:	add    %rax,%rsi
   2c27d:	mov    0x8(%rsi),%rax
   2c281:	mov    (%rsi),%r12
   2c284:	cmp    $0xfffffff6,%eax
   2c287:	jbe    2c28f <JS_CallInternal+0x5ebf>
   2c289:	addl   $0x1,-0x4(%r12)
   2c28f:	mov    -0x8(%rbx),%rsi
   2c293:	cmp    $0xfffffff6,%esi
   2c296:	jbe    2c2ad <JS_CallInternal+0x5edd>
   2c298:	mov    -0x10(%rbx),%rcx
   2c29c:	mov    -0x4(%rcx),%edx
   2c29f:	sub    $0x1,%edx
   2c2a2:	mov    %edx,-0x4(%rcx)
   2c2a5:	test   %edx,%edx
   2c2a7:	jle    2eaf0 <JS_CallInternal+0x8720>
   2c2ad:	mov    %r12,-0x10(%rbx)
   2c2b1:	add    $0x1,%r13
   2c2b5:	mov    %rax,-0x8(%rbx)
   2c2b9:	movzbl -0x1(%r13),%eax
   2c2be:	mov    %rax,%r12
   2c2c1:	mov    (%r15,%rax,8),%rax
   2c2c5:	jmp    *%rax
   2c2c7:	endbr64
   2c2cb:	jmp    26911 <JS_CallInternal+0x541>
   2c2d0:	endbr64
   2c2d4:	mov    -0x150(%rbp),%rcx
   2c2db:	movzwl 0x0(%r13),%eax
   2c2e0:	movzwl 0x38(%rcx),%edx
   2c2e4:	mov    0x28(%rcx),%r12
   2c2e8:	mov    -0x160(%rbp),%rcx
   2c2ef:	add    %edx,%eax
   2c2f1:	cltq
   2c2f3:	lea    (%rax,%rax,2),%rax
   2c2f7:	lea    (%r12,%rax,4),%rax
   2c2fb:	movzwl 0xa(%rax),%r12d
   2c300:	lea    0x0(,%r12,8),%rsi
   2c308:	add    0x28(%rcx),%rsi
   2c30c:	mov    (%rsi),%rax
   2c30f:	test   %rax,%rax
   2c312:	je     2c35b <JS_CallInternal+0x5f8b>
   2c314:	mov    0x10(%r14),%rdi
   2c318:	testb  $0x4,0x3c(%rcx)
   2c31c:	jne    2e8c1 <JS_CallInternal+0x84f1>
   2c322:	mov    0x18(%rax),%rcx
   2c326:	mov    (%rcx),%rdx
   2c329:	mov    0x8(%rcx),%rcx
   2c32d:	cmp    $0xfffffff6,%ecx
   2c330:	jbe    2c336 <JS_CallInternal+0x5f66>
   2c332:	addl   $0x1,-0x4(%rdx)
   2c336:	mov    %rcx,0x28(%rax)
   2c33a:	lea    0x20(%rax),%rcx
   2c33e:	movq   %rdx,%xmm4
   2c343:	movq   %rcx,%xmm0
   2c348:	movb   $0x1,0x10(%rax)
   2c34c:	punpcklqdq %xmm4,%xmm0
   2c350:	movups %xmm0,0x18(%rax)
   2c354:	movq   $0x0,(%rsi)
   2c35b:	movzbl 0x2(%r13),%eax
   2c360:	add    $0x3,%r13
   2c364:	mov    %rax,%r12
   2c367:	mov    (%r15,%rax,8),%rax
   2c36b:	jmp    *%rax
   2c36d:	endbr64
   2c371:	movzwl 0x0(%r13),%eax
   2c376:	lea    0x2(%r13),%r10
   2c37a:	shl    $0x4,%rax
   2c37e:	add    -0x170(%rbp),%rax
   2c385:	cmpl   $0x4,0x8(%rax)
   2c389:	jne    2f3ea <JS_CallInternal+0x901a>
   2c38f:	movdqu -0x10(%rbx),%xmm0
   2c394:	add    $0x3,%r13
   2c398:	sub    $0x10,%rbx
   2c39c:	movups %xmm0,(%rax)
   2c39f:	movzbl -0x1(%r13),%eax
   2c3a4:	mov    %rax,%r12
   2c3a7:	mov    (%r15,%rax,8),%rax
   2c3ab:	jmp    *%rax
   2c3ad:	endbr64
   2c3b1:	movslq 0x0(%r13),%rax
   2c3b5:	lea    0x0(%r13,%rax,1),%r10
   2c3ba:	mov    0x1a8(%r14),%eax
   2c3c1:	sub    $0x1,%eax
   2c3c4:	mov    %eax,0x1a8(%r14)
   2c3cb:	test   %eax,%eax
   2c3cd:	jle    2f6fe <JS_CallInternal+0x932e>
   2c3d3:	movzbl (%r10),%eax
   2c3d7:	lea    0x1(%r10),%r13
   2c3db:	mov    %rax,%r12
   2c3de:	jmp    *(%r15,%rax,8)
   2c3e2:	endbr64
   2c3e6:	mov    -0x20(%rbx),%rcx
   2c3ea:	mov    -0x10(%rbx),%rsi
   2c3ee:	mov    %r14,%rdi
   2c3f1:	add    $0x1,%r13
   2c3f5:	mov    -0x8(%rbx),%rdx
   2c3f9:	mov    -0x18(%rbx),%r8
   2c3fd:	call   20f50 <js_method_set_home_object>
   2c402:	movzbl -0x1(%r13),%eax
   2c407:	mov    %rax,%r12
   2c40a:	mov    (%r15,%rax,8),%rax
   2c40e:	jmp    *%rax
   2c410:	endbr64
   2c414:	mov    -0x8(%rbx),%rdx
   2c418:	mov    -0x10(%rbx),%rax
   2c41c:	lea    0x4(%r13),%r10
   2c420:	cmp    $0x3,%edx
   2c423:	ja     2e1b0 <JS_CallInternal+0x7de0>
   2c429:	sub    $0x10,%rbx
   2c42d:	test   %eax,%eax
   2c42f:	je     2c43d <JS_CallInternal+0x606d>
   2c431:	mov    0x0(%r13),%eax
   2c435:	sub    $0x4,%eax
   2c438:	cltq
   2c43a:	add    %rax,%r10
   2c43d:	mov    0x1a8(%r14),%eax
   2c444:	sub    $0x1,%eax
   2c447:	mov    %eax,0x1a8(%r14)
   2c44e:	test   %eax,%eax
   2c450:	jle    2fef6 <JS_CallInternal+0x9b26>
   2c456:	movzbl (%r10),%eax
   2c45a:	lea    0x1(%r10),%r13
   2c45e:	mov    %rax,%r12
   2c461:	jmp    *(%r15,%rax,8)
   2c465:	endbr64
   2c469:	movzwl 0x0(%r13),%eax
   2c46e:	shl    $0x4,%rax
   2c472:	add    -0x170(%rbp),%rax
   2c479:	mov    0x8(%rax),%rdx
   2c47d:	mov    (%rax),%rcx
   2c480:	movq   $0x4,0x8(%rax)
   2c488:	movq   $0x0,(%rax)
   2c48f:	cmp    $0xfffffff6,%edx
   2c492:	jbe    2c4a5 <JS_CallInternal+0x60d5>
   2c494:	mov    -0x4(%rcx),%eax
   2c497:	sub    $0x1,%eax
   2c49a:	mov    %eax,-0x4(%rcx)
   2c49d:	test   %eax,%eax
   2c49f:	jle    2ed35 <JS_CallInternal+0x8965>
   2c4a5:	movzbl 0x2(%r13),%eax
   2c4aa:	add    $0x3,%r13
   2c4ae:	mov    %rax,%r12
   2c4b1:	mov    (%r15,%rax,8),%rax
   2c4b5:	jmp    *%rax
   2c4b7:	endbr64
   2c4bb:	lea    -0x10(%rbx),%r12
   2c4bf:	mov    -0x40(%rbx),%rcx
   2c4c3:	mov    -0x38(%rbx),%r8
   2c4c7:	mov    %r14,%rdi
   2c4ca:	mov    -0x30(%rbx),%rsi
   2c4ce:	mov    -0x28(%rbx),%rdx
   2c4d2:	mov    $0x1,%r9d
   2c4d8:	movq   $0x0,-0x280(%rbp)
   2c4e3:	mov    -0x160(%rbp),%rax
   2c4ea:	movq   $0x3,-0x278(%rbp)
   2c4f5:	mov    %r13,0x30(%rax)
   2c4f9:	push   $0x2
   2c4fb:	push   %r12
   2c4fd:	push   -0x278(%rbp)
   2c503:	push   -0x280(%rbp)
   2c509:	call   263d0 <JS_CallInternal>
   2c50e:	add    $0x20,%rsp
   2c512:	mov    %r13,%r10
   2c515:	mov    %rax,%r8
   2c518:	mov    %rdx,%rcx
   2c51b:	cmp    $0x6,%edx
   2c51e:	je     27110 <JS_CallInternal+0xd40>
   2c524:	mov    0x8(%r12),%rax
   2c529:	cmp    $0xfffffff6,%eax
   2c52c:	jbe    2c543 <JS_CallInternal+0x6173>
   2c52e:	mov    -0x10(%rbx),%rsi
   2c532:	mov    -0x4(%rsi),%edx
   2c535:	sub    $0x1,%edx
   2c538:	mov    %edx,-0x4(%rsi)
   2c53b:	test   %edx,%edx
   2c53d:	jle    2f307 <JS_CallInternal+0x8f37>
   2c543:	mov    %r8,-0x10(%rbx)
   2c547:	add    $0x1,%r13
   2c54b:	mov    %rcx,-0x8(%rbx)
   2c54f:	movzbl -0x1(%r13),%eax
   2c554:	mov    %rax,%r12
   2c557:	mov    (%r15,%rax,8),%rax
   2c55b:	jmp    *%rax
   2c55d:	endbr64
   2c561:	mov    -0x10(%rbx),%r12
   2c565:	lea    -0x10(%rbx),%rcx
   2c569:	mov    -0x8(%rbx),%rbx
   2c56d:	cmp    %rcx,-0x1d8(%rbp)
   2c574:	jae    2d21f <JS_CallInternal+0x6e4f>
   2c57a:	mov    %r13,-0x1f0(%rbp)
   2c581:	mov    -0x1d8(%rbp),%r13
   2c588:	mov    %r12,-0x210(%rbp)
   2c58f:	mov    %r14,%r12
   2c592:	mov    %rbx,%r14
   2c595:	mov    %rcx,%rbx
   2c598:	jmp    2c5a9 <JS_CallInternal+0x61d9>
   2c59a:	nopw   0x0(%rax,%rax,1)
   2c5a0:	cmp    %rbx,%r13
   2c5a3:	jae    2d208 <JS_CallInternal+0x6e38>
   2c5a9:	cmpl   $0x5,-0x8(%rbx)
   2c5ad:	je     2d208 <JS_CallInternal+0x6e38>
   2c5b3:	mov    -0x8(%rbx),%rax
   2c5b7:	sub    $0x10,%rbx
   2c5bb:	cmp    $0xfffffff6,%eax
   2c5be:	jbe    2c5a0 <JS_CallInternal+0x61d0>
   2c5c0:	mov    (%rbx),%rsi
   2c5c3:	mov    -0x4(%rsi),%ecx
   2c5c6:	lea    -0x1(%rcx),%edx
   2c5c9:	mov    %edx,-0x4(%rsi)
   2c5cc:	test   %edx,%edx
   2c5ce:	jg     2c5a0 <JS_CallInternal+0x61d0>
   2c5d0:	mov    0x10(%r12),%rdi
   2c5d5:	mov    %rax,%rdx
   2c5d8:	call   1f4a0 <__JS_FreeValueRT>
   2c5dd:	jmp    2c5a0 <JS_CallInternal+0x61d0>
   2c5df:	endbr64
   2c5e3:	lea    -0x20(%rbx),%rax
   2c5e7:	mov    (%rax),%rdi
   2c5ea:	lea    -0x10(%rbx),%r12
   2c5ee:	sub    $0x30,%rbx
   2c5f2:	mov    0x8(%rax),%rax
   2c5f6:	mov    (%rbx),%rdx
   2c5f9:	mov    (%r12),%rsi
   2c5fd:	mov    0x8(%r12),%rcx
   2c602:	mov    %rdi,-0x1f0(%rbp)
   2c609:	mov    %rax,-0x210(%rbp)
   2c610:	cmpl   $0xffffffff,0x8(%rbx)
   2c614:	jne    2f9c0 <JS_CallInternal+0x95f0>
   2c61a:	cmp    $0xfffffff8,%ecx
   2c61d:	jne    2f975 <JS_CallInternal+0x95a5>
   2c623:	mov    0x10(%r14),%rdi
   2c627:	mov    %rdx,-0x230(%rbp)
   2c62e:	mov    %rdi,-0x220(%rbp)
   2c635:	call   18a90 <js_get_atom_index>
   2c63a:	mov    -0x230(%rbp),%rdx
   2c641:	mov    %eax,%esi
   2c643:	mov    0x18(%rdx),%r8
   2c647:	mov    0x18(%r8),%ecx
   2c64b:	and    %ecx,%eax
   2c64d:	mov    0x38(%r8,%rax,4),%eax
   2c652:	test   %rax,%rax
   2c655:	je     3050e <JS_CallInternal+0xa13e>
   2c65b:	mov    -0x220(%rbp),%rdi
   2c662:	lea    0x3c(,%rcx,4),%rcx
   2c66a:	sub    $0x1,%rax
   2c66e:	lea    (%rcx,%rax,8),%r9
   2c672:	add    %r8,%r9
   2c675:	cmp    %esi,0x4(%r9)
   2c679:	jne    30500 <JS_CallInternal+0xa130>
   2c67f:	mov    -0x1f0(%rbp),%rsi
   2c686:	shl    $0x4,%rax
   2c68a:	add    0x20(%rdx),%rax
   2c68e:	mov    (%rax),%rcx
   2c691:	mov    0x8(%rax),%rdx
   2c695:	mov    %rsi,(%rax)
   2c698:	mov    -0x210(%rbp),%rsi
   2c69f:	mov    %rsi,0x8(%rax)
   2c6a3:	cmp    $0xfffffff6,%edx
   2c6a6:	jbe    2c6b9 <JS_CallInternal+0x62e9>
   2c6a8:	mov    -0x4(%rcx),%eax
   2c6ab:	sub    $0x1,%eax
   2c6ae:	mov    %eax,-0x4(%rcx)
   2c6b1:	test   %eax,%eax
   2c6b3:	jle    2f968 <JS_CallInternal+0x9598>
   2c6b9:	mov    0x8(%rbx),%rax
   2c6bd:	cmp    $0xfffffff6,%eax
   2c6c0:	ja     2dada <JS_CallInternal+0x770a>
   2c6c6:	mov    0x8(%r12),%rax
   2c6cb:	cmp    $0xfffffff6,%eax
   2c6ce:	jbe    2c6e5 <JS_CallInternal+0x6315>
   2c6d0:	mov    (%r12),%rdx
   2c6d4:	mov    -0x4(%rdx),%ecx
   2c6d7:	sub    $0x1,%ecx
   2c6da:	mov    %ecx,-0x4(%rdx)
   2c6dd:	test   %ecx,%ecx
   2c6df:	jle    2ec9c <JS_CallInternal+0x88cc>
   2c6e5:	movzbl 0x0(%r13),%eax
   2c6ea:	add    $0x1,%r13
   2c6ee:	mov    %rax,%r12
   2c6f1:	mov    (%r15,%rax,8),%rax
   2c6f5:	jmp    *%rax
   2c6f7:	endbr64
   2c6fb:	lea    -0x10(%rbx),%rax
   2c6ff:	lea    -0x20(%rbx),%rcx
   2c703:	mov    -0x20(%rbx),%r9
   2c707:	mov    -0x10(%rbx),%rdx
   2c70b:	mov    %rax,-0x1f0(%rbp)
   2c712:	mov    -0x8(%rbx),%r12
   2c716:	mov    %rcx,-0x210(%rbp)
   2c71d:	cmpl   $0xffffffff,-0x18(%rbx)
   2c721:	jne    2f93a <JS_CallInternal+0x956a>
   2c727:	cmp    $0xfffffff8,%r12d
   2c72b:	jne    2fa03 <JS_CallInternal+0x9633>
   2c731:	mov    0x10(%r14),%rdi
   2c735:	mov    %rdx,%rsi
   2c738:	mov    %r9,-0x230(%rbp)
   2c73f:	mov    %rdx,-0x220(%rbp)
   2c746:	mov    %rdi,-0x200(%rbp)
   2c74d:	call   18a90 <js_get_atom_index>
   2c752:	mov    -0x230(%rbp),%r9
   2c759:	mov    %eax,%edi
   2c75b:	mov    0x18(%r9),%rsi
   2c75f:	mov    0x18(%rsi),%ecx
   2c762:	and    %ecx,%eax
   2c764:	mov    0x38(%rsi,%rax,4),%eax
   2c768:	test   %rax,%rax
   2c76b:	je     2f374 <JS_CallInternal+0x8fa4>
   2c771:	mov    -0x220(%rbp),%rdx
   2c778:	lea    0x3c(,%rcx,4),%r8
   2c780:	sub    $0x1,%rax
   2c784:	lea    (%r8,%rax,8),%rcx
   2c788:	add    %rsi,%rcx
   2c78b:	cmp    %edi,0x4(%rcx)
   2c78e:	jne    2f367 <JS_CallInternal+0x8f97>
   2c794:	shl    $0x4,%rax
   2c798:	add    0x20(%r9),%rax
   2c79c:	mov    (%rax),%rcx
   2c79f:	mov    0x8(%rax),%rax
   2c7a3:	cmp    $0xfffffff6,%eax
   2c7a6:	jbe    2c7ac <JS_CallInternal+0x63dc>
   2c7a8:	addl   $0x1,-0x4(%rcx)
   2c7ac:	mov    %eax,%r8d
   2c7af:	cmp    $0xfffffff6,%r12d
   2c7b3:	jbe    2c7c6 <JS_CallInternal+0x63f6>
   2c7b5:	mov    -0x4(%rdx),%esi
   2c7b8:	sub    $0x1,%esi
   2c7bb:	mov    %esi,-0x4(%rdx)
   2c7be:	test   %esi,%esi
   2c7c0:	jle    2ee37 <JS_CallInternal+0x8a67>
   2c7c6:	mov    -0x210(%rbp),%rsi
   2c7cd:	mov    0x8(%rsi),%rsi
   2c7d1:	cmp    $0xfffffff6,%esi
   2c7d4:	jbe    2c7f1 <JS_CallInternal+0x6421>
   2c7d6:	mov    -0x210(%rbp),%rdx
   2c7dd:	mov    (%rdx),%rdi
   2c7e0:	mov    -0x4(%rdi),%edx
   2c7e3:	sub    $0x1,%edx
   2c7e6:	mov    %edx,-0x4(%rdi)
   2c7e9:	test   %edx,%edx
   2c7eb:	jle    2edf9 <JS_CallInternal+0x8a29>
   2c7f1:	mov    %rcx,-0x20(%rbx)
   2c7f5:	mov    %rax,-0x18(%rbx)
   2c7f9:	cmp    $0x6,%r8d
   2c7fd:	je     2f3d2 <JS_CallInternal+0x9002>
   2c803:	movzbl 0x0(%r13),%eax
   2c808:	mov    -0x1f0(%rbp),%rbx
   2c80f:	add    $0x1,%r13
   2c813:	mov    %rax,%r12
   2c816:	mov    (%r15,%rax,8),%rax
   2c81a:	jmp    *%rax
   2c81c:	endbr64
   2c820:	mov    -0x8(%rbx),%rcx
   2c824:	lea    -0x20(%rbx),%rax
   2c828:	mov    -0x30(%rbx),%r8
   2c82c:	mov    -0x20(%rbx),%rsi
   2c830:	mov    -0x10(%rbx),%r12
   2c834:	mov    %rax,-0x1f0(%rbp)
   2c83b:	mov    %rcx,-0x210(%rbp)
   2c842:	mov    -0x18(%rbx),%rax
   2c846:	cmpl   $0xffffffff,-0x28(%rbx)
   2c84a:	jne    2fa54 <JS_CallInternal+0x9684>
   2c850:	cmp    $0xfffffff8,%eax
   2c853:	jne    2fa30 <JS_CallInternal+0x9660>
   2c859:	mov    0x10(%r14),%rdi
   2c85d:	mov    %r8,-0x220(%rbp)
   2c864:	call   18a90 <js_get_atom_index>
   2c869:	mov    -0x220(%rbp),%r8
   2c870:	mov    %eax,%esi
   2c872:	mov    0x18(%r8),%rcx
   2c876:	mov    %esi,%edx
   2c878:	mov    0x18(%rcx),%eax
   2c87b:	and    %eax,%edx
   2c87d:	mov    0x38(%rcx,%rdx,4),%edx
   2c881:	test   %rdx,%rdx
   2c884:	je     2d4db <JS_CallInternal+0x710b>
   2c88a:	lea    0x3c(,%rax,4),%rdi
   2c892:	lea    -0x8(%rdi,%rdx,8),%rax
   2c897:	add    %rcx,%rax
   2c89a:	cmp    %esi,0x4(%rax)
   2c89d:	jne    2d4cd <JS_CallInternal+0x70fd>
   2c8a3:	lea    0xaf89a(%rip),%rcx        # dc144 <_IO_stdin_used+0x144>
   2c8aa:	lea    0xb363f(%rip),%rdx        # dfef0 <_IO_stdin_used+0x3ef0>
   2c8b1:	mov    %r14,%rdi
   2c8b4:	xor    %eax,%eax
   2c8b6:	call   35ac0 <__JS_ThrowTypeErrorAtom>
   2c8bb:	mov    %r13,%r10
   2c8be:	cmpl   $0xfffffff6,-0x210(%rbp)
   2c8c5:	jbe    2c8dc <JS_CallInternal+0x650c>
   2c8c7:	mov    -0x4(%r12),%eax
   2c8cc:	sub    $0x1,%eax
   2c8cf:	mov    %eax,-0x4(%r12)
   2c8d4:	test   %eax,%eax
   2c8d6:	jle    30b4a <JS_CallInternal+0xa77a>
   2c8dc:	mov    -0x1f0(%rbp),%rbx
   2c8e3:	mov    0x8(%rbx),%rax
   2c8e7:	cmp    $0xfffffff6,%eax
   2c8ea:	jbe    27110 <JS_CallInternal+0xd40>
   2c8f0:	mov    -0x1f0(%rbp),%rbx
   2c8f7:	mov    (%rbx),%rcx
   2c8fa:	mov    -0x4(%rcx),%esi
   2c8fd:	lea    -0x1(%rsi),%edx
   2c900:	mov    %edx,-0x4(%rcx)
   2c903:	test   %edx,%edx
   2c905:	jg     27110 <JS_CallInternal+0xd40>
   2c90b:	mov    0x10(%r14),%rdi
   2c90f:	mov    %rax,%rdx
   2c912:	mov    %rcx,%rsi
   2c915:	mov    %r10,-0x1f0(%rbp)
   2c91c:	call   1f4a0 <__JS_FreeValueRT>
   2c921:	mov    -0x1f0(%rbp),%r10
   2c928:	jmp    27110 <JS_CallInternal+0xd40>
   2c92d:	nopl   (%rax)
   2c930:	endbr64
   2c934:	mov    0x190(%r14),%rcx
   2c93b:	mov    0x0(%r13),%r12d
   2c93f:	lea    0x4(%r13),%r10
   2c943:	mov    -0x160(%rbp),%rax
   2c94a:	mov    0x18(%rcx),%rsi
   2c94e:	mov    %r10,0x30(%rax)
   2c952:	mov    %r12d,%eax
   2c955:	mov    0x18(%rsi),%edx
   2c958:	and    %edx,%eax
   2c95a:	mov    0x38(%rsi,%rax,4),%eax
   2c95e:	test   %rax,%rax
   2c961:	je     2e9f1 <JS_CallInternal+0x8621>
   2c967:	lea    0x3c(,%rdx,4),%rdi
   2c96f:	sub    $0x1,%rax
   2c973:	lea    (%rdi,%rax,8),%rdx
   2c977:	add    %rsi,%rdx
   2c97a:	cmp    %r12d,0x4(%rdx)
   2c97e:	jne    2e9e4 <JS_CallInternal+0x8614>
   2c984:	shl    $0x4,%rax
   2c988:	add    0x20(%rcx),%rax
   2c98c:	mov    (%rax),%rax
   2c98f:	mov    0x18(%rax),%rax
   2c993:	cmpl   $0x4,0x8(%rax)
   2c997:	je     2f40e <JS_CallInternal+0x903e>
   2c99d:	testb  $0x8,0x3(%rdx)
   2c9a1:	je     30530 <JS_CallInternal+0xa160>
   2c9a7:	mov    0x198(%r14),%rax
   2c9ae:	cmp    $0xfffffff6,%eax
   2c9b1:	jbe    2c9b7 <JS_CallInternal+0x65e7>
   2c9b3:	addl   $0x1,-0x4(%rcx)
   2c9b7:	mov    %rcx,(%rbx)
   2c9ba:	mov    %rax,0x8(%rbx)
   2c9be:	mov    %r12d,%esi
   2c9c1:	xor    %edx,%edx
   2c9c3:	mov    %r14,%rdi
   2c9c6:	add    $0x20,%rbx
   2c9ca:	call   3d440 <__JS_AtomToValue>
   2c9cf:	add    $0x5,%r13
   2c9d3:	mov    %rax,-0x10(%rbx)
   2c9d7:	mov    %rdx,-0x8(%rbx)
   2c9db:	movzbl -0x1(%r13),%eax
   2c9e0:	mov    %rax,%r12
   2c9e3:	mov    (%r15,%rax,8),%rax
   2c9e7:	jmp    *%rax
   2c9e9:	endbr64
   2c9ed:	movzwl 0x0(%r13),%eax
   2c9f2:	lea    0x2(%r13),%r10
   2c9f6:	mov    %rax,%rcx
   2c9f9:	shl    $0x4,%rax
   2c9fd:	add    -0x170(%rbp),%rax
   2ca04:	mov    0x8(%rax),%rdx
   2ca08:	cmp    $0x4,%edx
   2ca0b:	je     2fecb <JS_CallInternal+0x9afb>
   2ca11:	mov    (%rax),%rax
   2ca14:	cmp    $0xfffffff6,%edx
   2ca17:	jbe    2ca1d <JS_CallInternal+0x664d>
   2ca19:	addl   $0x1,-0x4(%rax)
   2ca1d:	mov    %rax,(%rbx)
   2ca20:	add    $0x3,%r13
   2ca24:	add    $0x10,%rbx
   2ca28:	mov    %rdx,-0x8(%rbx)
   2ca2c:	movzbl -0x1(%r13),%eax
   2ca31:	mov    %rax,%r12
   2ca34:	mov    (%r15,%rax,8),%rax
   2ca38:	jmp    *%rax
   2ca3a:	endbr64
   2ca3e:	movzwl 0x0(%r13),%eax
   2ca43:	lea    0x2(%r13),%r10
   2ca47:	mov    %rax,%rcx
   2ca4a:	shl    $0x4,%rax
   2ca4e:	add    -0x170(%rbp),%rax
   2ca55:	mov    0x8(%rax),%rdx
   2ca59:	cmp    $0x4,%edx
   2ca5c:	je     2fe7a <JS_CallInternal+0x9aaa>
   2ca62:	mov    (%rax),%rax
   2ca65:	cmp    $0xfffffff6,%edx
   2ca68:	jbe    2ca6e <JS_CallInternal+0x669e>
   2ca6a:	addl   $0x1,-0x4(%rax)
   2ca6e:	mov    %rax,(%rbx)
   2ca71:	add    $0x3,%r13
   2ca75:	add    $0x10,%rbx
   2ca79:	mov    %rdx,-0x8(%rbx)
   2ca7d:	movzbl -0x1(%r13),%eax
   2ca82:	mov    %rax,%r12
   2ca85:	mov    (%r15,%rax,8),%rax
   2ca89:	jmp    *%rax
   2ca8b:	endbr64
   2ca8f:	movzwl 0x0(%r13),%eax
   2ca94:	lea    0x2(%r13),%r10
   2ca98:	mov    %rax,%rcx
   2ca9b:	shl    $0x4,%rax
   2ca9f:	add    -0x170(%rbp),%rax
   2caa6:	mov    0x8(%rax),%rdx
   2caaa:	cmp    $0x4,%edx
   2caad:	je     2fbb5 <JS_CallInternal+0x97e5>
   2cab3:	movdqu -0x10(%rbx),%xmm0
   2cab8:	mov    (%rax),%rcx
   2cabb:	movups %xmm0,(%rax)
   2cabe:	cmp    $0xfffffff6,%edx
   2cac1:	jbe    2cad4 <JS_CallInternal+0x6704>
   2cac3:	mov    -0x4(%rcx),%eax
   2cac6:	sub    $0x1,%eax
   2cac9:	mov    %eax,-0x4(%rcx)
   2cacc:	test   %eax,%eax
   2cace:	jle    2fbdc <JS_CallInternal+0x980c>
   2cad4:	movzbl 0x2(%r13),%eax
   2cad9:	sub    $0x10,%rbx
   2cadd:	add    $0x3,%r13
   2cae1:	mov    %rax,%r12
   2cae4:	mov    (%r15,%rax,8),%rax
   2cae8:	jmp    *%rax
   2caea:	endbr64
   2caee:	movzwl 0x0(%r13),%ecx
   2caf3:	mov    -0x190(%rbp),%rax
   2cafa:	lea    0x2(%r13),%r10
   2cafe:	mov    (%rax,%rcx,8),%rax
   2cb02:	mov    0x18(%rax),%rdx
   2cb06:	mov    0x8(%rdx),%rax
   2cb0a:	cmp    $0x4,%eax
   2cb0d:	je     2f442 <JS_CallInternal+0x9072>
   2cb13:	movdqu -0x10(%rbx),%xmm0
   2cb18:	mov    (%rdx),%rcx
   2cb1b:	movups %xmm0,(%rdx)
   2cb1e:	cmp    $0xfffffff6,%eax
   2cb21:	jbe    2cb34 <JS_CallInternal+0x6764>
   2cb23:	mov    -0x4(%rcx),%edx
   2cb26:	sub    $0x1,%edx
   2cb29:	mov    %edx,-0x4(%rcx)
   2cb2c:	test   %edx,%edx
   2cb2e:	jle    2f484 <JS_CallInternal+0x90b4>
   2cb34:	movzbl 0x2(%r13),%eax
   2cb39:	sub    $0x10,%rbx
   2cb3d:	add    $0x3,%r13
   2cb41:	mov    %rax,%r12
   2cb44:	mov    (%r15,%rax,8),%rax
   2cb48:	jmp    *%rax
   2cb4a:	endbr64
   2cb4e:	movzwl 0x0(%r13),%ecx
   2cb53:	mov    -0x190(%rbp),%rax
   2cb5a:	lea    0x2(%r13),%r10
   2cb5e:	mov    (%rax,%rcx,8),%rax
   2cb62:	mov    0x18(%rax),%rax
   2cb66:	mov    (%rax),%rdx
   2cb69:	mov    0x8(%rax),%rax
   2cb6d:	cmp    $0x4,%eax
   2cb70:	je     2fb73 <JS_CallInternal+0x97a3>
   2cb76:	cmp    $0xfffffff6,%eax
   2cb79:	jbe    2cb7f <JS_CallInternal+0x67af>
   2cb7b:	addl   $0x1,-0x4(%rdx)
   2cb7f:	mov    %rdx,(%rbx)
   2cb82:	add    $0x3,%r13
   2cb86:	add    $0x10,%rbx
   2cb8a:	mov    %rax,-0x8(%rbx)
   2cb8e:	movzbl -0x1(%r13),%eax
   2cb93:	mov    %rax,%r12
   2cb96:	mov    (%r15,%rax,8),%rax
   2cb9a:	jmp    *%rax
   2cb9c:	endbr64
   2cba0:	movzwl 0x0(%r13),%edx
   2cba5:	mov    -0x190(%rbp),%rax
   2cbac:	lea    0x2(%r13),%r10
   2cbb0:	mov    (%rax,%rdx,8),%rax
   2cbb4:	mov    0x18(%rax),%rax
   2cbb8:	cmpl   $0x4,0x8(%rax)
   2cbbc:	jne    2f721 <JS_CallInternal+0x9351>
   2cbc2:	movdqu -0x10(%rbx),%xmm0
   2cbc7:	add    $0x3,%r13
   2cbcb:	sub    $0x10,%rbx
   2cbcf:	movups %xmm0,(%rax)
   2cbd2:	movzbl -0x1(%r13),%eax
   2cbd7:	mov    %rax,%r12
   2cbda:	mov    (%r15,%rax,8),%rax
   2cbde:	jmp    *%rax
   2cbe0:	endbr64
   2cbe4:	mov    -0x160(%rbp),%rax
   2cbeb:	mov    -0x10(%rbx),%rsi
   2cbef:	mov    %r14,%rdi
   2cbf2:	mov    -0x8(%rbx),%rdx
   2cbf6:	mov    %r13,0x30(%rax)
   2cbfa:	call   48870 <JS_ValueToAtom>
   2cbff:	mov    %eax,%r12d
   2cc02:	test   %r12d,%r12d
   2cc05:	je     30f69 <JS_CallInternal+0xab99>
   2cc0b:	mov    -0x18(%rbx),%rdx
   2cc0f:	cmp    $0x3,%edx
   2cc12:	je     2f5e5 <JS_CallInternal+0x9215>
   2cc18:	mov    -0x20(%rbx),%rsi
   2cc1c:	mov    %r12d,%ecx
   2cc1f:	mov    %r14,%rdi
   2cc22:	call   72680 <JS_HasProperty>
   2cc27:	test   %eax,%eax
   2cc29:	jle    30332 <JS_CallInternal+0x9f62>
   2cc2f:	sub    $0x8,%rsp
   2cc33:	mov    -0x20(%rbx),%rsi
   2cc37:	mov    -0x18(%rbx),%rdx
   2cc3b:	mov    %r12d,%ecx
   2cc3e:	push   $0x0
   2cc40:	mov    %r14,%rdi
   2cc43:	mov    %rsi,%r8
   2cc46:	mov    %rdx,%r9
   2cc49:	call   31850 <JS_GetPropertyInternal>
   2cc4e:	pop    %rsi
   2cc4f:	pop    %rdi
   2cc50:	mov    %rdx,%rcx
   2cc53:	cmp    $0xf2,%r12d
   2cc5a:	jg     2e65a <JS_CallInternal+0x828a>
   2cc60:	mov    %r13,%r10
   2cc63:	cmp    $0x6,%edx
   2cc66:	je     27110 <JS_CallInternal+0xd40>
   2cc6c:	mov    %rax,(%rbx)
   2cc6f:	add    $0x1,%r13
   2cc73:	add    $0x10,%rbx
   2cc77:	mov    %rcx,-0x8(%rbx)
   2cc7b:	movzbl -0x1(%r13),%eax
   2cc80:	mov    %rax,%r12
   2cc83:	mov    (%r15,%rax,8),%rax
   2cc87:	jmp    *%rax
   2cc89:	endbr64
   2cc8d:	mov    -0x18(%rbx),%r11
   2cc91:	mov    0x0(%r13),%ecx
   2cc95:	lea    0x4(%r13),%r10
   2cc99:	mov    -0x20(%rbx),%r12
   2cc9d:	cmp    $0xffffffff,%r11d
   2cca1:	jne    2de6e <JS_CallInternal+0x7a9e>
   2cca7:	mov    0x18(%r12),%rsi
   2ccac:	mov    0x18(%rsi),%eax
   2ccaf:	mov    %eax,%edx
   2ccb1:	and    %ecx,%edx
   2ccb3:	mov    0x38(%rsi,%rdx,4),%edx
   2ccb7:	test   %rdx,%rdx
   2ccba:	je     2de6e <JS_CallInternal+0x7a9e>
   2ccc0:	lea    0x3c(,%rax,4),%rdi
   2ccc8:	sub    $0x1,%rdx
   2cccc:	lea    (%rdi,%rdx,8),%rax
   2ccd0:	add    %rsi,%rax
   2ccd3:	cmp    %ecx,0x4(%rax)
   2ccd6:	jne    2de60 <JS_CallInternal+0x7a90>
   2ccdc:	movzbl 0x3(%rax),%eax
   2cce0:	mov    0x20(%r12),%rsi
   2cce5:	shr    $0x2,%al
   2cce8:	and    $0x3a,%eax
   2cceb:	cmp    $0x2,%al
   2cced:	jne    2de6e <JS_CallInternal+0x7a9e>
   2ccf3:	shl    $0x4,%rdx
   2ccf7:	movdqu -0x10(%rbx),%xmm0
   2ccfc:	lea    (%rsi,%rdx,1),%rax
   2cd00:	mov    0x8(%rax),%rdx
   2cd04:	mov    (%rax),%rcx
   2cd07:	movups %xmm0,(%rax)
   2cd0a:	cmp    $0xfffffff6,%edx
   2cd0d:	jbe    2cd20 <JS_CallInternal+0x6950>
   2cd0f:	mov    -0x4(%rcx),%eax
   2cd12:	sub    $0x1,%eax
   2cd15:	mov    %eax,-0x4(%rcx)
   2cd18:	test   %eax,%eax
   2cd1a:	jle    30394 <JS_CallInternal+0x9fc4>
   2cd20:	cmp    $0xfffffff6,%r11d
   2cd24:	jbe    2cd3b <JS_CallInternal+0x696b>
   2cd26:	mov    -0x4(%r12),%eax
   2cd2b:	sub    $0x1,%eax
   2cd2e:	mov    %eax,-0x4(%r12)
   2cd33:	test   %eax,%eax
   2cd35:	jle    3031e <JS_CallInternal+0x9f4e>
   2cd3b:	sub    $0x20,%rbx
   2cd3f:	movzbl 0x4(%r13),%eax
   2cd44:	add    $0x5,%r13
   2cd48:	mov    %rax,%r12
   2cd4b:	mov    (%r15,%rax,8),%rax
   2cd4f:	jmp    *%rax
   2cd51:	endbr64
   2cd55:	mov    -0x20(%rbx),%rcx
   2cd59:	mov    -0x10(%rbx),%rsi
   2cd5d:	mov    %r14,%rdi
   2cd60:	mov    -0x8(%rbx),%rdx
   2cd64:	mov    -0x18(%rbx),%r8
   2cd68:	call   48c50 <JS_DefineObjectNameComputed.constprop.0>
   2cd6d:	mov    %r13,%r10
   2cd70:	cmp    $0xffffffff,%eax
   2cd73:	je     27110 <JS_CallInternal+0xd40>
   2cd79:	movzbl 0x0(%r13),%eax
   2cd7e:	add    $0x1,%r13
   2cd82:	mov    %rax,%r12
   2cd85:	mov    (%r15,%rax,8),%rax
   2cd89:	jmp    *%rax
   2cd8b:	endbr64
   2cd8f:	mov    0x0(%r13),%ecx
   2cd93:	mov    -0x10(%rbx),%rsi
   2cd97:	lea    0x4(%r13),%r10
   2cd9b:	mov    %r14,%rdi
   2cd9e:	mov    -0x8(%rbx),%rdx
   2cda2:	mov    %r10,-0x1f0(%rbp)
   2cda9:	call   3d990 <JS_DefineObjectName.constprop.0>
   2cdae:	mov    -0x1f0(%rbp),%r10
   2cdb5:	cmp    $0xffffffff,%eax
   2cdb8:	je     27110 <JS_CallInternal+0xd40>
   2cdbe:	movzbl 0x4(%r13),%eax
   2cdc3:	add    $0x5,%r13
   2cdc7:	mov    %rax,%r12
   2cdca:	mov    (%r15,%rax,8),%rax
   2cdce:	jmp    *%rax
   2cdd0:	endbr64
   2cdd4:	mov    -0x160(%rbp),%rax
   2cddb:	mov    -0x8(%rbx),%r12
   2cddf:	mov    -0x10(%rbx),%r10
   2cde3:	mov    %r13,0x30(%rax)
   2cde7:	cmp    $0xffffffff,%r12d
   2cdeb:	je     2d9ea <JS_CallInternal+0x761a>
   2cdf1:	cmp    $0x2,%r12d
   2cdf5:	je     2d9ea <JS_CallInternal+0x761a>
   2cdfb:	cmp    $0xfffffff6,%r12d
   2cdff:	jbe    2ce14 <JS_CallInternal+0x6a44>
   2ce01:	mov    -0x4(%r10),%eax
   2ce05:	sub    $0x1,%eax
   2ce08:	mov    %eax,-0x4(%r10)
   2ce0c:	test   %eax,%eax
   2ce0e:	jle    2ed21 <JS_CallInternal+0x8951>
   2ce14:	movzbl 0x0(%r13),%eax
   2ce19:	sub    $0x10,%rbx
   2ce1d:	add    $0x1,%r13
   2ce21:	mov    %rax,%r12
   2ce24:	mov    (%r15,%rax,8),%rax
   2ce28:	jmp    *%rax
   2ce2a:	endbr64
   2ce2e:	jmp    2b1c4 <JS_CallInternal+0x4df4>
   2ce33:	endbr64
   2ce37:	mov    -0x8(%rbx),%rax
   2ce3b:	mov    -0x18(%rbx),%r10
   2ce3f:	mov    -0x20(%rbx),%r9
   2ce43:	mov    -0x10(%rbx),%r11
   2ce47:	mov    %rax,-0x1f0(%rbp)
   2ce4e:	cmp    $0xffffffff,%r10d
   2ce52:	jne    2b1b0 <JS_CallInternal+0x4de0>
   2ce58:	cmpw   $0x20,0x12(%r9)
   2ce5e:	jne    2b1b0 <JS_CallInternal+0x4de0>
   2ce64:	mov    -0x1f0(%rbp),%eax
   2ce6a:	test   %eax,%eax
   2ce6c:	jne    2e19d <JS_CallInternal+0x7dcd>
   2ce72:	cmp    0x38(%r9),%r11d
   2ce76:	jae    2b252 <JS_CallInternal+0x4e82>
   2ce7c:	mov    0x30(%r9),%rax
   2ce80:	mov    %r11d,%r11d
   2ce83:	mov    (%rax,%r11,8),%r12
   2ce87:	mov    -0x4(%r9),%eax
   2ce8b:	sub    $0x1,%eax
   2ce8e:	mov    %eax,-0x4(%r9)
   2ce92:	test   %eax,%eax
   2ce94:	jle    3128f <JS_CallInternal+0xaebf>
   2ce9a:	mov    %r12,-0x20(%rbx)
   2ce9e:	add    $0x1,%r13
   2cea2:	sub    $0x10,%rbx
   2cea6:	movq   $0x8,-0x8(%rbx)
   2ceae:	movzbl -0x1(%r13),%eax
   2ceb3:	mov    %rax,%r12
   2ceb6:	mov    (%r15,%rax,8),%rax
   2ceba:	jmp    *%rax
   2cebc:	mov    (%rsi),%edx
   2cebe:	and    $0x3ffffff,%edx
   2cec4:	jne    2ba30 <JS_CallInternal+0x5660>
   2ceca:	testb  $0x8,0x10(%r8)
   2cecf:	jne    2d5ea <JS_CallInternal+0x721a>
   2ced5:	mov    0x30(%rdi),%r8
   2ced9:	test   %r8,%r8
   2cedc:	jne    2ba10 <JS_CallInternal+0x5640>
   2cee2:	mov    $0x3,%eax
   2cee7:	xor    %r12d,%r12d
   2ceea:	jmp    2ba6b <JS_CallInternal+0x569b>
   2ceef:	mov    (%rsi),%edx
   2cef1:	and    $0x3ffffff,%edx
   2cef7:	jne    2b990 <JS_CallInternal+0x55c0>
   2cefd:	testb  $0x8,0x10(%r8)
   2cf02:	jne    2d643 <JS_CallInternal+0x7273>
   2cf08:	mov    0x30(%rdi),%r8
   2cf0c:	test   %r8,%r8
   2cf0f:	jne    2b970 <JS_CallInternal+0x55a0>
   2cf15:	mov    $0x3,%edx
   2cf1a:	xor    %eax,%eax
   2cf1c:	jmp    2b9c9 <JS_CallInternal+0x55f9>
   2cf21:	mov    (%rdx),%eax
   2cf23:	and    $0x3ffffff,%eax
   2cf28:	jne    2c253 <JS_CallInternal+0x5e83>
   2cf2e:	testb  $0x8,0x10(%rsi)
   2cf32:	jne    2d59a <JS_CallInternal+0x71ca>
   2cf38:	mov    0x30(%r8),%rsi
   2cf3c:	test   %rsi,%rsi
   2cf3f:	jne    2c230 <JS_CallInternal+0x5e60>
   2cf45:	mov    $0x3,%eax
   2cf4a:	xor    %r12d,%r12d
   2cf4d:	jmp    2c28f <JS_CallInternal+0x5ebf>
   2cf52:	mov    (%rdi),%edx
   2cf54:	and    $0x3ffffff,%edx
   2cf5a:	jne    2bafc <JS_CallInternal+0x572c>
   2cf60:	testb  $0x8,0x10(%r9)
   2cf65:	jne    2d695 <JS_CallInternal+0x72c5>
   2cf6b:	mov    0x30(%rsi),%r9
   2cf6f:	test   %r9,%r9
   2cf72:	je     2e912 <JS_CallInternal+0x8542>
   2cf78:	mov    0x18(%r9),%rsi
   2cf7c:	jmp    2bae0 <JS_CallInternal+0x5710>
   2cf81:	mov    (%rsi),%edx
   2cf83:	and    $0x3ffffff,%edx
   2cf89:	jne    2bbdc <JS_CallInternal+0x580c>
   2cf8f:	testb  $0x8,0x10(%r8)
   2cf94:	jne    2d754 <JS_CallInternal+0x7384>
   2cf9a:	mov    0x30(%rdi),%r8
   2cf9e:	test   %r8,%r8
   2cfa1:	je     2e91f <JS_CallInternal+0x854f>
   2cfa7:	mov    0x18(%r8),%rdi
   2cfab:	jmp    2bbc0 <JS_CallInternal+0x57f0>
   2cfb0:	mov    -0x164(%rbp),%esi
   2cfb6:	cmp    %esi,%r8d
   2cfb9:	mov    %esi,%r12d
   2cfbc:	cmovle %r8d,%r12d
   2cfc0:	test   %r12d,%r12d
   2cfc3:	jle    2e7c8 <JS_CallInternal+0x83f8>
   2cfc9:	movslq %r12d,%r13
   2cfcc:	mov    -0x178(%rbp),%r15
   2cfd3:	xor    %esi,%esi
   2cfd5:	shl    $0x4,%r13
   2cfd9:	nopw   0x0(%rax,%rax,1)
   2cfdf:	data16 cs nopw 0x0(%rax,%rax,1)
   2cfea:	data16 cs nopw 0x0(%rax,%rax,1)
   2cff5:	data16 cs nopw 0x0(%rax,%rax,1)
   2d000:	mov    0x8(%r15,%rsi,1),%r11
   2d005:	mov    (%r15,%rsi,1),%r14
   2d009:	cmp    $0xfffffff6,%r11d
   2d00d:	jbe    2d014 <JS_CallInternal+0x6c44>
   2d00f:	addl   $0x1,-0x4(%r14)
   2d014:	mov    %r14,(%rdi,%rsi,1)
   2d018:	mov    %r11,0x8(%rdi,%rsi,1)
   2d01d:	add    $0x10,%rsi
   2d021:	cmp    %r13,%rsi
   2d024:	jne    2d000 <JS_CallInternal+0x6c30>
   2d026:	cmp    %r12d,%r8d
   2d029:	jle    2d078 <JS_CallInternal+0x6ca8>
   2d02b:	lea    -0x1(%r8),%r11d
   2d02f:	movslq %r12d,%r13
   2d032:	sub    %r12d,%r11d
   2d035:	mov    %r13,%rsi
   2d038:	add    %r13,%r11
   2d03b:	shl    $0x4,%rsi
   2d03f:	shl    $0x4,%r11
   2d043:	add    %rdi,%rsi
   2d046:	lea    0x10(%rdi,%r11,1),%r11
   2d04b:	cs nopw 0x0(%rax,%rax,1)
   2d055:	data16 cs nopw 0x0(%rax,%rax,1)
   2d060:	movq   $0x0,(%rsi)
   2d067:	add    $0x10,%rsi
   2d06b:	movq   $0x3,-0x8(%rsi)
   2d073:	cmp    %r11,%rsi
   2d076:	jne    2d060 <JS_CallInternal+0x6c90>
   2d078:	mov    %r8d,-0xc8(%rbp)
   2d07f:	mov    %rdi,-0x1c8(%rbp)
   2d086:	jmp    265b0 <JS_CallInternal+0x1e0>
   2d08b:	sub    $0x8,%rsp
   2d08f:	mov    -0x230(%rbp),%ecx
   2d095:	mov    %rdx,%r9
   2d098:	mov    %rax,%rsi
   2d09b:	mov    %r10,-0x220(%rbp)
   2d0a2:	mov    %r14,%rdi
   2d0a5:	push   $0x0
   2d0a7:	mov    %rax,-0x210(%rbp)
   2d0ae:	call   31850 <JS_GetPropertyInternal>
   2d0b3:	mov    %r14,%rdi
   2d0b6:	mov    %rax,%rsi
   2d0b9:	call   21ba0 <JS_ToBoolFree>
   2d0be:	mov    -0x210(%rbp),%r8
   2d0c5:	mov    -0x220(%rbp),%r10
   2d0cc:	mov    -0x4(%r8),%ecx
   2d0d0:	lea    -0x1(%rcx),%edx
   2d0d3:	test   %edx,%edx
   2d0d5:	mov    %edx,-0x4(%r8)
   2d0d9:	pop    %r11
   2d0db:	pop    %rcx
   2d0dc:	jle    31083 <JS_CallInternal+0xacb3>
   2d0e2:	test   %eax,%eax
   2d0e4:	js     27110 <JS_CallInternal+0xd40>
   2d0ea:	je     2678a <JS_CallInternal+0x3ba>
   2d0f0:	mov    -0x8(%rbx),%rax
   2d0f4:	sub    $0x10,%rbx
   2d0f8:	cmp    $0xfffffff6,%eax
   2d0fb:	jbe    27053 <JS_CallInternal+0xc83>
   2d101:	mov    (%rbx),%rcx
   2d104:	mov    -0x4(%rcx),%edx
   2d107:	sub    $0x1,%edx
   2d10a:	mov    %edx,-0x4(%rcx)
   2d10d:	test   %edx,%edx
   2d10f:	jg     27053 <JS_CallInternal+0xc83>
   2d115:	mov    0x10(%r14),%rdi
   2d119:	mov    %rax,%rdx
   2d11c:	mov    %rcx,%rsi
   2d11f:	mov    %r10,-0x1f0(%rbp)
   2d126:	call   1f4a0 <__JS_FreeValueRT>
   2d12b:	mov    -0x1f0(%rbp),%r10
   2d132:	jmp    27053 <JS_CallInternal+0xc83>
   2d137:	mov    -0x220(%rbp),%eax
   2d13d:	mov    %rbx,%r14
   2d140:	mov    -0x1f0(%rbp),%rbx
   2d147:	add    $0x3,%r13
   2d14b:	add    $0x2,%eax
   2d14e:	cltq
   2d150:	shl    $0x4,%rax
   2d154:	sub    %rax,%rbx
   2d157:	mov    -0x198(%rbp),%rax
   2d15e:	mov    %rbx,%rdx
   2d161:	lea    0x10(%rbx),%rbx
   2d165:	mov    %rax,(%rdx)
   2d168:	mov    -0x188(%rbp),%rax
   2d16f:	mov    %rax,0x8(%rdx)
   2d173:	movzbl -0x1(%r13),%eax
   2d178:	mov    %rax,%r12
   2d17b:	mov    (%r15,%rax,8),%rax
   2d17f:	jmp    *%rax
   2d181:	sub    $0x8,%rsp
   2d185:	mov    %r13,%r9
   2d188:	mov    %r13,%rdx
   2d18b:	mov    %r14,%rdi
   2d18e:	push   $0x0
   2d190:	mov    -0x1f0(%rbp),%r8
   2d197:	mov    $0xf1,%ecx
   2d19c:	mov    -0x238(%rbp),%rsi
   2d1a3:	call   31850 <JS_GetPropertyInternal>
   2d1a8:	pop    %rsi
   2d1a9:	mov    -0x210(%rbp),%r10
   2d1b0:	cmp    $0x6,%edx
   2d1b3:	mov    %rax,%r8
   2d1b6:	mov    %rdx,%r13
   2d1b9:	pop    %rdi
   2d1ba:	je     27110 <JS_CallInternal+0xd40>
   2d1c0:	cmp    $0xffffffff,%edx
   2d1c3:	je     2d08b <JS_CallInternal+0x6cbb>
   2d1c9:	cmp    $0xfffffff6,%edx
   2d1cc:	jbe    2678a <JS_CallInternal+0x3ba>
   2d1d2:	mov    -0x4(%rax),%eax
   2d1d5:	sub    $0x1,%eax
   2d1d8:	mov    %eax,-0x4(%r8)
   2d1dc:	test   %eax,%eax
   2d1de:	jg     2678a <JS_CallInternal+0x3ba>
   2d1e4:	mov    0x10(%r14),%rdi
   2d1e8:	mov    %r8,%rsi
   2d1eb:	mov    %r10,-0x210(%rbp)
   2d1f2:	call   1f4a0 <__JS_FreeValueRT>
   2d1f7:	mov    -0x210(%rbp),%r10
   2d1fe:	jmp    2678a <JS_CallInternal+0x3ba>
   2d203:	nopl   0x0(%rax,%rax,1)
   2d208:	mov    %rbx,%rcx
   2d20b:	mov    -0x1f0(%rbp),%r13
   2d212:	mov    %r14,%rbx
   2d215:	mov    %r12,%r14
   2d218:	mov    -0x210(%rbp),%r12
   2d21f:	cmp    %rcx,-0x1d8(%rbp)
   2d226:	je     2f1ea <JS_CallInternal+0x8e1a>
   2d22c:	mov    %r12,-0x10(%rcx)
   2d230:	add    $0x1,%r13
   2d234:	mov    %rbx,-0x8(%rcx)
   2d238:	movzbl -0x1(%r13),%eax
   2d23d:	mov    %rcx,%rbx
   2d240:	mov    %rax,%r12
   2d243:	mov    (%r15,%rax,8),%rax
   2d247:	jmp    *%rax
   2d249:	mov    %r13,%r10
   2d24c:	mov    -0x210(%rbp),%rbx
   2d253:	mov    -0x220(%rbp),%r13
   2d25a:	mov    -0x230(%rbp),%r12
   2d261:	mov    0x10(%r14),%rdi
   2d265:	mov    %r12,%rsi
   2d268:	mov    %r10,-0x210(%rbp)
   2d26f:	call   163d0 <__js_free>
   2d274:	cmpl   $0x6,-0x188(%rbp)
   2d27b:	mov    -0x210(%rbp),%r10
   2d282:	je     27110 <JS_CallInternal+0xd40>
   2d288:	mov    -0x18(%rbx),%rax
   2d28c:	cmp    $0xfffffff6,%eax
   2d28f:	jbe    2d2a6 <JS_CallInternal+0x6ed6>
   2d291:	mov    -0x20(%rbx),%rcx
   2d295:	mov    -0x4(%rcx),%esi
   2d298:	lea    -0x1(%rsi),%edx
   2d29b:	mov    %edx,-0x4(%rcx)
   2d29e:	test   %edx,%edx
   2d2a0:	jle    2f5bd <JS_CallInternal+0x91ed>
   2d2a6:	mov    -0x1f0(%rbp),%rcx
   2d2ad:	mov    0x8(%rcx),%rax
   2d2b1:	cmp    $0xfffffff6,%eax
   2d2b4:	jbe    2d2ca <JS_CallInternal+0x6efa>
   2d2b6:	mov    (%rcx),%rcx
   2d2b9:	mov    -0x4(%rcx),%edx
   2d2bc:	sub    $0x1,%edx
   2d2bf:	mov    %edx,-0x4(%rcx)
   2d2c2:	test   %edx,%edx
   2d2c4:	jle    2f5d1 <JS_CallInternal+0x9201>
   2d2ca:	mov    -0x198(%rbp),%rax
   2d2d1:	add    $0x3,%r13
   2d2d5:	mov    %rax,-0x20(%rbx)
   2d2d9:	mov    -0x188(%rbp),%rax
   2d2e0:	mov    %rax,-0x18(%rbx)
   2d2e4:	movzbl -0x1(%r13),%eax
   2d2e9:	mov    -0x1f0(%rbp),%rbx
   2d2f0:	mov    %rax,%r12
   2d2f3:	mov    (%r15,%rax,8),%rax
   2d2f7:	jmp    *%rax
   2d2f9:	cmp    $0x1,%dl
   2d2fc:	je     2d6f0 <JS_CallInternal+0x7320>
   2d302:	or     $0x10,%ah
   2d305:	lea    -0x10(%rbx),%r13
   2d309:	movdqu -0x10(%rbx),%xmm6
   2d30e:	mov    %r14,%rdi
   2d311:	mov    %eax,-0x250(%rbp)
   2d317:	mov    -0x10(%rbx),%rax
   2d31b:	mov    -0x1f0(%rbp),%esi
   2d321:	movaps %xmm6,-0x270(%rbp)
   2d328:	mov    %rax,-0x200(%rbp)
   2d32f:	mov    0x8(%r13),%rax
   2d333:	mov    %rax,-0x238(%rbp)
   2d33a:	call   45b40 <js_get_function_name>
   2d33f:	lea    0xaedfe(%rip),%r8        # dc144 <_IO_stdin_used+0x144>
   2d346:	lea    0xaf284(%rip),%rsi        # dc5d1 <_IO_stdin_used+0x5d1>
   2d34d:	mov    %r14,%rdi
   2d350:	mov    %rdx,%rcx
   2d353:	mov    %rax,%rdx
   2d356:	call   459a0 <JS_ConcatString3>
   2d35b:	mov    %rax,%r8
   2d35e:	mov    %rdx,%r9
   2d361:	jmp    26af3 <JS_CallInternal+0x723>
   2d366:	mov    -0x1f0(%rbp),%eax
   2d36c:	mov    %r13,%rbx
   2d36f:	mov    -0x210(%rbp),%r13
   2d376:	add    $0x2,%eax
   2d379:	add    $0x3,%r13
   2d37d:	cltq
   2d37f:	shl    $0x4,%rax
   2d383:	sub    %rax,%rbx
   2d386:	mov    -0x198(%rbp),%rax
   2d38d:	mov    %rbx,%rdx
   2d390:	lea    0x10(%rbx),%rbx
   2d394:	mov    %rax,(%rdx)
   2d397:	mov    -0x188(%rbp),%rax
   2d39e:	mov    %rax,0x8(%rdx)
   2d3a2:	movzbl -0x1(%r13),%eax
   2d3a7:	mov    %rax,%r12
   2d3aa:	mov    (%r15,%rax,8),%rax
   2d3ae:	jmp    *%rax
   2d3b0:	mov    -0x220(%rbp),%eax
   2d3b6:	mov    %r13,%rbx
   2d3b9:	mov    -0x1f0(%rbp),%r13
   2d3c0:	add    $0x2,%eax
   2d3c3:	add    $0x3,%r13
   2d3c7:	cltq
   2d3c9:	shl    $0x4,%rax
   2d3cd:	sub    %rax,%rbx
   2d3d0:	mov    -0x198(%rbp),%rax
   2d3d7:	mov    %rbx,%rdx
   2d3da:	lea    0x10(%rbx),%rbx
   2d3de:	mov    %rax,(%rdx)
   2d3e1:	mov    -0x188(%rbp),%rax
   2d3e8:	mov    %rax,0x8(%rdx)
   2d3ec:	movzbl -0x1(%r13),%eax
   2d3f1:	mov    %rax,%r12
   2d3f4:	mov    (%r15,%rax,8),%rax
   2d3f8:	jmp    *%rax
   2d3fa:	mov    -0x1f0(%rbp),%eax
   2d400:	mov    %r13,%rbx
   2d403:	mov    -0x210(%rbp),%r13
   2d40a:	add    $0x1,%eax
   2d40d:	add    $0x5,%r13
   2d411:	cltq
   2d413:	shl    $0x4,%rax
   2d417:	sub    %rax,%rbx
   2d41a:	mov    -0x198(%rbp),%rax
   2d421:	mov    %rbx,%rdx
   2d424:	lea    0x10(%rbx),%rbx
   2d428:	mov    %rax,(%rdx)
   2d42b:	mov    -0x188(%rbp),%rax
   2d432:	mov    %rax,0x8(%rdx)
   2d436:	movzbl -0x1(%r13),%eax
   2d43b:	mov    %rax,%r12
   2d43e:	mov    (%r15,%rax,8),%rax
   2d442:	jmp    *%rax
   2d444:	cmp    $0x46,%r12d
   2d448:	je     2ddad <JS_CallInternal+0x79dd>
   2d44e:	lea    -0x30(%rbx),%r11
   2d452:	mov    -0x160(%rbp),%rax
   2d459:	lea    -0x10(%rbx),%rdi
   2d45d:	mov    (%r11),%rsi
   2d460:	mov    $0x8000,%r9d
   2d466:	mov    %r11,-0x1f0(%rbp)
   2d46d:	mov    0x8(%r11),%rdx
   2d471:	mov    %r13,0x30(%rax)
   2d475:	mov    -0x20(%rbx),%rcx
   2d479:	lea    -0x20(%rbx),%rax
   2d47d:	mov    %r11,%rbx
   2d480:	mov    0x8(%rax),%r8
   2d484:	push   0x8(%rdi)
   2d487:	push   (%rdi)
   2d489:	mov    %r14,%rdi
   2d48c:	call   33250 <JS_SetPropertyValue>
   2d491:	mov    -0x1f0(%rbp),%r11
   2d498:	pop    %r9
   2d49a:	mov    %eax,%r12d
   2d49d:	pop    %r10
   2d49f:	mov    0x8(%r11),%rax
   2d4a3:	cmp    $0xfffffff6,%eax
   2d4a6:	jbe    2d4bc <JS_CallInternal+0x70ec>
   2d4a8:	mov    (%r11),%rcx
   2d4ab:	mov    -0x4(%rcx),%esi
   2d4ae:	lea    -0x1(%rsi),%edx
   2d4b1:	mov    %edx,-0x4(%rcx)
   2d4b4:	test   %edx,%edx
   2d4b6:	jle    2eac8 <JS_CallInternal+0x86f8>
   2d4bc:	mov    %r13,%r10
   2d4bf:	test   %r12d,%r12d
   2d4c2:	jns    29381 <JS_CallInternal+0x2fb1>
   2d4c8:	jmp    27110 <JS_CallInternal+0xd40>
   2d4cd:	mov    (%rax),%edx
   2d4cf:	and    $0x3ffffff,%edx
   2d4d5:	jne    2c892 <JS_CallInternal+0x64c2>
   2d4db:	mov    %esi,%edx
   2d4dd:	mov    $0x7,%ecx
   2d4e2:	mov    %r8,%rsi
   2d4e5:	mov    %r14,%rdi
   2d4e8:	call   4bba0 <add_property>
   2d4ed:	test   %rax,%rax
   2d4f0:	je     302b8 <JS_CallInternal+0x9ee8>
   2d4f6:	mov    -0x210(%rbp),%rbx
   2d4fd:	mov    %r12,(%rax)
   2d500:	mov    %rbx,0x8(%rax)
   2d504:	mov    -0x1f0(%rbp),%rbx
   2d50b:	mov    0x8(%rbx),%rax
   2d50f:	cmp    $0xfffffff6,%eax
   2d512:	jbe    2d528 <JS_CallInternal+0x7158>
   2d514:	mov    (%rbx),%rcx
   2d517:	mov    -0x4(%rcx),%ebx
   2d51a:	lea    -0x1(%rbx),%edx
   2d51d:	mov    %edx,-0x4(%rcx)
   2d520:	test   %edx,%edx
   2d522:	jle    2fdea <JS_CallInternal+0x9a1a>
   2d528:	movzbl 0x0(%r13),%eax
   2d52d:	mov    -0x1f0(%rbp),%rbx
   2d534:	add    $0x1,%r13
   2d538:	mov    %rax,%r12
   2d53b:	mov    (%r15,%rax,8),%rax
   2d53f:	jmp    *%rax
   2d541:	mov    $0x8,%edx
   2d546:	jmp    2b6e9 <JS_CallInternal+0x5319>
   2d54b:	cmpl   $0xf2,-0x1f0(%rbp)
   2d555:	jg     2e75f <JS_CallInternal+0x838f>
   2d55b:	mov    -0x18(%rbx),%rax
   2d55f:	cmp    $0xfffffff6,%eax
   2d562:	jbe    26bca <JS_CallInternal+0x7fa>
   2d568:	mov    -0x20(%rbx),%rsi
   2d56c:	mov    -0x4(%rsi),%edx
   2d56f:	sub    $0x1,%edx
   2d572:	mov    %edx,-0x4(%rsi)
   2d575:	test   %edx,%edx
   2d577:	jg     26bca <JS_CallInternal+0x7fa>
   2d57d:	mov    0x10(%r14),%rdi
   2d581:	mov    %rax,%rdx
   2d584:	mov    %ecx,-0x1f0(%rbp)
   2d58a:	call   1f4a0 <__JS_FreeValueRT>
   2d58f:	mov    -0x1f0(%rbp),%ecx
   2d595:	jmp    26bca <JS_CallInternal+0x7fa>
   2d59a:	mov    %rsi,%rdi
   2d59d:	mov    $0xffffffffffffffff,%rcx
   2d5a4:	sub    $0x8,%rsp
   2d5a8:	mov    -0x10(%rbx),%r8
   2d5ac:	mov    -0x8(%rbx),%r9
   2d5b0:	mov    %rcx,%rdx
   2d5b3:	mov    -0x160(%rbp),%rax
   2d5ba:	mov    %rdi,%rsi
   2d5bd:	mov    $0x32,%ecx
   2d5c2:	mov    %r14,%rdi
   2d5c5:	mov    %r13,0x30(%rax)
   2d5c9:	push   $0x0
   2d5cb:	call   31850 <JS_GetPropertyInternal>
   2d5d0:	pop    %r11
   2d5d2:	mov    %r13,%r10
   2d5d5:	mov    %rax,%r12
   2d5d8:	mov    %rdx,%rax
   2d5db:	pop    %rdx
   2d5dc:	cmp    $0x6,%eax
   2d5df:	jne    2c28f <JS_CallInternal+0x5ebf>
   2d5e5:	jmp    27110 <JS_CallInternal+0xd40>
   2d5ea:	mov    %r8,%r9
   2d5ed:	mov    $0xffffffffffffffff,%rax
   2d5f4:	mov    -0x160(%rbp),%rdx
   2d5fb:	sub    $0x8,%rsp
   2d5ff:	mov    -0x10(%rbx),%r8
   2d603:	mov    %r14,%rdi
   2d606:	mov    %r10,-0x1f0(%rbp)
   2d60d:	mov    %r10,0x30(%rdx)
   2d611:	mov    %rax,%rdx
   2d614:	mov    %r9,%rax
   2d617:	mov    -0x8(%rbx),%r9
   2d61b:	push   $0x0
   2d61d:	mov    %rax,%rsi
   2d620:	call   31850 <JS_GetPropertyInternal>
   2d625:	pop    %rdi
   2d626:	mov    -0x1f0(%rbp),%r10
   2d62d:	cmp    $0x6,%edx
   2d630:	mov    %rax,%r12
   2d633:	pop    %r8
   2d635:	mov    %rdx,%rax
   2d638:	jne    2ba6b <JS_CallInternal+0x569b>
   2d63e:	jmp    27110 <JS_CallInternal+0xd40>
   2d643:	mov    %r8,%r9
   2d646:	mov    $0xffffffffffffffff,%rax
   2d64d:	sub    $0x8,%rsp
   2d651:	mov    -0x10(%rbx),%r8
   2d655:	mov    %rax,%rdx
   2d658:	mov    %r9,%rax
   2d65b:	mov    -0x160(%rbp),%rsi
   2d662:	mov    %r10,-0x1f0(%rbp)
   2d669:	mov    %r14,%rdi
   2d66c:	mov    -0x8(%rbx),%r9
   2d670:	mov    %r10,0x30(%rsi)
   2d674:	mov    %rax,%rsi
   2d677:	push   $0x0
   2d679:	call   31850 <JS_GetPropertyInternal>
   2d67e:	pop    %rcx
   2d67f:	mov    -0x1f0(%rbp),%r10
   2d686:	cmp    $0x6,%edx
   2d689:	pop    %rsi
   2d68a:	jne    2b9c9 <JS_CallInternal+0x55f9>
   2d690:	jmp    27110 <JS_CallInternal+0xd40>
   2d695:	mov    %r9,%rax
   2d698:	mov    $0xffffffffffffffff,%r12
   2d69f:	sub    $0x8,%rsp
   2d6a3:	mov    -0x8(%rbx),%r9
   2d6a7:	mov    -0x10(%rbx),%r8
   2d6ab:	mov    %r12,%rdx
   2d6ae:	mov    -0x160(%rbp),%rsi
   2d6b5:	mov    %r10,-0x1f0(%rbp)
   2d6bc:	mov    %r14,%rdi
   2d6bf:	mov    %r10,0x30(%rsi)
   2d6c3:	mov    %rax,%rsi
   2d6c6:	push   $0x0
   2d6c8:	call   31850 <JS_GetPropertyInternal>
   2d6cd:	pop    %r9
   2d6cf:	pop    %r10
   2d6d1:	cmp    $0x6,%edx
   2d6d4:	mov    -0x1f0(%rbp),%r10
   2d6db:	mov    %rdx,%r12
   2d6de:	jne    2bb66 <JS_CallInternal+0x5796>
   2d6e4:	jmp    27110 <JS_CallInternal+0xd40>
   2d6e9:	nopl   0x0(%rax)
   2d6f0:	or     $0x8,%ah
   2d6f3:	lea    -0x10(%rbx),%r13
   2d6f7:	movdqu -0x10(%rbx),%xmm5
   2d6fc:	mov    %r14,%rdi
   2d6ff:	mov    %eax,-0x250(%rbp)
   2d705:	mov    -0x10(%rbx),%rax
   2d709:	mov    -0x1f0(%rbp),%esi
   2d70f:	movaps %xmm5,-0x260(%rbp)
   2d716:	mov    %rax,-0x200(%rbp)
   2d71d:	mov    0x8(%r13),%rax
   2d721:	mov    %rax,-0x238(%rbp)
   2d728:	call   45b40 <js_get_function_name>
   2d72d:	lea    0xaea10(%rip),%r8        # dc144 <_IO_stdin_used+0x144>
   2d734:	lea    0xaee91(%rip),%rsi        # dc5cc <_IO_stdin_used+0x5cc>
   2d73b:	mov    %r14,%rdi
   2d73e:	mov    %rdx,%rcx
   2d741:	mov    %rax,%rdx
   2d744:	call   459a0 <JS_ConcatString3>
   2d749:	mov    %rax,%r8
   2d74c:	mov    %rdx,%r9
   2d74f:	jmp    26af3 <JS_CallInternal+0x723>
   2d754:	mov    %r8,%rax
   2d757:	mov    $0xffffffffffffffff,%r12
   2d75e:	sub    $0x8,%rsp
   2d762:	mov    -0x10(%rbx),%r8
   2d766:	mov    -0x8(%rbx),%r9
   2d76a:	mov    %rax,%rsi
   2d76d:	mov    -0x160(%rbp),%rdx
   2d774:	mov    %r10,-0x1f0(%rbp)
   2d77b:	mov    %r14,%rdi
   2d77e:	mov    %r10,0x30(%rdx)
   2d782:	mov    %r12,%rdx
   2d785:	push   $0x0
   2d787:	call   31850 <JS_GetPropertyInternal>
   2d78c:	pop    %r11
   2d78e:	mov    -0x1f0(%rbp),%r10
   2d795:	mov    %rdx,%r12
   2d798:	pop    %rdx
   2d799:	cmp    $0x6,%r12d
   2d79d:	jne    2bc25 <JS_CallInternal+0x5855>
   2d7a3:	jmp    27110 <JS_CallInternal+0xd40>
   2d7a8:	mov    -0x160(%rbp),%rcx
   2d7af:	mov    %r10,0x30(%rcx)
   2d7b3:	cmp    $0xfffffff6,%edx
   2d7b6:	jbe    2d7bc <JS_CallInternal+0x73ec>
   2d7b8:	addl   $0x1,-0x4(%rax)
   2d7bc:	mov    %rdx,-0x108(%rbp)
   2d7c3:	mov    %r14,%rdi
   2d7c6:	lea    -0x100(%rbp),%rsi
   2d7cd:	mov    $0x8c,%edx
   2d7d2:	mov    %r10,-0x1f0(%rbp)
   2d7d9:	mov    %rax,-0x110(%rbp)
   2d7e0:	call   54620 <js_unary_arith_slow>
   2d7e5:	mov    -0x1f0(%rbp),%r10
   2d7ec:	test   %eax,%eax
   2d7ee:	jne    27110 <JS_CallInternal+0xd40>
   2d7f4:	mov    -0x110(%rbp),%rcx
   2d7fb:	mov    (%r12),%rdx
   2d7ff:	mov    0x8(%r12),%rax
   2d804:	mov    %rcx,(%r12)
   2d808:	mov    -0x108(%rbp),%rcx
   2d80f:	mov    %rcx,0x8(%r12)
   2d814:	cmp    $0xfffffff6,%eax
   2d817:	jbe    2a198 <JS_CallInternal+0x3dc8>
   2d81d:	mov    -0x4(%rdx),%ecx
   2d820:	sub    $0x1,%ecx
   2d823:	mov    %ecx,-0x4(%rdx)
   2d826:	test   %ecx,%ecx
   2d828:	jg     2a198 <JS_CallInternal+0x3dc8>
   2d82e:	xchg   %rax,%rdx
   2d830:	mov    0x10(%r14),%rdi
   2d834:	mov    %rax,%rsi
   2d837:	call   1f4a0 <__JS_FreeValueRT>
   2d83c:	jmp    2a198 <JS_CallInternal+0x3dc8>
   2d841:	mov    -0x160(%rbp),%rcx
   2d848:	mov    %r10,0x30(%rcx)
   2d84c:	cmp    $0xfffffff6,%edx
   2d84f:	jbe    2d855 <JS_CallInternal+0x7485>
   2d851:	addl   $0x1,-0x4(%rax)
   2d855:	mov    %rdx,-0x118(%rbp)
   2d85c:	mov    %r14,%rdi
   2d85f:	lea    -0x110(%rbp),%rsi
   2d866:	mov    $0x8d,%edx
   2d86b:	mov    %r10,-0x1f0(%rbp)
   2d872:	mov    %rax,-0x120(%rbp)
   2d879:	call   54620 <js_unary_arith_slow>
   2d87e:	mov    -0x1f0(%rbp),%r10
   2d885:	test   %eax,%eax
   2d887:	jne    27110 <JS_CallInternal+0xd40>
   2d88d:	mov    -0x120(%rbp),%rcx
   2d894:	mov    (%r12),%rdx
   2d898:	mov    0x8(%r12),%rax
   2d89d:	mov    %rcx,(%r12)
   2d8a1:	mov    -0x118(%rbp),%rcx
   2d8a8:	mov    %rcx,0x8(%r12)
   2d8ad:	cmp    $0xfffffff6,%eax
   2d8b0:	jbe    2a1ee <JS_CallInternal+0x3e1e>
   2d8b6:	mov    -0x4(%rdx),%ecx
   2d8b9:	sub    $0x1,%ecx
   2d8bc:	mov    %ecx,-0x4(%rdx)
   2d8bf:	test   %ecx,%ecx
   2d8c1:	jg     2a1ee <JS_CallInternal+0x3e1e>
   2d8c7:	xchg   %rax,%rdx
   2d8c9:	mov    0x10(%r14),%rdi
   2d8cd:	mov    %rax,%rsi
   2d8d0:	call   1f4a0 <__JS_FreeValueRT>
   2d8d5:	jmp    2a1ee <JS_CallInternal+0x3e1e>
   2d8da:	test   %eax,%eax
   2d8dc:	je     27714 <JS_CallInternal+0x1344>
   2d8e2:	mov    -0x10(%rbx),%rsi
   2d8e6:	mov    -0x8(%rbx),%rdx
   2d8ea:	mov    $0x1,%ecx
   2d8ef:	mov    %r14,%rdi
   2d8f2:	mov    -0x160(%rbp),%rax
   2d8f9:	mov    %r13,0x30(%rax)
   2d8fd:	call   45230 <JS_ToStringInternal>
   2d902:	mov    %r13,%r10
   2d905:	mov    %rax,-0x198(%rbp)
   2d90c:	mov    %rdx,%r12
   2d90f:	mov    %rdx,-0x188(%rbp)
   2d916:	cmp    $0x6,%edx
   2d919:	je     27110 <JS_CallInternal+0xd40>
   2d91f:	mov    -0x8(%rbx),%rax
   2d923:	cmp    $0xfffffff6,%eax
   2d926:	jbe    2d93d <JS_CallInternal+0x756d>
   2d928:	mov    -0x10(%rbx),%rcx
   2d92c:	mov    -0x4(%rcx),%edx
   2d92f:	sub    $0x1,%edx
   2d932:	mov    %edx,-0x4(%rcx)
   2d935:	test   %edx,%edx
   2d937:	jle    3106f <JS_CallInternal+0xac9f>
   2d93d:	mov    -0x198(%rbp),%rax
   2d944:	mov    %r12,-0x8(%rbx)
   2d948:	mov    %rax,-0x10(%rbx)
   2d94c:	jmp    27714 <JS_CallInternal+0x1344>
   2d951:	cmp    $0x8,%edx
   2d954:	jne    2e6ce <JS_CallInternal+0x82fe>
   2d95a:	movq   %rax,%xmm0
   2d95f:	xorpd  0xbc299(%rip),%xmm0        # e9c00 <typed_array_size_log2+0x28>
   2d967:	movq   $0x8,-0x8(%rbx)
   2d96f:	movsd  %xmm0,-0x10(%rbx)
   2d974:	jmp    29fc1 <JS_CallInternal+0x3bf1>
   2d979:	test   %ecx,%ecx
   2d97b:	jne    3111f <JS_CallInternal+0xad4f>
   2d981:	mov    -0x18(%rbx),%rax
   2d985:	lea    -0x20(%rbx),%r12
   2d989:	cmp    $0xfffffff6,%eax
   2d98c:	jbe    2d9a3 <JS_CallInternal+0x75d3>
   2d98e:	mov    -0x20(%rbx),%rcx
   2d992:	mov    -0x4(%rcx),%esi
   2d995:	lea    -0x1(%rsi),%edx
   2d998:	mov    %edx,-0x4(%rcx)
   2d99b:	test   %edx,%edx
   2d99d:	jle    307c0 <JS_CallInternal+0xa3f0>
   2d9a3:	mov    -0x30(%rbx),%rsi
   2d9a7:	mov    -0x28(%rbx),%rdx
   2d9ab:	mov    $0x1,%ecx
   2d9b0:	mov    %r14,%rdi
   2d9b3:	mov    %r12,%rbx
   2d9b6:	call   96e90 <JS_IteratorClose>
   2d9bb:	jmp    2719d <JS_CallInternal+0xdcd>
   2d9c0:	cmp    $0x8,%r12d
   2d9c4:	jne    2e488 <JS_CallInternal+0x80b8>
   2d9ca:	pxor   %xmm0,%xmm0
   2d9ce:	movq   %r8,%xmm7
   2d9d3:	xor    %eax,%eax
   2d9d5:	mov    %edx,%ecx
   2d9d7:	cvtsi2sd %edi,%xmm0
   2d9db:	ucomisd %xmm7,%xmm0
   2d9df:	setnp  %al
   2d9e2:	cmove  %eax,%ecx
   2d9e5:	jmp    29f1e <JS_CallInternal+0x3b4e>
   2d9ea:	mov    -0x20(%rbx),%rsi
   2d9ee:	mov    -0x18(%rbx),%rdx
   2d9f2:	mov    %r10,%rcx
   2d9f5:	mov    %r12,%r8
   2d9f8:	mov    $0x1,%r9d
   2d9fe:	mov    %r14,%rdi
   2da01:	mov    %r10,-0x1f0(%rbp)
   2da08:	mov    %r12,-0x1e8(%rbp)
   2da0f:	call   3f580 <JS_SetPrototypeInternal>
   2da14:	mov    -0x1f0(%rbp),%r10
   2da1b:	test   %eax,%eax
   2da1d:	jns    2cdfb <JS_CallInternal+0x6a2b>
   2da23:	mov    %r13,%r10
   2da26:	jmp    27110 <JS_CallInternal+0xd40>
   2da2b:	nopl   0x0(%rax,%rax,1)
   2da30:	mov    0x10(%r14),%rdi
   2da34:	mov    %r9,%rsi
   2da37:	mov    %r10,%rdx
   2da3a:	mov    %rax,-0x1f0(%rbp)
   2da41:	call   1f4a0 <__JS_FreeValueRT>
   2da46:	mov    -0x1f0(%rbp),%rax
   2da4d:	jmp    2b234 <JS_CallInternal+0x4e64>
   2da52:	cmp    $0x8,%ecx
   2da55:	jne    2e458 <JS_CallInternal+0x8088>
   2da5b:	pxor   %xmm0,%xmm0
   2da5f:	movq   %r8,%xmm7
   2da64:	xor    %r12d,%r12d
   2da67:	cvtsi2sd %edi,%xmm0
   2da6b:	ucomisd %xmm7,%xmm0
   2da6f:	setnp  %r12b
   2da73:	cmovne %edx,%r12d
   2da77:	jmp    29e78 <JS_CallInternal+0x3aa8>
   2da7c:	cmp    $0x8,%r8d
   2da80:	jne    2e71b <JS_CallInternal+0x834b>
   2da86:	pxor   %xmm0,%xmm0
   2da8a:	movq   %r10,%xmm7
   2da8f:	xor    %r12d,%r12d
   2da92:	mov    $0x0,%eax
   2da97:	cvtsi2sd %edi,%xmm0
   2da9b:	ucomisd %xmm7,%xmm0
   2da9f:	setnp  %r12b
   2daa3:	cmovne %rax,%r12
   2daa7:	jmp    29e28 <JS_CallInternal+0x3a58>
   2daac:	cmp    $0x8,%r8d
   2dab0:	jne    2e73c <JS_CallInternal+0x836c>
   2dab6:	pxor   %xmm0,%xmm0
   2daba:	movq   %r10,%xmm7
   2dabf:	xor    %eax,%eax
   2dac1:	cvtsi2sd %edx,%xmm0
   2dac5:	ucomisd %xmm7,%xmm0
   2dac9:	mov    $0x1,%edx
   2dace:	setp   %al
   2dad1:	cmovne %rdx,%rax
   2dad5:	jmp    29ecf <JS_CallInternal+0x3aff>
   2dada:	xor    %ecx,%ecx
   2dadc:	mov    (%rbx),%rsi
   2dadf:	mov    -0x4(%rsi),%edx
   2dae2:	sub    $0x1,%edx
   2dae5:	mov    %edx,-0x4(%rsi)
   2dae8:	test   %edx,%edx
   2daea:	jle    2ec45 <JS_CallInternal+0x8875>
   2daf0:	mov    0x8(%r12),%rax
   2daf5:	cmp    $0xfffffff6,%eax
   2daf8:	jbe    2db0f <JS_CallInternal+0x773f>
   2dafa:	mov    (%r12),%rdx
   2dafe:	mov    -0x4(%rdx),%esi
   2db01:	sub    $0x1,%esi
   2db04:	mov    %esi,-0x4(%rdx)
   2db07:	test   %esi,%esi
   2db09:	jle    2ec9e <JS_CallInternal+0x88ce>
   2db0f:	cmp    $0xffffffff,%ecx
   2db12:	jne    2c6e5 <JS_CallInternal+0x6315>
   2db18:	mov    %r13,%r10
   2db1b:	jmp    27110 <JS_CallInternal+0xd40>
   2db20:	mov    -0x160(%rbp),%rax
   2db27:	mov    %r12d,%edx
   2db2a:	mov    %rbx,%rsi
   2db2d:	mov    %r14,%rdi
   2db30:	mov    %r13,0x30(%rax)
   2db34:	call   54620 <js_unary_arith_slow>
   2db39:	test   %eax,%eax
   2db3b:	je     2a2f6 <JS_CallInternal+0x3f26>
   2db41:	mov    %r13,%r10
   2db44:	jmp    27110 <JS_CallInternal+0xd40>
   2db49:	nopl   0x0(%rax)
   2db50:	mov    0x10(%r14),%rdi
   2db54:	mov    %rcx,%rsi
   2db57:	call   1f4a0 <__JS_FreeValueRT>
   2db5c:	jmp    2759d <JS_CallInternal+0x11cd>
   2db61:	mov    %r13,%r10
   2db64:	jmp    27110 <JS_CallInternal+0xd40>
   2db69:	mov    -0x160(%rbp),%rax
   2db70:	mov    %r12d,%edx
   2db73:	mov    %rbx,%rsi
   2db76:	mov    %r14,%rdi
   2db79:	mov    %r13,0x30(%rax)
   2db7d:	call   54620 <js_unary_arith_slow>
   2db82:	test   %eax,%eax
   2db84:	je     2a273 <JS_CallInternal+0x3ea3>
   2db8a:	mov    %r13,%r10
   2db8d:	jmp    27110 <JS_CallInternal+0xd40>
   2db92:	nopw   0x0(%rax,%rax,1)
   2db98:	mov    -0x160(%rbp),%rax
   2db9f:	mov    %r12d,%edx
   2dba2:	mov    %rbx,%rsi
   2dba5:	mov    %r14,%rdi
   2dba8:	mov    %r13,0x30(%rax)
   2dbac:	call   54b30 <js_post_inc_slow>
   2dbb1:	test   %eax,%eax
   2dbb3:	je     2a22e <JS_CallInternal+0x3e5e>
   2dbb9:	mov    %r13,%r10
   2dbbc:	jmp    27110 <JS_CallInternal+0xd40>
   2dbc1:	nopl   0x0(%rax)
   2dbc8:	mov    -0x160(%rbp),%rax
   2dbcf:	mov    %r12d,%edx
   2dbd2:	mov    %rbx,%rsi
   2dbd5:	mov    %r14,%rdi
   2dbd8:	mov    %r13,0x30(%rax)
   2dbdc:	call   54b30 <js_post_inc_slow>
   2dbe1:	test   %eax,%eax
   2dbe3:	je     2a2b3 <JS_CallInternal+0x3ee3>
   2dbe9:	mov    %r13,%r10
   2dbec:	jmp    27110 <JS_CallInternal+0xd40>
   2dbf1:	nopl   0x0(%rax)
   2dbf8:	mov    %r9d,%edx
   2dbfb:	mov    %rbx,%rsi
   2dbfe:	mov    %r14,%rdi
   2dc01:	mov    %r9d,-0x198(%rbp)
   2dc08:	mov    %r8,-0x1f0(%rbp)
   2dc0f:	mov    %r10,-0x210(%rbp)
   2dc16:	call   3ec50 <expand_fast_array>
   2dc1b:	mov    -0x198(%rbp),%r9d
   2dc22:	mov    -0x1f0(%rbp),%r8
   2dc29:	cmp    $0xffffffff,%eax
   2dc2c:	mov    -0x210(%rbp),%r10
   2dc33:	je     309c1 <JS_CallInternal+0xa5f1>
   2dc39:	mov    %r9d,0x38(%rbx)
   2dc3d:	xor    %eax,%eax
   2dc3f:	nop
   2dc40:	movdqu (%r12,%rax,1),%xmm0
   2dc46:	mov    0x30(%rbx),%rdx
   2dc4a:	movups %xmm0,(%rdx,%rax,1)
   2dc4e:	add    $0x10,%rax
   2dc52:	cmp    %r8,%rax
   2dc55:	jne    2dc40 <JS_CallInternal+0x7870>
   2dc57:	mov    0x20(%rbx),%rdx
   2dc5b:	mov    -0x220(%rbp),%rsi
   2dc62:	mov    0x8(%rdx),%rax
   2dc66:	mov    (%rdx),%rcx
   2dc69:	movq   $0x0,0x8(%rdx)
   2dc71:	mov    %rsi,(%rdx)
   2dc74:	cmp    $0xfffffff6,%eax
   2dc77:	jbe    2b0c9 <JS_CallInternal+0x4cf9>
   2dc7d:	mov    -0x4(%rcx),%edx
   2dc80:	sub    $0x1,%edx
   2dc83:	mov    %edx,-0x4(%rcx)
   2dc86:	test   %edx,%edx
   2dc88:	jg     2b0c9 <JS_CallInternal+0x4cf9>
   2dc8e:	mov    0x10(%r14),%rdi
   2dc92:	mov    %rax,%rdx
   2dc95:	mov    %rcx,%rsi
   2dc98:	call   1f4a0 <__JS_FreeValueRT>
   2dc9d:	jmp    2b0c9 <JS_CallInternal+0x4cf9>
   2dca2:	and    $0x2,%r12d
   2dca6:	je     2e834 <JS_CallInternal+0x8464>
   2dcac:	sub    $0x8,%rsp
   2dcb0:	mov    -0x40(%rbx),%rcx
   2dcb4:	mov    -0x38(%rbx),%r8
   2dcb8:	xor    %r9d,%r9d
   2dcbb:	push   $0x0
   2dcbd:	mov    %r14,%rdi
   2dcc0:	call   317c0 <JS_CallFree>
   2dcc5:	pop    %rcx
   2dcc6:	mov    -0x1f0(%rbp),%r10
   2dccd:	mov    %rdx,%r12
   2dcd0:	pop    %rsi
   2dcd1:	cmp    $0x6,%edx
   2dcd4:	je     27110 <JS_CallInternal+0xd40>
   2dcda:	mov    -0x8(%rbx),%rsi
   2dcde:	cmp    $0xfffffff6,%esi
   2dce1:	jbe    2dcf8 <JS_CallInternal+0x7928>
   2dce3:	mov    -0x10(%rbx),%rcx
   2dce7:	mov    -0x4(%rcx),%edx
   2dcea:	sub    $0x1,%edx
   2dced:	mov    %edx,-0x4(%rcx)
   2dcf0:	test   %edx,%edx
   2dcf2:	jle    3098a <JS_CallInternal+0xa5ba>
   2dcf8:	mov    %rax,-0x10(%rbx)
   2dcfc:	xor    %eax,%eax
   2dcfe:	mov    %r12,-0x8(%rbx)
   2dd02:	jmp    2bd11 <JS_CallInternal+0x5941>
   2dd07:	pxor   %xmm0,%xmm0
   2dd0b:	cvtsi2sd %rax,%xmm0
   2dd10:	mov    $0x8,%eax
   2dd15:	jmp    2bed1 <JS_CallInternal+0x5b01>
   2dd1a:	mov    %r10,-0x230(%rbp)
   2dd21:	mov    %r11d,%r9d
   2dd24:	xor    %ecx,%ecx
   2dd26:	mov    %r14,%rdi
   2dd29:	mov    -0x198(%rbp),%rsi
   2dd30:	mov    -0x210(%rbp),%rdx
   2dd37:	movq   $0x0,-0x2a0(%rbp)
   2dd42:	mov    $0x3,%r8d
   2dd48:	movq   $0x3,-0x298(%rbp)
   2dd53:	push   $0x2
   2dd55:	push   %r12
   2dd57:	push   -0x298(%rbp)
   2dd5d:	push   -0x2a0(%rbp)
   2dd63:	mov    %r11d,-0x220(%rbp)
   2dd6a:	call   263d0 <JS_CallInternal>
   2dd6f:	mov    -0x230(%rbp),%r10
   2dd76:	mov    -0x220(%rbp),%r11d
   2dd7d:	add    $0x20,%rsp
   2dd81:	mov    %rax,-0x198(%rbp)
   2dd88:	mov    %rdx,-0x188(%rbp)
   2dd8f:	jmp    28ab2 <JS_CallInternal+0x26e2>
   2dd94:	cmp    $0x46,%r12d
   2dd98:	jne    2d44e <JS_CallInternal+0x707e>
   2dd9e:	mov    -0x30(%rbx),%rax
   2dda2:	cmpw   $0x2,0x12(%rax)
   2dda7:	je     2d44e <JS_CallInternal+0x707e>
   2ddad:	lea    -0x30(%rbx),%r11
   2ddb1:	mov    -0x20(%rbx),%rcx
   2ddb5:	mov    -0x18(%rbx),%r8
   2ddb9:	mov    %r13,%rsi
   2ddbc:	mov    %r11,-0x1f0(%rbp)
   2ddc3:	mov    -0x30(%rbx),%rdx
   2ddc7:	push   -0x8(%rbx)
   2ddca:	mov    -0x150(%rbp),%rdi
   2ddd1:	push   -0x10(%rbx)
   2ddd4:	call   19cc0 <typed_put_extra.isra.0>
   2ddd9:	pop    %r11
   2dddb:	mov    -0x1f0(%rbp),%r11
   2dde2:	test   %eax,%eax
   2dde4:	pop    %r12
   2dde6:	je     2d452 <JS_CallInternal+0x7082>
   2ddec:	mov    -0x30(%rbx),%rsi
   2ddf0:	mov    0x8(%r11),%rdx
   2ddf4:	mov    %r14,%rdi
   2ddf7:	add    $0x1,%r13
   2ddfb:	call   1f620 <JS_FreeValue>
   2de00:	movzbl -0x1(%r13),%eax
   2de05:	mov    -0x1f0(%rbp),%rbx
   2de0c:	mov    %rax,%r12
   2de0f:	mov    (%r15,%rax,8),%rax
   2de13:	jmp    *%rax
   2de15:	mov    -0x160(%rbp),%rax
   2de1c:	sub    $0x8,%rsp
   2de20:	xor    %ecx,%ecx
   2de22:	xor    %r9d,%r9d
   2de25:	mov    %r10,-0x1f0(%rbp)
   2de2c:	xor    %r8d,%r8d
   2de2f:	mov    %r14,%rdi
   2de32:	mov    %r10,0x30(%rax)
   2de36:	mov    -0x158(%rbp),%rax
   2de3d:	mov    0x4d8(%rax),%rsi
   2de44:	mov    0x4e0(%rax),%rdx
   2de4b:	push   $0x0
   2de4d:	call   34b60 <build_backtrace>
   2de52:	pop    %rcx
   2de53:	mov    -0x1f0(%rbp),%r10
   2de5a:	pop    %rsi
   2de5b:	jmp    27132 <JS_CallInternal+0xd62>
   2de60:	mov    (%rax),%edx
   2de62:	and    $0x3ffffff,%edx
   2de68:	jne    2ccc8 <JS_CallInternal+0x68f8>
   2de6e:	sub    $0x8,%rsp
   2de72:	mov    -0x10(%rbx),%r8
   2de76:	mov    -0x8(%rbx),%r9
   2de7a:	mov    %r11,%rdx
   2de7d:	mov    -0x160(%rbp),%rax
   2de84:	mov    %r10,-0x210(%rbp)
   2de8b:	mov    %r12,%rsi
   2de8e:	mov    %r14,%rdi
   2de91:	mov    %r11,-0x1f0(%rbp)
   2de98:	mov    %r10,0x30(%rax)
   2de9c:	push   $0x8000
   2dea1:	push   %r11
   2dea3:	push   %r12
   2dea5:	call   325a0 <JS_SetPropertyInternal>
   2deaa:	mov    -0x1f0(%rbp),%r11
   2deb1:	add    $0x20,%rsp
   2deb5:	mov    -0x210(%rbp),%r10
   2debc:	cmp    $0xfffffff6,%r11d
   2dec0:	jbe    2ded7 <JS_CallInternal+0x7b07>
   2dec2:	mov    -0x4(%r12),%ecx
   2dec7:	lea    -0x1(%rcx),%edx
   2deca:	mov    %edx,-0x4(%r12)
   2decf:	test   %edx,%edx
   2ded1:	jle    30613 <JS_CallInternal+0xa243>
   2ded7:	sub    $0x20,%rbx
   2dedb:	test   %eax,%eax
   2dedd:	jns    2cd3f <JS_CallInternal+0x696f>
   2dee3:	jmp    27110 <JS_CallInternal+0xd40>
   2dee8:	xchg   %rax,%rdx
   2deea:	mov    %r14,%rdi
   2deed:	mov    %rax,%rsi
   2def0:	call   21ba0 <JS_ToBoolFree>
   2def5:	jmp    2bc79 <JS_CallInternal+0x58a9>
   2defa:	mov    -0x160(%rbp),%rdi
   2df01:	mov    %rdx,%r11
   2df04:	mov    %rsi,%r12
   2df07:	mov    %rcx,%rdx
   2df0a:	mov    %rdx,%r8
   2df0d:	mov    %rax,%rcx
   2df10:	mov    %r11,%rsi
   2df13:	mov    %r12,%rdx
   2df16:	mov    %r13,0x30(%rdi)
   2df1a:	mov    %r14,%rdi
   2df1d:	call   31e90 <JS_GetPropertyValue>
   2df22:	mov    %rax,%rcx
   2df25:	mov    %rdx,%rax
   2df28:	cmp    $0x6,%edx
   2df2b:	je     31231 <JS_CallInternal+0xae61>
   2df31:	mov    %rcx,%rdx
   2df34:	jmp    2bfb3 <JS_CallInternal+0x5be3>
   2df39:	mov    -0x1f0(%rbp),%rax
   2df40:	mov    %r9,%rdx
   2df43:	mov    %r10,%rcx
   2df46:	mov    %r12,%r8
   2df49:	mov    %r14,%rdi
   2df4c:	mov    %r9,-0x220(%rbp)
   2df53:	mov    %rax,%rsi
   2df56:	mov    %r10,-0x210(%rbp)
   2df5d:	mov    %r12,-0x208(%rbp)
   2df64:	call   35c60 <JS_CheckBrand>
   2df69:	cmp    $0xffffffff,%eax
   2df6c:	je     3168a <JS_CallInternal+0xb2ba>
   2df72:	mov    -0x210(%rbp),%r10
   2df79:	mov    -0x208(%rbp),%r11
   2df80:	movslq %eax,%rcx
   2df83:	mov    -0x220(%rbp),%r9
   2df8a:	jmp    29c36 <JS_CallInternal+0x3866>
   2df8f:	movq   $0x0,(%rbx)
   2df96:	movq   $0x1,0x8(%rbx)
   2df9e:	jmp    28f9c <JS_CallInternal+0x2bcc>
   2dfa3:	mov    -0x160(%rbp),%rax
   2dfaa:	mov    %rbx,%rsi
   2dfad:	mov    %r14,%rdi
   2dfb0:	mov    %r13,0x30(%rax)
   2dfb4:	call   54bb0 <js_not_slow>
   2dfb9:	test   %eax,%eax
   2dfbb:	je     2a142 <JS_CallInternal+0x3d72>
   2dfc1:	mov    %r13,%r10
   2dfc4:	jmp    27110 <JS_CallInternal+0xd40>
   2dfc9:	nopl   0x0(%rax)
   2dfd0:	mov    %rax,%rsi
   2dfd3:	mov    %r14,%rdi
   2dfd6:	mov    %r10,-0x1f0(%rbp)
   2dfdd:	call   21ba0 <JS_ToBoolFree>
   2dfe2:	mov    -0x1f0(%rbp),%r10
   2dfe9:	jmp    2b609 <JS_CallInternal+0x5239>
   2dfee:	mov    %rax,%rsi
   2dff1:	mov    %r14,%rdi
   2dff4:	mov    %r10,-0x1f0(%rbp)
   2dffb:	call   21ba0 <JS_ToBoolFree>
   2e000:	mov    -0x1f0(%rbp),%r10
   2e007:	jmp    2b5b3 <JS_CallInternal+0x51e3>
   2e00c:	mov    %rax,%rsi
   2e00f:	mov    %r14,%rdi
   2e012:	mov    %r10,-0x1f0(%rbp)
   2e019:	call   21ba0 <JS_ToBoolFree>
   2e01e:	mov    -0x1f0(%rbp),%r10
   2e025:	jmp    2b55d <JS_CallInternal+0x518d>
   2e02a:	xor    %ecx,%ecx
   2e02c:	mov    $0x3,%r8d
   2e032:	jmp    28bdc <JS_CallInternal+0x280c>
   2e037:	mov    %r10,-0x200(%rbp)
   2e03e:	mov    -0x1f0(%rbp),%r9d
   2e045:	xor    %ecx,%ecx
   2e047:	mov    %r14,%rdi
   2e04a:	mov    -0x220(%rbp),%rsi
   2e051:	mov    -0x230(%rbp),%rdx
   2e058:	movq   $0x0,-0x2b0(%rbp)
   2e063:	mov    $0x3,%r8d
   2e069:	movq   $0x3,-0x2a8(%rbp)
   2e074:	push   $0x0
   2e076:	push   %r12
   2e078:	push   -0x2a8(%rbp)
   2e07e:	push   -0x2b0(%rbp)
   2e084:	call   263d0 <JS_CallInternal>
   2e089:	mov    -0x200(%rbp),%r10
   2e090:	add    $0x20,%rsp
   2e094:	mov    %rax,-0x130(%rbp)
   2e09b:	mov    %rdx,-0x128(%rbp)
   2e0a2:	mov    %rax,-0x198(%rbp)
   2e0a9:	mov    %rdx,-0x188(%rbp)
   2e0b0:	jmp    28c23 <JS_CallInternal+0x2853>
   2e0b5:	mov    0x1(%r13),%ecx
   2e0b9:	lea    0x1(%r13,%rcx,1),%rcx
   2e0be:	cmpw   $0x1,0x12(%rdx)
   2e0c3:	jne    2849c <JS_CallInternal+0x20cc>
   2e0c9:	testb  $0x8,0x10(%rdx)
   2e0cd:	jne    2849c <JS_CallInternal+0x20cc>
   2e0d3:	mov    (%rcx),%rsi
   2e0d6:	cmp    %rsi,0x18(%rdx)
   2e0da:	jne    2849c <JS_CallInternal+0x20cc>
   2e0e0:	mov    0x8(%rcx),%eax
   2e0e3:	lea    0x10(%rbx),%rcx
   2e0e7:	shl    $0x4,%rax
   2e0eb:	add    0x20(%rdx),%rax
   2e0ef:	mov    (%rax),%rdx
   2e0f2:	mov    0x8(%rax),%rax
   2e0f6:	cmp    $0xfffffff6,%eax
   2e0f9:	jbe    2e0ff <JS_CallInternal+0x7d2f>
   2e0fb:	addl   $0x1,-0x4(%rdx)
   2e0ff:	mov    %rax,0x8(%rbx)
   2e103:	lea    0x5(%r13),%rax
   2e107:	mov    %rdx,(%rbx)
   2e10a:	lea    0x1(%rax),%r13
   2e10e:	movzbl (%rax),%eax
   2e111:	mov    %rcx,%rbx
   2e114:	mov    %rax,%r12
   2e117:	jmp    *(%r15,%rax,8)
   2e11b:	nopl   0x0(%rax,%rax,1)
   2e120:	mov    0x1(%r13),%ecx
   2e124:	lea    0x1(%r13,%rcx,1),%rcx
   2e129:	cmpw   $0x1,0x12(%rdx)
   2e12e:	jne    280fe <JS_CallInternal+0x1d2e>
   2e134:	testb  $0x8,0x10(%rdx)
   2e138:	jne    280fe <JS_CallInternal+0x1d2e>
   2e13e:	mov    (%rcx),%rsi
   2e141:	cmp    %rsi,0x18(%rdx)
   2e145:	jne    280fe <JS_CallInternal+0x1d2e>
   2e14b:	mov    0x8(%rcx),%eax
   2e14e:	lea    0x10(%rbx),%rcx
   2e152:	shl    $0x4,%rax
   2e156:	add    0x20(%rdx),%rax
   2e15a:	mov    (%rax),%rdx
   2e15d:	mov    0x8(%rax),%rax
   2e161:	cmp    $0xfffffff6,%eax
   2e164:	jbe    2e16a <JS_CallInternal+0x7d9a>
   2e166:	addl   $0x1,-0x4(%rdx)
   2e16a:	mov    %rax,0x8(%rbx)
   2e16e:	lea    0x5(%r13),%rax
   2e172:	mov    %rdx,(%rbx)
   2e175:	lea    0x1(%rax),%r13
   2e179:	movzbl (%rax),%eax
   2e17c:	mov    %rcx,%rbx
   2e17f:	mov    %rax,%r12
   2e182:	jmp    *(%r15,%rax,8)
   2e186:	cs nopw 0x0(%rax,%rax,1)
   2e190:	xor    %ecx,%ecx
   2e192:	mov    $0x3,%r8d
   2e198:	jmp    28a5e <JS_CallInternal+0x268e>
   2e19d:	cmp    $0x43,%r12d
   2e1a1:	jne    2b29b <JS_CallInternal+0x4ecb>
   2e1a7:	jmp    2b258 <JS_CallInternal+0x4e88>
   2e1ac:	nopl   0x0(%rax)
   2e1b0:	mov    %rax,%rsi
   2e1b3:	mov    %r14,%rdi
   2e1b6:	mov    %r10,-0x1f0(%rbp)
   2e1bd:	call   21ba0 <JS_ToBoolFree>
   2e1c2:	mov    -0x1f0(%rbp),%r10
   2e1c9:	jmp    2c429 <JS_CallInternal+0x6059>
   2e1ce:	testb  $0x8,0x10(%rax)
   2e1d2:	jne    2bbb6 <JS_CallInternal+0x57e6>
   2e1d8:	cmp    (%r11),%rdi
   2e1db:	jne    2bbb6 <JS_CallInternal+0x57e6>
   2e1e1:	mov    0x8(%r11),%edx
   2e1e5:	shl    $0x4,%rdx
   2e1e9:	add    0x20(%rax),%rdx
   2e1ed:	mov    0x8(%rdx),%r12
   2e1f1:	mov    (%rdx),%rax
   2e1f4:	cmp    $0xfffffff6,%r12d
   2e1f8:	jbe    2bc25 <JS_CallInternal+0x5855>
   2e1fe:	addl   $0x1,-0x4(%rax)
   2e202:	jmp    2bc25 <JS_CallInternal+0x5855>
   2e207:	cmp    $0xfffffffa,%eax
   2e20a:	jge    2e211 <JS_CallInternal+0x7e41>
   2e20c:	cmp    $0xfffffff8,%eax
   2e20f:	jge    2e27e <JS_CallInternal+0x7eae>
   2e211:	mov    -0x10(%rbx),%rsi
   2e215:	mov    -0x8(%rbx),%rdx
   2e219:	mov    $0x1,%ecx
   2e21e:	mov    %r14,%rdi
   2e221:	mov    -0x160(%rbp),%rax
   2e228:	mov    %r13,0x30(%rax)
   2e22c:	call   45230 <JS_ToStringInternal>
   2e231:	mov    %r13,%r10
   2e234:	mov    %rax,-0x198(%rbp)
   2e23b:	mov    %rdx,%r12
   2e23e:	mov    %rdx,-0x188(%rbp)
   2e245:	cmp    $0x6,%edx
   2e248:	je     27110 <JS_CallInternal+0xd40>
   2e24e:	mov    -0x8(%rbx),%rax
   2e252:	cmp    $0xfffffff6,%eax
   2e255:	jbe    2e26c <JS_CallInternal+0x7e9c>
   2e257:	mov    -0x10(%rbx),%rcx
   2e25b:	mov    -0x4(%rcx),%esi
   2e25e:	lea    -0x1(%rsi),%edx
   2e261:	mov    %edx,-0x4(%rcx)
   2e264:	test   %edx,%edx
   2e266:	jle    30b2e <JS_CallInternal+0xa75e>
   2e26c:	mov    -0x198(%rbp),%rax
   2e273:	mov    %r12,-0x8(%rbx)
   2e277:	mov    %rax,-0x10(%rbx)
   2e27b:	mov    %r12,%rax
   2e27e:	mov    -0x160(%rbp),%rcx
   2e285:	mov    -0x10(%rbx),%rdx
   2e289:	mov    %r13,0x30(%rcx)
   2e28d:	cmp    $0xfffffff6,%eax
   2e290:	jbe    2e296 <JS_CallInternal+0x7ec6>
   2e292:	addl   $0x1,-0x4(%rdx)
   2e296:	xchg   %rax,%rdx
   2e298:	mov    -0x20(%rbx),%rsi
   2e29c:	mov    %r14,%rdi
   2e29f:	mov    %rdx,%r8
   2e2a2:	mov    -0x18(%rbx),%rdx
   2e2a6:	mov    %rax,%rcx
   2e2a9:	call   31e90 <JS_GetPropertyValue>
   2e2ae:	mov    %r13,%r10
   2e2b1:	mov    %rax,%rcx
   2e2b4:	mov    %rdx,%rax
   2e2b7:	cmp    $0x6,%edx
   2e2ba:	je     27110 <JS_CallInternal+0xd40>
   2e2c0:	mov    %rcx,%rdx
   2e2c3:	jmp    2bf43 <JS_CallInternal+0x5b73>
   2e2c8:	mov    0x10(%r14),%rdi
   2e2cc:	mov    %r9d,%eax
   2e2cf:	mov    0x448(%rdi),%rdx
   2e2d6:	mov    (%rdx,%rax,8),%rsi
   2e2da:	mov    -0x4(%rsi),%eax
   2e2dd:	sub    $0x1,%eax
   2e2e0:	mov    %eax,-0x4(%rsi)
   2e2e3:	test   %eax,%eax
   2e2e5:	jg     278ad <JS_CallInternal+0x14dd>
   2e2eb:	mov    %ecx,-0x220(%rbp)
   2e2f1:	call   17120 <JS_FreeAtomStruct>
   2e2f6:	mov    -0x220(%rbp),%ecx
   2e2fc:	jmp    278ad <JS_CallInternal+0x14dd>
   2e301:	mov    0x10(%r14),%rdi
   2e305:	mov    0x448(%rdi),%rax
   2e30c:	mov    (%rax,%r12,8),%rsi
   2e310:	mov    -0x4(%rsi),%eax
   2e313:	sub    $0x1,%eax
   2e316:	mov    %eax,-0x4(%rsi)
   2e319:	test   %eax,%eax
   2e31b:	jg     294a1 <JS_CallInternal+0x30d1>
   2e321:	call   17120 <JS_FreeAtomStruct>
   2e326:	mov    -0x200(%rbp),%r11
   2e32d:	jmp    294a1 <JS_CallInternal+0x30d1>
   2e332:	testb  $0x8,0x10(%rax)
   2e336:	jne    2bad5 <JS_CallInternal+0x5705>
   2e33c:	mov    (%r11),%rdx
   2e33f:	test   $0x1,%dl
   2e342:	je     302aa <JS_CallInternal+0x9eda>
   2e348:	and    $0xfffffffffffffffe,%rdx
   2e34c:	mov    0xc(%r11),%ecx
   2e350:	cmp    %rsi,(%rdx)
   2e353:	jne    2bad9 <JS_CallInternal+0x5709>
   2e359:	mov    0x10(%r14),%rdi
   2e35d:	mov    %ecx,%r8d
   2e360:	and    $0x3f,%r8d
   2e364:	mov    0x8a4(%rdi,%r8,4),%edi
   2e36c:	cmp    %edi,0x10(%rdx)
   2e36f:	jne    2bad9 <JS_CallInternal+0x5709>
   2e375:	mov    0x8(%rdx),%rax
   2e379:	mov    0x8(%r11),%edx
   2e37d:	shl    $0x4,%rdx
   2e381:	add    0x20(%rax),%rdx
   2e385:	mov    0x8(%rdx),%r12
   2e389:	mov    (%rdx),%rax
   2e38c:	cmp    $0xfffffff6,%r12d
   2e390:	jbe    2bb66 <JS_CallInternal+0x5796>
   2e396:	addl   $0x1,-0x4(%rax)
   2e39a:	jmp    2bb66 <JS_CallInternal+0x5796>
   2e39f:	nop
   2e3a0:	mov    0x10(%r14),%rdi
   2e3a4:	mov    %rax,%rdx
   2e3a7:	mov    %rcx,%rsi
   2e3aa:	call   1f4a0 <__JS_FreeValueRT>
   2e3af:	jmp    29381 <JS_CallInternal+0x2fb1>
   2e3b4:	mov    0x10(%r14),%rdi
   2e3b8:	mov    %rcx,%rsi
   2e3bb:	call   1f4a0 <__JS_FreeValueRT>
   2e3c0:	jmp    29360 <JS_CallInternal+0x2f90>
   2e3c5:	cmp    %eax,%ecx
   2e3c7:	jne    2d44e <JS_CallInternal+0x707e>
   2e3cd:	movzbl 0x10(%rdx),%ecx
   2e3d1:	test   $0x10,%cl
   2e3d4:	je     2d44e <JS_CallInternal+0x707e>
   2e3da:	and    $0x2,%ecx
   2e3dd:	je     2d44e <JS_CallInternal+0x707e>
   2e3e3:	mov    0x18(%rdx),%rdi
   2e3e7:	mov    0x30(%rdi),%rcx
   2e3eb:	test   %rcx,%rcx
   2e3ee:	je     2e3fa <JS_CallInternal+0x802a>
   2e3f0:	testb  $0x1,0x10(%rcx)
   2e3f4:	je     2d44e <JS_CallInternal+0x707e>
   2e3fa:	mov    0x20(%rdx),%rsi
   2e3fe:	lea    -0x30(%rbx),%r11
   2e402:	mov    0x8(%rsi),%r8d
   2e406:	test   %r8d,%r8d
   2e409:	jne    2d452 <JS_CallInternal+0x7082>
   2e40f:	lea    0x1(%rax),%ecx
   2e412:	cmp    %ecx,0x28(%rdx)
   2e415:	jb     2d452 <JS_CallInternal+0x7082>
   2e41b:	cmp    %ecx,(%rsi)
   2e41d:	jae    2e43a <JS_CallInternal+0x806a>
   2e41f:	mov    0x18(%rdi),%r8d
   2e423:	testb  $0x8,0x3f(%rdi,%r8,4)
   2e429:	je     2d452 <JS_CallInternal+0x7082>
   2e42f:	mov    %ecx,%edi
   2e431:	mov    %rdi,(%rsi)
   2e434:	xor    %edi,%edi
   2e436:	mov    %rdi,0x8(%rsi)
   2e43a:	mov    %ecx,0x38(%rdx)
   2e43d:	mov    %eax,%eax
   2e43f:	movdqu -0x10(%rbx),%xmm0
   2e444:	shl    $0x4,%rax
   2e448:	add    0x30(%rdx),%rax
   2e44c:	movups %xmm0,(%rax)
   2e44f:	jmp    29360 <JS_CallInternal+0x2f90>
   2e454:	nopl   0x0(%rax)
   2e458:	mov    -0x160(%rbp),%rax
   2e45f:	mov    $0x1,%edx
   2e464:	mov    %rbx,%rsi
   2e467:	mov    %r14,%rdi
   2e46a:	mov    %r13,0x30(%rax)
   2e46e:	call   5f190 <js_eq_slow>
   2e473:	test   %eax,%eax
   2e475:	je     29e8b <JS_CallInternal+0x3abb>
   2e47b:	mov    %r13,%r10
   2e47e:	jmp    27110 <JS_CallInternal+0xd40>
   2e483:	nopl   0x0(%rax,%rax,1)
   2e488:	mov    -0x160(%rbp),%rax
   2e48f:	xor    %edx,%edx
   2e491:	mov    %rbx,%rsi
   2e494:	mov    %r14,%rdi
   2e497:	mov    %r13,0x30(%rax)
   2e49b:	call   5f190 <js_eq_slow>
   2e4a0:	test   %eax,%eax
   2e4a2:	je     29f2d <JS_CallInternal+0x3b5d>
   2e4a8:	mov    %r13,%r10
   2e4ab:	jmp    27110 <JS_CallInternal+0xd40>
   2e4b0:	mov    (%rax),%edx
   2e4b2:	and    $0x3ffffff,%edx
   2e4b8:	jne    277f8 <JS_CallInternal+0x1428>
   2e4be:	mov    0x180(%r14),%rsi
   2e4c5:	mov    0x188(%r14),%rdx
   2e4cc:	mov    %r12d,%ecx
   2e4cf:	mov    %r14,%rdi
   2e4d2:	mov    %r10,-0x1f0(%rbp)
   2e4d9:	call   72680 <JS_HasProperty>
   2e4de:	mov    -0x1f0(%rbp),%r10
   2e4e5:	test   %eax,%eax
   2e4e7:	js     27110 <JS_CallInternal+0xd40>
   2e4ed:	mov    $0x1,%eax
   2e4f2:	je     2780c <JS_CallInternal+0x143c>
   2e4f8:	mov    0x180(%r14),%rsi
   2e4ff:	xor    %r8d,%r8d
   2e502:	mov    %r12d,%ecx
   2e505:	mov    %r14,%rdi
   2e508:	mov    0x188(%r14),%rdx
   2e50f:	call   502e0 <JS_DeleteProperty>
   2e514:	mov    -0x1f0(%rbp),%r10
   2e51b:	test   %eax,%eax
   2e51d:	js     27110 <JS_CallInternal+0xd40>
   2e523:	setne  %al
   2e526:	movzbl %al,%eax
   2e529:	jmp    2780c <JS_CallInternal+0x143c>
   2e52e:	mov    0x10(%r14),%rdi
   2e532:	mov    0x448(%rdi),%rax
   2e539:	mov    (%rax,%rcx,8),%rsi
   2e53d:	mov    -0x4(%rsi),%eax
   2e540:	sub    $0x1,%eax
   2e543:	mov    %eax,-0x4(%rsi)
   2e546:	test   %eax,%eax
   2e548:	jg     29d20 <JS_CallInternal+0x3950>
   2e54e:	mov    %r8d,-0x230(%rbp)
   2e555:	call   17120 <JS_FreeAtomStruct>
   2e55a:	mov    -0x230(%rbp),%r8d
   2e561:	jmp    29d20 <JS_CallInternal+0x3950>
   2e566:	lea    0xadfe6(%rip),%rsi        # dc553 <_IO_stdin_used+0x553>
   2e56d:	mov    %r14,%rdi
   2e570:	xor    %eax,%eax
   2e572:	call   358b0 <JS_ThrowTypeError>
   2e577:	mov    -0x220(%rbp),%r8
   2e57e:	cmp    $0xfffffff6,%ebx
   2e581:	jbe    2e5a1 <JS_CallInternal+0x81d1>
   2e583:	mov    -0x1f0(%rbp),%rcx
   2e58a:	mov    -0x4(%rcx),%eax
   2e58d:	mov    %eax,-0x220(%rbp)
   2e593:	sub    $0x1,%eax
   2e596:	mov    %eax,-0x4(%rcx)
   2e599:	test   %eax,%eax
   2e59b:	jle    30a13 <JS_CallInternal+0xa643>
   2e5a1:	cmpl   $0xfffffff6,-0x230(%rbp)
   2e5a8:	jbe    2e5c8 <JS_CallInternal+0x81f8>
   2e5aa:	mov    -0x210(%rbp),%rbx
   2e5b1:	mov    -0x4(%rbx),%eax
   2e5b4:	mov    %eax,-0x1f0(%rbp)
   2e5ba:	sub    $0x1,%eax
   2e5bd:	mov    %eax,-0x4(%rbx)
   2e5c0:	test   %eax,%eax
   2e5c2:	jle    310b1 <JS_CallInternal+0xace1>
   2e5c8:	mov    $0x6,%edx
   2e5cd:	xor    %eax,%eax
   2e5cf:	jmp    2896c <JS_CallInternal+0x259c>
   2e5d4:	mov    0x10(%r14),%rdi
   2e5d8:	mov    0x448(%rdi),%rax
   2e5df:	mov    (%rax,%rcx,8),%rsi
   2e5e3:	mov    -0x4(%rsi),%eax
   2e5e6:	sub    $0x1,%eax
   2e5e9:	mov    %eax,-0x4(%rsi)
   2e5ec:	test   %eax,%eax
   2e5ee:	jg     2a645 <JS_CallInternal+0x4275>
   2e5f4:	mov    %r10,-0x210(%rbp)
   2e5fb:	call   17120 <JS_FreeAtomStruct>
   2e600:	mov    -0x210(%rbp),%r10
   2e607:	jmp    2a645 <JS_CallInternal+0x4275>
   2e60c:	mov    0x10(%r14),%rdi
   2e610:	mov    0x448(%rdi),%rax
   2e617:	mov    (%rax,%r12,8),%rsi
   2e61b:	mov    -0x4(%rsi),%eax
   2e61e:	sub    $0x1,%eax
   2e621:	mov    %eax,-0x4(%rsi)
   2e624:	test   %eax,%eax
   2e626:	jg     2a781 <JS_CallInternal+0x43b1>
   2e62c:	call   17120 <JS_FreeAtomStruct>
   2e631:	mov    -0x210(%rbp),%r11
   2e638:	jmp    2a781 <JS_CallInternal+0x43b1>
   2e63d:	mov    0x10(%r14),%rdi
   2e641:	mov    %rax,%rdx
   2e644:	mov    %ecx,-0x220(%rbp)
   2e64a:	call   1f4a0 <__JS_FreeValueRT>
   2e64f:	mov    -0x220(%rbp),%ecx
   2e655:	jmp    26bbd <JS_CallInternal+0x7ed>
   2e65a:	mov    0x10(%r14),%rdi
   2e65e:	mov    0x448(%rdi),%rsi
   2e665:	mov    (%rsi,%r12,8),%r8
   2e669:	mov    -0x4(%r8),%esi
   2e66d:	sub    $0x1,%esi
   2e670:	mov    %esi,-0x4(%r8)
   2e674:	test   %esi,%esi
   2e676:	jg     2cc60 <JS_CallInternal+0x6890>
   2e67c:	mov    %r8,%rsi
   2e67f:	mov    %rdx,-0x220(%rbp)
   2e686:	mov    %rdx,-0x210(%rbp)
   2e68d:	mov    %rax,-0x1f0(%rbp)
   2e694:	call   17120 <JS_FreeAtomStruct>
   2e699:	mov    -0x220(%rbp),%rdx
   2e6a0:	mov    -0x210(%rbp),%rcx
   2e6a7:	mov    -0x1f0(%rbp),%rax
   2e6ae:	jmp    2cc60 <JS_CallInternal+0x6890>
   2e6b3:	mov    -0x160(%rbp),%rdx
   2e6ba:	mov    -0x158(%rbp),%rdi
   2e6c1:	mov    %rax,%rsi
   2e6c4:	call   23640 <close_var_refs>
   2e6c9:	jmp    26f0e <JS_CallInternal+0xb3e>
   2e6ce:	mov    -0x160(%rbp),%rax
   2e6d5:	mov    %r12d,%edx
   2e6d8:	mov    %rbx,%rsi
   2e6db:	mov    %r14,%rdi
   2e6de:	mov    %r13,0x30(%rax)
   2e6e2:	call   54620 <js_unary_arith_slow>
   2e6e7:	test   %eax,%eax
   2e6e9:	je     29fc1 <JS_CallInternal+0x3bf1>
   2e6ef:	mov    %r13,%r10
   2e6f2:	jmp    27110 <JS_CallInternal+0xd40>
   2e6f7:	nopw   0x0(%rax,%rax,1)
   2e700:	mov    0x10(%r14),%rdi
   2e704:	mov    %rcx,%rsi
   2e707:	call   1f4a0 <__JS_FreeValueRT>
   2e70c:	jmp    26c5b <JS_CallInternal+0x88b>
   2e711:	mov    $0xffffffff,%ecx
   2e716:	jmp    26b9f <JS_CallInternal+0x7cf>
   2e71b:	cmp    $0xfffffff6,%r8d
   2e71f:	jbe    2e734 <JS_CallInternal+0x8364>
   2e721:	mov    -0x4(%r10),%eax
   2e725:	sub    $0x1,%eax
   2e728:	mov    %eax,-0x4(%r10)
   2e72c:	test   %eax,%eax
   2e72e:	jle    30d77 <JS_CallInternal+0xa9a7>
   2e734:	xor    %r12d,%r12d
   2e737:	jmp    29e28 <JS_CallInternal+0x3a58>
   2e73c:	cmp    $0xfffffff6,%r8d
   2e740:	jbe    2e755 <JS_CallInternal+0x8385>
   2e742:	mov    -0x4(%r10),%eax
   2e746:	sub    $0x1,%eax
   2e749:	mov    %eax,-0x4(%r10)
   2e74d:	test   %eax,%eax
   2e74f:	jle    310f0 <JS_CallInternal+0xad20>
   2e755:	mov    $0x1,%eax
   2e75a:	jmp    29ecf <JS_CallInternal+0x3aff>
   2e75f:	mov    0x10(%r14),%rdi
   2e763:	mov    -0x1f0(%rbp),%eax
   2e769:	mov    0x448(%rdi),%rdx
   2e770:	mov    (%rdx,%rax,8),%rsi
   2e774:	mov    -0x4(%rsi),%eax
   2e777:	sub    $0x1,%eax
   2e77a:	mov    %eax,-0x4(%rsi)
   2e77d:	test   %eax,%eax
   2e77f:	jg     2d55b <JS_CallInternal+0x718b>
   2e785:	mov    %ecx,-0x1f0(%rbp)
   2e78b:	call   17120 <JS_FreeAtomStruct>
   2e790:	mov    -0x1f0(%rbp),%ecx
   2e796:	jmp    2d55b <JS_CallInternal+0x718b>
   2e79b:	mov    -0x160(%rbp),%rax
   2e7a2:	mov    %r12d,%edx
   2e7a5:	mov    %rbx,%rsi
   2e7a8:	mov    %r14,%rdi
   2e7ab:	mov    %r13,0x30(%rax)
   2e7af:	call   54620 <js_unary_arith_slow>
   2e7b4:	test   %eax,%eax
   2e7b6:	je     2be96 <JS_CallInternal+0x5ac6>
   2e7bc:	mov    %r13,%r10
   2e7bf:	jmp    27110 <JS_CallInternal+0xd40>
   2e7c4:	nopl   0x0(%rax)
   2e7c8:	xor    %r12d,%r12d
   2e7cb:	jmp    2d026 <JS_CallInternal+0x6c56>
   2e7d0:	mov    0x10(%r14),%rdi
   2e7d4:	mov    %eax,%eax
   2e7d6:	mov    0x448(%rdi),%rdx
   2e7dd:	mov    (%rdx,%rax,8),%rsi
   2e7e1:	mov    -0x4(%rsi),%eax
   2e7e4:	sub    $0x1,%eax
   2e7e7:	mov    %eax,-0x4(%rsi)
   2e7ea:	test   %eax,%eax
   2e7ec:	jg     29c36 <JS_CallInternal+0x3866>
   2e7f2:	mov    %r10,-0x230(%rbp)
   2e7f9:	mov    %r11,-0x228(%rbp)
   2e800:	mov    %rcx,-0x220(%rbp)
   2e807:	mov    %r9,-0x210(%rbp)
   2e80e:	call   17120 <JS_FreeAtomStruct>
   2e813:	mov    -0x230(%rbp),%r10
   2e81a:	mov    -0x228(%rbp),%r11
   2e821:	mov    -0x220(%rbp),%rcx
   2e828:	mov    -0x210(%rbp),%r9
   2e82f:	jmp    29c36 <JS_CallInternal+0x3866>
   2e834:	sub    $0x8,%rsp
   2e838:	lea    -0x10(%rbx),%rax
   2e83c:	mov    -0x40(%rbx),%rcx
   2e840:	mov    -0x38(%rbx),%r8
   2e844:	mov    %r10,-0x1f0(%rbp)
   2e84b:	mov    $0x1,%r9d
   2e851:	push   %rax
   2e852:	jmp    2dcbd <JS_CallInternal+0x78ed>
   2e857:	mov    0x8(%r12),%rsi
   2e85c:	cmp    $0xfffffff6,%esi
   2e85f:	jbe    2e876 <JS_CallInternal+0x84a6>
   2e861:	mov    (%r12),%rdi
   2e865:	mov    -0x4(%rdi),%edx
   2e868:	sub    $0x1,%edx
   2e86b:	mov    %edx,-0x4(%rdi)
   2e86e:	test   %edx,%edx
   2e870:	jle    31354 <JS_CallInternal+0xaf84>
   2e876:	movq   $0x0,(%r12)
   2e87e:	movq   $0x3,0x8(%r12)
   2e887:	test   %r8d,%r8d
   2e88a:	js     27110 <JS_CallInternal+0xd40>
   2e890:	cmp    $0xfffffff6,%eax
   2e893:	jbe    2e8a6 <JS_CallInternal+0x84d6>
   2e895:	mov    -0x4(%rcx),%esi
   2e898:	lea    -0x1(%rsi),%edx
   2e89b:	mov    %edx,-0x4(%rcx)
   2e89e:	test   %edx,%edx
   2e8a0:	jle    30e34 <JS_CallInternal+0xaa64>
   2e8a6:	mov    -0x134(%rbp),%r10d
   2e8ad:	xor    %edx,%edx
   2e8af:	mov    $0x3,%esi
   2e8b4:	test   %r10d,%r10d
   2e8b7:	setne  %dl
   2e8ba:	xor    %edi,%edi
   2e8bc:	jmp    2c0ef <JS_CallInternal+0x5d1f>
   2e8c1:	mov    -0x54(%rcx),%edx
   2e8c4:	mov    %edx,-0x1f0(%rbp)
   2e8ca:	sub    $0x1,%edx
   2e8cd:	mov    %edx,-0x54(%rcx)
   2e8d0:	jne    2c322 <JS_CallInternal+0x5f52>
   2e8d6:	cmpb   $0x2,0x4a0(%rdi)
   2e8dd:	je     2c322 <JS_CallInternal+0x5f52>
   2e8e3:	lea    -0x50(%rcx),%rsi
   2e8e7:	mov    %rax,-0x1f0(%rbp)
   2e8ee:	call   235a0 <async_func_free.part.0>
   2e8f3:	mov    -0x160(%rbp),%rcx
   2e8fa:	lea    0x0(,%r12,8),%rsi
   2e902:	mov    -0x1f0(%rbp),%rax
   2e909:	add    0x28(%rcx),%rsi
   2e90d:	jmp    2c322 <JS_CallInternal+0x5f52>
   2e912:	mov    $0x3,%r12d
   2e918:	xor    %eax,%eax
   2e91a:	jmp    2bb66 <JS_CallInternal+0x5796>
   2e91f:	mov    $0x3,%r12d
   2e925:	xor    %eax,%eax
   2e927:	jmp    2bc25 <JS_CallInternal+0x5855>
   2e92c:	testb  $0x8,0x10(%r12)
   2e932:	jne    2c18a <JS_CallInternal+0x5dba>
   2e938:	mov    0x18(%r12),%rdx
   2e93d:	cmp    (%rax),%rdx
   2e940:	jne    2c18a <JS_CallInternal+0x5dba>
   2e946:	mov    0x8(%rax),%ecx
   2e949:	mov    0x18(%rdx),%edi
   2e94c:	lea    0x0(,%rcx,8),%rsi
   2e954:	lea    0x3c(%rsi,%rdi,4),%rsi
   2e959:	movzbl 0x3(%rdx,%rsi,1),%edx
   2e95e:	shr    $0x2,%dl
   2e961:	and    $0x3a,%edx
   2e964:	cmp    $0x2,%dl
   2e967:	jne    2c18a <JS_CallInternal+0x5dba>
   2e96d:	mov    %rcx,%rax
   2e970:	movdqu -0x10(%rbx),%xmm0
   2e975:	mov    %r14,%rdi
   2e978:	sub    $0x20,%rbx
   2e97c:	shl    $0x4,%rax
   2e980:	add    0x20(%r12),%rax
   2e985:	mov    %r11,-0x1f0(%rbp)
   2e98c:	add    $0x5,%r13
   2e990:	mov    (%rax),%rsi
   2e993:	mov    0x8(%rax),%rdx
   2e997:	movups %xmm0,(%rax)
   2e99a:	call   1f620 <JS_FreeValue>
   2e99f:	mov    -0x1f0(%rbp),%rdx
   2e9a6:	mov    %r12,%rsi
   2e9a9:	mov    %r14,%rdi
   2e9ac:	call   1f620 <JS_FreeValue>
   2e9b1:	movzbl -0x1(%r13),%eax
   2e9b6:	mov    %rax,%r12
   2e9b9:	mov    (%r15,%rax,8),%rax
   2e9bd:	jmp    *%rax
   2e9bf:	nop
   2e9c0:	lea    0xadbae(%rip),%rsi        # dc575 <_IO_stdin_used+0x575>
   2e9c7:	mov    %r14,%rdi
   2e9ca:	xor    %eax,%eax
   2e9cc:	mov    %r13,-0x1f0(%rbp)
   2e9d3:	call   37aa0 <JS_ThrowInternalError>
   2e9d8:	mov    -0x1f0(%rbp),%r10
   2e9df:	jmp    27110 <JS_CallInternal+0xd40>
   2e9e4:	mov    (%rdx),%eax
   2e9e6:	and    $0x3ffffff,%eax
   2e9eb:	jne    2c96f <JS_CallInternal+0x659f>
   2e9f1:	mov    0x180(%r14),%rsi
   2e9f8:	mov    0x188(%r14),%rdx
   2e9ff:	mov    %r12d,%ecx
   2ea02:	mov    %r14,%rdi
   2ea05:	mov    %r10,-0x1f0(%rbp)
   2ea0c:	call   72680 <JS_HasProperty>
   2ea11:	mov    -0x1f0(%rbp),%r10
   2ea18:	test   %eax,%eax
   2ea1a:	js     27110 <JS_CallInternal+0xd40>
   2ea20:	je     30572 <JS_CallInternal+0xa1a2>
   2ea26:	mov    0x188(%r14),%rdx
   2ea2d:	mov    0x180(%r14),%rax
   2ea34:	cmp    $0xfffffff6,%edx
   2ea37:	jbe    2ea3d <JS_CallInternal+0x866d>
   2ea39:	addl   $0x1,-0x4(%rax)
   2ea3d:	mov    %rax,(%rbx)
   2ea40:	mov    %rdx,0x8(%rbx)
   2ea44:	jmp    2c9be <JS_CallInternal+0x65ee>
   2ea49:	mov    -0x1f0(%rbp),%rax
   2ea50:	cmp    %rax,0x8(%r11)
   2ea54:	jne    2a9e3 <JS_CallInternal+0x4613>
   2ea5a:	cmpl   $0xffffffff,-0x210(%rbp)
   2ea61:	jne    2a9e3 <JS_CallInternal+0x4613>
   2ea67:	mov    -0x1f0(%rbp),%rax
   2ea6e:	mov    %r10,-0x238(%rbp)
   2ea75:	mov    %r8,%rcx
   2ea78:	mov    %r14,%rdi
   2ea7b:	mov    -0x210(%rbp),%rdx
   2ea82:	mov    -0x220(%rbp),%r9d
   2ea89:	push   $0x0
   2ea8b:	push   %r12
   2ea8d:	mov    -0x230(%rbp),%r8
   2ea94:	mov    %rax,%rsi
   2ea97:	call   9d260 <JS_CallConstructorInternal>
   2ea9c:	jmp    2aa16 <JS_CallInternal+0x4646>
   2eaa1:	movzbl %al,%edx
   2eaa4:	lea    0xada8e(%rip),%rsi        # dc539 <_IO_stdin_used+0x539>
   2eaab:	xor    %eax,%eax
   2eaad:	mov    %r14,%rdi
   2eab0:	mov    %r10,-0x1f0(%rbp)
   2eab7:	call   37aa0 <JS_ThrowInternalError>
   2eabc:	mov    -0x1f0(%rbp),%r10
   2eac3:	jmp    27110 <JS_CallInternal+0xd40>
   2eac8:	mov    0x10(%r14),%rdi
   2eacc:	mov    %rax,%rdx
   2eacf:	mov    %rcx,%rsi
   2ead2:	call   1f4a0 <__JS_FreeValueRT>
   2ead7:	jmp    2d4bc <JS_CallInternal+0x70ec>
   2eadc:	mov    0x10(%r14),%rdi
   2eae0:	mov    %rax,%rdx
   2eae3:	mov    %rcx,%rsi
   2eae6:	call   1f4a0 <__JS_FreeValueRT>
   2eaeb:	jmp    2a524 <JS_CallInternal+0x4154>
   2eaf0:	mov    0x10(%r14),%rdi
   2eaf4:	mov    %rsi,%rdx
   2eaf7:	mov    %rcx,%rsi
   2eafa:	mov    %rax,-0x1f0(%rbp)
   2eb01:	call   1f4a0 <__JS_FreeValueRT>
   2eb06:	mov    -0x1f0(%rbp),%rax
   2eb0d:	jmp    2c2ad <JS_CallInternal+0x5edd>
   2eb12:	test   %r9d,%r9d
   2eb15:	je     2eb59 <JS_CallInternal+0x8789>
   2eb17:	mov    %r12,%rbx
   2eb1a:	lea    (%r8,%r12,1),%r13
   2eb1e:	mov    %r10,%r15
   2eb21:	jmp    2eb2c <JS_CallInternal+0x875c>
   2eb23:	add    $0x10,%rbx
   2eb27:	cmp    %rbx,%r13
   2eb2a:	je     2eb56 <JS_CallInternal+0x8786>
   2eb2c:	mov    0x8(%rbx),%rax
   2eb30:	cmp    $0xfffffff6,%eax
   2eb33:	jbe    2eb23 <JS_CallInternal+0x8753>
   2eb35:	mov    (%rbx),%rcx
   2eb38:	mov    -0x4(%rcx),%edx
   2eb3b:	sub    $0x1,%edx
   2eb3e:	mov    %edx,-0x4(%rcx)
   2eb41:	test   %edx,%edx
   2eb43:	jg     2eb23 <JS_CallInternal+0x8753>
   2eb45:	mov    0x10(%r14),%rdi
   2eb49:	mov    %rax,%rdx
   2eb4c:	mov    %rcx,%rsi
   2eb4f:	call   1f4a0 <__JS_FreeValueRT>
   2eb54:	jmp    2eb23 <JS_CallInternal+0x8753>
   2eb56:	mov    %r15,%r10
   2eb59:	movq   $0x6,-0x188(%rbp)
   2eb64:	mov    %r12,%rbx
   2eb67:	movq   $0x0,-0x198(%rbp)
   2eb72:	jmp    27110 <JS_CallInternal+0xd40>
   2eb77:	sub    $0x8,%rsp
   2eb7b:	mov    -0x230(%rbp),%ecx
   2eb81:	mov    %r14,%rdi
   2eb84:	mov    %r13,%r9
   2eb87:	push   $0x0
   2eb89:	mov    -0x1f0(%rbp),%r8
   2eb90:	mov    %r12,%rsi
   2eb93:	mov    %r13,%rdx
   2eb96:	call   31850 <JS_GetPropertyInternal>
   2eb9b:	pop    %rdi
   2eb9c:	mov    -0x210(%rbp),%r10
   2eba3:	cmp    $0x6,%edx
   2eba6:	mov    %rax,%rcx
   2eba9:	pop    %r8
   2ebab:	mov    %rdx,%rax
   2ebae:	jne    27429 <JS_CallInternal+0x1059>
   2ebb4:	jmp    27110 <JS_CallInternal+0xd40>
   2ebb9:	mov    -0x160(%rbp),%rax
   2ebc0:	mov    0x4(%r9),%ecx
   2ebc4:	mov    %r14,%rdi
   2ebc7:	mov    %r10,-0x210(%rbp)
   2ebce:	mov    0x180(%r14),%rsi
   2ebd5:	mov    0x188(%r14),%rdx
   2ebdc:	mov    %r9,-0x1f0(%rbp)
   2ebe3:	mov    %r10,0x30(%rax)
   2ebe7:	call   72680 <JS_HasProperty>
   2ebec:	mov    -0x210(%rbp),%r10
   2ebf3:	test   %eax,%eax
   2ebf5:	js     27110 <JS_CallInternal+0xd40>
   2ebfb:	mov    -0x1f0(%rbp),%r9
   2ec02:	jne    2fd5d <JS_CallInternal+0x998d>
   2ec08:	mov    0x10(%r14),%rax
   2ec0c:	mov    0x4f0(%rax),%rax
   2ec13:	test   %rax,%rax
   2ec16:	je     2fd5d <JS_CallInternal+0x998d>
   2ec1c:	testb  $0x1,0x3c(%rax)
   2ec20:	je     2fd5d <JS_CallInternal+0x998d>
   2ec26:	mov    0x4(%r9),%esi
   2ec2a:	mov    %r14,%rdi
   2ec2d:	mov    %r10,-0x1f0(%rbp)
   2ec34:	call   378e0 <JS_ThrowReferenceErrorNotDefined>
   2ec39:	mov    -0x1f0(%rbp),%r10
   2ec40:	jmp    27110 <JS_CallInternal+0xd40>
   2ec45:	mov    0x10(%r14),%rdi
   2ec49:	mov    %rax,%rdx
   2ec4c:	mov    %ecx,-0x1f0(%rbp)
   2ec52:	call   1f4a0 <__JS_FreeValueRT>
   2ec57:	mov    -0x1f0(%rbp),%ecx
   2ec5d:	jmp    2daf0 <JS_CallInternal+0x7720>
   2ec62:	mov    %rdx,%rax
   2ec65:	mov    0x10(%r14),%rdi
   2ec69:	mov    %r9,%rdx
   2ec6c:	mov    %r10,-0x220(%rbp)
   2ec73:	mov    %rax,%rsi
   2ec76:	mov    %rcx,-0x210(%rbp)
   2ec7d:	mov    %r11,-0x218(%rbp)
   2ec84:	call   1f4a0 <__JS_FreeValueRT>
   2ec89:	mov    -0x220(%rbp),%r10
   2ec90:	mov    -0x210(%rbp),%rcx
   2ec97:	jmp    29c5a <JS_CallInternal+0x388a>
   2ec9c:	xor    %ecx,%ecx
   2ec9e:	xchg   %rax,%rdx
   2eca0:	mov    0x10(%r14),%rdi
   2eca4:	mov    %ecx,-0x1f0(%rbp)
   2ecaa:	mov    %rax,%rsi
   2ecad:	call   1f4a0 <__JS_FreeValueRT>
   2ecb2:	mov    -0x1f0(%rbp),%ecx
   2ecb8:	jmp    2db0f <JS_CallInternal+0x773f>
   2ecbd:	mov    0x10(%r14),%rdi
   2ecc1:	mov    %rsi,%rdx
   2ecc4:	mov    %rcx,%rsi
   2ecc7:	mov    %rax,-0x1f0(%rbp)
   2ecce:	call   1f4a0 <__JS_FreeValueRT>
   2ecd3:	mov    -0x1f0(%rbp),%rax
   2ecda:	jmp    2bc43 <JS_CallInternal+0x5873>
   2ecdf:	mov    0x10(%r14),%rdi
   2ece3:	mov    %rax,%rdx
   2ece6:	mov    %rcx,%rsi
   2ece9:	call   1f4a0 <__JS_FreeValueRT>
   2ecee:	jmp    2989c <JS_CallInternal+0x34cc>
   2ecf3:	mov    %r13,%r10
   2ecf6:	sub    $0x10,%rbx
   2ecfa:	jmp    27110 <JS_CallInternal+0xd40>
   2ecff:	mov    0x10(%r14),%rdi
   2ed03:	mov    %r10,%rsi
   2ed06:	mov    %r12,%rdx
   2ed09:	mov    %rcx,-0x1f0(%rbp)
   2ed10:	call   1f4a0 <__JS_FreeValueRT>
   2ed15:	mov    -0x1f0(%rbp),%rcx
   2ed1c:	jmp    29c73 <JS_CallInternal+0x38a3>
   2ed21:	mov    0x10(%r14),%rdi
   2ed25:	mov    %r10,%rsi
   2ed28:	mov    %r12,%rdx
   2ed2b:	call   1f4a0 <__JS_FreeValueRT>
   2ed30:	jmp    2ce14 <JS_CallInternal+0x6a44>
   2ed35:	mov    0x10(%r14),%rdi
   2ed39:	mov    %rcx,%rsi
   2ed3c:	call   1f4a0 <__JS_FreeValueRT>
   2ed41:	jmp    2c4a5 <JS_CallInternal+0x60d5>
   2ed46:	mov    0x10(%r14),%rdi
   2ed4a:	mov    %rsi,%rdx
   2ed4d:	mov    %rcx,%rsi
   2ed50:	mov    %rax,-0x1f0(%rbp)
   2ed57:	call   1f4a0 <__JS_FreeValueRT>
   2ed5c:	mov    -0x1f0(%rbp),%rax
   2ed63:	jmp    2ba89 <JS_CallInternal+0x56b9>
   2ed68:	mov    0x10(%r14),%rdi
   2ed6c:	mov    %rax,%rdx
   2ed6f:	mov    %rcx,%rsi
   2ed72:	call   1f4a0 <__JS_FreeValueRT>
   2ed77:	jmp    2ae1b <JS_CallInternal+0x4a4b>
   2ed7c:	mov    0x10(%r14),%rdi
   2ed80:	mov    %rax,%rdx
   2ed83:	mov    %rcx,%rsi
   2ed86:	call   1f4a0 <__JS_FreeValueRT>
   2ed8b:	jmp    2add7 <JS_CallInternal+0x4a07>
   2ed90:	mov    0x10(%r14),%rdi
   2ed94:	mov    %rax,%rdx
   2ed97:	mov    %rcx,%rsi
   2ed9a:	call   1f4a0 <__JS_FreeValueRT>
   2ed9f:	jmp    2ad8e <JS_CallInternal+0x49be>
   2eda4:	mov    0x10(%r14),%rdi
   2eda8:	mov    %rcx,%rsi
   2edab:	call   1f4a0 <__JS_FreeValueRT>
   2edb0:	jmp    27c0b <JS_CallInternal+0x183b>
   2edb5:	mov    0x10(%r14),%rdi
   2edb9:	mov    %rcx,%rsi
   2edbc:	call   1f4a0 <__JS_FreeValueRT>
   2edc1:	jmp    27c59 <JS_CallInternal+0x1889>
   2edc6:	mov    %rdi,%rsi
   2edc9:	mov    0x10(%r14),%rdi
   2edcd:	call   1f4a0 <__JS_FreeValueRT>
   2edd2:	jmp    27b6f <JS_CallInternal+0x179f>
   2edd7:	mov    0x10(%r14),%rdi
   2eddb:	mov    %rcx,%rsi
   2edde:	call   1f4a0 <__JS_FreeValueRT>
   2ede3:	jmp    27bbd <JS_CallInternal+0x17ed>
   2ede8:	mov    0x10(%r14),%rdi
   2edec:	mov    %r8,%rdx
   2edef:	call   1f4a0 <__JS_FreeValueRT>
   2edf4:	jmp    29dcf <JS_CallInternal+0x39ff>
   2edf9:	mov    %rsi,%rdx
   2edfc:	mov    %rdi,%rsi
   2edff:	mov    0x10(%r14),%rdi
   2ee03:	mov    %r8d,-0x230(%rbp)
   2ee0a:	mov    %rcx,-0x220(%rbp)
   2ee11:	mov    %rax,-0x210(%rbp)
   2ee18:	call   1f4a0 <__JS_FreeValueRT>
   2ee1d:	mov    -0x230(%rbp),%r8d
   2ee24:	mov    -0x220(%rbp),%rcx
   2ee2b:	mov    -0x210(%rbp),%rax
   2ee32:	jmp    2c7f1 <JS_CallInternal+0x6421>
   2ee37:	mov    %rax,-0x220(%rbp)
   2ee3e:	mov    0x10(%r14),%rdi
   2ee42:	mov    %rdx,%rax
   2ee45:	mov    %r12,%rdx
   2ee48:	mov    %rax,%rsi
   2ee4b:	mov    %r8d,-0x200(%rbp)
   2ee52:	mov    %rcx,-0x230(%rbp)
   2ee59:	call   1f4a0 <__JS_FreeValueRT>
   2ee5e:	mov    -0x200(%rbp),%r8d
   2ee65:	mov    -0x230(%rbp),%rcx
   2ee6c:	mov    -0x220(%rbp),%rax
   2ee73:	jmp    2c7c6 <JS_CallInternal+0x63f6>
   2ee78:	mov    0x10(%r14),%rdi
   2ee7c:	mov    %r11,%rdx
   2ee7f:	mov    %r12,%rsi
   2ee82:	mov    %ecx,-0x210(%rbp)
   2ee88:	mov    %r10,-0x1f0(%rbp)
   2ee8f:	call   1f4a0 <__JS_FreeValueRT>
   2ee94:	mov    -0x210(%rbp),%ecx
   2ee9a:	mov    -0x1f0(%rbp),%r10
   2eea1:	jmp    2c1f8 <JS_CallInternal+0x5e28>
   2eea6:	mov    0x10(%r14),%rdi
   2eeaa:	mov    %rax,%rdx
   2eead:	call   1f4a0 <__JS_FreeValueRT>
   2eeb2:	jmp    281a3 <JS_CallInternal+0x1dd3>
   2eeb7:	mov    0x10(%r14),%rdi
   2eebb:	mov    %rax,%rdx
   2eebe:	call   1f4a0 <__JS_FreeValueRT>
   2eec3:	jmp    281f7 <JS_CallInternal+0x1e27>
   2eec8:	mov    0x10(%r14),%rdi
   2eecc:	mov    %rax,%rdx
   2eecf:	mov    %rcx,%rsi
   2eed2:	call   1f4a0 <__JS_FreeValueRT>
   2eed7:	jmp    27f8f <JS_CallInternal+0x1bbf>
   2eedc:	mov    0x10(%r14),%rdi
   2eee0:	mov    %rax,%rdx
   2eee3:	mov    %rcx,%rsi
   2eee6:	call   1f4a0 <__JS_FreeValueRT>
   2eeeb:	jmp    27fd7 <JS_CallInternal+0x1c07>
   2eef0:	mov    0x10(%r14),%rdi
   2eef4:	mov    %rax,%rdx
   2eef7:	call   1f4a0 <__JS_FreeValueRT>
   2eefc:	jmp    27eff <JS_CallInternal+0x1b2f>
   2ef01:	mov    0x10(%r14),%rdi
   2ef05:	mov    %rax,%rdx
   2ef08:	mov    %rcx,%rsi
   2ef0b:	call   1f4a0 <__JS_FreeValueRT>
   2ef10:	jmp    27f47 <JS_CallInternal+0x1b77>
   2ef15:	mov    0x10(%r14),%rdi
   2ef19:	mov    %rax,%rdx
   2ef1c:	call   1f4a0 <__JS_FreeValueRT>
   2ef21:	jmp    27e59 <JS_CallInternal+0x1a89>
   2ef26:	mov    0x10(%r14),%rdi
   2ef2a:	mov    %rax,%rdx
   2ef2d:	call   1f4a0 <__JS_FreeValueRT>
   2ef32:	jmp    27ead <JS_CallInternal+0x1add>
   2ef37:	mov    0x10(%r14),%rdi
   2ef3b:	mov    %rcx,%rsi
   2ef3e:	call   1f4a0 <__JS_FreeValueRT>
   2ef43:	jmp    27ca6 <JS_CallInternal+0x18d6>
   2ef48:	mov    0x10(%r14),%rdi
   2ef4c:	mov    %rax,%rdx
   2ef4f:	call   1f4a0 <__JS_FreeValueRT>
   2ef54:	jmp    27e05 <JS_CallInternal+0x1a35>
   2ef59:	mov    0x10(%r14),%rdi
   2ef5d:	mov    %rax,%rdx
   2ef60:	mov    %rcx,%rsi
   2ef63:	call   1f4a0 <__JS_FreeValueRT>
   2ef68:	jmp    2801d <JS_CallInternal+0x1c4d>
   2ef6d:	mov    0x10(%r14),%rdi
   2ef71:	mov    %rax,%rdx
   2ef74:	mov    %rcx,%rsi
   2ef77:	mov    %r9,-0x1f0(%rbp)
   2ef7e:	call   1f4a0 <__JS_FreeValueRT>
   2ef83:	mov    -0x1f0(%rbp),%r9
   2ef8a:	jmp    28e05 <JS_CallInternal+0x2a35>
   2ef8f:	mov    0x10(%r14),%rdi
   2ef93:	mov    %rax,%rdx
   2ef96:	mov    %rcx,%rsi
   2ef99:	mov    %r9,-0x1f0(%rbp)
   2efa0:	call   1f4a0 <__JS_FreeValueRT>
   2efa5:	mov    -0x1f0(%rbp),%r9
   2efac:	jmp    28e24 <JS_CallInternal+0x2a54>
   2efb1:	mov    0x10(%r14),%rdi
   2efb5:	mov    %rcx,%rsi
   2efb8:	call   1f4a0 <__JS_FreeValueRT>
   2efbd:	jmp    2876c <JS_CallInternal+0x239c>
   2efc2:	mov    %rdi,%rsi
   2efc5:	mov    0x10(%r14),%rdi
   2efc9:	call   1f4a0 <__JS_FreeValueRT>
   2efce:	jmp    28636 <JS_CallInternal+0x2266>
   2efd3:	mov    0x10(%r14),%rdi
   2efd7:	mov    %rcx,%rsi
   2efda:	call   1f4a0 <__JS_FreeValueRT>
   2efdf:	jmp    28597 <JS_CallInternal+0x21c7>
   2efe4:	mov    0x10(%r14),%rdi
   2efe8:	mov    %rcx,%rsi
   2efeb:	call   1f4a0 <__JS_FreeValueRT>
   2eff0:	jmp    28681 <JS_CallInternal+0x22b1>
   2eff5:	mov    %rdi,%rsi
   2eff8:	mov    0x10(%r14),%rdi
   2effc:	call   1f4a0 <__JS_FreeValueRT>
   2f001:	jmp    28721 <JS_CallInternal+0x2351>
   2f006:	mov    0x10(%r14),%rdi
   2f00a:	mov    %rcx,%rsi
   2f00d:	call   1f4a0 <__JS_FreeValueRT>
   2f012:	jmp    27970 <JS_CallInternal+0x15a0>
   2f017:	mov    %rdi,%rsi
   2f01a:	mov    0x10(%r14),%rdi
   2f01e:	call   1f4a0 <__JS_FreeValueRT>
   2f023:	jmp    27abc <JS_CallInternal+0x16ec>
   2f028:	mov    %rdi,%rsi
   2f02b:	mov    0x10(%r14),%rdi
   2f02f:	call   1f4a0 <__JS_FreeValueRT>
   2f034:	jmp    27b16 <JS_CallInternal+0x1746>
   2f039:	mov    0x10(%r14),%rdi
   2f03d:	mov    %rcx,%rsi
   2f040:	call   1f4a0 <__JS_FreeValueRT>
   2f045:	jmp    279bf <JS_CallInternal+0x15ef>
   2f04a:	mov    %rdi,%rsi
   2f04d:	mov    0x10(%r14),%rdi
   2f051:	call   1f4a0 <__JS_FreeValueRT>
   2f056:	jmp    27a62 <JS_CallInternal+0x1692>
   2f05b:	mov    %rdi,%rsi
   2f05e:	mov    0x10(%r14),%rdi
   2f062:	call   1f4a0 <__JS_FreeValueRT>
   2f067:	jmp    28548 <JS_CallInternal+0x2178>
   2f06c:	mov    0x10(%r14),%rdi
   2f070:	mov    %rax,%rdx
   2f073:	mov    %rcx,%rsi
   2f076:	call   1f4a0 <__JS_FreeValueRT>
   2f07b:	jmp    28375 <JS_CallInternal+0x1fa5>
   2f080:	mov    0x10(%r14),%rdi
   2f084:	mov    %rax,%rdx
   2f087:	mov    %rcx,%rsi
   2f08a:	call   1f4a0 <__JS_FreeValueRT>
   2f08f:	jmp    283bb <JS_CallInternal+0x1feb>
   2f094:	mov    0x10(%r14),%rdi
   2f098:	mov    %rax,%rdx
   2f09b:	mov    %rcx,%rsi
   2f09e:	call   1f4a0 <__JS_FreeValueRT>
   2f0a3:	jmp    282e5 <JS_CallInternal+0x1f15>
   2f0a8:	mov    0x10(%r14),%rdi
   2f0ac:	mov    %rax,%rdx
   2f0af:	mov    %rcx,%rsi
   2f0b2:	call   1f4a0 <__JS_FreeValueRT>
   2f0b7:	jmp    2832d <JS_CallInternal+0x1f5d>
   2f0bc:	mov    0x10(%r14),%rdi
   2f0c0:	mov    %rax,%rdx
   2f0c3:	call   1f4a0 <__JS_FreeValueRT>
   2f0c8:	jmp    2824b <JS_CallInternal+0x1e7b>
   2f0cd:	mov    0x10(%r14),%rdi
   2f0d1:	mov    %rax,%rdx
   2f0d4:	call   1f4a0 <__JS_FreeValueRT>
   2f0d9:	jmp    2829d <JS_CallInternal+0x1ecd>
   2f0de:	mov    %r14,%rdi
   2f0e1:	mov    %r10,-0x1f0(%rbp)
   2f0e8:	call   37b60 <__js_poll_interrupts>
   2f0ed:	mov    -0x1f0(%rbp),%r10
   2f0f4:	test   %eax,%eax
   2f0f6:	je     2b58b <JS_CallInternal+0x51bb>
   2f0fc:	jmp    27110 <JS_CallInternal+0xd40>
   2f101:	mov    0x10(%r14),%rdi
   2f105:	mov    %rax,%rdx
   2f108:	mov    %rcx,-0x1f0(%rbp)
   2f10f:	call   1f4a0 <__JS_FreeValueRT>
   2f114:	mov    -0x1f0(%rbp),%rcx
   2f11b:	jmp    288b2 <JS_CallInternal+0x24e2>
   2f120:	mov    %rdx,%rax
   2f123:	mov    0x10(%r14),%rdi
   2f127:	mov    -0x210(%rbp),%rdx
   2f12e:	mov    %ecx,-0x1f0(%rbp)
   2f134:	mov    %rax,%rsi
   2f137:	call   1f4a0 <__JS_FreeValueRT>
   2f13c:	mov    -0x1f0(%rbp),%ecx
   2f142:	jmp    278fa <JS_CallInternal+0x152a>
   2f147:	mov    0xc(%r11),%ecx
   2f14b:	jmp    2d69f <JS_CallInternal+0x72cf>
   2f150:	mov    0x10(%r14),%rdi
   2f154:	mov    %rdx,-0x210(%rbp)
   2f15b:	mov    %r12,%rdx
   2f15e:	mov    %r8,-0x1f0(%rbp)
   2f165:	call   1f4a0 <__JS_FreeValueRT>
   2f16a:	mov    -0x210(%rbp),%rcx
   2f171:	mov    -0x1f0(%rbp),%r8
   2f178:	jmp    28f27 <JS_CallInternal+0x2b57>
   2f17d:	cmp    $0x8,%esi
   2f180:	je     31248 <JS_CallInternal+0xae78>
   2f186:	cmp    $0x8,%ecx
   2f189:	jne    2f193 <JS_CallInternal+0x8dc3>
   2f18b:	test   %esi,%esi
   2f18d:	je     31280 <JS_CallInternal+0xaeb0>
   2f193:	mov    -0x160(%rbp),%rax
   2f19a:	mov    %r12d,%edx
   2f19d:	mov    %rbx,%rsi
   2f1a0:	mov    %r14,%rdi
   2f1a3:	mov    %r13,0x30(%rax)
   2f1a7:	call   5ec30 <js_relational_slow>
   2f1ac:	test   %eax,%eax
   2f1ae:	jne    31640 <JS_CallInternal+0xb270>
   2f1b4:	sub    $0x10,%rbx
   2f1b8:	jmp    2b3b7 <JS_CallInternal+0x4fe7>
   2f1bd:	mov    0x10(%r14),%rdi
   2f1c1:	mov    %rcx,%rdx
   2f1c4:	mov    %rax,-0x210(%rbp)
   2f1cb:	mov    %r9,-0x1f0(%rbp)
   2f1d2:	call   1f4a0 <__JS_FreeValueRT>
   2f1d7:	mov    -0x210(%rbp),%rax
   2f1de:	mov    -0x1f0(%rbp),%r9
   2f1e5:	jmp    28829 <JS_CallInternal+0x2459>
   2f1ea:	xor    %eax,%eax
   2f1ec:	lea    0xad394(%rip),%rsi        # dc587 <_IO_stdin_used+0x587>
   2f1f3:	mov    %r14,%rdi
   2f1f6:	mov    %rcx,-0x210(%rbp)
   2f1fd:	mov    %r13,-0x1f0(%rbp)
   2f204:	call   37aa0 <JS_ThrowInternalError>
   2f209:	cmp    $0xfffffff6,%ebx
   2f20c:	mov    -0x1f0(%rbp),%r10
   2f213:	mov    -0x210(%rbp),%rcx
   2f21a:	jbe    2f231 <JS_CallInternal+0x8e61>
   2f21c:	mov    -0x4(%r12),%eax
   2f221:	sub    $0x1,%eax
   2f224:	mov    %eax,-0x4(%r12)
   2f229:	test   %eax,%eax
   2f22b:	jle    3161e <JS_CallInternal+0xb24e>
   2f231:	mov    %rcx,%rbx
   2f234:	jmp    27110 <JS_CallInternal+0xd40>
   2f239:	mov    0x10(%r14),%rdi
   2f23d:	mov    %rcx,%rdx
   2f240:	mov    %rax,-0x210(%rbp)
   2f247:	mov    %r9,-0x1f0(%rbp)
   2f24e:	call   1f4a0 <__JS_FreeValueRT>
   2f253:	mov    -0x210(%rbp),%rax
   2f25a:	mov    -0x1f0(%rbp),%r9
   2f261:	jmp    28846 <JS_CallInternal+0x2476>
   2f266:	mov    -0x160(%rbp),%rax
   2f26d:	mov    %r12d,%edx
   2f270:	mov    %rbx,%rsi
   2f273:	mov    %r14,%rdi
   2f276:	mov    %r13,0x30(%rax)
   2f27a:	call   54f30 <js_binary_logic_slow>
   2f27f:	test   %eax,%eax
   2f281:	jne    31509 <JS_CallInternal+0xb139>
   2f287:	sub    $0x10,%rbx
   2f28b:	jmp    2b431 <JS_CallInternal+0x5061>
   2f290:	mov    %r13,%r10
   2f293:	jmp    27110 <JS_CallInternal+0xd40>
   2f298:	mov    %r14,%rdi
   2f29b:	mov    %r10,-0x1f0(%rbp)
   2f2a2:	call   37b60 <__js_poll_interrupts>
   2f2a7:	mov    -0x1f0(%rbp),%r10
   2f2ae:	test   %eax,%eax
   2f2b0:	je     2a3dd <JS_CallInternal+0x400d>
   2f2b6:	jmp    27110 <JS_CallInternal+0xd40>
   2f2bb:	pxor   %xmm0,%xmm0
   2f2bf:	cvtsi2sd %rax,%xmm0
   2f2c4:	movq   $0x8,-0x18(%rbx)
   2f2cc:	sub    $0x10,%rbx
   2f2d0:	movsd  %xmm0,-0x10(%rbx)
   2f2d5:	jmp    2b7eb <JS_CallInternal+0x541b>
   2f2da:	cmp    $0x8,%edx
   2f2dd:	je     3104c <JS_CallInternal+0xac7c>
   2f2e3:	cmp    $0x8,%eax
   2f2e6:	jne    2b70b <JS_CallInternal+0x533b>
   2f2ec:	test   %edx,%edx
   2f2ee:	jne    2b70b <JS_CallInternal+0x533b>
   2f2f4:	pxor   %xmm1,%xmm1
   2f2f8:	cvtsi2sd %esi,%xmm1
   2f2fc:	movq   %rcx,%xmm0
   2f301:	mulsd  %xmm1,%xmm0
   2f305:	jmp    2f2c4 <JS_CallInternal+0x8ef4>
   2f307:	mov    0x10(%r14),%rdi
   2f30b:	mov    %rax,%rdx
   2f30e:	mov    %rcx,-0x210(%rbp)
   2f315:	mov    %r8,-0x1f0(%rbp)
   2f31c:	call   1f4a0 <__JS_FreeValueRT>
   2f321:	mov    -0x210(%rbp),%rcx
   2f328:	mov    -0x1f0(%rbp),%r8
   2f32f:	jmp    2c543 <JS_CallInternal+0x6173>
   2f334:	mov    0x10(%r14),%rdi
   2f338:	mov    %rax,%rdx
   2f33b:	mov    %rcx,%rsi
   2f33e:	mov    %r10,-0x210(%rbp)
   2f345:	call   1f4a0 <__JS_FreeValueRT>
   2f34a:	mov    -0x210(%rbp),%r10
   2f351:	jmp    2a669 <JS_CallInternal+0x4299>
   2f356:	mov    %r13,%r10
   2f359:	jmp    27110 <JS_CallInternal+0xd40>
   2f35e:	add    $0x10,%rbx
   2f362:	jmp    27110 <JS_CallInternal+0xd40>
   2f367:	mov    (%rcx),%eax
   2f369:	and    $0x3ffffff,%eax
   2f36e:	jne    2c780 <JS_CallInternal+0x63b0>
   2f374:	mov    %edi,%edx
   2f376:	mov    -0x200(%rbp),%rdi
   2f37d:	lea    -0x80(%rbp),%rsi
   2f381:	call   19250 <JS_AtomGetStrRT.constprop.0>
   2f386:	lea    0xb0b13(%rip),%rsi        # dfea0 <_IO_stdin_used+0x3ea0>
   2f38d:	mov    %r14,%rdi
   2f390:	mov    %rax,%rdx
   2f393:	xor    %eax,%eax
   2f395:	call   358b0 <JS_ThrowTypeError>
   2f39a:	mov    -0x1f0(%rbp),%rax
   2f3a1:	mov    0x8(%rax),%r12
   2f3a5:	cmp    $0xfffffff6,%r12d
   2f3a9:	ja     307d4 <JS_CallInternal+0xa404>
   2f3af:	mov    -0x210(%rbp),%rax
   2f3b6:	mov    0x8(%rax),%rsi
   2f3ba:	cmp    $0xfffffff6,%esi
   2f3bd:	ja     30ff6 <JS_CallInternal+0xac26>
   2f3c3:	xor    %r10d,%r10d
   2f3c6:	movq   $0x6,-0x18(%rbx)
   2f3ce:	mov    %r10,-0x20(%rbx)
   2f3d2:	mov    -0x1f0(%rbp),%rbx
   2f3d9:	mov    %r13,%r10
   2f3dc:	jmp    27110 <JS_CallInternal+0xd40>
   2f3e1:	mov    0xc(%r11),%ecx
   2f3e5:	jmp    2d75e <JS_CallInternal+0x738e>
   2f3ea:	lea    0xb0a3f(%rip),%rsi        # dfe30 <_IO_stdin_used+0x3e30>
   2f3f1:	mov    %r14,%rdi
   2f3f4:	xor    %eax,%eax
   2f3f6:	mov    %r10,-0x1f0(%rbp)
   2f3fd:	call   377a0 <JS_ThrowReferenceError>
   2f402:	mov    -0x1f0(%rbp),%r10
   2f409:	jmp    27110 <JS_CallInternal+0xd40>
   2f40e:	lea    0xad0b2(%rip),%rdx        # dc4c7 <_IO_stdin_used+0x4c7>
   2f415:	test   %r12d,%r12d
   2f418:	jne    30de1 <JS_CallInternal+0xaa11>
   2f41e:	lea    0xad0fe(%rip),%rsi        # dc523 <_IO_stdin_used+0x523>
   2f425:	mov    %r14,%rdi
   2f428:	xor    %eax,%eax
   2f42a:	mov    %r10,-0x1f0(%rbp)
   2f431:	call   377a0 <JS_ThrowReferenceError>
   2f436:	mov    -0x1f0(%rbp),%r10
   2f43d:	jmp    27110 <JS_CallInternal+0xd40>
   2f442:	mov    -0x150(%rbp),%rax
   2f449:	lea    0xad077(%rip),%rdx        # dc4c7 <_IO_stdin_used+0x4c7>
   2f450:	mov    0x30(%rax),%rax
   2f454:	mov    0x4(%rax,%rcx,8),%eax
   2f458:	test   %eax,%eax
   2f45a:	jne    30e07 <JS_CallInternal+0xaa37>
   2f460:	lea    0xad0bc(%rip),%rsi        # dc523 <_IO_stdin_used+0x523>
   2f467:	mov    %r14,%rdi
   2f46a:	xor    %eax,%eax
   2f46c:	mov    %r10,-0x1f0(%rbp)
   2f473:	call   377a0 <JS_ThrowReferenceError>
   2f478:	mov    -0x1f0(%rbp),%r10
   2f47f:	jmp    27110 <JS_CallInternal+0xd40>
   2f484:	mov    0x10(%r14),%rdi
   2f488:	mov    %rax,%rdx
   2f48b:	mov    %rcx,%rsi
   2f48e:	call   1f4a0 <__JS_FreeValueRT>
   2f493:	jmp    2cb34 <JS_CallInternal+0x6764>
   2f498:	mov    -0x160(%rbp),%rax
   2f49f:	mov    %r12d,%edx
   2f4a2:	mov    %rbx,%rsi
   2f4a5:	mov    %r14,%rdi
   2f4a8:	mov    %r13,0x30(%rax)
   2f4ac:	call   54f30 <js_binary_logic_slow>
   2f4b1:	test   %eax,%eax
   2f4b3:	jne    315d9 <JS_CallInternal+0xb209>
   2f4b9:	sub    $0x10,%rbx
   2f4bd:	jmp    2a333 <JS_CallInternal+0x3f63>
   2f4c2:	add    $0x10,%rbx
   2f4c6:	jmp    27110 <JS_CallInternal+0xd40>
   2f4cb:	mov    0x10(%r14),%rdi
   2f4cf:	mov    %rax,%rdx
   2f4d2:	mov    %rcx,%rsi
   2f4d5:	mov    %r8,-0x1f0(%rbp)
   2f4dc:	call   1f4a0 <__JS_FreeValueRT>
   2f4e1:	mov    -0x1f0(%rbp),%r8
   2f4e8:	jmp    2ab63 <JS_CallInternal+0x4793>
   2f4ed:	mov    0x10(%r14),%rdi
   2f4f1:	mov    %rax,%rdx
   2f4f4:	mov    %rcx,%rsi
   2f4f7:	mov    %r8,-0x1f0(%rbp)
   2f4fe:	call   1f4a0 <__JS_FreeValueRT>
   2f503:	mov    -0x1f0(%rbp),%r8
   2f50a:	jmp    2ab81 <JS_CallInternal+0x47b1>
   2f50f:	mov    %r14,%rdi
   2f512:	mov    %r10,-0x1f0(%rbp)
   2f519:	call   37b60 <__js_poll_interrupts>
   2f51e:	mov    -0x1f0(%rbp),%r10
   2f525:	test   %eax,%eax
   2f527:	je     2b636 <JS_CallInternal+0x5266>
   2f52d:	jmp    27110 <JS_CallInternal+0xd40>
   2f532:	movl   $0xffffffff,-0x134(%rbp)
   2f53c:	mov    0x8(%r12),%rsi
   2f541:	cmp    $0xfffffff6,%esi
   2f544:	ja     30586 <JS_CallInternal+0xa1b6>
   2f54a:	movq   $0x0,(%r12)
   2f552:	movq   $0x3,0x8(%r12)
   2f55b:	jmp    27110 <JS_CallInternal+0xd40>
   2f560:	mov    $0x1,%edx
   2f565:	mov    $0x3,%esi
   2f56a:	xor    %edi,%edi
   2f56c:	jmp    2c0ef <JS_CallInternal+0x5d1f>
   2f571:	mov    -0x150(%rbp),%rsi
   2f578:	movzwl %cx,%edx
   2f57b:	xor    %ecx,%ecx
   2f57d:	mov    %r14,%rdi
   2f580:	mov    %r10,-0x1f0(%rbp)
   2f587:	call   37940 <JS_ThrowReferenceErrorUninitialized2.isra.0>
   2f58c:	mov    -0x1f0(%rbp),%r10
   2f593:	jmp    27110 <JS_CallInternal+0xd40>
   2f598:	mov    %rdi,%rsi
   2f59b:	mov    0x10(%r14),%rdi
   2f59f:	call   1f4a0 <__JS_FreeValueRT>
   2f5a4:	jmp    2bdc8 <JS_CallInternal+0x59f8>
   2f5a9:	mov    %r13,%r10
   2f5ac:	jmp    27110 <JS_CallInternal+0xd40>
   2f5b1:	mov    %r13,%r10
   2f5b4:	add    $0x10,%rbx
   2f5b8:	jmp    27110 <JS_CallInternal+0xd40>
   2f5bd:	mov    0x10(%r14),%rdi
   2f5c1:	mov    %rax,%rdx
   2f5c4:	mov    %rcx,%rsi
   2f5c7:	call   1f4a0 <__JS_FreeValueRT>
   2f5cc:	jmp    2d2a6 <JS_CallInternal+0x6ed6>
   2f5d1:	mov    0x10(%r14),%rdi
   2f5d5:	mov    %rax,%rdx
   2f5d8:	mov    %rcx,%rsi
   2f5db:	call   1f4a0 <__JS_FreeValueRT>
   2f5e0:	jmp    2d2ca <JS_CallInternal+0x6efa>
   2f5e5:	mov    0x10(%r14),%rdi
   2f5e9:	lea    -0x80(%rbp),%rsi
   2f5ed:	mov    %r12d,%edx
   2f5f0:	mov    %r13,-0x1f0(%rbp)
   2f5f7:	call   19250 <JS_AtomGetStrRT.constprop.0>
   2f5fc:	lea    0xacfe9(%rip),%rsi        # dc5ec <_IO_stdin_used+0x5ec>
   2f603:	mov    %r14,%rdi
   2f606:	mov    %rax,%rdx
   2f609:	xor    %eax,%eax
   2f60b:	call   377a0 <JS_ThrowReferenceError>
   2f610:	cmp    $0xf2,%r12d
   2f617:	mov    -0x1f0(%rbp),%r10
   2f61e:	jle    27110 <JS_CallInternal+0xd40>
   2f624:	mov    0x10(%r14),%rdi
   2f628:	mov    %r12d,%esi
   2f62b:	call   1b7b0 <JS_FreeAtom.part.0.isra.0>
   2f630:	mov    -0x1f0(%rbp),%r10
   2f637:	jmp    27110 <JS_CallInternal+0xd40>
   2f63c:	mov    -0x160(%rbp),%rax
   2f643:	mov    %rbx,%rsi
   2f646:	mov    %r14,%rdi
   2f649:	mov    %r13,0x30(%rax)
   2f64d:	call   54d60 <js_shr_slow>
   2f652:	test   %eax,%eax
   2f654:	jne    31511 <JS_CallInternal+0xb141>
   2f65a:	sub    $0x10,%rbx
   2f65e:	jmp    2bede <JS_CallInternal+0x5b0e>
   2f663:	cmp    $0x8,%edx
   2f666:	je     30f01 <JS_CallInternal+0xab31>
   2f66c:	cmp    $0xffffffff,%edx
   2f66f:	je     30eb4 <JS_CallInternal+0xaae4>
   2f675:	lea    -0x2(%rdx),%eax
   2f678:	cmp    $0x1,%eax
   2f67b:	jbe    31521 <JS_CallInternal+0xb151>
   2f681:	cmp    $0xfffffff9,%edx
   2f684:	jne    30e48 <JS_CallInternal+0xaa78>
   2f68a:	cmp    $0xfffffff9,%r8d
   2f68e:	jne    30e48 <JS_CallInternal+0xaa78>
   2f694:	mov    %r10,%rsi
   2f697:	mov    %r10,-0x210(%rbp)
   2f69e:	mov    %r8,-0x230(%rbp)
   2f6a5:	mov    %rdx,-0x220(%rbp)
   2f6ac:	mov    %rdi,-0x1f0(%rbp)
   2f6b3:	call   19fb0 <js_string_eq.isra.0>
   2f6b8:	mov    -0x220(%rbp),%rdx
   2f6bf:	mov    %r14,%rdi
   2f6c2:	movslq %eax,%r12
   2f6c5:	mov    -0x1f0(%rbp),%rax
   2f6cc:	mov    %rax,%rsi
   2f6cf:	call   1f620 <JS_FreeValue>
   2f6d4:	mov    -0x210(%rbp),%r10
   2f6db:	mov    -0x230(%rbp),%r11
   2f6e2:	mov    %r14,%rdi
   2f6e5:	mov    %r10,%rsi
   2f6e8:	mov    %r11,%rdx
   2f6eb:	call   1f620 <JS_FreeValue>
   2f6f0:	jmp    29e28 <JS_CallInternal+0x3a58>
   2f6f5:	add    $0x10,%rbx
   2f6f9:	jmp    27110 <JS_CallInternal+0xd40>
   2f6fe:	mov    %r14,%rdi
   2f701:	mov    %r10,-0x1f0(%rbp)
   2f708:	call   37b60 <__js_poll_interrupts>
   2f70d:	mov    -0x1f0(%rbp),%r10
   2f714:	test   %eax,%eax
   2f716:	je     2c3d3 <JS_CallInternal+0x6003>
   2f71c:	jmp    27110 <JS_CallInternal+0xd40>
   2f721:	mov    -0x150(%rbp),%rax
   2f728:	mov    0x30(%rax),%rax
   2f72c:	mov    0x4(%rax,%rdx,8),%eax
   2f730:	lea    0xacd90(%rip),%rdx        # dc4c7 <_IO_stdin_used+0x4c7>
   2f737:	test   %eax,%eax
   2f739:	jne    30d52 <JS_CallInternal+0xa982>
   2f73f:	lea    0xacddd(%rip),%rsi        # dc523 <_IO_stdin_used+0x523>
   2f746:	mov    %r14,%rdi
   2f749:	xor    %eax,%eax
   2f74b:	mov    %r10,-0x1f0(%rbp)
   2f752:	call   377a0 <JS_ThrowReferenceError>
   2f757:	mov    -0x1f0(%rbp),%r10
   2f75e:	jmp    27110 <JS_CallInternal+0xd40>
   2f763:	mov    0x10(%r14),%rdi
   2f767:	mov    %rax,%rdx
   2f76a:	mov    %rcx,%rsi
   2f76d:	mov    %r11,-0x1f0(%rbp)
   2f774:	call   1f4a0 <__JS_FreeValueRT>
   2f779:	mov    -0x1f0(%rbp),%r11
   2f780:	jmp    2a7c2 <JS_CallInternal+0x43f2>
   2f785:	cmp    $0x8,%esi
   2f788:	je     30f31 <JS_CallInternal+0xab61>
   2f78e:	cmp    $0x8,%ecx
   2f791:	jne    2f79b <JS_CallInternal+0x93cb>
   2f793:	test   %esi,%esi
   2f795:	je     30f88 <JS_CallInternal+0xabb8>
   2f79b:	mov    -0x160(%rbp),%rax
   2f7a2:	mov    %r12d,%edx
   2f7a5:	mov    %rbx,%rsi
   2f7a8:	mov    %r14,%rdi
   2f7ab:	mov    %r13,0x30(%rax)
   2f7af:	call   5ec30 <js_relational_slow>
   2f7b4:	test   %eax,%eax
   2f7b6:	jne    31692 <JS_CallInternal+0xb2c2>
   2f7bc:	sub    $0x10,%rbx
   2f7c0:	jmp    297eb <JS_CallInternal+0x341b>
   2f7c5:	cmp    $0x8,%r12d
   2f7c9:	je     30ad7 <JS_CallInternal+0xa707>
   2f7cf:	cmp    $0xffffffff,%r12d
   2f7d3:	je     30a8f <JS_CallInternal+0xa6bf>
   2f7d9:	lea    -0x2(%r12),%eax
   2f7de:	cmp    $0x1,%eax
   2f7e1:	jbe    31726 <JS_CallInternal+0xb356>
   2f7e7:	cmp    $0xfffffff9,%r12d
   2f7eb:	jne    30a35 <JS_CallInternal+0xa665>
   2f7f1:	cmp    $0xfffffff9,%r8d
   2f7f5:	jne    30a35 <JS_CallInternal+0xa665>
   2f7fb:	mov    %r10,%rsi
   2f7fe:	mov    %rdx,%rdi
   2f801:	mov    %r10,-0x220(%rbp)
   2f808:	mov    %r8,-0x230(%rbp)
   2f80f:	mov    %rdx,-0x210(%rbp)
   2f816:	call   19fb0 <js_string_eq.isra.0>
   2f81b:	mov    %r12,%rdx
   2f81e:	mov    %r14,%rdi
   2f821:	mov    %eax,-0x1f0(%rbp)
   2f827:	mov    -0x210(%rbp),%rax
   2f82e:	mov    %rax,%rsi
   2f831:	call   1f620 <JS_FreeValue>
   2f836:	mov    -0x220(%rbp),%r10
   2f83d:	mov    -0x230(%rbp),%r11
   2f844:	mov    %r10,%rsi
   2f847:	mov    %r11,%rdx
   2f84a:	mov    %r14,%rdi
   2f84d:	call   1f620 <JS_FreeValue>
   2f852:	mov    -0x1f0(%rbp),%eax
   2f858:	xor    $0x1,%eax
   2f85b:	cltq
   2f85d:	jmp    29ecf <JS_CallInternal+0x3aff>
   2f862:	sub    $0x10,%rbx
   2f866:	jmp    27110 <JS_CallInternal+0xd40>
   2f86b:	mov    %r14,%rdi
   2f86e:	mov    %r10,-0x1f0(%rbp)
   2f875:	call   37b60 <__js_poll_interrupts>
   2f87a:	mov    -0x1f0(%rbp),%r10
   2f881:	test   %eax,%eax
   2f883:	je     2b5e1 <JS_CallInternal+0x5211>
   2f889:	jmp    27110 <JS_CallInternal+0xd40>
   2f88e:	mov    0x10(%r14),%rax
   2f892:	mov    0x4f0(%rax),%rax
   2f899:	test   %rax,%rax
   2f89c:	je     30705 <JS_CallInternal+0xa335>
   2f8a2:	testb  $0x1,0x3c(%rax)
   2f8a6:	je     30705 <JS_CallInternal+0xa335>
   2f8ac:	mov    %r12d,%esi
   2f8af:	mov    %r14,%rdi
   2f8b2:	mov    %r13,-0x1f0(%rbp)
   2f8b9:	call   378e0 <JS_ThrowReferenceErrorNotDefined>
   2f8be:	cmp    $0xf2,%r12d
   2f8c5:	mov    -0x1f0(%rbp),%r10
   2f8cc:	jle    27110 <JS_CallInternal+0xd40>
   2f8d2:	mov    0x10(%r14),%rdi
   2f8d6:	mov    %r12d,%esi
   2f8d9:	call   1b7b0 <JS_FreeAtom.part.0.isra.0>
   2f8de:	mov    -0x1f0(%rbp),%r10
   2f8e5:	jmp    27110 <JS_CallInternal+0xd40>
   2f8ea:	nopw   0x0(%rax,%rax,1)
   2f8f0:	mov    0x10(%r14),%rdi
   2f8f4:	mov    %rax,%rdx
   2f8f7:	mov    %rcx,%rsi
   2f8fa:	mov    %r11,-0x1f0(%rbp)
   2f901:	call   1f4a0 <__JS_FreeValueRT>
   2f906:	mov    -0x1f0(%rbp),%r11
   2f90d:	jmp    2a7a5 <JS_CallInternal+0x43d5>
   2f912:	mov    0x10(%r14),%rdi
   2f916:	mov    %rax,%rdx
   2f919:	mov    %rcx,%rsi
   2f91c:	call   1f4a0 <__JS_FreeValueRT>
   2f921:	jmp    2a686 <JS_CallInternal+0x42b6>
   2f926:	mov    0x10(%r14),%rdi
   2f92a:	mov    %rax,%rdx
   2f92d:	mov    %rcx,%rsi
   2f930:	call   1f4a0 <__JS_FreeValueRT>
   2f935:	jmp    2a6a5 <JS_CallInternal+0x42d5>
   2f93a:	lea    0xacc70(%rip),%rsi        # dc5b1 <_IO_stdin_used+0x5b1>
   2f941:	mov    %r14,%rdi
   2f944:	xor    %eax,%eax
   2f946:	call   358b0 <JS_ThrowTypeError>
   2f94b:	mov    -0x1f0(%rbp),%rsi
   2f952:	mov    %rax,%rcx
   2f955:	mov    %rdx,%rax
   2f958:	mov    -0x10(%rbx),%rdx
   2f95c:	mov    0x8(%rsi),%r12
   2f960:	mov    %eax,%r8d
   2f963:	jmp    2c7af <JS_CallInternal+0x63df>
   2f968:	mov    %rcx,%rsi
   2f96b:	call   1f4a0 <__JS_FreeValueRT>
   2f970:	jmp    2c6b9 <JS_CallInternal+0x62e9>
   2f975:	lea    0xacc43(%rip),%rsi        # dc5bf <_IO_stdin_used+0x5bf>
   2f97c:	mov    %r14,%rdi
   2f97f:	xor    %eax,%eax
   2f981:	call   358b0 <JS_ThrowTypeError>
   2f986:	cmpl   $0xfffffff6,-0x210(%rbp)
   2f98d:	jbe    2f9ad <JS_CallInternal+0x95dd>
   2f98f:	mov    -0x1f0(%rbp),%rcx
   2f996:	mov    -0x4(%rcx),%eax
   2f999:	mov    %eax,-0x220(%rbp)
   2f99f:	sub    $0x1,%eax
   2f9a2:	mov    %eax,-0x4(%rcx)
   2f9a5:	test   %eax,%eax
   2f9a7:	jle    30b05 <JS_CallInternal+0xa735>
   2f9ad:	mov    0x8(%rbx),%rax
   2f9b1:	cmp    $0xfffffff6,%eax
   2f9b4:	jbe    2f9d3 <JS_CallInternal+0x9603>
   2f9b6:	mov    $0xffffffff,%ecx
   2f9bb:	jmp    2dadc <JS_CallInternal+0x770c>
   2f9c0:	lea    0xacbea(%rip),%rsi        # dc5b1 <_IO_stdin_used+0x5b1>
   2f9c7:	mov    %r14,%rdi
   2f9ca:	xor    %eax,%eax
   2f9cc:	call   358b0 <JS_ThrowTypeError>
   2f9d1:	jmp    2f986 <JS_CallInternal+0x95b6>
   2f9d3:	mov    0x8(%r12),%rax
   2f9d8:	cmp    $0xfffffff6,%eax
   2f9db:	jbe    2db18 <JS_CallInternal+0x7748>
   2f9e1:	mov    (%r12),%rdx
   2f9e5:	mov    %r13,%r10
   2f9e8:	mov    -0x4(%rdx),%ecx
   2f9eb:	sub    $0x1,%ecx
   2f9ee:	mov    %ecx,-0x4(%rdx)
   2f9f1:	test   %ecx,%ecx
   2f9f3:	jg     27110 <JS_CallInternal+0xd40>
   2f9f9:	mov    $0xffffffff,%ecx
   2f9fe:	jmp    2ec9e <JS_CallInternal+0x88ce>
   2fa03:	lea    0xacbb5(%rip),%rsi        # dc5bf <_IO_stdin_used+0x5bf>
   2fa0a:	mov    %r14,%rdi
   2fa0d:	xor    %eax,%eax
   2fa0f:	call   358b0 <JS_ThrowTypeError>
   2fa14:	mov    -0x1f0(%rbp),%rsi
   2fa1b:	mov    %rax,%rcx
   2fa1e:	mov    %rdx,%rax
   2fa21:	mov    0x8(%rsi),%r12
   2fa25:	mov    (%rsi),%rdx
   2fa28:	mov    %eax,%r8d
   2fa2b:	jmp    2c7af <JS_CallInternal+0x63df>
   2fa30:	lea    0xacb88(%rip),%rsi        # dc5bf <_IO_stdin_used+0x5bf>
   2fa37:	mov    %r14,%rdi
   2fa3a:	xor    %eax,%eax
   2fa3c:	mov    %r13,-0x220(%rbp)
   2fa43:	call   358b0 <JS_ThrowTypeError>
   2fa48:	mov    -0x220(%rbp),%r10
   2fa4f:	jmp    2c8be <JS_CallInternal+0x64ee>
   2fa54:	lea    0xacb56(%rip),%rsi        # dc5b1 <_IO_stdin_used+0x5b1>
   2fa5b:	mov    %r14,%rdi
   2fa5e:	xor    %eax,%eax
   2fa60:	mov    %r13,-0x220(%rbp)
   2fa67:	call   358b0 <JS_ThrowTypeError>
   2fa6c:	mov    -0x220(%rbp),%r10
   2fa73:	jmp    2c8be <JS_CallInternal+0x64ee>
   2fa78:	cmp    $0x8,%esi
   2fa7b:	je     311a2 <JS_CallInternal+0xadd2>
   2fa81:	cmp    $0x8,%ecx
   2fa84:	jne    2fa8e <JS_CallInternal+0x96be>
   2fa86:	test   %esi,%esi
   2fa88:	je     311da <JS_CallInternal+0xae0a>
   2fa8e:	mov    -0x160(%rbp),%rax
   2fa95:	mov    %r12d,%edx
   2fa98:	mov    %rbx,%rsi
   2fa9b:	mov    %r14,%rdi
   2fa9e:	mov    %r13,0x30(%rax)
   2faa2:	call   5ec30 <js_relational_slow>
   2faa7:	test   %eax,%eax
   2faa9:	jne    314eb <JS_CallInternal+0xb11b>
   2faaf:	sub    $0x10,%rbx
   2fab3:	jmp    29833 <JS_CallInternal+0x3463>
   2fab8:	mov    -0x1f0(%rbp),%rdx
   2fabf:	mov    0x10(%r14),%rdi
   2fac3:	mov    %rcx,%rsi
   2fac6:	mov    %r8d,-0x230(%rbp)
   2facd:	call   1f4a0 <__JS_FreeValueRT>
   2fad2:	mov    -0x230(%rbp),%r8d
   2fad9:	jmp    29d50 <JS_CallInternal+0x3980>
   2fade:	mov    %r13,%r10
   2fae1:	jmp    27110 <JS_CallInternal+0xd40>
   2fae6:	cmp    $0x8,%edx
   2fae9:	je     30bb8 <JS_CallInternal+0xa7e8>
   2faef:	cmp    $0xffffffff,%edx
   2faf2:	je     30b73 <JS_CallInternal+0xa7a3>
   2faf8:	lea    -0x2(%rdx),%eax
   2fafb:	cmp    $0x1,%eax
   2fafe:	jbe    30bdf <JS_CallInternal+0xa80f>
   2fb04:	cmp    $0xfffffff9,%edx
   2fb07:	jne    2e488 <JS_CallInternal+0x80b8>
   2fb0d:	cmp    $0xfffffff9,%r12d
   2fb11:	jne    2e488 <JS_CallInternal+0x80b8>
   2fb17:	mov    %r8,%rsi
   2fb1a:	mov    %r8,-0x220(%rbp)
   2fb21:	mov    %rdi,-0x210(%rbp)
   2fb28:	mov    %rdx,-0x230(%rbp)
   2fb2f:	call   19fb0 <js_string_eq.isra.0>
   2fb34:	mov    -0x230(%rbp),%rdx
   2fb3b:	mov    %r14,%rdi
   2fb3e:	mov    %eax,-0x1f0(%rbp)
   2fb44:	mov    -0x210(%rbp),%rax
   2fb4b:	mov    %rax,%rsi
   2fb4e:	call   1f620 <JS_FreeValue>
   2fb53:	mov    -0x220(%rbp),%r8
   2fb5a:	mov    %r8,%rsi
   2fb5d:	mov    %r12,%rdx
   2fb60:	mov    %r14,%rdi
   2fb63:	call   1f620 <JS_FreeValue>
   2fb68:	mov    -0x1f0(%rbp),%ecx
   2fb6e:	jmp    29f1e <JS_CallInternal+0x3b4e>
   2fb73:	mov    -0x150(%rbp),%rax
   2fb7a:	lea    0xac946(%rip),%rdx        # dc4c7 <_IO_stdin_used+0x4c7>
   2fb81:	mov    0x30(%rax),%rax
   2fb85:	mov    0x4(%rax,%rcx,8),%eax
   2fb89:	test   %eax,%eax
   2fb8b:	jne    3115c <JS_CallInternal+0xad8c>
   2fb91:	lea    0xac98b(%rip),%rsi        # dc523 <_IO_stdin_used+0x523>
   2fb98:	mov    %r14,%rdi
   2fb9b:	xor    %eax,%eax
   2fb9d:	mov    %r10,-0x1f0(%rbp)
   2fba4:	call   377a0 <JS_ThrowReferenceError>
   2fba9:	mov    -0x1f0(%rbp),%r10
   2fbb0:	jmp    27110 <JS_CallInternal+0xd40>
   2fbb5:	mov    -0x150(%rbp),%rsi
   2fbbc:	movzwl %cx,%edx
   2fbbf:	xor    %ecx,%ecx
   2fbc1:	mov    %r14,%rdi
   2fbc4:	mov    %r10,-0x1f0(%rbp)
   2fbcb:	call   37940 <JS_ThrowReferenceErrorUninitialized2.isra.0>
   2fbd0:	mov    -0x1f0(%rbp),%r10
   2fbd7:	jmp    27110 <JS_CallInternal+0xd40>
   2fbdc:	mov    0x10(%r14),%rdi
   2fbe0:	mov    %rcx,%rsi
   2fbe3:	call   1f4a0 <__JS_FreeValueRT>
   2fbe8:	jmp    2cad4 <JS_CallInternal+0x6704>
   2fbed:	mov    -0x160(%rbp),%rax
   2fbf4:	mov    %r12d,%edx
   2fbf7:	mov    %rbx,%rsi
   2fbfa:	mov    %r14,%rdi
   2fbfd:	mov    %r13,0x30(%rax)
   2fc01:	call   54f30 <js_binary_logic_slow>
   2fc06:	test   %eax,%eax
   2fc08:	jne    31519 <JS_CallInternal+0xb149>
   2fc0e:	sub    $0x10,%rbx
   2fc12:	jmp    2a10d <JS_CallInternal+0x3d3d>
   2fc17:	mov    %r14,%rdi
   2fc1a:	mov    %r10,-0x1f0(%rbp)
   2fc21:	call   37b60 <__js_poll_interrupts>
   2fc26:	mov    -0x1f0(%rbp),%r10
   2fc2d:	test   %eax,%eax
   2fc2f:	je     2a3a7 <JS_CallInternal+0x3fd7>
   2fc35:	jmp    27110 <JS_CallInternal+0xd40>
   2fc3a:	mov    0x10(%r14),%rdi
   2fc3e:	mov    %r12,%rdx
   2fc41:	mov    %rcx,%rsi
   2fc44:	mov    %r8d,-0x1f0(%rbp)
   2fc4b:	call   1f4a0 <__JS_FreeValueRT>
   2fc50:	mov    -0x1f0(%rbp),%r8d
   2fc57:	jmp    29d74 <JS_CallInternal+0x39a4>
   2fc5c:	mov    -0x1f0(%rbp),%rdx
   2fc63:	mov    0x10(%r14),%rdi
   2fc67:	mov    %r12,%rsi
   2fc6a:	mov    %ecx,-0x220(%rbp)
   2fc70:	call   1f4a0 <__JS_FreeValueRT>
   2fc75:	mov    -0x220(%rbp),%ecx
   2fc7b:	jmp    278d3 <JS_CallInternal+0x1503>
   2fc80:	mov    0x10(%r14),%rdi
   2fc84:	mov    %rax,%rdx
   2fc87:	mov    %rcx,%rsi
   2fc8a:	call   1f4a0 <__JS_FreeValueRT>
   2fc8f:	mov    -0x1f0(%rbp),%r8
   2fc96:	jmp    2ab46 <JS_CallInternal+0x4776>
   2fc9b:	cmp    $0x8,%edx
   2fc9e:	je     3132e <JS_CallInternal+0xaf5e>
   2fca4:	cmp    $0xffffffff,%edx
   2fca7:	je     312d4 <JS_CallInternal+0xaf04>
   2fcad:	lea    -0x2(%rdx),%eax
   2fcb0:	cmp    $0x1,%eax
   2fcb3:	jbe    312a3 <JS_CallInternal+0xaed3>
   2fcb9:	cmp    $0xfffffff9,%edx
   2fcbc:	jne    2e458 <JS_CallInternal+0x8088>
   2fcc2:	cmp    $0xfffffff9,%ecx
   2fcc5:	jne    2e458 <JS_CallInternal+0x8088>
   2fccb:	mov    %r8,%rsi
   2fcce:	mov    %r8,-0x210(%rbp)
   2fcd5:	mov    %rdi,-0x1f0(%rbp)
   2fcdc:	mov    %rcx,-0x220(%rbp)
   2fce3:	mov    %rdx,-0x230(%rbp)
   2fcea:	call   19fb0 <js_string_eq.isra.0>
   2fcef:	mov    -0x230(%rbp),%rdx
   2fcf6:	mov    %r14,%rdi
   2fcf9:	mov    %eax,%r12d
   2fcfc:	mov    -0x1f0(%rbp),%rax
   2fd03:	mov    %rax,%rsi
   2fd06:	call   1f620 <JS_FreeValue>
   2fd0b:	mov    -0x210(%rbp),%r8
   2fd12:	mov    -0x220(%rbp),%r9
   2fd19:	mov    %r14,%rdi
   2fd1c:	mov    %r8,%rsi
   2fd1f:	mov    %r9,%rdx
   2fd22:	call   1f620 <JS_FreeValue>
   2fd27:	jmp    29e78 <JS_CallInternal+0x3aa8>
   2fd2c:	nopl   0x0(%rax)
   2fd30:	mov    0x10(%r14),%rdi
   2fd34:	mov    %r12,%rdx
   2fd37:	mov    %rax,-0x210(%rbp)
   2fd3e:	mov    %rcx,-0x1f0(%rbp)
   2fd45:	call   1f4a0 <__JS_FreeValueRT>
   2fd4a:	mov    -0x210(%rbp),%rax
   2fd51:	mov    -0x1f0(%rbp),%rcx
   2fd58:	jmp    29970 <JS_CallInternal+0x35a0>
   2fd5d:	sub    $0x8,%rsp
   2fd61:	mov    -0x10(%rbx),%rsi
   2fd65:	mov    -0x8(%rbx),%rdi
   2fd69:	sub    $0x10,%rbx
   2fd6d:	mov    %r10,-0x1f0(%rbp)
   2fd74:	mov    0x4(%r9),%ecx
   2fd78:	mov    0x180(%r14),%rax
   2fd7f:	mov    0x188(%r14),%rdx
   2fd86:	mov    %rsi,%r8
   2fd89:	mov    %rdi,%r9
   2fd8c:	push   $0x8000
   2fd91:	mov    %r14,%rdi
   2fd94:	push   0x188(%r14)
   2fd9b:	mov    %rax,%rsi
   2fd9e:	push   0x180(%r14)
   2fda5:	call   325a0 <JS_SetPropertyInternal>
   2fdaa:	add    $0x20,%rsp
   2fdae:	mov    -0x1f0(%rbp),%r10
   2fdb5:	test   %eax,%eax
   2fdb7:	jns    26c5f <JS_CallInternal+0x88f>
   2fdbd:	jmp    27110 <JS_CallInternal+0xd40>
   2fdc2:	nopw   0x0(%rax,%rax,1)
   2fdc8:	mov    0x10(%r14),%rdi
   2fdcc:	mov    %rax,%rdx
   2fdcf:	mov    %rcx,%rsi
   2fdd2:	mov    %r11,-0x220(%rbp)
   2fdd9:	call   1f4a0 <__JS_FreeValueRT>
   2fdde:	mov    -0x220(%rbp),%r11
   2fde5:	jmp    294d5 <JS_CallInternal+0x3105>
   2fdea:	mov    0x10(%r14),%rdi
   2fdee:	mov    %rax,%rdx
   2fdf1:	mov    %rcx,%rsi
   2fdf4:	call   1f4a0 <__JS_FreeValueRT>
   2fdf9:	jmp    2d528 <JS_CallInternal+0x7158>
   2fdfe:	pxor   %xmm0,%xmm0
   2fe02:	movq   $0x8,-0x18(%rbx)
   2fe0a:	cvtsi2sd %rdx,%xmm0
   2fe0f:	movsd  %xmm0,-0x20(%rbx)
   2fe14:	jmp    2b785 <JS_CallInternal+0x53b5>
   2fe19:	cmp    $0x8,%esi
   2fe1c:	je     311f1 <JS_CallInternal+0xae21>
   2fe22:	cmp    $0x8,%edx
   2fe25:	jne    2b70b <JS_CallInternal+0x533b>
   2fe2b:	test   %esi,%esi
   2fe2d:	jne    2b70b <JS_CallInternal+0x533b>
   2fe33:	pxor   %xmm0,%xmm0
   2fe37:	cvtsi2sd %eax,%xmm0
   2fe3b:	movq   %rcx,%xmm1
   2fe40:	subsd  %xmm1,%xmm0
   2fe44:	movq   $0x8,-0x18(%rbx)
   2fe4c:	movsd  %xmm0,-0x20(%rbx)
   2fe51:	jmp    2b785 <JS_CallInternal+0x53b5>
   2fe56:	lea    0xafffb(%rip),%rsi        # dfe58 <_IO_stdin_used+0x3e58>
   2fe5d:	mov    %r14,%rdi
   2fe60:	xor    %eax,%eax
   2fe62:	mov    %r13,-0x1f0(%rbp)
   2fe69:	call   358b0 <JS_ThrowTypeError>
   2fe6e:	mov    -0x1f0(%rbp),%r10
   2fe75:	jmp    27110 <JS_CallInternal+0xd40>
   2fe7a:	mov    -0x150(%rbp),%rsi
   2fe81:	movzwl %cx,%edx
   2fe84:	xor    %ecx,%ecx
   2fe86:	mov    %r14,%rdi
   2fe89:	mov    %r10,-0x1f0(%rbp)
   2fe90:	call   37940 <JS_ThrowReferenceErrorUninitialized2.isra.0>
   2fe95:	mov    -0x1f0(%rbp),%r10
   2fe9c:	jmp    27110 <JS_CallInternal+0xd40>
   2fea1:	mov    -0x160(%rbp),%rax
   2fea8:	mov    %r12d,%edx
   2feab:	mov    %rbx,%rsi
   2feae:	mov    %r14,%rdi
   2feb1:	mov    %r13,0x30(%rax)
   2feb5:	call   54f30 <js_binary_logic_slow>
   2feba:	test   %eax,%eax
   2febc:	jne    316b0 <JS_CallInternal+0xb2e0>
   2fec2:	sub    $0x10,%rbx
   2fec6:	jmp    2bd5d <JS_CallInternal+0x598d>
   2fecb:	mov    -0x150(%rbp),%rsi
   2fed2:	mov    -0x180(%rbp),%rdi
   2fed9:	movzwl %cx,%edx
   2fedc:	xor    %ecx,%ecx
   2fede:	mov    %r10,-0x1f0(%rbp)
   2fee5:	call   37940 <JS_ThrowReferenceErrorUninitialized2.isra.0>
   2feea:	mov    -0x1f0(%rbp),%r10
   2fef1:	jmp    27110 <JS_CallInternal+0xd40>
   2fef6:	mov    %r14,%rdi
   2fef9:	mov    %r10,-0x1f0(%rbp)
   2ff00:	call   37b60 <__js_poll_interrupts>
   2ff05:	mov    -0x1f0(%rbp),%r10
   2ff0c:	test   %eax,%eax
   2ff0e:	je     2c456 <JS_CallInternal+0x6086>
   2ff14:	jmp    27110 <JS_CallInternal+0xd40>
   2ff19:	mov    %r13,%r10
   2ff1c:	jmp    27110 <JS_CallInternal+0xd40>
   2ff21:	mov    %r13,%r10
   2ff24:	jmp    27110 <JS_CallInternal+0xd40>
   2ff29:	mov    0x10(%r14),%rdi
   2ff2d:	mov    %rax,%rdx
   2ff30:	mov    %rcx,%rsi
   2ff33:	mov    %r11,-0x220(%rbp)
   2ff3a:	call   1f4a0 <__JS_FreeValueRT>
   2ff3f:	mov    -0x220(%rbp),%r11
   2ff46:	jmp    294f9 <JS_CallInternal+0x3129>
   2ff4b:	mov    0x10(%r14),%rdi
   2ff4f:	mov    %rax,%rdx
   2ff52:	mov    %rcx,%rsi
   2ff55:	call   1f4a0 <__JS_FreeValueRT>
   2ff5a:	jmp    29516 <JS_CallInternal+0x3146>
   2ff5f:	cmp    $0x8,%esi
   2ff62:	je     30cee <JS_CallInternal+0xa91e>
   2ff68:	cmp    $0x8,%ecx
   2ff6b:	jne    2ff75 <JS_CallInternal+0x9ba5>
   2ff6d:	test   %esi,%esi
   2ff6f:	je     30d26 <JS_CallInternal+0xa956>
   2ff75:	mov    -0x160(%rbp),%rax
   2ff7c:	mov    %r12d,%edx
   2ff7f:	mov    %rbx,%rsi
   2ff82:	mov    %r14,%rdi
   2ff85:	mov    %r13,0x30(%rax)
   2ff89:	call   5ec30 <js_relational_slow>
   2ff8e:	test   %eax,%eax
   2ff90:	jne    317a0 <JS_CallInternal+0xb3d0>
   2ff96:	sub    $0x10,%rbx
   2ff9a:	jmp    29f79 <JS_CallInternal+0x3ba9>
   2ff9f:	pxor   %xmm0,%xmm0
   2ffa3:	mov    $0x8,%eax
   2ffa8:	cvtsi2sd %rdx,%xmm0
   2ffad:	movsd  %xmm0,(%r12)
   2ffb3:	jmp    2b84f <JS_CallInternal+0x547f>
   2ffb8:	mov    -0x160(%rbp),%rax
   2ffbf:	mov    %r12d,%edx
   2ffc2:	mov    %rbx,%rsi
   2ffc5:	mov    %r14,%rdi
   2ffc8:	mov    %r13,0x30(%rax)
   2ffcc:	call   54f30 <js_binary_logic_slow>
   2ffd1:	test   %eax,%eax
   2ffd3:	jne    31798 <JS_CallInternal+0xb3c8>
   2ffd9:	sub    $0x10,%rbx
   2ffdd:	jmp    2b3f4 <JS_CallInternal+0x5024>
   2ffe2:	cmp    $0xfffffffa,%eax
   2ffe5:	jge    306ca <JS_CallInternal+0xa2fa>
   2ffeb:	cmp    $0xfffffff8,%eax
   2ffee:	jge    2e27e <JS_CallInternal+0x7eae>
   2fff4:	sub    $0x2,%edx
   2fff7:	cmp    $0x1,%edx
   2fffa:	ja     2e211 <JS_CallInternal+0x7e41>
   30000:	lea    0xac5cf(%rip),%rsi        # dc5d6 <_IO_stdin_used+0x5d6>
   30007:	mov    %r14,%rdi
   3000a:	xor    %eax,%eax
   3000c:	call   358b0 <JS_ThrowTypeError>
   30011:	mov    %r13,%r10
   30014:	jmp    27110 <JS_CallInternal+0xd40>
   30019:	pxor   %xmm0,%xmm0
   3001d:	movq   $0x8,-0x18(%rbx)
   30025:	cvtsi2sd %rcx,%xmm0
   3002a:	movsd  %xmm0,-0x20(%rbx)
   3002f:	jmp    2a438 <JS_CallInternal+0x4068>
   30034:	cmp    $0x8,%eax
   30037:	je     31214 <JS_CallInternal+0xae44>
   3003d:	cmp    $0xfffffff9,%eax
   30040:	je     306d7 <JS_CallInternal+0xa307>
   30046:	mov    -0x160(%rbp),%rsi
   3004d:	mov    %r10,0x30(%rsi)
   30051:	mov    (%r12),%rsi
   30055:	cmp    $0xfffffff6,%eax
   30058:	ja     306ef <JS_CallInternal+0xa31f>
   3005e:	mov    %rsi,-0xb0(%rbp)
   30065:	mov    %r14,%rdi
   30068:	sub    $0x10,%rbx
   3006c:	lea    -0x90(%rbp),%rsi
   30073:	mov    %r10,-0x1f0(%rbp)
   3007a:	mov    %rcx,-0xa0(%rbp)
   30081:	mov    %rdx,-0x98(%rbp)
   30088:	mov    %rax,-0xa8(%rbp)
   3008f:	call   59760 <js_add_slow>
   30094:	mov    -0x1f0(%rbp),%r10
   3009b:	test   %eax,%eax
   3009d:	jne    27110 <JS_CallInternal+0xd40>
   300a3:	mov    -0xb0(%rbp),%rdx
   300aa:	mov    (%r12),%rcx
   300ae:	mov    0x8(%r12),%rax
   300b3:	mov    %rdx,(%r12)
   300b7:	mov    -0xa8(%rbp),%rdx
   300be:	mov    %rdx,0x8(%r12)
   300c3:	cmp    $0xfffffff6,%eax
   300c6:	jbe    2b858 <JS_CallInternal+0x5488>
   300cc:	mov    -0x4(%rcx),%edx
   300cf:	sub    $0x1,%edx
   300d2:	mov    %edx,-0x4(%rcx)
   300d5:	test   %edx,%edx
   300d7:	jg     2b858 <JS_CallInternal+0x5488>
   300dd:	mov    0x10(%r14),%rdi
   300e1:	mov    %rax,%rdx
   300e4:	mov    %rcx,%rsi
   300e7:	call   1f4a0 <__JS_FreeValueRT>
   300ec:	jmp    2b858 <JS_CallInternal+0x5488>
   300f1:	test   %eax,%eax
   300f3:	je     27110 <JS_CallInternal+0xd40>
   300f9:	mov    0x10(%r14),%rax
   300fd:	xor    %r8d,%r8d
   30100:	mov    0x4d8(%rax),%rcx
   30107:	mov    0x4e0(%rax),%rdx
   3010e:	mov    %r8,0x4d8(%rax)
   30115:	movq   $0x4,0x4e0(%rax)
   30120:	mov    %rcx,%rdi
   30123:	mov    %rdx,%rsi
   30126:	mov    %rcx,%r12
   30129:	mov    %rdx,%r13
   3012c:	call   19c70 <is_backtrace_needed.isra.0>
   30131:	test   %eax,%eax
   30133:	jne    316dd <JS_CallInternal+0xb30d>
   30139:	mov    %r13,%rdx
   3013c:	mov    %r12,%rsi
   3013f:	mov    %r14,%rdi
   30142:	mov    %r10,-0x1f0(%rbp)
   30149:	call   25af0 <JS_Throw>
   3014e:	mov    -0x1f0(%rbp),%r13
   30155:	jmp    27135 <JS_CallInternal+0xd65>
   3015a:	cmp    $0x8,%esi
   3015d:	je     30cd2 <JS_CallInternal+0xa902>
   30163:	cmp    $0x8,%ecx
   30166:	je     30ca7 <JS_CallInternal+0xa8d7>
   3016c:	lea    0x7(%rsi),%edi
   3016f:	cmp    $0x1,%edi
   30172:	jbe    30c66 <JS_CallInternal+0xa896>
   30178:	mov    -0x160(%rbp),%rax
   3017f:	mov    %rbx,%rsi
   30182:	mov    %r14,%rdi
   30185:	mov    %r13,0x30(%rax)
   30189:	call   59760 <js_add_slow>
   3018e:	test   %eax,%eax
   30190:	je     2a438 <JS_CallInternal+0x4068>
   30196:	mov    %r13,%r10
   30199:	jmp    27110 <JS_CallInternal+0xd40>
   3019e:	xchg   %ax,%ax
   301a0:	jbe    2a9d8 <JS_CallInternal+0x4608>
   301a6:	mov    -0x198(%rbp),%rcx
   301ad:	mov    -0x210(%rbp),%rdx
   301b4:	mov    %r10,-0x248(%rbp)
   301bb:	mov    %r11,%rsi
   301be:	mov    -0x1f0(%rbp),%rax
   301c5:	mov    -0x230(%rbp),%r9
   301cc:	mov    %r14,%rdi
   301cf:	mov    %rcx,-0x130(%rbp)
   301d6:	mov    -0x188(%rbp),%rcx
   301dd:	mov    %rcx,-0x128(%rbp)
   301e4:	lea    -0x130(%rbp),%rcx
   301eb:	push   %rcx
   301ec:	mov    %rdx,%rcx
   301ef:	mov    %rax,%rdx
   301f2:	push   %r12
   301f4:	mov    %r8,-0x240(%rbp)
   301fb:	mov    %r11,-0x238(%rbp)
   30202:	call   4cc20 <ctor_ext_try>
   30207:	mov    -0x130(%rbp),%rcx
   3020e:	mov    -0x248(%rbp),%r10
   30215:	mov    -0x240(%rbp),%r8
   3021c:	mov    %rcx,-0x198(%rbp)
   30223:	mov    -0x128(%rbp),%rcx
   3022a:	mov    %rcx,-0x188(%rbp)
   30231:	pop    %r11
   30233:	mov    -0x238(%rbp),%r11
   3023a:	pop    %rdx
   3023b:	jmp    2a9d4 <JS_CallInternal+0x4604>
   30240:	jne    31587 <JS_CallInternal+0xb1b7>
   30246:	mov    0x10(%r14),%rax
   3024a:	mov    0x4f0(%rax),%rax
   30251:	test   %rax,%rax
   30254:	je     2a736 <JS_CallInternal+0x4366>
   3025a:	testb  $0x1,0x3c(%rax)
   3025e:	je     2a736 <JS_CallInternal+0x4366>
   30264:	mov    %r12d,%esi
   30267:	mov    %r14,%rdi
   3026a:	mov    %r13,-0x1f0(%rbp)
   30271:	call   378e0 <JS_ThrowReferenceErrorNotDefined>
   30276:	cmp    $0xf2,%r12d
   3027d:	mov    -0x1f0(%rbp),%r10
   30284:	jle    27110 <JS_CallInternal+0xd40>
   3028a:	mov    0x10(%r14),%rdi
   3028e:	mov    %r12d,%esi
   30291:	call   1b7b0 <JS_FreeAtom.part.0.isra.0>
   30296:	mov    -0x1f0(%rbp),%r10
   3029d:	jmp    27110 <JS_CallInternal+0xd40>
   302a2:	mov    %r13,%r10
   302a5:	jmp    27110 <JS_CallInternal+0xd40>
   302aa:	cmp    %rdx,%rsi
   302ad:	jne    2bad5 <JS_CallInternal+0x5705>
   302b3:	jmp    2e379 <JS_CallInternal+0x7fa9>
   302b8:	mov    %r13,%r10
   302bb:	jmp    2c8be <JS_CallInternal+0x64ee>
   302c0:	mov    0x10(%r14),%rdi
   302c4:	mov    %r12,%rsi
   302c7:	mov    %r8,%rdx
   302ca:	mov    %eax,-0x1f0(%rbp)
   302d0:	call   1f4a0 <__JS_FreeValueRT>
   302d5:	mov    -0x1f0(%rbp),%eax
   302db:	jmp    29b4a <JS_CallInternal+0x377a>
   302e0:	xchg   %rax,%rdx
   302e2:	mov    0x10(%r14),%rdi
   302e6:	mov    %rax,%rsi
   302e9:	call   1f4a0 <__JS_FreeValueRT>
   302ee:	jmp    275fb <JS_CallInternal+0x122b>
   302f3:	mov    0x10(%r14),%rdi
   302f7:	mov    %r9,%rdx
   302fa:	mov    %eax,-0x210(%rbp)
   30300:	mov    %r8,-0x1f0(%rbp)
   30307:	call   1f4a0 <__JS_FreeValueRT>
   3030c:	mov    -0x210(%rbp),%eax
   30312:	mov    -0x1f0(%rbp),%r8
   30319:	jmp    29b2f <JS_CallInternal+0x375f>
   3031e:	mov    0x10(%r14),%rdi
   30322:	mov    %r11,%rdx
   30325:	mov    %r12,%rsi
   30328:	call   1f4a0 <__JS_FreeValueRT>
   3032d:	jmp    2cd3b <JS_CallInternal+0x696b>
   30332:	jne    31769 <JS_CallInternal+0xb399>
   30338:	mov    0x10(%r14),%rdi
   3033c:	mov    0x4f0(%rdi),%rax
   30343:	test   %rax,%rax
   30346:	je     30591 <JS_CallInternal+0xa1c1>
   3034c:	testb  $0x1,0x3c(%rax)
   30350:	je     30591 <JS_CallInternal+0xa1c1>
   30356:	mov    %r12d,%esi
   30359:	mov    %r14,%rdi
   3035c:	mov    %r13,-0x1f0(%rbp)
   30363:	call   378e0 <JS_ThrowReferenceErrorNotDefined>
   30368:	cmp    $0xf2,%r12d
   3036f:	mov    -0x1f0(%rbp),%r10
   30376:	jle    27110 <JS_CallInternal+0xd40>
   3037c:	mov    0x10(%r14),%rdi
   30380:	mov    %r12d,%esi
   30383:	call   1b7b0 <JS_FreeAtom.part.0.isra.0>
   30388:	mov    -0x1f0(%rbp),%r10
   3038f:	jmp    27110 <JS_CallInternal+0xd40>
   30394:	mov    0x10(%r14),%rdi
   30398:	mov    %rcx,%rsi
   3039b:	mov    %r11,-0x1f0(%rbp)
   303a2:	call   1f4a0 <__JS_FreeValueRT>
   303a7:	mov    -0x1f0(%rbp),%r11
   303ae:	jmp    2cd20 <JS_CallInternal+0x6950>
   303b3:	cmpw   $0x1,0x12(%rax)
   303b8:	jne    2bb5f <JS_CallInternal+0x578f>
   303be:	testb  $0x8,0x10(%rax)
   303c2:	jne    2bb5f <JS_CallInternal+0x578f>
   303c8:	cmpb   $0x0,0x10(%rsi)
   303cc:	je     2bb5f <JS_CallInternal+0x578f>
   303d2:	mov    (%r11),%rax
   303d5:	sar    $0x4,%rdx
   303d9:	test   $0x1,%sil
   303dd:	jne    1261b <JS_CallInternal.cold+0x1f>
   303e3:	addl   $0x1,-0x4(%rsi)
   303e7:	mov    0x10(%r14),%rdi
   303eb:	mov    %rsi,(%r11)
   303ee:	mov    %edx,0x8(%r11)
   303f2:	test   $0x1,%al
   303f4:	je     314f3 <JS_CallInternal+0xb123>
   303fa:	cmp    $0x1,%rax
   303fe:	je     2bb5f <JS_CallInternal+0x578f>
   30404:	and    $0xfffffffffffffffe,%rax
   30408:	mov    %rdi,-0x210(%rbp)
   3040f:	mov    %rax,%rsi
   30412:	mov    (%rax),%rax
   30415:	mov    0x8(%rsi),%rcx
   30419:	mov    %rax,-0x230(%rbp)
   30420:	mov    %rcx,-0x220(%rbp)
   30427:	call   163d0 <__js_free>
   3042c:	mov    -0x230(%rbp),%rax
   30433:	mov    -0x210(%rbp),%rdi
   3043a:	mov    -0x220(%rbp),%rcx
   30441:	test   %rax,%rax
   30444:	je     3045c <JS_CallInternal+0xa08c>
   30446:	mov    %rax,%rsi
   30449:	call   21130 <js_free_shape>
   3044e:	mov    -0x220(%rbp),%rcx
   30455:	mov    -0x210(%rbp),%rdi
   3045c:	mov    -0x4(%rcx),%esi
   3045f:	sub    $0x1,%esi
   30462:	mov    %esi,-0x4(%rcx)
   30465:	test   %esi,%esi
   30467:	jg     2bb5f <JS_CallInternal+0x578f>
   3046d:	mov    %rcx,%rsi
   30470:	mov    $0xffffffffffffffff,%rdx
   30477:	call   1f4a0 <__JS_FreeValueRT>
   3047c:	jmp    2bb5f <JS_CallInternal+0x578f>
   30481:	cmp    $0xf2,%edx
   30487:	jle    304b8 <JS_CallInternal+0xa0e8>
   30489:	mov    0x10(%r14),%rdi
   3048d:	mov    0x448(%rdi),%rax
   30494:	mov    (%rax,%rdx,8),%rsi
   30498:	mov    -0x4(%rsi),%eax
   3049b:	sub    $0x1,%eax
   3049e:	mov    %eax,-0x4(%rsi)
   304a1:	test   %eax,%eax
   304a3:	jg     304b8 <JS_CallInternal+0xa0e8>
   304a5:	mov    %r10,-0x1f0(%rbp)
   304ac:	call   17120 <JS_FreeAtomStruct>
   304b1:	mov    -0x1f0(%rbp),%r10
   304b8:	lea    0xaf881(%rip),%rsi        # dfd40 <_IO_stdin_used+0x3d40>
   304bf:	mov    %r14,%rdi
   304c2:	xor    %eax,%eax
   304c4:	mov    %r10,-0x1f0(%rbp)
   304cb:	call   358b0 <JS_ThrowTypeError>
   304d0:	movq   $0x0,(%rbx)
   304d7:	mov    -0x1f0(%rbp),%r10
   304de:	movq   $0x6,0x8(%rbx)
   304e6:	jmp    2911e <JS_CallInternal+0x2d4e>
   304eb:	or     %esi,%ecx
   304ed:	jns    2b7d8 <JS_CallInternal+0x5408>
   304f3:	movsd  0xb9705(%rip),%xmm0        # e9c00 <typed_array_size_log2+0x28>
   304fb:	jmp    2f2c4 <JS_CallInternal+0x8ef4>
   30500:	mov    (%r9),%eax
   30503:	and    $0x3ffffff,%eax
   30508:	jne    2c66a <JS_CallInternal+0x629a>
   3050e:	lea    0xabc2f(%rip),%rcx        # dc144 <_IO_stdin_used+0x144>
   30515:	mov    %r14,%rdi
   30518:	xor    %eax,%eax
   3051a:	lea    0xaf97f(%rip),%rdx        # dfea0 <_IO_stdin_used+0x3ea0>
   30521:	call   35ac0 <__JS_ThrowTypeErrorAtom>
   30526:	jmp    2f986 <JS_CallInternal+0x95b6>
   3052b:	nopl   0x0(%rax,%rax,1)
   30530:	mov    0x10(%r14),%rdi
   30534:	lea    -0x80(%rbp),%rsi
   30538:	mov    %r12d,%edx
   3053b:	mov    %r10,-0x1f0(%rbp)
   30542:	call   19250 <JS_AtomGetStrRT.constprop.0>
   30547:	lea    0xac015(%rip),%rsi        # dc563 <_IO_stdin_used+0x563>
   3054e:	mov    %r14,%rdi
   30551:	mov    %rax,%rdx
   30554:	xor    %eax,%eax
   30556:	call   358b0 <JS_ThrowTypeError>
   3055b:	mov    -0x1f0(%rbp),%r10
   30562:	jmp    27110 <JS_CallInternal+0xd40>
   30567:	mov    %r13,%r10
   3056a:	mov    %r11,%rbx
   3056d:	jmp    27110 <JS_CallInternal+0xd40>
   30572:	movq   $0x0,(%rbx)
   30579:	movq   $0x3,0x8(%rbx)
   30581:	jmp    2c9be <JS_CallInternal+0x65ee>
   30586:	mov    $0xffffffff,%r8d
   3058c:	jmp    2e861 <JS_CallInternal+0x8491>
   30591:	cmp    $0xf2,%r12d
   30598:	jg     30fc4 <JS_CallInternal+0xabf4>
   3059e:	xor    %eax,%eax
   305a0:	mov    $0x3,%ecx
   305a5:	jmp    2cc6c <JS_CallInternal+0x689c>
   305aa:	mov    0x10(%r14),%rdi
   305ae:	mov    %rax,%rdx
   305b1:	mov    %rcx,%rsi
   305b4:	mov    %r11,-0x1f0(%rbp)
   305bb:	call   1f4a0 <__JS_FreeValueRT>
   305c0:	mov    -0x1f0(%rbp),%r11
   305c7:	jmp    298f7 <JS_CallInternal+0x3527>
   305cc:	mov    -0x1a8(%rbp),%eax
   305d2:	sub    $0x2,%eax
   305d5:	cmp    $0x1,%eax
   305d8:	ja     30c0c <JS_CallInternal+0xa83c>
   305de:	mov    0x188(%r14),%rax
   305e5:	mov    0x180(%r14),%rdx
   305ec:	cmp    $0xfffffff6,%eax
   305ef:	jbe    2961b <JS_CallInternal+0x324b>
   305f5:	addl   $0x1,-0x4(%rdx)
   305f9:	jmp    2961b <JS_CallInternal+0x324b>
   305fe:	movsd  -0x10(%rbx),%xmm0
   30603:	mov    0x30(%rcx),%rsi
   30607:	mov    %eax,%eax
   30609:	movsd  %xmm0,(%rsi,%rax,8)
   3060e:	jmp    2be3c <JS_CallInternal+0x5a6c>
   30613:	mov    0x10(%r14),%rdi
   30617:	mov    %r11,%rdx
   3061a:	mov    %r12,%rsi
   3061d:	mov    %eax,-0x210(%rbp)
   30623:	mov    %r10,-0x1f0(%rbp)
   3062a:	call   1f4a0 <__JS_FreeValueRT>
   3062f:	mov    -0x210(%rbp),%eax
   30635:	mov    -0x1f0(%rbp),%r10
   3063c:	jmp    2ded7 <JS_CallInternal+0x7b07>
   30641:	cmpw   $0x1,0x12(%rax)
   30646:	jne    2bc22 <JS_CallInternal+0x5852>
   3064c:	testb  $0x8,0x10(%rax)
   30650:	jne    2bc22 <JS_CallInternal+0x5852>
   30656:	cmpb   $0x0,0x10(%rdi)
   3065a:	je     2bc22 <JS_CallInternal+0x5852>
   30660:	mov    (%r11),%rsi
   30663:	sar    $0x4,%rcx
   30667:	test   $0x1,%dil
   3066b:	jne    125fc <JS_CallInternal.cold>
   30671:	addl   $0x1,-0x4(%rdi)
   30675:	mov    %rdi,(%r11)
   30678:	mov    %ecx,0x8(%r11)
   3067c:	test   %rsi,%rsi
   3067f:	je     2bc22 <JS_CallInternal+0x5852>
   30685:	mov    0x10(%r14),%rdi
   30689:	mov    %rdx,-0x1f0(%rbp)
   30690:	call   21130 <js_free_shape>
   30695:	mov    -0x1f0(%rbp),%rdx
   3069c:	jmp    2bc22 <JS_CallInternal+0x5852>
   306a1:	nopl   0x0(%rax)
   306a8:	mov    -0x158(%rbp),%rdi
   306af:	mov    %r12,%rsi
   306b2:	mov    %r10,-0x1f0(%rbp)
   306b9:	call   23980 <free_var_ref>
   306be:	mov    -0x1f0(%rbp),%r10
   306c5:	jmp    27107 <JS_CallInternal+0xd37>
   306ca:	test   %eax,%eax
   306cc:	jne    2fff4 <JS_CallInternal+0x9c24>
   306d2:	jmp    2e27e <JS_CallInternal+0x7eae>
   306d7:	cmp    $0xfffffff9,%edx
   306da:	je     31424 <JS_CallInternal+0xb054>
   306e0:	mov    -0x160(%rbp),%rsi
   306e7:	mov    %r10,0x30(%rsi)
   306eb:	mov    (%r12),%rsi
   306ef:	addl   $0x1,-0x4(%rsi)
   306f3:	jmp    3005e <JS_CallInternal+0x9c8e>
   306f8:	movsd  0xb1db8(%rip),%xmm0        # e24b8 <__PRETTY_FUNCTION__.0+0xb8>
   30700:	jmp    2d967 <JS_CallInternal+0x7597>
   30705:	mov    0x188(%r14),%rdx
   3070c:	mov    0x180(%r14),%rax
   30713:	cmp    $0xfffffff6,%edx
   30716:	jbe    3071c <JS_CallInternal+0xa34c>
   30718:	addl   $0x1,-0x4(%rax)
   3071c:	mov    %rax,-0x30(%rbx)
   30720:	mov    %rdx,-0x28(%rbx)
   30724:	jmp    2a709 <JS_CallInternal+0x4339>
   30729:	jne    27110 <JS_CallInternal+0xd40>
   3072f:	mov    0x10(%r14),%rax
   30733:	mov    0x4f0(%rax),%rax
   3073a:	test   %rax,%rax
   3073d:	je     27294 <JS_CallInternal+0xec4>
   30743:	testb  $0x1,0x3c(%rax)
   30747:	je     27294 <JS_CallInternal+0xec4>
   3074d:	mov    -0x230(%rbp),%esi
   30753:	mov    %r14,%rdi
   30756:	mov    %r10,-0x1f0(%rbp)
   3075d:	call   378e0 <JS_ThrowReferenceErrorNotDefined>
   30762:	mov    -0x1f0(%rbp),%r10
   30769:	jmp    27110 <JS_CallInternal+0xd40>
   3076e:	jne    27110 <JS_CallInternal+0xd40>
   30774:	mov    0x10(%r14),%rax
   30778:	mov    0x4f0(%rax),%rax
   3077f:	test   %rax,%rax
   30782:	je     30fea <JS_CallInternal+0xac1a>
   30788:	testb  $0x1,0x3c(%rax)
   3078c:	je     30fea <JS_CallInternal+0xac1a>
   30792:	mov    -0x230(%rbp),%esi
   30798:	mov    %r14,%rdi
   3079b:	mov    %r10,-0x1f0(%rbp)
   307a2:	call   378e0 <JS_ThrowReferenceErrorNotDefined>
   307a7:	mov    -0x1f0(%rbp),%r10
   307ae:	jmp    27110 <JS_CallInternal+0xd40>
   307b3:	movsd  0xb9445(%rip),%xmm0        # e9c00 <typed_array_size_log2+0x28>
   307bb:	jmp    2d967 <JS_CallInternal+0x7597>
   307c0:	mov    0x10(%r14),%rdi
   307c4:	mov    %rax,%rdx
   307c7:	mov    %rcx,%rsi
   307ca:	call   1f4a0 <__JS_FreeValueRT>
   307cf:	jmp    2d9a3 <JS_CallInternal+0x75d3>
   307d4:	mov    -0x1f0(%rbp),%rax
   307db:	mov    $0x6,%r8d
   307e1:	xor    %ecx,%ecx
   307e3:	mov    (%rax),%rdx
   307e6:	mov    $0x6,%eax
   307eb:	jmp    2c7b5 <JS_CallInternal+0x63e5>
   307f0:	cmp    $0xf2,%edx
   307f6:	jle    304b8 <JS_CallInternal+0xa0e8>
   307fc:	xor    %eax,%eax
   307fe:	mov    0x10(%r14),%rdi
   30802:	mov    0x448(%rdi),%rcx
   30809:	mov    (%rcx,%rdx,8),%rsi
   3080d:	mov    -0x4(%rsi),%ecx
   30810:	lea    -0x1(%rcx),%edx
   30813:	mov    %edx,-0x4(%rsi)
   30816:	test   %edx,%edx
   30818:	jg     3083b <JS_CallInternal+0xa46b>
   3081a:	mov    %rax,-0x210(%rbp)
   30821:	mov    %r10,-0x1f0(%rbp)
   30828:	call   17120 <JS_FreeAtomStruct>
   3082d:	mov    -0x210(%rbp),%rax
   30834:	mov    -0x1f0(%rbp),%r10
   3083b:	test   %rax,%rax
   3083e:	jne    290f2 <JS_CallInternal+0x2d22>
   30844:	jmp    304b8 <JS_CallInternal+0xa0e8>
   30849:	nopl   0x0(%rax)
   30850:	lea    0xaf559(%rip),%rsi        # dfdb0 <_IO_stdin_used+0x3db0>
   30857:	mov    %r14,%rdi
   3085a:	xor    %eax,%eax
   3085c:	mov    %r13,-0x1f0(%rbp)
   30863:	call   358b0 <JS_ThrowTypeError>
   30868:	mov    -0x1f0(%rbp),%r10
   3086f:	jmp    27110 <JS_CallInternal+0xd40>
   30874:	mov    0x10(%r14),%rdi
   30878:	mov    %esi,%edx
   3087a:	lea    -0x80(%rbp),%rsi
   3087e:	mov    %r10,-0x1f0(%rbp)
   30885:	call   19250 <JS_AtomGetStrRT.constprop.0>
   3088a:	mov    -0x1f0(%rbp),%r10
   30891:	mov    %rax,%rdx
   30894:	jmp    28cf3 <JS_CallInternal+0x2923>
   30899:	movslq -0x164(%rbp),%rsi
   308a0:	mov    0x10(%r14),%rdi
   308a4:	mov    %rcx,-0x230(%rbp)
   308ab:	mov    %r10,-0x220(%rbp)
   308b2:	shl    $0x4,%rsi
   308b6:	mov    %rsi,-0x210(%rbp)
   308bd:	call   16260 <__js_malloc>
   308c2:	mov    -0x178(%rbp),%r9
   308c9:	mov    -0x210(%rbp),%rsi
   308d0:	mov    %rax,%rdx
   308d3:	xor    %eax,%eax
   308d5:	mov    -0x220(%rbp),%r10
   308dc:	mov    -0x230(%rbp),%rcx
   308e3:	test   %rdx,%rdx
   308e6:	je     315e1 <JS_CallInternal+0xb211>
   308ec:	mov    0x8(%r9,%rax,1),%r8
   308f1:	mov    (%r9,%rax,1),%rdi
   308f5:	cmp    $0xfffffff6,%r8d
   308f9:	jbe    308ff <JS_CallInternal+0xa52f>
   308fb:	addl   $0x1,-0x4(%rdi)
   308ff:	mov    %rdi,(%rdx,%rax,1)
   30903:	mov    %r8,0x8(%rdx,%rax,1)
   30908:	add    $0x10,%rax
   3090c:	cmp    %rsi,%rax
   3090f:	jne    308ec <JS_CallInternal+0xa51c>
   30911:	mov    -0x164(%rbp),%eax
   30917:	mov    %rdx,0x30(%rcx)
   3091b:	mov    %eax,0x38(%rcx)
   3091e:	mov    %rcx,(%rbx)
   30921:	mov    %r12,0x8(%rbx)
   30925:	jmp    29244 <JS_CallInternal+0x2e74>
   3092a:	mov    0x10(%r14),%rdi
   3092e:	mov    %rax,%rdx
   30931:	mov    %rcx,%rsi
   30934:	call   1f4a0 <__JS_FreeValueRT>
   30939:	jmp    27791 <JS_CallInternal+0x13c1>
   3093e:	mov    0x10(%r14),%rdi
   30942:	mov    %rax,%rdx
   30945:	mov    %rcx,%rsi
   30948:	mov    %r10,-0x1f0(%rbp)
   3094f:	call   1f4a0 <__JS_FreeValueRT>
   30954:	mov    -0x1f0(%rbp),%r10
   3095b:	jmp    27246 <JS_CallInternal+0xe76>
   30960:	mov    0x10(%r14),%rdi
   30964:	mov    %rax,%rdx
   30967:	mov    %rcx,%rsi
   3096a:	mov    %r10,-0x1f0(%rbp)
   30971:	call   1f4a0 <__JS_FreeValueRT>
   30976:	mov    -0x1f0(%rbp),%r10
   3097d:	jmp    27302 <JS_CallInternal+0xf32>
   30982:	mov    %r13,%r10
   30985:	jmp    27110 <JS_CallInternal+0xd40>
   3098a:	mov    0x10(%r14),%rdi
   3098e:	mov    %rsi,%rdx
   30991:	mov    %rcx,%rsi
   30994:	mov    %rax,-0x1f0(%rbp)
   3099b:	call   1f4a0 <__JS_FreeValueRT>
   309a0:	mov    -0x1f0(%rbp),%rax
   309a7:	jmp    2dcf8 <JS_CallInternal+0x7928>
   309ac:	mov    (%rcx),%ecx
   309ae:	and    $0x3ffffff,%ecx
   309b4:	jne    29c15 <JS_CallInternal+0x3845>
   309ba:	xor    %ecx,%ecx
   309bc:	jmp    29c2b <JS_CallInternal+0x385b>
   309c1:	cmpl   $0xfffffff6,-0x188(%rbp)
   309c8:	jbe    2eb17 <JS_CallInternal+0x8747>
   309ce:	mov    -0x4(%rbx),%eax
   309d1:	sub    $0x1,%eax
   309d4:	mov    %eax,-0x4(%rbx)
   309d7:	test   %eax,%eax
   309d9:	jg     2eb17 <JS_CallInternal+0x8747>
   309df:	mov    -0x188(%rbp),%rdx
   309e6:	mov    0x10(%r14),%rdi
   309ea:	mov    %rbx,%rsi
   309ed:	mov    %r10,-0x1f0(%rbp)
   309f4:	mov    %r8,-0x198(%rbp)
   309fb:	call   1f4a0 <__JS_FreeValueRT>
   30a00:	mov    -0x198(%rbp),%r8
   30a07:	mov    -0x1f0(%rbp),%r10
   30a0e:	jmp    2eb17 <JS_CallInternal+0x8747>
   30a13:	mov    0x10(%r14),%rdi
   30a17:	mov    %rbx,%rdx
   30a1a:	mov    %rcx,%rsi
   30a1d:	mov    %r8,-0x220(%rbp)
   30a24:	call   1f4a0 <__JS_FreeValueRT>
   30a29:	mov    -0x220(%rbp),%r8
   30a30:	jmp    2e5a1 <JS_CallInternal+0x81d1>
   30a35:	mov    %r8,%r11
   30a38:	mov    %rdx,%rax
   30a3b:	mov    %rdx,%rdi
   30a3e:	xor    %r8d,%r8d
   30a41:	mov    %r10,%rdx
   30a44:	mov    %r11,%rcx
   30a47:	mov    %r12,%rsi
   30a4a:	mov    %r10,-0x220(%rbp)
   30a51:	mov    %r11,-0x218(%rbp)
   30a58:	mov    %rax,-0x210(%rbp)
   30a5f:	call   1cb40 <js_strict_eq2.isra.0>
   30a64:	mov    -0x210(%rbp),%rsi
   30a6b:	mov    %r12,%rdx
   30a6e:	mov    %r14,%rdi
   30a71:	mov    %eax,-0x1f0(%rbp)
   30a77:	call   1f620 <JS_FreeValue>
   30a7c:	mov    -0x220(%rbp),%r10
   30a83:	mov    -0x218(%rbp),%r11
   30a8a:	jmp    2f844 <JS_CallInternal+0x9474>
   30a8f:	xor    %ecx,%ecx
   30a91:	cmp    $0xffffffff,%r8d
   30a95:	jne    30a9f <JS_CallInternal+0xa6cf>
   30a97:	xor    %ecx,%ecx
   30a99:	cmp    %r10,%rdx
   30a9c:	sete   %cl
   30a9f:	mov    %rdx,%rax
   30aa2:	mov    %r14,%rdi
   30aa5:	mov    %r12,%rdx
   30aa8:	mov    %r10,-0x210(%rbp)
   30aaf:	mov    %rax,%rsi
   30ab2:	mov    %r8,-0x220(%rbp)
   30ab9:	mov    %ecx,-0x1f0(%rbp)
   30abf:	call   1f620 <JS_FreeValue>
   30ac4:	mov    -0x210(%rbp),%r10
   30acb:	mov    -0x220(%rbp),%r11
   30ad2:	jmp    2f844 <JS_CallInternal+0x9474>
   30ad7:	test   %r8d,%r8d
   30ada:	jne    30d9f <JS_CallInternal+0xa9cf>
   30ae0:	movq   %rdx,%xmm4
   30ae5:	pxor   %xmm0,%xmm0
   30ae9:	xor    %eax,%eax
   30aeb:	mov    $0x1,%edx
   30af0:	cvtsi2sd %r10d,%xmm0
   30af5:	ucomisd %xmm4,%xmm0
   30af9:	setp   %al
   30afc:	cmovne %rdx,%rax
   30b00:	jmp    29ecf <JS_CallInternal+0x3aff>
   30b05:	mov    -0x210(%rbp),%rdx
   30b0c:	mov    0x10(%r14),%rdi
   30b10:	mov    %rcx,%rsi
   30b13:	call   1f4a0 <__JS_FreeValueRT>
   30b18:	jmp    2f9ad <JS_CallInternal+0x95dd>
   30b1d:	mov    0x10(%r14),%rdi
   30b21:	mov    %rcx,%rsi
   30b24:	call   1f4a0 <__JS_FreeValueRT>
   30b29:	jmp    2be52 <JS_CallInternal+0x5a82>
   30b2e:	mov    0x10(%r14),%rdi
   30b32:	mov    %rax,%rdx
   30b35:	mov    %rcx,%rsi
   30b38:	call   1f4a0 <__JS_FreeValueRT>
   30b3d:	jmp    2e26c <JS_CallInternal+0x7e9c>
   30b42:	mov    %r13,%r10
   30b45:	jmp    27110 <JS_CallInternal+0xd40>
   30b4a:	mov    -0x210(%rbp),%r13
   30b51:	mov    0x10(%r14),%rdi
   30b55:	mov    %r12,%rsi
   30b58:	mov    %r10,-0x220(%rbp)
   30b5f:	mov    %r13,%rdx
   30b62:	call   1f4a0 <__JS_FreeValueRT>
   30b67:	mov    -0x220(%rbp),%r10
   30b6e:	jmp    2c8dc <JS_CallInternal+0x650c>
   30b73:	lea    -0x2(%r12),%eax
   30b78:	cmp    $0x1,%eax
   30b7b:	jbe    316b8 <JS_CallInternal+0xb2e8>
   30b81:	cmp    $0xffffffff,%r12d
   30b85:	jne    2e488 <JS_CallInternal+0x80b8>
   30b8b:	cmp    %r8,%rdi
   30b8e:	mov    %rdi,%rsi
   30b91:	mov    %r14,%rdi
   30b94:	mov    %r8,-0x210(%rbp)
   30b9b:	sete   %cl
   30b9e:	movzbl %cl,%ecx
   30ba1:	mov    %ecx,-0x1f0(%rbp)
   30ba7:	call   1f620 <JS_FreeValue>
   30bac:	mov    -0x210(%rbp),%r8
   30bb3:	jmp    2fb5a <JS_CallInternal+0x978a>
   30bb8:	test   %r12d,%r12d
   30bbb:	jne    30c3c <JS_CallInternal+0xa86c>
   30bbd:	pxor   %xmm0,%xmm0
   30bc1:	movq   %rdi,%xmm4
   30bc6:	xor    %eax,%eax
   30bc8:	mov    %r12d,%ecx
   30bcb:	cvtsi2sd %r8d,%xmm0
   30bd0:	ucomisd %xmm4,%xmm0
   30bd4:	setnp  %al
   30bd7:	cmove  %eax,%ecx
   30bda:	jmp    29f1e <JS_CallInternal+0x3b4e>
   30bdf:	lea    -0x2(%r12),%eax
   30be4:	cmp    $0x1,%eax
   30be7:	jbe    317a8 <JS_CallInternal+0xb3d8>
   30bed:	cmp    $0xffffffff,%r12d
   30bf1:	jne    2e488 <JS_CallInternal+0x80b8>
   30bf7:	movzbl 0x11(%r8),%eax
   30bfc:	mov    %eax,%ecx
   30bfe:	and    $0x1,%ecx
   30c01:	mov    %ecx,-0x1f0(%rbp)
   30c07:	jmp    2fb5a <JS_CallInternal+0x978a>
   30c0c:	mov    -0x1d0(%rbp),%rax
   30c13:	mov    -0x1a8(%rbp),%rdx
   30c1a:	mov    %r14,%rdi
   30c1d:	mov    %rax,%rsi
   30c20:	call   4d890 <JS_ToObject>
   30c25:	mov    %rax,%rcx
   30c28:	mov    %rdx,%rax
   30c2b:	cmp    $0x6,%edx
   30c2e:	je     317b2 <JS_CallInternal+0xb3e2>
   30c34:	mov    %rcx,%rdx
   30c37:	jmp    2961b <JS_CallInternal+0x324b>
   30c3c:	cmp    $0x8,%r12d
   30c40:	jne    2e488 <JS_CallInternal+0x80b8>
   30c46:	movq   %rdi,%xmm5
   30c4b:	movq   %r8,%xmm6
   30c50:	xor    %eax,%eax
   30c52:	mov    $0x0,%ecx
   30c57:	ucomisd %xmm6,%xmm5
   30c5b:	setnp  %al
   30c5e:	cmove  %eax,%ecx
   30c61:	jmp    29f1e <JS_CallInternal+0x3b4e>
   30c66:	lea    0x7(%rcx),%edi
   30c69:	cmp    $0x1,%edi
   30c6c:	ja     30178 <JS_CallInternal+0x9da8>
   30c72:	xchg   %rcx,%rdx
   30c75:	mov    %rsi,%r12
   30c78:	mov    %r14,%rdi
   30c7b:	mov    %rax,%rsi
   30c7e:	mov    %rdx,%r8
   30c81:	mov    %r12,%rdx
   30c84:	lea    -0x10(%rbx),%rbx
   30c88:	call   45bd0 <JS_ConcatString>
   30c8d:	mov    %r13,%r10
   30c90:	mov    %rdx,-0x8(%rbx)
   30c94:	cmpl   $0x6,-0x8(%rbx)
   30c98:	mov    %rax,-0x10(%rbx)
   30c9c:	jne    2a43c <JS_CallInternal+0x406c>
   30ca2:	jmp    27110 <JS_CallInternal+0xd40>
   30ca7:	test   %esi,%esi
   30ca9:	jne    30178 <JS_CallInternal+0x9da8>
   30caf:	pxor   %xmm1,%xmm1
   30cb3:	cvtsi2sd %eax,%xmm1
   30cb7:	movq   %rdx,%xmm0
   30cbc:	addsd  %xmm1,%xmm0
   30cc0:	movq   $0x8,-0x18(%rbx)
   30cc8:	movsd  %xmm0,-0x20(%rbx)
   30ccd:	jmp    2a438 <JS_CallInternal+0x4068>
   30cd2:	movq   %rax,%xmm1
   30cd7:	cmp    $0x8,%ecx
   30cda:	je     30cb7 <JS_CallInternal+0xa8e7>
   30cdc:	test   %ecx,%ecx
   30cde:	jne    30178 <JS_CallInternal+0x9da8>
   30ce4:	pxor   %xmm0,%xmm0
   30ce8:	cvtsi2sd %edx,%xmm0
   30cec:	jmp    30cbc <JS_CallInternal+0xa8ec>
   30cee:	movq   %rdx,%xmm1
   30cf3:	cmp    $0x8,%ecx
   30cf6:	je     30d2e <JS_CallInternal+0xa95e>
   30cf8:	test   %ecx,%ecx
   30cfa:	jne    2ff75 <JS_CallInternal+0x9ba5>
   30d00:	pxor   %xmm0,%xmm0
   30d04:	cvtsi2sd %eax,%xmm0
   30d08:	xor    %eax,%eax
   30d0a:	comisd %xmm0,%xmm1
   30d0e:	movq   $0x1,-0x18(%rbx)
   30d16:	setae  %al
   30d19:	sub    $0x10,%rbx
   30d1d:	mov    %rax,-0x10(%rbx)
   30d21:	jmp    29f79 <JS_CallInternal+0x3ba9>
   30d26:	pxor   %xmm1,%xmm1
   30d2a:	cvtsi2sd %edx,%xmm1
   30d2e:	movq   %rax,%xmm0
   30d33:	jmp    30d08 <JS_CallInternal+0xa938>
   30d35:	mov    -0x180(%rbp),%rdi
   30d3c:	lea    0xaf02d(%rip),%rsi        # dfd70 <_IO_stdin_used+0x3d70>
   30d43:	xor    %eax,%eax
   30d45:	call   358b0 <JS_ThrowTypeError>
   30d4a:	mov    %r13,%r10
   30d4d:	jmp    27110 <JS_CallInternal+0xd40>
   30d52:	mov    0x10(%r14),%rdi
   30d56:	mov    %eax,%edx
   30d58:	lea    -0x80(%rbp),%rsi
   30d5c:	mov    %r10,-0x1f0(%rbp)
   30d63:	call   19250 <JS_AtomGetStrRT.constprop.0>
   30d68:	mov    -0x1f0(%rbp),%r10
   30d6f:	mov    %rax,%rdx
   30d72:	jmp    2f73f <JS_CallInternal+0x936f>
   30d77:	mov    0x10(%r14),%rdi
   30d7b:	mov    %r10,%rsi
   30d7e:	mov    %r8,%rdx
   30d81:	call   1f4a0 <__JS_FreeValueRT>
   30d86:	jmp    2e734 <JS_CallInternal+0x8364>
   30d8b:	mov    0x10(%r14),%rdi
   30d8f:	mov    %r9,%rsi
   30d92:	mov    %r10,%rdx
   30d95:	call   1f4a0 <__JS_FreeValueRT>
   30d9a:	jmp    2b184 <JS_CallInternal+0x4db4>
   30d9f:	cmp    $0x8,%r8d
   30da3:	jne    31411 <JS_CallInternal+0xb041>
   30da9:	movq   %rdx,%xmm5
   30dae:	movq   %r10,%xmm6
   30db3:	xor    %eax,%eax
   30db5:	mov    $0x1,%edx
   30dba:	ucomisd %xmm6,%xmm5
   30dbe:	setp   %al
   30dc1:	cmovne %rdx,%rax
   30dc5:	jmp    29ecf <JS_CallInternal+0x3aff>
   30dca:	lea    0xab724(%rip),%rsi        # dc4f5 <_IO_stdin_used+0x4f5>
   30dd1:	mov    %r14,%rdi
   30dd4:	call   358b0 <JS_ThrowTypeError>
   30dd9:	mov    %r13,%r10
   30ddc:	jmp    27110 <JS_CallInternal+0xd40>
   30de1:	mov    0x10(%r14),%rdi
   30de5:	mov    %r12d,%edx
   30de8:	lea    -0x80(%rbp),%rsi
   30dec:	mov    %r10,-0x1f0(%rbp)
   30df3:	call   19250 <JS_AtomGetStrRT.constprop.0>
   30df8:	mov    -0x1f0(%rbp),%r10
   30dff:	mov    %rax,%rdx
   30e02:	jmp    2f41e <JS_CallInternal+0x904e>
   30e07:	mov    0x10(%r14),%rdi
   30e0b:	mov    %eax,%edx
   30e0d:	lea    -0x80(%rbp),%rsi
   30e11:	mov    %r10,-0x1f0(%rbp)
   30e18:	call   19250 <JS_AtomGetStrRT.constprop.0>
   30e1d:	mov    -0x1f0(%rbp),%r10
   30e24:	mov    %rax,%rdx
   30e27:	jmp    2f460 <JS_CallInternal+0x9090>
   30e2c:	mov    %r13,%r10
   30e2f:	jmp    27110 <JS_CallInternal+0xd40>
   30e34:	mov    0x10(%r14),%rdi
   30e38:	mov    %rax,%rdx
   30e3b:	mov    %rcx,%rsi
   30e3e:	call   1f4a0 <__JS_FreeValueRT>
   30e43:	jmp    2e8a6 <JS_CallInternal+0x84d6>
   30e48:	mov    %r8,%r11
   30e4b:	mov    %rdx,%r12
   30e4e:	xor    %r8d,%r8d
   30e51:	mov    %r10,%rdx
   30e54:	mov    %r11,%rcx
   30e57:	mov    %r12,%rsi
   30e5a:	mov    %r10,-0x220(%rbp)
   30e61:	mov    %r11,-0x218(%rbp)
   30e68:	mov    %rdi,-0x210(%rbp)
   30e6f:	call   1cb40 <js_strict_eq2.isra.0>
   30e74:	mov    -0x210(%rbp),%rsi
   30e7b:	mov    %r12,%rdx
   30e7e:	mov    %r14,%rdi
   30e81:	mov    %eax,-0x1f0(%rbp)
   30e87:	call   1f620 <JS_FreeValue>
   30e8c:	mov    -0x220(%rbp),%r10
   30e93:	mov    -0x218(%rbp),%r11
   30e9a:	mov    %r14,%rdi
   30e9d:	mov    %r10,%rsi
   30ea0:	mov    %r11,%rdx
   30ea3:	call   1f620 <JS_FreeValue>
   30ea8:	movslq -0x1f0(%rbp),%r12
   30eaf:	jmp    29e28 <JS_CallInternal+0x3a58>
   30eb4:	xor    %r12d,%r12d
   30eb7:	cmp    $0xffffffff,%r8d
   30ebb:	jne    30ec7 <JS_CallInternal+0xaaf7>
   30ebd:	xor    %r12d,%r12d
   30ec0:	cmp    %r10,%rdi
   30ec3:	sete   %r12b
   30ec7:	mov    %rdi,%rsi
   30eca:	mov    %r14,%rdi
   30ecd:	mov    %r10,-0x1f0(%rbp)
   30ed4:	mov    %r8,-0x210(%rbp)
   30edb:	call   1f620 <JS_FreeValue>
   30ee0:	mov    -0x1f0(%rbp),%r10
   30ee7:	mov    -0x210(%rbp),%r11
   30eee:	mov    %r14,%rdi
   30ef1:	mov    %r10,%rsi
   30ef4:	mov    %r11,%rdx
   30ef7:	call   1f620 <JS_FreeValue>
   30efc:	jmp    29e28 <JS_CallInternal+0x3a58>
   30f01:	test   %r8d,%r8d
   30f04:	jne    30f97 <JS_CallInternal+0xabc7>
   30f0a:	pxor   %xmm0,%xmm0
   30f0e:	movq   %rdi,%xmm4
   30f13:	xor    %r12d,%r12d
   30f16:	mov    $0x0,%eax
   30f1b:	cvtsi2sd %r10d,%xmm0
   30f20:	ucomisd %xmm4,%xmm0
   30f24:	setnp  %r12b
   30f28:	cmovne %rax,%r12
   30f2c:	jmp    29e28 <JS_CallInternal+0x3a58>
   30f31:	movq   %rdx,%xmm1
   30f36:	cmp    $0x8,%ecx
   30f39:	je     30f90 <JS_CallInternal+0xabc0>
   30f3b:	test   %ecx,%ecx
   30f3d:	jne    2f79b <JS_CallInternal+0x93cb>
   30f43:	pxor   %xmm0,%xmm0
   30f47:	cvtsi2sd %eax,%xmm0
   30f4b:	xor    %eax,%eax
   30f4d:	comisd %xmm0,%xmm1
   30f51:	movq   $0x1,-0x18(%rbx)
   30f59:	seta   %al
   30f5c:	sub    $0x10,%rbx
   30f60:	mov    %rax,-0x10(%rbx)
   30f64:	jmp    297eb <JS_CallInternal+0x341b>
   30f69:	mov    %r13,%r10
   30f6c:	jmp    27110 <JS_CallInternal+0xd40>
   30f71:	xor    %edi,%edi
   30f73:	movq   $0x3,0x8(%rbx)
   30f7b:	add    $0x10,%rbx
   30f7f:	mov    %rdi,-0x10(%rbx)
   30f83:	jmp    29032 <JS_CallInternal+0x2c62>
   30f88:	pxor   %xmm1,%xmm1
   30f8c:	cvtsi2sd %edx,%xmm1
   30f90:	movq   %rax,%xmm0
   30f95:	jmp    30f4b <JS_CallInternal+0xab7b>
   30f97:	cmp    $0x8,%r8d
   30f9b:	jne    3154a <JS_CallInternal+0xb17a>
   30fa1:	movq   %rdi,%xmm5
   30fa6:	movq   %r10,%xmm6
   30fab:	xor    %r12d,%r12d
   30fae:	mov    $0x0,%eax
   30fb3:	ucomisd %xmm6,%xmm5
   30fb7:	setnp  %r12b
   30fbb:	cmovne %rax,%r12
   30fbf:	jmp    29e28 <JS_CallInternal+0x3a58>
   30fc4:	mov    0x448(%rdi),%rax
   30fcb:	mov    (%rax,%r12,8),%rsi
   30fcf:	mov    -0x4(%rsi),%eax
   30fd2:	sub    $0x1,%eax
   30fd5:	mov    %eax,-0x4(%rsi)
   30fd8:	test   %eax,%eax
   30fda:	jg     3059e <JS_CallInternal+0xa1ce>
   30fe0:	call   17120 <JS_FreeAtomStruct>
   30fe5:	jmp    3059e <JS_CallInternal+0xa1ce>
   30fea:	mov    $0x3,%eax
   30fef:	xor    %ecx,%ecx
   30ff1:	jmp    27398 <JS_CallInternal+0xfc8>
   30ff6:	mov    $0x6,%r8d
   30ffc:	mov    $0x6,%eax
   31001:	xor    %ecx,%ecx
   31003:	jmp    2c7d6 <JS_CallInternal+0x6406>
   31008:	mov    -0x1f0(%rbp),%rbx
   3100f:	mov    %r13,%r10
   31012:	jmp    27110 <JS_CallInternal+0xd40>
   31017:	lea    0xaee3a(%rip),%rsi        # dfe58 <_IO_stdin_used+0x3e58>
   3101e:	mov    %r14,%rdi
   31021:	xor    %eax,%eax
   31023:	call   358b0 <JS_ThrowTypeError>
   31028:	mov    %r13,%r10
   3102b:	jmp    27110 <JS_CallInternal+0xd40>
   31030:	mov    %r13,%r10
   31033:	jmp    27110 <JS_CallInternal+0xd40>
   31038:	mov    0x10(%r14),%rdi
   3103c:	mov    %r9,%rsi
   3103f:	mov    %r10,%rdx
   31042:	call   1f4a0 <__JS_FreeValueRT>
   31047:	jmp    2b356 <JS_CallInternal+0x4f86>
   3104c:	movq   %rsi,%xmm1
   31051:	cmp    $0x8,%eax
   31054:	je     2f2fc <JS_CallInternal+0x8f2c>
   3105a:	test   %eax,%eax
   3105c:	jne    2b70b <JS_CallInternal+0x533b>
   31062:	pxor   %xmm0,%xmm0
   31066:	cvtsi2sd %ecx,%xmm0
   3106a:	jmp    2f301 <JS_CallInternal+0x8f31>
   3106f:	mov    0x10(%r14),%rdi
   31073:	mov    %rax,%rdx
   31076:	mov    %rcx,%rsi
   31079:	call   1f4a0 <__JS_FreeValueRT>
   3107e:	jmp    2d93d <JS_CallInternal+0x756d>
   31083:	mov    0x10(%r14),%rdi
   31087:	mov    %r8,%rsi
   3108a:	mov    %r13,%rdx
   3108d:	mov    %eax,-0x220(%rbp)
   31093:	mov    %r10,-0x210(%rbp)
   3109a:	call   1f4a0 <__JS_FreeValueRT>
   3109f:	mov    -0x220(%rbp),%eax
   310a5:	mov    -0x210(%rbp),%r10
   310ac:	jmp    2d0e2 <JS_CallInternal+0x6d12>
   310b1:	mov    -0x230(%rbp),%rdx
   310b8:	mov    0x10(%r14),%rdi
   310bc:	mov    %rbx,%rsi
   310bf:	mov    %r8,-0x1f0(%rbp)
   310c6:	call   1f4a0 <__JS_FreeValueRT>
   310cb:	mov    -0x1f0(%rbp),%r8
   310d2:	jmp    2e5c8 <JS_CallInternal+0x81f8>
   310d7:	lea    0xab4d3(%rip),%rsi        # dc5b1 <_IO_stdin_used+0x5b1>
   310de:	mov    %r14,%rdi
   310e1:	xor    %eax,%eax
   310e3:	call   358b0 <JS_ThrowTypeError>
   310e8:	mov    %r13,%r10
   310eb:	jmp    27110 <JS_CallInternal+0xd40>
   310f0:	mov    0x10(%r14),%rdi
   310f4:	mov    %r10,%rsi
   310f7:	mov    %r8,%rdx
   310fa:	call   1f4a0 <__JS_FreeValueRT>
   310ff:	jmp    2e755 <JS_CallInternal+0x8385>
   31104:	mov    %r13,%r10
   31107:	jmp    27110 <JS_CallInternal+0xd40>
   3110c:	mov    %rax,(%rbx)
   3110f:	mov    %rdx,0x8(%rbx)
   31113:	mov    -0x1f0(%rbp),%rbx
   3111a:	jmp    27110 <JS_CallInternal+0xd40>
   3111f:	mov    -0x158(%rbp),%rax
   31126:	xor    %edx,%edx
   31128:	movslq %ecx,%rcx
   3112b:	movdqu 0x4d8(%rax),%xmm0
   31133:	movups %xmm0,-0x10(%rbx)
   31137:	mov    %rdx,0x4d8(%rax)
   3113e:	movq   $0x4,0x4e0(%rax)
   31149:	mov    -0x150(%rbp),%rax
   31150:	add    0x18(%rax),%rcx
   31154:	mov    %rcx,%r10
   31157:	jmp    26691 <JS_CallInternal+0x2c1>
   3115c:	mov    0x10(%r14),%rdi
   31160:	mov    %eax,%edx
   31162:	lea    -0x80(%rbp),%rsi
   31166:	mov    %r10,-0x1f0(%rbp)
   3116d:	call   19250 <JS_AtomGetStrRT.constprop.0>
   31172:	mov    -0x1f0(%rbp),%r10
   31179:	mov    %rax,%rdx
   3117c:	jmp    2fb91 <JS_CallInternal+0x97c1>
   31181:	mov    %r13,%r10
   31184:	jmp    27110 <JS_CallInternal+0xd40>
   31189:	lea    0xab470(%rip),%rsi        # dc600 <_IO_stdin_used+0x600>
   31190:	mov    %r14,%rdi
   31193:	xor    %eax,%eax
   31195:	call   358b0 <JS_ThrowTypeError>
   3119a:	mov    %r13,%r10
   3119d:	jmp    27110 <JS_CallInternal+0xd40>
   311a2:	movq   %rax,%xmm0
   311a7:	cmp    $0x8,%ecx
   311aa:	je     311e2 <JS_CallInternal+0xae12>
   311ac:	test   %ecx,%ecx
   311ae:	jne    2fa8e <JS_CallInternal+0x96be>
   311b4:	pxor   %xmm1,%xmm1
   311b8:	cvtsi2sd %edx,%xmm1
   311bc:	xor    %eax,%eax
   311be:	comisd %xmm0,%xmm1
   311c2:	movq   $0x1,-0x18(%rbx)
   311ca:	setae  %al
   311cd:	sub    $0x10,%rbx
   311d1:	mov    %rax,-0x10(%rbx)
   311d5:	jmp    29833 <JS_CallInternal+0x3463>
   311da:	pxor   %xmm0,%xmm0
   311de:	cvtsi2sd %eax,%xmm0
   311e2:	movq   %rdx,%xmm1
   311e7:	jmp    311bc <JS_CallInternal+0xadec>
   311e9:	mov    %r13,%r10
   311ec:	jmp    27110 <JS_CallInternal+0xd40>
   311f1:	movq   %rax,%xmm0
   311f6:	cmp    $0x8,%edx
   311f9:	je     2fe3b <JS_CallInternal+0x9a6b>
   311ff:	test   %edx,%edx
   31201:	jne    2b70b <JS_CallInternal+0x533b>
   31207:	pxor   %xmm1,%xmm1
   3120b:	cvtsi2sd %ecx,%xmm1
   3120f:	jmp    2fe40 <JS_CallInternal+0x9a70>
   31214:	cmp    $0x8,%edx
   31217:	je     315b6 <JS_CallInternal+0xb1e6>
   3121d:	mov    -0x160(%rbp),%rsi
   31224:	mov    %r10,0x30(%rsi)
   31228:	mov    (%r12),%rsi
   3122c:	jmp    3005e <JS_CallInternal+0x9c8e>
   31231:	xor    %r8d,%r8d
   31234:	movq   $0x3,-0x8(%rbx)
   3123c:	mov    %r13,%r10
   3123f:	mov    %r8,-0x10(%rbx)
   31243:	jmp    27110 <JS_CallInternal+0xd40>
   31248:	movq   %rax,%xmm0
   3124d:	cmp    $0x8,%ecx
   31250:	je     31288 <JS_CallInternal+0xaeb8>
   31252:	test   %ecx,%ecx
   31254:	jne    2f193 <JS_CallInternal+0x8dc3>
   3125a:	pxor   %xmm1,%xmm1
   3125e:	cvtsi2sd %edx,%xmm1
   31262:	xor    %eax,%eax
   31264:	comisd %xmm0,%xmm1
   31268:	movq   $0x1,-0x18(%rbx)
   31270:	seta   %al
   31273:	sub    $0x10,%rbx
   31277:	mov    %rax,-0x10(%rbx)
   3127b:	jmp    2b3b7 <JS_CallInternal+0x4fe7>
   31280:	pxor   %xmm0,%xmm0
   31284:	cvtsi2sd %eax,%xmm0
   31288:	movq   %rdx,%xmm1
   3128d:	jmp    31262 <JS_CallInternal+0xae92>
   3128f:	mov    0x10(%r14),%rdi
   31293:	mov    %r9,%rsi
   31296:	mov    %r10,%rdx
   31299:	call   1f4a0 <__JS_FreeValueRT>
   3129e:	jmp    2ce9a <JS_CallInternal+0x6aca>
   312a3:	lea    -0x2(%rcx),%eax
   312a6:	cmp    $0x1,%eax
   312a9:	jbe    313dc <JS_CallInternal+0xb00c>
   312af:	cmp    $0xffffffff,%ecx
   312b2:	jne    2e458 <JS_CallInternal+0x8088>
   312b8:	movzbl 0x11(%r8),%r12d
   312bd:	mov    %r8,%rsi
   312c0:	mov    %rcx,%rdx
   312c3:	mov    %r14,%rdi
   312c6:	and    $0x1,%r12d
   312ca:	call   1f620 <JS_FreeValue>
   312cf:	jmp    29e78 <JS_CallInternal+0x3aa8>
   312d4:	lea    -0x2(%rcx),%eax
   312d7:	cmp    $0x1,%eax
   312da:	jbe    313e7 <JS_CallInternal+0xb017>
   312e0:	cmp    $0xffffffff,%ecx
   312e3:	jne    2e458 <JS_CallInternal+0x8088>
   312e9:	cmp    %r8,%rdi
   312ec:	mov    %rdi,%rsi
   312ef:	mov    %r14,%rdi
   312f2:	mov    %r8,-0x1f0(%rbp)
   312f9:	sete   %r12b
   312fd:	mov    %rcx,-0x210(%rbp)
   31304:	call   1f620 <JS_FreeValue>
   31309:	mov    -0x1f0(%rbp),%r8
   31310:	mov    %r14,%rdi
   31313:	movzbl %r12b,%r12d
   31317:	mov    -0x210(%rbp),%r9
   3131e:	mov    %r8,%rsi
   31321:	mov    %r9,%rdx
   31324:	call   1f620 <JS_FreeValue>
   31329:	jmp    29e78 <JS_CallInternal+0x3aa8>
   3132e:	test   %ecx,%ecx
   31330:	jne    313b0 <JS_CallInternal+0xafe0>
   31332:	pxor   %xmm0,%xmm0
   31336:	movq   %rdi,%xmm4
   3133b:	xor    %r12d,%r12d
   3133e:	cvtsi2sd %r8d,%xmm0
   31343:	ucomisd %xmm4,%xmm0
   31347:	setnp  %r12b
   3134b:	cmovne %ecx,%r12d
   3134f:	jmp    29e78 <JS_CallInternal+0x3aa8>
   31354:	mov    %rsi,%rdx
   31357:	mov    %rdi,%rsi
   3135a:	mov    0x10(%r14),%rdi
   3135e:	mov    %rax,-0x230(%rbp)
   31365:	mov    %rcx,-0x220(%rbp)
   3136c:	mov    %r8d,-0x210(%rbp)
   31373:	mov    %r10,-0x1f0(%rbp)
   3137a:	call   1f4a0 <__JS_FreeValueRT>
   3137f:	mov    -0x230(%rbp),%rax
   31386:	mov    -0x220(%rbp),%rcx
   3138d:	mov    -0x210(%rbp),%r8d
   31394:	mov    -0x1f0(%rbp),%r10
   3139b:	jmp    2e876 <JS_CallInternal+0x84a6>
   313a0:	mov    %r13,%r10
   313a3:	jmp    27110 <JS_CallInternal+0xd40>
   313a8:	mov    %r13,%r10
   313ab:	jmp    27110 <JS_CallInternal+0xd40>
   313b0:	cmp    $0x8,%ecx
   313b3:	jne    2e458 <JS_CallInternal+0x8088>
   313b9:	movq   %rdi,%xmm5
   313be:	movq   %r8,%xmm6
   313c3:	xor    %r12d,%r12d
   313c6:	mov    $0x0,%eax
   313cb:	ucomisd %xmm6,%xmm5
   313cf:	setnp  %r12b
   313d3:	cmovne %eax,%r12d
   313d7:	jmp    29e78 <JS_CallInternal+0x3aa8>
   313dc:	mov    $0x1,%r12d
   313e2:	jmp    29e78 <JS_CallInternal+0x3aa8>
   313e7:	movzbl 0x11(%rdi),%r12d
   313ec:	mov    %rdi,%rsi
   313ef:	mov    %r14,%rdi
   313f2:	and    $0x1,%r12d
   313f6:	call   1f620 <JS_FreeValue>
   313fb:	jmp    29e78 <JS_CallInternal+0x3aa8>
   31400:	mov    0x10(%r14),%rdi
   31404:	mov    %rcx,%rsi
   31407:	call   1f4a0 <__JS_FreeValueRT>
   3140c:	jmp    292cf <JS_CallInternal+0x2eff>
   31411:	mov    %r10,%rsi
   31414:	mov    %r8,%rdx
   31417:	mov    %r14,%rdi
   3141a:	call   1f620 <JS_FreeValue>
   3141f:	jmp    2e755 <JS_CallInternal+0x8385>
   31424:	mov    -0x160(%rbp),%rax
   3142b:	mov    %rdx,%r9
   3142e:	mov    %rcx,%r8
   31431:	mov    %rcx,%rdx
   31434:	mov    (%r12),%rsi
   31438:	mov    %r9,%rcx
   3143b:	mov    %r14,%rdi
   3143e:	sub    $0x10,%rbx
   31442:	mov    %r10,0x30(%rax)
   31446:	mov    %r10,-0x210(%rbp)
   3144d:	mov    %r8,-0x1f0(%rbp)
   31454:	mov    %r9,-0x1e8(%rbp)
   3145b:	call   16bd0 <JS_ConcatStringInPlace>
   31460:	mov    -0x1f0(%rbp),%r8
   31467:	mov    -0x1e8(%rbp),%r9
   3146e:	test   %eax,%eax
   31470:	mov    -0x210(%rbp),%r10
   31477:	jne    314d8 <JS_CallInternal+0xb108>
   31479:	mov    0x8(%r12),%rdx
   3147e:	mov    (%r12),%rax
   31482:	cmp    $0xfffffff6,%edx
   31485:	jbe    3148b <JS_CallInternal+0xb0bb>
   31487:	addl   $0x1,-0x4(%rax)
   3148b:	mov    %r8,%rcx
   3148e:	mov    %rax,%rsi
   31491:	mov    %r9,%r8
   31494:	mov    %r14,%rdi
   31497:	mov    %r10,-0x1f0(%rbp)
   3149e:	call   45bd0 <JS_ConcatString>
   314a3:	mov    -0x1f0(%rbp),%r10
   314aa:	cmp    $0x6,%edx
   314ad:	mov    %rax,%rcx
   314b0:	mov    %rdx,%rax
   314b3:	je     27110 <JS_CallInternal+0xd40>
   314b9:	mov    (%r12),%rsi
   314bd:	mov    0x8(%r12),%rdx
   314c2:	mov    %rcx,(%r12)
   314c6:	mov    %r14,%rdi
   314c9:	mov    %rax,0x8(%r12)
   314ce:	call   1f620 <JS_FreeValue>
   314d3:	jmp    2b858 <JS_CallInternal+0x5488>
   314d8:	mov    %r8,%rsi
   314db:	mov    %r9,%rdx
   314de:	mov    %r14,%rdi
   314e1:	call   1f620 <JS_FreeValue>
   314e6:	jmp    2b858 <JS_CallInternal+0x5488>
   314eb:	mov    %r13,%r10
   314ee:	jmp    27110 <JS_CallInternal+0xd40>
   314f3:	test   %rax,%rax
   314f6:	je     2bb5f <JS_CallInternal+0x578f>
   314fc:	mov    %rax,%rsi
   314ff:	call   21130 <js_free_shape>
   31504:	jmp    2bb5f <JS_CallInternal+0x578f>
   31509:	mov    %r13,%r10
   3150c:	jmp    27110 <JS_CallInternal+0xd40>
   31511:	mov    %r13,%r10
   31514:	jmp    27110 <JS_CallInternal+0xd40>
   31519:	mov    %r13,%r10
   3151c:	jmp    27110 <JS_CallInternal+0xd40>
   31521:	cmp    %r8d,%edx
   31524:	mov    %r10,%rsi
   31527:	mov    %r8,%rdx
   3152a:	mov    %r14,%rdi
   3152d:	sete   %r12b
   31531:	call   1f620 <JS_FreeValue>
   31536:	movzbl %r12b,%r12d
   3153a:	jmp    29e28 <JS_CallInternal+0x3a58>
   3153f:	mov    %r12,%rbx
   31542:	mov    %r13,%r10
   31545:	jmp    27110 <JS_CallInternal+0xd40>
   3154a:	mov    %r10,%rsi
   3154d:	mov    %r8,%rdx
   31550:	mov    %r14,%rdi
   31553:	call   1f620 <JS_FreeValue>
   31558:	jmp    2e734 <JS_CallInternal+0x8364>
   3155d:	call   37860 <JS_ThrowReferenceErrorUninitialized>
   31562:	mov    -0x1f0(%rbp),%r10
   31569:	jmp    27110 <JS_CallInternal+0xd40>
   3156e:	lea    0xab08b(%rip),%rsi        # dc600 <_IO_stdin_used+0x600>
   31575:	mov    %r14,%rdi
   31578:	xor    %eax,%eax
   3157a:	call   358b0 <JS_ThrowTypeError>
   3157f:	mov    %r13,%r10
   31582:	jmp    27110 <JS_CallInternal+0xd40>
   31587:	mov    %r13,%r10
   3158a:	cmp    $0xf2,%r12d
   31591:	jle    27110 <JS_CallInternal+0xd40>
   31597:	mov    0x10(%r14),%rdi
   3159b:	mov    %r12d,%esi
   3159e:	mov    %r13,-0x1f0(%rbp)
   315a5:	call   1b7b0 <JS_FreeAtom.part.0.isra.0>
   315aa:	mov    -0x1f0(%rbp),%r10
   315b1:	jmp    27110 <JS_CallInternal+0xd40>
   315b6:	movq   %rcx,%xmm0
   315bb:	addsd  (%r12),%xmm0
   315c1:	sub    $0x10,%rbx
   315c5:	movq   $0x8,0x8(%r12)
   315ce:	movsd  %xmm0,(%r12)
   315d4:	jmp    2b858 <JS_CallInternal+0x5488>
   315d9:	mov    %r13,%r10
   315dc:	jmp    27110 <JS_CallInternal+0xd40>
   315e1:	mov    0x10(%r14),%r13
   315e5:	cmpb   $0x0,0x4e9(%r13)
   315ed:	je     31648 <JS_CallInternal+0xb278>
   315ef:	mov    %rcx,%rsi
   315f2:	mov    %r12,%rdx
   315f5:	mov    %r14,%rdi
   315f8:	mov    %r10,-0x210(%rbp)
   315ff:	call   1f620 <JS_FreeValue>
   31604:	xor    %r8d,%r8d
   31607:	movq   $0x6,0x8(%rbx)
   3160f:	mov    -0x210(%rbp),%r10
   31616:	mov    %r8,(%rbx)
   31619:	jmp    31113 <JS_CallInternal+0xad43>
   3161e:	mov    0x10(%r14),%rdi
   31622:	mov    %r12,%rsi
   31625:	mov    %rbx,%rdx
   31628:	call   1f4a0 <__JS_FreeValueRT>
   3162d:	mov    -0x210(%rbp),%rcx
   31634:	mov    -0x1f0(%rbp),%r10
   3163b:	jmp    2f231 <JS_CallInternal+0x8e61>
   31640:	mov    %r13,%r10
   31643:	jmp    27110 <JS_CallInternal+0xd40>
   31648:	movb   $0x1,0x4e9(%r13)
   31650:	lea    0xaae90(%rip),%rsi        # dc4e7 <_IO_stdin_used+0x4e7>
   31657:	mov    %r14,%rdi
   3165a:	xor    %eax,%eax
   3165c:	mov    %rcx,-0x220(%rbp)
   31663:	mov    %r10,-0x210(%rbp)
   3166a:	call   37aa0 <JS_ThrowInternalError>
   3166f:	movb   $0x0,0x4e9(%r13)
   31677:	mov    -0x220(%rbp),%rcx
   3167e:	mov    -0x210(%rbp),%r10
   31685:	jmp    315ef <JS_CallInternal+0xb21f>
   3168a:	mov    %r13,%r10
   3168d:	jmp    27110 <JS_CallInternal+0xd40>
   31692:	mov    %r13,%r10
   31695:	jmp    27110 <JS_CallInternal+0xd40>
   3169a:	mov    0x10(%r14),%rdi
   3169e:	mov    %rcx,%rsi
   316a1:	call   1f4a0 <__JS_FreeValueRT>
   316a6:	jmp    293f8 <JS_CallInternal+0x3028>
   316ab:	call   11cd0 <__stack_chk_fail@plt>
   316b0:	mov    %r13,%r10
   316b3:	jmp    27110 <JS_CallInternal+0xd40>
   316b8:	movzbl 0x11(%rdi),%eax
   316bc:	mov    %rdi,%rsi
   316bf:	mov    %r14,%rdi
   316c2:	mov    %eax,%ecx
   316c4:	and    $0x1,%ecx
   316c7:	mov    %ecx,-0x1f0(%rbp)
   316cd:	call   1f620 <JS_FreeValue>
   316d2:	mov    -0x1f0(%rbp),%ecx
   316d8:	jmp    29f1e <JS_CallInternal+0x3b4e>
   316dd:	mov    %r10,-0x1f0(%rbp)
   316e4:	mov    %r12,%rsi
   316e7:	mov    %r14,%rdi
   316ea:	xor    %r9d,%r9d
   316ed:	push   %rcx
   316ee:	xor    %r8d,%r8d
   316f1:	xor    %ecx,%ecx
   316f3:	mov    %r13,%rdx
   316f6:	push   $0x0
   316f8:	call   34b60 <build_backtrace>
   316fd:	pop    %rsi
   316fe:	mov    -0x1f0(%rbp),%r10
   31705:	pop    %rdi
   31706:	jmp    30139 <JS_CallInternal+0x9d69>
   3170b:	cmp    $0x43,%r12d
   3170f:	jne    2b29b <JS_CallInternal+0x4ecb>
   31715:	cmpw   $0x2,0x12(%r9)
   3171b:	jne    2b258 <JS_CallInternal+0x4e88>
   31721:	jmp    2b29b <JS_CallInternal+0x4ecb>
   31726:	mov    %r10,%rsi
   31729:	mov    %r8,%rdx
   3172c:	mov    %r14,%rdi
   3172f:	mov    %r8,-0x1f0(%rbp)
   31736:	call   1f620 <JS_FreeValue>
   3173b:	xor    %eax,%eax
   3173d:	cmp    -0x1f0(%rbp),%r12d
   31744:	setne  %al
   31747:	jmp    29ecf <JS_CallInternal+0x3aff>
   3174c:	mov    %ecx,%esi
   3174e:	mov    %r14,%rdi
   31751:	mov    %r10,-0x1f0(%rbp)
   31758:	call   37860 <JS_ThrowReferenceErrorUninitialized>
   3175d:	mov    -0x1f0(%rbp),%r10
   31764:	jmp    27110 <JS_CallInternal+0xd40>
   31769:	mov    %r13,%r10
   3176c:	cmp    $0xf2,%r12d
   31773:	jle    27110 <JS_CallInternal+0xd40>
   31779:	mov    0x10(%r14),%rdi
   3177d:	mov    %r12d,%esi
   31780:	mov    %r13,-0x1f0(%rbp)
   31787:	call   1b7b0 <JS_FreeAtom.part.0.isra.0>
   3178c:	mov    -0x1f0(%rbp),%r10
   31793:	jmp    27110 <JS_CallInternal+0xd40>
   31798:	mov    %r13,%r10
   3179b:	jmp    27110 <JS_CallInternal+0xd40>
   317a0:	mov    %r13,%r10
   317a3:	jmp    27110 <JS_CallInternal+0xd40>
   317a8:	mov    $0x1,%ecx
   317ad:	jmp    29f1e <JS_CallInternal+0x3b4e>
   317b2:	mov    %r13,%r10
   317b5:	jmp    27110 <JS_CallInternal+0xd40>

Disassembly of section .fini:
