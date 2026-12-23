#!/bin/sh
# Checks that every rule ID in specs/README.md is referenced in the formal spec and in the code.
# Usage: ./check_trace.sh
dir=$(dirname "$0")
no_contract="T6"   # rules that are properties of the spec, with no contract of their own

rules=$(sed -n 's/^- \*\*\(T[0-9][0-9]*\)\..*/\1/p' "$dir/specs/README.md")
if [ -z "$rules" ]; then
    echo "no rule IDs found in specs/README.md" >&2
    exit 1
fi

failed=0
for r in $rules; do
    in_spec=no
    in_code=no
    grep -qw "$r" "$dir/specs/Lib.antt" && in_spec=yes
    grep -qw "$r" "$dir/src/lib.rt" && in_code=yes
    case " $no_contract " in *" $r "*) in_code=yes ;; esac
    if [ "$in_spec" = yes ] && [ "$in_code" = yes ]; then
        status=ok
    else
        status=MISSING
        failed=1
    fi
    printf '%-4s spec:%-4s code:%-4s %s\n' "$r" "$in_spec" "$in_code" "$status"
done
exit $failed
