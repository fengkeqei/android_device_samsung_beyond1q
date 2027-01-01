typedef void* sp_t;
extern "C" __attribute__((visibility("default"))) void apex_old_audiobook_ctor(void* self) asm("_ZN7android11AudioRecordC1E14audio_source_tj14audio_format_t20audio_channel_mask_tRKNS_7content22AttributionSourceStateEmPFviPvS8_ES8_j15audio_session_tNS0_13transfer_typeE19audio_input_flags_tPK18audio_attributes_ti28audio_microphone_direction_tf");
extern "C" void apex_old_audiobook_ctor(void* self) { (void)self; }

extern "C" __attribute__((visibility("default"))) void apex_old_audiobook_ctor32(void* self) asm("_ZN7android11AudioRecordC1E14audio_source_tj14audio_format_t20audio_channel_mask_tRKNS_7content22AttributionSourceStateEjPFviPvS8_ES8_j15audio_session_tNS0_13transfer_typeE19audio_input_flags_tPK18audio_attributes_ti28audio_microphone_direction_tf");
extern "C" void apex_old_audiobook_ctor32(void* self) { (void)self; }

extern "C" sp_t mcs_new_create(const sp_t* looper, const sp_t* msg, const sp_t* src, const sp_t* persist, unsigned flags)
    asm("_ZN7android16MediaCodecSource6CreateERKNS_2spINS_7ALooperEEERKNS1_INS_8AMessageEEERKNS1_INS_11MediaSourceEEERKNS1_INS_17PersistentSurfaceEEEj");
extern "C" sp_t mcs_old_create(const sp_t* looper, const sp_t* msg, const sp_t* src, const sp_t* persist, unsigned flags, int* err)
    asm("_ZN7android16MediaCodecSource6CreateERKNS_2spINS_7ALooperEEERKNS1_INS_8AMessageEEERKNS1_INS_11MediaSourceEEERKNS1_INS_17PersistentSurfaceEEEjPi");
extern "C" sp_t mcs_old_create(const sp_t* looper, const sp_t* msg, const sp_t* src, const sp_t* persist, unsigned flags, int* err) {
    (void)err;
    return mcs_new_create(looper, msg, src, persist, flags);
}

extern "C" sp_t mcs_get_surface(void* self)
    asm("_ZN7android16MediaCodecSource10getSurfaceEv");
extern "C" sp_t mcs_old_get_gbp(void* self)
    asm("_ZN7android16MediaCodecSource24getGraphicBufferProducerEv");
extern "C" sp_t mcs_old_get_gbp(void* self) {
    return mcs_get_surface(self);
}
