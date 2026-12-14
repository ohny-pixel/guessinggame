.PHONY: all FORCE

all: README.md

README.md: guessinggame.sh FORCE
	@echo "# Guessing Game Project" > README.md
	@echo "" >> README.md
	@echo "## Date and Time" >> README.md
	@date >> README.md
	@echo "" >> README.md
	@echo "## Lines of Code" >> README.md
	@echo "The guessinggame.sh file contains $$(wc -l < guessinggame.sh) lines of code." >> README.md

FORCE:
