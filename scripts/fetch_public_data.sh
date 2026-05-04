#!/usr/bin/env bash
set -euo pipefail

# This script is a manifest-driven template. Full genomes are GB-scale and are not bundled.
# Requirements: NCBI datasets CLI for NCBI assemblies; wget/curl; optional NGDC/GWH manual download if accession requires portal interaction.

OUT=${1:-public_data}
mkdir -p "$OUT"

# Pearl millet PI537069 / Cenchrus americanus assembly used in the manuscript context.
# NCBI Datasets page: https://www.ncbi.nlm.nih.gov/datasets/genome/GCA_020739565.1/
if command -v datasets >/dev/null 2>&1; then
  datasets download genome accession GCA_020739565.1 --include genome,gff3,gtf,protein,cds,seq-report --filename "$OUT/GCA_020739565.1_dataset.zip"
else
  echo "Install NCBI datasets CLI to download GCA_020739565.1" >&2
fi

# JUJUNCAO/Cenchrus fungigraminus genome assembly and annotation are reported under GWHBWDX00000000.1, PRJCA013426.
# Use the NGDC GWH portal for current URLs and cite the accession in the manifest.
echo "JUJUNCAO assembly: GWHBWDX00000000.1; project: PRJCA013426; portal: https://ngdc.cncb.ac.cn/gwh" > "$OUT/JUJUNCAO_GWH_accession.txt"
