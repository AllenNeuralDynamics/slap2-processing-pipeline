process SLAP2_MOTION_CORRECTION {
    tag "${meta.id}"
    label 'slap2_processing'
    label 'process_gpu'
    label 'gpu'

    input:
    tuple val(meta), path(trial_table, stageAs: 'table/*'), path(session_dir, stageAs: 'input/*')

    output:
    tuple val(meta), path("trial_table.h5"), path("motion_correction"), emit: results
    path "versions.yml"                                               , emit: versions

    script:
    def args = task.ext.args ?: ''
    """
    export CO_CPUS=${task.cpus}
    export CO_MEMORY=${task.memory ? task.memory.toBytes() : ''}

    run-motion-correction \\
        --trial_table_path="${trial_table}" \\
        --device="cuda" \\
        ${args}

    cat <<-END_VERSIONS > versions.yml
    "${task.process}":
        slap2-processing: \$(python -c 'from importlib.metadata import version; print(version("slap2-processing"))')
    END_VERSIONS

    cp -L table/trial_table.h5 .
    """

    stub:
    """
    mkdir motion_correction
    touch trial_table.h5
    echo '"${task.process}": {slap2-processing: stub}' > versions.yml
    """
}
