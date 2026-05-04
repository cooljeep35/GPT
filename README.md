# GPT

## Public data manifest

This repository includes a manifest describing external public datasets and bundled local demo assets used for genome-painting and probe-design workflows.

- Manifest file: `manifests/public_data_manifest.tsv`
- Download helper: `scripts/fetch_public_data.sh`

### Notes

- Large public genomes are **not** bundled in the repository.
- The helper script downloads NCBI assembly `GCA_020739565.1` when the `datasets` CLI is installed.
- NGDC/GWH assets are accession-based and may require manual portal retrieval depending on current access workflows.
