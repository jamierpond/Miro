#!/usr/bin/env bash
# Shows that a free reflectValue overload for std::vector<float> is used or
# skipped depending on link order, when one source file includes the format
# header and another does not. Both files instantiate Sound::reflect; the
# linker keeps one copy for the whole program.
#
# Usage: run.sh <Miro build directory, already built>
set -euo pipefail

buildDirectory=$(cd "$1" && pwd)
here=$(cd "$(dirname "$0")" && pwd)
output=$(mktemp -d)
trap 'rm -rf "$output"' EXIT

compiler=$(grep -o '"command": "[^ ]*' "$buildDirectory/compile_commands.json" | head -1 | cut -d'"' -f4)
includes=$(grep -oE '(-I|-isystem )[^ "]*' "$buildDirectory/compile_commands.json" | sort -u | tr '\n' ' ')
libraries=$(find "$buildDirectory" -name '*.a' | grep -vi 'nanotest\|benchmark' | tr '\n' ' ')

for optimisation in -O0 -O2; do
    for source in SaveWithoutFormatHeader SaveWithFormatHeader Main; do
        # shellcheck disable=SC2086
        "$compiler" -std=c++20 "$optimisation" $includes -c "$here/$source.cpp" -o "$output/$source.o"
    done

    # shellcheck disable=SC2086
    "$compiler" "$output/SaveWithoutFormatHeader.o" "$output/SaveWithFormatHeader.o" "$output/Main.o" \
        $libraries $libraries -o "$output/withoutFirst"
    echo "$optimisation, file without the header linked first: $("$output/withoutFirst")"

    # shellcheck disable=SC2086
    "$compiler" "$output/SaveWithFormatHeader.o" "$output/SaveWithoutFormatHeader.o" "$output/Main.o" \
        $libraries $libraries -o "$output/withFirst"
    echo "$optimisation, file with the header linked first:    $("$output/withFirst")"
done
