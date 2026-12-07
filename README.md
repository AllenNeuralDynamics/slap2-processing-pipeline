# slap2-processing-pipeline

Nextflow pipeline for SLAP2 sessions, using steps from
[slap2-processing](https://github.com/AllenNeuralDynamics/slap2-processing).

```bash
nextflow run pipeline/main.nf -profile docker --input data --outdir results
```

Profiles: `standard` (Code Ocean, the default), `docker`, `slurm`, `test`.
