.class public final Lio/mesalabs/unica/KeyProviderManager;
.super Ljava/lang/Object;
.source "KeyProviderManager.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isKeyboxAvailable()Z
    .registers 1

    .line 4
    invoke-static {}, Lio/mesalabs/unica/nu0va/Nu0vaAttestationClient;->isKeyboxLoaded()Z

    move-result v0

    return v0
.end method

.method public static isKeyboxAvailableForAlgorithm(I)Z
    .registers 1

    .line 5
    invoke-static {}, Lio/mesalabs/unica/nu0va/Nu0vaAttestationClient;->isKeyboxLoaded()Z

    move-result p0

    return p0
.end method
