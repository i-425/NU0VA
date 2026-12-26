.class public final Lio/mesalabs/unica/nu0va/Nu0vaAttestationClient;
.super Ljava/lang/Object;
.source "Nu0vaAttestationClient.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "Nu0vaAttestClient"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static buildImportArgs(Ljava/util/Collection;)Ljava/util/Collection;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Landroid/hardware/security/keymint/KeyParameter;",
            ">;)",
            "Ljava/util/Collection<",
            "Landroid/hardware/security/keymint/KeyParameter;",
            ">;"
        }
    .end annotation

    .line 56
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 58
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_3e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/hardware/security/keymint/KeyParameter;

    .line 59
    iget v6, v4, Landroid/hardware/security/keymint/KeyParameter;->tag:I

    sparse-switch v6, :sswitch_data_62

    packed-switch v6, :pswitch_data_88

    packed-switch v6, :pswitch_data_a0

    .line 72
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3d

    .line 61
    :sswitch_28
    iget-object v3, v4, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    invoke-virtual {v3}, Landroid/hardware/security/keymint/KeyParameterValue;->getInteger()I

    move-result v3

    goto :goto_3d

    .line 62
    :sswitch_2f
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v2, v5

    goto :goto_3d

    .line 60
    :sswitch_34
    iget-object v1, v4, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    invoke-virtual {v1}, Landroid/hardware/security/keymint/KeyParameterValue;->getAlgorithm()I

    move-result v1

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_3d
    :pswitch_3d
    :sswitch_3d
    goto :goto_c

    :cond_3e
    const/4 p0, 0x3

    if-ne v1, p0, :cond_61

    if-nez v2, :cond_61

    .line 76
    new-instance v1, Landroid/hardware/security/keymint/KeyParameter;

    invoke-direct {v1}, Landroid/hardware/security/keymint/KeyParameter;-><init>()V

    const v2, 0x1000000a

    iput v2, v1, Landroid/hardware/security/keymint/KeyParameter;->tag:I

    const/16 v2, 0x180

    if-ne v3, v2, :cond_53

    const/4 v5, 0x2

    goto :goto_58

    :cond_53
    const/16 v2, 0x209

    if-ne v3, v2, :cond_58

    move v5, p0

    .line 77
    :cond_58
    :goto_58
    invoke-static {v5}, Landroid/hardware/security/keymint/KeyParameterValue;->ecCurve(I)Landroid/hardware/security/keymint/KeyParameterValue;

    move-result-object p0

    iput-object p0, v1, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    .line 78
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_61
    return-object v0

    :sswitch_data_62
    .sparse-switch
        -0x7ffffc12 -> :sswitch_3d
        -0x6ffffd2d -> :sswitch_3d
        -0x6ffffc11 -> :sswitch_3d
        0x10000002 -> :sswitch_34
        0x1000000a -> :sswitch_2f
        0x30000003 -> :sswitch_28
        0x700000ca -> :sswitch_3d
        0x700002d0 -> :sswitch_3d
        0x700003ec -> :sswitch_3d
    .end sparse-switch

    :pswitch_data_88
    .packed-switch -0x6ffffd3c
        :pswitch_3d
        :pswitch_3d
        :pswitch_3d
        :pswitch_3d
        :pswitch_3d
        :pswitch_3d
        :pswitch_3d
        :pswitch_3d
        :pswitch_3d
        :pswitch_3d
    .end packed-switch

    :pswitch_data_a0
    .packed-switch 0x600003f0
        :pswitch_3d
        :pswitch_3d
    .end packed-switch
.end method

.method private static callGen(Ljava/util/Collection;I)[[B
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Landroid/hardware/security/keymint/KeyParameter;",
            ">;I)[[B"
        }
    .end annotation

    .line 40
    invoke-static {}, Lio/mesalabs/unica/nu0va/Nu0vaAttestationClient;->svc()Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_55

    .line 41
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v3

    .line 43
    :try_start_f
    const-string v4, "io.mesalabs.unica.nu0va.INu0vaSpoofService"

    invoke-virtual {v2, v4}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v4, 0x0

    .line 44
    new-array v5, v4, [Landroid/hardware/security/keymint/KeyParameter;

    invoke-interface {p0, v5}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroid/hardware/security/keymint/KeyParameter;

    invoke-virtual {v2, p0, v4}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    invoke-virtual {v2, p1}, Landroid/os/Parcel;->writeInt(I)V

    const/4 p0, 0x4

    .line 45
    invoke-interface {v0, p0, v2, v3, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    invoke-virtual {v3}, Landroid/os/Parcel;->readException()V

    .line 46
    invoke-virtual {v3}, Landroid/os/Parcel;->readInt()I

    move-result p0

    if-eqz p0, :cond_4f

    .line 47
    invoke-virtual {v3}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object p0

    invoke-virtual {v3}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object p1

    invoke-virtual {v3}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    filled-new-array {p0, p1, v0}, [[B

    move-result-object p0
    :try_end_40
    .catchall {:try_start_f .. :try_end_40} :catchall_47

    .line 49
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_47
    move-exception p0

    .line 48
    :try_start_48
    const-string p1, "Nu0vaAttestClient"

    const-string v0, "gen IPC fail"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4f
    .catchall {:try_start_48 .. :try_end_4f} :catchall_56

    .line 49
    :cond_4f
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    :cond_55
    return-object v1

    :catchall_56
    move-exception p0

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    throw p0
.end method

.method private static callProcess([B[B)[[B
    .registers 7

    .line 28
    invoke-static {}, Lio/mesalabs/unica/nu0va/Nu0vaAttestationClient;->svc()Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_49

    .line 29
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v3

    .line 31
    :try_start_f
    const-string v4, "io.mesalabs.unica.nu0va.INu0vaSpoofService"

    invoke-virtual {v2, v4}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 32
    invoke-virtual {v2, p0}, Landroid/os/Parcel;->writeByteArray([B)V

    invoke-virtual {v2, p1}, Landroid/os/Parcel;->writeByteArray([B)V

    const/4 p0, 0x3

    const/4 p1, 0x0

    .line 33
    invoke-interface {v0, p0, v2, v3, p1}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    invoke-virtual {v3}, Landroid/os/Parcel;->readException()V

    .line 34
    invoke-virtual {v3}, Landroid/os/Parcel;->readInt()I

    move-result p0

    if-eqz p0, :cond_43

    .line 35
    invoke-virtual {v3}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object p0

    invoke-virtual {v3}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object p1

    filled-new-array {p0, p1}, [[B

    move-result-object p0
    :try_end_34
    .catchall {:try_start_f .. :try_end_34} :catchall_3b

    .line 37
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_3b
    move-exception p0

    .line 36
    :try_start_3c
    const-string p1, "Nu0vaAttestClient"

    const-string v0, "processChain IPC fail"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_43
    .catchall {:try_start_3c .. :try_end_43} :catchall_4a

    .line 37
    :cond_43
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    :cond_49
    return-object v1

    :catchall_4a
    move-exception p0

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    throw p0
.end method

.method private static doImport(Landroid/security/KeyStoreSecurityLevel;Landroid/system/keystore2/KeyDescriptor;Ljava/util/Collection;II)Landroid/system/keystore2/KeyMetadata;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/security/KeyStoreSecurityLevel;",
            "Landroid/system/keystore2/KeyDescriptor;",
            "Ljava/util/Collection<",
            "Landroid/hardware/security/keymint/KeyParameter;",
            ">;II)",
            "Landroid/system/keystore2/KeyMetadata;"
        }
    .end annotation

    .line 83
    invoke-static {p2, p4}, Lio/mesalabs/unica/nu0va/Nu0vaAttestationClient;->callGen(Ljava/util/Collection;I)[[B

    move-result-object p4

    const/4 v1, 0x0

    if-eqz p4, :cond_38

    .line 85
    :try_start_7
    invoke-static {p2}, Lio/mesalabs/unica/nu0va/Nu0vaAttestationClient;->buildImportArgs(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object v5

    const/4 p2, 0x0

    aget-object v7, p4, p2

    const/4 v4, 0x0

    move-object v2, p0

    move-object v3, p1

    move v6, p3

    invoke-virtual/range {v2 .. v7}, Landroid/security/KeyStoreSecurityLevel;->importKey(Landroid/system/keystore2/KeyDescriptor;Landroid/system/keystore2/KeyDescriptor;Ljava/util/Collection;I[B)Landroid/system/keystore2/KeyMetadata;

    move-result-object p0

    .line 86
    invoke-static {}, Landroid/security/KeyStore2;->getInstance()Landroid/security/KeyStore2;

    move-result-object p1

    iget-object p2, p0, Landroid/system/keystore2/KeyMetadata;->key:Landroid/system/keystore2/KeyDescriptor;

    const/4 p3, 0x1

    aget-object v0, p4, p3

    const/4 v2, 0x2

    aget-object v3, p4, v2

    invoke-virtual {p1, p2, v0, v3}, Landroid/security/KeyStore2;->updateSubcomponents(Landroid/system/keystore2/KeyDescriptor;[B[B)V

    .line 87
    aget-object p1, p4, p3

    iput-object p1, p0, Landroid/system/keystore2/KeyMetadata;->certificate:[B

    aget-object p1, p4, v2

    iput-object p1, p0, Landroid/system/keystore2/KeyMetadata;->certificateChain:[B
    :try_end_2d
    .catchall {:try_start_7 .. :try_end_2d} :catchall_2f

    move-object v1, p0

    goto :goto_38

    :catchall_2f
    move-exception v0

    move-object p0, v0

    .line 88
    const-string p1, "Nu0vaAttestClient"

    const-string p2, "importKey fallback fail"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_38
    :goto_38
    return-object v1
.end method

.method private static getTargetMode()I
    .registers 1

    const/4 v0, 0x2

    .line 17
    invoke-static {v0}, Lio/mesalabs/unica/nu0va/Nu0vaAttestationClient;->queryInt(I)I

    move-result v0

    return v0
.end method

.method private static hasChallenge(Ljava/util/Collection;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Landroid/hardware/security/keymint/KeyParameter;",
            ">;)Z"
        }
    .end annotation

    .line 52
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/security/keymint/KeyParameter;

    iget v0, v0, Landroid/hardware/security/keymint/KeyParameter;->tag:I

    const v1, -0x6ffffd3c

    if-ne v0, v1, :cond_19

    const/4 p0, 0x1

    goto :goto_1b

    :cond_19
    goto :goto_4

    :cond_1a
    const/4 p0, 0x0

    :goto_1b
    return p0
.end method

.method public static isKeyboxLoaded()Z
    .registers 2

    const/4 v0, 0x1

    .line 14
    invoke-static {v0}, Lio/mesalabs/unica/nu0va/Nu0vaAttestationClient;->queryInt(I)I

    move-result v1

    if-eq v1, v0, :cond_8

    const/4 v0, 0x0

    :cond_8
    return v0
.end method

.method public static onGenerateKey(ILandroid/security/KeyStoreSecurityLevel;Landroid/system/keystore2/KeyDescriptor;Landroid/system/keystore2/KeyDescriptor;Ljava/util/Collection;I[B)Landroid/system/keystore2/KeyMetadata;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/security/KeyStoreSecurityLevel;",
            "Landroid/system/keystore2/KeyDescriptor;",
            "Landroid/system/keystore2/KeyDescriptor;",
            "Ljava/util/Collection<",
            "Landroid/hardware/security/keymint/KeyParameter;",
            ">;I[B)",
            "Landroid/system/keystore2/KeyMetadata;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/security/KeyStoreException;
        }
    .end annotation

    if-nez p3, :cond_5b

    if-eqz p4, :cond_5b

    .line 91
    invoke-static {p4}, Lio/mesalabs/unica/nu0va/Nu0vaAttestationClient;->hasChallenge(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_5b

    .line 92
    invoke-static {}, Lio/mesalabs/unica/nu0va/Nu0vaAttestationClient;->getTargetMode()I

    move-result v1

    if-nez v1, :cond_15

    .line 93
    invoke-virtual/range {p1 .. p6}, Landroid/security/KeyStoreSecurityLevel;->generateKey(Landroid/system/keystore2/KeyDescriptor;Landroid/system/keystore2/KeyDescriptor;Ljava/util/Collection;I[B)Landroid/system/keystore2/KeyMetadata;

    move-result-object p0

    goto :goto_5f

    :cond_15
    const/4 v0, 0x3

    if-ne v1, v0, :cond_23

    .line 95
    invoke-static {p1, p2, p4, p5, p0}, Lio/mesalabs/unica/nu0va/Nu0vaAttestationClient;->doImport(Landroid/security/KeyStoreSecurityLevel;Landroid/system/keystore2/KeyDescriptor;Ljava/util/Collection;II)Landroid/system/keystore2/KeyMetadata;

    move-result-object p0

    if-nez p0, :cond_5f

    .line 96
    invoke-virtual/range {p1 .. p6}, Landroid/security/KeyStoreSecurityLevel;->generateKey(Landroid/system/keystore2/KeyDescriptor;Landroid/system/keystore2/KeyDescriptor;Ljava/util/Collection;I[B)Landroid/system/keystore2/KeyMetadata;

    move-result-object p0

    goto :goto_5f

    :cond_23
    const/4 v2, 0x1

    .line 99
    :try_start_24
    invoke-virtual/range {p1 .. p6}, Landroid/security/KeyStoreSecurityLevel;->generateKey(Landroid/system/keystore2/KeyDescriptor;Landroid/system/keystore2/KeyDescriptor;Ljava/util/Collection;I[B)Landroid/system/keystore2/KeyMetadata;

    move-result-object p3

    if-eqz p3, :cond_4e

    .line 100
    iget-object p6, p3, Landroid/system/keystore2/KeyMetadata;->certificate:[B

    if-eqz p6, :cond_4e

    .line 101
    iget-object p6, p3, Landroid/system/keystore2/KeyMetadata;->certificate:[B

    iget-object v0, p3, Landroid/system/keystore2/KeyMetadata;->certificateChain:[B

    invoke-static {p6, v0}, Lio/mesalabs/unica/nu0va/Nu0vaAttestationClient;->callProcess([B[B)[[B

    move-result-object p6

    if-eqz p6, :cond_4e

    .line 103
    invoke-static {}, Landroid/security/KeyStore2;->getInstance()Landroid/security/KeyStore2;

    move-result-object v0

    iget-object v3, p3, Landroid/system/keystore2/KeyMetadata;->key:Landroid/system/keystore2/KeyDescriptor;

    const/4 v4, 0x0

    aget-object v5, p6, v4

    aget-object v6, p6, v2

    invoke-virtual {v0, v3, v5, v6}, Landroid/security/KeyStore2;->updateSubcomponents(Landroid/system/keystore2/KeyDescriptor;[B[B)V

    .line 104
    aget-object v0, p6, v4

    iput-object v0, p3, Landroid/system/keystore2/KeyMetadata;->certificate:[B

    aget-object p6, p6, v2

    iput-object p6, p3, Landroid/system/keystore2/KeyMetadata;->certificateChain:[B
    :try_end_4e
    .catch Landroid/security/KeyStoreException; {:try_start_24 .. :try_end_4e} :catch_50

    :cond_4e
    move-object p0, p3

    goto :goto_5f

    :catch_50
    move-exception v0

    move-object p3, v0

    if-ne v1, v2, :cond_5a

    .line 110
    invoke-static {p1, p2, p4, p5, p0}, Lio/mesalabs/unica/nu0va/Nu0vaAttestationClient;->doImport(Landroid/security/KeyStoreSecurityLevel;Landroid/system/keystore2/KeyDescriptor;Ljava/util/Collection;II)Landroid/system/keystore2/KeyMetadata;

    move-result-object p0

    if-nez p0, :cond_5f

    .line 113
    :cond_5a
    throw p3

    .line 91
    :cond_5b
    invoke-virtual/range {p1 .. p6}, Landroid/security/KeyStoreSecurityLevel;->generateKey(Landroid/system/keystore2/KeyDescriptor;Landroid/system/keystore2/KeyDescriptor;Ljava/util/Collection;I[B)Landroid/system/keystore2/KeyMetadata;

    move-result-object p0

    :cond_5f
    :goto_5f
    return-object p0
.end method

.method private static queryInt(I)I
    .registers 6

    .line 20
    invoke-static {}, Lio/mesalabs/unica/nu0va/Nu0vaAttestationClient;->svc()Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_24

    .line 21
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v3

    .line 23
    :try_start_f
    const-string v4, "io.mesalabs.unica.nu0va.INu0vaSpoofService"

    invoke-virtual {v2, v4}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 24
    invoke-interface {v0, p0, v2, v3, v1}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    invoke-virtual {v3}, Landroid/os/Parcel;->readException()V

    invoke-virtual {v3}, Landroid/os/Parcel;->readInt()I

    move-result v1
    :try_end_1e
    .catchall {:try_start_f .. :try_end_1e} :catchall_1e

    .line 25
    :catchall_1e
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    :cond_24
    return v1
.end method

.method private static svc()Landroid/os/IBinder;
    .registers 1

    .line 12
    const-string v0, "nu0va_spoof"

    invoke-static {v0}, Landroid/os/ServiceManager;->checkService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    return-object v0
.end method
