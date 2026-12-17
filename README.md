# slap2-processing-pipeline

Nextflow pipeline for SLAP2 sessions, using steps from
[slap2-processing](https://github.com/AllenNeuralDynamics/slap2-processing).

```bash
nextflow run pipeline/main.nf -profile docker --input data --outdir results --container_tag dev
```

The image tag defaults to the pipeline version; `--container_tag` overrides it.

Profiles: `standard` (Code Ocean, the default), `docker`, `slurm`, `test`. On Code Ocean this
repository runs as [this pipeline](https://codeocean.allenneuraldynamics.org/capsule/3238267/tree).

`--input` is a session directory or a directory of sessions, local or `s3://`.

Steps: `SLAP2_BUILD_TRIALS` runs `build-trials` on each session's raw `.dat` files and writes
`<outdir>/<session>/trial_table.h5`; the smoke tests check the CPU and GPU images.

## SLURM

- Large or reused sessions: download first (`aws s3 sync --no-sign-request`) and pass the folder;
  local folders are linked into tasks, S3 sessions are copied.
- Pull the image once before runs that share an Apptainer cache (`apptainer pull`); concurrent
  pulls can fail with `Stale file handle`. A cached `dev` image is not refreshed when `dev` moves.
- On ACL-only storage, where new files show `----------+`, add an inherited owner entry to the work
  directory and the clone: `nfs4_setfacl -R -a 'A:fd:OWNER@:rwaDdxtTnNcCoy' <dir>`.
- Submit the head job on a partition without a one-job-per-user limit, with time for the whole run.
- Tasks labelled `process_gpu` request `--gres=gpu:1`; set `GPU_CLUSTER_OPTIONS` to choose a model.
