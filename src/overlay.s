
.equ stackoffset, 0x3C
.syntax unified
.cpu arm7tdmi

    /* globals */
 .global OverlayandCallSound
 
 .thumb
 .thumb_func
 
 OverlayandCallSound:
 ldr r1,=overlayloc
 ldr r0,=locofsoundmain
 ldr r2,=dumpsize
 svc 0xC
 
 ldr r3,=OverLayOldFuncs+1
 str r3,[sp,#stackoffset]
 ldr r3,=SoundMainRAM+1
 bx r3
 .pool
 
 
 OverLayOldFuncs:
 ldr r1,=overlayloc
 ldr r0,=oldoverlayloc
 ldr r2,=dumpsize
 svc 0xC
 ldr r0,=soundmainfinished
 bx r0
 .pool
 
 