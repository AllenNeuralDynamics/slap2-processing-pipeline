include { SLAP2_SMOKE_TEST } from '../modules/local/slap2/smoke_test/main'

workflow SLAP2_PROCESSING {

    take:
    ch_sessions

    main:
    SLAP2_SMOKE_TEST(ch_sessions)

    emit:
    results  = SLAP2_SMOKE_TEST.out.results
    versions = SLAP2_SMOKE_TEST.out.versions
}
