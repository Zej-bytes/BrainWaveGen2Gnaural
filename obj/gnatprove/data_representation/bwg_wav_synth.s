	.file	"bwg_wav_synth.adb"
	.text
	.section .rdata,"dr"
.LC4:
	.ascii "bwg_wav_synth.adb"
	.space 1
	.text
	.align 2
	.p2align 4
	.def	bwg_wav_synth__step_channel_noise___wrapped_statements.5;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_wav_synth__step_channel_noise___wrapped_statements.5
bwg_wav_synth__step_channel_noise___wrapped_statements.5:
.LFB17:
	pushq	%rbx
	.seh_pushreg	%rbx
	orb	$0, -4096(%rsp)
	orb	$0, -8192(%rsp)
	orb	$0, -12288(%rsp)
	orb	$0, -12320(%rsp)
	subq	$32, %rsp
	.seh_stackalloc	32
	.seh_endprologue
	movl	28(%r10), %eax
	testl	%eax, %eax
	je	.L28
	movl	%eax, %edx
	sall	$13, %edx
	xorl	%eax, %edx
	movl	%edx, %eax
	shrl	$17, %eax
	xorl	%edx, %eax
	movl	%eax, %ecx
	sall	$5, %ecx
	cmpl	%eax, %ecx
	jne	.L43
	movl	$1831565813, %ecx
	movl	$3074060, %r9d
	movl	$4890550, %r11d
	movl	$2515140, %ebx
	movl	$9781100, %edx
	movl	$13973, %r8d
	jmp	.L2
	.p2align 4,,10
	.p2align 3
.L28:
	movl	$-2020058459, %ecx
	movq	$-3390640, %r9
	movq	$-5394200, %r11
	movq	$-2774160, %rbx
	movq	$-10788400, %rdx
	movq	$-15412, %r8
.L2:
	movl	%ecx, 28(%r10)
	movslq	20(%r10), %rcx
	movslq	24(%r10), %rax
	imulq	$3948, %rcx, %rcx
	imulq	$4087, %rax, %rax
	addq	%r11, %rcx
	movslq	16(%r10), %r11
	addq	%rbx, %rax
	imulq	$3190, %r11, %r11
	addq	%rdx, %r11
	cmpq	$-134217727, %rax
	jl	.L30
	movl	$32767, %edx
	cmpq	$134217727, %rax
	jg	.L4
	testq	%rax, %rax
	leaq	4095(%rax), %rdx
	cmovns	%rax, %rdx
	sarq	$12, %rdx
.L4:
	movl	%edx, 24(%r10)
	cmpq	$-134217727, %rcx
	jl	.L32
	cmpq	$134217727, %rcx
	jg	.L44
	testq	%rcx, %rcx
	leaq	4095(%rcx), %rax
	cmovns	%rcx, %rax
	sarq	$12, %rax
	movl	%eax, %ecx
.L5:
	movl	%ecx, 20(%r10)
	cmpq	$-134217727, %r11
	jl	.L45
	movslq	%edx, %rdx
	addq	%rax, %rdx
	cmpq	$134217727, %r11
	jg	.L11
	testq	%r11, %r11
	leaq	4095(%r11), %rax
	cmovns	%r11, %rax
	sarq	$12, %rax
	addq	%rax, %rdx
	movl	%eax, 16(%r10)
	cmpq	$-32767, %rdx
	jl	.L14
.L12:
	movl	$32767, %ecx
	cmpq	$32767, %rdx
	jg	.L10
.L8:
	movslq	%edx, %rcx
.L10:
	movslq	12(%r10), %rax
	imulq	$4064, %rax, %rax
	addq	%r9, %rax
	cmpq	$-134217727, %rax
	jl	.L34
	cmpq	$134217727, %rax
	jg	.L35
	testq	%rax, %rax
	leaq	4095(%rax), %rdx
	cmovns	%rax, %rdx
	sarq	$12, %rdx
	movl	%edx, %eax
	addq	%rdx, %rdx
	cmpq	$-32767, %rdx
	jl	.L36
	cmpq	$32767, %rdx
	movl	$32767, %r9d
	cmovg	%r9d, %edx
.L15:
	movq	(%r10), %r9
	movl	%eax, 12(%r10)
	cmpq	$5000, %r9
	jg	.L16
	movl	$5000, %eax
	subq	%r9, %rax
	imulq	%r8, %rax
	jo	.L22
	imulq	%r9, %rcx
	jo	.L22
	addq	%rax, %rcx
	jo	.L22
.L41:
	movabsq	$3777893186295716171, %rax
	imulq	%rcx
	sarq	$63, %rcx
	sarq	$10, %rdx
	subq	%rcx, %rdx
	cmpq	$-32767, %rdx
	jl	.L38
	cmpq	$32767, %rdx
	movl	$32767, %eax
	cmovg	%eax, %edx
.L27:
	movl	%edx, 8(%r10)
	nop
	addq	$32, %rsp
	popq	%rbx
	ret
	.p2align 4,,10
	.p2align 3
.L11:
	movl	$32767, 16(%r10)
	addq	$32767, %rdx
	jmp	.L12
	.p2align 4,,10
	.p2align 3
.L16:
	subq	$5000, %r9
	cmpq	$10000, %r9
	jg	.L46
	movl	$5000, %eax
	movslq	%edx, %rdx
	subq	%r9, %rax
	imulq	%rdx, %r9
	imulq	%rax, %rcx
	addq	%r9, %rcx
	jmp	.L41
	.p2align 4,,10
	.p2align 3
.L44:
	movl	$32767, 20(%r10)
	cmpq	$-134217727, %r11
	jl	.L47
	addl	$32767, %edx
	cmpq	$134217727, %r11
	jg	.L11
	testq	%r11, %r11
	leaq	4095(%r11), %rax
	cmovns	%r11, %rax
	sarq	$12, %rax
	movl	%eax, 16(%r10)
	addq	%rax, %rdx
	jmp	.L12
	.p2align 4,,10
	.p2align 3
.L35:
	movl	$32767, %eax
	movl	$32767, %edx
	jmp	.L15
	.p2align 4,,10
	.p2align 3
.L43:
	xorl	%eax, %ecx
	movl	%ecx, %eax
	shrl	$16, %eax
	movl	%eax, %r8d
	cmpl	$32767, %eax
	ja	.L3
	sarq	%r8
	imulq	$700, %r8, %rdx
	imulq	$180, %r8, %rbx
	imulq	$350, %r8, %r11
	imulq	$220, %r8, %r9
	jmp	.L2
	.p2align 4,,10
	.p2align 3
.L38:
	movl	$-32767, %edx
	jmp	.L27
	.p2align 4,,10
	.p2align 3
.L32:
	movq	$-32767, %rax
	movl	$-32767, %ecx
	jmp	.L5
	.p2align 4,,10
	.p2align 3
.L30:
	movl	$-32767, %edx
	jmp	.L4
.L45:
	movslq	%edx, %rdx
	movl	$-32767, 16(%r10)
	leaq	-32767(%rax,%rdx), %rdx
	cmpq	$-32767, %rdx
	jge	.L8
	.p2align 4
	.p2align 3
.L14:
	movq	$-32767, %rcx
	jmp	.L10
	.p2align 4,,10
	.p2align 3
.L34:
	movl	$-32767, %eax
	movl	$-32767, %edx
	jmp	.L15
.L47:
	movl	$-32767, 16(%r10)
	jmp	.L8
.L36:
	movl	$-32767, %edx
	jmp	.L15
.L22:
	movl	$174, %edx
	leaq	.LC4(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L46:
	movl	$177, %edx
	leaq	.LC4(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L3:
	leaq	-65536(%r8), %rax
	movl	$2, %r9d
	cqto
	idivq	%r9
	imulq	$180, %rax, %rbx
	movq	%rax, %r8
	imulq	$350, %rax, %r11
	imulq	$700, %rax, %rdx
	imulq	$220, %rax, %r9
	jmp	.L2
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC5:
	.ascii "failed precondition from bwg_wav_synth.adb:377"
	.align 8
.LC1:
	.long	1
	.long	46
	.text
	.align 2
	.p2align 4
	.def	bwg_wav_synth__put_i16_le;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_wav_synth__put_i16_le
bwg_wav_synth__put_i16_le:
.LFB23:
	orb	$0, -4096(%rsp)
	orb	$0, -8192(%rsp)
	orb	$0, -12288(%rsp)
	orb	$0, -12344(%rsp)
	subq	$56, %rsp
	.seh_stackalloc	56
	.seh_endprologue
	movq	(%rcx), %r9
	movq	8(%rcx), %rcx
	movslq	(%rcx), %rax
	cmpl	%edx, %eax
	jg	.L50
	cmpl	%edx, 4(%rcx)
	jle	.L50
	testl	%r8d, %r8d
	leal	65536(%r8), %ecx
	movl	%edx, %edx
	cmovns	%r8d, %ecx
	movq	%rdx, %r8
	addq	$1, %rdx
	subq	%rax, %r8
	subq	%rax, %rdx
	movq	%r9, %rax
	movb	%cl, (%r9,%r8)
	movb	%ch, (%rax,%rdx)
	nop
	addq	$56, %rsp
	ret
.L50:
	leaq	.LC5(%rip), %rax
	leaq	32(%rsp), %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC1(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
	nop
	.seh_endproc
	.align 2
	.p2align 4
	.def	bwg_wav_synth__lookup_sine_2048;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_wav_synth__lookup_sine_2048
bwg_wav_synth__lookup_sine_2048:
.LFB9:
	.seh_endprologue
	movl	%ecx, %eax
	andl	$511, %ecx
	sarl	$9, %eax
	cmpl	$1, %eax
	je	.L53
	cmpl	$2, %eax
	je	.L54
	testl	%eax, %eax
	jne	.L55
	leaq	bwg_wav_synth__quarter_sine(%rip), %rax
	movl	(%rax,%rcx,4), %eax
	nop
	ret
	.p2align 4,,10
	.p2align 3
.L54:
	leaq	bwg_wav_synth__quarter_sine(%rip), %rax
	movl	(%rax,%rcx,4), %eax
	negl	%eax
	nop
	ret
	.p2align 4,,10
	.p2align 3
.L55:
	movl	$512, %eax
	leaq	bwg_wav_synth__quarter_sine(%rip), %rdx
	subq	%rcx, %rax
	movl	(%rdx,%rax,4), %eax
	negl	%eax
	nop
	ret
	.p2align 4,,10
	.p2align 3
.L53:
	movl	$512, %eax
	leaq	bwg_wav_synth__quarter_sine(%rip), %rdx
	subq	%rcx, %rax
	movl	(%rdx,%rax,4), %eax
	nop
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.def	bwg_wav_synth__sine_at___wrapped_statements.6;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_wav_synth__sine_at___wrapped_statements.6
bwg_wav_synth__sine_at___wrapped_statements.6:
.LFB11:
	orb	$0, -4096(%rsp)
	orb	$0, -8192(%rsp)
	orb	$0, -12288(%rsp)
	orb	$0, -12328(%rsp)
	subq	$40, %rsp
	.seh_stackalloc	40
	.seh_endprologue
	movl	(%r10), %r8d
	movl	%r8d, %r9d
	shrl	$21, %r9d
	movl	%r9d, %ecx
	call	bwg_wav_synth__lookup_sine_2048
	leal	1(%r9), %ecx
	andl	$2047, %ecx
	movl	%eax, %r10d
	call	bwg_wav_synth__lookup_sine_2048
	movl	%r8d, %edx
	movslq	%r10d, %rcx
	shrl	$9, %edx
	cltq
	subq	%rcx, %rax
	andl	$4095, %edx
	imulq	%rax, %rdx
	testq	%rdx, %rdx
	leaq	4095(%rdx), %rax
	cmovns	%rdx, %rax
	sarq	$12, %rax
	addq	%rcx, %rax
	cmpq	$-32767, %rax
	jl	.L59
	cmpq	$32767, %rax
	movl	$32767, %edx
	cmovg	%edx, %eax
.L57:
	nop
	addq	$40, %rsp
	ret
	.p2align 4,,10
	.p2align 3
.L59:
	movl	$-32767, %eax
	jmp	.L57
	.seh_endproc
	.align 2
	.p2align 4
	.def	bwg_wav_synth__put_u32_le.constprop.0;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_wav_synth__put_u32_le.constprop.0
bwg_wav_synth__put_u32_le.constprop.0:
.LFB55:
	.seh_endprologue
	movq	(%rcx), %rcx
	movl	%edx, %edx
	movl	%r8d, %eax
	movb	%r8b, (%rcx,%rdx)
	shrl	$16, %r8d
	movb	%ah, 1(%rdx,%rcx)
	shrl	$24, %eax
	movb	%r8b, 2(%rcx,%rdx)
	movb	%al, 3(%rcx,%rdx)
	nop
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.def	bwg_wav_synth__put_u16_le.constprop.0;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_wav_synth__put_u16_le.constprop.0
bwg_wav_synth__put_u16_le.constprop.0:
.LFB56:
	.seh_endprologue
	movq	(%rcx), %rax
	movl	%edx, %edx
	movb	%r8b, (%rax,%rdx)
	movb	$0, 1(%rax,%rdx)
	nop
	ret
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC6:
	.ascii "Loop_Invariant failed at bwg_wav_synth.adb:470"
	.align 8
.LC7:
	.ascii "Loop_Invariant failed at bwg_wav_synth.adb:471"
	.align 8
.LC8:
	.ascii "Loop_Invariant failed at bwg_wav_synth.adb:472"
	.align 8
.LC9:
	.ascii "Loop_Invariant failed at bwg_wav_synth.adb:571"
	.align 8
.LC10:
	.ascii "Loop_Invariant failed at bwg_wav_synth.adb:573"
	.align 8
.LC11:
	.ascii "Loop_Invariant failed at bwg_wav_synth.adb:574"
	.align 8
.LC12:
	.ascii "Loop_Invariant failed at bwg_wav_synth.adb:589"
	.align 8
.LC13:
	.ascii "Loop_Invariant failed at bwg_wav_synth.adb:591"
	.text
	.align 2
	.p2align 4
	.def	bwg_wav_synth__render_wav_chunk___wrapped_statements.2;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_wav_synth__render_wav_chunk___wrapped_statements.2
bwg_wav_synth__render_wav_chunk___wrapped_statements.2:
.LFB28:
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
	orb	$0, -13256(%rsp)
	subq	$968, %rsp
	.seh_stackalloc	968
	movaps	%xmm6, 944(%rsp)
	.seh_savexmm	%xmm6, 944
	.seh_endprologue
	movl	$0, %r8d
	movq	24(%r10), %rdx
	movq	16(%r10), %rax
	movq	8(%rdx), %rbx
	movq	8(%r10), %rdx
	subq	(%rax), %rbx
	movq	8(%rdx), %rax
	movq	%r10, %r15
	movl	%r9d, 40(%rsp)
	movslq	(%rax), %r10
	movslq	4(%rax), %rax
	movq	%rax, %rcx
	addq	$1, %rax
	subq	%r10, %rax
	cmpl	%ecx, %r10d
	movq	(%rdx), %rcx
	cmovle	%rax, %r8
	xorl	%edx, %edx
	call	memset
	movl	$0, 32(%r15)
	testq	%rbx, %rbx
	jle	.L63
	movl	$4096, %eax
	movl	40(%rsp), %r9d
	movl	$0, 108(%rsp)
	cmpq	%rax, %rbx
	cmovle	%rbx, %rax
	movl	%r9d, 180(%rsp)
	movq	%rax, 96(%rsp)
	xorl	%eax, %eax
.L153:
	movl	108(%rsp), %esi
	leal	0(,%rsi,4), %edx
	cmpl	%eax, %edx
	jne	.L201
	movq	16(%r15), %r11
	movq	24(%r15), %rcx
	movq	(%r11), %rax
	movq	8(%rcx), %r10
	cmpq	%r10, %rax
	jg	.L202
	movl	8(%r11), %edx
	movl	4(%rcx), %r8d
	cmpl	%r8d, %edx
	jg	.L203
	cmpq	%r10, %rax
	je	.L63
	movslq	%edx, %rbp
	xorl	%r10d, %r10d
	cmpl	%r8d, %edx
	jge	.L70
	movl	180(%rsp), %r9d
	jmp	.L75
	.p2align 4,,10
	.p2align 3
.L71:
	cmpl	$24, %ebp
	ja	.L204
	leal	1(%rbp), %r9d
	addq	$1, %rbp
	movl	$1, %r10d
	cmpl	%ebp, %r8d
	jle	.L205
.L75:
	movq	%rbp, %rdx
	salq	$5, %rdx
	cmpq	24(%rcx,%rdx), %rax
	jge	.L71
	movl	%r9d, 180(%rsp)
	testb	%r10b, %r10b
	je	.L70
	movl	%r9d, 8(%r11)
.L70:
	movq	%rbp, %rdx
	salq	$5, %rdx
	addq	%rdx, %rcx
	movq	8(%rcx), %rdx
	movq	16(%rcx), %r8
	cmpq	%rdx, %rax
	jl	.L155
	subq	%rdx, %rax
	cqto
	movq	%rax, %rcx
	idivq	%r8
	testq	%rdx, %rdx
	je	.L77
	xorq	%r8, %rcx
	movl	$0, %eax
	cmovs	%r8, %rax
	addq	%rax, %rdx
.L77:
	movabsq	$922337203685477, %rax
	movabsq	$1844674407370954, %rcx
	addq	%rdx, %rax
	cmpq	%rax, %rcx
	jb	.L206
	imulq	$10000, %rdx, %rax
.L76:
	cqto
	pxor	%xmm0, %xmm0
	pxor	%xmm1, %xmm1
	movq	$0, 368(%rsp)
	idivq	%r8
	movaps	%xmm1, 336(%rsp)
	movaps	%xmm1, 352(%rsp)
	movaps	%xmm1, 384(%rsp)
	movaps	%xmm1, 400(%rsp)
	movaps	%xmm0, 624(%rsp)
	movaps	%xmm0, 640(%rsp)
	movaps	%xmm0, 656(%rsp)
	movaps	%xmm0, 672(%rsp)
	movaps	%xmm0, 688(%rsp)
	movl	$10000, %edx
	movaps	%xmm0, 704(%rsp)
	movaps	%xmm0, 720(%rsp)
	movaps	%xmm0, 736(%rsp)
	movaps	%xmm0, 752(%rsp)
	movaps	%xmm0, 768(%rsp)
	movaps	%xmm0, 784(%rsp)
	movaps	%xmm0, 800(%rsp)
	movaps	%xmm0, 816(%rsp)
	movaps	%xmm0, 832(%rsp)
	movaps	%xmm0, 848(%rsp)
	movaps	%xmm0, 864(%rsp)
	movaps	%xmm0, 880(%rsp)
	movaps	%xmm0, 896(%rsp)
	movaps	%xmm0, 912(%rsp)
	cmpq	%rdx, %rax
	movaps	%xmm0, 928(%rsp)
	cmovg	%rdx, %rax
	xorl	%edx, %edx
	movaps	%xmm1, 432(%rsp)
	movaps	%xmm1, 448(%rsp)
	movq	$0, 416(%rsp)
	testq	%rax, %rax
	movq	$0, 464(%rsp)
	cmovns	%rax, %rdx
	imulq	$120812, %rbp, %rsi
	movq	(%r15), %rax
	movq	%rdx, %rdi
	movl	-116180(%rax,%rsi), %ebx
	leaq	-113752(%rax,%rsi), %rcx
	movl	%ebx, 92(%rsp)
	movaps	%xmm1, 480(%rsp)
	movaps	%xmm1, 496(%rsp)
	movq	$0, 512(%rsp)
	call	bwg_curve_math__eval_curve
	movl	%edi, %edx
	movslq	%eax, %rbx
	movl	%eax, 48(%rsp)
	movl	$10000, %eax
	cmpq	%rax, %rbx
	cmovg	%rax, %rbx
	xorl	%eax, %eax
	testq	%rbx, %rbx
	cmovns	%rbx, %rax
	movq	%rax, 168(%rsp)
	movq	(%r15), %rax
	leaq	-112544(%rax,%rsi), %rcx
	call	bwg_curve_math__eval_curve
	movq	$5000, 144(%rsp)
	movslq	%eax, %rbx
	movl	%eax, 56(%rsp)
	movl	$10000, %eax
	cmpq	%rax, %rbx
	cmovg	%rax, %rbx
	xorl	%eax, %eax
	testq	%rbx, %rbx
	cmovns	%rbx, %rax
	movq	%rax, 160(%rsp)
	movq	(%r15), %rax
	movl	-111336(%rax,%rsi), %r13d
	testl	%r13d, %r13d
	jne	.L207
.L79:
	imulq	$120812, %rbp, %rdx
	movq	$5000, 152(%rsp)
	movl	-110128(%rax,%rdx), %r12d
	testl	%r12d, %r12d
	jne	.L208
.L80:
	leaq	-108920(%rax,%rsi), %rcx
	movl	%edi, %edx
	call	bwg_curve_math__eval_curve
	movl	%edi, %edx
	movslq	%eax, %rcx
	movl	$10000, %eax
	cmpq	%rax, %rcx
	movl	%ecx, 176(%rsp)
	movq	%rcx, %rbx
	cmovg	%rax, %rcx
	xorl	%eax, %eax
	testq	%rcx, %rcx
	cmovns	%rcx, %rax
	movq	%rax, 192(%rsp)
	movq	(%r15), %rax
	leaq	-107712(%rax,%rsi), %rcx
	call	bwg_curve_math__eval_curve
	movl	$0, 184(%rsp)
	movslq	%eax, %r9
	movl	%eax, 116(%rsp)
	movl	$10000, %eax
	cmpq	%rax, %r9
	cmovg	%rax, %r9
	xorl	%eax, %eax
	testq	%r9, %r9
	cmovs	%rax, %r9
	testl	%ebx, %ebx
	jg	.L209
.L81:
	movl	$0, 188(%rsp)
	movl	116(%rsp), %ebx
	testl	%ebx, %ebx
	jg	.L210
.L82:
	movl	$64, %eax
	movl	96(%rsp), %ebx
	subl	108(%rsp), %ebx
	cmpl	%eax, %ebx
	movl	92(%rsp), %r11d
	cmovle	%ebx, %eax
	movl	%eax, 104(%rsp)
	testl	%r11d, %r11d
	jg	.L211
.L83:
	movl	56(%rsp), %r8d
	movl	48(%rsp), %r10d
	movl	$0, 88(%rsp)
	movq	%r9, 200(%rsp)
	movl	108(%rsp), %ebp
	testl	%r8d, %r8d
	setg	%dl
	testl	%r10d, %r10d
	setg	%al
	orl	%eax, %edx
	movb	%dl, 115(%rsp)
	jmp	.L152
	.p2align 4,,10
	.p2align 3
.L225:
	movabsq	$922337203685477, %rax
	movabsq	$1844674407370954, %rsi
	addq	%r9, %rax
	cmpq	%rax, %rsi
	jb	.L212
	imulq	$10000, %r9, %rbx
	movabsq	$-7738430053596977435, %rax
	imulq	%rbx
	movl	$0, %eax
	leaq	(%rdx,%rbx), %r8
	sarq	$63, %rbx
	sarq	$9, %r8
	subq	%rbx, %r8
	cmovs	%rax, %r8
.L96:
	subq	$1, %rcx
	subq	%r9, %rcx
	jo	.L99
	cmpq	$881, %rcx
	jg	.L165
	movabsq	$922337203685477, %rax
	movabsq	$1844674407370954, %rsi
	addq	%rcx, %rax
	cmpq	%rax, %rsi
	jb	.L213
	imulq	$10000, %rcx, %rcx
	movabsq	$-7738430053596977435, %rax
	imulq	%rcx
	movl	$0, %eax
	addq	%rcx, %rdx
	sarq	$63, %rcx
	sarq	$9, %rdx
	subq	%rcx, %rdx
	cmovs	%rax, %rdx
.L101:
	cmpq	%rdx, %r8
	cmovle	%r8, %rdx
	movq	%rdx, %r9
.L95:
	movl	92(%rsp), %ecx
	movq	16(%r11), %r8
	xorl	%esi, %esi
	xorl	%ebx, %ebx
	testl	%ecx, %ecx
	jg	.L214
.L103:
	cmpb	$0, 115(%rsp)
	jne	.L215
.L129:
	testq	%r8, %r8
	je	.L216
	movl	$4000000000, %r10d
	imulq	$10000, %r8, %rcx
	movabsq	$-4000000000, %rax
	movabsq	$-4000000000, %rdx
	cmpq	%r10, %rsi
	cmovle	%rsi, %r10
	cmpq	%rax, %r10
	cmovl	%rax, %r10
	movl	$4000000000, %eax
	cmpq	%rax, %rbx
	cmovle	%rbx, %rax
	cmpq	%rdx, %rax
	cmovl	%rdx, %rax
	imulq	%r9, %rax
	cqto
	idivq	%rcx
	cmpq	$-32767, %rax
	jl	.L171
	cmpq	$32767, %rax
	movl	$32767, %edx
	cmovle	%eax, %edx
	movl	%edx, %r8d
.L139:
	movq	%r10, %rax
	imulq	%r9, %rax
	cqto
	idivq	%rcx
	cmpq	$-32767, %rax
	jl	.L173
	cmpq	$32767, %rax
	movl	$32767, %ebx
	cmovle	%eax, %ebx
.L140:
	movq	8(%r15), %rcx
	movl	%r12d, %edx
	movq	8(%rcx), %rax
	addl	(%rax), %edx
	jo	.L142
	testl	%edx, %edx
	js	.L217
	movdqu	(%rcx), %xmm0
	leaq	208(%rsp), %rcx
	movaps	%xmm0, 208(%rsp)
	call	bwg_wav_synth__put_i16_le
	movq	8(%r15), %rdx
	movq	8(%rdx), %rax
	addl	(%rax), %r12d
	jo	.L148
	cmpl	$2147483645, %r12d
	jg	.L148
	addl	$2, %r12d
	js	.L218
	movdqu	(%rdx), %xmm0
	movl	%ebx, %r8d
	movl	%r12d, %edx
	leaq	208(%rsp), %rcx
	movaps	%xmm0, 208(%rsp)
	call	bwg_wav_synth__put_i16_le
	movl	32(%r15), %eax
	cmpl	$2147483643, %eax
	jg	.L219
	movq	16(%r15), %rcx
	addl	$4, %eax
	movl	%eax, 32(%r15)
	movq	(%rcx), %rsi
	leaq	1(%rsi), %rdx
	cmpq	$476280000, %rdx
	ja	.L220
	addl	$1, 88(%rsp)
	addl	$1, %ebp
	movl	88(%rsp), %esi
	movq	%rdx, (%rcx)
	cmpl	%esi, 104(%rsp)
	je	.L221
.L152:
	cmpl	%ebp, 96(%rsp)
	jle	.L222
	leal	0(,%rbp,4), %r12d
	cmpl	32(%r15), %r12d
	jne	.L223
	movq	16(%r15), %r10
	movq	24(%r15), %r11
	movq	(%r10), %r9
	movq	8(%r11), %rcx
	cmpq	%rcx, %r9
	jg	.L224
	je	.L63
	testq	%rcx, %rcx
	jle	.L163
	cmpq	$881, %r9
	jle	.L225
	movl	$10000, %r8d
	jmp	.L96
	.p2align 4,,10
	.p2align 3
.L165:
	movl	$10000, %edx
	jmp	.L101
	.p2align 4,,10
	.p2align 3
.L214:
	movl	92(%rsp), %eax
	movq	%r8, 120(%rsp)
	movl	$327670000, %r13d
	movl	$1, %edi
	movl	%r12d, 136(%rsp)
	movq	%rax, 48(%rsp)
	movq	%r9, 128(%rsp)
	movl	%ebp, 140(%rsp)
	jmp	.L104
	.p2align 4,,10
	.p2align 3
.L108:
	movq	856(%rsp,%rdi,8), %rdx
	movl	$10000, %r10d
	testq	%rdx, %rdx
	jg	.L226
.L112:
	imulq	616(%rsp,%rdi,8), %r11
	movabsq	$3777893186295716171, %rax
	imulq	%r11
	sarq	$63, %r11
	sarq	$11, %rdx
	subq	%r11, %rdx
	imulq	%rdx, %rbp
	jo	.L117
	imulq	696(%rsp,%rdi,8), %r10
	movslq	40(%rsp), %r12
	movabsq	$3777893186295716171, %rax
	imulq	%r10
	sarq	$63, %r10
	sarq	$11, %rdx
	subq	%r10, %rdx
	imulq	%r12, %rdx
	jo	.L227
	addq	%rbx, %rbp
	jo	.L228
	addq	%rsi, %rdx
	jo	.L229
	movq	48(%rsp), %rax
	movq	%rbp, %rbx
	movq	%rdx, %rsi
	cmpq	%rax, %rdi
	je	.L230
	movq	%r13, %rax
	negq	%rax
	cmpq	%rax, %rbx
	jl	.L105
	cmpq	%r13, %rbx
	jg	.L105
	cmpq	%rax, %rsi
	jl	.L107
	cmpq	%r13, %rsi
	jg	.L107
	movq	16(%r15), %r10
	addq	$1, %rdi
	addq	$327670000, %r13
.L104:
	leaq	-1(%rdi), %r12
	leaq	1040(%rsp), %rcx
	movl	12(%r10,%r12,4), %eax
	leaq	240(%rsp), %r10
	movq	%rcx, 248(%rsp)
	leaq	11(%rdi), %r11
	movl	%eax, 240(%rsp)
	call	bwg_wav_synth__sine_at___wrapped_statements.6
	movq	16(%r15), %r14
	leaq	1040(%rsp), %rcx
	leaq	256(%rsp), %r10
	movslq	%eax, %rbp
	movq	%rcx, 264(%rsp)
	movl	4(%r14,%r11,4), %eax
	movl	%eax, 256(%rsp)
	call	bwg_wav_synth__sine_at___wrapped_statements.6
	movq	776(%rsp,%rdi,8), %r8
	movl	%eax, 40(%rsp)
	movl	332(%rsp,%rdi,4), %eax
	addl	%eax, 12(%r14,%r12,4)
	movl	380(%rsp,%rdi,4), %eax
	addl	%eax, 4(%r14,%r11,4)
	movl	$10000, %r11d
	testq	%r8, %r8
	jle	.L108
	leaq	19(%rdi), %rcx
	leaq	272(%rsp), %r10
	movq	%r8, 64(%rsp)
	movl	$32767, %r11d
	movl	12(%r14,%rcx,4), %eax
	movq	%rcx, 56(%rsp)
	leaq	1040(%rsp), %rcx
	movq	%rcx, 280(%rsp)
	movl	%eax, 272(%rsp)
	call	bwg_wav_synth__sine_at___wrapped_statements.6
	movq	64(%rsp), %r8
	cltq
	subq	%rax, %r11
	imulq	%r8, %r11
	jo	.L110
	movabsq	$-9223090553287868407, %rax
	movq	56(%rsp), %rcx
	imulq	%r11
	movl	$10000, %eax
	addq	%r11, %rdx
	sarq	$63, %r11
	sarq	$15, %rdx
	subq	%rdx, %r11
	movl	428(%rsp,%rdi,4), %edx
	addq	$10000, %r11
	cmpq	%rax, %r11
	cmovg	%rax, %r11
	xorl	%eax, %eax
	testq	%r11, %r11
	cmovs	%rax, %r11
	movq	16(%r15), %rax
	addl	%edx, 12(%rax,%rcx,4)
	jmp	.L108
	.p2align 4,,10
	.p2align 3
.L226:
	movq	16(%r15), %r8
	leaq	31(%rdi), %r9
	leaq	1040(%rsp), %rax
	movq	%rdx, 56(%rsp)
	leaq	288(%rsp), %r10
	movq	%r9, 72(%rsp)
	movl	4(%r8,%r9,4), %ecx
	movq	%r8, 80(%rsp)
	movq	%rax, 296(%rsp)
	movl	%ecx, 288(%rsp)
	movl	%ecx, 64(%rsp)
	call	bwg_wav_synth__sine_at___wrapped_statements.6
	movq	56(%rsp), %rdx
	movl	$32767, %r10d
	cltq
	subq	%rax, %r10
	imulq	%rdx, %r10
	jo	.L114
	movabsq	$-9223090553287868407, %rax
	movq	72(%rsp), %r9
	movq	80(%rsp), %r8
	imulq	%r10
	movl	$10000, %eax
	movl	64(%rsp), %ecx
	addq	%r10, %rdx
	sarq	$63, %r10
	sarq	$15, %rdx
	subq	%rdx, %r10
	addq	$10000, %r10
	cmpq	%rax, %r10
	cmovg	%rax, %r10
	xorl	%eax, %eax
	testq	%r10, %r10
	cmovs	%rax, %r10
	addl	476(%rsp,%rdi,4), %ecx
	movl	%ecx, 4(%r8,%r9,4)
	jmp	.L112
	.p2align 4,,10
	.p2align 3
.L215:
	movq	16(%r15), %rax
	movq	144(%rsp), %rdi
	movq	%r9, 48(%rsp)
	leaq	576(%rsp), %r10
	movq	%r8, 40(%rsp)
	movd	196(%rax), %xmm3
	movd	188(%rax), %xmm2
	movq	%rdi, 576(%rsp)
	movd	192(%rax), %xmm1
	movd	212(%rax), %xmm0
	movl	180(%rax), %eax
	punpckldq	%xmm2, %xmm1
	punpckldq	%xmm3, %xmm0
	punpcklqdq	%xmm1, %xmm0
	movl	%eax, 604(%rsp)
	movups	%xmm0, 588(%rsp)
	call	bwg_wav_synth__step_channel_noise___wrapped_statements.5
	movq	16(%r15), %rax
	movl	604(%rsp), %edx
	leaq	528(%rsp), %r10
	movq	152(%rsp), %rcx
	movslq	584(%rsp), %rdi
	movl	%edx, 180(%rax)
	movl	592(%rsp), %edx
	movd	204(%rax), %xmm1
	movd	200(%rax), %xmm5
	movq	%rcx, 528(%rsp)
	movd	600(%rsp), %xmm0
	movl	%edx, 196(%rax)
	movd	596(%rsp), %xmm4
	movl	588(%rsp), %edx
	punpckldq	%xmm5, %xmm1
	movd	208(%rax), %xmm2
	punpckldq	%xmm4, %xmm0
	movl	%edx, 212(%rax)
	movq	%xmm0, 188(%rax)
	movd	216(%rax), %xmm0
	movl	184(%rax), %eax
	punpckldq	%xmm2, %xmm0
	movl	%eax, 556(%rsp)
	punpcklqdq	%xmm1, %xmm0
	movups	%xmm0, 540(%rsp)
	call	bwg_wav_synth__step_channel_noise___wrapped_statements.5
	movq	16(%r15), %r13
	movl	556(%rsp), %eax
	movl	$10000, %r11d
	movd	552(%rsp), %xmm0
	movl	176(%rsp), %edx
	movl	%eax, 184(%r13)
	movl	544(%rsp), %eax
	movd	548(%rsp), %xmm3
	testl	%edx, %edx
	movq	40(%rsp), %r8
	movl	%eax, 208(%r13)
	movl	540(%rsp), %eax
	punpckldq	%xmm3, %xmm0
	movslq	536(%rsp), %r14
	movq	48(%rsp), %r9
	movl	%eax, 216(%r13)
	movq	%xmm0, 200(%r13)
	jg	.L231
.L130:
	movl	116(%rsp), %eax
	movl	$10000, %ecx
	testl	%eax, %eax
	jg	.L232
.L131:
	movq	168(%rsp), %rax
	imulq	%rax, %r11
	movabsq	$3777893186295716171, %rax
	mulq	%r11
	shrq	$11, %rdx
	movq	%rdx, %r10
	imulq	%rdi, %r10
	addq	%rbx, %r10
	jo	.L133
	movq	160(%rsp), %rax
	imulq	%rax, %rcx
	movabsq	$3777893186295716171, %rax
	mulq	%rcx
	movq	%rdx, %rax
	shrq	$11, %rax
	imulq	%r14, %rax
	addq	%rsi, %rax
	jo	.L233
	movq	%r10, %rbx
	movq	%rax, %rsi
	jmp	.L129
	.p2align 4,,10
	.p2align 3
.L230:
	movq	120(%rsp), %r8
	movl	136(%rsp), %r12d
	movq	128(%rsp), %r9
	movl	140(%rsp), %ebp
	jmp	.L103
	.p2align 4,,10
	.p2align 3
.L163:
	xorl	%r9d, %r9d
	jmp	.L95
.L221:
	movq	24(%r15), %rcx
	movl	104(%rsp), %ebx
	addl	%ebx, 108(%rsp)
	movl	108(%rsp), %esi
	cmpq	%rdx, 8(%rcx)
	jle	.L63
	movl	96(%rsp), %ebx
	cmpl	%ebx, %esi
	jl	.L153
.L63:
	movaps	944(%rsp), %xmm6
	nop
	addq	$968, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
.L155:
	xorl	%eax, %eax
	jmp	.L76
.L205:
	movl	%r9d, 180(%rsp)
	movl	%r9d, %ebp
	movl	%r9d, 8(%r11)
	jmp	.L70
.L232:
	movl	176(%r13), %eax
	leaq	1040(%rsp), %rcx
	movq	%r9, 48(%rsp)
	leaq	320(%rsp), %r10
	movq	%r8, 40(%rsp)
	movq	%rcx, 328(%rsp)
	movl	%eax, 320(%rsp)
	call	bwg_wav_synth__sine_at___wrapped_statements.6
	movl	$32767, %ecx
	movq	48(%rsp), %r9
	movq	40(%rsp), %r8
	cltq
	subq	%rax, %rcx
	movq	200(%rsp), %rax
	imulq	%rax, %rcx
	movabsq	$-9223090553287868407, %rax
	imulq	%rcx
	leaq	(%rdx,%rcx), %rax
	sarq	$63, %rcx
	sarq	$15, %rax
	subq	%rax, %rcx
	movl	188(%rsp), %eax
	addl	%eax, 176(%r13)
	addq	$10000, %rcx
	jmp	.L131
.L231:
	movl	172(%r13), %eax
	leaq	1040(%rsp), %rcx
	leaq	304(%rsp), %r10
	movq	%rcx, 312(%rsp)
	movl	%eax, 304(%rsp)
	call	bwg_wav_synth__sine_at___wrapped_statements.6
	movl	$32767, %ecx
	movq	16(%r15), %r13
	movq	48(%rsp), %r9
	cltq
	movq	40(%rsp), %r8
	subq	%rax, %rcx
	movq	192(%rsp), %rax
	imulq	%rax, %rcx
	movabsq	$-9223090553287868407, %rax
	imulq	%rcx
	leaq	(%rdx,%rcx), %rax
	sarq	$63, %rcx
	sarq	$15, %rax
	subq	%rax, %rcx
	movl	184(%rsp), %eax
	addl	%eax, 172(%r13)
	leaq	10000(%rcx), %r11
	jmp	.L130
.L211:
	movl	92(%rsp), %eax
	leaq	-1(%rbp), %r13
	movq	%r9, 64(%rsp)
	subq	$102880, %rsi
	imulq	$120812, %r13, %r13
	movl	$1, %ebx
	movabsq	$438612542263811039, %r12
	movq	%rax, 40(%rsp)
	jmp	.L90
	.p2align 4,,10
	.p2align 3
.L235:
	movl	$20000000, %eax
	leaq	0(%rbp,%rbp,4), %rcx
	cmpq	%rax, %r14
	cmovle	%r14, %rax
	xorl	%edx, %edx
	testq	%rax, %rax
	cmovs	%rdx, %rax
	addq	%rcx, %rcx
.L199:
	movl	$20000000, %edx
	cmpq	%rdx, %rcx
	cmovg	%rdx, %rcx
	xorl	%edx, %edx
	testq	%rcx, %rcx
	cmovs	%rdx, %rcx
	salq	$32, %rax
	xorl	%edx, %edx
	cmpq	$44099999, %rax
	jle	.L86
	shrq	$5, %rax
	mulq	%r12
	shrq	$15, %rdx
.L86:
	salq	$32, %rcx
	movl	%edx, 332(%rsp,%rbx,4)
	xorl	%edx, %edx
	cmpq	$44099999, %rcx
	jle	.L87
	shrq	$5, %rcx
	movq	%rcx, %rax
	mulq	%r12
	shrq	$15, %rdx
.L87:
	leaq	2416(%r8,%rsi), %rcx
	movl	%edx, 380(%rsp,%rbx,4)
	movl	%edi, %edx
	call	bwg_curve_math__eval_curve
	movl	$10000, %edx
	cltq
	cmpq	%rdx, %rax
	cmovg	%rdx, %rax
	xorl	%edx, %edx
	testq	%rax, %rax
	cmovs	%rdx, %rax
	movl	%edi, %edx
	movq	%rax, 616(%rsp,%rbx,8)
	movq	(%r15), %rax
	leaq	3624(%rax,%rsi), %rcx
	call	bwg_curve_math__eval_curve
	movl	$10000, %edx
	cltq
	cmpq	%rdx, %rax
	cmovg	%rdx, %rax
	xorl	%edx, %edx
	testq	%rax, %rax
	cmovs	%rdx, %rax
	movl	%edi, %edx
	movq	%rax, 696(%rsp,%rbx,8)
	movq	(%r15), %rax
	leaq	4832(%rax,%rsi), %rcx
	call	bwg_curve_math__eval_curve
	movl	$10000, %edx
	movl	%eax, %r14d
	cltq
	cmpq	%rdx, %rax
	cmovg	%rdx, %rax
	xorl	%edx, %edx
	testq	%rax, %rax
	cmovs	%rdx, %rax
	movl	%edi, %edx
	movq	%rax, 776(%rsp,%rbx,8)
	movq	(%r15), %rax
	leaq	6040(%rax,%rsi), %rcx
	call	bwg_curve_math__eval_curve
	movl	$10000, %edx
	movl	%eax, %ebp
	cltq
	cmpq	%rdx, %rax
	cmovg	%rdx, %rax
	xorl	%edx, %edx
	testq	%rax, %rax
	cmovs	%rdx, %rax
	movq	%rax, 856(%rsp,%rbx,8)
	testl	%r14d, %r14d
	jle	.L88
	movq	(%r15), %rax
	movl	%edi, %edx
	leaq	7248(%rax,%rsi), %rcx
	call	bwg_curve_math__eval_curve
	movl	$10000000, %edx
	cmpl	%edx, %eax
	cmovg	%edx, %eax
	movl	$20000, %edx
	cmpl	%edx, %eax
	cmovl	%edx, %eax
	movl	%eax, %ecx
	movl	$1000000000, %eax
	cqto
	idivq	%rcx
	salq	$27, %rax
	mulq	%r12
	shrq	$15, %rdx
	movl	%edx, 428(%rsp,%rbx,4)
.L88:
	testl	%ebp, %ebp
	jle	.L89
	movq	(%r15), %rax
	movl	%edi, %edx
	leaq	8456(%rax,%rsi), %rcx
	call	bwg_curve_math__eval_curve
	movl	$10000000, %edx
	cmpl	%edx, %eax
	cmovg	%edx, %eax
	movl	$20000, %edx
	cmpl	%edx, %eax
	cmovl	%edx, %eax
	movl	%eax, %ecx
	movl	$1000000000, %eax
	cqto
	idivq	%rcx
	salq	$27, %rax
	mulq	%r12
	shrq	$15, %rdx
	movl	%edx, 476(%rsp,%rbx,4)
.L89:
	addq	$10872, %rsi
	cmpq	40(%rsp), %rbx
	je	.L234
	addq	$1, %rbx
.L90:
	movq	(%r15), %rcx
	movl	%edi, %edx
	addq	%rsi, %rcx
	call	bwg_curve_math__eval_curve
	movl	%edi, %edx
	cltq
	leaq	(%rax,%rax,4), %rcx
	movq	(%r15), %rax
	leaq	(%rcx,%rcx), %r14
	leaq	1208(%rax,%rsi), %rcx
	call	bwg_curve_math__eval_curve
	movl	%edi, %edx
	movslq	%eax, %rbp
	movq	(%r15), %rax
	leaq	-1208(%rax,%rsi), %rcx
	call	bwg_curve_math__eval_curve
	movq	(%r15), %r8
	movl	%eax, %edx
	imulq	$10872, %rbx, %rax
	addq	%r13, %rax
	cmpb	$0, 7064(%r8,%rax)
	jne	.L235
	movslq	%edx, %rax
	movl	$20000000, %ecx
	movq	%rax, %rdx
	shrq	$63, %rdx
	addq	%rax, %rdx
	sarq	%rdx
	leaq	(%rdx,%r14), %rax
	cmpq	%rcx, %rax
	cmovg	%rcx, %rax
	xorl	%ecx, %ecx
	testq	%rax, %rax
	cmovs	%rcx, %rax
	movq	%r14, %rcx
	subq	%rdx, %rcx
	jmp	.L199
.L234:
	movq	64(%rsp), %r9
	jmp	.L83
.L208:
	leaq	-110128(%rax,%rsi), %rcx
	movl	%edi, %edx
	call	bwg_curve_math__eval_curve
	movslq	%eax, %rbx
	movl	$10000, %eax
	cmpq	%rax, %rbx
	cmovg	%rax, %rbx
	xorl	%eax, %eax
	testq	%rbx, %rbx
	cmovns	%rbx, %rax
	movq	%rax, 152(%rsp)
	movq	(%r15), %rax
	jmp	.L80
.L207:
	leaq	-111336(%rax,%rsi), %rcx
	movl	%edi, %edx
	call	bwg_curve_math__eval_curve
	movslq	%eax, %rbx
	movl	$10000, %eax
	cmpq	%rax, %rbx
	cmovg	%rax, %rbx
	xorl	%eax, %eax
	testq	%rbx, %rbx
	cmovns	%rbx, %rax
	movq	%rax, 144(%rsp)
	movq	(%r15), %rax
	jmp	.L79
.L210:
	movq	(%r15), %rax
	movl	%edi, %edx
	movq	%r9, 40(%rsp)
	leaq	-105296(%rax,%rsi), %rcx
	call	bwg_curve_math__eval_curve
	movl	$10000000, %ecx
	movq	40(%rsp), %r9
	cmpl	%ecx, %eax
	cmovle	%eax, %ecx
	movl	$20000, %eax
	cmpl	%eax, %ecx
	cmovl	%eax, %ecx
	movl	$1000000000, %eax
	cqto
	idivq	%rcx
	movabsq	$438612542263811039, %rcx
	salq	$27, %rax
	mulq	%rcx
	shrq	$15, %rdx
	movl	%edx, 188(%rsp)
	jmp	.L82
.L209:
	movq	(%r15), %rax
	movl	%edi, %edx
	movq	%r9, 40(%rsp)
	leaq	-106504(%rax,%rsi), %rcx
	call	bwg_curve_math__eval_curve
	movl	$10000000, %ecx
	movq	40(%rsp), %r9
	cmpl	%ecx, %eax
	cmovle	%eax, %ecx
	movl	$20000, %eax
	cmpl	%eax, %ecx
	cmovl	%eax, %ecx
	movl	$1000000000, %eax
	cqto
	idivq	%rcx
	movabsq	$438612542263811039, %rcx
	salq	$27, %rax
	mulq	%rcx
	shrq	$15, %rdx
	movl	%edx, 184(%rsp)
	jmp	.L81
.L107:
	leaq	.LC13(%rip), %rax
.L200:
	movq	%rax, 224(%rsp)
	leaq	224(%rsp), %rcx
	leaq	.LC1(%rip), %rax
	movq	%rax, 232(%rsp)
	call	system__assertions__raise_assert_failure
.L105:
	leaq	.LC12(%rip), %rax
	jmp	.L200
.L173:
	movl	$-32767, %ebx
	jmp	.L140
.L171:
	movl	$-32767, %r8d
	jmp	.L139
.L229:
	movl	$626, %edx
	leaq	.LC4(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L117:
	movl	$622, %edx
	leaq	.LC4(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L227:
	movl	$623, %edx
	leaq	.LC4(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L228:
	movl	$625, %edx
	leaq	.LC4(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L114:
	movl	$614, %edx
	leaq	.LC4(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L110:
	movl	$605, %edx
	leaq	.LC4(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L148:
	movl	$688, %edx
	leaq	.LC4(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L204:
	testb	%r10b, %r10b
	je	.L74
	movl	%r9d, 8(%r11)
.L74:
	movl	$482, %edx
	leaq	.LC4(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L201:
	leaq	.LC6(%rip), %rax
	jmp	.L200
.L212:
	movl	$431, %edx
	leaq	.LC4(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L224:
	leaq	.LC11(%rip), %rax
	jmp	.L200
.L223:
	leaq	.LC10(%rip), %rax
	jmp	.L200
.L222:
	leaq	.LC9(%rip), %rax
	jmp	.L200
.L206:
	movl	$494, %edx
	leaq	.LC4(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L216:
	movl	$683, %edx
	leaq	.LC4(%rip), %rcx
	call	__gnat_rcheck_CE_Divide_By_Zero
.L213:
	movl	$437, %edx
	leaq	.LC4(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L99:
	movl	$434, %edx
	leaq	.LC4(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L220:
	movl	$692, %edx
	leaq	.LC4(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L217:
	movl	$687, %edx
	leaq	.LC4(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L142:
	movl	$687, %edx
	leaq	.LC4(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L233:
	movl	$668, %edx
	leaq	.LC4(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L219:
	movl	$690, %edx
	leaq	.LC4(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L218:
	movl	$688, %edx
	leaq	.LC4(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L203:
	leaq	.LC8(%rip), %rax
	jmp	.L200
.L202:
	leaq	.LC7(%rip), %rax
	jmp	.L200
.L133:
	movl	$667, %edx
	leaq	.LC4(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
	nop
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_wav_synth__stage_spanIP
	.def	bwg_wav_synth__stage_spanIP;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_wav_synth__stage_spanIP
bwg_wav_synth__stage_spanIP:
.LFB2:
	.seh_endprologue
	movdqa	.LC14(%rip), %xmm0
	movl	$1, (%rcx)
	movq	$0, 24(%rcx)
	movups	%xmm0, 8(%rcx)
	nop
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_wav_synth__Tstage_span_arrayBIP
	.def	bwg_wav_synth__Tstage_span_arrayBIP;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_wav_synth__Tstage_span_arrayBIP
bwg_wav_synth__Tstage_span_arrayBIP:
.LFB3:
	.seh_endprologue
	movq	8(%rcx), %rax
	movq	(%rcx), %r9
	movl	(%rax), %edx
	movl	4(%rax), %eax
	cmpl	%eax, %edx
	jg	.L237
	movslq	%edx, %r8
	subl	%edx, %eax
	movdqa	.LC14(%rip), %xmm0
	leaq	8(%r9), %rcx
	leaq	1(%r8,%rax), %r10
	movq	%r8, %rdx
	.p2align 6
	.p2align 4
	.p2align 3
.L239:
	movq	%rdx, %rax
	addq	$1, %rdx
	addq	$32, %rcx
	subq	%r8, %rax
	salq	$5, %rax
	movl	$1, (%rax,%r9)
	movups	%xmm0, -32(%rcx)
	movq	$0, 24(%rax,%r9)
	cmpq	%r10, %rdx
	jne	.L239
.L237:
	nop
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_wav_synth__wav_render_planIP
	.def	bwg_wav_synth__wav_render_planIP;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_wav_synth__wav_render_planIP
bwg_wav_synth__wav_render_planIP:
.LFB4:
	.seh_endprologue
	movdqa	.LC15(%rip), %xmm0
	movl	$1, %eax
	movb	$1, (%rcx)
	movl	$0, 4(%rcx)
	movb	$0, 24(%rcx)
	movl	$0, 28(%rcx)
	movups	%xmm0, 8(%rcx)
	movdqa	.LC14(%rip), %xmm0
	.p2align 6
	.p2align 4
	.p2align 3
.L242:
	movq	%rax, %rdx
	salq	$5, %rdx
	movl	$1, (%rdx,%rcx)
	movq	%rax, %rdx
	addq	$1, %rax
	salq	$5, %rdx
	movq	$0, 24(%rcx,%rdx)
	movups	%xmm0, 8(%rcx,%rdx)
	cmpq	$26, %rax
	jne	.L242
	nop
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_wav_synth__Tvoice_phase_arrayBIP
	.def	bwg_wav_synth__Tvoice_phase_arrayBIP;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_wav_synth__Tvoice_phase_arrayBIP
bwg_wav_synth__Tvoice_phase_arrayBIP:
.LFB5:
	.seh_endprologue
	nop
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_wav_synth__synth_stateIP
	.def	bwg_wav_synth__synth_stateIP;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_wav_synth__synth_stateIP
bwg_wav_synth__synth_stateIP:
.LFB6:
	.seh_endprologue
	movdqa	.LC16(%rip), %xmm1
	pxor	%xmm0, %xmm0
	movq	$0, (%rcx)
	movl	$1, 8(%rcx)
	movups	%xmm0, 12(%rcx)
	movups	%xmm0, 28(%rcx)
	movups	%xmm0, 44(%rcx)
	movups	%xmm0, 60(%rcx)
	movups	%xmm0, 76(%rcx)
	movups	%xmm0, 92(%rcx)
	movups	%xmm0, 108(%rcx)
	movups	%xmm0, 124(%rcx)
	movups	%xmm0, 140(%rcx)
	movups	%xmm0, 156(%rcx)
	movups	%xmm1, 172(%rcx)
	movups	%xmm0, 188(%rcx)
	movups	%xmm0, 204(%rcx)
	nop
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_wav_synth__Tbps_voice_arrBIP
	.def	bwg_wav_synth__Tbps_voice_arrBIP;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_wav_synth__Tbps_voice_arrBIP
bwg_wav_synth__Tbps_voice_arrBIP:
.LFB7:
	.seh_endprologue
	nop
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_wav_synth__Tphase_inc_arrBIP
	.def	bwg_wav_synth__Tphase_inc_arrBIP;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_wav_synth__Tphase_inc_arrBIP
bwg_wav_synth__Tphase_inc_arrBIP:
.LFB8:
	.seh_endprologue
	nop
	ret
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC18:
	.ascii "Loop_Invariant failed at bwg_wav_synth.adb:214"
	.align 8
.LC19:
	.ascii "Loop_Invariant failed at bwg_wav_synth.adb:215"
	.align 8
.LC20:
	.ascii "Loop_Invariant failed at bwg_wav_synth.adb:262"
	.align 8
.LC21:
	.ascii "Loop_Invariant failed at bwg_wav_synth.adb:271"
	.text
	.align 2
	.p2align 4
	.globl	bwg_wav_synth__plan_wav_render
	.def	bwg_wav_synth__plan_wav_render;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_wav_synth__plan_wav_render
bwg_wav_synth__plan_wav_render:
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
	orb	$0, -12408(%rsp)
	subq	$120, %rsp
	.seh_stackalloc	120
	.seh_endprologue
	movdqa	.LC15(%rip), %xmm0
	movl	$1, %eax
	movb	$1, (%r9)
	movq	%rcx, %r10
	movl	%edx, %r13d
	movl	%r8d, %edi
	movl	$0, 4(%r9)
	movq	%r9, %rsi
	movb	$0, 24(%r9)
	movl	$0, 28(%r9)
	movups	%xmm0, 8(%r9)
	movdqa	.LC14(%rip), %xmm0
	.p2align 6
	.p2align 4
	.p2align 3
.L249:
	movq	%rax, %rcx
	addq	$1, %rax
	salq	$5, %rcx
	movl	$1, (%rsi,%rcx)
	movq	$0, 24(%rsi,%rcx)
	movups	%xmm0, 8(%rsi,%rcx)
	cmpq	$26, %rax
	jne	.L249
	movl	4360(%r10), %eax
	testl	%eax, %eax
	je	.L248
	cmpl	$25, %eax
	ja	.L288
	movq	%rax, 80(%rsp)
	movl	$1, %ebp
	movq	%r10, %rdx
	xorl	%r11d, %r11d
	movb	$0, 95(%rsp)
	movb	%r13b, 200(%rsp)
	xorl	%r13d, %r13d
	movl	%edi, 208(%rsp)
	movq	%rbp, %rdi
	movq	%rsi, 216(%rsp)
	movl	$10000, %esi
.L253:
	imulq	$120812, %rdi, %rax
	addq	%r10, %rax
	movl	-116172(%rax), %r9d
	movl	-116176(%rax), %r8d
	movl	$1000000, %eax
	testl	%r9d, %r9d
	jne	.L254
	cmpl	%eax, %r8d
	cmovbe	%r8d, %eax
	imulq	$26460, %rax, %rax
	movq	%rax, %rcx
.L255:
	movabsq	$10000000000000, %rbx
	leaq	0(%r13,%rcx), %r9
	subq	%rcx, %rbx
	cmpq	%rbx, %r13
	movabsq	$10000000000000, %r13
	cmovle	%r9, %r13
	testl	%r8d, %r8d
	je	.L275
	movl	$476280000, %r8d
	subq	%rcx, %r8
	cmpq	%r8, %r11
	jg	.L276
	leaq	(%r11,%rcx), %r8
	cmpq	$476280000, %r8
	jg	.L289
.L258:
	imulq	$120812, %rdi, %r14
	movq	%rdi, %rcx
	movq	%r8, 56(%rsp)
	xorl	%r12d, %r12d
	salq	$5, %rcx
	addq	216(%rsp), %rcx
	movq	%r13, 64(%rsp)
	leaq	8268(%rdx), %r15
	movq	%rax, 16(%rcx)
	leaq	7060(%rdx), %rax
	movl	%edi, (%rcx)
	addq	%r10, %r14
	movq	%r11, 8(%rcx)
	movq	%r8, 24(%rcx)
	movq	%rax, 32(%rsp)
	movq	%r15, 40(%rsp)
	movq	%rdx, 48(%rsp)
	movq	%rdi, 72(%rsp)
	movq	%r10, 192(%rsp)
	jmp	.L265
	.p2align 4,,10
	.p2align 3
.L262:
	cmpq	%r13, %rsi
	cmovl	%r13, %rsi
	addl	$625, %r12d
	cmpl	$10625, %r12d
	je	.L290
.L265:
	leaq	-10000(%rsi), %rax
	cmpq	$100000, %rax
	ja	.L291
	movq	32(%rsp), %rcx
	movl	%r12d, %edx
	call	bwg_curve_math__eval_curve
	movq	40(%rsp), %rcx
	movl	%r12d, %edx
	movslq	%eax, %rbx
	call	bwg_curve_math__eval_curve
	movl	-116180(%r14), %edx
	cmpl	$10, %edx
	ja	.L292
	movl	$10000, %ecx
	cltq
	cmpq	%rcx, %rbx
	cmovg	%rcx, %rbx
	cmpq	%rcx, %rax
	cmovg	%rcx, %rax
	cmpq	%rax, %rbx
	cmovge	%rbx, %rax
	movq	%rax, %r13
	xorl	%eax, %eax
	testq	%r13, %r13
	cmovs	%rax, %r13
	testl	%edx, %edx
	je	.L262
	movq	48(%rsp), %rax
	leal	-1(%rdx), %ebp
	xorl	%r15d, %r15d
	imulq	$10000, %rbp, %rbp
	leaq	20348(%rax), %rdi
	jmp	.L263
	.p2align 4,,10
	.p2align 3
.L277:
	addq	$10000, %r15
.L263:
	movl	%r12d, %edx
	movq	%rdi, %rcx
	call	bwg_curve_math__eval_curve
	leaq	1208(%rdi), %rcx
	movl	%r12d, %edx
	movl	%eax, %ebx
	call	bwg_curve_math__eval_curve
	movl	$10000, %edx
	movl	$10000, %ecx
	cltq
	cmpq	%rdx, %rax
	cmovg	%rdx, %rax
	movslq	%ebx, %rdx
	cmpq	%rcx, %rdx
	cmovg	%rcx, %rdx
	cmpq	%rdx, %rax
	cmovl	%rdx, %rax
	xorl	%edx, %edx
	testq	%rax, %rax
	cmovs	%rdx, %rax
	addq	%rax, %r13
	cmpq	%r15, %rbp
	je	.L262
	leaq	20000(%r15), %rax
	addq	$10872, %rdi
	cmpq	%rax, %r13
	jle	.L277
	leaq	.LC21(%rip), %rax
.L287:
	movq	%rax, 96(%rsp)
	leaq	96(%rsp), %rcx
	leaq	.LC1(%rip), %rax
	movq	%rax, 104(%rsp)
	call	system__assertions__raise_assert_failure
.L290:
	movq	56(%rsp), %r8
	movq	64(%rsp), %r13
	movq	48(%rsp), %rdx
	movq	72(%rsp), %rdi
	movq	192(%rsp), %r10
	cmpq	%rdi, 80(%rsp)
	je	.L293
	movabsq	$10000000000000, %rax
	cmpq	%rax, %r13
	jg	.L294
	leaq	-10000(%rsi), %rax
	addq	$1, %rdi
	addq	$120812, %rdx
	cmpq	$100000, %rax
	ja	.L295
	movq	%r8, %r11
	jmp	.L253
.L254:
	cmpl	$10000, %r9d
	jbe	.L256
	cmpl	%eax, %r8d
	movb	$1, 95(%rsp)
	cmovbe	%r8d, %eax
	movl	%eax, %ecx
	imulq	$26460, %rcx, %rax
	imulq	$264600000, %rcx, %rcx
	jmp	.L255
.L275:
	movq	%r11, %r8
	movl	$1, %eax
	jmp	.L258
.L276:
	movl	$476280000, %r8d
	jmp	.L258
.L256:
	cmpl	%eax, %r8d
	movl	%r9d, %ecx
	cmovbe	%r8d, %eax
	imulq	$26460, %rax, %rax
	imulq	%rax, %rcx
	cmpl	$99, %r9d
	seta	%r9b
	orb	%r9b, 95(%rsp)
	jmp	.L255
.L293:
	movq	%r13, %rcx
	movq	%rsi, %rbx
	movl	208(%rsp), %edi
	movzbl	200(%rsp), %r13d
	movq	216(%rsp), %rsi
	testq	%r8, %r8
	je	.L296
	movabsq	$1713330243218011869, %rax
	mulq	%rcx
	shrq	$12, %rdx
	movl	%edx, 28(%rsi)
	testl	%edi, %edi
	jle	.L268
	movl	$10800, %eax
	cmpl	%eax, %edi
	cmovle	%edi, %eax
	imulq	$44100, %rax, %rax
	cmpq	%rax, %r8
	jle	.L271
	movb	$1, 24(%rsi)
.L270:
	movl	4360(%r10), %edx
	movq	%rax, 8(%rsi)
	movl	%edx, 4(%rsi)
	testb	%r13b, %r13b
	je	.L278
	leaq	-10000(%rbx), %rax
	cmpq	$100000, %rax
	ja	.L297
.L272:
	movq	%rbx, 16(%rsi)
	movb	$0, (%rsi)
.L248:
	nop
	addq	$120, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
.L296:
	movb	$2, (%rsi)
	jmp	.L248
.L297:
	movl	$329, %edx
	leaq	.LC4(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
	.p2align 4,,10
	.p2align 3
.L278:
	movl	$10000, %ebx
	jmp	.L272
.L271:
	movq	%r8, %rax
	jmp	.L270
.L268:
	cmpq	$26460000, %r8
	setg	%al
	testb	%al, 95(%rsp)
	je	.L271
	movb	$1, 24(%rsi)
	movl	$26460000, %eax
	jmp	.L270
.L295:
	leaq	.LC19(%rip), %rax
	jmp	.L287
.L294:
	leaq	.LC18(%rip), %rax
	jmp	.L287
	.p2align 4,,10
	.p2align 3
.L292:
	movl	$270, %edx
	leaq	.LC4(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
.L291:
	leaq	.LC20(%rip), %rax
	jmp	.L287
.L289:
	movl	$250, %edx
	leaq	.LC4(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L288:
	movl	$212, %edx
	leaq	.LC4(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
	nop
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_wav_synth__init_synth
	.def	bwg_wav_synth__init_synth;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_wav_synth__init_synth
bwg_wav_synth__init_synth:
.LFB19:
	.seh_endprologue
	pxor	%xmm0, %xmm0
	xorl	%eax, %eax
	movups	%xmm0, 160(%rcx)
	movups	%xmm0, 176(%rcx)
	movups	%xmm0, 192(%rcx)
	movups	%xmm0, 208(%rcx)
.L299:
	movl	%eax, %edx
	addl	$64, %eax
	movups	%xmm0, (%rcx,%rdx)
	movups	%xmm0, 16(%rcx,%rdx)
	movups	%xmm0, 32(%rcx,%rdx)
	movups	%xmm0, 48(%rcx,%rdx)
	cmpl	$192, %eax
	jb	.L299
	movabsq	$-7046029256216521096, %rax
	movl	$1, 8(%rcx)
	movq	%rax, 180(%rcx)
	nop
	ret
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC2:
	.long	0
	.long	43
	.text
	.align 2
	.p2align 4
	.globl	bwg_wav_synth__make_wav_header
	.def	bwg_wav_synth__make_wav_header;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_wav_synth__make_wav_header
bwg_wav_synth__make_wav_header:
.LFB24:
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
	movq	%rcx, %rsi
	movq	%rdx, %rbx
	movl	$52, %ecx
	movl	$4, %edx
	call	system__secondary_stack__ss_allocate
	pxor	%xmm0, %xmm0
	movups	%xmm0, (%rax)
	movq	%rax, %r9
	movl	$0, 48(%rax)
	movl	$43, 4(%rax)
	movups	%xmm0, 16(%rax)
	movups	%xmm0, 32(%rax)
	testq	%rbx, %rbx
	js	.L303
	leaq	0(,%rbx,4), %rdx
	movl	$4294967295, %eax
	cmpq	%rax, %rdx
	jg	.L303
	movl	$1179011410, 8(%r9)
	leaq	.LC2(%rip), %rdx
	leaq	8(%r9), %r10
	movq	%rdx, 40(%rsp)
	leaq	32(%rsp), %rcx
	movl	$4, %edx
	leal	36(,%rbx,4), %r8d
	movq	%r10, 32(%rsp)
	call	bwg_wav_synth__put_u32_le.constprop.0
	leaq	32(%rsp), %rcx
	movabsq	$2338614392529502551, %rax
	leaq	.LC2(%rip), %rdx
	movq	%rax, 16(%r9)
	movl	$16, %r8d
	movq	%rdx, 40(%rsp)
	movl	$16, %edx
	movq	%r10, 32(%rsp)
	call	bwg_wav_synth__put_u32_le.constprop.0
	leaq	32(%rsp), %rcx
	movl	$1, %r8d
	leaq	.LC2(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	$20, %edx
	movq	%r10, 32(%rsp)
	call	bwg_wav_synth__put_u16_le.constprop.0
	movl	$2, %r8d
	movq	%r10, 32(%rsp)
	leaq	.LC2(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	$22, %edx
	call	bwg_wav_synth__put_u16_le.constprop.0
	movl	$44100, %r8d
	movq	%r10, 32(%rsp)
	leaq	.LC2(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	$24, %edx
	call	bwg_wav_synth__put_u32_le.constprop.0
	leaq	32(%rsp), %rcx
	movl	$176400, %r8d
	leaq	.LC2(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	$28, %edx
	movq	%r10, 32(%rsp)
	call	bwg_wav_synth__put_u32_le.constprop.0
	leaq	32(%rsp), %rcx
	movl	$4, %r8d
	leaq	.LC2(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	$32, %edx
	movq	%r10, 32(%rsp)
	call	bwg_wav_synth__put_u16_le.constprop.0
	movl	$16, %r8d
	movq	%r10, 32(%rsp)
	leaq	.LC2(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	$34, %edx
	call	bwg_wav_synth__put_u16_le.constprop.0
	movl	$1635017060, 44(%r9)
	leaq	.LC2(%rip), %rdx
	leal	0(,%rbx,4), %r8d
	movq	%rdx, 40(%rsp)
	movl	$40, %edx
	movq	%r10, 32(%rsp)
	call	bwg_wav_synth__put_u32_le.constprop.0
	movq	%rsi, %rax
	movq	%r10, (%rsi)
	movq	%r9, 8(%rsi)
	nop
	addq	$56, %rsp
	popq	%rbx
	popq	%rsi
	ret
.L303:
	movl	$388, %edx
	leaq	.LC4(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
	nop
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC28:
	.ascii "failed precondition from bwg_wav_synth.ads:89"
	.align 8
.LC29:
	.ascii "failed precondition from bwg_wav_synth.ads:90"
	.align 8
.LC30:
	.ascii "failed precondition from bwg_wav_synth.ads:91"
	.align 8
.LC31:
	.ascii "failed precondition from bwg_wav_synth.ads:92"
	.align 8
.LC32:
	.ascii "failed precondition from bwg_wav_synth.ads:93"
	.align 8
.LC33:
	.ascii "failed postcondition from bwg_wav_synth.ads:94"
	.align 8
.LC34:
	.ascii "failed postcondition from bwg_wav_synth.ads:95"
	.align 8
.LC35:
	.ascii "failed postcondition from bwg_wav_synth.ads:96"
	.align 8
.LC3:
	.long	1
	.long	45
	.text
	.align 2
	.p2align 4
	.globl	bwg_wav_synth__render_wav_chunk
	.def	bwg_wav_synth__render_wav_chunk;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_wav_synth__render_wav_chunk
bwg_wav_synth__render_wav_chunk:
.LFB27:
	orb	$0, -4096(%rsp)
	orb	$0, -8192(%rsp)
	orb	$0, -12288(%rsp)
	orb	$0, -12408(%rsp)
	subq	$120, %rsp
	.seh_stackalloc	120
	.seh_endprologue
	movdqu	(%r9), %xmm0
	leaq	128(%rsp), %rax
	movq	%rcx, 64(%rsp)
	movq	%rax, 104(%rsp)
	leaq	48(%rsp), %rax
	movq	%rax, 72(%rsp)
	movaps	%xmm0, 48(%rsp)
	cmpb	$0, (%rdx)
	jne	.L316
	movl	4(%rdx), %eax
	testl	%eax, %eax
	jle	.L317
	cmpl	8(%r8), %eax
	jl	.L318
	movq	56(%rsp), %rax
	movl	(%rax), %ecx
	testl	%ecx, %ecx
	jne	.L319
	cmpl	$16382, 4(%rax)
	jle	.L320
	leaq	64(%rsp), %r10
	movq	%rdx, 88(%rsp)
	movq	%r8, 80(%rsp)
	call	bwg_wav_synth__render_wav_chunk___wrapped_statements.2
	movq	88(%rsp), %rax
	movq	80(%rsp), %rdx
	movl	4(%rax), %eax
	cmpl	%eax, 8(%rdx)
	jg	.L321
	movl	96(%rsp), %eax
	cmpl	$16384, %eax
	jg	.L322
	testb	$3, %al
	jne	.L323
	nop
	addq	$120, %rsp
	ret
.L316:
	leaq	.LC28(%rip), %rax
.L314:
	movq	%rax, 32(%rsp)
	leaq	32(%rsp), %rcx
	leaq	.LC3(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
.L323:
	leaq	.LC35(%rip), %rax
.L315:
	movq	%rax, 32(%rsp)
	leaq	32(%rsp), %rcx
	leaq	.LC1(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
.L322:
	leaq	.LC34(%rip), %rax
	jmp	.L315
.L321:
	leaq	.LC33(%rip), %rax
	jmp	.L315
.L320:
	leaq	.LC32(%rip), %rax
	jmp	.L314
.L319:
	leaq	.LC31(%rip), %rax
	jmp	.L314
.L318:
	leaq	.LC30(%rip), %rax
	jmp	.L314
.L317:
	leaq	.LC29(%rip), %rax
	jmp	.L314
	.seh_endproc
	.globl	bwg_wav_synth__quarter_sine
	.section .rdata,"dr"
	.align 32
bwg_wav_synth__quarter_sine:
	.long	0
	.long	101
	.long	201
	.long	302
	.long	402
	.long	503
	.long	603
	.long	704
	.long	804
	.long	905
	.long	1005
	.long	1106
	.long	1206
	.long	1307
	.long	1407
	.long	1507
	.long	1608
	.long	1708
	.long	1809
	.long	1909
	.long	2009
	.long	2110
	.long	2210
	.long	2310
	.long	2410
	.long	2511
	.long	2611
	.long	2711
	.long	2811
	.long	2911
	.long	3012
	.long	3112
	.long	3212
	.long	3312
	.long	3412
	.long	3512
	.long	3612
	.long	3712
	.long	3811
	.long	3911
	.long	4011
	.long	4111
	.long	4210
	.long	4310
	.long	4410
	.long	4509
	.long	4609
	.long	4708
	.long	4808
	.long	4907
	.long	5007
	.long	5106
	.long	5205
	.long	5305
	.long	5404
	.long	5503
	.long	5602
	.long	5701
	.long	5800
	.long	5899
	.long	5998
	.long	6096
	.long	6195
	.long	6294
	.long	6393
	.long	6491
	.long	6590
	.long	6688
	.long	6786
	.long	6885
	.long	6983
	.long	7081
	.long	7179
	.long	7277
	.long	7375
	.long	7473
	.long	7571
	.long	7669
	.long	7767
	.long	7864
	.long	7962
	.long	8059
	.long	8157
	.long	8254
	.long	8351
	.long	8448
	.long	8545
	.long	8642
	.long	8739
	.long	8836
	.long	8933
	.long	9030
	.long	9126
	.long	9223
	.long	9319
	.long	9416
	.long	9512
	.long	9608
	.long	9704
	.long	9800
	.long	9896
	.long	9992
	.long	10087
	.long	10183
	.long	10278
	.long	10374
	.long	10469
	.long	10564
	.long	10659
	.long	10754
	.long	10849
	.long	10944
	.long	11039
	.long	11133
	.long	11228
	.long	11322
	.long	11417
	.long	11511
	.long	11605
	.long	11699
	.long	11793
	.long	11886
	.long	11980
	.long	12074
	.long	12167
	.long	12260
	.long	12353
	.long	12446
	.long	12539
	.long	12632
	.long	12725
	.long	12817
	.long	12910
	.long	13002
	.long	13094
	.long	13187
	.long	13279
	.long	13370
	.long	13462
	.long	13554
	.long	13645
	.long	13736
	.long	13828
	.long	13919
	.long	14010
	.long	14101
	.long	14191
	.long	14282
	.long	14372
	.long	14462
	.long	14553
	.long	14643
	.long	14732
	.long	14822
	.long	14912
	.long	15001
	.long	15090
	.long	15180
	.long	15269
	.long	15358
	.long	15446
	.long	15535
	.long	15623
	.long	15712
	.long	15800
	.long	15888
	.long	15976
	.long	16063
	.long	16151
	.long	16238
	.long	16325
	.long	16413
	.long	16499
	.long	16586
	.long	16673
	.long	16759
	.long	16846
	.long	16932
	.long	17018
	.long	17104
	.long	17189
	.long	17275
	.long	17360
	.long	17445
	.long	17530
	.long	17615
	.long	17700
	.long	17784
	.long	17869
	.long	17953
	.long	18037
	.long	18121
	.long	18204
	.long	18288
	.long	18371
	.long	18454
	.long	18537
	.long	18620
	.long	18703
	.long	18785
	.long	18868
	.long	18950
	.long	19032
	.long	19113
	.long	19195
	.long	19276
	.long	19357
	.long	19438
	.long	19519
	.long	19600
	.long	19680
	.long	19761
	.long	19841
	.long	19921
	.long	20000
	.long	20080
	.long	20159
	.long	20238
	.long	20317
	.long	20396
	.long	20475
	.long	20553
	.long	20631
	.long	20709
	.long	20787
	.long	20865
	.long	20942
	.long	21019
	.long	21096
	.long	21173
	.long	21250
	.long	21326
	.long	21403
	.long	21479
	.long	21554
	.long	21630
	.long	21705
	.long	21781
	.long	21856
	.long	21930
	.long	22005
	.long	22079
	.long	22154
	.long	22227
	.long	22301
	.long	22375
	.long	22448
	.long	22521
	.long	22594
	.long	22667
	.long	22739
	.long	22812
	.long	22884
	.long	22956
	.long	23027
	.long	23099
	.long	23170
	.long	23241
	.long	23311
	.long	23382
	.long	23452
	.long	23522
	.long	23592
	.long	23662
	.long	23731
	.long	23801
	.long	23870
	.long	23938
	.long	24007
	.long	24075
	.long	24143
	.long	24211
	.long	24279
	.long	24346
	.long	24413
	.long	24480
	.long	24547
	.long	24613
	.long	24680
	.long	24746
	.long	24811
	.long	24877
	.long	24942
	.long	25007
	.long	25072
	.long	25137
	.long	25201
	.long	25265
	.long	25329
	.long	25393
	.long	25456
	.long	25519
	.long	25582
	.long	25645
	.long	25708
	.long	25770
	.long	25832
	.long	25893
	.long	25955
	.long	26016
	.long	26077
	.long	26138
	.long	26198
	.long	26259
	.long	26319
	.long	26378
	.long	26438
	.long	26497
	.long	26556
	.long	26615
	.long	26674
	.long	26732
	.long	26790
	.long	26848
	.long	26905
	.long	26962
	.long	27019
	.long	27076
	.long	27133
	.long	27189
	.long	27245
	.long	27300
	.long	27356
	.long	27411
	.long	27466
	.long	27521
	.long	27575
	.long	27629
	.long	27683
	.long	27737
	.long	27790
	.long	27843
	.long	27896
	.long	27949
	.long	28001
	.long	28053
	.long	28105
	.long	28157
	.long	28208
	.long	28259
	.long	28310
	.long	28360
	.long	28411
	.long	28460
	.long	28510
	.long	28560
	.long	28609
	.long	28658
	.long	28706
	.long	28755
	.long	28803
	.long	28850
	.long	28898
	.long	28945
	.long	28992
	.long	29039
	.long	29085
	.long	29131
	.long	29177
	.long	29223
	.long	29268
	.long	29313
	.long	29358
	.long	29403
	.long	29447
	.long	29491
	.long	29534
	.long	29578
	.long	29621
	.long	29664
	.long	29706
	.long	29749
	.long	29791
	.long	29832
	.long	29874
	.long	29915
	.long	29956
	.long	29997
	.long	30037
	.long	30077
	.long	30117
	.long	30156
	.long	30195
	.long	30234
	.long	30273
	.long	30311
	.long	30349
	.long	30387
	.long	30424
	.long	30462
	.long	30498
	.long	30535
	.long	30571
	.long	30607
	.long	30643
	.long	30679
	.long	30714
	.long	30749
	.long	30783
	.long	30818
	.long	30852
	.long	30885
	.long	30919
	.long	30952
	.long	30985
	.long	31017
	.long	31050
	.long	31082
	.long	31113
	.long	31145
	.long	31176
	.long	31206
	.long	31237
	.long	31267
	.long	31297
	.long	31327
	.long	31356
	.long	31385
	.long	31414
	.long	31442
	.long	31470
	.long	31498
	.long	31526
	.long	31553
	.long	31580
	.long	31607
	.long	31633
	.long	31659
	.long	31685
	.long	31710
	.long	31736
	.long	31760
	.long	31785
	.long	31809
	.long	31833
	.long	31857
	.long	31880
	.long	31903
	.long	31926
	.long	31949
	.long	31971
	.long	31993
	.long	32014
	.long	32036
	.long	32057
	.long	32077
	.long	32098
	.long	32118
	.long	32137
	.long	32157
	.long	32176
	.long	32195
	.long	32213
	.long	32232
	.long	32250
	.long	32267
	.long	32285
	.long	32302
	.long	32318
	.long	32335
	.long	32351
	.long	32367
	.long	32382
	.long	32397
	.long	32412
	.long	32427
	.long	32441
	.long	32455
	.long	32469
	.long	32482
	.long	32495
	.long	32508
	.long	32521
	.long	32533
	.long	32545
	.long	32556
	.long	32567
	.long	32578
	.long	32589
	.long	32599
	.long	32609
	.long	32619
	.long	32628
	.long	32637
	.long	32646
	.long	32655
	.long	32663
	.long	32671
	.long	32678
	.long	32685
	.long	32692
	.long	32699
	.long	32705
	.long	32711
	.long	32717
	.long	32722
	.long	32728
	.long	32732
	.long	32737
	.long	32741
	.long	32745
	.long	32748
	.long	32752
	.long	32755
	.long	32757
	.long	32759
	.long	32761
	.long	32763
	.long	32765
	.long	32766
	.long	32766
	.long	32767
	.long	32767
	.globl	bwg_wav_synth__wav_statusN
	.align 4
bwg_wav_synth__wav_statusN:
	.byte	1
	.byte	7
	.byte	20
	.byte	37
	.globl	bwg_wav_synth__wav_statusS
	.align 32
bwg_wav_synth__wav_statusS:
	.ascii "WAV_OKWAV_NO_STAGESWAV_ZERO_DURATION"
	.globl	bwg_wav_synth_E
	.data
	.align 2
bwg_wav_synth_E:
	.space 2
	.section .rdata,"dr"
	.align 16
.LC14:
	.quad	0
	.quad	1
	.align 16
.LC15:
	.quad	0
	.quad	10000
	.align 16
.LC16:
	.long	0
	.long	0
	.long	305419896
	.long	-1640531527
	.ident	"GCC: (GNAT-FSF-builds) 16.1.0"
	.def	__gnat_rcheck_CE_Overflow_Check;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Range_Check;	.scl	2;	.type	32;	.endef
	.def	system__assertions__raise_assert_failure;	.scl	2;	.type	32;	.endef
	.def	memset;	.scl	2;	.type	32;	.endef
	.def	bwg_curve_math__eval_curve;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Divide_By_Zero;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Invalid_Data;	.scl	2;	.type	32;	.endef
	.def	system__secondary_stack__ss_allocate;	.scl	2;	.type	32;	.endef
