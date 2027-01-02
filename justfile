[private]
default:
    @just --list

[doc('Start Zensical dev server (live reload)')]
serve *args:
    uv run --no-project --with-requirements requirements.txt zensical serve {{ args }}
