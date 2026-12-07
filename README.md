# slap2-processing-pipeline

Nextflow pipeline for SLAP2 two-photon imaging sessions, laid out to nf-core conventions. Each
step runs an entry point of [slap2-processing](https://github.com/AllenNeuralDynamics/slap2-processing).

## Usage

```bash
nextflow run AllenNeuralDynamics/slap2-processing-pipeline -profile docker --input data --outdir results
```

`--input` is a directory whose session subdirectories each hold a `data_description.json`.

| Profile | Backend |
| --- | --- |
| `codeocean` | AWS Batch on Code Ocean; reads `/data`, writes `/results` |
| `docker` | Local workstation |
| `slurm` | SLURM with Apptainer; set `--slurm_queue` |
| `test` | Bundled test session; use with `-stub-run` |

Step images are `ghcr.io/allenneuraldynamics/<image>:<container_tag>`, built from
`environment/images.json`. A release runs the images tagged with its version; development runs
pass `--container_tag dev`.

## Layout

| Path | Contents |
| --- | --- |
| `main.nf` | Entry workflow and session discovery |
| `workflows/` | Step wiring |
| `modules/local/` | One process per library entry point |
| `conf/` | Resources and module arguments |
| `nextflow_schema.json` | Parameter schema |
| `environment/` | Step image definition |
