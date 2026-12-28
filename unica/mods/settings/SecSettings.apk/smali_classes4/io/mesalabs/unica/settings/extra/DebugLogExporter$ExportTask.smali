.class final Lio/mesalabs/unica/settings/extra/DebugLogExporter$ExportTask;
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
    name = "ExportTask"
.end annotation


# instance fields
.field private final mCtx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/mesalabs/unica/settings/extra/DebugLogExporter$ExportTask;->mCtx:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 12

    .line 75
    const-string v0, "Failed to export debug log."

    const-string v1, "unica_debug_log_toast_failed"

    .line 0
    const-string v2, "Saved to Downloads/"

    const-string v3, "NU0VA_debug_"

    const/4 v4, 0x0

    .line 75
    :try_start_9
    new-instance v5, Ljava/text/SimpleDateFormat;

    const-string v6, "yyyyMMdd_HHmmss"

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v5, v6, v7}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v6, Ljava/util/Date;

    invoke-direct {v6}, Ljava/util/Date;-><init>()V

    invoke-virtual {v5, v6}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ".txt"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 76
    iget-object v5, p0, Lio/mesalabs/unica/settings/extra/DebugLogExporter$ExportTask;->mCtx:Landroid/content/Context;

    invoke-static {v5}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->-$$Nest$smbuildReport(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->redactSensitive(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v5, v6}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    .line 77
    iget-object v6, p0, Lio/mesalabs/unica/settings/extra/DebugLogExporter$ExportTask;->mCtx:Landroid/content/Context;

    invoke-static {v6, v3, v5}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->-$$Nest$smsaveToDownloads(Landroid/content/Context;Ljava/lang/String;[B)Z

    move-result v6

    .line 78
    iget-object v7, p0, Lio/mesalabs/unica/settings/extra/DebugLogExporter$ExportTask;->mCtx:Landroid/content/Context;

    invoke-static {v7, v3, v5}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->-$$Nest$smwriteShareFile(Landroid/content/Context;Ljava/lang/String;[B)Ljava/io/File;

    move-result-object v5

    if-eqz v6, :cond_7a

    .line 80
    iget-object v7, p0, Lio/mesalabs/unica/settings/extra/DebugLogExporter$ExportTask;->mCtx:Landroid/content/Context;

    const-string v8, "unica_debug_log_toast_saved"

    const-string v9, "Saved to Downloads/%s"

    invoke-static {v7, v8, v9}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->-$$Nest$smstr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7
    :try_end_56
    .catchall {:try_start_9 .. :try_end_56} :catchall_8e

    .line 81
    :try_start_56
    iget-object v8, p0, Lio/mesalabs/unica/settings/extra/DebugLogExporter$ExportTask;->mCtx:Landroid/content/Context;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v10

    invoke-static {v9, v7, v10}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v8, v7}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->-$$Nest$smtoast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_67
    .catchall {:try_start_56 .. :try_end_67} :catchall_68

    goto :goto_7a

    .line 82
    :catchall_68
    :try_start_68
    iget-object v7, p0, Lio/mesalabs/unica/settings/extra/DebugLogExporter$ExportTask;->mCtx:Landroid/content/Context;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v2}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->-$$Nest$smtoast(Landroid/content/Context;Ljava/lang/String;)V

    :cond_7a
    :goto_7a
    if-eqz v5, :cond_82

    .line 84
    iget-object v2, p0, Lio/mesalabs/unica/settings/extra/DebugLogExporter$ExportTask;->mCtx:Landroid/content/Context;

    invoke-static {v2, v5, v3}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->-$$Nest$smshareOnMain(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V

    goto :goto_9f

    :cond_82
    if-nez v6, :cond_9f

    .line 85
    iget-object v2, p0, Lio/mesalabs/unica/settings/extra/DebugLogExporter$ExportTask;->mCtx:Landroid/content/Context;

    invoke-static {v2, v1, v0}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->-$$Nest$smstr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->-$$Nest$smtoast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_8d
    .catchall {:try_start_68 .. :try_end_8d} :catchall_8e

    goto :goto_9f

    :catchall_8e
    move-exception v2

    .line 87
    :try_start_8f
    const-string v3, "Nu0vaDebugLog"

    const-string v5, "Debug log export failed"

    invoke-static {v3, v5, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 88
    iget-object p0, p0, Lio/mesalabs/unica/settings/extra/DebugLogExporter$ExportTask;->mCtx:Landroid/content/Context;

    invoke-static {p0, v1, v0}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->-$$Nest$smstr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->-$$Nest$smtoast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_9f
    .catchall {:try_start_8f .. :try_end_9f} :catchall_a7

    .line 89
    :cond_9f
    :goto_9f
    invoke-static {}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->-$$Nest$sfgetsExporting()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void

    :catchall_a7
    move-exception p0

    invoke-static {}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->-$$Nest$sfgetsExporting()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    throw p0
.end method
