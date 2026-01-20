	.file	"matmul.c"
	.text
	.def	__main;	.scl	2;	.type	32;	.endef
	.section .rdata,"dr"
.LC3:
	.ascii "Execution time: %f seconds\12\0"
	.section	.text.startup,"x"
	.p2align 4,,15
	.globl	main
	.def	main;	.scl	2;	.type	32;	.endef
	.seh_proc	main
main:
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$72, %rsp
	.seh_stackalloc	72
	movaps	%xmm6, 32(%rsp)
	.seh_savexmm	%xmm6, 32
	movaps	%xmm7, 48(%rsp)
	.seh_savexmm	%xmm7, 48
	.seh_endprologue
	xorl	%ebp, %ebp
	call	__main
	movl	$4096, %ecx
	call	malloc
	movl	$4096, %ecx
	movq	%rax, %rsi
	call	malloc
	movl	$4096, %ecx
	movq	%rax, %rdi
	call	malloc
	movq	%rax, %rbx
.L2:
	movl	$2048, %ecx
	call	malloc
	movl	$2048, %ecx
	movq	%rax, (%rsi,%rbp)
	call	malloc
	movl	$2048, %ecx
	movq	%rax, (%rdi,%rbp)
	call	malloc
	movq	%rax, (%rbx,%rbp)
	addq	$8, %rbp
	cmpq	$4096, %rbp
	jne	.L2
	movdqa	.LC0(%rip), %xmm7
	xorl	%ebp, %ebp
	movdqa	.LC1(%rip), %xmm6
.L5:
	movq	(%rsi,%rbp,8), %rdx
	movd	%ebp, %xmm3
	movdqa	%xmm7, %xmm0
	movq	(%rdi,%rbp,8), %rax
	pshufd	$0, %xmm3, %xmm1
	movq	(%rbx,%rbp,8), %rcx
	leaq	2048(%rdx), %r8
.L3:
	movdqa	%xmm0, %xmm2
	addq	$16, %rdx
	paddd	%xmm6, %xmm0
	paddd	%xmm1, %xmm2
	movups	%xmm2, -16(%rdx)
	cmpq	%r8, %rdx
	jne	.L3
	leaq	2048(%rax), %rdx
	movdqa	%xmm7, %xmm0
.L4:
	movdqa	%xmm1, %xmm2
	addq	$16, %rax
	psubd	%xmm0, %xmm2
	paddd	%xmm6, %xmm0
	movups	%xmm2, -16(%rax)
	cmpq	%rax, %rdx
	jne	.L4
	xorl	%edx, %edx
	movl	$2048, %r8d
	addq	$1, %rbp
	call	memset
	cmpq	$512, %rbp
	jne	.L5
	call	clock
	xorl	%r11d, %r11d
	movl	%eax, %ebp
.L6:
	movq	(%rbx,%r11), %r10
	xorl	%r8d, %r8d
	movq	(%rsi,%r11), %r9
.L10:
	movl	(%r10,%r8), %ecx
	xorl	%eax, %eax
	.p2align 4,,10
.L7:
	movq	(%rdi,%rax,8), %rdx
	movl	(%rdx,%r8), %edx
	imull	(%r9,%rax,4), %edx
	addq	$1, %rax
	addl	%edx, %ecx
	cmpq	$512, %rax
	jne	.L7
	movl	%ecx, (%r10,%r8)
	addq	$4, %r8
	cmpq	$2048, %r8
	jne	.L10
	addq	$8, %r11
	cmpq	$4096, %r11
	jne	.L6
	call	clock
	pxor	%xmm0, %xmm0
	leaq	.LC3(%rip), %rcx
	subl	%ebp, %eax
	xorl	%ebp, %ebp
	cvtsi2sd	%eax, %xmm0
	divsd	.LC2(%rip), %xmm0
	movapd	%xmm0, %xmm1
	movq	%xmm0, %rdx
	call	printf
.L11:
	movq	(%rsi,%rbp), %rcx
	call	free
	movq	(%rdi,%rbp), %rcx
	call	free
	movq	(%rbx,%rbp), %rcx
	addq	$8, %rbp
	call	free
	cmpq	$4096, %rbp
	jne	.L11
	movq	%rsi, %rcx
	call	free
	movq	%rdi, %rcx
	call	free
	movq	%rbx, %rcx
	call	free
	nop
	movaps	32(%rsp), %xmm6
	xorl	%eax, %eax
	movaps	48(%rsp), %xmm7
	addq	$72, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	ret
	.seh_endproc
	.section .rdata,"dr"
	.align 16
.LC0:
	.long	0
	.long	1
	.long	2
	.long	3
	.align 16
.LC1:
	.long	4
	.long	4
	.long	4
	.long	4
	.align 8
.LC2:
	.long	0
	.long	1083129856
	.ident	"GCC: (x86_64-posix-seh-rev0, Built by MinGW-W64 project) 8.1.0"
	.def	malloc;	.scl	2;	.type	32;	.endef
	.def	memset;	.scl	2;	.type	32;	.endef
	.def	clock;	.scl	2;	.type	32;	.endef
	.def	printf;	.scl	2;	.type	32;	.endef
	.def	free;	.scl	2;	.type	32;	.endef
