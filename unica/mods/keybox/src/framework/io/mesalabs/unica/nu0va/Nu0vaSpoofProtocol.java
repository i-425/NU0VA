package io.mesalabs.unica.nu0va;

import android.os.IBinder;

public final class Nu0vaSpoofProtocol {
    public static final String SERVICE_NAME = "nu0va_spoof";
    public static final String DESCRIPTOR = "io.mesalabs.unica.nu0va.INu0vaSpoofService";

    public static final int TX_IS_KEYBOX_LOADED = IBinder.FIRST_CALL_TRANSACTION;
    public static final int TX_GET_TARGET_MODE = IBinder.FIRST_CALL_TRANSACTION + 1;
    public static final int TX_PROCESS_CHAIN = IBinder.FIRST_CALL_TRANSACTION + 2;
    public static final int TX_GENERATE_ATTESTATION = IBinder.FIRST_CALL_TRANSACTION + 3;

    public static final int MODE_NONE = 0;
    public static final int MODE_AUTO = 1;
    public static final int MODE_LEAF_HACK = 2;
    public static final int MODE_GENERATE = 3;

    private Nu0vaSpoofProtocol() {}
}
