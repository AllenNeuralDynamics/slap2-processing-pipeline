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

Steps, run in order for each session:

1. `SLAP2_BUILD_TRIALS` runs `build-trials` on the session's raw `.dat` files and writes
   `<outdir>/<session>/trial_table.h5`.
2. `SLAP2_MOTION_CORRECTION` runs `run-motion-correction --device=cuda` on the trial table output from step 1. GPU is required for this step.

Extra command-line arguments for either step can be set with `ext.args` for its process in
`pipeline/conf/modules.config`.

## SLURM

- Large or reused sessions: download first (`aws s3 sync --no-sign-request`) and pass the folder;
  local folders are linked into tasks, S3 sessions are copied.
- Pull the image once before runs that share an Apptainer cache (`apptainer pull`); concurrent
  pulls can fail with `Stale file handle`. A cached `dev` image is not refreshed when `dev` moves.
- On ACL-only storage, where new files show `----------+`, add an inherited owner entry to the work
  directory and the clone: `nfs4_setfacl -R -a 'A:fd:OWNER@:rwaDdxtTnNcCoy' <dir>`.
- Submit the head job on a partition without a one-job-per-user limit, with time for the whole run.
- Tasks labelled `process_gpu` request `--gres=gpu:1`; set `GPU_CLUSTER_OPTIONS` to choose a model.
