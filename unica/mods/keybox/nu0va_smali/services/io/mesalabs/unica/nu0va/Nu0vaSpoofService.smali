.class public final Lio/mesalabs/unica/nu0va/Nu0vaSpoofService;
.super Landroid/os/Binder;
.source "Nu0vaSpoofService.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "Nu0vaSpoofService"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    return-void
.end method

.method private static handleGenerate(I[Landroid/hardware/security/keymint/KeyParameter;I)[[B
    .registers 11

    .line 82
    invoke-static {}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofService;->isEnabledAndLoaded()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1c6

    if-eqz p1, :cond_1c6

    .line 83
    invoke-static {p0}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofService;->pkgsFor(I)[Ljava/lang/String;

    move-result-object v0

    .line 84
    invoke-static {}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->getInstance()Lio/mesalabs/unica/nu0va/TrickyStoreService;

    move-result-object v2

    invoke-virtual {v2, v0}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->resolveMode([Ljava/lang/String;)Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    move-result-object v2

    if-eqz v2, :cond_1c6

    .line 86
    :try_start_17
    new-instance v2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;

    invoke-direct {v2}, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;-><init>()V

    .line 87
    iput-object v0, v2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->packages:[Ljava/lang/String;

    .line 88
    array-length v0, p1

    const/4 v3, 0x0

    move v4, v3

    :goto_21
    const/4 v5, 0x1

    if-ge v4, v0, :cond_125

    aget-object v6, p1, v4

    .line 89
    iget v7, v6, Landroid/hardware/security/keymint/KeyParameter;->tag:I

    sparse-switch v7, :sswitch_data_1c8

    .line 109
    invoke-virtual {v2, v6}, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->addUserAuthParameter(Landroid/hardware/security/keymint/KeyParameter;)V

    goto/16 :goto_121

    .line 101
    :sswitch_30
    new-instance v5, Ljava/util/Date;

    iget-object v6, v6, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    invoke-virtual {v6}, Landroid/hardware/security/keymint/KeyParameterValue;->getDateTime()J

    move-result-wide v6

    invoke-direct {v5, v6, v7}, Ljava/util/Date;-><init>(J)V

    iput-object v5, v2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->certificateNotAfter:Ljava/util/Date;

    goto/16 :goto_121

    .line 100
    :sswitch_3f
    new-instance v5, Ljava/util/Date;

    iget-object v6, v6, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    invoke-virtual {v6}, Landroid/hardware/security/keymint/KeyParameterValue;->getDateTime()J

    move-result-wide v6

    invoke-direct {v5, v6, v7}, Ljava/util/Date;-><init>(J)V

    iput-object v5, v2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->certificateNotBefore:Ljava/util/Date;

    goto/16 :goto_121

    .line 97
    :sswitch_4e
    iget-object v5, v6, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    invoke-virtual {v5}, Landroid/hardware/security/keymint/KeyParameterValue;->getLongInteger()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v5

    iput-object v5, v2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->rsaPublicExponent:Ljava/math/BigInteger;

    goto/16 :goto_121

    .line 91
    :sswitch_5c
    iget-object v5, v6, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    invoke-virtual {v5}, Landroid/hardware/security/keymint/KeyParameterValue;->getInteger()I

    move-result v5

    iput v5, v2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->keySize:I

    goto/16 :goto_121

    .line 98
    :sswitch_66
    iget-object v5, v2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->rsaOaepMgfDigest:Ljava/util/List;

    iget-object v6, v6, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    invoke-virtual {v6}, Landroid/hardware/security/keymint/KeyParameterValue;->getDigest()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_121

    .line 95
    :sswitch_77
    iget-object v5, v2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->padding:Ljava/util/List;

    iget-object v6, v6, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    invoke-virtual {v6}, Landroid/hardware/security/keymint/KeyParameterValue;->getPaddingMode()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_121

    .line 94
    :sswitch_88
    iget-object v5, v2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->digest:Ljava/util/List;

    iget-object v6, v6, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    invoke-virtual {v6}, Landroid/hardware/security/keymint/KeyParameterValue;->getDigest()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_121

    .line 93
    :sswitch_99
    iget-object v5, v2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->purpose:Ljava/util/List;

    iget-object v6, v6, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    invoke-virtual {v6}, Landroid/hardware/security/keymint/KeyParameterValue;->getKeyPurpose()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_121

    .line 92
    :sswitch_aa
    iget-object v5, v6, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    invoke-virtual {v5}, Landroid/hardware/security/keymint/KeyParameterValue;->getEcCurve()I

    move-result v5

    iput v5, v2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->ecCurve:I

    goto/16 :goto_121

    .line 90
    :sswitch_b4
    iget-object v5, v6, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    invoke-virtual {v5}, Landroid/hardware/security/keymint/KeyParameterValue;->getAlgorithm()I

    move-result v5

    iput v5, v2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->algorithm:I

    goto :goto_121

    .line 102
    :sswitch_bd
    new-instance v5, Ljavax/security/auth/x500/X500Principal;

    iget-object v6, v6, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    invoke-virtual {v6}, Landroid/hardware/security/keymint/KeyParameterValue;->getBlob()[B

    move-result-object v6

    invoke-direct {v5, v6}, Ljavax/security/auth/x500/X500Principal;-><init>([B)V

    iput-object v5, v2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->certificateSubject:Ljavax/security/auth/x500/X500Principal;

    goto :goto_121

    .line 108
    :sswitch_cb
    sget-object v5, Landroid/os/Build;->MODEL_FOR_ATTESTATION:Ljava/lang/String;

    sget-object v6, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-static {v5, v6}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofService;->idB(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object v5

    iput-object v5, v2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->model:[B

    goto :goto_121

    .line 107
    :sswitch_d6
    sget-object v5, Landroid/os/Build;->MANUFACTURER_FOR_ATTESTATION:Ljava/lang/String;

    sget-object v6, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-static {v5, v6}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofService;->idB(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object v5

    iput-object v5, v2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->manufacturer:[B

    goto :goto_121

    .line 106
    :sswitch_e1
    sget-object v5, Landroid/os/Build;->PRODUCT_FOR_ATTESTATION:Ljava/lang/String;

    sget-object v6, Landroid/os/Build;->PRODUCT:Ljava/lang/String;

    invoke-static {v5, v6}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofService;->idB(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object v5

    iput-object v5, v2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->product:[B

    goto :goto_121

    .line 105
    :sswitch_ec
    sget-object v5, Landroid/os/Build;->DEVICE_FOR_ATTESTATION:Ljava/lang/String;

    sget-object v6, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    invoke-static {v5, v6}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofService;->idB(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object v5

    iput-object v5, v2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->device:[B

    goto :goto_121

    .line 104
    :sswitch_f7
    sget-object v5, Landroid/os/Build;->BRAND_FOR_ATTESTATION:Ljava/lang/String;

    sget-object v6, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-static {v5, v6}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofService;->idB(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object v5

    iput-object v5, v2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->brand:[B

    goto :goto_121

    .line 103
    :sswitch_102
    iget-object v5, v6, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    invoke-virtual {v5}, Landroid/hardware/security/keymint/KeyParameterValue;->getBlob()[B

    move-result-object v5

    iput-object v5, v2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->attestationApplicationId:[B

    goto :goto_121

    .line 96
    :sswitch_10b
    iget-object v5, v6, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    invoke-virtual {v5}, Landroid/hardware/security/keymint/KeyParameterValue;->getBlob()[B

    move-result-object v5

    iput-object v5, v2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->attestationChallenge:[B

    goto :goto_121

    .line 99
    :sswitch_114
    new-instance v7, Ljava/math/BigInteger;

    iget-object v6, v6, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    invoke-virtual {v6}, Landroid/hardware/security/keymint/KeyParameterValue;->getBlob()[B

    move-result-object v6

    invoke-direct {v7, v5, v6}, Ljava/math/BigInteger;-><init>(I[B)V

    iput-object v7, v2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->certificateSerial:Ljava/math/BigInteger;

    :goto_121
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_21

    .line 112
    :cond_125
    iget p1, v2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->algorithm:I

    if-nez p1, :cond_12c

    const/4 p1, 0x3

    iput p1, v2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->algorithm:I

    .line 113
    :cond_12c
    iget p1, v2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->keySize:I

    if-nez p1, :cond_13b

    iget p1, v2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->algorithm:I

    if-ne p1, v5, :cond_137

    const/16 p1, 0x800

    goto :goto_139

    :cond_137
    const/16 p1, 0x100

    :goto_139
    iput p1, v2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->keySize:I

    .line 114
    :cond_13b
    iget-object p1, v2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->certificateSubject:Ljavax/security/auth/x500/X500Principal;

    if-nez p1, :cond_148

    new-instance p1, Ljavax/security/auth/x500/X500Principal;

    const-string v0, "CN=Android Keystore Key"

    invoke-direct {p1, v0}, Ljavax/security/auth/x500/X500Principal;-><init>(Ljava/lang/String;)V

    iput-object p1, v2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->certificateSubject:Ljavax/security/auth/x500/X500Principal;

    .line 115
    :cond_148
    iget-object p1, v2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->certificateSerial:Ljava/math/BigInteger;

    if-nez p1, :cond_15a

    new-instance p1, Ljava/math/BigInteger;

    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    const/16 v4, 0x3f

    invoke-direct {p1, v4, v0}, Ljava/math/BigInteger;-><init>(ILjava/util/Random;)V

    iput-object p1, v2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->certificateSerial:Ljava/math/BigInteger;

    .line 116
    :cond_15a
    iget-object p1, v2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->certificateNotBefore:Ljava/util/Date;

    if-nez p1, :cond_165

    new-instance p1, Ljava/util/Date;

    invoke-direct {p1}, Ljava/util/Date;-><init>()V

    iput-object p1, v2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->certificateNotBefore:Ljava/util/Date;

    .line 117
    :cond_165
    iget-object p1, v2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->certificateNotAfter:Ljava/util/Date;

    if-nez p1, :cond_176

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    invoke-virtual {p1, v5, v5}, Ljava/util/Calendar;->add(II)V

    invoke-virtual {p1}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p1

    iput-object p1, v2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->certificateNotAfter:Ljava/util/Date;

    .line 118
    :cond_176
    invoke-static {v2}, Lio/mesalabs/unica/nu0va/CertificateGenerator;->generateKeyPair(Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;)Ljava/security/KeyPair;

    move-result-object p1

    if-eqz p1, :cond_1c6

    .line 120
    invoke-static {p1, v2, p2, p0}, Lio/mesalabs/unica/nu0va/CertificateGenerator;->generateCertificateChain(Ljava/security/KeyPair;Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;II)Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_1c6

    .line 121
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_1c6

    .line 122
    new-instance p2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 123
    :goto_18d
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v5, v0, :cond_1a3

    invoke-interface {p0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/security/cert/Certificate;

    invoke-virtual {v0}, Ljava/security/cert/Certificate;->getEncoded()[B

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/ByteArrayOutputStream;->write([B)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_18d

    .line 124
    :cond_1a3
    invoke-virtual {p1}, Ljava/security/KeyPair;->getPrivate()Ljava/security/PrivateKey;

    move-result-object p1

    invoke-interface {p1}, Ljava/security/PrivateKey;->getEncoded()[B

    move-result-object p1

    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/security/cert/Certificate;

    invoke-virtual {p0}, Ljava/security/cert/Certificate;->getEncoded()[B

    move-result-object p0

    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p2

    filled-new-array {p1, p0, p2}, [[B

    move-result-object p0
    :try_end_1bd
    .catchall {:try_start_17 .. :try_end_1bd} :catchall_1be

    return-object p0

    :catchall_1be
    move-exception p0

    .line 125
    const-string p1, "Nu0vaSpoofService"

    const-string p2, "generate failed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1c6
    return-object v1

    nop

    :sswitch_data_1c8
    .sparse-switch
        -0x7ffffc12 -> :sswitch_114
        -0x6ffffd3c -> :sswitch_10b
        -0x6ffffd3b -> :sswitch_102
        -0x6ffffd3a -> :sswitch_f7
        -0x6ffffd39 -> :sswitch_ec
        -0x6ffffd38 -> :sswitch_e1
        -0x6ffffd34 -> :sswitch_d6
        -0x6ffffd33 -> :sswitch_cb
        -0x6ffffc11 -> :sswitch_bd
        0x10000002 -> :sswitch_b4
        0x1000000a -> :sswitch_aa
        0x20000001 -> :sswitch_99
        0x20000005 -> :sswitch_88
        0x20000006 -> :sswitch_77
        0x200000cb -> :sswitch_66
        0x30000003 -> :sswitch_5c
        0x500000c8 -> :sswitch_4e
        0x600003f0 -> :sswitch_3f
        0x600003f1 -> :sswitch_30
    .end sparse-switch
.end method

.method private static handleProcessChain(I[B[B)[[B
    .registers 7

    .line 59
    invoke-static {}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofService;->isEnabledAndLoaded()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8e

    if-eqz p1, :cond_8e

    array-length v0, p1

    if-eqz v0, :cond_8e

    .line 60
    invoke-static {p0}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofService;->pkgsFor(I)[Ljava/lang/String;

    move-result-object p0

    .line 61
    invoke-static {}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->getInstance()Lio/mesalabs/unica/nu0va/TrickyStoreService;

    move-result-object v0

    invoke-virtual {v0, p0}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->resolveMode([Ljava/lang/String;)Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    move-result-object v0

    if-eqz v0, :cond_8e

    .line 63
    :try_start_1a
    const-string v0, "X.509"

    invoke-static {v0}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object v0

    .line 64
    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-direct {v2, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {v0, v2}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    move-result-object p1

    check-cast p1, Ljava/security/cert/X509Certificate;

    if-eqz p2, :cond_3a

    .line 65
    array-length v2, p2

    if-eqz v2, :cond_3a

    .line 66
    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-direct {v2, p2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {v0, v2}, Ljava/security/cert/CertificateFactory;->generateCertificates(Ljava/io/InputStream;)Ljava/util/Collection;

    move-result-object p2

    goto :goto_3e

    :cond_3a
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p2

    .line 67
    :goto_3e
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v2

    const/4 v3, 0x1

    add-int/2addr v2, v3

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 68
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v0, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    const/4 p1, 0x0

    .line 69
    new-array p2, p1, [Ljava/security/cert/Certificate;

    invoke-interface {v0, p2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Ljava/security/cert/Certificate;

    .line 70
    invoke-static {p2, p0}, Lio/mesalabs/unica/nu0va/CertificateHacker;->hackCertificateChain([Ljava/security/cert/Certificate;[Ljava/lang/String;)[Ljava/security/cert/Certificate;

    move-result-object p0

    if-eqz p0, :cond_8e

    if-eq p0, p2, :cond_8e

    .line 71
    array-length p2, p0

    if-eqz p2, :cond_8e

    .line 72
    new-instance p2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 73
    :goto_68
    array-length v0, p0

    if-ge v3, v0, :cond_77

    aget-object v0, p0, v3

    invoke-virtual {v0}, Ljava/security/cert/Certificate;->getEncoded()[B

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/ByteArrayOutputStream;->write([B)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_68

    .line 74
    :cond_77
    aget-object p0, p0, p1

    invoke-virtual {p0}, Ljava/security/cert/Certificate;->getEncoded()[B

    move-result-object p0

    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    filled-new-array {p0, p1}, [[B

    move-result-object p0
    :try_end_85
    .catchall {:try_start_1a .. :try_end_85} :catchall_86

    return-object p0

    :catchall_86
    move-exception p0

    .line 75
    const-string p1, "Nu0vaSpoofService"

    const-string p2, "processChain failed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_8e
    return-object v1
.end method

.method private static idB(Ljava/lang/String;Ljava/lang/String;)[B
    .registers 3

    if-eqz p0, :cond_10

    .line 78
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_10

    const-string v0, "unknown"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    :cond_10
    move-object p0, p1

    :cond_11
    if-eqz p0, :cond_20

    .line 79
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_20

    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    return-object p0

    :cond_20
    const/4 p0, 0x0

    return-object p0
.end method

.method public static isEnabledAndLoaded()Z
    .registers 2

    .line 18
    const-string v0, "persist.sys.unica.keybox"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 19
    invoke-static {}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->getInstance()Lio/mesalabs/unica/nu0va/TrickyStoreService;

    move-result-object v0

    invoke-virtual {v0}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->hasKeyboxes()Z

    move-result v0

    if-nez v0, :cond_14

    :cond_13
    const/4 v1, 0x0

    :cond_14
    return v1
.end method

.method private static pkgsFor(I)[Ljava/lang/String;
    .registers 2

    .line 48
    :try_start_0
    invoke-static {}, Landroid/app/AppGlobals;->getPackageManager()Landroid/content/pm/IPackageManager;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/content/pm/IPackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object p0
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    return-object p0

    :catchall_9
    const/4 p0, 0x0

    return-object p0
.end method

.method private static resolveUidMode(I)I
    .registers 3

    .line 52
    invoke-static {}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofService;->isEnabledAndLoaded()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_24

    .line 53
    invoke-static {}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->getInstance()Lio/mesalabs/unica/nu0va/TrickyStoreService;

    move-result-object v0

    invoke-static {p0}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofService;->pkgsFor(I)[Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->resolveMode([Ljava/lang/String;)Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    move-result-object p0

    .line 54
    sget-object v0, Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;->GENERATE:Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    if-ne p0, v0, :cond_19

    const/4 v1, 0x3

    goto :goto_24

    .line 55
    :cond_19
    sget-object v0, Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;->LEAF_HACK:Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    if-ne p0, v0, :cond_1f

    const/4 v1, 0x2

    goto :goto_24

    .line 56
    :cond_1f
    sget-object v0, Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;->AUTO:Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    if-ne p0, v0, :cond_24

    const/4 v1, 0x1

    :cond_24
    :goto_24
    return v1
.end method


# virtual methods
.method protected onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x1

    if-lt p1, v0, :cond_92

    const/4 v1, 0x4

    if-gt p1, v1, :cond_92

    .line 25
    const-string p0, "io.mesalabs.unica.nu0va.INu0vaSpoofService"

    invoke-virtual {p2, p0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 26
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p0

    .line 27
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    if-ne p1, v0, :cond_20

    .line 30
    :try_start_15
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    invoke-static {}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofService;->isEnabledAndLoaded()Z

    move-result p0

    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_84

    :cond_20
    const/4 p4, 0x2

    if-ne p1, p4, :cond_2e

    .line 32
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    invoke-static {p0}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofService;->resolveUidMode(I)I

    move-result p0

    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_84

    :cond_2e
    const/4 v4, 0x3

    const/4 v5, 0x0

    if-ne p1, v4, :cond_56

    .line 34
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object p2

    invoke-static {p0, p1, p2}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofService;->handleProcessChain(I[B[B)[[B

    move-result-object p0

    .line 35
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p0, :cond_45

    move p1, v0

    goto :goto_46

    :cond_45
    move p1, v5

    :goto_46
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    if-eqz p0, :cond_84

    .line 36
    aget-object p1, p0, v5

    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeByteArray([B)V

    aget-object p0, p0, v0

    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeByteArray([B)V

    goto :goto_84

    :cond_56
    if-ne p1, v1, :cond_8d

    .line 39
    sget-object p1, Landroid/hardware/security/keymint/KeyParameter;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/hardware/security/keymint/KeyParameter;

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    invoke-static {p0, p1, p2}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofService;->handleGenerate(I[Landroid/hardware/security/keymint/KeyParameter;I)[[B

    move-result-object p0

    .line 40
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p0, :cond_6f

    move p1, v0

    goto :goto_70

    :cond_6f
    move p1, v5

    :goto_70
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    if-eqz p0, :cond_84

    .line 41
    aget-object p1, p0, v5

    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeByteArray([B)V

    aget-object p1, p0, v0

    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeByteArray([B)V

    aget-object p0, p0, p4

    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeByteArray([B)V
    :try_end_84
    .catchall {:try_start_15 .. :try_end_84} :catchall_88

    .line 45
    :cond_84
    :goto_84
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_96

    :catchall_88
    move-exception p0

    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p0

    :cond_8d
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    move v0, v5

    goto :goto_96

    .line 24
    :cond_92
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    :goto_96
    return v0
.end method
