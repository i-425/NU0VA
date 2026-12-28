.class Lio/mesalabs/unica/nu0va/CertificateHacker$RSAContentSigner;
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
    name = "RSAContentSigner"
.end annotation


# instance fields
.field private final algId:Lcom/android/internal/org/bouncycastle/asn1/x509/AlgorithmIdentifier;

.field private final keyParam:Lcom/android/internal/org/bouncycastle/crypto/params/RSAKeyParameters;

.field private final stream:Ljava/io/ByteArrayOutputStream;


# direct methods
.method constructor <init>(Lcom/android/internal/org/bouncycastle/asn1/x509/AlgorithmIdentifier;Lcom/android/internal/org/bouncycastle/crypto/params/RSAKeyParameters;)V
    .registers 3

    .line 301
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 302
    iput-object p1, p0, Lio/mesalabs/unica/nu0va/CertificateHacker$RSAContentSigner;->algId:Lcom/android/internal/org/bouncycastle/asn1/x509/AlgorithmIdentifier;

    .line 303
    iput-object p2, p0, Lio/mesalabs/unica/nu0va/CertificateHacker$RSAContentSigner;->keyParam:Lcom/android/internal/org/bouncycastle/crypto/params/RSAKeyParameters;

    .line 304
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iput-object p1, p0, Lio/mesalabs/unica/nu0va/CertificateHacker$RSAContentSigner;->stream:Ljava/io/ByteArrayOutputStream;

    return-void
.end method


# virtual methods
.method public getAlgorithmIdentifier()Lcom/android/internal/org/bouncycastle/asn1/x509/AlgorithmIdentifier;
    .registers 1

    .line 309
    iget-object p0, p0, Lio/mesalabs/unica/nu0va/CertificateHacker$RSAContentSigner;->algId:Lcom/android/internal/org/bouncycastle/asn1/x509/AlgorithmIdentifier;

    return-object p0
.end method

.method public getOutputStream()Ljava/io/OutputStream;
    .registers 1

    .line 314
    iget-object p0, p0, Lio/mesalabs/unica/nu0va/CertificateHacker$RSAContentSigner;->stream:Ljava/io/ByteArrayOutputStream;

    return-object p0
.end method

.method public getSignature()[B
    .registers 4

    .line 320
    :try_start_0
    iget-object v0, p0, Lio/mesalabs/unica/nu0va/CertificateHacker$RSAContentSigner;->stream:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    .line 321
    new-instance v1, Lcom/android/internal/org/bouncycastle/crypto/signers/RSADigestSigner;

    new-instance v2, Lcom/android/internal/org/bouncycastle/crypto/digests/SHA256Digest;

    invoke-direct {v2}, Lcom/android/internal/org/bouncycastle/crypto/digests/SHA256Digest;-><init>()V

    invoke-direct {v1, v2}, Lcom/android/internal/org/bouncycastle/crypto/signers/RSADigestSigner;-><init>(Lcom/android/internal/org/bouncycastle/crypto/Digest;)V

    .line 322
    iget-object p0, p0, Lio/mesalabs/unica/nu0va/CertificateHacker$RSAContentSigner;->keyParam:Lcom/android/internal/org/bouncycastle/crypto/params/RSAKeyParameters;

    const/4 v2, 0x1

    invoke-virtual {v1, v2, p0}, Lcom/android/internal/org/bouncycastle/crypto/signers/RSADigestSigner;->init(ZLcom/android/internal/org/bouncycastle/crypto/CipherParameters;)V

    .line 323
    array-length p0, v0

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2, p0}, Lcom/android/internal/org/bouncycastle/crypto/signers/RSADigestSigner;->update([BII)V

    .line 324
    invoke-virtual {v1}, Lcom/android/internal/org/bouncycastle/crypto/signers/RSADigestSigner;->generateSignature()[B

    move-result-object p0
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1f} :catch_20

    return-object p0

    :catch_20
    move-exception p0

    .line 326
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Failed to generate RSA signature"

    invoke-direct {v0, v1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method
