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
	.ascii "failed precondition from bwg_parser.adb:317"
	.align 8
.LC12:
	.ascii "failed precondition from bwg_parser.adb:318"
	.align 8
.LC16:
	.ascii "Loop_Invariant failed at bwg_parser.adb:356"
	.align 8
.LC17:
	.ascii "Loop_Invariant failed at bwg_parser.adb:357"
	.align 8
.LC1:
	.long	1
	.long	43
	.text
	.align 2
	.p2align 4
	.def	bwg_parser__read_v2_curve;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_parser__read_v2_curve
bwg_parser__read_v2_curve:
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
	orb	$0, -12408(%rsp)
	subq	$120, %rsp
	.seh_stackalloc	120
	.seh_endprologue
	movq	8(%rcx), %rsi
	movq	(%rcx), %rbp
	movq	224(%rsp), %rax
	movl	%edx, %ecx
	movl	(%rsi), %edx
	movl	%r9d, %r12d
	testl	%edx, %edx
	jne	.L65
	movslq	4(%rsi), %r11
	movq	%r11, %r10
	cmpl	$67108863, %r11d
	jg	.L66
	movb	$0, 4(%rax)
	movdqa	.LC13(%rip), %xmm2
	leaq	8(%rax), %rdx
	leaq	1208(%rax), %r9
	movl	$0, (%rax)
	movdqa	.LC14(%rip), %xmm1
	movdqa	.LC15(%rip), %xmm0
	.p2align 5
	.p2align 4
	.p2align 3
.L28:
	movups	%xmm2, (%rdx)
	addq	$48, %rdx
	movups	%xmm1, -32(%rdx)
	movups	%xmm0, -16(%rdx)
	cmpq	%r9, %rdx
	jne	.L28
	cmpq	$182, %r11
	jg	.L29
.L63:
	movl	%ecx, %edi
.L31:
	movl	$5, %edx
.L30:
	xorl	%eax, %eax
	movb	$0, 66(%rsp)
	salq	$32, %rdx
	movw	%ax, 64(%rsp)
	movl	64(%rsp), %eax
	salq	$40, %rax
	orq	%rdi, %rax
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
.L29:
	leal	-183(%r10), %edx
	cmpl	%edx, %ecx
	jg	.L63
	testl	%ecx, %ecx
	js	.L67
	movl	%ecx, %edi
	movzbl	0(%rbp,%rdi), %r11d
	leal	-2(%r11), %edx
	cmpl	$30, %edx
	ja	.L31
	leal	184(%rcx), %r13d
	movl	%r10d, %edx
	leal	(%r11,%r11,2), %ebx
	subl	%r13d, %edx
	sall	$2, %ebx
	addl	$1, %edx
	cmpl	%edx, %ebx
	jg	.L31
	testb	%r12b, %r12b
	jne	.L68
.L33:
	leal	-1(%r11), %edx
	movl	%r13d, %ebx
	movq	%rax, 224(%rsp)
	movq	%rsi, %rax
	leaq	(%rdx,%rdx,2), %rdx
	movq	%rbx, %rsi
	movl	%r8d, 208(%rsp)
	movl	$1, %r15d
	leaq	(%rbx,%rdx,4), %rdx
	movq	%rdi, 56(%rsp)
	movq	%rax, %rbx
	movq	%rdx, 40(%rsp)
	movl	$-184, %edx
	subl	%ecx, %edx
	movl	%edx, 52(%rsp)
	jmp	.L34
	.p2align 4,,10
	.p2align 3
.L75:
	testb	%r12b, %r12b
	je	.L43
	movl	208(%rsp), %eax
	imulq	%rax, %rdi
	movl	$-2147483648, %eax
	cmpq	$-2147483648, %rdi
	jl	.L44
	cmpq	$2147483647, %rdi
	movl	$2147483647, %eax
	cmovle	%edi, %eax
.L44:
	cmpq	$100, %r15
	ja	.L69
	movq	224(%rsp), %r11
	leaq	-3(%r15,%r15,2), %rdi
	movl	%eax, 8(%r11,%rdi,4)
	movl	$10000, %eax
	cmpl	%eax, %ecx
	movl	%edx, 16(%r11,%rdi,4)
	cmovle	%ecx, %eax
	xorl	%ecx, %ecx
	testl	%eax, %eax
	cmovs	%ecx, %eax
	movl	%eax, 12(%r11,%rdi,4)
.L43:
	cmpl	$2147483636, %r14d
	je	.L70
	cmpq	40(%rsp), %rsi
	je	.L71
	addq	$12, %rsi
	addq	$1, %r15
.L34:
	movl	52(%rsp), %eax
	movl	%r13d, %edx
	movl	%esi, 48(%rsp)
	addl	%esi, %eax
	addl	%eax, %edx
	js	.L36
	cmpl	%eax, %edx
	jb	.L36
	movl	%esi, %r14d
	cmpl	%esi, %edx
	jne	.L72
	movl	4(%rbx), %eax
	cmpl	$-2147483637, %eax
	jl	.L73
	subl	$11, %eax
	cmpl	%edx, %eax
	jl	.L74
	movl	%esi, %edx
	leaq	80(%rsp), %rcx
	movq	%rbp, 80(%rsp)
	movq	%rbx, 88(%rsp)
	call	bwg_parser__read_i32_le
	leaq	80(%rsp), %rcx
	leal	4(%rsi), %edx
	movq	%rbp, 80(%rsp)
	movq	%rbx, 88(%rsp)
	movslq	%eax, %rdi
	call	bwg_parser__read_i32_le
	movl	%eax, %ecx
	leal	8(%rsi), %eax
	cmpl	%eax, (%rbx)
	jg	.L42
	cmpl	%eax, 4(%rbx)
	jl	.L42
	movzbl	8(%rsi,%rbp), %edx
	cmpl	$20, %edx
	jle	.L75
	movq	56(%rsp), %rdi
	jmp	.L31
.L68:
	movl	%r11d, (%rax)
	jmp	.L33
.L71:
	movl	48(%rsp), %eax
	xorl	%edx, %edx
	leal	12(%rax), %edi
	jmp	.L30
.L36:
	movl	$356, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L72:
	leaq	.LC16(%rip), %rax
.L64:
	movq	%rax, 96(%rsp)
	leaq	96(%rsp), %rcx
	leaq	.LC1(%rip), %rax
	movq	%rax, 104(%rsp)
	call	system__assertions__raise_assert_failure
.L70:
	movl	$397, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L69:
	movl	$390, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L74:
	leaq	.LC17(%rip), %rax
	jmp	.L64
.L73:
	movl	$357, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L42:
	movl	$362, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L67:
	movl	$336, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L66:
	leaq	.LC12(%rip), %rax
	jmp	.L64
.L65:
	leaq	.LC11(%rip), %rax
	jmp	.L64
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC18:
	.ascii "failed precondition from bwg_parser.adb:113"
	.align 8
.LC19:
	.ascii "Loop_Invariant failed at bwg_parser.adb:126"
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
	jne	.L78
	cmpl	$67108863, 4(%rdi)
	jg	.L78
	movq	%r8, %rcx
	movl	$32, %edx
	movl	$4096, %r8d
	call	memset
	movl	(%rdi), %r8d
	movl	4(%rdi), %r9d
	movl	$0, 4096(%rax)
	movq	%rax, %r11
	movl	%esi, %eax
	cmpl	%esi, %r8d
	cmovge	%r8d, %eax
	cmpl	%eax, %r9d
	jge	.L120
.L79:
	xorl	%r10d, %r10d
.L87:
	xorl	%eax, %eax
	movb	$0, 34(%rsp)
	movl	%esi, %esi
	salq	$32, %r10
	movw	%ax, 32(%rsp)
	movl	32(%rsp), %eax
	salq	$40, %rax
	orq	%rsi, %rax
	orq	%r10, %rax
	nop
	addq	$72, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	ret
	.p2align 4,,10
	.p2align 3
.L120:
	movslq	%esi, %rcx
	movl	%esi, %edx
	xorl	%r10d, %r10d
	addq	%rbp, %rcx
	jmp	.L81
	.p2align 4,,10
	.p2align 3
.L85:
	cmpl	$4096, %ebx
	je	.L88
	leal	1(%rbx), %r10d
	movb	%al, -1(%r11,%r10)
	movq	%r10, %rbx
	movl	$1, %r10d
.L88:
	cmpl	%edx, %r9d
	je	.L118
	cmpl	$2147483647, %edx
	je	.L121
	addl	$1, %edx
	cmpl	%edx, %r9d
	jl	.L118
	addq	$1, %rcx
	cmpl	%edx, %esi
	jg	.L122
.L81:
	cmpl	%edx, %r8d
	jg	.L123
	movzbl	(%rcx), %eax
	testb	%al, %al
	jne	.L85
	testb	%r10b, %r10b
	je	.L86
	movl	%ebx, 4096(%r11)
.L86:
	cmpl	$2147483647, %edx
	je	.L93
	leal	1(%rdx), %esi
	movl	$1, %r10d
	jmp	.L87
	.p2align 4,,10
	.p2align 3
.L118:
	testb	%r10b, %r10b
	je	.L87
	movl	%ebx, 4096(%r11)
	jmp	.L79
.L93:
	movl	$2147483647, %esi
	movl	$1, %r10d
	jmp	.L87
.L122:
	testb	%r10b, %r10b
	je	.L82
	movl	%ebx, 4096(%r11)
.L82:
	leaq	.LC19(%rip), %rax
.L119:
	movq	%rax, 48(%rsp)
	leaq	48(%rsp), %rcx
	leaq	.LC1(%rip), %rax
	movq	%rax, 56(%rsp)
	call	system__assertions__raise_assert_failure
.L121:
	testb	%r10b, %r10b
	je	.L91
	movl	%ebx, 4096(%r11)
.L91:
	movl	$149, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L123:
	testb	%r10b, %r10b
	je	.L84
	movl	%ebx, 4096(%r11)
.L84:
	movl	$131, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L78:
	leaq	.LC18(%rip), %rax
	jmp	.L119
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC20:
	.ascii "failed precondition from bwg_parser.adb:74"
	.align 8
.LC22:
	.ascii "Loop_Invariant failed at bwg_parser.adb:93"
	.text
	.align 2
	.p2align 4
	.def	bwg_parser__read_cstring_name.constprop.0;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_parser__read_cstring_name.constprop.0
bwg_parser__read_cstring_name.constprop.0:
.LFB38:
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
	jne	.L126
	cmpl	$67108863, 4(%rax)
	jg	.L126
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
	jge	.L167
.L124:
	nop
	addq	$48, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	ret
	.p2align 4,,10
	.p2align 3
.L167:
	movl	%r10d, %ebx
	xorl	%eax, %eax
	subl	%ecx, %ebx
	seto	%al
	jo	.L131
	cmpl	$2147483647, %ebx
	je	.L131
	addl	$1, %ebx
	cmpl	$254, %ebx
	jg	.L144
	testl	%ebx, %ebx
	js	.L168
	je	.L124
.L132:
	movq	%r8, %r9
	xorl	%edi, %edi
	jmp	.L143
	.p2align 4,,10
	.p2align 3
.L142:
	addl	$1, %eax
	movb	%dl, (%r9)
	movl	$1, %edi
	addq	$1, %r9
	cmpl	%eax, %ebx
	jle	.L165
.L143:
	movl	%ecx, %edx
	addl	%eax, %edx
	jo	.L135
	cmpl	%edx, %r10d
	jl	.L169
	cmpl	%edx, %r11d
	jg	.L170
	movslq	%edx, %rdx
	movzbl	(%rsi,%rdx), %edx
	testb	%dl, %dl
	jne	.L142
	testb	%dil, %dil
	je	.L124
.L165:
	movl	%eax, 256(%r8)
	nop
	addq	$48, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	ret
	.p2align 4,,10
	.p2align 3
.L144:
	movl	$255, %ebx
	jmp	.L132
.L135:
	testb	%dil, %dil
	je	.L137
	movl	%eax, 256(%r8)
.L137:
	movl	$93, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L169:
	testb	%dil, %dil
	je	.L139
	movl	%eax, 256(%r8)
.L139:
	leaq	.LC22(%rip), %rax
.L166:
	movq	%rax, 32(%rsp)
	leaq	32(%rsp), %rcx
	leaq	.LC0(%rip), %rax
	movq	%rax, 40(%rsp)
	call	system__assertions__raise_assert_failure
.L170:
	testb	%dil, %dil
	je	.L141
	movl	%eax, 256(%r8)
.L141:
	movl	$97, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L126:
	leaq	.LC20(%rip), %rax
	jmp	.L166
.L131:
	movl	$86, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L168:
	movl	$87, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
	nop
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC24:
	.ascii "failed precondition from bwg_parser.adb:244"
	.align 8
.LC25:
	.ascii "Loop_Invariant failed at bwg_parser.adb:283"
	.align 8
.LC26:
	.ascii "Loop_Invariant failed at bwg_parser.adb:284"
	.align 8
.LC27:
	.ascii "failed precondition from bwg_parser.adb:21"
	.align 8
.LC28:
	.ascii "failed precondition from bwg_parser.adb:22"
	.align 8
.LC29:
	.ascii "failed precondition from bwg_parser.adb:23"
	.text
	.align 2
	.p2align 4
	.def	bwg_parser__read_v3_curve;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_parser__read_v3_curve
bwg_parser__read_v3_curve:
.LFB11:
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
	movq	8(%rcx), %rbx
	movq	(%rcx), %rdi
	movl	(%rbx), %ecx
	movl	%edx, %r10d
	movl	%r8d, %esi
	testl	%ecx, %ecx
	jne	.L173
	movslq	4(%rbx), %r8
	movq	%r8, %rax
	cmpl	$67108863, %r8d
	jg	.L173
	movb	$0, 4(%r9)
	movdqa	.LC13(%rip), %xmm2
	leaq	8(%r9), %rdx
	leaq	1208(%r9), %rcx
	movl	$0, (%r9)
	movdqa	.LC14(%rip), %xmm1
	movdqa	.LC15(%rip), %xmm0
	.p2align 5
	.p2align 4
	.p2align 3
.L174:
	movups	%xmm2, (%rdx)
	addq	$48, %rdx
	movups	%xmm1, -32(%rdx)
	movups	%xmm0, -16(%rdx)
	cmpq	%rcx, %rdx
	jne	.L174
	cmpq	$22, %r8
	jg	.L209
.L212:
	movl	%r10d, %ebp
.L175:
	movl	$5, %ecx
.L177:
	xorl	%eax, %eax
	movb	$0, 66(%rsp)
	salq	$32, %rcx
	movw	%ax, 64(%rsp)
	movl	64(%rsp), %eax
	salq	$40, %rax
	orq	%rbp, %rax
	orq	%rcx, %rax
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
.L209:
	leal	-23(%rax), %edx
	cmpl	%edx, %r10d
	jg	.L212
	testl	%r10d, %r10d
	js	.L215
	movl	%r10d, %ebp
	movzbl	(%rdi,%rbp), %r12d
	leal	-2(%r12), %edx
	cmpl	$98, %edx
	ja	.L175
	leal	21(%r10), %edx
	cmpl	%edx, %eax
	jl	.L216
	addl	$24, %r10d
	movl	%eax, %edx
	leal	0(,%r12,8), %ecx
	subl	%r10d, %edx
	addl	$1, %edx
	cmpl	%ecx, %edx
	jl	.L175
	testb	%sil, %sil
	jne	.L217
.L180:
	movl	%r12d, %ecx
	leaq	(%rdi,%rbp), %r11
	movl	%r10d, %r12d
	movq	%rdi, %r8
	movq	%rbp, %r15
	movl	$1, %r14d
	movl	%r10d, %ebp
	movq	%rbx, %rdi
	movq	%r9, 216(%rsp)
	movl	%esi, %r13d
	movl	%ecx, %r10d
	jmp	.L181
	.p2align 4,,10
	.p2align 3
.L228:
	testb	%r13b, %r13b
	je	.L190
	cmpq	$100, %r14
	ja	.L218
	movl	%ebp, %edx
	leaq	80(%rsp), %rcx
	movq	%r11, 56(%rsp)
	movl	%r10d, 52(%rsp)
	movq	%r8, 80(%rsp)
	movq	%r8, 40(%rsp)
	movq	%rdi, 88(%rsp)
	call	bwg_parser__read_i32_le
	movl	(%rdi), %edx
	movq	40(%rsp), %r8
	movl	52(%rsp), %r10d
	movq	56(%rsp), %r11
	movl	%eax, %r9d
	testl	%edx, %edx
	jne	.L219
	movl	4(%rdi), %eax
	testl	%eax, %eax
	jle	.L220
	leal	4(%rbx), %edx
	cmpl	%eax, %edx
	jge	.L221
	addl	$5, %ebx
	cmpl	%eax, %ebx
	jg	.L222
	movzbl	1(%rdx,%r8), %ecx
	movzbl	(%r8,%rdx), %edx
	sall	$8, %ecx
	orl	%edx, %ecx
	movl	%ecx, %ebx
	movzwl	%cx, %edx
	orl	$-65536, %ebx
	testw	%cx, %cx
	leaq	-3(%r14,%r14,2), %rcx
	cmovs	%ebx, %edx
	movq	216(%rsp), %rbx
	leaq	(%rbx,%rcx,4), %rcx
	movl	$10000, %ebx
	cmpl	%ebx, %edx
	movl	%r9d, 8(%rcx)
	cmovg	%ebx, %edx
	xorl	%ebx, %ebx
	movl	%esi, 16(%rcx)
	testl	%edx, %edx
	cmovs	%ebx, %edx
	movl	%edx, 12(%rcx)
.L190:
	cmpl	$2147483640, %ebp
	je	.L223
	addl	$8, %ebp
	cmpl	%r14d, %r10d
	je	.L224
	addq	$1, %r14
.L181:
	leal	-8(%r12,%r14,8), %ebx
	testl	%ebx, %ebx
	js	.L183
	cmpl	%r12d, %ebx
	jb	.L183
	cmpl	%ebp, %ebx
	jne	.L225
	cmpl	$-2147483641, %eax
	jl	.L226
	leal	-7(%rax), %edx
	cmpl	%ebp, %edx
	jl	.L227
	leal	6(%rbp), %edx
	cmpl	%edx, (%rdi)
	jg	.L188
	cmpl	%edx, %eax
	jl	.L188
	movzbl	22(%r11,%r14,8), %esi
	cmpl	$20, %esi
	jle	.L228
	movq	%r15, %rbp
	jmp	.L175
.L217:
	movzbl	21(%rbp,%rdi), %edx
	movl	%r12d, (%r9)
	testb	%dl, %dl
	setne	4(%r9)
	jmp	.L180
.L224:
	xorl	%ecx, %ecx
	jmp	.L177
.L183:
	movl	$283, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L225:
	leaq	.LC25(%rip), %rax
.L213:
	movq	%rax, 96(%rsp)
	leaq	96(%rsp), %rcx
	leaq	.LC1(%rip), %rax
	movq	%rax, 104(%rsp)
	call	system__assertions__raise_assert_failure
.L219:
	leaq	.LC27(%rip), %rax
.L214:
	movq	%rax, 96(%rsp)
	leaq	96(%rsp), %rcx
	leaq	.LC0(%rip), %rax
	movq	%rax, 104(%rsp)
	call	system__assertions__raise_assert_failure
.L218:
	movl	$295, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L227:
	leaq	.LC26(%rip), %rax
	jmp	.L213
.L226:
	movl	$284, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L188:
	movl	$287, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L215:
	movl	$262, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L216:
	movl	$268, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L173:
	leaq	.LC24(%rip), %rax
	jmp	.L213
.L223:
	movl	$302, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L222:
	movl	$15, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L221:
	leaq	.LC29(%rip), %rax
	jmp	.L214
.L220:
	leaq	.LC28(%rip), %rax
	jmp	.L214
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC30:
	.ascii "failed precondition from bwg_parser.adb:603"
	.align 8
.LC32:
	.ascii "Loop_Invariant failed at bwg_parser.adb:653"
	.align 8
.LC33:
	.ascii "Loop_Invariant failed at bwg_parser.adb:692"
	.text
	.align 2
	.p2align 4
	.def	bwg_parser__parse_v2_preset;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_parser__parse_v2_preset
bwg_parser__parse_v2_preset:
.LFB14:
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
	cmpq	$-3039232, %r11
	jne	.LPSRL0
	orb	$0, -680(%rsp,%r11)
	subq	$3027624, %rsp
	.seh_stackalloc	3027624
	movaps	%xmm6, 3027552(%rsp)
	.seh_savexmm	%xmm6, 3027552
	movaps	%xmm7, 3027568(%rsp)
	.seh_savexmm	%xmm7, 3027568
	movaps	%xmm8, 3027584(%rsp)
	.seh_savexmm	%xmm8, 3027584
	movaps	%xmm9, 3027600(%rsp)
	.seh_savexmm	%xmm9, 3027600
	.seh_endprologue
	movq	8(%rcx), %rbx
	movq	(%rcx), %rdi
	movl	(%rbx), %ecx
	movl	%edx, %esi
	movq	%r8, %r12
	testl	%ecx, %ecx
	jne	.L231
	cmpl	$67108863, 4(%rbx)
	jg	.L231
	movb	$0, 180(%rsp)
	movdqa	.LC13(%rip), %xmm6
	leaq	184(%rsp), %rax
	leaq	1384(%rsp), %rdx
	movl	$0, 176(%rsp)
	movdqa	.LC14(%rip), %xmm7
	movdqa	.LC15(%rip), %xmm8
	.p2align 5
	.p2align 4
	.p2align 3
.L232:
	movups	%xmm6, (%rax)
	addq	$48, %rax
	movups	%xmm7, -32(%rax)
	movups	%xmm8, -16(%rax)
	cmpq	%rdx, %rax
	jne	.L232
	movb	$0, 1396(%rsp)
	leaq	1400(%rsp), %rax
	leaq	2600(%rsp), %rdx
	movl	$0, 1392(%rsp)
	.p2align 5
	.p2align 4
	.p2align 3
.L233:
	movups	%xmm6, (%rax)
	addq	$48, %rax
	movups	%xmm7, -32(%rax)
	movups	%xmm8, -16(%rax)
	cmpq	%rdx, %rax
	jne	.L233
	movl	$538976288, %eax
	leaq	2868(%rsp), %rcx
	movl	$32, %edx
	movl	$4096, %r8d
	movd	%eax, %xmm9
	leaq	19332(%rsp), %rbp
	movl	$0, 2864(%rsp)
	leaq	16916(%rsp), %r14
	pshufd	$0, %xmm9, %xmm9
	leaq	15708(%rsp), %r13
	movaps	%xmm9, 2832(%rsp)
	movaps	%xmm9, 2608(%rsp)
	movaps	%xmm9, 2624(%rsp)
	movaps	%xmm9, 2640(%rsp)
	movaps	%xmm9, 2656(%rsp)
	movaps	%xmm9, 2672(%rsp)
	movaps	%xmm9, 2688(%rsp)
	movaps	%xmm9, 2704(%rsp)
	movaps	%xmm9, 2720(%rsp)
	movaps	%xmm9, 2736(%rsp)
	movaps	%xmm9, 2752(%rsp)
	movaps	%xmm9, 2768(%rsp)
	movaps	%xmm9, 2784(%rsp)
	movaps	%xmm9, 2800(%rsp)
	movaps	%xmm9, 2816(%rsp)
	movups	%xmm9, 2847(%rsp)
	call	memset
	leaq	13292(%rsp), %rcx
	movq	$0, 6964(%rsp)
	movq	.LC31(%rip), %xmm0
	movq	%rcx, 64(%rsp)
	leaq	12084(%rsp), %rcx
	leaq	14500(%rsp), %rax
	movq	%rcx, 72(%rsp)
	leaq	10876(%rsp), %rcx
	leaq	18124(%rsp), %rdx
	movq	%rcx, 80(%rsp)
	leaq	9668(%rsp), %rcx
	movq	%rcx, 88(%rsp)
	leaq	8460(%rsp), %rcx
	movb	$0, 6972(%rsp)
	movl	$1024, 6976(%rsp)
	movl	$0, 7236(%rsp)
	movq	%rcx, 96(%rsp)
	movq	$1, 56(%rsp)
	movl	%esi, 3027704(%rsp)
	movq	%r12, 3027712(%rsp)
	movq	%rdi, 112(%rsp)
	movq	%rbx, 120(%rsp)
	movups	%xmm9, 7204(%rsp)
	movups	%xmm9, 6980(%rsp)
	movups	%xmm9, 6996(%rsp)
	movups	%xmm9, 7012(%rsp)
	movups	%xmm9, 7028(%rsp)
	movups	%xmm9, 7044(%rsp)
	movups	%xmm9, 7060(%rsp)
	movups	%xmm9, 7076(%rsp)
	movups	%xmm9, 7092(%rsp)
	movups	%xmm9, 7108(%rsp)
	movups	%xmm9, 7124(%rsp)
	movups	%xmm9, 7140(%rsp)
	movups	%xmm9, 7156(%rsp)
	movups	%xmm9, 7172(%rsp)
	movups	%xmm9, 7188(%rsp)
	movups	%xmm9, 7219(%rsp)
.L254:
	movq	56(%rsp), %rdi
	movq	96(%rsp), %r8
	leaq	-1(%rdi), %rcx
	imulq	$120812, %rcx, %rcx
	movl	$0, 7240(%rsp,%rcx)
	movq	%xmm0, -12088(%rbp)
	movl	$0, 7252(%rsp,%rcx)
	movb	$0, 7256(%rsp,%rcx)
	leaq	-12072(%rbp), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L234:
	movups	%xmm6, (%rcx)
	addq	$48, %rcx
	movups	%xmm7, -32(%rcx)
	movups	%xmm8, -16(%rcx)
	cmpq	%r8, %rcx
	jne	.L234
	imulq	$120812, 56(%rsp), %rcx
	movq	88(%rsp), %r8
	movl	$0, -112352(%rsp,%rcx)
	movb	$0, -112348(%rsp,%rcx)
	leaq	-10864(%rbp), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L235:
	movups	%xmm6, (%rcx)
	addq	$48, %rcx
	movups	%xmm7, -32(%rcx)
	movups	%xmm8, -16(%rcx)
	cmpq	%r8, %rcx
	jne	.L235
	imulq	$120812, 56(%rsp), %rcx
	movq	80(%rsp), %r8
	movl	$0, -111144(%rsp,%rcx)
	movb	$0, -111140(%rsp,%rcx)
	leaq	-9656(%rbp), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L236:
	movups	%xmm6, (%rcx)
	addq	$48, %rcx
	movups	%xmm7, -32(%rcx)
	movups	%xmm8, -16(%rcx)
	cmpq	%r8, %rcx
	jne	.L236
	imulq	$120812, 56(%rsp), %rcx
	movq	72(%rsp), %r8
	movl	$0, -109936(%rsp,%rcx)
	movb	$0, -109932(%rsp,%rcx)
	leaq	-8448(%rbp), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L237:
	movups	%xmm6, (%rcx)
	addq	$48, %rcx
	movups	%xmm7, -32(%rcx)
	movups	%xmm8, -16(%rcx)
	cmpq	%r8, %rcx
	jne	.L237
	imulq	$120812, 56(%rsp), %rcx
	movq	64(%rsp), %r8
	movl	$0, -108728(%rsp,%rcx)
	movb	$0, -108724(%rsp,%rcx)
	leaq	-7240(%rbp), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L238:
	movups	%xmm6, (%rcx)
	addq	$48, %rcx
	movups	%xmm7, -32(%rcx)
	movups	%xmm8, -16(%rcx)
	cmpq	%r8, %rcx
	jne	.L238
	imulq	$120812, 56(%rsp), %rcx
	movl	$0, -107520(%rsp,%rcx)
	movb	$0, -107516(%rsp,%rcx)
	leaq	-6032(%rbp), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L239:
	movups	%xmm6, (%rcx)
	addq	$48, %rcx
	movups	%xmm7, -32(%rcx)
	movups	%xmm8, -16(%rcx)
	cmpq	%rax, %rcx
	jne	.L239
	imulq	$120812, 56(%rsp), %rcx
	movl	$0, -106312(%rsp,%rcx)
	movb	$0, -106308(%rsp,%rcx)
	leaq	-4824(%rbp), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L240:
	movups	%xmm6, (%rcx)
	addq	$48, %rcx
	movups	%xmm7, -32(%rcx)
	movups	%xmm8, -16(%rcx)
	cmpq	%r13, %rcx
	jne	.L240
	imulq	$120812, 56(%rsp), %rcx
	movl	$0, -105104(%rsp,%rcx)
	movb	$0, -105100(%rsp,%rcx)
	leaq	-3616(%rbp), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L241:
	movups	%xmm6, (%rcx)
	addq	$48, %rcx
	movups	%xmm7, -32(%rcx)
	movups	%xmm8, -16(%rcx)
	cmpq	%r14, %rcx
	jne	.L241
	imulq	$120812, 56(%rsp), %rcx
	movl	$0, -103896(%rsp,%rcx)
	movb	$0, -103892(%rsp,%rcx)
	leaq	-2408(%rbp), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L242:
	movups	%xmm6, (%rcx)
	addq	$48, %rcx
	movups	%xmm7, -32(%rcx)
	movups	%xmm8, -16(%rcx)
	cmpq	%rdx, %rcx
	jne	.L242
	imulq	$120812, 56(%rsp), %rcx
	movl	$0, -102688(%rsp,%rcx)
	movb	$0, -102684(%rsp,%rcx)
	leaq	-1200(%rbp), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L243:
	movups	%xmm6, (%rcx)
	addq	$48, %rcx
	movups	%xmm7, -32(%rcx)
	movups	%xmm8, -16(%rcx)
	cmpq	%rbp, %rcx
	jne	.L243
	movq	%rdx, 104(%rsp)
	leaq	10872(%rbp), %rcx
	leaq	9664(%rbp), %r12
	movl	$1, %r15d
	leaq	8456(%rbp), %rdi
	leaq	7248(%rbp), %rsi
	leaq	6040(%rbp), %rbx
	leaq	4832(%rbp), %r11
	leaq	3624(%rbp), %r10
	leaq	2416(%rbp), %r9
	leaq	1208(%rbp), %r8
	.p2align 4
	.p2align 3
.L253:
	leaq	-1(%r15), %rdx
	imulq	$10872, %rdx, %rdx
	movl	$0, (%rdx,%rbp)
	movb	$0, 4(%rdx,%rbp)
	leaq	-10864(%rcx), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L244:
	movups	%xmm6, (%rdx)
	addq	$48, %rdx
	movups	%xmm7, -32(%rdx)
	movups	%xmm8, -16(%rdx)
	cmpq	%r8, %rdx
	jne	.L244
	imulq	$10872, %r15, %rdx
	movl	$0, -9664(%rdx,%rbp)
	movb	$0, -9660(%rdx,%rbp)
	leaq	-9656(%rcx), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L245:
	movups	%xmm6, (%rdx)
	addq	$48, %rdx
	movups	%xmm7, -32(%rdx)
	movups	%xmm8, -16(%rdx)
	cmpq	%r9, %rdx
	jne	.L245
	imulq	$10872, %r15, %rdx
	movl	$0, -8456(%rdx,%rbp)
	movb	$0, -8452(%rdx,%rbp)
	leaq	-8448(%rcx), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L246:
	movups	%xmm6, (%rdx)
	addq	$48, %rdx
	movups	%xmm7, -32(%rdx)
	movups	%xmm8, -16(%rdx)
	cmpq	%r10, %rdx
	jne	.L246
	imulq	$10872, %r15, %rdx
	movl	$0, -7248(%rdx,%rbp)
	movb	$0, -7244(%rdx,%rbp)
	leaq	-7240(%rcx), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L247:
	movups	%xmm6, (%rdx)
	addq	$48, %rdx
	movups	%xmm7, -32(%rdx)
	movups	%xmm8, -16(%rdx)
	cmpq	%r11, %rdx
	jne	.L247
	imulq	$10872, %r15, %rdx
	movl	$0, -6040(%rdx,%rbp)
	movb	$0, -6036(%rdx,%rbp)
	leaq	-6032(%rcx), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L248:
	movups	%xmm6, (%rdx)
	addq	$48, %rdx
	movups	%xmm7, -32(%rdx)
	movups	%xmm8, -16(%rdx)
	cmpq	%rbx, %rdx
	jne	.L248
	imulq	$10872, %r15, %rdx
	movl	$0, -4832(%rdx,%rbp)
	movb	$0, -4828(%rdx,%rbp)
	leaq	-4824(%rcx), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L249:
	movups	%xmm6, (%rdx)
	addq	$48, %rdx
	movups	%xmm7, -32(%rdx)
	movups	%xmm8, -16(%rdx)
	cmpq	%rdx, %rsi
	jne	.L249
	imulq	$10872, %r15, %rdx
	movl	$0, -3624(%rdx,%rbp)
	movb	$0, -3620(%rdx,%rbp)
	leaq	-3616(%rcx), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L250:
	movups	%xmm6, (%rdx)
	addq	$48, %rdx
	movups	%xmm7, -32(%rdx)
	movups	%xmm8, -16(%rdx)
	cmpq	%rdi, %rdx
	jne	.L250
	imulq	$10872, %r15, %rdx
	movl	$0, -2416(%rdx,%rbp)
	movb	$0, -2412(%rdx,%rbp)
	leaq	-2408(%rcx), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L251:
	movups	%xmm6, (%rdx)
	addq	$48, %rdx
	movups	%xmm7, -32(%rdx)
	movups	%xmm8, -16(%rdx)
	cmpq	%r12, %rdx
	jne	.L251
	imulq	$10872, %r15, %rdx
	movl	$0, -1208(%rdx,%rbp)
	movb	$0, -1204(%rdx,%rbp)
	leaq	-1200(%rcx), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L252:
	movups	%xmm6, (%rdx)
	addq	$48, %rdx
	movups	%xmm7, -32(%rdx)
	movups	%xmm8, -16(%rdx)
	cmpq	%rdx, %rcx
	jne	.L252
	addq	$1, %r15
	addq	$10872, %rcx
	addq	$10872, %r12
	addq	$10872, %rdi
	addq	$10872, %rsi
	addq	$10872, %rbx
	addq	$10872, %r11
	addq	$10872, %r10
	addq	$10872, %r9
	addq	$10872, %r8
	cmpq	$11, %r15
	jne	.L253
	addq	$1, 56(%rsp)
	movq	104(%rsp), %rdx
	addq	$120812, %rbp
	addq	$120812, %r14
	movq	56(%rsp), %rdi
	addq	$120812, %r13
	addq	$120812, 64(%rsp)
	addq	$120812, %rax
	addq	$120812, 72(%rsp)
	addq	$120812, %rdx
	addq	$120812, 80(%rsp)
	addq	$120812, 88(%rsp)
	addq	$120812, 96(%rsp)
	cmpq	$26, %rdi
	jne	.L254
	movq	120(%rsp), %rbx
	movq	3027712(%rsp), %r12
	leaq	2608(%rsp), %rdx
	movl	$3024932, %r8d
	movl	3027704(%rsp), %esi
	movq	112(%rsp), %rdi
	movq	%r12, %rcx
	call	memcpy
	movl	4(%rbx), %edx
	movslq	(%rbx), %rcx
	cmpl	%ecx, %edx
	jl	.L300
	movslq	%edx, %rax
	subq	%rcx, %rax
	addq	$1, %rax
	cmpq	$2147483647, %rax
	jg	.L338
	cmpl	$1299, %eax
	jle	.L300
	cmpl	$-2147482349, %edx
	jl	.L339
	subl	$1299, %edx
	cmpl	%edx, %esi
	jle	.L340
.L300:
	movl	$4, %eax
.L256:
	xorl	%edx, %edx
	movb	$0, 130(%rsp)
	salq	$32, %rax
	movl	%esi, %r8d
	movw	%dx, 128(%rsp)
	movl	128(%rsp), %edx
	movq	%rax, %rcx
	salq	$40, %rdx
	movq	%rdx, %rax
	orq	%r8, %rax
	orq	%rcx, %rax
	movaps	3027552(%rsp), %xmm6
	movaps	3027568(%rsp), %xmm7
	movaps	3027584(%rsp), %xmm8
	movaps	3027600(%rsp), %xmm9
	nop
	addq	$3027624, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
.L340:
	movl	%esi, %edx
	leaq	144(%rsp), %rcx
	movq	%rdi, 144(%rsp)
	movq	%rbx, 152(%rsp)
	call	bwg_parser__read_u32_le
	movl	%eax, 64(%rsp)
	leal	4(%rsi), %eax
	cmpl	%eax, (%rbx)
	jg	.L260
	cmpl	%eax, 4(%rbx)
	jl	.L260
	movl	64(%rsp), %ecx
	movslq	%esi, %rbp
	movzbl	4(%rbp,%rdi), %eax
	leal	-1300(%rcx), %edx
	cmpl	$3630039, %edx
	ja	.L300
	testb	%al, %al
	jne	.L300
	leal	5(%rsi), %edx
	movq	%r12, %r8
	leaq	144(%rsp), %rcx
	movq	%rdi, 144(%rsp)
	movq	%rbx, 152(%rsp)
	call	bwg_parser__read_cstring_name.constprop.0
	movl	(%rbx), %eax
	leal	852(%rsi), %edx
	cmpl	%edx, %eax
	jg	.L262
	movl	4(%rbx), %ecx
	cmpl	%edx, %ecx
	jl	.L262
	movzbl	852(%rbp,%rdi), %edx
	leal	-1(%rdx), %r8d
	cmpb	$15, %r8b
	ja	.L300
	movl	%edx, 56(%rsp)
	movl	%edx, 4360(%r12)
	leal	853(%rsi), %edx
	cmpl	%edx, %ecx
	jl	.L304
	cmpl	%edx, %eax
	jg	.L304
	movzbl	853(%rbp,%rdi), %r13d
	cmpb	$-1, %r13b
	je	.L341
	movl	$1024, 4368(%r12)
.L267:
	movl	%esi, 3027704(%rsp)
	leal	280(%rsi), %r15d
	movq	%rdi, %rsi
	leaq	280(%rbp,%rdi), %rbp
	movl	$1, %r14d
	movq	%rbx, %rdi
	jmp	.L268
	.p2align 4,,10
	.p2align 3
.L344:
	imull	$100, %eax, %eax
	movl	$600000, %ecx
	imulq	$120812, %r14, %rbx
	cmpl	$42949673, %edx
	leal	20(%r15), %edx
	cmovnb	%ecx, %eax
	leaq	144(%rsp), %rcx
	movl	%r9d, -116180(%r12,%rbx)
	movl	%eax, -116176(%r12,%rbx)
	movq	%rsi, 144(%rsp)
	movq	%rdi, 152(%rsp)
	call	bwg_parser__read_u32_le
	movl	$1, %edx
	testl	%eax, %eax
	cmove	%edx, %eax
	movl	%eax, -116172(%r12,%rbx)
	cmpl	%r14d, 56(%rsp)
	je	.L342
	addq	$1, %r14
	cmpl	%r14d, 56(%rsp)
	jl	.L343
	movl	(%rdi), %eax
	addl	$36, %r15d
	addq	$36, %rbp
.L268:
	cmpl	%eax, %r15d
	jl	.L270
	cmpl	%r15d, 4(%rdi)
	jl	.L270
	movzbl	0(%rbp), %r9d
	leal	16(%r15), %edx
	leaq	144(%rsp), %rcx
	movq	%rsi, 144(%rsp)
	movq	%rdi, 152(%rsp)
	movl	%r9d, 72(%rsp)
	call	bwg_parser__read_u32_le
	movl	72(%rsp), %r9d
	movl	%eax, %edx
	cmpl	$10, %r9d
	jle	.L344
	movl	3027704(%rsp), %esi
	jmp	.L300
.L260:
	movl	$625, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L231:
	leaq	.LC30(%rip), %rax
.L337:
	movq	%rax, 160(%rsp)
	leaq	160(%rsp), %rcx
	leaq	.LC1(%rip), %rax
	movq	%rax, 168(%rsp)
	call	system__assertions__raise_assert_failure
.L338:
	movl	$619, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L339:
	movl	$619, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L262:
	movl	$634, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L343:
	leaq	.LC32(%rip), %rax
	jmp	.L337
	.p2align 4,,10
	.p2align 3
.L342:
	movq	%rdi, %rbx
	movq	%rsi, %rdi
	movl	3027704(%rsp), %esi
	cmpl	$2147482348, %esi
	je	.L345
	leal	1300(%rsi), %edx
	leaq	260(%r12), %r8
	movq	%rdi, 144(%rsp)
	leaq	144(%rsp), %rcx
	movq	%rbx, 152(%rsp)
	call	bwg_parser__read_cstring_desc
	movl	%eax, %r15d
	shrq	$32, %rax
	testb	%al, %al
	je	.L300
	leal	3(%r13), %eax
	leaq	4644(%r12), %r14
	movl	$1, %r13d
	movb	%al, 72(%rsp)
	leaq	1392(%rsp), %rbp
	jmp	.L276
.L277:
	cmpl	%r13d, 56(%rsp)
	je	.L346
	addq	$1, %r13
	addq	$120812, %r14
	cmpl	%r13d, 56(%rsp)
	jl	.L347
.L276:
	imulq	$120812, %r13, %rax
	movl	-116180(%r12,%rax), %r10d
	cmpl	$-1, %r10d
	jl	.L277
	movq	%rbp, 32(%rsp)
	movl	%r15d, %edx
	movl	$1, %r9d
	movl	$100, %r8d
	leaq	144(%rsp), %rcx
	movl	%r10d, 80(%rsp)
	movq	%rdi, 144(%rsp)
	movq	%rbx, 152(%rsp)
	call	bwg_parser__read_v2_curve
	movl	80(%rsp), %r10d
	movl	%eax, %r15d
	shrq	$32, %rax
	movq	%rax, %rdx
	movzbl	%al, %eax
	testb	%dl, %dl
	jne	.L256
	leal	5(%r10,%r10,4), %eax
	movl	%eax, 80(%rsp)
	cmpb	$1, 72(%rsp)
	jbe	.L348
	movl	$1208, %r8d
	movq	%rbp, %rdx
	movq	%r14, %rcx
	call	memcpy
	leaq	1208(%r14), %rcx
	movl	$1208, %r8d
	movq	%rbp, %rdx
	call	memcpy
.L283:
	movl	%esi, 3027704(%rsp)
	xorl	%r10d, %r10d
	cmpl	%r10d, 80(%rsp)
	je	.L335
.L350:
	leal	1(%r10), %esi
	cmpl	$5, %esi
	jg	.L349
.L290:
	leaq	176(%rsp), %rax
	movl	%r15d, %edx
	xorl	%r9d, %r9d
	movl	$1, %r8d
	movq	%rax, 32(%rsp)
	leaq	144(%rsp), %rcx
	movq	%rdi, 144(%rsp)
	movq	%rbx, 152(%rsp)
	call	bwg_parser__read_v2_curve
	movl	%eax, %r15d
	shrq	$32, %rax
	movq	%rax, %rdx
	movzbl	%al, %eax
	testb	%dl, %dl
	jne	.L336
.L281:
	movl	%esi, %r10d
	cmpl	%r10d, 80(%rsp)
	jne	.L350
.L335:
	movl	3027704(%rsp), %esi
	jmp	.L277
.L270:
	movl	$656, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
	.p2align 4,,10
	.p2align 3
.L341:
	leal	854(%rsi), %edx
	leaq	4372(%r12), %r8
	movl	$1025, 4368(%r12)
	leaq	144(%rsp), %rcx
	movq	%rdi, 144(%rsp)
	movq	%rbx, 152(%rsp)
	call	bwg_parser__read_cstring_name.constprop.0
	movl	(%rbx), %eax
	jmp	.L267
.L304:
	movl	$641, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L347:
	leaq	.LC33(%rip), %rax
	jmp	.L337
.L346:
	movl	4(%rbx), %eax
	movl	(%rbx), %ecx
	cmpl	%ecx, %eax
	jl	.L292
	movslq	%ecx, %r8
	movslq	%eax, %rdx
	subq	%r8, %rdx
	movabsq	$4294967296, %r8
	addq	$1, %rdx
	cmpq	%r8, %rdx
	je	.L305
	testq	%rdx, %rdx
	js	.L305
	addl	$1, %eax
	subl	%ecx, %eax
	cmpl	%esi, %eax
	jb	.L292
	subl	%esi, %eax
	cmpl	64(%rsp), %eax
	jb	.L292
	movl	64(%rsp), %eax
	addl	%esi, %eax
	jo	.L297
	movl	%eax, %esi
	xorl	%eax, %eax
	jmp	.L256
.L345:
	movl	$678, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L297:
	movl	$769, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L305:
	movl	$766, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L292:
	movl	%r15d, %esi
	xorl	%eax, %eax
	jmp	.L256
.L336:
	movl	3027704(%rsp), %esi
	jmp	.L256
.L349:
	subl	$5, %r10d
	movl	$5, %ecx
	xorl	%edx, %edx
	movl	%r10d, %eax
	divl	%ecx
	movl	%edx, %r11d
	testl	%edx, %edx
	je	.L302
	leal	-1(%rdx), %eax
	cmpl	$1, %eax
	ja	.L290
	movl	$100, %r8d
.L280:
	movq	%rbp, 32(%rsp)
	movl	%r15d, %edx
	movl	$1, %r9d
	leaq	144(%rsp), %rcx
	movl	%r11d, 96(%rsp)
	movl	%r10d, 88(%rsp)
	movq	%rdi, 144(%rsp)
	movq	%rbx, 152(%rsp)
	call	bwg_parser__read_v2_curve
	movl	88(%rsp), %r10d
	movl	96(%rsp), %r11d
	movl	%eax, %r15d
	shrq	$32, %rax
	movq	%rax, %rdx
	movzbl	%al, %eax
	testb	%dl, %dl
	jne	.L336
	cmpl	$49, %r10d
	ja	.L351
	movl	%r10d, %eax
	movl	$5, %ecx
	cltd
	idivl	%ecx
	testl	%r11d, %r11d
	jne	.L285
	addl	$1, %eax
	leaq	-1(%r13), %rdx
	movl	$1208, %r8d
	imulq	$120812, %rdx, %rdx
	imulq	$10872, %rax, %rax
	addq	%rdx, %rax
	movq	%rbp, %rdx
	leaq	5852(%r12,%rax), %rcx
	call	memcpy
	jmp	.L281
	.p2align 4,,10
	.p2align 3
.L348:
	leaq	2416(%r14), %rcx
	movq	%rbp, %rdx
	movl	$1208, %r8d
	call	memcpy
	leaq	3624(%r14), %rcx
	movl	$1208, %r8d
	movq	%rbp, %rdx
	call	memcpy
	jmp	.L283
.L285:
	leal	1(%rax), %r9d
	leaq	-1(%r13), %rax
	imulq	$10872, %r9, %r9
	imulq	$120812, %rax, %rax
	addq	%rax, %r9
	addq	%r12, %r9
	subl	$1, %r11d
	je	.L352
	leaq	7060(%r9), %rcx
	movq	%rbp, %rdx
	movl	$1208, %r8d
	movq	%r9, 88(%rsp)
	call	memcpy
	movq	88(%rsp), %r9
	movl	$1208, %r8d
	movq	%rbp, %rdx
	leaq	8268(%r9), %rcx
	call	memcpy
	jmp	.L281
.L351:
	movl	$746, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L302:
	movl	$1000, %r8d
	jmp	.L280
.L352:
	leaq	9476(%r9), %rcx
	movq	%rbp, %rdx
	movl	$1208, %r8d
	movq	%r9, 88(%rsp)
	call	memcpy
	movq	88(%rsp), %r9
	movl	$1208, %r8d
	movq	%rbp, %rdx
	leaq	10684(%r9), %rcx
	call	memcpy
	jmp	.L281
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC34:
	.ascii "failed precondition from bwg_parser.adb:411"
	.align 8
.LC35:
	.ascii "Loop_Invariant failed at bwg_parser.adb:453"
	.align 8
.LC36:
	.ascii "Loop_Invariant failed at bwg_parser.adb:486"
	.text
	.align 2
	.p2align 4
	.def	bwg_parser__parse_v3_preset;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_parser__parse_v3_preset
bwg_parser__parse_v3_preset:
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
.LPSRL1:
	subq	$4096, %r11
	orb	$0, (%rsp,%r11)
	cmpq	$-3039232, %r11
	jne	.LPSRL1
	orb	$0, -664(%rsp,%r11)
	subq	$3027608, %rsp
	.seh_stackalloc	3027608
	movaps	%xmm6, 3027536(%rsp)
	.seh_savexmm	%xmm6, 3027536
	movaps	%xmm7, 3027552(%rsp)
	.seh_savexmm	%xmm7, 3027552
	movaps	%xmm8, 3027568(%rsp)
	.seh_savexmm	%xmm8, 3027568
	movaps	%xmm9, 3027584(%rsp)
	.seh_savexmm	%xmm9, 3027584
	.seh_endprologue
	movq	8(%rcx), %rbx
	movq	(%rcx), %r12
	movq	%rdx, 3027688(%rsp)
	movl	(%rbx), %edx
	movl	%r8d, %edi
	movq	%r9, %rsi
	testl	%edx, %edx
	jne	.L355
	cmpl	$67108863, 4(%rbx)
	jg	.L355
	movb	$0, 164(%rsp)
	movdqa	.LC13(%rip), %xmm6
	leaq	168(%rsp), %rax
	leaq	1368(%rsp), %rdx
	movl	$0, 160(%rsp)
	movdqa	.LC14(%rip), %xmm7
	movdqa	.LC15(%rip), %xmm8
	.p2align 5
	.p2align 4
	.p2align 3
.L356:
	movups	%xmm6, (%rax)
	addq	$48, %rax
	movups	%xmm7, -32(%rax)
	movups	%xmm8, -16(%rax)
	cmpq	%rdx, %rax
	jne	.L356
	movb	$0, 1380(%rsp)
	leaq	1384(%rsp), %rax
	leaq	2584(%rsp), %rdx
	movl	$0, 1376(%rsp)
	.p2align 5
	.p2align 4
	.p2align 3
.L357:
	movups	%xmm6, (%rax)
	addq	$48, %rax
	movups	%xmm7, -32(%rax)
	movups	%xmm8, -16(%rax)
	cmpq	%rdx, %rax
	jne	.L357
	movl	$538976288, %eax
	leaq	2852(%rsp), %rcx
	movl	$32, %edx
	movl	$4096, %r8d
	movd	%eax, %xmm9
	leaq	19316(%rsp), %rbp
	movl	$0, 2848(%rsp)
	leaq	16900(%rsp), %r14
	pshufd	$0, %xmm9, %xmm9
	leaq	15692(%rsp), %r13
	movaps	%xmm9, 2816(%rsp)
	movaps	%xmm9, 2592(%rsp)
	movaps	%xmm9, 2608(%rsp)
	movaps	%xmm9, 2624(%rsp)
	movaps	%xmm9, 2640(%rsp)
	movaps	%xmm9, 2656(%rsp)
	movaps	%xmm9, 2672(%rsp)
	movaps	%xmm9, 2688(%rsp)
	movaps	%xmm9, 2704(%rsp)
	movaps	%xmm9, 2720(%rsp)
	movaps	%xmm9, 2736(%rsp)
	movaps	%xmm9, 2752(%rsp)
	movaps	%xmm9, 2768(%rsp)
	movaps	%xmm9, 2784(%rsp)
	movaps	%xmm9, 2800(%rsp)
	movups	%xmm9, 2831(%rsp)
	call	memset
	leaq	13276(%rsp), %rcx
	movq	$0, 6948(%rsp)
	movq	.LC31(%rip), %xmm0
	movq	%rcx, 48(%rsp)
	leaq	12068(%rsp), %rcx
	leaq	14484(%rsp), %rax
	movq	%rcx, 56(%rsp)
	leaq	10860(%rsp), %rcx
	leaq	18108(%rsp), %rdx
	movq	%rcx, 64(%rsp)
	leaq	9652(%rsp), %rcx
	movq	%rcx, 72(%rsp)
	leaq	8444(%rsp), %rcx
	movb	$0, 6956(%rsp)
	movl	$1024, 6960(%rsp)
	movl	$0, 7220(%rsp)
	movq	%rcx, 80(%rsp)
	movq	$1, 40(%rsp)
	movl	%edi, 3027696(%rsp)
	movq	%rsi, 3027704(%rsp)
	movq	%r12, 96(%rsp)
	movq	%rbx, 104(%rsp)
	movups	%xmm9, 7188(%rsp)
	movups	%xmm9, 6964(%rsp)
	movups	%xmm9, 6980(%rsp)
	movups	%xmm9, 6996(%rsp)
	movups	%xmm9, 7012(%rsp)
	movups	%xmm9, 7028(%rsp)
	movups	%xmm9, 7044(%rsp)
	movups	%xmm9, 7060(%rsp)
	movups	%xmm9, 7076(%rsp)
	movups	%xmm9, 7092(%rsp)
	movups	%xmm9, 7108(%rsp)
	movups	%xmm9, 7124(%rsp)
	movups	%xmm9, 7140(%rsp)
	movups	%xmm9, 7156(%rsp)
	movups	%xmm9, 7172(%rsp)
	movups	%xmm9, 7203(%rsp)
.L378:
	movq	40(%rsp), %rsi
	movq	80(%rsp), %r8
	leaq	-1(%rsi), %rcx
	imulq	$120812, %rcx, %rcx
	movl	$0, 7224(%rsp,%rcx)
	movq	%xmm0, -12088(%rbp)
	movl	$0, 7236(%rsp,%rcx)
	movb	$0, 7240(%rsp,%rcx)
	leaq	-12072(%rbp), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L358:
	movups	%xmm6, (%rcx)
	addq	$48, %rcx
	movups	%xmm7, -32(%rcx)
	movups	%xmm8, -16(%rcx)
	cmpq	%r8, %rcx
	jne	.L358
	imulq	$120812, 40(%rsp), %rcx
	movq	72(%rsp), %r8
	movl	$0, -112368(%rsp,%rcx)
	movb	$0, -112364(%rsp,%rcx)
	leaq	-10864(%rbp), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L359:
	movups	%xmm6, (%rcx)
	addq	$48, %rcx
	movups	%xmm7, -32(%rcx)
	movups	%xmm8, -16(%rcx)
	cmpq	%r8, %rcx
	jne	.L359
	imulq	$120812, 40(%rsp), %rcx
	movq	64(%rsp), %r8
	movl	$0, -111160(%rsp,%rcx)
	movb	$0, -111156(%rsp,%rcx)
	leaq	-9656(%rbp), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L360:
	movups	%xmm6, (%rcx)
	addq	$48, %rcx
	movups	%xmm7, -32(%rcx)
	movups	%xmm8, -16(%rcx)
	cmpq	%r8, %rcx
	jne	.L360
	imulq	$120812, 40(%rsp), %rcx
	movq	56(%rsp), %r8
	movl	$0, -109952(%rsp,%rcx)
	movb	$0, -109948(%rsp,%rcx)
	leaq	-8448(%rbp), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L361:
	movups	%xmm6, (%rcx)
	addq	$48, %rcx
	movups	%xmm7, -32(%rcx)
	movups	%xmm8, -16(%rcx)
	cmpq	%r8, %rcx
	jne	.L361
	imulq	$120812, 40(%rsp), %rcx
	movq	48(%rsp), %r8
	movl	$0, -108744(%rsp,%rcx)
	movb	$0, -108740(%rsp,%rcx)
	leaq	-7240(%rbp), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L362:
	movups	%xmm6, (%rcx)
	addq	$48, %rcx
	movups	%xmm7, -32(%rcx)
	movups	%xmm8, -16(%rcx)
	cmpq	%r8, %rcx
	jne	.L362
	imulq	$120812, 40(%rsp), %rcx
	movl	$0, -107536(%rsp,%rcx)
	movb	$0, -107532(%rsp,%rcx)
	leaq	-6032(%rbp), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L363:
	movups	%xmm6, (%rcx)
	addq	$48, %rcx
	movups	%xmm7, -32(%rcx)
	movups	%xmm8, -16(%rcx)
	cmpq	%rax, %rcx
	jne	.L363
	imulq	$120812, 40(%rsp), %rcx
	movl	$0, -106328(%rsp,%rcx)
	movb	$0, -106324(%rsp,%rcx)
	leaq	-4824(%rbp), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L364:
	movups	%xmm6, (%rcx)
	addq	$48, %rcx
	movups	%xmm7, -32(%rcx)
	movups	%xmm8, -16(%rcx)
	cmpq	%r13, %rcx
	jne	.L364
	imulq	$120812, 40(%rsp), %rcx
	movl	$0, -105120(%rsp,%rcx)
	movb	$0, -105116(%rsp,%rcx)
	leaq	-3616(%rbp), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L365:
	movups	%xmm6, (%rcx)
	addq	$48, %rcx
	movups	%xmm7, -32(%rcx)
	movups	%xmm8, -16(%rcx)
	cmpq	%r14, %rcx
	jne	.L365
	imulq	$120812, 40(%rsp), %rcx
	movl	$0, -103912(%rsp,%rcx)
	movb	$0, -103908(%rsp,%rcx)
	leaq	-2408(%rbp), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L366:
	movups	%xmm6, (%rcx)
	addq	$48, %rcx
	movups	%xmm7, -32(%rcx)
	movups	%xmm8, -16(%rcx)
	cmpq	%rdx, %rcx
	jne	.L366
	imulq	$120812, 40(%rsp), %rcx
	movl	$0, -102704(%rsp,%rcx)
	movb	$0, -102700(%rsp,%rcx)
	leaq	-1200(%rbp), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L367:
	movups	%xmm6, (%rcx)
	addq	$48, %rcx
	movups	%xmm7, -32(%rcx)
	movups	%xmm8, -16(%rcx)
	cmpq	%rbp, %rcx
	jne	.L367
	movq	%rdx, 88(%rsp)
	leaq	10872(%rbp), %rcx
	leaq	9664(%rbp), %r12
	movl	$1, %r15d
	leaq	8456(%rbp), %rdi
	leaq	7248(%rbp), %rsi
	leaq	6040(%rbp), %rbx
	leaq	4832(%rbp), %r11
	leaq	3624(%rbp), %r10
	leaq	2416(%rbp), %r9
	leaq	1208(%rbp), %r8
	.p2align 4
	.p2align 3
.L377:
	leaq	-1(%r15), %rdx
	imulq	$10872, %rdx, %rdx
	movl	$0, (%rdx,%rbp)
	movb	$0, 4(%rdx,%rbp)
	leaq	-10864(%rcx), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L368:
	movups	%xmm6, (%rdx)
	addq	$48, %rdx
	movups	%xmm7, -32(%rdx)
	movups	%xmm8, -16(%rdx)
	cmpq	%r8, %rdx
	jne	.L368
	imulq	$10872, %r15, %rdx
	movl	$0, -9664(%rdx,%rbp)
	movb	$0, -9660(%rdx,%rbp)
	leaq	-9656(%rcx), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L369:
	movups	%xmm6, (%rdx)
	addq	$48, %rdx
	movups	%xmm7, -32(%rdx)
	movups	%xmm8, -16(%rdx)
	cmpq	%r9, %rdx
	jne	.L369
	imulq	$10872, %r15, %rdx
	movl	$0, -8456(%rdx,%rbp)
	movb	$0, -8452(%rdx,%rbp)
	leaq	-8448(%rcx), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L370:
	movups	%xmm6, (%rdx)
	addq	$48, %rdx
	movups	%xmm7, -32(%rdx)
	movups	%xmm8, -16(%rdx)
	cmpq	%r10, %rdx
	jne	.L370
	imulq	$10872, %r15, %rdx
	movl	$0, -7248(%rdx,%rbp)
	movb	$0, -7244(%rdx,%rbp)
	leaq	-7240(%rcx), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L371:
	movups	%xmm6, (%rdx)
	addq	$48, %rdx
	movups	%xmm7, -32(%rdx)
	movups	%xmm8, -16(%rdx)
	cmpq	%rdx, %r11
	jne	.L371
	imulq	$10872, %r15, %rdx
	movl	$0, -6040(%rdx,%rbp)
	movb	$0, -6036(%rdx,%rbp)
	leaq	-6032(%rcx), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L372:
	movups	%xmm6, (%rdx)
	addq	$48, %rdx
	movups	%xmm7, -32(%rdx)
	movups	%xmm8, -16(%rdx)
	cmpq	%rbx, %rdx
	jne	.L372
	imulq	$10872, %r15, %rdx
	movl	$0, -4832(%rdx,%rbp)
	movb	$0, -4828(%rdx,%rbp)
	leaq	-4824(%rcx), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L373:
	movups	%xmm6, (%rdx)
	addq	$48, %rdx
	movups	%xmm7, -32(%rdx)
	movups	%xmm8, -16(%rdx)
	cmpq	%rdx, %rsi
	jne	.L373
	imulq	$10872, %r15, %rdx
	movl	$0, -3624(%rdx,%rbp)
	movb	$0, -3620(%rdx,%rbp)
	leaq	-3616(%rcx), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L374:
	movups	%xmm6, (%rdx)
	addq	$48, %rdx
	movups	%xmm7, -32(%rdx)
	movups	%xmm8, -16(%rdx)
	cmpq	%rdi, %rdx
	jne	.L374
	imulq	$10872, %r15, %rdx
	movl	$0, -2416(%rdx,%rbp)
	movb	$0, -2412(%rdx,%rbp)
	leaq	-2408(%rcx), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L375:
	movups	%xmm6, (%rdx)
	addq	$48, %rdx
	movups	%xmm7, -32(%rdx)
	movups	%xmm8, -16(%rdx)
	cmpq	%r12, %rdx
	jne	.L375
	imulq	$10872, %r15, %rdx
	movl	$0, -1208(%rdx,%rbp)
	movb	$0, -1204(%rdx,%rbp)
	leaq	-1200(%rcx), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L376:
	movups	%xmm6, (%rdx)
	addq	$48, %rdx
	movups	%xmm7, -32(%rdx)
	movups	%xmm8, -16(%rdx)
	cmpq	%rdx, %rcx
	jne	.L376
	addq	$1, %r15
	addq	$10872, %rcx
	addq	$10872, %r12
	addq	$10872, %rdi
	addq	$10872, %rsi
	addq	$10872, %rbx
	addq	$10872, %r11
	addq	$10872, %r10
	addq	$10872, %r9
	addq	$10872, %r8
	cmpq	$11, %r15
	jne	.L377
	addq	$1, 40(%rsp)
	movq	88(%rsp), %rdx
	addq	$120812, %rbp
	addq	$120812, %r14
	movq	40(%rsp), %rsi
	addq	$120812, %r13
	addq	$120812, 48(%rsp)
	addq	$120812, %rax
	addq	$120812, 56(%rsp)
	addq	$120812, %rdx
	addq	$120812, 64(%rsp)
	addq	$120812, 72(%rsp)
	addq	$120812, 80(%rsp)
	cmpq	$26, %rsi
	jne	.L378
	movq	104(%rsp), %rbx
	movq	3027704(%rsp), %rsi
	leaq	2592(%rsp), %rdx
	movl	$3024932, %r8d
	movl	3027696(%rsp), %edi
	movq	96(%rsp), %r12
	movq	%rsi, %rcx
	call	memcpy
	movl	4(%rbx), %edx
	movslq	(%rbx), %rcx
	cmpl	%ecx, %edx
	jl	.L441
	movslq	%edx, %rax
	subq	%rcx, %rax
	addq	$1, %rax
	cmpq	$2147483647, %rax
	jg	.L474
	cmpl	$1643, %eax
	jle	.L441
	cmpl	$-2147482005, %edx
	jl	.L475
	subl	$1643, %edx
	cmpl	%edx, %edi
	jle	.L476
.L441:
	movl	$4, %edx
.L380:
	xorl	%eax, %eax
	movb	$0, 114(%rsp)
	movl	%edi, %ecx
	salq	$32, %rdx
	movw	%ax, 112(%rsp)
	movl	112(%rsp), %eax
	salq	$40, %rax
	orq	%rcx, %rax
	orq	%rdx, %rax
	movaps	3027536(%rsp), %xmm6
	movaps	3027552(%rsp), %xmm7
	movaps	3027568(%rsp), %xmm8
	movaps	3027584(%rsp), %xmm9
	nop
	addq	$3027608, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
.L476:
	movl	%edi, %edx
	leaq	128(%rsp), %rcx
	movq	%r12, 128(%rsp)
	movq	%rbx, 136(%rsp)
	call	bwg_parser__read_u32_le
	movl	%eax, 48(%rsp)
	leal	4(%rdi), %eax
	cmpl	%eax, (%rbx)
	jg	.L384
	cmpl	%eax, 4(%rbx)
	jl	.L384
	movl	48(%rsp), %ecx
	movslq	%edi, %rbp
	movzbl	4(%rbp,%r12), %eax
	leal	-1644(%rcx), %edx
	cmpl	$3629695, %edx
	ja	.L441
	testb	%al, %al
	jne	.L441
	leal	5(%rdi), %edx
	movq	%rsi, %r8
	leaq	128(%rsp), %rcx
	movq	%r12, 128(%rsp)
	movq	%rbx, 136(%rsp)
	call	bwg_parser__read_cstring_name.constprop.0
	leal	1176(%rdi), %eax
	cmpl	%eax, (%rbx)
	jg	.L386
	cmpl	%eax, 4(%rbx)
	jl	.L386
	movzbl	1176(%rbp,%r12), %eax
	leal	-1(%rax), %edx
	cmpb	$24, %dl
	ja	.L441
	movzbl	%al, %r14d
	leal	1180(%rdi), %edx
	leaq	128(%rsp), %rcx
	movl	%r14d, 4360(%rsi)
	movq	%r12, 128(%rsp)
	movq	%rbx, 136(%rsp)
	call	bwg_parser__read_u32_le
	leal	1184(%rdi), %edx
	leaq	4372(%rsi), %r8
	movl	%eax, 4368(%rsi)
	leaq	128(%rsp), %rcx
	movq	%r12, 128(%rsp)
	movq	%rbx, 136(%rsp)
	call	bwg_parser__read_cstring_name.constprop.0
	movl	(%rbx), %eax
	leal	1624(%rdi), %edx
	cmpl	%edx, %eax
	jg	.L388
	cmpl	%edx, 4(%rbx)
	jl	.L388
	cmpb	$0, 1624(%rbp,%r12)
	movl	%edi, 3027696(%rsp)
	leal	280(%rdi), %r13d
	movq	%rsi, %rdi
	setne	4364(%rsi)
	movl	$1, %r15d
	leaq	280(%rbp,%r12), %rsi
	jmp	.L390
	.p2align 4,,10
	.p2align 3
.L479:
	imulq	$120812, %r15, %rbp
	leal	4(%r13), %edx
	leaq	128(%rsp), %rcx
	addq	%rdi, %rbp
	movl	%eax, -116180(%rbp)
	movq	%r12, 128(%rsp)
	movq	%rbx, 136(%rsp)
	call	bwg_parser__read_u32_le
	leal	8(%r13), %edx
	leaq	128(%rsp), %rcx
	movl	%eax, -116176(%rbp)
	movq	%r12, 128(%rsp)
	movq	%rbx, 136(%rsp)
	call	bwg_parser__read_u32_le
	movl	$1, %edx
	testl	%eax, %eax
	cmove	%edx, %eax
	movl	%eax, -116172(%rbp)
	cmpl	%r15d, %r14d
	je	.L477
	addq	$1, %r15
	cmpl	%r15d, %r14d
	jl	.L478
	movl	(%rbx), %eax
	addl	$36, %r13d
	addq	$36, %rsi
.L390:
	cmpl	%eax, %r13d
	jl	.L392
	cmpl	%r13d, 4(%rbx)
	jl	.L392
	movzbl	(%rsi), %eax
	cmpl	$10, %eax
	jle	.L479
	movl	3027696(%rsp), %edi
	jmp	.L441
.L384:
	movl	$431, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L355:
	leaq	.LC34(%rip), %rax
.L473:
	movq	%rax, 144(%rsp)
	leaq	144(%rsp), %rcx
	leaq	.LC1(%rip), %rax
	movq	%rax, 152(%rsp)
	call	system__assertions__raise_assert_failure
.L474:
	movl	$425, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L475:
	movl	$425, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L386:
	movl	$440, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L478:
	leaq	.LC35(%rip), %rax
	jmp	.L473
	.p2align 4,,10
	.p2align 3
.L477:
	movq	%rdi, %rsi
	movl	3027696(%rsp), %edi
	cmpl	$2147482004, %edi
	je	.L480
	leal	1644(%rdi), %edx
	leaq	260(%rsi), %r8
	movq	%r12, 128(%rsp)
	leaq	128(%rsp), %rcx
	movq	%rbx, 136(%rsp)
	call	bwg_parser__read_cstring_desc
	movl	%eax, 40(%rsp)
	shrq	$32, %rax
	testb	%al, %al
	je	.L441
	movl	%edi, 3027696(%rsp)
	movl	%r14d, %ebp
	movq	%r12, %rdi
	movq	%rsi, %r14
	leaq	4644(%rsi), %r13
	movl	$1, %r15d
	movq	%rbx, %r12
.L397:
	imulq	$120812, %r15, %rax
	imull	$14, -116180(%r14,%rax), %eax
	addl	$35, %eax
	movl	%eax, 56(%rsp)
	jns	.L481
.L398:
	cmpl	%r15d, %ebp
	je	.L482
	addq	$1, %r15
	addq	$120812, %r13
	cmpl	%r15d, %ebp
	jge	.L397
	leaq	.LC36(%rip), %rax
	jmp	.L473
.L482:
	movq	3027688(%rsp), %rax
	movl	3027696(%rsp), %edi
	cmpb	$0, 12(%rax)
	jne	.L432
	movl	4(%r12), %eax
	movl	(%r12), %ecx
	cmpl	%ecx, %eax
	jl	.L432
	movslq	%ecx, %r8
	movslq	%eax, %rdx
	subq	%r8, %rdx
	movabsq	$4294967296, %r8
	addq	$1, %rdx
	cmpq	%r8, %rdx
	je	.L442
	testq	%rdx, %rdx
	js	.L442
	addl	$1, %eax
	subl	%ecx, %eax
	cmpl	%edi, %eax
	jb	.L432
	subl	%edi, %eax
	cmpl	48(%rsp), %eax
	jb	.L432
	movl	48(%rsp), %r15d
	addl	%edi, %r15d
	jo	.L437
	movl	%r15d, %edi
	xorl	%edx, %edx
	jmp	.L380
	.p2align 4,,10
	.p2align 3
.L481:
	movl	%ebp, 64(%rsp)
	movl	$-36, %ebx
	movl	$-1, %eax
	jmp	.L430
.L483:
	cmpl	$35, %esi
	jle	.L400
	movl	%ebx, %eax
	movl	$2454267027, %ecx
	shrl	%eax
	imulq	%rcx, %rax
	shrq	$34, %rax
	imull	$14, %eax, %edx
	movl	%ebx, %eax
	subl	%edx, %eax
	leal	-9(%rax), %edx
	cmpl	$3, %edx
	jbe	.L401
	cmpl	$4, %eax
	jle	.L401
.L400:
	movl	40(%rsp), %edx
	leaq	160(%rsp), %r9
	xorl	%r8d, %r8d
	leaq	128(%rsp), %rcx
	movq	%rdi, 128(%rsp)
	movq	%r12, 136(%rsp)
	call	bwg_parser__read_v3_curve
	movl	%eax, 40(%rsp)
	shrq	$32, %rax
	movzbl	%al, %edx
	testb	%al, %al
	jne	.L472
.L403:
	cmpl	%esi, 56(%rsp)
	je	.L470
.L471:
	addl	$1, %ebx
	movl	%esi, %eax
.L430:
	leal	-4(%rax), %edx
	leal	1(%rax), %esi
	cmpl	$3, %edx
	jbe	.L399
	cmpl	$1, %esi
	jle	.L399
	subl	$29, %eax
	cmpl	$3, %eax
	ja	.L483
.L399:
	movl	40(%rsp), %edx
	leaq	1376(%rsp), %rbp
	movl	$1, %r8d
	leaq	128(%rsp), %rcx
	movq	%rbp, %r9
	movq	%rdi, 128(%rsp)
	movq	%r12, 136(%rsp)
	call	bwg_parser__read_v3_curve
	movl	%eax, 40(%rsp)
	shrq	$32, %rax
	movzbl	%al, %edx
	testb	%al, %al
	jne	.L472
	cmpl	$33, %esi
	ja	.L404
	leaq	.L406(%rip), %rcx
	movl	%esi, %eax
	movslq	(%rcx,%rax,4), %rax
	addq	%rcx, %rax
	jmp	*%rax
	.section .rdata,"dr"
	.align 4
.L406:
	.long	.L415-.L406
	.long	.L414-.L406
	.long	.L404-.L406
	.long	.L404-.L406
	.long	.L404-.L406
	.long	.L413-.L406
	.long	.L412-.L406
	.long	.L411-.L406
	.long	.L410-.L406
	.long	.L404-.L406
	.long	.L404-.L406
	.long	.L404-.L406
	.long	.L404-.L406
	.long	.L404-.L406
	.long	.L404-.L406
	.long	.L404-.L406
	.long	.L404-.L406
	.long	.L404-.L406
	.long	.L404-.L406
	.long	.L404-.L406
	.long	.L404-.L406
	.long	.L404-.L406
	.long	.L404-.L406
	.long	.L404-.L406
	.long	.L404-.L406
	.long	.L404-.L406
	.long	.L404-.L406
	.long	.L404-.L406
	.long	.L404-.L406
	.long	.L404-.L406
	.long	.L409-.L406
	.long	.L408-.L406
	.long	.L407-.L406
	.long	.L405-.L406
	.text
.L401:
	movl	40(%rsp), %edx
	leaq	1376(%rsp), %rbp
	movl	$1, %r8d
	leaq	128(%rsp), %rcx
	movq	%rbp, %r9
	movq	%rdi, 128(%rsp)
	movq	%r12, 136(%rsp)
	call	bwg_parser__read_v3_curve
	movl	%eax, 40(%rsp)
	shrq	$32, %rax
	movzbl	%al, %edx
	testb	%al, %al
	jne	.L472
.L439:
	cmpl	$139, %ebx
	jg	.L484
	movl	%ebx, %eax
	movl	$2454267027, %edx
	shrl	%eax
	imulq	%rdx, %rax
	movl	%ebx, %edx
	shrq	$34, %rax
	imull	$14, %eax, %ecx
	subl	%ecx, %edx
	cmpl	$12, %edx
	ja	.L403
	leaq	.L421(%rip), %rcx
	movslq	(%rcx,%rdx,4), %rdx
	addq	%rcx, %rdx
	jmp	*%rdx
	.section .rdata,"dr"
	.align 4
.L421:
	.long	.L429-.L421
	.long	.L428-.L421
	.long	.L427-.L421
	.long	.L426-.L421
	.long	.L425-.L421
	.long	.L403-.L421
	.long	.L403-.L421
	.long	.L403-.L421
	.long	.L403-.L421
	.long	.L424-.L421
	.long	.L423-.L421
	.long	.L422-.L421
	.long	.L420-.L421
	.text
.L405:
	leaq	10872(%r13), %rcx
	movl	$1208, %r8d
	leaq	1376(%rsp), %rdx
	call	memcpy
	jmp	.L403
.L420:
	addl	$1, %eax
	leaq	-1(%r15), %rdx
	movl	$1208, %r8d
	addq	$1, %rax
	imulq	$120812, %rdx, %rdx
	imulq	$10872, %rax, %rax
	addq	%rdx, %rax
	movq	%rbp, %rdx
	leaq	4644(%r14,%rax), %rcx
	call	memcpy
	jmp	.L403
.L422:
	addl	$1, %eax
	leaq	-1(%r15), %rdx
	movl	$1208, %r8d
	imulq	$120812, %rdx, %rdx
	imulq	$10872, %rax, %rax
	addq	%rdx, %rax
	movq	%rbp, %rdx
	leaq	14308(%r14,%rax), %rcx
	call	memcpy
	jmp	.L403
.L423:
	addl	$1, %eax
	leaq	-1(%r15), %rdx
	movl	$1208, %r8d
	imulq	$120812, %rdx, %rdx
	imulq	$10872, %rax, %rax
	addq	%rdx, %rax
	movq	%rbp, %rdx
	leaq	13100(%r14,%rax), %rcx
	call	memcpy
	jmp	.L403
.L424:
	addl	$1, %eax
	leaq	-1(%r15), %rdx
	movl	$1208, %r8d
	imulq	$120812, %rdx, %rdx
	imulq	$10872, %rax, %rax
	addq	%rdx, %rax
	movq	%rbp, %rdx
	leaq	11892(%r14,%rax), %rcx
	call	memcpy
	jmp	.L403
.L425:
	addl	$1, %eax
	leaq	-1(%r15), %rdx
	movl	$1208, %r8d
	imulq	$120812, %rdx, %rdx
	imulq	$10872, %rax, %rax
	addq	%rdx, %rax
	movq	%rbp, %rdx
	leaq	10684(%r14,%rax), %rcx
	call	memcpy
	jmp	.L403
.L426:
	addl	$1, %eax
	leaq	-1(%r15), %rdx
	movl	$1208, %r8d
	imulq	$120812, %rdx, %rdx
	imulq	$10872, %rax, %rax
	addq	%rdx, %rax
	movq	%rbp, %rdx
	leaq	9476(%r14,%rax), %rcx
	call	memcpy
	jmp	.L403
.L427:
	addl	$1, %eax
	leaq	-1(%r15), %rdx
	movl	$1208, %r8d
	imulq	$120812, %rdx, %rdx
	imulq	$10872, %rax, %rax
	addq	%rdx, %rax
	movq	%rbp, %rdx
	leaq	8268(%r14,%rax), %rcx
	call	memcpy
	jmp	.L403
.L428:
	addl	$1, %eax
	leaq	-1(%r15), %rdx
	movl	$1208, %r8d
	imulq	$120812, %rdx, %rdx
	imulq	$10872, %rax, %rax
	addq	%rdx, %rax
	movq	%rbp, %rdx
	leaq	7060(%r14,%rax), %rcx
	call	memcpy
	jmp	.L403
.L429:
	addl	$1, %eax
	leaq	-1(%r15), %rdx
	movl	$1208, %r8d
	imulq	$120812, %rdx, %rdx
	imulq	$10872, %rax, %rax
	addq	%rdx, %rax
	movq	%rbp, %rdx
	leaq	5852(%r14,%rax), %rcx
	call	memcpy
	jmp	.L403
.L484:
	movl	$550, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
	.p2align 4,,10
	.p2align 3
.L407:
	leaq	9664(%r13), %rcx
	movl	$1208, %r8d
	leaq	1376(%rsp), %rdx
	call	memcpy
	jmp	.L471
.L408:
	leaq	8456(%r13), %rcx
	movl	$1208, %r8d
	leaq	1376(%rsp), %rdx
	call	memcpy
	jmp	.L403
.L409:
	leaq	7248(%r13), %rcx
	movl	$1208, %r8d
	leaq	1376(%rsp), %rdx
	call	memcpy
	jmp	.L471
.L410:
	leaq	6040(%r13), %rcx
	movl	$1208, %r8d
	leaq	1376(%rsp), %rdx
	call	memcpy
	jmp	.L471
.L411:
	leaq	4832(%r13), %rcx
	movl	$1208, %r8d
	leaq	1376(%rsp), %rdx
	call	memcpy
	jmp	.L403
.L412:
	leaq	3624(%r13), %rcx
	movl	$1208, %r8d
	leaq	1376(%rsp), %rdx
	call	memcpy
	jmp	.L471
.L413:
	leaq	2416(%r13), %rcx
	movl	$1208, %r8d
	leaq	1376(%rsp), %rdx
	call	memcpy
	jmp	.L403
.L414:
	leaq	1208(%r13), %rcx
	movl	$1208, %r8d
	leaq	1376(%rsp), %rdx
	call	memcpy
	jmp	.L403
.L415:
	movl	$1208, %r8d
	leaq	1376(%rsp), %rdx
	movq	%r13, %rcx
	call	memcpy
	jmp	.L471
.L404:
	cmpl	$35, %esi
	jle	.L403
	jmp	.L439
.L480:
	movl	$474, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L437:
	movl	$589, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L442:
	movl	$586, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L432:
	movl	40(%rsp), %edi
	xorl	%edx, %edx
	jmp	.L380
.L392:
	movl	$456, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L388:
	movl	$449, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
	.p2align 4,,10
	.p2align 3
.L470:
	movl	64(%rsp), %ebp
	jmp	.L398
.L472:
	movl	3027696(%rsp), %edi
	jmp	.L380
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC37:
	.ascii "failed precondition from bwg_parser.ads:13"
	.align 8
.LC38:
	.ascii "failed precondition from bwg_parser.ads:14"
	.text
	.align 2
	.p2align 4
	.globl	bwg_parser__parse_header
	.def	bwg_parser__parse_header;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_parser__parse_header
bwg_parser__parse_header:
.LFB10:
	pushq	%rbx
	.seh_pushreg	%rbx
	orb	$0, -4096(%rsp)
	orb	$0, -8192(%rsp)
	orb	$0, -12288(%rsp)
	orb	$0, -12368(%rsp)
	subq	$80, %rsp
	.seh_stackalloc	80
	.seh_endprologue
	movq	8(%rcx), %r10
	movq	(%rcx), %r8
	movl	(%r10), %eax
	movq	%rdx, %r9
	testl	%eax, %eax
	jne	.L502
	movslq	4(%r10), %rcx
	cmpq	$67108863, %rcx
	jg	.L503
	movq	$1, (%rdx)
	movl	$1, %eax
	movq	$136, 8(%rdx)
	cmpq	$133, %rcx
	jle	.L485
	xorl	%eax, %eax
	leaq	bwg_parser__magic_prefix(%rip), %rdx
	jmp	.L489
	.p2align 5
	.p2align 4,,10
	.p2align 3
.L505:
	addq	$1, %rax
	cmpq	$24, %rax
	je	.L504
.L489:
	movzbl	(%r8,%rax), %r11d
	cmpb	%r11b, (%rdx,%rax)
	je	.L505
	movl	$2, %eax
.L485:
	nop
	addq	$80, %rsp
	popq	%rbx
	ret
	.p2align 4,,10
	.p2align 3
.L504:
	leaq	48(%rsp), %rbx
	cmpq	$134, %rcx
	je	.L490
	movl	$128, %edx
	leaq	48(%rsp), %rcx
	movq	%r9, 104(%rsp)
	leaq	48(%rsp), %rbx
	movq	%r8, 48(%rsp)
	movq	%r8, 40(%rsp)
	movq	%r10, 56(%rsp)
	movq	%r10, 32(%rsp)
	call	bwg_parser__read_u32_le
	movq	32(%rsp), %r10
	movq	40(%rsp), %r8
	cmpl	$3, %eax
	movq	104(%rsp), %r9
	je	.L506
	cmpl	$2, %eax
	je	.L507
.L490:
	movl	$127, %edx
	movq	%rbx, %rcx
	movq	%r8, 48(%rsp)
	movq	%r8, 40(%rsp)
	movq	%r10, 56(%rsp)
	movq	%r10, 32(%rsp)
	movq	%r9, 104(%rsp)
	call	bwg_parser__read_u32_le
	movq	32(%rsp), %r10
	movq	40(%rsp), %r8
	cmpl	$3, %eax
	je	.L508
	cmpl	$2, %eax
	movl	$3, %eax
	jne	.L485
	movl	$131, %edx
	movq	%rbx, %rcx
	movq	%r8, 48(%rsp)
	movq	%r10, 56(%rsp)
	call	bwg_parser__read_u32_le
	movq	104(%rsp), %r9
	pxor	%xmm0, %xmm0
	movups	%xmm0, (%r9)
	movl	$135, 8(%r9)
	movb	$1, 12(%r9)
	movl	%eax, 4(%r9)
	xorl	%eax, %eax
.L509:
	nop
	addq	$80, %rsp
	popq	%rbx
	ret
.L508:
	movl	$131, %edx
	movq	%rbx, %rcx
	movq	%r8, 48(%rsp)
	movq	%r10, 56(%rsp)
	call	bwg_parser__read_u32_le
	movq	104(%rsp), %r9
	pxor	%xmm0, %xmm0
	movups	%xmm0, (%r9)
	movl	%eax, 4(%r9)
	xorl	%eax, %eax
	movb	$1, (%r9)
	movl	$135, 8(%r9)
	movb	$1, 12(%r9)
	jmp	.L509
.L506:
	movl	$132, %edx
	movq	%rbx, %rcx
	movq	%r8, 48(%rsp)
	movq	%r10, 56(%rsp)
	call	bwg_parser__read_u32_le
	movq	104(%rsp), %r9
	pxor	%xmm0, %xmm0
	movups	%xmm0, (%r9)
	movl	%eax, 4(%r9)
	xorl	%eax, %eax
	movb	$1, (%r9)
	movl	$136, 8(%r9)
	jmp	.L509
.L507:
	movl	$132, %edx
	movq	%rbx, %rcx
	movq	%r9, 104(%rsp)
	movq	%r8, 48(%rsp)
	movq	%r10, 56(%rsp)
	call	bwg_parser__read_u32_le
	movq	104(%rsp), %r9
	pxor	%xmm0, %xmm0
	movups	%xmm0, (%r9)
	movl	%eax, 4(%r9)
	xorl	%eax, %eax
	movl	$136, 8(%r9)
	jmp	.L509
.L503:
	leaq	.LC38(%rip), %rax
.L501:
	movq	%rax, 64(%rsp)
	leaq	64(%rsp), %rcx
	leaq	.LC0(%rip), %rax
	movq	%rax, 72(%rsp)
	call	system__assertions__raise_assert_failure
.L502:
	leaq	.LC37(%rip), %rax
	jmp	.L501
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC39:
	.ascii "failed precondition from bwg_parser.ads:35"
	.align 8
.LC40:
	.ascii "failed precondition from bwg_parser.ads:36"
	.align 8
.LC41:
	.ascii "failed precondition from bwg_parser.ads:37"
	.text
	.align 2
	.p2align 4
	.globl	bwg_parser__parse_preset
	.def	bwg_parser__parse_preset;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_parser__parse_preset
bwg_parser__parse_preset:
.LFB15:
	orb	$0, -4096(%rsp)
	orb	$0, -8192(%rsp)
	orb	$0, -12288(%rsp)
	orb	$0, -12376(%rsp)
	subq	$88, %rsp
	.seh_stackalloc	88
	.seh_endprologue
	movq	(%rcx), %r10
	movq	8(%rcx), %rcx
	movl	%r8d, %eax
	movl	(%rcx), %r8d
	testl	%r8d, %r8d
	jne	.L518
	cmpl	$67108863, 4(%rcx)
	jg	.L519
	movl	8(%rdx), %r11d
	leal	-135(%r11), %r8d
	cmpl	$1, %r8d
	ja	.L520
	cmpb	$1, (%rdx)
	ja	.L521
	movq	%rcx, 56(%rsp)
	leaq	48(%rsp), %rcx
	movq	%r10, 48(%rsp)
	je	.L522
	movl	%eax, %edx
	movq	%r9, %r8
	call	bwg_parser__parse_v2_preset
	movl	%eax, %ecx
	shrq	$32, %rax
	movq	%rax, %rdx
.L516:
	xorl	%eax, %eax
	movb	$0, 34(%rsp)
	movzbl	%dl, %edx
	movw	%ax, 32(%rsp)
	movl	32(%rsp), %eax
	salq	$32, %rdx
	salq	$40, %rax
	orq	%rcx, %rax
	orq	%rdx, %rax
	nop
	addq	$88, %rsp
	ret
	.p2align 4,,10
	.p2align 3
.L522:
	movl	%eax, %r8d
	call	bwg_parser__parse_v3_preset
	movl	%eax, %ecx
	shrq	$32, %rax
	movq	%rax, %rdx
	jmp	.L516
.L521:
	movl	$786, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
.L520:
	leaq	.LC41(%rip), %rax
.L517:
	movq	%rax, 64(%rsp)
	leaq	64(%rsp), %rcx
	leaq	.LC0(%rip), %rax
	movq	%rax, 72(%rsp)
	call	system__assertions__raise_assert_failure
.L519:
	leaq	.LC40(%rip), %rax
	jmp	.L517
.L518:
	leaq	.LC39(%rip), %rax
	jmp	.L517
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC42:
	.ascii "failed precondition from bwg_parser.ads:22"
	.align 8
.LC43:
	.ascii "failed precondition from bwg_parser.ads:23"
	.align 8
.LC44:
	.ascii "failed precondition from bwg_parser.ads:24"
	.align 8
.LC45:
	.ascii "Loop_Invariant failed at bwg_parser.adb:816"
	.align 8
.LC46:
	.ascii "Loop_Invariant failed at bwg_parser.adb:818"
	.text
	.align 2
	.p2align 4
	.globl	bwg_parser__scan_presets
	.def	bwg_parser__scan_presets;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_parser__scan_presets
bwg_parser__scan_presets:
.LFB16:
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
.LPSRL2:
	subq	$4096, %r11
	orb	$0, (%rsp,%r11)
	cmpq	$-3104768, %r11
	jne	.LPSRL2
	orb	$0, -1336(%rsp,%r11)
	subq	$3093816, %rsp
	.seh_stackalloc	3093816
	movaps	%xmm6, 3093728(%rsp)
	.seh_savexmm	%xmm6, 3093728
	movaps	%xmm7, 3093744(%rsp)
	.seh_savexmm	%xmm7, 3093744
	movaps	%xmm8, 3093760(%rsp)
	.seh_savexmm	%xmm8, 3093760
	movaps	%xmm9, 3093776(%rsp)
	.seh_savexmm	%xmm9, 3093776
	movaps	%xmm10, 3093792(%rsp)
	.seh_savexmm	%xmm10, 3093792
	.seh_endprologue
	movq	8(%rcx), %rdi
	movq	(%rcx), %r12
	movl	(%rdi), %ebx
	movq	%rdx, 3093896(%rsp)
	movq	%r8, 3093904(%rsp)
	testl	%ebx, %ebx
	jne	.L646
	cmpl	$67108863, 4(%rdi)
	jg	.L647
	movq	3093896(%rsp), %rax
	movl	8(%rax), %esi
	leal	-135(%rsi), %eax
	cmpl	$1, %eax
	ja	.L648
	movl	$538976288, %eax
	movl	$852, %ecx
	movl	$1300, %edx
	movd	%eax, %xmm9
	movq	3093896(%rsp), %rax
	pshufd	$0, %xmm9, %xmm9
	movdqa	%xmm9, %xmm0
	cmpb	$1, (%rax)
	movl	$1176, %eax
	movl	$0, 160(%rsp)
	cmovne	%ecx, %eax
	movl	%eax, 96(%rsp)
	movl	$1644, %eax
	cmovne	%edx, %eax
	movl	$1, %edx
	movl	%eax, 92(%rsp)
	leaq	168(%rsp), %rax
	.p2align 4
	.p2align 3
.L528:
	leaq	-1(%rdx), %rcx
	addq	$268, %rax
	imulq	$268, %rcx, %rcx
	movl	$0, 164(%rsp,%rcx)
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
	movl	$0, 160(%rsp,%rcx)
	cmpq	$257, %rdx
	jne	.L528
	movq	3093904(%rsp), %rcx
	leaq	160(%rsp), %rdx
	movl	$68612, %r8d
	call	memcpy
	movl	4(%rdi), %edx
	movslq	(%rdi), %rcx
	cmpl	%ecx, %edx
	jge	.L649
.L529:
	movq	3093896(%rsp), %rax
	cmpl	%ebx, 8(%rax)
	jge	.L611
	movq	.LC31(%rip), %xmm10
	movdqa	.LC14(%rip), %xmm7
	movq	%r12, %rbx
	movdqa	.LC13(%rip), %xmm8
	movdqa	.LC15(%rip), %xmm6
.L532:
	cmpl	%ecx, %edx
	jl	.L533
.L657:
	movslq	%edx, %rax
	subq	%rcx, %rax
	addq	$1, %rax
	cmpq	$2147483647, %rax
	jg	.L534
	cmpl	%eax, %esi
	jge	.L535
	subl	%esi, %eax
	jo	.L540
	cmpl	$4, %eax
	jle	.L535
	movq	3093896(%rsp), %rax
	cmpl	%esi, 8(%rax)
	jg	.L544
	movq	3093904(%rsp), %rax
	cmpl	$256, (%rax)
	jg	.L608
	leaq	128(%rsp), %r12
	movl	%esi, %edx
	movq	%rbx, 128(%rsp)
	movq	%r12, %rcx
	movq	%rdi, 136(%rsp)
	call	bwg_parser__read_u32_le
	movl	%eax, %ebp
	cmpl	$2147483643, %esi
	jg	.L650
.L548:
	movslq	(%rdi), %rcx
	leal	4(%rsi), %eax
	cmpl	%eax, %ecx
	jg	.L549
	movl	4(%rdi), %edx
	cmpl	%eax, %edx
	jl	.L549
	leal	-5(%rbp), %r8d
	cmpl	$3631334, %r8d
	ja	.L551
	movslq	%eax, %r8
	movslq	%ecx, %r9
	movslq	%edx, %rax
	subq	%r9, %rax
	addq	$1, %rax
	cmpb	$0, (%rbx,%r8)
	jne	.L552
	cmpq	$2147483647, %rax
	jg	.L651
	subl	%esi, %eax
	jo	.L555
	cmpl	%eax, 92(%rsp)
	jg	.L551
	movaps	%xmm9, 69008(%rsp)
	movl	96(%rsp), %eax
	xorl	%r13d, %r13d
	movl	$0, 69040(%rsp)
	movaps	%xmm9, 68784(%rsp)
	addl	%esi, %eax
	movaps	%xmm9, 68800(%rsp)
	seto	%r13b
	movaps	%xmm9, 68816(%rsp)
	movaps	%xmm9, 68832(%rsp)
	movaps	%xmm9, 68848(%rsp)
	movaps	%xmm9, 68864(%rsp)
	movaps	%xmm9, 68880(%rsp)
	movaps	%xmm9, 68896(%rsp)
	movaps	%xmm9, 68912(%rsp)
	movaps	%xmm9, 68928(%rsp)
	movaps	%xmm9, 68944(%rsp)
	movaps	%xmm9, 68960(%rsp)
	movaps	%xmm9, 68976(%rsp)
	movaps	%xmm9, 68992(%rsp)
	movups	%xmm9, 69023(%rsp)
	jo	.L652
	cmpl	%eax, (%rdi)
	jg	.L560
	cmpl	%eax, 4(%rdi)
	jl	.L560
	cltq
	movzbl	(%rbx,%rax), %r14d
	leal	-1(%r14), %eax
	cmpb	$24, %al
	ja	.L551
	cmpl	$2147483643, %esi
	je	.L653
	leal	5(%rsi), %edx
	leaq	68784(%rsp), %r8
	movq	%r12, %rcx
	movq	%rbx, 128(%rsp)
	movq	%rdi, 136(%rsp)
	call	bwg_parser__read_cstring_name.constprop.0
	movq	3093904(%rsp), %rax
	movl	(%rax), %eax
	cmpl	$255, %eax
	jg	.L564
	leal	1(%rax), %r15d
	cmpl	$256, %r15d
	ja	.L654
	movq	3093904(%rsp), %rcx
	movl	%r15d, (%rcx)
	cmpl	$255, %eax
	ja	.L655
	leaq	-1(%r15), %rax
	movl	$260, %r8d
	leaq	68784(%rsp), %rdx
	imulq	$268, %rax, %rax
	addq	3093904(%rsp), %rax
	movl	%esi, 4(%rax)
	imulq	$268, %r15, %r15
	leaq	8(%rax), %rcx
	call	memcpy
	movq	3093904(%rsp), %rax
	movl	%r14d, (%rax,%r15)
.L564:
	movq	3093896(%rsp), %rax
	cmpb	$0, 12(%rax)
	jne	.L656
	movl	4(%rdi), %edx
	movslq	(%rdi), %rcx
	cmpl	%ecx, %edx
	jl	.L592
	movslq	%edx, %r13
	movslq	%ecx, %rax
	subq	%rax, %r13
	addq	$1, %r13
	cmpq	$2147483647, %r13
	jg	.L593
.L592:
	subl	%esi, %r13d
	jo	.L595
	testl	%r13d, %r13d
	js	.L593
	cmpl	%ebp, %r13d
	jb	.L551
	addl	%esi, %ebp
	jo	.L598
.L643:
	movl	%ebp, %esi
	cmpl	%ecx, %edx
	jge	.L657
.L533:
	testl	%esi, %esi
	jns	.L535
	movl	%esi, %eax
	negl	%eax
	jo	.L540
	cmpl	$4, %eax
	jle	.L535
	movq	3093896(%rsp), %rax
	cmpl	8(%rax), %esi
	jl	.L544
	movq	3093904(%rsp), %rax
	cmpl	$256, (%rax)
	jg	.L608
	leaq	128(%rsp), %r12
	movl	%esi, %edx
	movq	%rbx, 128(%rsp)
	movq	%r12, %rcx
	movq	%rdi, 136(%rsp)
	call	bwg_parser__read_u32_le
	movl	%eax, %ebp
	jmp	.L548
.L552:
	cmpq	$2147483647, %rax
	jg	.L604
	subl	%esi, %eax
	jo	.L602
	testl	%eax, %eax
	js	.L604
	cmpl	%ebp, %eax
	jb	.L551
	addl	%esi, %ebp
	jno	.L643
	movl	$882, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
	.p2align 4,,10
	.p2align 3
.L656:
	leaq	69044(%rsp), %rcx
	movl	$32, %edx
	movl	$4096, %r8d
	movaps	%xmm9, 69008(%rsp)
	movl	$0, 69040(%rsp)
	leaq	85508(%rsp), %rbp
	leaq	83092(%rsp), %r14
	movaps	%xmm9, 68784(%rsp)
	leaq	81884(%rsp), %r13
	movaps	%xmm9, 68800(%rsp)
	movaps	%xmm9, 68816(%rsp)
	movaps	%xmm9, 68832(%rsp)
	movaps	%xmm9, 68848(%rsp)
	movaps	%xmm9, 68864(%rsp)
	movaps	%xmm9, 68880(%rsp)
	movaps	%xmm9, 68896(%rsp)
	movaps	%xmm9, 68912(%rsp)
	movaps	%xmm9, 68928(%rsp)
	movaps	%xmm9, 68944(%rsp)
	movaps	%xmm9, 68960(%rsp)
	movaps	%xmm9, 68976(%rsp)
	movaps	%xmm9, 68992(%rsp)
	movups	%xmm9, 69023(%rsp)
	call	memset
	leaq	79468(%rsp), %rcx
	movl	%esi, 100(%rsp)
	leaq	80676(%rsp), %rax
	movq	%rcx, 40(%rsp)
	leaq	78260(%rsp), %rcx
	leaq	84300(%rsp), %rdx
	movq	%rcx, 48(%rsp)
	leaq	77052(%rsp), %rcx
	movq	%rcx, 56(%rsp)
	leaq	75844(%rsp), %rcx
	movq	%rcx, 64(%rsp)
	leaq	74636(%rsp), %rcx
	movq	$0, 73140(%rsp)
	movb	$0, 73148(%rsp)
	movl	$1024, 73152(%rsp)
	movl	$0, 73412(%rsp)
	movq	%rcx, 72(%rsp)
	movq	$1, 32(%rsp)
	movq	%rbx, 104(%rsp)
	movq	%rdi, 112(%rsp)
	movq	%r12, 120(%rsp)
	movups	%xmm9, 73380(%rsp)
	movups	%xmm9, 73156(%rsp)
	movups	%xmm9, 73172(%rsp)
	movups	%xmm9, 73188(%rsp)
	movups	%xmm9, 73204(%rsp)
	movups	%xmm9, 73220(%rsp)
	movups	%xmm9, 73236(%rsp)
	movups	%xmm9, 73252(%rsp)
	movups	%xmm9, 73268(%rsp)
	movups	%xmm9, 73284(%rsp)
	movups	%xmm9, 73300(%rsp)
	movups	%xmm9, 73316(%rsp)
	movups	%xmm9, 73332(%rsp)
	movups	%xmm9, 73348(%rsp)
	movups	%xmm9, 73364(%rsp)
	movups	%xmm9, 73395(%rsp)
.L588:
	movq	32(%rsp), %rbx
	movq	72(%rsp), %r8
	leaq	-1(%rbx), %rcx
	imulq	$120812, %rcx, %rcx
	movl	$0, 73416(%rsp,%rcx)
	movq	%xmm10, -12088(%rbp)
	movl	$0, 73428(%rsp,%rcx)
	movb	$0, 73432(%rsp,%rcx)
	leaq	-12072(%rbp), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L568:
	movups	%xmm8, (%rcx)
	addq	$48, %rcx
	movups	%xmm7, -32(%rcx)
	movups	%xmm6, -16(%rcx)
	cmpq	%r8, %rcx
	jne	.L568
	imulq	$120812, 32(%rsp), %rcx
	movq	64(%rsp), %r8
	movl	$0, -46176(%rsp,%rcx)
	movb	$0, -46172(%rsp,%rcx)
	leaq	-10864(%rbp), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L569:
	movups	%xmm8, (%rcx)
	addq	$48, %rcx
	movups	%xmm7, -32(%rcx)
	movups	%xmm6, -16(%rcx)
	cmpq	%r8, %rcx
	jne	.L569
	imulq	$120812, 32(%rsp), %rcx
	movq	56(%rsp), %r8
	movl	$0, -44968(%rsp,%rcx)
	movb	$0, -44964(%rsp,%rcx)
	leaq	-9656(%rbp), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L570:
	movups	%xmm8, (%rcx)
	addq	$48, %rcx
	movups	%xmm7, -32(%rcx)
	movups	%xmm6, -16(%rcx)
	cmpq	%r8, %rcx
	jne	.L570
	imulq	$120812, 32(%rsp), %rcx
	movq	48(%rsp), %r8
	movl	$0, -43760(%rsp,%rcx)
	movb	$0, -43756(%rsp,%rcx)
	leaq	-8448(%rbp), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L571:
	movups	%xmm8, (%rcx)
	addq	$48, %rcx
	movups	%xmm7, -32(%rcx)
	movups	%xmm6, -16(%rcx)
	cmpq	%r8, %rcx
	jne	.L571
	imulq	$120812, 32(%rsp), %rcx
	movq	40(%rsp), %r8
	movl	$0, -42552(%rsp,%rcx)
	movb	$0, -42548(%rsp,%rcx)
	leaq	-7240(%rbp), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L572:
	movups	%xmm8, (%rcx)
	addq	$48, %rcx
	movups	%xmm7, -32(%rcx)
	movups	%xmm6, -16(%rcx)
	cmpq	%r8, %rcx
	jne	.L572
	imulq	$120812, 32(%rsp), %rcx
	movl	$0, -41344(%rsp,%rcx)
	movb	$0, -41340(%rsp,%rcx)
	leaq	-6032(%rbp), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L573:
	movups	%xmm8, (%rcx)
	addq	$48, %rcx
	movups	%xmm7, -32(%rcx)
	movups	%xmm6, -16(%rcx)
	cmpq	%rax, %rcx
	jne	.L573
	imulq	$120812, 32(%rsp), %rcx
	movl	$0, -40136(%rsp,%rcx)
	movb	$0, -40132(%rsp,%rcx)
	leaq	-4824(%rbp), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L574:
	movups	%xmm8, (%rcx)
	addq	$48, %rcx
	movups	%xmm7, -32(%rcx)
	movups	%xmm6, -16(%rcx)
	cmpq	%r13, %rcx
	jne	.L574
	imulq	$120812, 32(%rsp), %rcx
	movl	$0, -38928(%rsp,%rcx)
	movb	$0, -38924(%rsp,%rcx)
	leaq	-3616(%rbp), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L575:
	movups	%xmm8, (%rcx)
	addq	$48, %rcx
	movups	%xmm7, -32(%rcx)
	movups	%xmm6, -16(%rcx)
	cmpq	%r14, %rcx
	jne	.L575
	imulq	$120812, 32(%rsp), %rcx
	movl	$0, -37720(%rsp,%rcx)
	movb	$0, -37716(%rsp,%rcx)
	leaq	-2408(%rbp), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L576:
	movups	%xmm8, (%rcx)
	addq	$48, %rcx
	movups	%xmm7, -32(%rcx)
	movups	%xmm6, -16(%rcx)
	cmpq	%rdx, %rcx
	jne	.L576
	imulq	$120812, 32(%rsp), %rcx
	movl	$0, -36512(%rsp,%rcx)
	movb	$0, -36508(%rsp,%rcx)
	leaq	-1200(%rbp), %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L577:
	movups	%xmm8, (%rcx)
	addq	$48, %rcx
	movups	%xmm7, -32(%rcx)
	movups	%xmm6, -16(%rcx)
	cmpq	%rbp, %rcx
	jne	.L577
	movq	%rdx, 80(%rsp)
	leaq	10872(%rbp), %rcx
	leaq	9664(%rbp), %r12
	movl	$1, %r15d
	leaq	8456(%rbp), %rdi
	leaq	7248(%rbp), %rsi
	leaq	6040(%rbp), %rbx
	leaq	4832(%rbp), %r11
	leaq	3624(%rbp), %r10
	leaq	2416(%rbp), %r9
	leaq	1208(%rbp), %r8
	.p2align 4
	.p2align 3
.L587:
	leaq	-1(%r15), %rdx
	imulq	$10872, %rdx, %rdx
	movl	$0, (%rdx,%rbp)
	movb	$0, 4(%rdx,%rbp)
	leaq	-10864(%rcx), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L578:
	movups	%xmm8, (%rdx)
	addq	$48, %rdx
	movups	%xmm7, -32(%rdx)
	movups	%xmm6, -16(%rdx)
	cmpq	%r8, %rdx
	jne	.L578
	imulq	$10872, %r15, %rdx
	movl	$0, -9664(%rdx,%rbp)
	movb	$0, -9660(%rdx,%rbp)
	leaq	-9656(%rcx), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L579:
	movups	%xmm8, (%rdx)
	addq	$48, %rdx
	movups	%xmm7, -32(%rdx)
	movups	%xmm6, -16(%rdx)
	cmpq	%r9, %rdx
	jne	.L579
	imulq	$10872, %r15, %rdx
	movl	$0, -8456(%rdx,%rbp)
	movb	$0, -8452(%rdx,%rbp)
	leaq	-8448(%rcx), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L580:
	movups	%xmm8, (%rdx)
	addq	$48, %rdx
	movups	%xmm7, -32(%rdx)
	movups	%xmm6, -16(%rdx)
	cmpq	%r10, %rdx
	jne	.L580
	imulq	$10872, %r15, %rdx
	movl	$0, -7248(%rdx,%rbp)
	movb	$0, -7244(%rdx,%rbp)
	leaq	-7240(%rcx), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L581:
	movups	%xmm8, (%rdx)
	addq	$48, %rdx
	movups	%xmm7, -32(%rdx)
	movups	%xmm6, -16(%rdx)
	cmpq	%r11, %rdx
	jne	.L581
	imulq	$10872, %r15, %rdx
	movl	$0, -6040(%rdx,%rbp)
	movb	$0, -6036(%rdx,%rbp)
	leaq	-6032(%rcx), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L582:
	movups	%xmm8, (%rdx)
	addq	$48, %rdx
	movups	%xmm7, -32(%rdx)
	movups	%xmm6, -16(%rdx)
	cmpq	%rbx, %rdx
	jne	.L582
	imulq	$10872, %r15, %rdx
	movl	$0, -4832(%rdx,%rbp)
	movb	$0, -4828(%rdx,%rbp)
	leaq	-4824(%rcx), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L583:
	movups	%xmm8, (%rdx)
	addq	$48, %rdx
	movups	%xmm7, -32(%rdx)
	movups	%xmm6, -16(%rdx)
	cmpq	%rsi, %rdx
	jne	.L583
	imulq	$10872, %r15, %rdx
	movl	$0, -3624(%rdx,%rbp)
	movb	$0, -3620(%rdx,%rbp)
	leaq	-3616(%rcx), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L584:
	movups	%xmm8, (%rdx)
	addq	$48, %rdx
	movups	%xmm7, -32(%rdx)
	movups	%xmm6, -16(%rdx)
	cmpq	%rdi, %rdx
	jne	.L584
	imulq	$10872, %r15, %rdx
	movl	$0, -2416(%rdx,%rbp)
	movb	$0, -2412(%rdx,%rbp)
	leaq	-2408(%rcx), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L585:
	movups	%xmm8, (%rdx)
	addq	$48, %rdx
	movups	%xmm7, -32(%rdx)
	movups	%xmm6, -16(%rdx)
	cmpq	%rdx, %r12
	jne	.L585
	imulq	$10872, %r15, %rdx
	movl	$0, -1208(%rdx,%rbp)
	movb	$0, -1204(%rdx,%rbp)
	leaq	-1200(%rcx), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L586:
	movups	%xmm8, (%rdx)
	addq	$48, %rdx
	movups	%xmm7, -32(%rdx)
	movups	%xmm6, -16(%rdx)
	cmpq	%rdx, %rcx
	jne	.L586
	addq	$1, %r15
	addq	$10872, %rcx
	addq	$10872, %r12
	addq	$10872, %rdi
	addq	$10872, %rsi
	addq	$10872, %rbx
	addq	$10872, %r11
	addq	$10872, %r10
	addq	$10872, %r9
	addq	$10872, %r8
	cmpq	$11, %r15
	jne	.L587
	addq	$1, 32(%rsp)
	movq	80(%rsp), %rdx
	addq	$120812, %rbp
	addq	$120812, %r14
	movq	32(%rsp), %rbx
	addq	$120812, %r13
	addq	$120812, 40(%rsp)
	addq	$120812, %rax
	addq	$120812, 48(%rsp)
	addq	$120812, %rdx
	addq	$120812, 56(%rsp)
	addq	$120812, 64(%rsp)
	addq	$120812, 72(%rsp)
	cmpq	$26, %rbx
	jne	.L588
	movl	100(%rsp), %esi
	movq	104(%rsp), %rbx
	leaq	68784(%rsp), %r9
	movq	112(%rsp), %rdi
	movq	3093896(%rsp), %rdx
	movq	120(%rsp), %rcx
	movl	%esi, %r8d
	movq	%rbx, 128(%rsp)
	movq	%rdi, 136(%rsp)
	call	bwg_parser__parse_preset
	movq	%rax, %rdx
	shrq	$32, %rdx
	testb	%dl, %dl
	jne	.L551
	cmpl	%eax, %esi
	jge	.L551
	movl	4(%rdi), %edx
	movslq	(%rdi), %rcx
	movl	%eax, %esi
	jmp	.L532
.L649:
	movslq	%edx, %rbx
	movslq	%ecx, %rax
	subq	%rax, %rbx
	addq	$1, %rbx
	cmpq	$2147483647, %rbx
	jle	.L529
	movl	$810, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
	.p2align 4,,10
	.p2align 3
.L551:
	movl	$4, %eax
.L523:
	movaps	3093728(%rsp), %xmm6
	movaps	3093744(%rsp), %xmm7
	movaps	3093760(%rsp), %xmm8
	movaps	3093776(%rsp), %xmm9
	movaps	3093792(%rsp), %xmm10
	nop
	addq	$3093816, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
.L611:
	movl	$7, %eax
	jmp	.L523
.L535:
	movq	3093904(%rsp), %rax
	cmpl	$1, (%rax)
	sbbl	%eax, %eax
	andl	$7, %eax
	jmp	.L523
.L534:
	movl	$815, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L540:
	movl	$815, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L549:
	movl	$821, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L650:
	movl	$821, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L608:
	leaq	.LC46(%rip), %rax
.L645:
	movq	%rax, 144(%rsp)
	leaq	144(%rsp), %rcx
	leaq	.LC1(%rip), %rax
	movq	%rax, 152(%rsp)
	call	system__assertions__raise_assert_failure
.L544:
	leaq	.LC45(%rip), %rax
	jmp	.L645
.L647:
	leaq	.LC43(%rip), %rax
.L644:
	movq	%rax, 144(%rsp)
	leaq	144(%rsp), %rcx
	leaq	.LC0(%rip), %rax
	movq	%rax, 152(%rsp)
	call	system__assertions__raise_assert_failure
.L646:
	leaq	.LC42(%rip), %rax
	jmp	.L644
.L602:
	movl	$878, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L604:
	movl	$878, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L598:
	movl	$874, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L595:
	movl	$870, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L593:
	movl	$870, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L648:
	leaq	.LC44(%rip), %rax
	jmp	.L644
.L651:
	movl	$829, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L652:
	movl	$836, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L555:
	movl	$829, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L655:
	movl	$847, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L654:
	movl	$846, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L653:
	movl	$843, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L560:
	movl	$836, %edx
	leaq	.LC7(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
	nop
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
.LC13:
	.long	0
	.long	0
	.long	10
	.long	0
	.align 16
.LC14:
	.long	0
	.long	10
	.long	0
	.long	0
	.align 16
.LC15:
	.long	10
	.long	0
	.long	0
	.long	10
	.align 8
.LC31:
	.long	0
	.long	1
	.ident	"GCC: (GNAT-FSF-builds) 16.1.0"
	.def	system__assertions__raise_assert_failure;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Index_Check;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Overflow_Check;	.scl	2;	.type	32;	.endef
	.def	memset;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Range_Check;	.scl	2;	.type	32;	.endef
	.def	memcpy;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Invalid_Data;	.scl	2;	.type	32;	.endef
