/ This file contains joysticks support routines for Spectral Sorcery.
/ This is not an original source file, it has been recovered from the binary

/ activate joysticks and kill mouse
/ Define in C as:
/	VOID Init_Sticks(void)

	.globl Init_Sticks_
	.shri

 Init_Sticks_:
	bsr	Get_IKBD_Vectors_
	movea.l	24(a0),a1
	move.l	a1,old_vect
	move.l	$Sticks_Interrupt_, 24(a0)
	move.w	$18,d0
	bsr	Write_to_IKBD_
	move.w	$21,d0
	bsr 	Write_to_IKBD_
	rts

/  Terminate sticks and give CPR to mouse
/ Define in C as:
/	VOID Kill_Sticks(void)

	.globl Kill_Sticks_
	.shri

Kill_Sticks_:
	move.w	$8,d0
	bsr	Write_to_IKBD_
	bsr	Get_IKBD_Vectors_
	movea.l	old_vect,a1
	move.l	a1,24(a0)
	rts

/ Get IKBD vector table
	.globl Get_IKBD_Vectors_
	.shri

Get_IKBD_Vectors_:
	move.w	$34, -(sp)
	trap	$14
	adda.l	$2, sp
	movea.l	d0, a0
	rts

	.globl Write_to_IKBD_
	.shri

Write_to_IKBD_:
	move.w	d0,-(sp)
	move.w	$4,-(sp)
	move.w	$3,-(sp)
	trap	$13
	adda.l	$6,sp
	rts

	.globl Sticks_Interrupt_
	.shri

Sticks_Interrupt_:
	lea 	sticks_data,a1
	move.b 	(a0),d1
	move.b 	d1,(a1)
	move.b 	1(a0),d1
	move.b 	d1,1(a1)
	st	updated
	rts


/ Define in C as:
/	char Stick(which)

	.globl Stick_
	.shri

Stick_:
	move.w	$22,d0
	clr.b	updated
	bsr	Write_to_IKBD_
Wait_for_Sticks:
	tst.b	updated
	beq	Wait_for_Sticks
	move.w	sticks_data,d0
	move.w	4(sp),d1
	bmi.s	Stick_Error
	andi.w	$1,d1
	bne.s	Get_Stick0
	lsr.w	$8,d0
Get_Stick0:
	andi.w	$255,d0
Stick_Error:
	rts

	.bssd
	.even
old_vect:	.blkl	1	/ backup of old joystick vector ($12be8)
sticks_data:	.blkw	1	/ bitfield of sticks states ($12bec)
updated:	.blkb	1	/ set in joystick interrupt ($12bee)
