function sourcepack --description 'Pack source files into one clean text dump'
    if test (count $argv) -lt 1
        echo "Usage: sourcepack <file_or_directory>... [--output output.txt]"
        return 1
    end

    set -l targets
    set -l output_file ""
    set -l parsing_output false

    for argument in $argv
        if test "$parsing_output" = true
            set output_file "$argument"
            set parsing_output false
        else if test "$argument" = "--output"
            set parsing_output true
        else
            set -a targets "$argument"
        end
    end

    if test "$parsing_output" = true
        echo "Error: --output requires a filename."
        return 1
    end

    if test (count $targets) -eq 0
        echo "Error: no input targets provided."
        return 1
    end

    set -l excluded_dirs \
        .git node_modules .venv venv __pycache__ \
        build dist target .cache .pytest_cache \
        .mypy_cache .ruff_cache .next .nuxt \
        .idea .vscode

    set -l allowed_extensions \
        qml js mjs cjs ts py sh fish bash zsh \
        c h hh hpp hxx cc cpp cxx cmake \
        txt md rst toml yaml yml json xml \
        ini conf cfg desktop service \
        css scss sass html sql rs go rb lua \
        nix makefile gradle properties

    set -l collected_files
    set -l target_roots

    for target in $targets
        if not test -e "$target"
            echo "Error: '$target' does not exist."
            return 1
        end

        set -l absolute_target (realpath "$target")

        if test -f "$absolute_target"
            set -a collected_files "$absolute_target"
            set -a target_roots (dirname "$absolute_target")
        else if test -d "$absolute_target"
            set -a target_roots "$absolute_target"

            set -l found_files (
                find "$absolute_target" \
                    \( -type d \( -name .git -o -name node_modules \
                        -o -name .venv -o -name venv \
                        -o -name build -o -name dist \
                        -o -name target -o -name .cache \
                        -o -name __pycache__ \) -prune \) \
                    -o -type f -print
            )

            if test $status -ne 0
                echo "Error: failed to scan '$target'."
                return 1
            end

            for found_file in $found_files
                set -l extension (string lower -- (string split -r -m 1 . -- "$found_file")[-1])
                set -l filename (basename "$found_file")

                if contains -- "$extension" $allowed_extensions; or \
                    string match -qi 'makefile' "$filename"
                    set -a collected_files "$found_file"
                end
            end
        else
            echo "Error: '$target' is not a regular file or directory."
            return 1
        end
    end

    set collected_files (printf '%s\n' $collected_files | sort -u)

    if test -z "$output_file"
        set -l first_root (realpath "$targets[1]")
        set -l output_name (basename "$first_root")
        set output_file "$output_name"_source.txt
    end

    set -l output_dir (dirname (realpath -m "$output_file"))

    if not test -d "$output_dir"
        echo "Error: output directory does not exist: $output_dir"
        return 1
    end

    set -l absolute_output (realpath -m "$output_file")
    set -l temporary_output (mktemp "$output_dir/.sourcepack.XXXXXX")
    or return 1

    set -l file_count 0
    set -l skipped_count 0

    for source_file in $collected_files
        if test "$source_file" = "$absolute_output"
            continue
        end

        set -l relative_path "$source_file"

        for root in $target_roots
            set -l absolute_root (realpath "$root")

            if string match -q "$absolute_root/*" "$source_file"
                set relative_path (string replace "$absolute_root/" "" "$source_file")
                break
            end
        end

        set -l mime_info (file -b --mime-type --mime-encoding "$source_file")
        or begin
            echo "Error: could not inspect '$source_file'"
            rm -f "$temporary_output"
            return 1
        end

        set -l file_encoding (string split ' ' -- "$mime_info")[2]
        set -l file_type (string split ' ' -- "$mime_info")[1]

        begin
            echo "================================================================================"
            echo "FILE      : $relative_path"
            echo "LOCATION  : $source_file"
            echo "FILE TYPE : $file_type"
            echo "================================================================================"

            if not test -s "$source_file"
                echo "[EMPTY FILE]"
            else if test "$file_encoding" = binary
                echo "[BINARY FILE SKIPPED]"
                set skipped_count (math "$skipped_count + 1")
            else
                cat "$source_file"
                or begin
                    echo "Error: could not read '$source_file' >&2"
                    rm -f "$temporary_output"
                    return 1
                end
            end

            echo
            echo
        end >> "$temporary_output"

        set file_count (math "$file_count + 1")
    end

    if not mv -f "$temporary_output" "$output_file"
        echo "Error: could not finalize output."
        rm -f "$temporary_output"
        return 1
    end

    echo "Done! Packed $file_count file(s), skipped $skipped_count binary file(s)."
    echo "Output: $output_file"
end
