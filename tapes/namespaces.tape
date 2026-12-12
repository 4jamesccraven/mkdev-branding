Output ../../assets/namespaces.gif

Require mk

Set Shell "zsh"
Set Theme "GitHub Dark"
Set FontSize 32
Set FontFamily "Hack"
Set Columns 80
Set Height 600

Hide
# Use a wrapper that suppresses output for the first two invocations...
Type "mk rm -r python" Enter
Type "source ../namespaces.zsh; clear" Enter
Sleep 100ms
Show

Type "mk imprint python::script" Sleep 100ms Enter
Type "mk imprint python::library" Sleep 100ms Enter
Enter
Type "mk list --no-description" Sleep 200ms Enter

Sleep 4900ms
