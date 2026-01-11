


constants	:= modify

SOURCES		:=  src
BUILD		:= build

PREFIX		:=	arm-none-eabi-
CC	:=	$(PREFIX)gcc
OBJCOPY := arm-none-eabi-objcopy



ARCH	:=	-mthumb -mthumb-interwork

CFLAGS	:=	-O3\
		-mcpu=arm7tdmi -mtune=arm7tdmi\
 		-fomit-frame-pointer\
		-ffast-math \
		$(ARCH)





SFILES		:=$(foreach dir,$(SOURCES),$(wildcard $(dir)/*.s)) 
CFILES :=$(foreach dir,$(SOURCES),$(wildcard $(dir)/*.c))

export OFILES_CSOURCES := $(CFILES:.c=.o)

export OFILES_SOURCES := $(SFILES:.s=.o) 

export OFILES := $(OFILES_SOURCES)



DEPSDIR	:=	$(CURDIR)/$(BUILD)




# Rule to link the object files into an executable


#---------------------------------------------------------------------------------
$(BUILD):
	@[ -d $@ ] || mkdir -p $@ output
	
#---------------------------------------------------------------------------------
gregrom: $(BUILD) Linker 
	$(CC) -nostdlib build/rom.o build/overlay.o build/pointerschange.o build/m4a_hq_mixer.o build/pcminfo.o -T linker.txt -o output/a.elf

	$(OBJCOPY) -O binary -S output/a.elf output/bn6.gba --set-section-flags .pcminfo=alloc --set-section-flags .SoundMainRamPointerThumb=alloc --set-section-flags .SoundMainRamPointer=alloc

falzarrom:$(BUILD) Linker
	$(CC) -nostdlib build/rom.o build/overlay.o build/pointerschange.o build/m4a_hq_mixer.o build/pcminfo.o -T linkerf.txt -o output/a.elf

	$(OBJCOPY) -O binary -S output/a.elf output/bn6f.gba --set-section-flags .pcminfo=alloc --set-section-flags .SoundMainRamPointerThumb=alloc --set-section-flags .SoundMainRamPointer=alloc


Linker:$(OFILES) 
	
	   	
$(OFILES):%.o: %.s
	$(CC) $< -c  -o $(DEPSDIR)/$(notdir $@)
	




clean:
	@echo clean ...
	@rm -fr $(BUILD)
	@rm -fr output



	


