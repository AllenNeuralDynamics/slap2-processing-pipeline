process SLAP2_SMOKE_TEST {
    tag "${meta.id}"
    label 'process_single'
    label 'slap2_processing'

    input:
    tuple val(meta), path(session_dir, stageAs: 'input/*')

    output:
    tuple val(meta), path("smoke_test"), emit: results
    path "versions.yml"                , emit: versions

    script:
    def args = task.ext.args ?: ''
    """
    slap2-smoke-test \\
        --input_dir=input \\
        --output_dir=smoke_test \\
        ${args}

    cat <<-END_VERSIONS > versions.yml
    "${task.process}":
        slap2-processing: \$(python -c 'from importlib.metadata import version; print(version("slap2-processing-library"))')
    END_VERSIONS
    """

    stub:
    """
    mkdir -p smoke_test
    touch smoke_test/smoke_test.json
    echo '"${task.process}": {slap2-processing: stub}' > versions.yml
    """
}
