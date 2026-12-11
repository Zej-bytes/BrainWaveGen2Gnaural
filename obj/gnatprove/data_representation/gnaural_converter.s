	.file	"gnaural_converter.adb"
	.text
	.section .rdata,"dr"
	.align 8
.LC6:
	.ascii "failed precondition from gnaural_converter.adb:23"
.LC7:
	.ascii "gnaural_converter.adb"
	.space 1
	.align 8
.LC0:
	.long	1
	.long	49
	.text
	.align 2
	.p2align 4
	.def	gnaural_converter__copy_name_literal;	.scl	3;	.type	32;	.endef
	.seh_proc	gnaural_converter__copy_name_literal
gnaural_converter__copy_name_literal:
.LFB5:
	pushq	%rbx
	.seh_pushreg	%rbx
	orb	$0, -4096(%rsp)
	orb	$0, -8192(%rsp)
	orb	$0, -12288(%rsp)
	orb	$0, -12336(%rsp)
	subq	$48, %rsp
	.seh_stackalloc	48
	.seh_endprologue
	movq	8(%rcx), %r8
	movq	(%rcx), %r10
	movslq	(%r8), %rbx
	movslq	4(%r8), %r9
	leaq	254(%rbx), %r11
	movq	%rdx, %rcx
	movq	%r9, %rax
	cmpq	%r9, %r11
	jl	.L18
	cmpl	%r9d, %ebx
	jg	.L11
	addl	$1, %eax
	subl	%ebx, %eax
	cmpl	$255, %eax
	jg	.L19
.L3:
	movl	$538976288, %edx
	movl	%eax, 256(%rcx)
	movd	%edx, %xmm0
	pshufd	$0, %xmm0, %xmm0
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
	movl	(%r8), %edx
	movslq	4(%r8), %r9
	cmpl	%r9d, %edx
	jg	.L1
	movslq	%edx, %r11
	subq	%rbx, %r10
	subq	%r11, %rcx
	leaq	-1(%r11), %rax
	movq	%rcx, %r8
	.p2align 4
	.p2align 3
.L10:
	addq	$1, %rax
	movl	%eax, %ecx
	subl	%edx, %ecx
	jo	.L8
	cmpl	$2147483647, %ecx
	je	.L8
	cmpl	$254, %ecx
	ja	.L20
	movzbl	(%r10,%rax), %ecx
	movb	%cl, (%r8,%rax)
	cmpq	%rax, %r9
	jne	.L10
.L1:
	nop
	addq	$48, %rsp
	popq	%rbx
	ret
	.p2align 4,,10
	.p2align 3
.L11:
	xorl	%eax, %eax
	jmp	.L3
.L8:
	movl	$29, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L20:
	movl	$29, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L19:
	movl	$26, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L18:
	leaq	.LC6(%rip), %rax
	leaq	32(%rsp), %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC0(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
	nop
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC10:
	.ascii "Loop_Invariant failed at gnaural_converter.adb:120"
	.align 8
.LC1:
	.long	1
	.long	50
	.text
	.align 2
	.p2align 4
	.def	gnaural_converter__insert_sorted_unique;	.scl	3;	.type	32;	.endef
	.seh_proc	gnaural_converter__insert_sorted_unique
gnaural_converter__insert_sorted_unique:
.LFB9:
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	orb	$0, -4096(%rsp)
	orb	$0, -8192(%rsp)
	orb	$0, -12288(%rsp)
	orb	$0, -12360(%rsp)
	subq	$72, %rsp
	.seh_stackalloc	72
	.seh_endprologue
	movl	%edx, %r10d
	movq	%rcx, %rax
	testl	%r10d, %r10d
	jle	.L40
	leal	1(%r10), %r11d
	movl	$1, %edx
	movl	%r11d, %ebx
	jmp	.L24
	.p2align 4,,10
	.p2align 3
.L41:
	jle	.L26
	cmpl	$512, %edx
	je	.L35
	addl	$1, %edx
	cmpl	%r11d, %edx
	je	.L28
	addq	$4, %rcx
.L24:
	cmpl	(%rcx), %r8d
	jne	.L41
.L25:
	xorl	%eax, %eax
	movb	$0, 34(%rsp)
	movzbl	%r9b, %r9d
	movw	%ax, 32(%rsp)
	movl	32(%rsp), %eax
	salq	$32, %r9
	salq	$40, %rax
	orq	%r10, %rax
	orq	%r9, %rax
	nop
	addq	$72, %rsp
	popq	%rbx
	popq	%rsi
	ret
	.p2align 4,,10
	.p2align 3
.L40:
	addl	$1, %r10d
	movl	%r8d, (%rcx)
	cmpl	$512, %r10d
	jbe	.L25
	movl	$125, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
	.p2align 4,,10
	.p2align 3
.L26:
	cmpl	$511, %r10d
	jle	.L42
.L35:
	movl	$1, %r9d
	jmp	.L25
.L42:
	movl	%edx, %ebx
	.p2align 4
	.p2align 3
.L28:
	cmpl	%ebx, %r10d
	jl	.L29
	movl	%r10d, %edx
	movl	%r10d, %ecx
	leaq	-1(%rdx), %rsi
	subl	%ebx, %ecx
	subq	%rcx, %rsi
	.p2align 4
	.p2align 3
.L32:
	cmpl	%edx, %ebx
	jg	.L36
	cmpl	%edx, %r10d
	jl	.L36
	movl	-4(%rax,%rdx,4), %ecx
	movl	%ecx, (%rax,%rdx,4)
	subq	$1, %rdx
	cmpq	%rdx, %rsi
	jne	.L32
.L29:
	movl	%r8d, -4(%rax,%rbx,4)
	movl	%r11d, %r10d
	jmp	.L25
.L36:
	leaq	.LC10(%rip), %rax
	leaq	48(%rsp), %rcx
	movq	%rax, 48(%rsp)
	leaq	.LC1(%rip), %rax
	movq	%rax, 56(%rsp)
	call	system__assertions__raise_assert_failure
	nop
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC11:
	.ascii "Loop_Invariant failed at gnaural_converter.adb:139"
	.align 8
.LC12:
	.ascii "Loop_Invariant failed at gnaural_converter.adb:146"
	.text
	.align 2
	.p2align 4
	.def	gnaural_converter__collect_curve_breakpoints___wrapped_statements.3;	.scl	3;	.type	32;	.endef
	.seh_proc	gnaural_converter__collect_curve_breakpoints___wrapped_statements.3
gnaural_converter__collect_curve_breakpoints___wrapped_statements.3:
.LFB12:
	pushq	%r15
	.seh_pushreg	%r15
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
	orb	$0, -4096(%rsp)
	orb	$0, -8192(%rsp)
	orb	$0, -12288(%rsp)
	orb	$0, -12344(%rsp)
	subq	$56, %rsp
	.seh_stackalloc	56
	.seh_endprologue
	movq	8(%r10), %rax
	movl	(%rax), %edx
	movq	%r10, %rsi
	cmpl	$100, %edx
	ja	.L73
	testl	%edx, %edx
	je	.L43
	movl	16(%r10), %edi
	leal	1(%rdx), %r12d
	movl	$1, %ebx
	movl	%edi, %ebp
	jmp	.L46
	.p2align 4,,10
	.p2align 3
.L47:
	cmpl	%eax, %edi
	jg	.L69
	movq	8(%rsi), %rax
.L46:
	leaq	-3(%rbx,%rbx,2), %rdx
	movq	(%rsi), %rcx
	movzbl	20(%rsi), %r9d
	addq	$1, %rbx
	movl	12(%rax,%rdx,4), %r8d
	movl	%ebp, %edx
	call	gnaural_converter__insert_sorted_unique
	movq	%rax, %rdx
	movl	%eax, 16(%rsi)
	movl	%eax, %ebp
	shrq	$32, %rdx
	movb	%dl, 20(%rsi)
	cmpq	%r12, %rbx
	jne	.L47
	movq	8(%rsi), %rax
	movl	(%rax), %r12d
	cmpl	$1, %r12d
	jle	.L43
	movl	$1, %ebx
	jmp	.L48
	.p2align 4,,10
	.p2align 3
.L50:
	cmpq	%r12, %rbx
	je	.L43
.L76:
	cmpl	16(%rsi), %ebp
	jg	.L56
	movq	8(%rsi), %rax
.L48:
	cmpq	$99, %rbx
	ja	.L74
.L49:
	leaq	-3(%rbx,%rbx,2), %rdx
	addq	$1, %rbx
	leaq	(%rax,%rdx,4), %rdx
	leaq	-3(%rbx,%rbx,2), %rcx
	leaq	(%rax,%rcx,4), %rcx
	cmpl	$10, 16(%rdx)
	movl	12(%rdx), %edi
	movl	12(%rcx), %r13d
	setne	%al
	movl	8(%rcx), %ecx
	cmpl	%ecx, 8(%rdx)
	setne	%dl
	andl	%edx, %eax
	cmpl	%r13d, %edi
	setl	%dl
	testb	%dl, %al
	je	.L50
	movl	%r13d, %r15d
	subl	%edi, %r15d
	cmpl	$39, %r15d
	jle	.L50
	xorl	%r14d, %r14d
.L55:
	leal	1(%r14), %eax
	movq	%rax, %r14
	imulq	%r15, %rax
	movslq	%eax, %rdx
	cmpq	%rdx, %rax
	jne	.L70
	imulq	$1717986919, %rax, %r8
	sarl	$31, %eax
	sarq	$33, %r8
	subl	%eax, %r8d
	addl	%edi, %r8d
	cmpl	%r13d, %r8d
	setl	%dl
	cmpl	%edi, %r8d
	setg	%al
	testb	%al, %dl
	jne	.L75
.L53:
	cmpl	$4, %r14d
	jne	.L55
	cmpq	%r12, %rbx
	jne	.L76
.L43:
	nop
	addq	$56, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
	.p2align 4,,10
	.p2align 3
.L75:
	cmpl	$10000, %r8d
	ja	.L77
	movl	16(%rsi), %edx
	movq	(%rsi), %rcx
	movzbl	20(%rsi), %r9d
	call	gnaural_converter__insert_sorted_unique
	movl	%eax, 16(%rsi)
	shrq	$32, %rax
	movb	%al, 20(%rsi)
	jmp	.L53
.L74:
	cmpl	$100, (%rax)
	jle	.L49
	movl	$149, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
	.p2align 4,,10
	.p2align 3
.L56:
	leaq	.LC12(%rip), %rax
.L72:
	movq	%rax, 32(%rsp)
	leaq	32(%rsp), %rcx
	leaq	.LC1(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
.L69:
	leaq	.LC11(%rip), %rax
	jmp	.L72
.L70:
	movl	$159, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L77:
	movl	$162, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L73:
	movl	$138, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
	nop
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC13:
	.ascii "failed precondition from gnaural_converter.adb:221"
	.text
	.align 2
	.p2align 4
	.def	gnaural_converter__sample_voice_at.isra.0;	.scl	3;	.type	32;	.endef
	.seh_proc	gnaural_converter__sample_voice_at.isra.0
gnaural_converter__sample_voice_at.isra.0:
.LFB41:
	pushq	%r15
	.seh_pushreg	%r15
	pushq	%r14
	.seh_pushreg	%r14
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	orb	$0, -4096(%rsp)
	orb	$0, -8192(%rsp)
	orb	$0, -12288(%rsp)
	orb	$0, -12360(%rsp)
	subq	$72, %rsp
	.seh_stackalloc	72
	.seh_endprologue
	movq	%rcx, %rbx
	movq	%rdx, %rdi
	cmpl	$12, 168(%rsp)
	jg	.L89
	cmpb	$2, %r8b
	ja	.L90
	movl	168(%rsp), %esi
	testb	%r8b, %r8b
	je	.L81
	cmpb	$1, %r8b
	jne	.L91
	leaq	2428(%rdx), %rcx
	movl	160(%rsp), %edx
	call	bwg_curve_math__eval_curve
	leaq	3636(%rdi), %rcx
	cltq
	cqto
	idivq	%rsi
	movq	%rax, %rbp
.L88:
	movl	160(%rsp), %edx
	xorl	%edi, %edi
	call	bwg_curve_math__eval_curve
	movq	%rbp, %rcx
	cltq
	cqto
	idivq	%rsi
	movq	%rax, %rsi
	call	bwg_curve_math__clamp_volume
	movq	%rsi, %rcx
	movl	%eax, %ebp
	call	bwg_curve_math__clamp_volume
	movl	%eax, %esi
	xorl	%eax, %eax
.L84:
	movq	%rax, 8(%rbx)
	movq	%rbx, %rax
	movl	%ebp, (%rbx)
	movl	%esi, 4(%rbx)
	movq	%rdi, 16(%rbx)
	nop
	addq	$72, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r14
	popq	%r15
	ret
	.p2align 4,,10
	.p2align 3
.L91:
	leaq	12(%rdx), %rcx
	movl	160(%rsp), %edx
	call	bwg_curve_math__eval_curve
	leaq	1220(%rdi), %rcx
	cltq
	cqto
	idivq	%rsi
	movq	%rax, %rbp
	jmp	.L88
	.p2align 4,,10
	.p2align 3
.L81:
	cmpl	%r9d, (%rdx)
	jl	.L86
	movslq	%r9d, %r9
	imulq	$10872, %r9, %r9
	leaq	4844(%rdx,%r9), %rcx
	movl	160(%rsp), %edx
	movq	%r9, 40(%rsp)
	call	bwg_curve_math__eval_curve
	movq	40(%rsp), %r9
	cltq
	cqto
	leaq	6052(%rdi,%r9), %rcx
	idivq	%rsi
	movl	160(%rsp), %edx
	movq	%rax, %rbp
	call	bwg_curve_math__eval_curve
	movq	%rbp, %rcx
	cltq
	cqto
	idivq	%rsi
	movq	%rax, %rsi
	call	bwg_curve_math__clamp_volume
	movq	%rsi, %rcx
	movl	%eax, %ebp
	call	bwg_curve_math__clamp_volume
	movq	40(%rsp), %r9
	movl	%eax, %esi
	leaq	2428(%rdi,%r9), %rcx
	cmpb	$0, 2432(%rdi,%r9)
	je	.L85
	movl	160(%rsp), %edx
	call	bwg_curve_math__eval_curve
	movq	40(%rsp), %r9
	movl	160(%rsp), %edx
	cltq
	leaq	(%rax,%rax,4), %rcx
	leaq	(%rcx,%rcx), %r14
	leaq	3636(%rdi,%r9), %rcx
	call	bwg_curve_math__eval_curve
	cltq
	leaq	(%rax,%rax,4), %rdx
	addq	%rdx, %rdx
	leaq	(%r14,%rdx), %rcx
	movq	%rdx, 40(%rsp)
	sarq	%rcx
	call	bwg_curve_math__clamp_base_freq
	subq	40(%rsp), %r14
	movq	%r14, %rcx
	movq	%rax, %rdi
	call	bwg_curve_math__clamp_beat_freq
	jmp	.L84
	.p2align 4,,10
	.p2align 3
.L86:
	movl	$200000, %edi
	xorl	%eax, %eax
	xorl	%esi, %esi
	xorl	%ebp, %ebp
	jmp	.L84
	.p2align 4,,10
	.p2align 3
.L85:
	movl	160(%rsp), %edx
	movq	%r9, 40(%rsp)
	call	bwg_curve_math__eval_curve
	movq	40(%rsp), %r9
	movl	160(%rsp), %edx
	movl	%eax, %r14d
	leaq	1220(%rdi,%r9), %rcx
	call	bwg_curve_math__eval_curve
	movl	%eax, %r15d
	movslq	%r14d, %rax
	leaq	(%rax,%rax,4), %rcx
	addq	%rcx, %rcx
	call	bwg_curve_math__clamp_base_freq
	movslq	%r15d, %rcx
	movq	%rax, %rdi
	call	bwg_curve_math__clamp_beat_freq
	jmp	.L84
.L89:
	leaq	.LC13(%rip), %rax
	leaq	48(%rsp), %rcx
	movq	%rax, 48(%rsp)
	leaq	.LC1(%rip), %rax
	movq	%rax, 56(%rsp)
	call	system__assertions__raise_assert_failure
.L90:
	movl	$225, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
	nop
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC14:
	.ascii "failed postcondition from gnaural_converter.adb:290"
	.align 8
.LC15:
	.ascii "Loop_Invariant failed at gnaural_converter.adb:342"
	.align 8
.LC16:
	.ascii "Loop_Invariant failed at gnaural_converter.adb:377"
	.align 8
.LC17:
	.ascii "Loop_Invariant failed at gnaural_converter.adb:432"
	.align 8
.LC18:
	.ascii "Loop_Invariant failed at gnaural_converter.adb:463"
	.align 8
.LC19:
	.ascii "Loop_Invariant failed at gnaural_converter.adb:465"
.LC20:
	.ascii "BWGen Voice 10"
.LC21:
	.ascii "BWGen Background Noise"
	.align 8
.LC22:
	.ascii "Loop_Invariant failed at gnaural_converter.adb:486"
	.align 8
.LC23:
	.ascii "failed postcondition from gnaural_converter.adb:134"
	.align 8
.LC24:
	.ascii "Loop_Invariant failed at gnaural_converter.adb:512"
	.align 8
.LC2:
	.long	1
	.long	22
	.align 8
.LC5:
	.long	1
	.long	13
	.align 8
.LC4:
	.long	1
	.long	14
	.align 8
.LC3:
	.long	1
	.long	51
	.text
	.align 2
	.p2align 4
	.def	gnaural_converter__convert_preset___wrapped_statements.0;	.scl	3;	.type	32;	.endef
	.seh_proc	gnaural_converter__convert_preset___wrapped_statements.0
gnaural_converter__convert_preset___wrapped_statements.0:
.LFB18:
	pushq	%r15
	.seh_pushreg	%r15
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
	orb	$0, -4096(%rsp)
	orb	$0, -8192(%rsp)
	orb	$0, -12288(%rsp)
	orb	$0, -15016(%rsp)
	subq	$2728, %rsp
	.seh_stackalloc	2728
	movaps	%xmm6, 2704(%rsp)
	.seh_savexmm	%xmm6, 2704
	.seh_endprologue
	xorl	%ecx, %ecx
	movl	$4096, %r8d
	movl	$32, %edx
	movq	8(%r10), %rax
	movq	(%r10), %rbx
	movl	4360(%rax), %eax
	movl	%eax, 156(%rsp)
	movl	$538976288, %eax
	movq	%r10, %r14
	movd	%eax, %xmm6
	movb	$0, 576(%rsp)
	pshufd	$0, %xmm6, %xmm6
	movl	$1, 580(%rsp)
	movb	$0, 584(%rsp)
	movl	$1, 588(%rsp)
	movb	$0, 592(%rsp)
	movl	$1, 596(%rsp)
	movb	$0, 600(%rsp)
	movl	$1, 604(%rsp)
	movb	$0, 608(%rsp)
	movl	$1, 612(%rsp)
	movb	$0, 616(%rsp)
	movl	$1, 620(%rsp)
	movb	$0, 624(%rsp)
	movl	$1, 628(%rsp)
	movb	$0, 632(%rsp)
	movl	$1, 636(%rsp)
	movb	$0, 640(%rsp)
	movl	$1, 644(%rsp)
	movb	$0, 648(%rsp)
	movl	$1, 652(%rsp)
	movw	%cx, 232(%rsp)
	leaq	260(%rbx), %rcx
	movb	$0, 560(%rsp)
	movl	$1, 564(%rsp)
	movb	$0, 568(%rsp)
	movl	$1, 572(%rsp)
	movq	$0, 224(%rsp)
	movups	%xmm6, 16(%rbx)
	movups	%xmm6, (%rbx)
	movups	%xmm6, 32(%rbx)
	movl	$0, 256(%rbx)
	movups	%xmm6, 224(%rbx)
	movups	%xmm6, 48(%rbx)
	movups	%xmm6, 64(%rbx)
	movups	%xmm6, 80(%rbx)
	movups	%xmm6, 96(%rbx)
	movups	%xmm6, 112(%rbx)
	movups	%xmm6, 128(%rbx)
	movups	%xmm6, 144(%rbx)
	movups	%xmm6, 160(%rbx)
	movups	%xmm6, 176(%rbx)
	movups	%xmm6, 192(%rbx)
	movups	%xmm6, 208(%rbx)
	movups	%xmm6, 239(%rbx)
	call	memset
	movb	$0, 4380(%rbx)
	leaq	4392(%rbx), %r9
	movabsq	$4294967296, %rax
	movq	$0, 4356(%rbx)
	movl	$1, %r10d
	pxor	%xmm0, %xmm0
	movq	%rax, 4364(%rbx)
	movq	$0, 4372(%rbx)
.L94:
	imulq	$65808, %r10, %rax
	leaq	-1(%r10), %r8
	imulq	$65808, %r8, %r8
	leaq	272(%r9), %rdx
	movl	$0, -61424(%rbx,%rax)
	movb	$0, -61420(%rbx,%rax)
	movl	$1, %eax
	movq	$0, 256(%r9)
	movups	%xmm6, 224(%r9)
	movups	%xmm6, (%r9)
	movups	%xmm6, 16(%r9)
	movups	%xmm6, 32(%r9)
	movups	%xmm6, 48(%r9)
	movups	%xmm6, 64(%r9)
	movups	%xmm6, 80(%r9)
	movups	%xmm6, 96(%r9)
	movups	%xmm6, 112(%r9)
	movups	%xmm6, 128(%r9)
	movups	%xmm6, 144(%r9)
	movups	%xmm6, 160(%r9)
	movups	%xmm6, 176(%r9)
	movups	%xmm6, 192(%r9)
	movups	%xmm6, 208(%r9)
	movups	%xmm6, 239(%r9)
	.p2align 6
	.p2align 4
	.p2align 3
.L93:
	movq	%rax, %rcx
	addq	$1, %rax
	addq	$32, %rdx
	salq	$5, %rcx
	addq	%r8, %rcx
	movq	$0, 4624(%rbx,%rcx)
	movq	$0, -32(%rdx)
	movups	%xmm0, -24(%rdx)
	cmpq	$2049, %rax
	jne	.L93
	addq	$1, %r10
	addq	$65808, %r9
	cmpq	$13, %r10
	jne	.L94
	movzbl	4380(%rbx), %r15d
	testb	%r15b, %r15b
	jne	.L264
	movq	8(%r14), %rcx
	movl	4360(%rcx), %r8d
	testl	%r8d, %r8d
	je	.L265
	cmpl	$25, %r8d
	ja	.L98
	leal	1(%r8), %eax
	movb	$0, 71(%rsp)
	movl	$4644, %edi
	xorl	%ebp, %ebp
	movq	%rax, 56(%rsp)
	movl	$1, %esi
	movb	$0, 72(%rsp)
	jmp	.L99
	.p2align 4,,10
	.p2align 3
.L109:
	addq	$1, %rsi
	cmpq	%rsi, 56(%rsp)
	je	.L110
.L271:
	movq	8(%r14), %rcx
	addq	$120812, %rdi
	movl	4360(%rcx), %r8d
.L99:
	cmpl	%esi, %r8d
	jl	.L266
	imulq	$120812, %rsi, %rax
	movl	-116180(%rcx,%rax), %eax
	cmpl	$10, %eax
	ja	.L267
	cmpl	%eax, %ebp
	cmovl	%eax, %ebp
	testl	%eax, %eax
	jne	.L268
.L102:
	leaq	2416(%rcx,%rdi), %rcx
	call	bwg_curve_math__curve_has_nonzero
	testb	%al, %al
	je	.L269
	movb	$1, 71(%rsp)
.L106:
	movq	8(%r14), %rax
	cmpl	$1025, 4368(%rax)
	jne	.L109
	movl	4628(%rax), %edx
	testl	%edx, %edx
	jle	.L109
	leaq	(%rax,%rdi), %rcx
	call	bwg_curve_math__curve_has_nonzero
	testb	%al, %al
	je	.L270
	movb	$1, 72(%rsp)
	addq	$1, %rsi
	cmpq	%rsi, 56(%rsp)
	jne	.L271
.L110:
	movzbl	71(%rsp), %r10d
	movzbl	72(%rsp), %edx
	testl	%ebp, %ebp
	je	.L272
	leaq	224(%rsp), %r8
	movl	$1, %ecx
	xorl	%esi, %esi
	jmp	.L113
	.p2align 4,,10
	.p2align 3
.L116:
	addl	$1, %ecx
	addq	$1, %r8
	cmpl	%ecx, %esi
	jge	.L273
.L113:
	cmpb	$0, (%r8)
	je	.L114
	addl	$1, %esi
	cmpl	$12, %esi
	jg	.L274
	movl	%esi, %eax
	subq	$1, %rax
	movq	$0, 560(%rsp,%rax,8)
	movl	%ecx, 564(%rsp,%rax,8)
.L114:
	cmpl	%ecx, %ebp
	jne	.L116
	movl	%r10d, %ecx
	xorl	$1, %r15d
	xorl	$1, %ecx
	testb	%cl, %r15b
	jne	.L275
	cmpl	$11, %esi
	movl	%edx, %eax
	setle	%cl
	andl	%ecx, %eax
	testb	%cl, %r10b
	je	.L121
.L120:
	movabsq	$4294967297, %rdi
	leal	1(%rsi), %eax
	cmpl	$12, %eax
	movq	%rdi, 552(%rsp,%rax,8)
	movq	%rax, %rsi
	setne	%al
	testb	%dl, %al
	je	.L119
.L122:
	movabsq	$4294967298, %rdi
	leal	1(%rsi), %eax
	movq	%rdi, 552(%rsp,%rax,8)
	movq	%rax, %rsi
.L119:
	movq	(%r14), %rbx
	movq	8(%r14), %rdi
	movl	$1, %eax
	movl	$260, %r8d
	cmpb	$0, 16(%r14)
	cmovne	%esi, %eax
	movq	%rdi, %rdx
	movq	%rbx, %rcx
	movl	%eax, 152(%rsp)
	call	memcpy
	leaq	260(%rbx), %rcx
	leaq	260(%rdi), %rdx
	movl	$4100, %r8d
	call	memcpy
	movl	%esi, 4372(%rbx)
	cmpl	$1, 156(%rsp)
	je	.L276
	movl	$1, 4368(%rbx)
	movl	4360(%rdi), %ebp
	cmpl	$25, %ebp
	ja	.L277
	testl	%ebp, %ebp
	je	.L127
	movl	$1, %r10d
	xorl	%r9d, %r9d
	movabsq	$86400000000, %r11
.L132:
	imulq	$120812, %r10, %rdx
	movl	$100000000, %ecx
	addq	%rdi, %rdx
	movl	-116176(%rdx), %eax
	cmpl	%ecx, %eax
	cmovbe	%eax, %ecx
	movl	-116172(%rdx), %eax
	imulq	$600, %rcx, %rcx
	testl	%eax, %eax
	je	.L133
	movl	$200, %edx
	cmpl	%edx, %eax
	cmova	%edx, %eax
	movl	%eax, %r8d
	movq	%r11, %rax
	cqto
	idivq	%r8
	cmpq	%rcx, %rax
	jge	.L134
	testq	%r9, %r9
	je	.L258
	cmpq	%r10, %rbp
	je	.L278
.L202:
	movabsq	$86400000000, %r9
	addq	$1, %r10
	jmp	.L132
.L269:
	leaq	3624(%rdi), %rcx
	addq	8(%r14), %rcx
	call	bwg_curve_math__curve_has_nonzero
	orb	%al, 71(%rsp)
	jmp	.L106
.L268:
	leaq	224(%rsp), %r13
	leaq	16912(%rdi), %r12
	leaq	(%rax,%r13), %rbx
	jmp	.L105
	.p2align 4,,10
	.p2align 3
.L103:
	movb	$1, 0(%r13)
	movl	$1, %r15d
.L104:
	addq	$1, %r13
	movq	8(%r14), %rcx
	addq	$10872, %r12
	cmpq	%r13, %rbx
	je	.L102
.L105:
	leaq	-1208(%rcx,%r12), %rcx
	call	bwg_curve_math__curve_has_nonzero
	testb	%al, %al
	jne	.L103
	movq	8(%r14), %rcx
	addq	%r12, %rcx
	call	bwg_curve_math__curve_has_nonzero
	testb	%al, %al
	je	.L104
	jmp	.L103
.L270:
	movq	8(%r14), %rax
	leaq	1208(%rax,%rdi), %rcx
	call	bwg_curve_math__curve_has_nonzero
	orb	%al, 72(%rsp)
	jmp	.L109
.L272:
	movl	%r10d, %ecx
	xorl	$1, %r15d
	xorl	$1, %ecx
	testb	%cl, %r15b
	je	.L199
.L260:
	xorl	%esi, %esi
	testb	%dl, %dl
	jne	.L122
.L200:
	movb	$2, 17(%r14)
	jmp	.L92
.L265:
	movb	$1, 17(%r14)
.L92:
	movaps	2704(%rsp), %xmm6
	nop
	addq	$2728, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
.L275:
	testb	%dl, %dl
	jne	.L118
	movabsq	$4294967296, %rax
	movl	$1, %esi
	movq	%rax, 560(%rsp)
	jmp	.L119
.L199:
	xorl	%esi, %esi
	testb	%r10b, %r10b
	jne	.L120
	jmp	.L260
	.p2align 4,,10
	.p2align 3
.L258:
	cmpq	%r10, %rbp
	jne	.L202
	movabsq	$86400000000, %r9
.L140:
	movq	%r9, 4360(%rbx)
	movl	$0, 4376(%rbx)
	cmpl	$12, %esi
	jg	.L279
	movq	$4392, 136(%rsp)
	leal	-1(%rsi), %eax
	xorl	%r15d, %r15d
	movq	%rax, 176(%rsp)
	xorl	%eax, %eax
.L145:
	movl	%r15d, %edx
	sall	$11, %edx
	cmpl	%eax, %edx
	jl	.L280
	movq	8(%r14), %rsi
	movl	4360(%rsi), %r12d
	leal	-1(%r12), %eax
	cmpl	$24, %eax
	ja	.L281
	movl	564(%rsp,%r15,8), %eax
	leaq	1(%r15), %rdi
	movzbl	560(%rsp,%r15,8), %edx
	movl	%eax, 56(%rsp)
	imulq	$65808, %rdi, %rax
	movb	%dl, 71(%rsp)
	addq	%rbx, %rax
	movl	%r15d, -61424(%rax)
	cmpb	$2, %dl
	ja	.L282
	movzbl	71(%rsp), %edx
	testb	%dl, %dl
	je	.L149
	cmpb	$1, %dl
	je	.L150
	movb	$2, -61420(%rax)
	leaq	-61416(%rax), %rcx
	leaq	4372(%rsi), %rdx
	movl	$260, %r8d
	call	memcpy
	movl	%r12d, %eax
.L154:
	movslq	56(%rsp), %rbx
	movq	%rdi, 184(%rsp)
	xorl	%r13d, %r13d
	movq	$120812, 96(%rsp)
	imulq	$10872, %rbx, %rdx
	movq	%rbx, 168(%rsp)
	movq	$1, 80(%rsp)
	movq	%r15, 192(%rsp)
	leaq	10684(%rdx), %rbx
	leaq	-1(%rdi), %rdx
	movl	%r12d, 204(%rsp)
	movq	%rbx, 72(%rsp)
	movslq	%eax, %rbx
	movq	%rbx, 160(%rsp)
	imulq	$65808, %rdx, %rbx
	movq	%rbx, 128(%rsp)
	jmp	.L157
.L162:
	movq	80(%rsp), %rax
	cmpq	%rax, 160(%rsp)
	je	.L189
	movq	8(%r14), %rsi
	addq	$1, %rax
	addq	$120812, 96(%rsp)
	addq	$120812, 72(%rsp)
	movq	%rax, 80(%rsp)
	movl	4360(%rsi), %eax
.L157:
	cmpl	80(%rsp), %eax
	jl	.L283
	imulq	$120812, 80(%rsp), %rax
	movl	$1, %ecx
	movl	%ecx, 88(%rsp)
	addq	%rsi, %rax
	movl	-116176(%rax), %edi
	cmpl	$1, 156(%rsp)
	je	.L160
	movl	-116172(%rax), %edx
	movl	$200, %eax
	cmpl	%eax, %edx
	cmovbe	%edx, %eax
	testl	%edx, %edx
	cmovne	%eax, %ecx
	movl	%ecx, 88(%rsp)
.L160:
	testl	%edi, %edi
	je	.L162
	movq	(%r14), %rax
	leaq	656(%rsp), %rbp
	movl	$2048, %r8d
	xorl	%edx, %edx
	movq	%rbp, %rcx
	movzbl	4380(%rax), %r15d
	call	memset
	xorl	%r8d, %r8d
	xorl	%edx, %edx
	movq	%rbp, %rcx
	movzbl	%r15b, %r9d
	call	gnaural_converter__insert_sorted_unique
	movq	%rbp, %rcx
	movl	$10000, %r8d
	movl	%eax, %edx
	shrq	$32, %rax
	movzbl	%al, %r9d
	call	gnaural_converter__insert_sorted_unique
	movzbl	71(%rsp), %ebx
	movq	%rax, %rcx
	movq	%rax, %r15
	shrq	$32, %rcx
	movl	%ecx, %edx
	testb	%bl, %bl
	je	.L163
	cmpb	$1, %bl
	je	.L164
	leaq	2800(%rsp), %rax
	leaq	528(%rsp), %r10
	movq	%rbp, 528(%rsp)
	movq	%rax, 552(%rsp)
	movq	96(%rsp), %rax
	movl	%r15d, 544(%rsp)
	leaq	-116168(%rsi,%rax), %rax
	movb	%cl, 548(%rsp)
	movq	%rax, 536(%rsp)
	call	gnaural_converter__collect_curve_breakpoints___wrapped_statements.3
	movl	544(%rsp), %r12d
	cmpl	%r12d, %r15d
	jg	.L263
	leaq	2800(%rsp), %rax
	leaq	496(%rsp), %r10
	movq	%rbp, 496(%rsp)
	movq	%rax, 520(%rsp)
	movq	96(%rsp), %rax
	movl	%r12d, 512(%rsp)
	leaq	-114960(%rsi,%rax), %rax
	movq	%rax, 504(%rsp)
	movzbl	548(%rsp), %eax
	movb	%al, 516(%rsp)
	call	gnaural_converter__collect_curve_breakpoints___wrapped_statements.3
	movl	512(%rsp), %eax
	cmpl	%r12d, %eax
	jl	.L263
	movzbl	516(%rsp), %edx
.L166:
	movq	(%r14), %rcx
	movb	%dl, 4380(%rcx)
	cmpl	$1, %eax
	jle	.L212
	movl	$100000000, %edx
	movq	96(%rsp), %rsi
	leal	-1(%rax), %r15d
	cmpl	%edx, %edi
	cmova	%edx, %edi
	subq	$116180, %rsi
	xorl	%r12d, %r12d
	movq	%rsi, 104(%rsp)
	imulq	$600, %rdi, %rdi
.L198:
	movzbl	71(%rsp), %eax
	xorl	%r9d, %r9d
	movl	$1, %esi
	movl	%eax, 200(%rsp)
	jmp	.L178
	.p2align 4,,10
	.p2align 3
.L180:
	movabsq	$3777893186295716171, %rax
	movslq	0(%rbp,%rsi,4), %rcx
	imulq	%rdi, %rcx
	imulq	%rcx
	sarq	$63, %rcx
	sarq	$11, %rdx
	movq	%rdx, %rbx
	subq	%rcx, %rbx
	cmpq	%r9, %rbx
	jle	.L184
	cmpl	$2047, %r13d
	je	.L182
	movq	%rbx, %rax
	movq	104(%rsp), %rdx
	addq	8(%r14), %rdx
	movl	%r8d, 32(%rsp)
	subq	%r9, %rax
	movl	200(%rsp), %r8d
	movl	56(%rsp), %r9d
	leaq	240(%rsp), %rcx
	movq	%rax, 144(%rsp)
	movl	152(%rsp), %eax
	movl	%eax, 40(%rsp)
	call	gnaural_converter__sample_voice_at.isra.0
	movq	144(%rsp), %rax
	movabsq	$86400000000, %rdx
	movq	240(%rsp), %r9
	movdqu	248(%rsp), %xmm0
	cmpq	%rdx, %rax
	jg	.L284
	leal	1(%r13), %edx
	movq	128(%rsp), %r11
	movq	(%r14), %r8
	movq	%rdx, %rcx
	movq	%rdx, %r13
	salq	$5, %rcx
	addq	%r11, %rcx
	movq	%rax, 4624(%r8,%rcx)
	leaq	8(%rdx), %rax
	salq	$5, %rax
	movq	%r9, 4632(%r8,%rcx)
	movq	%rbx, %r9
	addq	%r11, %rax
	movups	%xmm0, 4384(%r8,%rax)
.L184:
	cmpq	%r9, %rdi
	jl	.L285
	addq	$1, %rsi
	cmpq	$512, %rsi
	je	.L286
.L178:
	movl	-4(%rbp,%rsi,4), %r8d
	cmpl	%esi, %r15d
	jne	.L180
	cmpq	%r9, %rdi
	jg	.L287
	addl	$1, %r12d
	cmpl	%r12d, 88(%rsp)
	jne	.L198
	jmp	.L162
	.p2align 4,,10
	.p2align 3
.L287:
	cmpl	$2047, %r13d
	je	.L182
	movl	152(%rsp), %eax
	movq	104(%rsp), %rdx
	movq	%rdi, %rbx
	leaq	240(%rsp), %rcx
	addq	8(%r14), %rdx
	movl	%r8d, 32(%rsp)
	subq	%r9, %rbx
	addl	$1, %r12d
	movzbl	71(%rsp), %r8d
	movl	56(%rsp), %r9d
	movl	%eax, 40(%rsp)
	call	gnaural_converter__sample_voice_at.isra.0
	leal	1(%r13), %eax
	movq	128(%rsp), %rsi
	movq	(%r14), %rdx
	movq	%rax, %rcx
	movq	%rax, %r13
	addq	$8, %rax
	movq	240(%rsp), %r8
	movdqu	248(%rsp), %xmm0
	salq	$5, %rcx
	salq	$5, %rax
	addq	%rsi, %rcx
	addq	%rsi, %rax
	movq	%rbx, 4624(%rdx,%rcx)
	movq	%r8, 4632(%rdx,%rcx)
	movups	%xmm0, 4384(%rdx,%rax)
	cmpl	88(%rsp), %r12d
	jne	.L198
	jmp	.L162
.L134:
	imulq	%r8, %rcx
.L133:
	movq	%r11, %rax
	subq	%rcx, %rax
	cmpq	%rax, %r9
	jg	.L258
	addq	%rcx, %r9
	cmpq	%r10, %rbp
	je	.L288
	cmpq	%r11, %r9
	jg	.L131
	addq	$1, %r10
	jmp	.L132
.L150:
	movb	$1, -61420(%rax)
	leaq	.LC21(%rip), %rax
	leaq	208(%rsp), %rcx
	movq	%rax, 208(%rsp)
	leaq	.LC2(%rip), %rax
	movq	%rax, 216(%rsp)
	movq	136(%rsp), %rax
	leaq	(%rbx,%rax), %rdx
	call	gnaural_converter__copy_name_literal
	movq	8(%r14), %rsi
	movl	4360(%rsi), %eax
.L153:
	cmpl	$25, %eax
	ja	.L289
	testl	%eax, %eax
	jne	.L154
	movq	(%r14), %rbx
.L158:
	imulq	$65808, %rdi, %rdx
	movl	%eax, -61156(%rbx,%rdx)
	addl	4376(%rbx), %eax
	jo	.L195
	movl	%eax, 4376(%rbx)
	cmpq	176(%rsp), %r15
	je	.L290
	addq	$65808, 136(%rsp)
	movq	%rdi, %r15
	jmp	.L145
.L149:
	movb	$0, -61420(%rax)
	movq	136(%rsp), %rax
	leaq	(%rbx,%rax), %rdx
	cmpl	$10, 56(%rsp)
	je	.L291
	movabsq	$8022635444724782914, %rax
	leaq	208(%rsp), %rcx
	movl	$543515497, 664(%rsp)
	movq	%rax, 656(%rsp)
	movzbl	56(%rsp), %eax
	addl	$48, %eax
	movb	%al, 668(%rsp)
	leaq	656(%rsp), %rax
	movq	%rax, 112(%rsp)
	movq	112(%rsp), %rbx
	leaq	.LC5(%rip), %rax
	movq	%rax, 120(%rsp)
	movq	%rbx, 112(%rsp)
	movdqa	112(%rsp), %xmm1
	movaps	%xmm1, 208(%rsp)
	call	gnaural_converter__copy_name_literal
	movq	8(%r14), %rsi
	movl	4360(%rsi), %eax
	jmp	.L153
.L288:
	testq	%r9, %r9
	jne	.L142
.L127:
	movb	$3, 17(%r14)
	jmp	.L92
.L163:
	imulq	$120812, 80(%rsp), %r8
	movl	56(%rsp), %ebx
	cmpl	-116180(%rsi,%r8), %ebx
	jg	.L166
	leaq	2800(%rsp), %rax
	leaq	304(%rsp), %r10
	movq	%rbp, 304(%rsp)
	movq	%rax, 328(%rsp)
	movq	72(%rsp), %rax
	movl	%r15d, 320(%rsp)
	leaq	-4832(%rsi,%rax), %rax
	movb	%cl, 324(%rsp)
	movq	%rax, 312(%rsp)
	call	gnaural_converter__collect_curve_breakpoints___wrapped_statements.3
	movl	320(%rsp), %r12d
	cmpl	%r12d, %r15d
	jg	.L263
	leaq	2800(%rsp), %rax
	leaq	272(%rsp), %r10
	movq	%rbp, 272(%rsp)
	movq	%rax, 296(%rsp)
	movq	72(%rsp), %rax
	movl	%r12d, 288(%rsp)
	leaq	-3624(%rsi,%rax), %rdx
	movq	%rdx, 280(%rsp)
	movzbl	324(%rsp), %edx
	movb	%dl, 292(%rsp)
	call	gnaural_converter__collect_curve_breakpoints___wrapped_statements.3
	movl	288(%rsp), %r15d
	cmpl	%r12d, %r15d
	jl	.L263
	movq	80(%rsp), %rbx
	movzbl	292(%rsp), %eax
	imulq	$10872, 168(%rsp), %rdx
	leaq	-1(%rbx), %rcx
	imulq	$120812, %rcx, %rcx
	addq	%rcx, %rdx
	cmpb	$0, 7064(%rsi,%rdx)
	jne	.L292
.L169:
	leaq	2800(%rsp), %rbx
	leaq	400(%rsp), %r10
	movq	%rbp, 400(%rsp)
	movq	%rbx, 424(%rsp)
	movq	72(%rsp), %rbx
	movl	%r15d, 416(%rsp)
	leaq	-1208(%rsi,%rbx), %rdx
	movb	%al, 420(%rsp)
	movq	%rdx, 408(%rsp)
	call	gnaural_converter__collect_curve_breakpoints___wrapped_statements.3
	movl	416(%rsp), %r12d
	cmpl	%r12d, %r15d
	jg	.L263
	leaq	2800(%rsp), %rax
	addq	72(%rsp), %rsi
	leaq	368(%rsp), %r10
	movq	%rbp, 368(%rsp)
	movq	%rax, 392(%rsp)
	movzbl	420(%rsp), %eax
	movq	%rsi, 376(%rsp)
	movb	%al, 388(%rsp)
	movl	%r12d, 384(%rsp)
	call	gnaural_converter__collect_curve_breakpoints___wrapped_statements.3
	movl	384(%rsp), %eax
	cmpl	%r12d, %eax
	jl	.L263
	movzbl	388(%rsp), %edx
	jmp	.L166
.L182:
	movb	$4, 17(%r14)
	jmp	.L92
.L164:
	leaq	2800(%rsp), %rax
	leaq	464(%rsp), %r10
	movq	%rbp, 464(%rsp)
	movq	%rax, 488(%rsp)
	movq	96(%rsp), %rax
	movl	%r15d, 480(%rsp)
	leaq	-113752(%rsi,%rax), %rax
	movb	%cl, 484(%rsp)
	movq	%rax, 472(%rsp)
	call	gnaural_converter__collect_curve_breakpoints___wrapped_statements.3
	movl	480(%rsp), %r12d
	cmpl	%r12d, %r15d
	jg	.L263
	leaq	2800(%rsp), %rax
	leaq	432(%rsp), %r10
	movq	%rbp, 432(%rsp)
	movq	%rax, 456(%rsp)
	movq	96(%rsp), %rax
	movl	%r12d, 448(%rsp)
	leaq	-112544(%rsi,%rax), %rax
	movq	%rax, 440(%rsp)
	movzbl	484(%rsp), %eax
	movb	%al, 452(%rsp)
	call	gnaural_converter__collect_curve_breakpoints___wrapped_statements.3
	movl	448(%rsp), %eax
	cmpl	%r12d, %eax
	jl	.L263
	movzbl	452(%rsp), %edx
	jmp	.L166
.L118:
	cmpl	$11, %esi
	setle	%al
.L121:
	testb	%al, %al
	jne	.L122
	testl	%esi, %esi
	je	.L200
	jmp	.L119
	.p2align 4,,10
	.p2align 3
.L276:
	movl	4640(%rdi), %edx
	movl	$100000, %eax
	cmpl	%eax, %edx
	cmovbe	%edx, %eax
	testl	%edx, %edx
	movl	$1, %edx
	cmove	%edx, %eax
	movl	%eax, 4368(%rbx)
	movl	4636(%rdi), %eax
	testl	%eax, %eax
	je	.L127
	movl	$100000000, %edx
	cmpl	%edx, %eax
	cmovbe	%eax, %edx
	movl	%edx, %r9d
	imulq	$600, %r9, %r9
	jmp	.L140
.L291:
	leaq	.LC20(%rip), %rax
	leaq	208(%rsp), %rcx
	movq	%rax, 208(%rsp)
	leaq	.LC4(%rip), %rax
	movq	%rax, 216(%rsp)
	call	gnaural_converter__copy_name_literal
	movq	8(%r14), %rsi
	movl	4360(%rsi), %eax
	jmp	.L153
.L277:
	movl	$431, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
	.p2align 4,,10
	.p2align 3
.L267:
	movl	$350, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
.L266:
	leaq	.LC15(%rip), %rax
.L262:
	movq	%rax, 208(%rsp)
	leaq	208(%rsp), %rcx
	leaq	.LC1(%rip), %rax
	movq	%rax, 216(%rsp)
	call	system__assertions__raise_assert_failure
.L274:
	movl	$379, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L273:
	leaq	.LC16(%rip), %rax
	jmp	.L262
.L264:
	leaq	.LC14(%rip), %rax
.L261:
	movq	%rax, 208(%rsp)
	leaq	208(%rsp), %rcx
	leaq	.LC3(%rip), %rax
	movq	%rax, 216(%rsp)
	call	system__assertions__raise_assert_failure
.L98:
	movl	$341, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
	.p2align 4,,10
	.p2align 3
.L278:
	movabsq	$86400000000, %r9
.L142:
	movabsq	$86400000000, %rax
	cmpq	%rax, %r9
	jle	.L140
	movl	$458, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
	.p2align 4,,10
	.p2align 3
.L292:
	leaq	2800(%rsp), %rbx
	leaq	336(%rsp), %r10
	movq	%rbp, 336(%rsp)
	movq	%rbx, 360(%rsp)
	movq	72(%rsp), %rbx
	movl	%r15d, 352(%rsp)
	leaq	-2416(%rsi,%rbx), %rdx
	movb	%al, 356(%rsp)
	movq	%rdx, 344(%rsp)
	call	gnaural_converter__collect_curve_breakpoints___wrapped_statements.3
	movl	352(%rsp), %edx
	cmpl	%edx, %r15d
	jg	.L263
	movzbl	356(%rsp), %eax
	movl	%edx, %r15d
	jmp	.L169
.L290:
	movb	$0, 17(%r14)
	jmp	.L92
.L195:
	movl	$605, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L289:
	movl	$485, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
	.p2align 4,,10
	.p2align 3
.L131:
	leaq	.LC17(%rip), %rax
	jmp	.L262
.L286:
	movl	$517, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L285:
	leaq	.LC24(%rip), %rax
	jmp	.L262
.L284:
	movl	$546, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L212:
	xorl	%eax, %eax
.L177:
	movl	88(%rsp), %edi
	leal	1(%rax), %edx
	cmpl	%edi, %edx
	je	.L162
	addl	$2, %eax
	cmpl	%eax, %edi
	jne	.L177
	jmp	.L162
.L263:
	leaq	.LC23(%rip), %rax
	jmp	.L261
	.p2align 4,,10
	.p2align 3
.L189:
	leal	-1(%r13), %edx
	movq	(%r14), %rbx
	xorl	%eax, %eax
	movq	184(%rsp), %rdi
	movq	192(%rsp), %r15
	movl	204(%rsp), %r12d
	cmpl	$2046, %edx
	ja	.L158
	leaq	-1(%rdi), %rsi
	movl	%r13d, %ebp
	movq	8(%r14), %r8
	movl	56(%rsp), %r9d
	imulq	$65808, %rdi, %rdx
	imulq	$65808, %rsi, %rcx
	addq	%rbx, %rdx
	movdqu	-61152(%rdx), %xmm0
	movaps	%xmm0, 656(%rsp)
	movdqu	-61136(%rdx), %xmm0
	movq	664(%rsp), %r10
	movaps	%xmm0, 672(%rsp)
	movq	-61136(%rdx), %rax
	movq	-61128(%rdx), %r11
	movq	%rbp, %rdx
	salq	$5, %rdx
	movq	%r10, 72(%rsp)
	addq	%rcx, %rdx
	movq	%rax, 88(%rsp)
	movl	152(%rsp), %eax
	leaq	240(%rsp), %rcx
	movq	4624(%rbx,%rdx), %rbx
	movl	%r12d, %edx
	movl	$10000, 32(%rsp)
	imulq	$120812, %rdx, %rdx
	movl	%eax, 40(%rsp)
	movq	%r11, 80(%rsp)
	leaq	-116180(%r8,%rdx), %rdx
	movzbl	71(%rsp), %r8d
	call	gnaural_converter__sample_voice_at.isra.0
	movq	80(%rsp), %r11
	cmpq	256(%rsp), %r11
	movq	88(%rsp), %rax
	setne	%cl
	cmpq	%rax, 248(%rsp)
	setne	%al
	movq	240(%rsp), %rdx
	movdqu	248(%rsp), %xmm0
	orb	%al, %cl
	jne	.L190
	cmpq	72(%rsp), %rdx
	je	.L259
.L190:
	cmpq	$20, %rbx
	jg	.L192
.L259:
	movq	(%r14), %rbx
.L191:
	movl	%r13d, %eax
	jmp	.L158
.L192:
	movabsq	$86400000000, %rax
	leaq	-10(%rbx), %rcx
	cmpq	%rax, %rcx
	jg	.L293
	imulq	$65808, %rsi, %rsi
	movq	%rbp, %rax
	movq	(%r14), %rbx
	salq	$5, %rax
	addq	%rsi, %rax
	movq	%rcx, 4624(%rbx,%rax)
	leal	1(%r13), %eax
	movq	%rax, %rcx
	movq	%rax, %r13
	addq	$8, %rax
	salq	$5, %rcx
	salq	$5, %rax
	addq	%rsi, %rcx
	addq	%rsi, %rax
	movq	$10, 4624(%rbx,%rcx)
	movq	%rdx, 4632(%rbx,%rcx)
	movups	%xmm0, 4384(%rbx,%rax)
	jmp	.L191
.L283:
	leaq	.LC22(%rip), %rax
	jmp	.L262
.L279:
	leaq	.LC18(%rip), %rax
	jmp	.L262
.L281:
	movl	$470, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L280:
	leaq	.LC19(%rip), %rax
	jmp	.L262
.L282:
	movl	$473, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
.L293:
	movl	$592, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
	nop
	.seh_endproc
	.align 2
	.p2align 4
	.globl	gnaural_converter__Tstage_x_arrayBIP
	.def	gnaural_converter__Tstage_x_arrayBIP;	.scl	2;	.type	32;	.endef
	.seh_proc	gnaural_converter__Tstage_x_arrayBIP
gnaural_converter__Tstage_x_arrayBIP:
.LFB2:
	.seh_endprologue
	nop
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.globl	gnaural_converter__voice_specIP
	.def	gnaural_converter__voice_specIP;	.scl	2;	.type	32;	.endef
	.seh_proc	gnaural_converter__voice_specIP
gnaural_converter__voice_specIP:
.LFB3:
	.seh_endprologue
	movabsq	$4294967296, %rax
	nop
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.globl	gnaural_converter__Tvoice_spec_arrayBIP
	.def	gnaural_converter__Tvoice_spec_arrayBIP;	.scl	2;	.type	32;	.endef
	.seh_proc	gnaural_converter__Tvoice_spec_arrayBIP
gnaural_converter__Tvoice_spec_arrayBIP:
.LFB4:
	.seh_endprologue
	movq	8(%rcx), %rax
	movq	(%rcx), %r8
	movl	(%rax), %edx
	movl	4(%rax), %eax
	cmpl	%eax, %edx
	jg	.L296
	movslq	%edx, %rcx
	subl	%edx, %eax
	leaq	1(%rcx,%rax), %r10
	movq	%rcx, %rax
	negq	%rax
	leaq	(%r8,%rax,8), %r9
	movq	%rcx, %rax
	.p2align 5
	.p2align 4
	.p2align 3
.L298:
	movq	%rax, %rdx
	movb	$0, (%r9,%rax,8)
	addq	$1, %rax
	subq	%rcx, %rdx
	movl	$1, 4(%r8,%rdx,8)
	cmpq	%r10, %rax
	jne	.L298
.L296:
	nop
	ret
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC26:
	.ascii "Loop_Invariant failed at gnaural_converter.adb:65"
	.text
	.align 2
	.p2align 4
	.globl	gnaural_converter__preset_duration_ms
	.def	gnaural_converter__preset_duration_ms;	.scl	2;	.type	32;	.endef
	.seh_proc	gnaural_converter__preset_duration_ms
gnaural_converter__preset_duration_ms:
.LFB8:
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	orb	$0, -4096(%rsp)
	orb	$0, -8192(%rsp)
	orb	$0, -12288(%rsp)
	orb	$0, -12336(%rsp)
	subq	$48, %rsp
	.seh_stackalloc	48
	.seh_endprologue
	movl	4360(%rcx), %ebx
	movq	%rcx, %rsi
	testb	%dl, %dl
	je	.L301
	cmpl	$1, %ebx
	jle	.L301
	cmpl	$25, %ebx
	ja	.L302
	movl	$200, %edi
.L303:
	movl	$1, %r9d
	xorl	%r10d, %r10d
	movabsq	$86400000000, %r11
	.p2align 4
	.p2align 3
.L307:
	imulq	$120812, %r9, %rdx
	movl	$100000000, %ecx
	addq	%rsi, %rdx
	movl	-116176(%rdx), %eax
	cmpl	%ecx, %eax
	cmovbe	%eax, %ecx
	movl	-116172(%rdx), %eax
	imulq	$600, %rcx, %rcx
	testl	%eax, %eax
	je	.L322
	cmpl	%edi, %eax
	cmova	%edi, %eax
	movl	%eax, %r8d
	movq	%r11, %rax
	cqto
	idivq	%r8
	cmpq	%rcx, %rax
	jge	.L310
	testq	%r10, %r10
	je	.L324
	cmpq	%rbx, %r9
	je	.L325
.L316:
	movabsq	$86400000000, %r10
	addq	$1, %r9
	jmp	.L307
	.p2align 4,,10
	.p2align 3
.L301:
	cmpl	$25, %ebx
	ja	.L302
	xorl	%r10d, %r10d
	testl	%ebx, %ebx
	jne	.L326
.L300:
	movq	%r10, %rax
	nop
	addq	$48, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	ret
.L326:
	movl	$10000, %edi
	jmp	.L303
.L310:
	imulq	%r8, %rcx
	.p2align 4
	.p2align 3
.L322:
	movq	%r11, %rax
	subq	%rcx, %rax
	cmpq	%rax, %r10
	jg	.L324
	addq	%rcx, %r10
	cmpq	%rbx, %r9
	je	.L317
	cmpq	%r11, %r10
	jg	.L306
	addq	$1, %r9
	jmp	.L307
	.p2align 4,,10
	.p2align 3
.L324:
	cmpq	%rbx, %r9
	jne	.L316
	movabsq	$86400000000, %r10
	movq	%r10, %rax
	nop
	addq	$48, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	ret
.L325:
	movabsq	$86400000000, %r10
.L317:
	movabsq	$86400000000, %rax
	cmpq	%rax, %r10
	jle	.L300
	movl	$83, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
	.p2align 4,,10
	.p2align 3
.L306:
	leaq	.LC26(%rip), %rax
	leaq	32(%rsp), %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC0(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
.L302:
	movl	$64, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
	nop
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC27:
	.ascii "failed postcondition from gnaural_converter.ads:18"
	.text
	.align 2
	.p2align 4
	.globl	gnaural_converter__convert_preset
	.def	gnaural_converter__convert_preset;	.scl	2;	.type	32;	.endef
	.seh_proc	gnaural_converter__convert_preset
gnaural_converter__convert_preset:
.LFB17:
	orb	$0, -4096(%rsp)
	orb	$0, -8192(%rsp)
	orb	$0, -12288(%rsp)
	orb	$0, -12376(%rsp)
	subq	$88, %rsp
	.seh_stackalloc	88
	.seh_endprologue
	leaq	96(%rsp), %rax
	leaq	48(%rsp), %r10
	movq	%rcx, 56(%rsp)
	movq	%rax, 72(%rsp)
	movb	%dl, 64(%rsp)
	movq	%r8, 48(%rsp)
	call	gnaural_converter__convert_preset___wrapped_statements.0
	movzbl	65(%rsp), %eax
	testb	%al, %al
	jne	.L327
	movq	48(%rsp), %rdx
	movl	4372(%rdx), %ecx
	testl	%ecx, %ecx
	jle	.L329
	cmpq	$0, 4360(%rdx)
	jle	.L329
.L327:
	nop
	addq	$88, %rsp
	ret
.L329:
	leaq	.LC27(%rip), %rax
	leaq	32(%rsp), %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC1(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
	nop
	.seh_endproc
	.globl	gnaural_converter_E
	.data
	.align 2
gnaural_converter_E:
	.space 2
	.ident	"GCC: (GNAT-FSF-builds) 16.1.0"
	.def	__gnat_rcheck_CE_Overflow_Check;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Index_Check;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Range_Check;	.scl	2;	.type	32;	.endef
	.def	system__assertions__raise_assert_failure;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Invalid_Data;	.scl	2;	.type	32;	.endef
	.def	bwg_curve_math__eval_curve;	.scl	2;	.type	32;	.endef
	.def	bwg_curve_math__clamp_volume;	.scl	2;	.type	32;	.endef
	.def	bwg_curve_math__clamp_base_freq;	.scl	2;	.type	32;	.endef
	.def	bwg_curve_math__clamp_beat_freq;	.scl	2;	.type	32;	.endef
	.def	memset;	.scl	2;	.type	32;	.endef
	.def	bwg_curve_math__curve_has_nonzero;	.scl	2;	.type	32;	.endef
	.def	memcpy;	.scl	2;	.type	32;	.endef
