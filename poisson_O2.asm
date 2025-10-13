
poisson_O2.o:     file format elf64-x86-64


Disassembly of section .text:

0000000000000000 <worker>:
   0:	f3 0f 1e fa          	endbr64 
   4:	41 57                	push   %r15
   6:	49 89 ff             	mov    %rdi,%r15
   9:	41 56                	push   %r14
   b:	41 55                	push   %r13
   d:	41 54                	push   %r12
   f:	55                   	push   %rbp
  10:	53                   	push   %rbx
  11:	48 83 ec 78          	sub    $0x78,%rsp
  15:	8b 47 04             	mov    0x4(%rdi),%eax
  18:	80 7f 48 00          	cmpb   $0x0,0x48(%rdi)
  1c:	89 44 24 04          	mov    %eax,0x4(%rsp)
  20:	0f 85 e0 03 00 00    	jne    406 <worker+0x406>
  26:	41 8b 57 08          	mov    0x8(%r15),%edx
  2a:	85 d2                	test   %edx,%edx
  2c:	0f 8e c3 03 00 00    	jle    3f5 <worker+0x3f5>
  32:	8b 5c 24 04          	mov    0x4(%rsp),%ebx
  36:	c7 44 24 64 00 00 00 	movl   $0x0,0x64(%rsp)
  3d:	00 
  3e:	4d 89 fd             	mov    %r15,%r13
  41:	c5 fb 10 15 00 00 00 	vmovsd 0x0(%rip),%xmm2        # 49 <worker+0x49>
  48:	00 
  49:	89 d8                	mov    %ebx,%eax
  4b:	0f af c3             	imul   %ebx,%eax
  4e:	89 44 24 48          	mov    %eax,0x48(%rsp)
  52:	48 98                	cltq   
  54:	48 c1 e0 03          	shl    $0x3,%rax
  58:	48 89 44 24 38       	mov    %rax,0x38(%rsp)
  5d:	48 63 c3             	movslq %ebx,%rax
  60:	4c 8d 34 c5 00 00 00 	lea    0x0(,%rax,8),%r14
  67:	00 
  68:	8d 04 1b             	lea    (%rbx,%rbx,1),%eax
  6b:	89 44 24 60          	mov    %eax,0x60(%rsp)
  6f:	49 8b 45 10          	mov    0x10(%r13),%rax
  73:	41 8b 75 40          	mov    0x40(%r13),%esi
  77:	4c 8b 38             	mov    (%rax),%r15
  7a:	49 8b 45 18          	mov    0x18(%r13),%rax
  7e:	48 8b 00             	mov    (%rax),%rax
  81:	48 89 44 24 40       	mov    %rax,0x40(%rsp)
  86:	41 8b 45 44          	mov    0x44(%r13),%eax
  8a:	39 c6                	cmp    %eax,%esi
  8c:	0f 8d 16 03 00 00    	jge    3a8 <worker+0x3a8>
  92:	83 e8 01             	sub    $0x1,%eax
  95:	48 63 d6             	movslq %esi,%rdx
  98:	49 8b 4d 38          	mov    0x38(%r13),%rcx
  9c:	4c 89 6c 24 10       	mov    %r13,0x10(%rsp)
  a1:	29 f0                	sub    %esi,%eax
  a3:	48 8d 3c 52          	lea    (%rdx,%rdx,2),%rdi
  a7:	8b 74 24 04          	mov    0x4(%rsp),%esi
  ab:	c5 fb 10 05 00 00 00 	vmovsd 0x0(%rip),%xmm0        # b3 <worker+0xb3>
  b2:	00 
  b3:	48 01 d0             	add    %rdx,%rax
  b6:	48 8d 1c f9          	lea    (%rcx,%rdi,8),%rbx
  ba:	4c 8b 5c 24 40       	mov    0x40(%rsp),%r11
  bf:	48 8d 04 40          	lea    (%rax,%rax,2),%rax
  c3:	48 89 5c 24 58       	mov    %rbx,0x58(%rsp)
  c8:	48 8d 44 c1 18       	lea    0x18(%rcx,%rax,8),%rax
  cd:	48 89 5c 24 08       	mov    %rbx,0x8(%rsp)
  d2:	48 89 44 24 68       	mov    %rax,0x68(%rsp)
  d7:	eb 1b                	jmp    f4 <worker+0xf4>
  d9:	44 39 d6             	cmp    %r10d,%esi
  dc:	7e 28                	jle    106 <worker+0x106>
  de:	48 83 44 24 08 18    	addq   $0x18,0x8(%rsp)
  e4:	48 8b 44 24 08       	mov    0x8(%rsp),%rax
  e9:	48 3b 44 24 68       	cmp    0x68(%rsp),%rax
  ee:	0f 84 bc 00 00 00    	je     1b0 <worker+0x1b0>
  f4:	48 8b 44 24 08       	mov    0x8(%rsp),%rax
  f9:	44 8b 48 10          	mov    0x10(%rax),%r9d
  fd:	44 8b 50 14          	mov    0x14(%rax),%r10d
 101:	45 85 c9             	test   %r9d,%r9d
 104:	7f d3                	jg     d9 <worker+0xd9>
 106:	48 8b 44 24 08       	mov    0x8(%rsp),%rax
 10b:	8b 58 04             	mov    0x4(%rax),%ebx
 10e:	44 8b 20             	mov    (%rax),%r12d
 111:	89 1c 24             	mov    %ebx,(%rsp)
 114:	41 39 dc             	cmp    %ebx,%r12d
 117:	7d c5                	jge    de <worker+0xde>
 119:	89 f5                	mov    %esi,%ebp
 11b:	44 8b 68 08          	mov    0x8(%rax),%r13d
 11f:	44 8b 40 0c          	mov    0xc(%rax),%r8d
 123:	89 f0                	mov    %esi,%eax
 125:	41 0f af ec          	imul   %r12d,%ebp
 129:	41 0f af c5          	imul   %r13d,%eax
 12d:	0f af ee             	imul   %esi,%ebp
 130:	48 98                	cltq   
 132:	48 63 d5             	movslq %ebp,%rdx
 135:	48 01 d0             	add    %rdx,%rax
 138:	48 8d 1c c5 00 00 00 	lea    0x0(,%rax,8),%rbx
 13f:	00 
 140:	41 8d 45 01          	lea    0x1(%r13),%eax
 144:	0f af c6             	imul   %esi,%eax
 147:	89 44 24 18          	mov    %eax,0x18(%rsp)
 14b:	8b 44 24 18          	mov    0x18(%rsp),%eax
 14f:	48 89 da             	mov    %rbx,%rdx
 152:	8d 4c 05 00          	lea    0x0(%rbp,%rax,1),%ecx
 156:	44 89 e8             	mov    %r13d,%eax
 159:	45 39 c5             	cmp    %r8d,%r13d
 15c:	7d 3a                	jge    198 <worker+0x198>
 15e:	66 90                	xchg   %ax,%ax
 160:	45 85 c9             	test   %r9d,%r9d
 163:	75 0c                	jne    171 <worker+0x171>
 165:	c4 c1 7b 11 04 17    	vmovsd %xmm0,(%r15,%rdx,1)
 16b:	c4 c1 7b 11 04 13    	vmovsd %xmm0,(%r11,%rdx,1)
 171:	44 39 d6             	cmp    %r10d,%esi
 174:	75 15                	jne    18b <worker+0x18b>
 176:	48 63 f9             	movslq %ecx,%rdi
 179:	48 c1 e7 03          	shl    $0x3,%rdi
 17d:	c4 c1 7b 11 54 3f f8 	vmovsd %xmm2,-0x8(%r15,%rdi,1)
 184:	c4 c1 7b 11 54 3b f8 	vmovsd %xmm2,-0x8(%r11,%rdi,1)
 18b:	83 c0 01             	add    $0x1,%eax
 18e:	01 f1                	add    %esi,%ecx
 190:	4c 01 f2             	add    %r14,%rdx
 193:	44 39 c0             	cmp    %r8d,%eax
 196:	75 c8                	jne    160 <worker+0x160>
 198:	41 83 c4 01          	add    $0x1,%r12d
 19c:	48 03 5c 24 38       	add    0x38(%rsp),%rbx
 1a1:	03 6c 24 48          	add    0x48(%rsp),%ebp
 1a5:	44 3b 24 24          	cmp    (%rsp),%r12d
 1a9:	75 a0                	jne    14b <worker+0x14b>
 1ab:	e9 2e ff ff ff       	jmp    de <worker+0xde>
 1b0:	8b 44 24 04          	mov    0x4(%rsp),%eax
 1b4:	4c 8b 6c 24 10       	mov    0x10(%rsp),%r13
 1b9:	c5 fb 10 0d 00 00 00 	vmovsd 0x0(%rip),%xmm1        # 1c1 <worker+0x1c1>
 1c0:	00 
 1c1:	83 e8 01             	sub    $0x1,%eax
 1c4:	89 44 24 08          	mov    %eax,0x8(%rsp)
 1c8:	48 8b 5c 24 58       	mov    0x58(%rsp),%rbx
 1cd:	8b 73 08             	mov    0x8(%rbx),%esi
 1d0:	8b 7b 04             	mov    0x4(%rbx),%edi
 1d3:	c5 f9 6e 43 10       	vmovd  0x10(%rbx),%xmm0
 1d8:	8b 03                	mov    (%rbx),%eax
 1da:	44 8b 43 14          	mov    0x14(%rbx),%r8d
 1de:	89 74 24 24          	mov    %esi,0x24(%rsp)
 1e2:	8b 73 0c             	mov    0xc(%rbx),%esi
 1e5:	89 7c 24 4c          	mov    %edi,0x4c(%rsp)
 1e9:	89 74 24 10          	mov    %esi,0x10(%rsp)
 1ed:	39 f8                	cmp    %edi,%eax
 1ef:	0f 8d 9d 01 00 00    	jge    392 <worker+0x392>
 1f5:	8b 5c 24 04          	mov    0x4(%rsp),%ebx
 1f9:	89 c7                	mov    %eax,%edi
 1fb:	8b 54 24 24          	mov    0x24(%rsp),%edx
 1ff:	89 44 24 1c          	mov    %eax,0x1c(%rsp)
 203:	c5 f9 6f 1d 00 00 00 	vmovdqa 0x0(%rip),%xmm3        # 20b <worker+0x20b>
 20a:	00 
 20b:	44 39 c3             	cmp    %r8d,%ebx
 20e:	44 0f 4e 44 24 08    	cmovle 0x8(%rsp),%r8d
 214:	0f af c3             	imul   %ebx,%eax
 217:	c4 e2 79 3d c3       	vpmaxsd %xmm3,%xmm0,%xmm0
 21c:	0f af d3             	imul   %ebx,%edx
 21f:	c5 f9 7e 44 24 18    	vmovd  %xmm0,0x18(%rsp)
 225:	0f af c3             	imul   %ebx,%eax
 228:	48 63 f2             	movslq %edx,%rsi
 22b:	29 da                	sub    %ebx,%edx
 22d:	8b 5c 24 48          	mov    0x48(%rsp),%ebx
 231:	48 89 74 24 50       	mov    %rsi,0x50(%rsp)
 236:	48 63 c8             	movslq %eax,%rcx
 239:	01 d0                	add    %edx,%eax
 23b:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
 23f:	8d 47 ff             	lea    -0x1(%rdi),%eax
 242:	48 01 f1             	add    %rsi,%rcx
 245:	0f af c3             	imul   %ebx,%eax
 248:	48 c1 e1 03          	shl    $0x3,%rcx
 24c:	48 89 4c 24 30       	mov    %rcx,0x30(%rsp)
 251:	89 44 24 20          	mov    %eax,0x20(%rsp)
 255:	8d 47 01             	lea    0x1(%rdi),%eax
 258:	0f af c3             	imul   %ebx,%eax
 25b:	89 44 24 28          	mov    %eax,0x28(%rsp)
 25f:	90                   	nop
 260:	48 63 5c 24 28       	movslq 0x28(%rsp),%rbx
 265:	8b 4c 24 1c          	mov    0x1c(%rsp),%ecx
 269:	48 63 44 24 20       	movslq 0x20(%rsp),%rax
 26e:	39 4c 24 08          	cmp    %ecx,0x8(%rsp)
 272:	48 63 d3             	movslq %ebx,%rdx
 275:	8b 7c 24 10          	mov    0x10(%rsp),%edi
 279:	48 0f 4e d0          	cmovle %rax,%rdx
 27d:	85 c9                	test   %ecx,%ecx
 27f:	48 0f 4e c3          	cmovle %rbx,%rax
 283:	39 7c 24 24          	cmp    %edi,0x24(%rsp)
 287:	0f 8d d8 00 00 00    	jge    365 <worker+0x365>
 28d:	48 8b 5c 24 50       	mov    0x50(%rsp),%rbx
 292:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
 297:	4c 8b 64 24 30       	mov    0x30(%rsp),%r12
 29c:	8b 6c 24 60          	mov    0x60(%rsp),%ebp
 2a0:	48 01 d8             	add    %rbx,%rax
 2a3:	48 01 da             	add    %rbx,%rdx
 2a6:	8b 5c 24 24          	mov    0x24(%rsp),%ebx
 2aa:	49 8d 34 c7          	lea    (%r15,%rax,8),%rsi
 2ae:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
 2b2:	49 8d 3c d7          	lea    (%r15,%rdx,8),%rdi
 2b6:	4c 01 e1             	add    %r12,%rcx
 2b9:	89 04 24             	mov    %eax,(%rsp)
 2bc:	01 c5                	add    %eax,%ebp
 2be:	66 90                	xchg   %ax,%ax
 2c0:	8b 04 24             	mov    (%rsp),%eax
 2c3:	8b 54 24 04          	mov    0x4(%rsp),%edx
 2c7:	4c 63 d5             	movslq %ebp,%r10
 2ca:	4c 63 c8             	movslq %eax,%r9
 2cd:	01 d0                	add    %edx,%eax
 2cf:	4b 8d 14 27          	lea    (%r15,%r12,1),%rdx
 2d3:	39 5c 24 08          	cmp    %ebx,0x8(%rsp)
 2d7:	4d 0f 4e d1          	cmovle %r9,%r10
 2db:	85 db                	test   %ebx,%ebx
 2dd:	89 04 24             	mov    %eax,(%rsp)
 2e0:	44 0f 4e cd          	cmovle %ebp,%r9d
 2e4:	4d 63 c9             	movslq %r9d,%r9
 2e7:	44 3b 44 24 18       	cmp    0x18(%rsp),%r8d
 2ec:	7e 5a                	jle    348 <worker+0x348>
 2ee:	4f 8d 1c d7          	lea    (%r15,%r10,8),%r11
 2f2:	4f 8d 14 cf          	lea    (%r15,%r9,8),%r10
 2f6:	4d 8b 4d 20          	mov    0x20(%r13),%r9
 2fa:	48 63 44 24 18       	movslq 0x18(%rsp),%rax
 2ff:	4d 01 e1             	add    %r12,%r9
 302:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
 308:	c5 fb 10 44 c2 08    	vmovsd 0x8(%rdx,%rax,8),%xmm0
 30e:	c4 c1 7b 10 65 28    	vmovsd 0x28(%r13),%xmm4
 314:	c5 fb 58 44 c2 f8    	vaddsd -0x8(%rdx,%rax,8),%xmm0,%xmm0
 31a:	c4 c1 7b 58 04 c3    	vaddsd (%r11,%rax,8),%xmm0,%xmm0
 320:	c4 c1 7b 58 04 c2    	vaddsd (%r10,%rax,8),%xmm0,%xmm0
 326:	c5 fb 58 04 c7       	vaddsd (%rdi,%rax,8),%xmm0,%xmm0
 32b:	c5 fb 58 04 c6       	vaddsd (%rsi,%rax,8),%xmm0,%xmm0
 330:	c4 c2 d9 bd 04 c1    	vfnmadd231sd (%r9,%rax,8),%xmm4,%xmm0
 336:	c5 fb 59 c1          	vmulsd %xmm1,%xmm0,%xmm0
 33a:	c5 fb 11 04 c1       	vmovsd %xmm0,(%rcx,%rax,8)
 33f:	48 83 c0 01          	add    $0x1,%rax
 343:	41 39 c0             	cmp    %eax,%r8d
 346:	7f c0                	jg     308 <worker+0x308>
 348:	83 c3 01             	add    $0x1,%ebx
 34b:	4c 01 f7             	add    %r14,%rdi
 34e:	4c 01 f6             	add    %r14,%rsi
 351:	4d 01 f4             	add    %r14,%r12
 354:	4c 01 f1             	add    %r14,%rcx
 357:	03 6c 24 04          	add    0x4(%rsp),%ebp
 35b:	39 5c 24 10          	cmp    %ebx,0x10(%rsp)
 35f:	0f 85 5b ff ff ff    	jne    2c0 <worker+0x2c0>
 365:	8b 5c 24 48          	mov    0x48(%rsp),%ebx
 369:	83 44 24 1c 01       	addl   $0x1,0x1c(%rsp)
 36e:	48 8b 74 24 38       	mov    0x38(%rsp),%rsi
 373:	01 5c 24 2c          	add    %ebx,0x2c(%rsp)
 377:	48 01 74 24 30       	add    %rsi,0x30(%rsp)
 37c:	8b 44 24 1c          	mov    0x1c(%rsp),%eax
 380:	01 5c 24 20          	add    %ebx,0x20(%rsp)
 384:	01 5c 24 28          	add    %ebx,0x28(%rsp)
 388:	3b 44 24 4c          	cmp    0x4c(%rsp),%eax
 38c:	0f 85 ce fe ff ff    	jne    260 <worker+0x260>
 392:	48 83 44 24 58 18    	addq   $0x18,0x58(%rsp)
 398:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
 39d:	48 3b 44 24 68       	cmp    0x68(%rsp),%rax
 3a2:	0f 85 20 fe ff ff    	jne    1c8 <worker+0x1c8>
 3a8:	49 8b 7d 30          	mov    0x30(%r13),%rdi
 3ac:	e8 00 00 00 00       	call   3b1 <worker+0x3b1>
 3b1:	41 8b 45 00          	mov    0x0(%r13),%eax
 3b5:	85 c0                	test   %eax,%eax
 3b7:	75 14                	jne    3cd <worker+0x3cd>
 3b9:	49 8b 55 10          	mov    0x10(%r13),%rdx
 3bd:	49 8b 45 18          	mov    0x18(%r13),%rax
 3c1:	48 8b 0a             	mov    (%rdx),%rcx
 3c4:	48 8b 30             	mov    (%rax),%rsi
 3c7:	48 89 32             	mov    %rsi,(%rdx)
 3ca:	48 89 08             	mov    %rcx,(%rax)
 3cd:	49 8b 7d 30          	mov    0x30(%r13),%rdi
 3d1:	e8 00 00 00 00       	call   3d6 <worker+0x3d6>
 3d6:	83 44 24 64 01       	addl   $0x1,0x64(%rsp)
 3db:	8b 44 24 64          	mov    0x64(%rsp),%eax
 3df:	41 39 45 08          	cmp    %eax,0x8(%r13)
 3e3:	48 8b 05 00 00 00 00 	mov    0x0(%rip),%rax        # 3ea <worker+0x3ea>
 3ea:	c4 e1 f9 6e d0       	vmovq  %rax,%xmm2
 3ef:	0f 8f 7a fc ff ff    	jg     6f <worker+0x6f>
 3f5:	48 83 c4 78          	add    $0x78,%rsp
 3f9:	31 c0                	xor    %eax,%eax
 3fb:	5b                   	pop    %rbx
 3fc:	5d                   	pop    %rbp
 3fd:	41 5c                	pop    %r12
 3ff:	41 5d                	pop    %r13
 401:	41 5e                	pop    %r14
 403:	41 5f                	pop    %r15
 405:	c3                   	ret    
 406:	8b 17                	mov    (%rdi),%edx
 408:	48 8d 35 00 00 00 00 	lea    0x0(%rip),%rsi        # 40f <worker+0x40f>
 40f:	bf 01 00 00 00       	mov    $0x1,%edi
 414:	31 c0                	xor    %eax,%eax
 416:	e8 00 00 00 00       	call   41b <worker+0x41b>
 41b:	41 8b 6f 40          	mov    0x40(%r15),%ebp
 41f:	41 3b 6f 44          	cmp    0x44(%r15),%ebp
 423:	7d 3e                	jge    463 <worker+0x463>
 425:	48 63 c5             	movslq %ebp,%rax
 428:	4c 8d 25 00 00 00 00 	lea    0x0(%rip),%r12        # 42f <worker+0x42f>
 42f:	48 8d 1c 40          	lea    (%rax,%rax,2),%rbx
 433:	48 c1 e3 03          	shl    $0x3,%rbx
 437:	49 8b 47 38          	mov    0x38(%r15),%rax
 43b:	4c 89 e6             	mov    %r12,%rsi
 43e:	bf 01 00 00 00       	mov    $0x1,%edi
 443:	83 c5 01             	add    $0x1,%ebp
 446:	48 01 d8             	add    %rbx,%rax
 449:	48 83 c3 18          	add    $0x18,%rbx
 44d:	8b 48 08             	mov    0x8(%rax),%ecx
 450:	8b 50 10             	mov    0x10(%rax),%edx
 453:	44 8b 00             	mov    (%rax),%r8d
 456:	31 c0                	xor    %eax,%eax
 458:	e8 00 00 00 00       	call   45d <worker+0x45d>
 45d:	41 39 6f 44          	cmp    %ebp,0x44(%r15)
 461:	7f d4                	jg     437 <worker+0x437>
 463:	bf 0a 00 00 00       	mov    $0xa,%edi
 468:	e8 00 00 00 00       	call   46d <worker+0x46d>
 46d:	e9 b4 fb ff ff       	jmp    26 <worker+0x26>
 472:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
 479:	00 00 00 00 
 47d:	0f 1f 00             	nopl   (%rax)

0000000000000480 <run_poisson>:
 480:	f3 0f 1e fa          	endbr64 
 484:	41 57                	push   %r15
 486:	41 89 d7             	mov    %edx,%r15d
 489:	41 56                	push   %r14
 48b:	4c 63 f1             	movslq %ecx,%r14
 48e:	41 55                	push   %r13
 490:	41 54                	push   %r12
 492:	41 89 fc             	mov    %edi,%r12d
 495:	55                   	push   %rbp
 496:	44 89 c5             	mov    %r8d,%ebp
 499:	53                   	push   %rbx
 49a:	4c 89 f3             	mov    %r14,%rbx
 49d:	48 81 ec a8 00 00 00 	sub    $0xa8,%rsp
 4a4:	48 89 74 24 40       	mov    %rsi,0x40(%rsp)
 4a9:	44 89 44 24 48       	mov    %r8d,0x48(%rsp)
 4ae:	44 88 44 24 4f       	mov    %r8b,0x4f(%rsp)
 4b3:	c5 fa 11 44 24 18    	vmovss %xmm0,0x18(%rsp)
 4b9:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
 4c0:	00 00 
 4c2:	48 89 84 24 98 00 00 	mov    %rax,0x98(%rsp)
 4c9:	00 
 4ca:	31 c0                	xor    %eax,%eax
 4cc:	4a 8d 04 f5 00 00 00 	lea    0x0(,%r14,8),%rax
 4d3:	00 
 4d4:	4c 89 74 24 30       	mov    %r14,0x30(%rsp)
 4d9:	48 89 c7             	mov    %rax,%rdi
 4dc:	48 89 44 24 38       	mov    %rax,0x38(%rsp)
 4e1:	e8 00 00 00 00       	call   4e6 <run_poisson+0x66>
 4e6:	4b 8d 3c b6          	lea    (%r14,%r14,4),%rdi
 4ea:	48 c1 e7 04          	shl    $0x4,%rdi
 4ee:	48 89 44 24 08       	mov    %rax,0x8(%rsp)
 4f3:	e8 00 00 00 00       	call   4f8 <run_poisson+0x78>
 4f8:	31 f6                	xor    %esi,%esi
 4fa:	44 89 f2             	mov    %r14d,%edx
 4fd:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
 502:	48 8d 44 24 70       	lea    0x70(%rsp),%rax
 507:	48 89 c7             	mov    %rax,%rdi
 50a:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
 50f:	e8 00 00 00 00       	call   514 <run_poisson+0x94>
 514:	40 84 ed             	test   %bpl,%bpl
 517:	0f 85 21 05 00 00    	jne    a3e <run_poisson+0x5be>
 51d:	49 63 c4             	movslq %r12d,%rax
 520:	48 8d 7c 24 60       	lea    0x60(%rsp),%rdi
 525:	be 40 00 00 00       	mov    $0x40,%esi
 52a:	49 89 c6             	mov    %rax,%r14
 52d:	4c 0f af f0          	imul   %rax,%r14
 531:	4c 0f af f0          	imul   %rax,%r14
 535:	49 c1 e6 03          	shl    $0x3,%r14
 539:	4c 89 f2             	mov    %r14,%rdx
 53c:	e8 00 00 00 00       	call   541 <run_poisson+0xc1>
 541:	85 c0                	test   %eax,%eax
 543:	74 2b                	je     570 <run_poisson+0xf0>
 545:	48 8b 0d 00 00 00 00 	mov    0x0(%rip),%rcx        # 54c <run_poisson+0xcc>
 54c:	ba 1c 00 00 00       	mov    $0x1c,%edx
 551:	be 01 00 00 00       	mov    $0x1,%esi
 556:	48 8d 3d 00 00 00 00 	lea    0x0(%rip),%rdi        # 55d <run_poisson+0xdd>
 55d:	e8 00 00 00 00       	call   562 <run_poisson+0xe2>
 562:	bf 01 00 00 00       	mov    $0x1,%edi
 567:	e8 00 00 00 00       	call   56c <run_poisson+0xec>
 56c:	0f 1f 40 00          	nopl   0x0(%rax)
 570:	48 8b 6c 24 60       	mov    0x60(%rsp),%rbp
 575:	48 8d 7c 24 68       	lea    0x68(%rsp),%rdi
 57a:	4c 89 f2             	mov    %r14,%rdx
 57d:	be 40 00 00 00       	mov    $0x40,%esi
 582:	48 89 6c 24 50       	mov    %rbp,0x50(%rsp)
 587:	e8 00 00 00 00       	call   58c <run_poisson+0x10c>
 58c:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
 590:	85 c0                	test   %eax,%eax
 592:	0f 85 76 05 00 00    	jne    b0e <run_poisson+0x68e>
 598:	4c 8b 6c 24 68       	mov    0x68(%rsp),%r13
 59d:	4c 89 f2             	mov    %r14,%rdx
 5a0:	31 f6                	xor    %esi,%esi
 5a2:	48 89 ef             	mov    %rbp,%rdi
 5a5:	4c 89 6c 24 58       	mov    %r13,0x58(%rsp)
 5aa:	e8 00 00 00 00       	call   5af <run_poisson+0x12f>
 5af:	4c 89 f2             	mov    %r14,%rdx
 5b2:	31 f6                	xor    %esi,%esi
 5b4:	4c 89 ef             	mov    %r13,%rdi
 5b7:	e8 00 00 00 00       	call   5bc <run_poisson+0x13c>
 5bc:	c5 fa 10 54 24 18    	vmovss 0x18(%rsp),%xmm2
 5c2:	c5 ea 59 c2          	vmulss %xmm2,%xmm2,%xmm0
 5c6:	c5 fa 5a c0          	vcvtss2sd %xmm0,%xmm0,%xmm0
 5ca:	c5 fb 11 44 24 18    	vmovsd %xmm0,0x18(%rsp)
 5d0:	41 83 fc 2f          	cmp    $0x2f,%r12d
 5d4:	0f 8e 06 02 00 00    	jle    7e0 <run_poisson+0x360>
 5da:	ba ab aa aa aa       	mov    $0xaaaaaaab,%edx
 5df:	41 8d 44 24 2f       	lea    0x2f(%r12),%eax
 5e4:	48 0f af c2          	imul   %rdx,%rax
 5e8:	48 c1 e8 25          	shr    $0x25,%rax
 5ec:	89 c2                	mov    %eax,%edx
 5ee:	0f af d0             	imul   %eax,%edx
 5f1:	0f af c2             	imul   %edx,%eax
 5f4:	48 98                	cltq   
 5f6:	48 8d 3c 40          	lea    (%rax,%rax,2),%rdi
 5fa:	48 c1 e7 03          	shl    $0x3,%rdi
 5fe:	e8 00 00 00 00       	call   603 <run_poisson+0x183>
 603:	c5 fb 10 44 24 18    	vmovsd 0x18(%rsp),%xmm0
 609:	be 30 00 00 00       	mov    $0x30,%esi
 60e:	48 89 c5             	mov    %rax,%rbp
 611:	45 31 ed             	xor    %r13d,%r13d
 614:	45 31 f6             	xor    %r14d,%r14d
 617:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
 61e:	00 00 
 620:	45 89 ea             	mov    %r13d,%r10d
 623:	41 01 f5             	add    %esi,%r13d
 626:	45 89 e1             	mov    %r12d,%r9d
 629:	45 39 e5             	cmp    %r12d,%r13d
 62c:	45 0f 4e cd          	cmovle %r13d,%r9d
 630:	45 31 db             	xor    %r11d,%r11d
 633:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
 638:	45 89 d8             	mov    %r11d,%r8d
 63b:	49 63 c6             	movslq %r14d,%rax
 63e:	41 01 f3             	add    %esi,%r11d
 641:	45 39 e3             	cmp    %r12d,%r11d
 644:	44 89 e7             	mov    %r12d,%edi
 647:	48 8d 04 40          	lea    (%rax,%rax,2),%rax
 64b:	41 0f 4e fb          	cmovle %r11d,%edi
 64f:	48 8d 44 c5 00       	lea    0x0(%rbp,%rax,8),%rax
 654:	31 d2                	xor    %edx,%edx
 656:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
 65d:	00 00 00 
 660:	89 d1                	mov    %edx,%ecx
 662:	01 f2                	add    %esi,%edx
 664:	41 83 c6 01          	add    $0x1,%r14d
 668:	44 89 10             	mov    %r10d,(%rax)
 66b:	89 48 10             	mov    %ecx,0x10(%rax)
 66e:	44 39 e2             	cmp    %r12d,%edx
 671:	44 89 e1             	mov    %r12d,%ecx
 674:	0f 4e ca             	cmovle %edx,%ecx
 677:	44 89 48 04          	mov    %r9d,0x4(%rax)
 67b:	48 83 c0 18          	add    $0x18,%rax
 67f:	44 89 40 f0          	mov    %r8d,-0x10(%rax)
 683:	89 78 f4             	mov    %edi,-0xc(%rax)
 686:	89 48 fc             	mov    %ecx,-0x4(%rax)
 689:	44 39 e2             	cmp    %r12d,%edx
 68c:	7c d2                	jl     660 <run_poisson+0x1e0>
 68e:	45 39 e3             	cmp    %r12d,%r11d
 691:	7c a5                	jl     638 <run_poisson+0x1b8>
 693:	45 39 e5             	cmp    %r12d,%r13d
 696:	7c 88                	jl     620 <run_poisson+0x1a0>
 698:	85 db                	test   %ebx,%ebx
 69a:	7e 68                	jle    704 <run_poisson+0x284>
 69c:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
 6a1:	48 8b 7c 24 40       	mov    0x40(%rsp),%rdi
 6a6:	31 d2                	xor    %edx,%edx
 6a8:	48 8d 74 24 50       	lea    0x50(%rsp),%rsi
 6ad:	44 0f b6 44 24 4f    	movzbl 0x4f(%rsp),%r8d
 6b3:	4c 8b 4c 24 20       	mov    0x20(%rsp),%r9
 6b8:	48 8d 4c 24 58       	lea    0x58(%rsp),%rcx
 6bd:	0f 1f 00             	nopl   (%rax)
 6c0:	89 10                	mov    %edx,(%rax)
 6c2:	83 c2 01             	add    $0x1,%edx
 6c5:	48 83 c0 50          	add    $0x50,%rax
 6c9:	44 89 60 b4          	mov    %r12d,-0x4c(%rax)
 6cd:	44 89 78 b8          	mov    %r15d,-0x48(%rax)
 6d1:	48 89 70 c0          	mov    %rsi,-0x40(%rax)
 6d5:	48 89 48 c8          	mov    %rcx,-0x38(%rax)
 6d9:	48 89 78 d0          	mov    %rdi,-0x30(%rax)
 6dd:	c5 fb 11 40 d8       	vmovsd %xmm0,-0x28(%rax)
 6e2:	4c 89 48 e0          	mov    %r9,-0x20(%rax)
 6e6:	48 c7 40 e8 00 00 00 	movq   $0x0,-0x18(%rax)
 6ed:	00 
 6ee:	c7 40 f0 00 00 00 00 	movl   $0x0,-0x10(%rax)
 6f5:	c7 40 f4 00 00 00 00 	movl   $0x0,-0xc(%rax)
 6fc:	44 88 40 f8          	mov    %r8b,-0x8(%rax)
 700:	39 d3                	cmp    %edx,%ebx
 702:	75 bc                	jne    6c0 <run_poisson+0x240>
 704:	48 8b 7c 24 30       	mov    0x30(%rsp),%rdi
 709:	be 04 00 00 00       	mov    $0x4,%esi
 70e:	e8 00 00 00 00       	call   713 <run_poisson+0x293>
 713:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
 718:	48 85 c0             	test   %rax,%rax
 71b:	0f 84 95 00 00 00    	je     7b6 <run_poisson+0x336>
 721:	48 8b 74 24 18       	mov    0x18(%rsp),%rsi
 726:	31 c9                	xor    %ecx,%ecx
 728:	45 85 f6             	test   %r14d,%r14d
 72b:	74 17                	je     744 <run_poisson+0x2c4>
 72d:	0f 1f 00             	nopl   (%rax)
 730:	89 c8                	mov    %ecx,%eax
 732:	83 c1 01             	add    $0x1,%ecx
 735:	99                   	cltd   
 736:	f7 fb                	idiv   %ebx
 738:	48 63 c2             	movslq %edx,%rax
 73b:	83 04 86 01          	addl   $0x1,(%rsi,%rax,4)
 73f:	44 39 f1             	cmp    %r14d,%ecx
 742:	75 ec                	jne    730 <run_poisson+0x2b0>
 744:	48 8b 7c 24 38       	mov    0x38(%rsp),%rdi
 749:	e8 00 00 00 00       	call   74e <run_poisson+0x2ce>
 74e:	49 89 c5             	mov    %rax,%r13
 751:	48 85 c0             	test   %rax,%rax
 754:	74 60                	je     7b6 <run_poisson+0x336>
 756:	85 db                	test   %ebx,%ebx
 758:	0f 8e c3 00 00 00    	jle    821 <run_poisson+0x3a1>
 75e:	48 8b 74 24 18       	mov    0x18(%rsp),%rsi
 763:	8d 43 ff             	lea    -0x1(%rbx),%eax
 766:	89 5c 24 38          	mov    %ebx,0x38(%rsp)
 76a:	4c 8d 64 86 04       	lea    0x4(%rsi,%rax,4),%r12
 76f:	49 89 f7             	mov    %rsi,%r15
 772:	4c 89 e3             	mov    %r12,%rbx
 775:	4d 89 ec             	mov    %r13,%r12
 778:	eb 1f                	jmp    799 <run_poisson+0x319>
 77a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
 780:	49 c7 04 24 00 00 00 	movq   $0x0,(%r12)
 787:	00 
 788:	49 83 c7 04          	add    $0x4,%r15
 78c:	49 83 c4 08          	add    $0x8,%r12
 790:	4c 39 fb             	cmp    %r15,%rbx
 793:	0f 84 84 00 00 00    	je     81d <run_poisson+0x39d>
 799:	49 63 07             	movslq (%r15),%rax
 79c:	85 c0                	test   %eax,%eax
 79e:	7e e0                	jle    780 <run_poisson+0x300>
 7a0:	48 8d 3c 40          	lea    (%rax,%rax,2),%rdi
 7a4:	48 c1 e7 03          	shl    $0x3,%rdi
 7a8:	e8 00 00 00 00       	call   7ad <run_poisson+0x32d>
 7ad:	49 89 04 24          	mov    %rax,(%r12)
 7b1:	48 85 c0             	test   %rax,%rax
 7b4:	75 d2                	jne    788 <run_poisson+0x308>
 7b6:	48 8b 0d 00 00 00 00 	mov    0x0(%rip),%rcx        # 7bd <run_poisson+0x33d>
 7bd:	ba 0d 00 00 00       	mov    $0xd,%edx
 7c2:	be 01 00 00 00       	mov    $0x1,%esi
 7c7:	48 8d 3d 00 00 00 00 	lea    0x0(%rip),%rdi        # 7ce <run_poisson+0x34e>
 7ce:	e8 00 00 00 00       	call   7d3 <run_poisson+0x353>
 7d3:	bf 01 00 00 00       	mov    $0x1,%edi
 7d8:	e8 00 00 00 00       	call   7dd <run_poisson+0x35d>
 7dd:	0f 1f 00             	nopl   (%rax)
 7e0:	43 8d 44 24 ff       	lea    -0x1(%r12,%r12,1),%eax
 7e5:	45 31 f6             	xor    %r14d,%r14d
 7e8:	99                   	cltd   
 7e9:	41 f7 fc             	idiv   %r12d
 7ec:	89 c2                	mov    %eax,%edx
 7ee:	0f af d0             	imul   %eax,%edx
 7f1:	0f af c2             	imul   %edx,%eax
 7f4:	48 98                	cltq   
 7f6:	48 8d 3c 40          	lea    (%rax,%rax,2),%rdi
 7fa:	48 c1 e7 03          	shl    $0x3,%rdi
 7fe:	e8 00 00 00 00       	call   803 <run_poisson+0x383>
 803:	45 85 e4             	test   %r12d,%r12d
 806:	c5 fb 10 44 24 18    	vmovsd 0x18(%rsp),%xmm0
 80c:	48 89 c5             	mov    %rax,%rbp
 80f:	0f 8e 83 fe ff ff    	jle    698 <run_poisson+0x218>
 815:	44 89 e6             	mov    %r12d,%esi
 818:	e9 f4 fd ff ff       	jmp    611 <run_poisson+0x191>
 81d:	8b 5c 24 38          	mov    0x38(%rsp),%ebx
 821:	48 8b 7c 24 30       	mov    0x30(%rsp),%rdi
 826:	be 04 00 00 00       	mov    $0x4,%esi
 82b:	e8 00 00 00 00       	call   830 <run_poisson+0x3b0>
 830:	48 89 c7             	mov    %rax,%rdi
 833:	48 85 c0             	test   %rax,%rax
 836:	0f 84 7a ff ff ff    	je     7b6 <run_poisson+0x336>
 83c:	48 89 ee             	mov    %rbp,%rsi
 83f:	31 c9                	xor    %ecx,%ecx
 841:	45 85 f6             	test   %r14d,%r14d
 844:	74 49                	je     88f <run_poisson+0x40f>
 846:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
 84d:	00 00 00 
 850:	89 c8                	mov    %ecx,%eax
 852:	c5 fa 6f 0e          	vmovdqu (%rsi),%xmm1
 856:	83 c1 01             	add    $0x1,%ecx
 859:	48 83 c6 18          	add    $0x18,%rsi
 85d:	99                   	cltd   
 85e:	f7 fb                	idiv   %ebx
 860:	48 63 d2             	movslq %edx,%rdx
 863:	4c 8d 04 97          	lea    (%rdi,%rdx,4),%r8
 867:	49 63 00             	movslq (%r8),%rax
 86a:	44 8d 48 01          	lea    0x1(%rax),%r9d
 86e:	48 8d 04 40          	lea    (%rax,%rax,2),%rax
 872:	45 89 08             	mov    %r9d,(%r8)
 875:	4d 8b 44 d5 00       	mov    0x0(%r13,%rdx,8),%r8
 87a:	48 8b 56 f8          	mov    -0x8(%rsi),%rdx
 87e:	49 8d 04 c0          	lea    (%r8,%rax,8),%rax
 882:	48 89 50 10          	mov    %rdx,0x10(%rax)
 886:	c5 fa 7f 08          	vmovdqu %xmm1,(%rax)
 88a:	44 39 f1             	cmp    %r14d,%ecx
 88d:	75 c1                	jne    850 <run_poisson+0x3d0>
 88f:	48 8b 74 24 10       	mov    0x10(%rsp),%rsi
 894:	44 89 f0             	mov    %r14d,%eax
 897:	45 31 c0             	xor    %r8d,%r8d
 89a:	99                   	cltd   
 89b:	48 8d 4e 38          	lea    0x38(%rsi),%rcx
 89f:	31 f6                	xor    %esi,%esi
 8a1:	f7 fb                	idiv   %ebx
 8a3:	85 db                	test   %ebx,%ebx
 8a5:	0f 8e 10 02 00 00    	jle    abb <run_poisson+0x63b>
 8ab:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
 8b0:	45 31 c9             	xor    %r9d,%r9d
 8b3:	44 39 c2             	cmp    %r8d,%edx
 8b6:	89 71 08             	mov    %esi,0x8(%rcx)
 8b9:	41 0f 9f c1          	setg   %r9b
 8bd:	41 83 c0 01          	add    $0x1,%r8d
 8c1:	48 89 29             	mov    %rbp,(%rcx)
 8c4:	48 83 c1 50          	add    $0x50,%rcx
 8c8:	41 01 c1             	add    %eax,%r9d
 8cb:	44 01 ce             	add    %r9d,%esi
 8ce:	89 71 bc             	mov    %esi,-0x44(%rcx)
 8d1:	44 39 c3             	cmp    %r8d,%ebx
 8d4:	75 da                	jne    8b0 <run_poisson+0x430>
 8d6:	e8 00 00 00 00       	call   8db <run_poisson+0x45b>
 8db:	80 7c 24 48 00       	cmpb   $0x0,0x48(%rsp)
 8e0:	74 46                	je     928 <run_poisson+0x4a8>
 8e2:	45 31 e4             	xor    %r12d,%r12d
 8e5:	48 89 6c 24 30       	mov    %rbp,0x30(%rsp)
 8ea:	44 8d 7b ff          	lea    -0x1(%rbx),%r15d
 8ee:	4c 8d 35 00 00 00 00 	lea    0x0(%rip),%r14        # 8f5 <run_poisson+0x475>
 8f5:	4c 89 e5             	mov    %r12,%rbp
 8f8:	41 89 dc             	mov    %ebx,%r12d
 8fb:	48 8b 5c 24 18       	mov    0x18(%rsp),%rbx
 900:	8b 0c ab             	mov    (%rbx,%rbp,4),%ecx
 903:	89 ea                	mov    %ebp,%edx
 905:	4c 89 f6             	mov    %r14,%rsi
 908:	bf 01 00 00 00       	mov    $0x1,%edi
 90d:	31 c0                	xor    %eax,%eax
 90f:	e8 00 00 00 00       	call   914 <run_poisson+0x494>
 914:	48 89 e8             	mov    %rbp,%rax
 917:	48 83 c5 01          	add    $0x1,%rbp
 91b:	49 39 c7             	cmp    %rax,%r15
 91e:	75 e0                	jne    900 <run_poisson+0x480>
 920:	48 8b 6c 24 30       	mov    0x30(%rsp),%rbp
 925:	44 89 e3             	mov    %r12d,%ebx
 928:	4c 8b 7c 24 08       	mov    0x8(%rsp),%r15
 92d:	48 89 6c 24 38       	mov    %rbp,0x38(%rsp)
 932:	89 dd                	mov    %ebx,%ebp
 934:	4c 8d 35 00 00 00 00 	lea    0x0(%rip),%r14        # 93b <run_poisson+0x4bb>
 93b:	4c 8b 64 24 10       	mov    0x10(%rsp),%r12
 940:	8b 5c 24 2c          	mov    0x2c(%rsp),%ebx
 944:	4c 89 f8             	mov    %r15,%rax
 947:	4c 89 7c 24 30       	mov    %r15,0x30(%rsp)
 94c:	4d 89 ef             	mov    %r13,%r15
 94f:	49 89 c5             	mov    %rax,%r13
 952:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
 958:	31 f6                	xor    %esi,%esi
 95a:	4c 89 e1             	mov    %r12,%rcx
 95d:	4c 89 f2             	mov    %r14,%rdx
 960:	4c 89 ef             	mov    %r13,%rdi
 963:	e8 00 00 00 00       	call   968 <run_poisson+0x4e8>
 968:	85 c0                	test   %eax,%eax
 96a:	0f 85 d8 01 00 00    	jne    b48 <run_poisson+0x6c8>
 970:	83 c3 01             	add    $0x1,%ebx
 973:	49 83 c5 08          	add    $0x8,%r13
 977:	49 83 c4 50          	add    $0x50,%r12
 97b:	39 dd                	cmp    %ebx,%ebp
 97d:	7f d9                	jg     958 <run_poisson+0x4d8>
 97f:	89 eb                	mov    %ebp,%ebx
 981:	4c 8b 64 24 08       	mov    0x8(%rsp),%r12
 986:	48 8b 6c 24 38       	mov    0x38(%rsp),%rbp
 98b:	4d 89 fd             	mov    %r15,%r13
 98e:	45 31 f6             	xor    %r14d,%r14d
 991:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
 998:	4b 8b 3c f4          	mov    (%r12,%r14,8),%rdi
 99c:	31 f6                	xor    %esi,%esi
 99e:	49 83 c6 01          	add    $0x1,%r14
 9a2:	e8 00 00 00 00       	call   9a7 <run_poisson+0x527>
 9a7:	44 39 f3             	cmp    %r14d,%ebx
 9aa:	7f ec                	jg     998 <run_poisson+0x518>
 9ac:	45 31 f6             	xor    %r14d,%r14d
 9af:	90                   	nop
 9b0:	4b 8b 7c f5 00       	mov    0x0(%r13,%r14,8),%rdi
 9b5:	49 83 c6 01          	add    $0x1,%r14
 9b9:	e8 00 00 00 00       	call   9be <run_poisson+0x53e>
 9be:	44 39 f3             	cmp    %r14d,%ebx
 9c1:	7f ed                	jg     9b0 <run_poisson+0x530>
 9c3:	4c 89 ef             	mov    %r13,%rdi
 9c6:	e8 00 00 00 00       	call   9cb <run_poisson+0x54b>
 9cb:	48 8b 7c 24 18       	mov    0x18(%rsp),%rdi
 9d0:	e8 00 00 00 00       	call   9d5 <run_poisson+0x555>
 9d5:	48 89 ef             	mov    %rbp,%rdi
 9d8:	e8 00 00 00 00       	call   9dd <run_poisson+0x55d>
 9dd:	48 8b 7c 24 20       	mov    0x20(%rsp),%rdi
 9e2:	e8 00 00 00 00       	call   9e7 <run_poisson+0x567>
 9e7:	48 8b 7c 24 08       	mov    0x8(%rsp),%rdi
 9ec:	e8 00 00 00 00       	call   9f1 <run_poisson+0x571>
 9f1:	48 8b 7c 24 10       	mov    0x10(%rsp),%rdi
 9f6:	e8 00 00 00 00       	call   9fb <run_poisson+0x57b>
 9fb:	48 8b 7c 24 58       	mov    0x58(%rsp),%rdi
 a00:	e8 00 00 00 00       	call   a05 <run_poisson+0x585>
 a05:	80 7c 24 48 00       	cmpb   $0x0,0x48(%rsp)
 a0a:	0f 85 9a 00 00 00    	jne    aaa <run_poisson+0x62a>
 a10:	48 8b 44 24 50       	mov    0x50(%rsp),%rax
 a15:	48 8b 94 24 98 00 00 	mov    0x98(%rsp),%rdx
 a1c:	00 
 a1d:	64 48 2b 14 25 28 00 	sub    %fs:0x28,%rdx
 a24:	00 00 
 a26:	0f 85 11 01 00 00    	jne    b3d <run_poisson+0x6bd>
 a2c:	48 81 c4 a8 00 00 00 	add    $0xa8,%rsp
 a33:	5b                   	pop    %rbx
 a34:	5d                   	pop    %rbp
 a35:	41 5c                	pop    %r12
 a37:	41 5d                	pop    %r13
 a39:	41 5e                	pop    %r14
 a3b:	41 5f                	pop    %r15
 a3d:	c3                   	ret    
 a3e:	45 89 f0             	mov    %r14d,%r8d
 a41:	44 89 f9             	mov    %r15d,%ecx
 a44:	44 89 e2             	mov    %r12d,%edx
 a47:	bf 01 00 00 00       	mov    $0x1,%edi
 a4c:	48 8d 35 00 00 00 00 	lea    0x0(%rip),%rsi        # a53 <run_poisson+0x5d3>
 a53:	b8 01 00 00 00       	mov    $0x1,%eax
 a58:	c5 fa 5a 44 24 18    	vcvtss2sd 0x18(%rsp),%xmm0,%xmm0
 a5e:	e8 00 00 00 00       	call   a63 <run_poisson+0x5e3>
 a63:	e9 b5 fa ff ff       	jmp    51d <run_poisson+0x9d>
 a68:	4c 89 ef             	mov    %r13,%rdi
 a6b:	e8 00 00 00 00       	call   a70 <run_poisson+0x5f0>
 a70:	48 8b 7c 24 18       	mov    0x18(%rsp),%rdi
 a75:	e8 00 00 00 00       	call   a7a <run_poisson+0x5fa>
 a7a:	48 89 ef             	mov    %rbp,%rdi
 a7d:	e8 00 00 00 00       	call   a82 <run_poisson+0x602>
 a82:	48 8b 7c 24 20       	mov    0x20(%rsp),%rdi
 a87:	e8 00 00 00 00       	call   a8c <run_poisson+0x60c>
 a8c:	48 8b 7c 24 08       	mov    0x8(%rsp),%rdi
 a91:	e8 00 00 00 00       	call   a96 <run_poisson+0x616>
 a96:	48 8b 7c 24 10       	mov    0x10(%rsp),%rdi
 a9b:	e8 00 00 00 00       	call   aa0 <run_poisson+0x620>
 aa0:	48 8b 7c 24 58       	mov    0x58(%rsp),%rdi
 aa5:	e8 00 00 00 00       	call   aaa <run_poisson+0x62a>
 aaa:	48 8d 3d 00 00 00 00 	lea    0x0(%rip),%rdi        # ab1 <run_poisson+0x631>
 ab1:	e8 00 00 00 00       	call   ab6 <run_poisson+0x636>
 ab6:	e9 55 ff ff ff       	jmp    a10 <run_poisson+0x590>
 abb:	e8 00 00 00 00       	call   ac0 <run_poisson+0x640>
 ac0:	80 7c 24 48 00       	cmpb   $0x0,0x48(%rsp)
 ac5:	75 a1                	jne    a68 <run_poisson+0x5e8>
 ac7:	4c 89 ef             	mov    %r13,%rdi
 aca:	e8 00 00 00 00       	call   acf <run_poisson+0x64f>
 acf:	48 8b 7c 24 18       	mov    0x18(%rsp),%rdi
 ad4:	e8 00 00 00 00       	call   ad9 <run_poisson+0x659>
 ad9:	48 89 ef             	mov    %rbp,%rdi
 adc:	e8 00 00 00 00       	call   ae1 <run_poisson+0x661>
 ae1:	48 8b 7c 24 20       	mov    0x20(%rsp),%rdi
 ae6:	e8 00 00 00 00       	call   aeb <run_poisson+0x66b>
 aeb:	48 8b 7c 24 08       	mov    0x8(%rsp),%rdi
 af0:	e8 00 00 00 00       	call   af5 <run_poisson+0x675>
 af5:	48 8b 7c 24 10       	mov    0x10(%rsp),%rdi
 afa:	e8 00 00 00 00       	call   aff <run_poisson+0x67f>
 aff:	48 8b 7c 24 58       	mov    0x58(%rsp),%rdi
 b04:	e8 00 00 00 00       	call   b09 <run_poisson+0x689>
 b09:	e9 02 ff ff ff       	jmp    a10 <run_poisson+0x590>
 b0e:	48 89 ef             	mov    %rbp,%rdi
 b11:	e8 00 00 00 00       	call   b16 <run_poisson+0x696>
 b16:	ba 1c 00 00 00       	mov    $0x1c,%edx
 b1b:	be 01 00 00 00       	mov    $0x1,%esi
 b20:	48 8b 0d 00 00 00 00 	mov    0x0(%rip),%rcx        # b27 <run_poisson+0x6a7>
 b27:	48 8d 3d 00 00 00 00 	lea    0x0(%rip),%rdi        # b2e <run_poisson+0x6ae>
 b2e:	e8 00 00 00 00       	call   b33 <run_poisson+0x6b3>
 b33:	bf 01 00 00 00       	mov    $0x1,%edi
 b38:	e8 00 00 00 00       	call   b3d <run_poisson+0x6bd>
 b3d:	e8 00 00 00 00       	call   b42 <run_poisson+0x6c2>
 b42:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
 b48:	48 8b 3d 00 00 00 00 	mov    0x0(%rip),%rdi        # b4f <run_poisson+0x6cf>
 b4f:	31 c0                	xor    %eax,%eax
 b51:	89 d9                	mov    %ebx,%ecx
 b53:	be 01 00 00 00       	mov    $0x1,%esi
 b58:	48 8d 15 00 00 00 00 	lea    0x0(%rip),%rdx        # b5f <run_poisson+0x6df>
 b5f:	89 5c 24 2c          	mov    %ebx,0x2c(%rsp)
 b63:	e8 00 00 00 00       	call   b68 <run_poisson+0x6e8>
 b68:	85 db                	test   %ebx,%ebx
 b6a:	74 2a                	je     b96 <run_poisson+0x716>
 b6c:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
 b70:	48 8b 5c 24 08       	mov    0x8(%rsp),%rbx
 b75:	48 8b 6c 24 30       	mov    0x30(%rsp),%rbp
 b7a:	83 e8 01             	sub    $0x1,%eax
 b7d:	48 8d 5c c3 08       	lea    0x8(%rbx,%rax,8),%rbx
 b82:	48 8b 7d 00          	mov    0x0(%rbp),%rdi
 b86:	31 f6                	xor    %esi,%esi
 b88:	48 83 c5 08          	add    $0x8,%rbp
 b8c:	e8 00 00 00 00       	call   b91 <run_poisson+0x711>
 b91:	48 39 dd             	cmp    %rbx,%rbp
 b94:	75 ec                	jne    b82 <run_poisson+0x702>
 b96:	48 8b 7c 24 20       	mov    0x20(%rsp),%rdi
 b9b:	e8 00 00 00 00       	call   ba0 <run_poisson+0x720>
 ba0:	48 8b 7c 24 08       	mov    0x8(%rsp),%rdi
 ba5:	e8 00 00 00 00       	call   baa <run_poisson+0x72a>
 baa:	48 8b 7c 24 10       	mov    0x10(%rsp),%rdi
 baf:	e8 00 00 00 00       	call   bb4 <run_poisson+0x734>
 bb4:	48 8b 7c 24 50       	mov    0x50(%rsp),%rdi
 bb9:	e8 00 00 00 00       	call   bbe <run_poisson+0x73e>
 bbe:	48 8b 7c 24 58       	mov    0x58(%rsp),%rdi
 bc3:	e8 00 00 00 00       	call   bc8 <run_poisson+0x748>
 bc8:	bf 01 00 00 00       	mov    $0x1,%edi
 bcd:	e8 00 00 00 00       	call   bd2 <run_poisson+0x752>
