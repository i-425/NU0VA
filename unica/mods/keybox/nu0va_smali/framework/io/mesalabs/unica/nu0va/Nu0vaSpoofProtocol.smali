.class public final Lio/mesalabs/unica/nu0va/Nu0vaSpoofProtocol;
.super Ljava/lang/Object;
.source "Nu0vaSpoofProtocol.java"


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String; = "io.mesalabs.unica.nu0va.INu0vaSpoofService"

.field public static final MODE_AUTO:I = 0x1

.field public static final MODE_GENERATE:I = 0x3

.field public static final MODE_LEAF_HACK:I = 0x2

.field public static final MODE_NONE:I = 0x0

.field public static final SERVICE_NAME:Ljava/lang/String; = "nu0va_spoof"

.field public static final TX_GENERATE_ATTESTATION:I = 0x4

.field public static final TX_GET_TARGET_MODE:I = 0x2

.field public static final TX_IS_KEYBOX_LOADED:I = 0x1

.field public static final TX_PROCESS_CHAIN:I = 0x3


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
