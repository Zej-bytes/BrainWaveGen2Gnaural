	.file	"bwg_wav_synth.adb"
	.text
	.section .rdata,"dr"
	.align 8
.LC6:
	.ascii "failed precondition from bwg_wav_synth.adb:554"
.LC7:
	.ascii "bwg_wav_synth.adb"
	.space 1
	.align 8
.LC1:
	.long	1
	.long	46
	.text
	.align 2
	.p2align 4
	.def	bwg_wav_synth__lerp_bps;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_wav_synth__lerp_bps
bwg_wav_synth__lerp_bps:
.LFB31:
	orb	$0, -4096(%rsp)
	orb	$0, -8192(%rsp)
	orb	$0, -12288(%rsp)
	orb	$0, -12344(%rsp)
	subq	$56, %rsp
	.seh_stackalloc	56
	.seh_endprologue
	cmpl	%r9d, %r8d
	jg	.L11
	movl	%r8d, %eax
	subq	%rcx, %rdx
	imulq	%rdx, %rax
	jo	.L8
	cqto
	movl	%r9d, %r9d
	idivq	%r9
	addq	%rax, %rcx
	jo	.L8
	movl	$10000, %eax
	cmpq	%rax, %rcx
	cmovle	%rcx, %rax
	xorl	%edx, %edx
	testq	%rax, %rax
	cmovs	%rdx, %rax
	nop
	addq	$56, %rsp
	ret
.L8:
	movl	$558, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L11:
	leaq	.LC6(%rip), %rax
	leaq	32(%rsp), %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC1(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
	nop
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC8:
	.ascii "failed precondition from bwg_wav_synth.adb:567"
	.text
	.align 2
	.p2align 4
	.def	bwg_wav_synth__lerp_inc;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_wav_synth__lerp_inc
bwg_wav_synth__lerp_inc:
.LFB32:
	orb	$0, -4096(%rsp)
	orb	$0, -8192(%rsp)
	orb	$0, -12288(%rsp)
	orb	$0, -12344(%rsp)
	subq	$56, %rsp
	.seh_stackalloc	56
	.seh_endprologue
	cmpl	%r9d, %r8d
	jg	.L17
	movl	%edx, %eax
	movl	%ecx, %ecx
	movl	%r8d, %r8d
	movl	%r9d, %r9d
	subq	%rcx, %rax
	imulq	%r8, %rax
	cqto
	idivq	%r9
	addq	%rax, %rcx
	xorl	%eax, %eax
	testq	%rcx, %rcx
	jle	.L12
	cmpq	$2147483646, %rcx
	movl	$2147483647, %eax
	cmovle	%ecx, %eax
.L12:
	nop
	addq	$56, %rsp
	ret
.L17:
	leaq	.LC8(%rip), %rax
	leaq	32(%rsp), %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC1(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
	nop
	.seh_endproc
	.align 2
	.p2align 4
	.def	bwg_wav_synth__quantize_dithered_16;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_wav_synth__quantize_dithered_16
bwg_wav_synth__quantize_dithered_16:
.LFB15:
	.seh_endprologue
	movslq	%r9d, %r9
	movq	%rdx, %rax
	imulq	%r8, %r9
	testq	%r9, %r9
	leaq	32767(%r9), %rdx
	cmovns	%r9, %rdx
	imulq	%rax, %rcx
	movq	%r8, %rax
	sarq	%rax
	sarq	$15, %rdx
	addq	%rcx, %rdx
	js	.L19
	addq	%rdx, %rax
	cqto
	idivq	%r8
.L20:
	cmpq	$-32767, %rax
	jl	.L22
	cmpq	$32767, %rax
	movl	$32767, %edx
	cmovg	%edx, %eax
	nop
	ret
	.p2align 4,,10
	.p2align 3
.L19:
	subq	%rdx, %rax
	cqto
	idivq	%r8
	negq	%rax
	jmp	.L20
	.p2align 4,,10
	.p2align 3
.L22:
	movl	$-32767, %eax
	nop
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.def	bwg_wav_synth__step_channel_noise;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_wav_synth__step_channel_noise
bwg_wav_synth__step_channel_noise:
.LFB16:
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
	movq	96(%rsp), %rax
	testl	%edx, %edx
	je	.L41
	movl	%edx, %r10d
	sall	$13, %r10d
	xorl	%edx, %r10d
	movl	%r10d, %edx
	shrl	$17, %edx
	xorl	%r10d, %edx
	movl	%edx, %r10d
	sall	$5, %r10d
	cmpl	%edx, %r10d
	jne	.L62
	movl	$3074060, %ebp
	movl	$873, %ebx
	movl	$9781100, %edx
	movl	$4890550, %r11d
	movl	$2515140, %edi
	movl	$13973, %esi
	movl	$1831565813, %r10d
	jmp	.L25
	.p2align 4,,10
	.p2align 3
.L41:
	movq	$-3390640, %rbp
	movq	$-963, %rbx
	movq	$-10788400, %rdx
	movq	$-5394200, %r11
	movq	$-2774160, %rdi
	movq	$-15412, %rsi
	movl	$-2020058459, %r10d
.L25:
	movslq	%r8d, %r8
	movslq	%r9d, %r9
	imulq	$4087, %r8, %r8
	imulq	$3948, %r9, %r9
	addq	%rdi, %r8
	movslq	80(%rsp), %rdi
	addq	%r11, %r9
	imulq	$3190, %rdi, %rdi
	addq	%rdx, %rdi
	cmpq	$-134217727, %r8
	jl	.L63
	cmpq	$134217727, %r8
	jg	.L47
	testq	%r8, %r8
	leaq	4095(%r8), %rdx
	cmovns	%r8, %rdx
	sarq	$12, %rdx
	movl	%edx, %r11d
.L32:
	cmpq	$-134217727, %r9
	jl	.L64
.L28:
	cmpq	$134217727, %r9
	jg	.L65
	testq	%r9, %r9
	leaq	4095(%r9), %r12
	cmovns	%r9, %r12
	sarq	$12, %r12
	movl	%r12d, %r8d
	cmpq	$-134217727, %rdi
	jl	.L52
.L33:
	cmpq	$134217727, %rdi
	jg	.L66
.L30:
	leaq	4095(%rdi), %r9
	testq	%rdi, %rdi
	cmovs	%r9, %rdi
	sarq	$12, %rdi
	movl	%edi, %r9d
.L35:
	addq	%r12, %rdx
	addq	%rdi, %rdx
	addq	%rdx, %rbx
	cmpq	$-32767, %rbx
	jl	.L54
.L36:
	movl	$32767, %edi
	cmpq	$32767, %rbx
	jg	.L29
.L31:
	movq	%rbx, %rdi
.L29:
	movslq	88(%rsp), %rbx
	imulq	$4064, %rbx, %rbx
	addq	%rbp, %rbx
	cmpq	$-134217727, %rbx
	jl	.L56
	cmpq	$134217727, %rbx
	jg	.L57
	testq	%rbx, %rbx
	leaq	4095(%rbx), %rdx
	cmovns	%rbx, %rdx
	sarq	$12, %rdx
	movl	%edx, %ebx
	addq	%rdx, %rdx
	cmpq	$-32767, %rdx
	jl	.L58
	cmpq	$32767, %rdx
	movl	$32767, %ebp
	cmovg	%ebp, %edx
.L37:
	cmpq	$5000, %rax
	jle	.L67
	subq	$5000, %rax
	movl	$5000, %esi
	movslq	%edx, %rdx
	subq	%rax, %rsi
	imulq	%rdx, %rax
	imulq	%rdi, %rsi
	addq	%rax, %rsi
	movabsq	$3777893186295716171, %rax
	imulq	%rsi
	sarq	$63, %rsi
	sarq	$10, %rdx
	subq	%rsi, %rdx
.L39:
	cmpq	$-32767, %rdx
	jl	.L60
	cmpq	$32767, %rdx
	movl	$32767, %eax
	cmovg	%eax, %edx
.L40:
	movq	%rcx, %rax
	movl	%r10d, (%rcx)
	movl	%r11d, 4(%rcx)
	movl	%r8d, 8(%rcx)
	movl	%r9d, 12(%rcx)
	movl	%ebx, 16(%rcx)
	movl	%edx, 20(%rcx)
	nop
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	ret
	.p2align 4,,10
	.p2align 3
.L67:
	movl	$5000, %edx
	imulq	%rax, %rdi
	subq	%rax, %rdx
	movabsq	$3777893186295716171, %rax
	imulq	%rsi, %rdx
	addq	%rdx, %rdi
	imulq	%rdi
	sarq	$63, %rdi
	sarq	$10, %rdx
	subq	%rdi, %rdx
	jmp	.L39
	.p2align 4,,10
	.p2align 3
.L66:
	movl	$32767, %edi
	movl	$32767, %r9d
	jmp	.L35
	.p2align 4,,10
	.p2align 3
.L47:
	movl	$32767, %edx
	movl	$32767, %r11d
	jmp	.L32
	.p2align 4,,10
	.p2align 3
.L65:
	movl	$32767, %r12d
	movl	$32767, %r8d
	cmpq	$-134217727, %rdi
	jl	.L52
	cmpq	$134217727, %rdi
	jle	.L30
	leaq	65534(%rdx,%rbx), %rbx
	movl	$32767, %r9d
	jmp	.L36
	.p2align 4,,10
	.p2align 3
.L57:
	movl	$32767, %ebx
	movl	$32767, %edx
	jmp	.L37
	.p2align 4,,10
	.p2align 3
.L62:
	xorl	%edx, %r10d
	movl	%r10d, %edx
	shrl	$16, %edx
	movl	%edx, %ebx
	cmpl	$32767, %edx
	ja	.L26
	movq	%rbx, %rsi
	sarq	$5, %rbx
	sarq	%rsi
	imulq	$180, %rsi, %rdi
	imulq	$350, %rsi, %r11
	imulq	$700, %rsi, %rdx
	imulq	$220, %rsi, %rbp
	jmp	.L25
	.p2align 4,,10
	.p2align 3
.L26:
	leaq	-65535(%rbx), %rsi
	leaq	-65505(%rbx), %rbp
	sarq	%rsi
	imulq	$180, %rsi, %rdi
	imulq	$350, %rsi, %r11
	imulq	$700, %rsi, %rdx
	subq	$65536, %rbx
	cmovs	%rbp, %rbx
	imulq	$220, %rsi, %rbp
	sarq	$5, %rbx
	jmp	.L25
	.p2align 4,,10
	.p2align 3
.L60:
	movl	$-32767, %edx
	jmp	.L40
	.p2align 4,,10
	.p2align 3
.L56:
	movl	$-32767, %ebx
	movl	$-32767, %edx
	jmp	.L37
	.p2align 4,,10
	.p2align 3
.L54:
	movq	$-32767, %rdi
	jmp	.L29
	.p2align 4,,10
	.p2align 3
.L63:
	cmpq	$-134217727, %r9
	jl	.L68
	movq	$-32767, %rdx
	movl	$-32767, %r11d
	jmp	.L28
	.p2align 4,,10
	.p2align 3
.L52:
	movq	$-32767, %rdi
	movl	$-32767, %r9d
	jmp	.L35
	.p2align 4,,10
	.p2align 3
.L64:
	cmpq	$-134217727, %rdi
	jl	.L69
	movq	$-32767, %r12
	movl	$-32767, %r8d
	jmp	.L33
.L58:
	movl	$-32767, %edx
	jmp	.L37
.L68:
	cmpq	$-134217727, %rdi
	jl	.L44
	cmpq	$134217727, %rdi
	jg	.L70
	movq	$-32767, %r12
	movq	$-32767, %rdx
	movl	$-32767, %r8d
	movl	$-32767, %r11d
	jmp	.L30
.L69:
	leaq	-65534(%rdx,%rbx), %rbx
	cmpq	$-32767, %rbx
	jl	.L49
	movl	$-32767, %r8d
	movl	$-32767, %r9d
	jmp	.L31
.L70:
	subq	$32767, %rbx
	cmpq	$-32767, %rbx
	jl	.L46
	movl	$-32767, %r8d
	movl	$32767, %r9d
	movl	$-32767, %r11d
	jmp	.L31
.L44:
	movl	$-32767, %r9d
	movl	$-32767, %r8d
	movl	$-32767, %r11d
	movq	$-32767, %rdi
	jmp	.L29
.L49:
	movl	$-32767, %r9d
	movl	$-32767, %r8d
	movq	$-32767, %rdi
	jmp	.L29
.L46:
	movl	$32767, %r9d
	movl	$-32767, %r8d
	movl	$-32767, %r11d
	movq	$-32767, %rdi
	jmp	.L29
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC9:
	.ascii "Loop_Invariant failed at bwg_wav_synth.adb:259"
	.text
	.align 2
	.p2align 4
	.def	bwg_wav_synth__update_peak_at_x___wrapped_statements.1;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_wav_synth__update_peak_at_x___wrapped_statements.1
bwg_wav_synth__update_peak_at_x___wrapped_statements.1:
.LFB18:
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
	movl	16(%r10), %edx
	leaq	2428(%rax), %rcx
	movq	%r10, %rdi
	call	bwg_curve_math__eval_curve
	movl	16(%rdi), %edx
	movslq	%eax, %r12
	movq	8(%rdi), %rax
	leaq	3636(%rax), %rcx
	call	bwg_curve_math__eval_curve
	movq	8(%rdi), %rcx
	movl	(%rcx), %edx
	cmpl	$10, %edx
	ja	.L81
	movl	$10000, %r8d
	cltq
	cmpq	%r8, %r12
	cmovg	%r8, %r12
	cmpq	%r8, %rax
	cmovg	%r8, %rax
	cmpq	%rax, %r12
	cmovl	%rax, %r12
	xorl	%eax, %eax
	testq	%r12, %r12
	cmovs	%rax, %r12
	testl	%edx, %edx
	je	.L73
	leal	-1(%rdx), %ebp
	movl	$20000, %r13d
	movl	$15716, %esi
	imulq	$10872, %rbp, %rbp
	addq	$15716, %rbp
	jmp	.L74
	.p2align 4,,10
	.p2align 3
.L76:
	cmpq	%r13, %r12
	jg	.L75
	movq	8(%rdi), %rcx
	addq	$10872, %rsi
	addq	$10000, %r13
.L74:
	movl	16(%rdi), %edx
	addq	%rsi, %rcx
	call	bwg_curve_math__eval_curve
	movl	16(%rdi), %edx
	movl	%eax, %ebx
	movq	8(%rdi), %rax
	leaq	1208(%rax,%rsi), %rcx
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
	addq	%rax, %r12
	cmpq	%rsi, %rbp
	jne	.L76
.L73:
	cmpq	(%rdi), %r12
	jle	.L71
	movq	%r12, (%rdi)
.L71:
	nop
	addq	$56, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
.L75:
	leaq	.LC9(%rip), %rax
	leaq	32(%rsp), %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC1(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
.L81:
	movl	$258, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
	nop
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC10:
	.ascii "failed precondition from bwg_wav_synth.adb:480"
	.text
	.align 2
	.p2align 4
	.def	bwg_wav_synth__put_i16_le;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_wav_synth__put_i16_le
bwg_wav_synth__put_i16_le:
.LFB27:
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
	jg	.L84
	cmpl	%edx, 4(%rcx)
	jle	.L84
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
.L84:
	leaq	.LC10(%rip), %rax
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
.LFB8:
	.seh_endprologue
	movl	%ecx, %eax
	andl	$511, %ecx
	sarl	$9, %eax
	cmpl	$1, %eax
	je	.L87
	cmpl	$2, %eax
	je	.L88
	testl	%eax, %eax
	jne	.L89
	leaq	bwg_wav_synth__quarter_sine(%rip), %rax
	movl	(%rax,%rcx,4), %eax
	nop
	ret
	.p2align 4,,10
	.p2align 3
.L88:
	leaq	bwg_wav_synth__quarter_sine(%rip), %rax
	movl	(%rax,%rcx,4), %eax
	negl	%eax
	nop
	ret
	.p2align 4,,10
	.p2align 3
.L89:
	movl	$512, %eax
	leaq	bwg_wav_synth__quarter_sine(%rip), %rdx
	subq	%rcx, %rax
	movl	(%rdx,%rax,4), %eax
	negl	%eax
	nop
	ret
	.p2align 4,,10
	.p2align 3
.L87:
	movl	$512, %eax
	leaq	bwg_wav_synth__quarter_sine(%rip), %rdx
	subq	%rcx, %rax
	movl	(%rdx,%rax,4), %eax
	nop
	ret
	.seh_endproc
	.align 2
	.p2align 4
	.def	bwg_wav_synth__sine_at;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_wav_synth__sine_at
bwg_wav_synth__sine_at:
.LFB9:
	orb	$0, -4096(%rsp)
	orb	$0, -8192(%rsp)
	orb	$0, -12288(%rsp)
	orb	$0, -12328(%rsp)
	subq	$40, %rsp
	.seh_stackalloc	40
	.seh_endprologue
	movl	%ecx, %r9d
	movl	%ecx, %r8d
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
	jl	.L93
	cmpq	$32767, %rax
	movl	$32767, %edx
	cmovg	%edx, %eax
.L91:
	nop
	addq	$40, %rsp
	ret
	.p2align 4,,10
	.p2align 3
.L93:
	movl	$-32767, %eax
	jmp	.L91
	.seh_endproc
	.align 2
	.p2align 4
	.def	bwg_wav_synth__put_u32_le.constprop.0;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_wav_synth__put_u32_le.constprop.0
bwg_wav_synth__put_u32_le.constprop.0:
.LFB64:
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
.LFB65:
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
.LC11:
	.ascii "failed postcondition from bwg_wav_synth.adb:251"
	.align 8
.LC2:
	.long	1
	.long	47
	.text
	.align 2
	.p2align 4
	.def	bwg_wav_synth__sample_curve_peaks;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_wav_synth__sample_curve_peaks
bwg_wav_synth__sample_curve_peaks:
.LFB19:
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
	orb	$0, -12376(%rsp)
	subq	$88, %rsp
	.seh_stackalloc	88
	.seh_endprologue
	movq	%rdx, %rsi
	movl	(%rdx), %edx
	movq	%rcx, %rdi
	movq	%r8, %rax
	cmpl	$100, %edx
	ja	.L106
	testl	%edx, %edx
	je	.L99
	leal	1(%rdx), %ebp
	movl	$1, %ebx
	.p2align 4
	.p2align 3
.L101:
	leaq	-3(%rbx,%rbx,2), %rdx
	leaq	48(%rsp), %r10
	movq	%rax, 48(%rsp)
	movl	12(%rsi,%rdx,4), %edx
	leaq	128(%rsp), %rcx
	movq	%rdi, 56(%rsp)
	movq	%rcx, 72(%rsp)
	movl	%edx, 64(%rsp)
	call	bwg_wav_synth__update_peak_at_x___wrapped_statements.1
	movq	48(%rsp), %rax
	leaq	-10000(%rax), %rdx
	cmpq	$100000, %rdx
	ja	.L107
	addq	$1, %rbx
	cmpq	%rbx, %rbp
	jne	.L101
.L99:
	nop
	addq	$88, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	ret
.L107:
	leaq	.LC11(%rip), %rax
	leaq	32(%rsp), %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC2(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
.L106:
	movl	$282, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
	nop
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC12:
	.ascii "Loop_Invariant failed at bwg_wav_synth.adb:611"
	.align 8
.LC13:
	.ascii "Loop_Invariant failed at bwg_wav_synth.adb:612"
	.align 8
.LC14:
	.ascii "Loop_Invariant failed at bwg_wav_synth.adb:613"
	.align 8
.LC15:
	.ascii "Loop_Variant failed at bwg_wav_synth.adb:614"
	.align 8
.LC16:
	.ascii "Loop_Variant failed at bwg_wav_synth.adb:624"
	.align 8
.LC17:
	.ascii "Loop_Invariant failed at bwg_wav_synth.adb:766"
	.align 8
.LC18:
	.ascii "Loop_Invariant failed at bwg_wav_synth.adb:768"
	.align 8
.LC19:
	.ascii "Loop_Invariant failed at bwg_wav_synth.adb:769"
	.align 8
.LC20:
	.ascii "Loop_Invariant failed at bwg_wav_synth.adb:786"
	.align 8
.LC21:
	.ascii "Loop_Invariant failed at bwg_wav_synth.adb:788"
	.align 8
.LC4:
	.long	1
	.long	44
	.text
	.align 2
	.p2align 4
	.def	bwg_wav_synth__render_wav_chunk___wrapped_statements.5;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_wav_synth__render_wav_chunk___wrapped_statements.5
bwg_wav_synth__render_wav_chunk___wrapped_statements.5:
.LFB35:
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
	orb	$0, -13416(%rsp)
	subq	$1128, %rsp
	.seh_stackalloc	1128
	movaps	%xmm6, 1104(%rsp)
	.seh_savexmm	%xmm6, 1104
	.seh_endprologue
	movl	$0, %r8d
	movq	24(%r10), %rdx
	movq	16(%r10), %rax
	movq	8(%rdx), %rsi
	movq	8(%r10), %rdx
	subq	(%rax), %rsi
	movq	8(%rdx), %rax
	movq	%r10, %r14
	movslq	(%rax), %r9
	movslq	4(%rax), %rax
	movq	%rax, %rcx
	addq	$1, %rax
	subq	%r9, %rax
	cmpl	%ecx, %r9d
	movq	(%rdx), %rcx
	cmovle	%rax, %r8
	xorl	%edx, %edx
	call	memset
	movl	$0, 32(%r14)
	testq	%rsi, %rsi
	jle	.L108
	movl	$4096, %eax
	movl	%edi, %ebp
	movq	%r14, %r13
	movl	$0, 188(%rsp)
	cmpq	%rax, %rsi
	cmovle	%rsi, %rax
	xorl	%r10d, %r10d
	movq	%rax, 160(%rsp)
	xorl	%eax, %eax
.L185:
	movl	188(%rsp), %edi
	leal	0(,%rdi,4), %edx
	cmpl	%eax, %edx
	jne	.L235
	movq	16(%r13), %r11
	movq	24(%r13), %rcx
	movq	(%r11), %r9
	movq	8(%rcx), %rax
	cmpq	%rax, %r9
	jg	.L236
	movl	8(%r11), %edx
	movl	4(%rcx), %r8d
	cmpl	%r8d, %edx
	jg	.L237
	testb	%r10b, %r10b
	je	.L114
	cmpl	%ebx, 188(%rsp)
	jle	.L238
.L114:
	cmpq	%rax, %r9
	je	.L108
	movslq	%edx, %r12
	cmpl	%r8d, %edx
	jge	.L116
	movq	%r12, %rbx
	movl	%edx, %eax
	xorl	%r10d, %r10d
	salq	$5, %rbx
	cmpq	24(%rcx,%rbx), %r9
	jl	.L116
	cmpl	$24, %eax
	ja	.L239
.L119:
	addq	$1, %r12
	leal	1(%rax), %ebp
	cmpl	%r12d, %r8d
	jle	.L121
	movq	%r12, %rax
	salq	$5, %rax
	cmpq	24(%rcx,%rax), %r9
	jl	.L240
	movl	%r12d, %eax
	movl	$1, %r10d
	cmpl	%r12d, %edx
	jge	.L241
	movl	%r12d, %edx
	cmpl	$24, %eax
	jbe	.L119
.L239:
	testb	%r10b, %r10b
	je	.L120
	movl	%ebp, 8(%r11)
.L120:
	movl	$625, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
	.p2align 4,,10
	.p2align 3
.L121:
	movl	%ebp, 8(%r11)
	movl	%ebp, %r12d
.L116:
	movq	%r12, %rax
	movl	160(%rsp), %edx
	subl	188(%rsp), %edx
	salq	$5, %rax
	addq	%rcx, %rax
	movq	24(%rax), %r10
	movq	8(%rax), %rcx
	movq	16(%rax), %r8
	movl	%edx, %eax
	movq	%r10, %r11
	subq	%r9, %r11
	cmpq	%r10, %r9
	movl	$64, %r10d
	cmovl	%r11, %rax
	cmpq	%r10, %rax
	cmovg	%r10, %rax
	cmpl	%eax, %edx
	cmovle	%edx, %eax
	movl	%eax, 156(%rsp)
	cmpq	%rcx, %r9
	jl	.L126
	subq	%rcx, %r9
	movq	%r9, %rax
	cqto
	idivq	%r8
	testq	%rdx, %rdx
	jne	.L242
.L127:
	movl	156(%rsp), %ecx
	addq	%rdx, %rcx
	jo	.L129
	movabsq	$922337203685477, %rax
	movabsq	$1844674407370954, %r9
	addq	%rdx, %rax
	cmpq	%rax, %r9
	jb	.L243
	cmpq	%r8, %rcx
	cmovg	%r8, %rcx
	imulq	$10000, %rdx, %rax
.L186:
	movabsq	$922337203685477, %rdi
	movabsq	$1844674407370954, %r9
	leaq	(%rcx,%rdi), %rdx
	cmpq	%rdx, %r9
	jb	.L244
	cqto
	pxor	%xmm0, %xmm0
	pxor	%xmm1, %xmm1
	movq	$0, 368(%rsp)
	idivq	%r8
	movaps	%xmm1, 336(%rsp)
	movaps	%xmm1, 352(%rsp)
	movaps	%xmm1, 384(%rsp)
	movaps	%xmm1, 400(%rsp)
	movaps	%xmm1, 432(%rsp)
	movaps	%xmm1, 448(%rsp)
	movaps	%xmm1, 480(%rsp)
	movaps	%xmm1, 496(%rsp)
	movaps	%xmm0, 624(%rsp)
	movl	$10000, %edx
	movaps	%xmm0, 640(%rsp)
	movaps	%xmm0, 656(%rsp)
	movaps	%xmm0, 672(%rsp)
	movaps	%xmm0, 688(%rsp)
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
	cmpq	%rdx, %rax
	movaps	%xmm0, 864(%rsp)
	cmovg	%rdx, %rax
	xorl	%edx, %edx
	movaps	%xmm0, 880(%rsp)
	movq	$0, 416(%rsp)
	movq	$0, 464(%rsp)
	testq	%rax, %rax
	movq	$0, 512(%rsp)
	cmovns	%rax, %rdx
	imulq	$10000, %rcx, %rax
	movq	%rdx, %rdi
	cqto
	idivq	%r8
	movl	$10000, %edx
	cmpq	%rdx, %rax
	cmovg	%rdx, %rax
	xorl	%edx, %edx
	testq	%rax, %rax
	cmovns	%rax, %rdx
	imulq	$120812, %r12, %r15
	movq	0(%r13), %rax
	movq	%rdx, %r14
	movl	%edi, %edx
	movl	-116180(%rax,%r15), %esi
	movl	%esi, 168(%rsp)
	leaq	-113752(%r15), %rsi
	leaq	(%rax,%rsi), %rcx
	movaps	%xmm0, 896(%rsp)
	movaps	%xmm0, 912(%rsp)
	movaps	%xmm0, 928(%rsp)
	movaps	%xmm0, 944(%rsp)
	movaps	%xmm0, 960(%rsp)
	movaps	%xmm0, 976(%rsp)
	movaps	%xmm0, 992(%rsp)
	movaps	%xmm0, 1008(%rsp)
	movaps	%xmm0, 1024(%rsp)
	movaps	%xmm0, 1040(%rsp)
	movaps	%xmm0, 1056(%rsp)
	movaps	%xmm0, 1072(%rsp)
	movaps	%xmm0, 1088(%rsp)
	movaps	%xmm1, 528(%rsp)
	movaps	%xmm1, 544(%rsp)
	movaps	%xmm1, 576(%rsp)
	movaps	%xmm1, 592(%rsp)
	movq	$0, 560(%rsp)
	movq	$0, 608(%rsp)
	call	bwg_curve_math__eval_curve
	movq	0(%r13), %rcx
	movl	%edi, %edx
	movslq	%eax, %rbx
	movl	$10000, %eax
	cmpq	%rax, %rbx
	movl	%ebx, 80(%rsp)
	cmovg	%rax, %rbx
	xorl	%eax, %eax
	testq	%rbx, %rbx
	cmovns	%rbx, %rax
	leaq	-112544(%r15), %rbx
	addq	%rbx, %rcx
	movq	%rax, 232(%rsp)
	call	bwg_curve_math__eval_curve
	movslq	%eax, %rdx
	movl	$10000, %eax
	cmpq	%rax, %rdx
	movl	%edx, 72(%rsp)
	cmovg	%rax, %rdx
	xorl	%eax, %eax
	testq	%rdx, %rdx
	cmovns	%rdx, %rax
	addq	0(%r13), %rsi
	movl	%r14d, %edx
	movq	%rsi, %rcx
	movq	%rax, 224(%rsp)
	call	bwg_curve_math__eval_curve
	movslq	%eax, %rdx
	movl	$10000, %eax
	cmpq	%rax, %rdx
	movq	%rdx, %rsi
	cmovg	%rax, %rdx
	xorl	%eax, %eax
	testq	%rdx, %rdx
	cmovns	%rdx, %rax
	addq	0(%r13), %rbx
	movl	%r14d, %edx
	movq	%rbx, %rcx
	movq	%rax, 216(%rsp)
	call	bwg_curve_math__eval_curve
	movslq	%eax, %rbx
	movl	$10000, %eax
	cmpq	%rax, %rbx
	movq	%rbx, %rcx
	cmovg	%rax, %rbx
	xorl	%eax, %eax
	testq	%rbx, %rbx
	cmovns	%rbx, %rax
	movl	72(%rsp), %ebx
	movq	%rax, 208(%rsp)
	movl	80(%rsp), %eax
	testl	%ebx, %ebx
	setg	%dl
	testl	%eax, %eax
	setg	%al
	orb	%al, %dl
	movb	%dl, 175(%rsp)
	jne	.L133
	testl	%ecx, %ecx
	setg	%dl
	testl	%esi, %esi
	setg	%al
	orl	%eax, %edx
	movb	%dl, 175(%rsp)
.L133:
	imulq	$120812, %r12, %rdx
	movq	0(%r13), %rax
	movq	$5000, 192(%rsp)
	movl	-111336(%rax,%rdx), %r11d
	testl	%r11d, %r11d
	jne	.L245
.L134:
	imulq	$120812, %r12, %rdx
	movq	$5000, 200(%rsp)
	movl	-110128(%rax,%rdx), %r10d
	testl	%r10d, %r10d
	jne	.L246
.L135:
	leaq	-108920(%rax,%r15), %rcx
	movl	%edi, %edx
	call	bwg_curve_math__eval_curve
	movl	%edi, %edx
	movslq	%eax, %rbx
	movl	$10000, %eax
	cmpq	%rax, %rbx
	movl	%ebx, 240(%rsp)
	movq	%rbx, %rsi
	cmovg	%rax, %rbx
	xorl	%eax, %eax
	testq	%rbx, %rbx
	cmovns	%rbx, %rax
	movq	%rax, 256(%rsp)
	movq	0(%r13), %rax
	leaq	-107712(%rax,%r15), %rcx
	call	bwg_curve_math__eval_curve
	movl	$0, 244(%rsp)
	movslq	%eax, %rbx
	movl	%eax, 184(%rsp)
	movl	$10000, %eax
	cmpq	%rax, %rbx
	cmovg	%rax, %rbx
	xorl	%eax, %eax
	testq	%rbx, %rbx
	cmovns	%rbx, %rax
	movq	%rax, 248(%rsp)
	testl	%esi, %esi
	jg	.L247
.L136:
	movl	184(%rsp), %r9d
	movl	$0, 264(%rsp)
	testl	%r9d, %r9d
	jg	.L248
.L137:
	cmpb	$0, 175(%rsp)
	jne	.L138
	movq	16(%r13), %rax
	pxor	%xmm0, %xmm0
	movups	%xmm0, 204(%rax)
	movups	%xmm0, 220(%rax)
.L138:
	movl	168(%rsp), %r8d
	testl	%r8d, %r8d
	jg	.L249
.L139:
	movl	188(%rsp), %eax
	movl	%ebp, 268(%rsp)
	xorl	%r12d, %r12d
	movq	%r13, 120(%rsp)
	movl	%eax, 140(%rsp)
	jmp	.L183
	.p2align 4,,10
	.p2align 3
.L260:
	xorl	%r14d, %r14d
	xorl	%edi, %edi
	cmpb	$0, 175(%rsp)
	jne	.L250
.L165:
	movq	120(%rsp), %rax
	movq	16(%rax), %rbx
.L168:
	movslq	196(%rbx), %rcx
	imulq	$10000, %r15, %r8
	imull	$1664525, 188(%rbx), %edx
	addl	$1013904223, %edx
	movl	%edx, %eax
	shrl	$7, %eax
	andl	$32767, %eax
	subl	$16384, %eax
	movslq	%eax, %r9
	subq	%rcx, %r9
	cmpq	$-32767, %r9
	jl	.L207
	cmpq	$32767, %r9
	movl	$32767, %ecx
	cmovg	%ecx, %r9d
.L169:
	movl	%edx, 188(%rbx)
	movslq	200(%rbx), %rcx
	imull	$1664525, 192(%rbx), %edx
	movl	%eax, 196(%rbx)
	addl	$1013904223, %edx
	movl	%edx, %eax
	shrl	$7, %eax
	andl	$32767, %eax
	subl	$16384, %eax
	movslq	%eax, %r10
	subq	%rcx, %r10
	cmpq	$-32767, %r10
	jl	.L209
	cmpq	$32767, %r10
	movl	$32767, %ecx
	cmovg	%ecx, %r10d
.L170:
	movl	%eax, 200(%rbx)
	leaq	-100000000(%r8), %rax
	movl	%edx, 192(%rbx)
	cmpq	$1000000000, %rax
	ja	.L251
	movl	$4000000000, %ecx
	movq	144(%rsp), %rsi
	movabsq	$-4000000000, %rax
	cmpq	%rcx, %rdi
	cmovle	%rdi, %rcx
	movq	%rsi, %rdx
	cmpq	%rax, %rcx
	cmovl	%rax, %rcx
	call	bwg_wav_synth__quantize_dithered_16
	movq	%rsi, %rdx
	movl	%r10d, %r9d
	movl	%eax, %r11d
	movl	$4000000000, %eax
	cmpq	%rax, %r14
	cmovle	%r14, %rax
	movq	%rax, %rcx
	movabsq	$-4000000000, %rax
	cmpq	%rax, %rcx
	cmovl	%rax, %rcx
	call	bwg_wav_synth__quantize_dithered_16
	movl	152(%rsp), %edx
	movl	%eax, %ebx
	movq	120(%rsp), %rax
	movq	8(%rax), %rcx
	movq	8(%rcx), %rax
	addl	(%rax), %edx
	jo	.L173
	testl	%edx, %edx
	js	.L252
	movdqu	(%rcx), %xmm0
	movl	%r11d, %r8d
	leaq	272(%rsp), %rcx
	movaps	%xmm0, 272(%rsp)
	call	bwg_wav_synth__put_i16_le
	movq	120(%rsp), %rax
	movl	152(%rsp), %r14d
	movq	8(%rax), %rdx
	movq	8(%rdx), %rax
	addl	(%rax), %r14d
	jo	.L179
	cmpl	$2147483645, %r14d
	jg	.L179
	addl	$2, %r14d
	js	.L253
	movdqu	(%rdx), %xmm0
	movl	%ebx, %r8d
	movl	%r14d, %edx
	leaq	272(%rsp), %rcx
	movaps	%xmm0, 272(%rsp)
	call	bwg_wav_synth__put_i16_le
	movq	120(%rsp), %rax
	movl	32(%rax), %eax
	cmpl	$2147483643, %eax
	jg	.L254
	movq	120(%rsp), %rdi
	addl	$4, %eax
	movq	16(%rdi), %rdx
	movl	%eax, 32(%rdi)
	movq	(%rdx), %rax
	addq	$1, %rax
	cmpq	$476280000, %rax
	ja	.L255
	addl	$1, 140(%rsp)
	addl	$1, %r12d
	movq	%rax, (%rdx)
	cmpl	%r12d, 156(%rsp)
	je	.L256
.L183:
	movl	140(%rsp), %edi
	cmpl	%edi, 160(%rsp)
	jle	.L257
	movl	140(%rsp), %eax
	movq	120(%rsp), %rsi
	sall	$2, %eax
	movl	%eax, 152(%rsp)
	cmpl	32(%rsi), %eax
	jne	.L258
	movq	120(%rsp), %rdi
	movq	16(%rdi), %r13
	movq	24(%rdi), %r9
	movq	0(%r13), %rax
	movq	8(%r9), %rcx
	cmpq	%rcx, %rax
	jg	.L259
	je	.L108
	xorl	%edx, %edx
	testq	%rax, %rax
	cmovns	%rax, %rdx
	cmpq	%rdx, %rcx
	jle	.L199
	subq	$1, %rcx
	subq	%rax, %rcx
	cmpq	$881, %rax
	jg	.L154
	imulq	$10000, %rax, %r10
	movabsq	$-7738430053596977435, %rax
	imulq	%r10
	movq	%r10, %rax
	sarq	$63, %rax
	addq	%r10, %rdx
	sarq	$9, %rdx
	subq	%rax, %rdx
	movl	$0, %eax
	cmovns	%rdx, %rax
	movq	%rax, 144(%rsp)
	cmpq	$881, %rcx
	jg	.L153
.L155:
	imulq	$10000, %rcx, %rcx
	movabsq	$-7738430053596977435, %rax
	imulq	%rcx
	movl	$0, %eax
	addq	%rcx, %rdx
	sarq	$63, %rcx
	sarq	$9, %rdx
	subq	%rcx, %rdx
	cmovs	%rax, %rdx
	movq	144(%rsp), %rax
	cmpq	%rdx, %rax
	cmovle	%rax, %rdx
	movq	%rdx, 144(%rsp)
.L153:
	movl	168(%rsp), %ecx
	movq	16(%r9), %r15
	testl	%ecx, %ecx
	jle	.L260
	movl	168(%rsp), %eax
	movl	156(%rsp), %ebp
	xorl	%r14d, %r14d
	xorl	%edi, %edi
	movq	%r15, 176(%rsp)
	movq	$-327670000, %rsi
	movl	$1, %ebx
	movq	%r13, %r15
	movq	%rax, 128(%rsp)
	jmp	.L161
	.p2align 4,,10
	.p2align 3
.L164:
	cmpq	%rsi, %rdi
	jl	.L158
	movq	%rsi, %rax
	negq	%rax
	cmpq	%rax, %rdi
	jg	.L158
	cmpq	%rsi, %r14
	jl	.L160
	addq	$1, %rbx
	cmpq	%rax, %r14
	jg	.L160
	subq	$327670000, %rsi
.L161:
	leaq	-1(%rbx), %r11
	leaq	11(%rbx), %r13
	movl	12(%r15,%r11,4), %ecx
	movq	%r11, 112(%rsp)
	call	bwg_wav_synth__sine_at
	movl	4(%r15,%r13,4), %ecx
	movl	%eax, 72(%rsp)
	call	bwg_wav_synth__sine_at
	movq	776(%rsp,%rbx,8), %rdx
	movl	%ebp, %r9d
	movl	%r12d, %r8d
	movq	616(%rsp,%rbx,8), %rcx
	movl	%eax, 80(%rsp)
	call	bwg_wav_synth__lerp_bps
	movq	856(%rsp,%rbx,8), %rdx
	movl	%ebp, %r9d
	movl	%r12d, %r8d
	movq	696(%rsp,%rbx,8), %rcx
	movq	%rax, 88(%rsp)
	call	bwg_wav_synth__lerp_bps
	movl	428(%rsp,%rbx,4), %edx
	movl	%ebp, %r9d
	movl	%r12d, %r8d
	movl	332(%rsp,%rbx,4), %ecx
	movq	%rax, 96(%rsp)
	call	bwg_wav_synth__lerp_inc
	movl	476(%rsp,%rbx,4), %edx
	movl	%ebp, %r9d
	movl	%r12d, %r8d
	movl	380(%rsp,%rbx,4), %ecx
	movl	%eax, 104(%rsp)
	call	bwg_wav_synth__lerp_inc
	movq	120(%rsp), %rcx
	movq	112(%rsp), %r11
	movq	936(%rsp,%rbx,8), %rdx
	movq	16(%rcx), %r15
	movl	104(%rsp), %ecx
	addl	%ecx, 12(%r15,%r11,4)
	movl	$10000, %r11d
	addl	%eax, 4(%r15,%r13,4)
	testq	%rdx, %rdx
	jle	.L162
	leaq	19(%rbx), %r13
	movq	%rdx, 112(%rsp)
	movl	$32767, %r11d
	movl	12(%r15,%r13,4), %ecx
	movl	%ecx, 104(%rsp)
	call	bwg_wav_synth__sine_at
	movq	112(%rsp), %rdx
	movl	104(%rsp), %ecx
	cltq
	subq	%rax, %r11
	movabsq	$-9223090553287868407, %rax
	imulq	%rdx, %r11
	imulq	%r11
	leaq	(%rdx,%r11), %rax
	sarq	$63, %r11
	sarq	$15, %rax
	subq	%rax, %r11
	movl	$0, %eax
	addq	$10000, %r11
	cmovs	%rax, %r11
	addl	524(%rsp,%rbx,4), %ecx
	movl	%ecx, 12(%r15,%r13,4)
.L162:
	movq	1016(%rsp,%rbx,8), %rdx
	movl	$10000, %ecx
	testq	%rdx, %rdx
	jle	.L163
	leaq	31(%rbx), %r13
	movq	%rdx, 112(%rsp)
	movl	4(%r15,%r13,4), %r9d
	movl	%r9d, %ecx
	movl	%r9d, 104(%rsp)
	call	bwg_wav_synth__sine_at
	movq	112(%rsp), %rdx
	movl	$32767, %ecx
	movl	104(%rsp), %r9d
	cltq
	subq	%rax, %rcx
	movabsq	$-9223090553287868407, %rax
	imulq	%rdx, %rcx
	imulq	%rcx
	leaq	(%rdx,%rcx), %rax
	sarq	$63, %rcx
	sarq	$15, %rax
	subq	%rax, %rcx
	movl	$0, %eax
	addq	$10000, %rcx
	cmovs	%rax, %rcx
	addl	572(%rsp,%rbx,4), %r9d
	movl	%r9d, 4(%r15,%r13,4)
.L163:
	movq	88(%rsp), %rax
	imulq	%rax, %r11
	movabsq	$3777893186295716171, %rax
	mulq	%r11
	movslq	72(%rsp), %rax
	shrq	$11, %rdx
	imulq	%rax, %rdx
	movq	96(%rsp), %rax
	imulq	%rax, %rcx
	movabsq	$3777893186295716171, %rax
	addq	%rdx, %rdi
	mulq	%rcx
	movslq	80(%rsp), %rax
	shrq	$11, %rdx
	imulq	%rax, %rdx
	movq	128(%rsp), %rax
	addq	%rdx, %r14
	cmpq	%rax, %rbx
	jne	.L164
	movq	176(%rsp), %r15
	cmpb	$0, 175(%rsp)
	je	.L165
.L250:
	movl	156(%rsp), %esi
	movq	216(%rsp), %rdx
	movl	%r12d, %r8d
	movq	232(%rsp), %rcx
	movl	%esi, %r9d
	call	bwg_wav_synth__lerp_bps
	movq	208(%rsp), %rdx
	movl	%esi, %r9d
	movl	%r12d, %r8d
	movq	224(%rsp), %rcx
	movq	%rax, 72(%rsp)
	call	bwg_wav_synth__lerp_bps
	leaq	304(%rsp), %rcx
	movq	%rax, 80(%rsp)
	movq	120(%rsp), %rax
	movq	16(%rax), %rbx
	movq	192(%rsp), %rax
	movl	208(%rbx), %r9d
	movl	204(%rbx), %r8d
	movl	180(%rbx), %edx
	movq	%rax, 48(%rsp)
	movl	228(%rbx), %eax
	movl	%eax, 40(%rsp)
	movl	212(%rbx), %eax
	movl	%eax, 32(%rsp)
	call	bwg_wav_synth__step_channel_noise
	movl	304(%rsp), %eax
	movl	184(%rbx), %edx
	movl	220(%rbx), %r9d
	movl	216(%rbx), %r8d
	movl	%eax, 180(%rbx)
	movq	308(%rsp), %rax
	movl	324(%rsp), %r13d
	movq	%rax, 204(%rbx)
	movl	316(%rsp), %eax
	movl	%eax, 212(%rbx)
	movl	320(%rsp), %eax
	movl	%eax, 228(%rbx)
	movq	200(%rsp), %rax
	movq	%rax, 48(%rsp)
	movl	232(%rbx), %eax
	movl	%eax, 40(%rsp)
	movl	224(%rbx), %eax
	movl	%eax, 32(%rsp)
	call	bwg_wav_synth__step_channel_noise
	movl	304(%rsp), %eax
	movl	240(%rsp), %edx
	movl	$10000, %r11d
	movslq	324(%rsp), %rsi
	movl	%eax, 184(%rbx)
	movq	308(%rsp), %rax
	movq	%rax, 216(%rbx)
	movl	316(%rsp), %eax
	movl	%eax, 224(%rbx)
	movl	320(%rsp), %eax
	movl	%eax, 232(%rbx)
	testl	%edx, %edx
	jg	.L261
.L166:
	movl	184(%rsp), %eax
	movl	$10000, %ecx
	testl	%eax, %eax
	jg	.L262
.L167:
	movq	72(%rsp), %rax
	imulq	%rax, %r11
	movabsq	$3777893186295716171, %rax
	mulq	%r11
	movslq	%r13d, %rax
	shrq	$11, %rdx
	imulq	%rax, %rdx
	movq	80(%rsp), %rax
	imulq	%rax, %rcx
	movabsq	$3777893186295716171, %rax
	addq	%rdx, %rdi
	mulq	%rcx
	shrq	$11, %rdx
	imulq	%rsi, %rdx
	addq	%rdx, %r14
	jmp	.L168
	.p2align 4,,10
	.p2align 3
.L199:
	movq	$0, 144(%rsp)
	jmp	.L153
	.p2align 4,,10
	.p2align 3
.L154:
	cmpq	$881, %rcx
	jg	.L200
	movabsq	$922337203685477, %rax
	movabsq	$1844674407370954, %rdi
	addq	%rcx, %rax
	cmpq	%rax, %rdi
	jb	.L263
	movq	$10000, 144(%rsp)
	jmp	.L155
	.p2align 4,,10
	.p2align 3
.L200:
	movq	$10000, 144(%rsp)
	jmp	.L153
.L262:
	movl	176(%rbx), %ebp
	movl	%ebp, %ecx
	call	bwg_wav_synth__sine_at
	movl	$32767, %ecx
	cltq
	subq	%rax, %rcx
	movq	248(%rsp), %rax
	imulq	%rax, %rcx
	movabsq	$-9223090553287868407, %rax
	imulq	%rcx
	leaq	(%rdx,%rcx), %rax
	sarq	$63, %rcx
	sarq	$15, %rax
	subq	%rax, %rcx
	movl	264(%rsp), %eax
	addq	$10000, %rcx
	addl	%eax, %ebp
	movl	%ebp, 176(%rbx)
	jmp	.L167
.L261:
	movl	172(%rbx), %ebp
	movl	%ebp, %ecx
	call	bwg_wav_synth__sine_at
	movl	$32767, %ecx
	cltq
	subq	%rax, %rcx
	movq	256(%rsp), %rax
	imulq	%rax, %rcx
	movabsq	$-9223090553287868407, %rax
	imulq	%rcx
	leaq	(%rdx,%rcx), %rax
	sarq	$63, %rcx
	sarq	$15, %rax
	subq	%rax, %rcx
	movl	244(%rsp), %eax
	leaq	10000(%rcx), %r11
	addl	%eax, %ebp
	movl	%ebp, 172(%rbx)
	jmp	.L166
.L126:
	movl	156(%rsp), %ecx
	cmpq	%r8, %rcx
	cmovg	%r8, %rcx
	xorl	%eax, %eax
	jmp	.L186
.L242:
	xorq	%r8, %r9
	movl	$0, %eax
	cmovs	%r8, %rax
	addq	%rax, %rdx
	jmp	.L127
.L256:
	movq	120(%rsp), %r13
	movl	268(%rsp), %ebp
	movq	24(%r13), %rdx
	cmpq	8(%rdx), %rax
	jge	.L108
	movl	156(%rsp), %edx
	movl	188(%rsp), %ebx
	movl	160(%rsp), %eax
	addl	%ebx, %edx
	cmpl	%eax, %edx
	jge	.L108
	movl	%edx, 188(%rsp)
	movl	32(%r13), %eax
	movl	$1, %r10d
	jmp	.L185
.L249:
	movl	168(%rsp), %eax
	movl	%ebp, 112(%rsp)
	movl	$1, %ebx
	leaq	-102880(%r15), %rsi
	movq	%rax, 96(%rsp)
	leaq	-1(%r12), %rax
	imulq	$120812, %rax, %rax
	movq	%rax, 104(%rsp)
	jmp	.L148
	.p2align 4,,10
	.p2align 3
.L265:
	movl	$20000000, %eax
	movl	$20000000, %r10d
	cmpq	%rax, %r15
	cmovle	%r15, %rax
	movslq	80(%rsp), %r15
	xorl	%edx, %edx
	leaq	(%r15,%r15,4), %r8
	testq	%rax, %rax
	cmovs	%rdx, %rax
	movl	$20000000, %edx
	addq	%r8, %r8
	cmpq	%rdx, %r8
	cmovg	%rdx, %r8
	xorl	%edx, %edx
	testq	%r8, %r8
	cmovs	%rdx, %r8
	cmpq	%r10, %r9
	cmovle	%r9, %r10
	leaq	(%r12,%r12,4), %r9
	testq	%r10, %r10
	cmovs	%rdx, %r10
	addq	%r9, %r9
.L232:
	movl	$20000000, %edx
	cmpq	%rdx, %r9
	cmovg	%rdx, %r9
	xorl	%edx, %edx
	testq	%r9, %r9
	cmovs	%rdx, %r9
	salq	$32, %rax
	xorl	%edx, %edx
	cmpq	$44099999, %rax
	jle	.L142
	movabsq	$438612542263811039, %rdx
	shrq	$5, %rax
	mulq	%rdx
	shrq	$15, %rdx
.L142:
	salq	$32, %r8
	movl	%edx, 332(%rsp,%rbx,4)
	xorl	%edx, %edx
	cmpq	$44099999, %r8
	jle	.L143
	movabsq	$438612542263811039, %rax
	shrq	$5, %r8
	mulq	%r8
	shrq	$15, %rdx
.L143:
	salq	$32, %r10
	movl	%edx, 380(%rsp,%rbx,4)
	xorl	%edx, %edx
	cmpq	$44099999, %r10
	jle	.L144
	movabsq	$438612542263811039, %rax
	shrq	$5, %r10
	mulq	%r10
	shrq	$15, %rdx
.L144:
	salq	$32, %r9
	movl	%edx, 428(%rsp,%rbx,4)
	xorl	%edx, %edx
	cmpq	$44099999, %r9
	jle	.L145
	movabsq	$438612542263811039, %rax
	shrq	$5, %r9
	mulq	%r9
	shrq	$15, %rdx
.L145:
	movl	%edx, 476(%rsp,%rbx,4)
	movl	%edi, %edx
	leaq	2416(%rcx,%rsi), %rcx
	leaq	3624(%rsi), %rbp
	call	bwg_curve_math__eval_curve
	movl	$10000, %edx
	movq	0(%r13), %rcx
	cltq
	cmpq	%rdx, %rax
	cmovg	%rdx, %rax
	xorl	%edx, %edx
	testq	%rax, %rax
	cmovs	%rdx, %rax
	addq	%rbp, %rcx
	movl	%edi, %edx
	movq	%rax, 616(%rsp,%rbx,8)
	call	bwg_curve_math__eval_curve
	movl	$10000, %edx
	leaq	2416(%rsi), %rcx
	cltq
	cmpq	%rdx, %rax
	cmovg	%rdx, %rax
	xorl	%edx, %edx
	testq	%rax, %rax
	cmovs	%rdx, %rax
	addq	0(%r13), %rcx
	movl	%r14d, %edx
	movq	%rax, 696(%rsp,%rbx,8)
	call	bwg_curve_math__eval_curve
	movl	$10000, %edx
	movq	0(%r13), %rcx
	cltq
	cmpq	%rdx, %rax
	cmovg	%rdx, %rax
	xorl	%edx, %edx
	testq	%rax, %rax
	cmovs	%rdx, %rax
	addq	%rbp, %rcx
	movl	%r14d, %edx
	movq	%rax, 776(%rsp,%rbx,8)
	call	bwg_curve_math__eval_curve
	movl	$10000, %edx
	cltq
	cmpq	%rdx, %rax
	cmovg	%rdx, %rax
	xorl	%edx, %edx
	testq	%rax, %rax
	cmovs	%rdx, %rax
	movl	%edi, %edx
	movq	%rax, 856(%rsp,%rbx,8)
	movq	0(%r13), %rax
	leaq	4832(%rax,%rsi), %rcx
	call	bwg_curve_math__eval_curve
	movl	$10000, %edx
	movl	%eax, %r12d
	cltq
	cmpq	%rdx, %rax
	cmovg	%rdx, %rax
	xorl	%edx, %edx
	testq	%rax, %rax
	cmovs	%rdx, %rax
	movl	%edi, %edx
	movq	%rax, 936(%rsp,%rbx,8)
	movq	0(%r13), %rax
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
	movq	%rax, 1016(%rsp,%rbx,8)
	testl	%r12d, %r12d
	jle	.L146
	movq	0(%r13), %rax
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
	movabsq	$438612542263811039, %rdx
	salq	$27, %rax
	mulq	%rdx
	shrq	$15, %rdx
	movl	%edx, 524(%rsp,%rbx,4)
.L146:
	testl	%ebp, %ebp
	jle	.L147
	movq	0(%r13), %rax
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
	movabsq	$438612542263811039, %rdx
	salq	$27, %rax
	mulq	%rdx
	shrq	$15, %rdx
	movl	%edx, 572(%rsp,%rbx,4)
.L147:
	addq	$10872, %rsi
	cmpq	96(%rsp), %rbx
	je	.L264
	addq	$1, %rbx
.L148:
	movq	0(%r13), %rcx
	movl	%edi, %edx
	leaq	-1208(%rsi), %rbp
	addq	%rsi, %rcx
	call	bwg_curve_math__eval_curve
	movl	%edi, %edx
	leaq	1208(%rsi), %rcx
	addq	0(%r13), %rcx
	cltq
	leaq	(%rax,%rax,4), %r8
	leaq	(%r8,%r8), %r15
	call	bwg_curve_math__eval_curve
	movq	0(%r13), %rcx
	movl	%edi, %edx
	movl	%eax, 80(%rsp)
	addq	%rbp, %rcx
	call	bwg_curve_math__eval_curve
	movq	0(%r13), %rcx
	movl	%r14d, %edx
	movl	%eax, 88(%rsp)
	addq	%rsi, %rcx
	call	bwg_curve_math__eval_curve
	movl	%r14d, %edx
	leaq	1208(%rsi), %rcx
	addq	0(%r13), %rcx
	cltq
	leaq	(%rax,%rax,4), %r9
	addq	%r9, %r9
	movq	%r9, 72(%rsp)
	call	bwg_curve_math__eval_curve
	movq	0(%r13), %rcx
	movl	%r14d, %edx
	movslq	%eax, %r12
	addq	%rbp, %rcx
	call	bwg_curve_math__eval_curve
	movq	0(%r13), %rcx
	movq	72(%rsp), %r9
	movslq	%eax, %rdx
	imulq	$10872, %rbx, %rax
	addq	104(%rsp), %rax
	cmpb	$0, 7064(%rcx,%rax)
	jne	.L265
	movslq	88(%rsp), %rbp
	movl	$20000000, %r11d
	movq	%r15, %r8
	movq	%rbp, %r10
	shrq	$63, %r10
	addq	%rbp, %r10
	sarq	%r10
	leaq	(%r10,%r15), %rax
	cmpq	%r11, %rax
	cmovg	%r11, %rax
	xorl	%r11d, %r11d
	testq	%rax, %rax
	cmovs	%r11, %rax
	subq	%r10, %r8
	movl	$20000000, %r10d
	movl	$20000000, %r11d
	cmpq	%r10, %r8
	cmovg	%r10, %r8
	xorl	%r10d, %r10d
	testq	%r8, %r8
	cmovs	%r10, %r8
	movq	%rdx, %r10
	shrq	$63, %r10
	addq	%r10, %rdx
	sarq	%rdx
	leaq	(%rdx,%r9), %r10
	cmpq	%r11, %r10
	cmovg	%r11, %r10
	xorl	%r11d, %r11d
	testq	%r10, %r10
	cmovs	%r11, %r10
	subq	%rdx, %r9
	jmp	.L232
.L264:
	movl	112(%rsp), %ebp
	jmp	.L139
.L240:
	movl	%ebp, 8(%r11)
	jmp	.L116
.L248:
	movq	0(%r13), %rax
	movl	%edi, %edx
	leaq	-105296(%rax,%r15), %rcx
	call	bwg_curve_math__eval_curve
	movl	$10000000, %edx
	cmpl	%edx, %eax
	cmovle	%eax, %edx
	movl	$20000, %eax
	cmpl	%eax, %edx
	movl	%edx, %ecx
	cmovl	%eax, %ecx
	movl	$1000000000, %eax
	cqto
	idivq	%rcx
	movabsq	$438612542263811039, %rdx
	salq	$27, %rax
	mulq	%rdx
	shrq	$15, %rdx
	movl	%edx, 264(%rsp)
	jmp	.L137
.L247:
	movq	0(%r13), %rax
	movl	%edi, %edx
	leaq	-106504(%rax,%r15), %rcx
	call	bwg_curve_math__eval_curve
	movl	$10000000, %edx
	cmpl	%edx, %eax
	cmovle	%eax, %edx
	movl	$20000, %eax
	cmpl	%eax, %edx
	movl	%edx, %ecx
	cmovl	%eax, %ecx
	movl	$1000000000, %eax
	cqto
	idivq	%rcx
	movabsq	$438612542263811039, %rdx
	salq	$27, %rax
	mulq	%rdx
	shrq	$15, %rdx
	movl	%edx, 244(%rsp)
	jmp	.L136
.L246:
	leaq	-110128(%rax,%r15), %rcx
	movl	%edi, %edx
	call	bwg_curve_math__eval_curve
	movslq	%eax, %rsi
	movl	$10000, %eax
	cmpq	%rax, %rsi
	cmovg	%rax, %rsi
	xorl	%eax, %eax
	testq	%rsi, %rsi
	cmovns	%rsi, %rax
	movq	%rax, 200(%rsp)
	movq	0(%r13), %rax
	jmp	.L135
.L245:
	leaq	-111336(%rax,%r15), %rcx
	movl	%edi, %edx
	call	bwg_curve_math__eval_curve
	movslq	%eax, %rsi
	movl	$10000, %eax
	cmpq	%rax, %rsi
	cmovg	%rax, %rsi
	xorl	%eax, %eax
	testq	%rsi, %rsi
	cmovns	%rsi, %rax
	movq	%rax, 192(%rsp)
	movq	0(%r13), %rax
	jmp	.L134
.L108:
	movaps	1104(%rsp), %xmm6
	nop
	addq	$1128, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
.L160:
	leaq	.LC21(%rip), %rax
.L233:
	movq	%rax, 288(%rsp)
	leaq	288(%rsp), %rcx
	leaq	.LC1(%rip), %rax
	movq	%rax, 296(%rsp)
	call	system__assertions__raise_assert_failure
.L158:
	leaq	.LC20(%rip), %rax
	jmp	.L233
.L209:
	movl	$-32767, %r10d
	jmp	.L170
.L207:
	movl	$-32767, %r9d
	jmp	.L169
.L179:
	movl	$883, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L235:
	leaq	.LC12(%rip), %rax
	jmp	.L233
.L237:
	leaq	.LC14(%rip), %rax
	jmp	.L233
.L236:
	leaq	.LC13(%rip), %rax
	jmp	.L233
.L263:
	movl	$542, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L241:
	movl	%ebp, 8(%r11)
	leaq	.LC16(%rip), %rax
.L234:
	movq	%rax, 288(%rsp)
	leaq	288(%rsp), %rcx
	leaq	.LC4(%rip), %rax
	movq	%rax, 296(%rsp)
	call	system__assertions__raise_assert_failure
.L243:
	movl	$652, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L129:
	movl	$648, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
	.p2align 4,,10
	.p2align 3
.L251:
	movl	$878, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L253:
	movl	$883, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L255:
	movl	$887, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L254:
	movl	$885, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L244:
	movl	$654, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
	.p2align 4,,10
	.p2align 3
.L259:
	leaq	.LC19(%rip), %rax
	jmp	.L233
.L258:
	leaq	.LC18(%rip), %rax
	jmp	.L233
.L257:
	leaq	.LC17(%rip), %rax
	jmp	.L233
.L238:
	leaq	.LC15(%rip), %rax
	jmp	.L234
	.p2align 4,,10
	.p2align 3
.L252:
	movl	$882, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L173:
	movl	$882, %edx
	leaq	.LC7(%rip), %rcx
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
	movdqa	.LC22(%rip), %xmm0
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
	jg	.L267
	movslq	%edx, %r8
	subl	%edx, %eax
	movdqa	.LC22(%rip), %xmm0
	leaq	8(%r9), %rcx
	leaq	1(%r8,%rax), %r10
	movq	%r8, %rdx
	.p2align 6
	.p2align 4
	.p2align 3
.L269:
	movq	%rdx, %rax
	addq	$1, %rdx
	addq	$32, %rcx
	subq	%r8, %rax
	salq	$5, %rax
	movl	$1, (%rax,%r9)
	movups	%xmm0, -32(%rcx)
	movq	$0, 24(%rax,%r9)
	cmpq	%r10, %rdx
	jne	.L269
.L267:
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
	movdqa	.LC23(%rip), %xmm0
	xorl	%eax, %eax
	movb	$1, (%rcx)
	movl	$0, 4(%rcx)
	movl	$0, 28(%rcx)
	movups	%xmm0, 8(%rcx)
	movdqa	.LC22(%rip), %xmm0
	movw	%ax, 24(%rcx)
	movl	$1, %eax
	.p2align 6
	.p2align 4
	.p2align 3
.L272:
	movq	%rax, %rdx
	salq	$5, %rdx
	movl	$1, (%rdx,%rcx)
	movq	%rax, %rdx
	addq	$1, %rax
	salq	$5, %rdx
	movq	$0, 24(%rcx,%rdx)
	movups	%xmm0, 8(%rcx,%rdx)
	cmpq	$26, %rax
	jne	.L272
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
	movdqa	.LC24(%rip), %xmm1
	pxor	%xmm0, %xmm0
	movabsq	$6510590023109513780, %rax
	movq	$0, (%rcx)
	movl	$1, 8(%rcx)
	movq	%rax, 188(%rcx)
	movq	$0, 228(%rcx)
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
	movups	%xmm0, 196(%rcx)
	movups	%xmm0, 212(%rcx)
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
	.section .rdata,"dr"
	.align 8
.LC27:
	.ascii "Loop_Invariant failed at bwg_wav_synth.adb:317"
	.align 8
.LC28:
	.ascii "failed postcondition from bwg_wav_synth.ads:81"
	.text
	.align 2
	.p2align 4
	.globl	bwg_wav_synth__plan_wav_render
	.def	bwg_wav_synth__plan_wav_render;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_wav_synth__plan_wav_render
bwg_wav_synth__plan_wav_render:
.LFB21:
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
	orb	$0, -12424(%rsp)
	subq	$136, %rsp
	.seh_stackalloc	136
	.seh_endprologue
	movdqa	.LC23(%rip), %xmm0
	movl	$1, %eax
	movq	%rcx, %r12
	movl	%edx, %ecx
	xorl	%edx, %edx
	movb	$1, (%r9)
	movl	$0, 4(%r9)
	movl	%r8d, %ebx
	movw	%dx, 24(%r9)
	movl	$0, 28(%r9)
	movups	%xmm0, 8(%r9)
	movdqa	.LC22(%rip), %xmm0
	.p2align 6
	.p2align 4
	.p2align 3
.L278:
	movq	%rax, %r8
	addq	$1, %rax
	salq	$5, %r8
	movl	$1, (%r9,%r8)
	movq	$0, 24(%r9,%r8)
	movups	%xmm0, 8(%r9,%r8)
	cmpq	$26, %rax
	jne	.L278
	movl	4360(%r12), %eax
	testl	%eax, %eax
	je	.L277
	cmpl	$25, %eax
	ja	.L321
	movq	%rax, 48(%rsp)
	movl	$1, %r15d
	xorl	%r13d, %r13d
	xorl	%ebp, %ebp
	movq	$120812, 40(%rsp)
	leaq	20348(%r12), %rdi
	movl	$10000, %r8d
	movabsq	$10000000000000, %r14
	movb	$0, 63(%rsp)
	movb	%cl, 216(%rsp)
	movl	%ebx, 224(%rsp)
	movq	%r9, 232(%rsp)
	.p2align 4
	.p2align 3
.L281:
	imulq	$120812, %r15, %rax
	addq	%r12, %rax
	movl	-116176(%rax), %edx
	movl	-116172(%rax), %ecx
	movl	$1000000, %eax
	cmpl	%eax, %edx
	cmovbe	%edx, %eax
	testl	%ecx, %ecx
	jne	.L282
	movl	%eax, %ebx
	imulq	$26460, %rbx, %rbx
	movq	%rbx, %rsi
.L283:
	cmpl	$1025, 4368(%r12)
	je	.L322
.L285:
	movq	%r14, %rcx
	leaq	0(%rbp,%rsi), %rax
	subq	%rsi, %rcx
	cmpq	%rbp, %rcx
	cmovl	%r14, %rax
	movq	%rax, %rbp
	testl	%edx, %edx
	je	.L303
	movl	$476280000, %eax
	subq	%rsi, %rax
	cmpq	%r13, %rax
	jl	.L304
	addq	%r13, %rsi
	cmpq	$476280000, %rsi
	jg	.L323
.L288:
	movq	%r15, %rax
	salq	$5, %rax
	addq	232(%rsp), %rax
	movl	%r15d, (%rax)
	movq	%rsi, 24(%rax)
	movq	%r13, 8(%rax)
	xorl	%r13d, %r13d
	movq	%rbx, 16(%rax)
	leaq	-15716(%rdi), %rbx
	.p2align 4
	.p2align 3
.L290:
	leaq	208(%rsp), %rax
	leaq	96(%rsp), %r10
	movq	%r8, 96(%rsp)
	movq	%rax, 120(%rsp)
	movq	%rbx, 104(%rsp)
	movl	%r13d, 112(%rsp)
	call	bwg_wav_synth__update_peak_at_x___wrapped_statements.1
	movq	96(%rsp), %r8
	leaq	-10000(%r8), %rax
	cmpq	$100000, %rax
	ja	.L324
	addl	$625, %r13d
	cmpl	$10625, %r13d
	jne	.L290
	leaq	-13288(%rdi), %rdx
	movq	%rbx, %rcx
	call	bwg_wav_synth__sample_curve_peaks
	leaq	-12080(%rdi), %rdx
	movq	%rbx, %rcx
	movq	%rax, %r8
	call	bwg_wav_synth__sample_curve_peaks
	movq	%rax, %r8
	imulq	$120812, %r15, %rax
	movl	-116180(%r12,%rax), %eax
	cmpl	$10, %eax
	ja	.L325
	testl	%eax, %eax
	jne	.L326
	cmpq	48(%rsp), %r15
	je	.L327
.L294:
	addq	$120812, 40(%rsp)
	addq	$1, %r15
	addq	$120812, %rdi
	cmpq	%r14, %rbp
	jg	.L328
	movq	%rsi, %r13
	jmp	.L281
	.p2align 4,,10
	.p2align 3
.L303:
	movq	%r13, %rsi
	movl	$1, %ebx
	jmp	.L288
	.p2align 4,,10
	.p2align 3
.L282:
	cmpl	$10000, %ecx
	jbe	.L284
	movl	%eax, %esi
	movb	$1, 63(%rsp)
	imulq	$26460, %rsi, %rbx
	imulq	$264600000, %rsi, %rsi
	cmpl	$1025, 4368(%r12)
	jne	.L285
.L322:
	movl	4628(%r12), %eax
	testl	%eax, %eax
	jle	.L285
	leaq	-15704(%rdi), %rcx
	movq	%r8, 72(%rsp)
	movl	%edx, 64(%rsp)
	call	bwg_curve_math__curve_has_nonzero
	movl	64(%rsp), %edx
	movq	72(%rsp), %r8
	testb	%al, %al
	je	.L329
.L286:
	movq	232(%rsp), %rax
	movb	$1, 25(%rax)
	jmp	.L285
	.p2align 4,,10
	.p2align 3
.L326:
	imulq	$10872, %rax, %rax
	movq	40(%rsp), %rcx
	movq	%rsi, 64(%rsp)
	movq	%rdi, %rsi
	leaq	-100464(%r12,%rcx), %r13
	addq	%r13, %rax
	movq	%rax, %r13
	.p2align 4
	.p2align 3
.L293:
	movq	%rsi, %rdx
	movq	%rbx, %rcx
	call	bwg_wav_synth__sample_curve_peaks
	leaq	1208(%rsi), %rdx
	movq	%rbx, %rcx
	addq	$10872, %rsi
	movq	%rax, %r8
	call	bwg_wav_synth__sample_curve_peaks
	movq	%rax, %r8
	cmpq	%rsi, %r13
	jne	.L293
	movq	64(%rsp), %rsi
	cmpq	48(%rsp), %r15
	jne	.L294
.L327:
	movzbl	216(%rsp), %ecx
	movl	224(%rsp), %ebx
	movq	232(%rsp), %r9
	testq	%rsi, %rsi
	je	.L330
	movabsq	$1713330243218011869, %rax
	mulq	%rbp
	shrq	$12, %rdx
	movl	%edx, 28(%r9)
	testl	%ebx, %ebx
	jle	.L296
	movl	$10800, %eax
	cmpl	%eax, %ebx
	cmovle	%ebx, %eax
	imulq	$44100, %rax, %rax
	cmpq	%rax, %rsi
	jle	.L298
	movb	$1, 24(%r9)
	movq	%rax, %rsi
.L298:
	testb	%cl, %cl
	movl	$10000, %edx
	movl	4360(%r12), %eax
	movq	%rsi, 8(%r9)
	cmove	%rdx, %r8
	movb	$0, (%r9)
	movl	%eax, 4(%r9)
	movq	%r8, 16(%r9)
	testl	%eax, %eax
	jle	.L331
.L277:
	nop
	addq	$136, %rsp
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
.L304:
	movl	$476280000, %esi
	jmp	.L288
	.p2align 4,,10
	.p2align 3
.L284:
	movl	%eax, %ebx
	movl	%ecx, %esi
	imulq	$26460, %rbx, %rbx
	imulq	%rbx, %rsi
	cmpl	$99, %ecx
	seta	%al
	orb	%al, 63(%rsp)
	jmp	.L283
.L329:
	leaq	-14496(%rdi), %rcx
	call	bwg_curve_math__curve_has_nonzero
	movl	64(%rsp), %edx
	movq	72(%rsp), %r8
	testb	%al, %al
	je	.L285
	jmp	.L286
.L296:
	cmpq	$26460000, %rsi
	setg	%al
	testb	%al, 63(%rsp)
	je	.L298
	movb	$1, 24(%r9)
	movl	$26460000, %esi
	jmp	.L298
.L330:
	movb	$2, (%r9)
	jmp	.L277
.L324:
	leaq	.LC11(%rip), %rax
	leaq	80(%rsp), %rcx
	movq	%rax, 80(%rsp)
	leaq	.LC2(%rip), %rax
	movq	%rax, 88(%rsp)
	call	system__assertions__raise_assert_failure
.L331:
	leaq	.LC28(%rip), %rax
.L320:
	movq	%rax, 80(%rsp)
	leaq	80(%rsp), %rcx
	leaq	.LC1(%rip), %rax
	movq	%rax, 88(%rsp)
	call	system__assertions__raise_assert_failure
.L325:
	movl	$380, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
.L323:
	movl	$361, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L321:
	movl	$315, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
	.p2align 4,,10
	.p2align 3
.L328:
	leaq	.LC27(%rip), %rax
	jmp	.L320
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_wav_synth__init_synth
	.def	bwg_wav_synth__init_synth;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_wav_synth__init_synth
bwg_wav_synth__init_synth:
.LFB23:
	.seh_endprologue
	pxor	%xmm0, %xmm0
	xorl	%eax, %eax
	movups	%xmm0, 176(%rcx)
	movups	%xmm0, 192(%rcx)
	movups	%xmm0, 208(%rcx)
	movups	%xmm0, 224(%rcx)
.L333:
	movl	%eax, %edx
	addl	$64, %eax
	movups	%xmm0, (%rcx,%rdx)
	movups	%xmm0, 16(%rcx,%rdx)
	movups	%xmm0, 32(%rcx,%rdx)
	movups	%xmm0, 48(%rcx,%rdx)
	cmpl	$192, %eax
	jb	.L333
	movdqa	.LC29(%rip), %xmm0
	movl	$1, 8(%rcx)
	movups	%xmm0, 180(%rcx)
	nop
	ret
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC3:
	.long	0
	.long	43
	.text
	.align 2
	.p2align 4
	.globl	bwg_wav_synth__make_wav_header
	.def	bwg_wav_synth__make_wav_header;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_wav_synth__make_wav_header
bwg_wav_synth__make_wav_header:
.LFB28:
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
	js	.L337
	leaq	0(,%rbx,4), %rdx
	movl	$4294967295, %eax
	cmpq	%rax, %rdx
	jg	.L337
	movl	$1179011410, 8(%r9)
	leaq	.LC3(%rip), %rdx
	leaq	8(%r9), %r10
	movq	%rdx, 40(%rsp)
	leaq	32(%rsp), %rcx
	movl	$4, %edx
	leal	36(,%rbx,4), %r8d
	movq	%r10, 32(%rsp)
	call	bwg_wav_synth__put_u32_le.constprop.0
	leaq	32(%rsp), %rcx
	movabsq	$2338614392529502551, %rax
	leaq	.LC3(%rip), %rdx
	movq	%rax, 16(%r9)
	movl	$16, %r8d
	movq	%rdx, 40(%rsp)
	movl	$16, %edx
	movq	%r10, 32(%rsp)
	call	bwg_wav_synth__put_u32_le.constprop.0
	leaq	32(%rsp), %rcx
	movl	$1, %r8d
	leaq	.LC3(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	$20, %edx
	movq	%r10, 32(%rsp)
	call	bwg_wav_synth__put_u16_le.constprop.0
	movl	$2, %r8d
	movq	%r10, 32(%rsp)
	leaq	.LC3(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	$22, %edx
	call	bwg_wav_synth__put_u16_le.constprop.0
	movl	$44100, %r8d
	movq	%r10, 32(%rsp)
	leaq	.LC3(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	$24, %edx
	call	bwg_wav_synth__put_u32_le.constprop.0
	leaq	32(%rsp), %rcx
	movl	$176400, %r8d
	leaq	.LC3(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	$28, %edx
	movq	%r10, 32(%rsp)
	call	bwg_wav_synth__put_u32_le.constprop.0
	leaq	32(%rsp), %rcx
	movl	$4, %r8d
	leaq	.LC3(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	$32, %edx
	movq	%r10, 32(%rsp)
	call	bwg_wav_synth__put_u16_le.constprop.0
	movl	$16, %r8d
	movq	%r10, 32(%rsp)
	leaq	.LC3(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	$34, %edx
	call	bwg_wav_synth__put_u16_le.constprop.0
	movl	$1635017060, 44(%r9)
	leaq	.LC3(%rip), %rdx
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
.L337:
	movl	$491, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
	nop
	.seh_endproc
	.align 2
	.p2align 4
	.globl	bwg_wav_synth__Tsafe_inc_arrBIP
	.def	bwg_wav_synth__Tsafe_inc_arrBIP;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_wav_synth__Tsafe_inc_arrBIP
bwg_wav_synth__Tsafe_inc_arrBIP:
.LFB33:
	.seh_endprologue
	nop
	ret
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC35:
	.ascii "failed precondition from bwg_wav_synth.ads:102"
	.align 8
.LC36:
	.ascii "failed precondition from bwg_wav_synth.ads:103"
	.align 8
.LC37:
	.ascii "failed precondition from bwg_wav_synth.ads:104"
	.align 8
.LC38:
	.ascii "failed precondition from bwg_wav_synth.ads:105"
	.align 8
.LC39:
	.ascii "failed precondition from bwg_wav_synth.ads:106"
	.align 8
.LC40:
	.ascii "failed postcondition from bwg_wav_synth.ads:107"
	.align 8
.LC41:
	.ascii "failed postcondition from bwg_wav_synth.ads:108"
	.align 8
.LC42:
	.ascii "failed postcondition from bwg_wav_synth.ads:109"
	.text
	.align 2
	.p2align 4
	.globl	bwg_wav_synth__render_wav_chunk
	.def	bwg_wav_synth__render_wav_chunk;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_wav_synth__render_wav_chunk
bwg_wav_synth__render_wav_chunk:
.LFB34:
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
	jne	.L351
	movl	4(%rdx), %eax
	testl	%eax, %eax
	jle	.L352
	cmpl	8(%r8), %eax
	jl	.L353
	movq	56(%rsp), %rax
	movl	(%rax), %ecx
	testl	%ecx, %ecx
	jne	.L354
	cmpl	$16382, 4(%rax)
	jle	.L355
	leaq	64(%rsp), %r10
	movq	%rdx, 88(%rsp)
	movq	%r8, 80(%rsp)
	call	bwg_wav_synth__render_wav_chunk___wrapped_statements.5
	movq	88(%rsp), %rax
	movq	80(%rsp), %rdx
	movl	4(%rax), %eax
	cmpl	%eax, 8(%rdx)
	jg	.L356
	movl	96(%rsp), %eax
	cmpl	$16384, %eax
	jg	.L357
	testb	$3, %al
	jne	.L358
	nop
	addq	$120, %rsp
	ret
.L351:
	leaq	.LC35(%rip), %rax
.L349:
	movq	%rax, 32(%rsp)
	leaq	32(%rsp), %rcx
	leaq	.LC1(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
.L358:
	leaq	.LC42(%rip), %rax
.L350:
	movq	%rax, 32(%rsp)
	leaq	32(%rsp), %rcx
	leaq	.LC2(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
.L357:
	leaq	.LC41(%rip), %rax
	jmp	.L350
.L356:
	leaq	.LC40(%rip), %rax
	jmp	.L350
.L355:
	leaq	.LC39(%rip), %rax
	jmp	.L349
.L354:
	leaq	.LC38(%rip), %rax
	jmp	.L349
.L353:
	leaq	.LC37(%rip), %rax
	jmp	.L349
.L352:
	leaq	.LC36(%rip), %rax
	jmp	.L349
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
.LC22:
	.quad	0
	.quad	1
	.align 16
.LC23:
	.quad	0
	.quad	10000
	.align 16
.LC24:
	.long	0
	.long	0
	.long	305419896
	.long	-1640531527
	.align 16
.LC29:
	.long	305419896
	.long	-1640531527
	.long	-1515908556
	.long	1515864865
	.ident	"GCC: (GNAT-FSF-builds) 16.1.0"
	.def	__gnat_rcheck_CE_Overflow_Check;	.scl	2;	.type	32;	.endef
	.def	system__assertions__raise_assert_failure;	.scl	2;	.type	32;	.endef
	.def	bwg_curve_math__eval_curve;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Invalid_Data;	.scl	2;	.type	32;	.endef
	.def	memset;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Range_Check;	.scl	2;	.type	32;	.endef
	.def	bwg_curve_math__curve_has_nonzero;	.scl	2;	.type	32;	.endef
	.def	system__secondary_stack__ss_allocate;	.scl	2;	.type	32;	.endef
