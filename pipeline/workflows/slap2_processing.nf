include { SLAP2_SMOKE_TEST_CPU } from '../modules/local/slap2/smoke_test_cpu/main'
include { SLAP2_SMOKE_TEST_GPU } from '../modules/local/slap2/smoke_test_gpu/main'

workflow SLAP2_PROCESSING {

    take:
    ch_sessions

    main:
    SLAP2_SMOKE_TEST_CPU(ch_sessions)
    SLAP2_SMOKE_TEST_GPU(SLAP2_SMOKE_TEST_CPU.out.results)

    emit:
    results  = SLAP2_SMOKE_TEST_GPU.out.results
    versions = SLAP2_SMOKE_TEST_CPU.out.versions.mix(SLAP2_SMOKE_TEST_GPU.out.versions)
}
