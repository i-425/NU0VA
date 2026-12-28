.class public Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;
.super Ljava/lang/Object;
.source "CertificateGenerator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/mesalabs/unica/nu0va/CertificateGenerator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "KeyGenParameters"
.end annotation


# instance fields
.field public algorithm:I

.field public attestationApplicationId:[B

.field public attestationChallenge:[B

.field public brand:[B

.field public certificateNotAfter:Ljava/util/Date;

.field public certificateNotBefore:Ljava/util/Date;

.field public certificateSerial:Ljava/math/BigInteger;

.field public certificateSubject:Ljavax/security/auth/x500/X500Principal;

.field public device:[B

.field public digest:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public ecCurve:I

.field public ecCurveName:Ljava/lang/String;

.field public keySize:I

.field private final mUserAuthFields:Ljava/util/TreeMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeMap<",
            "Ljava/lang/Integer;",
            "Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;",
            ">;"
        }
    .end annotation
.end field

.field public manufacturer:[B

.field public model:[B

.field public packages:[Ljava/lang/String;

.field public padding:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public product:[B

.field public purpose:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public rsaOaepMgfDigest:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public rsaPublicExponent:Ljava/math/BigInteger;


# direct methods
.method static bridge synthetic -$$Nest$fgetmUserAuthFields(Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;)Ljava/util/TreeMap;
    .registers 1

    iget-object p0, p0, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->mUserAuthFields:Ljava/util/TreeMap;

    return-object p0
.end method

.method public constructor <init>()V
    .registers 2

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->purpose:Ljava/util/List;

    .line 83
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->digest:Ljava/util/List;

    .line 84
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->rsaOaepMgfDigest:Ljava/util/List;

    .line 85
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->padding:Ljava/util/List;

    .line 95
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    iput-object v0, p0, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->mUserAuthFields:Ljava/util/TreeMap;

    return-void
.end method


# virtual methods
.method public addUserAuthParameter(Landroid/hardware/security/keymint/KeyParameter;)V
    .registers 6

    .line 100
    iget v0, p1, Landroid/hardware/security/keymint/KeyParameter;->tag:I

    sparse-switch v0, :sswitch_data_66

    goto :goto_65

    .line 116
    :sswitch_6
    iget-object p0, p0, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->mUserAuthFields:Ljava/util/TreeMap;

    const/16 p1, 0x1fc

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    sget-object v0, Lcom/android/internal/org/bouncycastle/asn1/DERNull;->INSTANCE:Lcom/android/internal/org/bouncycastle/asn1/DERNull;

    invoke-virtual {p0, p1, v0}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_65

    .line 113
    :sswitch_14
    iget-object p0, p0, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->mUserAuthFields:Ljava/util/TreeMap;

    const/16 p1, 0x1fb

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    sget-object v0, Lcom/android/internal/org/bouncycastle/asn1/DERNull;->INSTANCE:Lcom/android/internal/org/bouncycastle/asn1/DERNull;

    invoke-virtual {p0, p1, v0}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_65

    .line 102
    :sswitch_22
    iget-object p0, p0, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->mUserAuthFields:Ljava/util/TreeMap;

    const/16 p1, 0x1f7

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    sget-object v0, Lcom/android/internal/org/bouncycastle/asn1/DERNull;->INSTANCE:Lcom/android/internal/org/bouncycastle/asn1/DERNull;

    invoke-virtual {p0, p1, v0}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_65

    .line 109
    :sswitch_30
    iget-object p0, p0, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->mUserAuthFields:Ljava/util/TreeMap;

    const/16 v0, 0x1f9

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v1, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    iget-object p1, p1, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    .line 110
    invoke-virtual {p1}, Landroid/hardware/security/keymint/KeyParameterValue;->getInteger()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->toUnsignedLong(I)J

    move-result-wide v2

    invoke-direct {v1, v2, v3}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    .line 109
    invoke-virtual {p0, v0, v1}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_65

    .line 105
    :sswitch_4b
    iget-object p0, p0, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->mUserAuthFields:Ljava/util/TreeMap;

    const/16 v0, 0x1f8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v1, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    iget-object p1, p1, Landroid/hardware/security/keymint/KeyParameter;->value:Landroid/hardware/security/keymint/KeyParameterValue;

    .line 106
    invoke-virtual {p1}, Landroid/hardware/security/keymint/KeyParameterValue;->getHardwareAuthenticatorType()I

    move-result p1

    .line 105
    invoke-static {p1}, Ljava/lang/Integer;->toUnsignedLong(I)J

    move-result-wide v2

    invoke-direct {v1, v2, v3}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {p0, v0, v1}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_65
    return-void

    :sswitch_data_66
    .sparse-switch
        0x100001f8 -> :sswitch_4b
        0x300001f9 -> :sswitch_30
        0x700001f7 -> :sswitch_22
        0x700001fb -> :sswitch_14
        0x700001fc -> :sswitch_6
    .end sparse-switch
.end method

.method public getEcCurveName()Ljava/lang/String;
    .registers 2

    .line 124
    iget-object v0, p0, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->ecCurveName:Ljava/lang/String;

    if-nez v0, :cond_1d

    .line 125
    iget p0, p0, Lio/mesalabs/unica/nu0va/CertificateGenerator$KeyGenParameters;->keySize:I

    const/16 v0, 0xe0

    if-eq p0, v0, :cond_1b

    const/16 v0, 0x180

    if-eq p0, v0, :cond_18

    const/16 v0, 0x209

    if-eq p0, v0, :cond_15

    .line 130
    const-string v0, "secp256r1"

    goto :goto_1d

    .line 129
    :cond_15
    const-string v0, "secp521r1"

    goto :goto_1d

    .line 128
    :cond_18
    const-string v0, "secp384r1"

    goto :goto_1d

    .line 126
    :cond_1b
    const-string v0, "secp224r1"

    :cond_1d
    :goto_1d
    return-object v0
.end method
