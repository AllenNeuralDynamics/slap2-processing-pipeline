include { SLAP2_BUILD_TRIALS      } from '../modules/local/slap2/build_trials/main'
include { SLAP2_MOTION_CORRECTION } from '../modules/local/slap2/motion_correction/main'

workflow SLAP2_PROCESSING {

    take:
    ch_sessions

    main:
    SLAP2_BUILD_TRIALS(ch_sessions)
    SLAP2_MOTION_CORRECTION(SLAP2_BUILD_TRIALS.out.trial_table.join(ch_sessions))

    emit:
    results  = SLAP2_MOTION_CORRECTION.out.results
    versions = SLAP2_BUILD_TRIALS.out.versions.mix(SLAP2_MOTION_CORRECTION.out.versions)
}
