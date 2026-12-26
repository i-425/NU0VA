.class public Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;
.super Ljava/lang/Object;
.source "TrickyStoreService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/mesalabs/unica/nu0va/TrickyStoreService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CustomPatchLevel"
.end annotation


# instance fields
.field public final all:Ljava/lang/String;

.field public final boot:Ljava/lang/String;

.field public final system:Ljava/lang/String;

.field public final vendor:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 173
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 174
    iput-object p1, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;->system:Ljava/lang/String;

    .line 175
    iput-object p2, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;->vendor:Ljava/lang/String;

    .line 176
    iput-object p3, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;->boot:Ljava/lang/String;

    .line 177
    iput-object p4, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;->all:Ljava/lang/String;

    return-void
.end method
