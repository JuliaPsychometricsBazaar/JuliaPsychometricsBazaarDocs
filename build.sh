#!/bin/sh
set -eu
cd "$(dirname "$0")"

for project in docs aggregate; do
    julia --project="$project" -e 'using Pkg; Pkg.instantiate(; allow_autoprecomp = false)'
    julia --project="$project" "$project/make.jl"
done
