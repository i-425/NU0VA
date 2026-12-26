.class public Lio/mesalabs/unica/nu0va/KeyBoxManager$KeyBox;
.super Ljava/lang/Object;
.source "KeyBoxManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/mesalabs/unica/nu0va/KeyBoxManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "KeyBox"
.end annotation


# instance fields
.field public final certificates:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/security/cert/Certificate;",
            ">;"
        }
    .end annotation
.end field

.field public final keyPair:Ljava/security/KeyPair;

.field private volatile mIssuerSubject:Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;


# direct methods
.method public constructor <init>(Ljava/security/KeyPair;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/security/KeyPair;",
            "Ljava/util/List<",
            "Ljava/security/cert/Certificate;",
            ">;)V"
        }
    .end annotation

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    iput-object p1, p0, Lio/mesalabs/unica/nu0va/KeyBoxManager$KeyBox;->keyPair:Ljava/security/KeyPair;

    .line 69
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lio/mesalabs/unica/nu0va/KeyBoxManager$KeyBox;->certificates:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getIssuerSubject()Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/security/cert/CertificateEncodingException;
        }
    .end annotation

    .line 74
    iget-object v0, p0, Lio/mesalabs/unica/nu0va/KeyBoxManager$KeyBox;->mIssuerSubject:Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;

    if-nez v0, :cond_22

    .line 76
    monitor-enter p0

    .line 77
    :try_start_5
    iget-object v0, p0, Lio/mesalabs/unica/nu0va/KeyBoxManager$KeyBox;->mIssuerSubject:Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;

    if-nez v0, :cond_21

    .line 79
    new-instance v0, Lcom/android/internal/org/bouncycastle/cert/X509CertificateHolder;

    iget-object v1, p0, Lio/mesalabs/unica/nu0va/KeyBoxManager$KeyBox;->certificates:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/security/cert/Certificate;

    invoke-virtual {v1}, Ljava/security/cert/Certificate;->getEncoded()[B

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/internal/org/bouncycastle/cert/X509CertificateHolder;-><init>([B)V

    .line 80
    invoke-virtual {v0}, Lcom/android/internal/org/bouncycastle/cert/X509CertificateHolder;->getSubject()Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;

    move-result-object v0

    .line 81
    iput-object v0, p0, Lio/mesalabs/unica/nu0va/KeyBoxManager$KeyBox;->mIssuerSubject:Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;

    .line 83
    :cond_21
    monitor-exit p0

    :cond_22
    return-object v0

    :goto_23
    monitor-exit p0
    :try_end_24
    .catchall {:try_start_5 .. :try_end_24} :catchall_25

    throw v0

    :catchall_25
    move-exception v0

    goto :goto_23
.end method
