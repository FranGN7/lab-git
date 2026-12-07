#!/usr/bin/bash
set -euo pipefail

if [ "$#" -ne 2 ]; then
    echo "Uso: $0 <fichero_entrada.fastq> <fichero_salida_tmp.fastq>" >&2
    exit 1
fi

input_file="$1"
output_file="$2"

if [ ! -f "$input_file" ]; then
    echo "Error: no existe el fichero '$input_file'" >&2
    exit 1
fi

total_lines=$(wc -l < "$input_file")

# Sexta parte superior
cut_lines=$(( total_lines / 6 ))

# Ajustar a múltiplo de 4 para mantener lecturas FASTQ completas
cut_lines=$(( (cut_lines / 4) * 4 ))

# Si el fichero tiene al menos 4 líneas pero el cálculo dio 0, guardar al menos 1 lectura (4 líneas)
if [ "$total_lines" -ge 4 ] && [ "$cut_lines" -eq 0 ]; then
    cut_lines=4
fi

head -n "$cut_lines" "$input_file" > "$output_file"
