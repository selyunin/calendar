TARGET := calendar
MAKE := Makefile

all:
	pdflatex $(TARGET).tex

view:
	@evince $(TARGET).pdf &

.PHONY: clean cleanall
cleanall:
	@rm -f $(TARGET).log $(TARGET).aux $(TARGET).pdf $(TARGET).out $(TARGET).bbl $(TARGET).blg $(TARGET).toc

clean:
	@rm -f $(TARGET).log $(TARGET).aux $(TARGET).out $(TARGET).bbl $(TARGET).blg $(TARGET).toc $(TARGET).nav $(TARGET).snm 

cleanbackup:
	@rm -f $(TARGET).tex.backup $(TARGET).tex~ $(MAKE)~
	@rm -f .$(TARGET)*~ .$(MAKE)*~
