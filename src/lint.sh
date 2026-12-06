#!/bin/sh
# Smyana's lint: every Lobster file of ours is in lobsterfmt's layout, and our files compile with no warnings.
#   src/lint.sh [--fix]    --fix writes the formatting (warnings are still yours to fix). Exit 1 on anything found.
#   Lobster as play.sh finds it (tools/lobster.sh), with lobsterfmt beside it.
# Warnings in Creel's files are Creel's to fix (its check.sh), so only files under src/ count here.
# "use `let` to declare x" doesn't count when another program assigns x (run_check.lobster doesn't see smyana.lobster set hour_force).
cd "$(dirname "$0")" || exit 1
LOBSTER="$(../tools/lobster.sh fmt)" || exit 1
export LOBSTER
LOBSTERFMT="${LOBSTERFMT:-$(dirname "$LOBSTER")/lobsterfmt}"
PROGRAMS="smyana.lobster run_check.lobster"
out="$(mktemp)"
# lobsterfmt reads a whole program but takes no --import, so each is read through a wrapper whose `import from` lines
# are the creel command's import path (tools/creel.sh imports), and only our own files in it are formatted.
IMPORTS="$(../tools/creel.sh imports)" || exit 1
trap 'rm -f "$out" .lint_*.lobster' EXIT
for prog in $PROGRAMS; do
	w=".lint_$prog"
	{
		for d in $IMPORTS; do [ "$d" = "--import" ] || echo "import from \"$d\""; done
		echo "import ${prog%.lobster}"
	} > "$w"
	ours="$prog"
	[ "$prog" = "smyana.lobster" ] && ours="$prog $(find smyana hooks gen -name '*.lobster' | sort | tr '\n' ' ')"
	if [ "$1" = "--fix" ]; then
		"$LOBSTERFMT" -w -program "$w" $ours >> "$out" 2>&1
	else
		"$LOBSTERFMT" -l -program "$w" $ours 2>&1 | sed 's/^/not formatted: /' >> "$out"
	fi
done
for prog in $PROGRAMS; do
	creel lobster --compile-only "$prog" 2>&1 | grep 'warning:\|error:' | while IFS= read -r line; do
		file="${line%%(*}"
		[ -f "$file" ] || continue
		name="$(printf '%s\n' "$line" | sed -n 's/.*use `let` to declare `\([a-zA-Z0-9_]*\)`.*/\1/p')"
		# gen/reset.lobster sets every global back, so it doesn't count as assigning one.
		if [ -n "$name" ] && grep -rhE --include='*.lobster' --exclude-dir=gen "(^|[^.a-zA-Z0-9_])$name *(=[^=]|\+=|-=|\*=|/=|\+\+|--)" . |
			grep -vqE "^ *var $name *="; then
			continue
		fi
		printf '%s\n' "$line"
	done >> "$out"
done
sort -u "$out"
n="$(sort -u "$out" | wc -l | tr -d ' ')"
echo "lint: $n problems"
[ "$n" = 0 ]
