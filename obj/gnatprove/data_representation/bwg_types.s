	.file	"bwg_types.ads"
	.text
	.align 2
	.p2align 4
	.globl	bwg_types__Tshape_table_typeBIP
	.def	bwg_types__Tshape_table_typeBIP;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_types__Tshape_table_typeBIP
bwg_types__Tshape_table_typeBIP:
.LFB1:
	.seh_endprologue
	nop
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_types__byte_arrayIP
	.def	bwg_types__byte_arrayIP;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_types__byte_arrayIP
bwg_types__byte_arrayIP:
.LFB2:
	.seh_endprologue
	nop
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_types__bounded_nameIP
	.def	bwg_types__bounded_nameIP;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_types__bounded_nameIP
bwg_types__bounded_nameIP:
.LFB3:
	.seh_endprologue
	movl	$538976288, %eax
	movd	%eax, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movl	$0, 256(%rcx)
	movups	%xmm0, 224(%rcx)
	movups	%xmm0, (%rcx)
	movups	%xmm0, 16(%rcx)
	movups	%xmm0, 32(%rcx)
	movups	%xmm0, 48(%rcx)
	movups	%xmm0, 64(%rcx)
	movups	%xmm0, 80(%rcx)
	movups	%xmm0, 96(%rcx)
	movups	%xmm0, 112(%rcx)
	movups	%xmm0, 128(%rcx)
	movups	%xmm0, 144(%rcx)
	movups	%xmm0, 160(%rcx)
	movups	%xmm0, 176(%rcx)
	movups	%xmm0, 192(%rcx)
	movups	%xmm0, 208(%rcx)
	movups	%xmm0, 239(%rcx)
	nop
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_types__bounded_descIP
	.def	bwg_types__bounded_descIP;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_types__bounded_descIP
bwg_types__bounded_descIP:
.LFB4:
	orb	$0, -4096(%rsp)
	orb	$0, -8192(%rsp)
	orb	$0, -12288(%rsp)
	orb	$0, -12328(%rsp)
	subq	$40, %rsp
	.seh_stackalloc	40
	.seh_endprologue
	movl	$4096, %r8d
	movl	$32, %edx
	call	memset
	movl	$0, 4096(%rax)
	nop
	addq	$40, %rsp
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_types__bwg_pointIP
	.def	bwg_types__bwg_pointIP;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_types__bwg_pointIP
bwg_types__bwg_pointIP:
.LFB5:
	.seh_endprologue
	movq	$0, (%rcx)
	movl	$10, 8(%rcx)
	nop
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_types__Tbwg_point_arrayBIP
	.def	bwg_types__Tbwg_point_arrayBIP;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_types__Tbwg_point_arrayBIP
bwg_types__Tbwg_point_arrayBIP:
.LFB6:
	.seh_endprologue
	movq	8(%rcx), %rax
	movq	(%rcx), %r9
	movl	(%rax), %ecx
	movl	4(%rax), %eax
	cmpl	%eax, %ecx
	jg	.L7
	movslq	%ecx, %r8
	subl	%ecx, %eax
	movq	%r9, %rdx
	leaq	1(%r8,%rax), %r10
	movq	%r8, %rax
	.p2align 6
	.p2align 4
	.p2align 3
.L9:
	movq	%rax, %rcx
	addq	$1, %rax
	movq	$0, (%rdx)
	addq	$12, %rdx
	subq	%r8, %rcx
	leaq	(%rcx,%rcx,2), %rcx
	movl	$10, 8(%r9,%rcx,4)
	cmpq	%r10, %rax
	jne	.L9
.L7:
	nop
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_types__bwg_curveIP
	.def	bwg_types__bwg_curveIP;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_types__bwg_curveIP
bwg_types__bwg_curveIP:
.LFB7:
	.seh_endprologue
	movdqa	.LC7(%rip), %xmm2
	movdqa	.LC8(%rip), %xmm1
	movdqa	.LC9(%rip), %xmm0
	movb	$0, 4(%rcx)
	leaq	8(%rcx), %rax
	leaq	1208(%rcx), %rdx
	movl	$0, (%rcx)
	.p2align 5
	.p2align 4
	.p2align 3
.L12:
	movups	%xmm2, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm0, -16(%rax)
	cmpq	%rdx, %rax
	jne	.L12
	nop
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_types__bwg_voice_curvesIP
	.def	bwg_types__bwg_voice_curvesIP;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_types__bwg_voice_curvesIP
bwg_types__bwg_voice_curvesIP:
.LFB8:
	.seh_endprologue
	movdqa	.LC7(%rip), %xmm0
	movdqa	.LC8(%rip), %xmm1
	movdqa	.LC9(%rip), %xmm2
	movl	$0, (%rcx)
	movq	%rcx, %rdx
	leaq	8(%rcx), %rax
	leaq	1208(%rcx), %rcx
	movb	$0, -1204(%rcx)
	.p2align 5
	.p2align 4
	.p2align 3
.L15:
	movups	%xmm0, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm2, -16(%rax)
	cmpq	%rcx, %rax
	jne	.L15
	movb	$0, 1212(%rdx)
	leaq	1216(%rdx), %rax
	leaq	2416(%rdx), %rcx
	movl	$0, 1208(%rdx)
	.p2align 5
	.p2align 4
	.p2align 3
.L16:
	movups	%xmm0, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm2, -16(%rax)
	cmpq	%rcx, %rax
	jne	.L16
	movb	$0, 2420(%rdx)
	leaq	2424(%rdx), %rax
	leaq	3624(%rdx), %rcx
	movl	$0, 2416(%rdx)
	.p2align 5
	.p2align 4
	.p2align 3
.L17:
	movups	%xmm0, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm2, -16(%rax)
	cmpq	%rcx, %rax
	jne	.L17
	movb	$0, 3628(%rdx)
	leaq	3632(%rdx), %rax
	leaq	4832(%rdx), %rcx
	movl	$0, 3624(%rdx)
	.p2align 5
	.p2align 4
	.p2align 3
.L18:
	movups	%xmm0, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm2, -16(%rax)
	cmpq	%rcx, %rax
	jne	.L18
	movb	$0, 4836(%rdx)
	leaq	4840(%rdx), %rax
	leaq	6040(%rdx), %rcx
	movl	$0, 4832(%rdx)
	.p2align 5
	.p2align 4
	.p2align 3
.L19:
	movups	%xmm0, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm2, -16(%rax)
	cmpq	%rax, %rcx
	jne	.L19
	movb	$0, 6044(%rdx)
	leaq	6048(%rdx), %rax
	leaq	7248(%rdx), %rcx
	movl	$0, 6040(%rdx)
	.p2align 5
	.p2align 4
	.p2align 3
.L20:
	movups	%xmm0, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm2, -16(%rax)
	cmpq	%rax, %rcx
	jne	.L20
	movb	$0, 7252(%rdx)
	leaq	7256(%rdx), %rax
	leaq	8456(%rdx), %rcx
	movl	$0, 7248(%rdx)
	.p2align 5
	.p2align 4
	.p2align 3
.L21:
	movups	%xmm0, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm2, -16(%rax)
	cmpq	%rax, %rcx
	jne	.L21
	movb	$0, 8460(%rdx)
	leaq	8464(%rdx), %rax
	leaq	9664(%rdx), %rcx
	movl	$0, 8456(%rdx)
	.p2align 5
	.p2align 4
	.p2align 3
.L22:
	movups	%xmm0, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm2, -16(%rax)
	cmpq	%rax, %rcx
	jne	.L22
	movb	$0, 9668(%rdx)
	leaq	9672(%rdx), %rax
	addq	$10872, %rdx
	movl	$0, -1208(%rdx)
	.p2align 5
	.p2align 4
	.p2align 3
.L23:
	movups	%xmm0, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm2, -16(%rax)
	cmpq	%rax, %rdx
	jne	.L23
	nop
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_types__Tbwg_voice_arrayBIP
	.def	bwg_types__Tbwg_voice_arrayBIP;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_types__Tbwg_voice_arrayBIP
bwg_types__Tbwg_voice_arrayBIP:
.LFB9:
	pushq	%r14
	.seh_pushreg	%r14
	pushq	%r13
	.seh_pushreg	%r13
	pushq	%r12
	.seh_pushreg	%r12
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	.seh_endprologue
	movq	8(%rcx), %rax
	movq	(%rcx), %r12
	movl	(%rax), %ebp
	movl	4(%rax), %eax
	cmpl	%eax, %ebp
	jg	.L33
	movslq	%ebp, %r13
	subl	%ebp, %eax
	movdqa	.LC7(%rip), %xmm2
	movdqa	.LC8(%rip), %xmm1
	movdqa	.LC9(%rip), %xmm0
	leaq	10872(%r12), %rdx
	leaq	9664(%r12), %rdi
	movq	%r13, %rbp
	leaq	8456(%r12), %rsi
	leaq	7248(%r12), %rbx
	leaq	6040(%r12), %r11
	leaq	4832(%r12), %r10
	leaq	3624(%r12), %r9
	leaq	2416(%r12), %r8
	leaq	1208(%r12), %rcx
	leaq	1(%r13,%rax), %r14
.L44:
	movq	%rbp, %rax
	subq	%r13, %rax
	imulq	$10872, %rax, %rax
	movl	$0, (%rax,%r12)
	movb	$0, 4(%rax,%r12)
	leaq	-10864(%rdx), %rax
	.p2align 5
	.p2align 4
	.p2align 3
.L35:
	movups	%xmm2, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm0, -16(%rax)
	cmpq	%rcx, %rax
	jne	.L35
	movq	%rbp, %rax
	subq	%r13, %rax
	imulq	$10872, %rax, %rax
	movl	$0, 1208(%rax,%r12)
	movb	$0, 1212(%rax,%r12)
	leaq	-9656(%rdx), %rax
	.p2align 5
	.p2align 4
	.p2align 3
.L36:
	movups	%xmm2, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm0, -16(%rax)
	cmpq	%r8, %rax
	jne	.L36
	movq	%rbp, %rax
	subq	%r13, %rax
	imulq	$10872, %rax, %rax
	movl	$0, 2416(%rax,%r12)
	movb	$0, 2420(%rax,%r12)
	leaq	-8448(%rdx), %rax
	.p2align 5
	.p2align 4
	.p2align 3
.L37:
	movups	%xmm2, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm0, -16(%rax)
	cmpq	%r9, %rax
	jne	.L37
	movq	%rbp, %rax
	subq	%r13, %rax
	imulq	$10872, %rax, %rax
	movl	$0, 3624(%rax,%r12)
	movb	$0, 3628(%rax,%r12)
	leaq	-7240(%rdx), %rax
	.p2align 5
	.p2align 4
	.p2align 3
.L38:
	movups	%xmm2, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm0, -16(%rax)
	cmpq	%r10, %rax
	jne	.L38
	movq	%rbp, %rax
	subq	%r13, %rax
	imulq	$10872, %rax, %rax
	movl	$0, 4832(%rax,%r12)
	movb	$0, 4836(%rax,%r12)
	leaq	-6032(%rdx), %rax
	.p2align 5
	.p2align 4
	.p2align 3
.L39:
	movups	%xmm2, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm0, -16(%rax)
	cmpq	%r11, %rax
	jne	.L39
	movq	%rbp, %rax
	subq	%r13, %rax
	imulq	$10872, %rax, %rax
	movl	$0, 6040(%rax,%r12)
	movb	$0, 6044(%rax,%r12)
	leaq	-4824(%rdx), %rax
	.p2align 5
	.p2align 4
	.p2align 3
.L40:
	movups	%xmm2, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm0, -16(%rax)
	cmpq	%rbx, %rax
	jne	.L40
	movq	%rbp, %rax
	subq	%r13, %rax
	imulq	$10872, %rax, %rax
	movl	$0, 7248(%rax,%r12)
	movb	$0, 7252(%rax,%r12)
	leaq	-3616(%rdx), %rax
	.p2align 5
	.p2align 4
	.p2align 3
.L41:
	movups	%xmm2, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm0, -16(%rax)
	cmpq	%rsi, %rax
	jne	.L41
	movq	%rbp, %rax
	subq	%r13, %rax
	imulq	$10872, %rax, %rax
	movl	$0, 8456(%rax,%r12)
	movb	$0, 8460(%rax,%r12)
	leaq	-2408(%rdx), %rax
	.p2align 5
	.p2align 4
	.p2align 3
.L42:
	movups	%xmm2, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm0, -16(%rax)
	cmpq	%rdi, %rax
	jne	.L42
	movq	%rbp, %rax
	subq	%r13, %rax
	imulq	$10872, %rax, %rax
	movl	$0, 9664(%rax,%r12)
	movb	$0, 9668(%rax,%r12)
	leaq	-1200(%rdx), %rax
	.p2align 5
	.p2align 4
	.p2align 3
.L43:
	movups	%xmm2, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm0, -16(%rax)
	cmpq	%rdx, %rax
	jne	.L43
	addq	$1, %rbp
	addq	$10872, %rdx
	addq	$10872, %rdi
	addq	$10872, %rsi
	addq	$10872, %rbx
	addq	$10872, %r11
	addq	$10872, %r10
	addq	$10872, %r9
	addq	$10872, %r8
	addq	$10872, %rcx
	cmpq	%r14, %rbp
	jne	.L44
.L33:
	nop
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_types__bwg_stageIP
	.def	bwg_types__bwg_stageIP;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_types__bwg_stageIP
bwg_types__bwg_stageIP:
.LFB10:
	pushq	%r12
	.seh_pushreg	%r12
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	.seh_endprologue
	movdqa	.LC7(%rip), %xmm0
	movdqa	.LC8(%rip), %xmm1
	movdqa	.LC9(%rip), %xmm2
	movq	$0, (%rcx)
	movq	%rcx, %rbp
	leaq	20(%rcx), %rax
	leaq	1220(%rcx), %rdx
	movq	$1, 8(%rcx)
	movb	$0, 16(%rcx)
	.p2align 5
	.p2align 4
	.p2align 3
.L56:
	movups	%xmm0, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm2, -16(%rax)
	cmpq	%rdx, %rax
	jne	.L56
	movb	$0, 1224(%rbp)
	leaq	1228(%rbp), %rax
	leaq	2428(%rbp), %rdx
	movl	$0, 1220(%rbp)
	.p2align 5
	.p2align 4
	.p2align 3
.L57:
	movups	%xmm0, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm2, -16(%rax)
	cmpq	%rdx, %rax
	jne	.L57
	movb	$0, 2432(%rbp)
	leaq	2436(%rbp), %rax
	leaq	3636(%rbp), %rdx
	movl	$0, 2428(%rbp)
	.p2align 5
	.p2align 4
	.p2align 3
.L58:
	movups	%xmm0, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm2, -16(%rax)
	cmpq	%rdx, %rax
	jne	.L58
	movb	$0, 3640(%rbp)
	leaq	3644(%rbp), %rax
	leaq	4844(%rbp), %rdx
	movl	$0, 3636(%rbp)
	.p2align 5
	.p2align 4
	.p2align 3
.L59:
	movups	%xmm0, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm2, -16(%rax)
	cmpq	%rdx, %rax
	jne	.L59
	movb	$0, 4848(%rbp)
	leaq	4852(%rbp), %rax
	leaq	6052(%rbp), %rdx
	movl	$0, 4844(%rbp)
	.p2align 5
	.p2align 4
	.p2align 3
.L60:
	movups	%xmm0, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm2, -16(%rax)
	cmpq	%rdx, %rax
	jne	.L60
	movb	$0, 6056(%rbp)
	leaq	6060(%rbp), %rax
	leaq	7260(%rbp), %rdx
	movl	$0, 6052(%rbp)
	.p2align 5
	.p2align 4
	.p2align 3
.L61:
	movups	%xmm0, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm2, -16(%rax)
	cmpq	%rdx, %rax
	jne	.L61
	movb	$0, 7264(%rbp)
	leaq	7268(%rbp), %rax
	leaq	8468(%rbp), %rdx
	movl	$0, 7260(%rbp)
	.p2align 5
	.p2align 4
	.p2align 3
.L62:
	movups	%xmm0, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm2, -16(%rax)
	cmpq	%rdx, %rax
	jne	.L62
	movb	$0, 8472(%rbp)
	leaq	8476(%rbp), %rax
	leaq	9676(%rbp), %rdx
	movl	$0, 8468(%rbp)
	.p2align 5
	.p2align 4
	.p2align 3
.L63:
	movups	%xmm0, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm2, -16(%rax)
	cmpq	%rdx, %rax
	jne	.L63
	movb	$0, 9680(%rbp)
	leaq	9684(%rbp), %rax
	leaq	10884(%rbp), %rdx
	movl	$0, 9676(%rbp)
	.p2align 5
	.p2align 4
	.p2align 3
.L64:
	movups	%xmm0, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm2, -16(%rax)
	cmpq	%rdx, %rax
	jne	.L64
	movb	$0, 10888(%rbp)
	leaq	10892(%rbp), %rax
	leaq	12092(%rbp), %rdx
	movl	$0, 10884(%rbp)
	.p2align 5
	.p2align 4
	.p2align 3
.L65:
	movups	%xmm0, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm2, -16(%rax)
	cmpq	%rdx, %rax
	jne	.L65
	leaq	22964(%rbp), %rdx
	leaq	21756(%rbp), %rdi
	movl	$1, %r12d
	leaq	20548(%rbp), %rsi
	leaq	19340(%rbp), %rbx
	leaq	18132(%rbp), %r11
	leaq	16924(%rbp), %r10
	leaq	15716(%rbp), %r9
	leaq	14508(%rbp), %r8
	leaq	13300(%rbp), %rcx
	.p2align 4
	.p2align 3
.L75:
	leaq	-1(%r12), %rax
	imulq	$10872, %rax, %rax
	movl	$0, 12092(%rbp,%rax)
	movb	$0, 12096(%rbp,%rax)
	leaq	-10864(%rdx), %rax
	.p2align 5
	.p2align 4
	.p2align 3
.L66:
	movups	%xmm0, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm2, -16(%rax)
	cmpq	%rcx, %rax
	jne	.L66
	imulq	$10872, %r12, %rax
	movl	$0, 2428(%rbp,%rax)
	movb	$0, 2432(%rbp,%rax)
	leaq	-9656(%rdx), %rax
	.p2align 5
	.p2align 4
	.p2align 3
.L67:
	movups	%xmm0, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm2, -16(%rax)
	cmpq	%r8, %rax
	jne	.L67
	imulq	$10872, %r12, %rax
	movl	$0, 3636(%rbp,%rax)
	movb	$0, 3640(%rbp,%rax)
	leaq	-8448(%rdx), %rax
	.p2align 5
	.p2align 4
	.p2align 3
.L68:
	movups	%xmm0, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm2, -16(%rax)
	cmpq	%r9, %rax
	jne	.L68
	imulq	$10872, %r12, %rax
	movl	$0, 4844(%rbp,%rax)
	movb	$0, 4848(%rbp,%rax)
	leaq	-7240(%rdx), %rax
	.p2align 5
	.p2align 4
	.p2align 3
.L69:
	movups	%xmm0, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm2, -16(%rax)
	cmpq	%rax, %r10
	jne	.L69
	imulq	$10872, %r12, %rax
	movl	$0, 6052(%rbp,%rax)
	movb	$0, 6056(%rbp,%rax)
	leaq	-6032(%rdx), %rax
	.p2align 5
	.p2align 4
	.p2align 3
.L70:
	movups	%xmm0, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm2, -16(%rax)
	cmpq	%rax, %r11
	jne	.L70
	imulq	$10872, %r12, %rax
	movl	$0, 7260(%rbp,%rax)
	movb	$0, 7264(%rbp,%rax)
	leaq	-4824(%rdx), %rax
	.p2align 5
	.p2align 4
	.p2align 3
.L71:
	movups	%xmm0, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm2, -16(%rax)
	cmpq	%rax, %rbx
	jne	.L71
	imulq	$10872, %r12, %rax
	movl	$0, 8468(%rbp,%rax)
	movb	$0, 8472(%rbp,%rax)
	leaq	-3616(%rdx), %rax
	.p2align 5
	.p2align 4
	.p2align 3
.L72:
	movups	%xmm0, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm2, -16(%rax)
	cmpq	%rax, %rsi
	jne	.L72
	imulq	$10872, %r12, %rax
	movl	$0, 9676(%rbp,%rax)
	movb	$0, 9680(%rbp,%rax)
	leaq	-2408(%rdx), %rax
	.p2align 5
	.p2align 4
	.p2align 3
.L73:
	movups	%xmm0, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm2, -16(%rax)
	cmpq	%rdi, %rax
	jne	.L73
	imulq	$10872, %r12, %rax
	movl	$0, 10884(%rbp,%rax)
	movb	$0, 10888(%rbp,%rax)
	leaq	-1200(%rdx), %rax
	.p2align 5
	.p2align 4
	.p2align 3
.L74:
	movups	%xmm0, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm2, -16(%rax)
	cmpq	%rax, %rdx
	jne	.L74
	addq	$1, %r12
	addq	$10872, %rdx
	addq	$10872, %rdi
	addq	$10872, %rsi
	addq	$10872, %rbx
	addq	$10872, %r11
	addq	$10872, %r10
	addq	$10872, %r9
	addq	$10872, %r8
	addq	$10872, %rcx
	cmpq	$11, %r12
	jne	.L75
	nop
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_types__Tbwg_stage_arrayBIP
	.def	bwg_types__Tbwg_stage_arrayBIP;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_types__Tbwg_stage_arrayBIP
bwg_types__Tbwg_stage_arrayBIP:
.LFB11:
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	orb	$0, -4096(%rsp)
	orb	$0, -8192(%rsp)
	orb	$0, -12288(%rsp)
	orb	$0, -12328(%rsp)
	subq	$40, %rsp
	.seh_stackalloc	40
	.seh_endprologue
	movq	8(%rcx), %rax
	movq	(%rcx), %rbx
	movl	(%rax), %edx
	movl	4(%rax), %eax
	cmpl	%eax, %edx
	jg	.L96
	subl	%edx, %eax
	imulq	$120812, %rax, %rax
	leaq	120812(%rbx,%rax), %rsi
	.p2align 4
	.p2align 3
.L98:
	movq	%rbx, %rcx
	addq	$120812, %rbx
	call	bwg_types__bwg_stageIP
	cmpq	%rsi, %rbx
	jne	.L98
.L96:
	nop
	addq	$40, %rsp
	popq	%rbx
	popq	%rsi
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_types__bwg_presetIP
	.def	bwg_types__bwg_presetIP;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_types__bwg_presetIP
bwg_types__bwg_presetIP:
.LFB12:
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	orb	$0, -4096(%rsp)
	orb	$0, -8192(%rsp)
	orb	$0, -12288(%rsp)
	orb	$0, -12344(%rsp)
	subq	$56, %rsp
	.seh_stackalloc	56
	movaps	%xmm6, 32(%rsp)
	.seh_savexmm	%xmm6, 32
	.seh_endprologue
	movl	$538976288, %eax
	movl	$4096, %r8d
	movl	$32, %edx
	movd	%eax, %xmm6
	pshufd	$0, %xmm6, %xmm6
	movl	$0, 256(%rcx)
	movq	%rcx, %rbx
	leaq	260(%rcx), %rcx
	movups	%xmm6, -36(%rcx)
	leaq	4632(%rbx), %rsi
	addq	$3024932, %rbx
	movups	%xmm6, -260(%rcx)
	movups	%xmm6, -244(%rcx)
	movups	%xmm6, -228(%rcx)
	movups	%xmm6, -212(%rcx)
	movups	%xmm6, -196(%rcx)
	movups	%xmm6, -180(%rcx)
	movups	%xmm6, -164(%rcx)
	movups	%xmm6, -148(%rcx)
	movups	%xmm6, -132(%rcx)
	movups	%xmm6, -116(%rcx)
	movups	%xmm6, -100(%rcx)
	movups	%xmm6, -84(%rcx)
	movups	%xmm6, -68(%rcx)
	movups	%xmm6, -52(%rcx)
	movups	%xmm6, -21(%rcx)
	call	memset
	movb	$0, -3020568(%rbx)
	movq	$0, -3020576(%rbx)
	movl	$1024, -3020564(%rbx)
	movl	$0, -3020304(%rbx)
	movups	%xmm6, -3020336(%rbx)
	movups	%xmm6, -3020560(%rbx)
	movups	%xmm6, -3020544(%rbx)
	movups	%xmm6, -3020528(%rbx)
	movups	%xmm6, -3020512(%rbx)
	movups	%xmm6, -3020496(%rbx)
	movups	%xmm6, -3020480(%rbx)
	movups	%xmm6, -3020464(%rbx)
	movups	%xmm6, -3020448(%rbx)
	movups	%xmm6, -3020432(%rbx)
	movups	%xmm6, -3020416(%rbx)
	movups	%xmm6, -3020400(%rbx)
	movups	%xmm6, -3020384(%rbx)
	movups	%xmm6, -3020368(%rbx)
	movups	%xmm6, -3020352(%rbx)
	movups	%xmm6, -3020321(%rbx)
	.p2align 4
	.p2align 3
.L101:
	movq	%rsi, %rcx
	addq	$120812, %rsi
	call	bwg_types__bwg_stageIP
	cmpq	%rbx, %rsi
	jne	.L101
	movaps	32(%rsp), %xmm6
	nop
	addq	$56, %rsp
	popq	%rbx
	popq	%rsi
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_types__bwg_headerIP
	.def	bwg_types__bwg_headerIP;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_types__bwg_headerIP
bwg_types__bwg_headerIP:
.LFB13:
	.seh_endprologue
	movabsq	$584115552256, %rax
	movb	$1, (%rcx)
	movq	%rax, 4(%rcx)
	movb	$0, 12(%rcx)
	nop
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_types__preset_catalog_itemIP
	.def	bwg_types__preset_catalog_itemIP;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_types__preset_catalog_itemIP
bwg_types__preset_catalog_itemIP:
.LFB14:
	.seh_endprologue
	movl	$538976288, %eax
	movd	%eax, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movl	$0, (%rcx)
	movups	%xmm0, 228(%rcx)
	movq	$0, 260(%rcx)
	movups	%xmm0, 4(%rcx)
	movups	%xmm0, 20(%rcx)
	movups	%xmm0, 36(%rcx)
	movups	%xmm0, 52(%rcx)
	movups	%xmm0, 68(%rcx)
	movups	%xmm0, 84(%rcx)
	movups	%xmm0, 100(%rcx)
	movups	%xmm0, 116(%rcx)
	movups	%xmm0, 132(%rcx)
	movups	%xmm0, 148(%rcx)
	movups	%xmm0, 164(%rcx)
	movups	%xmm0, 180(%rcx)
	movups	%xmm0, 196(%rcx)
	movups	%xmm0, 212(%rcx)
	movups	%xmm0, 243(%rcx)
	nop
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_types__Tcatalog_arrayBIP
	.def	bwg_types__Tcatalog_arrayBIP;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_types__Tcatalog_arrayBIP
bwg_types__Tcatalog_arrayBIP:
.LFB15:
	.seh_endprologue
	movq	8(%rcx), %r9
	movq	(%rcx), %r10
	movslq	(%r9), %r8
	cmpl	4(%r9), %r8d
	jg	.L105
	movl	$538976288, %edx
	leaq	4(%r10), %rax
	movq	%r8, %rcx
	movd	%edx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	.p2align 4
	.p2align 3
.L107:
	movq	%rcx, %rdx
	addq	$1, %rcx
	addq	$268, %rax
	subq	%r8, %rdx
	imulq	$268, %rdx, %rdx
	movl	$0, (%rdx,%r10)
	movups	%xmm0, -44(%rax)
	movups	%xmm0, -268(%rax)
	movups	%xmm0, -252(%rax)
	movups	%xmm0, -236(%rax)
	movups	%xmm0, -220(%rax)
	movups	%xmm0, -204(%rax)
	movups	%xmm0, -188(%rax)
	movups	%xmm0, -172(%rax)
	movups	%xmm0, -156(%rax)
	movups	%xmm0, -140(%rax)
	movups	%xmm0, -124(%rax)
	movups	%xmm0, -108(%rax)
	movups	%xmm0, -92(%rax)
	movups	%xmm0, -76(%rax)
	movups	%xmm0, -60(%rax)
	movups	%xmm0, -29(%rax)
	movl	$0, -12(%rax)
	movl	$0, 264(%rdx,%r10)
	leal	-1(%rcx), %edx
	cmpl	%edx, 4(%r9)
	jne	.L107
.L105:
	nop
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_types__preset_catalogIP
	.def	bwg_types__preset_catalogIP;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_types__preset_catalogIP
bwg_types__preset_catalogIP:
.LFB16:
	.seh_endprologue
	movl	$538976288, %r9d
	movl	$1, %edx
	movd	%r9d, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movl	$0, (%rcx)
	leaq	12(%rcx), %rax
	movb	$0, 4(%rcx)
	.p2align 4
	.p2align 3
.L110:
	leaq	-1(%rdx), %r8
	addq	$268, %rax
	imulq	$268, %r8, %r8
	movl	$0, 8(%rcx,%r8)
	imulq	$268, %rdx, %r8
	addq	$1, %rdx
	movups	%xmm0, -44(%rax)
	movups	%xmm0, -268(%rax)
	movups	%xmm0, -252(%rax)
	movups	%xmm0, -236(%rax)
	movups	%xmm0, -220(%rax)
	movups	%xmm0, -204(%rax)
	movups	%xmm0, -188(%rax)
	movups	%xmm0, -172(%rax)
	movups	%xmm0, -156(%rax)
	movups	%xmm0, -140(%rax)
	movups	%xmm0, -124(%rax)
	movups	%xmm0, -108(%rax)
	movups	%xmm0, -92(%rax)
	movups	%xmm0, -76(%rax)
	movups	%xmm0, -60(%rax)
	movups	%xmm0, -29(%rax)
	movl	$0, -12(%rax)
	movl	$0, 4(%rcx,%r8)
	cmpq	$257, %rdx
	jne	.L110
	nop
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_types__gnaural_entryIP
	.def	bwg_types__gnaural_entryIP;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_types__gnaural_entryIP
bwg_types__gnaural_entryIP:
.LFB17:
	.seh_endprologue
	pxor	%xmm0, %xmm0
	movq	$0, (%rcx)
	movq	$0, 8(%rcx)
	movups	%xmm0, 16(%rcx)
	nop
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_types__Tgnaural_entry_arrayBIP
	.def	bwg_types__Tgnaural_entry_arrayBIP;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_types__Tgnaural_entry_arrayBIP
bwg_types__Tgnaural_entry_arrayBIP:
.LFB18:
	.seh_endprologue
	movq	8(%rcx), %rax
	movq	(%rcx), %r9
	movl	(%rax), %ecx
	movl	4(%rax), %eax
	cmpl	%eax, %ecx
	jg	.L113
	movslq	%ecx, %r8
	leaq	8(%r9), %rdx
	pxor	%xmm0, %xmm0
	subl	%ecx, %eax
	leaq	1(%r8,%rax), %r10
	movq	%r8, %rax
	.p2align 6
	.p2align 4
	.p2align 3
.L115:
	movq	%rax, %rcx
	addq	$1, %rax
	addq	$32, %rdx
	subq	%r8, %rcx
	salq	$5, %rcx
	movq	$0, (%r9,%rcx)
	movq	$0, -32(%rdx)
	movups	%xmm0, -24(%rdx)
	cmpq	%r10, %rax
	jne	.L115
.L113:
	nop
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_types__gnaural_voiceIP
	.def	bwg_types__gnaural_voiceIP;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_types__gnaural_voiceIP
bwg_types__gnaural_voiceIP:
.LFB19:
	.seh_endprologue
	movl	$538976288, %eax
	movd	%eax, %xmm0
	movl	$1, %eax
	pshufd	$0, %xmm0, %xmm0
	movl	$0, (%rcx)
	leaq	280(%rcx), %rdx
	movb	$0, 4(%rcx)
	movq	$0, 264(%rcx)
	movups	%xmm0, 232(%rcx)
	movups	%xmm0, 8(%rcx)
	movups	%xmm0, 24(%rcx)
	movups	%xmm0, 40(%rcx)
	movups	%xmm0, 56(%rcx)
	movups	%xmm0, 72(%rcx)
	movups	%xmm0, 88(%rcx)
	movups	%xmm0, 104(%rcx)
	movups	%xmm0, 120(%rcx)
	movups	%xmm0, 136(%rcx)
	movups	%xmm0, 152(%rcx)
	movups	%xmm0, 168(%rcx)
	movups	%xmm0, 184(%rcx)
	movups	%xmm0, 200(%rcx)
	movups	%xmm0, 216(%rcx)
	movups	%xmm0, 247(%rcx)
	pxor	%xmm0, %xmm0
	.p2align 6
	.p2align 4
	.p2align 3
.L118:
	movq	%rax, %r8
	addq	$1, %rax
	addq	$32, %rdx
	salq	$5, %r8
	movq	$0, 240(%r8,%rcx)
	movq	$0, -32(%rdx)
	movups	%xmm0, -24(%rdx)
	cmpq	$2049, %rax
	jne	.L118
	nop
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_types__Tgnaural_voice_arrayBIP
	.def	bwg_types__Tgnaural_voice_arrayBIP;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_types__Tgnaural_voice_arrayBIP
bwg_types__Tgnaural_voice_arrayBIP:
.LFB20:
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	.seh_endprologue
	movq	8(%rcx), %rbx
	movq	(%rcx), %rsi
	movslq	(%rbx), %r11
	cmpl	4(%rbx), %r11d
	jg	.L120
	movl	$538976288, %ecx
	leaq	8(%rsi), %rax
	pxor	%xmm1, %xmm1
	movq	%r11, %r10
	movd	%ecx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	.p2align 4
	.p2align 3
.L123:
	movq	%r10, %rdx
	leaq	264(%rax), %r9
	leaq	272(%rax), %rcx
	subq	%r11, %rdx
	imulq	$65808, %rdx, %rdx
	movl	$0, (%rdx,%rsi)
	movb	$0, 4(%rdx,%rsi)
	movups	%xmm0, 224(%rax)
	movl	$0, 256(%rax)
	movups	%xmm0, (%rax)
	movups	%xmm0, 16(%rax)
	movups	%xmm0, 32(%rax)
	movups	%xmm0, 48(%rax)
	movups	%xmm0, 64(%rax)
	movups	%xmm0, 80(%rax)
	movups	%xmm0, 96(%rax)
	movups	%xmm0, 112(%rax)
	movups	%xmm0, 128(%rax)
	movups	%xmm0, 144(%rax)
	movups	%xmm0, 160(%rax)
	movups	%xmm0, 176(%rax)
	movups	%xmm0, 192(%rax)
	movups	%xmm0, 208(%rax)
	movups	%xmm0, 239(%rax)
	movl	$0, 268(%rdx,%rsi)
	movl	$1, %edx
	.p2align 6
	.p2align 4
	.p2align 3
.L122:
	movq	%rdx, %r8
	addq	$1, %rdx
	addq	$32, %rcx
	salq	$5, %r8
	movq	$0, -32(%r8,%r9)
	movq	$0, -32(%rcx)
	movups	%xmm1, -24(%rcx)
	cmpq	$2049, %rdx
	jne	.L122
	addq	$1, %r10
	addq	$65808, %rax
	leal	-1(%r10), %edx
	cmpl	%edx, 4(%rbx)
	jne	.L123
.L120:
	nop
	popq	%rbx
	popq	%rsi
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_types__gnaural_scheduleIP
	.def	bwg_types__gnaural_scheduleIP;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_types__gnaural_scheduleIP
bwg_types__gnaural_scheduleIP:
.LFB21:
	pushq	%rbx
	.seh_pushreg	%rbx
	orb	$0, -4096(%rsp)
	orb	$0, -8192(%rsp)
	orb	$0, -12288(%rsp)
	orb	$0, -12336(%rsp)
	subq	$48, %rsp
	.seh_stackalloc	48
	movaps	%xmm6, 32(%rsp)
	.seh_savexmm	%xmm6, 32
	.seh_endprologue
	movl	$538976288, %eax
	movl	$4096, %r8d
	movl	$32, %edx
	movd	%eax, %xmm6
	pshufd	$0, %xmm6, %xmm6
	movl	$0, 256(%rcx)
	movq	%rcx, %rbx
	leaq	260(%rcx), %rcx
	movups	%xmm6, -36(%rcx)
	movups	%xmm6, -260(%rcx)
	movups	%xmm6, -244(%rcx)
	movups	%xmm6, -228(%rcx)
	movups	%xmm6, -212(%rcx)
	movups	%xmm6, -196(%rcx)
	movups	%xmm6, -180(%rcx)
	movups	%xmm6, -164(%rcx)
	movups	%xmm6, -148(%rcx)
	movups	%xmm6, -132(%rcx)
	movups	%xmm6, -116(%rcx)
	movups	%xmm6, -100(%rcx)
	movups	%xmm6, -84(%rcx)
	movups	%xmm6, -68(%rcx)
	movups	%xmm6, -52(%rcx)
	movups	%xmm6, -21(%rcx)
	call	memset
	movb	$0, 4380(%rbx)
	movl	$1, %r10d
	movabsq	$4294967296, %rax
	movq	$0, 4356(%rbx)
	pxor	%xmm0, %xmm0
	movq	$0, 4372(%rbx)
	movq	%rax, 4364(%rbx)
	leaq	4392(%rbx), %rax
	.p2align 4
	.p2align 3
.L128:
	leaq	-1(%r10), %rdx
	leaq	264(%rax), %r9
	imulq	$65808, %rdx, %rdx
	leaq	272(%rax), %rcx
	movl	$0, 4384(%rbx,%rdx)
	movb	$0, 4388(%rbx,%rdx)
	imulq	$65808, %r10, %rdx
	movups	%xmm6, 224(%rax)
	movl	$0, 256(%rax)
	movups	%xmm6, (%rax)
	movups	%xmm6, 16(%rax)
	movups	%xmm6, 32(%rax)
	movups	%xmm6, 48(%rax)
	movups	%xmm6, 64(%rax)
	movups	%xmm6, 80(%rax)
	movups	%xmm6, 96(%rax)
	movups	%xmm6, 112(%rax)
	movups	%xmm6, 128(%rax)
	movups	%xmm6, 144(%rax)
	movups	%xmm6, 160(%rax)
	movups	%xmm6, 176(%rax)
	movups	%xmm6, 192(%rax)
	movups	%xmm6, 208(%rax)
	movups	%xmm6, 239(%rax)
	movl	$0, -61156(%rbx,%rdx)
	movl	$1, %edx
	.p2align 6
	.p2align 4
	.p2align 3
.L127:
	movq	%rdx, %r8
	addq	$1, %rdx
	addq	$32, %rcx
	salq	$5, %r8
	movq	$0, -32(%r8,%r9)
	movq	$0, -32(%rcx)
	movups	%xmm0, -24(%rcx)
	cmpq	$2049, %rdx
	jne	.L127
	addq	$1, %r10
	addq	$65808, %rax
	cmpq	$13, %r10
	jne	.L128
	movaps	32(%rsp), %xmm6
	nop
	addq	$48, %rsp
	popq	%rbx
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_types__parse_statusH
	.def	bwg_types__parse_statusH;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_types__parse_statusH
bwg_types__parse_statusH:
.LFB22:
	pushq	%r14
	.seh_pushreg	%r14
	pushq	%r13
	.seh_pushreg	%r13
	pushq	%r12
	.seh_pushreg	%r12
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	.seh_endprologue
	movl	$0, %eax
	leaq	parse_statusP.7(%rip), %r11
	movl	$2, %r10d
	leaq	parse_statusT1.6(%rip), %rsi
	leaq	parse_statusT2.5(%rip), %rbx
	movq	8(%rcx), %rdx
	movq	(%rcx), %rbp
	movslq	(%rdx), %rdi
	movl	4(%rdx), %edx
	movl	%edx, %r8d
	leal	-1(%rdi), %r9d
	subl	%edi, %r8d
	movslq	%r9d, %r9
	addl	$1, %r8d
	cmpl	%edx, %edi
	movl	$-1, %edx
	leal	1(%rdx), %r12d
	cmovg	%eax, %r8d
	xorl	%ecx, %ecx
	movl	(%r11,%r12,4), %edx
	cmpl	%edx, %r8d
	jl	.L133
.L137:
	addq	%r9, %rdx
	subq	%rdi, %rdx
	movzbl	0(%rbp,%rdx), %r13d
	movzbl	(%rsi,%r12), %edx
	imull	%r13d, %edx
	addl	%eax, %edx
	movslq	%edx, %rax
	movl	%edx, %r14d
	imulq	$1808407283, %rax, %rax
	sarl	$31, %r14d
	sarq	$35, %rax
	subl	%r14d, %eax
	leal	(%rax,%rax,8), %r14d
	leal	(%rax,%r14,2), %r14d
	movl	%edx, %eax
	movzbl	(%rbx,%r12), %edx
	subl	%r14d, %eax
	imull	%r13d, %edx
	addl	%ecx, %edx
	movslq	%edx, %rcx
	movl	%edx, %r12d
	imulq	$1808407283, %rcx, %rcx
	sarl	$31, %r12d
	sarq	$35, %rcx
	subl	%r12d, %ecx
	leal	(%rcx,%rcx,8), %r12d
	leal	(%rcx,%r12,2), %r12d
	movl	%edx, %ecx
	xorl	%edx, %edx
	subl	%r12d, %ecx
	cmpl	$1, %r10d
	je	.L133
	leal	1(%rdx), %r12d
	movl	$1, %r10d
	movl	(%r11,%r12,4), %edx
	cmpl	%edx, %r8d
	jge	.L137
.L133:
	leaq	parse_statusG.4(%rip), %r8
	movzbl	(%r8,%rcx), %edx
	addb	(%r8,%rax), %dl
	movl	%edx, %eax
	andl	$7, %eax
	nop
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_types__convert_statusH
	.def	bwg_types__convert_statusH;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_types__convert_statusH
bwg_types__convert_statusH:
.LFB23:
	pushq	%r14
	.seh_pushreg	%r14
	pushq	%r13
	.seh_pushreg	%r13
	pushq	%r12
	.seh_pushreg	%r12
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	.seh_endprologue
	movl	$0, %eax
	leaq	convert_statusP.3(%rip), %rbx
	movl	$2, %r11d
	movl	$3123612579, %r10d
	leaq	convert_statusT2.1(%rip), %rsi
	movq	8(%rcx), %rdx
	movq	(%rcx), %rbp
	movl	$-1, %ecx
	leal	1(%rcx), %r12d
	movslq	(%rdx), %rdi
	movl	4(%rdx), %edx
	movl	(%rbx,%r12,4), %ecx
	movl	%edx, %r8d
	leal	-1(%rdi), %r9d
	subl	%edi, %r8d
	movslq	%r9d, %r9
	addl	$1, %r8d
	cmpl	%edx, %edi
	cmovg	%eax, %r8d
	xorl	%edx, %edx
	cmpl	%ecx, %r8d
	jl	.L140
.L144:
	addq	%r9, %rcx
	subq	%rdi, %rcx
	movzbl	0(%rbp,%rcx), %r13d
	leal	(%rdx,%r13,2), %edx
	movq	%rdx, %rcx
	imulq	%r10, %rdx
	shrq	$35, %rdx
	leal	(%rdx,%rdx,4), %r14d
	leal	(%rdx,%r14,2), %r14d
	movl	%ecx, %edx
	movzbl	(%rsi,%r12), %ecx
	subl	%r14d, %edx
	imull	%r13d, %ecx
	addl	%ecx, %eax
	movq	%rax, %rcx
	imulq	%r10, %rax
	shrq	$35, %rax
	leal	(%rax,%rax,4), %r12d
	leal	(%rax,%r12,2), %r12d
	movl	%ecx, %eax
	xorl	%ecx, %ecx
	subl	%r12d, %eax
	cmpl	$1, %r11d
	je	.L140
	leal	1(%rcx), %r12d
	movl	$1, %r11d
	movl	(%rbx,%r12,4), %ecx
	cmpl	%ecx, %r8d
	jge	.L144
.L140:
	leaq	convert_statusG.0(%rip), %rcx
	movzbl	(%rcx,%rdx), %edx
	movzbl	(%rcx,%rax), %eax
	movl	$3435973837, %ecx
	addl	%edx, %eax
	movq	%rax, %rdx
	imulq	%rcx, %rax
	shrq	$34, %rax
	leal	(%rax,%rax,4), %ecx
	movl	%edx, %eax
	subl	%ecx, %eax
	nop
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	ret
	.seh_endproc
	.section .rdata,"dr"
.LC11:
	.ascii "bwg_types.ads"
	.space 1
	.text
	.align 2
	.p2align 4
	.globl	bwg_types__voice_kind_code
	.def	bwg_types__voice_kind_code;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_types__voice_kind_code
bwg_types__voice_kind_code:
.LFB24:
	orb	$0, -4096(%rsp)
	orb	$0, -8192(%rsp)
	orb	$0, -12288(%rsp)
	orb	$0, -12328(%rsp)
	subq	$40, %rsp
	.seh_stackalloc	40
	.seh_endprologue
	cmpb	$2, %cl
	ja	.L151
	xorl	%eax, %eax
	testb	%cl, %cl
	je	.L145
	xorl	%eax, %eax
	cmpb	$1, %cl
	setne	%al
	addl	$1, %eax
.L145:
	nop
	addq	$40, %rsp
	ret
.L151:
	movl	$191, %edx
	leaq	.LC11(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
	nop
	.seh_endproc
	.section .rdata,"dr"
	.align 16
convert_statusG.0:
	.byte	0
	.byte	0
	.byte	0
	.byte	1
	.byte	0
	.byte	0
	.byte	0
	.byte	4
	.byte	3
	.byte	3
	.byte	0
	.space 5
	.align 2
convert_statusT2.1:
	.byte	3
	.byte	9
	.align 8
convert_statusP.3:
	.long	9
	.long	12
	.align 16
parse_statusG.4:
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	5
	.byte	0
	.byte	1
	.byte	0
	.byte	6
	.byte	2
	.byte	0
	.byte	5
	.byte	0
	.byte	4
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	3
	.align 2
parse_statusT2.5:
	.byte	15
	.byte	12
	.align 2
parse_statusT1.6:
	.byte	12
	.byte	3
	.align 8
parse_statusP.7:
	.long	8
	.long	16
	.globl	bwg_types__convert_statusN
	.align 8
bwg_types__convert_statusN:
	.byte	1
	.byte	11
	.byte	28
	.byte	45
	.byte	66
	.byte	90
	.space 2
	.globl	bwg_types__convert_statusS
	.align 32
bwg_types__convert_statusS:
	.ascii "CONVERT_OKCONVERT_NO_STAGESCONVERT_NO_VOICESCONVERT_ZERO_DURATIONCONVERT_TOO_MANY_ENTRIES"
	.globl	bwg_types__parse_statusN
	.align 16
bwg_types__parse_statusN:
	.word	1
	.word	10
	.word	26
	.word	47
	.word	73
	.word	94
	.word	114
	.word	133
	.word	150
	.globl	bwg_types__parse_statusS
	.align 32
bwg_types__parse_statusS:
	.ascii "STATUS_OKSTATUS_TOO_SHORTSTATUS_INVALID_HEADERSTATUS_UNSUPPORTED_VERSIONSTATUS_CORRUPT_RECORDSTATUS_CORRUPT_CURVESTATUS_OUT_OF_RANGESTATUS_EMPTY_FILE"
	.globl	bwg_types__gnaural_voice_kindN
	.align 4
bwg_types__gnaural_voice_kindN:
	.byte	1
	.byte	15
	.byte	31
	.byte	47
	.globl	bwg_types__gnaural_voice_kindS
	.align 32
bwg_types__gnaural_voice_kindS:
	.ascii "VOICE_BINAURALVOICE_PINK_NOISEVOICE_AUDIO_FILE"
	.globl	bwg_types__shape_table
	.align 32
bwg_types__shape_table:
	.long	0
	.long	0
	.long	0
	.long	0
	.long	0
	.long	0
	.long	0
	.long	0
	.long	1
	.long	1
	.long	2
	.long	2
	.long	3
	.long	3
	.long	4
	.long	5
	.long	7
	.long	10
	.long	15
	.long	35
	.long	100
	.long	0
	.long	0
	.long	0
	.long	0
	.long	0
	.long	1
	.long	1
	.long	2
	.long	2
	.long	3
	.long	3
	.long	4
	.long	5
	.long	6
	.long	8
	.long	10
	.long	13
	.long	18
	.long	28
	.long	45
	.long	100
	.long	0
	.long	0
	.long	0
	.long	0
	.long	1
	.long	1
	.long	2
	.long	2
	.long	3
	.long	4
	.long	5
	.long	6
	.long	7
	.long	9
	.long	12
	.long	16
	.long	20
	.long	25
	.long	35
	.long	55
	.long	100
	.long	0
	.long	0
	.long	0
	.long	0
	.long	1
	.long	2
	.long	3
	.long	3
	.long	4
	.long	5
	.long	7
	.long	9
	.long	11
	.long	14
	.long	18
	.long	23
	.long	28
	.long	35
	.long	44
	.long	63
	.long	100
	.long	0
	.long	0
	.long	0
	.long	1
	.long	2
	.long	3
	.long	4
	.long	5
	.long	7
	.long	9
	.long	11
	.long	14
	.long	17
	.long	21
	.long	25
	.long	30
	.long	36
	.long	43
	.long	53
	.long	70
	.long	100
	.long	0
	.long	0
	.long	1
	.long	2
	.long	3
	.long	4
	.long	5
	.long	7
	.long	10
	.long	13
	.long	16
	.long	19
	.long	23
	.long	28
	.long	33
	.long	38
	.long	45
	.long	54
	.long	64
	.long	79
	.long	100
	.long	0
	.long	0
	.long	1
	.long	2
	.long	4
	.long	6
	.long	9
	.long	12
	.long	15
	.long	18
	.long	22
	.long	26
	.long	30
	.long	35
	.long	40
	.long	46
	.long	53
	.long	59
	.long	68
	.long	81
	.long	100
	.long	0
	.long	1
	.long	2
	.long	4
	.long	6
	.long	9
	.long	12
	.long	16
	.long	19
	.long	23
	.long	28
	.long	33
	.long	38
	.long	43
	.long	48
	.long	54
	.long	60
	.long	66
	.long	74
	.long	85
	.long	100
	.long	0
	.long	2
	.long	4
	.long	7
	.long	10
	.long	13
	.long	17
	.long	22
	.long	26
	.long	31
	.long	36
	.long	40
	.long	45
	.long	50
	.long	55
	.long	61
	.long	67
	.long	73
	.long	80
	.long	88
	.long	100
	.long	0
	.long	2
	.long	6
	.long	10
	.long	15
	.long	19
	.long	23
	.long	27
	.long	33
	.long	38
	.long	43
	.long	48
	.long	53
	.long	58
	.long	63
	.long	68
	.long	74
	.long	79
	.long	85
	.long	92
	.long	100
	.long	0
	.long	5
	.long	10
	.long	15
	.long	20
	.long	25
	.long	30
	.long	35
	.long	40
	.long	45
	.long	50
	.long	55
	.long	60
	.long	65
	.long	70
	.long	75
	.long	80
	.long	85
	.long	90
	.long	95
	.long	100
	.long	0
	.long	8
	.long	15
	.long	21
	.long	26
	.long	32
	.long	37
	.long	42
	.long	47
	.long	52
	.long	57
	.long	62
	.long	67
	.long	73
	.long	77
	.long	81
	.long	85
	.long	90
	.long	94
	.long	98
	.long	100
	.long	0
	.long	12
	.long	20
	.long	27
	.long	33
	.long	39
	.long	45
	.long	50
	.long	55
	.long	60
	.long	64
	.long	69
	.long	74
	.long	78
	.long	83
	.long	87
	.long	90
	.long	93
	.long	96
	.long	98
	.long	100
	.long	0
	.long	15
	.long	26
	.long	33
	.long	40
	.long	46
	.long	52
	.long	57
	.long	62
	.long	67
	.long	72
	.long	77
	.long	81
	.long	84
	.long	88
	.long	91
	.long	94
	.long	96
	.long	98
	.long	99
	.long	100
	.long	0
	.long	19
	.long	32
	.long	41
	.long	47
	.long	54
	.long	60
	.long	65
	.long	70
	.long	74
	.long	78
	.long	82
	.long	85
	.long	88
	.long	91
	.long	94
	.long	96
	.long	98
	.long	99
	.long	100
	.long	100
	.long	0
	.long	21
	.long	36
	.long	46
	.long	55
	.long	62
	.long	67
	.long	72
	.long	77
	.long	81
	.long	84
	.long	87
	.long	90
	.long	93
	.long	95
	.long	96
	.long	97
	.long	98
	.long	99
	.long	100
	.long	100
	.long	0
	.long	30
	.long	47
	.long	57
	.long	64
	.long	70
	.long	75
	.long	79
	.long	83
	.long	86
	.long	89
	.long	91
	.long	93
	.long	95
	.long	96
	.long	97
	.long	98
	.long	99
	.long	100
	.long	100
	.long	100
	.long	0
	.long	37
	.long	56
	.long	65
	.long	72
	.long	77
	.long	82
	.long	86
	.long	89
	.long	91
	.long	93
	.long	95
	.long	96
	.long	97
	.long	97
	.long	98
	.long	99
	.long	100
	.long	100
	.long	100
	.long	100
	.long	0
	.long	45
	.long	65
	.long	75
	.long	80
	.long	84
	.long	88
	.long	91
	.long	93
	.long	94
	.long	95
	.long	96
	.long	97
	.long	98
	.long	98
	.long	99
	.long	99
	.long	100
	.long	100
	.long	100
	.long	100
	.long	0
	.long	55
	.long	72
	.long	82
	.long	87
	.long	90
	.long	92
	.long	94
	.long	95
	.long	96
	.long	97
	.long	97
	.long	98
	.long	98
	.long	99
	.long	99
	.long	100
	.long	100
	.long	100
	.long	100
	.long	100
	.long	0
	.long	65
	.long	85
	.long	90
	.long	93
	.long	95
	.long	96
	.long	97
	.long	97
	.long	98
	.long	98
	.long	99
	.long	99
	.long	100
	.long	100
	.long	100
	.long	100
	.long	100
	.long	100
	.long	100
	.long	100
	.globl	bwg_types__bwg_versionN
	.align 4
bwg_types__bwg_versionN:
	.byte	1
	.byte	10
	.byte	19
	.space 1
	.globl	bwg_types__bwg_versionS
	.align 16
bwg_types__bwg_versionS:
	.ascii "VERSION_2VERSION_3"
	.globl	bwg_types__bg_id_wav
	.align 4
bwg_types__bg_id_wav:
	.long	1025
	.globl	bwg_types__bg_id_none
	.align 4
bwg_types__bg_id_none:
	.long	1024
	.globl	bwg_types_E
	.data
	.align 2
bwg_types_E:
	.space 2
	.section .rdata,"dr"
	.align 16
.LC7:
	.long	0
	.long	0
	.long	10
	.long	0
	.align 16
.LC8:
	.long	0
	.long	10
	.long	0
	.long	0
	.align 16
.LC9:
	.long	10
	.long	0
	.long	0
	.long	10
	.ident	"GCC: (GNAT-FSF-builds) 16.1.0"
	.def	memset;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Invalid_Data;	.scl	2;	.type	32;	.endef
