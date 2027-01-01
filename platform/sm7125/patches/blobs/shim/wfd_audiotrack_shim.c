// 32-bit ARMv7 C++ ABI bridge for Android 16 libremotedisplay_wfd.so -> Android 17 libaudioclient.so
// Bridges 15-arg android::AudioTrack::AudioTrack(...) to Android 17's 16-arg constructor (adds empty std::__1::basic_string<char>).
typedef __UINT32_TYPE__ u32;
typedef __UINT64_TYPE__ u64;

extern void _ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6__initEPKcj(
    void* self, const char* s, u32 len);
extern void _ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEED2Ev(
    void* self);

extern void* _ZN7android10AudioTrackC1E19audio_stream_type_tj14audio_format_t20audio_channel_mask_tj20audio_output_flags_tRKNS_2wpINS0_19IAudioTrackCallbackEEEi15audio_session_tNS0_13transfer_typeEPK20audio_offload_info_tRKNS_7content22AttributionSourceStateEPK18audio_attributes_tbfiRKNSt3__112basic_stringIcNSM_11char_traitsIcEENSM_9allocatorIcEEEE(
    void* self, int a1, u32 a2, int a3,
    u32 s0, u32 s1, int s2, const void* s3,
    int s4, int s5, int s6, const void* s7,
    const void* s8, const void* s9, u32 s10, u32 s11,
    int s12, const void* s13_empty_str);

__attribute__((visibility("default")))
void* _ZN7android10AudioTrackC1E19audio_stream_type_tj14audio_format_t20audio_channel_mask_tj20audio_output_flags_tRKNS_2wpINS0_19IAudioTrackCallbackEEEi15audio_session_tNS0_13transfer_typeEPK20audio_offload_info_tRKNS_7content22AttributionSourceStateEPK18audio_attributes_tbfi(
    void* self, int a1, u32 a2, int a3,
    u32 s0, u32 s1, int s2, const void* s3,
    int s4, int s5, int s6, const void* s7,
    const void* s8, const void* s9, u32 s10, u32 s11,
    int s12)
{
    u64 empty_str[4] = {0, 0, 0, 0};
    _ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6__initEPKcj(empty_str, "", 0);
    void* ret = _ZN7android10AudioTrackC1E19audio_stream_type_tj14audio_format_t20audio_channel_mask_tj20audio_output_flags_tRKNS_2wpINS0_19IAudioTrackCallbackEEEi15audio_session_tNS0_13transfer_typeEPK20audio_offload_info_tRKNS_7content22AttributionSourceStateEPK18audio_attributes_tbfiRKNSt3__112basic_stringIcNSM_11char_traitsIcEENSM_9allocatorIcEEEE(
        self, a1, a2, a3, s0, s1, s2, s3, s4, s5, s6, s7, s8, s9, s10, s11, s12, empty_str);
    _ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEED2Ev(empty_str);
    return ret;
}
