process SLAP2_SMOKE_TEST_CPU {
    tag "${meta.id}"
    label 'process_single'
    label 'slap2_processing'

    input:
    tuple val(meta), path(session_dir, stageAs: 'input/*')

    output:
    tuple val(meta), path("${prefix}"), emit: results
    path "versions.yml"               , emit: versions

    script:
    def args = task.ext.args ?: ''
    prefix = task.ext.prefix ?: 'smoke_test_cpu'
    """
    export CO_CPUS=${task.cpus}
    export CO_MEMORY=${task.memory ? task.memory.toBytes() : ''}

    slap2-smoke-test \\
        --input_dir="${session_dir}" \\
        --output_dir=${prefix} \\
        ${args}

    cat <<-END_VERSIONS > versions.yml
    "${task.process}":
        slap2-processing: \$(python -c 'from importlib.metadata import version; print(version("slap2-processing"))')
    END_VERSIONS
    """

    stub:
    prefix = task.ext.prefix ?: 'smoke_test_cpu'
    """
    mkdir -p ${prefix}
    touch ${prefix}/smoke_test.json
    echo '"${task.process}": {slap2-processing: stub}' > versions.yml
    """
}
