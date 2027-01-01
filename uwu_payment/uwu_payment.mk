# Uwu beyond1q: WeChat (Soter) and Alipay (IFAA) fingerprint payment support.
PRODUCT_PACKAGES += \
    UwuSecSoterService \
    UwuSoterSskdsService \
    UwuIfaaManagerService \
    UwuSkmsAgent

# SKMSAgent (system app) loads these from its linker namespace (/system/lib64).
PRODUCT_COPY_FILES += \
    vendor/samsung/sm8150-common/proprietary/vendor/lib64/libsec_skpm.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libsec_skpm.so \
    vendor/samsung/sm8150-common/proprietary/vendor/lib64/libsec_skpmTlc.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libsec_skpmTlc.so \
    vendor/samsung/sm8150-common/proprietary/vendor/lib64/libsec_skpmHal.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libsec_skpmHal.so \
    vendor/samsung/sm8150-common/proprietary/vendor/lib64/libsem_jni.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libsem_jni.so \
    vendor/samsung/sm8150-common/proprietary/vendor/lib64/vendor.samsung.hardware.security.skpm@1.0.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/vendor.samsung.hardware.security.skpm@1.0.so
