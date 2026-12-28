.class public final Lio/mesalabs/unica/nu0va/AttestationUtils;
.super Ljava/lang/Object;
.source "AttestationUtils.java"


# static fields
.field private static final PATCH_DATE_FORMAT:Ljava/util/regex/Pattern;

.field private static final TAG:Ljava/lang/String; = "AttestationUtils"

.field private static volatile sBootHash:[B = null

.field private static volatile sBootHashExtractionInProgress:Z = false

.field private static volatile sBootHashFallback:Z

.field private static volatile sBootKey:[B

.field private static volatile sBootKeyFallback:Z

.field private static volatile sKeyMintAidlVersion:I

.field private static volatile sKeymasterHidlVersion:I

.field private static volatile sModuleHash:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 814
    const-string v0, "(?:[0-9]{6}|[0-9]{8}|[0-9]{4}-[0-9]{2}|[0-9]{4}-[0-9]{2}-[0-9]{2})"

    .line 815
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lio/mesalabs/unica/nu0va/AttestationUtils;->PATCH_DATE_FORMAT:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bytesToHex([B)Ljava/lang/String;
    .registers 6

    .line 920
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 921
    array-length v1, p0

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_1f

    aget-byte v3, p0, v2

    .line 922
    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%02x"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 924
    :cond_1f
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static computeModuleHash()[B
    .registers 3

    .line 890
    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    const/4 v1, 0x0

    .line 891
    new-array v1, v1, [B

    invoke-virtual {v0, v1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v0
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_d} :catch_e

    return-object v0

    :catch_e
    move-exception v0

    .line 893
    const-string v1, "AttestationUtils"

    const-string v2, "Failed to compute module hash"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/16 v0, 0x20

    .line 894
    new-array v0, v0, [B

    return-object v0
.end method

.method public static convertPatchLevel(Ljava/lang/String;Z)I
    .registers 4

    .line 877
    invoke-static {p0}, Lio/mesalabs/unica/nu0va/AttestationUtils;->parsePatchDate(Ljava/lang/String;)[I

    move-result-object v0

    if-eqz v0, :cond_1f

    const/4 p0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_17

    .line 879
    aget p1, v0, v1

    mul-int/lit16 p1, p1, 0x2710

    aget p0, v0, p0

    mul-int/lit8 p0, p0, 0x64

    add-int/2addr p1, p0

    const/4 p0, 0x2

    aget p0, v0, p0

    goto :goto_1d

    .line 880
    :cond_17
    aget p1, v0, v1

    mul-int/lit8 p1, p1, 0x64

    aget p0, v0, p0

    :goto_1d
    add-int/2addr p1, p0

    goto :goto_37

    .line 884
    :cond_1f
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid patch level format: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "AttestationUtils"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 885
    invoke-static {p1}, Lio/mesalabs/unica/nu0va/AttestationUtils;->getFallbackPatchLevel(Z)I

    move-result p1

    :goto_37
    return p1
.end method

.method private static deriveBootHashFromKeybox()[B
    .registers 5

    const/4 v0, 0x0

    .line 139
    :try_start_1
    invoke-static {}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->getInstance()Lio/mesalabs/unica/nu0va/TrickyStoreService;

    move-result-object v1

    invoke-virtual {v1}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->getKeyBoxManager()Lio/mesalabs/unica/nu0va/KeyBoxManager;

    move-result-object v1

    if-eqz v1, :cond_58

    .line 140
    invoke-virtual {v1}, Lio/mesalabs/unica/nu0va/KeyBoxManager;->hasKeyboxes()Z

    move-result v2

    if-eqz v2, :cond_58

    .line 143
    const-string v2, "EC"

    invoke-virtual {v1, v2}, Lio/mesalabs/unica/nu0va/KeyBoxManager;->getKeybox(Ljava/lang/String;)Lio/mesalabs/unica/nu0va/KeyBoxManager$KeyBox;

    move-result-object v2

    if-nez v2, :cond_1f

    .line 145
    const-string v2, "RSA"

    invoke-virtual {v1, v2}, Lio/mesalabs/unica/nu0va/KeyBoxManager;->getKeybox(Ljava/lang/String;)Lio/mesalabs/unica/nu0va/KeyBoxManager$KeyBox;

    move-result-object v2

    :cond_1f
    if-eqz v2, :cond_58

    .line 147
    iget-object v1, v2, Lio/mesalabs/unica/nu0va/KeyBoxManager$KeyBox;->certificates:Ljava/util/List;

    if-eqz v1, :cond_58

    iget-object v1, v2, Lio/mesalabs/unica/nu0va/KeyBoxManager$KeyBox;->certificates:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_58

    .line 150
    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    .line 151
    const-string v3, "boothash"

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v3, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/security/MessageDigest;->update([B)V

    .line 152
    iget-object v2, v2, Lio/mesalabs/unica/nu0va/KeyBoxManager$KeyBox;->certificates:Ljava/util/List;

    const/4 v3, 0x0

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/security/cert/Certificate;

    invoke-virtual {v2}, Ljava/security/cert/Certificate;->getEncoded()[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v0
    :try_end_4f
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_4f} :catch_50

    return-object v0

    :catch_50
    move-exception v1

    .line 154
    const-string v2, "AttestationUtils"

    const-string v3, "Failed to derive boot hash from keybox"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_58
    return-object v0
.end method

.method private static extractBootHashFromTee()[B
    .registers 17

    .line 283
    const-string v0, "AndroidKeyStore"

    const-string v1, "Failed to remove temporary TEE probe key"

    const-string v2, "AttestationUtils"

    const-string v3, "trickystore_attestation_key"

    const-string v4, "TEE probe was not hardware attested, attestationLevel="

    sget-boolean v5, Lio/mesalabs/unica/nu0va/AttestationUtils;->sBootHashExtractionInProgress:Z

    const/4 v6, 0x0

    if-nez v5, :cond_df

    const/4 v5, 0x1

    .line 286
    sput-boolean v5, Lio/mesalabs/unica/nu0va/AttestationUtils;->sBootHashExtractionInProgress:Z

    const/4 v7, 0x0

    .line 290
    :try_start_13
    invoke-static {v0}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v8
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_17} :catch_270
    .catchall {:try_start_13 .. :try_end_17} :catchall_269

    .line 291
    :try_start_17
    invoke-virtual {v8, v6}, Ljava/security/KeyStore;->load(Ljava/security/KeyStore$LoadStoreParameter;)V

    .line 292
    invoke-virtual {v8, v3}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_23

    invoke-virtual {v8, v3}, Ljava/security/KeyStore;->deleteEntry(Ljava/lang/String;)V

    :cond_23
    const/16 v9, 0x20

    .line 294
    invoke-static {v9}, Lio/mesalabs/unica/nu0va/AttestationUtils;->generateRandomBytes(I)[B

    move-result-object v10

    .line 295
    const-string v11, "EC"

    invoke-static {v11, v0}, Ljava/security/KeyPairGenerator;->getInstance(Ljava/lang/String;Ljava/lang/String;)Ljava/security/KeyPairGenerator;

    move-result-object v0

    .line 297
    new-instance v11, Landroid/security/keystore/KeyGenParameterSpec$Builder;

    const/16 v12, 0xc

    invoke-direct {v11, v3, v12}, Landroid/security/keystore/KeyGenParameterSpec$Builder;-><init>(Ljava/lang/String;I)V

    new-array v12, v5, [Ljava/lang/String;

    const-string v13, "SHA-256"

    aput-object v13, v12, v7

    .line 299
    invoke-virtual {v11, v12}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setDigests([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v11

    .line 300
    invoke-virtual {v11, v10}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setAttestationChallenge([B)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v11

    .line 301
    invoke-virtual {v11}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->build()Landroid/security/keystore/KeyGenParameterSpec;

    move-result-object v11

    .line 302
    invoke-virtual {v0, v11}, Ljava/security/KeyPairGenerator;->initialize(Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 303
    invoke-virtual {v0}, Ljava/security/KeyPairGenerator;->generateKeyPair()Ljava/security/KeyPair;

    .line 305
    new-instance v0, Landroid/system/keystore2/KeyDescriptor;

    invoke-direct {v0}, Landroid/system/keystore2/KeyDescriptor;-><init>()V

    .line 306
    iput-object v3, v0, Landroid/system/keystore2/KeyDescriptor;->alias:Ljava/lang/String;

    .line 307
    iput v7, v0, Landroid/system/keystore2/KeyDescriptor;->domain:I

    const-wide/16 v11, -0x1

    .line 308
    iput-wide v11, v0, Landroid/system/keystore2/KeyDescriptor;->nspace:J

    .line 309
    iput-object v6, v0, Landroid/system/keystore2/KeyDescriptor;->blob:[B

    .line 310
    invoke-static {}, Landroid/security/KeyStore2;->getInstance()Landroid/security/KeyStore2;

    move-result-object v11

    invoke-virtual {v11, v0}, Landroid/security/KeyStore2;->getKeyEntry(Landroid/system/keystore2/KeyDescriptor;)Landroid/system/keystore2/KeyEntryResponse;

    move-result-object v0

    if-eqz v0, :cond_253

    .line 311
    iget-object v11, v0, Landroid/system/keystore2/KeyEntryResponse;->metadata:Landroid/system/keystore2/KeyMetadata;

    if-eqz v11, :cond_253

    iget-object v11, v0, Landroid/system/keystore2/KeyEntryResponse;->metadata:Landroid/system/keystore2/KeyMetadata;

    iget-object v11, v11, Landroid/system/keystore2/KeyMetadata;->certificate:[B

    if-eqz v11, :cond_253

    .line 316
    const-string v11, "X.509"

    invoke-static {v11}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object v11

    new-instance v12, Ljava/io/ByteArrayInputStream;

    iget-object v0, v0, Landroid/system/keystore2/KeyEntryResponse;->metadata:Landroid/system/keystore2/KeyMetadata;

    iget-object v0, v0, Landroid/system/keystore2/KeyMetadata;->certificate:[B

    invoke-direct {v12, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 317
    invoke-virtual {v11, v12}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    move-result-object v0

    check-cast v0, Ljava/security/cert/X509Certificate;

    .line 318
    const-string v11, "1.3.6.1.4.1.11129.2.1.17"

    invoke-virtual {v0, v11}, Ljava/security/cert/X509Certificate;->getExtensionValue(Ljava/lang/String;)[B

    move-result-object v0

    if-nez v0, :cond_9c

    .line 320
    const-string v0, "TEE probe leaf lacks an attestation extension"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_93
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_93} :catch_265
    .catchall {:try_start_17 .. :try_end_93} :catchall_28d

    if-eqz v8, :cond_dd

    .line 384
    :try_start_95
    invoke-virtual {v8, v3}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    move-result v0
    :try_end_99
    .catch Ljava/lang/Exception; {:try_start_95 .. :try_end_99} :catch_d9

    if-eqz v0, :cond_dd

    goto :goto_d5

    .line 324
    :cond_9c
    :try_start_9c
    new-instance v11, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;

    invoke-direct {v11, v0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;-><init>([B)V
    :try_end_a1
    .catch Ljava/lang/Exception; {:try_start_9c .. :try_end_a1} :catch_265
    .catchall {:try_start_9c .. :try_end_a1} :catchall_28d

    .line 325
    :try_start_a1
    invoke-virtual {v11}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;->readObject()Lcom/android/internal/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1OctetString;->getInstance(Ljava/lang/Object;)Lcom/android/internal/org/bouncycastle/asn1/ASN1OctetString;

    move-result-object v0

    .line 326
    new-instance v12, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;

    .line 327
    invoke-virtual {v0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1OctetString;->getOctets()[B

    move-result-object v0

    invoke-direct {v12, v0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;-><init>([B)V
    :try_end_b2
    .catchall {:try_start_a1 .. :try_end_b2} :catchall_246

    .line 329
    :try_start_b2
    invoke-virtual {v12}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;->readObject()Lcom/android/internal/org/bouncycastle/asn1/ASN1Primitive;

    move-result-object v0

    .line 328
    invoke-static {v0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->getInstance(Ljava/lang/Object;)Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;

    move-result-object v0

    .line 330
    invoke-virtual {v0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->size()I

    move-result v13
    :try_end_be
    .catchall {:try_start_b2 .. :try_end_be} :catchall_237

    const/16 v14, 0x8

    if-ge v13, v14, :cond_ee

    .line 331
    :try_start_c2
    const-string v0, "TEE probe produced an incomplete KeyDescription"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c7
    .catchall {:try_start_c2 .. :try_end_c7} :catchall_e8

    .line 374
    :try_start_c7
    invoke-virtual {v12}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;->close()V
    :try_end_ca
    .catchall {:try_start_c7 .. :try_end_ca} :catchall_e2

    .line 375
    :try_start_ca
    invoke-virtual {v11}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;->close()V
    :try_end_cd
    .catch Ljava/lang/Exception; {:try_start_ca .. :try_end_cd} :catch_265
    .catchall {:try_start_ca .. :try_end_cd} :catchall_28d

    if-eqz v8, :cond_dd

    .line 384
    :try_start_cf
    invoke-virtual {v8, v3}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_dd

    :goto_d5
    invoke-virtual {v8, v3}, Ljava/security/KeyStore;->deleteEntry(Ljava/lang/String;)V
    :try_end_d8
    .catch Ljava/lang/Exception; {:try_start_cf .. :try_end_d8} :catch_d9

    goto :goto_dd

    :catch_d9
    move-exception v0

    .line 386
    invoke-static {v2, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 389
    :cond_dd
    :goto_dd
    sput-boolean v7, Lio/mesalabs/unica/nu0va/AttestationUtils;->sBootHashExtractionInProgress:Z

    :cond_df
    move-object/from16 v16, v6

    return-object v16

    :catchall_e2
    move-exception v0

    move-object v4, v0

    move-object/from16 v16, v6

    goto/16 :goto_24a

    :catchall_e8
    move-exception v0

    move-object v4, v0

    move-object/from16 v16, v6

    goto/16 :goto_23b

    .line 335
    :cond_ee
    :try_start_ee
    invoke-virtual {v0, v5}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->getObjectAt(I)Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    move-result-object v13

    .line 334
    invoke-static {v13}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Enumerated;->getInstance(Ljava/lang/Object;)Lcom/android/internal/org/bouncycastle/asn1/ASN1Enumerated;

    move-result-object v13

    .line 335
    invoke-virtual {v13}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Enumerated;->getValue()Ljava/math/BigInteger;

    move-result-object v13

    invoke-virtual {v13}, Ljava/math/BigInteger;->intValue()I

    move-result v13

    const/4 v14, 0x3

    .line 337
    invoke-virtual {v0, v14}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->getObjectAt(I)Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    move-result-object v15

    .line 336
    invoke-static {v15}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Enumerated;->getInstance(Ljava/lang/Object;)Lcom/android/internal/org/bouncycastle/asn1/ASN1Enumerated;

    move-result-object v15

    .line 337
    invoke-virtual {v15}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Enumerated;->getValue()Ljava/math/BigInteger;

    move-result-object v15

    invoke-virtual {v15}, Ljava/math/BigInteger;->intValue()I

    move-result v15
    :try_end_10f
    .catchall {:try_start_ee .. :try_end_10f} :catchall_237

    move-object/from16 v16, v6

    const/4 v6, 0x2

    if-eq v13, v5, :cond_116

    if-ne v13, v6, :cond_11a

    :cond_116
    if-eq v15, v5, :cond_144

    if-eq v15, v6, :cond_144

    .line 340
    :cond_11a
    :try_start_11a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", keymasterLevel="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_134
    .catchall {:try_start_11a .. :try_end_134} :catchall_235

    .line 374
    :try_start_134
    invoke-virtual {v12}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;->close()V
    :try_end_137
    .catchall {:try_start_134 .. :try_end_137} :catchall_244

    .line 375
    :try_start_137
    invoke-virtual {v11}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;->close()V
    :try_end_13a
    .catch Ljava/lang/Exception; {:try_start_137 .. :try_end_13a} :catch_263
    .catchall {:try_start_137 .. :try_end_13a} :catchall_28d

    if-eqz v8, :cond_28a

    .line 384
    :try_start_13c
    invoke-virtual {v8, v3}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    move-result v0
    :try_end_140
    .catch Ljava/lang/Exception; {:try_start_13c .. :try_end_140} :catch_286

    if-eqz v0, :cond_28a

    goto/16 :goto_282

    :cond_144
    const/4 v4, 0x4

    .line 345
    :try_start_145
    invoke-virtual {v0, v4}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->getObjectAt(I)Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    move-result-object v5

    .line 344
    invoke-static {v5}, Lcom/android/internal/org/bouncycastle/asn1/ASN1OctetString;->getInstance(Ljava/lang/Object;)Lcom/android/internal/org/bouncycastle/asn1/ASN1OctetString;

    move-result-object v5

    .line 345
    invoke-virtual {v5}, Lcom/android/internal/org/bouncycastle/asn1/ASN1OctetString;->getOctets()[B

    move-result-object v5

    .line 346
    invoke-static {v10, v5}, Ljava/security/MessageDigest;->isEqual([B[B)Z

    move-result v5

    if-nez v5, :cond_16c

    .line 347
    const-string v0, "TEE probe attestation challenge mismatch"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_15c
    .catchall {:try_start_145 .. :try_end_15c} :catchall_235

    .line 374
    :try_start_15c
    invoke-virtual {v12}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;->close()V
    :try_end_15f
    .catchall {:try_start_15c .. :try_end_15f} :catchall_244

    .line 375
    :try_start_15f
    invoke-virtual {v11}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;->close()V
    :try_end_162
    .catch Ljava/lang/Exception; {:try_start_15f .. :try_end_162} :catch_263
    .catchall {:try_start_15f .. :try_end_162} :catchall_28d

    if-eqz v8, :cond_28a

    .line 384
    :try_start_164
    invoke-virtual {v8, v3}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    move-result v0
    :try_end_168
    .catch Ljava/lang/Exception; {:try_start_164 .. :try_end_168} :catch_286

    if-eqz v0, :cond_28a

    goto/16 :goto_282

    :cond_16c
    const/4 v5, 0x7

    .line 350
    :try_start_16d
    invoke-virtual {v0, v5}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->getObjectAt(I)Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->getInstance(Ljava/lang/Object;)Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;

    move-result-object v0

    move v5, v7

    .line 351
    :goto_176
    invoke-virtual {v0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->size()I

    move-result v6

    if-ge v5, v6, :cond_221

    .line 352
    invoke-virtual {v0, v5}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->getObjectAt(I)Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    move-result-object v6

    invoke-static {v6}, Lcom/android/internal/org/bouncycastle/asn1/ASN1TaggedObject;->getInstance(Ljava/lang/Object;)Lcom/android/internal/org/bouncycastle/asn1/ASN1TaggedObject;

    move-result-object v6

    .line 353
    invoke-virtual {v6}, Lcom/android/internal/org/bouncycastle/asn1/ASN1TaggedObject;->getTagNo()I

    move-result v10

    const/16 v13, 0x2c0

    if-eq v10, v13, :cond_18f

    add-int/lit8 v5, v5, 0x1

    goto :goto_176

    .line 355
    :cond_18f
    invoke-virtual {v6}, Lcom/android/internal/org/bouncycastle/asn1/ASN1TaggedObject;->getBaseObject()Lcom/android/internal/org/bouncycastle/asn1/ASN1Object;

    move-result-object v0

    .line 354
    invoke-static {v0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->getInstance(Ljava/lang/Object;)Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;

    move-result-object v0

    .line 356
    invoke-virtual {v0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->size()I

    move-result v5

    if-ge v5, v4, :cond_1b2

    .line 357
    const-string v0, "TEE reports legacy RootOfTrust without verifiedBootHash"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1a2
    .catchall {:try_start_16d .. :try_end_1a2} :catchall_235

    .line 374
    :try_start_1a2
    invoke-virtual {v12}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;->close()V
    :try_end_1a5
    .catchall {:try_start_1a2 .. :try_end_1a5} :catchall_244

    .line 375
    :try_start_1a5
    invoke-virtual {v11}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;->close()V
    :try_end_1a8
    .catch Ljava/lang/Exception; {:try_start_1a5 .. :try_end_1a8} :catch_263
    .catchall {:try_start_1a5 .. :try_end_1a8} :catchall_28d

    if-eqz v8, :cond_28a

    .line 384
    :try_start_1aa
    invoke-virtual {v8, v3}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    move-result v0
    :try_end_1ae
    .catch Ljava/lang/Exception; {:try_start_1aa .. :try_end_1ae} :catch_286

    if-eqz v0, :cond_28a

    goto/16 :goto_282

    .line 361
    :cond_1b2
    :try_start_1b2
    invoke-virtual {v0, v14}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->getObjectAt(I)Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    move-result-object v0

    .line 360
    invoke-static {v0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1OctetString;->getInstance(Ljava/lang/Object;)Lcom/android/internal/org/bouncycastle/asn1/ASN1OctetString;

    move-result-object v0

    .line 361
    invoke-virtual {v0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1OctetString;->getOctets()[B

    move-result-object v4

    .line 362
    array-length v0, v4

    if-eq v0, v9, :cond_1e8

    .line 363
    array-length v0, v4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "TEE returned unexpected verifiedBootHash length: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1d8
    .catchall {:try_start_1b2 .. :try_end_1d8} :catchall_235

    .line 374
    :try_start_1d8
    invoke-virtual {v12}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;->close()V
    :try_end_1db
    .catchall {:try_start_1d8 .. :try_end_1db} :catchall_244

    .line 375
    :try_start_1db
    invoke-virtual {v11}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;->close()V
    :try_end_1de
    .catch Ljava/lang/Exception; {:try_start_1db .. :try_end_1de} :catch_263
    .catchall {:try_start_1db .. :try_end_1de} :catchall_28d

    if-eqz v8, :cond_28a

    .line 384
    :try_start_1e0
    invoke-virtual {v8, v3}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    move-result v0
    :try_end_1e4
    .catch Ljava/lang/Exception; {:try_start_1e0 .. :try_end_1e4} :catch_286

    if-eqz v0, :cond_28a

    goto/16 :goto_282

    .line 367
    :cond_1e8
    :try_start_1e8
    invoke-static {v4}, Lio/mesalabs/unica/nu0va/AttestationUtils;->isNullOrZeroBootHash([B)Z

    move-result v0

    if-eqz v0, :cond_203

    .line 368
    const-string v0, "TEE reports a zeroed verifiedBootHash"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1f3
    .catchall {:try_start_1e8 .. :try_end_1f3} :catchall_235

    .line 374
    :try_start_1f3
    invoke-virtual {v12}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;->close()V
    :try_end_1f6
    .catchall {:try_start_1f3 .. :try_end_1f6} :catchall_244

    .line 375
    :try_start_1f6
    invoke-virtual {v11}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;->close()V
    :try_end_1f9
    .catch Ljava/lang/Exception; {:try_start_1f6 .. :try_end_1f9} :catch_263
    .catchall {:try_start_1f6 .. :try_end_1f9} :catchall_28d

    if-eqz v8, :cond_28a

    .line 384
    :try_start_1fb
    invoke-virtual {v8, v3}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    move-result v0
    :try_end_1ff
    .catch Ljava/lang/Exception; {:try_start_1fb .. :try_end_1ff} :catch_286

    if-eqz v0, :cond_28a

    goto/16 :goto_282

    .line 371
    :cond_203
    :try_start_203
    const-string v0, "TEE probe returned a hardware-level verifiedBootHash"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_208
    .catchall {:try_start_203 .. :try_end_208} :catchall_235

    .line 374
    :try_start_208
    invoke-virtual {v12}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;->close()V
    :try_end_20b
    .catchall {:try_start_208 .. :try_end_20b} :catchall_244

    .line 375
    :try_start_20b
    invoke-virtual {v11}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;->close()V
    :try_end_20e
    .catch Ljava/lang/Exception; {:try_start_20b .. :try_end_20e} :catch_263
    .catchall {:try_start_20b .. :try_end_20e} :catchall_28d

    if-eqz v8, :cond_21e

    .line 384
    :try_start_210
    invoke-virtual {v8, v3}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21e

    invoke-virtual {v8, v3}, Ljava/security/KeyStore;->deleteEntry(Ljava/lang/String;)V
    :try_end_219
    .catch Ljava/lang/Exception; {:try_start_210 .. :try_end_219} :catch_21a

    goto :goto_21e

    :catch_21a
    move-exception v0

    .line 386
    invoke-static {v2, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 389
    :cond_21e
    :goto_21e
    sput-boolean v7, Lio/mesalabs/unica/nu0va/AttestationUtils;->sBootHashExtractionInProgress:Z

    return-object v4

    .line 374
    :cond_221
    :try_start_221
    invoke-virtual {v12}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;->close()V
    :try_end_224
    .catchall {:try_start_221 .. :try_end_224} :catchall_244

    .line 375
    :try_start_224
    invoke-virtual {v11}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;->close()V

    .line 376
    const-string v0, "TEE probe contained no RootOfTrust tag"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_22c
    .catch Ljava/lang/Exception; {:try_start_224 .. :try_end_22c} :catch_263
    .catchall {:try_start_224 .. :try_end_22c} :catchall_28d

    if-eqz v8, :cond_28a

    .line 384
    :try_start_22e
    invoke-virtual {v8, v3}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    move-result v0
    :try_end_232
    .catch Ljava/lang/Exception; {:try_start_22e .. :try_end_232} :catch_286

    if-eqz v0, :cond_28a

    goto :goto_282

    :catchall_235
    move-exception v0

    goto :goto_23a

    :catchall_237
    move-exception v0

    move-object/from16 v16, v6

    :goto_23a
    move-object v4, v0

    .line 326
    :goto_23b
    :try_start_23b
    invoke-virtual {v12}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;->close()V
    :try_end_23e
    .catchall {:try_start_23b .. :try_end_23e} :catchall_23f

    goto :goto_243

    :catchall_23f
    move-exception v0

    :try_start_240
    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_243
    throw v4
    :try_end_244
    .catchall {:try_start_240 .. :try_end_244} :catchall_244

    :catchall_244
    move-exception v0

    goto :goto_249

    :catchall_246
    move-exception v0

    move-object/from16 v16, v6

    :goto_249
    move-object v4, v0

    .line 324
    :goto_24a
    :try_start_24a
    invoke-virtual {v11}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;->close()V
    :try_end_24d
    .catchall {:try_start_24a .. :try_end_24d} :catchall_24e

    goto :goto_252

    :catchall_24e
    move-exception v0

    :try_start_24f
    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_252
    throw v4

    :cond_253
    move-object/from16 v16, v6

    .line 313
    const-string v0, "TEE probe returned no Keystore2 certificate metadata"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_25a
    .catch Ljava/lang/Exception; {:try_start_24f .. :try_end_25a} :catch_263
    .catchall {:try_start_24f .. :try_end_25a} :catchall_28d

    if-eqz v8, :cond_28a

    .line 384
    :try_start_25c
    invoke-virtual {v8, v3}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    move-result v0
    :try_end_260
    .catch Ljava/lang/Exception; {:try_start_25c .. :try_end_260} :catch_286

    if-eqz v0, :cond_28a

    goto :goto_282

    :catch_263
    move-exception v0

    goto :goto_275

    :catch_265
    move-exception v0

    move-object/from16 v16, v6

    goto :goto_275

    :catchall_269
    move-exception v0

    move-object/from16 v16, v6

    move-object v4, v0

    move-object/from16 v8, v16

    goto :goto_28f

    :catch_270
    move-exception v0

    move-object/from16 v16, v6

    move-object/from16 v8, v16

    .line 379
    :goto_275
    :try_start_275
    const-string v4, "TEE boot hash probe failed; RKP provisioning may be unavailable"

    invoke-static {v2, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_27a
    .catchall {:try_start_275 .. :try_end_27a} :catchall_28d

    if-eqz v8, :cond_28a

    .line 384
    :try_start_27c
    invoke-virtual {v8, v3}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_28a

    :goto_282
    invoke-virtual {v8, v3}, Ljava/security/KeyStore;->deleteEntry(Ljava/lang/String;)V
    :try_end_285
    .catch Ljava/lang/Exception; {:try_start_27c .. :try_end_285} :catch_286

    goto :goto_28a

    :catch_286
    move-exception v0

    .line 386
    invoke-static {v2, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 389
    :cond_28a
    :goto_28a
    sput-boolean v7, Lio/mesalabs/unica/nu0va/AttestationUtils;->sBootHashExtractionInProgress:Z

    return-object v16

    :catchall_28d
    move-exception v0

    move-object v4, v0

    :goto_28f
    if-eqz v8, :cond_29f

    .line 384
    :try_start_291
    invoke-virtual {v8, v3}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_29f

    invoke-virtual {v8, v3}, Ljava/security/KeyStore;->deleteEntry(Ljava/lang/String;)V
    :try_end_29a
    .catch Ljava/lang/Exception; {:try_start_291 .. :try_end_29a} :catch_29b

    goto :goto_29f

    :catch_29b
    move-exception v0

    .line 386
    invoke-static {v2, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 389
    :cond_29f
    :goto_29f
    sput-boolean v7, Lio/mesalabs/unica/nu0va/AttestationUtils;->sBootHashExtractionInProgress:Z

    .line 390
    throw v4
.end method

.method private static findDeclaredKeyMintVersion()I
    .registers 11

    const/4 v0, 0x4

    .line 633
    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "/vendor/etc/vintf"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    const-string v4, "/odm/etc/vintf"

    aput-object v4, v1, v2

    const/4 v2, 0x2

    const-string v4, "/system/etc/vintf"

    aput-object v4, v1, v2

    const/4 v2, 0x3

    const-string v4, "/system_ext/etc/vintf"

    aput-object v4, v1, v2

    const/4 v2, -0x1

    move v4, v3

    :goto_19
    if-ge v4, v0, :cond_95

    .line 638
    aget-object v5, v1, v4

    .line 639
    new-instance v6, Ljava/io/File;

    const-string v7, "manifest.xml"

    invoke-direct {v6, v5, v7}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 640
    invoke-static {v6}, Lio/mesalabs/unica/nu0va/AttestationUtils;->readKeyMintVersionFromManifest(Ljava/io/File;)I

    move-result v6

    .line 639
    invoke-static {v2, v6}, Lio/mesalabs/unica/nu0va/AttestationUtils;->minKnownVersion(II)I

    move-result v2

    .line 642
    const-string v6, "ro.boot.product.hardware.sku"

    const-string v7, ""

    invoke-static {v6, v7}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 643
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    const-string v8, ".xml"

    if-nez v7, :cond_64

    const-string v7, "[A-Za-z0-9_.-]+"

    invoke-virtual {v6, v7}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_64

    .line 644
    new-instance v7, Ljava/io/File;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "manifest_"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v7, v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v7}, Lio/mesalabs/unica/nu0va/AttestationUtils;->readKeyMintVersionFromManifest(Ljava/io/File;)I

    move-result v6

    invoke-static {v2, v6}, Lio/mesalabs/unica/nu0va/AttestationUtils;->minKnownVersion(II)I

    move-result v2

    .line 647
    :cond_64
    new-instance v6, Ljava/io/File;

    const-string v7, "manifest"

    invoke-direct {v6, v5, v7}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v5

    if-eqz v5, :cond_92

    .line 649
    array-length v6, v5

    move v7, v3

    :goto_73
    if-ge v7, v6, :cond_92

    aget-object v9, v5, v7

    .line 650
    invoke-virtual {v9}, Ljava/io/File;->isFile()Z

    move-result v10

    if-eqz v10, :cond_8f

    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_8f

    .line 652
    invoke-static {v9}, Lio/mesalabs/unica/nu0va/AttestationUtils;->readKeyMintVersionFromManifest(Ljava/io/File;)I

    move-result v9

    .line 651
    invoke-static {v2, v9}, Lio/mesalabs/unica/nu0va/AttestationUtils;->minKnownVersion(II)I

    move-result v2

    :cond_8f
    add-int/lit8 v7, v7, 0x1

    goto :goto_73

    :cond_92
    add-int/lit8 v4, v4, 0x1

    goto :goto_19

    :cond_95
    return v2
.end method

.method private static findDeclaredKeymasterHidlVersion()I
    .registers 11

    const/4 v0, 0x4

    .line 507
    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "/vendor/etc/vintf"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    const-string v4, "/odm/etc/vintf"

    aput-object v4, v1, v2

    const/4 v2, 0x2

    const-string v4, "/system/etc/vintf"

    aput-object v4, v1, v2

    const/4 v2, 0x3

    const-string v4, "/system_ext/etc/vintf"

    aput-object v4, v1, v2

    const/4 v2, -0x1

    move v4, v3

    :goto_19
    if-ge v4, v0, :cond_5f

    .line 512
    aget-object v5, v1, v4

    .line 513
    new-instance v6, Ljava/io/File;

    const-string v7, "manifest.xml"

    invoke-direct {v6, v5, v7}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 514
    invoke-static {v6}, Lio/mesalabs/unica/nu0va/AttestationUtils;->readKeymasterHidlFromManifest(Ljava/io/File;)I

    move-result v6

    .line 513
    invoke-static {v2, v6}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 515
    new-instance v6, Ljava/io/File;

    const-string v7, "manifest"

    invoke-direct {v6, v5, v7}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v5

    if-eqz v5, :cond_5c

    .line 517
    array-length v6, v5

    move v7, v3

    :goto_3b
    if-ge v7, v6, :cond_5c

    aget-object v8, v5, v7

    .line 518
    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v9

    if-eqz v9, :cond_59

    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    const-string v10, ".xml"

    invoke-virtual {v9, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_59

    .line 519
    invoke-static {v8}, Lio/mesalabs/unica/nu0va/AttestationUtils;->readKeymasterHidlFromManifest(Ljava/io/File;)I

    move-result v8

    invoke-static {v2, v8}, Ljava/lang/Math;->max(II)I

    move-result v2

    :cond_59
    add-int/lit8 v7, v7, 0x1

    goto :goto_3b

    :cond_5c
    add-int/lit8 v4, v4, 0x1

    goto :goto_19

    :cond_5f
    return v2
.end method

.method private static findRunningKeyMintVersion()I
    .registers 4

    const/4 v0, -0x1

    .line 620
    :try_start_1
    const-string v1, "android.hardware.security.keymint.IKeyMintDevice/default"

    invoke-static {v1}, Landroid/os/ServiceManager;->checkService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    if-eqz v1, :cond_20

    .line 623
    invoke-static {v1}, Landroid/hardware/security/keymint/IKeyMintDevice$Stub;->asInterface(Landroid/os/IBinder;)Landroid/hardware/security/keymint/IKeyMintDevice;

    move-result-object v1

    .line 624
    invoke-interface {v1}, Landroid/hardware/security/keymint/IKeyMintDevice;->getInterfaceVersion()I

    move-result v1
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_11} :catch_18
    .catch Ljava/lang/LinkageError; {:try_start_1 .. :try_end_11} :catch_18

    if-lez v1, :cond_20

    const/16 v2, 0x64

    if-ge v1, v2, :cond_20

    goto :goto_21

    :catch_18
    move-exception v1

    .line 627
    const-string v2, "AttestationUtils"

    const-string v3, "Unable to query runtime KeyMint HAL version"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_20
    move v1, v0

    :goto_21
    return v1
.end method

.method private static findVintfKeyMintVersion()I
    .registers 8

    const/4 v0, -0x1

    .line 597
    :try_start_1
    invoke-static {}, Landroid/os/VintfObject;->getHalNamesAndVersions()[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_39

    .line 600
    array-length v2, v1

    const/4 v3, 0x0

    move v4, v0

    :goto_a
    if-ge v3, v2, :cond_3a

    aget-object v5, v1, v3

    if-eqz v5, :cond_2e

    .line 602
    const-string v6, "android.hardware.security.keymint@"

    .line 603
    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7
    :try_end_16
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_16} :catch_31
    .catch Ljava/lang/LinkageError; {:try_start_1 .. :try_end_16} :catch_31

    if-eqz v7, :cond_2e

    .line 605
    :try_start_18
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    if-lez v5, :cond_2e

    const/16 v6, 0x64

    if-ge v5, v6, :cond_2e

    .line 606
    invoke-static {v4, v5}, Lio/mesalabs/unica/nu0va/AttestationUtils;->minKnownVersion(II)I

    move-result v4
    :try_end_2e
    .catch Ljava/lang/NumberFormatException; {:try_start_18 .. :try_end_2e} :catch_2e
    .catch Ljava/lang/RuntimeException; {:try_start_18 .. :try_end_2e} :catch_31
    .catch Ljava/lang/LinkageError; {:try_start_18 .. :try_end_2e} :catch_31

    :catch_2e
    :cond_2e
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    :catch_31
    move-exception v1

    .line 613
    const-string v2, "AttestationUtils"

    const-string v3, "Unable to query VINTF HAL versions"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_39
    move v4, v0

    :cond_3a
    return v4
.end method

.method private static findVintfKeymasterHidlVersion()I
    .registers 8

    const/4 v0, -0x1

    .line 488
    :try_start_1
    invoke-static {}, Landroid/os/VintfObject;->getHalNamesAndVersions()[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_4f

    .line 491
    array-length v2, v1

    const/4 v3, 0x0

    move v4, v0

    :goto_a
    if-ge v3, v2, :cond_50

    aget-object v5, v1, v3

    if-eqz v5, :cond_4c

    .line 493
    const-string v6, "android.hardware.keymaster@"

    .line 494
    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_4c

    .line 495
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    .line 496
    const-string v6, "4.1"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2f

    const/16 v5, 0x29

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    goto :goto_4c

    .line 497
    :cond_2f
    const-string v6, "4.0"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3e

    const/16 v5, 0x28

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    goto :goto_4c

    .line 498
    :cond_3e
    const-string v6, "3.0"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4c

    const/16 v5, 0x1e

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4
    :try_end_4c
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_4c} :catch_4f
    .catch Ljava/lang/LinkageError; {:try_start_1 .. :try_end_4c} :catch_4f

    :cond_4c
    :goto_4c
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    :catch_4f
    :cond_4f
    move v4, v0

    :cond_50
    return v4
.end method

.method private static generateRandomBytes(I)[B
    .registers 2

    .line 899
    new-array p0, p0, [B

    .line 900
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v0, p0}, Ljava/security/SecureRandom;->nextBytes([B)V

    return-object p0
.end method

.method public static getAttestVersion()I
    .registers 3

    .line 446
    invoke-static {}, Lio/mesalabs/unica/nu0va/AttestationUtils;->getKeyMintAidlVersion()I

    move-result v0

    const/16 v1, 0x12c

    if-lez v0, :cond_14

    const/16 v2, 0x64

    mul-int/2addr v0, v2

    .line 451
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v1

    goto :goto_32

    .line 457
    :cond_14
    invoke-static {}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->getInstance()Lio/mesalabs/unica/nu0va/TrickyStoreService;

    move-result-object v0

    invoke-virtual {v0}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->getKeyBoxManager()Lio/mesalabs/unica/nu0va/KeyBoxManager;

    move-result-object v0

    invoke-virtual {v0}, Lio/mesalabs/unica/nu0va/KeyBoxManager;->hasRkpKeybox()Z

    move-result v0

    if-nez v0, :cond_32

    .line 458
    invoke-static {}, Lio/mesalabs/unica/nu0va/AttestationUtils;->getKeymasterHidlVersion()I

    move-result v0

    const/16 v1, 0x28

    const/4 v2, 0x4

    if-ge v0, v1, :cond_31

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_31

    const/4 v1, 0x3

    goto :goto_32

    :cond_31
    move v1, v2

    :cond_32
    :goto_32
    return v1
.end method

.method public static getBootHash()[B
    .registers 4

    .line 207
    sget-object v0, Lio/mesalabs/unica/nu0va/AttestationUtils;->sBootHash:[B

    if-eqz v0, :cond_5

    return-object v0

    .line 209
    :cond_5
    sget-boolean v0, Lio/mesalabs/unica/nu0va/AttestationUtils;->sBootHashExtractionInProgress:Z

    const/16 v1, 0x20

    if-eqz v0, :cond_17

    .line 210
    invoke-static {}, Lio/mesalabs/unica/nu0va/AttestationUtils;->deriveBootHashFromKeybox()[B

    move-result-object v0

    if-eqz v0, :cond_12

    return-object v0

    .line 212
    :cond_12
    invoke-static {v1}, Lio/mesalabs/unica/nu0va/AttestationUtils;->generateRandomBytes(I)[B

    move-result-object v0

    return-object v0

    .line 214
    :cond_17
    const-class v0, Lio/mesalabs/unica/nu0va/AttestationUtils;

    monitor-enter v0

    .line 215
    :try_start_1a
    sget-object v2, Lio/mesalabs/unica/nu0va/AttestationUtils;->sBootHash:[B

    if-nez v2, :cond_44

    .line 217
    invoke-static {}, Lio/mesalabs/unica/nu0va/AttestationUtils;->getBootHashFromProp()[B

    move-result-object v2

    if-nez v2, :cond_28

    .line 218
    invoke-static {}, Lio/mesalabs/unica/nu0va/AttestationUtils;->extractBootHashFromTee()[B

    move-result-object v2

    :cond_28
    if-nez v2, :cond_2c

    const/4 v3, 0x1

    goto :goto_2d

    :cond_2c
    const/4 v3, 0x0

    .line 219
    :goto_2d
    sput-boolean v3, Lio/mesalabs/unica/nu0va/AttestationUtils;->sBootHashFallback:Z

    if-nez v2, :cond_35

    .line 220
    invoke-static {}, Lio/mesalabs/unica/nu0va/AttestationUtils;->deriveBootHashFromKeybox()[B

    move-result-object v2

    :cond_35
    if-nez v2, :cond_42

    .line 222
    const-string v2, "AttestationUtils"

    const-string v3, "Failed to get boot hash from prop, TEE, and keybox, using random bytes"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 223
    invoke-static {v1}, Lio/mesalabs/unica/nu0va/AttestationUtils;->generateRandomBytes(I)[B

    move-result-object v2

    .line 225
    :cond_42
    sput-object v2, Lio/mesalabs/unica/nu0va/AttestationUtils;->sBootHash:[B

    .line 227
    :cond_44
    monitor-exit v0

    return-object v2

    :goto_46
    monitor-exit v0
    :try_end_47
    .catchall {:try_start_1a .. :try_end_47} :catchall_48

    throw v1

    :catchall_48
    move-exception v1

    goto :goto_46
.end method

.method public static getBootHashFromProp()[B
    .registers 4

    .line 394
    const-string v0, "ro.boot.vbmeta.digest"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2a

    .line 395
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2a

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x40

    if-ne v2, v3, :cond_2a

    .line 399
    :try_start_17
    invoke-static {v0}, Lio/mesalabs/unica/nu0va/AttestationUtils;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v0

    .line 400
    invoke-static {v0}, Lio/mesalabs/unica/nu0va/AttestationUtils;->isNullOrZeroBootHash([B)Z

    move-result v2
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_1f} :catch_22

    if-nez v2, :cond_2a

    return-object v0

    :catch_22
    move-exception v0

    .line 402
    const-string v2, "AttestationUtils"

    const-string v3, "Failed to parse vbmeta.digest"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2a
    return-object v1
.end method

.method public static getBootKey()[B
    .registers 3

    .line 111
    sget-object v0, Lio/mesalabs/unica/nu0va/AttestationUtils;->sBootKey:[B

    .line 112
    invoke-static {v0}, Lio/mesalabs/unica/nu0va/AttestationUtils;->isNullOrZeroBootKey([B)Z

    move-result v1

    if-nez v1, :cond_9

    return-object v0

    .line 113
    :cond_9
    const-class v0, Lio/mesalabs/unica/nu0va/AttestationUtils;

    monitor-enter v0

    .line 114
    :try_start_c
    sget-object v1, Lio/mesalabs/unica/nu0va/AttestationUtils;->sBootKey:[B

    .line 115
    invoke-static {v1}, Lio/mesalabs/unica/nu0va/AttestationUtils;->isNullOrZeroBootKey([B)Z

    move-result v2

    if-eqz v2, :cond_3d

    .line 116
    invoke-static {}, Lio/mesalabs/unica/nu0va/AttestationUtils;->getBootKeyFromProp()[B

    move-result-object v1

    .line 117
    invoke-static {v1}, Lio/mesalabs/unica/nu0va/AttestationUtils;->isNullOrZeroBootKey([B)Z

    move-result v2

    sput-boolean v2, Lio/mesalabs/unica/nu0va/AttestationUtils;->sBootKeyFallback:Z

    .line 118
    invoke-static {v1}, Lio/mesalabs/unica/nu0va/AttestationUtils;->isNullOrZeroBootKey([B)Z

    move-result v2

    if-eqz v2, :cond_28

    invoke-static {}, Lio/mesalabs/unica/nu0va/AttestationUtils;->getBootKeyFromKeybox()[B

    move-result-object v1

    .line 119
    :cond_28
    invoke-static {v1}, Lio/mesalabs/unica/nu0va/AttestationUtils;->isNullOrZeroBootKey([B)Z

    move-result v2

    if-eqz v2, :cond_3b

    .line 120
    const-string v1, "AttestationUtils"

    const-string v2, "No boot key from prop or keybox, using random bytes"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v1, 0x20

    .line 121
    invoke-static {v1}, Lio/mesalabs/unica/nu0va/AttestationUtils;->generateRandomBytes(I)[B

    move-result-object v1

    .line 123
    :cond_3b
    sput-object v1, Lio/mesalabs/unica/nu0va/AttestationUtils;->sBootKey:[B

    .line 125
    :cond_3d
    monitor-exit v0

    return-object v1

    :goto_3f
    monitor-exit v0
    :try_end_40
    .catchall {:try_start_c .. :try_end_40} :catchall_41

    throw v1

    :catchall_41
    move-exception v1

    goto :goto_3f
.end method

.method private static getBootKeyFromKeybox()[B
    .registers 4

    const/4 v0, 0x0

    .line 168
    :try_start_1
    invoke-static {}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->getInstance()Lio/mesalabs/unica/nu0va/TrickyStoreService;

    move-result-object v1

    invoke-virtual {v1}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->getKeyBoxManager()Lio/mesalabs/unica/nu0va/KeyBoxManager;

    move-result-object v1

    if-eqz v1, :cond_4d

    .line 169
    invoke-virtual {v1}, Lio/mesalabs/unica/nu0va/KeyBoxManager;->hasKeyboxes()Z

    move-result v2

    if-eqz v2, :cond_4d

    .line 172
    const-string v2, "EC"

    invoke-virtual {v1, v2}, Lio/mesalabs/unica/nu0va/KeyBoxManager;->getKeybox(Ljava/lang/String;)Lio/mesalabs/unica/nu0va/KeyBoxManager$KeyBox;

    move-result-object v2

    if-nez v2, :cond_1f

    .line 174
    const-string v2, "RSA"

    invoke-virtual {v1, v2}, Lio/mesalabs/unica/nu0va/KeyBoxManager;->getKeybox(Ljava/lang/String;)Lio/mesalabs/unica/nu0va/KeyBoxManager$KeyBox;

    move-result-object v2

    :cond_1f
    if-eqz v2, :cond_4d

    .line 176
    iget-object v1, v2, Lio/mesalabs/unica/nu0va/KeyBoxManager$KeyBox;->certificates:Ljava/util/List;

    if-eqz v1, :cond_4d

    iget-object v1, v2, Lio/mesalabs/unica/nu0va/KeyBoxManager$KeyBox;->certificates:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4d

    .line 179
    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    .line 180
    iget-object v2, v2, Lio/mesalabs/unica/nu0va/KeyBoxManager$KeyBox;->certificates:Ljava/util/List;

    const/4 v3, 0x0

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/security/cert/Certificate;

    invoke-virtual {v2}, Ljava/security/cert/Certificate;->getEncoded()[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v0
    :try_end_44
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_44} :catch_45

    return-object v0

    :catch_45
    move-exception v1

    .line 182
    const-string v2, "AttestationUtils"

    const-string v3, "Failed to derive boot key from keybox issuer"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_4d
    return-object v0
.end method

.method private static getBootKeyFromProp()[B
    .registers 4

    .line 194
    const-string v0, "ro.boot.vbmeta.public_key_digest"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_24

    .line 195
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_24

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x40

    if-ne v2, v3, :cond_24

    .line 199
    :try_start_17
    invoke-static {v0}, Lio/mesalabs/unica/nu0va/AttestationUtils;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v0
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_1b} :catch_1c

    return-object v0

    :catch_1c
    move-exception v0

    .line 201
    const-string v2, "AttestationUtils"

    const-string v3, "Failed to parse vbmeta.public_key_digest"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_24
    return-object v1
.end method

.method public static getBootPatchLevel(Z)I
    .registers 2

    const/4 v0, 0x0

    .line 801
    invoke-static {p0, v0}, Lio/mesalabs/unica/nu0va/AttestationUtils;->getBootPatchLevel(Z[Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static getBootPatchLevel(Z[Ljava/lang/String;)I
    .registers 3

    .line 806
    invoke-static {}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->getInstance()Lio/mesalabs/unica/nu0va/TrickyStoreService;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->getCustomPatchLevelForPackage([Ljava/lang/String;)Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;

    move-result-object p1

    .line 805
    invoke-static {p1, p0}, Lio/mesalabs/unica/nu0va/AttestationUtils;->getBootPatchLevelFromConfig(Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;Z)I

    move-result p0

    return p0
.end method

.method private static getBootPatchLevelFromConfig(Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;Z)I
    .registers 3

    if-eqz p0, :cond_13

    .line 775
    iget-object v0, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;->boot:Ljava/lang/String;

    if-eqz v0, :cond_13

    .line 776
    iget-object p0, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;->boot:Ljava/lang/String;

    invoke-static {p0, p1}, Lio/mesalabs/unica/nu0va/AttestationUtils;->parsePatchLevel(Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_13

    .line 777
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_17

    .line 779
    :cond_13
    invoke-static {p1}, Lio/mesalabs/unica/nu0va/AttestationUtils;->getFallbackPatchLevel(Z)I

    move-result p0

    :goto_17
    return p0
.end method

.method private static getFallbackPatchLevel(Z)I
    .registers 3

    .line 864
    const-string v0, "ro.build.version.security_patch"

    const-string v1, ""

    .line 865
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 864
    const-string v1, "SECURITY_PATCH"

    invoke-static {v1, v0}, Lio/mesalabs/unica/nu0va/AttestationUtils;->spoofedBuildField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_21

    .line 866
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_21

    .line 867
    invoke-static {v0, p0}, Lio/mesalabs/unica/nu0va/AttestationUtils;->parsePatchLevel(Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_21

    .line 868
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_3c

    .line 870
    :cond_21
    sget-object v0, Ljava/time/ZoneOffset;->UTC:Ljava/time/ZoneOffset;

    invoke-static {v0}, Ljava/time/YearMonth;->now(Ljava/time/ZoneId;)Ljava/time/YearMonth;

    move-result-object v0

    .line 871
    invoke-virtual {v0}, Ljava/time/YearMonth;->getYear()I

    move-result v1

    .line 872
    invoke-virtual {v0}, Ljava/time/YearMonth;->getMonthValue()I

    move-result v0

    if-eqz p0, :cond_39

    mul-int/lit16 v1, v1, 0x2710

    mul-int/lit8 v0, v0, 0x64

    add-int/2addr v1, v0

    add-int/lit8 v1, v1, 0x5

    goto :goto_3c

    :cond_39
    mul-int/lit8 v1, v1, 0x64

    add-int/2addr v1, v0

    :goto_3c
    return v1
.end method

.method private static getKeyMintAidlVersion()I
    .registers 7

    .line 571
    const-string v0, "KeyMint default HAL version: VINTF="

    sget v1, Lio/mesalabs/unica/nu0va/AttestationUtils;->sKeyMintAidlVersion:I

    if-nez v1, :cond_61

    .line 573
    const-class v2, Lio/mesalabs/unica/nu0va/AttestationUtils;

    monitor-enter v2

    .line 574
    :try_start_9
    sget v1, Lio/mesalabs/unica/nu0va/AttestationUtils;->sKeyMintAidlVersion:I

    if-eqz v1, :cond_f

    .line 575
    monitor-exit v2

    goto :goto_61

    .line 577
    :cond_f
    invoke-static {}, Lio/mesalabs/unica/nu0va/AttestationUtils;->findDeclaredKeyMintVersion()I

    move-result v3

    const/4 v1, 0x1

    if-ge v3, v1, :cond_1a

    .line 578
    invoke-static {}, Lio/mesalabs/unica/nu0va/AttestationUtils;->findVintfKeyMintVersion()I

    move-result v3

    .line 579
    :cond_1a
    invoke-static {}, Lio/mesalabs/unica/nu0va/AttestationUtils;->findRunningKeyMintVersion()I

    move-result v4

    if-lez v3, :cond_29

    if-lez v4, :cond_27

    .line 581
    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v1

    goto :goto_2a

    :cond_27
    move v1, v3

    goto :goto_2a

    :cond_29
    move v1, v4

    :goto_2a
    if-lez v1, :cond_56

    .line 584
    sput v1, Lio/mesalabs/unica/nu0va/AttestationUtils;->sKeyMintAidlVersion:I

    .line 585
    const-string v5, "AttestationUtils"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", runtime="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", effective="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 587
    monitor-exit v2

    goto :goto_61

    :cond_56
    const/4 v1, -0x1

    .line 589
    sput v1, Lio/mesalabs/unica/nu0va/AttestationUtils;->sKeyMintAidlVersion:I

    .line 590
    const-string v0, "AttestationUtils"

    const-string v3, "KeyMint HAL version unavailable; using Android SDK fallback"

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 591
    monitor-exit v2

    :cond_61
    :goto_61
    return v1

    .line 592
    :goto_62
    monitor-exit v2
    :try_end_63
    .catchall {:try_start_9 .. :try_end_63} :catchall_64

    throw v0

    :catchall_64
    move-exception v0

    goto :goto_62
.end method

.method private static getKeymasterHidlVersion()I
    .registers 3

    .line 474
    sget v0, Lio/mesalabs/unica/nu0va/AttestationUtils;->sKeymasterHidlVersion:I

    if-nez v0, :cond_20

    .line 476
    const-class v1, Lio/mesalabs/unica/nu0va/AttestationUtils;

    monitor-enter v1

    .line 477
    :try_start_7
    sget v0, Lio/mesalabs/unica/nu0va/AttestationUtils;->sKeymasterHidlVersion:I

    if-eqz v0, :cond_d

    .line 478
    monitor-exit v1

    goto :goto_20

    .line 479
    :cond_d
    invoke-static {}, Lio/mesalabs/unica/nu0va/AttestationUtils;->findVintfKeymasterHidlVersion()I

    move-result v0

    const/4 v2, 0x1

    if-ge v0, v2, :cond_18

    .line 480
    invoke-static {}, Lio/mesalabs/unica/nu0va/AttestationUtils;->findDeclaredKeymasterHidlVersion()I

    move-result v0

    :cond_18
    if-gtz v0, :cond_1b

    const/4 v0, -0x1

    .line 481
    :cond_1b
    sput v0, Lio/mesalabs/unica/nu0va/AttestationUtils;->sKeymasterHidlVersion:I

    .line 482
    sget v0, Lio/mesalabs/unica/nu0va/AttestationUtils;->sKeymasterHidlVersion:I

    monitor-exit v1

    :cond_20
    :goto_20
    return v0

    .line 483
    :goto_21
    monitor-exit v1
    :try_end_22
    .catchall {:try_start_7 .. :try_end_22} :catchall_23

    throw v0

    :catchall_23
    move-exception v0

    goto :goto_21
.end method

.method public static getKeymasterVersion()I
    .registers 2

    .line 465
    invoke-static {}, Lio/mesalabs/unica/nu0va/AttestationUtils;->getAttestVersion()I

    move-result v0

    const/16 v1, 0x64

    if-ge v0, v1, :cond_10

    .line 467
    invoke-static {}, Lio/mesalabs/unica/nu0va/AttestationUtils;->getKeymasterHidlVersion()I

    move-result v1

    if-lez v1, :cond_10

    move v0, v1

    goto :goto_15

    :cond_10
    const/4 v1, 0x4

    if-ne v0, v1, :cond_15

    const/16 v0, 0x29

    :cond_15
    :goto_15
    return v0
.end method

.method public static getModuleHash()[B
    .registers 6

    .line 55
    sget-object v0, Lio/mesalabs/unica/nu0va/AttestationUtils;->sModuleHash:[B

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    .line 57
    array-length v2, v0

    if-eqz v2, :cond_5d

    return-object v0

    .line 59
    :cond_9
    const-class v0, Lio/mesalabs/unica/nu0va/AttestationUtils;

    monitor-enter v0

    .line 60
    :try_start_c
    sget-object v2, Lio/mesalabs/unica/nu0va/AttestationUtils;->sModuleHash:[B

    if-eqz v2, :cond_16

    .line 62
    array-length v3, v2

    if-nez v3, :cond_14

    move-object v2, v1

    :cond_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_c .. :try_end_15} :catchall_60

    return-object v2

    :cond_16
    const/4 v2, 0x0

    .line 65
    :try_start_17
    invoke-static {}, Landroid/security/KeyStore2;->getInstance()Landroid/security/KeyStore2;

    move-result-object v3

    const v4, -0x6ffffd2c

    .line 66
    invoke-virtual {v3, v4}, Landroid/security/KeyStore2;->getSupplementaryAttestationInfo(I)[B

    move-result-object v3

    if-eqz v3, :cond_35

    .line 67
    array-length v4, v3

    if-eqz v4, :cond_35

    .line 72
    const-string v4, "SHA-256"

    invoke-static {v4}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v3

    .line 73
    sput-object v3, Lio/mesalabs/unica/nu0va/AttestationUtils;->sModuleHash:[B
    :try_end_33
    .catch Landroid/security/KeyStoreException; {:try_start_17 .. :try_end_33} :catch_50
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_17 .. :try_end_33} :catch_50
    .catch Ljava/lang/RuntimeException; {:try_start_17 .. :try_end_33} :catch_42
    .catchall {:try_start_17 .. :try_end_33} :catchall_60

    .line 74
    :try_start_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_33 .. :try_end_34} :catchall_60

    return-object v3

    .line 68
    :cond_35
    :try_start_35
    const-string v3, "AttestationUtils"

    const-string v4, "MODULE_HASH supplementary data unavailable"

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 69
    new-array v3, v2, [B

    sput-object v3, Lio/mesalabs/unica/nu0va/AttestationUtils;->sModuleHash:[B
    :try_end_40
    .catch Landroid/security/KeyStoreException; {:try_start_35 .. :try_end_40} :catch_50
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_35 .. :try_end_40} :catch_50
    .catch Ljava/lang/RuntimeException; {:try_start_35 .. :try_end_40} :catch_42
    .catchall {:try_start_35 .. :try_end_40} :catchall_60

    .line 70
    :try_start_40
    monitor-exit v0

    goto :goto_5d

    :catch_42
    move-exception v3

    .line 80
    const-string v4, "AttestationUtils"

    const-string v5, "MODULE_HASH query failed"

    invoke-static {v4, v5, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 81
    new-array v2, v2, [B

    sput-object v2, Lio/mesalabs/unica/nu0va/AttestationUtils;->sModuleHash:[B

    .line 82
    monitor-exit v0

    goto :goto_5d

    :catch_50
    move-exception v3

    .line 76
    const-string v4, "AttestationUtils"

    const-string v5, "Unable to calculate MODULE_HASH from Keystore2"

    invoke-static {v4, v5, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 77
    new-array v2, v2, [B

    sput-object v2, Lio/mesalabs/unica/nu0va/AttestationUtils;->sModuleHash:[B

    .line 78
    monitor-exit v0

    :cond_5d
    :goto_5d
    return-object v1

    .line 84
    :goto_5e
    monitor-exit v0
    :try_end_5f
    .catchall {:try_start_40 .. :try_end_5f} :catchall_60

    throw v1

    :catchall_60
    move-exception v1

    goto :goto_5e
.end method

.method public static getOsVersion()I
    .registers 2

    .line 411
    const-string v0, "RELEASE"

    sget-object v1, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    .line 412
    invoke-static {v0, v1}, Lio/mesalabs/unica/nu0va/AttestationUtils;->spoofedBuildField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 411
    invoke-static {v0}, Lio/mesalabs/unica/nu0va/AttestationUtils;->osVersionFromRelease(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 413
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_23

    .line 414
    :cond_13
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-eq v0, v1, :cond_20

    .line 422
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    add-int/lit8 v0, v0, -0x14

    mul-int/lit16 v0, v0, 0x2710

    goto :goto_23

    :cond_20
    const v0, 0x249f0

    :goto_23
    return v0
.end method

.method public static getPatchLevel(Z)I
    .registers 2

    const/4 v0, 0x0

    .line 783
    invoke-static {p0, v0}, Lio/mesalabs/unica/nu0va/AttestationUtils;->getPatchLevel(Z[Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static getPatchLevel(Z[Ljava/lang/String;)I
    .registers 3

    .line 788
    invoke-static {}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->getInstance()Lio/mesalabs/unica/nu0va/TrickyStoreService;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->getCustomPatchLevelForPackage([Ljava/lang/String;)Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;

    move-result-object p1

    .line 787
    invoke-static {p1, p0}, Lio/mesalabs/unica/nu0va/AttestationUtils;->getPatchLevelFromConfig(Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;Z)I

    move-result p0

    return p0
.end method

.method private static getPatchLevelFromConfig(Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;Z)I
    .registers 3

    if-eqz p0, :cond_13

    .line 757
    iget-object v0, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;->system:Ljava/lang/String;

    if-eqz v0, :cond_13

    .line 758
    iget-object p0, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;->system:Ljava/lang/String;

    invoke-static {p0, p1}, Lio/mesalabs/unica/nu0va/AttestationUtils;->parsePatchLevel(Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_13

    .line 759
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_17

    .line 761
    :cond_13
    invoke-static {p1}, Lio/mesalabs/unica/nu0va/AttestationUtils;->getFallbackPatchLevel(Z)I

    move-result p0

    :goto_17
    return p0
.end method

.method public static getPatchLevels([Ljava/lang/String;)[I
    .registers 4

    .line 748
    invoke-static {}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->getInstance()Lio/mesalabs/unica/nu0va/TrickyStoreService;

    move-result-object v0

    invoke-virtual {v0, p0}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->getCustomPatchLevelForPackage([Ljava/lang/String;)Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;

    move-result-object p0

    const/4 v0, 0x0

    .line 749
    invoke-static {p0, v0}, Lio/mesalabs/unica/nu0va/AttestationUtils;->getPatchLevelFromConfig(Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;Z)I

    move-result v0

    const/4 v1, 0x1

    .line 750
    invoke-static {p0, v1}, Lio/mesalabs/unica/nu0va/AttestationUtils;->getVendorPatchLevelFromConfig(Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;Z)I

    move-result v2

    .line 751
    invoke-static {p0, v1}, Lio/mesalabs/unica/nu0va/AttestationUtils;->getBootPatchLevelFromConfig(Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;Z)I

    move-result p0

    .line 752
    filled-new-array {v0, v2, p0}, [I

    move-result-object p0

    return-object p0
.end method

.method public static getVendorPatchLevel(Z)I
    .registers 2

    const/4 v0, 0x0

    .line 792
    invoke-static {p0, v0}, Lio/mesalabs/unica/nu0va/AttestationUtils;->getVendorPatchLevel(Z[Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static getVendorPatchLevel(Z[Ljava/lang/String;)I
    .registers 3

    .line 797
    invoke-static {}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->getInstance()Lio/mesalabs/unica/nu0va/TrickyStoreService;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->getCustomPatchLevelForPackage([Ljava/lang/String;)Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;

    move-result-object p1

    .line 796
    invoke-static {p1, p0}, Lio/mesalabs/unica/nu0va/AttestationUtils;->getVendorPatchLevelFromConfig(Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;Z)I

    move-result p0

    return p0
.end method

.method private static getVendorPatchLevelFromConfig(Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;Z)I
    .registers 3

    if-eqz p0, :cond_13

    .line 766
    iget-object v0, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;->vendor:Ljava/lang/String;

    if-eqz v0, :cond_13

    .line 767
    iget-object p0, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;->vendor:Ljava/lang/String;

    invoke-static {p0, p1}, Lio/mesalabs/unica/nu0va/AttestationUtils;->parsePatchLevel(Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_13

    .line 768
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_17

    .line 770
    :cond_13
    invoke-static {p1}, Lio/mesalabs/unica/nu0va/AttestationUtils;->getFallbackPatchLevel(Z)I

    move-result p0

    :goto_17
    return p0
.end method

.method private static hexStringToByteArray(Ljava/lang/String;)[B
    .registers 7

    .line 905
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    and-int/lit8 v1, v0, 0x1

    if-nez v1, :cond_3b

    .line 907
    div-int/lit8 v1, v0, 0x2

    new-array v1, v1, [B

    const/4 v2, 0x0

    :goto_d
    if-ge v2, v0, :cond_3a

    .line 909
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x10

    invoke-static {v3, v4}, Ljava/lang/Character;->digit(CI)I

    move-result v3

    add-int/lit8 v5, v2, 0x1

    .line 910
    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5, v4}, Ljava/lang/Character;->digit(CI)I

    move-result v4

    if-ltz v3, :cond_32

    if-ltz v4, :cond_32

    .line 914
    div-int/lit8 v5, v2, 0x2

    shl-int/lit8 v3, v3, 0x4

    or-int/2addr v3, v4

    int-to-byte v3, v3

    aput-byte v3, v1, v5

    add-int/lit8 v2, v2, 0x2

    goto :goto_d

    .line 912
    :cond_32
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid hexadecimal character"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3a
    return-object v1

    .line 906
    :cond_3b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Odd hexadecimal length"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static declared-synchronized initBootHash()V
    .registers 4

    const-class v0, Lio/mesalabs/unica/nu0va/AttestationUtils;

    monitor-enter v0

    .line 232
    :try_start_3
    const-string v1, "AttestationUtils"

    const-string v2, "initBootHash: Starting boot hash initialization"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 233
    invoke-static {}, Lio/mesalabs/unica/nu0va/AttestationUtils;->getBootHashFromProp()[B

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1e

    .line 235
    sput-boolean v2, Lio/mesalabs/unica/nu0va/AttestationUtils;->sBootHashFallback:Z

    .line 236
    sput-object v1, Lio/mesalabs/unica/nu0va/AttestationUtils;->sBootHash:[B

    .line 237
    const-string v1, "AttestationUtils"

    const-string v2, "initBootHash: Existing vbmeta digest property found"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_68

    .line 238
    monitor-exit v0

    goto :goto_65

    .line 241
    :cond_1e
    :try_start_1e
    const-string v1, "AttestationUtils"

    const-string v3, "initBootHash: No prop; attempting early TEE extraction"

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 242
    invoke-static {}, Lio/mesalabs/unica/nu0va/AttestationUtils;->extractBootHashFromTee()[B

    move-result-object v1

    if-nez v1, :cond_2c

    const/4 v2, 0x1

    .line 243
    :cond_2c
    sput-boolean v2, Lio/mesalabs/unica/nu0va/AttestationUtils;->sBootHashFallback:Z

    if-nez v1, :cond_3b

    .line 245
    const-string v1, "AttestationUtils"

    const-string v2, "initBootHash: No TEE digest, trying keybox-derived fallback"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 246
    invoke-static {}, Lio/mesalabs/unica/nu0va/AttestationUtils;->deriveBootHashFromKeybox()[B

    move-result-object v1

    :cond_3b
    if-nez v1, :cond_4a

    .line 249
    const-string v1, "AttestationUtils"

    const-string v2, "initBootHash: No keybox available, using per-boot random fallback"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v1, 0x20

    .line 250
    invoke-static {v1}, Lio/mesalabs/unica/nu0va/AttestationUtils;->generateRandomBytes(I)[B

    move-result-object v1

    :cond_4a
    if-eqz v1, :cond_5d

    .line 254
    sput-object v1, Lio/mesalabs/unica/nu0va/AttestationUtils;->sBootHash:[B

    .line 255
    const-string v2, "AttestationUtils"

    const-string v3, "initBootHash: hash extracted/generated, setting prop"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 256
    invoke-static {v1}, Lio/mesalabs/unica/nu0va/AttestationUtils;->bytesToHex([B)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lio/mesalabs/unica/nu0va/AttestationUtils;->setVbmetaDigestProp(Ljava/lang/String;)V

    goto :goto_64

    .line 258
    :cond_5d
    const-string v1, "AttestationUtils"

    const-string v2, "initBootHash: Failed to extract/generate boot hash"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_64
    .catchall {:try_start_1e .. :try_end_64} :catchall_68

    .line 260
    :goto_64
    monitor-exit v0

    :goto_65
    return-void

    :goto_66
    :try_start_66
    monitor-exit v0
    :try_end_67
    .catchall {:try_start_66 .. :try_end_67} :catchall_68

    throw v1

    :catchall_68
    move-exception v1

    goto :goto_66
.end method

.method public static invalidateFallbackBootState()V
    .registers 2

    .line 94
    sget-boolean v0, Lio/mesalabs/unica/nu0va/AttestationUtils;->sBootKeyFallback:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    sput-object v1, Lio/mesalabs/unica/nu0va/AttestationUtils;->sBootKey:[B

    .line 95
    :cond_7
    sget-boolean v0, Lio/mesalabs/unica/nu0va/AttestationUtils;->sBootHashFallback:Z

    if-eqz v0, :cond_d

    sput-object v1, Lio/mesalabs/unica/nu0va/AttestationUtils;->sBootHash:[B

    :cond_d
    return-void
.end method

.method public static isNullOrZeroBootHash([B)Z
    .registers 1

    .line 107
    invoke-static {p0}, Lio/mesalabs/unica/nu0va/AttestationUtils;->isNullOrZeroBootKey([B)Z

    move-result p0

    return p0
.end method

.method public static isNullOrZeroBootKey([B)Z
    .registers 6

    const/4 v0, 0x1

    if-eqz p0, :cond_11

    .line 100
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_6
    if-ge v3, v1, :cond_11

    aget-byte v4, p0, v3

    if-eqz v4, :cond_e

    move v0, v2

    goto :goto_11

    :cond_e
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    :cond_11
    :goto_11
    return v0
.end method

.method private static isValidPatchDate(III)Z
    .registers 5

    const/16 v0, 0x7e8

    if-lt p0, v0, :cond_21

    .line 842
    invoke-static {}, Ljava/time/Year;->now()Ljava/time/Year;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/Year;->getValue()I

    move-result v0

    if-gt p0, v0, :cond_21

    const/4 v0, 0x1

    if-lt p1, v0, :cond_21

    const/16 v1, 0xc

    if-gt p1, v1, :cond_21

    if-lt p2, v0, :cond_21

    .line 844
    invoke-static {p0, p1}, Ljava/time/YearMonth;->of(II)Ljava/time/YearMonth;

    move-result-object p0

    invoke-virtual {p0}, Ljava/time/YearMonth;->lengthOfMonth()I

    move-result p0

    if-le p2, p0, :cond_22

    :cond_21
    const/4 v0, 0x0

    :cond_22
    return v0
.end method

.method public static isValidPatchLevel(Ljava/lang/String;)Z
    .registers 1

    .line 811
    invoke-static {p0}, Lio/mesalabs/unica/nu0va/AttestationUtils;->parsePatchDate(Ljava/lang/String;)[I

    move-result-object p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    goto :goto_9

    :cond_8
    const/4 p0, 0x0

    :goto_9
    return p0
.end method

.method private static minKnownVersion(II)I
    .registers 3

    const/4 v0, 0x1

    if-ge p0, v0, :cond_5

    move p0, p1

    goto :goto_b

    :cond_5
    if-lt p1, v0, :cond_b

    .line 660
    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    :cond_b
    :goto_b
    return p0
.end method

.method private static osVersionFromRelease(Ljava/lang/String;)Ljava/lang/Integer;
    .registers 6

    const/4 v0, 0x0

    if-eqz p0, :cond_40

    .line 428
    const-string v1, "^(\\d{1,2})(?:\\.(\\d{1,2}))?"

    .line 429
    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 430
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_40

    const/4 v1, 0x1

    .line 431
    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x2

    .line 432
    invoke-virtual {p0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_30

    invoke-virtual {p0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    goto :goto_31

    :cond_30
    const/4 p0, 0x0

    :goto_31
    if-lt v2, v1, :cond_40

    const/16 v1, 0x63

    if-gt v2, v1, :cond_40

    mul-int/lit16 v2, v2, 0x2710

    mul-int/lit8 p0, p0, 0x64

    add-int/2addr v2, p0

    .line 433
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    :cond_40
    return-object v0
.end method

.method private static parsePatchDate(Ljava/lang/String;)[I
    .registers 8

    const/4 v0, 0x0

    if-eqz p0, :cond_6d

    .line 821
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 822
    sget-object v1, Lio/mesalabs/unica/nu0va/AttestationUtils;->PATCH_DATE_FORMAT:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_6d

    .line 823
    const-string v1, "-"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 824
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x8

    const/4 v3, 0x6

    if-eq v1, v3, :cond_2a

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ne v1, v2, :cond_6d

    :cond_2a
    const/4 v1, 0x0

    move v4, v1

    .line 825
    :goto_2c
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_41

    .line 826
    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x30

    if-lt v5, v6, :cond_6d

    const/16 v6, 0x39

    if-gt v5, v6, :cond_6d

    add-int/lit8 v4, v4, 0x1

    goto :goto_2c

    :cond_41
    const/4 v4, 0x4

    .line 830
    :try_start_42
    invoke-virtual {p0, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 831
    invoke-virtual {p0, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 832
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    if-ne v5, v2, :cond_61

    .line 833
    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    goto :goto_62

    :cond_61
    const/4 p0, 0x1

    .line 834
    :goto_62
    invoke-static {v1, v4, p0}, Lio/mesalabs/unica/nu0va/AttestationUtils;->isValidPatchDate(III)Z

    move-result v2

    if-eqz v2, :cond_6d

    .line 835
    filled-new-array {v1, v4, p0}, [I

    move-result-object p0
    :try_end_6c
    .catch Ljava/lang/NumberFormatException; {:try_start_42 .. :try_end_6c} :catch_6d

    return-object p0

    :catch_6d
    :cond_6d
    return-object v0
.end method

.method private static parsePatchLevel(Ljava/lang/String;Z)Ljava/lang/Integer;
    .registers 4

    const/4 v0, 0x0

    if-eqz p0, :cond_4a

    .line 848
    const-string v1, "no"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4a

    const-string v1, "prop"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4a

    .line 851
    invoke-static {p0}, Lio/mesalabs/unica/nu0va/AttestationUtils;->parsePatchDate(Ljava/lang/String;)[I

    move-result-object v1

    if-nez v1, :cond_2e

    .line 853
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Ignoring invalid patch level: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "AttestationUtils"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4a

    :cond_2e
    const/4 p0, 0x1

    const/4 v0, 0x0

    if-eqz p1, :cond_3f

    .line 856
    aget p1, v1, v0

    mul-int/lit16 p1, p1, 0x2710

    aget p0, v1, p0

    mul-int/lit8 p0, p0, 0x64

    add-int/2addr p1, p0

    const/4 p0, 0x2

    aget p0, v1, p0

    goto :goto_45

    .line 857
    :cond_3f
    aget p1, v1, v0

    mul-int/lit8 p1, p1, 0x64

    aget p0, v1, p0

    :goto_45
    add-int/2addr p1, p0

    .line 856
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    :cond_4a
    :goto_4a
    return-object v0
.end method

.method private static readKeyMintVersionFromManifest(Ljava/io/File;)I
    .registers 19

    .line 664
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 v7, -0x1

    return v7

    .line 666
    :cond_8
    :try_start_8
    new-instance v2, Ljava/io/FileInputStream;
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_a} :catch_14f

    move-object/from16 v3, p0

    :try_start_c
    invoke-direct {v2, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_f} :catch_14d

    .line 667
    :try_start_f
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    .line 668
    const-string v4, "UTF-8"

    invoke-interface {v0, v2, v4}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 677
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v4
    :try_end_1c
    .catchall {:try_start_f .. :try_end_1c} :catchall_13f

    const/4 v7, -0x1

    const/4 v8, -0x1

    const/4 v9, -0x1

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_25
    const/4 v1, 0x1

    if-eq v4, v1, :cond_13b

    const/4 v1, 0x2

    .line 679
    const-string v5, "interface"

    const-string v6, "hal"

    if-ne v4, v1, :cond_da

    .line 680
    :try_start_2f
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    .line 681
    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_51

    if-gez v9, :cond_51

    .line 682
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v9

    .line 683
    const-string v1, "aidl"

    const-string v4, "format"

    const/4 v6, 0x0

    invoke-interface {v0, v6, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    move-object v13, v6

    move-object v15, v13

    const/4 v11, 0x0

    goto/16 :goto_132

    :cond_51
    const/4 v6, 0x0

    if-eqz v10, :cond_132

    if-lez v9, :cond_132

    .line 688
    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_64

    .line 689
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v8

    move-object v12, v6

    const/4 v14, 0x0

    goto/16 :goto_132

    .line 692
    :cond_64
    const-string v4, "name"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_83

    .line 693
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    if-gtz v8, :cond_80

    .line 695
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v4

    add-int/lit8 v5, v9, 0x1

    if-ne v4, v5, :cond_7f

    move-object v13, v1

    :cond_7f
    move-object v1, v12

    :cond_80
    move-object v12, v1

    goto/16 :goto_132

    .line 696
    :cond_83
    const-string v4, "version"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9d

    .line 697
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v4

    add-int/lit8 v5, v9, 0x1

    if-ne v4, v5, :cond_9d

    .line 698
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v15

    goto/16 :goto_132

    .line 699
    :cond_9d
    const-string v4, "instance"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b8

    if-lez v8, :cond_b8

    .line 700
    const-string v1, "default"

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v14, v1

    goto/16 :goto_132

    .line 701
    :cond_b8
    const-string v4, "fqname"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_132

    .line 702
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 703
    const-string v4, "IKeyMintDevice/default"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_d8

    const-string v4, "::IKeyMintDevice/default"

    .line 704
    invoke-virtual {v1, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_132

    :cond_d8
    const/4 v11, 0x1

    goto :goto_132

    :cond_da
    const/4 v1, 0x3

    if-ne v4, v1, :cond_132

    .line 710
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    if-lez v8, :cond_102

    .line 711
    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_102

    .line 712
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v4

    if-ne v4, v8, :cond_102

    .line 713
    const-string v1, "IKeyMintDevice"

    invoke-virtual {v1, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_fc

    if-eqz v14, :cond_fc

    const/16 v16, 0x1

    goto :goto_fe

    :cond_fc
    const/16 v16, 0x0

    :goto_fe
    or-int v11, v11, v16

    const/4 v8, -0x1

    goto :goto_132

    :cond_102
    if-lez v9, :cond_132

    .line 715
    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_132

    .line 716
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v1

    if-ne v1, v9, :cond_132

    if-eqz v10, :cond_130

    .line 717
    const-string v1, "android.hardware.security.keymint"

    invoke-virtual {v1, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_118
    .catchall {:try_start_2f .. :try_end_118} :catchall_138

    if-eqz v1, :cond_130

    if-eqz v11, :cond_130

    if-eqz v15, :cond_125

    .line 722
    :try_start_11e
    invoke-static {v15}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_122
    .catch Ljava/lang/NumberFormatException; {:try_start_11e .. :try_end_122} :catch_123
    .catchall {:try_start_11e .. :try_end_122} :catchall_138

    goto :goto_126

    :catch_123
    const/4 v1, -0x1

    goto :goto_126

    :cond_125
    const/4 v1, 0x1

    :goto_126
    if-lez v1, :cond_130

    const/16 v4, 0x64

    if-ge v1, v4, :cond_130

    .line 728
    :try_start_12c
    invoke-static {v7, v1}, Lio/mesalabs/unica/nu0va/AttestationUtils;->minKnownVersion(II)I

    move-result v7

    :cond_130
    const/4 v8, -0x1

    const/4 v9, -0x1

    .line 678
    :cond_132
    :goto_132
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v4
    :try_end_136
    .catchall {:try_start_12c .. :try_end_136} :catchall_138

    goto/16 :goto_25

    :catchall_138
    move-exception v0

    move-object v1, v0

    goto :goto_142

    .line 736
    :cond_13b
    :try_start_13b
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_13e
    .catch Ljava/lang/Exception; {:try_start_13b .. :try_end_13e} :catch_14b

    goto :goto_16b

    :catchall_13f
    move-exception v0

    move-object v1, v0

    const/4 v7, -0x1

    .line 666
    :goto_142
    :try_start_142
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_145
    .catchall {:try_start_142 .. :try_end_145} :catchall_146

    goto :goto_14a

    :catchall_146
    move-exception v0

    :try_start_147
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_14a
    throw v1
    :try_end_14b
    .catch Ljava/lang/Exception; {:try_start_147 .. :try_end_14b} :catch_14b

    :catch_14b
    move-exception v0

    goto :goto_153

    :catch_14d
    move-exception v0

    goto :goto_152

    :catch_14f
    move-exception v0

    move-object/from16 v3, p0

    :goto_152
    const/4 v7, -0x1

    .line 737
    :goto_153
    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unable to parse VINTF manifest "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AttestationUtils"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_16b
    return v7
.end method

.method private static readKeymasterHidlFromManifest(Ljava/io/File;)I
    .registers 14

    .line 527
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_109

    .line 529
    :try_start_7
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_c} :catch_109

    .line 530
    :try_start_c
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object p0

    .line 531
    const-string v2, "UTF-8"

    invoke-interface {p0, v0, v2}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 535
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v2
    :try_end_19
    .catchall {:try_start_c .. :try_end_19} :catchall_fe

    const/4 v3, 0x0

    const/4 v4, 0x0

    move v5, v1

    move v8, v5

    move-object v7, v3

    move v6, v4

    :goto_1f
    const/4 v9, 0x1

    if-eq v2, v9, :cond_fa

    const/4 v10, 0x2

    .line 537
    const-string v11, "hal"

    if-ne v2, v10, :cond_d4

    .line 538
    :try_start_27
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    .line 539
    invoke-virtual {v11, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_48

    .line 540
    const-string v2, "format"

    invoke-interface {p0, v3, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_43

    .line 541
    const-string v6, "hidl"

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_43

    move v6, v4

    goto :goto_44

    :cond_43
    move v6, v9

    :goto_44
    move v8, v1

    move-object v7, v3

    goto/16 :goto_f2

    :cond_48
    if-eqz v6, :cond_f2

    .line 544
    const-string v9, "name"

    invoke-virtual {v9, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5f

    .line 545
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    if-nez v7, :cond_f2

    move-object v7, v2

    goto/16 :goto_f2

    .line 547
    :cond_5f
    const-string v9, "version"

    invoke-virtual {v9, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    const/16 v10, 0x1e

    const/16 v11, 0x28

    const/16 v12, 0x29

    if-eqz v9, :cond_9d

    .line 548
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 549
    const-string v9, "4.1"

    invoke-virtual {v9, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_83

    invoke-static {v8, v12}, Ljava/lang/Math;->max(II)I

    move-result v8

    goto/16 :goto_f2

    .line 550
    :cond_83
    const-string v9, "4.0"

    invoke-virtual {v9, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_90

    invoke-static {v8, v11}, Ljava/lang/Math;->max(II)I

    move-result v8

    goto :goto_f2

    .line 551
    :cond_90
    const-string v9, "3.0"

    invoke-virtual {v9, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f2

    invoke-static {v8, v10}, Ljava/lang/Math;->max(II)I

    move-result v8

    goto :goto_f2

    .line 552
    :cond_9d
    const-string v9, "fqname"

    invoke-virtual {v9, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f2

    .line 553
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 554
    const-string v9, "@4.1::"

    invoke-virtual {v2, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_ba

    invoke-static {v8, v12}, Ljava/lang/Math;->max(II)I

    move-result v8

    goto :goto_f2

    .line 555
    :cond_ba
    const-string v9, "@4.0::"

    invoke-virtual {v2, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_c7

    invoke-static {v8, v11}, Ljava/lang/Math;->max(II)I

    move-result v8

    goto :goto_f2

    .line 556
    :cond_c7
    const-string v9, "@3.0::"

    invoke-virtual {v2, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_f2

    invoke-static {v8, v10}, Ljava/lang/Math;->max(II)I

    move-result v8

    goto :goto_f2

    :cond_d4
    const/4 v9, 0x3

    if-ne v2, v9, :cond_f2

    .line 558
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f2

    if-eqz v6, :cond_f1

    .line 559
    const-string v2, "android.hardware.keymaster"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f1

    if-lez v8, :cond_f1

    .line 560
    invoke-static {v5, v8}, Ljava/lang/Math;->max(II)I

    move-result v5

    :cond_f1
    move v6, v4

    .line 536
    :cond_f2
    :goto_f2
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2
    :try_end_f6
    .catchall {:try_start_27 .. :try_end_f6} :catchall_f8

    goto/16 :goto_1f

    :catchall_f8
    move-exception p0

    goto :goto_100

    .line 565
    :cond_fa
    :try_start_fa
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_fd
    .catch Ljava/lang/Exception; {:try_start_fa .. :try_end_fd} :catch_10a

    goto :goto_10a

    :catchall_fe
    move-exception p0

    move v5, v1

    .line 529
    :goto_100
    :try_start_100
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_103
    .catchall {:try_start_100 .. :try_end_103} :catchall_104

    goto :goto_108

    :catchall_104
    move-exception v0

    :try_start_105
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_108
    throw p0
    :try_end_109
    .catch Ljava/lang/Exception; {:try_start_105 .. :try_end_109} :catch_10a

    :catch_109
    :cond_109
    move v5, v1

    :catch_10a
    :goto_10a
    return v5
.end method

.method private static setVbmetaDigestProp(Ljava/lang/String;)V
    .registers 5

    .line 264
    const-string v0, "ro.boot.vbmeta.digest"

    .line 0
    const-string v1, "Verified-boot digest write returned but property read-back did not match; length="

    .line 264
    const-string v2, "AttestationUtils"

    if-eqz p0, :cond_47

    const-string v3, "[0-9a-fA-F]{64}"

    invoke-virtual {p0, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_47

    .line 269
    :try_start_10
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 270
    const-string v3, ""

    invoke-static {v0, v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 271
    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2b

    .line 272
    const-string p0, "Verified-boot digest property update confirmed"

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4c

    .line 275
    :cond_2b
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 274
    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3f
    .catch Ljava/lang/RuntimeException; {:try_start_10 .. :try_end_3f} :catch_40

    goto :goto_4c

    :catch_40
    move-exception p0

    .line 278
    const-string v0, "Unable to publish TEE-provided digest to ro.boot.vbmeta.digest"

    invoke-static {v2, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_4c

    .line 265
    :cond_47
    const-string p0, "Rejecting invalid verified-boot digest format"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_4c
    return-void
.end method

.method private static spoofedBuildField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    const-string v0, "persist.sys.pif."

    .line 438
    :try_start_2
    const-string v1, "persist.sys.unica.pif"

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1
    :try_end_9
    .catchall {:try_start_2 .. :try_end_9} :catchall_2c

    const-string v2, ""

    if-eqz v1, :cond_24

    :try_start_d
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_24
    if-eqz v2, :cond_2c

    .line 439
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result p0
    :try_end_2a
    .catchall {:try_start_d .. :try_end_2a} :catchall_2c

    if-eqz p0, :cond_2d

    :catchall_2c
    :cond_2c
    move-object v2, p1

    :cond_2d
    return-object v2
.end method
