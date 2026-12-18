Output ../../assets/alter.gif

Require mk

Set Shell "zsh"
Set Theme "GitHub Dark"
Set FontSize 32
Set FontFamily "Hack"
Set Columns 80
Set Height 600

Hide
Type "mk delete java" Enter
Type "mk imprint -d 'java script' java::default" Enter
Ctrl+L
Show

Type "mk alter java" Sleep 200ms Enter
Sleep 3s

# Navigate to remove item
# We repeat manually to give a more human feel and give the viewer time to read
Down Sleep 100ms
Down Sleep 100ms
Down Sleep 100ms
Down Sleep 500ms
Enter

Sleep 3s
# Navigate to `oopsie.cpp` and select it
Down Sleep 500ms
Space
Sleep 500ms Enter

Sleep 1s
Down Sleep 100ms
Down Sleep 100ms
Down Sleep 100ms
Down Sleep 100ms
Down Sleep 500ms
Enter
Sleep 3s
Enter           # Save & Exit
Sleep 500ms

Type "mk ls java" Enter
Sleep 3s

Hide
Type "mk delete java" Enter
