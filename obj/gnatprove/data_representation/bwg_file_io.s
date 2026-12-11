	.file	"bwg_file_io.adb"
	.text
	.section .rdata,"dr"
.LC5:
	.ascii "bwg_file_io.adb"
	.space 1
	.text
	.align 2
	.p2align 4
	.def	bwg_file_io__write_chunk;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_file_io__write_chunk
bwg_file_io__write_chunk:
.LFB4:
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
	leaq	80(%rsp), %rbp
	.seh_setframe	%rbp, 80
	.seh_endprologue
	movq	8(%rdx), %rax
	movq	(%rdx), %r11
	movslq	4(%rax), %r10
	movq	%rcx, %rsi
	movl	(%rax), %ecx
	cmpl	%r10d, %ecx
	jle	.L21
	leaq	-17(%rbp), %rdi
	xorl	%r9d, %r9d
.L2:
	leaq	-16(%rbp), %rax
	leaq	-48(%rbp), %rdx
	movq	%rsi, %rcx
	movq	%r9, -8(%rbp)
	movq	$1, -16(%rbp)
	movq	%rdi, -48(%rbp)
	movq	%rax, -40(%rbp)
	call	ada__streams__stream_io__write__2
	nop
	leaq	8(%rbp), %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	ret
	.p2align 4,,10
	.p2align 3
.L21:
	leal	1(%r10), %r9d
	xorl	%eax, %eax
	leaq	-12288(%rsp), %r8
	movslq	%ecx, %rdx
	subl	%ecx, %r9d
	movq	%r8, %rdi
	movslq	%r9d, %r9
	testq	%r9, %r9
	cmovns	%r9, %rax
	addq	$15, %rax
	movq	%rax, %rbx
	andq	$-4096, %rax
	andq	$-16, %rbx
	subq	%rax, %rdi
	testb	$16, %ah
	je	.L3
	leaq	-16384(%rsp), %r8
	orb	$0, -16384(%rsp)
.L3:
	cmpq	%rdi, %r8
	je	.L4
.L22:
	orb	$0, -4096(%r8)
	subq	$8192, %r8
	orb	$0, (%r8)
	cmpq	%rdi, %r8
	jne	.L22
.L4:
	subq	%rbx, %rax
	orb	$0, (%rax,%r8)
	subq	%rbx, %rsp
	leaq	-1(%rdx), %rax
	subq	%rdx, %r11
	leaq	32(%rsp), %rbx
	movq	%rbx, %rdi
	jmp	.L10
	.p2align 4,,10
	.p2align 3
.L23:
	movslq	%edx, %rdx
	leaq	1(%rdx), %r8
	testq	%r8, %r8
	jle	.L8
	cmpq	%r9, %r8
	jg	.L8
	movzbl	(%r11,%rax), %r8d
	movb	%r8b, (%rbx,%rdx)
	cmpq	%rax, %r10
	je	.L2
.L10:
	addq	$1, %rax
	movl	%eax, %edx
	subl	%ecx, %edx
	jno	.L23
	movl	$91, %edx
	leaq	.LC5(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
.L8:
	movl	$91, %edx
	leaq	.LC5(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
	nop
	.seh_endproc
	.align 2
	.p2align 4
	.def	bwg_file_io__write_raw_bytes;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_file_io__write_raw_bytes
bwg_file_io__write_raw_bytes:
.LFB6:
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
	leaq	64(%rsp), %rbp
	.seh_setframe	%rbp, 64
	.seh_endprologue
	movq	8(%rdx), %rax
	movq	(%rdx), %r11
	movl	4(%rax), %r10d
	movl	(%rax), %edx
	xorl	%eax, %eax
	movslq	%r8d, %rsi
	movq	%rcx, %rbx
	leaq	-12288(%rsp), %rcx
	testq	%rsi, %rsi
	movq	%rcx, %rdi
	cmovns	%rsi, %rax
	addq	$15, %rax
	movq	%rax, %r9
	andq	$-4096, %rax
	andq	$-16, %r9
	subq	%rax, %rdi
	testb	$16, %ah
	je	.L25
	leaq	-16384(%rsp), %rcx
	orb	$0, -16384(%rsp)
.L25:
	cmpq	%rdi, %rcx
	je	.L26
.L46:
	orb	$0, -4096(%rcx)
	subq	$8192, %rcx
	orb	$0, (%rcx)
	cmpq	%rdi, %rcx
	jne	.L46
.L26:
	subq	%r9, %rax
	orb	$0, (%rax,%rcx)
	subq	%r9, %rsp
	leaq	32(%rsp), %r9
	testl	%r8d, %r8d
	je	.L24
	jle	.L28
	movl	%r8d, %r8d
	xorl	%eax, %eax
	.p2align 4
	.p2align 3
.L34:
	movl	%edx, %ecx
	addl	%eax, %ecx
	jo	.L30
	cmpl	%ecx, %edx
	jg	.L32
	cmpl	%ecx, %r10d
	jl	.L32
	movzbl	(%r11,%rax), %ecx
	movb	%cl, (%r9,%rax)
	addq	$1, %rax
	cmpq	%rax, %r8
	jne	.L34
.L28:
	leaq	-16(%rbp), %rax
	leaq	-32(%rbp), %rdx
	movq	%rbx, %rcx
	movq	%rsi, -8(%rbp)
	movq	$1, -16(%rbp)
	movq	%r9, -32(%rbp)
	movq	%rax, -24(%rbp)
	call	ada__streams__stream_io__write__2
.L24:
	nop
	leaq	8(%rbp), %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	ret
.L32:
	movl	$155, %edx
	leaq	.LC5(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.L30:
	movl	$155, %edx
	leaq	.LC5(%rip), %rcx
	call	__gnat_rcheck_CE_Overflow_Check
	nop
	.seh_endproc
	.data
	.align 8
.LC0:
	.space 8
	.text
	.align 2
	.p2align 4
	.globl	bwg_file_io__free_bytes
	.def	bwg_file_io__free_bytes;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_file_io__free_bytes
bwg_file_io__free_bytes:
.LFB2:
	orb	$0, -4096(%rsp)
	orb	$0, -8192(%rsp)
	orb	$0, -12288(%rsp)
	orb	$0, -12328(%rsp)
	subq	$40, %rsp
	.seh_stackalloc	40
	.seh_endprologue
	movq	%rcx, %rax
	movq	(%rdx), %rcx
	movq	8(%rdx), %rdx
	testq	%rcx, %rcx
	je	.L49
	subq	$8, %rcx
	movq	%rax, 48(%rsp)
	call	__gnat_free
	movq	48(%rsp), %rax
	leaq	.LC0(%rip), %rdx
.L49:
	movq	$0, (%rax)
	movq	%rdx, 8(%rax)
	nop
	addq	$40, %rsp
	ret
	.seh_endproc
	.section .rdata,"dr"
.LC6:
	.align 8
.LC1:
	.long	1
	.long	0
	.section	.text.unlikely,"x"
	.align 2
.LCOLDB7:
	.text
.LHOTB7:
	.align 2
	.p2align 4
	.globl	bwg_file_io__read_file_bytes
	.def	bwg_file_io__read_file_bytes;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_file_io__read_file_bytes
bwg_file_io__read_file_bytes:
.LFB3:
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
.LEHB0:
	orb	$0, -4096(%rsp)
	orb	$0, -8192(%rsp)
	orb	$0, -12288(%rsp)
	orb	$0, -12424(%rsp)
	subq	$136, %rsp
	.seh_stackalloc	136
	leaq	112(%rsp), %rbp
	.seh_setframe	%rbp, 112
	movaps	%xmm6, 0(%rbp)
	.seh_savexmm	%xmm6, 112
.LEHE0:
	.seh_endprologue
	movdqu	(%rdx), %xmm6
	movq	%rcx, %rbx
	leaq	-48(%rbp), %rcx
	movq	$0, -24(%rbp)
	movaps	%xmm6, -48(%rbp)
.LEHB1:
	call	ada__directories__exists
.LEHE1:
	movl	%eax, %esi
	xorl	%edx, %edx
	leaq	.LC0(%rip), %rax
	testb	%sil, %sil
	jne	.L94
.L51:
	movq	%rax, 8(%rbx)
	movq	%rbx, %rax
	movq	%rdx, (%rbx)
	movb	%sil, 16(%rbx)
.LEHB2:
	movaps	0(%rbp), %xmm6
	nop
	leaq	24(%rbp), %rsp
.LEHE2:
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
.L94:
	leaq	-48(%rbp), %rcx
	movaps	%xmm6, -48(%rbp)
.LEHB3:
	call	ada__directories__size
.LEHE3:
	testq	%rax, %rax
	movq	%rax, %rdi
	sete	%sil
	cmpq	$67108864, %rax
	setg	%al
	orb	%al, %sil
	jne	.L72
	movq	%rsp, %r13
	cmpq	$2147483647, %rdi
	ja	.L95
	leaq	15(%rdi), %rax
	leaq	-12288(%rsp), %rdx
	movq	%rax, %rcx
	movq	%rdx, %r8
	andq	$-4096, %rax
	andq	$-16, %rcx
	subq	%rax, %r8
	testb	$16, %ah
	jne	.L88
.L54:
	cmpq	%r8, %rdx
	je	.L55
	leaq	-4096(%rdx), %r9
.LEHB4:
	orb	$0, -4096(%rdx)
	leaq	-4096(%r9), %rdx
	orb	$0, -4096(%r9)
	jmp	.L54
	.p2align 4,,10
	.p2align 3
.L72:
	leaq	.LC0(%rip), %rax
	xorl	%edx, %edx
	xorl	%esi, %esi
	jmp	.L51
	.p2align 4,,10
	.p2align 3
.L88:
	leaq	-16384(%rsp), %rdx
	orb	$0, -16384(%rsp)
	jmp	.L54
	.p2align 4,,10
	.p2align 3
.L55:
	subq	%rcx, %rax
	orb	$0, (%rax,%rdx)
	subq	%rcx, %rsp
	leaq	11(%rdi), %rcx
	andq	$-4, %rcx
	leaq	32(%rsp), %r12
	call	__gnat_malloc
.LEHE4:
	movl	$0, (%rax)
	movq	%rax, %r14
	leal	-1(%rdi), %eax
	movq	-24(%rbp), %rcx
	movl	%eax, 4(%r14)
	leaq	-64(%rbp), %r9
	leaq	-48(%rbp), %r8
	xorl	%edx, %edx
	leaq	.LC6(%rip), %rax
	movaps	%xmm6, -48(%rbp)
	movq	%rax, -64(%rbp)
	leaq	.LC1(%rip), %rax
	movq	%rax, -56(%rbp)
.LEHB5:
	call	ada__streams__stream_io__open
	leaq	-16(%rbp), %rdx
	movq	%rax, %rcx
	movq	%rax, -24(%rbp)
	movq	%rdx, -72(%rbp)
	leaq	-80(%rbp), %rdx
	movq	$1, -16(%rbp)
	movq	%rdi, -8(%rbp)
	movq	%r12, -80(%rbp)
	call	ada__streams__stream_io__read__3
	leaq	-24(%rbp), %rcx
	movq	%rax, %r15
	call	ada__streams__stream_io__close
	cmpq	%r15, %rdi
	je	.L56
	movq	%r14, %rcx
	call	__gnat_free
.LEHE5:
.LEHB6:
	leaq	.LC0(%rip), %rax
.LEHE6:
	xorl	%edx, %edx
	movq	%r13, %rsp
	jmp	.L51
	.p2align 4,,10
	.p2align 3
.L56:
	movslq	(%r14), %rdx
	movq	%r14, %r11
	movl	4(%r14), %r9d
	movl	%edi, %r8d
	xorl	%eax, %eax
	subq	%rdx, %r11
	movq	%rdx, %rcx
	movq	%r11, %r10
	.p2align 4
	.p2align 3
.L61:
	cmpl	%eax, %ecx
	jg	.L79
	cmpl	%eax, %r9d
	jl	.L79
	cmpl	%edi, %eax
	jge	.L96
.LEHB7:
	movzbl	(%r12,%rax), %edx
	movb	%dl, 8(%r10,%rax)
.LEHE7:
	addq	$1, %rax
	cmpq	%r8, %rax
	jne	.L61
	movq	%r14, %rax
	leaq	8(%r14), %rdx
	movl	$1, %esi
.L68:
.LEHB8:
.LEHE8:
	movq	%r13, %rsp
	jmp	.L51
.L79:
	movl	$63, %edx
	leaq	.LC5(%rip), %rcx
.LEHB9:
	call	__gnat_rcheck_CE_Index_Check
.L96:
	movl	$63, %edx
	leaq	.LC5(%rip), %rcx
	call	__gnat_rcheck_CE_Index_Check
.LEHE9:
.L95:
	movl	$48, %edx
	leaq	.LC5(%rip), %rcx
.LEHB10:
	call	__gnat_rcheck_CE_Range_Check
	nop
.LEHE10:
.L86:
	jmp	.L87
.L77:
	movq	%rax, %rdi
	jmp	.L62
.L75:
	movq	%rax, %rsi
	movq	%rdx, %rax
	jmp	.L70
	.seh_handler	__gnat_personality_seh0, @unwind, @except
	.seh_handlerdata
	.align 4
.LLSDA3:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATT3-.LLSDATTD3
.LLSDATTD3:
	.byte	0x1
	.uleb128 .LLSDACSE3-.LLSDACSB3
.LLSDACSB3:
	.uleb128 .LEHB0-.LFB3
	.uleb128 .LEHE0-.LEHB0
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB1-.LFB3
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L75-.LFB3
	.uleb128 0x1
	.uleb128 .LEHB2-.LFB3
	.uleb128 .LEHE2-.LEHB2
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB3-.LFB3
	.uleb128 .LEHE3-.LEHB3
	.uleb128 .L75-.LFB3
	.uleb128 0x1
	.uleb128 .LEHB4-.LFB3
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L86-.LFB3
	.uleb128 0x3
	.uleb128 .LEHB5-.LFB3
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L77-.LFB3
	.uleb128 0x5
	.uleb128 .LEHB6-.LFB3
	.uleb128 .LEHE6-.LEHB6
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB7-.LFB3
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L77-.LFB3
	.uleb128 0x5
	.uleb128 .LEHB8-.LFB3
	.uleb128 .LEHE8-.LEHB8
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB9-.LFB3
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L77-.LFB3
	.uleb128 0x5
	.uleb128 .LEHB10-.LFB3
	.uleb128 .LEHE10-.LEHB10
	.uleb128 .L86-.LFB3
	.uleb128 0x3
.LLSDACSE3:
	.byte	0x1
	.byte	0
	.byte	0
	.byte	0x7d
	.byte	0x2
	.byte	0x7d
	.align 4
	.long	.LDFCM0-.
	.long	.LDFCM0-.
.LLSDATT3:
	.text
	.seh_endproc
	.section	.text.unlikely,"x"
	.def	bwg_file_io__read_file_bytes.cold;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_file_io__read_file_bytes.cold
	.seh_stackalloc	200
	.seh_savereg	%rbx, 136
	.seh_savereg	%rsi, 144
	.seh_savereg	%rdi, 152
	.seh_savereg	%rbp, 192
	.seh_savexmm	%xmm6, 112
	.seh_savereg	%r12, 160
	.seh_savereg	%r13, 168
	.seh_savereg	%r14, 176
	.seh_savereg	%r15, 184
	.seh_setframe	%rbp, 112
	.seh_endprologue
bwg_file_io__read_file_bytes.cold:
	nop
.L76:
.L87:
	movq	%rax, %rsi
	movq	%rdx, %rax
.L64:
.LEHB11:
	movq	%r13, %rsp
.L70:
	subq	$1, %rax
	movq	%rsi, %rcx
	jne	.L97
	call	__gnat_begin_handler_v1
	xorl	%r8d, %r8d
	movq	%rsi, %rcx
	movq	%rax, %rdx
	call	__gnat_end_handler_v1
	nop
.LEHE11:
	jmp	.L72
.L62:
	cmpq	$2, %rdx
	jne	.L98
	movq	%rax, %rcx
	call	__gnat_begin_handler_v1
	movq	-24(%rbp), %rcx
	movq	%rax, %r12
.LEHB12:
	call	ada__streams__stream_io__is_open
	testb	%al, %al
	jne	.L65
.L67:
	movq	%r14, %rcx
	call	__gnat_free
.LEHE12:
	xorl	%r8d, %r8d
	movq	%r12, %rdx
	movq	%rdi, %rcx
.LEHB13:
	call	__gnat_end_handler_v1
.LEHE13:
	leaq	.LC0(%rip), %rax
	xorl	%edx, %edx
	jmp	.L68
.L97:
.LEHB14:
	call	_Unwind_Resume
.LEHE14:
.L98:
	movq	%rax, %rsi
	movq	%rdx, %rax
	jmp	.L64
.L78:
	movq	%rdx, %r15
	movq	%rax, %r8
	movq	%r12, %rdx
	movq	%rdi, %rcx
	movq	%rax, %rsi
.LEHB15:
	call	__gnat_end_handler_v1
.LEHE15:
	movq	%r15, %rax
	jmp	.L64
.L65:
	leaq	-24(%rbp), %rcx
.LEHB16:
	call	ada__streams__stream_io__close
.LEHE16:
	jmp	.L67
	.seh_handler	__gnat_personality_seh0, @unwind, @except
	.seh_handlerdata
	.align 4
.LLSDAC3:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATTC3-.LLSDATTDC3
.LLSDATTDC3:
	.byte	0x1
	.uleb128 .LLSDACSEC3-.LLSDACSBC3
.LLSDACSBC3:
	.uleb128 .LEHB11-.LCOLDB7
	.uleb128 .LEHE11-.LEHB11
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB12-.LCOLDB7
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L78-.LCOLDB7
	.uleb128 0x3
	.uleb128 .LEHB13-.LCOLDB7
	.uleb128 .LEHE13-.LEHB13
	.uleb128 .L76-.LCOLDB7
	.uleb128 0x3
	.uleb128 .LEHB14-.LCOLDB7
	.uleb128 .LEHE14-.LEHB14
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB15-.LCOLDB7
	.uleb128 .LEHE15-.LEHB15
	.uleb128 .L76-.LCOLDB7
	.uleb128 0x3
	.uleb128 .LEHB16-.LCOLDB7
	.uleb128 .LEHE16-.LEHB16
	.uleb128 .L78-.LCOLDB7
	.uleb128 0x3
.LLSDACSEC3:
	.byte	0x1
	.byte	0
	.byte	0
	.byte	0x7d
	.byte	0x2
	.byte	0x7d
	.align 4
	.long	.LDFCM0-.
	.long	.LDFCM0-.
.LLSDATTC3:
	.section	.text.unlikely,"x"
	.text
	.section	.text.unlikely,"x"
	.seh_endproc
.LCOLDE7:
	.text
.LHOTE7:
	.section .rdata,"dr"
.LC8:
	.ascii "</entries>\12</voice>\12"
.LC9:
	.ascii "</schedule>\12"
	.align 8
.LC2:
	.long	1
	.long	20
	.align 8
.LC3:
	.long	1
	.long	12
	.section	.text.unlikely,"x"
	.align 2
.LCOLDB10:
	.text
.LHOTB10:
	.align 2
	.p2align 4
	.globl	bwg_file_io__write_gnaural_file
	.def	bwg_file_io__write_gnaural_file;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_file_io__write_gnaural_file
bwg_file_io__write_gnaural_file:
.LFB5:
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
.LEHB17:
.LPSRL0:
	subq	$4096, %r11
	orb	$0, (%rsp,%r11)
	cmpq	$-45056, %r11
	jne	.LPSRL0
	orb	$0, -120(%rsp,%r11)
	subq	$32888, %rsp
	.seh_stackalloc	32888
.LEHE17:
	.seh_endprologue
	leaq	.LC6(%rip), %rax
	movdqu	(%rcx), %xmm0
	xorl	%ecx, %ecx
	movq	%rax, 48(%rsp)
	movq	%rdx, %r15
	leaq	.LC1(%rip), %rax
	leaq	48(%rsp), %r9
	leaq	64(%rsp), %r8
	movl	$2, %edx
	movq	%rax, 56(%rsp)
	movq	$0, 80(%rsp)
	movaps	%xmm0, 64(%rsp)
.LEHB18:
	call	ada__streams__stream_io__create
	leaq	112(%rsp), %rsi
	movq	%r15, %rcx
	movq	%rax, 80(%rsp)
	movq	%rsi, %rdx
	call	gnaural_xml__format_schedule_header
	cmpl	$32768, %eax
	jg	.L125
	movq	80(%rsp), %rcx
	movl	%eax, 92(%rsp)
	leaq	64(%rsp), %rdx
	leaq	88(%rsp), %rax
	movl	$1, 88(%rsp)
	movq	%rsi, 64(%rsp)
	movq	%rax, 72(%rsp)
	call	bwg_file_io__write_chunk
	movl	4372(%r15), %eax
	cmpl	$12, %eax
	ja	.L126
	testl	%eax, %eax
	je	.L102
	addl	$1, %eax
	movq	%r15, %r14
	movl	$1, %r13d
	movq	%rax, 40(%rsp)
	jmp	.L108
	.p2align 4,,10
	.p2align 3
.L105:
	leaq	.LC8(%rip), %rax
	movq	80(%rsp), %rcx
	leaq	64(%rsp), %rdx
	movq	%rax, 64(%rsp)
	leaq	.LC2(%rip), %rax
	movq	%rax, 72(%rsp)
	call	bwg_file_io__write_chunk
	addq	$1, %r13
	addq	$65808, %r14
	cmpq	40(%rsp), %r13
	je	.L102
.L108:
	leaq	4384(%r14), %rcx
	movq	%rsi, %rdx
	call	gnaural_xml__format_voice_header
	cmpl	$32768, %eax
	jg	.L127
	movq	80(%rsp), %rcx
	movl	%eax, 100(%rsp)
	leaq	64(%rsp), %rdx
	leaq	96(%rsp), %rax
	movl	$1, 96(%rsp)
	movq	%rsi, 64(%rsp)
	movq	%rax, 72(%rsp)
	call	bwg_file_io__write_chunk
	imulq	$65808, %r13, %rax
	movl	-61156(%r15,%rax), %eax
	cmpl	$2048, %eax
	ja	.L128
	testl	%eax, %eax
	je	.L105
	imulq	$65808, %r13, %rbp
	leaq	4656(%r14), %rbx
	salq	$5, %rax
	leaq	(%rax,%rbx), %rdi
	leaq	104(%rsp), %r12
	addq	%r15, %rbp
	jmp	.L107
	.p2align 4,,10
	.p2align 3
.L106:
	movq	80(%rsp), %rcx
	leaq	64(%rsp), %rdx
	movl	%eax, 108(%rsp)
	movl	$1, 104(%rsp)
	movq	%rsi, 64(%rsp)
	movq	%r12, 72(%rsp)
	call	bwg_file_io__write_chunk
	addq	$32, %rbx
	cmpq	%rdi, %rbx
	je	.L105
.L107:
	movl	-61424(%rbp), %ecx
	movq	%rsi, %r8
	movq	%rbx, %rdx
	call	gnaural_xml__format_entry
	cmpl	$32768, %eax
	jle	.L106
	movl	$125, %edx
	leaq	.LC5(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
	.p2align 4,,10
	.p2align 3
.L102:
	leaq	.LC9(%rip), %rax
	movq	80(%rsp), %rcx
	leaq	64(%rsp), %rdx
	movq	%rax, 64(%rsp)
	leaq	.LC3(%rip), %rax
	movq	%rax, 72(%rsp)
	call	bwg_file_io__write_chunk
	leaq	80(%rsp), %rcx
	call	ada__streams__stream_io__close
.LEHE18:
	movl	$1, %eax
.L99:
.LEHB19:
	nop
	addq	$32888, %rsp
.LEHE19:
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
.L127:
	movl	$117, %edx
	leaq	.LC5(%rip), %rcx
.LEHB20:
	call	__gnat_rcheck_CE_Range_Check
.L128:
	movl	$119, %edx
	leaq	.LC5(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
.L125:
	movl	$113, %edx
	leaq	.LC5(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.L126:
	movl	$115, %edx
	leaq	.LC5(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
.LEHE20:
.L115:
	movq	%rax, %rbx
	jmp	.L109
	.seh_handler	__gnat_personality_seh0, @unwind, @except
	.seh_handlerdata
	.align 4
.LLSDA5:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATT5-.LLSDATTD5
.LLSDATTD5:
	.byte	0x1
	.uleb128 .LLSDACSE5-.LLSDACSB5
.LLSDACSB5:
	.uleb128 .LEHB17-.LFB5
	.uleb128 .LEHE17-.LEHB17
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB18-.LFB5
	.uleb128 .LEHE18-.LEHB18
	.uleb128 .L115-.LFB5
	.uleb128 0x1
	.uleb128 .LEHB19-.LFB5
	.uleb128 .LEHE19-.LEHB19
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB20-.LFB5
	.uleb128 .LEHE20-.LEHB20
	.uleb128 .L115-.LFB5
	.uleb128 0x1
.LLSDACSE5:
	.byte	0x1
	.byte	0
	.align 4
	.long	.LDFCM0-.
.LLSDATT5:
	.text
	.seh_endproc
	.section	.text.unlikely,"x"
	.def	bwg_file_io__write_gnaural_file.cold;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_file_io__write_gnaural_file.cold
	.seh_stackalloc	32952
	.seh_savereg	%rbx, 32888
	.seh_savereg	%rsi, 32896
	.seh_savereg	%rdi, 32904
	.seh_savereg	%rbp, 32912
	.seh_savereg	%r12, 32920
	.seh_savereg	%r13, 32928
	.seh_savereg	%r14, 32936
	.seh_savereg	%r15, 32944
	.seh_endprologue
bwg_file_io__write_gnaural_file.cold:
.L109:
	subq	$1, %rdx
	movq	%rax, %rcx
	jne	.L129
	call	__gnat_begin_handler_v1
	movq	80(%rsp), %rcx
	movq	%rax, %rdi
.LEHB21:
	call	ada__streams__stream_io__is_open
	testb	%al, %al
	je	.L113
	leaq	80(%rsp), %rcx
	call	ada__streams__stream_io__close
.LEHE21:
.L113:
	xorl	%r8d, %r8d
	movq	%rdi, %rdx
	movq	%rbx, %rcx
.LEHB22:
	call	__gnat_end_handler_v1
	xorl	%eax, %eax
	jmp	.L99
.L129:
	call	_Unwind_Resume
.L116:
	movq	%rax, %rsi
	movq	%rbx, %rcx
	movq	%rax, %r8
	movq	%rdi, %rdx
	call	__gnat_end_handler_v1
	movq	%rsi, %rcx
	call	_Unwind_Resume
	nop
.LEHE22:
	.seh_handler	__gnat_personality_seh0, @unwind, @except
	.seh_handlerdata
	.align 4
.LLSDAC5:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATTC5-.LLSDATTDC5
.LLSDATTDC5:
	.byte	0x1
	.uleb128 .LLSDACSEC5-.LLSDACSBC5
.LLSDACSBC5:
	.uleb128 .LEHB21-.LCOLDB10
	.uleb128 .LEHE21-.LEHB21
	.uleb128 .L116-.LCOLDB10
	.uleb128 0
	.uleb128 .LEHB22-.LCOLDB10
	.uleb128 .LEHE22-.LEHB22
	.uleb128 0
	.uleb128 0
.LLSDACSEC5:
	.byte	0x1
	.byte	0
	.align 4
	.long	.LDFCM0-.
.LLSDATTC5:
	.section	.text.unlikely,"x"
	.text
	.section	.text.unlikely,"x"
	.seh_endproc
.LCOLDE10:
	.text
.LHOTE10:
	.section .rdata,"dr"
	.align 8
.LC4:
	.long	0
	.long	16383
	.section	.text.unlikely,"x"
	.align 2
.LCOLDB12:
	.text
.LHOTB12:
	.align 2
	.p2align 4
	.globl	bwg_file_io__write_wav_file
	.def	bwg_file_io__write_wav_file;	.scl	2;	.type	32;	.endef
	.seh_proc	bwg_file_io__write_wav_file
bwg_file_io__write_wav_file:
.LFB7:
	pushq	%r14
	.seh_pushreg	%r14
	xorl	%r11d, %r11d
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
.LEHB23:
.LPSRL1:
	subq	$4096, %r11
	orb	$0, (%rsp,%r11)
	cmpq	$-28672, %r11
	jne	.LPSRL1
	orb	$0, -368(%rsp,%r11)
	subq	$16752, %rsp
	.seh_stackalloc	16752
	movaps	%xmm6, 16736(%rsp)
	.seh_savexmm	%xmm6, 16736
.LEHE23:
	.seh_endprologue
	pxor	%xmm0, %xmm0
	movdqu	(%rcx), %xmm6
	movq	16848(%rsp), %rbx
	movq	$0, 88(%rsp)
	leaq	16816(%rsp), %rax
	movq	%rdx, %rbp
	movl	%r9d, %r10d
	movq	%rax, 120(%rsp)
	xorl	%eax, %eax
.L131:
	movl	%eax, %ecx
	addl	$64, %eax
	movaps	%xmm0, 128(%rsp,%rcx)
	movaps	%xmm0, 144(%rsp,%rcx)
	movaps	%xmm0, 160(%rsp,%rcx)
	movaps	%xmm0, 176(%rsp,%rcx)
	cmpl	$192, %eax
	jb	.L131
	movaps	%xmm0, 128(%rsp,%rax)
	movzbl	%r8b, %edx
	movq	%rbx, %r9
	movl	%r10d, %r8d
	movaps	%xmm0, 144(%rsp,%rax)
	movq	%rbp, %rcx
	movabsq	$-7046029256216521096, %rax
	movl	$1, 136(%rsp)
	movq	%rax, 308(%rsp)
.LEHB24:
	call	bwg_wav_synth__plan_wav_render
.LEHE24:
	cmpb	$0, (%rbx)
	je	.L158
.L133:
	xorl	%eax, %eax
.L130:
.LEHB25:
	movaps	16736(%rsp), %xmm6
	nop
	addq	$16752, %rsp
.LEHE25:
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	ret
	.p2align 4,,10
	.p2align 3
.L158:
	movq	88(%rsp), %rcx
	leaq	48(%rsp), %r9
	leaq	64(%rsp), %r8
	movl	$2, %edx
	leaq	.LC6(%rip), %rax
	movaps	%xmm6, 64(%rsp)
	movq	%rax, 48(%rsp)
	leaq	.LC1(%rip), %rax
	movq	%rax, 56(%rsp)
.LEHB26:
	call	ada__streams__stream_io__create
.LEHE26:
	leaq	96(%rsp), %rcx
	movq	%rax, 88(%rsp)
.LEHB27:
	call	system__secondary_stack__ss_mark
	movq	8(%rbx), %rdx
	leaq	32(%rsp), %rcx
	call	bwg_wav_synth__make_wav_header
	movq	40(%rsp), %rcx
	movq	32(%rsp), %r9
	movslq	(%rcx), %rdx
	movl	4(%rcx), %eax
	movl	%edx, %r8d
	cmpl	%eax, %edx
	setle	%r10b
	shrl	$31, %r8d
	testb	%r8b, %r10b
	jne	.L159
	cmpl	%eax, %edx
	jg	.L145
	movslq	%eax, %r8
	subq	%rdx, %r8
	addq	$1, %r8
	cmpq	$2147483647, %r8
	jg	.L160
.L135:
	movq	%rcx, 40(%rsp)
	movq	88(%rsp), %rcx
	leaq	32(%rsp), %rdx
	movq	%r9, 32(%rsp)
	call	bwg_file_io__write_raw_bytes
.LEHE27:
	leaq	96(%rsp), %rcx
.LEHB28:
	call	system__secondary_stack__ss_release
	leaq	128(%rsp), %rcx
	call	bwg_wav_synth__init_synth
	leaq	352(%rsp), %r14
	jmp	.L138
	.p2align 4,,10
	.p2align 3
.L161:
	leaq	32(%rsp), %r9
	movq	%rbx, %rdx
	movq	%rbp, %rcx
	movq	%r14, 32(%rsp)
	leaq	.LC4(%rip), %rdi
	leaq	128(%rsp), %r8
	movq	%rdi, 40(%rsp)
	call	bwg_wav_synth__render_wav_chunk
	movl	%eax, %r8d
	testl	%eax, %eax
	je	.L137
	movq	88(%rsp), %rcx
	leaq	32(%rsp), %rdx
	movq	%r14, 32(%rsp)
	movq	%rdi, 40(%rsp)
	call	bwg_file_io__write_raw_bytes
.L138:
	movq	8(%rbx), %rax
	cmpq	%rax, 128(%rsp)
	jl	.L161
.L137:
	leaq	88(%rsp), %rcx
	call	ada__streams__stream_io__close
.LEHE28:
	movl	$1, %eax
	jmp	.L130
	.p2align 4,,10
	.p2align 3
.L145:
	xorl	%r8d, %r8d
	jmp	.L135
.L159:
	movl	$184, %edx
	leaq	.LC5(%rip), %rcx
.LEHB29:
	call	__gnat_rcheck_CE_Range_Check
.L160:
	movl	$186, %edx
	leaq	.LC5(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
	nop
.LEHE29:
.L156:
	jmp	.L157
.L147:
	movq	%rax, %rbx
	movq	%rdx, %rsi
	jmp	.L139
	.seh_handler	__gnat_personality_seh0, @unwind, @except
	.seh_handlerdata
	.align 4
.LLSDA7:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATT7-.LLSDATTD7
.LLSDATTD7:
	.byte	0x1
	.uleb128 .LLSDACSE7-.LLSDACSB7
.LLSDACSB7:
	.uleb128 .LEHB23-.LFB7
	.uleb128 .LEHE23-.LEHB23
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB24-.LFB7
	.uleb128 .LEHE24-.LEHB24
	.uleb128 .L156-.LFB7
	.uleb128 0x1
	.uleb128 .LEHB25-.LFB7
	.uleb128 .LEHE25-.LEHB25
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB26-.LFB7
	.uleb128 .LEHE26-.LEHB26
	.uleb128 .L156-.LFB7
	.uleb128 0x1
	.uleb128 .LEHB27-.LFB7
	.uleb128 .LEHE27-.LEHB27
	.uleb128 .L147-.LFB7
	.uleb128 0x3
	.uleb128 .LEHB28-.LFB7
	.uleb128 .LEHE28-.LEHB28
	.uleb128 .L156-.LFB7
	.uleb128 0x1
	.uleb128 .LEHB29-.LFB7
	.uleb128 .LEHE29-.LEHB29
	.uleb128 .L147-.LFB7
	.uleb128 0x3
.LLSDACSE7:
	.byte	0x1
	.byte	0
	.byte	0
	.byte	0x7d
	.align 4
	.long	.LDFCM0-.
.LLSDATT7:
	.text
	.seh_endproc
	.section	.text.unlikely,"x"
	.def	bwg_file_io__write_wav_file.cold;	.scl	3;	.type	32;	.endef
	.seh_proc	bwg_file_io__write_wav_file.cold
	.seh_stackalloc	16808
	.seh_savereg	%rbx, 16752
	.seh_savereg	%rsi, 16760
	.seh_savereg	%rdi, 16768
	.seh_savereg	%rbp, 16776
	.seh_savexmm	%xmm6, 16736
	.seh_savereg	%r12, 16784
	.seh_savereg	%r13, 16792
	.seh_savereg	%r14, 16800
	.seh_endprologue
bwg_file_io__write_wav_file.cold:
	nop
.L146:
.L157:
	movq	%rax, %rbx
	movq	%rdx, %rax
.L140:
	subq	$1, %rax
	movq	%rbx, %rcx
	jne	.L162
	call	__gnat_begin_handler_v1
	movq	88(%rsp), %rcx
	movq	%rax, %rdi
.LEHB30:
	call	ada__streams__stream_io__is_open
	testb	%al, %al
	je	.L142
	leaq	88(%rsp), %rcx
	call	ada__streams__stream_io__close
.LEHE30:
.L142:
	xorl	%r8d, %r8d
	movq	%rdi, %rdx
	movq	%rbx, %rcx
.LEHB31:
	call	__gnat_end_handler_v1
	nop
.LEHE31:
	jmp	.L133
.L139:
	leaq	96(%rsp), %rcx
.LEHB32:
	call	system__secondary_stack__ss_release
.LEHE32:
	movq	%rsi, %rax
	jmp	.L140
.L162:
.LEHB33:
	call	_Unwind_Resume
.L148:
	movq	%rax, %rsi
	movq	%rbx, %rcx
	movq	%rax, %r8
	movq	%rdi, %rdx
	call	__gnat_end_handler_v1
	movq	%rsi, %rcx
	call	_Unwind_Resume
	nop
.LEHE33:
	.seh_handler	__gnat_personality_seh0, @unwind, @except
	.seh_handlerdata
	.align 4
.LLSDAC7:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATTC7-.LLSDATTDC7
.LLSDATTDC7:
	.byte	0x1
	.uleb128 .LLSDACSEC7-.LLSDACSBC7
.LLSDACSBC7:
	.uleb128 .LEHB30-.LCOLDB12
	.uleb128 .LEHE30-.LEHB30
	.uleb128 .L148-.LCOLDB12
	.uleb128 0
	.uleb128 .LEHB31-.LCOLDB12
	.uleb128 .LEHE31-.LEHB31
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB32-.LCOLDB12
	.uleb128 .LEHE32-.LEHB32
	.uleb128 .L146-.LCOLDB12
	.uleb128 0x1
	.uleb128 .LEHB33-.LCOLDB12
	.uleb128 .LEHE33-.LEHB33
	.uleb128 0
	.uleb128 0
.LLSDACSEC7:
	.byte	0x1
	.byte	0
	.byte	0
	.byte	0x7d
	.align 4
	.long	.LDFCM0-.
.LLSDATTC7:
	.section	.text.unlikely,"x"
	.text
	.section	.text.unlikely,"x"
	.seh_endproc
.LCOLDE12:
	.text
.LHOTE12:
	.globl	bwg_file_io_E
	.data
	.align 2
bwg_file_io_E:
	.space 2
	.align 8
.LDFCM0:
	.quad	__gnat_others_value
	.def	__gnat_personality_seh0;	.scl	2;	.type	32;	.endef
	.ident	"GCC: (GNAT-FSF-builds) 16.1.0"
	.def	ada__streams__stream_io__write__2;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Overflow_Check;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Index_Check;	.scl	2;	.type	32;	.endef
	.def	__gnat_free;	.scl	2;	.type	32;	.endef
	.def	ada__directories__exists;	.scl	2;	.type	32;	.endef
	.def	ada__directories__size;	.scl	2;	.type	32;	.endef
	.def	__gnat_malloc;	.scl	2;	.type	32;	.endef
	.def	ada__streams__stream_io__open;	.scl	2;	.type	32;	.endef
	.def	ada__streams__stream_io__read__3;	.scl	2;	.type	32;	.endef
	.def	ada__streams__stream_io__close;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Range_Check;	.scl	2;	.type	32;	.endef
	.def	__gnat_begin_handler_v1;	.scl	2;	.type	32;	.endef
	.def	__gnat_end_handler_v1;	.scl	2;	.type	32;	.endef
	.def	ada__streams__stream_io__is_open;	.scl	2;	.type	32;	.endef
	.def	_Unwind_Resume;	.scl	2;	.type	32;	.endef
	.def	ada__streams__stream_io__create;	.scl	2;	.type	32;	.endef
	.def	gnaural_xml__format_schedule_header;	.scl	2;	.type	32;	.endef
	.def	gnaural_xml__format_voice_header;	.scl	2;	.type	32;	.endef
	.def	gnaural_xml__format_entry;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Invalid_Data;	.scl	2;	.type	32;	.endef
	.def	bwg_wav_synth__plan_wav_render;	.scl	2;	.type	32;	.endef
	.def	system__secondary_stack__ss_mark;	.scl	2;	.type	32;	.endef
	.def	bwg_wav_synth__make_wav_header;	.scl	2;	.type	32;	.endef
	.def	system__secondary_stack__ss_release;	.scl	2;	.type	32;	.endef
	.def	bwg_wav_synth__init_synth;	.scl	2;	.type	32;	.endef
	.def	bwg_wav_synth__render_wav_chunk;	.scl	2;	.type	32;	.endef
