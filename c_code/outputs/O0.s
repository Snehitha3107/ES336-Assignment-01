	.file	"matmul.c"
	.text
	.def	__main;	.scl	2;	.type	32;	.endef
	.section .rdata,"dr"
.LC1:
	.ascii "Execution time: %f seconds\12\0"
	.text
	.globl	main
	.def	main;	.scl	2;	.type	32;	.endef
	.seh_proc	main
main:
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$104, %rsp
	.seh_stackalloc	104
	leaq	128(%rsp), %rbp
	.seh_setframe	%rbp, 128
	.seh_endprologue
	call	__main
	movl	$4096, %ecx
	call	malloc
	movq	%rax, -56(%rbp)
	movl	$4096, %ecx
	call	malloc
	movq	%rax, -64(%rbp)
	movl	$4096, %ecx
	call	malloc
	movq	%rax, -72(%rbp)
	movl	$0, -36(%rbp)
	jmp	.L2
.L3:
	movl	-36(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	movq	-56(%rbp), %rax
	leaq	(%rdx,%rax), %rbx
	movl	$2048, %ecx
	call	malloc
	movq	%rax, (%rbx)
	movl	-36(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	movq	-64(%rbp), %rax
	leaq	(%rdx,%rax), %rbx
	movl	$2048, %ecx
	call	malloc
	movq	%rax, (%rbx)
	movl	-36(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	movq	-72(%rbp), %rax
	leaq	(%rdx,%rax), %rbx
	movl	$2048, %ecx
	call	malloc
	movq	%rax, (%rbx)
	addl	$1, -36(%rbp)
.L2:
	cmpl	$511, -36(%rbp)
	jle	.L3
	movl	$0, -36(%rbp)
	jmp	.L4
.L7:
	movl	$0, -40(%rbp)
	jmp	.L5
.L6:
	movl	-36(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	movq	-56(%rbp), %rax
	addq	%rdx, %rax
	movq	(%rax), %rdx
	movl	-40(%rbp), %eax
	cltq
	salq	$2, %rax
	addq	%rdx, %rax
	movl	-36(%rbp), %ecx
	movl	-40(%rbp), %edx
	addl	%ecx, %edx
	movl	%edx, (%rax)
	movl	-36(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	movq	-64(%rbp), %rax
	addq	%rdx, %rax
	movq	(%rax), %rdx
	movl	-40(%rbp), %eax
	cltq
	salq	$2, %rax
	addq	%rax, %rdx
	movl	-36(%rbp), %eax
	subl	-40(%rbp), %eax
	movl	%eax, (%rdx)
	movl	-36(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	movq	-72(%rbp), %rax
	addq	%rdx, %rax
	movq	(%rax), %rdx
	movl	-40(%rbp), %eax
	cltq
	salq	$2, %rax
	addq	%rdx, %rax
	movl	$0, (%rax)
	addl	$1, -40(%rbp)
.L5:
	cmpl	$511, -40(%rbp)
	jle	.L6
	addl	$1, -36(%rbp)
.L4:
	cmpl	$511, -36(%rbp)
	jle	.L7
	call	clock
	movl	%eax, -76(%rbp)
	movl	$0, -36(%rbp)
	jmp	.L8
.L13:
	movl	$0, -40(%rbp)
	jmp	.L9
.L12:
	movl	$0, -44(%rbp)
	jmp	.L10
.L11:
	movl	-36(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	movq	-72(%rbp), %rax
	addq	%rdx, %rax
	movq	(%rax), %rdx
	movl	-40(%rbp), %eax
	cltq
	salq	$2, %rax
	addq	%rdx, %rax
	movl	(%rax), %ecx
	movl	-36(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	movq	-56(%rbp), %rax
	addq	%rdx, %rax
	movq	(%rax), %rdx
	movl	-44(%rbp), %eax
	cltq
	salq	$2, %rax
	addq	%rdx, %rax
	movl	(%rax), %edx
	movl	-44(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %r8
	movq	-64(%rbp), %rax
	addq	%r8, %rax
	movq	(%rax), %r8
	movl	-40(%rbp), %eax
	cltq
	salq	$2, %rax
	addq	%r8, %rax
	movl	(%rax), %eax
	imull	%eax, %edx
	movl	-36(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %r8
	movq	-72(%rbp), %rax
	addq	%r8, %rax
	movq	(%rax), %r8
	movl	-40(%rbp), %eax
	cltq
	salq	$2, %rax
	addq	%r8, %rax
	addl	%ecx, %edx
	movl	%edx, (%rax)
	addl	$1, -44(%rbp)
.L10:
	cmpl	$511, -44(%rbp)
	jle	.L11
	addl	$1, -40(%rbp)
.L9:
	cmpl	$511, -40(%rbp)
	jle	.L12
	addl	$1, -36(%rbp)
.L8:
	cmpl	$511, -36(%rbp)
	jle	.L13
	call	clock
	movl	%eax, -80(%rbp)
	movl	-80(%rbp), %eax
	subl	-76(%rbp), %eax
	cvtsi2sd	%eax, %xmm0
	movsd	.LC0(%rip), %xmm1
	divsd	%xmm1, %xmm0
	movsd	%xmm0, -88(%rbp)
	movsd	-88(%rbp), %xmm1
	movsd	-88(%rbp), %xmm0
	movq	%xmm0, %rdx
	leaq	.LC1(%rip), %rcx
	call	printf
	movl	$0, -36(%rbp)
	jmp	.L14
.L15:
	movl	-36(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	movq	-56(%rbp), %rax
	addq	%rdx, %rax
	movq	(%rax), %rax
	movq	%rax, %rcx
	call	free
	movl	-36(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	movq	-64(%rbp), %rax
	addq	%rdx, %rax
	movq	(%rax), %rax
	movq	%rax, %rcx
	call	free
	movl	-36(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	movq	-72(%rbp), %rax
	addq	%rdx, %rax
	movq	(%rax), %rax
	movq	%rax, %rcx
	call	free
	addl	$1, -36(%rbp)
.L14:
	cmpl	$511, -36(%rbp)
	jle	.L15
	movq	-56(%rbp), %rax
	movq	%rax, %rcx
	call	free
	movq	-64(%rbp), %rax
	movq	%rax, %rcx
	call	free
	movq	-72(%rbp), %rax
	movq	%rax, %rcx
	call	free
	movl	$0, %eax
	addq	$104, %rsp
	popq	%rbx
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
