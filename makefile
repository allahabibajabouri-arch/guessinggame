
.PHONY: all

all:
	@echo "# Guessing Game" > README.md
	@echo "" >> README.md
	@echo "A Bash game that asks the user to guess the number of files in the current directory." >> README.md
	@echo "" >> README.md
	@echo "## Date and time" >> README.md
	@date >> README.md
	@echo "" >> README.md
	@echo "## Number of lines in guessinggame.sh" >> README.md
	@wc -l < guessinggame.sh >> README.md
	@echo "" >> README.md
	@echo "## How to play" >> README.md
	@echo "Run: bash guessinggame.sh" >> README.md
				