Output ../../assets/substitutions.gif

Require mk
Require bat

Set Shell "zsh"
Set Theme "GitHub Dark"
Set FontSize 32
Set FontFamily "Hack"
Set Columns 80
Set Height 600

# Clean up between tape runs.
Hide
Type "rm notes.md" Enter
Type "mk rm notes-recipe" Enter
Type "mk imprint notes-recipe" Enter
Ctrl+L
Show

# Show template
Type "# Before:" Ctrl+C
Type "bat -pp '{{name}}.md'" Enter
Sleep 3s
Ctrl+L

# Create the actual file...
Type "mk evoke --name notes notes-recipe" Sleep 100ms Enter
# ... and show it.
Type "# After:" Ctrl+C
Type "bat -pp notes.md" Enter
Sleep 5s

Hide
Type "rm notes.md" Enter
