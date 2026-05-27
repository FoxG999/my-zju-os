
hello:     file format elf64-littleriscv


Disassembly of section .plt:

0000000000000590 <.plt>:
 590:	00002397          	auipc	t2,0x2
 594:	41c30333          	sub	t1,t1,t3
 598:	a603be03          	ld	t3,-1440(t2) # 1ff0 <.got.plt>
 59c:	fd430313          	addi	t1,t1,-44
 5a0:	a6038293          	addi	t0,t2,-1440
 5a4:	00135313          	srli	t1,t1,0x1
 5a8:	0082b283          	ld	t0,8(t0)
 5ac:	000e0067          	jr	t3

00000000000005b0 <__libc_start_main@plt>:
 5b0:	00002e17          	auipc	t3,0x2
 5b4:	a50e3e03          	ld	t3,-1456(t3) # 2000 <__libc_start_main@GLIBC_2.34>
 5b8:	000e0367          	jalr	t1,t3
 5bc:	00000013          	nop

00000000000005c0 <printf@plt>:
 5c0:	00002e17          	auipc	t3,0x2
 5c4:	a48e3e03          	ld	t3,-1464(t3) # 2008 <printf@GLIBC_2.27>
 5c8:	000e0367          	jalr	t1,t3
 5cc:	00000013          	nop

Disassembly of section .text:

00000000000005d0 <_start>:
 5d0:	022000ef          	jal	5f2 <load_gp>
 5d4:	87aa                	mv	a5,a0
 5d6:	00002517          	auipc	a0,0x2
 5da:	a0253503          	ld	a0,-1534(a0) # 1fd8 <_GLOBAL_OFFSET_TABLE_+0x10>
 5de:	6582                	ld	a1,0(sp)
 5e0:	0030                	addi	a2,sp,8
 5e2:	ff017113          	andi	sp,sp,-16
 5e6:	4681                	li	a3,0
 5e8:	4701                	li	a4,0
 5ea:	880a                	mv	a6,sp
 5ec:	fc5ff0ef          	jal	5b0 <__libc_start_main@plt>
 5f0:	9002                	ebreak

00000000000005f2 <load_gp>:
 5f2:	00002197          	auipc	gp,0x2
 5f6:	21e18193          	addi	gp,gp,542 # 2810 <__global_pointer$>
 5fa:	8082                	ret
 5fc:	0001                	nop

00000000000005fe <deregister_tm_clones>:
 5fe:	00002517          	auipc	a0,0x2
 602:	a1a50513          	addi	a0,a0,-1510 # 2018 <__TMC_END__>
 606:	00002797          	auipc	a5,0x2
 60a:	a1278793          	addi	a5,a5,-1518 # 2018 <__TMC_END__>
 60e:	00a78863          	beq	a5,a0,61e <deregister_tm_clones+0x20>
 612:	00002797          	auipc	a5,0x2
 616:	9be7b783          	ld	a5,-1602(a5) # 1fd0 <_ITM_deregisterTMCloneTable@Base>
 61a:	c391                	beqz	a5,61e <deregister_tm_clones+0x20>
 61c:	8782                	jr	a5
 61e:	8082                	ret

0000000000000620 <register_tm_clones>:
 620:	00002517          	auipc	a0,0x2
 624:	9f850513          	addi	a0,a0,-1544 # 2018 <__TMC_END__>
 628:	00002597          	auipc	a1,0x2
 62c:	9f058593          	addi	a1,a1,-1552 # 2018 <__TMC_END__>
 630:	8d89                	sub	a1,a1,a0
 632:	4035d793          	srai	a5,a1,0x3
 636:	91fd                	srli	a1,a1,0x3f
 638:	95be                	add	a1,a1,a5
 63a:	8585                	srai	a1,a1,0x1
 63c:	c599                	beqz	a1,64a <register_tm_clones+0x2a>
 63e:	00002797          	auipc	a5,0x2
 642:	9aa7b783          	ld	a5,-1622(a5) # 1fe8 <_ITM_registerTMCloneTable@Base>
 646:	c391                	beqz	a5,64a <register_tm_clones+0x2a>
 648:	8782                	jr	a5
 64a:	8082                	ret

000000000000064c <__do_global_dtors_aux>:
 64c:	00002797          	auipc	a5,0x2
 650:	9cc7c783          	lbu	a5,-1588(a5) # 2018 <__TMC_END__>
 654:	e79d                	bnez	a5,682 <__do_global_dtors_aux+0x36>
 656:	1141                	addi	sp,sp,-16
 658:	e406                	sd	ra,8(sp)
 65a:	00002797          	auipc	a5,0x2
 65e:	9867b783          	ld	a5,-1658(a5) # 1fe0 <__cxa_finalize@GLIBC_2.27>
 662:	c791                	beqz	a5,66e <__do_global_dtors_aux+0x22>
 664:	00002517          	auipc	a0,0x2
 668:	9ac53503          	ld	a0,-1620(a0) # 2010 <__dso_handle>
 66c:	9782                	jalr	a5
 66e:	f91ff0ef          	jal	5fe <deregister_tm_clones>
 672:	60a2                	ld	ra,8(sp)
 674:	4785                	li	a5,1
 676:	00002717          	auipc	a4,0x2
 67a:	9af70123          	sb	a5,-1630(a4) # 2018 <__TMC_END__>
 67e:	0141                	addi	sp,sp,16
 680:	8082                	ret
 682:	8082                	ret

0000000000000684 <frame_dummy>:
 684:	bf71                	j	620 <register_tm_clones>

0000000000000686 <main>:
 686:	1141                	addi	sp,sp,-16
 688:	e406                	sd	ra,8(sp)
 68a:	e022                	sd	s0,0(sp)
 68c:	0800                	addi	s0,sp,16
 68e:	00000517          	auipc	a0,0x0
 692:	02250513          	addi	a0,a0,34 # 6b0 <_IO_stdin_used+0x8>
 696:	f2bff0ef          	jal	5c0 <printf@plt>
 69a:	4781                	li	a5,0
 69c:	853e                	mv	a0,a5
 69e:	60a2                	ld	ra,8(sp)
 6a0:	6402                	ld	s0,0(sp)
 6a2:	0141                	addi	sp,sp,16
 6a4:	8082                	ret
