.class final Lio/mesalabs/unica/nu0va/TrickyStoreService$FetchResult;
.super Ljava/lang/Object;
.source "TrickyStoreService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/mesalabs/unica/nu0va/TrickyStoreService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FetchResult"
.end annotation


# instance fields
.field final success:Z

.field final value:Ljava/lang/String;


# direct methods
.method constructor <init>(ZLjava/lang/String;)V
    .registers 3

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    iput-boolean p1, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService$FetchResult;->success:Z

    .line 64
    iput-object p2, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService$FetchResult;->value:Ljava/lang/String;

    return-void
.end method
