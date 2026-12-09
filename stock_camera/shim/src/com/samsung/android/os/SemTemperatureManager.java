package com.samsung.android.os;

/**
 * beyond1q camera-port shim. The real manager reads the thermistor through the
 * Samsung power HAL. 35 C is reported so the app's thermal throttling logic
 * stays in its normal branch instead of tripping on a 0 C reading.
 */
public class SemTemperatureManager {
    public static SemTemperatureManager.Thermistor getThermistor(int type) {
        return new SemTemperatureManager.Thermistor();
    }

    public static class Thermistor {
        public int getTemperature() { return 35; }
    }
}
