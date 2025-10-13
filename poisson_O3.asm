
poisson_O3.o:     file format elf64-x86-64


Disassembly of section .text:

0000000000000000 <worker>:
       0:	f3 0f 1e fa          	endbr64 
       4:	55                   	push   %rbp
       5:	49 89 fa             	mov    %rdi,%r10
       8:	48 89 e5             	mov    %rsp,%rbp
       b:	41 57                	push   %r15
       d:	41 56                	push   %r14
       f:	41 55                	push   %r13
      11:	41 54                	push   %r12
      13:	53                   	push   %rbx
      14:	48 83 e4 e0          	and    $0xffffffffffffffe0,%rsp
      18:	48 81 ec 60 01 00 00 	sub    $0x160,%rsp
      1f:	8b 47 04             	mov    0x4(%rdi),%eax
      22:	80 7f 48 00          	cmpb   $0x0,0x48(%rdi)
      26:	89 84 24 18 01 00 00 	mov    %eax,0x118(%rsp)
      2d:	0f 85 59 11 00 00    	jne    118c <worker+0x118c>
      33:	45 8b 6a 08          	mov    0x8(%r10),%r13d
      37:	45 85 ed             	test   %r13d,%r13d
      3a:	0f 8e 04 0f 00 00    	jle    f44 <worker+0xf44>
      40:	48 63 84 24 18 01 00 	movslq 0x118(%rsp),%rax
      47:	00 
      48:	c7 44 24 30 00 00 00 	movl   $0x0,0x30(%rsp)
      4f:	00 
      50:	c5 f9 28 1d 00 00 00 	vmovapd 0x0(%rip),%xmm3        # 58 <worker+0x58>
      57:	00 
      58:	c5 fd 28 0d 00 00 00 	vmovapd 0x0(%rip),%ymm1        # 60 <worker+0x60>
      5f:	00 
      60:	89 c3                	mov    %eax,%ebx
      62:	48 89 84 24 28 01 00 	mov    %rax,0x128(%rsp)
      69:	00 
      6a:	c5 fb 10 15 00 00 00 	vmovsd 0x0(%rip),%xmm2        # 72 <worker+0x72>
      71:	00 
      72:	0f af d8             	imul   %eax,%ebx
      75:	48 c1 e0 03          	shl    $0x3,%rax
      79:	c5 fb 10 2d 00 00 00 	vmovsd 0x0(%rip),%xmm5        # 81 <worker+0x81>
      80:	00 
      81:	c5 fd 28 3d 00 00 00 	vmovapd 0x0(%rip),%ymm7        # 89 <worker+0x89>
      88:	00 
      89:	48 89 84 24 10 01 00 	mov    %rax,0x110(%rsp)
      90:	00 
      91:	c5 fd 28 35 00 00 00 	vmovapd 0x0(%rip),%ymm6        # 99 <worker+0x99>
      98:	00 
      99:	c5 fb 10 25 00 00 00 	vmovsd 0x0(%rip),%xmm4        # a1 <worker+0xa1>
      a0:	00 
      a1:	89 5c 24 44          	mov    %ebx,0x44(%rsp)
      a5:	48 63 db             	movslq %ebx,%rbx
      a8:	48 89 5c 24 38       	mov    %rbx,0x38(%rsp)
      ad:	48 c1 e3 03          	shl    $0x3,%rbx
      b1:	48 89 5c 24 18       	mov    %rbx,0x18(%rsp)
      b6:	4c 89 d3             	mov    %r10,%rbx
      b9:	48 8b 43 10          	mov    0x10(%rbx),%rax
      bd:	8b 73 40             	mov    0x40(%rbx),%esi
      c0:	48 8b 38             	mov    (%rax),%rdi
      c3:	48 8b 43 18          	mov    0x18(%rbx),%rax
      c7:	89 b4 24 1c 01 00 00 	mov    %esi,0x11c(%rsp)
      ce:	4c 8b 08             	mov    (%rax),%r9
      d1:	8b 43 44             	mov    0x44(%rbx),%eax
      d4:	39 c6                	cmp    %eax,%esi
      d6:	0f 8d da 0d 00 00    	jge    eb6 <worker+0xeb6>
      dc:	48 8b 73 38          	mov    0x38(%rbx),%rsi
      e0:	4c 63 b4 24 1c 01 00 	movslq 0x11c(%rsp),%r14
      e7:	00 
      e8:	83 bc 24 18 01 00 00 	cmpl   $0x1,0x118(%rsp)
      ef:	01 
      f0:	48 89 b4 24 20 01 00 	mov    %rsi,0x120(%rsp)
      f7:	00 
      f8:	48 89 f1             	mov    %rsi,%rcx
      fb:	4b 8d 14 76          	lea    (%r14,%r14,2),%rdx
      ff:	0f 85 0a 0f 00 00    	jne    100f <worker+0x100f>
     105:	48 8d 14 d1          	lea    (%rcx,%rdx,8),%rdx
     109:	48 8d 71 18          	lea    0x18(%rcx),%rsi
     10d:	48 89 9c 24 c0 00 00 	mov    %rbx,0xc0(%rsp)
     114:	00 
     115:	48 89 94 24 40 01 00 	mov    %rdx,0x140(%rsp)
     11c:	00 
     11d:	8d 50 ff             	lea    -0x1(%rax),%edx
     120:	89 d0                	mov    %edx,%eax
     122:	89 94 24 d8 00 00 00 	mov    %edx,0xd8(%rsp)
     129:	44 29 f0             	sub    %r14d,%eax
     12c:	48 89 b4 24 e0 00 00 	mov    %rsi,0xe0(%rsp)
     133:	00 
     134:	4c 01 f0             	add    %r14,%rax
     137:	4c 89 b4 24 b8 00 00 	mov    %r14,0xb8(%rsp)
     13e:	00 
     13f:	48 8d 04 40          	lea    (%rax,%rax,2),%rax
     143:	48 8d 04 c6          	lea    (%rsi,%rax,8),%rax
     147:	48 89 84 24 d0 00 00 	mov    %rax,0xd0(%rsp)
     14e:	00 
     14f:	eb 23                	jmp    174 <worker+0x174>
     151:	85 c0                	test   %eax,%eax
     153:	7f 3f                	jg     194 <worker+0x194>
     155:	48 83 84 24 40 01 00 	addq   $0x18,0x140(%rsp)
     15c:	00 18 
     15e:	48 8b 84 24 40 01 00 	mov    0x140(%rsp),%rax
     165:	00 
     166:	48 39 84 24 d0 00 00 	cmp    %rax,0xd0(%rsp)
     16d:	00 
     16e:	0f 84 e9 03 00 00    	je     55d <worker+0x55d>
     174:	48 8b 84 24 40 01 00 	mov    0x140(%rsp),%rax
     17b:	00 
     17c:	8b 58 10             	mov    0x10(%rax),%ebx
     17f:	8b 40 14             	mov    0x14(%rax),%eax
     182:	89 9c 24 48 01 00 00 	mov    %ebx,0x148(%rsp)
     189:	89 84 24 38 01 00 00 	mov    %eax,0x138(%rsp)
     190:	85 db                	test   %ebx,%ebx
     192:	7f bd                	jg     151 <worker+0x151>
     194:	48 8b 84 24 40 01 00 	mov    0x140(%rsp),%rax
     19b:	00 
     19c:	8b 58 04             	mov    0x4(%rax),%ebx
     19f:	8b 30                	mov    (%rax),%esi
     1a1:	89 9c 24 50 01 00 00 	mov    %ebx,0x150(%rsp)
     1a8:	39 f3                	cmp    %esi,%ebx
     1aa:	7e a9                	jle    155 <worker+0x155>
     1ac:	44 8b 60 0c          	mov    0xc(%rax),%r12d
     1b0:	48 63 58 08          	movslq 0x8(%rax),%rbx
     1b4:	4c 63 de             	movslq %esi,%r11
     1b7:	4e 8d 14 dd 00 00 00 	lea    0x0(,%r11,8),%r10
     1be:	00 
     1bf:	45 89 e6             	mov    %r12d,%r14d
     1c2:	49 01 db             	add    %rbx,%r11
     1c5:	4e 8d 2c 17          	lea    (%rdi,%r10,1),%r13
     1c9:	49 89 df             	mov    %rbx,%r15
     1cc:	41 29 de             	sub    %ebx,%r14d
     1cf:	48 89 9c 24 f0 00 00 	mov    %rbx,0xf0(%rsp)
     1d6:	00 
     1d7:	4a 8d 14 dd 00 00 00 	lea    0x0(,%r11,8),%rdx
     1de:	00 
     1df:	4d 01 ca             	add    %r9,%r10
     1e2:	41 8d 46 ff          	lea    -0x1(%r14),%eax
     1e6:	49 8d 0c 11          	lea    (%r9,%rdx,1),%rcx
     1ea:	48 01 fa             	add    %rdi,%rdx
     1ed:	89 84 24 00 01 00 00 	mov    %eax,0x100(%rsp)
     1f4:	44 89 f0             	mov    %r14d,%eax
     1f7:	c1 e8 02             	shr    $0x2,%eax
     1fa:	44 8d 40 ff          	lea    -0x1(%rax),%r8d
     1fe:	44 89 f0             	mov    %r14d,%eax
     201:	83 e0 fc             	and    $0xfffffffc,%eax
     204:	49 83 c0 01          	add    $0x1,%r8
     208:	89 84 24 fc 00 00 00 	mov    %eax,0xfc(%rsp)
     20f:	01 d8                	add    %ebx,%eax
     211:	49 c1 e0 05          	shl    $0x5,%r8
     215:	89 84 24 58 01 00 00 	mov    %eax,0x158(%rsp)
     21c:	41 8d 44 24 ff       	lea    -0x1(%r12),%eax
     221:	29 d8                	sub    %ebx,%eax
     223:	48 01 d8             	add    %rbx,%rax
     226:	48 c1 e0 03          	shl    $0x3,%rax
     22a:	48 89 c3             	mov    %rax,%rbx
     22d:	8b 84 24 58 01 00 00 	mov    0x158(%rsp),%eax
     234:	48 29 fb             	sub    %rdi,%rbx
     237:	48 89 9c 24 c8 00 00 	mov    %rbx,0xc8(%rsp)
     23e:	00 
     23f:	8d 58 01             	lea    0x1(%rax),%ebx
     242:	83 c0 02             	add    $0x2,%eax
     245:	89 9c 24 e8 00 00 00 	mov    %ebx,0xe8(%rsp)
     24c:	89 84 24 f8 00 00 00 	mov    %eax,0xf8(%rsp)
     253:	eb 35                	jmp    28a <worker+0x28a>
     255:	83 bc 24 38 01 00 00 	cmpl   $0x1,0x138(%rsp)
     25c:	01 
     25d:	48 8d 5a 08          	lea    0x8(%rdx),%rbx
     261:	0f 84 cc 01 00 00    	je     433 <worker+0x433>
     267:	83 c6 01             	add    $0x1,%esi
     26a:	49 83 c5 08          	add    $0x8,%r13
     26e:	49 83 c2 08          	add    $0x8,%r10
     272:	48 83 c1 08          	add    $0x8,%rcx
     276:	48 89 da             	mov    %rbx,%rdx
     279:	49 83 c3 01          	add    $0x1,%r11
     27d:	3b b4 24 50 01 00 00 	cmp    0x150(%rsp),%esi
     284:	0f 84 cb fe ff ff    	je     155 <worker+0x155>
     28a:	45 39 fc             	cmp    %r15d,%r12d
     28d:	0f 8e 7b 02 00 00    	jle    50e <worker+0x50e>
     293:	8b 9c 24 48 01 00 00 	mov    0x148(%rsp),%ebx
     29a:	85 db                	test   %ebx,%ebx
     29c:	75 b7                	jne    255 <worker+0x255>
     29e:	83 bc 24 38 01 00 00 	cmpl   $0x1,0x138(%rsp)
     2a5:	01 
     2a6:	0f 84 9e 00 00 00    	je     34a <worker+0x34a>
     2ac:	48 8d 5a 08          	lea    0x8(%rdx),%rbx
     2b0:	48 89 c8             	mov    %rcx,%rax
     2b3:	48 29 d8             	sub    %rbx,%rax
     2b6:	48 83 f8 10          	cmp    $0x10,%rax
     2ba:	0f 86 57 02 00 00    	jbe    517 <worker+0x517>
     2c0:	83 bc 24 00 01 00 00 	cmpl   $0x3,0x100(%rsp)
     2c7:	03 
     2c8:	0f 86 49 02 00 00    	jbe    517 <worker+0x517>
     2ce:	31 c0                	xor    %eax,%eax
     2d0:	c5 fd 11 34 02       	vmovupd %ymm6,(%rdx,%rax,1)
     2d5:	c5 fd 11 34 01       	vmovupd %ymm6,(%rcx,%rax,1)
     2da:	48 83 c0 20          	add    $0x20,%rax
     2de:	49 39 c0             	cmp    %rax,%r8
     2e1:	75 ed                	jne    2d0 <worker+0x2d0>
     2e3:	44 3b b4 24 fc 00 00 	cmp    0xfc(%rsp),%r14d
     2ea:	00 
     2eb:	0f 84 76 ff ff ff    	je     267 <worker+0x267>
     2f1:	8b 84 24 58 01 00 00 	mov    0x158(%rsp),%eax
     2f8:	01 f0                	add    %esi,%eax
     2fa:	48 98                	cltq   
     2fc:	c5 fb 11 24 c7       	vmovsd %xmm4,(%rdi,%rax,8)
     301:	c4 c1 7b 11 24 c1    	vmovsd %xmm4,(%r9,%rax,8)
     307:	8b 84 24 e8 00 00 00 	mov    0xe8(%rsp),%eax
     30e:	41 39 c4             	cmp    %eax,%r12d
     311:	0f 8e 50 ff ff ff    	jle    267 <worker+0x267>
     317:	01 f0                	add    %esi,%eax
     319:	48 98                	cltq   
     31b:	c5 fb 11 24 c7       	vmovsd %xmm4,(%rdi,%rax,8)
     320:	c4 c1 7b 11 24 c1    	vmovsd %xmm4,(%r9,%rax,8)
     326:	8b 84 24 f8 00 00 00 	mov    0xf8(%rsp),%eax
     32d:	41 39 c4             	cmp    %eax,%r12d
     330:	0f 8e 31 ff ff ff    	jle    267 <worker+0x267>
     336:	01 f0                	add    %esi,%eax
     338:	48 98                	cltq   
     33a:	c5 fb 11 24 c7       	vmovsd %xmm4,(%rdi,%rax,8)
     33f:	c4 c1 7b 11 24 c1    	vmovsd %xmm4,(%r9,%rax,8)
     345:	e9 1d ff ff ff       	jmp    267 <worker+0x267>
     34a:	48 8d 42 20          	lea    0x20(%rdx),%rax
     34e:	48 39 c1             	cmp    %rax,%rcx
     351:	48 8d 41 20          	lea    0x20(%rcx),%rax
     355:	0f 93 c3             	setae  %bl
     358:	48 39 c2             	cmp    %rax,%rdx
     35b:	0f 93 c0             	setae  %al
     35e:	08 d8                	or     %bl,%al
     360:	0f 84 7f 01 00 00    	je     4e5 <worker+0x4e5>
     366:	41 83 fe 01          	cmp    $0x1,%r14d
     36a:	0f 84 75 01 00 00    	je     4e5 <worker+0x4e5>
     370:	83 bc 24 00 01 00 00 	cmpl   $0x2,0x100(%rsp)
     377:	02 
     378:	0f 86 ea 0b 00 00    	jbe    f68 <worker+0xf68>
     37e:	31 c0                	xor    %eax,%eax
     380:	c5 fd 11 3c 02       	vmovupd %ymm7,(%rdx,%rax,1)
     385:	c5 fd 11 3c 01       	vmovupd %ymm7,(%rcx,%rax,1)
     38a:	48 83 c0 20          	add    $0x20,%rax
     38e:	49 39 c0             	cmp    %rax,%r8
     391:	75 ed                	jne    380 <worker+0x380>
     393:	8b 84 24 fc 00 00 00 	mov    0xfc(%rsp),%eax
     39a:	48 8d 5a 08          	lea    0x8(%rdx),%rbx
     39e:	41 39 c6             	cmp    %eax,%r14d
     3a1:	0f 84 c0 fe ff ff    	je     267 <worker+0x267>
     3a7:	44 89 f3             	mov    %r14d,%ebx
     3aa:	29 c3                	sub    %eax,%ebx
     3ac:	89 9c 24 08 01 00 00 	mov    %ebx,0x108(%rsp)
     3b3:	83 fb 01             	cmp    $0x1,%ebx
     3b6:	0f 84 99 0b 00 00    	je     f55 <worker+0xf55>
     3bc:	8b 9c 24 58 01 00 00 	mov    0x158(%rsp),%ebx
     3c3:	c5 f9 28 05 00 00 00 	vmovapd 0x0(%rip),%xmm0        # 3cb <worker+0x3cb>
     3ca:	00 
     3cb:	4c 01 d8             	add    %r11,%rax
     3ce:	c5 f9 11 04 c7       	vmovupd %xmm0,(%rdi,%rax,8)
     3d3:	c4 c1 79 11 04 c1    	vmovupd %xmm0,(%r9,%rax,8)
     3d9:	8b 84 24 08 01 00 00 	mov    0x108(%rsp),%eax
     3e0:	83 e0 fe             	and    $0xfffffffe,%eax
     3e3:	01 c3                	add    %eax,%ebx
     3e5:	89 9c 24 30 01 00 00 	mov    %ebx,0x130(%rsp)
     3ec:	48 8d 5a 08          	lea    0x8(%rdx),%rbx
     3f0:	39 84 24 08 01 00 00 	cmp    %eax,0x108(%rsp)
     3f7:	0f 84 6a fe ff ff    	je     267 <worker+0x267>
     3fd:	8b 84 24 30 01 00 00 	mov    0x130(%rsp),%eax
     404:	01 f0                	add    %esi,%eax
     406:	48 63 d8             	movslq %eax,%rbx
     409:	83 c0 01             	add    $0x1,%eax
     40c:	48 98                	cltq   
     40e:	c5 fb 11 24 df       	vmovsd %xmm4,(%rdi,%rbx,8)
     413:	48 c1 e0 03          	shl    $0x3,%rax
     417:	c4 c1 7b 11 24 d9    	vmovsd %xmm4,(%r9,%rbx,8)
     41d:	48 8d 5a 08          	lea    0x8(%rdx),%rbx
     421:	c5 fb 11 6c 07 f8    	vmovsd %xmm5,-0x8(%rdi,%rax,1)
     427:	c4 c1 7b 11 6c 01 f8 	vmovsd %xmm5,-0x8(%r9,%rax,1)
     42e:	e9 34 fe ff ff       	jmp    267 <worker+0x267>
     433:	48 89 c8             	mov    %rcx,%rax
     436:	48 29 d8             	sub    %rbx,%rax
     439:	48 83 f8 10          	cmp    $0x10,%rax
     43d:	0f 86 f7 00 00 00    	jbe    53a <worker+0x53a>
     443:	83 bc 24 00 01 00 00 	cmpl   $0x3,0x100(%rsp)
     44a:	03 
     44b:	0f 86 e9 00 00 00    	jbe    53a <worker+0x53a>
     451:	31 c0                	xor    %eax,%eax
     453:	c5 fd 11 3c 02       	vmovupd %ymm7,(%rdx,%rax,1)
     458:	c5 fd 11 3c 01       	vmovupd %ymm7,(%rcx,%rax,1)
     45d:	48 83 c0 20          	add    $0x20,%rax
     461:	49 39 c0             	cmp    %rax,%r8
     464:	75 ed                	jne    453 <worker+0x453>
     466:	44 3b b4 24 fc 00 00 	cmp    0xfc(%rsp),%r14d
     46d:	00 
     46e:	0f 84 f3 fd ff ff    	je     267 <worker+0x267>
     474:	8b 84 24 58 01 00 00 	mov    0x158(%rsp),%eax
     47b:	8d 44 06 01          	lea    0x1(%rsi,%rax,1),%eax
     47f:	48 98                	cltq   
     481:	48 c1 e0 03          	shl    $0x3,%rax
     485:	c5 fb 11 6c 07 f8    	vmovsd %xmm5,-0x8(%rdi,%rax,1)
     48b:	c4 c1 7b 11 6c 01 f8 	vmovsd %xmm5,-0x8(%r9,%rax,1)
     492:	8b 84 24 e8 00 00 00 	mov    0xe8(%rsp),%eax
     499:	41 39 c4             	cmp    %eax,%r12d
     49c:	0f 8e c5 fd ff ff    	jle    267 <worker+0x267>
     4a2:	8d 44 06 01          	lea    0x1(%rsi,%rax,1),%eax
     4a6:	48 98                	cltq   
     4a8:	48 c1 e0 03          	shl    $0x3,%rax
     4ac:	c5 fb 11 6c 07 f8    	vmovsd %xmm5,-0x8(%rdi,%rax,1)
     4b2:	c4 c1 7b 11 6c 01 f8 	vmovsd %xmm5,-0x8(%r9,%rax,1)
     4b9:	8b 84 24 f8 00 00 00 	mov    0xf8(%rsp),%eax
     4c0:	41 39 c4             	cmp    %eax,%r12d
     4c3:	0f 8e 9e fd ff ff    	jle    267 <worker+0x267>
     4c9:	8d 44 06 01          	lea    0x1(%rsi,%rax,1),%eax
     4cd:	48 98                	cltq   
     4cf:	48 c1 e0 03          	shl    $0x3,%rax
     4d3:	c5 fb 11 6c 07 f8    	vmovsd %xmm5,-0x8(%rdi,%rax,1)
     4d9:	c4 c1 7b 11 6c 01 f8 	vmovsd %xmm5,-0x8(%r9,%rax,1)
     4e0:	e9 82 fd ff ff       	jmp    267 <worker+0x267>
     4e5:	48 8b 9c 24 c8 00 00 	mov    0xc8(%rsp),%rbx
     4ec:	00 
     4ed:	4a 8d 04 dd 00 00 00 	lea    0x0(,%r11,8),%rax
     4f4:	00 
     4f5:	4a 8d 5c 2b 08       	lea    0x8(%rbx,%r13,1),%rbx
     4fa:	c5 fb 11 2c 07       	vmovsd %xmm5,(%rdi,%rax,1)
     4ff:	c4 c1 7b 11 2c 01    	vmovsd %xmm5,(%r9,%rax,1)
     505:	48 83 c0 08          	add    $0x8,%rax
     509:	48 39 c3             	cmp    %rax,%rbx
     50c:	75 ec                	jne    4fa <worker+0x4fa>
     50e:	48 8d 5a 08          	lea    0x8(%rdx),%rbx
     512:	e9 50 fd ff ff       	jmp    267 <worker+0x267>
     517:	48 8b 84 24 f0 00 00 	mov    0xf0(%rsp),%rax
     51e:	00 
     51f:	c4 c1 7b 11 64 c5 00 	vmovsd %xmm4,0x0(%r13,%rax,8)
     526:	c4 c1 7b 11 24 c2    	vmovsd %xmm4,(%r10,%rax,8)
     52c:	48 83 c0 01          	add    $0x1,%rax
     530:	41 39 c4             	cmp    %eax,%r12d
     533:	7f ea                	jg     51f <worker+0x51f>
     535:	e9 2d fd ff ff       	jmp    267 <worker+0x267>
     53a:	48 8b 84 24 f0 00 00 	mov    0xf0(%rsp),%rax
     541:	00 
     542:	c4 c1 7b 11 6c c5 00 	vmovsd %xmm5,0x0(%r13,%rax,8)
     549:	c4 c1 7b 11 2c c2    	vmovsd %xmm5,(%r10,%rax,8)
     54f:	48 83 c0 01          	add    $0x1,%rax
     553:	41 39 c4             	cmp    %eax,%r12d
     556:	7f ea                	jg     542 <worker+0x542>
     558:	e9 0a fd ff ff       	jmp    267 <worker+0x267>
     55d:	48 8b 9c 24 c0 00 00 	mov    0xc0(%rsp),%rbx
     564:	00 
     565:	4c 8b b4 24 b8 00 00 	mov    0xb8(%rsp),%r14
     56c:	00 
     56d:	48 8b b4 24 20 01 00 	mov    0x120(%rsp),%rsi
     574:	00 
     575:	4b 8d 04 76          	lea    (%r14,%r14,2),%rax
     579:	4c 89 4c 24 08       	mov    %r9,0x8(%rsp)
     57e:	49 89 df             	mov    %rbx,%r15
     581:	49 89 f9             	mov    %rdi,%r9
     584:	48 8d 04 c6          	lea    (%rsi,%rax,8),%rax
     588:	48 8b b4 24 e0 00 00 	mov    0xe0(%rsp),%rsi
     58f:	00 
     590:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
     595:	8b 84 24 d8 00 00 00 	mov    0xd8(%rsp),%eax
     59c:	2b 84 24 1c 01 00 00 	sub    0x11c(%rsp),%eax
     5a3:	4c 01 f0             	add    %r14,%rax
     5a6:	48 8d 04 40          	lea    (%rax,%rax,2),%rax
     5aa:	48 8d 04 c6          	lea    (%rsi,%rax,8),%rax
     5ae:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
     5b3:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
     5b8:	8b 58 08             	mov    0x8(%rax),%ebx
     5bb:	8b 78 04             	mov    0x4(%rax),%edi
     5be:	8b 30                	mov    (%rax),%esi
     5c0:	89 5c 24 78          	mov    %ebx,0x78(%rsp)
     5c4:	8b 58 0c             	mov    0xc(%rax),%ebx
     5c7:	89 7c 24 40          	mov    %edi,0x40(%rsp)
     5cb:	89 9c 24 ac 00 00 00 	mov    %ebx,0xac(%rsp)
     5d2:	48 89 c3             	mov    %rax,%rbx
     5d5:	8b 40 10             	mov    0x10(%rax),%eax
     5d8:	8b 4b 14             	mov    0x14(%rbx),%ecx
     5db:	39 fe                	cmp    %edi,%esi
     5dd:	0f 8d ba 08 00 00    	jge    e9d <worker+0xe9d>
     5e3:	8b 9c 24 18 01 00 00 	mov    0x118(%rsp),%ebx
     5ea:	85 c0                	test   %eax,%eax
     5ec:	89 74 24 7c          	mov    %esi,0x7c(%rsp)
     5f0:	4d 89 fe             	mov    %r15,%r14
     5f3:	bf 01 00 00 00       	mov    $0x1,%edi
     5f8:	4c 8b 6c 24 08       	mov    0x8(%rsp),%r13
     5fd:	4d 89 cf             	mov    %r9,%r15
     600:	0f 4f f8             	cmovg  %eax,%edi
     603:	89 da                	mov    %ebx,%edx
     605:	44 8d 5b ff          	lea    -0x1(%rbx),%r11d
     609:	39 cb                	cmp    %ecx,%ebx
     60b:	89 cb                	mov    %ecx,%ebx
     60d:	8b 4c 24 44          	mov    0x44(%rsp),%ecx
     611:	8d 46 ff             	lea    -0x1(%rsi),%eax
     614:	44 89 5c 24 50       	mov    %r11d,0x50(%rsp)
     619:	41 0f 4e db          	cmovle %r11d,%ebx
     61d:	89 bc 24 fc 00 00 00 	mov    %edi,0xfc(%rsp)
     624:	0f af c1             	imul   %ecx,%eax
     627:	89 9c 24 f0 00 00 00 	mov    %ebx,0xf0(%rsp)
     62e:	29 fb                	sub    %edi,%ebx
     630:	89 9c 24 1c 01 00 00 	mov    %ebx,0x11c(%rsp)
     637:	89 44 24 54          	mov    %eax,0x54(%rsp)
     63b:	8d 46 01             	lea    0x1(%rsi),%eax
     63e:	0f af c1             	imul   %ecx,%eax
     641:	89 44 24 68          	mov    %eax,0x68(%rsp)
     645:	89 f0                	mov    %esi,%eax
     647:	0f af c2             	imul   %edx,%eax
     64a:	0f af c2             	imul   %edx,%eax
     64d:	48 63 f0             	movslq %eax,%rsi
     650:	89 44 24 6c          	mov    %eax,0x6c(%rsp)
     654:	8b 44 24 78          	mov    0x78(%rsp),%eax
     658:	48 89 74 24 70       	mov    %rsi,0x70(%rsp)
     65d:	0f af c2             	imul   %edx,%eax
     660:	89 44 24 34          	mov    %eax,0x34(%rsp)
     664:	48 98                	cltq   
     666:	48 01 f0             	add    %rsi,%rax
     669:	48 89 44 24 48       	mov    %rax,0x48(%rsp)
     66e:	48 63 c7             	movslq %edi,%rax
     671:	48 89 84 24 40 01 00 	mov    %rax,0x140(%rsp)
     678:	00 
     679:	49 8d 04 c1          	lea    (%r9,%rax,8),%rax
     67d:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
     682:	8d 43 ff             	lea    -0x1(%rbx),%eax
     685:	89 84 24 f8 00 00 00 	mov    %eax,0xf8(%rsp)
     68c:	89 d8                	mov    %ebx,%eax
     68e:	83 e3 fc             	and    $0xfffffffc,%ebx
     691:	c1 e8 02             	shr    $0x2,%eax
     694:	01 df                	add    %ebx,%edi
     696:	89 9c 24 e0 00 00 00 	mov    %ebx,0xe0(%rsp)
     69d:	83 e8 01             	sub    $0x1,%eax
     6a0:	89 bc 24 a8 00 00 00 	mov    %edi,0xa8(%rsp)
     6a7:	48 83 c0 01          	add    $0x1,%rax
     6ab:	48 c1 e0 05          	shl    $0x5,%rax
     6af:	48 89 84 24 d8 00 00 	mov    %rax,0xd8(%rsp)
     6b6:	00 
     6b7:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
     6be:	00 00 
     6c0:	48 63 5c 24 68       	movslq 0x68(%rsp),%rbx
     6c5:	8b 74 24 7c          	mov    0x7c(%rsp),%esi
     6c9:	48 63 44 24 54       	movslq 0x54(%rsp),%rax
     6ce:	39 74 24 50          	cmp    %esi,0x50(%rsp)
     6d2:	89 da                	mov    %ebx,%edx
     6d4:	0f 4e d0             	cmovle %eax,%edx
     6d7:	85 f6                	test   %esi,%esi
     6d9:	8b b4 24 ac 00 00 00 	mov    0xac(%rsp),%esi
     6e0:	48 0f 4e c3          	cmovle %rbx,%rax
     6e4:	39 74 24 78          	cmp    %esi,0x78(%rsp)
     6e8:	0f 8d 77 07 00 00    	jge    e65 <worker+0xe65>
     6ee:	8b 5c 24 50          	mov    0x50(%rsp),%ebx
     6f2:	8b 7c 24 78          	mov    0x78(%rsp),%edi
     6f6:	39 fb                	cmp    %edi,%ebx
     6f8:	0f 8e 82 08 00 00    	jle    f80 <worker+0xf80>
     6fe:	39 f3                	cmp    %esi,%ebx
     700:	89 bc 24 58 01 00 00 	mov    %edi,0x158(%rsp)
     707:	8b bc 24 18 01 00 00 	mov    0x118(%rsp),%edi
     70e:	0f 4e f3             	cmovle %ebx,%esi
     711:	48 8b 4c 24 70       	mov    0x70(%rsp),%rcx
     716:	48 8b 5c 24 28       	mov    0x28(%rsp),%rbx
     71b:	48 89 44 24 58       	mov    %rax,0x58(%rsp)
     720:	01 ff                	add    %edi,%edi
     722:	4c 8b 9c 24 40 01 00 	mov    0x140(%rsp),%r11
     729:	00 
     72a:	4c 8b 54 24 48       	mov    0x48(%rsp),%r10
     72f:	89 b4 24 a0 00 00 00 	mov    %esi,0xa0(%rsp)
     736:	48 63 f2             	movslq %edx,%rsi
     739:	48 29 c8             	sub    %rcx,%rax
     73c:	89 bc 24 98 00 00 00 	mov    %edi,0x98(%rsp)
     743:	48 8b bc 24 28 01 00 	mov    0x128(%rsp),%rdi
     74a:	00 
     74b:	4e 8d 64 d3 f8       	lea    -0x8(%rbx,%r10,8),%r12
     750:	48 89 74 24 60       	mov    %rsi,0x60(%rsp)
     755:	48 29 ce             	sub    %rcx,%rsi
     758:	8b 5c 24 6c          	mov    0x6c(%rsp),%ebx
     75c:	4c 29 df             	sub    %r11,%rdi
     75f:	48 89 b4 24 20 01 00 	mov    %rsi,0x120(%rsp)
     766:	00 
     767:	48 8d 34 f5 08 00 00 	lea    0x8(,%rsi,8),%rsi
     76e:	00 
     76f:	03 5c 24 34          	add    0x34(%rsp),%ebx
     773:	48 89 84 24 08 01 00 	mov    %rax,0x108(%rsp)
     77a:	00 
     77b:	48 8d 04 c5 08 00 00 	lea    0x8(,%rax,8),%rax
     782:	00 
     783:	48 89 bc 24 90 00 00 	mov    %rdi,0x90(%rsp)
     78a:	00 
     78b:	48 89 b4 24 88 00 00 	mov    %rsi,0x88(%rsp)
     792:	00 
     793:	48 89 84 24 80 00 00 	mov    %rax,0x80(%rsp)
     79a:	00 
     79b:	89 9c 24 00 01 00 00 	mov    %ebx,0x100(%rsp)
     7a2:	4c 89 d3             	mov    %r10,%rbx
     7a5:	4c 01 db             	add    %r11,%rbx
     7a8:	4d 89 eb             	mov    %r13,%r11
     7ab:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
     7b0:	8b b4 24 00 01 00 00 	mov    0x100(%rsp),%esi
     7b7:	8b 84 24 18 01 00 00 	mov    0x118(%rsp),%eax
     7be:	8b 94 24 58 01 00 00 	mov    0x158(%rsp),%edx
     7c5:	89 b4 24 50 01 00 00 	mov    %esi,0x150(%rsp)
     7cc:	01 c6                	add    %eax,%esi
     7ce:	89 f0                	mov    %esi,%eax
     7d0:	2b 84 24 98 00 00 00 	sub    0x98(%rsp),%eax
     7d7:	85 d2                	test   %edx,%edx
     7d9:	89 b4 24 00 01 00 00 	mov    %esi,0x100(%rsp)
     7e0:	0f 4e c6             	cmovle %esi,%eax
     7e3:	48 8b b4 24 90 00 00 	mov    0x90(%rsp),%rsi
     7ea:	00 
     7eb:	4b 8d 14 d7          	lea    (%r15,%r10,8),%rdx
     7ef:	4c 63 e8             	movslq %eax,%r13
     7f2:	48 8b 84 24 20 01 00 	mov    0x120(%rsp),%rax
     7f9:	00 
     7fa:	48 8d 3c 1e          	lea    (%rsi,%rbx,1),%rdi
     7fe:	48 89 bc 24 48 01 00 	mov    %rdi,0x148(%rsp)
     805:	00 
     806:	8b bc 24 fc 00 00 00 	mov    0xfc(%rsp),%edi
     80d:	4c 01 d0             	add    %r10,%rax
     810:	48 89 84 24 38 01 00 	mov    %rax,0x138(%rsp)
     817:	00 
     818:	48 8b 84 24 08 01 00 	mov    0x108(%rsp),%rax
     81f:	00 
     820:	4c 01 d0             	add    %r10,%rax
     823:	48 89 84 24 30 01 00 	mov    %rax,0x130(%rsp)
     82a:	00 
     82b:	39 bc 24 f0 00 00 00 	cmp    %edi,0xf0(%rsp)
     832:	0f 8e 3e 02 00 00    	jle    a76 <worker+0xa76>
     838:	83 bc 24 f8 00 00 00 	cmpl   $0x2,0xf8(%rsp)
     83f:	02 
     840:	49 8b 76 20          	mov    0x20(%r14),%rsi
     844:	0f 86 58 07 00 00    	jbe    fa2 <worker+0xfa2>
     84a:	4c 8b 8c 24 40 01 00 	mov    0x140(%rsp),%r9
     851:	00 
     852:	49 8d 44 24 10       	lea    0x10(%r12),%rax
     857:	4c 8b 84 24 88 00 00 	mov    0x88(%rsp),%r8
     85e:	00 
     85f:	48 8d 0c dd 00 00 00 	lea    0x0(,%rbx,8),%rcx
     866:	00 
     867:	48 89 84 24 c8 00 00 	mov    %rax,0xc8(%rsp)
     86e:	00 
     86f:	48 8b bc 24 10 01 00 	mov    0x110(%rsp),%rdi
     876:	00 
     877:	4b 8d 44 0d 00       	lea    0x0(%r13,%r9,1),%rax
     87c:	4c 89 ac 24 c0 00 00 	mov    %r13,0xc0(%rsp)
     883:	00 
     884:	4d 8d 0c c7          	lea    (%r15,%rax,8),%r9
     888:	4a 8d 7c 27 08       	lea    0x8(%rdi,%r12,1),%rdi
     88d:	31 c0                	xor    %eax,%eax
     88f:	48 89 b4 24 b8 00 00 	mov    %rsi,0xb8(%rsp)
     896:	00 
     897:	4c 89 8c 24 d0 00 00 	mov    %r9,0xd0(%rsp)
     89e:	00 
     89f:	4f 8d 0c 20          	lea    (%r8,%r12,1),%r9
     8a3:	4c 8b 84 24 80 00 00 	mov    0x80(%rsp),%r8
     8aa:	00 
     8ab:	48 89 bc 24 e8 00 00 	mov    %rdi,0xe8(%rsp)
     8b2:	00 
     8b3:	4c 8b ac 24 d0 00 00 	mov    0xd0(%rsp),%r13
     8ba:	00 
     8bb:	48 8d 3c 0e          	lea    (%rsi,%rcx,1),%rdi
     8bf:	4c 01 d9             	add    %r11,%rcx
     8c2:	4c 89 bc 24 b0 00 00 	mov    %r15,0xb0(%rsp)
     8c9:	00 
     8ca:	48 8b b4 24 e8 00 00 	mov    0xe8(%rsp),%rsi
     8d1:	00 
     8d2:	4d 01 e0             	add    %r12,%r8
     8d5:	48 89 94 24 e8 00 00 	mov    %rdx,0xe8(%rsp)
     8dc:	00 
     8dd:	4c 8b bc 24 c8 00 00 	mov    0xc8(%rsp),%r15
     8e4:	00 
     8e5:	48 8b 94 24 d8 00 00 	mov    0xd8(%rsp),%rdx
     8ec:	00 
     8ed:	0f 1f 00             	nopl   (%rax)
     8f0:	c4 c1 7d 10 04 07    	vmovupd (%r15,%rax,1),%ymm0
     8f6:	c4 42 7d 19 46 28    	vbroadcastsd 0x28(%r14),%ymm8
     8fc:	c4 c1 7d 58 04 04    	vaddpd (%r12,%rax,1),%ymm0,%ymm0
     902:	c5 fd 58 04 06       	vaddpd (%rsi,%rax,1),%ymm0,%ymm0
     907:	c4 c1 7d 58 44 05 00 	vaddpd 0x0(%r13,%rax,1),%ymm0,%ymm0
     90e:	c4 c1 7d 58 04 01    	vaddpd (%r9,%rax,1),%ymm0,%ymm0
     914:	c4 c1 7d 58 04 00    	vaddpd (%r8,%rax,1),%ymm0,%ymm0
     91a:	c4 e2 bd bc 04 07    	vfnmadd231pd (%rdi,%rax,1),%ymm8,%ymm0
     920:	c5 fd 59 c1          	vmulpd %ymm1,%ymm0,%ymm0
     924:	c5 fd 11 04 01       	vmovupd %ymm0,(%rcx,%rax,1)
     929:	48 83 c0 20          	add    $0x20,%rax
     92d:	48 39 c2             	cmp    %rax,%rdx
     930:	75 be                	jne    8f0 <worker+0x8f0>
     932:	4c 8b ac 24 c0 00 00 	mov    0xc0(%rsp),%r13
     939:	00 
     93a:	48 8b b4 24 b8 00 00 	mov    0xb8(%rsp),%rsi
     941:	00 
     942:	4c 8b bc 24 b0 00 00 	mov    0xb0(%rsp),%r15
     949:	00 
     94a:	48 8b 94 24 e8 00 00 	mov    0xe8(%rsp),%rdx
     951:	00 
     952:	8b 84 24 e0 00 00 00 	mov    0xe0(%rsp),%eax
     959:	39 84 24 1c 01 00 00 	cmp    %eax,0x11c(%rsp)
     960:	0f 84 10 01 00 00    	je     a76 <worker+0xa76>
     966:	8b 8c 24 a8 00 00 00 	mov    0xa8(%rsp),%ecx
     96d:	44 8b 8c 24 1c 01 00 	mov    0x11c(%rsp),%r9d
     974:	00 
     975:	41 29 c1             	sub    %eax,%r9d
     978:	41 83 f9 01          	cmp    $0x1,%r9d
     97c:	0f 84 84 00 00 00    	je     a06 <worker+0xa06>
     982:	4c 8b 84 24 28 01 00 	mov    0x128(%rsp),%r8
     989:	00 
     98a:	48 8d 7c 18 01       	lea    0x1(%rax,%rbx,1),%rdi
     98f:	c4 41 7b 12 46 28    	vmovddup 0x28(%r14),%xmm8
     995:	c4 c1 79 10 44 ff f0 	vmovupd -0x10(%r15,%rdi,8),%xmm0
     99c:	c4 c1 79 58 04 ff    	vaddpd (%r15,%rdi,8),%xmm0,%xmm0
     9a2:	49 01 c0             	add    %rax,%r8
     9a5:	49 01 d8             	add    %rbx,%r8
     9a8:	c4 81 79 58 04 c7    	vaddpd (%r15,%r8,8),%xmm0,%xmm0
     9ae:	4c 8b 84 24 40 01 00 	mov    0x140(%rsp),%r8
     9b5:	00 
     9b6:	4d 01 e8             	add    %r13,%r8
     9b9:	49 01 c0             	add    %rax,%r8
     9bc:	c4 81 79 58 04 c7    	vaddpd (%r15,%r8,8),%xmm0,%xmm0
     9c2:	4c 8b 84 24 20 01 00 	mov    0x120(%rsp),%r8
     9c9:	00 
     9ca:	49 01 c0             	add    %rax,%r8
     9cd:	48 03 84 24 08 01 00 	add    0x108(%rsp),%rax
     9d4:	00 
     9d5:	48 01 d8             	add    %rbx,%rax
     9d8:	49 01 d8             	add    %rbx,%r8
     9db:	c4 81 79 58 04 c7    	vaddpd (%r15,%r8,8),%xmm0,%xmm0
     9e1:	c4 c1 79 58 04 c7    	vaddpd (%r15,%rax,8),%xmm0,%xmm0
     9e7:	44 89 c8             	mov    %r9d,%eax
     9ea:	c4 e2 b9 bc 44 fe f8 	vfnmadd231pd -0x8(%rsi,%rdi,8),%xmm8,%xmm0
     9f1:	83 e0 fe             	and    $0xfffffffe,%eax
     9f4:	01 c1                	add    %eax,%ecx
     9f6:	c5 f9 59 c3          	vmulpd %xmm3,%xmm0,%xmm0
     9fa:	c4 c1 79 11 44 fb f8 	vmovupd %xmm0,-0x8(%r11,%rdi,8)
     a01:	41 39 c1             	cmp    %eax,%r9d
     a04:	74 70                	je     a76 <worker+0xa76>
     a06:	48 63 c1             	movslq %ecx,%rax
     a09:	03 8c 24 50 01 00 00 	add    0x150(%rsp),%ecx
     a10:	c4 41 7b 10 56 28    	vmovsd 0x28(%r14),%xmm10
     a16:	c5 fb 10 44 c2 f8    	vmovsd -0x8(%rdx,%rax,8),%xmm0
     a1c:	c5 fb 58 44 c2 08    	vaddsd 0x8(%rdx,%rax,8),%xmm0,%xmm0
     a22:	48 63 c9             	movslq %ecx,%rcx
     a25:	48 8b 94 24 48 01 00 	mov    0x148(%rsp),%rdx
     a2c:	00 
     a2d:	48 01 c2             	add    %rax,%rdx
     a30:	c4 c1 7b 58 04 d7    	vaddsd (%r15,%rdx,8),%xmm0,%xmm0
     a36:	49 8d 54 05 00       	lea    0x0(%r13,%rax,1),%rdx
     a3b:	c4 c1 7b 58 04 d7    	vaddsd (%r15,%rdx,8),%xmm0,%xmm0
     a41:	48 8b 94 24 38 01 00 	mov    0x138(%rsp),%rdx
     a48:	00 
     a49:	48 01 c2             	add    %rax,%rdx
     a4c:	c4 c1 7b 58 04 d7    	vaddsd (%r15,%rdx,8),%xmm0,%xmm0
     a52:	48 8b 94 24 30 01 00 	mov    0x130(%rsp),%rdx
     a59:	00 
     a5a:	48 01 c2             	add    %rax,%rdx
     a5d:	4c 01 d0             	add    %r10,%rax
     a60:	c4 c1 7b 58 04 d7    	vaddsd (%r15,%rdx,8),%xmm0,%xmm0
     a66:	c4 e2 a9 bd 04 ce    	vfnmadd231sd (%rsi,%rcx,8),%xmm10,%xmm0
     a6c:	c5 fb 59 c2          	vmulsd %xmm2,%xmm0,%xmm0
     a70:	c4 c1 7b 11 04 c3    	vmovsd %xmm0,(%r11,%rax,8)
     a76:	48 8b bc 24 28 01 00 	mov    0x128(%rsp),%rdi
     a7d:	00 
     a7e:	83 84 24 58 01 00 00 	addl   $0x1,0x158(%rsp)
     a85:	01 
     a86:	4c 03 a4 24 10 01 00 	add    0x110(%rsp),%r12
     a8d:	00 
     a8e:	8b 84 24 58 01 00 00 	mov    0x158(%rsp),%eax
     a95:	49 01 fa             	add    %rdi,%r10
     a98:	48 01 fb             	add    %rdi,%rbx
     a9b:	3b 84 24 a0 00 00 00 	cmp    0xa0(%rsp),%eax
     aa2:	0f 8c 08 fd ff ff    	jl     7b0 <worker+0x7b0>
     aa8:	4d 89 dd             	mov    %r11,%r13
     aab:	39 84 24 ac 00 00 00 	cmp    %eax,0xac(%rsp)
     ab2:	0f 8e ad 03 00 00    	jle    e65 <worker+0xe65>
     ab8:	8b b4 24 18 01 00 00 	mov    0x118(%rsp),%esi
     abf:	8b 94 24 58 01 00 00 	mov    0x158(%rsp),%edx
     ac6:	48 8b 5c 24 70       	mov    0x70(%rsp),%rbx
     acb:	48 8b 8c 24 40 01 00 	mov    0x140(%rsp),%rcx
     ad2:	00 
     ad3:	0f af d6             	imul   %esi,%edx
     ad6:	48 01 d9             	add    %rbx,%rcx
     ad9:	48 63 c2             	movslq %edx,%rax
     adc:	48 8d 3c 01          	lea    (%rcx,%rax,1),%rdi
     ae0:	48 89 d9             	mov    %rbx,%rcx
     ae3:	48 2b 8c 24 28 01 00 	sub    0x128(%rsp),%rcx
     aea:	00 
     aeb:	48 89 bc 24 20 01 00 	mov    %rdi,0x120(%rsp)
     af2:	00 
     af3:	4d 8d 64 ff f8       	lea    -0x8(%r15,%rdi,8),%r12
     af8:	8b 7c 24 6c          	mov    0x6c(%rsp),%edi
     afc:	4c 8d 1c 01          	lea    (%rcx,%rax,1),%r11
     b00:	4c 8d 0c 18          	lea    (%rax,%rbx,1),%r9
     b04:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
     b09:	8d 0c 17             	lea    (%rdi,%rdx,1),%ecx
     b0c:	48 8b 7c 24 60       	mov    0x60(%rsp),%rdi
     b11:	48 29 d8             	sub    %rbx,%rax
     b14:	89 8c 24 48 01 00 00 	mov    %ecx,0x148(%rsp)
     b1b:	48 29 df             	sub    %rbx,%rdi
     b1e:	48 89 84 24 00 01 00 	mov    %rax,0x100(%rsp)
     b25:	00 
     b26:	48 89 c3             	mov    %rax,%rbx
     b29:	8d 04 36             	lea    (%rsi,%rsi,1),%eax
     b2c:	89 84 24 b0 00 00 00 	mov    %eax,0xb0(%rsp)
     b33:	b8 08 00 00 00       	mov    $0x8,%eax
     b38:	48 2b 84 24 10 01 00 	sub    0x110(%rsp),%rax
     b3f:	00 
     b40:	48 89 84 24 a0 00 00 	mov    %rax,0xa0(%rsp)
     b47:	00 
     b48:	48 8d 04 fd 08 00 00 	lea    0x8(,%rdi,8),%rax
     b4f:	00 
     b50:	48 89 84 24 98 00 00 	mov    %rax,0x98(%rsp)
     b57:	00 
     b58:	48 8d 04 dd 08 00 00 	lea    0x8(,%rbx,8),%rax
     b5f:	00 
     b60:	4c 89 eb             	mov    %r13,%rbx
     b63:	4d 89 dd             	mov    %r11,%r13
     b66:	48 89 bc 24 08 01 00 	mov    %rdi,0x108(%rsp)
     b6d:	00 
     b6e:	48 89 84 24 90 00 00 	mov    %rax,0x90(%rsp)
     b75:	00 
     b76:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
     b7d:	00 00 00 
     b80:	8b bc 24 48 01 00 00 	mov    0x148(%rsp),%edi
     b87:	8b 8c 24 18 01 00 00 	mov    0x118(%rsp),%ecx
     b8e:	4b 8d 14 cf          	lea    (%r15,%r9,8),%rdx
     b92:	8b b4 24 b0 00 00 00 	mov    0xb0(%rsp),%esi
     b99:	89 f8                	mov    %edi,%eax
     b9b:	29 cf                	sub    %ecx,%edi
     b9d:	29 c8                	sub    %ecx,%eax
     b9f:	01 f0                	add    %esi,%eax
     ba1:	8b b4 24 58 01 00 00 	mov    0x158(%rsp),%esi
     ba8:	89 84 24 e8 00 00 00 	mov    %eax,0xe8(%rsp)
     baf:	85 f6                	test   %esi,%esi
     bb1:	0f 4f c7             	cmovg  %edi,%eax
     bb4:	48 8b bc 24 08 01 00 	mov    0x108(%rsp),%rdi
     bbb:	00 
     bbc:	4c 01 cf             	add    %r9,%rdi
     bbf:	48 98                	cltq   
     bc1:	48 89 bc 24 30 01 00 	mov    %rdi,0x130(%rsp)
     bc8:	00 
     bc9:	48 8b bc 24 00 01 00 	mov    0x100(%rsp),%rdi
     bd0:	00 
     bd1:	48 89 84 24 50 01 00 	mov    %rax,0x150(%rsp)
     bd8:	00 
     bd9:	49 8d 34 39          	lea    (%r9,%rdi,1),%rsi
     bdd:	8b bc 24 fc 00 00 00 	mov    0xfc(%rsp),%edi
     be4:	48 89 b4 24 38 01 00 	mov    %rsi,0x138(%rsp)
     beb:	00 
     bec:	39 bc 24 f0 00 00 00 	cmp    %edi,0xf0(%rsp)
     bf3:	0f 8e 21 02 00 00    	jle    e1a <worker+0xe1a>
     bf9:	83 bc 24 f8 00 00 00 	cmpl   $0x2,0xf8(%rsp)
     c00:	02 
     c01:	49 8b 76 20          	mov    0x20(%r14),%rsi
     c05:	0f 86 8e 03 00 00    	jbe    f99 <worker+0xf99>
     c0b:	4c 8b 94 24 a0 00 00 	mov    0xa0(%rsp),%r10
     c12:	00 
     c13:	48 03 84 24 40 01 00 	add    0x140(%rsp),%rax
     c1a:	00 
     c1b:	49 8d 7c 24 10       	lea    0x10(%r12),%rdi
     c20:	4c 89 bc 24 c0 00 00 	mov    %r15,0xc0(%rsp)
     c27:	00 
     c28:	48 8b 8c 24 20 01 00 	mov    0x120(%rsp),%rcx
     c2f:	00 
     c30:	48 89 bc 24 d0 00 00 	mov    %rdi,0xd0(%rsp)
     c37:	00 
     c38:	4f 8d 1c 22          	lea    (%r10,%r12,1),%r11
     c3c:	48 89 9c 24 b8 00 00 	mov    %rbx,0xb8(%rsp)
     c43:	00 
     c44:	4c 89 9c 24 c8 00 00 	mov    %r11,0xc8(%rsp)
     c4b:	00 
     c4c:	4d 8d 1c c7          	lea    (%r15,%rax,8),%r11
     c50:	48 c1 e1 03          	shl    $0x3,%rcx
     c54:	48 8b 84 24 98 00 00 	mov    0x98(%rsp),%rax
     c5b:	00 
     c5c:	48 8d 3c 0e          	lea    (%rsi,%rcx,1),%rdi
     c60:	4c 8b bc 24 c8 00 00 	mov    0xc8(%rsp),%r15
     c67:	00 
     c68:	48 01 d9             	add    %rbx,%rcx
     c6b:	48 8b 9c 24 d0 00 00 	mov    0xd0(%rsp),%rbx
     c72:	00 
     c73:	4e 8d 14 20          	lea    (%rax,%r12,1),%r10
     c77:	48 8b 84 24 90 00 00 	mov    0x90(%rsp),%rax
     c7e:	00 
     c7f:	48 89 94 24 d0 00 00 	mov    %rdx,0xd0(%rsp)
     c86:	00 
     c87:	48 8b 94 24 d8 00 00 	mov    0xd8(%rsp),%rdx
     c8e:	00 
     c8f:	4e 8d 04 20          	lea    (%rax,%r12,1),%r8
     c93:	31 c0                	xor    %eax,%eax
     c95:	0f 1f 00             	nopl   (%rax)
     c98:	c5 fd 10 04 03       	vmovupd (%rbx,%rax,1),%ymm0
     c9d:	c4 42 7d 19 46 28    	vbroadcastsd 0x28(%r14),%ymm8
     ca3:	c4 c1 7d 58 04 04    	vaddpd (%r12,%rax,1),%ymm0,%ymm0
     ca9:	c4 c1 7d 58 04 07    	vaddpd (%r15,%rax,1),%ymm0,%ymm0
     caf:	c4 c1 7d 58 04 03    	vaddpd (%r11,%rax,1),%ymm0,%ymm0
     cb5:	c4 c1 7d 58 04 02    	vaddpd (%r10,%rax,1),%ymm0,%ymm0
     cbb:	c4 c1 7d 58 04 00    	vaddpd (%r8,%rax,1),%ymm0,%ymm0
     cc1:	c4 e2 bd bc 04 07    	vfnmadd231pd (%rdi,%rax,1),%ymm8,%ymm0
     cc7:	c5 fd 59 c1          	vmulpd %ymm1,%ymm0,%ymm0
     ccb:	c5 fd 11 04 01       	vmovupd %ymm0,(%rcx,%rax,1)
     cd0:	48 83 c0 20          	add    $0x20,%rax
     cd4:	48 39 d0             	cmp    %rdx,%rax
     cd7:	75 bf                	jne    c98 <worker+0xc98>
     cd9:	4c 8b bc 24 c0 00 00 	mov    0xc0(%rsp),%r15
     ce0:	00 
     ce1:	48 8b 9c 24 b8 00 00 	mov    0xb8(%rsp),%rbx
     ce8:	00 
     ce9:	48 8b 94 24 d0 00 00 	mov    0xd0(%rsp),%rdx
     cf0:	00 
     cf1:	8b 84 24 e0 00 00 00 	mov    0xe0(%rsp),%eax
     cf8:	39 84 24 1c 01 00 00 	cmp    %eax,0x11c(%rsp)
     cff:	0f 84 15 01 00 00    	je     e1a <worker+0xe1a>
     d05:	89 c1                	mov    %eax,%ecx
     d07:	8b 84 24 a8 00 00 00 	mov    0xa8(%rsp),%eax
     d0e:	44 8b 9c 24 1c 01 00 	mov    0x11c(%rsp),%r11d
     d15:	00 
     d16:	41 29 cb             	sub    %ecx,%r11d
     d19:	41 83 fb 01          	cmp    $0x1,%r11d
     d1d:	0f 84 89 00 00 00    	je     dac <worker+0xdac>
     d23:	48 8b bc 24 20 01 00 	mov    0x120(%rsp),%rdi
     d2a:	00 
     d2b:	4d 8d 54 0d 00       	lea    0x0(%r13,%rcx,1),%r10
     d30:	4c 03 94 24 40 01 00 	add    0x140(%rsp),%r10
     d37:	00 
     d38:	c4 41 7b 12 46 28    	vmovddup 0x28(%r14),%xmm8
     d3e:	48 01 cf             	add    %rcx,%rdi
     d41:	48 03 8c 24 50 01 00 	add    0x150(%rsp),%rcx
     d48:	00 
     d49:	48 03 8c 24 40 01 00 	add    0x140(%rsp),%rcx
     d50:	00 
     d51:	4c 8d 47 01          	lea    0x1(%rdi),%r8
     d55:	c4 81 79 10 44 c7 f0 	vmovupd -0x10(%r15,%r8,8),%xmm0
     d5c:	c4 81 79 58 04 c7    	vaddpd (%r15,%r8,8),%xmm0,%xmm0
     d62:	c4 81 79 58 04 d7    	vaddpd (%r15,%r10,8),%xmm0,%xmm0
     d68:	c4 c1 79 58 04 cf    	vaddpd (%r15,%rcx,8),%xmm0,%xmm0
     d6e:	48 8b 8c 24 08 01 00 	mov    0x108(%rsp),%rcx
     d75:	00 
     d76:	48 01 f9             	add    %rdi,%rcx
     d79:	48 03 bc 24 00 01 00 	add    0x100(%rsp),%rdi
     d80:	00 
     d81:	c4 c1 79 58 04 cf    	vaddpd (%r15,%rcx,8),%xmm0,%xmm0
     d87:	c4 c1 79 58 04 ff    	vaddpd (%r15,%rdi,8),%xmm0,%xmm0
     d8d:	44 89 d9             	mov    %r11d,%ecx
     d90:	c4 a2 b9 bc 44 c6 f8 	vfnmadd231pd -0x8(%rsi,%r8,8),%xmm8,%xmm0
     d97:	83 e1 fe             	and    $0xfffffffe,%ecx
     d9a:	01 c8                	add    %ecx,%eax
     d9c:	c5 f9 59 c3          	vmulpd %xmm3,%xmm0,%xmm0
     da0:	c4 a1 79 11 44 c3 f8 	vmovupd %xmm0,-0x8(%rbx,%r8,8)
     da7:	41 39 cb             	cmp    %ecx,%r11d
     daa:	74 6e                	je     e1a <worker+0xe1a>
     dac:	48 63 c8             	movslq %eax,%rcx
     daf:	03 84 24 48 01 00 00 	add    0x148(%rsp),%eax
     db6:	c4 41 7b 10 4e 28    	vmovsd 0x28(%r14),%xmm9
     dbc:	c5 fb 10 44 ca f8    	vmovsd -0x8(%rdx,%rcx,8),%xmm0
     dc2:	c5 fb 58 44 ca 08    	vaddsd 0x8(%rdx,%rcx,8),%xmm0,%xmm0
     dc8:	48 98                	cltq   
     dca:	49 8d 54 0d 00       	lea    0x0(%r13,%rcx,1),%rdx
     dcf:	c4 c1 7b 58 04 d7    	vaddsd (%r15,%rdx,8),%xmm0,%xmm0
     dd5:	48 8b 94 24 50 01 00 	mov    0x150(%rsp),%rdx
     ddc:	00 
     ddd:	48 01 ca             	add    %rcx,%rdx
     de0:	c4 c1 7b 58 04 d7    	vaddsd (%r15,%rdx,8),%xmm0,%xmm0
     de6:	48 8b 94 24 30 01 00 	mov    0x130(%rsp),%rdx
     ded:	00 
     dee:	48 01 ca             	add    %rcx,%rdx
     df1:	c4 c1 7b 58 04 d7    	vaddsd (%r15,%rdx,8),%xmm0,%xmm0
     df7:	48 8b 94 24 38 01 00 	mov    0x138(%rsp),%rdx
     dfe:	00 
     dff:	48 01 ca             	add    %rcx,%rdx
     e02:	4c 01 c9             	add    %r9,%rcx
     e05:	c4 c1 7b 58 04 d7    	vaddsd (%r15,%rdx,8),%xmm0,%xmm0
     e0b:	c4 e2 b1 bd 04 c6    	vfnmadd231sd (%rsi,%rax,8),%xmm9,%xmm0
     e11:	c5 fb 59 c2          	vmulsd %xmm2,%xmm0,%xmm0
     e15:	c5 fb 11 04 cb       	vmovsd %xmm0,(%rbx,%rcx,8)
     e1a:	48 8b bc 24 28 01 00 	mov    0x128(%rsp),%rdi
     e21:	00 
     e22:	8b b4 24 e8 00 00 00 	mov    0xe8(%rsp),%esi
     e29:	83 84 24 58 01 00 00 	addl   $0x1,0x158(%rsp)
     e30:	01 
     e31:	4c 03 a4 24 10 01 00 	add    0x110(%rsp),%r12
     e38:	00 
     e39:	48 01 bc 24 20 01 00 	add    %rdi,0x120(%rsp)
     e40:	00 
     e41:	8b 84 24 58 01 00 00 	mov    0x158(%rsp),%eax
     e48:	49 01 fd             	add    %rdi,%r13
     e4b:	49 01 f9             	add    %rdi,%r9
     e4e:	89 b4 24 48 01 00 00 	mov    %esi,0x148(%rsp)
     e55:	39 84 24 ac 00 00 00 	cmp    %eax,0xac(%rsp)
     e5c:	0f 8f 1e fd ff ff    	jg     b80 <worker+0xb80>
     e62:	49 89 dd             	mov    %rbx,%r13
     e65:	8b 5c 24 44          	mov    0x44(%rsp),%ebx
     e69:	48 8b 7c 24 38       	mov    0x38(%rsp),%rdi
     e6e:	83 44 24 7c 01       	addl   $0x1,0x7c(%rsp)
     e73:	8b 44 24 7c          	mov    0x7c(%rsp),%eax
     e77:	01 5c 24 54          	add    %ebx,0x54(%rsp)
     e7b:	01 5c 24 68          	add    %ebx,0x68(%rsp)
     e7f:	48 01 7c 24 70       	add    %rdi,0x70(%rsp)
     e84:	01 5c 24 6c          	add    %ebx,0x6c(%rsp)
     e88:	48 01 7c 24 48       	add    %rdi,0x48(%rsp)
     e8d:	3b 44 24 40          	cmp    0x40(%rsp),%eax
     e91:	0f 85 29 f8 ff ff    	jne    6c0 <worker+0x6c0>
     e97:	4d 89 f9             	mov    %r15,%r9
     e9a:	4d 89 f7             	mov    %r14,%r15
     e9d:	48 83 44 24 20 18    	addq   $0x18,0x20(%rsp)
     ea3:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
     ea8:	48 3b 44 24 10       	cmp    0x10(%rsp),%rax
     ead:	0f 85 00 f7 ff ff    	jne    5b3 <worker+0x5b3>
     eb3:	4c 89 fb             	mov    %r15,%rbx
     eb6:	48 8b 7b 30          	mov    0x30(%rbx),%rdi
     eba:	c5 f8 77             	vzeroupper 
     ebd:	e8 00 00 00 00       	call   ec2 <worker+0xec2>
     ec2:	44 8b 23             	mov    (%rbx),%r12d
     ec5:	45 85 e4             	test   %r12d,%r12d
     ec8:	0f 85 dd 00 00 00    	jne    fab <worker+0xfab>
     ece:	48 8b 53 10          	mov    0x10(%rbx),%rdx
     ed2:	48 8b 43 18          	mov    0x18(%rbx),%rax
     ed6:	48 8b 7b 30          	mov    0x30(%rbx),%rdi
     eda:	48 8b 0a             	mov    (%rdx),%rcx
     edd:	48 8b 30             	mov    (%rax),%rsi
     ee0:	48 89 32             	mov    %rsi,(%rdx)
     ee3:	48 89 08             	mov    %rcx,(%rax)
     ee6:	e8 00 00 00 00       	call   eeb <worker+0xeeb>
     eeb:	83 44 24 30 01       	addl   $0x1,0x30(%rsp)
     ef0:	8b 44 24 30          	mov    0x30(%rsp),%eax
     ef4:	3b 43 08             	cmp    0x8(%rbx),%eax
     ef7:	48 8b 05 00 00 00 00 	mov    0x0(%rip),%rax        # efe <worker+0xefe>
     efe:	c5 f9 28 1d 00 00 00 	vmovapd 0x0(%rip),%xmm3        # f06 <worker+0xf06>
     f05:	00 
     f06:	c5 fd 28 0d 00 00 00 	vmovapd 0x0(%rip),%ymm1        # f0e <worker+0xf0e>
     f0d:	00 
     f0e:	c4 e1 f9 6e d0       	vmovq  %rax,%xmm2
     f13:	48 8b 05 00 00 00 00 	mov    0x0(%rip),%rax        # f1a <worker+0xf1a>
     f1a:	c5 fd 28 3d 00 00 00 	vmovapd 0x0(%rip),%ymm7        # f22 <worker+0xf22>
     f21:	00 
     f22:	c5 fd 28 35 00 00 00 	vmovapd 0x0(%rip),%ymm6        # f2a <worker+0xf2a>
     f29:	00 
     f2a:	c4 e1 f9 6e e8       	vmovq  %rax,%xmm5
     f2f:	48 8b 05 00 00 00 00 	mov    0x0(%rip),%rax        # f36 <worker+0xf36>
     f36:	c4 e1 f9 6e e0       	vmovq  %rax,%xmm4
     f3b:	0f 8c 78 f1 ff ff    	jl     b9 <worker+0xb9>
     f41:	c5 f8 77             	vzeroupper 
     f44:	48 8d 65 d8          	lea    -0x28(%rbp),%rsp
     f48:	31 c0                	xor    %eax,%eax
     f4a:	5b                   	pop    %rbx
     f4b:	41 5c                	pop    %r12
     f4d:	41 5d                	pop    %r13
     f4f:	41 5e                	pop    %r14
     f51:	41 5f                	pop    %r15
     f53:	5d                   	pop    %rbp
     f54:	c3                   	ret    
     f55:	8b 84 24 58 01 00 00 	mov    0x158(%rsp),%eax
     f5c:	89 84 24 30 01 00 00 	mov    %eax,0x130(%rsp)
     f63:	e9 95 f4 ff ff       	jmp    3fd <worker+0x3fd>
     f68:	44 89 b4 24 08 01 00 	mov    %r14d,0x108(%rsp)
     f6f:	00 
     f70:	44 89 fb             	mov    %r15d,%ebx
     f73:	31 c0                	xor    %eax,%eax
     f75:	e9 49 f4 ff ff       	jmp    3c3 <worker+0x3c3>
     f7a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
     f80:	48 63 da             	movslq %edx,%rbx
     f83:	89 bc 24 58 01 00 00 	mov    %edi,0x158(%rsp)
     f8a:	48 89 5c 24 60       	mov    %rbx,0x60(%rsp)
     f8f:	48 89 44 24 58       	mov    %rax,0x58(%rsp)
     f94:	e9 1f fb ff ff       	jmp    ab8 <worker+0xab8>
     f99:	89 f8                	mov    %edi,%eax
     f9b:	31 c9                	xor    %ecx,%ecx
     f9d:	e9 6c fd ff ff       	jmp    d0e <worker+0xd0e>
     fa2:	89 f9                	mov    %edi,%ecx
     fa4:	31 c0                	xor    %eax,%eax
     fa6:	e9 c2 f9 ff ff       	jmp    96d <worker+0x96d>
     fab:	48 8b 7b 30          	mov    0x30(%rbx),%rdi
     faf:	e8 00 00 00 00       	call   fb4 <worker+0xfb4>
     fb4:	83 44 24 30 01       	addl   $0x1,0x30(%rsp)
     fb9:	8b 44 24 30          	mov    0x30(%rsp),%eax
     fbd:	39 43 08             	cmp    %eax,0x8(%rbx)
     fc0:	48 8b 05 00 00 00 00 	mov    0x0(%rip),%rax        # fc7 <worker+0xfc7>
     fc7:	c5 f9 28 1d 00 00 00 	vmovapd 0x0(%rip),%xmm3        # fcf <worker+0xfcf>
     fce:	00 
     fcf:	c5 fd 28 0d 00 00 00 	vmovapd 0x0(%rip),%ymm1        # fd7 <worker+0xfd7>
     fd6:	00 
     fd7:	c4 e1 f9 6e d0       	vmovq  %rax,%xmm2
     fdc:	48 8b 05 00 00 00 00 	mov    0x0(%rip),%rax        # fe3 <worker+0xfe3>
     fe3:	c5 fd 28 3d 00 00 00 	vmovapd 0x0(%rip),%ymm7        # feb <worker+0xfeb>
     fea:	00 
     feb:	c5 fd 28 35 00 00 00 	vmovapd 0x0(%rip),%ymm6        # ff3 <worker+0xff3>
     ff2:	00 
     ff3:	c4 e1 f9 6e e8       	vmovq  %rax,%xmm5
     ff8:	48 8b 05 00 00 00 00 	mov    0x0(%rip),%rax        # fff <worker+0xfff>
     fff:	c4 e1 f9 6e e0       	vmovq  %rax,%xmm4
    1004:	0f 8f af f0 ff ff    	jg     b9 <worker+0xb9>
    100a:	e9 32 ff ff ff       	jmp    f41 <worker+0xf41>
    100f:	4c 8d 3c d1          	lea    (%rcx,%rdx,8),%r15
    1013:	8d 50 ff             	lea    -0x1(%rax),%edx
    1016:	48 89 9c 24 40 01 00 	mov    %rbx,0x140(%rsp)
    101d:	00 
    101e:	89 d0                	mov    %edx,%eax
    1020:	48 8d 71 18          	lea    0x18(%rcx),%rsi
    1024:	89 94 24 d8 00 00 00 	mov    %edx,0xd8(%rsp)
    102b:	44 29 f0             	sub    %r14d,%eax
    102e:	48 89 b4 24 e0 00 00 	mov    %rsi,0xe0(%rsp)
    1035:	00 
    1036:	4c 01 f0             	add    %r14,%rax
    1039:	4c 89 b4 24 38 01 00 	mov    %r14,0x138(%rsp)
    1040:	00 
    1041:	48 8d 04 40          	lea    (%rax,%rax,2),%rax
    1045:	48 8d 04 c6          	lea    (%rsi,%rax,8),%rax
    1049:	48 8b b4 24 10 01 00 	mov    0x110(%rsp),%rsi
    1050:	00 
    1051:	48 89 84 24 50 01 00 	mov    %rax,0x150(%rsp)
    1058:	00 
    1059:	48 8d 46 f8          	lea    -0x8(%rsi),%rax
    105d:	4c 8d 24 37          	lea    (%rdi,%rsi,1),%r12
    1061:	48 89 84 24 48 01 00 	mov    %rax,0x148(%rsp)
    1068:	00 
    1069:	4d 8d 2c 31          	lea    (%r9,%rsi,1),%r13
    106d:	eb 1b                	jmp    108a <worker+0x108a>
    106f:	39 9c 24 18 01 00 00 	cmp    %ebx,0x118(%rsp)
    1076:	7e 1f                	jle    1097 <worker+0x1097>
    1078:	49 83 c7 18          	add    $0x18,%r15
    107c:	4c 39 bc 24 50 01 00 	cmp    %r15,0x150(%rsp)
    1083:	00 
    1084:	0f 84 ed 00 00 00    	je     1177 <worker+0x1177>
    108a:	45 8b 77 10          	mov    0x10(%r15),%r14d
    108e:	41 8b 5f 14          	mov    0x14(%r15),%ebx
    1092:	45 85 f6             	test   %r14d,%r14d
    1095:	7f d8                	jg     106f <worker+0x106f>
    1097:	41 8b 47 04          	mov    0x4(%r15),%eax
    109b:	45 8b 17             	mov    (%r15),%r10d
    109e:	89 84 24 58 01 00 00 	mov    %eax,0x158(%rsp)
    10a5:	41 39 c2             	cmp    %eax,%r10d
    10a8:	7d ce                	jge    1078 <worker+0x1078>
    10aa:	8b 94 24 18 01 00 00 	mov    0x118(%rsp),%edx
    10b1:	45 8b 47 08          	mov    0x8(%r15),%r8d
    10b5:	41 8b 4f 0c          	mov    0xc(%r15),%ecx
    10b9:	89 d0                	mov    %edx,%eax
    10bb:	41 0f af c2          	imul   %r10d,%eax
    10bf:	0f af c2             	imul   %edx,%eax
    10c2:	41 0f af d0          	imul   %r8d,%edx
    10c6:	48 98                	cltq   
    10c8:	48 63 d2             	movslq %edx,%rdx
    10cb:	48 01 d0             	add    %rdx,%rax
    10ce:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
    10d5:	00 
    10d6:	eb 1c                	jmp    10f4 <worker+0x10f4>
    10d8:	39 9c 24 18 01 00 00 	cmp    %ebx,0x118(%rsp)
    10df:	74 6c                	je     114d <worker+0x114d>
    10e1:	41 83 c2 01          	add    $0x1,%r10d
    10e5:	48 03 54 24 18       	add    0x18(%rsp),%rdx
    10ea:	44 3b 94 24 58 01 00 	cmp    0x158(%rsp),%r10d
    10f1:	00 
    10f2:	74 84                	je     1078 <worker+0x1078>
    10f4:	41 39 c8             	cmp    %ecx,%r8d
    10f7:	7d e8                	jge    10e1 <worker+0x10e1>
    10f9:	45 85 f6             	test   %r14d,%r14d
    10fc:	75 da                	jne    10d8 <worker+0x10d8>
    10fe:	48 89 d0             	mov    %rdx,%rax
    1101:	45 89 c3             	mov    %r8d,%r11d
    1104:	39 9c 24 18 01 00 00 	cmp    %ebx,0x118(%rsp)
    110b:	74 19                	je     1126 <worker+0x1126>
    110d:	41 83 c3 01          	add    $0x1,%r11d
    1111:	c5 fb 11 24 07       	vmovsd %xmm4,(%rdi,%rax,1)
    1116:	c4 c1 7b 11 24 01    	vmovsd %xmm4,(%r9,%rax,1)
    111c:	48 01 f0             	add    %rsi,%rax
    111f:	44 39 d9             	cmp    %r11d,%ecx
    1122:	75 e9                	jne    110d <worker+0x110d>
    1124:	eb bb                	jmp    10e1 <worker+0x10e1>
    1126:	41 83 c3 01          	add    $0x1,%r11d
    112a:	c5 fb 11 24 07       	vmovsd %xmm4,(%rdi,%rax,1)
    112f:	c4 c1 7b 11 24 01    	vmovsd %xmm4,(%r9,%rax,1)
    1135:	c4 c1 7b 11 6c 04 f8 	vmovsd %xmm5,-0x8(%r12,%rax,1)
    113c:	c4 c1 7b 11 6c 05 f8 	vmovsd %xmm5,-0x8(%r13,%rax,1)
    1143:	48 01 f0             	add    %rsi,%rax
    1146:	41 39 cb             	cmp    %ecx,%r11d
    1149:	75 db                	jne    1126 <worker+0x1126>
    114b:	eb 94                	jmp    10e1 <worker+0x10e1>
    114d:	48 8b 84 24 48 01 00 	mov    0x148(%rsp),%rax
    1154:	00 
    1155:	45 89 c3             	mov    %r8d,%r11d
    1158:	48 01 d0             	add    %rdx,%rax
    115b:	41 83 c3 01          	add    $0x1,%r11d
    115f:	c5 fb 11 2c 07       	vmovsd %xmm5,(%rdi,%rax,1)
    1164:	c4 c1 7b 11 2c 01    	vmovsd %xmm5,(%r9,%rax,1)
    116a:	48 01 f0             	add    %rsi,%rax
    116d:	44 39 d9             	cmp    %r11d,%ecx
    1170:	75 e9                	jne    115b <worker+0x115b>
    1172:	e9 6a ff ff ff       	jmp    10e1 <worker+0x10e1>
    1177:	48 8b 9c 24 40 01 00 	mov    0x140(%rsp),%rbx
    117e:	00 
    117f:	4c 8b b4 24 38 01 00 	mov    0x138(%rsp),%r14
    1186:	00 
    1187:	e9 e1 f3 ff ff       	jmp    56d <worker+0x56d>
    118c:	8b 17                	mov    (%rdi),%edx
    118e:	48 89 bc 24 58 01 00 	mov    %rdi,0x158(%rsp)
    1195:	00 
    1196:	48 8d 35 00 00 00 00 	lea    0x0(%rip),%rsi        # 119d <worker+0x119d>
    119d:	bf 01 00 00 00       	mov    $0x1,%edi
    11a2:	31 c0                	xor    %eax,%eax
    11a4:	e8 00 00 00 00       	call   11a9 <worker+0x11a9>
    11a9:	4c 8b 94 24 58 01 00 	mov    0x158(%rsp),%r10
    11b0:	00 
    11b1:	45 8b 62 40          	mov    0x40(%r10),%r12d
    11b5:	45 3b 62 44          	cmp    0x44(%r10),%r12d
    11b9:	7d 45                	jge    1200 <worker+0x1200>
    11bb:	49 63 c4             	movslq %r12d,%rax
    11be:	4c 8d 2d 00 00 00 00 	lea    0x0(%rip),%r13        # 11c5 <worker+0x11c5>
    11c5:	4d 89 d6             	mov    %r10,%r14
    11c8:	48 8d 1c 40          	lea    (%rax,%rax,2),%rbx
    11cc:	48 c1 e3 03          	shl    $0x3,%rbx
    11d0:	49 8b 46 38          	mov    0x38(%r14),%rax
    11d4:	4c 89 ee             	mov    %r13,%rsi
    11d7:	bf 01 00 00 00       	mov    $0x1,%edi
    11dc:	41 83 c4 01          	add    $0x1,%r12d
    11e0:	48 01 d8             	add    %rbx,%rax
    11e3:	48 83 c3 18          	add    $0x18,%rbx
    11e7:	8b 48 08             	mov    0x8(%rax),%ecx
    11ea:	8b 50 10             	mov    0x10(%rax),%edx
    11ed:	44 8b 00             	mov    (%rax),%r8d
    11f0:	31 c0                	xor    %eax,%eax
    11f2:	e8 00 00 00 00       	call   11f7 <worker+0x11f7>
    11f7:	45 39 66 44          	cmp    %r12d,0x44(%r14)
    11fb:	7f d3                	jg     11d0 <worker+0x11d0>
    11fd:	4d 89 f2             	mov    %r14,%r10
    1200:	bf 0a 00 00 00       	mov    $0xa,%edi
    1205:	4c 89 94 24 58 01 00 	mov    %r10,0x158(%rsp)
    120c:	00 
    120d:	e8 00 00 00 00       	call   1212 <worker+0x1212>
    1212:	4c 8b 94 24 58 01 00 	mov    0x158(%rsp),%r10
    1219:	00 
    121a:	e9 14 ee ff ff       	jmp    33 <worker+0x33>
    121f:	90                   	nop

0000000000001220 <run_poisson>:
    1220:	f3 0f 1e fa          	endbr64 
    1224:	41 57                	push   %r15
    1226:	4c 63 f9             	movslq %ecx,%r15
    1229:	41 56                	push   %r14
    122b:	45 89 c6             	mov    %r8d,%r14d
    122e:	41 55                	push   %r13
    1230:	41 54                	push   %r12
    1232:	41 89 fc             	mov    %edi,%r12d
    1235:	55                   	push   %rbp
    1236:	44 89 c5             	mov    %r8d,%ebp
    1239:	53                   	push   %rbx
    123a:	4c 89 fb             	mov    %r15,%rbx
    123d:	48 81 ec b8 00 00 00 	sub    $0xb8,%rsp
    1244:	48 89 74 24 50       	mov    %rsi,0x50(%rsp)
    1249:	89 54 24 40          	mov    %edx,0x40(%rsp)
    124d:	44 89 44 24 58       	mov    %r8d,0x58(%rsp)
    1252:	c5 fa 11 44 24 10    	vmovss %xmm0,0x10(%rsp)
    1258:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
    125f:	00 00 
    1261:	48 89 84 24 a8 00 00 	mov    %rax,0xa8(%rsp)
    1268:	00 
    1269:	31 c0                	xor    %eax,%eax
    126b:	48 8d 44 24 60       	lea    0x60(%rsp),%rax
    1270:	4c 89 7c 24 28       	mov    %r15,0x28(%rsp)
    1275:	c4 e1 f9 6e e0       	vmovq  %rax,%xmm4
    127a:	48 8d 44 24 68       	lea    0x68(%rsp),%rax
    127f:	c4 e3 d9 22 e0 01    	vpinsrq $0x1,%rax,%xmm4,%xmm4
    1285:	4a 8d 04 fd 00 00 00 	lea    0x0(,%r15,8),%rax
    128c:	00 
    128d:	48 89 c7             	mov    %rax,%rdi
    1290:	c5 f9 7f 64 24 30    	vmovdqa %xmm4,0x30(%rsp)
    1296:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
    129b:	e8 00 00 00 00       	call   12a0 <run_poisson+0x80>
    12a0:	4b 8d 3c bf          	lea    (%r15,%r15,4),%rdi
    12a4:	48 c1 e7 04          	shl    $0x4,%rdi
    12a8:	48 89 04 24          	mov    %rax,(%rsp)
    12ac:	e8 00 00 00 00       	call   12b1 <run_poisson+0x91>
    12b1:	31 f6                	xor    %esi,%esi
    12b3:	44 89 fa             	mov    %r15d,%edx
    12b6:	48 89 44 24 08       	mov    %rax,0x8(%rsp)
    12bb:	48 8d 84 24 80 00 00 	lea    0x80(%rsp),%rax
    12c2:	00 
    12c3:	48 89 c7             	mov    %rax,%rdi
    12c6:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
    12cb:	e8 00 00 00 00       	call   12d0 <run_poisson+0xb0>
    12d0:	40 84 ed             	test   %bpl,%bpl
    12d3:	c5 f9 6f 64 24 30    	vmovdqa 0x30(%rsp),%xmm4
    12d9:	44 8b 4c 24 40       	mov    0x40(%rsp),%r9d
    12de:	4c 8b 54 24 50       	mov    0x50(%rsp),%r10
    12e3:	0f 85 65 05 00 00    	jne    184e <run_poisson+0x62e>
    12e9:	49 63 c4             	movslq %r12d,%rax
    12ec:	48 8d 7c 24 70       	lea    0x70(%rsp),%rdi
    12f1:	be 40 00 00 00       	mov    $0x40,%esi
    12f6:	44 89 4c 24 5c       	mov    %r9d,0x5c(%rsp)
    12fb:	48 89 c2             	mov    %rax,%rdx
    12fe:	4c 89 54 24 50       	mov    %r10,0x50(%rsp)
    1303:	48 0f af d0          	imul   %rax,%rdx
    1307:	c5 f9 7f 64 24 40    	vmovdqa %xmm4,0x40(%rsp)
    130d:	48 0f af d0          	imul   %rax,%rdx
    1311:	4c 8d 3c d5 00 00 00 	lea    0x0(,%rdx,8),%r15
    1318:	00 
    1319:	4c 89 fa             	mov    %r15,%rdx
    131c:	e8 00 00 00 00       	call   1321 <run_poisson+0x101>
    1321:	85 c0                	test   %eax,%eax
    1323:	74 2b                	je     1350 <run_poisson+0x130>
    1325:	48 8b 0d 00 00 00 00 	mov    0x0(%rip),%rcx        # 132c <run_poisson+0x10c>
    132c:	ba 1c 00 00 00       	mov    $0x1c,%edx
    1331:	be 01 00 00 00       	mov    $0x1,%esi
    1336:	48 8d 3d 00 00 00 00 	lea    0x0(%rip),%rdi        # 133d <run_poisson+0x11d>
    133d:	e8 00 00 00 00       	call   1342 <run_poisson+0x122>
    1342:	bf 01 00 00 00       	mov    $0x1,%edi
    1347:	e8 00 00 00 00       	call   134c <run_poisson+0x12c>
    134c:	0f 1f 40 00          	nopl   0x0(%rax)
    1350:	48 8b 6c 24 70       	mov    0x70(%rsp),%rbp
    1355:	48 8d 7c 24 78       	lea    0x78(%rsp),%rdi
    135a:	4c 89 fa             	mov    %r15,%rdx
    135d:	be 40 00 00 00       	mov    $0x40,%esi
    1362:	48 89 6c 24 60       	mov    %rbp,0x60(%rsp)
    1367:	e8 00 00 00 00       	call   136c <run_poisson+0x14c>
    136c:	41 89 c5             	mov    %eax,%r13d
    136f:	85 c0                	test   %eax,%eax
    1371:	0f 85 c4 05 00 00    	jne    193b <run_poisson+0x71b>
    1377:	4c 8b 44 24 78       	mov    0x78(%rsp),%r8
    137c:	31 f6                	xor    %esi,%esi
    137e:	4c 89 fa             	mov    %r15,%rdx
    1381:	48 89 ef             	mov    %rbp,%rdi
    1384:	4c 89 44 24 68       	mov    %r8,0x68(%rsp)
    1389:	4c 89 44 24 30       	mov    %r8,0x30(%rsp)
    138e:	e8 00 00 00 00       	call   1393 <run_poisson+0x173>
    1393:	48 8b 7c 24 30       	mov    0x30(%rsp),%rdi
    1398:	31 f6                	xor    %esi,%esi
    139a:	4c 89 fa             	mov    %r15,%rdx
    139d:	e8 00 00 00 00       	call   13a2 <run_poisson+0x182>
    13a2:	c5 fa 10 7c 24 10    	vmovss 0x10(%rsp),%xmm7
    13a8:	c5 f9 6f 64 24 40    	vmovdqa 0x40(%rsp),%xmm4
    13ae:	41 83 fc 2f          	cmp    $0x2f,%r12d
    13b2:	4c 8b 54 24 50       	mov    0x50(%rsp),%r10
    13b7:	44 8b 4c 24 5c       	mov    0x5c(%rsp),%r9d
    13bc:	c5 c2 59 df          	vmulss %xmm7,%xmm7,%xmm3
    13c0:	c5 f9 7f 64 24 30    	vmovdqa %xmm4,0x30(%rsp)
    13c6:	44 89 4c 24 50       	mov    %r9d,0x50(%rsp)
    13cb:	4c 89 54 24 40       	mov    %r10,0x40(%rsp)
    13d0:	c5 e2 5a db          	vcvtss2sd %xmm3,%xmm3,%xmm3
    13d4:	c5 fb 11 5c 24 10    	vmovsd %xmm3,0x10(%rsp)
    13da:	0f 8e 10 02 00 00    	jle    15f0 <run_poisson+0x3d0>
    13e0:	ba ab aa aa aa       	mov    $0xaaaaaaab,%edx
    13e5:	41 8d 44 24 2f       	lea    0x2f(%r12),%eax
    13ea:	48 0f af c2          	imul   %rdx,%rax
    13ee:	48 c1 e8 25          	shr    $0x25,%rax
    13f2:	89 c2                	mov    %eax,%edx
    13f4:	0f af d0             	imul   %eax,%edx
    13f7:	0f af c2             	imul   %edx,%eax
    13fa:	48 98                	cltq   
    13fc:	48 8d 3c 40          	lea    (%rax,%rax,2),%rdi
    1400:	48 c1 e7 03          	shl    $0x3,%rdi
    1404:	e8 00 00 00 00       	call   1409 <run_poisson+0x1e9>
    1409:	c5 fb 10 5c 24 10    	vmovsd 0x10(%rsp),%xmm3
    140f:	c5 f9 6f 64 24 30    	vmovdqa 0x30(%rsp),%xmm4
    1415:	be 30 00 00 00       	mov    $0x30,%esi
    141a:	4c 8b 54 24 40       	mov    0x40(%rsp),%r10
    141f:	44 8b 4c 24 50       	mov    0x50(%rsp),%r9d
    1424:	48 89 c5             	mov    %rax,%rbp
    1427:	45 31 c0             	xor    %r8d,%r8d
    142a:	45 31 ff             	xor    %r15d,%r15d
    142d:	0f 1f 00             	nopl   (%rax)
    1430:	c4 c1 79 6e d0       	vmovd  %r8d,%xmm2
    1435:	41 01 f0             	add    %esi,%r8d
    1438:	44 89 e0             	mov    %r12d,%eax
    143b:	45 39 e0             	cmp    %r12d,%r8d
    143e:	41 0f 4e c0          	cmovle %r8d,%eax
    1442:	31 c9                	xor    %ecx,%ecx
    1444:	c4 e3 69 22 d0 01    	vpinsrd $0x1,%eax,%xmm2,%xmm2
    144a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
    1450:	c5 f9 6e c9          	vmovd  %ecx,%xmm1
    1454:	01 f1                	add    %esi,%ecx
    1456:	44 89 e0             	mov    %r12d,%eax
    1459:	44 39 e1             	cmp    %r12d,%ecx
    145c:	0f 4e c1             	cmovle %ecx,%eax
    145f:	c4 e3 71 22 c8 01    	vpinsrd $0x1,%eax,%xmm1,%xmm1
    1465:	49 63 c7             	movslq %r15d,%rax
    1468:	48 8d 04 40          	lea    (%rax,%rax,2),%rax
    146c:	c5 e9 6c c9          	vpunpcklqdq %xmm1,%xmm2,%xmm1
    1470:	48 8d 54 c5 00       	lea    0x0(%rbp,%rax,8),%rdx
    1475:	31 c0                	xor    %eax,%eax
    1477:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
    147e:	00 00 
    1480:	c5 f9 6e c0          	vmovd  %eax,%xmm0
    1484:	01 f0                	add    %esi,%eax
    1486:	41 83 c7 01          	add    $0x1,%r15d
    148a:	44 89 e7             	mov    %r12d,%edi
    148d:	44 39 e0             	cmp    %r12d,%eax
    1490:	c5 fa 7f 0a          	vmovdqu %xmm1,(%rdx)
    1494:	0f 4e f8             	cmovle %eax,%edi
    1497:	48 83 c2 18          	add    $0x18,%rdx
    149b:	c4 e3 79 22 c7 01    	vpinsrd $0x1,%edi,%xmm0,%xmm0
    14a1:	c5 f9 d6 42 f8       	vmovq  %xmm0,-0x8(%rdx)
    14a6:	44 39 e0             	cmp    %r12d,%eax
    14a9:	7c d5                	jl     1480 <run_poisson+0x260>
    14ab:	44 39 e1             	cmp    %r12d,%ecx
    14ae:	7c a0                	jl     1450 <run_poisson+0x230>
    14b0:	45 39 e0             	cmp    %r12d,%r8d
    14b3:	0f 8c 77 ff ff ff    	jl     1430 <run_poisson+0x210>
    14b9:	48 8b 44 24 08       	mov    0x8(%rsp),%rax
    14be:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
    14c3:	31 d2                	xor    %edx,%edx
    14c5:	85 db                	test   %ebx,%ebx
    14c7:	7e 4b                	jle    1514 <run_poisson+0x2f4>
    14c9:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
    14d0:	c5 f9 6e ea          	vmovd  %edx,%xmm5
    14d4:	83 c2 01             	add    $0x1,%edx
    14d7:	44 89 48 08          	mov    %r9d,0x8(%rax)
    14db:	48 83 c0 50          	add    $0x50,%rax
    14df:	c4 c3 51 22 c4 01    	vpinsrd $0x1,%r12d,%xmm5,%xmm0
    14e5:	c5 fa 7f 60 c0       	vmovdqu %xmm4,-0x40(%rax)
    14ea:	c5 f9 d6 40 b0       	vmovq  %xmm0,-0x50(%rax)
    14ef:	4c 89 50 d0          	mov    %r10,-0x30(%rax)
    14f3:	c5 fb 11 58 d8       	vmovsd %xmm3,-0x28(%rax)
    14f8:	48 89 48 e0          	mov    %rcx,-0x20(%rax)
    14fc:	48 c7 40 e8 00 00 00 	movq   $0x0,-0x18(%rax)
    1503:	00 
    1504:	48 c7 40 f0 00 00 00 	movq   $0x0,-0x10(%rax)
    150b:	00 
    150c:	44 88 70 f8          	mov    %r14b,-0x8(%rax)
    1510:	39 d3                	cmp    %edx,%ebx
    1512:	75 bc                	jne    14d0 <run_poisson+0x2b0>
    1514:	48 8b 7c 24 28       	mov    0x28(%rsp),%rdi
    1519:	be 04 00 00 00       	mov    $0x4,%esi
    151e:	e8 00 00 00 00       	call   1523 <run_poisson+0x303>
    1523:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
    1528:	48 85 c0             	test   %rax,%rax
    152b:	0f 84 95 00 00 00    	je     15c6 <run_poisson+0x3a6>
    1531:	31 c9                	xor    %ecx,%ecx
    1533:	48 89 c6             	mov    %rax,%rsi
    1536:	45 85 ff             	test   %r15d,%r15d
    1539:	74 19                	je     1554 <run_poisson+0x334>
    153b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
    1540:	89 c8                	mov    %ecx,%eax
    1542:	83 c1 01             	add    $0x1,%ecx
    1545:	99                   	cltd   
    1546:	f7 fb                	idiv   %ebx
    1548:	48 63 c2             	movslq %edx,%rax
    154b:	83 04 86 01          	addl   $0x1,(%rsi,%rax,4)
    154f:	44 39 f9             	cmp    %r15d,%ecx
    1552:	75 ec                	jne    1540 <run_poisson+0x320>
    1554:	48 8b 7c 24 18       	mov    0x18(%rsp),%rdi
    1559:	e8 00 00 00 00       	call   155e <run_poisson+0x33e>
    155e:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
    1563:	48 85 c0             	test   %rax,%rax
    1566:	74 5e                	je     15c6 <run_poisson+0x3a6>
    1568:	85 db                	test   %ebx,%ebx
    156a:	0f 8e d1 00 00 00    	jle    1641 <run_poisson+0x421>
    1570:	48 8b 4c 24 10       	mov    0x10(%rsp),%rcx
    1575:	48 89 c2             	mov    %rax,%rdx
    1578:	8d 43 ff             	lea    -0x1(%rbx),%eax
    157b:	89 5c 24 30          	mov    %ebx,0x30(%rsp)
    157f:	4c 8d 64 81 04       	lea    0x4(%rcx,%rax,4),%r12
    1584:	49 89 ce             	mov    %rcx,%r14
    1587:	4c 89 e3             	mov    %r12,%rbx
    158a:	49 89 d4             	mov    %rdx,%r12
    158d:	eb 1a                	jmp    15a9 <run_poisson+0x389>
    158f:	90                   	nop
    1590:	49 c7 04 24 00 00 00 	movq   $0x0,(%r12)
    1597:	00 
    1598:	49 83 c6 04          	add    $0x4,%r14
    159c:	49 83 c4 08          	add    $0x8,%r12
    15a0:	4c 39 f3             	cmp    %r14,%rbx
    15a3:	0f 84 94 00 00 00    	je     163d <run_poisson+0x41d>
    15a9:	49 63 06             	movslq (%r14),%rax
    15ac:	85 c0                	test   %eax,%eax
    15ae:	7e e0                	jle    1590 <run_poisson+0x370>
    15b0:	48 8d 3c 40          	lea    (%rax,%rax,2),%rdi
    15b4:	48 c1 e7 03          	shl    $0x3,%rdi
    15b8:	e8 00 00 00 00       	call   15bd <run_poisson+0x39d>
    15bd:	49 89 04 24          	mov    %rax,(%r12)
    15c1:	48 85 c0             	test   %rax,%rax
    15c4:	75 d2                	jne    1598 <run_poisson+0x378>
    15c6:	48 8b 0d 00 00 00 00 	mov    0x0(%rip),%rcx        # 15cd <run_poisson+0x3ad>
    15cd:	ba 0d 00 00 00       	mov    $0xd,%edx
    15d2:	be 01 00 00 00       	mov    $0x1,%esi
    15d7:	48 8d 3d 00 00 00 00 	lea    0x0(%rip),%rdi        # 15de <run_poisson+0x3be>
    15de:	e8 00 00 00 00       	call   15e3 <run_poisson+0x3c3>
    15e3:	bf 01 00 00 00       	mov    $0x1,%edi
    15e8:	e8 00 00 00 00       	call   15ed <run_poisson+0x3cd>
    15ed:	0f 1f 00             	nopl   (%rax)
    15f0:	43 8d 44 24 ff       	lea    -0x1(%r12,%r12,1),%eax
    15f5:	45 31 ff             	xor    %r15d,%r15d
    15f8:	99                   	cltd   
    15f9:	41 f7 fc             	idiv   %r12d
    15fc:	89 c2                	mov    %eax,%edx
    15fe:	0f af d0             	imul   %eax,%edx
    1601:	0f af c2             	imul   %edx,%eax
    1604:	48 98                	cltq   
    1606:	48 8d 3c 40          	lea    (%rax,%rax,2),%rdi
    160a:	48 c1 e7 03          	shl    $0x3,%rdi
    160e:	e8 00 00 00 00       	call   1613 <run_poisson+0x3f3>
    1613:	45 85 e4             	test   %r12d,%r12d
    1616:	c5 fb 10 5c 24 10    	vmovsd 0x10(%rsp),%xmm3
    161c:	c5 f9 6f 64 24 30    	vmovdqa 0x30(%rsp),%xmm4
    1622:	4c 8b 54 24 40       	mov    0x40(%rsp),%r10
    1627:	44 8b 4c 24 50       	mov    0x50(%rsp),%r9d
    162c:	48 89 c5             	mov    %rax,%rbp
    162f:	0f 8e 84 fe ff ff    	jle    14b9 <run_poisson+0x299>
    1635:	44 89 e6             	mov    %r12d,%esi
    1638:	e9 ea fd ff ff       	jmp    1427 <run_poisson+0x207>
    163d:	8b 5c 24 30          	mov    0x30(%rsp),%ebx
    1641:	48 8b 7c 24 28       	mov    0x28(%rsp),%rdi
    1646:	be 04 00 00 00       	mov    $0x4,%esi
    164b:	e8 00 00 00 00       	call   1650 <run_poisson+0x430>
    1650:	48 89 c7             	mov    %rax,%rdi
    1653:	48 85 c0             	test   %rax,%rax
    1656:	0f 84 6a ff ff ff    	je     15c6 <run_poisson+0x3a6>
    165c:	4c 8b 44 24 18       	mov    0x18(%rsp),%r8
    1661:	48 89 ee             	mov    %rbp,%rsi
    1664:	31 c9                	xor    %ecx,%ecx
    1666:	45 85 ff             	test   %r15d,%r15d
    1669:	74 43                	je     16ae <run_poisson+0x48e>
    166b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
    1670:	89 c8                	mov    %ecx,%eax
    1672:	c5 fa 6f 36          	vmovdqu (%rsi),%xmm6
    1676:	83 c1 01             	add    $0x1,%ecx
    1679:	48 83 c6 18          	add    $0x18,%rsi
    167d:	99                   	cltd   
    167e:	f7 fb                	idiv   %ebx
    1680:	48 63 d2             	movslq %edx,%rdx
    1683:	4c 8d 0c 97          	lea    (%rdi,%rdx,4),%r9
    1687:	49 63 01             	movslq (%r9),%rax
    168a:	44 8d 50 01          	lea    0x1(%rax),%r10d
    168e:	48 8d 04 40          	lea    (%rax,%rax,2),%rax
    1692:	45 89 11             	mov    %r10d,(%r9)
    1695:	4d 8b 0c d0          	mov    (%r8,%rdx,8),%r9
    1699:	48 8b 56 f8          	mov    -0x8(%rsi),%rdx
    169d:	49 8d 04 c1          	lea    (%r9,%rax,8),%rax
    16a1:	48 89 50 10          	mov    %rdx,0x10(%rax)
    16a5:	c5 fa 7f 30          	vmovdqu %xmm6,(%rax)
    16a9:	44 39 f9             	cmp    %r15d,%ecx
    16ac:	75 c2                	jne    1670 <run_poisson+0x450>
    16ae:	48 8b 4c 24 08       	mov    0x8(%rsp),%rcx
    16b3:	44 89 f8             	mov    %r15d,%eax
    16b6:	31 f6                	xor    %esi,%esi
    16b8:	99                   	cltd   
    16b9:	4c 8d 41 38          	lea    0x38(%rcx),%r8
    16bd:	31 c9                	xor    %ecx,%ecx
    16bf:	f7 fb                	idiv   %ebx
    16c1:	85 db                	test   %ebx,%ebx
    16c3:	0f 8e 1e 02 00 00    	jle    18e7 <run_poisson+0x6c7>
    16c9:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
    16d0:	45 31 c9             	xor    %r9d,%r9d
    16d3:	39 f2                	cmp    %esi,%edx
    16d5:	c5 f9 6e c1          	vmovd  %ecx,%xmm0
    16d9:	49 89 28             	mov    %rbp,(%r8)
    16dc:	41 0f 9f c1          	setg   %r9b
    16e0:	83 c6 01             	add    $0x1,%esi
    16e3:	49 83 c0 50          	add    $0x50,%r8
    16e7:	41 01 c1             	add    %eax,%r9d
    16ea:	44 01 c9             	add    %r9d,%ecx
    16ed:	c4 e3 79 22 c1 01    	vpinsrd $0x1,%ecx,%xmm0,%xmm0
    16f3:	c4 c1 79 d6 40 b8    	vmovq  %xmm0,-0x48(%r8)
    16f9:	39 f3                	cmp    %esi,%ebx
    16fb:	75 d3                	jne    16d0 <run_poisson+0x4b0>
    16fd:	e8 00 00 00 00       	call   1702 <run_poisson+0x4e2>
    1702:	80 7c 24 58 00       	cmpb   $0x0,0x58(%rsp)
    1707:	74 46                	je     174f <run_poisson+0x52f>
    1709:	45 31 e4             	xor    %r12d,%r12d
    170c:	48 89 6c 24 28       	mov    %rbp,0x28(%rsp)
    1711:	44 8d 7b ff          	lea    -0x1(%rbx),%r15d
    1715:	4c 8d 35 00 00 00 00 	lea    0x0(%rip),%r14        # 171c <run_poisson+0x4fc>
    171c:	4c 89 e5             	mov    %r12,%rbp
    171f:	41 89 dc             	mov    %ebx,%r12d
    1722:	48 8b 5c 24 10       	mov    0x10(%rsp),%rbx
    1727:	8b 0c ab             	mov    (%rbx,%rbp,4),%ecx
    172a:	89 ea                	mov    %ebp,%edx
    172c:	4c 89 f6             	mov    %r14,%rsi
    172f:	bf 01 00 00 00       	mov    $0x1,%edi
    1734:	31 c0                	xor    %eax,%eax
    1736:	e8 00 00 00 00       	call   173b <run_poisson+0x51b>
    173b:	48 89 e8             	mov    %rbp,%rax
    173e:	48 83 c5 01          	add    $0x1,%rbp
    1742:	4c 39 f8             	cmp    %r15,%rax
    1745:	75 e0                	jne    1727 <run_poisson+0x507>
    1747:	48 8b 6c 24 28       	mov    0x28(%rsp),%rbp
    174c:	44 89 e3             	mov    %r12d,%ebx
    174f:	4c 8b 3c 24          	mov    (%rsp),%r15
    1753:	4c 8b 64 24 08       	mov    0x8(%rsp),%r12
    1758:	4c 8d 35 00 00 00 00 	lea    0x0(%rip),%r14        # 175f <run_poisson+0x53f>
    175f:	4c 89 7c 24 28       	mov    %r15,0x28(%rsp)
    1764:	0f 1f 40 00          	nopl   0x0(%rax)
    1768:	31 f6                	xor    %esi,%esi
    176a:	4c 89 e1             	mov    %r12,%rcx
    176d:	4c 89 f2             	mov    %r14,%rdx
    1770:	4c 89 ff             	mov    %r15,%rdi
    1773:	e8 00 00 00 00       	call   1778 <run_poisson+0x558>
    1778:	85 c0                	test   %eax,%eax
    177a:	0f 85 f0 01 00 00    	jne    1970 <run_poisson+0x750>
    1780:	41 83 c5 01          	add    $0x1,%r13d
    1784:	49 83 c7 08          	add    $0x8,%r15
    1788:	49 83 c4 50          	add    $0x50,%r12
    178c:	44 39 eb             	cmp    %r13d,%ebx
    178f:	7f d7                	jg     1768 <run_poisson+0x548>
    1791:	4c 8b 24 24          	mov    (%rsp),%r12
    1795:	45 31 f6             	xor    %r14d,%r14d
    1798:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
    179f:	00 
    17a0:	4b 8b 3c f4          	mov    (%r12,%r14,8),%rdi
    17a4:	31 f6                	xor    %esi,%esi
    17a6:	49 83 c6 01          	add    $0x1,%r14
    17aa:	e8 00 00 00 00       	call   17af <run_poisson+0x58f>
    17af:	44 39 f3             	cmp    %r14d,%ebx
    17b2:	7f ec                	jg     17a0 <run_poisson+0x580>
    17b4:	4c 8b 64 24 18       	mov    0x18(%rsp),%r12
    17b9:	45 31 f6             	xor    %r14d,%r14d
    17bc:	0f 1f 40 00          	nopl   0x0(%rax)
    17c0:	4b 8b 3c f4          	mov    (%r12,%r14,8),%rdi
    17c4:	49 83 c6 01          	add    $0x1,%r14
    17c8:	e8 00 00 00 00       	call   17cd <run_poisson+0x5ad>
    17cd:	44 39 f3             	cmp    %r14d,%ebx
    17d0:	7f ee                	jg     17c0 <run_poisson+0x5a0>
    17d2:	48 8b 7c 24 18       	mov    0x18(%rsp),%rdi
    17d7:	e8 00 00 00 00       	call   17dc <run_poisson+0x5bc>
    17dc:	48 8b 7c 24 10       	mov    0x10(%rsp),%rdi
    17e1:	e8 00 00 00 00       	call   17e6 <run_poisson+0x5c6>
    17e6:	48 89 ef             	mov    %rbp,%rdi
    17e9:	e8 00 00 00 00       	call   17ee <run_poisson+0x5ce>
    17ee:	48 8b 7c 24 20       	mov    0x20(%rsp),%rdi
    17f3:	e8 00 00 00 00       	call   17f8 <run_poisson+0x5d8>
    17f8:	48 8b 3c 24          	mov    (%rsp),%rdi
    17fc:	e8 00 00 00 00       	call   1801 <run_poisson+0x5e1>
    1801:	48 8b 7c 24 08       	mov    0x8(%rsp),%rdi
    1806:	e8 00 00 00 00       	call   180b <run_poisson+0x5eb>
    180b:	48 8b 7c 24 68       	mov    0x68(%rsp),%rdi
    1810:	e8 00 00 00 00       	call   1815 <run_poisson+0x5f5>
    1815:	80 7c 24 58 00       	cmpb   $0x0,0x58(%rsp)
    181a:	0f 85 b6 00 00 00    	jne    18d6 <run_poisson+0x6b6>
    1820:	48 8b 44 24 60       	mov    0x60(%rsp),%rax
    1825:	48 8b 94 24 a8 00 00 	mov    0xa8(%rsp),%rdx
    182c:	00 
    182d:	64 48 2b 14 25 28 00 	sub    %fs:0x28,%rdx
    1834:	00 00 
    1836:	0f 85 2e 01 00 00    	jne    196a <run_poisson+0x74a>
    183c:	48 81 c4 b8 00 00 00 	add    $0xb8,%rsp
    1843:	5b                   	pop    %rbx
    1844:	5d                   	pop    %rbp
    1845:	41 5c                	pop    %r12
    1847:	41 5d                	pop    %r13
    1849:	41 5e                	pop    %r14
    184b:	41 5f                	pop    %r15
    184d:	c3                   	ret    
    184e:	44 89 c9             	mov    %r9d,%ecx
    1851:	45 89 f8             	mov    %r15d,%r8d
    1854:	44 89 e2             	mov    %r12d,%edx
    1857:	bf 01 00 00 00       	mov    $0x1,%edi
    185c:	b8 01 00 00 00       	mov    $0x1,%eax
    1861:	48 8d 35 00 00 00 00 	lea    0x0(%rip),%rsi        # 1868 <run_poisson+0x648>
    1868:	44 89 4c 24 30       	mov    %r9d,0x30(%rsp)
    186d:	c5 fa 5a 44 24 10    	vcvtss2sd 0x10(%rsp),%xmm0,%xmm0
    1873:	c5 f9 7f 64 24 40    	vmovdqa %xmm4,0x40(%rsp)
    1879:	e8 00 00 00 00       	call   187e <run_poisson+0x65e>
    187e:	4c 8b 54 24 50       	mov    0x50(%rsp),%r10
    1883:	c5 f9 6f 64 24 40    	vmovdqa 0x40(%rsp),%xmm4
    1889:	44 8b 4c 24 30       	mov    0x30(%rsp),%r9d
    188e:	e9 56 fa ff ff       	jmp    12e9 <run_poisson+0xc9>
    1893:	48 8b 7c 24 18       	mov    0x18(%rsp),%rdi
    1898:	e8 00 00 00 00       	call   189d <run_poisson+0x67d>
    189d:	48 8b 7c 24 10       	mov    0x10(%rsp),%rdi
    18a2:	e8 00 00 00 00       	call   18a7 <run_poisson+0x687>
    18a7:	48 89 ef             	mov    %rbp,%rdi
    18aa:	e8 00 00 00 00       	call   18af <run_poisson+0x68f>
    18af:	48 8b 7c 24 20       	mov    0x20(%rsp),%rdi
    18b4:	e8 00 00 00 00       	call   18b9 <run_poisson+0x699>
    18b9:	48 8b 3c 24          	mov    (%rsp),%rdi
    18bd:	e8 00 00 00 00       	call   18c2 <run_poisson+0x6a2>
    18c2:	48 8b 7c 24 08       	mov    0x8(%rsp),%rdi
    18c7:	e8 00 00 00 00       	call   18cc <run_poisson+0x6ac>
    18cc:	48 8b 7c 24 68       	mov    0x68(%rsp),%rdi
    18d1:	e8 00 00 00 00       	call   18d6 <run_poisson+0x6b6>
    18d6:	48 8d 3d 00 00 00 00 	lea    0x0(%rip),%rdi        # 18dd <run_poisson+0x6bd>
    18dd:	e8 00 00 00 00       	call   18e2 <run_poisson+0x6c2>
    18e2:	e9 39 ff ff ff       	jmp    1820 <run_poisson+0x600>
    18e7:	e8 00 00 00 00       	call   18ec <run_poisson+0x6cc>
    18ec:	80 7c 24 58 00       	cmpb   $0x0,0x58(%rsp)
    18f1:	75 a0                	jne    1893 <run_poisson+0x673>
    18f3:	48 8b 7c 24 18       	mov    0x18(%rsp),%rdi
    18f8:	e8 00 00 00 00       	call   18fd <run_poisson+0x6dd>
    18fd:	48 8b 7c 24 10       	mov    0x10(%rsp),%rdi
    1902:	e8 00 00 00 00       	call   1907 <run_poisson+0x6e7>
    1907:	48 89 ef             	mov    %rbp,%rdi
    190a:	e8 00 00 00 00       	call   190f <run_poisson+0x6ef>
    190f:	48 8b 7c 24 20       	mov    0x20(%rsp),%rdi
    1914:	e8 00 00 00 00       	call   1919 <run_poisson+0x6f9>
    1919:	48 8b 3c 24          	mov    (%rsp),%rdi
    191d:	e8 00 00 00 00       	call   1922 <run_poisson+0x702>
    1922:	48 8b 7c 24 08       	mov    0x8(%rsp),%rdi
    1927:	e8 00 00 00 00       	call   192c <run_poisson+0x70c>
    192c:	48 8b 7c 24 68       	mov    0x68(%rsp),%rdi
    1931:	e8 00 00 00 00       	call   1936 <run_poisson+0x716>
    1936:	e9 e5 fe ff ff       	jmp    1820 <run_poisson+0x600>
    193b:	48 89 ef             	mov    %rbp,%rdi
    193e:	e8 00 00 00 00       	call   1943 <run_poisson+0x723>
    1943:	ba 1c 00 00 00       	mov    $0x1c,%edx
    1948:	be 01 00 00 00       	mov    $0x1,%esi
    194d:	48 8b 0d 00 00 00 00 	mov    0x0(%rip),%rcx        # 1954 <run_poisson+0x734>
    1954:	48 8d 3d 00 00 00 00 	lea    0x0(%rip),%rdi        # 195b <run_poisson+0x73b>
    195b:	e8 00 00 00 00       	call   1960 <run_poisson+0x740>
    1960:	bf 01 00 00 00       	mov    $0x1,%edi
    1965:	e8 00 00 00 00       	call   196a <run_poisson+0x74a>
    196a:	e8 00 00 00 00       	call   196f <run_poisson+0x74f>
    196f:	90                   	nop
    1970:	48 8b 3d 00 00 00 00 	mov    0x0(%rip),%rdi        # 1977 <run_poisson+0x757>
    1977:	31 c0                	xor    %eax,%eax
    1979:	44 89 e9             	mov    %r13d,%ecx
    197c:	48 8d 15 00 00 00 00 	lea    0x0(%rip),%rdx        # 1983 <run_poisson+0x763>
    1983:	be 01 00 00 00       	mov    $0x1,%esi
    1988:	e8 00 00 00 00       	call   198d <run_poisson+0x76d>
    198d:	45 85 ed             	test   %r13d,%r13d
    1990:	74 26                	je     19b8 <run_poisson+0x798>
    1992:	48 8b 1c 24          	mov    (%rsp),%rbx
    1996:	41 8d 45 ff          	lea    -0x1(%r13),%eax
    199a:	48 8b 6c 24 28       	mov    0x28(%rsp),%rbp
    199f:	48 8d 5c c3 08       	lea    0x8(%rbx,%rax,8),%rbx
    19a4:	48 8b 7d 00          	mov    0x0(%rbp),%rdi
    19a8:	31 f6                	xor    %esi,%esi
    19aa:	48 83 c5 08          	add    $0x8,%rbp
    19ae:	e8 00 00 00 00       	call   19b3 <run_poisson+0x793>
    19b3:	48 39 dd             	cmp    %rbx,%rbp
    19b6:	75 ec                	jne    19a4 <run_poisson+0x784>
    19b8:	48 8b 7c 24 20       	mov    0x20(%rsp),%rdi
    19bd:	e8 00 00 00 00       	call   19c2 <run_poisson+0x7a2>
    19c2:	48 8b 3c 24          	mov    (%rsp),%rdi
    19c6:	e8 00 00 00 00       	call   19cb <run_poisson+0x7ab>
    19cb:	48 8b 7c 24 08       	mov    0x8(%rsp),%rdi
    19d0:	e8 00 00 00 00       	call   19d5 <run_poisson+0x7b5>
    19d5:	48 8b 7c 24 60       	mov    0x60(%rsp),%rdi
    19da:	e8 00 00 00 00       	call   19df <run_poisson+0x7bf>
    19df:	48 8b 7c 24 68       	mov    0x68(%rsp),%rdi
    19e4:	e8 00 00 00 00       	call   19e9 <run_poisson+0x7c9>
    19e9:	bf 01 00 00 00       	mov    $0x1,%edi
    19ee:	e8 00 00 00 00       	call   19f3 <run_poisson+0x7d3>
