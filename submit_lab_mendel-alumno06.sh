#!/usr/bin/bash
#SBATCH -p hpc-bio-mendel
#SBATCH --job-name=cut_alumno06
#SBATCH -D /home/alumno06/lab-git
#SBATCH --ntasks=4
#SBATCH --cpus-per-task=1
#SBATCH --time=00:10:00
#SBATCH --output=slurm-%j.out
#SBATCH --error=slurm-%j.err

set -euo pipefail

SAMPLES=("Sample1.fastq" "Sample2.fastq" "Sample3.fastq" "Sample4.fastq")

# 1. Ejecutar los 4 cortes en paralelo (1 proceso por fichero)
for sample in "${SAMPLES[@]}"; do
    ./file-cut.sh "$sample" "${sample}.tmp" &
done

# Esperar a que terminen los 4 procesos paralelos
wait

# 2. Renombrar los ficheros recortados para actualizar los originales
for sample in "${SAMPLES[@]}"; do
    mv "${sample}.tmp" "$sample"
done
