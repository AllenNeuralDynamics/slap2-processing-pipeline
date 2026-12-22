process SLAP2_BUILD_TRIALS {
    tag "${meta.id}"
    label 'process_single'
    label 'slap2_processing'

    input:
    tuple val(meta), path(session_dir, stageAs: 'input/*')

    output:
    tuple val(meta), path("trial_table.h5")                    , emit: trial_table
    tuple val(meta), path("trial_table_untrimmed.h5", optional: true), emit: trial_table_untrimmed
    path "versions.yml"                                        , emit: versions

    script:
    def args = task.ext.args ?: ''
    """
    export CO_CPUS=${task.cpus}
    export CO_MEMORY=${task.memory ? task.memory.toBytes() : ''}

    build-trials \\
        --input_dir="${session_dir}" \\
        --output_dir=. \\
        ${args}

    cat <<-END_VERSIONS > versions.yml
    "${task.process}":
        slap2-processing: \$(python -c 'from importlib.metadata import version; print(version("slap2-processing"))')
    END_VERSIONS
    """

    stub:
    """
    touch trial_table.h5
    touch trial_table_untrimmed.h5
    echo '"${task.process}": {slap2-processing: stub}' > versions.yml
    """
}
