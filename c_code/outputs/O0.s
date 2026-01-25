	.file	"matmul.c"
	.text
	.def	__main;	.scl	2;	.type	32;	.endef
	.globl	main
	.def	main;	.scl	2;	.type	32;	.endef
	.seh_proc	main
main:
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$88, %rsp
	.seh_stackalloc	88
	leaq	128(%rsp), %rbp
	.seh_setframe	%rbp, 128
	.seh_endprologue
	call	__main
	movl	$8192, %ecx
	call	malloc
	movq	%rax, -72(%rbp)
	movl	$8192, %ecx
	call	malloc
	movq	%rax, -80(%rbp)
	movl	$8192, %ecx
	call	malloc
	movq	%rax, -88(%rbp)
	movl	$0, -52(%rbp)
	jmp	.L2
.L3:
	movl	-52(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	movq	-72(%rbp), %rax
	leaq	(%rdx,%rax), %rbx
	movl	$4096, %ecx
	call	malloc
	movq	%rax, (%rbx)
	movl	-52(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	movq	-80(%rbp), %rax
	leaq	(%rdx,%rax), %rbx
	movl	$4096, %ecx
	call	malloc
	movq	%rax, (%rbx)
	movl	-52(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	movq	-88(%rbp), %rax
	leaq	(%rdx,%rax), %rbx
	movl	$4096, %ecx
	call	malloc
	movq	%rax, (%rbx)
	addl	$1, -52(%rbp)
.L2:
	cmpl	$1023, -52(%rbp)
	jle	.L3
	movl	$0, -52(%rbp)
	jmp	.L4
.L7:
	movl	$0, -56(%rbp)
	jmp	.L5
.L6:
	movl	-52(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	movq	-72(%rbp), %rax
	addq	%rdx, %rax
	movq	(%rax), %rdx
	movl	-56(%rbp), %eax
	cltq
	salq	$2, %rax
	addq	%rdx, %rax
	movl	-52(%rbp), %ecx
	movl	-56(%rbp), %edx
	addl	%ecx, %edx
	movl	%edx, (%rax)
	movl	-52(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	movq	-80(%rbp), %rax
	addq	%rdx, %rax
	movq	(%rax), %rdx
	movl	-56(%rbp), %eax
	cltq
	salq	$2, %rax
	addq	%rax, %rdx
	movl	-52(%rbp), %eax
	subl	-56(%rbp), %eax
	movl	%eax, (%rdx)
	movl	-52(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	movq	-88(%rbp), %rax
	addq	%rdx, %rax
	movq	(%rax), %rdx
	movl	-56(%rbp), %eax
	cltq
	salq	$2, %rax
	addq	%rdx, %rax
	movl	$0, (%rax)
	addl	$1, -56(%rbp)
.L5:
	cmpl	$1023, -56(%rbp)
	jle	.L6
	addl	$1, -52(%rbp)
.L4:
	cmpl	$1023, -52(%rbp)
	jle	.L7
	movl	$0, -52(%rbp)
	jmp	.L8
.L13:
	movl	$0, -56(%rbp)
	jmp	.L9
.L12:
	movl	$0, -60(%rbp)
	jmp	.L10
.L11:
	movl	-52(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	movq	-88(%rbp), %rax
	addq	%rdx, %rax
	movq	(%rax), %rdx
	movl	-56(%rbp), %eax
	cltq
	salq	$2, %rax
	addq	%rdx, %rax
	movl	(%rax), %ecx
	movl	-52(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	movq	-72(%rbp), %rax
	addq	%rdx, %rax
	movq	(%rax), %rdx
	movl	-60(%rbp), %eax
	cltq
	salq	$2, %rax
	addq	%rdx, %rax
	movl	(%rax), %edx
	movl	-60(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %r8
	movq	-80(%rbp), %rax
	addq	%r8, %rax
	movq	(%rax), %r8
	movl	-56(%rbp), %eax
	cltq
	salq	$2, %rax
	addq	%r8, %rax
	movl	(%rax), %eax
	imull	%eax, %edx
	movl	-52(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %r8
	movq	-88(%rbp), %rax
	addq	%r8, %rax
	movq	(%rax), %r8
	movl	-56(%rbp), %eax
	cltq
	salq	$2, %rax
	addq	%r8, %rax
	addl	%ecx, %edx
	movl	%edx, (%rax)
	addl	$1, -60(%rbp)
.L10:
	cmpl	$1023, -60(%rbp)
	jle	.L11
	addl	$1, -56(%rbp)
.L9:
	cmpl	$1023, -56(%rbp)
	jle	.L12
	addl	$1, -52(%rbp)
.L8:
	cmpl	$1023, -52(%rbp)
	jle	.L13
	movl	$0, -52(%rbp)
	jmp	.L14
.L15:
	movl	-52(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	movq	-72(%rbp), %rax
	addq	%rdx, %rax
	movq	(%rax), %rax
	movq	%rax, %rcx
	call	free
	movl	-52(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	movq	-80(%rbp), %rax
	addq	%rdx, %rax
	movq	(%rax), %rax
	movq	%rax, %rcx
	call	free
	movl	-52(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	movq	-88(%rbp), %rax
	addq	%rdx, %rax
	movq	(%rax), %rax
	movq	%rax, %rcx
	call	free
	addl	$1, -52(%rbp)
.L14:
	cmpl	$1023, -52(%rbp)
	jle	.L15
	movq	-72(%rbp), %rax
	movq	%rax, %rcx
	call	free
	movq	-80(%rbp), %rax
	movq	%rax, %rcx
	call	free
	movq	-88(%rbp), %rax
	movq	%rax, %rcx
	call	free
	movl	$0, %eax
	addq	$88, %rsp
	popq	%rbx
	popq	%rbp
	ret
	.seh_endproc
	.ident	"GCC: (x86_64-posix-seh-rev0, Built by MinGW-W64 project) 8.1.0"
	.def	malloc;	.scl	2;	.type	32;	.endef
	.def	free;	.scl	2;	.type	32;	.endef
