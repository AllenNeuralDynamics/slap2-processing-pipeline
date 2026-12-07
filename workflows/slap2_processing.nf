/*
 * SLAP2 processing steps. One task per session.
 */

include { SLAP2_SMOKE_TEST } from '../modules/local/slap2/smoke_test/main'

workflow SLAP2_PROCESSING {

    take:
    ch_sessions // channel: [ val(meta), path(session_dir) ]

    main:
    SLAP2_SMOKE_TEST(ch_sessions)

    emit:
    results  = SLAP2_SMOKE_TEST.out.results  // channel: [ val(meta), path(dir) ]
    versions = SLAP2_SMOKE_TEST.out.versions // channel: path(versions.yml)
}
