.class final Lio/mesalabs/unica/settings/extra/DebugLogExporter$ShareTask;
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
    name = "ShareTask"
.end annotation


# instance fields
.field private final mC:Landroid/content/Context;

.field private final mF:Ljava/io/File;

.field private final mFn:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V
    .registers 4

    .line 266
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/mesalabs/unica/settings/extra/DebugLogExporter$ShareTask;->mC:Landroid/content/Context;

    iput-object p2, p0, Lio/mesalabs/unica/settings/extra/DebugLogExporter$ShareTask;->mF:Ljava/io/File;

    iput-object p3, p0, Lio/mesalabs/unica/settings/extra/DebugLogExporter$ShareTask;->mFn:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 269
    :try_start_0
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/DebugLogExporter$ShareTask;->mC:Landroid/content/Context;

    const-string v1, "com.android.settings.files"

    iget-object v2, p0, Lio/mesalabs/unica/settings/extra/DebugLogExporter$ShareTask;->mF:Ljava/io/File;

    invoke-static {v0, v1, v2}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    .line 270
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.SEND"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "text/plain"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "android.intent.extra.STREAM"

    .line 271
    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "android.intent.extra.SUBJECT"

    iget-object v3, p0, Lio/mesalabs/unica/settings/extra/DebugLogExporter$ShareTask;->mFn:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const/4 v2, 0x1

    .line 272
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v1

    .line 273
    iget-object v3, p0, Lio/mesalabs/unica/settings/extra/DebugLogExporter$ShareTask;->mFn:Ljava/lang/String;

    invoke-static {v3, v0}, Landroid/content/ClipData;->newRawUri(Ljava/lang/CharSequence;Landroid/net/Uri;)Landroid/content/ClipData;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    .line 274
    iget-object v0, p0, Lio/mesalabs/unica/settings/extra/DebugLogExporter$ShareTask;->mC:Landroid/content/Context;

    const-string v3, "unica_debug_log_share_title"

    const-string v4, "Share NU0VA debug log"

    invoke-static {v0, v3, v4}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->-$$Nest$smstr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    .line 275
    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 276
    iget-object v1, p0, Lio/mesalabs/unica/settings/extra/DebugLogExporter$ShareTask;->mC:Landroid/content/Context;

    instance-of v1, v1, Landroid/app/Activity;

    if-nez v1, :cond_50

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 277
    :cond_50
    iget-object p0, p0, Lio/mesalabs/unica/settings/extra/DebugLogExporter$ShareTask;->mC:Landroid/content/Context;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_55
    .catchall {:try_start_0 .. :try_end_55} :catchall_56

    goto :goto_5e

    :catchall_56
    move-exception p0

    .line 278
    const-string v0, "Nu0vaDebugLog"

    const-string v1, "Share sheet failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_5e
    return-void
.end method
