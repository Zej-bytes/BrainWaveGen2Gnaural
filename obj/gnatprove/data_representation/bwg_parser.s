	.file	"bwg_parser.adb"
	.text
	.section .rdata,"dr"
	.align 8
.LC4:
	.ascii "failed precondition from bwg_parser.adb:35"
	.align 8
.LC5:
	.ascii "failed precondition from bwg_parser.adb:36"
	.align 8
.LC6:
	.ascii "failed precondition from bwg_parser.adb:37"
.LC7:
	.ascii "bwg_parser.adb"
	.space 1
	.align 8
.LC0:
	.long	1
	.long	42
	.text
	.align 2
	.p2align 4
	.def	bwg_parser__read_u32_le;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_parser__read_u32_le
bwg_parser__read_u32_le:
.LFB4:
	orb	$0, -4096(%rsp)
	orb	$0, -8192(%rsp)
	orb	$0, -12288(%rsp)
	orb	$0, -12344(%rsp)
	subq	$56, %rsp
	.seh_stackalloc	56
	.seh_endprologue
	movq	%rcx, %rax
	movq	(%rcx), %rcx
	movq	8(%rax), %rax
	movl	(%rax), %r8d
	testl	%r8d, %r8d
	jne	.L10
	movl	4(%rax), %eax
	cmpl	$2, %eax
	jle	.L11
	leal	-3(%rax), %r8d
	cmpl	%edx, %r8d
	jl	.L12
	testl	%edx, %edx
	js	.L13
	leal	2(%rdx), %r8d
	cmpl	%r8d, %eax
	jl	.L14
	leal	3(%rdx), %r8d
	cmpl	%r8d, %eax
	jl	.L15
	movl	%edx, %edx
	movzbl	1(%rdx,%rcx), %eax
	movzbl	2(%rdx,%rcx), %r8d
	sall	$8, %eax
	sall	$16, %r8d
	orl	%r8d, %eax
	movzbl	(%rcx,%rdx), %r8d
	movzbl	3(%rdx,%rcx), %edx
	orl	%r8d, %eax
	sall	$24, %edx
	orl	%edx, %eax
	nop
	addq	$56, %rsp
	ret
.L10:
	leaq	.LC4(%rip), %rax
.L8:
	movq	%rax, 32(%rsp)
	leaq	32(%rsp), %rcx
	leaq	.LC0(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
.L15:
	movl	$42, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L14:
	movl	$41, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L13:
	movl	$39, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L12:
	leaq	.LC6(%rip), %rax
	jmp	.L8
.L11:
	leaq	.LC5(%rip), %rax
	jmp	.L8
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC8:
	.ascii "failed precondition from bwg_parser.adb:61"
	.align 8
.LC9:
	.ascii "failed precondition from bwg_parser.adb:62"
	.align 8
.LC10:
	.ascii "failed precondition from bwg_parser.adb:63"
	.text
	.align 2
	.p2align 4
	.def	bwg_parser__read_i32_le;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_parser__read_i32_le
bwg_parser__read_i32_le:
.LFB6:
	orb	$0, -4096(%rsp)
	orb	$0, -8192(%rsp)
	orb	$0, -12288(%rsp)
	orb	$0, -12360(%rsp)
	subq	$72, %rsp
	.seh_stackalloc	72
	.seh_endprologue
	movq	(%rcx), %r8
	movq	8(%rcx), %rcx
	movl	(%rcx), %eax
	testl	%eax, %eax
	jne	.L22
	movl	4(%rcx), %eax
	cmpl	$2, %eax
	jle	.L23
	subl	$3, %eax
	cmpl	%edx, %eax
	jl	.L24
	movq	%rcx, 40(%rsp)
	leaq	32(%rsp), %rcx
	movq	%r8, 32(%rsp)
	call	bwg_parser__read_u32_le
	nop
	addq	$72, %rsp
	ret
.L22:
	leaq	.LC8(%rip), %rax
.L21:
	movq	%rax, 48(%rsp)
	leaq	48(%rsp), %rcx
	leaq	.LC0(%rip), %rax
	movq	%rax, 56(%rsp)
	call	system__assertions__raise_assert_failure
.L24:
	leaq	.LC10(%rip), %rax
	jmp	.L21
.L23:
	leaq	.LC9(%rip), %rax
	jmp	.L21
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC11:
	.ascii "failed precondition from bwg_parser.adb:275"
	.align 8
.LC15:
	.ascii "Loop_Invariant failed at bwg_parser.adb:316"
	.align 8
.LC16:
	.ascii "Loop_Invariant failed at bwg_parser.adb:317"
	.align 8
.LC17:
	.ascii "failed precondition from bwg_parser.adb:21"
	.align 8
.LC18:
	.ascii "failed precondition from bwg_parser.adb:23"
	.align 8
.LC19:
	.ascii "failed postcondition from bwg_parser.adb:276"
	.align 8
.LC2:
	.long	1
	.long	44
	.align 8
.LC1:
	.long	1
	.long	43
	.text
	.align 2
	.p2align 4
	.def	bwg_parser__read_v3_curve;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_parser__read_v3_curve
bwg_parser__read_v3_curve:
.LFB15:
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
	movq	8(%rcx), %rdi
	movq	(%rcx), %r15
	movq	%r9, %rbp
	movl	(%rdi), %r9d
	movl	%edx, %r12d
	movl	%r8d, %r14d
	testl	%r9d, %r9d
	jne	.L27
	movl	4(%rdi), %ecx
	cmpl	$67108863, %ecx
	jg	.L27
	movb	$0, 4(%rbp)
	movdqa	.LC12(%rip), %xmm2
	leaq	8(%rbp), %rax
	leaq	1208(%rbp), %rdx
	movl	$0, 0(%rbp)
	movdqa	.LC13(%rip), %xmm1
	movdqa	.LC14(%rip), %xmm0
	.p2align 5
	.p2align 4
	.p2align 3
.L28:
	movups	%xmm2, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm0, -16(%rax)
	cmpq	%rdx, %rax
	jne	.L28
	cmpl	$22, %ecx
	jle	.L29
	leal	-23(%rcx), %eax
	cmpl	%eax, %r12d
	jg	.L29
	testl	%r12d, %r12d
	js	.L67
	movl	%r12d, %r10d
	movzbl	(%r15,%r10), %r11d
	leal	-2(%r11), %eax
	cmpl	$98, %eax
	ja	.L29
	leal	21(%r12), %eax
	cmpl	%eax, %ecx
	jl	.L68
	leal	24(%r12), %r13d
	cmpl	%r13d, %ecx
	jl	.L29
	subl	%r13d, %ecx
	leal	0(,%r11,8), %edx
	leal	1(%rcx), %eax
	cmpl	%edx, %eax
	jl	.L29
	testb	%r14b, %r14b
	je	.L32
	movzbl	21(%r10,%r15), %eax
	movl	%r11d, 0(%rbp)
	testb	%al, %al
	setne	4(%rbp)
.L32:
	movl	%r13d, %ebx
	movl	$1, %esi
	addq	%r15, %r10
	jmp	.L33
	.p2align 4,,10
	.p2align 3
.L42:
	cmpl	$2147483640, %ebx
	je	.L69
	addl	$8, %ebx
	cmpl	%esi, %r11d
	je	.L70
	addq	$1, %rsi
.L33:
	leal	-8(,%rsi,8), %eax
	movl	%r13d, %edx
	addl	%eax, %edx
	js	.L35
	cmpl	%eax, %edx
	jb	.L35
	cmpl	%ebx, %edx
	jne	.L71
	movl	4(%rdi), %eax
	cmpl	$-2147483641, %eax
	jl	.L72
	leal	-7(%rax), %ecx
	cmpl	%ebx, %ecx
	jl	.L73
	movl	(%rdi), %ecx
	leal	6(%rbx), %r8d
	cmpl	%r8d, %ecx
	jg	.L40
	cmpl	%r8d, %eax
	jl	.L40
	movzbl	22(%r10,%rsi,8), %r8d
	cmpl	$20, %r8d
	jg	.L29
	testb	%r14b, %r14b
	je	.L42
	testl	%ecx, %ecx
	jne	.L74
	leal	4(%rbx), %ecx
	cmpl	%ecx, %eax
	jle	.L75
	addl	$5, %edx
	cmpl	%eax, %edx
	jg	.L76
	movzbl	1(%rcx,%r15), %edx
	movzbl	(%r15,%rcx), %eax
	sall	$8, %edx
	orl	%eax, %edx
	movl	%edx, %ecx
	movzwl	%dx, %eax
	orl	$-65536, %ecx
	testw	%dx, %dx
	movl	$10000, %edx
	cmovs	%ecx, %eax
	cmpl	%edx, %eax
	cmovg	%edx, %eax
	xorl	%edx, %edx
	testl	%eax, %eax
	cmovs	%edx, %eax
	cmpq	$1, %rsi
	setne	%cl
	cmpl	%r9d, %eax
	setl	%dl
	testb	%dl, %cl
	cmove	%eax, %r9d
	cmpq	$100, %rsi
	ja	.L77
	movl	%ebx, %edx
	leaq	80(%rsp), %rcx
	movq	%r10, 56(%rsp)
	movl	%r11d, 52(%rsp)
	movl	%r9d, 48(%rsp)
	movl	%r8d, 44(%rsp)
	movq	%r15, 80(%rsp)
	movq	%rdi, 88(%rsp)
	call	bwg_parser__read_i32_le
	movl	48(%rsp), %r9d
	movl	44(%rsp), %r8d
	movl	%eax, %edx
	leaq	-3(%rsi,%rsi,2), %rax
	movq	56(%rsp), %r10
	movl	52(%rsp), %r11d
	movl	%edx, 8(%rbp,%rax,4)
	movl	%r9d, 12(%rbp,%rax,4)
	movl	%r8d, 16(%rbp,%rax,4)
	jmp	.L42
	.p2align 4,,10
	.p2align 3
.L29:
	movl	%r12d, %ebx
	movl	$5, %edx
.L53:
	xorl	%eax, %eax
	movb	$0, 66(%rsp)
	salq	$32, %rdx
	movw	%ax, 64(%rsp)
	movl	64(%rsp), %eax
	salq	$40, %rax
	orq	%rbx, %rax
	orq	%rdx, %rax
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
.L70:
	cmpl	%ebx, %r12d
	jge	.L51
	movslq	4(%rdi), %rax
	movslq	(%rdi), %rdx
	cmpl	%edx, %eax
	jge	.L78
.L51:
	leaq	.LC19(%rip), %rax
	leaq	96(%rsp), %rcx
	movq	%rax, 96(%rsp)
	leaq	.LC2(%rip), %rax
	movq	%rax, 104(%rsp)
	call	system__assertions__raise_assert_failure
	.p2align 4,,10
	.p2align 3
.L78:
	subq	%rdx, %rax
	addq	$1, %rax
	cmpq	$2147483647, %rax
	jg	.L79
	cmpl	%eax, %ebx
	jg	.L51
	xorl	%edx, %edx
	jmp	.L53
.L35:
	movl	$316, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L40:
	movl	$320, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L77:
	movl	$335, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L76:
	movl	$15, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L73:
	leaq	.LC16(%rip), %rax
.L65:
	movq	%rax, 96(%rsp)
	leaq	96(%rsp), %rcx
	leaq	.LC1(%rip), %rax
	movq	%rax, 104(%rsp)
	call	system__assertions__raise_assert_failure
.L72:
	movl	$317, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L71:
	leaq	.LC15(%rip), %rax
	jmp	.L65
.L69:
	movl	$342, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L75:
	leaq	.LC18(%rip), %rax
.L66:
	movq	%rax, 96(%rsp)
	leaq	96(%rsp), %rcx
	leaq	.LC0(%rip), %rax
	movq	%rax, 104(%rsp)
	call	system__assertions__raise_assert_failure
.L74:
	leaq	.LC17(%rip), %rax
	jmp	.L66
.L27:
	leaq	.LC11(%rip), %rax
	jmp	.L65
.L67:
	movl	$295, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L68:
	movl	$301, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L79:
	movl	$276, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
	nop
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC20:
	.ascii "failed precondition from bwg_parser.adb:357"
	.align 8
.LC21:
	.ascii "failed precondition from bwg_parser.adb:358"
	.align 8
.LC22:
	.ascii "Loop_Invariant failed at bwg_parser.adb:398"
	.align 8
.LC23:
	.ascii "Loop_Invariant failed at bwg_parser.adb:399"
	.align 8
.LC24:
	.ascii "failed postcondition from bwg_parser.adb:360"
	.text
	.align 2
	.p2align 4
	.def	bwg_parser__read_v2_curve;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_parser__read_v2_curve
bwg_parser__read_v2_curve:
.LFB17:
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
	.seh_endprologue
	movq	8(%rcx), %rsi
	movq	(%rcx), %r13
	movq	208(%rsp), %r15
	movl	(%rsi), %r14d
	movl	%r8d, 192(%rsp)
	movl	%edx, %edi
	movb	%r9b, 200(%rsp)
	testl	%r14d, %r14d
	jne	.L120
	movl	4(%rsi), %eax
	cmpl	$67108863, %eax
	jg	.L121
	movb	$0, 4(%r15)
	movdqa	.LC12(%rip), %xmm2
	leaq	8(%r15), %rdx
	leaq	1208(%r15), %rcx
	movl	$0, (%r15)
	movdqa	.LC13(%rip), %xmm1
	movdqa	.LC14(%rip), %xmm0
	.p2align 5
	.p2align 4
	.p2align 3
.L83:
	movups	%xmm2, (%rdx)
	addq	$48, %rdx
	movups	%xmm1, -32(%rdx)
	movups	%xmm0, -16(%rdx)
	cmpq	%rcx, %rdx
	jne	.L83
	cmpl	$182, %eax
	jle	.L84
	leal	-183(%rax), %edx
	cmpl	%edx, %edi
	jg	.L84
	testl	%edi, %edi
	js	.L122
	movl	%edi, %edx
	movzbl	0(%r13,%rdx), %edx
	leal	-2(%rdx), %ecx
	cmpl	$30, %ecx
	ja	.L84
	leal	184(%rdi), %ebx
	movl	%ebx, 32(%rsp)
	cmpl	%ebx, %eax
	jl	.L84
	movl	%eax, %ecx
	leal	(%rdx,%rdx,2), %r8d
	subl	%ebx, %ecx
	sall	$2, %r8d
	addl	$1, %ecx
	cmpl	%ecx, %r8d
	jg	.L84
	cmpb	$0, 200(%rsp)
	je	.L86
	movl	%edx, (%r15)
.L86:
	movl	32(%rsp), %ebx
	subl	$1, %edx
	movl	$1, %ebp
	movq	%rsi, %r12
	leaq	(%rdx,%rdx,2), %rdx
	movl	%edi, 184(%rsp)
	leaq	(%rbx,%rdx,4), %rcx
	movl	$-184, %edx
	movq	%r15, 208(%rsp)
	subl	%edi, %edx
	movq	%rcx, 40(%rsp)
	movl	%edx, 36(%rsp)
	jmp	.L87
	.p2align 4,,10
	.p2align 3
.L129:
	cmpb	$0, 200(%rsp)
	je	.L96
	movl	192(%rsp), %r10d
	imulq	%r10, %rsi
	movl	$-2147483648, %r10d
	cmpq	$-2147483648, %rsi
	jl	.L97
	cmpq	$2147483647, %rsi
	movl	$2147483647, %r10d
	cmovle	%esi, %r10d
.L97:
	movl	$10000, %r11d
	cmpl	%r11d, %edx
	cmovg	%r11d, %edx
	xorl	%r11d, %r11d
	testl	%edx, %edx
	cmovs	%r11d, %edx
	cmpq	$1, %rbp
	setne	%sil
	cmpl	%edx, %r14d
	setg	%r11b
	testb	%r11b, %sil
	cmove	%edx, %r14d
	cmpq	$100, %rbp
	ja	.L123
	movq	208(%rsp), %rsi
	leaq	-3(%rbp,%rbp,2), %rdx
	movl	%r10d, 8(%rsi,%rdx,4)
	movl	%r14d, 12(%rsi,%rdx,4)
	movl	%r9d, 16(%rsi,%rdx,4)
.L96:
	cmpl	$2147483636, %edi
	je	.L124
	cmpq	%rbx, 40(%rsp)
	je	.L125
	addq	$1, %rbp
	addq	$12, %rbx
.L87:
	movl	36(%rsp), %esi
	movl	32(%rsp), %edx
	movl	%ebx, %r15d
	leal	(%rsi,%rbx), %ecx
	addl	%ecx, %edx
	js	.L89
	cmpl	%ecx, %edx
	jb	.L89
	movl	%ebx, %edi
	cmpl	%ebx, %edx
	jne	.L126
	cmpl	$-2147483637, %eax
	jl	.L127
	subl	$11, %eax
	cmpl	%edx, %eax
	jl	.L128
	movl	%ebx, %edx
	leaq	64(%rsp), %rcx
	movq	%r13, 64(%rsp)
	movq	%r12, 72(%rsp)
	call	bwg_parser__read_i32_le
	leal	4(%rbx), %edx
	leaq	64(%rsp), %rcx
	movq	%r13, 64(%rsp)
	movq	%r12, 72(%rsp)
	movslq	%eax, %rsi
	call	bwg_parser__read_i32_le
	movslq	(%r12), %rcx
	leal	8(%rbx), %r9d
	movl	%eax, %edx
	cmpl	%ecx, %r9d
	jl	.L95
	movl	4(%r12), %eax
	cmpl	%eax, %r9d
	jg	.L95
	movzbl	8(%rbx,%r13), %r9d
	cmpl	$20, %r9d
	jle	.L129
	movl	184(%rsp), %edi
	.p2align 4
	.p2align 3
.L84:
	movl	%edi, %edx
	movl	$5, %ecx
.L104:
	xorl	%eax, %eax
	movb	$0, 50(%rsp)
	salq	$32, %rcx
	movw	%ax, 48(%rsp)
	movl	48(%rsp), %eax
	salq	$40, %rax
	orq	%rdx, %rax
	orq	%rcx, %rax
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
.L125:
	leal	12(%r15), %edx
	cmpl	%edx, 184(%rsp)
	jge	.L102
	subq	%rcx, %rax
	addq	$1, %rax
	cmpq	$2147483647, %rax
	jg	.L130
	cmpl	%eax, %edx
	jg	.L102
	xorl	%ecx, %ecx
	jmp	.L104
.L89:
	movl	$398, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L95:
	movl	$404, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L120:
	leaq	.LC20(%rip), %rax
.L119:
	movq	%rax, 80(%rsp)
	leaq	80(%rsp), %rcx
	leaq	.LC1(%rip), %rax
	movq	%rax, 88(%rsp)
	call	system__assertions__raise_assert_failure
.L122:
	movl	$378, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L121:
	leaq	.LC21(%rip), %rax
	jmp	.L119
.L128:
	leaq	.LC23(%rip), %rax
	jmp	.L119
.L127:
	movl	$399, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L126:
	leaq	.LC22(%rip), %rax
	jmp	.L119
.L130:
	movl	$360, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L102:
	leaq	.LC24(%rip), %rax
	leaq	80(%rsp), %rcx
	movq	%rax, 80(%rsp)
	leaq	.LC2(%rip), %rax
	movq	%rax, 88(%rsp)
	call	system__assertions__raise_assert_failure
.L124:
	movl	$446, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L123:
	movl	$439, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
	nop
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC25:
	.ascii "failed precondition from bwg_parser.adb:113"
	.align 8
.LC26:
	.ascii "Loop_Invariant failed at bwg_parser.adb:127"
	.align 8
.LC27:
	.ascii "failed postcondition from bwg_parser.adb:114"
	.text
	.align 2
	.p2align 4
	.def	bwg_parser__read_cstring_desc;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_parser__read_cstring_desc
bwg_parser__read_cstring_desc:
.LFB8:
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
	movq	8(%rcx), %rdi
	movq	(%rcx), %rbp
	movl	(%rdi), %ebx
	movl	%edx, %esi
	testl	%ebx, %ebx
	jne	.L133
	cmpl	$67108863, 4(%rdi)
	jg	.L133
	movq	%r8, %rcx
	movl	$32, %edx
	movl	$4096, %r8d
	call	memset
	movslq	(%rdi), %r8
	movslq	4(%rdi), %r9
	movl	$0, 4096(%rax)
	movq	%rax, %r11
	cmpl	%r9d, %r8d
	jg	.L134
	cmpl	%r9d, %esi
	jg	.L134
	movslq	%esi, %rdx
	movl	%esi, %eax
	xorl	%r10d, %r10d
	addq	%rbp, %rdx
	jmp	.L136
	.p2align 4,,10
	.p2align 3
.L140:
	cmpl	$4096, %ebx
	je	.L145
	leal	1(%rbx), %r10d
	movb	%cl, -1(%r11,%r10)
	movq	%r10, %rbx
	movl	$1, %r10d
.L145:
	cmpl	%eax, %r9d
	je	.L178
	cmpl	$2147483647, %eax
	je	.L179
	addl	$1, %eax
	cmpl	%eax, %r9d
	jl	.L178
	addq	$1, %rdx
	cmpl	%eax, %esi
	jg	.L180
.L136:
	cmpl	%eax, %r8d
	jg	.L181
	movzbl	(%rdx), %ecx
	testb	%cl, %cl
	jne	.L140
	testb	%r10b, %r10b
	je	.L141
	movl	%ebx, 4096(%r11)
.L141:
	cmpl	$2147483647, %eax
	je	.L182
	addl	$1, %eax
	cmpl	%eax, %esi
	jge	.L143
	subq	%r8, %r9
	leaq	1(%r9), %rdx
	cmpq	$2147483647, %rdx
	jg	.L183
	cmpl	%edx, %eax
	jg	.L143
	movl	$1, %r10d
	jmp	.L152
	.p2align 4,,10
	.p2align 3
.L178:
	movl	%esi, %eax
	testb	%r10b, %r10b
	je	.L152
	movl	%ebx, 4096(%r11)
.L134:
	movl	%esi, %eax
	xorl	%r10d, %r10d
.L152:
	xorl	%edx, %edx
	movb	$0, 34(%rsp)
	salq	$32, %r10
	movw	%dx, 32(%rsp)
	movl	32(%rsp), %edx
	salq	$40, %rdx
	orq	%rdx, %rax
	orq	%r10, %rax
	nop
	addq	$72, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	ret
.L180:
	testb	%r10b, %r10b
	je	.L137
	movl	%ebx, 4096(%r11)
.L137:
	leaq	.LC26(%rip), %rax
.L176:
	movq	%rax, 48(%rsp)
	leaq	48(%rsp), %rcx
	leaq	.LC1(%rip), %rax
	movq	%rax, 56(%rsp)
	call	system__assertions__raise_assert_failure
.L181:
	testb	%r10b, %r10b
	je	.L139
	movl	%ebx, 4096(%r11)
.L139:
	movl	$133, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L179:
	testb	%r10b, %r10b
	je	.L149
	movl	%ebx, 4096(%r11)
.L149:
	movl	$147, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L143:
	leaq	.LC27(%rip), %rax
	leaq	48(%rsp), %rcx
	movq	%rax, 48(%rsp)
	leaq	.LC2(%rip), %rax
	movq	%rax, 56(%rsp)
	call	system__assertions__raise_assert_failure
.L133:
	leaq	.LC25(%rip), %rax
	jmp	.L176
.L183:
	movl	$114, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L182:
	movl	$137, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
	nop
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC28:
	.ascii "failed precondition from bwg_parser.adb:74"
	.align 8
.LC30:
	.ascii "Loop_Invariant failed at bwg_parser.adb:93"
	.text
	.align 2
	.p2align 4
	.def	bwg_parser__read_cstring_name.constprop.0;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_parser__read_cstring_name.constprop.0
bwg_parser__read_cstring_name.constprop.0:
.LFB48:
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
	movq	8(%rcx), %rax
	movq	(%rcx), %rsi
	movl	%edx, %ecx
	movl	(%rax), %edx
	testl	%edx, %edx
	jne	.L186
	cmpl	$67108863, 4(%rax)
	jg	.L186
	movl	$0, 256(%r8)
	movl	$538976288, %edi
	movd	%edi, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movups	%xmm0, 224(%r8)
	movups	%xmm0, (%r8)
	movups	%xmm0, 16(%r8)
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
	movups	%xmm0, 239(%r8)
	movl	(%rax), %r11d
	movl	4(%rax), %r10d
	movl	%ecx, %eax
	cmpl	%ecx, %r11d
	cmovge	%r11d, %eax
	cmpl	%eax, %r10d
	jge	.L227
.L184:
	nop
	addq	$48, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	ret
	.p2align 4,,10
	.p2align 3
.L227:
	movl	%r10d, %ebx
	xorl	%eax, %eax
	subl	%ecx, %ebx
	seto	%al
	jo	.L191
	cmpl	$2147483647, %ebx
	je	.L191
	addl	$1, %ebx
	cmpl	$254, %ebx
	jg	.L204
	testl	%ebx, %ebx
	js	.L228
	je	.L184
.L192:
	movq	%r8, %r9
	xorl	%edi, %edi
	jmp	.L203
	.p2align 4,,10
	.p2align 3
.L202:
	addl	$1, %eax
	movb	%dl, (%r9)
	movl	$1, %edi
	addq	$1, %r9
	cmpl	%eax, %ebx
	jle	.L225
.L203:
	movl	%ecx, %edx
	addl	%eax, %edx
	jo	.L195
	cmpl	%edx, %r10d
	jl	.L229
	cmpl	%edx, %r11d
	jg	.L230
	movslq	%edx, %rdx
	movzbl	(%rsi,%rdx), %edx
	testb	%dl, %dl
	jne	.L202
	testb	%dil, %dil
	je	.L184
.L225:
	movl	%eax, 256(%r8)
	nop
	addq	$48, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	ret
	.p2align 4,,10
	.p2align 3
.L204:
	movl	$255, %ebx
	jmp	.L192
.L195:
	testb	%dil, %dil
	je	.L197
	movl	%eax, 256(%r8)
.L197:
	movl	$93, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L229:
	testb	%dil, %dil
	je	.L199
	movl	%eax, 256(%r8)
.L199:
	leaq	.LC30(%rip), %rax
.L226:
	movq	%rax, 32(%rsp)
	leaq	32(%rsp), %rcx
	leaq	.LC0(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
.L230:
	testb	%dil, %dil
	je	.L201
	movl	%eax, 256(%r8)
.L201:
	movl	$97, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L186:
	leaq	.LC28(%rip), %rax
	jmp	.L226
.L191:
	movl	$86, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L228:
	movl	$87, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
	nop
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC32:
	.ascii "Loop_Invariant failed at bwg_parser.adb:1008"
	.align 8
.LC33:
	.ascii "Loop_Invariant failed at bwg_parser.adb:1010"
	.align 8
.LC34:
	.ascii "Loop_Variant failed at bwg_parser.adb:1011"
	.align 8
.LC35:
	.ascii "failed precondition from bwg_parser.adb:891"
	.align 8
.LC36:
	.ascii "Loop_Invariant failed at bwg_parser.adb:918"
	.align 8
.LC37:
	.ascii "failed precondition from bwg_parser.adb:157"
	.align 8
.LC38:
	.ascii "Loop_Invariant failed at bwg_parser.adb:170"
	.align 8
.LC39:
	.ascii "Loop_Variant failed at bwg_parser.adb:172"
	.align 8
.LC40:
	.ascii "failed postcondition from bwg_parser.adb:158"
	.align 8
.LC41:
	.ascii "Loop_Invariant failed at bwg_parser.adb:938"
	.align 8
.LC42:
	.ascii "Loop_Invariant failed at bwg_parser.adb:939"
	.align 8
.LC43:
	.ascii "Loop_Invariant failed at bwg_parser.adb:948"
	.align 8
.LC44:
	.ascii "failed postcondition from bwg_parser.adb:892"
	.align 8
.LC3:
	.long	1
	.long	41
	.text
	.align 2
	.p2align 4
	.def	bwg_parser__scan_presets___wrapped_statements.7;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_parser__scan_presets___wrapped_statements.7
bwg_parser__scan_presets___wrapped_statements.7:
.LFB30:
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
	cmpq	$-81920, %r11
	jne	.LPSRL0
	orb	$0, -504(%rsp,%r11)
	subq	$70136, %rsp
	.seh_stackalloc	70136
	movaps	%xmm6, 70064(%rsp)
	.seh_savexmm	%xmm6, 70064
	movaps	%xmm7, 70080(%rsp)
	.seh_savexmm	%xmm7, 70080
	movaps	%xmm8, 70096(%rsp)
	.seh_savexmm	%xmm8, 70096
	movaps	%xmm9, 70112(%rsp)
	.seh_savexmm	%xmm9, 70112
	.seh_endprologue
	movq	24(%r10), %rax
	movl	8(%rax), %ebx
	movq	%r10, %rsi
	cmpb	$1, (%rax)
	je	.L374
	movl	$852, 60(%rsp)
	movl	$1300, %r12d
	movl	$16, 56(%rsp)
.L232:
	movl	$538976288, %eax
	movb	$0, 1444(%rsp)
	movl	$1, %edx
	movl	$0, 1440(%rsp)
	movd	%eax, %xmm9
	leaq	1452(%rsp), %rax
	pshufd	$0, %xmm9, %xmm9
	movdqa	%xmm9, %xmm0
	.p2align 4
	.p2align 3
.L233:
	leaq	-1(%rdx), %rcx
	addq	$268, %rax
	imulq	$268, %rcx, %rcx
	movl	$0, 1448(%rsp,%rcx)
	imulq	$268, %rdx, %rcx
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
	movl	$0, 1444(%rsp,%rcx)
	cmpq	$257, %rdx
	jne	.L233
	movq	16(%rsi), %rcx
	movl	$68616, %r8d
	leaq	1440(%rsp), %rdx
	call	memcpy
	movq	8(%rsi), %r8
	movq	8(%r8), %rax
	movslq	4(%rax), %rcx
	movslq	(%rax), %r9
	cmpl	%r9d, %ecx
	jl	.L336
	movslq	%ecx, %rax
	movslq	%r9d, %rdx
	subq	%rdx, %rax
	addq	$1, %rax
	cmpq	$2147483647, %rax
	jg	.L375
	movq	24(%rsi), %rdx
	xorl	%r10d, %r10d
	cmpl	%eax, 8(%rdx)
	jge	.L334
.L394:
	movdqa	.LC13(%rip), %xmm7
	movdqa	.LC14(%rip), %xmm6
	movdqa	.LC12(%rip), %xmm8
	jmp	.L236
	.p2align 4,,10
	.p2align 3
.L382:
	movslq	%ecx, %rdx
	movslq	%r9d, %rax
	subq	%rax, %rdx
	addq	$1, %rdx
	cmpq	$2147483647, %rdx
	jg	.L239
	movl	%edx, %eax
	cmpl	%edx, %ebx
	jge	.L240
.L241:
	subl	%ebx, %eax
	jo	.L243
	cmpl	$4, %eax
	jle	.L240
	movq	24(%rsi), %rax
	cmpl	%ebx, 8(%rax)
	jg	.L376
	cmpl	%ecx, %r9d
	jg	.L246
	subq	%r9, %rcx
	leaq	1(%rcx), %rax
	cmpq	$2147483647, %rax
	jg	.L377
.L246:
	movq	16(%rsi), %rax
	cmpl	$256, (%rax)
	jg	.L378
	testb	%r10b, %r10b
	je	.L248
	cmpl	%edi, %ebx
	jle	.L379
.L248:
	movdqu	(%r8), %xmm0
	movl	%ebx, %edx
	leaq	80(%rsp), %rcx
	movaps	%xmm0, 80(%rsp)
	call	bwg_parser__read_u32_le
	movl	%eax, %r13d
	cmpl	$2147483643, %ebx
	jg	.L380
	movq	8(%rsi), %r8
	leal	4(%rbx), %eax
	movq	8(%r8), %rdx
	movslq	(%rdx), %r9
	cmpl	%eax, %r9d
	jg	.L250
	movslq	4(%rdx), %rcx
	cmpl	%eax, %ecx
	jl	.L250
	leal	-5(%r13), %edx
	cmpl	$3631334, %edx
	ja	.L343
	movslq	%eax, %r10
	movslq	%r9d, %r11
	movslq	%ecx, %rax
	movq	(%r8), %rdx
	subq	%r11, %rax
	subq	(%rsi), %r10
	addq	$1, %rax
	cmpb	$0, (%rdx,%r10)
	je	.L253
	cmpq	$2147483647, %rax
	jg	.L258
	subl	%ebx, %eax
	jo	.L256
	testl	%eax, %eax
	js	.L258
	cmpl	%r13d, %eax
	jb	.L343
	movl	%r13d, %r11d
	addl	%ebx, %r11d
	jo	.L381
.L325:
	movl	%ebx, %edi
	movl	$1, %r10d
	movl	%r11d, %ebx
.L236:
	cmpl	%ecx, %r9d
	jle	.L382
	testl	%ebx, %ebx
	jns	.L240
	xorl	%eax, %eax
	jmp	.L241
	.p2align 4,,10
	.p2align 3
.L253:
	cmpq	$2147483647, %rax
	jg	.L383
	subl	%ebx, %eax
	jo	.L265
	cmpl	%r12d, %eax
	jl	.L343
	movaps	%xmm9, 448(%rsp)
	movl	60(%rsp), %eax
	xorl	%r14d, %r14d
	movl	$0, 480(%rsp)
	movaps	%xmm9, 224(%rsp)
	addl	%ebx, %eax
	movaps	%xmm9, 240(%rsp)
	seto	%r14b
	movaps	%xmm9, 256(%rsp)
	movaps	%xmm9, 272(%rsp)
	movaps	%xmm9, 288(%rsp)
	movaps	%xmm9, 304(%rsp)
	movaps	%xmm9, 320(%rsp)
	movaps	%xmm9, 336(%rsp)
	movaps	%xmm9, 352(%rsp)
	movaps	%xmm9, 368(%rsp)
	movaps	%xmm9, 384(%rsp)
	movaps	%xmm9, 400(%rsp)
	movaps	%xmm9, 416(%rsp)
	movaps	%xmm9, 432(%rsp)
	movups	%xmm9, 463(%rsp)
	jo	.L384
	movq	8(%rsi), %rdx
	movq	8(%rdx), %rcx
	cmpl	%eax, (%rcx)
	jg	.L270
	cmpl	%eax, 4(%rcx)
	jl	.L270
	movq	(%rdx), %rcx
	cltq
	subq	(%rsi), %rax
	movzbl	(%rcx,%rax), %ebp
	testl	%ebp, %ebp
	je	.L343
	cmpl	%ebp, 56(%rsp)
	jl	.L343
	cmpl	$2147483643, %ebx
	je	.L385
	movdqu	(%rdx), %xmm0
	leaq	224(%rsp), %r8
	leal	5(%rbx), %edx
	leaq	80(%rsp), %rcx
	movaps	%xmm0, 80(%rsp)
	call	bwg_parser__read_cstring_name.constprop.0
	movq	16(%rsi), %r15
	movl	(%r15), %eax
	cmpl	$255, %eax
	jg	.L275
	leal	1(%rax), %edi
	cmpl	$256, %edi
	ja	.L386
	movl	%edi, (%r15)
	cmpl	$255, %eax
	ja	.L387
	leaq	-1(%rdi), %rax
	movl	$260, %r8d
	leaq	224(%rsp), %rdx
	imulq	$268, %rax, %rax
	imulq	$268, %rdi, %rdi
	movl	%ebx, 8(%r15,%rax)
	leaq	12(%r15,%rax), %rcx
	call	memcpy
	movl	%ebp, 4(%r15,%rdi)
.L278:
	movq	8(%rsi), %r8
	movq	24(%rsi), %rax
	movq	8(%r8), %rdi
	cmpb	$0, 12(%rax)
	jne	.L388
	movslq	4(%rdi), %rcx
	movslq	(%rdi), %r9
	cmpl	%r9d, %ecx
	jl	.L326
	movslq	%ecx, %r14
	movslq	%r9d, %rax
	subq	%rax, %r14
	addq	$1, %r14
	cmpq	$2147483647, %r14
	jg	.L327
.L326:
	subl	%ebx, %r14d
	jo	.L329
	testl	%r14d, %r14d
	js	.L327
	cmpl	%r13d, %r14d
	jb	.L343
	movl	%r13d, %r11d
	addl	%ebx, %r11d
	jno	.L325
	movl	$1072, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
	.p2align 4,,10
	.p2align 3
.L275:
	movb	$1, 4(%r15)
	jmp	.L278
.L388:
	movl	(%rdi), %edx
	movq	(%r8), %r14
	testl	%edx, %edx
	jne	.L281
	movl	4(%rdi), %r10d
	cmpl	$67108863, %r10d
	jg	.L281
	movzbl	(%rax), %ebp
	cmpb	$1, %bpl
	je	.L389
	movl	$852, %ecx
	movl	$1300, %r15d
	movl	$16, %r8d
.L282:
	movb	$0, 228(%rsp)
	leaq	232(%rsp), %rax
	leaq	1432(%rsp), %rdx
	movl	$0, 224(%rsp)
	.p2align 5
	.p2align 4
	.p2align 3
.L283:
	movups	%xmm8, (%rax)
	addq	$48, %rax
	movups	%xmm7, -32(%rax)
	movups	%xmm6, -16(%rax)
	cmpq	%rdx, %rax
	jne	.L283
	movl	$0, 208(%rsp)
	pxor	%xmm0, %xmm0
	movaps	%xmm0, 112(%rsp)
	movaps	%xmm0, 128(%rsp)
	movaps	%xmm0, 144(%rsp)
	movaps	%xmm0, 160(%rsp)
	movaps	%xmm0, 176(%rsp)
	movaps	%xmm0, 192(%rsp)
	testl	%r10d, %r10d
	js	.L343
	leal	1(%r10), %eax
	cmpl	%r15d, %eax
	jl	.L343
	leal	-1(%r15), %edx
	movl	%r10d, %eax
	subl	%edx, %eax
	cmpl	%eax, %ebx
	jg	.L343
	movl	%ebx, %eax
	addl	%ecx, %eax
	js	.L286
	cmpl	%r10d, %eax
	jg	.L286
	movslq	%ebx, %rax
	movl	%ecx, %ecx
	addq	%r14, %rax
	movzbl	(%rax,%rcx), %r13d
	testl	%r13d, %r13d
	je	.L343
	cmpl	%r8d, %r13d
	jg	.L343
	leaq	112(%rsp), %rcx
	leal	276(%rbx), %r11d
	movl	$1, %edx
	movl	$36, %r8d
	movl	%r11d, %eax
	jmp	.L288
	.p2align 4,,10
	.p2align 3
.L393:
	movl	%eax, (%rcx)
	cmpl	%edx, %r13d
	je	.L390
	addl	$1, %edx
	cmpl	%edx, %r13d
	jl	.L391
	leal	(%r8,%r11), %eax
	addq	$4, %rcx
	addl	$36, %r8d
	cmpl	$2147483643, %eax
	jg	.L392
.L288:
	addl	$4, %eax
	js	.L290
	cmpl	%eax, %r10d
	jl	.L290
	movl	%eax, %eax
	movzbl	(%r14,%rax), %eax
	cmpl	$10, %eax
	jle	.L393
	.p2align 4
	.p2align 3
.L343:
	movb	$4, 32(%rsi)
.L231:
	movaps	70064(%rsp), %xmm6
	movaps	70080(%rsp), %xmm7
	movaps	70096(%rsp), %xmm8
	movaps	70112(%rsp), %xmm9
	nop
	addq	$70136, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
.L336:
	movq	24(%rsi), %rdx
	xorl	%eax, %eax
	xorl	%r10d, %r10d
	cmpl	%eax, 8(%rdx)
	jl	.L394
.L334:
	movb	$7, 32(%rsi)
	jmp	.L231
.L374:
	movl	$1176, 60(%rsp)
	movl	$1644, %r12d
	movl	$25, 56(%rsp)
	jmp	.L232
.L389:
	movl	$1176, %ecx
	movl	$1644, %r15d
	movl	$25, %r8d
	jmp	.L282
.L240:
	movq	16(%rsi), %rax
	movl	(%rax), %eax
	testl	%eax, %eax
	je	.L334
	movb	$0, 32(%rsi)
	jmp	.L231
.L390:
	movl	(%rdi), %edx
	testl	%edx, %edx
	jne	.L294
	cmpl	$67108863, %r10d
	jg	.L294
	testl	%r10d, %r10d
	js	.L343
	addl	%ebx, %r15d
	cmpl	%r10d, %r15d
	jg	.L343
	testl	%r15d, %r15d
	js	.L395
	movl	%r10d, %ecx
	movl	%r15d, %eax
	movl	%r15d, %r11d
	subl	%r15d, %ecx
	addq	%rax, %rcx
	jmp	.L298
.L301:
	cmpl	%eax, %r10d
	je	.L343
	cmpq	%rax, %rcx
	je	.L343
	addq	$1, %rax
	cmpl	%r15d, %eax
	jl	.L296
	cmpl	%r11d, %eax
	jle	.L297
	movl	%eax, %r11d
.L298:
	cmpb	$0, (%r14,%rax)
	jne	.L301
	addl	$1, %r11d
	cmpl	%r11d, %r15d
	jge	.L302
	addl	$1, %r10d
	cmpl	%r11d, %r10d
	jl	.L302
	movl	%edx, 64(%rsp)
	movl	%r11d, %edx
	movq	%rsi, %r11
	movl	%ebx, %esi
	movl	%r12d, 68(%rsp)
	movl	$1, %r12d
	jmp	.L305
.L400:
	movslq	%eax, %r9
	movslq	%r8d, %rbx
	subq	%rbx, %r9
	addq	$1, %r9
	cmpq	$2147483647, %r9
	jg	.L396
.L307:
	cmpl	%edx, %r9d
	jl	.L306
	movl	108(%rsp,%r12,4), %r9d
	leal	6(%r9,%r9,4), %ebx
	imull	$14, %r9d, %r9d
	addl	$36, %r9d
	cmpb	$1, %bpl
	cmove	%r9d, %ebx
	subl	$1, %ebx
	jns	.L397
.L313:
	cmpl	%r12d, %r13d
	je	.L398
	addq	$1, %r12
	cmpl	%r12d, %r13d
	jl	.L399
.L305:
	cmpl	%edx, %esi
	jge	.L306
	movslq	4(%rdi), %rax
	movslq	(%rdi), %r8
	cmpl	%r8d, %eax
	jge	.L400
	xorl	%r9d, %r9d
	jmp	.L307
.L398:
	movl	%esi, %ebx
	movq	%r11, %rsi
	movl	%edx, %r11d
	movl	68(%rsp), %r12d
	movl	64(%rsp), %edx
	cmpl	%r11d, %ebx
	jge	.L322
	movslq	4(%rdi), %rax
	movslq	(%rdi), %rcx
	cmpl	%ecx, %eax
	jl	.L323
	subq	%rcx, %rax
	addq	$1, %rax
	cmpq	$2147483647, %rax
	jg	.L324
	movl	%eax, %edx
.L323:
	cmpl	%r11d, %edx
	jl	.L322
	movq	8(%rsi), %r8
	movq	8(%r8), %rax
	movslq	4(%rax), %rcx
	movslq	(%rax), %r9
	jmp	.L325
.L397:
	movq	%r12, 72(%rsp)
	movq	%r11, %r15
	movq	%rdi, %r12
	movl	$-1, %edi
	jmp	.L312
	.p2align 4,,10
	.p2align 3
.L404:
	subq	%r8, %rax
	addq	$1, %rax
	cmpq	$2147483647, %rax
	jg	.L401
.L315:
	cmpl	%edx, %eax
	jl	.L314
	movq	%r14, 80(%rsp)
	movq	%r12, 88(%rsp)
	cmpb	$1, %bpl
	je	.L402
	leaq	224(%rsp), %rax
	xorl	%r9d, %r9d
	movl	$1, %r8d
	movq	%rax, 32(%rsp)
	leaq	80(%rsp), %rcx
	call	bwg_parser__read_v2_curve
	movl	%eax, %edx
	shrq	$32, %rax
.L319:
	testb	%al, %al
	jne	.L370
	addl	$1, %edi
	cmpl	%edi, %ebx
	je	.L403
	cmpl	%edx, %esi
	jge	.L314
	movslq	4(%r12), %rax
	movslq	(%r12), %r8
.L312:
	cmpl	%r8d, %eax
	jge	.L404
	xorl	%eax, %eax
	jmp	.L315
	.p2align 4,,10
	.p2align 3
.L402:
	leaq	224(%rsp), %r9
	xorl	%r8d, %r8d
	leaq	80(%rsp), %rcx
	call	bwg_parser__read_v3_curve
	movl	%eax, %edx
	shrq	$32, %rax
	jmp	.L319
.L370:
	movq	%r15, %rsi
	jmp	.L343
.L403:
	movq	%r12, %rdi
	movq	%r15, %r11
	movq	72(%rsp), %r12
	jmp	.L313
.L290:
	movl	$921, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L314:
	leaq	.LC43(%rip), %rax
.L373:
	movq	%rax, 96(%rsp)
	leaq	96(%rsp), %rcx
	leaq	.LC1(%rip), %rax
	movq	%rax, 104(%rsp)
	call	system__assertions__raise_assert_failure
.L401:
	movl	$948, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L302:
	leaq	.LC40(%rip), %rax
.L372:
	movq	%rax, 96(%rsp)
	leaq	96(%rsp), %rcx
	leaq	.LC2(%rip), %rax
	movq	%rax, 104(%rsp)
	call	system__assertions__raise_assert_failure
.L395:
	movl	$174, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L294:
	leaq	.LC37(%rip), %rax
	jmp	.L373
	.p2align 4,,10
	.p2align 3
.L243:
	movl	$1007, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L396:
	movl	$939, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
	.p2align 4,,10
	.p2align 3
.L392:
	movl	$921, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L297:
	leaq	.LC39(%rip), %rax
	leaq	96(%rsp), %rcx
	movq	%rax, 96(%rsp)
	leaq	.LC3(%rip), %rax
	movq	%rax, 104(%rsp)
	call	system__assertions__raise_assert_failure
.L296:
	leaq	.LC38(%rip), %rax
	jmp	.L373
.L379:
	leaq	.LC34(%rip), %rax
	leaq	96(%rsp), %rcx
	movq	%rax, 96(%rsp)
	leaq	.LC0(%rip), %rax
	movq	%rax, 104(%rsp)
	call	system__assertions__raise_assert_failure
.L378:
	leaq	.LC33(%rip), %rax
	jmp	.L372
.L286:
	movl	$911, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L391:
	leaq	.LC36(%rip), %rax
	jmp	.L373
.L384:
	movl	$1034, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L265:
	movl	$1028, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L383:
	movl	$1028, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L381:
	movl	$1027, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L256:
	movl	$1023, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L258:
	movl	$1023, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L250:
	movl	$1014, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L380:
	movl	$1014, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L322:
	leaq	.LC44(%rip), %rax
	jmp	.L372
.L324:
	movl	$892, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L306:
	leaq	.LC42(%rip), %rax
	jmp	.L373
.L399:
	leaq	.LC41(%rip), %rax
	jmp	.L373
.L377:
	movl	$1009, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L376:
	leaq	.LC32(%rip), %rax
	jmp	.L372
.L375:
	movl	$1002, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L239:
	movl	$1007, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L281:
	leaq	.LC35(%rip), %rax
	jmp	.L373
.L329:
	movl	$1068, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L327:
	movl	$1068, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L387:
	movl	$1045, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L386:
	movl	$1044, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L385:
	movl	$1041, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L270:
	movl	$1034, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
	nop
	.seh_endproc
	.align 2
	.p2align 4
	.def	bwg_parser__reset_preset;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_parser__reset_preset
bwg_parser__reset_preset:
.LFB20:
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
	movaps	%xmm6, 96(%rsp)
	.seh_savexmm	%xmm6, 96
	.seh_endprologue
	movl	$538976288, %eax
	movl	$32, %edx
	movl	$4096, %r8d
	movd	%eax, %xmm6
	pshufd	$0, %xmm6, %xmm6
	movl	$0, 256(%rcx)
	movq	%rcx, %rdi
	leaq	260(%rcx), %rcx
	movups	%xmm6, -36(%rcx)
	leaq	11900(%rdi), %rsi
	leaq	15516(%rdi), %r13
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
	movq	%rsi, 64(%rsp)
	leaq	13100(%rdi), %rsi
	leaq	15524(%rdi), %rax
	movq	%rsi, 72(%rsp)
	leaq	10692(%rdi), %rsi
	movq	.LC46(%rip), %xmm3
	leaq	16724(%rdi), %rdx
	movq	%rax, 40(%rsp)
	leaq	14316(%rdi), %rax
	movdqa	.LC12(%rip), %xmm2
	movb	$0, 4364(%rdi)
	movdqa	.LC13(%rip), %xmm1
	movq	%rsi, 80(%rsp)
	movdqa	.LC14(%rip), %xmm0
	movq	$0, 4356(%rdi)
	movl	$1024, 4368(%rdi)
	movl	$0, 4628(%rdi)
	movq	$1, 32(%rsp)
	movq	%rax, 48(%rsp)
	leaq	13108(%rdi), %rax
	movq	%rax, 56(%rsp)
	leaq	14308(%rdi), %rax
	movups	%xmm6, 4596(%rdi)
	movups	%xmm6, 4372(%rdi)
	movups	%xmm6, 4388(%rdi)
	movups	%xmm6, 4404(%rdi)
	movups	%xmm6, 4420(%rdi)
	movups	%xmm6, 4436(%rdi)
	movups	%xmm6, 4452(%rdi)
	movups	%xmm6, 4468(%rdi)
	movups	%xmm6, 4484(%rdi)
	movups	%xmm6, 4500(%rdi)
	movups	%xmm6, 4516(%rdi)
	movups	%xmm6, 4532(%rdi)
	movups	%xmm6, 4548(%rdi)
	movups	%xmm6, 4564(%rdi)
	movups	%xmm6, 4580(%rdi)
	movups	%xmm6, 4611(%rdi)
.L426:
	imulq	$120812, 32(%rsp), %rcx
	movq	40(%rsp), %rbx
	leaq	-9672(%rbx), %r8
	movl	$0, -116180(%rdi,%rcx)
	movq	%xmm3, -10888(%rbx)
	movl	$0, -116168(%rdi,%rcx)
	movb	$0, -116164(%rdi,%rcx)
	leaq	-10872(%rbx), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L406:
	movups	%xmm2, (%rcx)
	addq	$48, %rcx
	movups	%xmm1, -32(%rcx)
	movups	%xmm0, -16(%rcx)
	cmpq	%r8, %rcx
	jne	.L406
	imulq	$120812, 32(%rsp), %rcx
	movq	40(%rsp), %rsi
	leaq	-8464(%rsi), %r8
	movl	$0, -114960(%rdi,%rcx)
	movb	$0, -114956(%rdi,%rcx)
	leaq	-9664(%rsi), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L407:
	movups	%xmm2, (%rcx)
	addq	$48, %rcx
	movups	%xmm1, -32(%rcx)
	movups	%xmm0, -16(%rcx)
	cmpq	%r8, %rcx
	jne	.L407
	imulq	$120812, 32(%rsp), %rcx
	movq	40(%rsp), %rbx
	leaq	-7256(%rbx), %r8
	movl	$0, -113752(%rdi,%rcx)
	movb	$0, -113748(%rdi,%rcx)
	leaq	-8456(%rbx), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L408:
	movups	%xmm2, (%rcx)
	addq	$48, %rcx
	movups	%xmm1, -32(%rcx)
	movups	%xmm0, -16(%rcx)
	cmpq	%r8, %rcx
	jne	.L408
	imulq	$120812, 32(%rsp), %rcx
	movq	40(%rsp), %rsi
	leaq	-6048(%rsi), %r8
	movl	$0, -112544(%rdi,%rcx)
	movb	$0, -112540(%rdi,%rcx)
	leaq	-7248(%rsi), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L409:
	movups	%xmm2, (%rcx)
	addq	$48, %rcx
	movups	%xmm1, -32(%rcx)
	movups	%xmm0, -16(%rcx)
	cmpq	%r8, %rcx
	jne	.L409
	imulq	$120812, 32(%rsp), %rcx
	movq	40(%rsp), %rbx
	leaq	-4840(%rbx), %r8
	movl	$0, -111336(%rdi,%rcx)
	movb	$0, -111332(%rdi,%rcx)
	leaq	-6040(%rbx), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L410:
	movups	%xmm2, (%rcx)
	addq	$48, %rcx
	movups	%xmm1, -32(%rcx)
	movups	%xmm0, -16(%rcx)
	cmpq	%r8, %rcx
	jne	.L410
	imulq	$120812, 32(%rsp), %rcx
	movq	40(%rsp), %rsi
	leaq	-3632(%rsi), %r8
	movl	$0, -110128(%rdi,%rcx)
	movb	$0, -110124(%rdi,%rcx)
	movq	80(%rsp), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L411:
	movups	%xmm2, (%rcx)
	addq	$48, %rcx
	movups	%xmm1, -32(%rcx)
	movups	%xmm0, -16(%rcx)
	cmpq	%r8, %rcx
	jne	.L411
	imulq	$120812, 32(%rsp), %rcx
	movq	72(%rsp), %r8
	movl	$0, -108920(%rdi,%rcx)
	movb	$0, -108916(%rdi,%rcx)
	movq	64(%rsp), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L412:
	movups	%xmm2, (%rcx)
	addq	$48, %rcx
	movups	%xmm1, -32(%rcx)
	movups	%xmm0, -16(%rcx)
	cmpq	%r8, %rcx
	jne	.L412
	imulq	$120812, 32(%rsp), %rcx
	movl	$0, -107712(%rdi,%rcx)
	movb	$0, -107708(%rdi,%rcx)
	movq	56(%rsp), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L413:
	movups	%xmm2, (%rcx)
	addq	$48, %rcx
	movups	%xmm1, -32(%rcx)
	movups	%xmm0, -16(%rcx)
	cmpq	%rax, %rcx
	jne	.L413
	imulq	$120812, 32(%rsp), %rcx
	movl	$0, -106504(%rdi,%rcx)
	movb	$0, -106500(%rdi,%rcx)
	movq	48(%rsp), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L414:
	movups	%xmm2, (%rcx)
	addq	$48, %rcx
	movups	%xmm1, -32(%rcx)
	movups	%xmm0, -16(%rcx)
	cmpq	%r13, %rcx
	jne	.L414
	imulq	$120812, 32(%rsp), %rcx
	movl	$0, -105296(%rdi,%rcx)
	movb	$0, -105292(%rdi,%rcx)
	movq	40(%rsp), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L415:
	movups	%xmm2, (%rcx)
	addq	$48, %rcx
	movups	%xmm1, -32(%rcx)
	movups	%xmm0, -16(%rcx)
	cmpq	%rdx, %rcx
	jne	.L415
	movq	40(%rsp), %r14
	movq	%rdx, 88(%rsp)
	movl	$1, %r15d
	leaq	12072(%r14), %rcx
	leaq	10864(%r14), %r12
	leaq	9656(%r14), %rbp
	leaq	8448(%r14), %rsi
	leaq	7240(%r14), %rbx
	leaq	6032(%r14), %r11
	leaq	4824(%r14), %r10
	leaq	3616(%r14), %r9
	leaq	2408(%r14), %r8
	movq	32(%rsp), %r14
	subq	$1, %r14
	imulq	$120812, %r14, %r14
.L425:
	imulq	$10872, %r15, %rdx
	addq	%r14, %rdx
	movl	$0, 5852(%rdi,%rdx)
	movb	$0, 5856(%rdi,%rdx)
	leaq	-10864(%rcx), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L416:
	movups	%xmm2, (%rdx)
	addq	$48, %rdx
	movups	%xmm1, -32(%rdx)
	movups	%xmm0, -16(%rdx)
	cmpq	%r8, %rdx
	jne	.L416
	imulq	$10872, %r15, %rdx
	addq	%r14, %rdx
	movl	$0, 7060(%rdi,%rdx)
	movb	$0, 7064(%rdi,%rdx)
	leaq	-9656(%rcx), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L417:
	movups	%xmm2, (%rdx)
	addq	$48, %rdx
	movups	%xmm1, -32(%rdx)
	movups	%xmm0, -16(%rdx)
	cmpq	%r9, %rdx
	jne	.L417
	imulq	$10872, %r15, %rdx
	addq	%r14, %rdx
	movl	$0, 8268(%rdi,%rdx)
	movb	$0, 8272(%rdi,%rdx)
	leaq	-8448(%rcx), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L418:
	movups	%xmm2, (%rdx)
	addq	$48, %rdx
	movups	%xmm1, -32(%rdx)
	movups	%xmm0, -16(%rdx)
	cmpq	%r10, %rdx
	jne	.L418
	imulq	$10872, %r15, %rdx
	addq	%r14, %rdx
	movl	$0, 9476(%rdi,%rdx)
	movb	$0, 9480(%rdi,%rdx)
	leaq	-7240(%rcx), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L419:
	movups	%xmm2, (%rdx)
	addq	$48, %rdx
	movups	%xmm1, -32(%rdx)
	movups	%xmm0, -16(%rdx)
	cmpq	%rdx, %r11
	jne	.L419
	imulq	$10872, %r15, %rdx
	addq	%r14, %rdx
	movl	$0, 10684(%rdi,%rdx)
	movb	$0, 10688(%rdi,%rdx)
	leaq	-6032(%rcx), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L420:
	movups	%xmm2, (%rdx)
	addq	$48, %rdx
	movups	%xmm1, -32(%rdx)
	movups	%xmm0, -16(%rdx)
	cmpq	%rbx, %rdx
	jne	.L420
	imulq	$10872, %r15, %rdx
	addq	%r14, %rdx
	movl	$0, 11892(%rdi,%rdx)
	movb	$0, 11896(%rdi,%rdx)
	leaq	-4824(%rcx), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L421:
	movups	%xmm2, (%rdx)
	addq	$48, %rdx
	movups	%xmm1, -32(%rdx)
	movups	%xmm0, -16(%rdx)
	cmpq	%rdx, %rsi
	jne	.L421
	imulq	$10872, %r15, %rdx
	addq	%r14, %rdx
	movl	$0, 13100(%rdi,%rdx)
	movb	$0, 13104(%rdi,%rdx)
	leaq	-3616(%rcx), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L422:
	movups	%xmm2, (%rdx)
	addq	$48, %rdx
	movups	%xmm1, -32(%rdx)
	movups	%xmm0, -16(%rdx)
	cmpq	%rbp, %rdx
	jne	.L422
	imulq	$10872, %r15, %rdx
	addq	%r14, %rdx
	movl	$0, 14308(%rdi,%rdx)
	movb	$0, 14312(%rdi,%rdx)
	leaq	-2408(%rcx), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L423:
	movups	%xmm2, (%rdx)
	addq	$48, %rdx
	movups	%xmm1, -32(%rdx)
	movups	%xmm0, -16(%rdx)
	cmpq	%r12, %rdx
	jne	.L423
	addq	$1, %r15
	imulq	$10872, %r15, %rdx
	addq	%r14, %rdx
	movl	$0, 4644(%rdi,%rdx)
	movb	$0, 4648(%rdi,%rdx)
	leaq	-1200(%rcx), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L424:
	movups	%xmm2, (%rdx)
	addq	$48, %rdx
	movups	%xmm1, -32(%rdx)
	movups	%xmm0, -16(%rdx)
	cmpq	%rdx, %rcx
	jne	.L424
	addq	$10872, %rcx
	addq	$10872, %r12
	addq	$10872, %rbp
	addq	$10872, %rsi
	addq	$10872, %rbx
	addq	$10872, %r11
	addq	$10872, %r10
	addq	$10872, %r9
	addq	$10872, %r8
	cmpq	$11, %r15
	jne	.L425
	addq	$1, 32(%rsp)
	movq	88(%rsp), %rdx
	addq	$120812, %r13
	addq	$120812, %rax
	addq	$120812, 40(%rsp)
	movq	32(%rsp), %rsi
	addq	$120812, 48(%rsp)
	addq	$120812, %rdx
	addq	$120812, 56(%rsp)
	addq	$120812, 64(%rsp)
	addq	$120812, 72(%rsp)
	addq	$120812, 80(%rsp)
	cmpq	$26, %rsi
	jne	.L426
	movaps	96(%rsp), %xmm6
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
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC47:
	.ascii "Loop_Invariant failed at bwg_parser.adb:552"
	.align 8
.LC48:
	.ascii "Loop_Invariant failed at bwg_parser.adb:585"
	.align 8
.LC49:
	.ascii "Loop_Invariant failed at bwg_parser.adb:586"
	.align 8
.LC50:
	.ascii "Loop_Invariant failed at bwg_parser.adb:595"
	.text
	.align 2
	.p2align 4
	.def	bwg_parser__parse_v3_preset___wrapped_statements.2;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_parser__parse_v3_preset___wrapped_statements.2
bwg_parser__parse_v3_preset___wrapped_statements.2:
.LFB22:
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
	orb	$0, -14808(%rsp)
	subq	$2520, %rsp
	.seh_stackalloc	2520
	.seh_endprologue
	movdqa	.LC12(%rip), %xmm0
	movdqa	.LC13(%rip), %xmm1
	movdqa	.LC14(%rip), %xmm2
	movq	%r10, %rsi
	leaq	88(%rsp), %rax
	leaq	1288(%rsp), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L449:
	movups	%xmm0, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm2, -16(%rax)
	cmpq	%rax, %rdx
	jne	.L449
	movb	$0, 1300(%rsp)
	leaq	1304(%rsp), %rax
	leaq	2504(%rsp), %rdx
	movl	$0, 1296(%rsp)
	.p2align 5
	.p2align 4
	.p2align 3
.L450:
	movups	%xmm0, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm2, -16(%rax)
	cmpq	%rax, %rdx
	jne	.L450
	movq	24(%rsi), %rcx
	call	bwg_parser__reset_preset
	movq	16(%rsi), %r9
	movl	36(%rsi), %r8d
	movq	8(%r9), %rdx
	movl	%r8d, 32(%rsi)
	movl	4(%rdx), %eax
	movslq	(%rdx), %rcx
	cmpl	%ecx, %eax
	jl	.L451
	movslq	%eax, %rdx
	subq	%rcx, %rdx
	addq	$1, %rdx
	cmpq	$2147483647, %rdx
	jg	.L551
	cmpl	$1643, %edx
	jle	.L451
	cmpl	$-2147482005, %eax
	jl	.L552
	subl	$1643, %eax
	cmpl	%eax, %r8d
	jg	.L451
	movdqu	(%r9), %xmm0
	movl	%r8d, %edx
	leaq	64(%rsp), %rcx
	movaps	%xmm0, 64(%rsp)
	call	bwg_parser__read_u32_le
	movl	36(%rsi), %edx
	movl	%eax, 36(%rsp)
	cmpl	$2147483643, %edx
	jg	.L553
	movq	16(%rsi), %rcx
	leal	4(%rdx), %eax
	movq	8(%rcx), %r8
	cmpl	%eax, (%r8)
	jg	.L457
	cmpl	%eax, 4(%r8)
	jl	.L457
	movq	(%rcx), %r8
	cltq
	subq	8(%rsi), %rax
	movzbl	(%r8,%rax), %r8d
	movl	36(%rsp), %eax
	subl	$1644, %eax
	cmpl	$3629695, %eax
	ja	.L451
	testb	%r8b, %r8b
	jne	.L451
	cmpl	$2147483643, %edx
	je	.L554
	movdqu	(%rcx), %xmm0
	movq	24(%rsi), %r8
	addl	$5, %edx
	leaq	64(%rsp), %rcx
	movaps	%xmm0, 64(%rsp)
	call	bwg_parser__read_cstring_name.constprop.0
	movl	36(%rsi), %edx
	cmpl	$2147482471, %edx
	jg	.L555
	movq	16(%rsi), %rcx
	leal	1176(%rdx), %eax
	movq	8(%rcx), %r8
	cmpl	%eax, (%r8)
	jg	.L461
	cmpl	%eax, 4(%r8)
	jl	.L461
	movq	(%rcx), %r8
	cltq
	subq	8(%rsi), %rax
	movzbl	(%r8,%rax), %ebp
	leal	-1(%rbp), %eax
	cmpb	$24, %al
	ja	.L451
	movq	24(%rsi), %rax
	movl	%ebp, 4360(%rax)
	cmpl	$2147482467, %edx
	jg	.L556
	movdqu	(%rcx), %xmm0
	addl	$1180, %edx
	leaq	64(%rsp), %rcx
	movaps	%xmm0, 64(%rsp)
	call	bwg_parser__read_u32_le
	movq	24(%rsi), %rcx
	movl	%eax, 4368(%rcx)
	movl	36(%rsi), %eax
	cmpl	$2147482463, %eax
	jg	.L557
	movq	16(%rsi), %rdx
	leaq	4372(%rcx), %r8
	leaq	64(%rsp), %rcx
	movdqu	(%rdx), %xmm0
	leal	1184(%rax), %edx
	movaps	%xmm0, 64(%rsp)
	call	bwg_parser__read_cstring_name.constprop.0
	movl	36(%rsi), %ebx
	cmpl	$2147482023, %ebx
	jg	.L558
	movq	16(%rsi), %rdx
	leal	1624(%rbx), %eax
	movq	8(%rdx), %rcx
	cmpl	%eax, (%rcx)
	jg	.L466
	cmpl	%eax, 4(%rcx)
	jl	.L466
	movq	(%rdx), %rcx
	cltq
	movq	24(%rsi), %rdx
	movl	$1, %r13d
	subq	8(%rsi), %rax
	cmpb	$0, (%rcx,%rax)
	setne	4364(%rdx)
	xorl	%edi, %edi
	jmp	.L468
	.p2align 4,,10
	.p2align 3
.L564:
	imulq	$120812, %r13, %r14
	movq	24(%rsi), %rcx
	addq	%r14, %rcx
	movl	%eax, -116180(%rcx)
	cmpl	$2147483639, %ebx
	jg	.L559
	movdqu	(%rdx), %xmm0
	leaq	64(%rsp), %rcx
	leal	8(%rbx), %edx
	movaps	%xmm0, 64(%rsp)
	call	bwg_parser__read_u32_le
	movl	%eax, %edx
	movq	24(%rsi), %rax
	addq	%r14, %rax
	movl	%edx, -116176(%rax)
	cmpl	$2147483635, %ebx
	jg	.L560
	movq	16(%rsi), %rax
	leal	12(%rbx), %edx
	leaq	64(%rsp), %rcx
	movdqu	(%rax), %xmm0
	movaps	%xmm0, 64(%rsp)
	call	bwg_parser__read_u32_le
	movl	$1, %ecx
	movq	24(%rsi), %rdx
	testl	%eax, %eax
	cmove	%ecx, %eax
	movl	%eax, -116172(%rdx,%r14)
	cmpl	%r13d, %ebp
	je	.L561
	addq	$1, %r13
	cmpl	%r13d, %ebp
	jl	.L562
	movl	36(%rsi), %ebx
	addl	$36, %edi
	cmpl	$2147483371, %ebx
	jg	.L472
.L468:
	addl	$276, %ebx
	xorl	%r12d, %r12d
	addl	%edi, %ebx
	seto	%r12b
	jo	.L472
	cmpl	$2147483643, %ebx
	jg	.L563
	movq	16(%rsi), %rdx
	leal	4(%rbx), %eax
	movq	8(%rdx), %rcx
	cmpl	%eax, (%rcx)
	jg	.L474
	cmpl	%eax, 4(%rcx)
	jl	.L474
	movq	(%rdx), %rcx
	cltq
	subq	8(%rsi), %rax
	movzbl	(%rcx,%rax), %eax
	cmpl	$10, %eax
	jle	.L564
	.p2align 4
	.p2align 3
.L451:
	movl	$4, %eax
.L455:
	movb	%al, 40(%rsi)
	nop
	addq	$2520, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
.L561:
	movl	36(%rsi), %eax
	cmpl	$2147482003, %eax
	jg	.L565
	movq	16(%rsi), %rcx
	leaq	260(%rdx), %r8
	leal	1644(%rax), %edx
	movl	$1, %r13d
	movdqu	(%rcx), %xmm0
	leaq	64(%rsp), %rcx
	movaps	%xmm0, 64(%rsp)
	call	bwg_parser__read_cstring_desc
	movl	%eax, %r14d
	shrq	$32, %rax
	testb	%al, %al
	je	.L451
	movq	%rsi, %rax
	movl	%r12d, 40(%rsp)
	movl	%ebp, %esi
	movq	%rax, %rbp
	jmp	.L480
.L571:
	movslq	%eax, %r9
	movslq	%r8d, %r10
	subq	%r10, %r9
	addq	$1, %r9
	cmpq	$2147483647, %r9
	jg	.L566
.L481:
	cmpl	%r14d, %r9d
	jl	.L567
	imulq	$120812, %r13, %r12
	movq	24(%rbp), %r9
	addq	%r12, %r9
	imull	$14, -116180(%r9), %r15d
	addl	$35, %r15d
	jns	.L568
.L484:
	cmpl	%r13d, %esi
	je	.L569
	addq	$1, %r13
	cmpl	%r13d, %esi
	jl	.L570
.L480:
	movq	16(%rbp), %rcx
	movq	8(%rcx), %r8
	movslq	4(%r8), %rax
	movslq	(%r8), %r8
	cmpl	%r8d, %eax
	jge	.L571
	xorl	%r9d, %r9d
	jmp	.L481
.L568:
	movl	%esi, 44(%rsp)
	movl	$-1, %ebx
	jmp	.L520
	.p2align 4,,10
	.p2align 3
.L574:
	subq	%r8, %rax
	addq	$1, %rax
	cmpq	$2147483647, %rax
	jg	.L572
.L485:
	cmpl	%eax, %r14d
	jg	.L573
	leal	-4(%rbx), %eax
	leal	1(%rbx), %edi
	cmpl	$3, %eax
	jbe	.L488
	cmpl	$1, %edi
	jle	.L488
	leal	-29(%rbx), %eax
	cmpl	$3, %eax
	jbe	.L488
	cmpl	$35, %edi
	jle	.L489
	subl	$35, %ebx
	movl	$2454267027, %esi
	movl	%ebx, %eax
	shrl	%eax
	imulq	%rsi, %rax
	shrq	$34, %rax
	imull	$14, %eax, %edx
	movl	%ebx, %eax
	subl	%edx, %eax
	leal	-9(%rax), %edx
	cmpl	$3, %edx
	jbe	.L490
	cmpl	$4, %eax
	jle	.L490
.L489:
	movdqu	(%rcx), %xmm0
	movl	%r14d, %edx
	leaq	80(%rsp), %r9
	xorl	%r8d, %r8d
	leaq	64(%rsp), %rcx
	movaps	%xmm0, 64(%rsp)
	call	bwg_parser__read_v3_curve
	movl	%eax, %r14d
	shrq	$32, %rax
	testb	%al, %al
	jne	.L549
.L492:
	cmpl	%edi, %r15d
	je	.L548
.L507:
	movq	16(%rbp), %rcx
	movl	%edi, %ebx
	movq	8(%rcx), %rdx
	movslq	4(%rdx), %rax
	movslq	(%rdx), %r8
.L520:
	cmpl	%eax, %r8d
	jle	.L574
	xorl	%eax, %eax
	jmp	.L485
.L488:
	movdqu	(%rcx), %xmm0
	movl	%r14d, %edx
	leaq	64(%rsp), %rcx
	leaq	1296(%rsp), %rsi
	movq	%rsi, %r9
	movl	$1, %r8d
	movaps	%xmm0, 64(%rsp)
	call	bwg_parser__read_v3_curve
	movl	%eax, %r14d
	shrq	$32, %rax
	testb	%al, %al
	jne	.L549
	cmpl	$33, %edi
	ja	.L493
	leaq	.L495(%rip), %rcx
	movl	%edi, %eax
	movslq	(%rcx,%rax,4), %rax
	addq	%rcx, %rax
	jmp	*%rax
	.section .rdata,"dr"
	.align 4
.L495:
	.long	.L504-.L495
	.long	.L503-.L495
	.long	.L493-.L495
	.long	.L493-.L495
	.long	.L493-.L495
	.long	.L502-.L495
	.long	.L501-.L495
	.long	.L500-.L495
	.long	.L499-.L495
	.long	.L493-.L495
	.long	.L493-.L495
	.long	.L493-.L495
	.long	.L493-.L495
	.long	.L493-.L495
	.long	.L493-.L495
	.long	.L493-.L495
	.long	.L493-.L495
	.long	.L493-.L495
	.long	.L493-.L495
	.long	.L493-.L495
	.long	.L493-.L495
	.long	.L493-.L495
	.long	.L493-.L495
	.long	.L493-.L495
	.long	.L493-.L495
	.long	.L493-.L495
	.long	.L493-.L495
	.long	.L493-.L495
	.long	.L493-.L495
	.long	.L493-.L495
	.long	.L498-.L495
	.long	.L497-.L495
	.long	.L496-.L495
	.long	.L494-.L495
	.text
.L493:
	cmpl	$35, %edi
	jle	.L492
	subl	$35, %ebx
.L534:
	cmpl	$139, %ebx
	ja	.L575
	movl	%ebx, %eax
	movl	$2454267027, %edx
	shrl	%eax
	imulq	%rdx, %rax
	shrq	$34, %rax
	imull	$14, %eax, %edx
	subl	%edx, %ebx
	cmpl	$12, %ebx
	ja	.L492
	leaq	.L511(%rip), %rcx
	movl	%ebx, %r10d
	movslq	(%rcx,%r10,4), %rdx
	addq	%rcx, %rdx
	jmp	*%rdx
	.section .rdata,"dr"
	.align 4
.L511:
	.long	.L519-.L511
	.long	.L518-.L511
	.long	.L517-.L511
	.long	.L516-.L511
	.long	.L515-.L511
	.long	.L492-.L511
	.long	.L492-.L511
	.long	.L492-.L511
	.long	.L492-.L511
	.long	.L514-.L511
	.long	.L513-.L511
	.long	.L512-.L511
	.long	.L510-.L511
	.text
.L494:
	movq	24(%rbp), %rcx
	movl	$1208, %r8d
	movq	%rsi, %rdx
	leaq	-105296(%rcx,%r12), %rcx
	call	memcpy
	jmp	.L492
.L496:
	movq	24(%rbp), %rcx
	movl	$1208, %r8d
	movq	%rsi, %rdx
	leaq	-106504(%rcx,%r12), %rcx
	call	memcpy
	jmp	.L507
.L497:
	movq	24(%rbp), %rcx
	movl	$1208, %r8d
	movq	%rsi, %rdx
	leaq	-107712(%rcx,%r12), %rcx
	call	memcpy
	jmp	.L492
.L498:
	movq	24(%rbp), %rcx
	movl	$1208, %r8d
	movq	%rsi, %rdx
	leaq	-108920(%rcx,%r12), %rcx
	call	memcpy
	jmp	.L507
.L499:
	movq	24(%rbp), %rcx
	movl	$1208, %r8d
	movq	%rsi, %rdx
	leaq	-110128(%rcx,%r12), %rcx
	call	memcpy
	jmp	.L507
.L500:
	movq	24(%rbp), %rcx
	movl	$1208, %r8d
	movq	%rsi, %rdx
	leaq	-111336(%rcx,%r12), %rcx
	call	memcpy
	jmp	.L492
.L501:
	movq	24(%rbp), %rcx
	movl	$1208, %r8d
	movq	%rsi, %rdx
	leaq	-112544(%rcx,%r12), %rcx
	call	memcpy
	jmp	.L507
.L502:
	movq	24(%rbp), %rcx
	movl	$1208, %r8d
	movq	%rsi, %rdx
	leaq	-113752(%rcx,%r12), %rcx
	call	memcpy
	jmp	.L492
.L503:
	movq	24(%rbp), %rcx
	movl	$1208, %r8d
	movq	%rsi, %rdx
	leaq	-114960(%rcx,%r12), %rcx
	call	memcpy
	jmp	.L492
.L504:
	movq	24(%rbp), %rcx
	movl	$1208, %r8d
	movq	%rsi, %rdx
	leaq	-116168(%rcx,%r12), %rcx
	call	memcpy
	jmp	.L507
.L490:
	movdqu	(%rcx), %xmm0
	movl	%r14d, %edx
	leaq	64(%rsp), %rcx
	leaq	1296(%rsp), %rsi
	movq	%rsi, %r9
	movl	$1, %r8d
	movaps	%xmm0, 64(%rsp)
	call	bwg_parser__read_v3_curve
	movl	%eax, %r14d
	shrq	$32, %rax
	testb	%al, %al
	je	.L534
.L549:
	movq	%rbp, %rsi
	jmp	.L455
.L548:
	movl	44(%rsp), %esi
	jmp	.L484
.L560:
	movl	$563, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L570:
	leaq	.LC48(%rip), %rax
.L550:
	movq	%rax, 48(%rsp)
	leaq	48(%rsp), %rcx
	leaq	.LC1(%rip), %rax
	movq	%rax, 56(%rsp)
	call	system__assertions__raise_assert_failure
.L573:
	leaq	.LC50(%rip), %rax
	jmp	.L550
.L572:
	movl	$595, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
	.p2align 4,,10
	.p2align 3
.L510:
	leaq	-1(%r13), %rdx
	addl	$1, %eax
	movl	$1208, %r8d
	imulq	$120812, %rdx, %rdx
	addq	$1, %rax
	imulq	$10872, %rax, %rax
	addq	24(%rbp), %rax
	leaq	4644(%rax,%rdx), %rcx
	movq	%rsi, %rdx
	call	memcpy
	jmp	.L492
.L512:
	leaq	-1(%r13), %rdx
	addl	$1, %eax
	movl	$1208, %r8d
	imulq	$120812, %rdx, %rdx
	imulq	$10872, %rax, %rax
	addq	24(%rbp), %rax
	leaq	14308(%rax,%rdx), %rcx
	movq	%rsi, %rdx
	call	memcpy
	jmp	.L492
.L565:
	movl	$573, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
	.p2align 4,,10
	.p2align 3
.L569:
	movq	0(%rbp), %rax
	movl	40(%rsp), %r12d
	movq	%rbp, %rsi
	cmpb	$0, 12(%rax)
	jne	.L523
	movq	16(%rbp), %rax
	movq	8(%rax), %rdx
	movslq	4(%rdx), %rax
	movslq	(%rdx), %rdx
	cmpl	%edx, %eax
	jl	.L524
	subq	%rdx, %rax
	addq	$1, %rax
	cmpq	$2147483647, %rax
	jg	.L525
	movl	36(%rbp), %edx
	movl	%eax, %r12d
	cmpl	%edx, %eax
	jl	.L523
.L527:
	subl	%edx, %r12d
	jo	.L529
	cmpl	36(%rsp), %r12d
	jl	.L523
	movl	36(%rsp), %eax
	addl	%edx, %eax
	jo	.L532
	movl	%eax, %r14d
.L523:
	movl	%r14d, 32(%rsi)
	xorl	%eax, %eax
	jmp	.L455
.L567:
	leaq	.LC49(%rip), %rax
	jmp	.L550
.L566:
	movl	$586, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L532:
	movl	$690, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L529:
	movl	$688, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L525:
	movl	$687, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L524:
	movl	36(%rbp), %edx
	testl	%edx, %edx
	jg	.L523
	jmp	.L527
.L513:
	leaq	-1(%r13), %rdx
	addl	$1, %eax
	movl	$1208, %r8d
	imulq	$120812, %rdx, %rdx
	imulq	$10872, %rax, %rax
	addq	24(%rbp), %rax
	leaq	13100(%rax,%rdx), %rcx
	movq	%rsi, %rdx
	call	memcpy
	jmp	.L492
.L514:
	leaq	-1(%r13), %rdx
	addl	$1, %eax
	movl	$1208, %r8d
	imulq	$120812, %rdx, %rdx
	imulq	$10872, %rax, %rax
	addq	24(%rbp), %rax
	leaq	11892(%rax,%rdx), %rcx
	movq	%rsi, %rdx
	call	memcpy
	jmp	.L492
.L515:
	leaq	-1(%r13), %rdx
	addl	$1, %eax
	movl	$1208, %r8d
	imulq	$120812, %rdx, %rdx
	imulq	$10872, %rax, %rax
	addq	24(%rbp), %rax
	leaq	10684(%rax,%rdx), %rcx
	movq	%rsi, %rdx
	call	memcpy
	jmp	.L492
.L516:
	leaq	-1(%r13), %rdx
	addl	$1, %eax
	movl	$1208, %r8d
	imulq	$120812, %rdx, %rdx
	imulq	$10872, %rax, %rax
	addq	24(%rbp), %rax
	leaq	9476(%rax,%rdx), %rcx
	movq	%rsi, %rdx
	call	memcpy
	jmp	.L492
.L517:
	leaq	-1(%r13), %rdx
	addl	$1, %eax
	movl	$1208, %r8d
	imulq	$120812, %rdx, %rdx
	imulq	$10872, %rax, %rax
	addq	24(%rbp), %rax
	leaq	8268(%rax,%rdx), %rcx
	movq	%rsi, %rdx
	call	memcpy
	jmp	.L492
.L518:
	leaq	-1(%r13), %rdx
	addl	$1, %eax
	movl	$1208, %r8d
	imulq	$120812, %rdx, %rdx
	imulq	$10872, %rax, %rax
	addq	24(%rbp), %rax
	leaq	7060(%rax,%rdx), %rcx
	movq	%rsi, %rdx
	call	memcpy
	jmp	.L492
.L519:
	leaq	-1(%r13), %rdx
	addl	$1, %eax
	movl	$1208, %r8d
	imulq	$120812, %rdx, %rdx
	imulq	$10872, %rax, %rax
	addq	24(%rbp), %rax
	leaq	5852(%rax,%rdx), %rcx
	movq	%rsi, %rdx
	call	memcpy
	jmp	.L492
.L575:
	movl	$651, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L559:
	movl	$562, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L474:
	movl	$555, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L563:
	movl	$555, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L472:
	movl	$554, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L466:
	movl	$548, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L558:
	movl	$548, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L557:
	movl	$547, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L556:
	movl	$546, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L461:
	movl	$539, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L555:
	movl	$539, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L554:
	movl	$537, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L551:
	movl	$524, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L552:
	movl	$524, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L553:
	movl	$530, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L457:
	movl	$530, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L562:
	leaq	.LC47(%rip), %rax
	jmp	.L550
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC51:
	.ascii "Loop_Invariant failed at bwg_parser.adb:756"
	.align 8
.LC52:
	.ascii "Loop_Invariant failed at bwg_parser.adb:795"
	.align 8
.LC53:
	.ascii "Loop_Invariant failed at bwg_parser.adb:796"
	.align 8
.LC54:
	.ascii "Loop_Invariant failed at bwg_parser.adb:805"
	.text
	.align 2
	.p2align 4
	.def	bwg_parser__parse_v2_preset___wrapped_statements.5;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_parser__parse_v2_preset___wrapped_statements.5
bwg_parser__parse_v2_preset___wrapped_statements.5:
.LFB24:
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
	orb	$0, -14840(%rsp)
	subq	$2552, %rsp
	.seh_stackalloc	2552
	.seh_endprologue
	movdqa	.LC12(%rip), %xmm0
	movdqa	.LC13(%rip), %xmm1
	movdqa	.LC14(%rip), %xmm2
	movq	%r10, %r14
	leaq	120(%rsp), %rax
	leaq	1320(%rsp), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L577:
	movups	%xmm0, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm2, -16(%rax)
	cmpq	%rdx, %rax
	jne	.L577
	movb	$0, 1332(%rsp)
	leaq	1336(%rsp), %rax
	leaq	2536(%rsp), %rdx
	movl	$0, 1328(%rsp)
	.p2align 5
	.p2align 4
	.p2align 3
.L578:
	movups	%xmm0, (%rax)
	addq	$48, %rax
	movups	%xmm1, -32(%rax)
	movups	%xmm2, -16(%rax)
	cmpq	%rax, %rdx
	jne	.L578
	movq	24(%r14), %rcx
	call	bwg_parser__reset_preset
	movq	16(%r14), %r9
	movl	36(%r14), %r8d
	movq	8(%r9), %rdx
	movl	%r8d, 32(%r14)
	movl	4(%rdx), %eax
	movslq	(%rdx), %rcx
	cmpl	%ecx, %eax
	jl	.L579
	movslq	%eax, %rdx
	subq	%rcx, %rdx
	addq	$1, %rdx
	cmpq	$2147483647, %rdx
	jg	.L668
	cmpl	$1299, %edx
	jle	.L579
	cmpl	$-2147482349, %eax
	jl	.L669
	subl	$1299, %eax
	cmpl	%eax, %r8d
	jg	.L579
	movdqu	(%r9), %xmm0
	movl	%r8d, %edx
	leaq	96(%rsp), %rcx
	movaps	%xmm0, 96(%rsp)
	call	bwg_parser__read_u32_le
	movl	36(%r14), %edx
	movl	%eax, %esi
	cmpl	$2147483643, %edx
	jg	.L670
	movq	16(%r14), %rcx
	leal	4(%rdx), %eax
	movq	8(%rcx), %r8
	cmpl	%eax, (%r8)
	jg	.L585
	cmpl	%eax, 4(%r8)
	jl	.L585
	movq	(%rcx), %r8
	cltq
	subq	8(%r14), %rax
	movzbl	(%r8,%rax), %r8d
	leal	-1300(%rsi), %eax
	cmpl	$3630039, %eax
	ja	.L579
	testb	%r8b, %r8b
	jne	.L579
	cmpl	$2147483643, %edx
	je	.L671
	movdqu	(%rcx), %xmm0
	movq	24(%r14), %r8
	addl	$5, %edx
	leaq	96(%rsp), %rcx
	movaps	%xmm0, 96(%rsp)
	call	bwg_parser__read_cstring_name.constprop.0
	movl	36(%r14), %ebp
	cmpl	$2147482795, %ebp
	jg	.L672
	movq	16(%r14), %rcx
	leal	852(%rbp), %eax
	movq	8(%rcx), %rdx
	movl	(%rdx), %edi
	cmpl	%eax, %edi
	jg	.L589
	movl	4(%rdx), %r11d
	cmpl	%eax, %r11d
	jl	.L589
	movq	8(%r14), %r9
	movslq	%ebp, %rax
	movq	(%rcx), %r8
	leaq	852(%rax), %rdx
	subq	%r9, %rdx
	movzbl	(%r8,%rdx), %ebx
	leal	-1(%rbx), %edx
	cmpb	$15, %dl
	ja	.L579
	movq	24(%r14), %rdx
	movl	%ebx, 4360(%rdx)
	cmpl	$2147482795, %ebp
	je	.L673
	leal	853(%rbp), %r10d
	cmpl	%r10d, %edi
	jg	.L653
	cmpl	%r10d, %r11d
	jl	.L653
	addq	$853, %rax
	subq	%r9, %rax
	movzbl	(%r8,%rax), %r13d
	cmpb	$-1, %r13b
	je	.L674
	movl	$1024, 4368(%rdx)
.L596:
	movb	%r13b, 56(%rsp)
	xorl	%r12d, %r12d
	movl	$1, %r15d
	movl	%esi, 64(%rsp)
	jmp	.L597
	.p2align 4,,10
	.p2align 3
.L680:
	imulq	$120812, %r15, %rsi
	movq	24(%r14), %rdx
	imull	$100, %eax, %eax
	addq	%rsi, %rdx
	cmpl	$42949673, %ecx
	movl	$600000, %ecx
	cmovnb	%ecx, %eax
	movl	%r13d, -116180(%rdx)
	movl	%eax, -116176(%rdx)
	cmpl	$2147483623, %ebp
	jg	.L675
	movq	16(%r14), %rax
	leal	24(%rbp), %edx
	leaq	96(%rsp), %rcx
	movdqu	(%rax), %xmm0
	movaps	%xmm0, 96(%rsp)
	call	bwg_parser__read_u32_le
	movl	$1, %ecx
	movq	24(%r14), %rdx
	testl	%eax, %eax
	cmove	%ecx, %eax
	movl	%eax, -116172(%rdx,%rsi)
	cmpl	%r15d, %ebx
	je	.L676
	addq	$1, %r15
	cmpl	%r15d, %ebx
	jl	.L677
	movl	36(%r14), %ebp
	addl	$36, %r12d
.L597:
	cmpl	$2147483371, %ebp
	jg	.L602
	addl	$276, %ebp
	xorl	%edi, %edi
	addl	%r12d, %ebp
	seto	%dil
	jo	.L602
	cmpl	$2147483643, %ebp
	jg	.L678
	movq	16(%r14), %rdx
	leal	4(%rbp), %eax
	movq	8(%rdx), %rcx
	cmpl	%eax, (%rcx)
	jg	.L604
	cmpl	%eax, 4(%rcx)
	jl	.L604
	cmpl	$2147483627, %ebp
	jg	.L679
	movq	(%rdx), %rcx
	movdqu	(%rdx), %xmm0
	cltq
	leal	20(%rbp), %edx
	subq	8(%r14), %rax
	movzbl	(%rcx,%rax), %r13d
	leaq	96(%rsp), %rcx
	movaps	%xmm0, 96(%rsp)
	call	bwg_parser__read_u32_le
	movl	%eax, %ecx
	cmpl	$10, %r13d
	jle	.L680
	.p2align 4
	.p2align 3
.L579:
	movl	$4, %eax
.L583:
	movb	%al, 40(%r14)
	nop
	addq	$2552, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
.L676:
	movl	36(%r14), %eax
	movzbl	56(%rsp), %r13d
	movl	64(%rsp), %esi
	cmpl	$2147482347, %eax
	jg	.L681
	movq	16(%r14), %rcx
	leaq	260(%rdx), %r8
	leal	1300(%rax), %edx
	leaq	1328(%rsp), %r12
	movdqu	(%rcx), %xmm0
	leaq	96(%rsp), %rcx
	movaps	%xmm0, 96(%rsp)
	call	bwg_parser__read_cstring_desc
	leal	3(%r13), %ecx
	movl	%eax, %r15d
	shrq	$32, %rax
	movb	%cl, 64(%rsp)
	testb	%al, %al
	je	.L579
	movl	%ebx, 68(%rsp)
	movl	$1, %r13d
	movl	%edi, 72(%rsp)
	movl	%esi, 76(%rsp)
.L612:
	movq	16(%r14), %rdx
	movq	8(%rdx), %rcx
	movslq	4(%rcx), %rax
	movslq	(%rcx), %rcx
	cmpl	%ecx, %eax
	jl	.L649
	movslq	%eax, %r8
	movslq	%ecx, %r9
	subq	%r9, %r8
	addq	$1, %r8
	cmpq	$2147483647, %r8
	jg	.L682
.L613:
	cmpl	%r15d, %r8d
	jl	.L683
	imulq	$120812, %r13, %r8
	addq	24(%r14), %r8
	movl	-116180(%r8), %ebp
	cmpl	$-1, %ebp
	jge	.L684
.L616:
	cmpl	%r13d, 68(%rsp)
	je	.L685
	addq	$1, %r13
	cmpl	%r13d, 68(%rsp)
	jge	.L612
	leaq	.LC52(%rip), %rax
.L667:
	movq	%rax, 80(%rsp)
	leaq	80(%rsp), %rcx
	leaq	.LC1(%rip), %rax
	movq	%rax, 88(%rsp)
	call	system__assertions__raise_assert_failure
	.p2align 4,,10
	.p2align 3
.L649:
	xorl	%r8d, %r8d
	jmp	.L613
.L684:
	cmpl	%ecx, %eax
	jl	.L650
	movl	$-1, %esi
.L630:
	subq	%rcx, %rax
	addq	$1, %rax
	cmpq	$2147483647, %rax
	jg	.L686
.L617:
	cmpl	%eax, %r15d
	jg	.L631
	addl	$1, %esi
	jne	.L632
	movdqu	(%rdx), %xmm0
	movq	%r12, 32(%rsp)
	movl	%r15d, %edx
	movl	$1, %r9d
	movl	$100, %r8d
	leaq	96(%rsp), %rcx
	movaps	%xmm0, 96(%rsp)
	call	bwg_parser__read_v2_curve
	movl	%eax, %r15d
	shrq	$32, %rax
	testb	%al, %al
	jne	.L583
	imulq	$120812, %r13, %rdx
	movq	24(%r14), %rax
	leaq	(%rax,%rdx), %rdi
	cmpb	$1, 64(%rsp)
	jbe	.L687
	leaq	-116168(%rdi), %rcx
	movl	$1208, %r8d
	movq	%r12, %rdx
	call	memcpy
	leaq	-114960(%rdi), %rcx
	movl	$1208, %r8d
	movq	%r12, %rdx
	call	memcpy
.L623:
	leal	5(%rbp,%rbp,4), %eax
	cmpl	%eax, %esi
	je	.L616
	movq	16(%r14), %rdx
	movq	8(%rdx), %rcx
	movslq	4(%rcx), %rax
	movslq	(%rcx), %rcx
	cmpl	%ecx, %eax
	jge	.L630
	testl	%r15d, %r15d
	jg	.L631
	addl	$1, %esi
.L632:
	cmpl	$5, %esi
	jle	.L621
	leal	-6(%rsi), %r11d
	movl	$3435973837, %edi
	imulq	%r11, %rdi
	movq	%r11, %rbx
	shrq	$34, %rdi
	leal	(%rdi,%rdi,4), %eax
	movl	%r11d, %edi
	subl	%eax, %edi
	je	.L651
	leal	-1(%rdi), %eax
	cmpl	$1, %eax
	jbe	.L652
.L621:
	leaq	112(%rsp), %rax
	movdqu	(%rdx), %xmm0
	xorl	%r9d, %r9d
	movl	%r15d, %edx
	movq	%rax, 32(%rsp)
	movl	$1, %r8d
	leaq	96(%rsp), %rcx
	movaps	%xmm0, 96(%rsp)
	call	bwg_parser__read_v2_curve
	movl	%eax, %r15d
	shrq	$32, %rax
	testb	%al, %al
	je	.L623
	jmp	.L583
	.p2align 4,,10
	.p2align 3
.L651:
	movl	$1000, %r8d
.L622:
	movdqu	(%rdx), %xmm0
	movq	%r12, 32(%rsp)
	movl	%r15d, %edx
	leaq	96(%rsp), %rcx
	movl	$1, %r9d
	movq	%r11, 56(%rsp)
	movaps	%xmm0, 96(%rsp)
	call	bwg_parser__read_v2_curve
	movl	%eax, %r15d
	shrq	$32, %rax
	testb	%al, %al
	jne	.L583
	cmpl	$49, %ebx
	ja	.L688
	movl	$3435973837, %eax
	imulq	56(%rsp), %rax
	shrq	$34, %rax
	testl	%edi, %edi
	jne	.L627
	leaq	-1(%r13), %rdx
	addl	$1, %eax
	movl	$1208, %r8d
	imulq	$120812, %rdx, %rdx
	imulq	$10872, %rax, %rax
	addq	24(%r14), %rax
	leaq	5852(%rax,%rdx), %rcx
	movq	%r12, %rdx
	call	memcpy
	jmp	.L623
.L687:
	leaq	-113752(%rdi), %rcx
	movq	%r12, %rdx
	movl	$1208, %r8d
	call	memcpy
	leaq	-112544(%rdi), %rcx
	movl	$1208, %r8d
	movq	%r12, %rdx
	call	memcpy
	jmp	.L623
.L652:
	movl	$100, %r8d
	jmp	.L622
.L627:
	cmpl	$1, %edi
	leal	1(%rax), %edi
	leaq	-1(%r13), %rax
	je	.L689
	imulq	$120812, %rax, %rax
	movq	%r12, %rdx
	movl	$1208, %r8d
	imulq	$10872, %rdi, %rdi
	addq	%rax, %rdi
	addq	24(%r14), %rdi
	leaq	7060(%rdi), %rcx
	call	memcpy
	leaq	8268(%rdi), %rcx
	movl	$1208, %r8d
	movq	%r12, %rdx
	call	memcpy
	jmp	.L623
.L674:
	movl	$1025, 4368(%rdx)
	cmpl	$2147482794, %ebp
	je	.L690
	movdqu	(%rcx), %xmm0
	addl	$854, %ebp
	leaq	4372(%rdx), %r8
	leaq	96(%rsp), %rcx
	movl	%ebp, %edx
	movaps	%xmm0, 96(%rsp)
	call	bwg_parser__read_cstring_name.constprop.0
	movl	36(%r14), %ebp
	jmp	.L596
.L650:
	xorl	%eax, %eax
	movl	$-1, %esi
	jmp	.L617
.L689:
	imulq	$120812, %rax, %rax
	movq	%r12, %rdx
	movl	$1208, %r8d
	imulq	$10872, %rdi, %rdi
	addq	%rax, %rdi
	addq	24(%r14), %rdi
	leaq	9476(%rdi), %rcx
	call	memcpy
	leaq	10684(%rdi), %rcx
	movl	$1208, %r8d
	movq	%r12, %rdx
	call	memcpy
	jmp	.L623
.L681:
	movl	$781, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L683:
	leaq	.LC53(%rip), %rax
	jmp	.L667
.L682:
	movl	$796, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
	.p2align 4,,10
	.p2align 3
.L685:
	movq	(%r14), %rax
	movl	72(%rsp), %edi
	movl	76(%rsp), %esi
	cmpb	$0, 12(%rax)
	jne	.L635
	movq	16(%r14), %rax
	movq	8(%rax), %rdx
	movslq	4(%rdx), %rax
	movslq	(%rdx), %rdx
	cmpl	%edx, %eax
	jl	.L636
	subq	%rdx, %rax
	addq	$1, %rax
	cmpq	$2147483647, %rax
	jg	.L637
	movl	36(%r14), %edx
	movl	%eax, %edi
	cmpl	%edx, %eax
	jl	.L635
.L639:
	subl	%edx, %edi
	jo	.L641
	cmpl	%esi, %edi
	jl	.L635
	addl	%edx, %esi
	jo	.L644
	movl	%esi, %r15d
.L635:
	movl	%r15d, 32(%r14)
	xorl	%eax, %eax
	jmp	.L583
.L631:
	leaq	.LC54(%rip), %rax
	jmp	.L667
.L686:
	movl	$805, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L690:
	movl	$748, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L644:
	movl	$875, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L641:
	movl	$873, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L637:
	movl	$872, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L636:
	movl	36(%r14), %edx
	testl	%edx, %edx
	jg	.L635
	jmp	.L639
.L688:
	movl	$851, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L602:
	movl	$758, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L653:
	movl	$744, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L673:
	movl	$744, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L675:
	movl	$772, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L679:
	movl	$760, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L604:
	movl	$759, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L678:
	movl	$759, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L589:
	movl	$737, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L672:
	movl	$737, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L671:
	movl	$735, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L668:
	movl	$722, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L669:
	movl	$722, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L670:
	movl	$728, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L585:
	movl	$728, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L677:
	leaq	.LC51(%rip), %rax
	jmp	.L667
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC55:
	.ascii "failed precondition from bwg_parser.ads:14"
	.align 8
.LC56:
	.ascii "failed precondition from bwg_parser.ads:15"
	.text
	.align 2
	.p2align 4
	.globl	bwg_parser__parse_header
	.def	bwg_parser__parse_header;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_parser__parse_header
bwg_parser__parse_header:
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
	movq	8(%rcx), %r9
	movq	(%rcx), %r8
	movl	(%r9), %eax
	movq	%rdx, %rbx
	testl	%eax, %eax
	jne	.L708
	movl	4(%r9), %eax
	cmpl	$67108863, %eax
	jg	.L709
	movq	$1, (%rdx)
	movslq	%eax, %rcx
	movq	$136, 8(%rdx)
	movl	$1, %edx
	cmpl	$133, %eax
	jle	.L691
	xorl	%eax, %eax
	leaq	bwg_parser__magic_prefix(%rip), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L695:
	movzbl	(%rdx,%rax), %r10d
	cmpb	%r10b, (%r8,%rax)
	jne	.L701
	addq	$1, %rax
	cmpq	$24, %rax
	jne	.L695
	leaq	48(%rsp), %rsi
	cmpq	$134, %rcx
	jne	.L710
.L696:
	movl	$127, %edx
	movq	%rsi, %rcx
	movq	%r8, 48(%rsp)
	movq	%r8, 40(%rsp)
	movq	%r9, 56(%rsp)
	movq	%r9, 32(%rsp)
	call	bwg_parser__read_u32_le
	movq	32(%rsp), %r9
	movq	40(%rsp), %r8
	cmpl	$3, %eax
	je	.L711
	movl	$3, %edx
	cmpl	$2, %eax
	je	.L712
.L691:
	movl	%edx, %eax
	nop
	addq	$88, %rsp
	popq	%rbx
	popq	%rsi
	ret
	.p2align 4,,10
	.p2align 3
.L701:
	movl	$2, %edx
	movl	%edx, %eax
	nop
	addq	$88, %rsp
	popq	%rbx
	popq	%rsi
	ret
	.p2align 4,,10
	.p2align 3
.L710:
	movl	$128, %edx
	leaq	48(%rsp), %rcx
	movq	%r8, 48(%rsp)
	leaq	48(%rsp), %rsi
	movq	%r8, 40(%rsp)
	movq	%r9, 56(%rsp)
	movq	%r9, 32(%rsp)
	call	bwg_parser__read_u32_le
	movq	32(%rsp), %r9
	movq	40(%rsp), %r8
	cmpl	$3, %eax
	je	.L713
	cmpl	$2, %eax
	jne	.L696
	movl	$132, %edx
	movq	%rsi, %rcx
	movq	%r8, 48(%rsp)
	movq	%r9, 56(%rsp)
	call	bwg_parser__read_u32_le
	pxor	%xmm0, %xmm0
	xorl	%edx, %edx
	movups	%xmm0, (%rbx)
	movl	%eax, 4(%rbx)
	movl	$136, 8(%rbx)
.L714:
	movl	%edx, %eax
	nop
	addq	$88, %rsp
	popq	%rbx
	popq	%rsi
	ret
.L712:
	movl	$131, %edx
	movq	%rsi, %rcx
	movq	%r8, 48(%rsp)
	movq	%r9, 56(%rsp)
	call	bwg_parser__read_u32_le
	pxor	%xmm0, %xmm0
	xorl	%edx, %edx
	movups	%xmm0, (%rbx)
	movl	%eax, 4(%rbx)
	movl	$135, 8(%rbx)
	movb	$1, 12(%rbx)
	jmp	.L714
.L711:
	movl	$131, %edx
	movq	%rsi, %rcx
	movq	%r8, 48(%rsp)
	movq	%r9, 56(%rsp)
	call	bwg_parser__read_u32_le
	pxor	%xmm0, %xmm0
	xorl	%edx, %edx
	movups	%xmm0, (%rbx)
	movb	$1, (%rbx)
	movl	%eax, 4(%rbx)
	movl	$135, 8(%rbx)
	movb	$1, 12(%rbx)
	jmp	.L714
.L713:
	movl	$132, %edx
	movq	%rsi, %rcx
	movq	%r8, 48(%rsp)
	movq	%r9, 56(%rsp)
	call	bwg_parser__read_u32_le
	pxor	%xmm0, %xmm0
	xorl	%edx, %edx
	movups	%xmm0, (%rbx)
	movb	$1, (%rbx)
	movl	%eax, 4(%rbx)
	movl	$136, 8(%rbx)
	jmp	.L714
.L708:
	leaq	.LC55(%rip), %rax
.L707:
	movq	%rax, 64(%rsp)
	leaq	64(%rsp), %rcx
	leaq	.LC0(%rip), %rax
	movq	%rax, 72(%rsp)
	call	system__assertions__raise_assert_failure
.L709:
	leaq	.LC56(%rip), %rax
	jmp	.L707
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC57:
	.ascii "failed precondition from bwg_parser.ads:40"
	.align 8
.LC58:
	.ascii "failed precondition from bwg_parser.ads:41"
	.align 8
.LC59:
	.ascii "failed precondition from bwg_parser.ads:42"
	.align 8
.LC60:
	.ascii "failed precondition from bwg_parser.adb:509"
	.align 8
.LC61:
	.ascii "failed postcondition from bwg_parser.adb:510"
	.align 8
.LC62:
	.ascii "failed precondition from bwg_parser.adb:705"
	.align 8
.LC63:
	.ascii "failed postcondition from bwg_parser.adb:706"
.LC64:
	.ascii "bwg_parser.ads"
	.space 1
	.align 8
.LC65:
	.ascii "failed postcondition from bwg_parser.ads:43"
	.text
	.align 2
	.p2align 4
	.globl	bwg_parser__parse_preset
	.def	bwg_parser__parse_preset;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_parser__parse_preset
bwg_parser__parse_preset:
.LFB27:
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	orb	$0, -4096(%rsp)
	orb	$0, -8192(%rsp)
	orb	$0, -12288(%rsp)
	orb	$0, -12488(%rsp)
	subq	$200, %rsp
	.seh_stackalloc	200
	.seh_endprologue
	movq	8(%rcx), %rbx
	movq	(%rcx), %r10
	movl	(%rbx), %esi
	testl	%esi, %esi
	jne	.L750
	cmpl	$67108863, 4(%rbx)
	jg	.L751
	movl	8(%rdx), %eax
	subl	$135, %eax
	cmpl	$1, %eax
	ja	.L752
	cmpb	$1, (%rdx)
	ja	.L753
	je	.L754
	leaq	224(%rsp), %rax
	movq	%r10, 64(%rsp)
	movq	%rax, 176(%rsp)
	leaq	64(%rsp), %rax
	movq	%rbx, 72(%rsp)
	movq	%rax, 144(%rsp)
	movq	%rdx, 128(%rsp)
	movl	%r8d, 164(%rsp)
	movq	%r9, 152(%rsp)
	movq	$0, 136(%rsp)
	cmpl	$67108863, 4(%rbx)
	jg	.L755
	leaq	128(%rsp), %r10
	movl	$0, 160(%rsp)
	call	bwg_parser__parse_v2_preset___wrapped_statements.5
	movzbl	168(%rsp), %edx
	movl	160(%rsp), %ecx
	testb	%dl, %dl
	jne	.L729
	movq	72(%rsp), %rdx
	movslq	4(%rdx), %rax
	movslq	(%rdx), %rdx
	cmpl	%edx, %eax
	jl	.L756
	subq	%rdx, %rax
	addq	$1, %rax
	cmpq	$2147483647, %rax
	jg	.L757
	cmpl	%eax, %ecx
	jg	.L735
.L730:
	movslq	4(%rbx), %rax
	movslq	(%rbx), %rdx
	cmpl	%edx, %eax
	jge	.L740
	cmpl	%esi, %ecx
	jg	.L758
.L745:
	xorl	%edx, %edx
.L729:
	xorl	%eax, %eax
	movb	$0, 34(%rsp)
	salq	$32, %rdx
	movw	%ax, 32(%rsp)
	movl	32(%rsp), %eax
	salq	$40, %rax
	orq	%rcx, %rax
	orq	%rdx, %rax
	nop
	addq	$200, %rsp
	popq	%rbx
	popq	%rsi
	ret
	.p2align 4,,10
	.p2align 3
.L754:
	leaq	224(%rsp), %rax
	movq	%r10, 128(%rsp)
	movq	%rax, 112(%rsp)
	leaq	128(%rsp), %rax
	movq	%rbx, 136(%rsp)
	movq	%rax, 80(%rsp)
	movq	%rdx, 64(%rsp)
	movl	%r8d, 100(%rsp)
	movq	%r9, 88(%rsp)
	movq	$0, 72(%rsp)
	cmpl	$67108863, 4(%rbx)
	jg	.L759
	leaq	64(%rsp), %r10
	movl	$0, 96(%rsp)
	call	bwg_parser__parse_v3_preset___wrapped_statements.2
	movzbl	104(%rsp), %edx
	movl	96(%rsp), %ecx
	testb	%dl, %dl
	jne	.L729
	movq	136(%rsp), %rdx
	movslq	4(%rdx), %rax
	movslq	(%rdx), %rdx
	cmpl	%edx, %eax
	jge	.L724
	testl	%ecx, %ecx
	jg	.L725
.L726:
	movslq	4(%rbx), %rax
	movslq	(%rbx), %rdx
	cmpl	%eax, %edx
	jg	.L745
.L740:
	subq	%rdx, %rax
	addq	$1, %rax
	cmpq	$2147483647, %rax
	jg	.L739
	movl	%eax, %esi
	cmpl	%esi, %ecx
	jle	.L745
.L758:
	leaq	.LC65(%rip), %rax
.L747:
	movq	%rax, 48(%rsp)
	leaq	48(%rsp), %rcx
	leaq	.LC1(%rip), %rax
	movq	%rax, 56(%rsp)
	call	system__assertions__raise_assert_failure
	.p2align 4,,10
	.p2align 3
.L756:
	testl	%ecx, %ecx
	jle	.L726
.L735:
	leaq	.LC63(%rip), %rax
.L748:
	movq	%rax, 48(%rsp)
	leaq	48(%rsp), %rcx
	leaq	.LC2(%rip), %rax
	movq	%rax, 56(%rsp)
	call	system__assertions__raise_assert_failure
	.p2align 4,,10
	.p2align 3
.L724:
	subq	%rdx, %rax
	addq	$1, %rax
	cmpq	$2147483647, %rax
	jg	.L760
	cmpl	%eax, %ecx
	jle	.L730
.L725:
	leaq	.LC61(%rip), %rax
	jmp	.L748
.L755:
	leaq	.LC62(%rip), %rax
	jmp	.L747
.L752:
	leaq	.LC59(%rip), %rax
.L746:
	movq	%rax, 48(%rsp)
	leaq	48(%rsp), %rcx
	leaq	.LC0(%rip), %rax
	movq	%rax, 56(%rsp)
	call	system__assertions__raise_assert_failure
.L751:
	leaq	.LC58(%rip), %rax
	jmp	.L746
.L750:
	leaq	.LC57(%rip), %rax
	jmp	.L746
.L753:
	movl	$976, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
.L759:
	leaq	.LC60(%rip), %rax
	jmp	.L747
.L739:
	movl	$43, %edx
	leaq	.LC64(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L757:
	movl	$706, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L760:
	movl	$510, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
	nop
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC66:
	.ascii "failed precondition from bwg_parser.ads:25"
	.align 8
.LC67:
	.ascii "failed precondition from bwg_parser.ads:26"
	.align 8
.LC68:
	.ascii "failed precondition from bwg_parser.ads:27"
	.align 8
.LC69:
	.ascii "failed postcondition from bwg_parser.ads:28"
	.text
	.align 2
	.p2align 4
	.globl	bwg_parser__scan_presets
	.def	bwg_parser__scan_presets;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_parser__scan_presets
bwg_parser__scan_presets:
.LFB29:
	orb	$0, -4096(%rsp)
	orb	$0, -8192(%rsp)
	orb	$0, -12288(%rsp)
	orb	$0, -12408(%rsp)
	subq	$120, %rsp
	.seh_stackalloc	120
	.seh_endprologue
	movdqu	(%rcx), %xmm0
	movaps	%xmm0, 48(%rsp)
	movq	56(%rsp), %rcx
	leaq	128(%rsp), %rax
	movq	%rax, 104(%rsp)
	leaq	48(%rsp), %rax
	movslq	(%rcx), %r9
	movq	%rax, 72(%rsp)
	movq	%rdx, 88(%rsp)
	movq	%r9, 64(%rsp)
	testl	%r9d, %r9d
	jne	.L767
	cmpl	$67108863, 4(%rcx)
	jg	.L768
	movl	8(%rdx), %eax
	subl	$135, %eax
	cmpl	$1, %eax
	ja	.L769
	leaq	64(%rsp), %r10
	movq	%r8, 80(%rsp)
	call	bwg_parser__scan_presets___wrapped_statements.7
	movzbl	96(%rsp), %eax
	testb	%al, %al
	jne	.L761
	movq	80(%rsp), %rdx
	movl	(%rdx), %edx
	testl	%edx, %edx
	jle	.L770
.L761:
	nop
	addq	$120, %rsp
	ret
.L770:
	leaq	.LC69(%rip), %rax
	leaq	32(%rsp), %rcx
	movq	%rax, 32(%rsp)
	leaq	.LC1(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
.L769:
	leaq	.LC68(%rip), %rax
.L766:
	movq	%rax, 32(%rsp)
	leaq	32(%rsp), %rcx
	leaq	.LC0(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
.L768:
	leaq	.LC67(%rip), %rax
	jmp	.L766
.L767:
	leaq	.LC66(%rip), %rax
	jmp	.L766
	.seh_endproc
	.section .rdata,"dr"
	.align 16
bwg_parser__magic_prefix:
	.ascii "BrainWave Generator File"
	.globl	bwg_parser_E
	.data
	.align 2
bwg_parser_E:
	.space 2
	.section .rdata,"dr"
	.align 16
.LC12:
	.long	0
	.long	0
	.long	10
	.long	0
	.align 16
.LC13:
	.long	0
	.long	10
	.long	0
	.long	0
	.align 16
.LC14:
	.long	10
	.long	0
	.long	0
	.long	10
	.align 8
.LC46:
	.long	0
	.long	1
	.ident	"GCC: (GNAT-FSF-builds) 16.1.0"
	.def	system__assertions__raise_assert_failure;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Index_Check;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Overflow_Check;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Range_Check;	.scl	2;	.type	32;	.endef
	.def	memset;	.scl	2;	.type	32;	.endef
	.def	memcpy;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Invalid_Data;	.scl	2;	.type	32;	.endef
