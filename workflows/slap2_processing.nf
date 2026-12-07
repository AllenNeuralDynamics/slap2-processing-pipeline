/*
 * SLAP2 processing steps. One task per session.
 */

include { SLAP2_PLACEHOLDER } from '../modules/local/slap2/placeholder/main'

workflow SLAP2_PROCESSING {

    take:
    ch_sessions // channel: [ val(meta), path(session_dir) ]

    main:
    SLAP2_PLACEHOLDER(ch_sessions)

    emit:
    results  = SLAP2_PLACEHOLDER.out.results  // channel: [ val(meta), path(dir) ]
    versions = SLAP2_PLACEHOLDER.out.versions // channel: path(versions.yml)
}
