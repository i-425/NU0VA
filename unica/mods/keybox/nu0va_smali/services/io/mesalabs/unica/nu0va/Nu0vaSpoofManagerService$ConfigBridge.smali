.class final Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService$ConfigBridge;
.super Ljava/lang/Object;
.source "Nu0vaSpoofManagerService.java"

# interfaces
.implements Lio/mesalabs/unica/nu0va/TrickyStoreService$ConfigSource;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ConfigBridge"
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;


# direct methods
.method private constructor <init>(Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;)V
    .registers 2

    .line 74
    iput-object p1, p0, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService$ConfigBridge;->this$0:Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService$ConfigBridge;-><init>(Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;)V

    return-void
.end method


# virtual methods
.method public getKeyBox()Ljava/lang/String;
    .registers 3

    .line 79
    iget-object v0, p0, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService$ConfigBridge;->this$0:Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;

    invoke-static {v0}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;->-$$Nest$fgetmReady(Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;)Z

    move-result v0

    iget-object p0, p0, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService$ConfigBridge;->this$0:Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;

    const-string v1, "unica_keybox_data"

    if-eqz v0, :cond_17

    invoke-static {p0}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;->-$$Nest$fgetmCache(Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    goto :goto_1b

    :cond_17
    invoke-static {p0, v1}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;->-$$Nest$mreadSetting(Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_1b
    return-object p0
.end method

.method public getPatchLevels()Ljava/lang/String;
    .registers 3

    .line 80
    iget-object v0, p0, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService$ConfigBridge;->this$0:Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;

    invoke-static {v0}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;->-$$Nest$fgetmReady(Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;)Z

    move-result v0

    iget-object p0, p0, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService$ConfigBridge;->this$0:Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;

    const-string v1, "unica_trickystore_patch"

    if-eqz v0, :cond_17

    invoke-static {p0}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;->-$$Nest$fgetmCache(Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    goto :goto_1b

    :cond_17
    invoke-static {p0, v1}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;->-$$Nest$mreadSetting(Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_1b
    return-object p0
.end method

.method public getTargets()Ljava/lang/String;
    .registers 3

    .line 76
    iget-object v0, p0, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService$ConfigBridge;->this$0:Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;

    invoke-static {v0}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;->-$$Nest$fgetmReady(Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;)Z

    move-result v0

    iget-object p0, p0, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService$ConfigBridge;->this$0:Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;

    const-string v1, "unica_trickystore_target"

    if-eqz v0, :cond_17

    invoke-static {p0}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;->-$$Nest$fgetmCache(Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    goto :goto_1b

    :cond_17
    invoke-static {p0, v1}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;->-$$Nest$mreadSetting(Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_1b
    if-nez p0, :cond_1f

    .line 77
    sget-object p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->DEFAULT_TARGET_LIST:Ljava/lang/String;

    :cond_1f
    return-object p0
.end method
