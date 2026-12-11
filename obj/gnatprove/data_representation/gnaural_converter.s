	.file	"gnaural_converter.adb"
	.text
	.section .rdata,"dr"
	.align 8
.LC7:
	.ascii "Loop_Invariant failed at gnaural_converter.adb:107"
.LC8:
	.ascii "gnaural_converter.adb"
	.space 1
	.align 8
.LC2:
	.long	1
	.long	50
	.text
	.align 2
	.p2align 4
	.def	gnaural_converter__insert_sorted_unique;	.scl	3;	.type	32;	.endef
	.seh_proc	gnaural_converter__insert_sorted_unique
gnaural_converter__insert_sorted_unique:
.LFB9:
	pushq	%rbx
	.seh_pushreg	%rbx
	orb	$0, -4096(%rsp)
	orb	$0, -8192(%rsp)
	orb	$0, -12288(%rsp)
	orb	$0, -12336(%rsp)
	subq	$48, %rsp
	.seh_stackalloc	48
	.seh_endprologue
	movq	%rcx, %r9
	movl	%edx, %r10d
	testl	%edx, %edx
	jle	.L22
	leal	1(%rdx), %eax
	movl	$1, %edx
	movl	%eax, %r11d
	jmp	.L4
	.p2align 4,,10
	.p2align 3
.L23:
	jge	.L6
	cmpl	$512, %edx
	je	.L5
	addl	$1, %edx
	cmpl	%eax, %edx
	je	.L10
	addq	$4, %rcx
.L4:
	cmpl	%r8d, (%rcx)
	jne	.L23
.L5:
	movl	%r10d, %edx
.L1:
	movl	%edx, %eax
	nop
	addq	$48, %rsp
	popq	%rbx
	ret
	.p2align 4,,10
	.p2align 3
.L22:
	leal	1(%rdx), %edx
	movl	%r8d, (%rcx)
	cmpl	$512, %edx
	jbe	.L1
	movl	$112, %edx
	leaq	.LC8(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
	.p2align 4,,10
	.p2align 3
.L6:
	cmpl	$511, %r10d
	jg	.L5
	movl	%edx, %r11d
	.p2align 4
	.p2align 3
.L10:
	movl	%eax, %edx
	cmpl	%r11d, %r10d
	jl	.L24
	movl	%r10d, %eax
	movl	%r10d, %ecx
	leaq	-1(%rax), %rbx
	subl	%r11d, %ecx
	subq	%rcx, %rbx
	.p2align 4
	.p2align 3
.L15:
	cmpl	%eax, %r11d
	jg	.L18
	cmpl	%eax, %r10d
	jl	.L18
	movl	-4(%r9,%rax,4), %ecx
	movl	%ecx, (%r9,%rax,4)
	subq	$1, %rax
	cmpq	%rax, %rbx
	jne	.L15
	movl	%edx, %eax
	movl	%r8d, (%r9,%rbx,4)
	nop
	addq	$48, %rsp
	popq	%rbx
	ret
.L24:
	movl	%r8d, -4(%r9,%r11,4)
	jmp	.L1
.L18:
	leaq	.LC7(%rip), %rax
	leaq	32(%rsp), %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC2(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
	nop
	.seh_endproc
	.align 2
	.p2align 4
	.def	gnaural_converter__collect_curve_breakpoints;	.scl	3;	.type	32;	.endef
	.seh_proc	gnaural_converter__collect_curve_breakpoints
gnaural_converter__collect_curve_breakpoints:
.LFB10:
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
	orb	$0, -12328(%rsp)
	subq	$40, %rsp
	.seh_stackalloc	40
	.seh_endprologue
	movl	(%rcx), %eax
	movq	%rcx, %r12
	movq	%rdx, %rbp
	movl	%r8d, %r9d
	cmpl	$100, %eax
	ja	.L54
	testl	%eax, %eax
	je	.L27
	leal	1(%rax), %esi
	movl	$1, %ebx
	.p2align 4
	.p2align 3
.L28:
	leaq	-3(%rbx,%rbx,2), %rax
	movl	%r9d, %edx
	movq	%rbp, %rcx
	addq	$1, %rbx
	movl	12(%r12,%rax,4), %r8d
	call	gnaural_converter__insert_sorted_unique
	movl	%eax, %r9d
	cmpq	%rsi, %rbx
	jne	.L28
	movl	(%r12), %r13d
	cmpl	$1, %r13d
	jle	.L27
	movl	$1, %ebx
	jmp	.L37
	.p2align 4,,10
	.p2align 3
.L32:
	cmpq	%r13, %rbx
	je	.L27
.L37:
	cmpq	$99, %rbx
	ja	.L55
.L29:
	leaq	-3(%rbx,%rbx,2), %rax
	addq	$1, %rbx
	leaq	(%r12,%rax,4), %rdx
	leaq	-3(%rbx,%rbx,2), %rax
	leaq	(%r12,%rax,4), %rcx
	cmpl	$10, 16(%rdx)
	movl	12(%rdx), %esi
	movl	12(%rcx), %edi
	setne	%al
	movl	8(%rcx), %ecx
	cmpl	%ecx, 8(%rdx)
	setne	%dl
	andl	%edx, %eax
	cmpl	%edi, %esi
	setl	%dl
	testb	%dl, %al
	je	.L32
	movl	%edi, %r15d
	subl	%esi, %r15d
	cmpl	$39, %r15d
	jle	.L32
	xorl	%r14d, %r14d
.L31:
	leal	1(%r14), %eax
	movq	%rax, %r14
	imulq	%r15, %rax
	movslq	%eax, %rdx
	cmpq	%rdx, %rax
	jne	.L52
	imulq	$1717986919, %rax, %r8
	sarl	$31, %eax
	sarq	$33, %r8
	subl	%eax, %r8d
	addl	%esi, %r8d
	cmpl	%edi, %r8d
	setl	%dl
	cmpl	%esi, %r8d
	setg	%al
	testb	%al, %dl
	jne	.L56
.L35:
	cmpl	$4, %r14d
	jne	.L31
	cmpq	%r13, %rbx
	jne	.L37
.L27:
	movl	%r9d, %eax
	nop
	addq	$40, %rsp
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
.L56:
	cmpl	$10000, %r8d
	ja	.L57
	movl	%r9d, %edx
	movq	%rbp, %rcx
	call	gnaural_converter__insert_sorted_unique
	movl	%eax, %r9d
	jmp	.L35
.L55:
	cmpl	$100, (%r12)
	jle	.L29
	movl	$131, %edx
	leaq	.LC8(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
	.p2align 4,,10
	.p2align 3
.L52:
	movl	$141, %edx
	leaq	.LC8(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L57:
	movl	$144, %edx
	leaq	.LC8(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L54:
	movl	$122, %edx
	leaq	.LC8(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
	nop
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC9:
	.ascii "failed precondition from gnaural_converter.adb:23"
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
	jl	.L74
	cmpl	%r9d, %ebx
	jg	.L68
	addl	$1, %eax
	subl	%ebx, %eax
	cmpl	$255, %eax
	jg	.L75
.L60:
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
	jg	.L58
	movslq	%edx, %r11
	subq	%rbx, %r10
	subq	%r11, %rcx
	leaq	-1(%r11), %rax
	movq	%rcx, %r8
	.p2align 4
	.p2align 3
.L67:
	addq	$1, %rax
	movl	%eax, %ecx
	subl	%edx, %ecx
	jo	.L65
	cmpl	$2147483647, %ecx
	je	.L65
	cmpl	$254, %ecx
	ja	.L76
	movzbl	(%r10,%rax), %ecx
	movb	%cl, (%r8,%rax)
	cmpq	%rax, %r9
	jne	.L67
.L58:
	nop
	addq	$48, %rsp
	popq	%rbx
	ret
	.p2align 4,,10
	.p2align 3
.L68:
	xorl	%eax, %eax
	jmp	.L60
.L65:
	movl	$29, %edx
	leaq	.LC8(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L76:
	movl	$29, %edx
	leaq	.LC8(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L75:
	movl	$26, %edx
	leaq	.LC8(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L74:
	leaq	.LC9(%rip), %rax
	leaq	32(%rsp), %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC0(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
	nop
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC12:
	.ascii "failed precondition from gnaural_converter.adb:201"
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
	jg	.L88
	cmpb	$2, %r8b
	ja	.L89
	movl	168(%rsp), %esi
	testb	%r8b, %r8b
	je	.L80
	cmpb	$1, %r8b
	jne	.L90
	leaq	2428(%rdx), %rcx
	movl	160(%rsp), %edx
	call	bwg_curve_math__eval_curve
	leaq	3636(%rdi), %rcx
	cltq
	cqto
	idivq	%rsi
	movq	%rax, %rbp
.L87:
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
.L83:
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
.L90:
	leaq	12(%rdx), %rcx
	movl	160(%rsp), %edx
	call	bwg_curve_math__eval_curve
	leaq	1220(%rdi), %rcx
	cltq
	cqto
	idivq	%rsi
	movq	%rax, %rbp
	jmp	.L87
	.p2align 4,,10
	.p2align 3
.L80:
	cmpl	%r9d, (%rdx)
	jl	.L85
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
	je	.L84
	movl	160(%rsp), %edx
	call	bwg_curve_math__eval_curve
	movq	40(%rsp), %r9
	movl	160(%rsp), %edx
	cltq
	leaq	3636(%rdi,%r9), %rcx
	leaq	(%rax,%rax,4), %rax
	leaq	(%rax,%rax), %r14
	call	bwg_curve_math__eval_curve
	cltq
	leaq	(%rax,%rax,4), %rdx
	addq	%rdx, %rdx
	leaq	(%r14,%rdx), %rcx
	movq	%rdx, 40(%rsp)
	sarq	%rcx
	call	bwg_curve_math__clamp_base_freq
	movq	40(%rsp), %rdx
	movq	%rax, %rdi
	subq	%r14, %rdx
	movq	%rdx, %rcx
	call	bwg_curve_math__clamp_beat_freq
	jmp	.L83
	.p2align 4,,10
	.p2align 3
.L85:
	movl	$200000, %edi
	xorl	%eax, %eax
	xorl	%esi, %esi
	xorl	%ebp, %ebp
	jmp	.L83
	.p2align 4,,10
	.p2align 3
.L84:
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
	jmp	.L83
.L88:
	leaq	.LC12(%rip), %rax
	leaq	48(%rsp), %rcx
	movq	%rax, 48(%rsp)
	leaq	.LC2(%rip), %rax
	movq	%rax, 56(%rsp)
	call	system__assertions__raise_assert_failure
.L89:
	movl	$205, %edx
	leaq	.LC8(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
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
	jg	.L93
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
.L95:
	movq	%rax, %rdx
	movb	$0, (%r9,%rax,8)
	addq	$1, %rax
	subq	%rcx, %rdx
	movl	$1, 4(%r8,%rdx,8)
	cmpq	%r10, %rax
	jne	.L95
.L93:
	nop
	ret
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC13:
	.ascii "Loop_Invariant failed at gnaural_converter.adb:57"
	.text
	.align 2
	.p2align 4
	.globl	gnaural_converter__preset_duration_ms
	.def	gnaural_converter__preset_duration_ms;	.scl	2;	.type	32;	.endef
	.seh_proc	gnaural_converter__preset_duration_ms
gnaural_converter__preset_duration_ms:
.LFB8:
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
	movl	4360(%rcx), %esi
	movq	%rcx, %rbx
	cmpl	$25, %esi
	ja	.L114
	xorl	%r10d, %r10d
	testl	%esi, %esi
	je	.L97
	movl	$1, %r9d
	xorl	%r10d, %r10d
	movabsq	$86400000000, %r11
	.p2align 4
	.p2align 3
.L102:
	imulq	$120812, %r9, %rdx
	movl	$100000000, %ecx
	addq	%rbx, %rdx
	movl	-116176(%rdx), %eax
	cmpl	%ecx, %eax
	cmovbe	%eax, %ecx
	movl	-116172(%rdx), %eax
	imulq	$600, %rcx, %rcx
	testl	%eax, %eax
	je	.L112
	movl	$10000, %edx
	cmpl	%edx, %eax
	cmova	%edx, %eax
	movl	%eax, %r8d
	movq	%r11, %rax
	cqto
	idivq	%r8
	cmpq	%rcx, %rax
	jge	.L105
.L106:
	cmpq	%rsi, %r9
	je	.L107
	movabsq	$86400000000, %r10
	addq	$1, %r9
	jmp	.L102
	.p2align 4,,10
	.p2align 3
.L107:
	movabsq	$86400000000, %r10
.L97:
	movq	%r10, %rax
	nop
	addq	$56, %rsp
	popq	%rbx
	popq	%rsi
	ret
.L105:
	imulq	%r8, %rcx
	.p2align 4
	.p2align 3
.L112:
	movq	%r11, %rax
	subq	%rcx, %rax
	cmpq	%rax, %r10
	jg	.L106
	addq	%rcx, %r10
	cmpq	%rsi, %r9
	je	.L115
	cmpq	%r11, %r10
	jg	.L101
	addq	$1, %r9
	jmp	.L102
.L115:
	movabsq	$86400000000, %rax
	cmpq	%rax, %r10
	jle	.L97
	movl	$75, %edx
	leaq	.LC8(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
	.p2align 4,,10
	.p2align 3
.L101:
	leaq	.LC13(%rip), %rax
	leaq	32(%rsp), %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC0(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
.L114:
	movl	$56, %edx
	leaq	.LC8(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
	nop
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC14:
	.ascii "Loop_Invariant failed at gnaural_converter.adb:292"
	.align 8
.LC15:
	.ascii "Loop_Invariant failed at gnaural_converter.adb:327"
	.align 8
.LC16:
	.ascii "Loop_Invariant failed at gnaural_converter.adb:382"
	.align 8
.LC17:
	.ascii "Loop_Invariant failed at gnaural_converter.adb:412"
	.align 8
.LC18:
	.ascii "Loop_Invariant failed at gnaural_converter.adb:414"
.LC19:
	.ascii "BWGen Voice 10"
.LC20:
	.ascii "BWGen Background Noise"
	.align 8
.LC21:
	.ascii "Loop_Invariant failed at gnaural_converter.adb:435"
	.align 8
.LC22:
	.ascii "Loop_Invariant failed at gnaural_converter.adb:459"
	.align 8
.LC3:
	.long	1
	.long	22
	.align 8
.LC6:
	.long	1
	.long	13
	.align 8
.LC5:
	.long	1
	.long	14
	.text
	.align 2
	.p2align 4
	.globl	gnaural_converter__convert_preset
	.def	gnaural_converter__convert_preset;	.scl	2;	.type	32;	.endef
	.seh_proc	gnaural_converter__convert_preset
gnaural_converter__convert_preset:
.LFB13:
	pushq	%r15
	.seh_pushreg	%r15
	xorl	%r11d, %r11d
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
.LPSRL0:
	subq	$4096, %r11
	orb	$0, (%rsp,%r11)
	cmpq	$-806912, %r11
	jne	.LPSRL0
	orb	$0, -1880(%rsp,%r11)
	subq	$796504, %rsp
	.seh_stackalloc	796504
	movaps	%xmm6, 796480(%rsp)
	.seh_savexmm	%xmm6, 796480
	.seh_endprologue
	movl	4360(%rcx), %eax
	movl	%edx, %r13d
	movl	%eax, 160(%rsp)
	xorl	%edx, %edx
	movq	%rcx, %r12
	movl	$538976288, %eax
	movq	%r8, 796592(%rsp)
	leaq	2660(%rsp), %rcx
	movl	$4096, %r8d
	movw	%dx, 216(%rsp)
	movd	%eax, %xmm6
	movl	$32, %edx
	pshufd	$0, %xmm6, %xmm6
	movb	$0, 256(%rsp)
	movl	$1, 260(%rsp)
	movb	$0, 264(%rsp)
	movl	$1, 268(%rsp)
	movb	$0, 272(%rsp)
	movl	$1, 276(%rsp)
	movb	$0, 280(%rsp)
	movl	$1, 284(%rsp)
	movb	$0, 288(%rsp)
	movl	$1, 292(%rsp)
	movb	$0, 296(%rsp)
	movl	$1, 300(%rsp)
	movb	$0, 304(%rsp)
	movl	$1, 308(%rsp)
	movb	$0, 312(%rsp)
	movl	$1, 316(%rsp)
	movb	$0, 320(%rsp)
	movl	$1, 324(%rsp)
	movb	$0, 328(%rsp)
	movl	$1, 332(%rsp)
	movb	$0, 336(%rsp)
	movl	$1, 340(%rsp)
	movb	$0, 344(%rsp)
	movl	$1, 348(%rsp)
	movq	$0, 208(%rsp)
	movaps	%xmm6, 2400(%rsp)
	movaps	%xmm6, 2416(%rsp)
	movaps	%xmm6, 2432(%rsp)
	movaps	%xmm6, 2448(%rsp)
	movaps	%xmm6, 2624(%rsp)
	movl	$0, 2656(%rsp)
	movaps	%xmm6, 2464(%rsp)
	movaps	%xmm6, 2480(%rsp)
	movaps	%xmm6, 2496(%rsp)
	movaps	%xmm6, 2512(%rsp)
	movaps	%xmm6, 2528(%rsp)
	movaps	%xmm6, 2544(%rsp)
	movaps	%xmm6, 2560(%rsp)
	movaps	%xmm6, 2576(%rsp)
	movaps	%xmm6, 2592(%rsp)
	movaps	%xmm6, 2608(%rsp)
	movups	%xmm6, 2639(%rsp)
	call	memset
	movl	$1, %r10d
	pxor	%xmm0, %xmm0
	movq	$0, 6756(%rsp)
	movq	$0, 6772(%rsp)
	movabsq	$4294967296, %rax
	movq	%rax, 6764(%rsp)
	leaq	6792(%rsp), %rax
	.p2align 4
	.p2align 3
.L118:
	leaq	-1(%r10), %rdx
	leaq	264(%rax), %r9
	imulq	$65808, %rdx, %rdx
	leaq	272(%rax), %rcx
	movl	$0, 6784(%rsp,%rdx)
	movb	$0, 6788(%rsp,%rdx)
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
	movl	$0, -58756(%rsp,%rdx)
	movl	$1, %edx
	.p2align 6
	.p2align 4
	.p2align 3
.L117:
	movq	%rdx, %r8
	addq	$1, %rdx
	addq	$32, %rcx
	salq	$5, %r8
	movq	$0, -32(%r8,%r9)
	movq	$0, -32(%rcx)
	movaps	%xmm0, -24(%rcx)
	cmpq	$2049, %rdx
	jne	.L117
	addq	$1, %r10
	addq	$65808, %rax
	cmpq	$13, %r10
	jne	.L118
	movq	796592(%rsp), %rcx
	movl	$794080, %r8d
	leaq	2400(%rsp), %rdx
	call	memcpy
	movl	4360(%r12), %r8d
	testl	%r8d, %r8d
	je	.L216
	cmpl	$25, %r8d
	ja	.L120
	leal	1(%r8), %eax
	movb	$0, 56(%rsp)
	movq	%r12, %rsi
	xorl	%ebp, %ebp
	movq	%rax, 64(%rsp)
	movl	$1, %r15d
	xorl	%edi, %edi
	movb	$0, 72(%rsp)
	movb	%r13b, 796584(%rsp)
	jmp	.L121
	.p2align 4,,10
	.p2align 3
.L131:
	addq	$1, %r15
	cmpq	64(%rsp), %r15
	je	.L132
.L296:
	movl	4360(%r12), %r8d
	addq	$120812, %rsi
.L121:
	cmpl	%r15d, %r8d
	jl	.L291
	imulq	$120812, %r15, %rax
	movl	-116180(%r12,%rax), %ebx
	cmpl	$10, %ebx
	ja	.L292
	cmpl	%ebx, %ebp
	cmovl	%ebx, %ebp
	testl	%ebx, %ebx
	jne	.L293
.L124:
	leaq	7060(%rsi), %rcx
	call	bwg_curve_math__curve_has_nonzero
	testb	%al, %al
	je	.L294
	movb	$1, 56(%rsp)
.L128:
	cmpl	$1025, 4368(%r12)
	jne	.L131
	movl	4628(%r12), %eax
	testl	%eax, %eax
	jle	.L131
	leaq	4644(%rsi), %rcx
	call	bwg_curve_math__curve_has_nonzero
	testb	%al, %al
	je	.L295
	movb	$1, 72(%rsp)
	addq	$1, %r15
	cmpq	64(%rsp), %r15
	jne	.L296
	.p2align 4
	.p2align 3
.L132:
	movzbl	56(%rsp), %r11d
	movzbl	72(%rsp), %edx
	movzbl	796584(%rsp), %r13d
	testl	%ebp, %ebp
	je	.L297
	leaq	208(%rsp), %r9
	movl	$1, %r8d
	xorl	%ebx, %ebx
	jmp	.L135
	.p2align 4,,10
	.p2align 3
.L138:
	addl	$1, %r8d
	addq	$1, %r9
	cmpl	%r8d, %ebx
	jge	.L298
.L135:
	cmpb	$0, (%r9)
	je	.L136
	addl	$1, %ebx
	cmpl	$12, %ebx
	jg	.L299
	movl	%ebx, %eax
	subq	$1, %rax
	movq	$0, 256(%rsp,%rax,8)
	movl	%r8d, 260(%rsp,%rax,8)
.L136:
	cmpl	%r8d, %ebp
	jne	.L138
	movl	%r11d, %eax
	xorl	$1, %edi
	xorl	$1, %eax
	testb	%al, %dil
	jne	.L300
	cmpl	$11, %ebx
	setle	%al
	testb	%al, %r11b
	je	.L301
.L142:
	movabsq	$4294967297, %rsi
	leal	1(%rbx), %eax
	cmpl	$12, %eax
	movq	%rsi, 248(%rsp,%rax,8)
	movq	%rax, %rbx
	setne	%al
	testb	%dl, %al
	je	.L141
.L144:
	movabsq	$4294967298, %rsi
	leal	1(%rbx), %eax
	movq	%rsi, 248(%rsp,%rax,8)
	movq	%rax, %rbx
.L141:
	testb	%r13b, %r13b
	movl	$1, %eax
	movl	$260, %r8d
	movq	%r12, %rdx
	cmovne	%ebx, %eax
	movq	796592(%rsp), %rcx
	movl	%eax, 76(%rsp)
	call	memcpy
	movq	796592(%rsp), %rax
	leaq	260(%r12), %rdx
	movl	$4100, %r8d
	leaq	260(%rax), %rcx
	call	memcpy
	movq	796592(%rsp), %rax
	movl	%ebx, 4372(%rax)
	cmpl	$1, 160(%rsp)
	je	.L302
	movq	796592(%rsp), %rax
	movl	4360(%r12), %r11d
	movl	$1, 4368(%rax)
	cmpl	$25, %r11d
	ja	.L303
	testl	%r11d, %r11d
	je	.L150
	movl	$1, %r8d
	xorl	%r9d, %r9d
	movabsq	$86400000000, %r10
	.p2align 4
	.p2align 3
.L155:
	imulq	$120812, %r8, %rdx
	movl	$100000000, %ecx
	addq	%r12, %rdx
	movl	-116176(%rdx), %eax
	cmpl	%ecx, %eax
	cmovbe	%eax, %ecx
	movl	-116172(%rdx), %eax
	imulq	$600, %rcx, %rcx
	testl	%eax, %eax
	je	.L156
	movl	$200, %edx
	cmpl	%edx, %eax
	cmova	%edx, %eax
	movl	%eax, %esi
	movq	%r10, %rax
	cqto
	idivq	%rsi
	cmpq	%rcx, %rax
	jge	.L157
	testq	%r9, %r9
	je	.L285
	cmpq	%r8, %r11
	je	.L304
.L214:
	movabsq	$86400000000, %r9
	addq	$1, %r8
	jmp	.L155
	.p2align 4,,10
	.p2align 3
.L216:
	movl	$1, %eax
.L116:
	movaps	796480(%rsp), %xmm6
	nop
	addq	$796504, %rsp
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
.L294:
	leaq	8268(%rsi), %rcx
	call	bwg_curve_math__curve_has_nonzero
	orb	%al, 56(%rsp)
	jmp	.L128
	.p2align 4,,10
	.p2align 3
.L293:
	leaq	208(%rsp), %r14
	leaq	21556(%rsi), %r13
	addq	%r14, %rbx
	jmp	.L127
	.p2align 4,,10
	.p2align 3
.L125:
	movb	$1, (%r14)
	movl	$1, %edi
.L126:
	addq	$1, %r14
	addq	$10872, %r13
	cmpq	%rbx, %r14
	je	.L124
.L127:
	leaq	-1208(%r13), %rcx
	call	bwg_curve_math__curve_has_nonzero
	testb	%al, %al
	jne	.L125
	movq	%r13, %rcx
	call	bwg_curve_math__curve_has_nonzero
	testb	%al, %al
	je	.L126
	jmp	.L125
	.p2align 4,,10
	.p2align 3
.L295:
	leaq	5852(%rsi), %rcx
	call	bwg_curve_math__curve_has_nonzero
	orb	%al, 72(%rsp)
	jmp	.L131
.L297:
	movl	%r11d, %eax
	xorl	$1, %edi
	xorl	$1, %eax
	testb	%dil, %al
	je	.L212
.L288:
	xorl	%ebx, %ebx
	testb	%dl, %dl
	jne	.L144
.L146:
	movl	$2, %eax
	jmp	.L116
.L300:
	testb	%dl, %dl
	jne	.L140
	movabsq	$4294967296, %rax
	movl	$1, %ebx
	movq	%rax, 256(%rsp)
	jmp	.L141
.L212:
	xorl	%ebx, %ebx
	testb	%r11b, %r11b
	jne	.L142
	jmp	.L288
	.p2align 4,,10
	.p2align 3
.L285:
	cmpq	%r8, %r11
	jne	.L214
	movabsq	$86400000000, %r9
.L163:
	movq	796592(%rsp), %rax
	movq	%r9, 4360(%rax)
	movl	$0, 4376(%rax)
	cmpl	$12, %ebx
	jg	.L305
	movq	796592(%rsp), %rax
	movq	%r12, 796576(%rsp)
	xorl	%edx, %edx
	xorl	%ebp, %ebp
	movq	796592(%rsp), %r15
	leaq	4392(%rax), %rdi
	leal	-1(%rbx), %eax
	movq	%rax, 120(%rsp)
.L167:
	movl	%ebp, %eax
	sall	$11, %eax
	cmpl	%edx, %eax
	jl	.L306
	movq	796576(%rsp), %rax
	movl	4360(%rax), %esi
	leal	-1(%rsi), %eax
	cmpl	$24, %eax
	ja	.L307
	movl	260(%rsp,%rbp,8), %eax
	leaq	1(%rbp), %r13
	movzbl	256(%rsp,%rbp,8), %r11d
	movl	%eax, 72(%rsp)
	imulq	$65808, %r13, %rax
	addq	%r15, %rax
	movl	%ebp, -61424(%rax)
	cmpb	$2, %r11b
	ja	.L308
	testb	%r11b, %r11b
	je	.L171
	cmpb	$1, %r11b
	je	.L172
	movb	$2, -61420(%rax)
	movq	796576(%rsp), %rax
	movq	%rdi, %rcx
	movl	$260, %r8d
	movb	%r11b, 56(%rsp)
	leaq	4372(%rax), %rdx
	call	memcpy
	movzbl	56(%rsp), %r11d
	movl	%esi, %ecx
.L176:
	movq	%r13, 176(%rsp)
	xorl	%r12d, %r12d
	movq	%r15, %r14
	movq	796576(%rsp), %rax
	movq	796576(%rsp), %rbx
	movl	%esi, 164(%rsp)
	addq	$4632, %rax
	movq	%rdi, 168(%rsp)
	movq	%rax, 64(%rsp)
	movslq	72(%rsp), %rax
	movb	%r11b, 99(%rsp)
	imulq	$10872, %rax, %rdx
	movq	%rax, 152(%rsp)
	movq	%rbp, 184(%rsp)
	leaq	9476(%rbx,%rdx), %rdx
	movl	$1, %ebx
	movq	%rdx, 104(%rsp)
	movslq	%ecx, %rdx
	movq	%rdx, 112(%rsp)
	leaq	-1(%r13), %rdx
	imulq	$65808, %rdx, %r13
	jmp	.L201
	.p2align 4,,10
	.p2align 3
.L182:
	cmpq	112(%rsp), %rbx
	je	.L200
	movq	796576(%rsp), %rax
	addq	$1, %rbx
	addq	$120812, 64(%rsp)
	addq	$120812, 104(%rsp)
	movl	4360(%rax), %ecx
.L201:
	cmpl	%ebx, %ecx
	jl	.L309
	imulq	$120812, %rbx, %rax
	movl	$1, %ecx
	addq	796576(%rsp), %rax
	movl	%ecx, 80(%rsp)
	movl	-116176(%rax), %edi
	cmpl	$1, 160(%rsp)
	je	.L180
	movl	-116172(%rax), %edx
	movl	$200, %eax
	cmpl	%eax, %edx
	cmovbe	%edx, %eax
	testl	%edx, %edx
	cmovne	%eax, %ecx
	movl	%ecx, 80(%rsp)
.L180:
	testl	%edi, %edi
	je	.L182
	leaq	352(%rsp), %rbp
	movl	$2048, %r8d
	xorl	%edx, %edx
	movq	%rbp, %rcx
	call	memset
	movl	$10000, %r8d
	movl	$1, %edx
	movq	%rbp, %rcx
	call	gnaural_converter__insert_sorted_unique
	movl	%eax, %r8d
	movzbl	99(%rsp), %eax
	testb	%al, %al
	je	.L183
	cmpb	$1, %al
	je	.L184
	movq	64(%rsp), %rsi
	movq	%rbp, %rdx
	leaq	12(%rsi), %rcx
	call	gnaural_converter__collect_curve_breakpoints
	leaq	1220(%rsi), %rcx
	movq	%rbp, %rdx
	movl	%eax, %r8d
	call	gnaural_converter__collect_curve_breakpoints
	movl	%eax, %r8d
.L186:
	cmpl	$1, %r8d
	jle	.L225
	movl	$100000000, %eax
	movl	$0, 56(%rsp)
	leal	-1(%r8), %esi
	cmpl	%eax, %edi
	movq	%rbx, 144(%rsp)
	cmova	%eax, %edi
	imulq	$600, %rdi, %r15
	.p2align 4
	.p2align 3
.L211:
	movzbl	99(%rsp), %eax
	movl	$1, %ebx
	xorl	%r9d, %r9d
	movl	%eax, 100(%rsp)
	jmp	.L189
	.p2align 4,,10
	.p2align 3
.L191:
	movabsq	$3777893186295716171, %rax
	movslq	0(%rbp,%rbx,4), %rcx
	imulq	%r15, %rcx
	imulq	%rcx
	sarq	$63, %rcx
	sarq	$11, %rdx
	movq	%rdx, %rdi
	subq	%rcx, %rdi
	cmpq	%r9, %rdi
	jle	.L195
	cmpl	$2047, %r12d
	je	.L193
	movq	%rdi, %rax
	movl	%r8d, 32(%rsp)
	movq	64(%rsp), %rdx
	leaq	224(%rsp), %rcx
	subq	%r9, %rax
	movl	100(%rsp), %r8d
	movl	72(%rsp), %r9d
	movq	%rax, 88(%rsp)
	movl	76(%rsp), %eax
	movl	%eax, 40(%rsp)
	call	gnaural_converter__sample_voice_at.isra.0
	movq	88(%rsp), %rax
	movabsq	$86400000000, %rdx
	movq	224(%rsp), %r8
	movdqu	232(%rsp), %xmm0
	cmpq	%rdx, %rax
	jg	.L310
	leal	1(%r12), %edx
	movq	%rdi, %r9
	movq	%rdx, %rcx
	movq	%rdx, %r12
	addq	$8, %rdx
	salq	$5, %rcx
	salq	$5, %rdx
	addq	%r13, %rcx
	addq	%r13, %rdx
	movq	%rax, 4624(%r14,%rcx)
	movq	%r8, 4632(%r14,%rcx)
	movups	%xmm0, 4384(%r14,%rdx)
.L195:
	cmpq	%r9, %r15
	jl	.L311
	addq	$1, %rbx
	cmpq	$512, %rbx
	je	.L312
.L189:
	movl	-4(%rbp,%rbx,4), %r8d
	cmpl	%ebx, %esi
	jne	.L191
	cmpq	%r9, %r15
	jle	.L290
	cmpl	$2047, %r12d
	je	.L193
	movl	76(%rsp), %eax
	movl	%r8d, 32(%rsp)
	movq	%r15, %rbx
	leaq	224(%rsp), %rcx
	movq	64(%rsp), %rdx
	subq	%r9, %rbx
	movzbl	99(%rsp), %r8d
	movl	%eax, 40(%rsp)
	movl	72(%rsp), %r9d
	call	gnaural_converter__sample_voice_at.isra.0
	leal	1(%r12), %eax
	movq	224(%rsp), %rcx
	movdqu	232(%rsp), %xmm0
	movq	%rax, %rdx
	movq	%rax, %r12
	addq	$8, %rax
	salq	$5, %rdx
	salq	$5, %rax
	addq	%r13, %rdx
	addq	%r13, %rax
	movq	%rbx, 4624(%r14,%rdx)
	movq	%rcx, 4632(%r14,%rdx)
	movups	%xmm0, 4384(%r14,%rax)
.L290:
	addl	$1, 56(%rsp)
	movl	56(%rsp), %eax
	cmpl	%eax, 80(%rsp)
	jne	.L211
	movq	144(%rsp), %rbx
	jmp	.L182
.L157:
	imulq	%rsi, %rcx
	.p2align 4
	.p2align 3
.L156:
	movq	%r10, %rax
	subq	%rcx, %rax
	cmpq	%rax, %r9
	jg	.L285
	addq	%rcx, %r9
	cmpq	%r8, %r11
	je	.L313
	cmpq	%r10, %r9
	jg	.L154
	addq	$1, %r8
	jmp	.L155
.L172:
	movb	$1, -61420(%rax)
	leaq	.LC20(%rip), %rax
	movq	%rax, 192(%rsp)
	leaq	.LC3(%rip), %rax
	movb	%r11b, 56(%rsp)
	movq	%rax, 200(%rsp)
.L286:
	leaq	192(%rsp), %rcx
	movq	%rdi, %rdx
	call	gnaural_converter__copy_name_literal
	movq	796576(%rsp), %rax
	movzbl	56(%rsp), %r11d
	movl	4360(%rax), %ecx
	cmpl	$25, %ecx
	ja	.L314
	testl	%ecx, %ecx
	jne	.L176
.L178:
	imulq	$65808, %r13, %rax
	movl	%ecx, -61156(%r15,%rax)
	addl	4376(%r15), %ecx
	jo	.L208
	movl	%ecx, 4376(%r15)
	movl	%ecx, %edx
	cmpq	%rbp, 120(%rsp)
	je	.L315
	addq	$65808, %rdi
	movq	%r13, %rbp
	jmp	.L167
.L171:
	cmpl	$10, 72(%rsp)
	movb	$0, -61420(%rax)
	movb	%r11b, 56(%rsp)
	je	.L316
	movabsq	$8022635444724782914, %rax
	leaq	.LC6(%rip), %rbx
	movl	$543515497, 360(%rsp)
	movq	%rax, 352(%rsp)
	movzbl	72(%rsp), %eax
	movq	%rbx, 136(%rsp)
	addl	$48, %eax
	movb	%al, 364(%rsp)
	leaq	352(%rsp), %rax
	movq	%rax, 128(%rsp)
	movq	128(%rsp), %rax
	movq	%rax, 128(%rsp)
	movdqa	128(%rsp), %xmm1
	movaps	%xmm1, 192(%rsp)
	jmp	.L286
.L313:
	testq	%r9, %r9
	jne	.L283
.L150:
	movl	$3, %eax
	jmp	.L116
.L193:
	movl	$4, %eax
	jmp	.L116
.L302:
	movl	4640(%r12), %edx
	movl	$100000, %eax
	movq	796592(%rsp), %rsi
	cmpl	%eax, %edx
	cmovbe	%edx, %eax
	testl	%edx, %edx
	movl	$1, %edx
	cmove	%edx, %eax
	movl	%eax, 4368(%rsi)
	movl	4636(%r12), %eax
	testl	%eax, %eax
	je	.L150
	movl	$100000000, %edx
	cmpl	%edx, %eax
	cmovbe	%eax, %edx
	movl	%edx, %r9d
	imulq	$600, %r9, %r9
	jmp	.L163
.L316:
	leaq	.LC19(%rip), %rax
	movq	%rax, 192(%rsp)
	leaq	.LC5(%rip), %rax
	movq	%rax, 200(%rsp)
	jmp	.L286
.L183:
	imulq	$120812, %rbx, %rax
	movq	796576(%rsp), %rsi
	movl	72(%rsp), %edx
	cmpl	-116180(%rsi,%rax), %edx
	jg	.L186
	movq	104(%rsp), %rsi
	movq	%rbp, %rdx
	leaq	-3624(%rsi), %rcx
	call	gnaural_converter__collect_curve_breakpoints
	leaq	-2416(%rsi), %rcx
	movq	%rbp, %rdx
	movl	%eax, %r8d
	call	gnaural_converter__collect_curve_breakpoints
	leaq	-1(%rbx), %rdx
	movq	796576(%rsp), %rsi
	movl	%eax, %r8d
	movq	152(%rsp), %rax
	imulq	$120812, %rdx, %rdx
	subq	$1, %rax
	imulq	$10872, %rax, %rax
	addq	%rdx, %rax
	cmpb	$0, 17936(%rsi,%rax)
	jne	.L317
.L187:
	movq	104(%rsp), %rsi
	movq	%rbp, %rdx
	movq	%rsi, %rcx
	call	gnaural_converter__collect_curve_breakpoints
	leaq	1208(%rsi), %rcx
	movq	%rbp, %rdx
	movl	%eax, %r8d
	call	gnaural_converter__collect_curve_breakpoints
	movl	%eax, %r8d
	jmp	.L186
.L184:
	movq	64(%rsp), %rsi
	movq	%rbp, %rdx
	leaq	2428(%rsi), %rcx
	call	gnaural_converter__collect_curve_breakpoints
	leaq	3636(%rsi), %rcx
	movq	%rbp, %rdx
	movl	%eax, %r8d
	call	gnaural_converter__collect_curve_breakpoints
	movl	%eax, %r8d
	jmp	.L186
.L304:
	movabsq	$86400000000, %r9
.L283:
	movabsq	$86400000000, %rax
	cmpq	%rax, %r9
	jle	.L163
	movl	$407, %edx
	leaq	.LC8(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
	.p2align 4,,10
	.p2align 3
.L301:
	andl	%edx, %eax
.L143:
	testb	%al, %al
	jne	.L144
	testl	%ebx, %ebx
	je	.L146
	jmp	.L141
	.p2align 4,,10
	.p2align 3
.L140:
	cmpl	$11, %ebx
	setle	%al
	jmp	.L143
.L200:
	leal	-1(%r12), %eax
	movl	164(%rsp), %esi
	movq	168(%rsp), %rdi
	movq	%r14, %r15
	movq	176(%rsp), %r13
	movq	184(%rsp), %rbp
	xorl	%ecx, %ecx
	cmpl	$2046, %eax
	ja	.L178
	movdqu	264(%rdi), %xmm0
	imulq	$65808, %r13, %rax
	movzbl	99(%rsp), %r8d
	movl	72(%rsp), %r9d
	movaps	%xmm0, 352(%rsp)
	movdqu	280(%rdi), %xmm0
	movq	360(%rsp), %rbx
	addq	%r14, %rax
	movl	%r12d, %r14d
	movaps	%xmm0, 368(%rsp)
	movq	-61136(%rax), %rdx
	movq	-61128(%rax), %r10
	leaq	-1(%r13), %rax
	imulq	$65808, %rax, %rcx
	movq	%rbx, 56(%rsp)
	movq	%rdx, 64(%rsp)
	movq	%r14, %rdx
	salq	$5, %rdx
	movq	%r10, 88(%rsp)
	movq	796576(%rsp), %r10
	addq	%rcx, %rdx
	leaq	224(%rsp), %rcx
	movq	%rax, 80(%rsp)
	movq	4624(%r15,%rdx), %rbx
	movl	%esi, %edx
	movl	$10000, 32(%rsp)
	imulq	$120812, %rdx, %rdx
	leaq	-116180(%r10,%rdx), %rdx
	movl	76(%rsp), %r10d
	movl	%r10d, 40(%rsp)
	call	gnaural_converter__sample_voice_at.isra.0
	movq	88(%rsp), %r10
	cmpq	%r10, 240(%rsp)
	movq	64(%rsp), %rax
	setne	%cl
	cmpq	%rax, 232(%rsp)
	setne	%r8b
	movq	224(%rsp), %rdx
	movq	80(%rsp), %rax
	movdqu	232(%rsp), %xmm0
	orb	%cl, %r8b
	jne	.L228
	cmpq	%rdx, 56(%rsp)
	je	.L202
.L228:
	cmpq	$20, %rbx
	jg	.L204
.L202:
	movl	%r12d, %ecx
	jmp	.L178
.L315:
	xorl	%eax, %eax
	jmp	.L116
.L312:
	movl	$464, %edx
	leaq	.LC8(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L311:
	leaq	.LC22(%rip), %rax
.L289:
	movq	%rax, 192(%rsp)
	leaq	192(%rsp), %rcx
	leaq	.LC2(%rip), %rax
	movq	%rax, 200(%rsp)
	call	system__assertions__raise_assert_failure
.L317:
	movq	104(%rsp), %rax
	movq	%rbp, %rdx
	leaq	-1208(%rax), %rcx
	call	gnaural_converter__collect_curve_breakpoints
	movl	%eax, %r8d
	jmp	.L187
.L291:
	leaq	.LC14(%rip), %rax
	jmp	.L289
.L292:
	movl	$300, %edx
	leaq	.LC8(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
.L310:
	movl	$493, %edx
	leaq	.LC8(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L298:
	leaq	.LC15(%rip), %rax
	jmp	.L289
.L204:
	movabsq	$86400000000, %rcx
	subq	$10, %rbx
	cmpq	%rcx, %rbx
	jg	.L318
	imulq	$65808, %rax, %r8
	salq	$5, %r14
	leaq	(%r14,%r8), %rax
	movq	%rbx, 4624(%r15,%rax)
	leal	1(%r12), %eax
	movq	%rax, %r9
	movq	%rax, %rcx
	addq	$8, %rax
	salq	$5, %r9
	salq	$5, %rax
	addq	%r8, %r9
	addq	%r8, %rax
	movq	$10, 4624(%r15,%r9)
	movq	%rdx, 4632(%r15,%r9)
	movups	%xmm0, 4384(%r15,%rax)
	jmp	.L178
.L154:
	leaq	.LC16(%rip), %rax
	jmp	.L289
.L309:
	leaq	.LC21(%rip), %rax
	jmp	.L289
.L208:
	movl	$552, %edx
	leaq	.LC8(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L299:
	movl	$329, %edx
	leaq	.LC8(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L303:
	movl	$381, %edx
	leaq	.LC8(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
.L306:
	leaq	.LC18(%rip), %rax
	jmp	.L289
.L305:
	leaq	.LC17(%rip), %rax
	jmp	.L289
.L308:
	movl	$422, %edx
	leaq	.LC8(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
.L307:
	movl	$419, %edx
	leaq	.LC8(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L225:
	movl	80(%rsp), %ecx
	xorl	%eax, %eax
	.p2align 4
	.p2align 4
	.p2align 3
.L188:
	leal	1(%rax), %edx
	cmpl	%ecx, %edx
	je	.L182
	addl	$2, %eax
	cmpl	%eax, %ecx
	jne	.L188
	jmp	.L182
.L120:
	movl	$291, %edx
	leaq	.LC8(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
.L314:
	movl	$434, %edx
	leaq	.LC8(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
.L318:
	movl	$539, %edx
	leaq	.LC8(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
	nop
	.seh_endproc
	.globl	gnaural_converter_E
	.data
	.align 2
gnaural_converter_E:
	.space 2
	.ident	"GCC: (GNAT-FSF-builds) 16.1.0"
	.def	__gnat_rcheck_CE_Range_Check;	.scl	2;	.type	32;	.endef
	.def	system__assertions__raise_assert_failure;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Index_Check;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Overflow_Check;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Invalid_Data;	.scl	2;	.type	32;	.endef
	.def	bwg_curve_math__eval_curve;	.scl	2;	.type	32;	.endef
	.def	bwg_curve_math__clamp_volume;	.scl	2;	.type	32;	.endef
	.def	bwg_curve_math__clamp_base_freq;	.scl	2;	.type	32;	.endef
	.def	bwg_curve_math__clamp_beat_freq;	.scl	2;	.type	32;	.endef
	.def	memset;	.scl	2;	.type	32;	.endef
	.def	memcpy;	.scl	2;	.type	32;	.endef
	.def	bwg_curve_math__curve_has_nonzero;	.scl	2;	.type	32;	.endef
