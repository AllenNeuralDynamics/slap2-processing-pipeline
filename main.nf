#!/usr/bin/env nextflow
/*
 * AllenNeuralDynamics/slap2-processing-pipeline
 *
 * --input is a directory whose session subdirectories each hold a data_description.json.
 */

include { validateParameters } from 'plugin/nf-schema'
include { SLAP2_PROCESSING   } from './workflows/slap2_processing'

workflow {
    validateParameters()

    ch_sessions = channel
        .fromPath("${params.input}/*/data_description.json")
        .ifEmpty { error("No session directories with a data_description.json under ${params.input}") }
        .map { description -> [[id: description.parent.name], description.parent] }

    SLAP2_PROCESSING(ch_sessions)
}
