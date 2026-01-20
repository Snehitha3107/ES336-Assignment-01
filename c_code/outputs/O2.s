	.file	"matmul.c"
	.text
	.def	__main;	.scl	2;	.type	32;	.endef
	.section .rdata,"dr"
.LC1:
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
	subq	$40, %rsp
	.seh_stackalloc	40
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
	xorl	%edx, %edx
.L3:
	movq	(%rsi,%rdx,8), %r10
	xorl	%eax, %eax
	movq	(%rdi,%rdx,8), %r9
	movq	(%rbx,%rdx,8), %r8
.L4:
	leal	(%rax,%rdx), %ecx
	movl	$0, (%r8,%rax,4)
	movl	%ecx, (%r10,%rax,4)
	movl	%edx, %ecx
	subl	%eax, %ecx
	movl	%ecx, (%r9,%rax,4)
	addq	$1, %rax
	cmpq	$512, %rax
	jne	.L4
	addq	$1, %rdx
	cmpq	$512, %rdx
	jne	.L3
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
	leaq	.LC1(%rip), %rcx
	subl	%ebp, %eax
	xorl	%ebp, %ebp
	cvtsi2sd	%eax, %xmm0
	divsd	.LC0(%rip), %xmm0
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
	xorl	%eax, %eax
	addq	$40, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	ret
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC0:
	.long	0
	.long	1083129856
	.ident	"GCC: (x86_64-posix-seh-rev0, Built by MinGW-W64 project) 8.1.0"
	.def	malloc;	.scl	2;	.type	32;	.endef
	.def	clock;	.scl	2;	.type	32;	.endef
	.def	printf;	.scl	2;	.type	32;	.endef
	.def	free;	.scl	2;	.type	32;	.endef
