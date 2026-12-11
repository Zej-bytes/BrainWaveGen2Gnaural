	.file	"gnaural_xml.adb"
	.text
	.section .rdata,"dr"
	.align 8
.LC30:
	.ascii "failed precondition from gnaural_xml.adb:11"
.LC31:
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
	leaq	.LC30(%rip), %rax
	leaq	32(%rsp), %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC0(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
.L7:
	movl	$17, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
	nop
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC32:
	.ascii "failed precondition from gnaural_xml.adb:25"
	.align 8
.LC33:
	.ascii "Loop_Invariant failed at gnaural_xml.adb:30"
	.align 8
.LC34:
	.ascii "failed postcondition from gnaural_xml.adb:26"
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
	leaq	.LC34(%rip), %rax
	leaq	32(%rsp), %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC1(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
.L17:
	leaq	.LC33(%rip), %rax
.L16:
	movq	%rax, 32(%rsp)
	leaq	32(%rsp), %rcx
	leaq	.LC0(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
.L11:
	leaq	.LC32(%rip), %rax
	jmp	.L16
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC35:
	.ascii "failed precondition from gnaural_xml.adb:39"
	.align 8
.LC36:
	.ascii "failed precondition from gnaural_xml.adb:40"
	.align 8
.LC37:
	.ascii "failed precondition from gnaural_xml.adb:41"
	.align 8
.LC38:
	.ascii "Loop_Invariant failed at gnaural_xml.adb:66"
	.align 8
.LC39:
	.ascii "failed postcondition from gnaural_xml.adb:42"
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
	movq	8(%rcx), %rsi
	movq	(%rcx), %rbx
	movl	%edx, %r10d
	cmpl	$1, (%rsi)
	jne	.L38
	cmpl	%edx, 4(%rsi)
	jl	.L39
	testq	%r8, %r8
	js	.L40
	movdqa	.LC40(%rip), %xmm0
	leaq	48(%rsp), %rcx
	movabsq	$3472328296227680304, %rax
	movl	$0, %r9d
	movq	%rax, 64(%rsp)
	movaps	%xmm0, 48(%rsp)
	je	.L36
	movabsq	$-3689348814741910323, %rbp
	movl	$2147483648, %edi
	movl	$4294967295, %r11d
	jmp	.L27
	.p2align 4,,10
	.p2align 3
.L32:
	movl	%eax, %r9d
.L27:
	movq	%r8, %rax
	mulq	%rbp
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rax
	movq	%rdx, %r12
	movq	%r8, %rdx
	addq	%rax, %rax
	subq	%rax, %rdx
	leaq	(%rdx,%rdi), %rax
	cmpq	%rax, %r11
	jb	.L41
	cmpl	$2147483599, %edx
	jg	.L42
	addl	$48, %edx
	cmpl	$255, %edx
	jg	.L43
	movb	%dl, (%rcx)
	leal	1(%r9), %eax
	movq	%r12, %r8
	addq	$1, %rcx
	testq	%r12, %r12
	je	.L33
	cmpl	$24, %eax
	jne	.L32
.L33:
	leal	2(%r9), %edi
	leaq	32(%rsp), %rbp
	leaq	47(%rsp), %r12
	jmp	.L29
	.p2align 4,,10
	.p2align 3
.L30:
	cmpl	%r10d, 4(%rsi)
	jl	.L44
.L29:
	subq	$1, %rdi
	movl	%r10d, %edx
	movq	%rbp, %rcx
	movsbl	(%r12,%rdi), %r8d
	movq	%rbx, 32(%rsp)
	movq	%rsi, 40(%rsp)
	call	gnaural_xml__append_char
	movl	%eax, %r10d
	cmpq	$1, %rdi
	jne	.L30
.L23:
	cmpl	%eax, 4(%rsi)
	jl	.L45
	nop
	addq	$80, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	ret
.L36:
	leaq	32(%rsp), %rbp
	movl	$48, %r8d
	movq	%rbx, 32(%rsp)
	movq	%rbp, %rcx
	movq	%rsi, 40(%rsp)
	call	gnaural_xml__append_char
	jmp	.L23
.L43:
	movl	$60, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L42:
	movl	$60, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L41:
	movl	$57, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L44:
	leaq	.LC38(%rip), %rax
	movq	%rbp, %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC0(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
.L39:
	leaq	.LC36(%rip), %rax
.L37:
	movq	%rax, 32(%rsp)
	leaq	32(%rsp), %rcx
	leaq	.LC0(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
.L45:
	leaq	.LC39(%rip), %rax
	movq	%rbp, %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC1(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
.L38:
	leaq	.LC35(%rip), %rax
	jmp	.L37
.L40:
	leaq	.LC37(%rip), %rax
	jmp	.L37
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC41:
	.ascii "Loop_Invariant failed at gnaural_xml.adb:80"
.LC42:
	.ascii "&amp;"
.LC43:
	.ascii "&lt;"
.LC44:
	.ascii "&gt;"
.LC45:
	.ascii "&quot;"
.LC46:
	.ascii "&apos;"
.LC47:
	.ascii "&#"
	.align 8
.LC48:
	.ascii "failed postcondition from gnaural_xml.adb:76"
	.align 8
.LC24:
	.long	1
	.long	6
	.align 8
.LC23:
	.long	1
	.long	4
	.align 8
.LC22:
	.long	1
	.long	5
	.align 8
.LC25:
	.long	1
	.long	2
	.text
	.align 2
	.p2align 4
	.def	gnaural_xml__append_xml_escaped.constprop.0;	.scl	3;	.type	32;	.endef
	.seh_proc	gnaural_xml__append_xml_escaped.constprop.0
gnaural_xml__append_xml_escaped.constprop.0:
.LFB23:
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
	jl	.L47
	leaq	-1(%rsi), %r15
	leaq	.L52(%rip), %rbp
	leaq	.LC24(%rip), %r14
	leaq	.LC23(%rip), %r13
	.p2align 4
	.p2align 3
.L48:
	addq	$1, %r15
	movq	%r15, %rax
	subq	%rsi, %rax
	movzbl	(%r12,%rax), %r9d
	leal	-34(%r9), %eax
	cmpb	$28, %al
	ja	.L50
	movzbl	%al, %eax
	movslq	0(%rbp,%rax,4), %rax
	addq	%rbp, %rax
	jmp	*%rax
	.section .rdata,"dr"
	.align 4
.L52:
	.long	.L56-.L52
	.long	.L50-.L52
	.long	.L50-.L52
	.long	.L50-.L52
	.long	.L55-.L52
	.long	.L54-.L52
	.long	.L50-.L52
	.long	.L50-.L52
	.long	.L50-.L52
	.long	.L50-.L52
	.long	.L50-.L52
	.long	.L50-.L52
	.long	.L50-.L52
	.long	.L50-.L52
	.long	.L50-.L52
	.long	.L50-.L52
	.long	.L50-.L52
	.long	.L50-.L52
	.long	.L50-.L52
	.long	.L50-.L52
	.long	.L50-.L52
	.long	.L50-.L52
	.long	.L50-.L52
	.long	.L50-.L52
	.long	.L50-.L52
	.long	.L50-.L52
	.long	.L53-.L52
	.long	.L50-.L52
	.long	.L51-.L52
	.text
	.p2align 4,,10
	.p2align 3
.L50:
	movzbl	%r9b, %eax
	subl	$32, %eax
	cmpl	$94, %eax
	jbe	.L63
	leal	-9(%r9), %eax
	cmpb	$1, %al
	jbe	.L63
	cmpb	$-97, %r9b
	ja	.L60
	cmpq	%rdi, %r15
	jne	.L48
	.p2align 4
	.p2align 3
.L61:
	cmpl	$32768, %edx
	jg	.L66
.L47:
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
.L51:
	movaps	%xmm6, 64(%rsp)
	leaq	.LC44(%rip), %rax
.L65:
	movq	%rax, 48(%rsp)
	movq	%r13, 56(%rsp)
.L64:
	leaq	64(%rsp), %rbx
	leaq	48(%rsp), %r8
	movq	%rbx, %rcx
	call	gnaural_xml__append_str
	movl	%eax, %edx
.L57:
	cmpq	%rdi, %r15
	je	.L61
	cmpl	$32768, %edx
	jle	.L48
	leaq	.LC41(%rip), %rax
	movq	%rbx, %rcx
	movq	%rax, 64(%rsp)
	leaq	.LC0(%rip), %rax
	movq	%rax, 72(%rsp)
	call	system__assertions__raise_assert_failure
	.p2align 4,,10
	.p2align 3
.L53:
	movaps	%xmm6, 64(%rsp)
	leaq	.LC43(%rip), %rax
	jmp	.L65
	.p2align 4,,10
	.p2align 3
.L54:
	leaq	.LC46(%rip), %rax
	movq	%r14, 56(%rsp)
	movq	%rax, 48(%rsp)
	movaps	%xmm6, 64(%rsp)
	jmp	.L64
	.p2align 4,,10
	.p2align 3
.L55:
	leaq	.LC42(%rip), %rax
	movaps	%xmm6, 64(%rsp)
	movq	%rax, 48(%rsp)
	leaq	.LC22(%rip), %rax
	movq	%rax, 56(%rsp)
	jmp	.L64
	.p2align 4,,10
	.p2align 3
.L56:
	leaq	.LC45(%rip), %rax
	movq	%r14, 56(%rsp)
	movq	%rax, 48(%rsp)
	movaps	%xmm6, 64(%rsp)
	jmp	.L64
	.p2align 4,,10
	.p2align 3
.L63:
	leaq	64(%rsp), %rbx
	movsbl	%r9b, %r8d
	movaps	%xmm6, 64(%rsp)
	movq	%rbx, %rcx
	call	gnaural_xml__append_char
	movl	%eax, %edx
	jmp	.L57
	.p2align 4,,10
	.p2align 3
.L60:
	leaq	64(%rsp), %rbx
	leaq	48(%rsp), %r8
	movb	%r9b, 47(%rsp)
	leaq	.LC47(%rip), %rax
	movq	%rbx, %rcx
	movaps	%xmm6, 64(%rsp)
	movq	%rax, 48(%rsp)
	leaq	.LC25(%rip), %rax
	movq	%rax, 56(%rsp)
	call	gnaural_xml__append_str
	movzbl	47(%rsp), %r8d
	movq	%rbx, %rcx
	movaps	%xmm6, 64(%rsp)
	movl	%eax, %edx
	call	gnaural_xml__append_natural
	movl	$59, %r8d
	movq	%rbx, %rcx
	movaps	%xmm6, 64(%rsp)
	movl	%eax, %edx
	call	gnaural_xml__append_char
	movl	%eax, %edx
	jmp	.L57
.L66:
	leaq	.LC48(%rip), %rax
	leaq	64(%rsp), %rcx
	movq	%rax, 64(%rsp)
	leaq	.LC1(%rip), %rax
	movq	%rax, 72(%rsp)
	call	system__assertions__raise_assert_failure
	nop
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC49:
	.ascii "failed precondition from gnaural_xml.ads:19"
	.align 8
.LC50:
	.ascii "failed precondition from gnaural_xml.ads:20"
	.align 8
.LC51:
	.ascii "failed precondition from gnaural_xml.ads:21"
	.align 8
.LC52:
	.ascii "failed precondition from gnaural_xml.ads:22"
	.align 8
.LC53:
	.ascii "failed precondition from gnaural_xml.ads:23"
	.align 8
.LC54:
	.ascii "failed precondition from gnaural_xml.ads:24"
	.align 8
.LC55:
	.ascii "Loop_Invariant failed at gnaural_xml.adb:154"
	.align 8
.LC56:
	.ascii "failed postcondition from gnaural_xml.ads:25"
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
	orb	$0, -12360(%rsp)
	subq	$72, %rsp
	.seh_stackalloc	72
	.seh_endprologue
	movq	(%r8), %rdi
	movq	8(%r8), %rbp
	movl	%edx, %r10d
	cmpl	$1000, %edx
	setne	%dl
	cmpl	$10000, %r10d
	setne	%al
	testb	%al, %dl
	jne	.L95
	cmpl	$1, 0(%rbp)
	jne	.L96
	movl	4(%rbp), %eax
	cmpl	%r9d, %eax
	jl	.L97
	cmpl	$63, %eax
	jle	.L98
	movabsq	$-100000000000, %rax
	cmpq	%rax, %rcx
	jl	.L99
	movabsq	$100000000000, %rax
	cmpq	%rax, %rcx
	jg	.L100
	movq	%rcx, %r8
	movl	%r10d, %r11d
	movl	$808464432, 60(%rsp)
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
	movq	%rdx, %r12
	movq	%rdx, %rbx
	testq	%rcx, %rcx
	js	.L101
.L76:
	movl	%r9d, %edx
	movq	%r13, %r8
	leaq	32(%rsp), %rcx
	movq	%rdi, 32(%rsp)
	movq	%rbp, 40(%rsp)
	call	gnaural_xml__append_natural
	movl	%eax, %r9d
	testq	%r12, %r12
	jle	.L84
	movl	%esi, %r8d
	leaq	60(%rsp), %r12
	movl	$2, %r10d
	movabsq	$-3689348814741910323, %r14
	leaq	59(%rsp,%r8), %rcx
	movl	$2147483648, %r13d
	movl	$4294967295, %r11d
	subq	%r12, %r10
	.p2align 4
	.p2align 3
.L81:
	movq	%rbx, %rax
	mulq	%r14
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %r15
	movq	%rdx, %rax
	addq	%r15, %r15
	subq	%r15, %rbx
	movq	%rbx, %rdx
	leaq	(%rbx,%r13), %rbx
	cmpq	%rbx, %r11
	jb	.L102
	cmpl	$2147483599, %edx
	jg	.L103
	addl	$48, %edx
	cmpl	$255, %edx
	ja	.L104
	movb	%dl, (%rcx)
	subq	$1, %rcx
	movq	%rax, %rbx
	leaq	(%r10,%rcx), %rax
	cmpq	$1, %rax
	jne	.L81
	addq	%r12, %r8
	.p2align 4
	.p2align 4
	.p2align 3
.L83:
	cmpb	$48, -1(%r8)
	jne	.L82
	subq	$1, %r8
	subl	$1, %esi
	jne	.L83
.L84:
	cmpl	%r9d, 4(%rbp)
	jl	.L105
	movl	%r9d, %eax
	nop
	addq	$72, %rsp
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
.L101:
	movl	%r9d, %edx
	movl	$45, %r8d
	leaq	32(%rsp), %rcx
	movq	%rdi, 32(%rsp)
	movq	%rbp, 40(%rsp)
	call	gnaural_xml__append_char
	movl	%eax, %r9d
	jmp	.L76
	.p2align 4,,10
	.p2align 3
.L82:
	movl	%r9d, %edx
	movl	$46, %r8d
	leaq	32(%rsp), %rcx
	movl	%esi, %ebx
	movq	%rdi, 32(%rsp)
	addq	%r12, %rbx
	movq	%rbp, 40(%rsp)
	call	gnaural_xml__append_char
	movl	%eax, %r9d
	.p2align 4
	.p2align 3
.L86:
	cmpl	4(%rbp), %r9d
	jg	.L106
	movsbl	(%r12), %r8d
	movl	%r9d, %edx
	leaq	32(%rsp), %rcx
	addq	$1, %r12
	movq	%rdi, 32(%rsp)
	movq	%rbp, 40(%rsp)
	call	gnaural_xml__append_char
	movl	%eax, %r9d
	cmpq	%rbx, %r12
	jne	.L86
	jmp	.L84
.L102:
	movl	$139, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L104:
	movl	$141, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L103:
	movl	$141, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L106:
	leaq	.LC55(%rip), %rax
.L94:
	movq	%rax, 32(%rsp)
	leaq	32(%rsp), %rcx
	leaq	.LC1(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
.L99:
	leaq	.LC53(%rip), %rax
.L93:
	movq	%rax, 32(%rsp)
	leaq	32(%rsp), %rcx
	leaq	.LC0(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
.L105:
	leaq	.LC56(%rip), %rax
	jmp	.L94
.L100:
	leaq	.LC54(%rip), %rax
	jmp	.L93
.L98:
	leaq	.LC52(%rip), %rax
	jmp	.L93
.L97:
	leaq	.LC51(%rip), %rax
	jmp	.L93
.L96:
	leaq	.LC50(%rip), %rax
	jmp	.L93
.L95:
	leaq	.LC49(%rip), %rax
	jmp	.L93
	.seh_endproc
	.section .rdata,"dr"
.LC57:
	.ascii "<?xml version=\"1.0\"?>\12"
	.align 8
.LC58:
	.ascii "<!-- Converted from BrainWave Generator (.bwg) by bwg2gnaural -->\12"
.LC59:
	.ascii "<schedule>\12"
	.align 8
.LC60:
	.ascii "<gnauralfile_version>1.20101006</gnauralfile_version>\12"
	.align 8
.LC61:
	.ascii "<gnaural_version>1.0.20110606</gnaural_version>\12"
	.align 8
.LC62:
	.ascii "<date>Converted by bwg2gnaural</date>\12"
.LC63:
	.ascii "<title>"
.LC64:
	.ascii "Untitled BWG Preset"
.LC65:
	.ascii "</title>\12"
.LC66:
	.ascii "<schedule_description>"
	.align 8
.LC67:
	.ascii "Converted from BrainWave Generator preset"
.LC68:
	.ascii "</schedule_description>\12"
	.align 8
.LC69:
	.ascii "<author>BrainWave Generator (bwg2gnaural)</author>\12"
.LC70:
	.ascii "<totaltime>"
.LC71:
	.ascii "</totaltime>\12"
.LC72:
	.ascii "<voicecount>"
.LC73:
	.ascii "</voicecount>\12"
.LC74:
	.ascii "<totalentrycount>"
.LC75:
	.ascii "</totalentrycount>\12"
.LC76:
	.ascii "<loops>"
.LC77:
	.ascii "</loops>\12"
	.align 8
.LC78:
	.ascii "<overallvolume_left>1</overallvolume_left>\12"
	.align 8
.LC79:
	.ascii "<overallvolume_right>1</overallvolume_right>\12"
.LC80:
	.ascii "<stereoswap>0</stereoswap>\12"
.LC81:
	.ascii "<graphview>1</graphview>\12"
	.align 8
.LC3:
	.long	1
	.long	32768
	.align 8
.LC2:
	.long	1
	.long	22
	.align 8
.LC4:
	.long	1
	.long	66
	.align 8
.LC5:
	.long	1
	.long	11
	.align 8
.LC6:
	.long	1
	.long	54
	.align 8
.LC7:
	.long	1
	.long	48
	.align 8
.LC8:
	.long	1
	.long	38
	.align 8
.LC9:
	.long	1
	.long	7
	.align 8
.LC11:
	.long	1
	.long	9
	.align 8
.LC13:
	.long	1
	.long	24
	.align 8
.LC14:
	.long	1
	.long	51
	.align 8
.LC15:
	.long	1
	.long	13
	.align 8
.LC16:
	.long	1
	.long	12
	.align 8
.LC17:
	.long	1
	.long	14
	.align 8
.LC18:
	.long	1
	.long	17
	.align 8
.LC10:
	.long	1
	.long	19
	.align 8
.LC19:
	.long	1
	.long	45
	.align 8
.LC20:
	.long	1
	.long	27
	.align 8
.LC21:
	.long	1
	.long	25
	.align 8
.LC12:
	.long	1
	.long	41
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
	leaq	.LC3(%rip), %rdx
	leaq	.LC57(%rip), %rax
	movq	%rdx, 56(%rsp)
	xorl	%edx, %edx
	movq	%rax, 32(%rsp)
	leaq	.LC2(%rip), %rax
	movq	%rax, 40(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L142
	leaq	.LC58(%rip), %rcx
	leaq	.LC3(%rip), %r9
	movl	%eax, %edx
	movq	%rbx, 48(%rsp)
	movq	%rcx, 32(%rsp)
	leaq	.LC4(%rip), %rcx
	leaq	32(%rsp), %r8
	movq	%rcx, 40(%rsp)
	leaq	48(%rsp), %rcx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L143
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC59(%rip), %rdx
	leaq	.LC3(%rip), %r9
	movq	%rdx, 32(%rsp)
	leaq	.LC5(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	%eax, %edx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L144
	leaq	.LC60(%rip), %rdx
	leaq	32(%rsp), %r8
	movq	%rbx, 48(%rsp)
	leaq	.LC6(%rip), %rcx
	movq	%rdx, 32(%rsp)
	movl	%eax, %edx
	leaq	.LC3(%rip), %r9
	movq	%rcx, 40(%rsp)
	leaq	48(%rsp), %rcx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L145
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC61(%rip), %rdx
	leaq	.LC3(%rip), %r9
	movq	%rdx, 32(%rsp)
	leaq	.LC7(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	%eax, %edx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L146
	leaq	.LC62(%rip), %rdx
	leaq	32(%rsp), %r8
	movq	%rbx, 48(%rsp)
	leaq	.LC8(%rip), %rcx
	movq	%rdx, 32(%rsp)
	movl	%eax, %edx
	leaq	.LC3(%rip), %r9
	movq	%rcx, 40(%rsp)
	leaq	48(%rsp), %rcx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L147
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC63(%rip), %rdx
	leaq	.LC3(%rip), %r9
	movq	%rdx, 32(%rsp)
	leaq	.LC9(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	%eax, %edx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	movl	%eax, %edx
	cmpl	$32768, %eax
	ja	.L148
	movl	256(%rsi), %eax
	testl	%eax, %eax
	jle	.L115
	cmpl	$255, %eax
	jg	.L117
	movl	%eax, 68(%rsp)
	leaq	32(%rsp), %r8
	leaq	64(%rsp), %rax
	leaq	.LC3(%rip), %r9
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	movl	$1, 64(%rsp)
	movq	%r9, 56(%rsp)
	movq	%rsi, 32(%rsp)
	movq	%rax, 40(%rsp)
	call	gnaural_xml__append_xml_escaped.constprop.0
	movl	%eax, %edx
	cmpl	$32768, %eax
	ja	.L117
.L118:
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC65(%rip), %rax
	leaq	.LC3(%rip), %r9
	movq	%rax, 32(%rsp)
	leaq	.LC11(%rip), %rax
	movq	%r9, 56(%rsp)
	movq	%rax, 40(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L149
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC66(%rip), %rdx
	leaq	.LC3(%rip), %r9
	movq	%rdx, 32(%rsp)
	leaq	.LC2(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	%eax, %edx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	movl	%eax, %edx
	cmpl	$32768, %eax
	ja	.L150
	movl	4356(%rsi), %eax
	testl	%eax, %eax
	jle	.L121
	cmpl	$4096, %eax
	jg	.L151
	leaq	260(%rsi), %rcx
	movl	%eax, 76(%rsp)
	leaq	.LC3(%rip), %r9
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
	ja	.L152
.L123:
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC68(%rip), %rax
	leaq	.LC3(%rip), %r9
	movq	%rax, 32(%rsp)
	leaq	.LC13(%rip), %rax
	movq	%r9, 56(%rsp)
	movq	%rax, 40(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L153
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC69(%rip), %rdx
	leaq	.LC3(%rip), %r9
	movq	%rdx, 32(%rsp)
	leaq	.LC14(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	%eax, %edx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L154
	leaq	.LC70(%rip), %rdx
	leaq	32(%rsp), %r8
	movq	%rbx, 48(%rsp)
	leaq	.LC5(%rip), %rcx
	leaq	.LC3(%rip), %r9
	movq	%rdx, 32(%rsp)
	movl	%eax, %edx
	movq	%rcx, 40(%rsp)
	leaq	48(%rsp), %rcx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	movl	%eax, %r9d
	cmpl	$32768, %eax
	ja	.L155
	leaq	.LC3(%rip), %rdx
	leaq	48(%rsp), %r8
	movq	%rbx, 48(%rsp)
	movq	4360(%rsi), %rcx
	movq	%rdx, 56(%rsp)
	movl	$1000, %edx
	call	gnaural_xml__format_scaled
	cmpl	$32768, %eax
	ja	.L156
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC71(%rip), %rdx
	leaq	.LC3(%rip), %r9
	movq	%rdx, 32(%rsp)
	leaq	.LC15(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	%eax, %edx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L157
	leaq	.LC72(%rip), %rdx
	leaq	32(%rsp), %r8
	movq	%rbx, 48(%rsp)
	leaq	.LC16(%rip), %rcx
	movq	%rdx, 32(%rsp)
	movl	%eax, %edx
	leaq	.LC3(%rip), %r9
	movq	%rcx, 40(%rsp)
	leaq	48(%rsp), %rcx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L158
	movslq	4372(%rsi), %r8
	leaq	.LC3(%rip), %r9
	movl	%eax, %edx
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_natural
	cmpl	$32768, %eax
	ja	.L159
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC73(%rip), %rdx
	leaq	.LC3(%rip), %r9
	movq	%rdx, 32(%rsp)
	leaq	.LC17(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	%eax, %edx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L160
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC74(%rip), %rdx
	leaq	.LC3(%rip), %r9
	movq	%rdx, 32(%rsp)
	leaq	.LC18(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	%eax, %edx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L161
	movslq	4376(%rsi), %r8
	leaq	.LC3(%rip), %r9
	movl	%eax, %edx
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_natural
	cmpl	$32768, %eax
	ja	.L162
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC75(%rip), %rdx
	leaq	.LC3(%rip), %r9
	movq	%rdx, 32(%rsp)
	leaq	.LC10(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	%eax, %edx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L163
	leaq	.LC76(%rip), %rdx
	leaq	32(%rsp), %r8
	movq	%rbx, 48(%rsp)
	leaq	.LC9(%rip), %rcx
	movq	%rdx, 32(%rsp)
	movl	%eax, %edx
	leaq	.LC3(%rip), %r9
	movq	%rcx, 40(%rsp)
	leaq	48(%rsp), %rcx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L164
	movslq	4368(%rsi), %r8
	leaq	.LC3(%rip), %r9
	movl	%eax, %edx
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_natural
	cmpl	$32768, %eax
	ja	.L165
	leaq	.LC77(%rip), %rsi
	leaq	.LC3(%rip), %r9
	movl	%eax, %edx
	movq	%rbx, 48(%rsp)
	movq	%rsi, 32(%rsp)
	leaq	32(%rsp), %r8
	leaq	.LC11(%rip), %rsi
	leaq	48(%rsp), %rcx
	movq	%r9, 56(%rsp)
	movq	%rsi, 40(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L166
	leaq	.LC78(%rip), %rsi
	leaq	.LC3(%rip), %r9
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
	ja	.L167
	leaq	.LC79(%rip), %rsi
	leaq	.LC3(%rip), %r9
	movl	%eax, %edx
	movq	%rbx, 48(%rsp)
	movq	%rsi, 32(%rsp)
	leaq	32(%rsp), %r8
	leaq	.LC19(%rip), %rsi
	leaq	48(%rsp), %rcx
	movq	%r9, 56(%rsp)
	movq	%rsi, 40(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L168
	leaq	.LC80(%rip), %rsi
	leaq	.LC3(%rip), %r9
	movl	%eax, %edx
	movq	%rbx, 48(%rsp)
	movq	%rsi, 32(%rsp)
	leaq	48(%rsp), %rcx
	leaq	.LC20(%rip), %rsi
	leaq	32(%rsp), %r8
	movq	%r9, 56(%rsp)
	movq	%rsi, 40(%rsp)
	call	gnaural_xml__append_str
	movl	%eax, %ecx
	cmpl	$32768, %eax
	ja	.L169
	leaq	.LC3(%rip), %rdx
	leaq	32(%rsp), %r8
	movq	%rbx, 48(%rsp)
	leaq	.LC81(%rip), %rax
	movq	%rdx, 56(%rsp)
	movl	%ecx, %edx
	leaq	48(%rsp), %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC21(%rip), %rax
	movq	%rax, 40(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L170
	nop
	addq	$88, %rsp
	popq	%rbx
	popq	%rsi
	ret
	.p2align 4,,10
	.p2align 3
.L115:
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC64(%rip), %rax
	leaq	.LC3(%rip), %r9
	movq	%rax, 32(%rsp)
	leaq	.LC10(%rip), %rax
	movq	%r9, 56(%rsp)
	movq	%rax, 40(%rsp)
	call	gnaural_xml__append_str
	movl	%eax, %edx
	cmpl	$32768, %eax
	jbe	.L118
	movl	$181, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
	.p2align 4,,10
	.p2align 3
.L121:
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC67(%rip), %rax
	leaq	.LC3(%rip), %r9
	movq	%rax, 32(%rsp)
	leaq	.LC12(%rip), %rax
	movq	%r9, 56(%rsp)
	movq	%rax, 40(%rsp)
	call	gnaural_xml__append_str
	movl	%eax, %edx
	cmpl	$32768, %eax
	jbe	.L123
	movl	$190, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L117:
	movl	$179, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L167:
	movl	$212, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L166:
	movl	$210, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L165:
	movl	$209, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L164:
	movl	$208, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L163:
	movl	$206, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L147:
	movl	$175, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L146:
	movl	$174, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L143:
	movl	$171, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L142:
	movl	$170, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L170:
	movl	$215, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L169:
	movl	$214, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L145:
	movl	$173, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L168:
	movl	$213, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L155:
	movl	$196, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L149:
	movl	$183, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L159:
	movl	$201, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L158:
	movl	$200, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L157:
	movl	$198, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L156:
	movl	$197, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L144:
	movl	$172, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L148:
	movl	$177, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L150:
	movl	$185, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L154:
	movl	$194, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L153:
	movl	$192, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L162:
	movl	$205, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L161:
	movl	$204, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L160:
	movl	$202, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L152:
	movl	$187, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L151:
	movl	$188, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
	nop
	.seh_endproc
	.section .rdata,"dr"
.LC82:
	.ascii "<voice>\12"
.LC83:
	.ascii "<description>"
.LC84:
	.ascii "Voice"
.LC85:
	.ascii "</description>\12"
.LC86:
	.ascii "<id>"
.LC87:
	.ascii "</id>\12"
.LC88:
	.ascii "<type>"
.LC89:
	.ascii "bwg_types.ads"
	.space 1
.LC90:
	.ascii "</type>\12"
.LC91:
	.ascii "<voice_state>"
.LC92:
	.ascii "</voice_state>\12"
.LC93:
	.ascii "<voice_hide>0</voice_hide>\12"
.LC94:
	.ascii "<voice_mute>0</voice_mute>\12"
.LC95:
	.ascii "<voice_mono>0</voice_mono>\12"
.LC96:
	.ascii "<entrycount>"
.LC97:
	.ascii "</entrycount>\12"
.LC98:
	.ascii "<entries>\12"
	.align 8
.LC26:
	.long	1
	.long	8
	.align 8
.LC27:
	.long	1
	.long	15
	.align 8
.LC28:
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
	leaq	.LC3(%rip), %rdx
	leaq	.LC82(%rip), %rax
	movq	%rdx, 56(%rsp)
	xorl	%edx, %edx
	movq	%rax, 32(%rsp)
	leaq	.LC26(%rip), %rax
	movq	%rax, 40(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L200
	leaq	.LC83(%rip), %rcx
	leaq	.LC3(%rip), %r9
	movl	%eax, %edx
	movq	%rbx, 48(%rsp)
	movq	%rcx, 32(%rsp)
	leaq	.LC15(%rip), %rcx
	leaq	32(%rsp), %r8
	movq	%rcx, 40(%rsp)
	leaq	48(%rsp), %rcx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	movl	%eax, %edx
	cmpl	$32768, %eax
	ja	.L201
	movl	264(%rsi), %eax
	testl	%eax, %eax
	jle	.L174
	cmpl	$255, %eax
	jg	.L176
	leaq	8(%rsi), %rcx
	movl	%eax, 76(%rsp)
	leaq	.LC3(%rip), %r9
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
	ja	.L176
.L177:
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC85(%rip), %rax
	leaq	.LC3(%rip), %r9
	movq	%rax, 32(%rsp)
	leaq	.LC27(%rip), %rax
	movq	%r9, 56(%rsp)
	movq	%rax, 40(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L202
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC86(%rip), %rdx
	leaq	.LC3(%rip), %r9
	movq	%rdx, 32(%rsp)
	leaq	.LC23(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	%eax, %edx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L203
	movslq	(%rsi), %r8
	movl	%eax, %edx
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC3(%rip), %r9
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_natural
	cmpl	$32768, %eax
	ja	.L204
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC87(%rip), %rdx
	leaq	.LC3(%rip), %r9
	movq	%rdx, 32(%rsp)
	leaq	.LC24(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	%eax, %edx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L205
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC88(%rip), %rdx
	leaq	.LC3(%rip), %r9
	movq	%rdx, 32(%rsp)
	leaq	.LC24(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	%eax, %edx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	movl	%eax, %edx
	cmpl	$32768, %eax
	ja	.L206
	movzbl	4(%rsi), %eax
	cmpb	$2, %al
	ja	.L207
	xorl	%r8d, %r8d
	testb	%al, %al
	je	.L184
	xorl	%r8d, %r8d
	cmpb	$1, %al
	setne	%r8b
	addq	$1, %r8
.L184:
	leaq	.LC3(%rip), %r11
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	movq	%r11, 56(%rsp)
	call	gnaural_xml__append_natural
	cmpl	$32768, %eax
	ja	.L208
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC90(%rip), %rdx
	leaq	.LC3(%rip), %r9
	movq	%rdx, 32(%rsp)
	leaq	.LC26(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	%eax, %edx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L209
	leaq	.LC91(%rip), %rdx
	leaq	32(%rsp), %r8
	movq	%rbx, 48(%rsp)
	leaq	.LC15(%rip), %rcx
	movq	%rdx, 32(%rsp)
	movl	%eax, %edx
	leaq	.LC3(%rip), %r9
	movq	%rcx, 40(%rsp)
	leaq	48(%rsp), %rcx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L210
	movl	(%rsi), %edx
	leaq	.LC3(%rip), %r9
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	movq	%r9, 56(%rsp)
	testl	%edx, %edx
	movl	%eax, %edx
	sete	%r8b
	movzbl	%r8b, %r8d
	call	gnaural_xml__append_natural
	cmpl	$32768, %eax
	ja	.L211
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC92(%rip), %rdx
	leaq	.LC3(%rip), %r9
	movq	%rdx, 32(%rsp)
	leaq	.LC27(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	%eax, %edx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L212
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC93(%rip), %rdx
	leaq	.LC3(%rip), %r9
	movq	%rdx, 32(%rsp)
	leaq	.LC20(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	%eax, %edx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L213
	leaq	.LC94(%rip), %rdx
	leaq	32(%rsp), %r8
	movq	%rbx, 48(%rsp)
	leaq	.LC20(%rip), %rcx
	movq	%rdx, 32(%rsp)
	movl	%eax, %edx
	leaq	.LC3(%rip), %r9
	movq	%rcx, 40(%rsp)
	leaq	48(%rsp), %rcx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L214
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC95(%rip), %rdx
	leaq	.LC3(%rip), %r9
	movq	%rdx, 32(%rsp)
	leaq	.LC20(%rip), %rdx
	movq	%rdx, 40(%rsp)
	movl	%eax, %edx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L215
	leaq	.LC96(%rip), %rdx
	leaq	32(%rsp), %r8
	movq	%rbx, 48(%rsp)
	leaq	.LC16(%rip), %rcx
	movq	%rdx, 32(%rsp)
	movl	%eax, %edx
	leaq	.LC3(%rip), %r9
	movq	%rcx, 40(%rsp)
	leaq	48(%rsp), %rcx
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L216
	movslq	268(%rsi), %r8
	leaq	.LC3(%rip), %r9
	movl	%eax, %edx
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_natural
	cmpl	$32768, %eax
	ja	.L217
	leaq	.LC97(%rip), %rsi
	leaq	.LC3(%rip), %r9
	movl	%eax, %edx
	movq	%rbx, 48(%rsp)
	movq	%rsi, 32(%rsp)
	leaq	48(%rsp), %rcx
	leaq	.LC17(%rip), %rsi
	leaq	32(%rsp), %r8
	movq	%r9, 56(%rsp)
	movq	%rsi, 40(%rsp)
	call	gnaural_xml__append_str
	movl	%eax, %ecx
	cmpl	$32768, %eax
	ja	.L218
	leaq	.LC3(%rip), %rdx
	leaq	32(%rsp), %r8
	movq	%rbx, 48(%rsp)
	leaq	.LC98(%rip), %rax
	movq	%rdx, 56(%rsp)
	movl	%ecx, %edx
	leaq	48(%rsp), %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC28(%rip), %rax
	movq	%rax, 40(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L219
	nop
	addq	$88, %rsp
	popq	%rbx
	popq	%rsi
	ret
	.p2align 4,,10
	.p2align 3
.L174:
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC84(%rip), %rax
	leaq	.LC3(%rip), %r9
	movq	%rax, 32(%rsp)
	leaq	.LC22(%rip), %rax
	movq	%r9, 56(%rsp)
	movq	%rax, 40(%rsp)
	call	gnaural_xml__append_str
	movl	%eax, %edx
	cmpl	$32768, %eax
	jbe	.L177
	movl	$232, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L176:
	movl	$230, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L208:
	movl	$241, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L207:
	movl	$186, %edx
	leaq	.LC89(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
.L206:
	movl	$240, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L205:
	movl	$238, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L203:
	movl	$236, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L210:
	movl	$244, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L212:
	movl	$246, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L211:
	movl	$245, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L218:
	movl	$254, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L200:
	movl	$227, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L209:
	movl	$242, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L213:
	movl	$248, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L216:
	movl	$252, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L215:
	movl	$250, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L214:
	movl	$249, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L217:
	movl	$253, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L201:
	movl	$228, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L202:
	movl	$234, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L204:
	movl	$237, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L219:
	movl	$256, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
	nop
	.seh_endproc
	.section .rdata,"dr"
.LC99:
	.ascii "<entry parent=\""
.LC100:
	.ascii "\" duration=\""
.LC101:
	.ascii "\" volume_left=\""
.LC102:
	.ascii "\" volume_right=\""
.LC103:
	.ascii "\" beatfreq=\""
.LC104:
	.ascii "\" basefreq=\""
.LC105:
	.ascii "\" state=\"0\"/>\12"
	.align 8
.LC29:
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
	movq	%r8, %rbx
	movl	%ecx, %edi
	movl	$32768, %r8d
	movq	%rdx, %rsi
	movq	%rbx, %rcx
	movl	$32, %edx
	call	memset
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC3(%rip), %rdx
	leaq	.LC99(%rip), %rax
	movq	%rdx, 56(%rsp)
	xorl	%edx, %edx
	movq	%rax, 32(%rsp)
	leaq	.LC27(%rip), %rax
	movq	%rax, 40(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L234
	movslq	%edi, %r8
	movl	%eax, %edx
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC3(%rip), %r9
	movq	%r9, 56(%rsp)
	call	gnaural_xml__append_natural
	cmpl	$32768, %eax
	ja	.L235
	leaq	.LC100(%rip), %rdi
	leaq	.LC3(%rip), %r9
	movl	%eax, %edx
	movq	%rbx, 48(%rsp)
	movq	%rdi, 32(%rsp)
	leaq	32(%rsp), %r8
	leaq	.LC16(%rip), %rdi
	leaq	48(%rsp), %rcx
	movq	%r9, 56(%rsp)
	movq	%rdi, 40(%rsp)
	call	gnaural_xml__append_str
	movl	%eax, %r9d
	cmpl	$32768, %eax
	ja	.L236
	leaq	.LC3(%rip), %rdx
	movq	(%rsi), %rcx
	leaq	48(%rsp), %r8
	movq	%rbx, 48(%rsp)
	movq	%rdx, 56(%rsp)
	movl	$1000, %edx
	call	gnaural_xml__format_scaled
	cmpl	$32768, %eax
	ja	.L237
	leaq	.LC101(%rip), %rdi
	leaq	.LC3(%rip), %r9
	movl	%eax, %edx
	movq	%rbx, 48(%rsp)
	movq	%rdi, 32(%rsp)
	leaq	32(%rsp), %r8
	leaq	.LC27(%rip), %rdi
	leaq	48(%rsp), %rcx
	movq	%r9, 56(%rsp)
	movq	%rdi, 40(%rsp)
	call	gnaural_xml__append_str
	movl	%eax, %r9d
	cmpl	$32768, %eax
	ja	.L238
	leaq	.LC3(%rip), %rdx
	movslq	8(%rsi), %rcx
	leaq	48(%rsp), %r8
	movq	%rbx, 48(%rsp)
	movq	%rdx, 56(%rsp)
	movl	$10000, %edx
	call	gnaural_xml__format_scaled
	cmpl	$32768, %eax
	ja	.L239
	leaq	.LC102(%rip), %rdi
	leaq	.LC3(%rip), %r9
	movl	%eax, %edx
	movq	%rbx, 48(%rsp)
	movq	%rdi, 32(%rsp)
	leaq	32(%rsp), %r8
	leaq	.LC29(%rip), %rdi
	leaq	48(%rsp), %rcx
	movq	%r9, 56(%rsp)
	movq	%rdi, 40(%rsp)
	call	gnaural_xml__append_str
	movl	%eax, %r9d
	cmpl	$32768, %eax
	ja	.L240
	leaq	.LC3(%rip), %rdx
	movslq	12(%rsi), %rcx
	leaq	48(%rsp), %r8
	movq	%rbx, 48(%rsp)
	movq	%rdx, 56(%rsp)
	movl	$10000, %edx
	call	gnaural_xml__format_scaled
	cmpl	$32768, %eax
	ja	.L241
	leaq	.LC103(%rip), %rdi
	leaq	.LC3(%rip), %r9
	movl	%eax, %edx
	movq	%rbx, 48(%rsp)
	movq	%rdi, 32(%rsp)
	leaq	32(%rsp), %r8
	leaq	.LC16(%rip), %rdi
	leaq	48(%rsp), %rcx
	movq	%r9, 56(%rsp)
	movq	%rdi, 40(%rsp)
	call	gnaural_xml__append_str
	movl	%eax, %r9d
	cmpl	$32768, %eax
	ja	.L242
	leaq	.LC3(%rip), %rdx
	movq	16(%rsi), %rcx
	leaq	48(%rsp), %r8
	movq	%rbx, 48(%rsp)
	movq	%rdx, 56(%rsp)
	movl	$1000, %edx
	call	gnaural_xml__format_scaled
	cmpl	$32768, %eax
	ja	.L243
	leaq	32(%rsp), %r8
	leaq	48(%rsp), %rcx
	movq	%rbx, 48(%rsp)
	leaq	.LC104(%rip), %rdx
	leaq	.LC3(%rip), %r9
	movq	%rdx, 32(%rsp)
	leaq	.LC16(%rip), %rdi
	movl	%eax, %edx
	movq	%r9, 56(%rsp)
	movq	%rdi, 40(%rsp)
	call	gnaural_xml__append_str
	movl	%eax, %r9d
	cmpl	$32768, %eax
	ja	.L244
	leaq	.LC3(%rip), %rdx
	movq	24(%rsi), %rcx
	leaq	48(%rsp), %r8
	movq	%rbx, 48(%rsp)
	movq	%rdx, 56(%rsp)
	movl	$1000, %edx
	call	gnaural_xml__format_scaled
	cmpl	$32768, %eax
	ja	.L245
	leaq	.LC105(%rip), %rsi
	leaq	.LC3(%rip), %r9
	movl	%eax, %edx
	movq	%rbx, 48(%rsp)
	movq	%rsi, 32(%rsp)
	leaq	32(%rsp), %r8
	leaq	.LC17(%rip), %rsi
	leaq	48(%rsp), %rcx
	movq	%r9, 56(%rsp)
	movq	%rsi, 40(%rsp)
	call	gnaural_xml__append_str
	cmpl	$32768, %eax
	ja	.L246
	nop
	addq	$64, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	ret
.L234:
	movl	$269, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L246:
	movl	$281, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L245:
	movl	$280, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L244:
	movl	$279, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L243:
	movl	$278, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L242:
	movl	$277, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L241:
	movl	$276, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L240:
	movl	$275, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L239:
	movl	$274, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L238:
	movl	$273, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L237:
	movl	$272, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L236:
	movl	$271, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L235:
	movl	$270, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
	nop
	.seh_endproc
	.align 2
	.p2align 4
	.globl	gnaural_xml__sanitize_filename
	.def	gnaural_xml__sanitize_filename;	.scl	2;	.type	32;	.endef
	.seh_proc	gnaural_xml__sanitize_filename
gnaural_xml__sanitize_filename:
.LFB15:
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
	ja	.L292
	testl	%r10d, %r10d
	je	.L249
	addq	%rcx, %r10
	xorl	%r11d, %r11d
	xorl	%ecx, %ecx
	movl	$1, %ebx
	movabsq	$1196268649979897, %rsi
	jmp	.L262
	.p2align 4,,10
	.p2align 3
.L296:
	cmpb	$44, %dl
	jle	.L251
	leal	-45(%rdx), %r9d
	btq	%r9, %rsi
	jnc	.L251
.L252:
	cmpl	$255, %ecx
	je	.L257
	leal	1(%rcx), %r9d
	cmpl	$255, %r9d
	ja	.L293
	cmpl	$254, %ecx
	ja	.L294
	movl	%r9d, %ecx
	cmpb	$95, %dl
	movl	$1, %r11d
	movb	%dl, -1(%r8,%rcx)
	sete	%bl
	movl	%r9d, %ecx
.L257:
	addq	$1, %rax
	cmpq	%r10, %rax
	je	.L295
.L262:
	movzbl	(%rax), %edx
	cmpb	$95, %dl
	jle	.L296
	leal	-97(%rdx), %r9d
	cmpb	$25, %r9b
	jbe	.L252
.L251:
	testb	%bl, %bl
	jne	.L257
	cmpl	$255, %ecx
	je	.L257
	leal	1(%rcx), %edx
	cmpl	$255, %edx
	ja	.L297
	cmpl	$254, %ecx
	ja	.L298
	movl	%edx, %ecx
	addq	$1, %rax
	movl	$1, %r11d
	movl	$1, %ebx
	movb	$95, -1(%r8,%rcx)
	movl	%edx, %ecx
	cmpq	%r10, %rax
	jne	.L262
	.p2align 4
	.p2align 3
.L295:
	testb	%r11b, %r11b
	je	.L249
	movl	%ecx, 256(%r8)
	testl	%ecx, %ecx
	jle	.L263
	leal	-1(%rcx), %edx
	movl	%ecx, %eax
	xorl	%r9d, %r9d
	jmp	.L268
	.p2align 4,,10
	.p2align 3
.L266:
	subq	$1, %rax
	movl	%edx, %ecx
	leal	-1(%rdx), %edx
	testl	%eax, %eax
	jle	.L299
	movl	%r11d, %r9d
.L268:
	cmpl	$254, %edx
	ja	.L300
	cmpb	$95, -1(%r8,%rax)
	je	.L266
	testb	%r9b, %r9b
	je	.L247
	movl	%ecx, 256(%r8)
	nop
	addq	$40, %rsp
	popq	%rbx
	popq	%rsi
	ret
	.p2align 4,,10
	.p2align 3
.L299:
	movl	%ecx, 256(%r8)
.L263:
	testl	%ecx, %ecx
	jne	.L247
	.p2align 4
	.p2align 3
.L249:
	movl	$29797, %eax
	movl	$1936028272, (%r8)
	movw	%ax, 4(%r8)
	movl	$6, 256(%r8)
.L247:
	nop
	addq	$40, %rsp
	popq	%rbx
	popq	%rsi
	ret
.L300:
	testb	%r9b, %r9b
	je	.L265
	movl	%ecx, 256(%r8)
.L265:
	movl	$318, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L293:
	testb	%r11b, %r11b
	je	.L255
	movl	%ecx, 256(%r8)
.L255:
	movl	$304, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L294:
	movl	$0, 256(%r8)
	movl	$305, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L297:
	testb	%r11b, %r11b
	je	.L260
	movl	%ecx, 256(%r8)
.L260:
	movl	$310, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L298:
	movl	$0, 256(%r8)
	movl	$311, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L292:
	movl	$292, %edx
	leaq	.LC31(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
	nop
	.seh_endproc
	.globl	gnaural_xml_E
	.data
	.align 2
gnaural_xml_E:
	.space 2
	.section .rdata,"dr"
	.align 16
.LC40:
	.quad	3472328296227680304
	.quad	3472328296227680304
	.ident	"GCC: (GNAT-FSF-builds) 16.1.0"
	.def	system__assertions__raise_assert_failure;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Index_Check;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Range_Check;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Overflow_Check;	.scl	2;	.type	32;	.endef
	.def	memset;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Invalid_Data;	.scl	2;	.type	32;	.endef
