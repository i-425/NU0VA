.class final Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfigBuilder;
.super Ljava/lang/Object;
.source "TrickyStoreService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/mesalabs/unica/nu0va/TrickyStoreService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PatchConfigBuilder"
.end annotation


# instance fields
.field final byPackage:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;",
            ">;"
        }
    .end annotation
.end field

.field global:Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfigBuilder;->byPackage:Ljava/util/Map;

    return-void
.end method

.method synthetic constructor <init>(Lio/mesalabs/unica/nu0va/TrickyStoreService-IA;)V
    .registers 2

    invoke-direct {p0}, Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfigBuilder;-><init>()V

    return-void
.end method


# virtual methods
.method build()Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfig;
    .registers 3

    .line 83
    new-instance v0, Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfig;

    iget-object v1, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfigBuilder;->global:Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;

    iget-object p0, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfigBuilder;->byPackage:Ljava/util/Map;

    invoke-direct {v0, v1, p0}, Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfig;-><init>(Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;Ljava/util/Map;)V

    return-object v0
.end method
