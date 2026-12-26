.class public final Lio/mesalabs/unica/nu0va/CertificateGenerator;
.super Ljava/lang/Object;
.source "CertificateGenerator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;
    }
.end annotation


# static fields
.field public static final ATTESTATION_OID:Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;

.field private static final BC_PROVIDER:Lcom/android/internal/org/bouncycastle/jce/provider/BouncyCastleProvider;

.field private static final MAX_ATTESTATION_CHALLENGE_SIZE:I = 0x80

.field private static final SERIAL_RANDOM:Ljava/security/SecureRandom;

.field private static final TAG:Ljava/lang/String; = "CertificateGenerator"


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 63
    new-instance v0, Lcom/android/internal/org/bouncycastle/jce/provider/BouncyCastleProvider;

    invoke-direct {v0}, Lcom/android/internal/org/bouncycastle/jce/provider/BouncyCastleProvider;-><init>()V

    sput-object v0, Lio/mesalabs/unica/nu0va/CertificateGenerator;->BC_PROVIDER:Lcom/android/internal/org/bouncycastle/jce/provider/BouncyCastleProvider;

    .line 64
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    sput-object v0, Lio/mesalabs/unica/nu0va/CertificateGenerator;->SERIAL_RANDOM:Ljava/security/SecureRandom;

    .line 66
    new-instance v0, Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    const-string v1, "1.3.6.1.4.1.11129.2.1.17"

    invoke-direct {v0, v1}, Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;-><init>(Ljava/lang/String;)V

    sput-object v0, Lio/mesalabs/unica/nu0va/CertificateGenerator;->ATTESTATION_OID:Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static buildAttestExtension(Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;II)Lcom/android/internal/org/bouncycastle/asn1/x509/Extension;
    .registers 21

    move-object/from16 v1, p0

    move/from16 v2, p1

    .line 284
    iget-object v0, v1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->attestationChallenge:[B

    const-string v3, "CertificateGenerator"

    if-eqz v0, :cond_2e

    iget-object v0, v1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->attestationChallenge:[B

    array-length v0, v0

    const/16 v4, 0x80

    if-le v0, v4, :cond_2e

    .line 286
    iget-object v0, v1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->attestationChallenge:[B

    array-length v0, v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Attestation challenge too large: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " bytes (max 128)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x0

    return-object v1

    .line 291
    :cond_2e
    :try_start_2e
    invoke-static {}, Lio/mesalabs/unica/nu0va/AttestationUtils;->getBootKey()[B

    move-result-object v0

    .line 292
    invoke-static {}, Lio/mesalabs/unica/nu0va/AttestationUtils;->getBootHash()[B

    move-result-object v4

    const/4 v5, 0x4

    .line 294
    new-array v6, v5, [Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    new-instance v7, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    invoke-direct {v7, v0}, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    const/4 v8, 0x0

    aput-object v7, v6, v8

    sget-object v0, Lcom/android/internal/org/bouncycastle/asn1/ASN1Boolean;->TRUE:Lcom/android/internal/org/bouncycastle/asn1/ASN1Boolean;

    const/4 v7, 0x1

    aput-object v0, v6, v7

    new-instance v0, Lcom/android/internal/org/bouncycastle/asn1/ASN1Enumerated;

    invoke-direct {v0, v8}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Enumerated;-><init>(I)V

    const/4 v9, 0x2

    aput-object v0, v6, v9

    new-instance v0, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    invoke-direct {v0, v4}, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    const/4 v4, 0x3

    aput-object v0, v6, v4

    .line 300
    new-instance v0, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;

    invoke-direct {v0, v6}, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;-><init>([Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 303
    iget-object v6, v1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->packages:[Ljava/lang/String;

    invoke-static {v6}, Lio/mesalabs/unica/nu0va/AttestationUtils;->getPatchLevels([Ljava/lang/String;)[I

    move-result-object v6

    .line 307
    new-instance v10, Ljava/util/TreeMap;

    invoke-direct {v10}, Ljava/util/TreeMap;-><init>()V

    .line 308
    iget-object v11, v1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->purpose:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_7b

    .line 309
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    iget-object v12, v1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->purpose:Ljava/util/List;

    invoke-static {v12}, Lio/mesalabs/unica/nu0va/CertificateGenerator;->toIntegerSet(Ljava/util/List;)Lcom/android/internal/org/bouncycastle/asn1/DERSet;

    move-result-object v12

    invoke-virtual {v10, v11, v12}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 311
    :cond_7b
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    new-instance v12, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    iget v13, v1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->algorithm:I

    int-to-long v13, v13

    invoke-direct {v12, v13, v14}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {v10, v11, v12}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 312
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    new-instance v12, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    iget v13, v1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->keySize:I

    int-to-long v13, v13

    invoke-direct {v12, v13, v14}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {v10, v11, v12}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 313
    iget-object v11, v1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->digest:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    move-result v11

    const/4 v12, 0x5

    if-nez v11, :cond_af

    .line 314
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    iget-object v13, v1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->digest:Ljava/util/List;

    invoke-static {v13}, Lio/mesalabs/unica/nu0va/CertificateGenerator;->toIntegerSet(Ljava/util/List;)Lcom/android/internal/org/bouncycastle/asn1/DERSet;

    move-result-object v13

    invoke-virtual {v10, v11, v13}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 316
    :cond_af
    iget-object v11, v1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->padding:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    move-result v11

    const/4 v13, 0x6

    if-nez v11, :cond_c5

    .line 317
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    iget-object v14, v1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->padding:Ljava/util/List;

    invoke-static {v14}, Lio/mesalabs/unica/nu0va/CertificateGenerator;->toIntegerSet(Ljava/util/List;)Lcom/android/internal/org/bouncycastle/asn1/DERSet;

    move-result-object v14

    invoke-virtual {v10, v11, v14}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 319
    :cond_c5
    iget v11, v1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->algorithm:I

    if-ne v11, v4, :cond_df

    const/16 v11, 0xa

    .line 321
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    new-instance v14, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    iget v15, v1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->ecCurve:I

    move/from16 v17, v4

    move/from16 v16, v5

    int-to-long v4, v15

    invoke-direct {v14, v4, v5}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {v10, v11, v14}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_115

    :cond_df
    move/from16 v17, v4

    move/from16 v16, v5

    .line 322
    iget v4, v1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->algorithm:I

    if-ne v4, v7, :cond_115

    const/16 v4, 0xc8

    .line 323
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-instance v5, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    iget-object v11, v1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->rsaPublicExponent:Ljava/math/BigInteger;

    if-eqz v11, :cond_f6

    .line 324
    iget-object v11, v1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->rsaPublicExponent:Ljava/math/BigInteger;

    goto :goto_f8

    :cond_f6
    sget-object v11, Ljava/security/spec/RSAKeyGenParameterSpec;->F4:Ljava/math/BigInteger;

    :goto_f8
    invoke-direct {v5, v11}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(Ljava/math/BigInteger;)V

    .line 323
    invoke-virtual {v10, v4, v5}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 326
    iget-object v4, v1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->rsaOaepMgfDigest:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_115

    const/16 v4, 0xcb

    .line 327
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-object v5, v1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->rsaOaepMgfDigest:Ljava/util/List;

    invoke-static {v5}, Lio/mesalabs/unica/nu0va/CertificateGenerator;->toIntegerSet(Ljava/util/List;)Lcom/android/internal/org/bouncycastle/asn1/DERSet;

    move-result-object v5

    invoke-virtual {v10, v4, v5}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 330
    :cond_115
    :goto_115
    invoke-static {v1}, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->-$$Nest$fgetmUserAuthFields(Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;)Ljava/util/TreeMap;

    move-result-object v4

    invoke-virtual {v10, v4}, Ljava/util/TreeMap;->putAll(Ljava/util/Map;)V

    const/16 v4, 0x2be

    .line 331
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-instance v5, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    const-wide/16 v14, 0x0

    invoke-direct {v5, v14, v15}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {v10, v4, v5}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v4, 0x2c0

    .line 332
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v10, v4, v0}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v0, 0x2c1

    .line 333
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v4, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    invoke-static {}, Lio/mesalabs/unica/nu0va/AttestationUtils;->getOsVersion()I

    move-result v5

    int-to-long v14, v5

    invoke-direct {v4, v14, v15}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {v10, v0, v4}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v0, 0x2c2

    .line 334
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v4, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    aget v5, v6, v8

    int-to-long v14, v5

    invoke-direct {v4, v14, v15}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {v10, v0, v4}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 335
    iget-object v0, v1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->brand:[B

    if-eqz v0, :cond_16d

    const/16 v0, 0x2c6

    .line 336
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v4, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    iget-object v5, v1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->brand:[B

    invoke-direct {v4, v5}, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    invoke-virtual {v10, v0, v4}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 338
    :cond_16d
    iget-object v0, v1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->device:[B

    if-eqz v0, :cond_181

    const/16 v0, 0x2c7

    .line 339
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v4, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    iget-object v5, v1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->device:[B

    invoke-direct {v4, v5}, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    invoke-virtual {v10, v0, v4}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 341
    :cond_181
    iget-object v0, v1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->product:[B

    if-eqz v0, :cond_195

    const/16 v0, 0x2c8

    .line 342
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v4, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    iget-object v5, v1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->product:[B

    invoke-direct {v4, v5}, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    invoke-virtual {v10, v0, v4}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 344
    :cond_195
    iget-object v0, v1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->manufacturer:[B

    if-eqz v0, :cond_1a9

    const/16 v0, 0x2cc

    .line 345
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v4, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    iget-object v5, v1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->manufacturer:[B

    invoke-direct {v4, v5}, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    invoke-virtual {v10, v0, v4}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 347
    :cond_1a9
    iget-object v0, v1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->model:[B

    if-eqz v0, :cond_1bd

    const/16 v0, 0x2cd

    .line 348
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v4, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    iget-object v5, v1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->model:[B

    invoke-direct {v4, v5}, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    invoke-virtual {v10, v0, v4}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1bd
    const/16 v0, 0x2ce

    .line 350
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v4, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    aget v5, v6, v7

    int-to-long v14, v5

    invoke-direct {v4, v14, v15}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {v10, v0, v4}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v0, 0x2cf

    .line 351
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v4, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    aget v5, v6, v9

    int-to-long v5, v5

    invoke-direct {v4, v5, v6}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {v10, v0, v4}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 353
    invoke-static {}, Lio/mesalabs/unica/nu0va/AttestationUtils;->getAttestVersion()I

    move-result v4

    .line 354
    new-instance v5, Ljava/util/TreeMap;

    invoke-direct {v5}, Ljava/util/TreeMap;-><init>()V

    const/16 v0, 0x2bd

    .line 355
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v6, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    invoke-direct {v6, v14, v15}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {v5, v0, v6}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v0, 0x190

    if-lt v4, v0, :cond_212

    .line 357
    invoke-static {}, Lio/mesalabs/unica/nu0va/AttestationUtils;->getModuleHash()[B

    move-result-object v0

    if-eqz v0, :cond_212

    const/16 v6, 0x2d4

    .line 359
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    new-instance v11, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    invoke-direct {v11, v0}, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    invoke-virtual {v5, v6, v11}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_212
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_212} :catch_298

    :cond_212
    const/16 v0, 0x2c5

    .line 363
    :try_start_214
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v6, v1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->attestationApplicationId:[B

    if-eqz v6, :cond_224

    .line 364
    new-instance v6, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    iget-object v11, v1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->attestationApplicationId:[B

    invoke-direct {v6, v11}, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    goto :goto_22c

    .line 365
    :cond_224
    iget-object v6, v1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->packages:[Ljava/lang/String;

    move/from16 v11, p2

    invoke-static {v11, v6}, Lio/mesalabs/unica/nu0va/CertificateGenerator;->createApplicationId(I[Ljava/lang/String;)Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    move-result-object v6

    .line 363
    :goto_22c
    invoke-virtual {v5, v0, v6}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_22f
    .catchall {:try_start_214 .. :try_end_22f} :catchall_230

    goto :goto_236

    :catchall_230
    move-exception v0

    .line 367
    :try_start_231
    const-string v6, "Failed to create application ID"

    invoke-static {v3, v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_236
    const/16 v0, 0x8

    .line 370
    new-array v0, v0, [Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    new-instance v6, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    int-to-long v14, v4

    invoke-direct {v6, v14, v15}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    aput-object v6, v0, v8

    new-instance v4, Lcom/android/internal/org/bouncycastle/asn1/ASN1Enumerated;

    invoke-direct {v4, v2}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Enumerated;-><init>(I)V

    aput-object v4, v0, v7

    new-instance v4, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    .line 373
    invoke-static {}, Lio/mesalabs/unica/nu0va/AttestationUtils;->getKeymasterVersion()I

    move-result v6

    int-to-long v6, v6

    invoke-direct {v4, v6, v7}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    aput-object v4, v0, v9

    new-instance v4, Lcom/android/internal/org/bouncycastle/asn1/ASN1Enumerated;

    invoke-direct {v4, v2}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Enumerated;-><init>(I)V

    aput-object v4, v0, v17

    new-instance v2, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    .line 375
    iget-object v4, v1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->attestationChallenge:[B

    if-eqz v4, :cond_265

    iget-object v1, v1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->attestationChallenge:[B

    goto :goto_267

    :cond_265
    new-array v1, v8, [B

    :goto_267
    invoke-direct {v2, v1}, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    aput-object v2, v0, v16

    new-instance v1, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    new-array v2, v8, [B

    invoke-direct {v1, v2}, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    aput-object v1, v0, v12

    .line 377
    invoke-static {v5}, Lio/mesalabs/unica/nu0va/CertificateGenerator;->toAuthorizationList(Ljava/util/TreeMap;)Lcom/android/internal/org/bouncycastle/asn1/DERSequence;

    move-result-object v1

    aput-object v1, v0, v13

    .line 378
    invoke-static {v10}, Lio/mesalabs/unica/nu0va/CertificateGenerator;->toAuthorizationList(Ljava/util/TreeMap;)Lcom/android/internal/org/bouncycastle/asn1/DERSequence;

    move-result-object v1

    const/4 v2, 0x7

    aput-object v1, v0, v2

    .line 381
    new-instance v1, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;

    invoke-direct {v1, v0}, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;-><init>([Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 382
    new-instance v0, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    invoke-virtual {v1}, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;->getEncoded()[B

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    .line 384
    new-instance v1, Lcom/android/internal/org/bouncycastle/asn1/x509/Extension;

    sget-object v2, Lio/mesalabs/unica/nu0va/CertificateGenerator;->ATTESTATION_OID:Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    invoke-direct {v1, v2, v8, v0}, Lcom/android/internal/org/bouncycastle/asn1/x509/Extension;-><init>(Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;ZLcom/android/internal/org/bouncycastle/asn1/ASN1OctetString;)V
    :try_end_297
    .catch Ljava/lang/Exception; {:try_start_231 .. :try_end_297} :catch_298

    return-object v1

    :catch_298
    move-exception v0

    .line 386
    const-string v1, "Failed to build attestation extension"

    invoke-static {v3, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 387
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private static buildCertificate(Ljava/security/KeyPair;Lio/mesalabs/unica/nu0va/KeyBoxManager$KeyBox;Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;II)Ljava/security/cert/X509Certificate;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 219
    iget-object v0, p2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->certificateSerial:Ljava/math/BigInteger;

    if-eqz v0, :cond_7

    .line 220
    iget-object v2, p2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->certificateSerial:Ljava/math/BigInteger;

    goto :goto_b

    :cond_7
    invoke-static {}, Lio/mesalabs/unica/nu0va/CertificateGenerator;->generateRandomSerial()Ljava/math/BigInteger;

    move-result-object v2

    .line 221
    :goto_b
    iget-object v0, p2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->certificateNotBefore:Ljava/util/Date;

    if-eqz v0, :cond_12

    .line 222
    iget-object v3, p2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->certificateNotBefore:Ljava/util/Date;

    goto :goto_17

    :cond_12
    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    .line 223
    :goto_17
    iget-object v0, p2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->certificateNotAfter:Ljava/util/Date;

    const/4 v7, 0x0

    if-eqz v0, :cond_1f

    .line 224
    iget-object v4, p2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->certificateNotAfter:Ljava/util/Date;

    goto :goto_2b

    .line 225
    :cond_1f
    iget-object v0, p1, Lio/mesalabs/unica/nu0va/KeyBoxManager$KeyBox;->certificates:Ljava/util/List;

    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/security/cert/X509Certificate;

    invoke-virtual {v0}, Ljava/security/cert/X509Certificate;->getNotAfter()Ljava/util/Date;

    move-result-object v4

    .line 226
    :goto_2b
    iget-object v0, p2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->certificateSubject:Ljavax/security/auth/x500/X500Principal;

    if-eqz v0, :cond_3a

    .line 227
    iget-object v0, p2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->certificateSubject:Ljavax/security/auth/x500/X500Principal;

    invoke-virtual {v0}, Ljavax/security/auth/x500/X500Principal;->getEncoded()[B

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;->getInstance(Ljava/lang/Object;)Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;

    move-result-object v5

    goto :goto_41

    :cond_3a
    new-instance v5, Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;

    const-string v0, "CN=Android Keystore Key"

    invoke-direct {v5, v0}, Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;-><init>(Ljava/lang/String;)V

    .line 230
    :goto_41
    invoke-virtual {p0}, Ljava/security/KeyPair;->getPublic()Ljava/security/PublicKey;

    move-result-object p0

    invoke-interface {p0}, Ljava/security/PublicKey;->getEncoded()[B

    move-result-object p0

    .line 229
    invoke-static {p0}, Lcom/android/internal/org/bouncycastle/asn1/x509/SubjectPublicKeyInfo;->getInstance(Ljava/lang/Object;)Lcom/android/internal/org/bouncycastle/asn1/x509/SubjectPublicKeyInfo;

    move-result-object v6

    .line 232
    new-instance v0, Lcom/android/internal/org/bouncycastle/cert/X509v3CertificateBuilder;

    move-object v1, p3

    invoke-direct/range {v0 .. v6}, Lcom/android/internal/org/bouncycastle/cert/X509v3CertificateBuilder;-><init>(Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;Ljava/math/BigInteger;Ljava/util/Date;Ljava/util/Date;Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;Lcom/android/internal/org/bouncycastle/asn1/x509/SubjectPublicKeyInfo;)V

    .line 241
    iget-object p0, p2, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->purpose:Ljava/util/List;

    invoke-static {p0}, Lio/mesalabs/unica/nu0va/CertificateGenerator;->keyUsageFromPurposes(Ljava/util/List;)I

    move-result p0

    if-eqz p0, :cond_66

    .line 243
    sget-object p3, Lcom/android/internal/org/bouncycastle/asn1/x509/Extension;->keyUsage:Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    new-instance v1, Lcom/android/internal/org/bouncycastle/asn1/x509/KeyUsage;

    invoke-direct {v1, p0}, Lcom/android/internal/org/bouncycastle/asn1/x509/KeyUsage;-><init>(I)V

    const/4 p0, 0x1

    invoke-virtual {v0, p3, p0, v1}, Lcom/android/internal/org/bouncycastle/cert/X509v3CertificateBuilder;->addExtension(Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;ZLcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)Lcom/android/internal/org/bouncycastle/cert/X509v3CertificateBuilder;

    .line 245
    :cond_66
    invoke-static {p2, p4, p5}, Lio/mesalabs/unica/nu0va/CertificateGenerator;->buildAttestExtension(Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;II)Lcom/android/internal/org/bouncycastle/asn1/x509/Extension;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/internal/org/bouncycastle/cert/X509v3CertificateBuilder;->addExtension(Lcom/android/internal/org/bouncycastle/asn1/x509/Extension;)Lcom/android/internal/org/bouncycastle/cert/X509v3CertificateBuilder;

    .line 247
    iget-object p0, p1, Lio/mesalabs/unica/nu0va/KeyBoxManager$KeyBox;->keyPair:Ljava/security/KeyPair;

    invoke-virtual {p0}, Ljava/security/KeyPair;->getPrivate()Ljava/security/PrivateKey;

    move-result-object p0

    invoke-interface {p0}, Ljava/security/PrivateKey;->getAlgorithm()Ljava/lang/String;

    move-result-object p0

    .line 249
    const-string p2, "EC"

    invoke-virtual {p2, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_82

    .line 250
    const-string p2, "SHA256withECDSA"

    goto :goto_8c

    .line 251
    :cond_82
    const-string p2, "RSA"

    invoke-virtual {p2, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_d5

    .line 252
    const-string p2, "SHA256withRSA"

    .line 257
    :goto_8c
    iget-object p3, p1, Lio/mesalabs/unica/nu0va/KeyBoxManager$KeyBox;->keyPair:Ljava/security/KeyPair;

    invoke-virtual {p3}, Ljava/security/KeyPair;->getPrivate()Ljava/security/PrivateKey;

    move-result-object p3

    .line 259
    :try_start_92
    invoke-static {p0}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    move-result-object p0

    new-instance p4, Ljava/security/spec/PKCS8EncodedKeySpec;

    .line 260
    invoke-interface {p3}, Ljava/security/PrivateKey;->getEncoded()[B

    move-result-object p5

    invoke-direct {p4, p5}, Ljava/security/spec/PKCS8EncodedKeySpec;-><init>([B)V

    invoke-virtual {p0, p4}, Ljava/security/KeyFactory;->generatePrivate(Ljava/security/spec/KeySpec;)Ljava/security/PrivateKey;

    move-result-object p3
    :try_end_a3
    .catch Ljava/lang/Exception; {:try_start_92 .. :try_end_a3} :catch_a3

    .line 262
    :catch_a3
    new-instance p0, Lcom/android/internal/org/bouncycastle/operator/jcajce/JcaContentSignerBuilder;

    invoke-direct {p0, p2}, Lcom/android/internal/org/bouncycastle/operator/jcajce/JcaContentSignerBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Lcom/android/internal/org/bouncycastle/operator/jcajce/JcaContentSignerBuilder;->build(Ljava/security/PrivateKey;)Lcom/android/internal/org/bouncycastle/operator/ContentSigner;

    move-result-object p0

    .line 264
    invoke-virtual {v0, p0}, Lcom/android/internal/org/bouncycastle/cert/X509v3CertificateBuilder;->build(Lcom/android/internal/org/bouncycastle/operator/ContentSigner;)Lcom/android/internal/org/bouncycastle/cert/X509CertificateHolder;

    move-result-object p0

    .line 265
    const-string p2, "X.509"

    invoke-static {p2}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object p2

    .line 266
    new-instance p3, Ljava/io/ByteArrayInputStream;

    .line 267
    invoke-virtual {p0}, Lcom/android/internal/org/bouncycastle/cert/X509CertificateHolder;->getEncoded()[B

    move-result-object p0

    invoke-direct {p3, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 266
    invoke-virtual {p2, p3}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    move-result-object p0

    check-cast p0, Ljava/security/cert/X509Certificate;

    .line 268
    iget-object p1, p1, Lio/mesalabs/unica/nu0va/KeyBoxManager$KeyBox;->certificates:Ljava/util/List;

    invoke-interface {p1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/security/cert/X509Certificate;

    invoke-virtual {p1}, Ljava/security/cert/X509Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/security/cert/X509Certificate;->verify(Ljava/security/PublicKey;)V

    return-object p0

    .line 254
    :cond_d5
    new-instance p1, Ljava/security/InvalidKeyException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Unsupported issuer signing key algorithm: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static createApplicationId(I[Ljava/lang/String;)Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 428
    invoke-static {}, Landroid/app/ActivityThread;->currentApplication()Landroid/app/Application;

    move-result-object v0

    if-nez v0, :cond_14

    .line 429
    invoke-static {}, Landroid/app/ActivityThread;->currentActivityThread()Landroid/app/ActivityThread;

    move-result-object v1

    if-eqz v1, :cond_14

    .line 431
    invoke-static {}, Landroid/app/ActivityThread;->currentActivityThread()Landroid/app/ActivityThread;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ActivityThread;->getSystemContext()Landroid/app/ContextImpl;

    move-result-object v0

    :cond_14
    if-eqz v0, :cond_124

    .line 437
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    if-eqz v0, :cond_11c

    if-eqz p1, :cond_21

    .line 443
    array-length v1, p1

    if-nez v1, :cond_25

    .line 444
    :cond_21
    invoke-virtual {v0, p0}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object p1

    :cond_25
    if-eqz p1, :cond_107

    .line 446
    array-length v1, p1

    if-eqz v1, :cond_107

    .line 450
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 451
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 452
    const-string v4, "SHA-256"

    invoke-static {v4}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v4

    const/4 v5, 0x0

    move v6, v5

    :goto_3c
    const/4 v7, 0x2

    const/4 v8, 0x1

    if-ge v6, v1, :cond_ba

    .line 454
    aget-object v9, p1, v6

    .line 458
    :try_start_42
    invoke-static {p0}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v10

    const/high16 v11, 0x8000000

    .line 457
    invoke-virtual {v0, v9, v11, v10}, Landroid/content/pm/PackageManager;->getPackageInfoAsUser(Ljava/lang/String;II)Landroid/content/pm/PackageInfo;

    move-result-object v10
    :try_end_4c
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_42 .. :try_end_4c} :catch_a3

    if-eqz v10, :cond_b7

    .line 465
    new-array v7, v7, [Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    .line 466
    new-instance v11, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    sget-object v12, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v9, v12}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v9

    invoke-direct {v11, v9}, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    aput-object v11, v7, v5

    .line 467
    new-instance v9, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    invoke-virtual {v10}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v11

    invoke-direct {v9, v11, v12}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    aput-object v9, v7, v8

    .line 468
    new-instance v8, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;

    invoke-direct {v8, v7}, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;-><init>([Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 470
    iget-object v7, v10, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    if-eqz v7, :cond_b7

    .line 471
    iget-object v7, v10, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    invoke-virtual {v7}, Landroid/content/pm/SigningInfo;->hasMultipleSigners()Z

    move-result v7

    if-eqz v7, :cond_83

    .line 472
    iget-object v7, v10, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    invoke-virtual {v7}, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;

    move-result-object v7

    goto :goto_89

    .line 473
    :cond_83
    iget-object v7, v10, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    invoke-virtual {v7}, Landroid/content/pm/SigningInfo;->getSigningCertificateHistory()[Landroid/content/pm/Signature;

    move-result-object v7

    :goto_89
    if-eqz v7, :cond_b7

    .line 475
    array-length v8, v7

    move v9, v5

    :goto_8d
    if-ge v9, v8, :cond_b7

    aget-object v10, v7, v9

    .line 476
    invoke-virtual {v10}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v10

    invoke-virtual {v4, v10}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v10

    invoke-static {v10}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v10

    invoke-interface {v3, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    goto :goto_8d

    .line 460
    :catch_a3
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Package not found: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "CertificateGenerator"

    invoke-static {v8, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_b7
    add-int/lit8 v6, v6, 0x1

    goto :goto_3c

    .line 482
    :cond_ba
    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result p0

    new-array p0, p0, [Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    .line 484
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move v0, v5

    :goto_c5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_e0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/nio/ByteBuffer;

    add-int/lit8 v3, v0, 0x1

    .line 485
    new-instance v4, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    invoke-direct {v4, v1}, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    aput-object v4, p0, v0

    move v0, v3

    goto :goto_c5

    .line 488
    :cond_e0
    new-array p1, v7, [Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    .line 489
    new-instance v0, Lcom/android/internal/org/bouncycastle/asn1/DERSet;

    new-array v1, v5, [Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    invoke-interface {v2, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    invoke-direct {v0, v1}, Lcom/android/internal/org/bouncycastle/asn1/DERSet;-><init>([Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    aput-object v0, p1, v5

    .line 490
    new-instance v0, Lcom/android/internal/org/bouncycastle/asn1/DERSet;

    invoke-direct {v0, p0}, Lcom/android/internal/org/bouncycastle/asn1/DERSet;-><init>([Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    aput-object v0, p1, v8

    .line 492
    new-instance p0, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    new-instance v0, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;

    invoke-direct {v0, p1}, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;-><init>([Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    invoke-virtual {v0}, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;->getEncoded()[B

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    return-object p0

    .line 447
    :cond_107
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "No packages found for UID: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 439
    :cond_11c
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "createApplicationId: PackageManager not found!"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 434
    :cond_124
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "createApplicationId: no application or system context"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static generateCertificateChain(Ljava/security/KeyPair;Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;II)Ljava/util/List;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/security/KeyPair;",
            "Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;",
            "II)",
            "Ljava/util/List<",
            "Ljava/security/cert/Certificate;",
            ">;"
        }
    .end annotation

    .line 164
    iget-object v0, p1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->attestationChallenge:[B

    const/4 v6, 0x0

    const-string v7, "CertificateGenerator"

    if-eqz v0, :cond_2b

    iget-object v0, p1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->attestationChallenge:[B

    array-length v0, v0

    const/16 v1, 0x80

    if-le v0, v1, :cond_2b

    .line 166
    iget-object v0, p1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->attestationChallenge:[B

    array-length v0, v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Attestation challenge too large: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " bytes (max 128)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_cd

    :cond_2b
    if-eqz p0, :cond_c8

    .line 171
    invoke-virtual {p0}, Ljava/security/KeyPair;->getPublic()Ljava/security/PublicKey;

    move-result-object v0

    if-eqz v0, :cond_c8

    iget v0, p1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->algorithm:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_3d

    iget v0, p1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->algorithm:I

    const/4 v3, 0x1

    if-ne v0, v3, :cond_c8

    .line 176
    :cond_3d
    invoke-static {}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->getInstance()Lio/mesalabs/unica/nu0va/TrickyStoreService;

    move-result-object v0

    invoke-virtual {v0}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->getKeyBoxManager()Lio/mesalabs/unica/nu0va/KeyBoxManager;

    move-result-object v0

    .line 177
    iget v3, p1, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->algorithm:I

    const-string v4, "RSA"

    const-string v5, "EC"

    if-ne v3, v1, :cond_4f

    move-object v1, v5

    goto :goto_50

    :cond_4f
    move-object v1, v4

    .line 178
    :goto_50
    invoke-virtual {p0}, Ljava/security/KeyPair;->getPublic()Ljava/security/PublicKey;

    move-result-object v3

    invoke-interface {v3}, Ljava/security/PublicKey;->getAlgorithm()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_65

    .line 179
    const-string v0, "Requested algorithm differs from generated key material"

    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_cd

    .line 182
    :cond_65
    invoke-virtual {v0, v1}, Lio/mesalabs/unica/nu0va/KeyBoxManager;->getKeybox(Ljava/lang/String;)Lio/mesalabs/unica/nu0va/KeyBoxManager$KeyBox;

    move-result-object v3

    if-nez v3, :cond_9a

    .line 185
    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_72

    move-object v5, v4

    .line 186
    :cond_72
    invoke-virtual {v0, v5}, Lio/mesalabs/unica/nu0va/KeyBoxManager;->getKeybox(Ljava/lang/String;)Lio/mesalabs/unica/nu0va/KeyBoxManager$KeyBox;

    move-result-object v3

    if-eqz v3, :cond_9a

    .line 188
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "Using "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " issuer for "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " subject"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9a
    if-nez v3, :cond_a6

    .line 192
    const-string v0, "No suitable issuer keybox for "

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_cd

    :cond_a6
    move-object v1, v3

    .line 197
    :try_start_a7
    invoke-virtual {v1}, Lio/mesalabs/unica/nu0va/KeyBoxManager$KeyBox;->getIssuerSubject()Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;

    move-result-object v3

    move-object v0, p0

    move-object v2, p1

    move v4, p2

    move v5, p3

    .line 199
    invoke-static/range {v0 .. v5}, Lio/mesalabs/unica/nu0va/CertificateGenerator;->buildCertificate(Ljava/security/KeyPair;Lio/mesalabs/unica/nu0va/KeyBoxManager$KeyBox;Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;II)Ljava/security/cert/X509Certificate;

    move-result-object v0

    .line 201
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 202
    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 203
    iget-object v0, v1, Lio/mesalabs/unica/nu0va/KeyBoxManager$KeyBox;->certificates:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_c0
    .catch Ljava/lang/Exception; {:try_start_a7 .. :try_end_c0} :catch_c1

    goto :goto_ce

    :catch_c1
    move-exception v0

    .line 206
    const-string v1, "Failed to generate certificate chain"

    invoke-static {v7, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_cd

    .line 173
    :cond_c8
    const-string v0, "Invalid key pair or unsupported requested algorithm"

    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_cd
    move-object v2, v6

    :goto_ce
    return-object v2
.end method

.method public static generateKeyPair(Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;)Ljava/security/KeyPair;
    .registers 7

    .line 138
    const-string v0, "CertificateGenerator"

    .line 0
    const-string v1, "Unsupported algorithm: "

    const/4 v2, 0x0

    .line 138
    :try_start_5
    iget v3, p0, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->algorithm:I

    const/4 v4, 0x3

    if-ne v3, v4, :cond_1d

    .line 139
    const-string v1, "EC"

    invoke-static {v1}, Ljava/security/KeyPairGenerator;->getInstance(Ljava/lang/String;)Ljava/security/KeyPairGenerator;

    move-result-object v1

    .line 140
    new-instance v3, Ljava/security/spec/ECGenParameterSpec;

    invoke-virtual {p0}, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->getEcCurveName()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v3, p0}, Ljava/security/spec/ECGenParameterSpec;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/security/KeyPairGenerator;->initialize(Ljava/security/spec/AlgorithmParameterSpec;)V

    goto :goto_3b

    .line 141
    :cond_1d
    iget v3, p0, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->algorithm:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_40

    .line 142
    const-string v1, "RSA"

    invoke-static {v1}, Ljava/security/KeyPairGenerator;->getInstance(Ljava/lang/String;)Ljava/security/KeyPairGenerator;

    move-result-object v1

    .line 143
    new-instance v3, Ljava/security/spec/RSAKeyGenParameterSpec;

    iget v4, p0, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->keySize:I

    .line 145
    iget-object v5, p0, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->rsaPublicExponent:Ljava/math/BigInteger;

    if-eqz v5, :cond_33

    iget-object p0, p0, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->rsaPublicExponent:Ljava/math/BigInteger;

    goto :goto_35

    :cond_33
    sget-object p0, Ljava/security/spec/RSAKeyGenParameterSpec;->F4:Ljava/math/BigInteger;

    :goto_35
    invoke-direct {v3, v4, p0}, Ljava/security/spec/RSAKeyGenParameterSpec;-><init>(ILjava/math/BigInteger;)V

    .line 143
    invoke-virtual {v1, v3}, Ljava/security/KeyPairGenerator;->initialize(Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 151
    :goto_3b
    invoke-virtual {v1}, Ljava/security/KeyPairGenerator;->generateKeyPair()Ljava/security/KeyPair;

    move-result-object v2

    goto :goto_59

    .line 148
    :cond_40
    iget p0, p0, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->algorithm:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_52
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_52} :catch_53

    goto :goto_59

    :catch_53
    move-exception p0

    .line 153
    const-string v1, "Failed to generate key pair"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_59
    return-object v2
.end method

.method private static generateRandomSerial()Ljava/math/BigInteger;
    .registers 3

    .line 279
    new-instance v0, Ljava/math/BigInteger;

    const/16 v1, 0x3f

    sget-object v2, Lio/mesalabs/unica/nu0va/CertificateGenerator;->SERIAL_RANDOM:Ljava/security/SecureRandom;

    invoke-direct {v0, v1, v2}, Ljava/math/BigInteger;-><init>(ILjava/util/Random;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->setBit(I)Ljava/math/BigInteger;

    move-result-object v0

    return-object v0
.end method

.method private static keyUsageFromPurposes(Ljava/util/List;)I
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)I"
        }
    .end annotation

    .line 413
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_5
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_30

    const/4 v2, 0x2

    if-eq v1, v2, :cond_2d

    const/4 v2, 0x5

    if-eq v1, v2, :cond_2a

    const/4 v2, 0x6

    if-eq v1, v2, :cond_27

    const/4 v2, 0x7

    if-ne v1, v2, :cond_32

    or-int/lit8 v0, v0, 0x4

    goto :goto_32

    :cond_27
    or-int/lit8 v0, v0, 0x8

    goto :goto_32

    :cond_2a
    or-int/lit8 v0, v0, 0x20

    goto :goto_32

    :cond_2d
    or-int/lit16 v0, v0, 0x80

    goto :goto_32

    :cond_30
    or-int/lit8 v0, v0, 0x10

    :cond_32
    :goto_32
    goto :goto_5

    :cond_33
    return v0
.end method

.method private static toAuthorizationList(Ljava/util/TreeMap;)Lcom/android/internal/org/bouncycastle/asn1/DERSequence;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/TreeMap<",
            "Ljava/lang/Integer;",
            "Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;",
            ">;)",
            "Lcom/android/internal/org/bouncycastle/asn1/DERSequence;"
        }
    .end annotation

    .line 400
    new-instance v0, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;

    invoke-direct {v0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;-><init>()V

    .line 401
    invoke-virtual {p0}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 402
    new-instance v2, Lcom/android/internal/org/bouncycastle/asn1/DERTaggedObject;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    const/4 v4, 0x1

    invoke-direct {v2, v4, v3, v1}, Lcom/android/internal/org/bouncycastle/asn1/DERTaggedObject;-><init>(ZILcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    invoke-virtual {v0, v2}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;->add(Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    goto :goto_d

    .line 404
    :cond_33
    new-instance p0, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;

    invoke-direct {p0, v0}, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;-><init>(Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;)V

    return-object p0
.end method

.method private static toIntegerSet(Ljava/util/List;)Lcom/android/internal/org/bouncycastle/asn1/DERSet;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)",
            "Lcom/android/internal/org/bouncycastle/asn1/DERSet;"
        }
    .end annotation

    .line 392
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    new-array v1, v0, [Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v0, :cond_1e

    .line 394
    new-instance v3, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    int-to-long v4, v4

    invoke-direct {v3, v4, v5}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 396
    :cond_1e
    new-instance p0, Lcom/android/internal/org/bouncycastle/asn1/DERSet;

    invoke-direct {p0, v1}, Lcom/android/internal/org/bouncycastle/asn1/DERSet;-><init>([Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    return-object p0
.end method
