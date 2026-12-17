#!/usr/bin/env nextflow

include { validateParameters } from 'plugin/nf-schema'
include { SLAP2_PROCESSING   } from './workflows/slap2_processing'

workflow {
    validateParameters()

    def input = params.input.toString().replaceAll('/+$', '')
    def pattern = file("${input}/data_description.json").exists()
        ? "${input}/data_description.json"
        : "${input}/*/data_description.json"

    ch_sessions = channel
        .fromPath(pattern)
        .ifEmpty { error("No session directories with a data_description.json under ${params.input}") }
        .map { description -> [[id: description.parent.name], description.parent] }

    SLAP2_PROCESSING(ch_sessions)
}
