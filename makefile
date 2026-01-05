all: README.md

README.md:
	@echo "# Guessing Game" > README.md
	@echo "" >> README.md
	@echo "## Date" >> README.md
	@echo "Generated at: $$(date)" >> README.md
	@echo "" >> README.md
	@echo "## Code Statistics" >> README.md
	@echo "Number of lines in guessinggame.sh: $$(wc -l < guessinggame.sh)" >> README.md

.PHONY: all
