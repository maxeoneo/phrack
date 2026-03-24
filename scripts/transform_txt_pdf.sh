#!/bin/bash

keep_style=false
while getopts "k" opt; do
    case $opt in
        k) keep_style=true ;;
    esac
done
shift $((OPTIND - 1))

format_start=""
format_end=""
pandoc_from="markdown"
if $keep_style; then
    format_start='~~~'
    format_end='~~~'
    pandoc_from="markdown"
fi

mkdir -p pdf

for f in */; do
    dir="${f%/}"
    echo "Starting with $dir"
    [[ "$dir" = "pdf" || "$dir" = "scripts" ]] && continue

    txt_files=()
    while IFS= read -r tf; do
        txt_files+=("$tf")
    done < <(ls "$dir"/*.txt 2>/dev/null | sort -V)

    echo "Number of files to convert: ${#txt_files[@]}"
    if [ ${#txt_files[@]} -gt 0 ]; then
        tmpdir=$(mktemp -d)
        combined="$tmpdir/combined.md"

        # YAML metadata block for the PDF title
        printf -- '---\ntitle: "%s"\n---\n\n' "$dir" > "$combined"

        for tf in "${txt_files[@]}"; do
            article_num="${tf##*/}"
            article_num="${article_num%.txt}"

            printf '# Article %s\n\n%s\n' "$article_num" "$format_start" >> "$combined"
            awk '/^-+$/{print ""} {print}' "$tf" >> "$combined"
            printf '\n%s\n\n' "$format_end" >> "$combined"
        done

        pandoc "$combined" \
            --from="$pandoc_from" \
            --pdf-engine=weasyprint \
            --toc \
            --toc-depth=1 \
            -o "pdf/${dir}.pdf"

        rm -rf "$tmpdir"
    fi
done