package io.mesalabs.unica;
import io.mesalabs.unica.nu0va.Nu0vaAttestationClient;
public final class KeyProviderManager {
    public static boolean isKeyboxAvailable() { return Nu0vaAttestationClient.isKeyboxLoaded(); }
    public static boolean isKeyboxAvailableForAlgorithm(int alg) { return Nu0vaAttestationClient.isKeyboxLoaded(); }
}
