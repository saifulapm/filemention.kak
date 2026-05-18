# Regenerate the demo GIF with:  vhs demo.tape   (run from the repo root)
# Requires: vhs, kak, fd, git on PATH.
#
# The tape builds a throwaway sample project and an isolated Kakoune config
# (so your real ~/.config/kak is untouched), then scripts the @ / [@ flow.

Output demo.gif

Set Shell "bash"
Set FontSize 20
Set Width 1100
Set Height 600
Set Padding 18
Set TypingSpeed 75ms
Set CursorBlink false
Set Theme "Catppuccin Mocha"

Hide
Type 'export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH" && R="$PWD" && D=$(mktemp -d) && C=$(mktemp -d) && mkdir -p "$C/kak" "$D/docs" "$D/src" && echo "source $R/rc/filemention.kak" > "$C/kak/kakrc" && echo "usage docs" > "$D/docs/usage.md" && echo "arch notes" > "$D/docs/architecture.md" && echo "fn main(){}" > "$D/src/main.rs" && echo "# Project" > "$D/README.md" && printf "See \n" > "$D/notes.md" && cd "$D" && git init -q && clear'
Enter
Sleep 600ms
Type 'XDG_CONFIG_HOME="$C" kak notes.md'
Enter
Sleep 1800ms
Show

# ── Plain @mention ─────────────────────────────────────────────
Type "A"
Sleep 700ms
Type "@"
Sleep 1300ms
Type "usage"
Sleep 1300ms
Enter
Sleep 900ms
Type " then keep typing"
Sleep 1200ms
Escape
Sleep 1200ms

# ── Markdown-link [@ ───────────────────────────────────────────
Type "o"
Sleep 400ms
Type "Ref ["
Sleep 400ms
Type "@"
Sleep 1300ms
Type "arch"
Sleep 1300ms
Enter
Sleep 900ms
Escape
Sleep 2500ms

Hide
Type ":q!"
Enter
Sleep 800ms
Type 'cd / && rm -rf "$D" "$C"'
Enter
Show
