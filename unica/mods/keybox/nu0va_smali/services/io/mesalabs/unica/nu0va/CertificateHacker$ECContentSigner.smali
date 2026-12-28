.class Lio/mesalabs/unica/nu0va/CertificateHacker$ECContentSigner;
.super Ljava/lang/Object;
.source "CertificateHacker.java"

# interfaces
.implements Lcom/android/internal/org/bouncycastle/operator/ContentSigner;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/mesalabs/unica/nu0va/CertificateHacker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ECContentSigner"
.end annotation


# instance fields
.field private final algId:Lcom/android/internal/org/bouncycastle/asn1/x509/AlgorithmIdentifier;

.field private final keyParam:Lcom/android/internal/org/bouncycastle/crypto/params/ECPrivateKeyParameters;

.field private final stream:Ljava/io/ByteArrayOutputStream;


# direct methods
.method constructor <init>(Lcom/android/internal/org/bouncycastle/asn1/x509/AlgorithmIdentifier;Lcom/android/internal/org/bouncycastle/crypto/params/ECPrivateKeyParameters;)V
    .registers 3

    .line 259
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 260
    iput-object p1, p0, Lio/mesalabs/unica/nu0va/CertificateHacker$ECContentSigner;->algId:Lcom/android/internal/org/bouncycastle/asn1/x509/AlgorithmIdentifier;

    .line 261
    iput-object p2, p0, Lio/mesalabs/unica/nu0va/CertificateHacker$ECContentSigner;->keyParam:Lcom/android/internal/org/bouncycastle/crypto/params/ECPrivateKeyParameters;

    .line 262
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iput-object p1, p0, Lio/mesalabs/unica/nu0va/CertificateHacker$ECContentSigner;->stream:Ljava/io/ByteArrayOutputStream;

    return-void
.end method


# virtual methods
.method public getAlgorithmIdentifier()Lcom/android/internal/org/bouncycastle/asn1/x509/AlgorithmIdentifier;
    .registers 1

    .line 267
    iget-object p0, p0, Lio/mesalabs/unica/nu0va/CertificateHacker$ECContentSigner;->algId:Lcom/android/internal/org/bouncycastle/asn1/x509/AlgorithmIdentifier;

    return-object p0
.end method

.method public getOutputStream()Ljava/io/OutputStream;
    .registers 1

    .line 272
    iget-object p0, p0, Lio/mesalabs/unica/nu0va/CertificateHacker$ECContentSigner;->stream:Ljava/io/ByteArrayOutputStream;

    return-object p0
.end method

.method public getSignature()[B
    .registers 5

    .line 278
    :try_start_0
    iget-object v0, p0, Lio/mesalabs/unica/nu0va/CertificateHacker$ECContentSigner;->stream:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    .line 279
    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    .line 280
    invoke-virtual {v1, v0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v0

    .line 282
    new-instance v1, Lcom/android/internal/org/bouncycastle/crypto/signers/ECDSASigner;

    invoke-direct {v1}, Lcom/android/internal/org/bouncycastle/crypto/signers/ECDSASigner;-><init>()V

    .line 283
    iget-object p0, p0, Lio/mesalabs/unica/nu0va/CertificateHacker$ECContentSigner;->keyParam:Lcom/android/internal/org/bouncycastle/crypto/params/ECPrivateKeyParameters;

    const/4 v2, 0x1

    invoke-virtual {v1, v2, p0}, Lcom/android/internal/org/bouncycastle/crypto/signers/ECDSASigner;->init(ZLcom/android/internal/org/bouncycastle/crypto/CipherParameters;)V

    .line 284
    invoke-virtual {v1, v0}, Lcom/android/internal/org/bouncycastle/crypto/signers/ECDSASigner;->generateSignature([B)[Ljava/math/BigInteger;

    move-result-object p0

    .line 286
    new-instance v0, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;

    invoke-direct {v0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;-><init>()V

    .line 287
    new-instance v1, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    const/4 v3, 0x0

    aget-object v3, p0, v3

    invoke-direct {v1, v3}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(Ljava/math/BigInteger;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;->add(Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 288
    new-instance v1, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    aget-object p0, p0, v2

    invoke-direct {v1, p0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(Ljava/math/BigInteger;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;->add(Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 289
    new-instance p0, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;

    invoke-direct {p0, v0}, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;-><init>(Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;)V

    invoke-virtual {p0}, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;->getEncoded()[B

    move-result-object p0
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_42} :catch_43

    return-object p0

    :catch_43
    move-exception p0

    .line 291
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Failed to generate ECDSA signature"

    invoke-direct {v0, v1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method
