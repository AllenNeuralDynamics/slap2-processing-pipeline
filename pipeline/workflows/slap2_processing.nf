include { SLAP2_BUILD_TRIALS    } from '../modules/local/slap2/build_trials/main'

workflow SLAP2_PROCESSING {

    take:
    ch_sessions

    main:
    SLAP2_BUILD_TRIALS(ch_sessions)

    emit:
    results  = SLAP2_BUILD_TRIALS.out.results
    versions = SLAP2_BUILD_TRIALS.out.versions
}
