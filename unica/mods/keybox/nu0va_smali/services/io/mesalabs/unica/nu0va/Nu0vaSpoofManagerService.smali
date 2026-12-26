.class public final Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;
.super Lcom/android/server/SystemService;
.source "Nu0vaSpoofManagerService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService$ConfigBridge;
    }
.end annotation


# static fields
.field private static final KEYS:[Ljava/lang/String;

.field private static final KEY_KEYBOX:Ljava/lang/String; = "unica_keybox_data"

.field private static final KEY_PATCH:Ljava/lang/String; = "unica_trickystore_patch"

.field private static final KEY_TARGET:Ljava/lang/String; = "unica_trickystore_target"

.field private static final TAG:Ljava/lang/String; = "Nu0vaSpoofManager"


# instance fields
.field private final mCache:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private volatile mReady:Z

.field private final mResolver:Landroid/content/ContentResolver;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCache(Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;)Ljava/util/concurrent/ConcurrentHashMap;
    .registers 1

    iget-object p0, p0, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;->mCache:Ljava/util/concurrent/ConcurrentHashMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmReady(Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;)Z
    .registers 1

    iget-boolean p0, p0, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;->mReady:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$mreadSetting(Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-direct {p0, p1}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;->readSetting(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mrefreshKey(Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;->refreshKey(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrestartGms(Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;)V
    .registers 1

    invoke-direct {p0}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;->restartGms()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 3

    const/4 v0, 0x3

    .line 19
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "unica_keybox_data"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "unica_trickystore_target"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "unica_trickystore_patch"

    aput-object v2, v0, v1

    sput-object v0, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;->KEYS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 25
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 21
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;->mCache:Ljava/util/concurrent/ConcurrentHashMap;

    const/4 v0, 0x0

    .line 22
    iput-boolean v0, p0, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;->mReady:Z

    .line 26
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iput-object p1, p0, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;->mResolver:Landroid/content/ContentResolver;

    return-void
.end method

.method private readSetting(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 56
    iget-object p0, p0, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;->mResolver:Landroid/content/ContentResolver;

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/provider/Settings$Secure;->getStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private refreshKey(Ljava/lang/String;)V
    .registers 3

    .line 59
    invoke-direct {p0, p1}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;->readSetting(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 60
    iget-object p0, p0, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;->mCache:Ljava/util/concurrent/ConcurrentHashMap;

    if-nez v0, :cond_c

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_f

    :cond_c
    invoke-virtual {p0, p1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_f
    return-void
.end method

.method private restartGms()V
    .registers 4

    .line 64
    :try_start_0
    invoke-virtual {p0}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;->getContext()Landroid/content/Context;

    move-result-object p0

    const-class v0, Landroid/app/ActivityManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    if-eqz p0, :cond_42

    .line 66
    const-string v0, "com.android.vending"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/ActivityManager;->forceStopPackageAsUser(Ljava/lang/String;I)V

    .line 67
    invoke-virtual {p0}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_42

    .line 69
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_42

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 70
    const-string v1, "com.google.android.gms.unstable"

    iget-object v2, v0, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_39

    iget v0, v0, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V
    :try_end_39
    .catchall {:try_start_0 .. :try_end_39} :catchall_3a

    :cond_39
    goto :goto_1e

    :catchall_3a
    move-exception p0

    .line 72
    const-string v0, "Nu0vaSpoofManager"

    const-string v1, "restartGms failed"

    invoke-static {v0, v1, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_42
    return-void
.end method


# virtual methods
.method public onBootPhase(I)V
    .registers 9

    const/16 v0, 0x258

    if-ne p1, v0, :cond_46

    .line 35
    sget-object p1, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;->KEYS:[Ljava/lang/String;

    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_9
    if-ge v2, v0, :cond_13

    aget-object v3, p1, v2

    invoke-direct {p0, v3}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;->refreshKey(Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_13
    const/4 p1, 0x1

    .line 36
    iput-boolean p1, p0, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;->mReady:Z

    .line 37
    invoke-static {}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->getInstance()Lio/mesalabs/unica/nu0va/TrickyStoreService;

    move-result-object p1

    .line 38
    invoke-virtual {p1}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->refreshTargets()V

    invoke-virtual {p1}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->refreshPatchLevel()V

    invoke-virtual {p1}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->refreshKeyBox()V

    .line 39
    new-instance p1, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService$1;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {p1, p0, v0}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService$1;-><init>(Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;Landroid/os/Handler;)V

    .line 53
    sget-object v0, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;->KEYS:[Ljava/lang/String;

    array-length v2, v0

    move v3, v1

    :goto_35
    if-ge v3, v2, :cond_46

    aget-object v4, v0, v3

    iget-object v5, p0, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;->mResolver:Landroid/content/ContentResolver;

    invoke-static {v4}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    const/4 v6, -0x1

    invoke-virtual {v5, v4, v1, p1, v6}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_35

    :cond_46
    return-void
.end method

.method public onStart()V
    .registers 3

    .line 29
    new-instance v0, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService$ConfigBridge;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService$ConfigBridge;-><init>(Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService-IA;)V

    invoke-static {v0}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->setConfigSource(Lio/mesalabs/unica/nu0va/TrickyStoreService$ConfigSource;)V

    .line 30
    new-instance v0, Lio/mesalabs/unica/nu0va/Nu0vaSpoofService;

    invoke-direct {v0}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofService;-><init>()V

    const-string v1, "nu0va_spoof"

    invoke-virtual {p0, v1, v0}, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 31
    const-string p0, "Nu0vaSpoofManager"

    const-string v0, "Published binder service: nu0va_spoof"

    invoke-static {p0, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
