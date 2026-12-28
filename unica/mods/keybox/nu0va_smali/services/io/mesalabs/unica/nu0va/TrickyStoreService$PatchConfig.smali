.class final Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfig;
.super Ljava/lang/Object;
.source "TrickyStoreService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/mesalabs/unica/nu0va/TrickyStoreService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PatchConfig"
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

.field final global:Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;Ljava/util/Map;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;",
            ">;)V"
        }
    .end annotation

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    iput-object p1, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfig;->global:Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;

    .line 74
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1, p2}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfig;->byPackage:Ljava/util/Map;

    return-void
.end method
