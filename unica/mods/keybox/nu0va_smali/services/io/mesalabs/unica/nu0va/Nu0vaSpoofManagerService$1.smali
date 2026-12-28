.class Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService$1;
.super Landroid/database/ContentObserver;
.source "Nu0vaSpoofManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;->onBootPhase(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;Landroid/os/Handler;)V
    .registers 3

    .line 39
    iput-object p1, p0, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService$1;->this$0:Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(ZLandroid/net/Uri;)V
    .registers 5

    if-eqz p2, :cond_5c

    .line 41
    invoke-virtual {p2}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_5c

    .line 42
    invoke-virtual {p2}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p1

    .line 43
    iget-object p2, p0, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService$1;->this$0:Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;

    invoke-static {p2, p1}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;->-$$Nest$mrefreshKey(Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;Ljava/lang/String;)V

    .line 44
    invoke-static {}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->getInstance()Lio/mesalabs/unica/nu0va/TrickyStoreService;

    move-result-object p2

    .line 45
    const-string v0, "unica_keybox_data"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_40

    .line 46
    iget-object p1, p0, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService$1;->this$0:Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;

    invoke-static {p1}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;->-$$Nest$fgetmCache(Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_37

    invoke-virtual {p2}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->getKeyBoxManager()Lio/mesalabs/unica/nu0va/KeyBoxManager;

    move-result-object p1

    invoke-virtual {p1}, Lio/mesalabs/unica/nu0va/KeyBoxManager;->clear()V

    goto :goto_3a

    .line 47
    :cond_37
    invoke-virtual {p2}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->refreshKeyBox()V

    .line 48
    :goto_3a
    iget-object p0, p0, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService$1;->this$0:Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;

    invoke-static {p0}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;->-$$Nest$mrestartGms(Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;)V

    goto :goto_5c

    .line 49
    :cond_40
    const-string v0, "unica_trickystore_target"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_51

    invoke-virtual {p2}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->refreshTargets()V

    iget-object p0, p0, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService$1;->this$0:Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;

    invoke-static {p0}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;->-$$Nest$mrestartGms(Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;)V

    goto :goto_5c

    .line 50
    :cond_51
    const-string p0, "unica_trickystore_patch"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5c

    invoke-virtual {p2}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->refreshPatchLevel()V

    :cond_5c
    :goto_5c
    return-void
.end method
