	.file	"bwg_curve_math.adb"
	.text
	.section .rdata,"dr"
	.align 8
.LC1:
	.ascii "failed precondition from bwg_curve_math.adb:16"
.LC2:
	.ascii "bwg_curve_math.adb"
	.space 1
	.align 8
.LC0:
	.long	1
	.long	46
	.text
	.align 2
	.p2align 4
	.def	bwg_curve_math__lerp_scaled;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_curve_math__lerp_scaled
bwg_curve_math__lerp_scaled:
.LFB2:
	orb	$0, -4096(%rsp)
	orb	$0, -8192(%rsp)
	orb	$0, -12288(%rsp)
	orb	$0, -12344(%rsp)
	subq	$56, %rsp
	.seh_stackalloc	56
	.seh_endprologue
	cmpq	%r9, %r8
	jg	.L12
	subq	%rcx, %rdx
	movq	%r8, %rax
	imulq	%rdx, %rax
	jo	.L8
	cqto
	idivq	%r9
	addq	%rcx, %rax
	jo	.L8
	movabsq	$10000000000, %rdx
	movabsq	$20000000000, %rcx
	addq	%rax, %rdx
	cmpq	%rdx, %rcx
	jb	.L13
	nop
	addq	$56, %rsp
	ret
.L8:
	movl	$20, %edx
	leaq	.LC2(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L12:
	leaq	.LC1(%rip), %rax
	leaq	32(%rsp), %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC0(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
.L13:
	movl	$20, %edx
	leaq	.LC2(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
	nop
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_curve_math__eval_curve
	.def	bwg_curve_math__eval_curve;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_curve_math__eval_curve
bwg_curve_math__eval_curve:
.LFB4:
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
	orb	$0, -12336(%rsp)
	subq	$48, %rsp
	.seh_stackalloc	48
	.seh_endprologue
	movl	(%rcx), %eax
	testl	%eax, %eax
	je	.L14
	cmpl	$1, %eax
	je	.L18
	leal	-1(%rax), %r8d
	cmpl	$99, %r8d
	ja	.L38
	cmpl	%edx, 12(%rcx)
	jge	.L18
	movl	%eax, %ebp
	subq	$1, %rbp
	leaq	0(%rbp,%rbp,2), %r8
	cmpl	12(%rcx,%r8,4), %edx
	jge	.L19
	leal	1(%rax), %edi
	movl	$2, %eax
	jmp	.L20
	.p2align 4,,10
	.p2align 3
.L21:
	addq	$1, %rax
	cmpq	%rax, %rdi
	je	.L19
	cmpq	$101, %rax
	je	.L39
.L20:
	leaq	-6(%rax,%rax,2), %r8
	leaq	-3(%rax,%rax,2), %r9
	leaq	(%rcx,%r8,4), %rbx
	leaq	(%rcx,%r9,4), %rsi
	movslq	12(%rbx), %r8
	movl	12(%rsi), %r9d
	cmpl	%r8d, %edx
	setge	%r11b
	cmpl	%r9d, %edx
	setl	%r10b
	testb	%r10b, %r11b
	je	.L21
	movslq	%r9d, %r11
	subq	%r8, %r11
	je	.L40
	movslq	%edx, %r10
	movslq	8(%rbx), %rdi
	movslq	8(%rsi), %rbp
	subq	%r8, %r10
	movl	16(%rbx), %r8d
	leaq	(%r10,%r10,4), %rax
	salq	$2, %rax
	cqto
	idivq	%r11
	testq	%rax, %rax
	js	.L31
	cmpq	$19, %rax
	jle	.L24
	leaq	(%r11,%r11,8), %rax
	movl	$20, %r9d
	leaq	(%r11,%rax,2), %rcx
	leaq	(%r11,%r11,4), %r11
	movabsq	$7378697629483820647, %rax
	imulq	%rcx
	sarq	$63, %rcx
	salq	$2, %r11
	sarq	$3, %rdx
	movq	%rdx, %rsi
	subq	%rcx, %rsi
	movl	$19, %ecx
.L23:
	movslq	%r8d, %rax
	movq	.refptr.bwg_types__shape_table(%rip), %r8
	movq	%r11, 40(%rsp)
	leaq	(%rax,%rax,4), %rdx
	movq	%r10, 32(%rsp)
	leaq	(%rax,%rdx,4), %rdx
	leaq	(%rdx,%rcx), %rax
	addq	%r9, %rdx
	movq	%rdi, %rcx
	movl	$100, %r9d
	movl	(%r8,%rdx,4), %r14d
	movslq	(%r8,%rax,4), %r8
	movq	%rbp, %rdx
	call	bwg_curve_math__lerp_scaled
	movslq	%r14d, %r8
	movq	%rbp, %rdx
	movq	%rdi, %rcx
	movl	$100, %r9d
	movq	%rax, %rbx
	call	bwg_curve_math__lerp_scaled
	movq	40(%rsp), %r11
	movq	32(%rsp), %r10
	movabsq	$7378697629483820647, %rdx
	movq	%rax, %rcx
	movq	%r11, %rax
	sarq	$63, %r11
	imulq	%rdx
	sarq	$3, %rdx
	subq	%r11, %rdx
	movq	%rdx, %r9
	subq	%rsi, %r9
	testq	%r9, %r9
	setg	%r8b
	cmpq	%rsi, %r10
	setge	%al
	testb	%al, %r8b
	je	.L26
	cmpq	%rdx, %r10
	jg	.L26
	subq	%rsi, %r10
	movq	%r10, %r8
	cmpq	$10000, %r10
	jg	.L29
	cmpq	$10000, %r9
	jg	.L29
	movq	%rcx, %rdx
	movq	%rbx, %rcx
	call	bwg_curve_math__lerp_scaled
	movq	%rax, %rbx
.L26:
	cmpq	$-2147483648, %rbx
	jl	.L32
	cmpq	$2147483647, %rbx
	movl	$2147483647, %eax
	cmovle	%ebx, %eax
.L14:
	nop
	addq	$48, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r14
	ret
	.p2align 4,,10
	.p2align 3
.L18:
	movl	8(%rcx), %eax
	nop
	addq	$48, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r14
	ret
	.p2align 4,,10
	.p2align 3
.L19:
	leaq	0(%rbp,%rbp,2), %rax
	movl	8(%rcx,%rax,4), %eax
	nop
	addq	$48, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r14
	ret
	.p2align 4,,10
	.p2align 3
.L24:
	movq	%rax, %rbx
	movq	%rax, %rcx
	leaq	1(%rax), %r9
	movabsq	$7378697629483820647, %rax
	imulq	%r11, %rbx
	imulq	%rbx
	movq	%rbx, %rax
	addq	%rbx, %r11
	sarq	$63, %rax
	sarq	$3, %rdx
	movq	%rdx, %rsi
	subq	%rax, %rsi
	jmp	.L23
	.p2align 4,,10
	.p2align 3
.L31:
	xorl	%esi, %esi
	movl	$1, %r9d
	xorl	%ecx, %ecx
	jmp	.L23
.L32:
	movl	$-2147483648, %eax
	jmp	.L14
.L39:
	movl	$58, %edx
	leaq	.LC2(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L38:
	movl	$45, %edx
	leaq	.LC2(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L40:
	movl	$64, %edx
	leaq	.LC2(%rip), %rcx
	call	__gnat_rcheck_CE_Divide_By_Zero
.L29:
	movl	$82, %edx
	leaq	.LC2(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
	nop
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_curve_math__curve_has_nonzero
	.def	bwg_curve_math__curve_has_nonzero;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_curve_math__curve_has_nonzero
bwg_curve_math__curve_has_nonzero:
.LFB5:
	orb	$0, -4096(%rsp)
	orb	$0, -8192(%rsp)
	orb	$0, -12288(%rsp)
	orb	$0, -12328(%rsp)
	subq	$40, %rsp
	.seh_stackalloc	40
	.seh_endprologue
	movl	(%rcx), %eax
	cmpl	$100, %eax
	ja	.L49
	testl	%eax, %eax
	je	.L46
	leal	1(%rax), %r8d
	movl	$1, %eax
	jmp	.L45
	.p2align 5
	.p2align 4,,10
	.p2align 3
.L50:
	addq	$1, %rax
	cmpq	%rax, %r8
	je	.L46
.L45:
	leaq	-3(%rax,%rax,2), %rdx
	movl	8(%rcx,%rdx,4), %edx
	testl	%edx, %edx
	je	.L50
	movl	$1, %eax
	nop
	addq	$40, %rsp
	ret
	.p2align 4,,10
	.p2align 3
.L46:
	xorl	%eax, %eax
	nop
	addq	$40, %rsp
	ret
.L49:
	movl	$97, %edx
	leaq	.LC2(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
	nop
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_curve_math__clamp_volume
	.def	bwg_curve_math__clamp_volume;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_curve_math__clamp_volume
bwg_curve_math__clamp_volume:
.LFB6:
	.seh_endprologue
	xorl	%eax, %eax
	testq	%rcx, %rcx
	jle	.L51
	cmpq	$9999, %rcx
	movl	$10000, %eax
	cmovle	%ecx, %eax
.L51:
	nop
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_curve_math__clamp_base_freq
	.def	bwg_curve_math__clamp_base_freq;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_curve_math__clamp_base_freq
bwg_curve_math__clamp_base_freq:
.LFB7:
	.seh_endprologue
	movl	$20000000, %eax
	cmpq	%rax, %rcx
	cmovle	%rcx, %rax
	xorl	%edx, %edx
	testq	%rax, %rax
	cmovs	%rdx, %rax
	nop
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_curve_math__clamp_beat_freq
	.def	bwg_curve_math__clamp_beat_freq;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_curve_math__clamp_beat_freq
bwg_curve_math__clamp_beat_freq:
.LFB8:
	.seh_endprologue
	movl	$20000000, %eax
	movq	$-20000000, %rdx
	cmpq	%rax, %rcx
	cmovle	%rcx, %rax
	cmpq	%rdx, %rax
	cmovl	%rdx, %rax
	nop
	ret
	.seh_endproc
	.globl	bwg_curve_math_E
	.data
	.align 2
bwg_curve_math_E:
	.space 2
	.ident	"GCC: (GNAT-FSF-builds) 16.1.0"
	.def	__gnat_rcheck_CE_Overflow_Check;	.scl	2;	.type	32;	.endef
	.def	system__assertions__raise_assert_failure;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Range_Check;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Index_Check;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Divide_By_Zero;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Invalid_Data;	.scl	2;	.type	32;	.endef
	.section	.rdata$.refptr.bwg_types__shape_table, "dr"
	.p2align	3, 0
	.globl	.refptr.bwg_types__shape_table
	.linkonce	discard
.refptr.bwg_types__shape_table:
	.quad	bwg_types__shape_table
