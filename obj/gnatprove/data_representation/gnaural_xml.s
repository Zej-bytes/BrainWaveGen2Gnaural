	.file	"gnaural_xml.adb"
	.text
	.section .rdata,"dr"
	.align 8
.LC32:
	.ascii "failed precondition from gnaural_xml.adb:23"
.LC33:
	.ascii "gnaural_xml.adb"
	.space 1
	.align 8
.LC0:
	.long	1
	.long	43
	.text
	.align 2
	.p2align 4
	.def	gnaural_xml__append_char;	.scl	3;	.type	32;	.endef
	.seh_proc	gnaural_xml__append_char
gnaural_xml__append_char:
.LFB2:
	orb	$0, -4096(%rsp)
	orb	$0, -8192(%rsp)
	orb	$0, -12288(%rsp)
	orb	$0, -12344(%rsp)
	subq	$56, %rsp
	.seh_stackalloc	56
	.seh_endprologue
	movq	(%rcx), %r9
	movq	8(%rcx), %rcx
	movl	%edx, %eax
	cmpl	$1, (%rcx)
	jne	.L3
	movl	4(%rcx), %edx
	cmpl	%eax, %edx
	jl	.L3
	jle	.L4
	addl	$1, %eax
	cmpl	%eax, %edx
	jl	.L7
	testl	%eax, %eax
	jle	.L7
	movl	%eax, %edx
	movb	%r8b, -1(%r9,%rdx)
.L4:
	nop
	addq	$56, %rsp
	ret
.L3:
	leaq	.LC32(%rip), %rax
	leaq	32(%rsp), %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC0(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
.L7:
	movl	$29, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
	nop
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC34:
	.ascii "failed precondition from gnaural_xml.adb:37"
	.align 8
.LC35:
	.ascii "Loop_Invariant failed at gnaural_xml.adb:42"
	.align 8
.LC36:
	.ascii "failed postcondition from gnaural_xml.adb:38"
	.align 8
.LC1:
	.long	1
	.long	44
	.text
	.align 2
	.p2align 4
	.def	gnaural_xml__append_str;	.scl	3;	.type	32;	.endef
	.seh_proc	gnaural_xml__append_str
gnaural_xml__append_str:
.LFB4:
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
	movq	8(%rcx), %rsi
	movq	(%rcx), %r12
	movq	(%r8), %r13
	movq	8(%r8), %rax
	cmpl	$1, (%rsi)
	jne	.L11
	cmpl	%edx, 4(%rsi)
	jl	.L11
	movslq	(%rax), %rdi
	movslq	4(%rax), %rbp
	leaq	-1(%rdi), %rbx
	cmpl	%ebp, %edi
	jle	.L13
.L12:
	movl	%edx, %eax
	nop
	addq	$56, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.p2align 4,,10
	.p2align 3
.L14:
	cmpl	%eax, %edx
	jg	.L17
.L13:
	addq	$1, %rbx
	leaq	32(%rsp), %rcx
	movq	%rbx, %rax
	subq	%rdi, %rax
	movsbl	0(%r13,%rax), %r8d
	movq	%r12, 32(%rsp)
	movq	%rsi, 40(%rsp)
	call	gnaural_xml__append_char
	movl	%eax, %edx
	movl	4(%rsi), %eax
	cmpq	%rbp, %rbx
	jne	.L14
	cmpl	%eax, %edx
	jle	.L12
	leaq	.LC36(%rip), %rax
	leaq	32(%rsp), %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC1(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
.L17:
	leaq	.LC35(%rip), %rax
.L16:
	movq	%rax, 32(%rsp)
	leaq	32(%rsp), %rcx
	leaq	.LC0(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
.L11:
	leaq	.LC34(%rip), %rax
	jmp	.L16
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC37:
	.ascii "failed precondition from gnaural_xml.adb:51"
	.align 8
.LC38:
	.ascii "failed precondition from gnaural_xml.adb:52"
	.align 8
.LC39:
	.ascii "failed precondition from gnaural_xml.adb:53"
	.align 8
.LC40:
	.ascii "Loop_Variant failed at gnaural_xml.adb:68"
	.align 8
.LC41:
	.ascii "Loop_Invariant failed at gnaural_xml.adb:79"
	.align 8
.LC42:
	.ascii "failed postcondition from gnaural_xml.adb:54"
	.align 8
.LC3:
	.long	1
	.long	41
	.text
	.align 2
	.p2align 4
	.def	gnaural_xml__append_natural;	.scl	3;	.type	32;	.endef
	.seh_proc	gnaural_xml__append_natural
gnaural_xml__append_natural:
.LFB6:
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
	movq	8(%rcx), %rdi
	movq	(%rcx), %rbx
	movl	%edx, %r11d
	cmpl	$1, (%rdi)
	jne	.L39
	cmpl	%edx, 4(%rdi)
	jl	.L40
	testq	%r8, %r8
	js	.L41
	movdqa	.LC43(%rip), %xmm0
	leaq	48(%rsp), %r9
	movabsq	$3472328296227680304, %rax
	movl	$0, %r10d
	movq	%rax, 64(%rsp)
	movaps	%xmm0, 48(%rsp)
	je	.L37
	movabsq	$-3689348814741910323, %r12
	movl	$2147483648, %ebp
	movl	$4294967295, %esi
	.p2align 4
	.p2align 3
.L24:
	movq	%r8, %rax
	mulq	%r12
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rax
	movq	%rdx, %rcx
	movq	%r8, %rdx
	addq	%rax, %rax
	subq	%rax, %rdx
	leaq	(%rdx,%rbp), %rax
	cmpq	%rax, %rsi
	jb	.L42
	cmpl	$2147483599, %edx
	jg	.L43
	addl	$48, %edx
	cmpl	$255, %edx
	jg	.L44
	movb	%dl, (%r9)
	leal	1(%r10), %eax
	testq	%rcx, %rcx
	je	.L34
	cmpl	$24, %eax
	je	.L34
	addq	$1, %r9
	cmpq	%rcx, %r8
	jle	.L45
	movl	%eax, %r10d
	movq	%rcx, %r8
	jmp	.L24
	.p2align 4,,10
	.p2align 3
.L34:
	leal	2(%r10), %esi
	leaq	32(%rsp), %rbp
	leaq	47(%rsp), %r12
	jmp	.L30
	.p2align 4,,10
	.p2align 3
.L31:
	cmpl	%r11d, 4(%rdi)
	jl	.L46
.L30:
	subq	$1, %rsi
	movl	%r11d, %edx
	movq	%rbp, %rcx
	movsbl	(%r12,%rsi), %r8d
	movq	%rbx, 32(%rsp)
	movq	%rdi, 40(%rsp)
	call	gnaural_xml__append_char
	movl	%eax, %r11d
	cmpq	$1, %rsi
	jne	.L31
.L23:
	cmpl	%eax, 4(%rdi)
	jl	.L47
	nop
	addq	$80, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	ret
.L37:
	leaq	32(%rsp), %rbp
	movl	$48, %r8d
	movq	%rbx, 32(%rsp)
	movq	%rbp, %rcx
	movq	%rdi, 40(%rsp)
	call	gnaural_xml__append_char
	jmp	.L23
.L44:
	movl	$73, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L43:
	movl	$73, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L42:
	movl	$70, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L45:
	leaq	.LC40(%rip), %rax
	leaq	32(%rsp), %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC3(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
.L46:
	leaq	.LC41(%rip), %rax
	movq	%rbp, %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC0(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
.L41:
	leaq	.LC39(%rip), %rax
.L38:
	movq	%rax, 32(%rsp)
	leaq	32(%rsp), %rcx
	leaq	.LC0(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
.L47:
	leaq	.LC42(%rip), %rax
	movq	%rbp, %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC1(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
.L40:
	leaq	.LC38(%rip), %rax
	jmp	.L38
.L39:
	leaq	.LC37(%rip), %rax
	jmp	.L38
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC44:
	.ascii "Loop_Invariant failed at gnaural_xml.adb:93"
.LC45:
	.ascii "&amp;"
.LC46:
	.ascii "&lt;"
.LC47:
	.ascii "&gt;"
.LC48:
	.ascii "&quot;"
.LC49:
	.ascii "&apos;"
.LC50:
	.ascii "&#"
	.align 8
.LC51:
	.ascii "failed postcondition from gnaural_xml.adb:89"
	.align 8
.LC25:
	.long	1
	.long	6
	.align 8
.LC24:
	.long	1
	.long	4
	.align 8
.LC23:
	.long	1
	.long	5
	.align 8
.LC26:
	.long	1
	.long	2
	.text
	.align 2
	.p2align 4
	.def	gnaural_xml__append_xml_escaped.constprop.0;	.scl	3;	.type	32;	.endef
	.seh_proc	gnaural_xml__append_xml_escaped.constprop.0
gnaural_xml__append_xml_escaped.constprop.0:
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
	orb	$0, -12392(%rsp)
	subq	$104, %rsp
	.seh_stackalloc	104
	movaps	%xmm6, 80(%rsp)
	.seh_savexmm	%xmm6, 80
	.seh_endprologue
	movq	8(%r8), %rax
	movdqu	(%rcx), %xmm6
	movq	(%r8), %r12
	movslq	(%rax), %rsi
	movslq	4(%rax), %rdi
	cmpl	%esi, %edi
	jl	.L49
	leaq	-1(%rsi), %r15
	leaq	.L54(%rip), %rbp
	leaq	.LC25(%rip), %r14
	leaq	.LC24(%rip), %r13
	.p2align 4
	.p2align 3
.L50:
	addq	$1, %r15
	movq	%r15, %rax
	subq	%rsi, %rax
	movzbl	(%r12,%rax), %r9d
	leal	-34(%r9), %eax
	cmpb	$28, %al
	ja	.L52
	movzbl	%al, %eax
	movslq	0(%rbp,%rax,4), %rax
	addq	%rbp, %rax
	jmp	*%rax
	.section .rdata,"dr"
	.align 4
.L54:
	.long	.L58-.L54
	.long	.L52-.L54
	.long	.L52-.L54
	.long	.L52-.L54
	.long	.L57-.L54
	.long	.L56-.L54
	.long	.L52-.L54
	.long	.L52-.L54
	.long	.L52-.L54
	.long	.L52-.L54
	.long	.L52-.L54
	.long	.L52-.L54
	.long	.L52-.L54
	.long	.L52-.L54
	.long	.L52-.L54
	.long	.L52-.L54
	.long	.L52-.L54
	.long	.L52-.L54
	.long	.L52-.L54
	.long	.L52-.L54
	.long	.L52-.L54
	.long	.L52-.L54
	.long	.L52-.L54
	.long	.L52-.L54
	.long	.L52-.L54
	.long	.L52-.L54
	.long	.L55-.L54
	.long	.L52-.L54
	.long	.L53-.L54
	.text
	.p2align 4,,10
	.p2align 3
.L52:
	movzbl	%r9b, %eax
	leal	-32(%rax), %ecx
	cmpl	$94, %ecx
	jbe	.L70
	leal	-9(%r9), %ecx
	cmpb	$1, %cl
	jbe	.L70
	cmpb	$13, %r9b
	je	.L71
	addl	$-128, %eax
	cmpl	$31, %eax
	ja	.L65
	leaq	gnaural_xml__cp1252_unicode(%rip), %rax
	movl	-512(%rax,%r9,4), %r9d
	testl	%r9d, %r9d
	jne	.L66
.L71:
	cmpq	%rdi, %r15
	jne	.L50
	.p2align 4
	.p2align 3
.L68:
	cmpl	$32768, %edx
	jg	.L75
.L49:
	movl	%edx, %eax
	movaps	80(%rsp), %xmm6
	nop
	addq	$104, %rsp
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
.L53:
	movaps	%xmm6, 64(%rsp)
	leaq	.LC47(%rip), %rax
.L74:
	movq	%rax, 48(%rsp)
	movq	%r13, 56(%rsp)
.L72:
	leaq	64(%rsp), %rbx
	leaq	48(%rsp), %r8
	movq	%rbx, %rcx
	call	gnaural_xml__append_str
	movl	%eax, %edx
.L59:
	cmpq	%rdi, %r15
	je	.L68
	cmpl	$32768, %edx
	jle	.L50
	leaq	.LC44(%rip), %rax
	movq	%rbx, %rcx
	movq	%rax, 64(%rsp)
	leaq	.LC0(%rip), %rax
	movq	%rax, 72(%rsp)
	call	system__assertions__raise_assert_failure
	.p2align 4,,10
	.p2align 3
.L55:
	movaps	%xmm6, 64(%rsp)
	leaq	.LC46(%rip), %rax
	jmp	.L74
	.p2align 4,,10
	.p2align 3
.L56:
	leaq	.LC49(%rip), %rax
	movq	%r14, 56(%rsp)
	movq	%rax, 48(%rsp)
	movaps	%xmm6, 64(%rsp)
	jmp	.L72
	.p2align 4,,10
	.p2align 3
.L57:
	leaq	.LC45(%rip), %rax
	movaps	%xmm6, 64(%rsp)
	movq	%rax, 48(%rsp)
	leaq	.LC23(%rip), %rax
	movq	%rax, 56(%rsp)
	jmp	.L72
	.p2align 4,,10
	.p2align 3
.L58:
	leaq	.LC48(%rip), %rax
	movq	%r14, 56(%rsp)
	movq	%rax, 48(%rsp)
	movaps	%xmm6, 64(%rsp)
	jmp	.L72
	.p2align 4,,10
	.p2align 3
.L70:
	leaq	64(%rsp), %rbx
	movsbl	%r9b, %r8d
	movaps	%xmm6, 64(%rsp)
	movq	%rbx, %rcx
	call	gnaural_xml__append_char
	movl	%eax, %edx
	jmp	.L59
	.p2align 4,,10
	.p2align 3
.L65:
	cmpb	$-97, %r9b
	ja	.L67
	cmpq	%r15, %rdi
	jne	.L50
	jmp	.L68
.L67:
	leaq	64(%rsp), %rbx
	leaq	48(%rsp), %r8
	movb	%r9b, 44(%rsp)
	leaq	.LC50(%rip), %rax
	movq	%rbx, %rcx
	movaps	%xmm6, 64(%rsp)
	movq	%rax, 48(%rsp)
	leaq	.LC26(%rip), %rax
	movq	%rax, 56(%rsp)
	call	gnaural_xml__append_str
	movzbl	44(%rsp), %r8d
	movaps	%xmm6, 64(%rsp)
.L73:
	movl	%eax, %edx
	movq	%rbx, %rcx
	call	gnaural_xml__append_natural
	movl	$59, %r8d
	movq	%rbx, %rcx
	movaps	%xmm6, 64(%rsp)
	movl	%eax, %edx
	call	gnaural_xml__append_char
	movl	%eax, %edx
	jmp	.L59
.L66:
	leaq	64(%rsp), %rbx
	leaq	48(%rsp), %r8
	movl	%r9d, 44(%rsp)
	leaq	.LC50(%rip), %rax
	movq	%rbx, %rcx
	movaps	%xmm6, 64(%rsp)
	movq	%rax, 48(%rsp)
	leaq	.LC26(%rip), %rax
	movq	%rax, 56(%rsp)
	call	gnaural_xml__append_str
	movl	44(%rsp), %r8d
	movaps	%xmm6, 64(%rsp)
	jmp	.L73
.L75:
	leaq	.LC51(%rip), %rax
	leaq	64(%rsp), %rcx
	movq	%rax, 64(%rsp)
	leaq	.LC1(%rip), %rax
	movq	%rax, 72(%rsp)
	call	system__assertions__raise_assert_failure
	nop
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC52:
	.ascii "failed precondition from gnaural_xml.ads:24"
	.align 8
.LC53:
	.ascii "failed precondition from gnaural_xml.ads:25"
	.align 8
.LC54:
	.ascii "failed precondition from gnaural_xml.ads:26"
	.align 8
.LC55:
	.ascii "failed precondition from gnaural_xml.ads:27"
	.align 8
.LC56:
	.ascii "failed precondition from gnaural_xml.ads:28"
	.align 8
.LC57:
	.ascii "failed precondition from gnaural_xml.ads:29"
	.align 8
.LC58:
	.ascii "Loop_Invariant failed at gnaural_xml.adb:178"
	.align 8
.LC59:
	.ascii "failed postcondition from gnaural_xml.ads:30"
	.text
	.align 2
	.p2align 4
	.globl	gnaural_xml__format_scaled
	.def	gnaural_xml__format_scaled;	.scl	2;	.type	32;	.endef
	.seh_proc	gnaural_xml__format_scaled
gnaural_xml__format_scaled:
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
	orb	$0, -12376(%rsp)
	subq	$88, %rsp
	.seh_stackalloc	88
	.seh_endprologue
	movq	(%r8), %rdi
	movq	8(%r8), %r12
	movl	%edx, %r10d
	cmpl	$1000, %edx
	setne	%dl
	cmpl	$10000, %r10d
	setne	%al
	testb	%al, %dl
	jne	.L105
	cmpl	$1, (%r12)
	jne	.L106
	movl	4(%r12), %eax
	cmpl	%r9d, %eax
	jl	.L107
	cmpl	$63, %eax
	jle	.L108
	movabsq	$-100000000000, %rax
	cmpq	%rax, %rcx
	jl	.L109
	movabsq	$100000000000, %rax
	cmpq	%rax, %rcx
	jg	.L110
	movq	%rcx, %r8
	movl	%r10d, %r11d
	movl	$808464432, 76(%rsp)
	negq	%r8
	cmovs	%rcx, %r8
	xorl	%esi, %esi
	movq	%r8, %rax
	cqto
	idivq	%r11
	xorl	%edx, %edx
	movq	%rax, %r13
	movq	%r8, %rax
	divq	%r11
	cmpl	$1000, %r10d
	setne	%sil
	addl	$3, %esi
	movq	%rdx, %rbp
	movq	%rdx, %rbx
	testq	%rcx, %rcx
	js	.L111
.L85:
	movl	%r9d, %edx
	movq	%r13, %r8
	leaq	48(%rsp), %rcx
	movq	%rdi, 48(%rsp)
	movq	%r12, 56(%rsp)
	call	gnaural_xml__append_natural
	movl	%eax, %r9d
	testq	%rbp, %rbp
	jle	.L93
	movl	%esi, %r11d
	leaq	76(%rsp), %rbp
	movl	$2, %r8d
	movabsq	$-3689348814741910323, %r14
	leaq	75(%rsp,%r11), %rcx
	movl	$2147483648, %r13d
	movl	$4294967295, %r10d
	subq	%rbp, %r8
	.p2align 4
	.p2align 3
.L90:
	movq	%rbx, %rax
	mulq	%r14
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %r15
	movq	%rdx, %rax
	addq	%r15, %r15
	subq	%r15, %rbx
	movq	%rbx, %rdx
	leaq	(%rbx,%r13), %rbx
	cmpq	%rbx, %r10
	jb	.L112
	cmpl	$2147483599, %edx
	jg	.L113
	addl	$48, %edx
	cmpl	$255, %edx
	ja	.L114
	movb	%dl, (%rcx)
	subq	$1, %rcx
	movq	%rax, %rbx
	leaq	(%r8,%rcx), %rax
	cmpq	$1, %rax
	jne	.L90
	leaq	(%r11,%rbp), %rax
	cmpb	$48, -1(%rax)
	je	.L94
	jmp	.L91
	.p2align 4
	.p2align 4,,10
	.p2align 3
.L116:
	subq	$1, %rax
	cmpb	$48, -1(%rax)
	jne	.L115
.L94:
	subl	$1, %esi
	jne	.L116
.L93:
	cmpl	%r9d, 4(%r12)
	jl	.L117
	movl	%r9d, %eax
	nop
	addq	$88, %rsp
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
.L111:
	movl	%r9d, %edx
	movl	$45, %r8d
	leaq	48(%rsp), %rcx
	movq	%rdi, 48(%rsp)
	movq	%r12, 56(%rsp)
	call	gnaural_xml__append_char
	movl	%eax, %r9d
	jmp	.L85
	.p2align 4,,10
	.p2align 3
.L115:
	movl	%esi, %r11d
.L91:
	movl	%r9d, %edx
	movl	$46, %r8d
	leaq	48(%rsp), %rcx
	movq	%r11, 40(%rsp)
	movq	%rdi, 48(%rsp)
	movq	%r12, 56(%rsp)
	call	gnaural_xml__append_char
	movq	40(%rsp), %r11
	movl	%eax, %r9d
	leaq	(%r11,%rbp), %rbx
	.p2align 4
	.p2align 3
.L96:
	cmpl	4(%r12), %r9d
	jg	.L118
	movsbl	0(%rbp), %r8d
	movl	%r9d, %edx
	leaq	48(%rsp), %rcx
	addq	$1, %rbp
	movq	%rdi, 48(%rsp)
	movq	%r12, 56(%rsp)
	call	gnaural_xml__append_char
	movl	%eax, %r9d
	cmpq	%rbp, %rbx
	jne	.L96
	jmp	.L93
.L114:
	movl	$164, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L113:
	movl	$164, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L112:
	movl	$162, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L118:
	leaq	.LC58(%rip), %rax
.L104:
	movq	%rax, 48(%rsp)
	leaq	48(%rsp), %rcx
	leaq	.LC1(%rip), %rax
	movq	%rax, 56(%rsp)
	call	system__assertions__raise_assert_failure
.L107:
	leaq	.LC54(%rip), %rax
.L103:
	movq	%rax, 48(%rsp)
	leaq	48(%rsp), %rcx
	leaq	.LC0(%rip), %rax
	movq	%rax, 56(%rsp)
	call	system__assertions__raise_assert_failure
.L105:
	leaq	.LC52(%rip), %rax
	jmp	.L103
.L110:
	leaq	.LC57(%rip), %rax
	jmp	.L103
.L109:
	leaq	.LC56(%rip), %rax
	jmp	.L103
.L108:
	leaq	.LC55(%rip), %rax
	jmp	.L103
.L117:
	leaq	.LC59(%rip), %rax
	jmp	.L104
.L106:
	leaq	.LC53(%rip), %rax
	jmp	.L103
	.seh_endproc
	.section .rdata,"dr"
.LC60:
	.ascii "<?xml version=\"1.0\"?>\12"
	.align 8
.LC61:
	.ascii "<!-- Converted from BrainWave Generator (.bwg) by bwg2gnaural -->\12"
.LC62:
	.ascii "<schedule>\12"
	.align 8
.LC63:
	.ascii "<gnauralfile_version>1.20101006</gnauralfile_version>\12"
	.align 8
.LC64:
	.ascii "<gnaural_version>1.0.20110606</gnaural_version>\12"
	.align 8
.LC65:
	.ascii "<date>Converted by bwg2gnaural</date>\12"
.LC66:
	.ascii "<title>"
.LC67:
	.ascii "Untitled BWG Preset"
.LC68:
	.ascii "</title>\12"
.LC69:
	.ascii "<schedule_description>"
	.align 8
.LC70:
	.ascii "Converted from BrainWave Generator preset"
.LC71:
	.ascii "</schedule_description>\12"
	.align 8
.LC72:
	.ascii "<author>BrainWave Generator (bwg2gnaural)</author>\12"
.LC73:
	.ascii "<totaltime>"
.LC74:
	.ascii "</totaltime>\12"
.LC75:
	.ascii "<voicecount>"
.LC76:
	.ascii "</voicecount>\12"
.LC77:
	.ascii "<totalentrycount>"
.LC78:
	.ascii "</totalentrycount>\12"
.LC79:
	.ascii "<loops>"
.LC80:
	.ascii "</loops>\12"
	.align 8
.LC81:
	.ascii "<overallvolume_left>1</overallvolume_left>\12"
	.align 8
.LC82:
	.ascii "<overallvolume_right>1</overallvolume_right>\12"
.LC83:
	.ascii "<stereoswap>0</stereoswap>\12"
.LC84:
	.ascii "<graphview>1</graphview>\12"
	.align 8
.LC5:
	.long	1
	.long	32768
	.align 8
.LC4:
	.long	1
	.long	22
	.align 8
.LC6:
	.long	1
	.long	66
	.align 8
.LC7:
	.long	1
	.long	11
	.align 8
.LC8:
	.long	1
	.long	54
	.align 8
.LC9:
	.long	1
	.long	48
	.align 8
.LC10:
	.long	1
	.long	38
	.align 8
.LC11:
	.long	1
	.long	7
	.align 8
.LC13:
	.long	1
	.long	9
	.align 8
.LC14:
	.long	1
	.long	24
	.align 8
.LC15:
	.long	1
	.long	51
	.align 8
.LC16:
	.long	1
	.long	13
	.align 8
.LC17:
	.long	1
	.long	12
	.align 8
.LC18:
	.long	1
	.long	14
	.align 8
.LC19:
	.long	1
	.long	17
	.align 8
.LC12:
	.long	1
	.long	19
	.align 8
.LC20:
	.long	1
	.long	45
	.align 8
.LC21:
	.long	1
	.long	27
	.align 8
.LC22:
	.long	1
	.long	25
	.text
	.align 2
	.p2align 4
	.globl	gnaural_xml__format_schedule_header
	.def	gnaural_xml__format_schedule_header;	.scl	2;	.type	32;	.endef
	.seh_proc	gnaural_xml__format_schedule_header
gnaural_xml__format_schedule_header:
.LFB12:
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
	movl	$32768, %r8d
	movq	%rdx, %rbx
	movq	%rcx, %rsi
	movl	$32, %edx
	movq	%rbx, %rcx
	call	memset
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC5(%rip), %rdx
	leaq	.LC60(%rip), %rax
	movq	%rdx, 56(%rsp)
	xorl	%edx, %edx
	movq	%rax, 32(%rsp)
	leaq	.LC4(%rip), %rax
	movq	%rax, 40(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L154
	leaq	.LC61(%rip), %rcx
	leaq	.LC5(%rip), %r9
	movl	%eax, %edx
	movq	%rbx, 48(%rsp)
	movq	%rcx, 32(%rsp)
	leaq	.LC6(%rip), %rcx
	leaq	32(%rsp), %r8
	movq	%rcx, 40(%rsp)
	leaq	48(%rsp), %rcx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L155
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC62(%rip), %rdx
	leaq	.LC5(%rip), %r9
	movq	%rdx, 32(%rsp)
	leaq	.LC7(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	%eax, %edx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L156
	leaq	.LC63(%rip), %rdx
	leaq	32(%rsp), %r8
	movq	%rbx, 48(%rsp)
	leaq	.LC8(%rip), %rcx
	movq	%rdx, 32(%rsp)
	movl	%eax, %edx
	leaq	.LC5(%rip), %r9
	movq	%rcx, 40(%rsp)
	leaq	48(%rsp), %rcx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L157
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC64(%rip), %rdx
	leaq	.LC5(%rip), %r9
	movq	%rdx, 32(%rsp)
	leaq	.LC9(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	%eax, %edx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L158
	leaq	.LC65(%rip), %rdx
	leaq	32(%rsp), %r8
	movq	%rbx, 48(%rsp)
	leaq	.LC10(%rip), %rcx
	movq	%rdx, 32(%rsp)
	movl	%eax, %edx
	leaq	.LC5(%rip), %r9
	movq	%rcx, 40(%rsp)
	leaq	48(%rsp), %rcx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L159
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC66(%rip), %rdx
	leaq	.LC5(%rip), %r9
	movq	%rdx, 32(%rsp)
	leaq	.LC11(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	%eax, %edx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	movl	%eax, %edx
	cmpl	$32768, %eax
	ja	.L160
	movl	256(%rsi), %eax
	testl	%eax, %eax
	jle	.L127
	cmpl	$255, %eax
	jg	.L129
	movl	%eax, 68(%rsp)
	leaq	32(%rsp), %r8
	leaq	64(%rsp), %rax
	leaq	.LC5(%rip), %r9
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	movl	$1, 64(%rsp)
	movq	%r9, 56(%rsp)
	movq	%rsi, 32(%rsp)
	movq	%rax, 40(%rsp)
	call	gnaural_xml__append_xml_escaped.constprop.0
	movl	%eax, %edx
	cmpl	$32768, %eax
	ja	.L129
.L130:
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC68(%rip), %rax
	leaq	.LC5(%rip), %r9
	movq	%rax, 32(%rsp)
	leaq	.LC13(%rip), %rax
	movq	%r9, 56(%rsp)
	movq	%rax, 40(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L161
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC69(%rip), %rdx
	leaq	.LC5(%rip), %r9
	movq	%rdx, 32(%rsp)
	leaq	.LC4(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	%eax, %edx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	movl	%eax, %edx
	cmpl	$32768, %eax
	ja	.L162
	movl	4356(%rsi), %eax
	testl	%eax, %eax
	jle	.L133
	cmpl	$4096, %eax
	jg	.L163
	leaq	260(%rsi), %rcx
	movl	%eax, 76(%rsp)
	leaq	.LC5(%rip), %r9
	movq	%rcx, 32(%rsp)
	leaq	72(%rsp), %rax
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movl	$1, 72(%rsp)
	movq	%rbx, 48(%rsp)
	movq	%r9, 56(%rsp)
	movq	%rax, 40(%rsp)
	call	gnaural_xml__append_xml_escaped.constprop.0
	movl	%eax, %edx
	cmpl	$32768, %eax
	ja	.L164
.L135:
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC71(%rip), %rax
	leaq	.LC5(%rip), %r9
	movq	%rax, 32(%rsp)
	leaq	.LC14(%rip), %rax
	movq	%r9, 56(%rsp)
	movq	%rax, 40(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L165
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC72(%rip), %rdx
	leaq	.LC5(%rip), %r9
	movq	%rdx, 32(%rsp)
	leaq	.LC15(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	%eax, %edx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L166
	leaq	.LC73(%rip), %rdx
	leaq	32(%rsp), %r8
	movq	%rbx, 48(%rsp)
	leaq	.LC7(%rip), %rcx
	leaq	.LC5(%rip), %r9
	movq	%rdx, 32(%rsp)
	movl	%eax, %edx
	movq	%rcx, 40(%rsp)
	leaq	48(%rsp), %rcx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	movl	%eax, %r9d
	cmpl	$32768, %eax
	ja	.L167
	leaq	.LC5(%rip), %rdx
	leaq	48(%rsp), %r8
	movq	%rbx, 48(%rsp)
	movq	4360(%rsi), %rcx
	movq	%rdx, 56(%rsp)
	movl	$1000, %edx
	call	gnaural_xml__format_scaled
	cmpl	$32768, %eax
	ja	.L168
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC74(%rip), %rdx
	leaq	.LC5(%rip), %r9
	movq	%rdx, 32(%rsp)
	leaq	.LC16(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	%eax, %edx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L169
	leaq	.LC75(%rip), %rdx
	leaq	32(%rsp), %r8
	movq	%rbx, 48(%rsp)
	leaq	.LC17(%rip), %rcx
	movq	%rdx, 32(%rsp)
	movl	%eax, %edx
	leaq	.LC5(%rip), %r9
	movq	%rcx, 40(%rsp)
	leaq	48(%rsp), %rcx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L170
	movslq	4372(%rsi), %r8
	leaq	.LC5(%rip), %r9
	movl	%eax, %edx
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_natural
	cmpl	$32768, %eax
	ja	.L171
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC76(%rip), %rdx
	leaq	.LC5(%rip), %r9
	movq	%rdx, 32(%rsp)
	leaq	.LC18(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	%eax, %edx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L172
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC77(%rip), %rdx
	leaq	.LC5(%rip), %r9
	movq	%rdx, 32(%rsp)
	leaq	.LC19(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	%eax, %edx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L173
	movslq	4376(%rsi), %r8
	leaq	.LC5(%rip), %r9
	movl	%eax, %edx
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_natural
	cmpl	$32768, %eax
	ja	.L174
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC78(%rip), %rdx
	leaq	.LC5(%rip), %r9
	movq	%rdx, 32(%rsp)
	leaq	.LC12(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	%eax, %edx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L175
	leaq	.LC79(%rip), %rdx
	leaq	32(%rsp), %r8
	movq	%rbx, 48(%rsp)
	leaq	.LC11(%rip), %rcx
	movq	%rdx, 32(%rsp)
	movl	%eax, %edx
	leaq	.LC5(%rip), %r9
	movq	%rcx, 40(%rsp)
	leaq	48(%rsp), %rcx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L176
	movslq	4368(%rsi), %r8
	leaq	.LC5(%rip), %r9
	movl	%eax, %edx
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_natural
	cmpl	$32768, %eax
	ja	.L177
	leaq	.LC80(%rip), %rsi
	leaq	.LC5(%rip), %r9
	movl	%eax, %edx
	movq	%rbx, 48(%rsp)
	movq	%rsi, 32(%rsp)
	leaq	32(%rsp), %r8
	leaq	.LC13(%rip), %rsi
	leaq	48(%rsp), %rcx
	movq	%r9, 56(%rsp)
	movq	%rsi, 40(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L178
	leaq	.LC81(%rip), %rsi
	leaq	.LC5(%rip), %r9
	movl	%eax, %edx
	movq	%rbx, 48(%rsp)
	movq	%rsi, 32(%rsp)
	leaq	32(%rsp), %r8
	leaq	.LC0(%rip), %rsi
	leaq	48(%rsp), %rcx
	movq	%r9, 56(%rsp)
	movq	%rsi, 40(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L179
	leaq	.LC82(%rip), %rsi
	leaq	.LC5(%rip), %r9
	movl	%eax, %edx
	movq	%rbx, 48(%rsp)
	movq	%rsi, 32(%rsp)
	leaq	32(%rsp), %r8
	leaq	.LC20(%rip), %rsi
	leaq	48(%rsp), %rcx
	movq	%r9, 56(%rsp)
	movq	%rsi, 40(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L180
	leaq	.LC83(%rip), %rsi
	leaq	.LC5(%rip), %r9
	movl	%eax, %edx
	movq	%rbx, 48(%rsp)
	movq	%rsi, 32(%rsp)
	leaq	48(%rsp), %rcx
	leaq	.LC21(%rip), %rsi
	leaq	32(%rsp), %r8
	movq	%r9, 56(%rsp)
	movq	%rsi, 40(%rsp)
	call	gnaural_xml__append_str
	movl	%eax, %ecx
	cmpl	$32768, %eax
	ja	.L181
	leaq	.LC5(%rip), %rdx
	leaq	32(%rsp), %r8
	movq	%rbx, 48(%rsp)
	leaq	.LC84(%rip), %rax
	movq	%rdx, 56(%rsp)
	movl	%ecx, %edx
	leaq	48(%rsp), %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC22(%rip), %rax
	movq	%rax, 40(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L182
	nop
	addq	$88, %rsp
	popq	%rbx
	popq	%rsi
	ret
	.p2align 4,,10
	.p2align 3
.L127:
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC67(%rip), %rax
	leaq	.LC5(%rip), %r9
	movq	%rax, 32(%rsp)
	leaq	.LC12(%rip), %rax
	movq	%r9, 56(%rsp)
	movq	%rax, 40(%rsp)
	call	gnaural_xml__append_str
	movl	%eax, %edx
	cmpl	$32768, %eax
	jbe	.L130
	movl	$205, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
	.p2align 4,,10
	.p2align 3
.L133:
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC70(%rip), %rax
	leaq	.LC5(%rip), %r9
	movq	%rax, 32(%rsp)
	leaq	.LC3(%rip), %rax
	movq	%r9, 56(%rsp)
	movq	%rax, 40(%rsp)
	call	gnaural_xml__append_str
	movl	%eax, %edx
	cmpl	$32768, %eax
	jbe	.L135
	movl	$214, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L129:
	movl	$203, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L179:
	movl	$236, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L178:
	movl	$234, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L177:
	movl	$233, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L176:
	movl	$232, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L175:
	movl	$230, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L159:
	movl	$199, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L158:
	movl	$198, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L155:
	movl	$195, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L154:
	movl	$194, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L182:
	movl	$239, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L181:
	movl	$238, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L157:
	movl	$197, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L180:
	movl	$237, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L167:
	movl	$220, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L161:
	movl	$207, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L171:
	movl	$225, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L170:
	movl	$224, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L169:
	movl	$222, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L168:
	movl	$221, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L156:
	movl	$196, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L160:
	movl	$201, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L162:
	movl	$209, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L166:
	movl	$218, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L165:
	movl	$216, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L174:
	movl	$229, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L173:
	movl	$228, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L172:
	movl	$226, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L164:
	movl	$211, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L163:
	movl	$212, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
	nop
	.seh_endproc
	.section .rdata,"dr"
.LC85:
	.ascii "<voice>\12"
.LC86:
	.ascii "<description>"
.LC87:
	.ascii "Voice"
.LC88:
	.ascii "</description>\12"
.LC89:
	.ascii "<id>"
.LC90:
	.ascii "</id>\12"
.LC91:
	.ascii "<type>"
.LC92:
	.ascii "bwg_types.ads"
	.space 1
.LC93:
	.ascii "</type>\12"
.LC94:
	.ascii "<voice_state>"
.LC95:
	.ascii "</voice_state>\12"
.LC96:
	.ascii "<voice_hide>0</voice_hide>\12"
.LC97:
	.ascii "<voice_mute>0</voice_mute>\12"
.LC98:
	.ascii "<voice_mono>0</voice_mono>\12"
.LC99:
	.ascii "<entrycount>"
.LC100:
	.ascii "</entrycount>\12"
.LC101:
	.ascii "<entries>\12"
	.align 8
.LC27:
	.long	1
	.long	8
	.align 8
.LC28:
	.long	1
	.long	15
	.align 8
.LC29:
	.long	1
	.long	10
	.text
	.align 2
	.p2align 4
	.globl	gnaural_xml__format_voice_header
	.def	gnaural_xml__format_voice_header;	.scl	2;	.type	32;	.endef
	.seh_proc	gnaural_xml__format_voice_header
gnaural_xml__format_voice_header:
.LFB13:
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
	movl	$32768, %r8d
	movq	%rdx, %rbx
	movq	%rcx, %rsi
	movl	$32, %edx
	movq	%rbx, %rcx
	call	memset
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC5(%rip), %rdx
	leaq	.LC85(%rip), %rax
	movq	%rdx, 56(%rsp)
	xorl	%edx, %edx
	movq	%rax, 32(%rsp)
	leaq	.LC27(%rip), %rax
	movq	%rax, 40(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L212
	leaq	.LC86(%rip), %rcx
	leaq	.LC5(%rip), %r9
	movl	%eax, %edx
	movq	%rbx, 48(%rsp)
	movq	%rcx, 32(%rsp)
	leaq	.LC16(%rip), %rcx
	leaq	32(%rsp), %r8
	movq	%rcx, 40(%rsp)
	leaq	48(%rsp), %rcx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	movl	%eax, %edx
	cmpl	$32768, %eax
	ja	.L213
	movl	264(%rsi), %eax
	testl	%eax, %eax
	jle	.L186
	cmpl	$255, %eax
	jg	.L188
	leaq	8(%rsi), %rcx
	movl	%eax, 76(%rsp)
	leaq	.LC5(%rip), %r9
	movq	%rcx, 32(%rsp)
	leaq	72(%rsp), %rax
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movl	$1, 72(%rsp)
	movq	%rbx, 48(%rsp)
	movq	%r9, 56(%rsp)
	movq	%rax, 40(%rsp)
	call	gnaural_xml__append_xml_escaped.constprop.0
	movl	%eax, %edx
	cmpl	$32768, %eax
	ja	.L188
.L189:
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC88(%rip), %rax
	leaq	.LC5(%rip), %r9
	movq	%rax, 32(%rsp)
	leaq	.LC28(%rip), %rax
	movq	%r9, 56(%rsp)
	movq	%rax, 40(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L214
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC89(%rip), %rdx
	leaq	.LC5(%rip), %r9
	movq	%rdx, 32(%rsp)
	leaq	.LC24(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	%eax, %edx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L215
	movslq	(%rsi), %r8
	movl	%eax, %edx
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC5(%rip), %r9
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_natural
	cmpl	$32768, %eax
	ja	.L216
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC90(%rip), %rdx
	leaq	.LC5(%rip), %r9
	movq	%rdx, 32(%rsp)
	leaq	.LC25(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	%eax, %edx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L217
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC91(%rip), %rdx
	leaq	.LC5(%rip), %r9
	movq	%rdx, 32(%rsp)
	leaq	.LC25(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	%eax, %edx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	movl	%eax, %edx
	cmpl	$32768, %eax
	ja	.L218
	movzbl	4(%rsi), %eax
	cmpb	$2, %al
	ja	.L219
	xorl	%r8d, %r8d
	testb	%al, %al
	je	.L196
	xorl	%r8d, %r8d
	cmpb	$1, %al
	setne	%r8b
	addq	$1, %r8
.L196:
	leaq	.LC5(%rip), %r11
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	movq	%r11, 56(%rsp)
	call	gnaural_xml__append_natural
	cmpl	$32768, %eax
	ja	.L220
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC93(%rip), %rdx
	leaq	.LC5(%rip), %r9
	movq	%rdx, 32(%rsp)
	leaq	.LC27(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	%eax, %edx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L221
	leaq	.LC94(%rip), %rdx
	leaq	32(%rsp), %r8
	movq	%rbx, 48(%rsp)
	leaq	.LC16(%rip), %rcx
	movq	%rdx, 32(%rsp)
	movl	%eax, %edx
	leaq	.LC5(%rip), %r9
	movq	%rcx, 40(%rsp)
	leaq	48(%rsp), %rcx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L222
	movl	(%rsi), %edx
	leaq	.LC5(%rip), %r9
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	movq	%r9, 56(%rsp)
	testl	%edx, %edx
	movl	%eax, %edx
	sete	%r8b
	movzbl	%r8b, %r8d
	call	gnaural_xml__append_natural
	cmpl	$32768, %eax
	ja	.L223
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC95(%rip), %rdx
	leaq	.LC5(%rip), %r9
	movq	%rdx, 32(%rsp)
	leaq	.LC28(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	%eax, %edx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L224
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC96(%rip), %rdx
	leaq	.LC5(%rip), %r9
	movq	%rdx, 32(%rsp)
	leaq	.LC21(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	%eax, %edx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L225
	leaq	.LC97(%rip), %rdx
	leaq	32(%rsp), %r8
	movq	%rbx, 48(%rsp)
	leaq	.LC21(%rip), %rcx
	movq	%rdx, 32(%rsp)
	movl	%eax, %edx
	leaq	.LC5(%rip), %r9
	movq	%rcx, 40(%rsp)
	leaq	48(%rsp), %rcx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L226
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC98(%rip), %rdx
	leaq	.LC5(%rip), %r9
	movq	%rdx, 32(%rsp)
	leaq	.LC21(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	%eax, %edx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L227
	leaq	.LC99(%rip), %rdx
	leaq	32(%rsp), %r8
	movq	%rbx, 48(%rsp)
	leaq	.LC17(%rip), %rcx
	movq	%rdx, 32(%rsp)
	movl	%eax, %edx
	leaq	.LC5(%rip), %r9
	movq	%rcx, 40(%rsp)
	leaq	48(%rsp), %rcx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L228
	movslq	268(%rsi), %r8
	leaq	.LC5(%rip), %r9
	movl	%eax, %edx
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_natural
	cmpl	$32768, %eax
	ja	.L229
	leaq	.LC100(%rip), %rsi
	leaq	.LC5(%rip), %r9
	movl	%eax, %edx
	movq	%rbx, 48(%rsp)
	movq	%rsi, 32(%rsp)
	leaq	48(%rsp), %rcx
	leaq	.LC18(%rip), %rsi
	leaq	32(%rsp), %r8
	movq	%r9, 56(%rsp)
	movq	%rsi, 40(%rsp)
	call	gnaural_xml__append_str
	movl	%eax, %ecx
	cmpl	$32768, %eax
	ja	.L230
	leaq	.LC5(%rip), %rdx
	leaq	32(%rsp), %r8
	movq	%rbx, 48(%rsp)
	leaq	.LC101(%rip), %rax
	movq	%rdx, 56(%rsp)
	movl	%ecx, %edx
	leaq	48(%rsp), %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC29(%rip), %rax
	movq	%rax, 40(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L231
	nop
	addq	$88, %rsp
	popq	%rbx
	popq	%rsi
	ret
	.p2align 4,,10
	.p2align 3
.L186:
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC87(%rip), %rax
	leaq	.LC5(%rip), %r9
	movq	%rax, 32(%rsp)
	leaq	.LC23(%rip), %rax
	movq	%r9, 56(%rsp)
	movq	%rax, 40(%rsp)
	call	gnaural_xml__append_str
	movl	%eax, %edx
	cmpl	$32768, %eax
	jbe	.L189
	movl	$256, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L188:
	movl	$254, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L220:
	movl	$265, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L219:
	movl	$191, %edx
	leaq	.LC92(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
.L218:
	movl	$264, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L217:
	movl	$262, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L215:
	movl	$260, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L222:
	movl	$268, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L224:
	movl	$270, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L223:
	movl	$269, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L230:
	movl	$278, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L212:
	movl	$251, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L221:
	movl	$266, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L225:
	movl	$272, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L228:
	movl	$276, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L227:
	movl	$274, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L226:
	movl	$273, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L229:
	movl	$277, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L213:
	movl	$252, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L214:
	movl	$258, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L216:
	movl	$261, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L231:
	movl	$280, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
	nop
	.seh_endproc
	.section .rdata,"dr"
.LC103:
	.ascii "<entry parent=\""
.LC104:
	.ascii "\" duration=\""
.LC105:
	.ascii "\" volume_left=\""
.LC106:
	.ascii "\" volume_right=\""
.LC107:
	.ascii "\" beatfreq=\""
.LC108:
	.ascii "\" basefreq=\""
.LC109:
	.ascii "\" state=\"0\"/>\12"
	.align 8
.LC30:
	.long	1
	.long	256
	.align 8
.LC31:
	.long	1
	.long	16
	.text
	.align 2
	.p2align 4
	.globl	gnaural_xml__format_entry
	.def	gnaural_xml__format_entry;	.scl	2;	.type	32;	.endef
	.seh_proc	gnaural_xml__format_entry
gnaural_xml__format_entry:
.LFB14:
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	orb	$0, -4096(%rsp)
	orb	$0, -8192(%rsp)
	orb	$0, -12288(%rsp)
	orb	$0, -12352(%rsp)
	subq	$64, %rsp
	.seh_stackalloc	64
	.seh_endprologue
	movl	$538976288, %eax
	movd	%eax, %xmm0
	leaq	.LC103(%rip), %rax
	pshufd	$0, %xmm0, %xmm0
	movq	%rdx, %rsi
	leaq	.LC30(%rip), %rdx
	movups	%xmm0, (%r8)
	movl	%ecx, %edi
	movups	%xmm0, 16(%r8)
	movq	%r8, %rbx
	leaq	48(%rsp), %rcx
	movups	%xmm0, 32(%r8)
	movups	%xmm0, 48(%r8)
	movups	%xmm0, 64(%r8)
	movups	%xmm0, 80(%r8)
	movups	%xmm0, 96(%r8)
	movups	%xmm0, 112(%r8)
	movups	%xmm0, 128(%r8)
	movups	%xmm0, 144(%r8)
	movups	%xmm0, 160(%r8)
	movups	%xmm0, 176(%r8)
	movups	%xmm0, 192(%r8)
	movups	%xmm0, 208(%r8)
	movups	%xmm0, 224(%r8)
	movups	%xmm0, 240(%r8)
	movq	%r8, 48(%rsp)
	leaq	32(%rsp), %r8
	movq	%rdx, 56(%rsp)
	xorl	%edx, %edx
	movq	%rax, 32(%rsp)
	leaq	.LC28(%rip), %rax
	movq	%rax, 40(%rsp)
	call	gnaural_xml__append_str
	cmpl	$256, %eax
	ja	.L246
	movslq	%edi, %r8
	movl	%eax, %edx
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC30(%rip), %r9
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_natural
	cmpl	$256, %eax
	ja	.L247
	leaq	.LC104(%rip), %rdi
	leaq	.LC30(%rip), %r9
	movl	%eax, %edx
	movq	%rbx, 48(%rsp)
	movq	%rdi, 32(%rsp)
	leaq	32(%rsp), %r8
	leaq	.LC17(%rip), %rdi
	leaq	48(%rsp), %rcx
	movq	%r9, 56(%rsp)
	movq	%rdi, 40(%rsp)
	call	gnaural_xml__append_str
	movl	%eax, %r9d
	cmpl	$256, %eax
	ja	.L248
	leaq	.LC30(%rip), %rdx
	movq	(%rsi), %rcx
	leaq	48(%rsp), %r8
	movq	%rbx, 48(%rsp)
	movq	%rdx, 56(%rsp)
	movl	$1000, %edx
	call	gnaural_xml__format_scaled
	cmpl	$256, %eax
	ja	.L249
	leaq	.LC105(%rip), %rdi
	leaq	.LC30(%rip), %r9
	movl	%eax, %edx
	movq	%rbx, 48(%rsp)
	movq	%rdi, 32(%rsp)
	leaq	32(%rsp), %r8
	leaq	.LC28(%rip), %rdi
	leaq	48(%rsp), %rcx
	movq	%r9, 56(%rsp)
	movq	%rdi, 40(%rsp)
	call	gnaural_xml__append_str
	movl	%eax, %r9d
	cmpl	$256, %eax
	ja	.L250
	leaq	.LC30(%rip), %rdx
	movslq	8(%rsi), %rcx
	leaq	48(%rsp), %r8
	movq	%rbx, 48(%rsp)
	movq	%rdx, 56(%rsp)
	movl	$10000, %edx
	call	gnaural_xml__format_scaled
	cmpl	$256, %eax
	ja	.L251
	leaq	.LC106(%rip), %rdi
	leaq	.LC30(%rip), %r9
	movl	%eax, %edx
	movq	%rbx, 48(%rsp)
	movq	%rdi, 32(%rsp)
	leaq	32(%rsp), %r8
	leaq	.LC31(%rip), %rdi
	leaq	48(%rsp), %rcx
	movq	%r9, 56(%rsp)
	movq	%rdi, 40(%rsp)
	call	gnaural_xml__append_str
	movl	%eax, %r9d
	cmpl	$256, %eax
	ja	.L252
	leaq	.LC30(%rip), %rdx
	movslq	12(%rsi), %rcx
	leaq	48(%rsp), %r8
	movq	%rbx, 48(%rsp)
	movq	%rdx, 56(%rsp)
	movl	$10000, %edx
	call	gnaural_xml__format_scaled
	cmpl	$256, %eax
	ja	.L253
	leaq	.LC107(%rip), %rdi
	leaq	.LC30(%rip), %r9
	movl	%eax, %edx
	movq	%rbx, 48(%rsp)
	movq	%rdi, 32(%rsp)
	leaq	32(%rsp), %r8
	leaq	.LC17(%rip), %rdi
	leaq	48(%rsp), %rcx
	movq	%r9, 56(%rsp)
	movq	%rdi, 40(%rsp)
	call	gnaural_xml__append_str
	movl	%eax, %r9d
	cmpl	$256, %eax
	ja	.L254
	leaq	.LC30(%rip), %rdx
	movq	16(%rsi), %rcx
	leaq	48(%rsp), %r8
	movq	%rbx, 48(%rsp)
	movq	%rdx, 56(%rsp)
	movl	$1000, %edx
	call	gnaural_xml__format_scaled
	cmpl	$256, %eax
	ja	.L255
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC108(%rip), %rdx
	leaq	.LC30(%rip), %r9
	movq	%rdx, 32(%rsp)
	leaq	.LC17(%rip), %rdi
	movl	%eax, %edx
	movq	%r9, 56(%rsp)
	movq	%rdi, 40(%rsp)
	call	gnaural_xml__append_str
	movl	%eax, %r9d
	cmpl	$256, %eax
	ja	.L256
	leaq	.LC30(%rip), %rdx
	movq	24(%rsi), %rcx
	leaq	48(%rsp), %r8
	movq	%rbx, 48(%rsp)
	movq	%rdx, 56(%rsp)
	movl	$1000, %edx
	call	gnaural_xml__format_scaled
	cmpl	$256, %eax
	ja	.L257
	leaq	.LC109(%rip), %rsi
	leaq	.LC30(%rip), %r9
	movl	%eax, %edx
	movq	%rbx, 48(%rsp)
	movq	%rsi, 32(%rsp)
	leaq	32(%rsp), %r8
	leaq	.LC18(%rip), %rsi
	leaq	48(%rsp), %rcx
	movq	%r9, 56(%rsp)
	movq	%rsi, 40(%rsp)
	call	gnaural_xml__append_str
	cmpl	$256, %eax
	ja	.L258
	nop
	addq	$64, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	ret
.L246:
	movl	$293, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L258:
	movl	$305, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L257:
	movl	$304, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L256:
	movl	$303, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L255:
	movl	$302, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L254:
	movl	$301, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L253:
	movl	$300, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L252:
	movl	$299, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L251:
	movl	$298, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L250:
	movl	$297, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L249:
	movl	$296, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L248:
	movl	$295, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L247:
	movl	$294, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
	nop
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC111:
	.ascii "Loop_Invariant failed at gnaural_xml.adb:378"
	.align 8
.LC112:
	.ascii "Loop_Variant failed at gnaural_xml.adb:379"
	.align 8
.LC113:
	.ascii "failed postcondition from gnaural_xml.ads:61"
	.align 8
.LC2:
	.long	1
	.long	42
	.text
	.align 2
	.p2align 4
	.globl	gnaural_xml__sanitize_filename
	.def	gnaural_xml__sanitize_filename;	.scl	2;	.type	32;	.endef
	.seh_proc	gnaural_xml__sanitize_filename
gnaural_xml__sanitize_filename:
.LFB16:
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
	movl	$538976288, %esi
	movd	%esi, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movl	$0, 256(%rdx)
	movq	%rcx, %rax
	movq	%rdx, %r8
	movups	%xmm0, 224(%rdx)
	movups	%xmm0, (%rdx)
	movups	%xmm0, 16(%rdx)
	movups	%xmm0, 32(%rdx)
	movups	%xmm0, 48(%rdx)
	movups	%xmm0, 64(%rdx)
	movups	%xmm0, 80(%rdx)
	movups	%xmm0, 96(%rdx)
	movups	%xmm0, 112(%rdx)
	movups	%xmm0, 128(%rdx)
	movups	%xmm0, 144(%rdx)
	movups	%xmm0, 160(%rdx)
	movups	%xmm0, 176(%rdx)
	movups	%xmm0, 192(%rdx)
	movups	%xmm0, 208(%rdx)
	movups	%xmm0, 239(%rdx)
	movl	256(%rcx), %r10d
	cmpl	$255, %r10d
	ja	.L341
	testl	%r10d, %r10d
	je	.L261
	addq	%rcx, %r10
	xorl	%ebx, %ebx
	xorl	%ecx, %ecx
	movl	$1, %r11d
	movabsq	$1196268649979897, %rsi
	jmp	.L274
	.p2align 4,,10
	.p2align 3
.L345:
	cmpb	$44, %dl
	jle	.L263
	leal	-45(%rdx), %r9d
	btq	%r9, %rsi
	jnc	.L263
.L264:
	cmpl	$100, %ecx
	je	.L266
	leal	1(%rcx), %r9d
	cmpl	$255, %r9d
	ja	.L342
	cmpl	$254, %ecx
	ja	.L343
	movl	%r9d, %ecx
	cmpb	$95, %dl
	movl	$1, %ebx
	movb	%dl, -1(%r8,%rcx)
	sete	%r11b
	movl	%r9d, %ecx
.L266:
	addq	$1, %rax
	cmpq	%rax, %r10
	je	.L344
.L274:
	movzbl	(%rax), %edx
	cmpb	$95, %dl
	jle	.L345
	leal	-97(%rdx), %r9d
	cmpb	$25, %r9b
	jbe	.L264
.L263:
	testb	%r11b, %r11b
	jne	.L266
	cmpl	$100, %ecx
	je	.L266
	leal	1(%rcx), %edx
	cmpl	$255, %edx
	ja	.L346
	cmpl	$254, %ecx
	ja	.L347
	movl	%edx, %ecx
	addq	$1, %rax
	movl	$1, %ebx
	movl	$1, %r11d
	movb	$95, -1(%r8,%rcx)
	movl	%edx, %ecx
	cmpq	%rax, %r10
	jne	.L274
	.p2align 4
	.p2align 3
.L344:
	testb	%bl, %bl
	je	.L261
	movl	%ecx, 256(%r8)
	testl	%ecx, %ecx
	jle	.L275
	leal	-1(%rcx), %edx
	cmpl	$254, %edx
	ja	.L301
	movl	%ecx, %eax
	cmpb	$95, -1(%r8,%rax)
	jne	.L303
	cmpl	$100, %ecx
	jg	.L302
	subq	$1, %rax
	movl	%edx, %r10d
	testl	%eax, %eax
	jle	.L279
.L350:
	subl	$1, %edx
	cmpl	$254, %edx
	ja	.L280
	movl	%eax, %r9d
	cmpb	$95, -1(%r8,%rax)
	jne	.L281
	cmpl	$100, %eax
	jg	.L348
	cmpl	%eax, %ecx
	jle	.L349
	movl	%eax, %ecx
	subq	$1, %rax
	movl	%edx, %r10d
	testl	%eax, %eax
	jg	.L350
.L279:
	movl	%edx, 256(%r8)
	testl	%edx, %edx
	jne	.L305
.L261:
	movl	$29797, %eax
	movl	$1936028272, (%r8)
	movw	%ax, 4(%r8)
	movl	$6, 256(%r8)
.L259:
	nop
	addq	$56, %rsp
	popq	%rbx
	popq	%rsi
	ret
	.p2align 4,,10
	.p2align 3
.L281:
	movl	%r10d, 256(%r8)
.L277:
	leal	-3(%r9), %eax
	cmpl	$1, %eax
	jbe	.L286
.L294:
	movl	256(%r8), %eax
	subl	$1, %eax
	cmpl	$99, %eax
	jbe	.L259
.L284:
	leaq	.LC113(%rip), %rax
	jmp	.L340
	.p2align 4,,10
	.p2align 3
.L286:
	cmpl	$3, %r9d
	je	.L351
	movzbl	(%r8), %ecx
	movzbl	3(%r8), %ebx
	leal	-97(%rcx), %edx
	leal	-32(%rcx), %eax
	cmpb	$26, %dl
	movzbl	1(%r8), %edx
	cmovb	%eax, %ecx
	leal	-97(%rdx), %r10d
	leal	-32(%rdx), %eax
	cmpb	$26, %r10b
	cmovb	%eax, %edx
	movzbl	2(%r8), %eax
	leal	-97(%rax), %r11d
	leal	-32(%rax), %r10d
	cmpb	$26, %r11b
	cmovb	%r10d, %eax
	leal	-49(%rbx), %r10d
	cmpb	$8, %r10b
	ja	.L294
	cmpb	$67, %cl
	sete	%r11b
	cmpb	$79, %dl
	sete	%r10b
	testb	%r10b, %r11b
	je	.L299
	cmpb	$77, %al
	jne	.L294
.L293:
	movl	%r9d, %eax
	leal	6(%r9), %edx
	leaq	6(%r8,%rax), %rax
	.p2align 5
	.p2align 4
	.p2align 3
.L300:
	movzbl	-7(%rax), %ecx
	subl	$1, %edx
	subq	$1, %rax
	movb	%cl, 1(%rax)
	cmpl	$6, %edx
	jne	.L300
	addl	$7, %r9d
	movl	$1936028272, (%r8)
	movl	%r9d, 256(%r8)
	movl	$1601463667, 3(%r8)
	jmp	.L259
.L351:
	movzbl	(%r8), %eax
	leal	-97(%rax), %ecx
	leal	-32(%rax), %edx
	cmpb	$26, %cl
	movzbl	1(%r8), %ecx
	cmovb	%edx, %eax
	leal	-97(%rcx), %r10d
	leal	-32(%rcx), %edx
	cmpb	$26, %r10b
	cmovb	%edx, %ecx
	movzbl	2(%r8), %edx
	leal	-97(%rdx), %r11d
	leal	-32(%rdx), %r10d
	cmpb	$26, %r11b
	cmovb	%r10d, %edx
	cmpb	$67, %al
	sete	%r11b
	cmpb	$79, %cl
	sete	%r10b
	testb	%r10b, %r11b
	jne	.L291
	cmpb	$80, %al
	sete	%r11b
	cmpb	$82, %cl
	sete	%r10b
	testb	%r10b, %r11b
	jne	.L291
	cmpb	$85, %cl
	sete	%cl
	cmpb	$65, %al
	sete	%r10b
	testb	%cl, %r10b
	jne	.L352
	cmpb	$78, %al
	sete	%al
	andl	%ecx, %eax
	cmpb	$76, %dl
	sete	%dl
	testb	%dl, %al
	je	.L294
	jmp	.L293
	.p2align 4,,10
	.p2align 3
.L291:
	cmpb	$78, %dl
	jne	.L294
	jmp	.L293
.L303:
	movl	%ecx, %r9d
	jmp	.L277
.L352:
	cmpb	$88, %dl
	jne	.L294
	jmp	.L293
.L299:
	cmpb	$76, %cl
	sete	%cl
	cmpb	$80, %dl
	sete	%dl
	andl	%ecx, %edx
	cmpb	$84, %al
	sete	%al
	testb	%al, %dl
	je	.L294
	jmp	.L293
.L348:
	movl	%r10d, 256(%r8)
.L302:
	leaq	.LC111(%rip), %rax
.L340:
	movq	%rax, 32(%rsp)
	leaq	32(%rsp), %rcx
	leaq	.LC1(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
.L280:
	movl	$0, 256(%r8)
.L301:
	movl	$377, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L349:
	movl	%r10d, 256(%r8)
	leaq	.LC112(%rip), %rax
	leaq	32(%rsp), %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC2(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
.L346:
	testb	%bl, %bl
	je	.L272
	movl	%ecx, 256(%r8)
.L272:
	movl	$369, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L347:
	movl	$0, 256(%r8)
	movl	$370, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L342:
	testb	%bl, %bl
	je	.L268
	movl	%ecx, 256(%r8)
.L268:
	movl	$363, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L343:
	movl	$0, 256(%r8)
	movl	$364, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L341:
	movl	$351, %edx
	leaq	.LC33(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
.L305:
	movl	%edx, %r9d
	jmp	.L277
.L275:
	je	.L261
	jmp	.L284
	.seh_endproc
	.globl	gnaural_xml__cp1252_unicode
	.section .rdata,"dr"
	.align 32
gnaural_xml__cp1252_unicode:
	.long	8364
	.long	0
	.long	8218
	.long	402
	.long	8222
	.long	8230
	.long	8224
	.long	8225
	.long	710
	.long	8240
	.long	352
	.long	8249
	.long	338
	.long	0
	.long	381
	.long	0
	.long	0
	.long	8216
	.long	8217
	.long	8220
	.long	8221
	.long	8226
	.long	8211
	.long	8212
	.long	732
	.long	8482
	.long	353
	.long	8250
	.long	339
	.long	0
	.long	382
	.long	376
	.globl	gnaural_xml__lf
gnaural_xml__lf:
	.byte	10
	.globl	gnaural_xml_E
	.data
	.align 2
gnaural_xml_E:
	.space 2
	.section .rdata,"dr"
	.align 16
.LC43:
	.quad	3472328296227680304
	.quad	3472328296227680304
	.ident	"GCC: (GNAT-FSF-builds) 16.1.0"
	.def	system__assertions__raise_assert_failure;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Index_Check;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Range_Check;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Overflow_Check;	.scl	2;	.type	32;	.endef
	.def	memset;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Invalid_Data;	.scl	2;	.type	32;	.endef
