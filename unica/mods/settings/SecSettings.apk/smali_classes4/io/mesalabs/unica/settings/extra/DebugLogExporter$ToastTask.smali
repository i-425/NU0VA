.class final Lio/mesalabs/unica/settings/extra/DebugLogExporter$ToastTask;
.super Ljava/lang/Object;
.source "DebugLogExporter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/mesalabs/unica/settings/extra/DebugLogExporter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ToastTask"
.end annotation


# instance fields
.field private final mC:Landroid/content/Context;

.field private final mS:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 285
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/mesalabs/unica/settings/extra/DebugLogExporter$ToastTask;->mC:Landroid/content/Context;

    iput-object p2, p0, Lio/mesalabs/unica/settings/extra/DebugLogExporter$ToastTask;->mS:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 286
    :try_start_0
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/DebugLogExporter$ToastTask;->mC:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object p0, p0, Lio/mesalabs/unica/settings/extra/DebugLogExporter$ToastTask;->mS:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_10
    .catchall {:try_start_0 .. :try_end_10} :catchall_10

    :catchall_10
    return-void
.end method
