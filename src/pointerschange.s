.section .SoundMainRamPointerThumb
.word OverlayandCallSound+1


.section .SoundMainRamPointer
.word overlayfixer
.word SoundMainOverlay
.word dumpsize2
//.word wramfreespace

.end

