	.file	"main.adb"
	.text
	.section .rdata,"dr"
	.align 8
.LC24:
	.ascii "bwg2gnaural - Convert BrainWave Generator (.bwg) files to Gnaural (.gnaural) or WAV audio (.wav)"
.LC25:
.LC26:
	.ascii "Usage:"
	.align 8
.LC27:
	.ascii "  bwg2gnaural <input.bwg> [output.gnaural | output.wav | output_dir] [options]"
.LC28:
	.ascii "Options:"
	.align 8
.LC29:
	.ascii "  --list             List all presets in the .bwg file without converting"
	.align 8
.LC30:
	.ascii "  --preset <N>       Convert only preset #N (1-based index from --list)"
	.align 8
.LC31:
	.ascii "  --all              Convert all presets into output directory"
	.align 8
.LC32:
	.ascii "  --wav              Export 16-bit 44.1 kHz stereo WAV audio (auto-enabled for .wav output)"
	.align 8
.LC33:
	.ascii "  --seconds <N>      Maximum WAV duration in seconds (0 = auto; caps continuous loops at 600s)"
	.align 8
.LC34:
	.ascii "  --no-normalize     Keep raw per-voice volumes (do not scale by voice count)"
	.align 8
.LC35:
	.ascii "  --help, -h         Show this help message"
	.align 8
.LC6:
	.long	1
	.long	0
	.align 8
.LC7:
	.long	1
	.long	96
	.align 8
.LC8:
	.long	1
	.long	6
	.align 8
.LC9:
	.long	1
	.long	78
	.align 8
.LC10:
	.long	1
	.long	8
	.align 8
.LC11:
	.long	1
	.long	73
	.align 8
.LC12:
	.long	1
	.long	71
	.align 8
.LC13:
	.long	1
	.long	62
	.align 8
.LC14:
	.long	1
	.long	91
	.align 8
.LC15:
	.long	1
	.long	94
	.align 8
.LC16:
	.long	1
	.long	77
	.align 8
.LC17:
	.long	1
	.long	43
	.text
	.align 2
	.p2align 4
	.def	main__print_usage.0;	.scl	3;	.type	32;	.endef
	.seh_proc	main__print_usage.0
main__print_usage.0:
.LFB2:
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
	leaq	.LC24(%rip), %rax
	leaq	.LC25(%rip), %rbx
	leaq	.LC6(%rip), %rsi
	movq	%rax, 32(%rsp)
	leaq	32(%rsp), %rcx
	leaq	.LC7(%rip), %rax
	movq	%rax, 40(%rsp)
	call	ada__text_io__put_line__2
	leaq	32(%rsp), %rcx
	movq	%rbx, 32(%rsp)
	movq	%rsi, 40(%rsp)
	call	ada__text_io__put_line__2
	leaq	.LC26(%rip), %rax
	leaq	32(%rsp), %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC8(%rip), %rax
	movq	%rax, 40(%rsp)
	call	ada__text_io__put_line__2
	leaq	.LC27(%rip), %rax
	leaq	32(%rsp), %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC9(%rip), %rax
	movq	%rax, 40(%rsp)
	call	ada__text_io__put_line__2
	leaq	32(%rsp), %rcx
	movq	%rbx, 32(%rsp)
	movq	%rsi, 40(%rsp)
	call	ada__text_io__put_line__2
	leaq	.LC28(%rip), %rax
	leaq	32(%rsp), %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC10(%rip), %rax
	movq	%rax, 40(%rsp)
	call	ada__text_io__put_line__2
	leaq	.LC29(%rip), %rax
	leaq	32(%rsp), %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC11(%rip), %rax
	movq	%rax, 40(%rsp)
	call	ada__text_io__put_line__2
	leaq	.LC30(%rip), %rax
	leaq	32(%rsp), %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC12(%rip), %rax
	movq	%rax, 40(%rsp)
	call	ada__text_io__put_line__2
	leaq	.LC31(%rip), %rax
	leaq	32(%rsp), %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC13(%rip), %rax
	movq	%rax, 40(%rsp)
	call	ada__text_io__put_line__2
	leaq	.LC32(%rip), %rax
	leaq	32(%rsp), %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC14(%rip), %rax
	movq	%rax, 40(%rsp)
	call	ada__text_io__put_line__2
	leaq	.LC33(%rip), %rax
	leaq	32(%rsp), %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC15(%rip), %rax
	movq	%rax, 40(%rsp)
	call	ada__text_io__put_line__2
	leaq	.LC34(%rip), %rax
	leaq	32(%rsp), %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC16(%rip), %rax
	movq	%rax, 40(%rsp)
	call	ada__text_io__put_line__2
	leaq	.LC35(%rip), %rax
	leaq	32(%rsp), %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC17(%rip), %rax
	movq	%rax, 40(%rsp)
	call	ada__text_io__put_line__2
	nop
	addq	$56, %rsp
	popq	%rbx
	popq	%rsi
	ret
	.seh_endproc
	.section .rdata,"dr"
.LC36:
	.ascii "main.adb"
	.space 1
	.text
	.align 2
	.p2align 4
	.def	main__strip_extension.4;	.scl	3;	.type	32;	.endef
	.seh_proc	main__strip_extension.4
main__strip_extension.4:
.LFB8:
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
	orb	$0, -12368(%rsp)
	subq	$80, %rsp
	.seh_stackalloc	80
	.seh_endprologue
	movdqu	(%rdx), %xmm0
	movq	%rcx, %rsi
	leaq	48(%rsp), %rdx
	leaq	64(%rsp), %rcx
	movaps	%xmm0, 48(%rsp)
	call	ada__directories__simple_name
	movq	72(%rsp), %r10
	xorl	%eax, %eax
	movq	64(%rsp), %rdi
	movq	(%r10), %xmm0
	pshufd	$0xe5, %xmm0, %xmm1
	movd	%xmm1, %r8d
	movd	%xmm0, %r9d
	testl	%r8d, %r8d
	movslq	%r9d, %rdx
	cmovle	%r8d, %eax
	cmpl	%r8d, %r9d
	jle	.L4
	cmpl	%r9d, %eax
	jge	.L5
	testl	%r9d, %r9d
	jns	.L23
	addl	$1, %r8d
	jl	.L17
	movl	$-1, %ebp
.L18:
	movslq	%ebp, %rcx
	subq	%rdx, %rcx
	leaq	1(%rcx), %r8
	addq	$12, %rcx
	andq	$-4, %rcx
.L15:
	movl	(%r10), %r12d
	movl	$4, %edx
	movq	%r8, 40(%rsp)
	call	system__secondary_stack__ss_allocate
	movq	40(%rsp), %r8
	movq	%rdi, %rdx
	movl	%r12d, (%rax)
	leaq	8(%rax), %rcx
	movq	%rax, %rbx
	movl	%ebp, 4(%rax)
	call	memcpy
	movq	%rax, %rcx
.L16:
	movq	%rsi, %rax
	movq	%rcx, (%rsi)
	movq	%rbx, 8(%rsi)
	nop
	addq	$80, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	ret
.L4:
	cmpl	%r9d, %eax
	jge	.L5
	movslq	%r8d, %r11
	movq	%rdi, %rcx
	leaq	1(%r11), %rax
	subq	%rdx, %rcx
	jmp	.L10
	.p2align 4
	.p2align 4,,10
	.p2align 3
.L8:
	cmpq	%rax, %rdx
	je	.L24
.L10:
	subq	$1, %rax
	cmpb	$46, (%rcx,%rax)
	jne	.L8
	movl	%eax, %ebp
	testl	%eax, %eax
	js	.L25
.L9:
	cmpl	%r9d, %ebp
	jle	.L13
	subl	$1, %ebp
	cmpl	%ebp, %r9d
	setle	%cl
	cmpl	%r8d, %ebp
	setg	%al
	testb	%al, %cl
	jne	.L17
	xorl	%r8d, %r8d
	movl	$8, %ecx
	cmpl	%ebp, %r9d
	jg	.L15
	jmp	.L18
.L24:
	xorl	%ebp, %ebp
	jmp	.L9
.L23:
	xorl	%ebp, %ebp
	movl	$8, %ecx
.L12:
	movl	$4, %edx
	movq	%xmm0, 40(%rsp)
	call	system__secondary_stack__ss_allocate
	movq	40(%rsp), %xmm0
	movq	%rbp, %r8
	movq	%rdi, %rdx
	leaq	8(%rax), %rcx
	movq	%rax, %rbx
	movq	%xmm0, (%rax)
	call	memcpy
	movq	%rax, %rcx
	jmp	.L16
.L13:
	subq	%rdx, %r11
	leaq	12(%r11), %rcx
	leaq	1(%r11), %rbp
	andq	$-4, %rcx
	jmp	.L12
.L5:
	movl	$83, %edx
	leaq	.LC36(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L17:
	movl	$93, %edx
	leaq	.LC36(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L25:
	movl	$88, %edx
	leaq	.LC36(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
	nop
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC5:
	.long	1
	.long	20
	.text
	.align 2
	.p2align 4
	.def	main__format_duration.3;	.scl	3;	.type	32;	.endef
	.seh_proc	main__format_duration.3
main__format_duration.3:
.LFB6:
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%r15
	.seh_pushreg	%r15
	pushq	%r14
	.seh_pushreg	%r14
	pushq	%r13
	.seh_pushreg	%r13
	pushq	%r12
	.seh_pushreg	%r12
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	orb	$0, -4096(%rsp)
	orb	$0, -8192(%rsp)
	orb	$0, -12288(%rsp)
	orb	$0, -12536(%rsp)
	subq	$248, %rsp
	.seh_stackalloc	248
	leaq	240(%rsp), %rbp
	.seh_setframe	%rbp, 240
	.seh_endprologue
	movabsq	$2361183241434822607, %rax
	movq	%rdx, %rdi
	imulq	%rdx
	leaq	-96(%rbp), %rbx
	movq	%rcx, %rsi
	movq	%rdi, %r15
	movq	%rbx, -144(%rbp)
	movabsq	$-8608480567731124087, %rax
	sarq	$63, %r15
	sarq	$7, %rdx
	movq	%rdx, %rcx
	subq	%r15, %rcx
	movq	%rcx, %r8
	movq	%rcx, %rdx
	sarq	$63, %r8
	xorq	%r8, %rdx
	mulq	%rdx
	shrq	$5, %rdx
	xorq	%r8, %rdx
	imulq	$60, %rdx, %rax
	leaq	.LC5(%rip), %rdx
	movq	%rdx, -136(%rbp)
	leaq	-144(%rbp), %rdx
	subq	%rax, %rcx
	movq	%rcx, %r14
	call	system__img_lli__impl__image_integer
	movl	$2, %r8d
	leaq	-160(%rbp), %rdx
	leaq	-144(%rbp), %rcx
	movl	%eax, -116(%rbp)
	leaq	-120(%rbp), %rax
	movq	%rbx, -160(%rbp)
	movq	%rax, -152(%rbp)
	movl	$1, -120(%rbp)
	call	ada__strings__fixed__trim
	movq	-136(%rbp), %rax
	movq	-144(%rbp), %r12
	movl	4(%rax), %ebx
	movl	(%rax), %r13d
	xorl	%eax, %eax
	testl	%ebx, %ebx
	cmovle	%ebx, %eax
	cmpl	%eax, %r13d
	jle	.L71
	movabsq	$5037190915060954895, %rax
	imulq	%rdi
	sarq	$14, %rdx
	movq	%rdx, %rcx
	subq	%r15, %rcx
	cmpq	$9, %r14
	jg	.L28
	leaq	.LC5(%rip), %rdx
	leaq	-64(%rbp), %rdi
	movq	%rdx, -136(%rbp)
	leaq	-144(%rbp), %rdx
	movq	%rdi, -144(%rbp)
	call	system__img_lli__impl__image_integer
	leaq	-160(%rbp), %rdx
	movl	$2, %r8d
	leaq	-144(%rbp), %rcx
	movl	%eax, -108(%rbp)
	leaq	-112(%rbp), %rax
	movq	%rax, -152(%rbp)
	movl	$1, -112(%rbp)
	movq	%rdi, -160(%rbp)
	call	ada__strings__fixed__trim
	movq	-136(%rbp), %rdx
	movq	-144(%rbp), %r10
	movl	4(%rdx), %eax
	movl	(%rdx), %r15d
	cmpl	%r15d, %eax
	jl	.L29
	movl	%ebx, %edx
	subl	%r15d, %eax
	movl	%r15d, %edi
	subl	%r13d, %edx
	leal	3(%rax), %r14d
	cmpl	%ebx, %r13d
	leal	4(%rax,%rdx), %r11d
	cmovg	%r14d, %r11d
	leal	-1(%r11), %r9d
	movl	%r11d, %r13d
	addl	%r9d, %edi
	jo	.L72
	testl	%r15d, %r15d
	jle	.L73
	movl	%r15d, %r11d
	addl	$1, %eax
	movl	$12, %ecx
	movl	$4, %edx
	subq	%r11, %rcx
	movl	%eax, -168(%rbp)
	movslq	%edi, %rax
	addq	%rax, %rcx
	movl	%r9d, -180(%rbp)
	andq	$-4, %rcx
	movq	%r10, -192(%rbp)
	movq	%r11, -176(%rbp)
	call	system__secondary_stack__ss_allocate
	movl	-168(%rbp), %r8d
	movq	-192(%rbp), %rdx
	movl	%edi, 4(%rax)
	leaq	8(%rax), %rdi
	movq	%rax, %rbx
	movl	%r15d, (%rax)
	movq	%rdi, %rcx
	call	memcpy
	movl	-168(%rbp), %ecx
	movl	%r14d, %eax
	movl	$12346, %r8d
	movl	-180(%rbp), %r9d
	movq	%rax, %rdx
	addl	%r15d, %ecx
	movl	%ecx, %ecx
	subq	-176(%rbp), %rcx
	movw	%r8w, 8(%rbx,%rcx)
	xorl	%r8d, %r8d
	cmpl	%r13d, %r14d
	jl	.L32
.L33:
	leaq	(%rdi,%rax), %rcx
	movq	%r12, %rdx
	call	memcpy
.L38:
	movq	%rsi, %rax
	movq	%rdi, (%rsi)
	movq	%rbx, 8(%rsi)
	nop
	leaq	8(%rbp), %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	ret
	.p2align 4,,10
	.p2align 3
.L28:
	leaq	.LC5(%rip), %rdx
	leaq	-32(%rbp), %rdi
	movq	%rdx, -136(%rbp)
	leaq	-144(%rbp), %rdx
	movq	%rdi, -144(%rbp)
	call	system__img_lli__impl__image_integer
	leaq	-144(%rbp), %rcx
	movl	$2, %r8d
	leaq	-160(%rbp), %rdx
	movl	%eax, -100(%rbp)
	leaq	-104(%rbp), %rax
	movq	%rdi, -160(%rbp)
	movq	%rax, -152(%rbp)
	movl	$1, -104(%rbp)
	call	ada__strings__fixed__trim
	movq	-136(%rbp), %rax
	movq	-144(%rbp), %rcx
	movl	4(%rax), %r10d
	movl	(%rax), %edi
	cmpl	%edi, %r10d
	jge	.L39
	cmpl	%ebx, %r13d
	jg	.L40
	subl	%r13d, %ebx
	leaq	-12288(%rsp), %rdx
	leal	2(%rbx), %edi
	movq	%rdx, %r8
	addl	$1, %ebx
	leaq	11(%rdi), %rax
	movq	%rdi, -168(%rbp)
	movq	%rdi, %r13
	andq	$-4, %rax
	movq	%rax, %r15
	leaq	15(%rdi), %rax
	shrq	$4, %rax
	salq	$4, %rax
	movq	%rax, %rcx
	andq	$-4096, %rcx
	subq	%rcx, %r8
	testb	$16, %ch
	je	.L41
	leaq	-16384(%rsp), %rdx
	orb	$0, -16384(%rsp)
.L41:
	cmpq	%r8, %rdx
	je	.L42
	orb	$0, -4096(%rdx)
	subq	$8192, %rdx
	orb	$0, (%rdx)
	jmp	.L41
	.p2align 4,,10
	.p2align 3
.L29:
	cmpl	%ebx, %r13d
	jg	.L31
	subl	%r13d, %ebx
	movl	$4, %edx
	leal	3(%rbx), %ecx
	leal	2(%rbx), %r9d
	movq	%rcx, %rdi
	addq	$11, %rcx
	movl	%r9d, -168(%rbp)
	andq	$-4, %rcx
	call	system__secondary_stack__ss_allocate
	movl	$12346, %r10d
	movl	$2, %edx
	movl	-168(%rbp), %r9d
	movl	%edi, 4(%rax)
	movq	%rax, %rbx
	leaq	8(%rax), %rdi
	movl	$1, (%rax)
	movw	%r10w, 8(%rax)
	movl	$2, %eax
.L32:
	leal	1(%r9), %r8d
	subq	%rdx, %r8
	jmp	.L33
	.p2align 4,,10
	.p2align 3
.L39:
	subl	%edi, %r10d
	leal	1(%r10), %eax
	addl	$2, %r10d
	movl	%eax, -176(%rbp)
	cmpl	%ebx, %r13d
	jle	.L74
	movl	%r10d, -180(%rbp)
	movl	-176(%rbp), %ebx
.L44:
	movl	%edi, %r13d
	addl	%ebx, %r13d
	jo	.L47
	testl	%edi, %edi
	jle	.L75
	movl	%edi, %r9d
	movslq	%r13d, %r11
	leaq	-12288(%rsp), %rdx
	subq	%r9, %r11
	leaq	1(%r11), %rax
	movq	%r11, %r15
	movq	%rax, -168(%rbp)
	leaq	16(%r11), %rax
	movq	%rdx, %r11
	movq	%rax, %r8
	andq	$-4096, %rax
	andq	$-16, %r8
	subq	%rax, %r11
	testb	$16, %ah
	je	.L50
	leaq	-16384(%rsp), %rdx
	orb	$0, -16384(%rsp)
.L50:
	cmpq	%r11, %rdx
	je	.L51
.L76:
	orb	$0, -4096(%rdx)
	subq	$8192, %rdx
	orb	$0, (%rdx)
	cmpq	%r11, %rdx
	jne	.L76
.L51:
	subq	%r8, %rax
	movq	%r9, -200(%rbp)
	movl	%r10d, -192(%rbp)
	orb	$0, (%rax,%rdx)
	subq	%r8, %rsp
	movl	-176(%rbp), %r8d
	movq	%rcx, %rdx
	leaq	32(%rsp), %r14
	movq	%r14, %rcx
	call	memcpy
	movl	-176(%rbp), %edx
	leaq	12(%r15), %r11
	xorl	%r8d, %r8d
	movl	-192(%rbp), %eax
	andq	$-4, %r11
	addl	%edi, %edx
	movq	%r11, %r15
	movl	%edx, %edx
	subq	-200(%rbp), %rdx
	movq	%rax, %rcx
	movb	$58, 32(%rsp,%rdx)
	cmpl	-180(%rbp), %eax
	jge	.L45
.L43:
	leal	1(%rbx), %r8d
	subq	%rax, %r8
	jmp	.L45
	.p2align 4,,10
	.p2align 3
.L74:
	subl	%r13d, %ebx
	leal	1(%r10,%rbx), %eax
	addl	%r10d, %ebx
	movl	%eax, -180(%rbp)
	jmp	.L44
	.p2align 4,,10
	.p2align 3
.L40:
	movb	$58, -121(%rbp)
	movl	$1, %ecx
	leaq	-121(%rbp), %r14
	xorl	%r8d, %r8d
	movq	$1, -168(%rbp)
	movl	$12, %r15d
	movl	$1, %edi
	movl	$1, %r13d
.L45:
	addq	%r14, %rcx
	movq	%r12, %rdx
	call	memcpy
	movq	%r15, %rcx
	movl	$4, %edx
	call	system__secondary_stack__ss_allocate
	movq	-168(%rbp), %r8
	movq	%r14, %rdx
	movl	%edi, (%rax)
	leaq	8(%rax), %rdi
	movq	%rax, %rbx
	movl	%r13d, 4(%rax)
	movq	%rdi, %rcx
	call	memcpy
	jmp	.L38
	.p2align 4,,10
	.p2align 3
.L31:
	movl	$4, %edx
	movl	$12, %ecx
	call	system__secondary_stack__ss_allocate
	movl	$12346, %r9d
	xorl	%r8d, %r8d
	movq	%rax, %rbx
	movabsq	$8589934593, %rax
	movq	%rax, (%rbx)
	leaq	8(%rbx), %rdi
	movl	$2, %eax
	movw	%r9w, 8(%rbx)
	jmp	.L33
	.p2align 4,,10
	.p2align 3
.L42:
	subq	%rax, %rcx
	orb	$0, (%rcx,%rdx)
	movl	$1, %ecx
	movl	$1, %edi
	subq	%rax, %rsp
	movl	$1, %eax
	movb	$58, 32(%rsp)
	leaq	32(%rsp), %r14
	jmp	.L43
.L71:
	movl	$63, %edx
	leaq	.LC36(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L75:
	movl	$68, %edx
	leaq	.LC36(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L73:
	movl	$66, %edx
	leaq	.LC36(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L47:
	movl	$68, %edx
	leaq	.LC36(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L72:
	movl	$66, %edx
	leaq	.LC36(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
	nop
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC3:
	.long	1
	.long	11
	.text
	.align 2
	.p2align 4
	.def	main__pad2.5;	.scl	3;	.type	32;	.endef
	.seh_proc	main__pad2.5
main__pad2.5:
.LFB7:
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	orb	$0, -4096(%rsp)
	orb	$0, -8192(%rsp)
	orb	$0, -12288(%rsp)
	orb	$0, -12400(%rsp)
	subq	$112, %rsp
	.seh_stackalloc	112
	.seh_endprologue
	movl	%edx, %edi
	leaq	.LC3(%rip), %rdx
	leaq	96(%rsp), %rsi
	movq	%rcx, %rbx
	movq	%rdx, 72(%rsp)
	movl	%edi, %ecx
	leaq	64(%rsp), %rdx
	movq	%rsi, 64(%rsp)
	call	system__img_int__impl__image_integer
	leaq	48(%rsp), %rdx
	leaq	64(%rsp), %rcx
	movl	$2, %r8d
	movl	%eax, 92(%rsp)
	leaq	88(%rsp), %rax
	movq	%rsi, 48(%rsp)
	movq	%rax, 56(%rsp)
	movl	$1, 88(%rsp)
	call	ada__strings__fixed__trim
	movq	72(%rsp), %rax
	xorl	%edx, %edx
	movq	64(%rsp), %rsi
	movq	(%rax), %xmm0
	pshufd	$0xe5, %xmm0, %xmm1
	movd	%xmm1, %eax
	movd	%xmm0, %ecx
	testl	%eax, %eax
	cmovle	%eax, %edx
	cmpl	%eax, %ecx
	jle	.L78
	cmpl	%edx, %ecx
	jle	.L79
	cmpl	$9, %edi
	jle	.L85
	movl	$8, %ecx
	xorl	%r8d, %r8d
.L81:
	movl	$4, %edx
	movq	%r8, 40(%rsp)
	movq	%xmm0, 32(%rsp)
	call	system__secondary_stack__ss_allocate
	movq	32(%rsp), %xmm0
	movq	40(%rsp), %r8
	movq	%rsi, %rdx
	leaq	8(%rax), %rdi
	movq	%rax, 32(%rsp)
	movq	%xmm0, (%rax)
	movq	%rdi, %rcx
	call	memcpy
	movq	32(%rsp), %r10
	jmp	.L84
	.p2align 4,,10
	.p2align 3
.L78:
	cmpl	%edx, %ecx
	jle	.L79
	cmpl	$9, %edi
	jg	.L87
	subl	%ecx, %eax
	leal	2(%rax), %r8d
	leaq	11(%r8), %rcx
	movq	%r8, %rdi
	subq	$1, %r8
	andq	$-4, %rcx
.L80:
	movl	$4, %edx
	movq	%r8, 40(%rsp)
	call	system__secondary_stack__ss_allocate
	movq	40(%rsp), %r8
	movq	%rsi, %rdx
	movl	%edi, 4(%rax)
	leaq	9(%rax), %rcx
	leaq	8(%rax), %rdi
	movl	$1, (%rax)
	movb	$48, 8(%rax)
	movq	%rax, 32(%rsp)
	call	memcpy
	movq	32(%rsp), %r10
.L84:
	movq	%rbx, %rax
	movq	%rdi, (%rbx)
	movq	%r10, 8(%rbx)
	nop
	addq	$112, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	ret
	.p2align 4,,10
	.p2align 3
.L87:
	movslq	%ecx, %rcx
	cltq
	subq	%rcx, %rax
	leaq	12(%rax), %rcx
	leaq	1(%rax), %r8
	andq	$-4, %rcx
	jmp	.L81
	.p2align 4,,10
	.p2align 3
.L85:
	xorl	%r8d, %r8d
	movl	$12, %ecx
	movl	$1, %edi
	jmp	.L80
.L79:
	movl	$73, %edx
	leaq	.LC36(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
	nop
	.seh_endproc
	.section .rdata,"dr"
.LC39:
	.ascii "--help"
.LC40:
	.ascii "--list"
.LC41:
	.ascii "--all"
.LC42:
	.ascii "--wav"
.LC43:
	.ascii "--no-normalize"
.LC44:
	.ascii "--seconds"
	.align 8
.LC45:
	.ascii "Error: --seconds requires a non-negative integer."
	.align 8
.LC46:
	.ascii "Error: --preset requires a 1-based preset number."
	.align 8
.LC48:
	.ascii "Error: missing input .bwg file."
	.data
	.align 8
.LC0:
	.space 8
	.section .rdata,"dr"
	.align 8
.LC2:
	.long	1
	.long	31
	.align 8
.LC47:
	.ascii "Error: unexpected extra argument '"
	.align 8
.LC1:
	.long	1
	.long	49
	.align 8
.LC49:
	.ascii "  Format : 44100 Hz, 16-bit PCM Stereo, "
	.section	.text.unlikely,"x"
	.align 2
.LCOLDB72:
	.section	.text.startup,"x"
.LHOTB72:
	.align 2
	.p2align 4
	.globl	_ada_main
	.def	_ada_main;	.scl	2;	.type	32;	.endef
	.seh_proc	_ada_main
_ada_main:
.LFB1:
	pushq	%rbp
	.seh_pushreg	%rbp
	xorl	%r11d, %r11d
	pushq	%r15
	.seh_pushreg	%r15
	pushq	%r14
	.seh_pushreg	%r14
	pushq	%r13
	.seh_pushreg	%r13
	pushq	%r12
	.seh_pushreg	%r12
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
.LEHB0:
.LPSRL0:
	subq	$4096, %r11
	orb	$0, (%rsp,%r11)
	cmpq	$-81920, %r11
	jne	.LPSRL0
	orb	$0, -1080(%rsp,%r11)
	subq	$70712, %rsp
	.seh_stackalloc	70712
	leaq	128(%rsp), %rbp
	.seh_setframe	%rbp, 128
	movaps	%xmm6, 70544(%rbp)
	.seh_savexmm	%xmm6, 70672
	movaps	%xmm7, 70560(%rbp)
	.seh_savexmm	%xmm7, 70688
.LEHE0:
	.seh_endprologue
	leaq	.LC0(%rip), %rdi
	call	__main
	leaq	70656(%rbp), %rax
	movq	%rdi, 40(%rbp)
	movl	$538976288, %edi
	movq	%rax, 800(%rbp)
	xorl	%eax, %eax
	movd	%edi, %xmm0
	movl	$1, %edx
	movq	$1, 512(%rbp)
	pshufd	$0, %xmm0, %xmm0
	movq	$136, 520(%rbp)
	movl	$0, 1920(%rbp)
	movq	%rax, 32(%rbp)
	leaq	1928(%rbp), %rax
	.p2align 4
	.p2align 3
.L89:
	leaq	-1(%rdx), %rcx
	imulq	$268, %rcx, %rcx
.LEHB1:
	movl	$0, 1924(%rbp,%rcx)
.LEHE1:
.LEHB2:
	movups	%xmm0, 224(%rax)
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
.LEHE2:
.LEHB3:
	movl	$0, 256(%rax)
	imulq	$268, %rdx, %rcx
	movl	$0, 1920(%rbp,%rcx)
	addq	$1, %rdx
	addq	$268, %rax
	cmpq	$257, %rdx
	jne	.L89
	movdqa	.LC38(%rip), %xmm0
	movb	$1, 1088(%rbp)
	movl	$1, %eax
	movl	$0, 1092(%rbp)
	movb	$0, 1112(%rbp)
	movl	$0, 1116(%rbp)
	movups	%xmm0, 1096(%rbp)
	.p2align 4
	.p2align 3
.L90:
	leaq	-1(%rax), %rcx
	salq	$5, %rcx
	movl	$1, 1120(%rbp,%rcx)
	movq	$0, 1128(%rbp,%rcx)
	movq	%rax, %rdx
	salq	$5, %rdx
	movq	$1, 1104(%rbp,%rdx)
	movq	%rax, %rdx
	salq	$5, %rdx
	movq	$0, 1112(%rbp,%rdx)
	addq	$1, %rax
	cmpq	$26, %rax
	jne	.L90
	call	ada__command_line__argument_count
.LEHE3:
	testl	%eax, %eax
	je	.L601
	movl	$0, 16(%rbp)
	movl	$1, %ebx
	xorl	%edi, %edi
	xorl	%esi, %esi
	movb	$1, 48(%rbp)
	xorl	%r13d, %r13d
	movabsq	$8387236760596262189, %r15
	movabsq	$7236844123925458221, %r14
	movabsq	$8245930584160742701, %r12
	movb	$0, 56(%rbp)
	movl	$0, 24(%rbp)
	movb	$0, 64(%rbp)
	jmp	.L91
	.p2align 4,,10
	.p2align 3
.L95:
	cmpl	$1, %r9d
	jne	.L100
.LEHB4:
	movzwl	(%r10), %edx
	cmpw	$26669, %dx
	je	.L98
.L101:
	cmpl	%eax, %ecx
	jg	.L119
	movzbl	(%r10), %edx
.LEHE4:
	cmpb	$45, %dl
	je	.L602
.L119:
	testl	%esi, %esi
	je	.L394
	testl	%edi, %edi
	jne	.L603
	movl	%ebx, %edi
	.p2align 4
	.p2align 3
.L105:
	leaq	776(%rbp), %rcx
.LEHB5:
	call	system__secondary_stack__ss_release
	cmpl	$2147483647, %ebx
	je	.L604
	addl	$1, %ebx
.L91:
	call	ada__command_line__argument_count
.LEHE5:
	cmpl	%eax, %ebx
	jg	.L93
	leaq	776(%rbp), %rcx
.LEHB6:
	call	system__secondary_stack__ss_mark
	movl	%ebx, %edx
	leaq	160(%rbp), %rcx
	call	ada__command_line__argument
.LEHE6:
	movq	168(%rbp), %rax
	xorl	%edx, %edx
	movq	160(%rbp), %r10
	movl	(%rax), %ecx
	movl	4(%rax), %eax
	testl	%eax, %eax
	cmovle	%eax, %edx
	cmpl	%ecx, %edx
	jge	.L605
	movl	%eax, %r9d
	subl	%ecx, %r9d
	cmpl	$5, %r9d
	jne	.L95
.LEHB7:
	movl	(%r10), %edx
	cmpl	$1701326125, %edx
	je	.L606
	cmpl	$1768697133, %edx
	jne	.L101
	cmpw	$29811, 4(%r10)
	jne	.L101
	movl	$1, %r13d
	jmp	.L105
	.p2align 4,,10
	.p2align 3
.L100:
	cmpl	$4, %r9d
	je	.L607
	cmpl	$13, %r9d
	jne	.L111
	cmpq	%r12, (%r10)
	jne	.L101
	movabsq	$7312272859201368687, %rdx
	cmpq	%rdx, 6(%r10)
	jne	.L101
	movb	$0, 48(%rbp)
	jmp	.L105
	.p2align 4,,10
	.p2align 3
.L607:
	movl	(%r10), %edx
	cmpl	$1818307885, %edx
	je	.L608
	cmpl	$1635200301, %edx
	jne	.L101
	cmpb	$118, 4(%r10)
.LEHE7:
	jne	.L101
	movb	$1, 56(%rbp)
	jmp	.L105
	.p2align 4,,10
	.p2align 3
.L111:
	cmpl	$8, %r9d
	je	.L609
	cmpl	$7, %r9d
	jne	.L101
.LEHB8:
	movq	(%r10), %rdx
	cmpq	%r15, %rdx
	jne	.L101
	call	ada__command_line__argument_count
.LEHE8:
	cmpl	%eax, %ebx
	jge	.L610
	addl	$1, %ebx
	leaq	160(%rbp), %rcx
	movl	%ebx, %edx
.LEHB9:
	call	ada__command_line__argument
	leaq	160(%rbp), %rcx
	call	system__val_int__impl__value_integer
	movl	%eax, 16(%rbp)
	testl	%eax, %eax
	jns	.L105
	movl	$165, %edx
	leaq	.LC36(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.LEHE9:
	.p2align 4,,10
	.p2align 3
.L394:
	movl	%ebx, %esi
	jmp	.L105
	.p2align 4,,10
	.p2align 3
.L609:
.LEHB10:
	cmpq	%r14, (%r10)
	jne	.L101
	cmpb	$115, 8(%r10)
.LEHE10:
	jne	.L101
	movl	$0, 8(%rbp)
.LEHB11:
	call	ada__command_line__argument_count
.LEHE11:
	cmpl	%eax, %ebx
	jge	.L611
	addl	$1, %ebx
	leaq	160(%rbp), %rcx
	movl	%ebx, %edx
.LEHB12:
	call	ada__command_line__argument
	leaq	160(%rbp), %rcx
	call	system__val_int__impl__value_integer
	movl	%eax, 24(%rbp)
	testl	%eax, %eax
	jns	.L105
	movl	$150, %edx
	leaq	.LC36(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.LEHE12:
	.p2align 4,,10
	.p2align 3
.L606:
.LEHB13:
	cmpw	$28780, 4(%r10)
.LEHE13:
	jne	.L101
.L98:
.LEHB14:
	call	main__print_usage.0
.LEHE14:
.L102:
	leaq	776(%rbp), %rcx
.LEHB15:
	call	system__secondary_stack__ss_release
.LEHE15:
.L88:
.LEHB16:
	movaps	70544(%rbp), %xmm6
	movaps	70560(%rbp), %xmm7
	nop
	leaq	70584(%rbp), %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	ret
	.p2align 4,,10
	.p2align 3
.L608:
	cmpb	$108, 4(%r10)
.LEHE16:
	jne	.L101
	movb	$1, 64(%rbp)
	jmp	.L105
.L93:
	testl	%esi, %esi
	je	.L612
	leaq	608(%rbp), %rcx
.LEHB17:
	call	system__secondary_stack__ss_mark
	testl	%esi, %esi
	jle	.L613
	movl	%esi, %edx
	leaq	160(%rbp), %rcx
	call	ada__command_line__argument
	movq	168(%rbp), %rsi
	xorl	%eax, %eax
	movq	160(%rbp), %r14
	movl	4(%rsi), %ebx
	movl	(%rsi), %r12d
	testl	%ebx, %ebx
	cmovle	%ebx, %eax
	cmpl	%r12d, %eax
	jge	.L614
	xorl	%r8d, %r8d
	leaq	160(%rbp), %rdx
	leaq	816(%rbp), %rcx
	movq	%r8, 32(%rbp)
	movdqa	32(%rbp), %xmm4
	leaq	144(%rbp), %r8
	movaps	%xmm4, 144(%rbp)
	call	bwg_file_io__read_file_bytes
	movq	816(%rbp), %rax
	movdqa	816(%rbp), %xmm5
	movq	%rax, 8(%rbp)
	movaps	%xmm5, 32(%rbp)
	cmpb	$1, 832(%rbp)
	jne	.L491
	testq	%rax, %rax
	je	.L491
	movdqa	32(%rbp), %xmm2
	leaq	512(%rbp), %rdx
	leaq	144(%rbp), %rcx
	movaps	%xmm2, 144(%rbp)
	call	bwg_parser__parse_header
.LEHE17:
	testb	%al, %al
	je	.L136
	movq	%rsp, %rbx
	cmpb	$7, %al
	ja	.L615
	movq	.refptr.bwg_types__parse_statusN(%rip), %rdx
	movzbl	%al, %eax
.LEHB18:
	movswq	(%rdx,%rax,2), %rcx
	movswl	%cx, %r8d
	movswl	2(%rdx,%rax,2), %edx
	subl	%r8d, %edx
	movl	$0, %eax
	leaq	-12288(%rsp), %r9
	cmovs	%eax, %edx
	movq	%r9, %r11
	leal	29(%rdx), %eax
	movq	%rax, %r8
	addq	$15, %rax
	shrq	$4, %rax
	salq	$4, %rax
	movq	%rax, %r10
	andq	$-4096, %r10
	subq	%r10, %r11
.L138:
	cmpq	%r11, %r9
	je	.L139
	subq	$4096, %r9
	orb	$0, (%r9)
.LEHE18:
	jmp	.L138
.L601:
.LEHB19:
	call	main__print_usage.0
	movl	$1, %ecx
	call	__gnat_set_exit_status
.LEHE19:
	jmp	.L88
.L491:
	movl	%ebx, %eax
	xorl	%edx, %edx
	movq	%rsp, %rdi
	subl	%r12d, %eax
	addl	$1, %eax
	cmpl	%ebx, %r12d
	movl	%edx, %ebx
	cmovle	%eax, %ebx
	leaq	-12288(%rsp), %rdx
	movq	%rdx, %r8
	leal	25(%rbx), %eax
	movq	%rax, %rsi
	addq	$15, %rax
	shrq	$4, %rax
	salq	$4, %rax
	movq	%rax, %rcx
	andq	$-4096, %rcx
	subq	%rcx, %r8
.L133:
	cmpq	%r8, %rdx
	je	.L134
	subq	$4096, %rdx
.LEHB20:
	orb	$0, (%rdx)
.LEHE20:
	jmp	.L133
.L612:
.LEHB21:
	call	ada__text_io__standard_error
	leaq	.LC48(%rip), %rdi
	leaq	160(%rbp), %rdx
	movq	%rax, %rcx
	movq	%rdi, 160(%rbp)
	leaq	.LC2(%rip), %rdi
	movq	%rdi, 168(%rbp)
	call	ada__text_io__put_line
	call	main__print_usage.0
	movl	$1, %ecx
	call	__gnat_set_exit_status
.LEHE21:
	jmp	.L88
.L602:
	leal	26(%r9), %esi
	leaq	-12288(%rsp), %rcx
	movq	%rsp, %rbx
	movslq	%esi, %rax
	movq	%rcx, %r11
	leal	24(%r9), %edx
	addq	$15, %rax
	movq	%rax, %r8
	andq	$-4096, %rax
	andq	$-16, %r8
	subq	%rax, %r11
.L120:
	cmpq	%r11, %rcx
	je	.L121
	subq	$4096, %rcx
.LEHB22:
	orb	$0, (%rcx)
.LEHE22:
	jmp	.L120
.L603:
	addl	$1, %r9d
	cmpl	%eax, %ecx
	movl	$0, %eax
	movq	%rsp, %r12
	cmovle	%r9d, %eax
	leaq	-12288(%rsp), %rcx
	movq	%rcx, %r9
	leal	36(%rax), %r13d
	movl	%eax, %ebx
	leal	34(%rax), %edx
	movslq	%r13d, %rax
	addq	$15, %rax
	movq	%rax, %r8
	andq	$-4096, %rax
	andq	$-16, %r8
	subq	%rax, %r9
.L123:
	cmpq	%r9, %rcx
	je	.L124
	subq	$4096, %rcx
.LEHB23:
	orb	$0, (%rcx)
.LEHE23:
	jmp	.L123
.L139:
	subq	%rax, %r10
.LEHB24:
	orb	$0, (%r10,%r9)
.LEHE24:
	movdqa	.LC56(%rip), %xmm0
	subq	%rax, %rsp
	movq	.refptr.bwg_types__parse_statusS(%rip), %r10
	leaq	75(%rsp), %rax
	leaq	48(%rsp), %r9
	movups	%xmm0, 48(%rsp)
	movdqa	.LC57(%rip), %xmm0
	movq	%rax, %rdi
	leal	28(%rdx), %eax
	leaq	-1(%r10,%rcx), %rsi
	movl	%edx, %ecx
	movups	%xmm0, 59(%rsp)
.LEHB25:
	rep movsb
.LEHE25:
.LEHB26:
	movw	$11817, 47(%rsp,%rax)
	leaq	224(%rbp), %rsi
	movl	%r8d, 228(%rbp)
	movl	$1, 224(%rbp)
	movq	%rsi, %rdi
	movq	%r9, %rsi
	call	ada__text_io__standard_error
	leaq	160(%rbp), %rdx
	movq	%rax, %rcx
	movq	%rsi, 160(%rbp)
	movq	%rdi, 168(%rbp)
	call	ada__text_io__put_line
.LEHE26:
.LEHB27:
.LEHE27:
	movdqa	32(%rbp), %xmm3
	movq	%rbx, %rsp
	leaq	128(%rbp), %rdx
	leaq	144(%rbp), %rcx
	movaps	%xmm3, 128(%rbp)
.LEHB28:
	call	bwg_file_io__free_bytes
.L583:
	movl	$1, %ecx
	call	__gnat_set_exit_status
.LEHE28:
.L135:
	leaq	608(%rbp), %rcx
.LEHB29:
	call	system__secondary_stack__ss_release
.LEHE29:
	jmp	.L88
.L121:
	subq	%r8, %rax
.LEHB30:
	orb	$0, (%rax,%rcx)
	movdqa	.LC54(%rip), %xmm0
	subq	%r8, %rsp
	movabsq	$2819374791523594351, %rax
	movl	%r9d, 64(%rbp)
	leaq	71(%rsp), %rcx
	leaq	48(%rsp), %rdi
	movups	%xmm0, 48(%rsp)
	movq	%rax, 63(%rsp)
	movl	$23, %eax
	cmpl	%eax, %edx
	cmovl	%eax, %edx
	movl	%edx, %r8d
	movq	%r10, %rdx
	subq	$23, %r8
	call	memcpy
	movl	64(%rbp), %r9d
	leal	25(%r9), %eax
	cltq
	movw	$11815, 47(%rsp,%rax)
	movl	%esi, 204(%rbp)
	leaq	200(%rbp), %rsi
	movl	$1, 200(%rbp)
	xchgq	%rdi, %rsi
	call	ada__text_io__standard_error
	leaq	160(%rbp), %rdx
	movq	%rax, %rcx
	movq	%rsi, 160(%rbp)
	movq	%rdi, 168(%rbp)
	call	ada__text_io__put_line
.LEHE30:
.LEHB31:
	movl	$1, %ecx
.LEHE31:
	movq	%rbx, %rsp
.LEHB32:
	call	__gnat_set_exit_status
.LEHE32:
	jmp	.L102
.L124:
	subq	%r8, %rax
.LEHB33:
	orb	$0, (%rax,%rcx)
	subq	%r8, %rsp
	leaq	.LC47(%rip), %rsi
	movl	$34, %ecx
	leaq	48(%rsp), %r14
	movq	%r14, %rdi
	rep movsb
	movl	$34, %eax
	leaq	34(%r14), %rcx
	cmpl	%eax, %edx
	cmovl	%eax, %edx
	movl	%edx, %r8d
	movq	%r10, %rdx
	subq	$34, %r8
	call	memcpy
	leal	35(%rbx), %eax
	cltq
	movw	$11815, 47(%rsp,%rax)
	leaq	208(%rbp), %rsi
	movl	%r13d, 212(%rbp)
	movl	$1, 208(%rbp)
	movq	%rsi, %rdi
	call	ada__text_io__standard_error
	leaq	160(%rbp), %rdx
	movq	%rax, %rcx
	movq	%r14, 160(%rbp)
	movq	%rdi, 168(%rbp)
	call	ada__text_io__put_line
.LEHE33:
.LEHB34:
	movl	$1, %ecx
.LEHE34:
	movq	%r12, %rsp
.LEHB35:
	call	__gnat_set_exit_status
.LEHE35:
	jmp	.L102
.L134:
	subq	%rax, %rcx
.LEHB36:
	orb	$0, (%rcx,%rdx)
	movdqa	.LC55(%rip), %xmm0
	subq	%rax, %rsp
	movl	%ebx, %r8d
	movq	%r14, %rdx
	movabsq	$2819363736210514036, %rax
	leaq	71(%rsp), %rcx
	leaq	48(%rsp), %r13
	movups	%xmm0, 48(%rsp)
	movq	%rax, 63(%rsp)
	call	memcpy
	leal	24(%rbx), %eax
	movw	$11815, 47(%rsp,%rax)
	leaq	216(%rbp), %r12
	movl	%esi, 220(%rbp)
	movl	$1, 216(%rbp)
	xchgq	%r13, %r12
	call	ada__text_io__standard_error
	leaq	160(%rbp), %rdx
	movq	%rax, %rcx
	movq	%r12, 160(%rbp)
	movq	%r13, 168(%rbp)
	call	ada__text_io__put_line
.LEHE36:
.LEHB37:
	movl	$1, %ecx
.LEHE37:
	movq	%rdi, %rsp
.LEHB38:
	call	__gnat_set_exit_status
	jmp	.L135
.L136:
	movdqa	32(%rbp), %xmm2
	leaq	1920(%rbp), %r8
	leaq	512(%rbp), %rdx
	leaq	144(%rbp), %rcx
	movaps	%xmm2, 144(%rbp)
	call	bwg_parser__scan_presets
.LEHE38:
	testb	%al, %al
	je	.L140
	movq	%rsp, %rbx
	cmpb	$7, %al
	ja	.L616
	movq	.refptr.bwg_types__parse_statusN(%rip), %rdx
	movzbl	%al, %eax
.LEHB39:
	movswq	(%rdx,%rax,2), %r9
	movswl	%r9w, %ecx
	movswl	2(%rdx,%rax,2), %eax
	subl	%ecx, %eax
	movl	$0, %edx
	leaq	-12288(%rsp), %rcx
	cmovs	%edx, %eax
	movq	%rcx, %r11
	leal	33(%rax), %edx
	movq	%rdx, %r8
	addq	$15, %rdx
	shrq	$4, %rdx
	salq	$4, %rdx
	movq	%rdx, %r10
	andq	$-4096, %r10
	subq	%r10, %r11
.L142:
	cmpq	%r11, %rcx
	je	.L143
	subq	$4096, %rcx
	orb	$0, (%rcx)
.LEHE39:
	jmp	.L142
.L611:
.LEHB40:
	call	ada__text_io__standard_error
	leaq	.LC45(%rip), %rdi
	leaq	160(%rbp), %rdx
	movq	%rax, %rcx
	movq	%rdi, 160(%rbp)
	leaq	.LC1(%rip), %rdi
	movq	%rdi, 168(%rbp)
	call	ada__text_io__put_line
	movl	$1, %ecx
	call	__gnat_set_exit_status
.LEHE40:
	jmp	.L102
.L140:
	movl	$3024932, %ecx
.LEHB41:
	call	__gnat_malloc
	movq	%rax, %rcx
	movq	%rax, %r15
	call	bwg_types__bwg_presetIP
	movl	$794080, %ecx
	call	__gnat_malloc
	movq	%rax, %rcx
	movq	%rax, 0(%rbp)
	call	bwg_types__gnaural_scheduleIP
	testb	%r13b, %r13b
	je	.L144
	movzbl	512(%rbp), %eax
	cmpb	$1, %al
	ja	.L617
	movq	.refptr.bwg_types__bwg_versionN(%rip), %rdx
	movzbl	(%rdx,%rax), %edi
	movb	%dil, 56(%rbp)
	movsbl	%dil, %ecx
	movsbl	1(%rdx,%rax), %edi
	subl	%ecx, %edi
	movl	$0, %eax
	cmovs	%eax, %edi
	xorl	%esi, %esi
	cmpb	$0, 524(%rbp)
	je	.L146
	movabsq	$8299366981925281836, %rax
	movl	$15, %esi
	movq	%rax, 576(%rbp)
	movabsq	$7234312004548326515, %rax
	movq	%rax, 583(%rbp)
.L146:
	leaq	.LC3(%rip), %rdx
	movl	1920(%rbp), %ecx
	leaq	816(%rbp), %rax
	movq	%rdx, 168(%rbp)
	leaq	160(%rbp), %rdx
	movq	%rax, 160(%rbp)
	call	system__img_int__impl__image_integer
	movl	%eax, 244(%rbp)
	movl	$2, %r8d
	leaq	240(%rbp), %rax
	leaq	816(%rbp), %rcx
	movq	%rax, 120(%rbp)
	leaq	112(%rbp), %rax
	movq	%rcx, 112(%rbp)
	movq	%rax, %rdx
	leaq	160(%rbp), %rcx
	movl	$1, 240(%rbp)
	movq	%rax, -32(%rbp)
	call	ada__strings__fixed__trim
	movq	160(%rbp), %rax
	movl	%ebx, %r10d
	xorl	%edx, %edx
	subl	%r12d, %r10d
	movq	%rax, -24(%rbp)
	movq	168(%rbp), %rax
	addl	$1, %r10d
	cmpl	%ebx, %r12d
	cmovg	%edx, %r10d
	movl	4(%rax), %r8d
	movl	(%rax), %ecx
	leal	8(%r10), %ebx
	movl	%r10d, %r13d
	movl	%r8d, %eax
	movl	%ebx, 64(%rbp)
	addl	%edi, %ebx
	subl	%ecx, %eax
	leal	(%rsi,%rbx), %edi
	addl	$1, %eax
	cmpl	%ecx, %r8d
	leal	2(%rdi), %r11d
	cmovl	%edx, %eax
	movl	$1, %edx
	movl	%r11d, 48(%rbp)
	addl	%r11d, %eax
	leal	11(%rax), %ecx
	movl	%eax, 24(%rbp)
	movl	%ecx, 16(%rbp)
	call	system__secondary_stack__ss_allocate
	movq	%rax, %r12
	movl	$1701603654, (%rax)
	movw	$8250, 4(%rax)
	leaq	6(%rax), %rcx
	movl	%r13d, %r8d
	movq	%r14, %rdx
	call	memcpy
	leal	7(%r13), %eax
	movw	$10272, -1(%r12,%rax)
.LEHE41:
	leal	9(%r13), %eax
	cmpl	%ebx, 64(%rbp)
	jge	.L401
	movl	%ebx, %r13d
	movq	%r13, %r8
	subq	%rax, %r8
	addq	$1, %r8
.L149:
	movq	.refptr.bwg_types__bwg_versionS(%rip), %rdx
	leaq	-1(%r12,%rax), %rcx
	movsbq	56(%rbp), %rax
	leaq	-1(%rdx,%rax), %rdx
	call	memcpy
	xorl	%eax, %eax
	cmpl	%edi, %ebx
	leaq	(%r12,%r13), %rdx
	cmovge	%eax, %esi
	movl	%esi, %eax
	cmpl	$8, %esi
	jb	.L152
.LEHB42:
	movq	568(%rbp,%rax), %rcx
	movq	576(%rbp), %r8
	movq	%r8, (%rdx)
	movq	%rcx, -8(%rdx,%rax)
.LEHE42:
.L151:
	leal	1(%rdi), %eax
.LEHB43:
	movw	$8236, -1(%r12,%rax)
	movl	24(%rbp), %edx
	leal	3(%rdi), %eax
	movl	$1, %r8d
	subq	%rax, %r8
	leaq	-1(%r12,%rax), %rcx
	movq	%rdx, %rdi
	addq	%rdx, %r8
	xorl	%edx, %edx
	cmpl	%edi, 48(%rbp)
	cmovge	%rdx, %r8
	movq	-24(%rbp), %rdx
	call	memcpy
	leal	1(%rdi), %eax
	movabsq	$2915066405113196576, %rdi
	movq	%rdi, -1(%r12,%rax)
	movl	$690582312, 6(%r12,%rax)
	movl	16(%rbp), %eax
	leaq	160(%rbp), %rcx
	movl	$1, 248(%rbp)
	movq	%r12, 160(%rbp)
	movl	%eax, 252(%rbp)
	leaq	248(%rbp), %rax
	movq	%rax, 168(%rbp)
	call	ada__text_io__put_line__2
.LEHE43:
	movl	1920(%rbp), %eax
	movl	%eax, 64(%rbp)
	cmpl	$256, %eax
	ja	.L618
	cmpl	$0, 64(%rbp)
	je	.L158
	testq	%r15, %r15
	je	.L159
	movl	$1, %ebx
	xorl	%r12d, %r12d
	jmp	.L160
.L620:
	leaq	752(%rbp), %rcx
.LEHB44:
	call	system__secondary_stack__ss_mark
	movl	256(%r15), %eax
	cmpl	$255, %eax
	jg	.L619
	xorl	%edx, %edx
	leaq	816(%rbp), %rdi
	testl	%eax, %eax
	movq	%rdi, -16(%rbp)
	cmovns	%eax, %edx
	movq	-16(%rbp), %rax
	leaq	.LC3(%rip), %rdi
	movq	%rdi, -8(%rbp)
	movq	%rax, -16(%rbp)
	movl	%edx, %r13d
	movl	4360(%r15), %ecx
	movdqa	-16(%rbp), %xmm1
	leaq	160(%rbp), %rdx
	movaps	%xmm1, 160(%rbp)
	call	system__img_int__impl__image_integer
	movl	%ebx, %edx
	leaq	160(%rbp), %rcx
	movl	%eax, %edi
	call	main__pad2.5
	movq	-32(%rbp), %rdx
	movq	160(%rbp), %rax
	movl	%edi, 260(%rbp)
	movl	$2, %r8d
	leaq	816(%rbp), %rdi
	leaq	160(%rbp), %rcx
	movl	$1, 256(%rbp)
	movq	168(%rbp), %rsi
	movq	%rax, -56(%rbp)
	leaq	256(%rbp), %rax
	movq	%rdi, 112(%rbp)
	movq	%rax, 120(%rbp)
	call	ada__strings__fixed__trim
	movq	160(%rbp), %rdi
	movq	%r15, %rcx
	movq	%rdi, -40(%rbp)
	movq	168(%rbp), %rdi
	call	gnaural_converter__preset_duration_ms
	movq	%rax, %rdx
	leaq	160(%rbp), %rcx
	call	main__format_duration.3
	movq	160(%rbp), %rcx
	movl	(%rsi), %eax
	movl	4(%rdi), %r8d
	movq	168(%rbp), %rdx
	movq	%rcx, -48(%rbp)
	movl	4(%rsi), %ecx
	movl	%ecx, %r10d
	subl	%eax, %r10d
	addl	$1, %r10d
	cmpl	%eax, %ecx
	movl	(%rdi), %ecx
	movl	%r8d, %edi
	cmovl	%r12d, %r10d
	subl	%ecx, %edi
	leal	5(%r10), %eax
	movl	%r10d, -64(%rbp)
	leal	0(%r13,%rax), %esi
	movl	%eax, 48(%rbp)
	movl	%edi, %eax
	addl	$1, %eax
	cmpl	%ecx, %r8d
	movl	4(%rdx), %ecx
	movl	(%rdx), %edx
	cmovl	%r12d, %eax
	leal	10(%rsi), %r14d
	movl	%ecx, %r10d
	movl	%r14d, 24(%rbp)
	subl	%edx, %r10d
	leal	(%rax,%r14), %edi
	movl	%r10d, %eax
	leal	11(%rdi), %r8d
	addl	$1, %eax
	cmpl	%edx, %ecx
	movl	$1, %edx
	movl	%r8d, 16(%rbp)
	cmovl	%r12d, %eax
	leal	(%rax,%r8), %r13d
	leal	1(%r13), %r10d
	movq	%r10, %rcx
	movl	%r10d, -24(%rbp)
	movq	%r10, 56(%rbp)
	call	system__secondary_stack__ss_allocate
	movq	%rax, %r14
	movw	$8224, (%rax)
	movb	$91, 2(%rax)
	movl	-64(%rbp), %r8d
	movq	-56(%rbp), %rdx
	leaq	3(%rax), %rcx
	call	memcpy
	movl	-64(%rbp), %r10d
	leal	4(%r10), %eax
	movw	$8285, -1(%r14,%rax)
	leal	6(%r10), %eax
	movl	%esi, %r8d
	xorl	%edx, %edx
	subq	%rax, %r8
	leaq	-1(%r14,%rax), %rcx
	addq	$1, %r8
	cmpl	%esi, 48(%rbp)
	cmovge	%rdx, %r8
	movq	%r15, %rdx
	call	memmove
	leal	1(%rsi), %eax
	movabsq	$7306916073208029216, %r11
	movq	%r11, -1(%r14,%rax)
	movw	$15731, 7(%r14,%rax)
	leal	11(%rsi), %eax
	movl	$1, %r8d
	movl	%edi, %edx
	movabsq	$7598805615504531500, %rsi
	subq	%rax, %r8
	leaq	-1(%r14,%rax), %rcx
	addq	%rdx, %r8
	xorl	%edx, %edx
	cmpl	%edi, 24(%rbp)
	cmovge	%rdx, %r8
	movq	-40(%rbp), %rdx
	call	memcpy
	leal	1(%rdi), %eax
	movq	%rsi, -1(%r14,%rax)
	movl	$1030647657, 6(%r14,%rax)
	leal	12(%rdi), %eax
	movl	$1, %r8d
	movl	%r13d, %edx
	subq	%rax, %r8
	leaq	-1(%r14,%rax), %rcx
	addq	%rdx, %r8
	xorl	%edx, %edx
	cmpl	%r13d, 16(%rbp)
	cmovge	%rdx, %r8
	movq	-48(%rbp), %rdx
	call	memcpy
	movq	56(%rbp), %r10
	movb	$41, -1(%r14,%r10)
	movl	-24(%rbp), %ecx
	leaq	264(%rbp), %rax
	movl	$1, 264(%rbp)
	movq	%r14, 160(%rbp)
	movl	%ecx, 268(%rbp)
	leaq	160(%rbp), %rcx
	movq	%rax, 168(%rbp)
	call	ada__text_io__put_line__2
.LEHE44:
	leaq	752(%rbp), %rcx
.LEHB45:
	call	system__secondary_stack__ss_release
.L169:
	cmpl	%ebx, 64(%rbp)
	je	.L174
	addq	$1, %rbx
.L160:
	leaq	-1(%rbx), %rax
	imulq	$268, %rax, %rax
	movl	1924(%rbp,%rax), %r8d
	movq	40(%rbp), %rdx
	movq	8(%rbp), %rax
	movq	%r15, %r9
	leaq	144(%rbp), %rcx
	movq	%rdx, 40(%rbp)
	leaq	512(%rbp), %rdx
	movq	%rax, 32(%rbp)
	movdqa	32(%rbp), %xmm3
	movaps	%xmm3, 144(%rbp)
	call	bwg_parser__parse_preset
.LEHE45:
	shrq	$32, %rax
	movq	%rax, %rdi
	testb	%al, %al
	je	.L620
	leaq	728(%rbp), %rcx
.LEHB46:
	call	system__secondary_stack__ss_mark
	cmpb	$7, %dil
	ja	.L621
	movq	.refptr.bwg_types__parse_statusN(%rip), %rax
	movzbl	%dil, %edi
	movswl	(%rax,%rdi,2), %eax
	movq	.refptr.bwg_types__parse_statusN(%rip), %rcx
	movw	%ax, 48(%rbp)
	movswl	2(%rcx,%rdi,2), %r13d
	subl	%eax, %r13d
	movl	%ebx, %edx
	movl	$0, %eax
	leaq	160(%rbp), %rcx
	cmovs	%eax, %r13d
	call	main__pad2.5
	movq	168(%rbp), %rax
	movq	160(%rbp), %rdi
	movl	4(%rax), %edx
	movl	(%rax), %eax
	movq	%rdi, 16(%rbp)
	movl	%edx, %r10d
	subl	%eax, %r10d
	addl	$1, %r10d
	cmpl	%eax, %edx
	movl	$1, %edx
	movl	%r10d, %r14d
	cmovl	%r12d, %r14d
	leal	19(%r14), %edi
	leal	0(%r13,%rdi), %esi
	movl	%edi, 24(%rbp)
	leal	1(%rsi), %ecx
	movq	%rcx, 56(%rbp)
	movq	%rcx, %r13
	call	system__secondary_stack__ss_allocate
	movq	%rax, %rdi
	movw	$8224, (%rax)
	movb	$91, 2(%rax)
	movq	16(%rbp), %rdx
	leaq	3(%rax), %rcx
	movl	%r14d, %r8d
	call	memcpy
	movdqa	.LC60(%rip), %xmm0
	leal	4(%r14), %eax
	movups	%xmm0, -1(%rdi,%rax)
	leal	20(%r14), %eax
	movl	%esi, %r8d
	xorl	%edx, %edx
	subq	%rax, %r8
	leaq	-1(%rdi,%rax), %rcx
	movswq	48(%rbp), %rax
	addq	$1, %r8
	cmpl	%esi, 24(%rbp)
	movq	.refptr.bwg_types__parse_statusS(%rip), %rsi
	cmovge	%rdx, %r8
	leaq	-1(%rsi,%rax), %rdx
	call	memcpy
	movq	56(%rbp), %rcx
	movb	$62, -1(%rdi,%rcx)
	leaq	272(%rbp), %rax
	leaq	160(%rbp), %rcx
	movl	$1, 272(%rbp)
	movl	%r13d, 276(%rbp)
	movq	%rdi, 160(%rbp)
	movq	%rax, 168(%rbp)
	call	ada__text_io__put_line__2
.LEHE46:
	leaq	728(%rbp), %rcx
.LEHB47:
	call	system__secondary_stack__ss_release
.LEHE47:
	jmp	.L169
.L610:
.LEHB48:
	call	ada__text_io__standard_error
	leaq	.LC46(%rip), %rdi
	leaq	160(%rbp), %rdx
	movq	%rax, %rcx
	movq	%rdi, 160(%rbp)
	leaq	.LC1(%rip), %rdi
	movq	%rdi, 168(%rbp)
	call	ada__text_io__put_line
	movl	$1, %ecx
	call	__gnat_set_exit_status
.LEHE48:
	jmp	.L102
.L143:
	subq	%rdx, %r10
.LEHB49:
	orb	$0, (%r10,%rcx)
.LEHE49:
	movdqa	.LC58(%rip), %xmm0
	subq	%rdx, %rsp
	movq	.refptr.bwg_types__parse_statusS(%rip), %rcx
	leaq	79(%rsp), %rdx
	leaq	48(%rsp), %r10
	movups	%xmm0, 48(%rsp)
	movdqa	.LC59(%rip), %xmm0
	leaq	-1(%rcx,%r9), %rsi
	movl	%eax, %ecx
	addl	$32, %eax
	movq	%rdx, %rdi
	movups	%xmm0, 63(%rsp)
.LEHB50:
	rep movsb
.LEHE50:
.LEHB51:
	movw	$11817, 47(%rsp,%rax)
	leaq	232(%rbp), %rsi
	movl	%r8d, 236(%rbp)
	movl	$1, 232(%rbp)
	movq	%rsi, %rdi
	movq	%r10, %rsi
	call	ada__text_io__standard_error
	leaq	160(%rbp), %rdx
	movq	%rax, %rcx
	movq	%rsi, 160(%rbp)
	movq	%rdi, 168(%rbp)
	call	ada__text_io__put_line
.LEHE51:
.LEHB52:
.LEHE52:
	movdqa	32(%rbp), %xmm2
	movq	%rbx, %rsp
	leaq	128(%rbp), %rdx
	leaq	144(%rbp), %rcx
	movaps	%xmm2, 128(%rbp)
.LEHB53:
	call	bwg_file_io__free_bytes
.LEHE53:
	jmp	.L583
.L604:
	movl	$188, %edx
	leaq	.LC36(%rip), %rcx
.LEHB54:
	call	__gnat_rcheck_CE_Overflow_Check
.LEHE54:
.L605:
	movl	$129, %edx
	leaq	.LC36(%rip), %rcx
.LEHB55:
	call	__gnat_rcheck_CE_Range_Check
.LEHE55:
.L158:
	testq	%r15, %r15
	je	.L175
.L174:
	movq	%r15, %rcx
.LEHB56:
	call	__gnat_free
.L175:
	movq	0(%rbp), %rax
	testq	%rax, %rax
	je	.L176
	movq	%rax, %rcx
	call	__gnat_free
.L176:
	movq	40(%rbp), %rdx
	movq	8(%rbp), %rax
	leaq	144(%rbp), %rcx
	movq	%rdx, 136(%rbp)
	leaq	128(%rbp), %rdx
	movq	%rax, 128(%rbp)
	call	bwg_file_io__free_bytes
.LEHE56:
	jmp	.L135
.L144:
	cmpl	$0, 16(%rbp)
	jne	.L177
	cmpl	$1, 1920(%rbp)
	jne	.L178
	cmpb	$0, 64(%rbp)
	je	.L177
.L178:
	leaq	632(%rbp), %rcx
	movq	%rsp, -80(%rbp)
.LEHB57:
	call	system__secondary_stack__ss_mark
	cmpb	$0, 56(%rbp)
	je	.L622
	leaq	8+C940b___UNC.16(%rip), %rax
	movq	%rax, -64(%rbp)
	subq	$8, %rax
	movq	%rax, -72(%rbp)
	testl	%edi, %edi
	jg	.L386
	leaq	112(%rbp), %rdx
	leaq	160(%rbp), %rcx
	movq	%r14, 112(%rbp)
	movq	%rsi, 120(%rbp)
	call	main__strip_extension.4
	movq	160(%rbp), %rax
	movq	168(%rbp), %rdx
	movq	%rax, 64(%rbp)
	movl	(%rdx), %r13d
	movl	4(%rdx), %eax
	cmpl	%r13d, %eax
	jl	.L434
	subl	%r13d, %eax
	leal	1(%rax), %r14d
.L292:
	leal	3(%r14), %esi
	movl	$1, %edx
	leal	3(%r13,%r14), %r12d
	movslq	%r13d, %rdi
	leaq	1(%rsi), %rbx
	movq	%rbx, %rcx
	call	system__secondary_stack__ss_allocate
	movq	%rax, %rcx
	testl	%r14d, %r14d
	jne	.L623
.L293:
	leal	0(%r13,%r14), %eax
	cltq
	subq	%rdi, %rax
	movl	$1986099039, (%rcx,%rax)
	leaq	12(%rsi), %rax
	leaq	-12288(%rsp), %rdx
	andq	$-4, %rax
	movq	%rdx, %r10
	addq	$15, %rax
	shrq	$4, %rax
	salq	$4, %rax
	movq	%rax, %r8
	andq	$-4096, %r8
	subq	%r8, %r10
.L294:
	cmpq	%r10, %rdx
	je	.L299
	subq	$4096, %rdx
	orb	$0, (%rdx)
.LEHE57:
	jmp	.L294
.L177:
	leaq	704(%rbp), %rcx
	movq	%rsp, 64(%rbp)
.LEHB58:
	call	system__secondary_stack__ss_mark
	cmpb	$0, 56(%rbp)
	jne	.L179
	testl	%edi, %edi
	jg	.L624
	leaq	112(%rbp), %rax
	leaq	160(%rbp), %rcx
	movq	%r14, 112(%rbp)
	movq	%rax, %rdx
	movq	%rsi, 120(%rbp)
	call	main__strip_extension.4
	movq	160(%rbp), %rax
	movq	168(%rbp), %rdx
	movq	%rax, -16(%rbp)
	movl	(%rdx), %r13d
	movl	4(%rdx), %eax
	cmpl	%r13d, %eax
	jl	.L412
	subl	%r13d, %eax
	leal	1(%rax), %r14d
.L196:
	leal	7(%r14), %esi
	movl	$1, %edx
	leal	7(%r13,%r14), %r12d
	movslq	%r13d, %rdi
	leaq	1(%rsi), %rbx
	movq	%rbx, %rcx
	call	system__secondary_stack__ss_allocate
	movq	%rax, %rcx
	testl	%r14d, %r14d
	jne	.L625
.L197:
	leal	0(%r13,%r14), %eax
	cltq
	subq	%rdi, %rax
	movabsq	$7809649077308516142, %rdi
	movq	%rdi, (%rcx,%rax)
	leaq	12(%rsi), %rax
	leaq	-12288(%rsp), %rdx
	andq	$-4, %rax
	movq	%rdx, %r10
	addq	$15, %rax
	shrq	$4, %rax
	salq	$4, %rax
	movq	%rax, %r8
	andq	$-4096, %r8
	subq	%r8, %r10
.L198:
	cmpq	%r10, %rdx
	je	.L199
	subq	$4096, %rdx
	orb	$0, (%rdx)
.LEHE58:
	jmp	.L198
.L152:
	cmpl	$4, %esi
	jnb	.L153
	cmpl	$1, %eax
	ja	.L154
	jb	.L151
	movzbl	576(%rbp), %eax
.LEHB59:
	movb	%al, (%rdx)
.LEHE59:
	jmp	.L151
.L401:
	xorl	%r8d, %r8d
	movl	%ebx, %r13d
	jmp	.L149
.L386:
	movl	%edi, %edx
	leaq	160(%rbp), %rcx
.LEHB60:
	call	ada__command_line__argument
	movq	168(%rbp), %r13
	xorl	%edx, %edx
	movq	160(%rbp), %r14
	movl	4(%r13), %eax
	testl	%eax, %eax
	cmovg	%edx, %eax
	cmpl	0(%r13), %eax
	jge	.L626
.L291:
	movl	$255, %ecx
	leaq	816(%rbp), %rdi
	movl	$32, %eax
	movq	%r14, 64(%rbp)
	rep stosb
	xorl	%ecx, %ecx
	movq	%r14, 160(%rbp)
	movl	%ecx, 1072(%rbp)
	leaq	160(%rbp), %rcx
	movq	%r13, 168(%rbp)
	movq	%r13, 72(%rbp)
	call	ada__directories__exists
	testb	%al, %al
	movq	64(%rbp), %r8
	movq	72(%rbp), %r9
	je	.L627
.L300:
	movl	1920(%rbp), %eax
	movl	%eax, -16(%rbp)
	cmpl	$256, %eax
	ja	.L628
	cmpl	$0, -16(%rbp)
	je	.L436
	testq	%r15, %r15
	je	.L303
	xorl	%edx, %edx
	movl	$1, %ebx
	movl	%edx, 64(%rbp)
	jmp	.L304
.L636:
	leaq	816(%rbp), %rdx
	movq	%r15, %rcx
	call	gnaural_xml__sanitize_filename
.LEHE60:
	leaq	680(%rbp), %rcx
.LEHB61:
	call	system__secondary_stack__ss_mark
	movl	1072(%rbp), %eax
	cmpl	$255, %eax
	jg	.L629
	xorl	%edx, %edx
	testl	%eax, %eax
	leaq	160(%rbp), %rcx
	cmovns	%eax, %edx
	movl	%edx, %r12d
	movl	%ebx, %edx
	call	main__pad2.5
	movq	160(%rbp), %rax
	movq	168(%rbp), %rdx
	movq	%rax, -48(%rbp)
	movl	(%rdx), %esi
	movl	4(%rdx), %eax
	cmpl	%esi, %eax
	jl	.L307
	subl	%esi, %eax
	leal	2(%rax), %r11d
	leal	1(%rax), %r10d
	addl	%r11d, %r12d
.L385:
	leal	-1(%r12,%rsi), %eax
	movl	$1, %edx
	movl	%r10d, -40(%rbp)
	movl	%eax, -24(%rbp)
	movl	%r12d, %eax
	movq	%rax, %rcx
	movl	%r11d, -32(%rbp)
	movq	%rax, -56(%rbp)
	call	system__secondary_stack__ss_allocate
	movl	-40(%rbp), %r10d
	movl	-32(%rbp), %r11d
	movq	%rax, %r9
	testl	%r10d, %r10d
	jne	.L630
.L308:
	leal	(%r10,%rsi), %eax
	movslq	%esi, %rcx
	cltq
	subq	%rcx, %rax
	movb	$95, (%r9,%rax)
	cmpl	%r11d, %r12d
	jle	.L437
	movq	-56(%rbp), %r8
	movl	%r11d, %eax
	subq	%rax, %r8
.L309:
	leaq	(%r9,%rax), %rcx
	leaq	816(%rbp), %rdx
	movq	%r9, -32(%rbp)
	call	memmove
	movl	-24(%rbp), %eax
	movq	-32(%rbp), %r9
	leaq	112(%rbp), %rdx
	leaq	96(%rbp), %r8
	leaq	160(%rbp), %rcx
	movl	%esi, 432(%rbp)
	movl	%eax, 436(%rbp)
	leaq	432(%rbp), %rax
	movq	%rax, 104(%rbp)
	movq	-64(%rbp), %rax
	movq	%r9, 96(%rbp)
	leaq	80(%rbp), %r9
	movq	%rax, 80(%rbp)
	movq	-72(%rbp), %rax
	movq	%r14, 112(%rbp)
	movq	%r13, 120(%rbp)
	movq	%rax, 88(%rbp)
	call	ada__directories__compose
	movq	168(%rbp), %r9
	movq	160(%rbp), %rax
	movl	4(%r9), %esi
	movl	(%r9), %r12d
	movq	%rax, -24(%rbp)
	xorl	%eax, %eax
	testl	%esi, %esi
	cmovle	%esi, %eax
	cmpl	%r12d, %eax
	jge	.L631
	cmpb	$0, 56(%rbp)
	jne	.L632
	cmpq	$0, 0(%rbp)
	je	.L633
	movzbl	48(%rbp), %edx
	movq	0(%rbp), %r8
	movq	%r15, %rcx
	movq	%r9, -32(%rbp)
	call	gnaural_converter__convert_preset
	testb	%al, %al
	movq	-32(%rbp), %r9
	je	.L634
	cmpb	$4, %al
	ja	.L635
	movq	.refptr.bwg_types__convert_statusN(%rip), %rsi
	movzbl	%al, %eax
	movzbl	(%rsi,%rax), %esi
	movq	.refptr.bwg_types__convert_statusN(%rip), %rcx
	movb	%sil, -32(%rbp)
	movsbl	%sil, %edx
	movsbl	1(%rcx,%rax), %esi
	subl	%edx, %esi
	movl	$0, %eax
	leaq	160(%rbp), %rcx
	movl	%edi, %edx
	cmovs	%eax, %esi
	call	main__pad2.5
	movq	160(%rbp), %rax
	movq	%rax, -56(%rbp)
	movq	168(%rbp), %rax
	movl	4(%rax), %edx
	movl	(%rax), %eax
	movl	%edx, %r9d
	subl	%eax, %r9d
	addl	$1, %r9d
	cmpl	%eax, %edx
	movl	$0, %eax
	movl	$1, %edx
	cmovge	%r9d, %eax
	movl	%eax, %r12d
	leal	14(%rax), %eax
	addl	%eax, %esi
	movl	%eax, -40(%rbp)
	leal	1(%rsi), %ecx
	movl	%ecx, -48(%rbp)
	movq	%rcx, -24(%rbp)
	call	system__secondary_stack__ss_allocate
	movq	%rax, %rdi
	movw	$8224, (%rax)
	movb	$91, 2(%rax)
	movq	-56(%rbp), %rdx
	leaq	3(%rax), %rcx
	movl	%r12d, %r8d
	call	memcpy
	leal	4(%r12), %eax
	movabsq	$7309465793298899037, %r11
	movq	%r11, -1(%rdi,%rax)
	movl	$673211493, 6(%rdi,%rax)
	leal	15(%r12), %eax
	movl	%esi, %r8d
	xorl	%edx, %edx
	subq	%rax, %r8
	leaq	-1(%rdi,%rax), %rcx
	movsbq	-32(%rbp), %rax
	addq	$1, %r8
	cmpl	%esi, -40(%rbp)
	cmovge	%rdx, %r8
	movq	.refptr.bwg_types__convert_statusS(%rip), %rdx
	leaq	-1(%rdx,%rax), %rdx
	call	memcpy
	movq	-24(%rbp), %rcx
	movb	$41, -1(%rdi,%rcx)
	movl	$1, 480(%rbp)
	movl	-48(%rbp), %eax
	movq	%rdi, %rsi
	movl	%eax, 484(%rbp)
	leaq	480(%rbp), %rax
	movq	%rax, %rdi
	call	ada__text_io__standard_error
.L577:
	leaq	160(%rbp), %rdx
	movq	%rax, %rcx
	movq	%rsi, 160(%rbp)
	movq	%rdi, 168(%rbp)
	call	ada__text_io__put_line
.LEHE61:
.L318:
	leaq	680(%rbp), %rcx
.LEHB62:
	call	system__secondary_stack__ss_release
.L339:
	cmpl	%ebx, -16(%rbp)
	je	.L302
	addq	$1, %rbx
.L304:
	leaq	-1(%rbx), %rax
	movl	%ebx, %edi
	imulq	$268, %rax, %rax
	movl	1924(%rbp,%rax), %r8d
	movq	40(%rbp), %rdx
	movq	8(%rbp), %rax
	movq	%r15, %r9
	leaq	144(%rbp), %rcx
	movq	%rdx, 40(%rbp)
	leaq	512(%rbp), %rdx
	movq	%rax, 32(%rbp)
	movdqa	32(%rbp), %xmm1
	movaps	%xmm1, 144(%rbp)
	call	bwg_parser__parse_preset
.LEHE62:
	shrq	$32, %rax
	movq	%rax, %rsi
	testb	%al, %al
	je	.L636
	leaq	656(%rbp), %rcx
.LEHB63:
	call	system__secondary_stack__ss_mark
	cmpb	$7, %sil
	ja	.L637
	movq	.refptr.bwg_types__parse_statusN(%rip), %rax
	movzbl	%sil, %esi
	movswl	(%rax,%rsi,2), %eax
	movq	.refptr.bwg_types__parse_statusN(%rip), %rcx
	movw	%ax, -32(%rbp)
	movswl	2(%rcx,%rsi,2), %esi
	subl	%eax, %esi
	movl	%ebx, %edx
	leaq	160(%rbp), %rcx
	movl	$0, %eax
	cmovs	%eax, %esi
	call	main__pad2.5
	movq	168(%rbp), %rax
	movl	$0, %r12d
	movq	160(%rbp), %rdi
	movl	4(%rax), %edx
	movl	(%rax), %eax
	movq	%rdi, -56(%rbp)
	movl	%edx, %r10d
	subl	%eax, %r10d
	addl	$1, %r10d
	cmpl	%eax, %edx
	movl	$1, %edx
	cmovge	%r10d, %r12d
	leal	18(%r12), %edi
	addl	%edi, %esi
	movl	%edi, -40(%rbp)
	leal	1(%rsi), %r11d
	movq	%r11, %rcx
	movl	%r11d, -48(%rbp)
	movq	%r11, -24(%rbp)
	call	system__secondary_stack__ss_allocate
	movq	%rax, %rdi
	movw	$8224, (%rax)
	movb	$91, 2(%rax)
	movq	-56(%rbp), %rdx
	movl	%r12d, %r8d
	leaq	3(%rax), %rcx
	call	memcpy
	leal	4(%r12), %eax
	movabsq	$2334398916959674461, %r8
	movq	%r8, -1(%rdi,%rax)
	movabsq	$2891436783758894368, %r8
	movq	%r8, 6(%rdi,%rax)
	leal	19(%r12), %eax
	movl	%esi, %r8d
	xorl	%edx, %edx
	subq	%rax, %r8
	leaq	-1(%rdi,%rax), %rcx
	movswq	-32(%rbp), %rax
	addq	$1, %r8
	cmpl	%esi, -40(%rbp)
	movq	.refptr.bwg_types__parse_statusS(%rip), %rsi
	cmovge	%rdx, %r8
	leaq	-1(%rsi,%rax), %rdx
	call	memcpy
	movq	-24(%rbp), %r11
	movb	$41, -1(%rdi,%r11)
	movl	-48(%rbp), %ecx
	leaq	488(%rbp), %rsi
	movl	$1, 488(%rbp)
	xchgq	%rdi, %rsi
	movl	%ecx, 492(%rbp)
	call	ada__text_io__standard_error
	leaq	160(%rbp), %rdx
	movq	%rax, %rcx
	movq	%rsi, 160(%rbp)
	movq	%rdi, 168(%rbp)
	call	ada__text_io__put_line
.LEHE63:
	leaq	656(%rbp), %rcx
.LEHB64:
	call	system__secondary_stack__ss_release
.LEHE64:
	jmp	.L339
.L437:
	xorl	%r8d, %r8d
	movl	%r11d, %eax
	jmp	.L309
.L307:
	addl	$1, %r12d
	xorl	%r10d, %r10d
	movl	$1, %r11d
	movl	$1, %esi
	jmp	.L385
.L630:
	movq	-48(%rbp), %rdx
	movl	%r10d, %r8d
	movq	%rax, %rcx
	movl	%r11d, -40(%rbp)
	movl	%r10d, -32(%rbp)
	call	memcpy
	movl	-40(%rbp), %r11d
	movl	-32(%rbp), %r10d
	movq	%rax, %r9
	jmp	.L308
.L632:
	leaq	1088(%rbp), %rax
	movq	%r15, %rdx
	leaq	160(%rbp), %rcx
	movq	%rax, 32(%rsp)
	movl	48(%rbp), %r8d
	movl	24(%rbp), %r9d
	andl	$1, %r8d
.LEHB65:
	call	bwg_file_io__write_wav_file
	movl	%eax, %edx
	movzbl	1088(%rbp), %eax
	testb	%al, %al
	jne	.L312
	testb	%dl, %dl
	je	.L313
	cmpl	$2147483647, 64(%rbp)
	je	.L638
	movl	%edi, %edx
	leaq	160(%rbp), %rcx
	addl	$1, 64(%rbp)
	call	main__pad2.5
	movq	160(%rbp), %rax
	xorl	%edx, %edx
	movq	%rax, -40(%rbp)
	movq	168(%rbp), %rax
	movl	4(%rax), %ecx
	movl	(%rax), %eax
	movl	%ecx, %r9d
	subl	%eax, %r9d
	addl	$1, %r9d
	cmpl	%eax, %ecx
	movl	%esi, %eax
	cmovl	%edx, %r9d
	subl	%r12d, %eax
	addl	$1, %eax
	cmpl	%esi, %r12d
	cmovg	%edx, %eax
	leal	8(%r9), %edi
	movl	$1, %edx
	movl	%r9d, -48(%rbp)
	movl	%edi, -32(%rbp)
	leal	(%rax,%rdi), %r12d
	movq	%r12, %rcx
	movq	%r12, %rsi
	call	system__secondary_stack__ss_allocate
	movq	%rax, %rdi
	movw	$8224, (%rax)
	movb	$91, 2(%rax)
	movl	-48(%rbp), %r8d
	movq	-40(%rbp), %rdx
	leaq	3(%rax), %rcx
	call	memcpy
	movl	-48(%rbp), %r9d
	leal	4(%r9), %eax
	movl	$1043144797, -1(%rdi,%rax)
	movb	$32, 3(%rdi,%rax)
	leal	9(%r9), %eax
	xorl	%edx, %edx
	subq	%rax, %r12
	cmpl	%esi, -32(%rbp)
	leaq	-1(%rdi,%rax), %rcx
	leaq	1(%r12), %r8
	cmovge	%rdx, %r8
	movq	-24(%rbp), %rdx
	call	memcpy
	movl	%esi, 444(%rbp)
	leaq	440(%rbp), %rax
	movl	$1, 440(%rbp)
.L579:
	leaq	160(%rbp), %rcx
	movq	%rdi, 160(%rbp)
	movq	%rax, 168(%rbp)
	call	ada__text_io__put_line__2
	jmp	.L318
.L634:
	movq	-24(%rbp), %rax
	movq	0(%rbp), %rdx
	leaq	160(%rbp), %rcx
	movq	%r9, 168(%rbp)
	movq	%rax, 160(%rbp)
	call	bwg_file_io__write_gnaural_file
	testb	%al, %al
	je	.L328
	cmpl	$2147483647, 64(%rbp)
	je	.L639
	movl	%edi, %edx
	leaq	160(%rbp), %rcx
	addl	$1, 64(%rbp)
	call	main__pad2.5
	movq	160(%rbp), %rax
	xorl	%edx, %edx
	movq	%rax, -40(%rbp)
	movq	168(%rbp), %rax
	movl	4(%rax), %ecx
	movl	(%rax), %eax
	movl	%ecx, %r9d
	subl	%eax, %r9d
	addl	$1, %r9d
	cmpl	%eax, %ecx
	movl	%esi, %eax
	cmovl	%edx, %r9d
	subl	%r12d, %eax
	addl	$1, %eax
	cmpl	%esi, %r12d
	cmovg	%edx, %eax
	leal	8(%r9), %edi
	movl	$1, %edx
	movl	%r9d, -48(%rbp)
	movl	%edi, -32(%rbp)
	leal	(%rax,%rdi), %r12d
	movq	%r12, %rcx
	movq	%r12, %rsi
	call	system__secondary_stack__ss_allocate
	movq	%rax, %rdi
	movw	$8224, (%rax)
	movb	$91, 2(%rax)
	movl	-48(%rbp), %r8d
	movq	-40(%rbp), %rdx
	leaq	3(%rax), %rcx
	call	memcpy
	movl	-48(%rbp), %r9d
	leal	4(%r9), %eax
	movl	$1043144797, -1(%rdi,%rax)
	movb	$32, 3(%rdi,%rax)
	leal	9(%r9), %eax
	xorl	%edx, %edx
	subq	%rax, %r12
	cmpl	%esi, -32(%rbp)
	leaq	-1(%rdi,%rax), %rcx
	leaq	1(%r12), %r8
	cmovge	%rdx, %r8
	movq	-24(%rbp), %rdx
	call	memcpy
	movl	%esi, 468(%rbp)
	leaq	464(%rbp), %rax
	movl	$1, 464(%rbp)
	jmp	.L579
.L312:
	cmpb	$2, %al
	ja	.L640
	movq	.refptr.bwg_wav_synth__wav_statusN(%rip), %rdx
	movzbl	(%rdx,%rax), %esi
	movb	%sil, -32(%rbp)
	movsbl	%sil, %ecx
	movsbl	1(%rdx,%rax), %esi
	subl	%ecx, %esi
	movl	$0, %eax
	leaq	160(%rbp), %rcx
	movl	%edi, %edx
	cmovs	%eax, %esi
	call	main__pad2.5
	movq	160(%rbp), %rax
	movq	%rax, -56(%rbp)
	movq	168(%rbp), %rax
	movl	4(%rax), %edx
	movl	(%rax), %eax
	movl	%edx, %r9d
	subl	%eax, %r9d
	addl	$1, %r9d
	cmpl	%eax, %edx
	movl	$0, %eax
	movl	$1, %edx
	cmovge	%r9d, %eax
	movl	%eax, %r12d
	leal	14(%rax), %eax
	addl	%eax, %esi
	movl	%eax, -40(%rbp)
	leal	1(%rsi), %ecx
	movl	%ecx, -48(%rbp)
	movq	%rcx, -24(%rbp)
	call	system__secondary_stack__ss_allocate
	movq	%rax, %rdi
	movw	$8224, (%rax)
	movb	$91, 2(%rax)
	movq	-56(%rbp), %rdx
	leaq	3(%rax), %rcx
	movl	%r12d, %r8d
	call	memcpy
	leal	4(%r12), %eax
	movabsq	$7309465793298899037, %r11
	movq	%r11, -1(%rdi,%rax)
	movl	$673211493, 6(%rdi,%rax)
	leal	15(%r12), %eax
	movl	%esi, %r8d
	xorl	%edx, %edx
	subq	%rax, %r8
	leaq	-1(%rdi,%rax), %rcx
	movsbq	-32(%rbp), %rax
	addq	$1, %r8
	cmpl	%esi, -40(%rbp)
	cmovge	%rdx, %r8
	movq	.refptr.bwg_wav_synth__wav_statusS(%rip), %rdx
	leaq	-1(%rdx,%rax), %rdx
	call	memcpy
	movq	-24(%rbp), %rcx
	movb	$41, -1(%rdi,%rcx)
	movl	$1, 448(%rbp)
	movl	-48(%rbp), %eax
	movq	%rdi, %rsi
	movl	%eax, 452(%rbp)
	leaq	448(%rbp), %rax
	movq	%rax, %rdi
	call	ada__text_io__standard_error
	jmp	.L577
.L313:
	movl	%edi, %edx
	leaq	160(%rbp), %rcx
	call	main__pad2.5
	movq	160(%rbp), %rax
	xorl	%edx, %edx
	movq	%rax, -40(%rbp)
	movq	168(%rbp), %rax
	movl	4(%rax), %ecx
	movl	(%rax), %eax
	movl	%ecx, %r9d
	subl	%eax, %r9d
	addl	$1, %r9d
	cmpl	%eax, %ecx
	movl	%esi, %eax
	cmovl	%edx, %r9d
	subl	%r12d, %eax
	addl	$1, %eax
	cmpl	%esi, %r12d
	cmovg	%edx, %eax
	leal	19(%r9), %edi
	movl	$1, %edx
	movl	%r9d, -48(%rbp)
	movl	%edi, -32(%rbp)
	leal	(%rax,%rdi), %r12d
	movq	%r12, %rcx
	movq	%r12, %rsi
	call	system__secondary_stack__ss_allocate
	movq	%rax, %rdi
	movw	$8224, (%rax)
	movb	$91, 2(%rax)
	movl	-48(%rbp), %r8d
	movq	-40(%rbp), %rdx
	leaq	3(%rax), %rcx
	call	memcpy
	movl	-48(%rbp), %r9d
	movdqa	.LC66(%rip), %xmm0
	leal	4(%r9), %eax
	movups	%xmm0, -1(%rdi,%rax)
	leal	20(%r9), %eax
	xorl	%edx, %edx
	subq	%rax, %r12
	cmpl	%esi, -32(%rbp)
	leaq	-1(%rdi,%rax), %rcx
	leaq	1(%r12), %r8
	cmovge	%rdx, %r8
	movq	-24(%rbp), %rdx
	call	memcpy
	leaq	456(%rbp), %rax
	movl	%esi, 460(%rbp)
	movq	%rdi, %rsi
	movl	$1, 456(%rbp)
	movq	%rax, %rdi
	call	ada__text_io__standard_error
.LEHE65:
	jmp	.L577
.L436:
	xorl	%eax, %eax
	movl	%eax, 64(%rbp)
.L302:
	leaq	.LC3(%rip), %rdx
	movl	64(%rbp), %ecx
	leaq	544(%rbp), %rsi
	movq	%rdx, 168(%rbp)
	leaq	160(%rbp), %rdx
	movq	%rsi, 160(%rbp)
.LEHB66:
	call	system__img_int__impl__image_integer
	leaq	.LC3(%rip), %rdx
	movl	1920(%rbp), %ecx
	leaq	576(%rbp), %rbx
	movl	%eax, %edi
	movq	%rdx, 168(%rbp)
	leaq	160(%rbp), %rdx
	movq	%rbx, 160(%rbp)
	call	system__img_int__impl__image_integer
	movl	%edi, 500(%rbp)
	leaq	112(%rbp), %rdi
	movl	%eax, %r12d
	movl	$2, %r8d
	leaq	496(%rbp), %rax
	movq	%rdi, %rdx
	leaq	160(%rbp), %rcx
	movl	$1, 496(%rbp)
	movq	%rsi, 112(%rbp)
	movq	%rax, 120(%rbp)
	call	ada__strings__fixed__trim
	movq	160(%rbp), %rax
	movl	$2, %r8d
	movq	%rdi, %rdx
	leaq	160(%rbp), %rcx
	movl	%r12d, 508(%rbp)
	movq	168(%rbp), %rsi
	movq	%rax, 24(%rbp)
	leaq	504(%rbp), %rax
	movl	$1, 504(%rbp)
	movq	%rbx, 112(%rbp)
	movq	%rax, 120(%rbp)
	call	ada__strings__fixed__trim
	movl	4(%rsi), %r8d
	movl	(%rsi), %ecx
	xorl	%eax, %eax
	movq	168(%rbp), %rdx
	movq	160(%rbp), %rdi
	movl	%r8d, %r10d
	subl	%ecx, %r10d
	movq	%rdi, 48(%rbp)
	addl	$1, %r10d
	cmpl	%ecx, %r8d
	movl	4(%rdx), %ecx
	movl	(%rdx), %edx
	cmovl	%eax, %r10d
	movl	%ecx, %ebx
	subl	%edx, %ebx
	leal	13(%r10), %edi
	movl	%r10d, %r12d
	addl	$1, %ebx
	cmpl	%edx, %ecx
	movl	4(%r13), %ecx
	movl	0(%r13), %edx
	cmovl	%eax, %ebx
	movl	%edi, 64(%rbp)
	movl	%ecx, %eax
	subl	%edx, %eax
	addl	%edi, %ebx
	addl	$1, %eax
	cmpl	%edx, %ecx
	cmovl	16(%rbp), %eax
	movl	$1, %edx
	leal	14(%rbx), %esi
	leal	(%rax,%rsi), %r13d
	movl	%esi, 56(%rbp)
	movq	%r13, %rcx
	movq	%r13, %rsi
	call	system__secondary_stack__ss_allocate
	movabsq	$7310593875233369923, %r11
	movq	%rax, %rdi
	movq	%r11, (%rax)
	movw	$8292, 8(%rax)
	movq	24(%rbp), %rdx
	leaq	10(%rax), %rcx
	movl	%r12d, %r8d
	call	memcpy
	leal	11(%r12), %eax
	movw	$12064, -1(%rdi,%rax)
	movb	$32, 1(%rdi,%rax)
	leal	14(%r12), %eax
	movl	$1, %r8d
	movl	%ebx, %edx
	subq	%rax, %r8
	leaq	-1(%rdi,%rax), %rcx
	addq	%rdx, %r8
	xorl	%edx, %edx
	cmpl	%ebx, 64(%rbp)
	cmovge	%rdx, %r8
	movq	48(%rbp), %rdx
	call	memcpy
	leal	1(%rbx), %eax
	movabsq	$8319385957957791776, %rcx
	movq	%rcx, -1(%rdi,%rax)
	movabsq	$2337214749187535732, %rcx
	movq	%rcx, 5(%rdi,%rax)
	leal	15(%rbx), %eax
	xorl	%edx, %edx
	subq	%rax, %r13
	cmpl	%esi, 56(%rbp)
	leaq	-1(%rdi,%rax), %rcx
	leaq	1(%r13), %r8
	cmovge	%rdx, %r8
	movq	%r14, %rdx
	call	memcpy
	leaq	528(%rbp), %rax
	leaq	160(%rbp), %rcx
	movl	$1, 528(%rbp)
	movl	%esi, 532(%rbp)
	movq	%rdi, 160(%rbp)
	movq	%rax, 168(%rbp)
	call	ada__text_io__put_line__2
.LEHE66:
	leaq	632(%rbp), %rcx
.LEHB67:
	call	system__secondary_stack__ss_release
.LEHE67:
.LEHB68:
.LEHE68:
	movq	-80(%rbp), %rsp
	testq	%r15, %r15
	je	.L349
.L287:
	movq	%r15, %rcx
.LEHB69:
	call	__gnat_free
.L349:
	movq	0(%rbp), %rax
	testq	%rax, %rax
	je	.L350
	movq	%rax, %rcx
	call	__gnat_free
.L350:
	movq	40(%rbp), %rdx
	movq	8(%rbp), %rax
	leaq	144(%rbp), %rcx
	movq	%rdx, 136(%rbp)
	leaq	128(%rbp), %rdx
	movq	%rax, 128(%rbp)
	call	bwg_file_io__free_bytes
.LEHE69:
	leaq	608(%rbp), %rcx
.LEHB70:
	call	system__secondary_stack__ss_release
.LEHE70:
	jmp	.L88
.L328:
	movl	%edi, %edx
	leaq	160(%rbp), %rcx
.LEHB71:
	call	main__pad2.5
	movq	160(%rbp), %rax
	xorl	%edx, %edx
	movq	%rax, -40(%rbp)
	movq	168(%rbp), %rax
	movl	4(%rax), %ecx
	movl	(%rax), %eax
	movl	%ecx, %r9d
	subl	%eax, %r9d
	addl	$1, %r9d
	cmpl	%eax, %ecx
	movl	%esi, %eax
	cmovl	%edx, %r9d
	subl	%r12d, %eax
	addl	$1, %eax
	cmpl	%esi, %r12d
	cmovg	%edx, %eax
	leal	19(%r9), %edi
	movl	$1, %edx
	movl	%r9d, -48(%rbp)
	movl	%edi, -32(%rbp)
	leal	(%rax,%rdi), %r12d
	movq	%r12, %rcx
	movq	%r12, %rsi
	call	system__secondary_stack__ss_allocate
	movq	%rax, %rdi
	movw	$8224, (%rax)
	movb	$91, 2(%rax)
	movl	-48(%rbp), %r8d
	movq	-40(%rbp), %rdx
	leaq	3(%rax), %rcx
	call	memcpy
	movl	-48(%rbp), %r9d
	movdqa	.LC66(%rip), %xmm0
	leal	4(%r9), %eax
	movups	%xmm0, -1(%rdi,%rax)
	leal	20(%r9), %eax
	xorl	%edx, %edx
	subq	%rax, %r12
	cmpl	%esi, -32(%rbp)
	leaq	-1(%rdi,%rax), %rcx
	leaq	1(%r12), %r8
	cmovge	%rdx, %r8
	movq	-24(%rbp), %rdx
	call	memcpy
	leaq	472(%rbp), %rax
	movl	%esi, 476(%rbp)
	movq	%rdi, %rsi
	movl	$1, 472(%rbp)
	movq	%rax, %rdi
	call	ada__text_io__standard_error
.LEHE71:
	jmp	.L577
.L627:
	leaq	.LC25(%rip), %rax
	leaq	112(%rbp), %rdx
	movq	%r8, 160(%rbp)
	movq	%rax, 112(%rbp)
	leaq	160(%rbp), %rcx
	leaq	.LC6(%rip), %rax
	movq	%r9, 168(%rbp)
	movq	%rax, 120(%rbp)
.LEHB72:
	call	ada__directories__create_path
	jmp	.L300
.L622:
	leaq	8+C941b___UNC.15(%rip), %rax
	movq	%rax, -64(%rbp)
	subq	$8, %rax
	movq	%rax, -72(%rbp)
	testl	%edi, %edi
	jg	.L386
	leaq	112(%rbp), %rdx
	leaq	160(%rbp), %rcx
	movq	%r14, 112(%rbp)
	movq	%rsi, 120(%rbp)
	call	main__strip_extension.4
	movq	160(%rbp), %rax
	movq	168(%rbp), %rdx
	movq	%rax, 64(%rbp)
	movl	(%rdx), %r13d
	movl	4(%rdx), %eax
	cmpl	%r13d, %eax
	jl	.L435
	subl	%r13d, %eax
	leal	1(%rax), %r14d
.L296:
	leal	7(%r14), %esi
	movl	$1, %edx
	leal	7(%r13,%r14), %r12d
	movslq	%r13d, %rdi
	leaq	1(%rsi), %rbx
	movq	%rbx, %rcx
	call	system__secondary_stack__ss_allocate
	movq	%rax, %rcx
	testl	%r14d, %r14d
	jne	.L641
.L297:
	leal	0(%r13,%r14), %eax
	cltq
	subq	%rdi, %rax
	movabsq	$7809649077308516191, %rdi
	movq	%rdi, (%rcx,%rax)
	leaq	12(%rsi), %rax
	leaq	-12288(%rsp), %rdx
	andq	$-4, %rax
	movq	%rdx, %r10
	addq	$15, %rax
	shrq	$4, %rax
	salq	$4, %rax
	movq	%rax, %r8
	andq	$-4096, %r8
	subq	%r8, %r10
.L298:
	cmpq	%r10, %rdx
	je	.L299
	subq	$4096, %rdx
	orb	$0, (%rdx)
.LEHE72:
	jmp	.L298
.L179:
	testl	%edi, %edi
	jg	.L184
	leaq	112(%rbp), %rax
	leaq	160(%rbp), %rcx
	movq	%r14, 112(%rbp)
	movq	%rax, %rdx
	movq	%rsi, 120(%rbp)
.LEHB73:
	call	main__strip_extension.4
	movq	160(%rbp), %rax
	movq	168(%rbp), %rdx
	movq	%rax, -16(%rbp)
	movl	(%rdx), %r13d
	movl	4(%rdx), %eax
	cmpl	%r13d, %eax
	jl	.L411
	subl	%r13d, %eax
	leal	1(%rax), %r14d
.L191:
	leal	3(%r14), %esi
	movl	$1, %edx
	leal	3(%r13,%r14), %r12d
	movslq	%r13d, %rdi
	leaq	1(%rsi), %rbx
	movq	%rbx, %rcx
	call	system__secondary_stack__ss_allocate
	movq	%rax, %rcx
	testl	%r14d, %r14d
	jne	.L642
.L192:
	leal	0(%r13,%r14), %eax
	cltq
	subq	%rdi, %rax
	movl	$1986098990, (%rcx,%rax)
	leaq	12(%rsi), %rax
	leaq	-12288(%rsp), %rdx
	andq	$-4, %rax
	movq	%rdx, %r10
	addq	$15, %rax
	shrq	$4, %rax
	salq	$4, %rax
	movq	%rax, %r8
	andq	$-4096, %r8
	subq	%r8, %r10
.L193:
	cmpq	%r10, %rdx
	je	.L199
	subq	$4096, %rdx
	orb	$0, (%rdx)
.LEHE73:
	jmp	.L193
.L153:
.LEHB74:
	movl	572(%rbp,%rax), %ecx
	movl	576(%rbp), %r8d
	movl	%r8d, (%rdx)
	movl	%ecx, -4(%rdx,%rax)
.LEHE74:
	jmp	.L151
.L624:
	movl	%edi, %edx
	leaq	160(%rbp), %rcx
.LEHB75:
	call	ada__command_line__argument
.LEHE75:
	movdqu	160(%rbp), %xmm0
	leaq	70656(%rbp), %rax
	leaq	816(%rbp), %rcx
	movq	%rax, 840(%rbp)
	movaps	%xmm0, -16(%rbp)
.LEHB76:
	call	system__secondary_stack__ss_mark
	movdqa	-16(%rbp), %xmm0
	leaq	112(%rbp), %rax
	leaq	160(%rbp), %rcx
	movq	%rax, %rdx
	movaps	%xmm0, 112(%rbp)
	call	ada__characters__handling__to_lower__2
	movq	168(%rbp), %rax
	xorl	%ecx, %ecx
	movq	160(%rbp), %r8
	movl	(%rax), %edx
	movl	4(%rax), %eax
	testl	%eax, %eax
	cmovle	%eax, %ecx
	cmpl	%ecx, %edx
	jle	.L643
	movslq	%edx, %rcx
	movslq	%eax, %r9
	leaq	2(%rcx), %r10
	cmpq	%r9, %r10
	jge	.L182
	leal	-2(%rax), %r9d
	cmpl	%r9d, %edx
	jge	.L644
	subl	$3, %eax
	cltq
	subq	%rcx, %rax
	movl	(%rax,%r8), %eax
.LEHE76:
	cmpl	$1986098990, %eax
	sete	56(%rbp)
.L182:
	leaq	816(%rbp), %rcx
.LEHB77:
	call	system__secondary_stack__ss_release
.L184:
	movl	%edi, %edx
	leaq	160(%rbp), %rcx
	call	ada__command_line__argument
	movq	168(%rbp), %rdi
	xorl	%edx, %edx
	movq	160(%rbp), %rsi
	movl	4(%rdi), %eax
	testl	%eax, %eax
	cmovg	%edx, %eax
	cmpl	(%rdi), %eax
	jge	.L645
.L188:
	movl	16(%rbp), %eax
	movl	$1, %ecx
	testl	%eax, %eax
	cmovg	%eax, %ecx
	cmpl	%ecx, 1920(%rbp)
	jl	.L646
	leal	-1(%rcx), %eax
	cmpl	$255, %eax
	ja	.L647
	testq	%r15, %r15
	je	.L648
	movl	%ecx, %eax
	subq	$1, %rax
	imulq	$268, %rax, %rax
	movl	1924(%rbp,%rax), %r8d
	movdqa	32(%rbp), %xmm2
	movq	%r15, %r9
	leaq	512(%rbp), %rdx
	leaq	144(%rbp), %rcx
	movaps	%xmm2, 144(%rbp)
	call	bwg_parser__parse_preset
.LEHE77:
	shrq	$32, %rax
	testb	%al, %al
	je	.L209
	movq	%rsp, %rbx
	cmpb	$7, %al
	ja	.L649
	movq	.refptr.bwg_types__parse_statusN(%rip), %rdx
	movzbl	%al, %eax
.LEHB78:
	movswq	(%rdx,%rax,2), %rcx
	movswl	%cx, %r8d
	movswl	2(%rdx,%rax,2), %eax
	subl	%r8d, %eax
	movl	$0, %edx
	leaq	-12288(%rsp), %r8
	cmovs	%edx, %eax
	movq	%r8, %r11
	leal	22(%rax), %r9d
	leaq	15(%r9), %rdx
	movq	%r9, %rax
	shrq	$4, %rdx
	salq	$4, %rdx
	movq	%rdx, %r10
	andq	$-4096, %r10
	subq	%r10, %r11
.L211:
	cmpq	%r11, %r8
	je	.L212
	subq	$4096, %r8
	orb	$0, (%r8)
.LEHE78:
	jmp	.L211
.L646:
	leaq	.LC3(%rip), %rdx
	leaq	544(%rbp), %rsi
	movq	%rdx, 168(%rbp)
	leaq	160(%rbp), %rdx
	movq	%rsi, 160(%rbp)
.LEHB79:
	call	system__img_int__impl__image_integer
	leaq	.LC3(%rip), %rdx
	movl	1920(%rbp), %ecx
	leaq	576(%rbp), %rbx
	movl	%eax, %edi
	movq	%rdx, 168(%rbp)
	leaq	160(%rbp), %rdx
	movq	%rbx, 160(%rbp)
	call	system__img_int__impl__image_integer
	movl	%edi, 284(%rbp)
	leaq	112(%rbp), %rdi
	movl	%eax, %r13d
	movl	$2, %r8d
	leaq	280(%rbp), %rax
	movq	%rdi, %rdx
	leaq	160(%rbp), %rcx
	movl	$1, 280(%rbp)
	movq	%rsi, 112(%rbp)
	movq	%rax, 120(%rbp)
	call	ada__strings__fixed__trim
	movq	160(%rbp), %rax
	movl	$2, %r8d
	movq	%rdi, %rdx
	leaq	160(%rbp), %rcx
	movl	%r13d, 292(%rbp)
	movq	168(%rbp), %rsi
	movq	%rax, 56(%rbp)
	leaq	288(%rbp), %rax
	movl	$1, 288(%rbp)
	movq	%rbx, 112(%rbp)
	movq	%rax, 120(%rbp)
	call	ada__strings__fixed__trim
	movl	4(%rsi), %r8d
	movl	(%rsi), %ecx
	xorl	%eax, %eax
	movq	168(%rbp), %rdx
	movq	160(%rbp), %r13
	movl	%r8d, %r9d
	subl	%ecx, %r9d
	addl	$1, %r9d
	cmpl	%ecx, %r8d
	movl	4(%rdx), %ecx
	movl	(%rdx), %edx
	cmovl	%eax, %r9d
	movl	%ecx, %ebx
	subl	%edx, %ebx
	leal	35(%r9), %edi
	movl	%r9d, %r12d
	addl	$1, %ebx
	cmpl	%edx, %ecx
	movl	$1, %edx
	cmovl	%eax, %ebx
	addl	%edi, %ebx
	leal	2(%rbx), %ecx
	movq	%rcx, %rsi
	call	system__secondary_stack__ss_allocate
	movabsq	$8079521994673123909, %rcx
	movq	%rax, %r14
	movq	%rcx, (%rax)
	movabsq	$2531150969658765936, %rcx
	movq	%rcx, 7(%rax)
	movq	56(%rbp), %rdx
	leaq	15(%rax), %rcx
	movl	%r12d, %r8d
	call	memcpy
	movdqa	.LC61(%rip), %xmm0
	leal	16(%r12), %eax
	movups	%xmm0, -1(%r14,%rax)
	movl	$539897376, 15(%r14,%rax)
	leal	36(%r12), %eax
	movl	$1, %r8d
	movl	%ebx, %edx
	subq	%rax, %r8
	leaq	-1(%r14,%rax), %rcx
	addq	%rdx, %r8
	xorl	%edx, %edx
	cmpl	%ebx, %edi
	cmovge	%rdx, %r8
	movq	%r13, %rdx
	call	memcpy
	leal	1(%rbx), %eax
	movw	$11817, -1(%r14,%rax)
	movl	%esi, 300(%rbp)
	leaq	296(%rbp), %rsi
	movl	$1, 296(%rbp)
	movq	%rsi, %rdi
	call	ada__text_io__standard_error
	leaq	160(%rbp), %rdx
	movq	%rax, %rcx
	movq	%r14, 160(%rbp)
	movq	%rdi, 168(%rbp)
	call	ada__text_io__put_line
	testq	%r15, %r15
	je	.L598
.L600:
	movq	%r15, %rcx
	call	__gnat_free
.L598:
	movq	0(%rbp), %rax
	testq	%rax, %rax
	je	.L219
	movq	%rax, %rcx
	call	__gnat_free
.L219:
	movdqa	32(%rbp), %xmm1
	leaq	128(%rbp), %rdx
	leaq	144(%rbp), %rcx
	movaps	%xmm1, 128(%rbp)
	call	bwg_file_io__free_bytes
.L572:
	movl	$1, %ecx
	call	__gnat_set_exit_status
.LEHE79:
	leaq	704(%rbp), %rcx
.LEHB80:
	call	system__secondary_stack__ss_release
.LEHE80:
.LEHB81:
.LEHE81:
	movq	64(%rbp), %rsp
	jmp	.L135
.L209:
	cmpb	$0, 56(%rbp)
	jne	.L650
	cmpq	$0, 0(%rbp)
	je	.L651
	movzbl	48(%rbp), %edx
	movq	0(%rbp), %r8
	movq	%r15, %rcx
.LEHB82:
	call	gnaural_converter__convert_preset
.LEHE82:
	testb	%al, %al
	je	.L252
	movq	%rsp, %rbx
	cmpb	$4, %al
	ja	.L652
	movq	.refptr.bwg_types__convert_statusN(%rip), %rdx
	movzbl	%al, %eax
.LEHB83:
	movsbq	(%rdx,%rax), %r8
	movsbl	%r8b, %ecx
	movsbl	1(%rdx,%rax), %eax
	subl	%ecx, %eax
	movl	$0, %edx
	leaq	-12288(%rsp), %rcx
	cmovs	%edx, %eax
	movq	%rcx, %r11
	leal	25(%rax), %r9d
	leaq	15(%r9), %rdx
	movq	%r9, %rax
	shrq	$4, %rdx
	salq	$4, %rdx
	movq	%rdx, %r10
	andq	$-4096, %r10
	subq	%r10, %r11
.L254:
	cmpq	%r11, %rcx
	je	.L255
	subq	$4096, %rcx
	orb	$0, (%rcx)
.LEHE83:
	jmp	.L254
.L645:
	movl	$261, %edx
	leaq	.LC36(%rip), %rcx
.LEHB84:
	call	__gnat_rcheck_CE_Range_Check
.LEHE84:
.L411:
	xorl	%r14d, %r14d
	movl	$1, %r13d
	jmp	.L191
.L255:
	subq	%rdx, %r10
.LEHB85:
	orb	$0, (%r10,%rcx)
.LEHE85:
	movdqa	.LC64(%rip), %xmm0
	subq	%rdx, %rsp
	movq	.refptr.bwg_types__convert_statusS(%rip), %rcx
	leaq	73(%rsp), %rdx
	leaq	48(%rsp), %r10
	movups	%xmm0, 48(%rsp)
	movdqa	.LC65(%rip), %xmm0
	leaq	-1(%rcx,%r8), %rsi
	movq	%rdx, %rdi
	leal	-25(%r9), %ecx
	movups	%xmm0, 57(%rsp)
.LEHB86:
	rep movsb
.LEHE86:
	leaq	544(%rbp), %rsi
	movl	%eax, 548(%rbp)
	movl	$1, 544(%rbp)
	movq	%rsi, %rdi
	movq	%r10, %rsi
.LEHB87:
	call	ada__text_io__standard_error
	leaq	160(%rbp), %rdx
	movq	%rax, %rcx
	movq	%rsi, 160(%rbp)
	movq	%rdi, 168(%rbp)
	call	ada__text_io__put_line
.LEHE87:
.LEHB88:
	movq	%r15, %rcx
.LEHE88:
	movq	%rbx, %rsp
.LEHB89:
	call	__gnat_free
	movq	0(%rbp), %rcx
	call	__gnat_free
	movdqa	32(%rbp), %xmm6
	leaq	128(%rbp), %rdx
	leaq	144(%rbp), %rcx
	movaps	%xmm6, 128(%rbp)
	call	bwg_file_io__free_bytes
.LEHE89:
	jmp	.L572
.L652:
	movl	$325, %edx
	leaq	.LC36(%rip), %rcx
.LEHB90:
	call	__gnat_rcheck_CE_Invalid_Data
.LEHE90:
.L252:
	movq	0(%rbp), %rdx
	leaq	160(%rbp), %rcx
	movq	%rsi, 160(%rbp)
	movq	%rdi, 168(%rbp)
.LEHB91:
	call	bwg_file_io__write_gnaural_file
.LEHE91:
	movq	%rsp, %rbx
	testb	%al, %al
	je	.L653
.LEHB92:
	movl	256(%r15), %eax
	cmpl	$255, %eax
	jg	.L654
	xorl	%edx, %edx
	testl	%eax, %eax
	leaq	-12288(%rsp), %rcx
	cmovs	%edx, %eax
	movq	%rcx, %r8
	leal	11(%rax), %r11d
	leaq	15(%r11), %rax
	movq	%r11, %r12
	shrq	$4, %rax
	salq	$4, %rax
	movq	%rax, %rdx
	andq	$-4096, %rdx
	subq	%rdx, %r8
.L261:
	cmpq	%r8, %rcx
	je	.L262
	subq	$4096, %rcx
	orb	$0, (%rcx)
.LEHE92:
	jmp	.L261
.L651:
	movl	$323, %edx
	leaq	.LC36(%rip), %rcx
.LEHB93:
	call	__gnat_rcheck_CE_Access_Check
.L650:
	leaq	1088(%rbp), %rax
	movq	%rsi, 160(%rbp)
	movq	%r15, %rdx
	leaq	160(%rbp), %rcx
	movq	%rdi, 168(%rbp)
	movq	%rax, 32(%rsp)
	movl	48(%rbp), %r8d
	movl	24(%rbp), %r9d
	andl	$1, %r8d
	call	bwg_file_io__write_wav_file
.LEHE93:
	movl	%eax, %edx
	movzbl	1088(%rbp), %eax
	testb	%al, %al
	je	.L215
	movq	%rsp, %rbx
	cmpb	$2, %al
	ja	.L655
	movq	.refptr.bwg_wav_synth__wav_statusN(%rip), %rdx
.LEHB94:
	movsbq	(%rdx,%rax), %r8
	movsbl	%r8b, %ecx
	movsbl	1(%rdx,%rax), %eax
	subl	%ecx, %eax
	movl	$0, %edx
	leaq	-12288(%rsp), %rcx
	cmovs	%edx, %eax
	movq	%rcx, %r11
	leal	21(%rax), %r9d
	leaq	15(%r9), %rdx
	movq	%r9, %rax
	shrq	$4, %rdx
	salq	$4, %rdx
	movq	%rdx, %r10
	andq	$-4096, %r10
	subq	%r10, %r11
.L217:
	cmpq	%r11, %rcx
	je	.L218
	subq	$4096, %rcx
	orb	$0, (%rcx)
.LEHE94:
	jmp	.L217
.L262:
	subq	%rax, %rdx
.LEHB95:
	orb	$0, (%rdx,%rcx)
.LEHE95:
	subq	%rax, %rsp
	subq	$11, %r11
	movq	%r15, %rdx
	movabsq	$7310593875233369923, %rax
	movq	%rax, 48(%rsp)
	leaq	59(%rsp), %rax
	leaq	48(%rsp), %r8
	movl	$540697701, 55(%rsp)
	movq	%rax, %rcx
	cmpl	$16, %r11d
	jb	.L264
	cmpl	$32, %r11d
	ja	.L265
	movl	%r11d, %r11d
.LEHB96:
	movdqu	(%r15), %xmm1
	movdqu	-16(%r15,%r11), %xmm0
	movups	%xmm1, 59(%rsp)
	movups	%xmm0, -16(%rax,%r11)
.LEHE96:
.L263:
	leaq	384(%rbp), %rax
	leaq	160(%rbp), %rcx
	movl	$1, 384(%rbp)
	movl	%r12d, 388(%rbp)
	movq	%r8, 160(%rbp)
	movq	%rax, 168(%rbp)
.LEHB97:
	call	ada__text_io__put_line__2
.LEHE97:
.LEHB98:
.LEHE98:
	movl	4(%rdi), %edx
	movl	(%rdi), %eax
	movq	%rbx, %rsp
	movl	%edx, %edi
	subl	%eax, %edi
	addl	$1, %edi
	cmpl	%eax, %edx
	movl	$0, %eax
	cmovl	%eax, %edi
	leaq	-12288(%rsp), %rdx
	movq	%rdx, %r9
	leal	11(%rdi), %r8d
	leaq	15(%r8), %rax
	movq	%r8, %rdi
	shrq	$4, %rax
	salq	$4, %rax
	movq	%rax, %rcx
	andq	$-4096, %rcx
	subq	%rcx, %r9
.L276:
	cmpq	%r9, %rdx
	je	.L277
	subq	$4096, %rdx
.LEHB99:
	orb	$0, (%rdx)
.LEHE99:
	jmp	.L276
.L654:
	movl	$343, %edx
	leaq	.LC36(%rip), %rcx
.LEHB100:
	call	__gnat_rcheck_CE_Range_Check
.LEHE100:
.L653:
	movl	4(%rdi), %edx
	movl	(%rdi), %eax
	movl	%edx, %edi
	subl	%eax, %edi
	addl	$1, %edi
	cmpl	%eax, %edx
	movl	$0, %eax
	cmovl	%eax, %edi
	leaq	-12288(%rsp), %rdx
	movq	%rdx, %r8
	leal	26(%rdi), %eax
	movq	%rax, %r12
	addq	$15, %rax
	shrq	$4, %rax
	salq	$4, %rax
	movq	%rax, %rcx
	andq	$-4096, %rcx
	subq	%rcx, %r8
.L258:
	cmpq	%r8, %rdx
	je	.L259
	subq	$4096, %rdx
.LEHB101:
	orb	$0, (%rdx)
.LEHE101:
	jmp	.L258
.L613:
	movl	$199, %edx
	leaq	.LC36(%rip), %rcx
.LEHB102:
	call	__gnat_rcheck_CE_Range_Check
.L614:
	movl	$199, %edx
	leaq	.LC36(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.LEHE102:
.L640:
	movl	$388, %edx
	leaq	.LC36(%rip), %rcx
.LEHB103:
	call	__gnat_rcheck_CE_Invalid_Data
.LEHE103:
.L626:
	movl	$356, %edx
	leaq	.LC36(%rip), %rcx
.LEHB104:
	call	__gnat_rcheck_CE_Range_Check
.LEHE104:
.L629:
	movl	$376, %edx
	leaq	.LC36(%rip), %rcx
.LEHB105:
	call	__gnat_rcheck_CE_Range_Check
.L631:
	movl	$374, %edx
	leaq	.LC36(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L633:
	movl	$393, %edx
	leaq	.LC36(%rip), %rcx
	call	__gnat_rcheck_CE_Access_Check
.LEHE105:
.L637:
	movl	$410, %edx
	leaq	.LC36(%rip), %rcx
.LEHB106:
	call	__gnat_rcheck_CE_Invalid_Data
.LEHE106:
.L639:
	movl	$397, %edx
	leaq	.LC36(%rip), %rcx
.LEHB107:
	call	__gnat_rcheck_CE_Overflow_Check
.L635:
	movl	$404, %edx
	leaq	.LC36(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
.L638:
	movl	$384, %edx
	leaq	.LC36(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.LEHE107:
.L617:
	movl	$229, %edx
	leaq	.LC36(%rip), %rcx
.LEHB108:
	call	__gnat_rcheck_CE_Invalid_Data
.LEHE108:
.L434:
	xorl	%r14d, %r14d
	movl	$1, %r13d
	jmp	.L292
.L299:
	subq	%rax, %r8
.LEHB109:
	orb	$0, (%r8,%rdx)
.LEHE109:
	subq	%rax, %rsp
	movq	%rcx, %rdx
	movq	%rbx, %r8
	leaq	51(%rsp), %rsi
	movq	%rsi, %rax
	andq	$-4, %rsi
	shrq	$2, %rax
	leaq	8(%rsi), %r14
	movl	%r13d, 0(,%rax,4)
	movq	%r14, %rcx
	movq	%rsi, %r13
	movl	%r12d, 4(,%rax,4)
	call	memcpy
	jmp	.L291
.L623:
	movq	64(%rbp), %rdx
	movl	%r14d, %r8d
	call	memcpy
	movq	%rax, %rcx
	jmp	.L293
.L154:
.LEHB110:
	movzwl	574(%rbp,%rax), %ecx
	movzwl	576(%rbp), %r8d
	movw	%r8w, (%rdx)
	movw	%cx, -2(%rdx,%rax)
.LEHE110:
	jmp	.L151
.L642:
	movq	-16(%rbp), %rdx
	movl	%r14d, %r8d
	call	memcpy
	movq	%rax, %rcx
	jmp	.L192
.L212:
	subq	%rdx, %r10
.LEHB111:
	orb	$0, (%r10,%r8)
.LEHE111:
	subq	%rdx, %rsp
	movdqa	.LC62(%rip), %xmm0
	movq	.refptr.bwg_types__parse_statusS(%rip), %r10
	movabsq	$2322296536939459184, %rdi
	leaq	70(%rsp), %rdx
	leaq	48(%rsp), %r8
	movups	%xmm0, 48(%rsp)
	leaq	-1(%r10,%rcx), %rsi
	leal	-22(%r9), %ecx
	movq	%rdi, 62(%rsp)
	movq	%rdx, %rdi
.LEHB112:
	rep movsb
.LEHE112:
	leaq	304(%rbp), %rsi
	movl	%eax, 308(%rbp)
	movl	$1, 304(%rbp)
	movq	%rsi, %rdi
	movq	%r8, %rsi
.LEHB113:
	call	ada__text_io__standard_error
	leaq	160(%rbp), %rdx
	movq	%rax, %rcx
	movq	%rsi, 160(%rbp)
	movq	%rdi, 168(%rbp)
	call	ada__text_io__put_line
.LEHE113:
.LEHB114:
	movq	%r15, %rcx
.LEHE114:
	movq	%rbx, %rsp
.LEHB115:
	call	__gnat_free
	movq	0(%rbp), %rax
	testq	%rax, %rax
	je	.L213
	movq	%rax, %rcx
	call	__gnat_free
.L213:
	movdqa	32(%rbp), %xmm3
	leaq	128(%rbp), %rdx
	leaq	144(%rbp), %rcx
	movaps	%xmm3, 128(%rbp)
	call	bwg_file_io__free_bytes
	jmp	.L572
.L648:
	movl	$278, %edx
	leaq	.LC36(%rip), %rcx
	call	__gnat_rcheck_CE_Access_Check
.L647:
	movl	$277, %edx
	leaq	.LC36(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.LEHE115:
.L649:
	movl	$280, %edx
	leaq	.LC36(%rip), %rcx
.LEHB116:
	call	__gnat_rcheck_CE_Invalid_Data
.LEHE116:
.L218:
	subq	%rdx, %r10
.LEHB117:
	orb	$0, (%r10,%rcx)
.LEHE117:
	subq	%rdx, %rsp
	movq	.refptr.bwg_wav_synth__wav_statusS(%rip), %rcx
	movdqa	.LC63(%rip), %xmm0
	movabsq	$2322263396497516398, %rdi
	leaq	69(%rsp), %rdx
	leaq	48(%rsp), %r10
	movups	%xmm0, 48(%rsp)
	leaq	-1(%rcx,%r8), %rsi
	leal	-21(%r9), %ecx
	movq	%rdi, 61(%rsp)
	movq	%rdx, %rdi
.LEHB118:
	rep movsb
.LEHE118:
	leaq	312(%rbp), %rsi
	movl	%eax, 316(%rbp)
	movl	$1, 312(%rbp)
	movq	%rsi, %rdi
	movq	%r10, %rsi
.LEHB119:
	call	ada__text_io__standard_error
	leaq	160(%rbp), %rdx
	movq	%rax, %rcx
	movq	%rsi, 160(%rbp)
	movq	%rdi, 168(%rbp)
	call	ada__text_io__put_line
.LEHE119:
.LEHB120:
.LEHE120:
	movq	%rbx, %rsp
	jmp	.L600
.L655:
	movl	$292, %edx
	leaq	.LC36(%rip), %rcx
.LEHB121:
	call	__gnat_rcheck_CE_Invalid_Data
.LEHE121:
.L215:
	testb	%dl, %dl
	jne	.L220
	movl	4(%rdi), %edx
	movl	(%rdi), %eax
	movq	%rsp, %rbx
	movl	%edx, %edi
	subl	%eax, %edi
	addl	$1, %edi
	cmpl	%eax, %edx
	movl	$0, %eax
	cmovl	%eax, %edi
	leaq	-12288(%rsp), %rdx
	movq	%rdx, %r8
	leal	26(%rdi), %eax
	movq	%rax, %r12
	addq	$15, %rax
	shrq	$4, %rax
	salq	$4, %rax
	movq	%rax, %rcx
	andq	$-4096, %rcx
	subq	%rcx, %r8
.L222:
	cmpq	%r8, %rdx
	je	.L223
	subq	$4096, %rdx
.LEHB122:
	orb	$0, (%rdx)
.LEHE122:
	jmp	.L222
.L277:
	subq	%rax, %rcx
.LEHB123:
	orb	$0, (%rcx,%rdx)
	subq	%rax, %rsp
	subq	$11, %r8
	movq	%rsi, %rdx
	movabsq	$8391737126161424416, %rax
	movq	%rax, 48(%rsp)
	leaq	59(%rsp), %rcx
	leaq	48(%rsp), %r12
	movl	$540680308, 55(%rsp)
	call	memcpy
	leaq	392(%rbp), %rax
	leaq	160(%rbp), %rcx
	movl	$1, 392(%rbp)
	movl	%edi, 396(%rbp)
	movq	%r12, 160(%rbp)
	movq	%rax, 168(%rbp)
	call	ada__text_io__put_line__2
.LEHE123:
.LEHB124:
.LEHE124:
	movq	0(%rbp), %r12
	movq	%rbx, %rsp
	leaq	528(%rbp), %rdi
	leaq	.LC3(%rip), %rdx
.LEHB125:
	movl	4372(%r12), %ecx
	movq	%rdx, 168(%rbp)
	leaq	160(%rbp), %rdx
	movq	%rdi, 160(%rbp)
	call	system__img_int__impl__image_integer
	movl	%eax, %r14d
	leaq	544(%rbp), %rsi
	leaq	.LC3(%rip), %rdx
	movl	4376(%r12), %ecx
	movq	%rdx, 168(%rbp)
	leaq	160(%rbp), %rdx
	movq	%rsi, 160(%rbp)
	call	system__img_int__impl__image_integer
	movq	%r12, 0(%rbp)
	movl	%eax, %r13d
	leaq	576(%rbp), %rbx
	leaq	.LC3(%rip), %rdx
	movl	4368(%r12), %ecx
	movq	%rdx, 168(%rbp)
	leaq	160(%rbp), %rdx
	movq	%rbx, 160(%rbp)
	call	system__img_int__impl__image_integer
	movl	%r14d, 404(%rbp)
	leaq	112(%rbp), %r14
	movl	%eax, %r12d
	movl	$2, %r8d
	leaq	400(%rbp), %rax
	movq	%r14, %rdx
	leaq	160(%rbp), %rcx
	movl	$1, 400(%rbp)
	movq	%rdi, 112(%rbp)
	movq	%rax, 120(%rbp)
	call	ada__strings__fixed__trim
	movq	160(%rbp), %rdi
	movl	$2, %r8d
	movq	%r14, %rdx
	movq	%rsi, 112(%rbp)
	leaq	408(%rbp), %rax
	leaq	160(%rbp), %rcx
	movl	%r13d, 412(%rbp)
	movq	%r14, %r13
	movq	%rdi, -24(%rbp)
	movq	168(%rbp), %rdi
	movl	$1, 408(%rbp)
	movq	%rax, 120(%rbp)
	call	ada__strings__fixed__trim
	movq	160(%rbp), %rsi
	movq	0(%rbp), %rax
	movq	%rsi, -16(%rbp)
	movq	168(%rbp), %rsi
	movq	4360(%rax), %rdx
	leaq	160(%rbp), %rcx
	call	main__format_duration.3
	movq	160(%rbp), %rax
	movl	$2, %r8d
	movq	%r13, %rdx
	leaq	160(%rbp), %rcx
	movl	%r12d, 420(%rbp)
	movq	168(%rbp), %r14
	movq	%rax, -32(%rbp)
	leaq	416(%rbp), %rax
	movl	$1, 416(%rbp)
	movq	%rbx, 112(%rbp)
	movq	%rax, 120(%rbp)
	call	ada__strings__fixed__trim
	movl	4(%rdi), %r8d
	movl	(%rdi), %ecx
	xorl	%edx, %edx
	movq	160(%rbp), %rbx
	movq	168(%rbp), %rax
	movl	%r8d, %r10d
	subl	%ecx, %r10d
	movq	%rbx, 16(%rbp)
	addl	$1, %r10d
	cmpl	%ecx, %r8d
	movl	4(%rsi), %r8d
	movl	(%rsi), %ecx
	cmovl	%edx, %r10d
	movl	%r8d, %esi
	subl	%ecx, %esi
	leal	22(%r10), %edi
	movl	%r10d, %r13d
	addl	$1, %esi
	cmpl	%ecx, %r8d
	movl	4(%r14), %ecx
	movl	(%r14), %r8d
	cmovl	%edx, %esi
	movl	%edi, 56(%rbp)
	movl	%ecx, %ebx
	subl	%r8d, %ebx
	addl	%edi, %esi
	addl	$1, %ebx
	cmpl	%r8d, %ecx
	movl	4(%rax), %r8d
	movl	(%rax), %ecx
	cmovl	%edx, %ebx
	leal	12(%rsi), %r10d
	movl	%r8d, %eax
	movl	%r10d, 48(%rbp)
	subl	%ecx, %eax
	addl	%r10d, %ebx
	addl	$1, %eax
	cmpl	%ecx, %r8d
	leal	9(%rbx), %r14d
	cmovl	%edx, %eax
	movl	$1, %edx
	addl	%r14d, %eax
	movl	%eax, %eax
	movq	%rax, %rcx
	movq	%rax, 24(%rbp)
	movq	%rax, %rdi
	call	system__secondary_stack__ss_allocate
	movabsq	$8315161591500120096, %r8
	movq	%rax, %r12
	movq	%r8, (%rax)
	movl	$540680307, 7(%rax)
	movq	-24(%rbp), %rdx
	movl	%r13d, %r8d
	leaq	11(%rax), %rcx
	call	memcpy
	leal	12(%r13), %eax
	movabsq	$7307497714777137196, %r8
	movq	%r8, -1(%r12,%rax)
	movl	$540701541, 6(%r12,%rax)
	leal	23(%r13), %eax
	movl	$1, %r8d
	movl	%esi, %edx
	subq	%rax, %r8
	leaq	-1(%r12,%rax), %rcx
	addq	%rdx, %r8
	xorl	%edx, %edx
	cmpl	%esi, 56(%rbp)
	cmovge	%rdx, %r8
	movq	-16(%rbp), %rdx
	call	memcpy
	leal	1(%rsi), %eax
	movabsq	$7598805615502434348, %r11
	movq	%r11, -1(%r12,%rax)
	movl	$540700271, 7(%r12,%rax)
	leal	13(%rsi), %eax
	movl	$1, %r8d
	movl	%ebx, %edx
	movabsq	$4211833700432486444, %rsi
	subq	%rax, %r8
	leaq	-1(%r12,%rax), %rcx
	addq	%rdx, %r8
	xorl	%edx, %edx
	cmpl	%ebx, 48(%rbp)
	cmovge	%rdx, %r8
	movq	-32(%rbp), %rdx
	call	memcpy
	leal	1(%rbx), %eax
	movq	%rsi, -1(%r12,%rax)
	movb	$32, 7(%r12,%rax)
	movq	24(%rbp), %rax
	leal	10(%rbx), %edx
	leaq	-1(%r12,%rdx), %rcx
	subq	%rdx, %rax
	movq	16(%rbp), %rdx
	leaq	1(%rax), %r8
	xorl	%eax, %eax
	cmpl	%edi, %r14d
	cmovge	%rax, %r8
	call	memcpy
	leaq	424(%rbp), %rax
	leaq	160(%rbp), %rcx
	movl	$1, 424(%rbp)
	movl	%edi, 428(%rbp)
	movq	%r12, 160(%rbp)
	movq	%rax, 168(%rbp)
	call	ada__text_io__put_line__2
.LEHE125:
.L250:
	leaq	704(%rbp), %rcx
.LEHB126:
	call	system__secondary_stack__ss_release
.LEHE126:
.LEHB127:
	movq	64(%rbp), %rsp
	jmp	.L287
.L265:
	cmpl	$128, %r11d
	ja	.L270
	cmpl	$64, %r11d
	jb	.L271
	movl	%r11d, %r11d
	movdqu	16(%r15), %xmm6
	movdqu	(%r15), %xmm7
	movdqu	32(%r15), %xmm5
	movdqu	48(%r15), %xmm4
	leaq	(%r15,%r11), %rdx
	movdqu	-16(%rdx), %xmm3
	movdqu	-32(%rdx), %xmm2
	movdqu	-48(%rdx), %xmm1
	movdqu	-64(%rdx), %xmm0
	movups	%xmm7, 11(%r8)
	movups	%xmm6, 16(%rax)
	movups	%xmm5, 32(%rax)
	movups	%xmm4, 48(%rax)
	addq	%r11, %rax
	movups	%xmm3, -16(%rax)
	movups	%xmm2, -32(%rax)
	movups	%xmm1, -48(%rax)
	movups	%xmm0, -64(%rax)
	jmp	.L263
.L264:
	cmpl	$8, %r11d
	jnb	.L266
	cmpl	$4, %r11d
	jnb	.L267
	cmpl	$1, %r11d
	ja	.L268
	jb	.L263
	movzbl	(%r15), %eax
	movb	%al, 11(%r8)
	jmp	.L263
.L271:
	movl	%r11d, %r11d
	movdqu	(%r15), %xmm3
	movdqu	16(%r15), %xmm2
	leaq	(%r15,%r11), %rdx
	movdqu	-16(%rdx), %xmm1
	movdqu	-32(%rdx), %xmm0
	movups	%xmm3, 11(%r8)
	movups	%xmm2, 16(%rax)
	addq	%r11, %rax
	movups	%xmm1, -16(%rax)
	movups	%xmm0, -32(%rax)
	jmp	.L263
.L270:
	movl	%r11d, %r9d
	cmpq	%rax, %r15
	jb	.L272
	je	.L263
	movl	%r11d, %r11d
	leaq	(%r15,%r11), %r10
	movdqu	-64(%r10), %xmm0
	movdqu	-16(%r10), %xmm3
	movdqu	-32(%r10), %xmm2
	movdqu	-48(%r10), %xmm1
	movdqa	%xmm0, %xmm6
.L273:
	movdqu	(%rdx), %xmm7
	subl	$64, %r9d
	addq	$64, %rcx
	addq	$64, %rdx
	movdqu	-48(%rdx), %xmm0
	movdqu	-32(%rdx), %xmm5
	movdqu	-16(%rdx), %xmm4
	movups	%xmm7, -64(%rcx)
	movups	%xmm0, -48(%rcx)
	movups	%xmm5, -32(%rcx)
	movups	%xmm4, -16(%rcx)
	cmpl	$64, %r9d
	ja	.L273
	addq	%rax, %r11
	movups	%xmm3, -16(%r11)
	movups	%xmm2, -32(%r11)
	movups	%xmm1, -48(%r11)
	movups	%xmm6, -64(%r11)
	jmp	.L263
.L268:
	movl	%r11d, %r11d
	movzwl	(%r15), %edx
	movzwl	-2(%r15,%r11), %ecx
	movw	%dx, 11(%r8)
	movw	%cx, -2(%rax,%r11)
	jmp	.L263
.L272:
	movdqu	48(%r15), %xmm0
	movl	%r11d, %r11d
	movdqu	(%r15), %xmm3
	movdqu	16(%r15), %xmm2
	movdqu	32(%r15), %xmm1
	leaq	(%rax,%r11), %rcx
	leaq	(%r15,%r11), %rdx
	movdqa	%xmm0, %xmm6
.L274:
	movdqu	-32(%rdx), %xmm0
	movdqu	-48(%rdx), %xmm5
	subl	$64, %r9d
	subq	$64, %rcx
	movdqu	-64(%rdx), %xmm4
	movdqu	-16(%rdx), %xmm7
	subq	$64, %rdx
	movups	%xmm0, 32(%rcx)
	movups	%xmm7, 48(%rcx)
	movups	%xmm5, 16(%rcx)
	movups	%xmm4, (%rcx)
	cmpl	$64, %r9d
	ja	.L274
	movups	%xmm3, 11(%r8)
	movups	%xmm2, 16(%rax)
	movups	%xmm1, 32(%rax)
	movups	%xmm6, 48(%rax)
	jmp	.L263
.L267:
	movl	%r11d, %r11d
	movl	(%r15), %edx
	movl	-4(%r15,%r11), %ecx
	movl	%edx, 11(%r8)
	movl	%ecx, -4(%rax,%r11)
	jmp	.L263
.L266:
	movl	%r11d, %r11d
	movq	(%r15), %rdx
	movq	-8(%r15,%r11), %rcx
	movq	%rdx, 11(%r8)
	movq	%rcx, -8(%rax,%r11)
.LEHE127:
	jmp	.L263
.L223:
	subq	%rax, %rcx
.LEHB128:
	orb	$0, (%rcx,%rdx)
	subq	%rax, %rsp
	movdqa	.LC58(%rip), %xmm0
	movl	%edi, %r8d
	movq	%rsi, %rdx
	movabsq	$2819364917393651488, %rax
	leaq	72(%rsp), %rcx
	leaq	48(%rsp), %r13
	movq	%rax, 64(%rsp)
	movups	%xmm0, 48(%rsp)
	call	memcpy
	leal	25(%rdi), %eax
	movw	$11815, 47(%rsp,%rax)
	leaq	320(%rbp), %rsi
	movl	%r12d, 324(%rbp)
	movl	$1, 320(%rbp)
	movq	%rsi, %rdi
	call	ada__text_io__standard_error
	leaq	160(%rbp), %rdx
	movq	%rax, %rcx
	movq	%r13, 160(%rbp)
	movq	%rdi, 168(%rbp)
	call	ada__text_io__put_line
.LEHE128:
.LEHB129:
	movq	%r15, %rcx
.LEHE129:
	movq	%rbx, %rsp
.LEHB130:
	call	__gnat_free
	movq	0(%rbp), %rax
	testq	%rax, %rax
	je	.L224
	movq	%rax, %rcx
	call	__gnat_free
.L224:
	movdqa	32(%rbp), %xmm2
	leaq	128(%rbp), %rdx
	leaq	144(%rbp), %rcx
	movaps	%xmm2, 128(%rbp)
	call	bwg_file_io__free_bytes
.LEHE130:
	jmp	.L572
.L220:
	movq	1096(%rbp), %rax
	movq	%rsp, %rbx
.LEHB131:
	movl	256(%r15), %ecx
.LEHE131:
	cmpl	$255, %ecx
	jg	.L656
	movl	$44100, %r8d
	cqto
.LEHB132:
	idivq	%r8
.LEHE132:
	movq	%rax, %r13
	xorl	%eax, %eax
	testl	%ecx, %ecx
	cmovs	%eax, %ecx
	leal	11(%rcx), %r11d
	leaq	-12288(%rsp), %rcx
	leaq	15(%r11), %rax
	movq	%rcx, %r8
	movq	%r11, %r12
	shrq	$4, %rax
	salq	$4, %rax
	movq	%rax, %rdx
	andq	$-4096, %rdx
	subq	%rdx, %r8
.L226:
	cmpq	%r8, %rcx
	je	.L227
	subq	$4096, %rcx
.LEHB133:
	orb	$0, (%rcx)
.LEHE133:
	jmp	.L226
.L618:
	movl	$232, %edx
	leaq	.LC36(%rip), %rcx
.LEHB134:
	call	__gnat_rcheck_CE_Invalid_Data
.LEHE134:
.L619:
	movl	$238, %edx
	leaq	.LC36(%rip), %rcx
.LEHB135:
	call	__gnat_rcheck_CE_Range_Check
.LEHE135:
.L616:
	movl	$218, %edx
	leaq	.LC36(%rip), %rcx
.LEHB136:
	call	__gnat_rcheck_CE_Invalid_Data
.LEHE136:
.L621:
	movl	$243, %edx
	leaq	.LC36(%rip), %rcx
.LEHB137:
	call	__gnat_rcheck_CE_Invalid_Data
.LEHE137:
.L259:
	subq	%rax, %rcx
.LEHB138:
	orb	$0, (%rcx,%rdx)
	subq	%rax, %rsp
	movdqa	.LC58(%rip), %xmm0
	movl	%edi, %r8d
	movq	%rsi, %rdx
	movabsq	$2819364917393651488, %rax
	leaq	72(%rsp), %rcx
	leaq	48(%rsp), %r13
	movq	%rax, 64(%rsp)
	movups	%xmm0, 48(%rsp)
	call	memcpy
	leal	25(%rdi), %eax
	movw	$11815, 47(%rsp,%rax)
	leaq	576(%rbp), %rsi
	movl	%r12d, 580(%rbp)
	movl	$1, 576(%rbp)
	movq	%rsi, %rdi
	call	ada__text_io__standard_error
	leaq	160(%rbp), %rdx
	movq	%rax, %rcx
	movq	%r13, 160(%rbp)
	movq	%rdi, 168(%rbp)
	call	ada__text_io__put_line
.LEHE138:
.LEHB139:
	movq	%r15, %rcx
.LEHE139:
	movq	%rbx, %rsp
.LEHB140:
	call	__gnat_free
	movq	0(%rbp), %rcx
	call	__gnat_free
	movdqa	32(%rbp), %xmm7
	leaq	128(%rbp), %rdx
	leaq	144(%rbp), %rcx
	movaps	%xmm7, 128(%rbp)
	call	bwg_file_io__free_bytes
.LEHE140:
	jmp	.L572
.L303:
	movl	$369, %edx
	leaq	.LC36(%rip), %rcx
.LEHB141:
	call	__gnat_rcheck_CE_Access_Check
.L628:
	movl	$366, %edx
	leaq	.LC36(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
.LEHE141:
.L199:
	subq	%rax, %r8
.LEHB142:
	orb	$0, (%r8,%rdx)
.LEHE142:
	subq	%rax, %rsp
	movq	%rcx, %rdx
	movq	%rbx, %r8
	leaq	51(%rsp), %rdi
	movq	%rdi, %rax
	andq	$-4, %rdi
	shrq	$2, %rax
	leaq	8(%rdi), %rsi
	movl	%r13d, 0(,%rax,4)
	movq	%rsi, %rcx
	movl	%r12d, 4(,%rax,4)
	call	memcpy
	jmp	.L188
.L625:
	movq	-16(%rbp), %rdx
	movl	%r14d, %r8d
	call	memcpy
	movq	%rax, %rcx
	jmp	.L197
.L412:
	xorl	%r14d, %r14d
	movl	$1, %r13d
	jmp	.L196
.L643:
	movl	$47, %edx
	leaq	.LC36(%rip), %rcx
.LEHB143:
	call	__gnat_rcheck_CE_Range_Check
.L644:
	movl	$50, %edx
	leaq	.LC36(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.LEHE143:
.L641:
	movq	64(%rbp), %rdx
	movl	%r14d, %r8d
	call	memcpy
	movq	%rax, %rcx
	jmp	.L297
.L435:
	xorl	%r14d, %r14d
	movl	$1, %r13d
	jmp	.L296
.L615:
	movl	$210, %edx
	leaq	.LC36(%rip), %rcx
.LEHB144:
	call	__gnat_rcheck_CE_Invalid_Data
.LEHE144:
.L159:
	movl	$235, %edx
	leaq	.LC36(%rip), %rcx
.LEHB145:
	call	__gnat_rcheck_CE_Access_Check
.LEHE145:
.L227:
	subq	%rax, %rdx
.LEHB146:
	orb	$0, (%rdx,%rcx)
.LEHE146:
	subq	%rax, %rsp
	subq	$11, %r11
	movq	%r15, %rdx
	movabsq	$7310593875233369923, %rax
	movq	%rax, 48(%rsp)
	leaq	59(%rsp), %rax
	leaq	48(%rsp), %r8
	movl	$540697701, 55(%rsp)
	movq	%rax, %rcx
	cmpl	$16, %r11d
	jb	.L229
	cmpl	$32, %r11d
	ja	.L230
	movl	%r11d, %r11d
.LEHB147:
	movdqu	(%r15), %xmm1
	movdqu	-16(%r15,%r11), %xmm0
	movups	%xmm1, 59(%rsp)
	movups	%xmm0, -16(%rax,%r11)
.LEHE147:
.L228:
	leaq	328(%rbp), %rax
	leaq	160(%rbp), %rcx
	movl	$1, 328(%rbp)
	movl	%r12d, 332(%rbp)
	movq	%r8, 160(%rbp)
	movq	%rax, 168(%rbp)
.LEHB148:
	call	ada__text_io__put_line__2
.LEHE148:
.LEHB149:
.LEHE149:
	movl	4(%rdi), %edx
	movl	(%rdi), %eax
	movq	%rbx, %rsp
	movl	%edx, %edi
	subl	%eax, %edi
	addl	$1, %edi
	cmpl	%eax, %edx
	movl	$0, %eax
	cmovl	%eax, %edi
	leaq	-12288(%rsp), %rdx
	movq	%rdx, %r9
	leal	11(%rdi), %r8d
	leaq	15(%r8), %rax
	movq	%r8, %rdi
	shrq	$4, %rax
	salq	$4, %rax
	movq	%rax, %rcx
	andq	$-4096, %rcx
	subq	%rcx, %r9
.L241:
	cmpq	%r9, %rdx
	je	.L242
	subq	$4096, %rdx
.LEHB150:
	orb	$0, (%rdx)
.LEHE150:
	jmp	.L241
.L656:
	movl	$313, %edx
	leaq	.LC36(%rip), %rcx
.LEHB151:
	call	__gnat_rcheck_CE_Range_Check
.LEHE151:
.L242:
	subq	%rax, %rcx
.LEHB152:
	orb	$0, (%rcx,%rdx)
	subq	%rax, %rsp
	subq	$11, %r8
	movq	%rsi, %rdx
	movabsq	$8391737126161424416, %rax
	movq	%rax, 48(%rsp)
	leaq	59(%rsp), %rcx
	leaq	48(%rsp), %r12
	movl	$540680308, 55(%rsp)
	call	memcpy
	leaq	336(%rbp), %rax
	leaq	160(%rbp), %rcx
	movl	$1, 336(%rbp)
	movl	%edi, 340(%rbp)
	movq	%r12, 160(%rbp)
	movq	%rax, 168(%rbp)
	call	ada__text_io__put_line__2
.LEHE152:
	leaq	.LC5(%rip), %rdx
.LEHB153:
	leaq	544(%rbp), %rsi
.LEHE153:
	movq	%r13, %rcx
	movq	%rbx, %rsp
	movq	%rdx, 168(%rbp)
	leaq	160(%rbp), %rdx
	movq	%rsi, 160(%rbp)
.LEHB154:
	call	system__img_lli__impl__image_integer
	leaq	.LC5(%rip), %rdx
	movq	1096(%rbp), %rcx
	leaq	576(%rbp), %rbx
	movl	%eax, 56(%rbp)
	movq	%rdx, 168(%rbp)
	leaq	160(%rbp), %rdx
	movq	%rbx, 160(%rbp)
	call	system__img_lli__impl__image_integer
	movl	%eax, 48(%rbp)
	cmpb	$0, 1112(%rbp)
	je	.L418
	leaq	.LC3(%rip), %rdx
	movl	1116(%rbp), %ecx
	leaq	528(%rbp), %rdi
	movq	%rdx, 168(%rbp)
	leaq	160(%rbp), %rdx
	movq	%rdi, 160(%rbp)
	call	system__img_int__impl__image_integer
	movl	%eax, 348(%rbp)
	movl	$2, %r8d
	leaq	344(%rbp), %rax
	leaq	160(%rbp), %rcx
	movq	%rax, 120(%rbp)
	leaq	112(%rbp), %rax
	movq	%rax, %rdx
	movq	%rdi, 112(%rbp)
	movl	$1, 344(%rbp)
	movq	%rax, -32(%rbp)
	call	ada__strings__fixed__trim
	movq	168(%rbp), %rax
	movl	$0, %edi
	movq	160(%rbp), %r14
	movl	4(%rax), %ecx
	movl	(%rax), %edx
	movl	%ecx, %eax
	subl	%edx, %eax
	addl	$1, %eax
	cmpl	%edx, %ecx
	movl	$1, %edx
	cmovge	%eax, %edi
	leal	16(%rdi), %ecx
	movq	%rcx, %r13
	call	system__secondary_stack__ss_allocate
	movq	%rax, %r12
	movabsq	$7234312004413104172, %rax
	movq	%rax, (%r12)
	movabsq	$2336646318805509221, %rax
	movq	%rax, 6(%r12)
	leaq	14(%r12), %rcx
	movl	%edi, %r8d
	movq	%r14, %rdx
	call	memcpy
	leal	15(%rdi), %eax
	movw	$29472, -1(%r12,%rax)
	movl	%r13d, 356(%rbp)
	leaq	352(%rbp), %rdi
	movl	$1, 352(%rbp)
.L243:
	movl	56(%rbp), %eax
	movq	-32(%rbp), %r14
	movq	%rsi, 112(%rbp)
	movl	$2, %r8d
	leaq	160(%rbp), %rcx
	movl	$1, 360(%rbp)
	movl	%eax, 364(%rbp)
	movq	%r14, %rdx
	leaq	360(%rbp), %rax
	movq	%rax, 120(%rbp)
	call	ada__strings__fixed__trim
	movl	48(%rbp), %ecx
	movl	$2, %r8d
	movq	%r14, %rdx
	movq	%rbx, 112(%rbp)
	movq	160(%rbp), %rax
	movq	168(%rbp), %rsi
	movl	$1, 368(%rbp)
	movl	%ecx, 372(%rbp)
	leaq	160(%rbp), %rcx
	movq	%rax, -16(%rbp)
	leaq	368(%rbp), %rax
	movq	%rax, 120(%rbp)
	call	ada__strings__fixed__trim
	movl	4(%rsi), %r8d
	movl	(%rsi), %ecx
	xorl	%edx, %edx
	movq	168(%rbp), %rax
	movq	160(%rbp), %rbx
	movl	%r8d, %r10d
	subl	%ecx, %r10d
	movq	%rbx, 16(%rbp)
	addl	$1, %r10d
	cmpl	%ecx, %r8d
	movl	4(%rax), %r8d
	movl	(%rax), %ecx
	cmovl	%edx, %r10d
	movl	%r8d, %eax
	subl	%ecx, %eax
	leal	44(%r10), %esi
	movl	%r10d, -24(%rbp)
	addl	$1, %eax
	cmpl	%ecx, %r8d
	movl	4(%rdi), %r8d
	movl	(%rdi), %ecx
	cmovl	%edx, %eax
	movl	%esi, 56(%rbp)
	leal	(%rax,%rsi), %ebx
	movl	%r8d, %eax
	subl	%ecx, %eax
	leal	8(%rbx), %r11d
	addl	$1, %eax
	cmpl	%ecx, %r8d
	movl	%r11d, 48(%rbp)
	cmovl	%edx, %eax
	movl	$1, %edx
	addl	%r11d, %eax
	movl	%eax, %eax
	movq	%rax, %rcx
	movq	%rax, 24(%rbp)
	movq	%rax, %r13
	call	system__secondary_stack__ss_allocate
	movq	%rax, %r14
	movl	36+.LC49(%rip), %eax
	leaq	.LC49(%rip), %rsi
	movl	%eax, 36(%r14)
	movl	$9, %ecx
	movq	%r14, %rdi
	rep movsl
	movl	-24(%rbp), %r8d
	movq	-16(%rbp), %rdx
	leaq	40(%r14), %rcx
	call	memcpy
	movl	-24(%rbp), %r10d
	leal	41(%r10), %eax
	movl	$673215264, -1(%r14,%rax)
	leal	45(%r10), %eax
	movl	$1, %r8d
	movl	%ebx, %edx
	movabsq	$2986842498337498656, %rdi
	subq	%rax, %r8
	leaq	-1(%r14,%rax), %rcx
	addq	%rdx, %r8
	xorl	%edx, %edx
	cmpl	%ebx, 56(%rbp)
	cmovge	%rdx, %r8
	movq	16(%rbp), %rdx
	call	memcpy
	leal	1(%rbx), %eax
	movq	%rdi, -1(%r14,%rax)
	movq	24(%rbp), %rax
	leal	9(%rbx), %edx
	leaq	-1(%r14,%rdx), %rcx
	subq	%rdx, %rax
	movq	%r12, %rdx
	leaq	1(%rax), %r8
	xorl	%eax, %eax
	cmpl	%r13d, 48(%rbp)
	cmovge	%rax, %r8
	call	memcpy
	leaq	376(%rbp), %rax
	leaq	160(%rbp), %rcx
	movl	$1, 376(%rbp)
	movl	%r13d, 380(%rbp)
	movq	%r14, 160(%rbp)
	movq	%rax, 168(%rbp)
	call	ada__text_io__put_line__2
.LEHE154:
	jmp	.L250
.L230:
	cmpl	$128, %r11d
	ja	.L235
	cmpl	$64, %r11d
	jb	.L236
	movl	%r11d, %r11d
.LEHB155:
	movdqu	16(%r15), %xmm6
	movdqu	(%r15), %xmm7
	movdqu	32(%r15), %xmm5
	movdqu	48(%r15), %xmm4
	leaq	(%r15,%r11), %rdx
	movdqu	-16(%rdx), %xmm3
	movdqu	-32(%rdx), %xmm2
	movdqu	-48(%rdx), %xmm1
	movdqu	-64(%rdx), %xmm0
	movups	%xmm7, 11(%r8)
	movups	%xmm6, 16(%rax)
	movups	%xmm5, 32(%rax)
	movups	%xmm4, 48(%rax)
	addq	%r11, %rax
	movups	%xmm3, -16(%rax)
	movups	%xmm2, -32(%rax)
	movups	%xmm1, -48(%rax)
	movups	%xmm0, -64(%rax)
	jmp	.L228
.L229:
	cmpl	$8, %r11d
	jnb	.L231
	cmpl	$4, %r11d
	jnb	.L232
	cmpl	$1, %r11d
	ja	.L233
	jb	.L228
	movzbl	(%r15), %eax
	movb	%al, 11(%r8)
	jmp	.L228
.L418:
	leaq	112(%rbp), %rax
	leaq	.LC6(%rip), %rdi
	movq	%rax, -32(%rbp)
	leaq	.LC25(%rip), %r12
	jmp	.L243
.L233:
	movl	%r11d, %r11d
	movzwl	(%r15), %edx
	movzwl	-2(%r15,%r11), %ecx
	movw	%dx, 11(%r8)
	movw	%cx, -2(%rax,%r11)
	jmp	.L228
.L232:
	movl	%r11d, %r11d
	movl	(%r15), %edx
	movl	-4(%r15,%r11), %ecx
	movl	%edx, 11(%r8)
	movl	%ecx, -4(%rax,%r11)
	jmp	.L228
.L231:
	movl	%r11d, %r11d
	movq	(%r15), %rdx
	movq	-8(%r15,%r11), %rcx
	movq	%rdx, 11(%r8)
	movq	%rcx, -8(%rax,%r11)
	jmp	.L228
.L236:
	movl	%r11d, %r11d
	movdqu	(%r15), %xmm3
	movdqu	16(%r15), %xmm2
	leaq	(%r15,%r11), %rdx
	movdqu	-16(%rdx), %xmm1
	movdqu	-32(%rdx), %xmm0
	movups	%xmm3, 11(%r8)
	movups	%xmm2, 16(%rax)
	addq	%r11, %rax
	movups	%xmm1, -16(%rax)
	movups	%xmm0, -32(%rax)
	jmp	.L228
.L235:
	movl	%r11d, %r9d
	cmpq	%rax, %r15
	jb	.L237
	je	.L228
	movl	%r11d, %r11d
	leaq	(%r15,%r11), %r10
	movdqu	-64(%r10), %xmm0
	movdqu	-16(%r10), %xmm3
	movdqu	-32(%r10), %xmm2
	movdqu	-48(%r10), %xmm1
	movdqa	%xmm0, %xmm6
.L238:
	movdqu	(%rdx), %xmm7
	subl	$64, %r9d
	addq	$64, %rcx
	addq	$64, %rdx
	movdqu	-48(%rdx), %xmm0
	movdqu	-32(%rdx), %xmm5
	movdqu	-16(%rdx), %xmm4
	movups	%xmm7, -64(%rcx)
	movups	%xmm0, -48(%rcx)
	movups	%xmm5, -32(%rcx)
	movups	%xmm4, -16(%rcx)
	cmpl	$64, %r9d
	ja	.L238
	addq	%rax, %r11
	movups	%xmm3, -16(%r11)
	movups	%xmm2, -32(%r11)
	movups	%xmm1, -48(%r11)
	movups	%xmm6, -64(%r11)
	jmp	.L228
.L237:
	movdqu	48(%r15), %xmm0
	movl	%r11d, %r11d
	movdqu	(%r15), %xmm3
	movdqu	16(%r15), %xmm2
	movdqu	32(%r15), %xmm1
	leaq	(%rax,%r11), %rcx
	leaq	(%r15,%r11), %rdx
	movdqa	%xmm0, %xmm6
.L239:
	movdqu	-32(%rdx), %xmm0
	movdqu	-48(%rdx), %xmm5
	subl	$64, %r9d
	subq	$64, %rcx
	movdqu	-64(%rdx), %xmm4
	movdqu	-16(%rdx), %xmm7
	subq	$64, %rdx
	movups	%xmm0, 32(%rcx)
	movups	%xmm7, 48(%rcx)
	movups	%xmm5, 16(%rcx)
	movups	%xmm4, (%rcx)
	cmpl	$64, %r9d
	ja	.L239
	movups	%xmm3, 11(%r8)
	movups	%xmm2, 16(%rax)
	movups	%xmm1, 32(%rax)
	movups	%xmm6, 48(%rax)
.LEHE155:
	jmp	.L228
.L474:
	movq	%rax, %rsi
	movq	%rdx, %rbx
	jmp	.L368
.L482:
	jmp	.L377
.L553:
	jmp	.L554
.L549:
	jmp	.L186
.L545:
	jmp	.L546
.L490:
	movq	%rax, %rsi
	movq	%rdx, %rbx
	jmp	.L185
.L479:
	jmp	.L377
.L468:
	jmp	.L361
.L467:
	jmp	.L360
.L471:
	jmp	.L366
.L547:
	jmp	.L548
.L480:
	jmp	.L377
.L487:
	movq	%rax, %rsi
	movq	%rdx, %rbx
	jmp	.L379
.L488:
	movq	%rax, %rsi
	movq	%rdx, %rbx
	jmp	.L381
.L481:
	jmp	.L377
.L483:
	jmp	.L377
.L555:
	jmp	.L556
.L476:
	jmp	.L377
.L551:
	jmp	.L552
.L477:
	jmp	.L377
.L484:
	jmp	.L377
.L478:
	jmp	.L377
.L473:
	movq	%rax, %rsi
	movq	%rdx, %rbx
	jmp	.L367
.L472:
	jmp	.L366
.L470:
	jmp	.L363
.L465:
	movq	%rax, %rdi
	jmp	.L356
.L543:
	jmp	.L544
.L463:
	movq	%rax, %rdi
	jmp	.L351
	.seh_handler	__gnat_personality_seh0, @unwind, @except
	.seh_handlerdata
	.align 4
.LLSDA1:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATT1-.LLSDATTD1
.LLSDATTD1:
	.byte	0x1
	.uleb128 .LLSDACSE1-.LLSDACSB1
.LLSDACSB1:
	.uleb128 .LEHB0-.LFB1
	.uleb128 .LEHE0-.LEHB0
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB1-.LFB1
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L543-.LFB1
	.uleb128 0x1
	.uleb128 .LEHB2-.LFB1
	.uleb128 .LEHE2-.LEHB2
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB3-.LFB1
	.uleb128 .LEHE3-.LEHB3
	.uleb128 .L543-.LFB1
	.uleb128 0x1
	.uleb128 .LEHB4-.LFB1
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L545-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB5-.LFB1
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L543-.LFB1
	.uleb128 0x1
	.uleb128 .LEHB6-.LFB1
	.uleb128 .LEHE6-.LEHB6
	.uleb128 .L545-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB7-.LFB1
	.uleb128 .LEHE7-.LEHB7
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB8-.LFB1
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L545-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB9-.LFB1
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L465-.LFB1
	.uleb128 0x5
	.uleb128 .LEHB10-.LFB1
	.uleb128 .LEHE10-.LEHB10
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB11-.LFB1
	.uleb128 .LEHE11-.LEHB11
	.uleb128 .L545-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB12-.LFB1
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L463-.LFB1
	.uleb128 0x7
	.uleb128 .LEHB13-.LFB1
	.uleb128 .LEHE13-.LEHB13
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB14-.LFB1
	.uleb128 .LEHE14-.LEHB14
	.uleb128 .L545-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB15-.LFB1
	.uleb128 .LEHE15-.LEHB15
	.uleb128 .L543-.LFB1
	.uleb128 0x1
	.uleb128 .LEHB16-.LFB1
	.uleb128 .LEHE16-.LEHB16
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB17-.LFB1
	.uleb128 .LEHE17-.LEHB17
	.uleb128 .L547-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB18-.LFB1
	.uleb128 .LEHE18-.LEHB18
	.uleb128 .L471-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB19-.LFB1
	.uleb128 .LEHE19-.LEHB19
	.uleb128 .L543-.LFB1
	.uleb128 0x1
	.uleb128 .LEHB20-.LFB1
	.uleb128 .LEHE20-.LEHB20
	.uleb128 .L470-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB21-.LFB1
	.uleb128 .LEHE21-.LEHB21
	.uleb128 .L543-.LFB1
	.uleb128 0x1
	.uleb128 .LEHB22-.LFB1
	.uleb128 .LEHE22-.LEHB22
	.uleb128 .L467-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB23-.LFB1
	.uleb128 .LEHE23-.LEHB23
	.uleb128 .L468-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB24-.LFB1
	.uleb128 .LEHE24-.LEHB24
	.uleb128 .L471-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB25-.LFB1
	.uleb128 .LEHE25-.LEHB25
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB26-.LFB1
	.uleb128 .LEHE26-.LEHB26
	.uleb128 .L471-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB27-.LFB1
	.uleb128 .LEHE27-.LEHB27
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB28-.LFB1
	.uleb128 .LEHE28-.LEHB28
	.uleb128 .L547-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB29-.LFB1
	.uleb128 .LEHE29-.LEHB29
	.uleb128 .L543-.LFB1
	.uleb128 0x1
	.uleb128 .LEHB30-.LFB1
	.uleb128 .LEHE30-.LEHB30
	.uleb128 .L467-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB31-.LFB1
	.uleb128 .LEHE31-.LEHB31
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB32-.LFB1
	.uleb128 .LEHE32-.LEHB32
	.uleb128 .L545-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB33-.LFB1
	.uleb128 .LEHE33-.LEHB33
	.uleb128 .L468-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB34-.LFB1
	.uleb128 .LEHE34-.LEHB34
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB35-.LFB1
	.uleb128 .LEHE35-.LEHB35
	.uleb128 .L545-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB36-.LFB1
	.uleb128 .LEHE36-.LEHB36
	.uleb128 .L470-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB37-.LFB1
	.uleb128 .LEHE37-.LEHB37
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB38-.LFB1
	.uleb128 .LEHE38-.LEHB38
	.uleb128 .L547-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB39-.LFB1
	.uleb128 .LEHE39-.LEHB39
	.uleb128 .L472-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB40-.LFB1
	.uleb128 .LEHE40-.LEHB40
	.uleb128 .L545-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB41-.LFB1
	.uleb128 .LEHE41-.LEHB41
	.uleb128 .L547-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB42-.LFB1
	.uleb128 .LEHE42-.LEHB42
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB43-.LFB1
	.uleb128 .LEHE43-.LEHB43
	.uleb128 .L547-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB44-.LFB1
	.uleb128 .LEHE44-.LEHB44
	.uleb128 .L473-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB45-.LFB1
	.uleb128 .LEHE45-.LEHB45
	.uleb128 .L547-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB46-.LFB1
	.uleb128 .LEHE46-.LEHB46
	.uleb128 .L474-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB47-.LFB1
	.uleb128 .LEHE47-.LEHB47
	.uleb128 .L547-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB48-.LFB1
	.uleb128 .LEHE48-.LEHB48
	.uleb128 .L545-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB49-.LFB1
	.uleb128 .LEHE49-.LEHB49
	.uleb128 .L472-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB50-.LFB1
	.uleb128 .LEHE50-.LEHB50
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB51-.LFB1
	.uleb128 .LEHE51-.LEHB51
	.uleb128 .L472-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB52-.LFB1
	.uleb128 .LEHE52-.LEHB52
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB53-.LFB1
	.uleb128 .LEHE53-.LEHB53
	.uleb128 .L547-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB54-.LFB1
	.uleb128 .LEHE54-.LEHB54
	.uleb128 .L543-.LFB1
	.uleb128 0x1
	.uleb128 .LEHB55-.LFB1
	.uleb128 .LEHE55-.LEHB55
	.uleb128 .L545-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB56-.LFB1
	.uleb128 .LEHE56-.LEHB56
	.uleb128 .L547-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB57-.LFB1
	.uleb128 .LEHE57-.LEHB57
	.uleb128 .L553-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB58-.LFB1
	.uleb128 .LEHE58-.LEHB58
	.uleb128 .L549-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB59-.LFB1
	.uleb128 .LEHE59-.LEHB59
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB60-.LFB1
	.uleb128 .LEHE60-.LEHB60
	.uleb128 .L553-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB61-.LFB1
	.uleb128 .LEHE61-.LEHB61
	.uleb128 .L487-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB62-.LFB1
	.uleb128 .LEHE62-.LEHB62
	.uleb128 .L553-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB63-.LFB1
	.uleb128 .LEHE63-.LEHB63
	.uleb128 .L488-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB64-.LFB1
	.uleb128 .LEHE64-.LEHB64
	.uleb128 .L553-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB65-.LFB1
	.uleb128 .LEHE65-.LEHB65
	.uleb128 .L487-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB66-.LFB1
	.uleb128 .LEHE66-.LEHB66
	.uleb128 .L553-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB67-.LFB1
	.uleb128 .LEHE67-.LEHB67
	.uleb128 .L555-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB68-.LFB1
	.uleb128 .LEHE68-.LEHB68
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB69-.LFB1
	.uleb128 .LEHE69-.LEHB69
	.uleb128 .L547-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB70-.LFB1
	.uleb128 .LEHE70-.LEHB70
	.uleb128 .L543-.LFB1
	.uleb128 0x1
	.uleb128 .LEHB71-.LFB1
	.uleb128 .LEHE71-.LEHB71
	.uleb128 .L487-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB72-.LFB1
	.uleb128 .LEHE72-.LEHB72
	.uleb128 .L553-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB73-.LFB1
	.uleb128 .LEHE73-.LEHB73
	.uleb128 .L549-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB74-.LFB1
	.uleb128 .LEHE74-.LEHB74
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB75-.LFB1
	.uleb128 .LEHE75-.LEHB75
	.uleb128 .L549-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB76-.LFB1
	.uleb128 .LEHE76-.LEHB76
	.uleb128 .L490-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB77-.LFB1
	.uleb128 .LEHE77-.LEHB77
	.uleb128 .L549-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB78-.LFB1
	.uleb128 .LEHE78-.LEHB78
	.uleb128 .L476-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB79-.LFB1
	.uleb128 .LEHE79-.LEHB79
	.uleb128 .L549-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB80-.LFB1
	.uleb128 .LEHE80-.LEHB80
	.uleb128 .L551-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB81-.LFB1
	.uleb128 .LEHE81-.LEHB81
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB82-.LFB1
	.uleb128 .LEHE82-.LEHB82
	.uleb128 .L549-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB83-.LFB1
	.uleb128 .LEHE83-.LEHB83
	.uleb128 .L481-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB84-.LFB1
	.uleb128 .LEHE84-.LEHB84
	.uleb128 .L549-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB85-.LFB1
	.uleb128 .LEHE85-.LEHB85
	.uleb128 .L481-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB86-.LFB1
	.uleb128 .LEHE86-.LEHB86
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB87-.LFB1
	.uleb128 .LEHE87-.LEHB87
	.uleb128 .L481-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB88-.LFB1
	.uleb128 .LEHE88-.LEHB88
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB89-.LFB1
	.uleb128 .LEHE89-.LEHB89
	.uleb128 .L549-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB90-.LFB1
	.uleb128 .LEHE90-.LEHB90
	.uleb128 .L481-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB91-.LFB1
	.uleb128 .LEHE91-.LEHB91
	.uleb128 .L549-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB92-.LFB1
	.uleb128 .LEHE92-.LEHB92
	.uleb128 .L483-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB93-.LFB1
	.uleb128 .LEHE93-.LEHB93
	.uleb128 .L549-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB94-.LFB1
	.uleb128 .LEHE94-.LEHB94
	.uleb128 .L477-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB95-.LFB1
	.uleb128 .LEHE95-.LEHB95
	.uleb128 .L483-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB96-.LFB1
	.uleb128 .LEHE96-.LEHB96
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB97-.LFB1
	.uleb128 .LEHE97-.LEHB97
	.uleb128 .L483-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB98-.LFB1
	.uleb128 .LEHE98-.LEHB98
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB99-.LFB1
	.uleb128 .LEHE99-.LEHB99
	.uleb128 .L484-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB100-.LFB1
	.uleb128 .LEHE100-.LEHB100
	.uleb128 .L483-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB101-.LFB1
	.uleb128 .LEHE101-.LEHB101
	.uleb128 .L482-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB102-.LFB1
	.uleb128 .LEHE102-.LEHB102
	.uleb128 .L547-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB103-.LFB1
	.uleb128 .LEHE103-.LEHB103
	.uleb128 .L487-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB104-.LFB1
	.uleb128 .LEHE104-.LEHB104
	.uleb128 .L553-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB105-.LFB1
	.uleb128 .LEHE105-.LEHB105
	.uleb128 .L487-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB106-.LFB1
	.uleb128 .LEHE106-.LEHB106
	.uleb128 .L488-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB107-.LFB1
	.uleb128 .LEHE107-.LEHB107
	.uleb128 .L487-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB108-.LFB1
	.uleb128 .LEHE108-.LEHB108
	.uleb128 .L547-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB109-.LFB1
	.uleb128 .LEHE109-.LEHB109
	.uleb128 .L553-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB110-.LFB1
	.uleb128 .LEHE110-.LEHB110
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB111-.LFB1
	.uleb128 .LEHE111-.LEHB111
	.uleb128 .L476-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB112-.LFB1
	.uleb128 .LEHE112-.LEHB112
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB113-.LFB1
	.uleb128 .LEHE113-.LEHB113
	.uleb128 .L476-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB114-.LFB1
	.uleb128 .LEHE114-.LEHB114
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB115-.LFB1
	.uleb128 .LEHE115-.LEHB115
	.uleb128 .L549-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB116-.LFB1
	.uleb128 .LEHE116-.LEHB116
	.uleb128 .L476-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB117-.LFB1
	.uleb128 .LEHE117-.LEHB117
	.uleb128 .L477-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB118-.LFB1
	.uleb128 .LEHE118-.LEHB118
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB119-.LFB1
	.uleb128 .LEHE119-.LEHB119
	.uleb128 .L477-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB120-.LFB1
	.uleb128 .LEHE120-.LEHB120
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB121-.LFB1
	.uleb128 .LEHE121-.LEHB121
	.uleb128 .L477-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB122-.LFB1
	.uleb128 .LEHE122-.LEHB122
	.uleb128 .L478-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB123-.LFB1
	.uleb128 .LEHE123-.LEHB123
	.uleb128 .L484-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB124-.LFB1
	.uleb128 .LEHE124-.LEHB124
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB125-.LFB1
	.uleb128 .LEHE125-.LEHB125
	.uleb128 .L549-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB126-.LFB1
	.uleb128 .LEHE126-.LEHB126
	.uleb128 .L551-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB127-.LFB1
	.uleb128 .LEHE127-.LEHB127
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB128-.LFB1
	.uleb128 .LEHE128-.LEHB128
	.uleb128 .L478-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB129-.LFB1
	.uleb128 .LEHE129-.LEHB129
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB130-.LFB1
	.uleb128 .LEHE130-.LEHB130
	.uleb128 .L549-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB131-.LFB1
	.uleb128 .LEHE131-.LEHB131
	.uleb128 .L479-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB132-.LFB1
	.uleb128 .LEHE132-.LEHB132
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB133-.LFB1
	.uleb128 .LEHE133-.LEHB133
	.uleb128 .L479-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB134-.LFB1
	.uleb128 .LEHE134-.LEHB134
	.uleb128 .L547-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB135-.LFB1
	.uleb128 .LEHE135-.LEHB135
	.uleb128 .L473-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB136-.LFB1
	.uleb128 .LEHE136-.LEHB136
	.uleb128 .L472-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB137-.LFB1
	.uleb128 .LEHE137-.LEHB137
	.uleb128 .L474-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB138-.LFB1
	.uleb128 .LEHE138-.LEHB138
	.uleb128 .L482-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB139-.LFB1
	.uleb128 .LEHE139-.LEHB139
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB140-.LFB1
	.uleb128 .LEHE140-.LEHB140
	.uleb128 .L549-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB141-.LFB1
	.uleb128 .LEHE141-.LEHB141
	.uleb128 .L553-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB142-.LFB1
	.uleb128 .LEHE142-.LEHB142
	.uleb128 .L549-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB143-.LFB1
	.uleb128 .LEHE143-.LEHB143
	.uleb128 .L490-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB144-.LFB1
	.uleb128 .LEHE144-.LEHB144
	.uleb128 .L471-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB145-.LFB1
	.uleb128 .LEHE145-.LEHB145
	.uleb128 .L547-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB146-.LFB1
	.uleb128 .LEHE146-.LEHB146
	.uleb128 .L479-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB147-.LFB1
	.uleb128 .LEHE147-.LEHB147
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB148-.LFB1
	.uleb128 .LEHE148-.LEHB148
	.uleb128 .L479-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB149-.LFB1
	.uleb128 .LEHE149-.LEHB149
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB150-.LFB1
	.uleb128 .LEHE150-.LEHB150
	.uleb128 .L480-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB151-.LFB1
	.uleb128 .LEHE151-.LEHB151
	.uleb128 .L479-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB152-.LFB1
	.uleb128 .LEHE152-.LEHB152
	.uleb128 .L480-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB153-.LFB1
	.uleb128 .LEHE153-.LEHB153
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB154-.LFB1
	.uleb128 .LEHE154-.LEHB154
	.uleb128 .L549-.LFB1
	.uleb128 0x3
	.uleb128 .LEHB155-.LFB1
	.uleb128 .LEHE155-.LEHB155
	.uleb128 0
	.uleb128 0
.LLSDACSE1:
	.byte	0x1
	.byte	0
	.byte	0
	.byte	0x7d
	.byte	0x3
	.byte	0x7d
	.byte	0x2
	.byte	0x7b
	.align 4
	.long	.LDFCM0-.
	.long	.LDFCM0-.
	.long	.LDFCM1-.
.LLSDATT1:
	.section	.text.startup,"x"
	.seh_endproc
	.section	.text.unlikely,"x"
	.def	_ada_main.cold;	.scl	3;	.type	32;	.endef
	.seh_proc	_ada_main.cold
	.seh_stackalloc	70776
	.seh_savereg	%rbx, 70712
	.seh_savereg	%rsi, 70720
	.seh_savereg	%rdi, 70728
	.seh_savereg	%rbp, 70768
	.seh_savexmm	%xmm6, 70672
	.seh_savexmm	%xmm7, 70688
	.seh_savereg	%r12, 70736
	.seh_savereg	%r13, 70744
	.seh_savereg	%r14, 70752
	.seh_savereg	%r15, 70760
	.seh_setframe	%rbp, 128
	.seh_endprologue
_ada_main.cold:
.L368:
	leaq	728(%rbp), %rcx
.LEHB156:
	call	system__secondary_stack__ss_release
.LEHE156:
.L364:
	leaq	608(%rbp), %rcx
.LEHB157:
	call	system__secondary_stack__ss_release
.LEHE157:
.L587:
	movq	%rsi, %rcx
.L362:
	subq	$1, %rbx
	jne	.L657
.LEHB158:
	call	__gnat_unhandled_except_handler
	nop
	jmp	.L88
.L377:
.LEHE158:
	movq	%rbx, %rsp
.L186:
	leaq	704(%rbp), %rcx
	movq	%rdx, 32(%rbp)
	movq	%rax, 56(%rbp)
.LEHB159:
	call	system__secondary_stack__ss_release
.LEHE159:
	movq	32(%rbp), %rdx
	movq	56(%rbp), %rsi
	movq	%rdx, %rbx
.L378:
.LEHB160:
	movq	64(%rbp), %rsp
	jmp	.L364
.L657:
	call	_Unwind_Resume
.LEHE160:
.L485:
.L552:
	movq	%rax, %rsi
	movq	%rdx, %rbx
	jmp	.L378
.L461:
.L544:
	movq	%rax, %rcx
	movq	%rdx, %rbx
	jmp	.L362
.L469:
.L548:
	movq	%rax, %rsi
	movq	%rdx, %rbx
	jmp	.L364
.L486:
.L554:
	movq	%rax, %rsi
	movq	%rdx, %rbx
.L380:
	leaq	632(%rbp), %rcx
.LEHB161:
	call	system__secondary_stack__ss_release
.LEHE161:
.L382:
.LEHB162:
	movq	-80(%rbp), %rsp
	jmp	.L364
.L361:
	movq	%rax, %rsi
.LEHE162:
	movq	%rdx, %rbx
	movq	%r12, %rsp
.L353:
	leaq	776(%rbp), %rcx
.LEHB163:
	call	system__secondary_stack__ss_release
.LEHE163:
	jmp	.L587
.L360:
.LEHB164:
	movq	%rax, %rsi
	movq	%rbx, %rsp
	movq	%rdx, %rbx
	jmp	.L353
.L462:
.L546:
	movq	%rax, %rsi
	movq	%rdx, %rbx
	jmp	.L353
.L366:
	movq	%rax, %rsi
.LEHE164:
	movq	%rbx, %rsp
	movq	%rdx, %rbx
	jmp	.L364
.L489:
.L556:
	movq	%rax, %rsi
	movq	%rdx, %rbx
	jmp	.L382
.L185:
	leaq	816(%rbp), %rcx
.LEHB165:
	call	system__secondary_stack__ss_release
.LEHE165:
	movq	%rsi, %rax
	movq	%rbx, %rdx
	jmp	.L186
.L475:
	jmp	.L186
.L379:
	leaq	680(%rbp), %rcx
.LEHB166:
	call	system__secondary_stack__ss_release
	jmp	.L380
.L381:
	leaq	656(%rbp), %rcx
	call	system__secondary_stack__ss_release
.LEHE166:
	jmp	.L380
.L367:
	leaq	752(%rbp), %rcx
.LEHB167:
	call	system__secondary_stack__ss_release
.LEHE167:
	jmp	.L364
.L363:
.LEHB168:
	movq	%rax, %rsi
.LEHE168:
	movq	%rdx, %rbx
	movq	%rdi, %rsp
	jmp	.L364
.L356:
	cmpq	$3, %rdx
	jne	.L584
	movq	%rax, %rcx
	call	__gnat_begin_handler_v1
	movl	%ebx, %edx
	leaq	160(%rbp), %rcx
	movq	%rax, %r12
.LEHB169:
	call	ada__command_line__argument
	movq	168(%rbp), %rax
	movq	160(%rbp), %r13
	movl	4(%rax), %edx
	movl	(%rax), %eax
	movl	%edx, %ebx
	subl	%eax, %ebx
	addl	$1, %ebx
	cmpl	%eax, %edx
	movl	$0, %eax
	movl	$1, %edx
	cmovl	%eax, %ebx
	leal	32(%rbx), %ecx
	movq	%rcx, %r14
	call	system__secondary_stack__ss_allocate
	movdqa	.LC69(%rip), %xmm0
	movq	%rax, %rsi
	movups	%xmm0, (%rax)
	movdqa	.LC70(%rip), %xmm0
	movups	%xmm0, 14(%rax)
	leaq	30(%rax), %rcx
	movl	%ebx, %r8d
	movq	%r13, %rdx
	call	memcpy
	leal	31(%rbx), %eax
	movw	$11815, -1(%rsi,%rax)
	movl	%r14d, 196(%rbp)
	leaq	192(%rbp), %r14
	movl	$1, 192(%rbp)
	movq	%r14, %r15
	call	ada__text_io__standard_error
	leaq	160(%rbp), %rdx
	movq	%rax, %rcx
	movq	%rsi, 160(%rbp)
	movq	%r15, 168(%rbp)
	call	ada__text_io__put_line
	movl	$1, %ecx
	call	__gnat_set_exit_status
.LEHE169:
	xorl	%r8d, %r8d
	movq	%r12, %rdx
	movq	%rdi, %rcx
.LEHB170:
	call	__gnat_end_handler_v1
	nop
	jmp	.L102
.L351:
	cmpq	$2, %rdx
	je	.L352
.L584:
	movq	%rdi, %rsi
	movq	%rdx, %rbx
	jmp	.L353
.L466:
.L586:
	movq	%rdx, %rbx
	movq	%rax, %r8
	movq	%r12, %rdx
	movq	%rdi, %rcx
	movq	%rax, %rsi
	call	__gnat_end_handler_v1
.LEHE170:
	jmp	.L353
.L352:
	movq	%rax, %rcx
	call	__gnat_begin_handler_v1
	movl	%ebx, %edx
	leaq	160(%rbp), %rcx
	movq	%rax, %r12
.LEHB171:
	call	ada__command_line__argument
	movq	168(%rbp), %rax
	movq	160(%rbp), %rsi
	movl	4(%rax), %ecx
	movl	(%rax), %edx
	movl	%ecx, %eax
	subl	%edx, %eax
	addl	$1, %eax
	cmpl	%edx, %ecx
	cmovl	8(%rbp), %eax
	movl	$1, %edx
	leal	32(%rax), %ecx
	movl	%eax, 8(%rbp)
	movq	%rcx, %r13
	call	system__secondary_stack__ss_allocate
	movdqa	.LC67(%rip), %xmm0
	movq	%rax, %rbx
	movups	%xmm0, (%rax)
	movdqa	.LC68(%rip), %xmm0
	movups	%xmm0, 14(%rax)
	movl	8(%rbp), %r8d
	leaq	30(%rax), %rcx
	movq	%rsi, %rdx
	movq	%r8, %r15
	call	memcpy
	leal	31(%r15), %eax
	movw	$11815, -1(%rbx,%rax)
	leaq	184(%rbp), %r14
	movl	%r13d, 188(%rbp)
	movl	$1, 184(%rbp)
	movq	%r14, %r15
	call	ada__text_io__standard_error
	leaq	160(%rbp), %rdx
	movq	%rax, %rcx
	movq	%rbx, 160(%rbp)
	movq	%r15, 168(%rbp)
	call	ada__text_io__put_line
	movl	$1, %ecx
	call	__gnat_set_exit_status
.LEHE171:
	xorl	%r8d, %r8d
	movq	%r12, %rdx
	movq	%rdi, %rcx
.LEHB172:
	call	__gnat_end_handler_v1
	nop
.LEHE172:
	jmp	.L102
.L464:
	jmp	.L586
	.seh_handler	__gnat_personality_seh0, @unwind, @except
	.seh_handlerdata
	.align 4
.LLSDAC1:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATTC1-.LLSDATTDC1
.LLSDATTDC1:
	.byte	0x1
	.uleb128 .LLSDACSEC1-.LLSDACSBC1
.LLSDACSBC1:
	.uleb128 .LEHB156-.LCOLDB72
	.uleb128 .LEHE156-.LEHB156
	.uleb128 .L469-.LCOLDB72
	.uleb128 0x3
	.uleb128 .LEHB157-.LCOLDB72
	.uleb128 .LEHE157-.LEHB157
	.uleb128 .L461-.LCOLDB72
	.uleb128 0x1
	.uleb128 .LEHB158-.LCOLDB72
	.uleb128 .LEHE158-.LEHB158
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB159-.LCOLDB72
	.uleb128 .LEHE159-.LEHB159
	.uleb128 .L485-.LCOLDB72
	.uleb128 0x3
	.uleb128 .LEHB160-.LCOLDB72
	.uleb128 .LEHE160-.LEHB160
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB161-.LCOLDB72
	.uleb128 .LEHE161-.LEHB161
	.uleb128 .L489-.LCOLDB72
	.uleb128 0x3
	.uleb128 .LEHB162-.LCOLDB72
	.uleb128 .LEHE162-.LEHB162
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB163-.LCOLDB72
	.uleb128 .LEHE163-.LEHB163
	.uleb128 .L461-.LCOLDB72
	.uleb128 0x1
	.uleb128 .LEHB164-.LCOLDB72
	.uleb128 .LEHE164-.LEHB164
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB165-.LCOLDB72
	.uleb128 .LEHE165-.LEHB165
	.uleb128 .L475-.LCOLDB72
	.uleb128 0x3
	.uleb128 .LEHB166-.LCOLDB72
	.uleb128 .LEHE166-.LEHB166
	.uleb128 .L486-.LCOLDB72
	.uleb128 0x3
	.uleb128 .LEHB167-.LCOLDB72
	.uleb128 .LEHE167-.LEHB167
	.uleb128 .L469-.LCOLDB72
	.uleb128 0x3
	.uleb128 .LEHB168-.LCOLDB72
	.uleb128 .LEHE168-.LEHB168
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB169-.LCOLDB72
	.uleb128 .LEHE169-.LEHB169
	.uleb128 .L466-.LCOLDB72
	.uleb128 0x3
	.uleb128 .LEHB170-.LCOLDB72
	.uleb128 .LEHE170-.LEHB170
	.uleb128 .L462-.LCOLDB72
	.uleb128 0x3
	.uleb128 .LEHB171-.LCOLDB72
	.uleb128 .LEHE171-.LEHB171
	.uleb128 .L464-.LCOLDB72
	.uleb128 0x3
	.uleb128 .LEHB172-.LCOLDB72
	.uleb128 .LEHE172-.LEHB172
	.uleb128 .L462-.LCOLDB72
	.uleb128 0x3
.LLSDACSEC1:
	.byte	0x1
	.byte	0
	.byte	0
	.byte	0x7d
	.byte	0x3
	.byte	0x7d
	.byte	0x2
	.byte	0x7b
	.align 4
	.long	.LDFCM0-.
	.long	.LDFCM0-.
	.long	.LDFCM1-.
.LLSDATTC1:
	.section	.text.unlikely,"x"
	.section	.text.startup,"x"
	.section	.text.unlikely,"x"
	.seh_endproc
.LCOLDE72:
	.section	.text.startup,"x"
.LHOTE72:
	.section .rdata,"dr"
	.align 8
.LC19:
	.long	1
	.long	25
	.align 8
.LC18:
	.long	1
	.long	256
	.align 16
C941b___UNC.15:
	.long	1
	.long	7
	.ascii "gnaural"
	.space 1
	.align 8
C940b___UNC.16:
	.long	1
	.long	3
	.ascii "wav"
	.space 1
	.align 16
.LC38:
	.quad	0
	.quad	10000
	.align 16
.LC54:
	.quad	8439809964862763589
	.quad	8007521596714412910
	.align 16
.LC55:
	.quad	7142773272180060741
	.quad	8390045716217361775
	.align 16
.LC56:
	.quad	7575118836407628357
	.quad	4764918809710655086
	.align 16
.LC57:
	.quad	2325923674083060076
	.quad	2891436740573226344
	.align 16
.LC58:
	.quad	7358946054293844549
	.quad	8031079651078859105
	.align 16
.LC59:
	.quad	8079579096062042223
	.quad	2891437904527320434
	.align 16
.LC60:
	.quad	7310312382972829789
	.quad	2322294380849947936
	.align 16
.LC61:
	.quad	2334675642021670688
	.quad	3542116726825967986
	.align 16
.LC62:
	.quad	7021147494938735173
	.quad	8246126546321503090
	.align 16
.LC63:
	.quad	8246126593583510085
	.quad	2334956330984501349
	.align 16
.LC64:
	.quad	8026294636772487749
	.quad	7453010382201124462
	.align 16
.LC65:
	.quad	2334956331019167094
	.quad	2322296536939459184
	.align 16
.LC66:
	.quad	2334399978102267997
	.quad	2322278944636232038
	.align 16
.LC67:
	.quad	7575118836407628357
	.quad	8295740917569123950
	.align 16
.LC68:
	.quad	8314892236720796448
	.quad	2819364921737836064
	.align 16
.LC69:
	.quad	7575118836407628357
	.quad	8079568135455340142
	.align 16
.LC70:
	.quad	2338605652809773088
	.quad	2819379146502534510
	.data
	.align 8
.LDFCM0:
	.quad	__gnat_others_value
	.align 8
.LDFCM1:
	.quad	__gnat_unhandled_others_value
	.def	__gnat_personality_seh0;	.scl	2;	.type	32;	.endef
	.def	__main;	.scl	2;	.type	32;	.endef
	.ident	"GCC: (GNAT-FSF-builds) 16.1.0"
	.def	ada__text_io__put_line__2;	.scl	2;	.type	32;	.endef
	.def	ada__directories__simple_name;	.scl	2;	.type	32;	.endef
	.def	system__secondary_stack__ss_allocate;	.scl	2;	.type	32;	.endef
	.def	memcpy;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Range_Check;	.scl	2;	.type	32;	.endef
	.def	system__img_lli__impl__image_integer;	.scl	2;	.type	32;	.endef
	.def	ada__strings__fixed__trim;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Overflow_Check;	.scl	2;	.type	32;	.endef
	.def	system__img_int__impl__image_integer;	.scl	2;	.type	32;	.endef
	.def	ada__command_line__argument_count;	.scl	2;	.type	32;	.endef
	.def	system__secondary_stack__ss_release;	.scl	2;	.type	32;	.endef
	.def	system__secondary_stack__ss_mark;	.scl	2;	.type	32;	.endef
	.def	ada__command_line__argument;	.scl	2;	.type	32;	.endef
	.def	system__val_int__impl__value_integer;	.scl	2;	.type	32;	.endef
	.def	bwg_file_io__read_file_bytes;	.scl	2;	.type	32;	.endef
	.def	bwg_parser__parse_header;	.scl	2;	.type	32;	.endef
	.def	__gnat_set_exit_status;	.scl	2;	.type	32;	.endef
	.def	ada__text_io__standard_error;	.scl	2;	.type	32;	.endef
	.def	ada__text_io__put_line;	.scl	2;	.type	32;	.endef
	.def	bwg_file_io__free_bytes;	.scl	2;	.type	32;	.endef
	.def	bwg_parser__scan_presets;	.scl	2;	.type	32;	.endef
	.def	__gnat_malloc;	.scl	2;	.type	32;	.endef
	.def	bwg_types__bwg_presetIP;	.scl	2;	.type	32;	.endef
	.def	bwg_types__gnaural_scheduleIP;	.scl	2;	.type	32;	.endef
	.def	gnaural_converter__preset_duration_ms;	.scl	2;	.type	32;	.endef
	.def	memmove;	.scl	2;	.type	32;	.endef
	.def	bwg_parser__parse_preset;	.scl	2;	.type	32;	.endef
	.def	__gnat_free;	.scl	2;	.type	32;	.endef
	.def	ada__directories__exists;	.scl	2;	.type	32;	.endef
	.def	gnaural_xml__sanitize_filename;	.scl	2;	.type	32;	.endef
	.def	ada__directories__compose;	.scl	2;	.type	32;	.endef
	.def	gnaural_converter__convert_preset;	.scl	2;	.type	32;	.endef
	.def	bwg_file_io__write_wav_file;	.scl	2;	.type	32;	.endef
	.def	bwg_file_io__write_gnaural_file;	.scl	2;	.type	32;	.endef
	.def	ada__directories__create_path;	.scl	2;	.type	32;	.endef
	.def	ada__characters__handling__to_lower__2;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Invalid_Data;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Access_Check;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Index_Check;	.scl	2;	.type	32;	.endef
	.def	__gnat_unhandled_except_handler;	.scl	2;	.type	32;	.endef
	.def	_Unwind_Resume;	.scl	2;	.type	32;	.endef
	.def	__gnat_begin_handler_v1;	.scl	2;	.type	32;	.endef
	.def	__gnat_end_handler_v1;	.scl	2;	.type	32;	.endef
	.section	.rdata$.refptr.bwg_types__convert_statusS, "dr"
	.p2align	3, 0
	.globl	.refptr.bwg_types__convert_statusS
	.linkonce	discard
.refptr.bwg_types__convert_statusS:
	.quad	bwg_types__convert_statusS
	.section	.rdata$.refptr.bwg_types__convert_statusN, "dr"
	.p2align	3, 0
	.globl	.refptr.bwg_types__convert_statusN
	.linkonce	discard
.refptr.bwg_types__convert_statusN:
	.quad	bwg_types__convert_statusN
	.section	.rdata$.refptr.bwg_wav_synth__wav_statusS, "dr"
	.p2align	3, 0
	.globl	.refptr.bwg_wav_synth__wav_statusS
	.linkonce	discard
.refptr.bwg_wav_synth__wav_statusS:
	.quad	bwg_wav_synth__wav_statusS
	.section	.rdata$.refptr.bwg_wav_synth__wav_statusN, "dr"
	.p2align	3, 0
	.globl	.refptr.bwg_wav_synth__wav_statusN
	.linkonce	discard
.refptr.bwg_wav_synth__wav_statusN:
	.quad	bwg_wav_synth__wav_statusN
	.section	.rdata$.refptr.bwg_types__bwg_versionS, "dr"
	.p2align	3, 0
	.globl	.refptr.bwg_types__bwg_versionS
	.linkonce	discard
.refptr.bwg_types__bwg_versionS:
	.quad	bwg_types__bwg_versionS
	.section	.rdata$.refptr.bwg_types__bwg_versionN, "dr"
	.p2align	3, 0
	.globl	.refptr.bwg_types__bwg_versionN
	.linkonce	discard
.refptr.bwg_types__bwg_versionN:
	.quad	bwg_types__bwg_versionN
	.section	.rdata$.refptr.bwg_types__parse_statusS, "dr"
	.p2align	3, 0
	.globl	.refptr.bwg_types__parse_statusS
	.linkonce	discard
.refptr.bwg_types__parse_statusS:
	.quad	bwg_types__parse_statusS
	.section	.rdata$.refptr.bwg_types__parse_statusN, "dr"
	.p2align	3, 0
	.globl	.refptr.bwg_types__parse_statusN
	.linkonce	discard
.refptr.bwg_types__parse_statusN:
	.quad	bwg_types__parse_statusN
