.class public final Lio/mesalabs/unica/settings/extra/DebugLogExporter;
.super Ljava/lang/Object;
.source "DebugLogExporter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/mesalabs/unica/settings/extra/DebugLogExporter$ExportTask;,
        Lio/mesalabs/unica/settings/extra/DebugLogExporter$ShareTask;,
        Lio/mesalabs/unica/settings/extra/DebugLogExporter$ToastTask;
    }
.end annotation


# static fields
.field private static final AUTHORITY:Ljava/lang/String; = "com.android.settings.files"

.field private static final AUTH_HDR_PAT:Ljava/util/regex/Pattern;

.field private static final CERT_TAG_PAT:Ljava/util/regex/Pattern;

.field private static final KEYBOX_SET_PAT:Ljava/util/regex/Pattern;

.field private static final PACKAGES:[Ljava/lang/String;

.field private static final PEM_CERT_PAT:Ljava/util/regex/Pattern;

.field private static final PEM_KEY_PAT:Ljava/util/regex/Pattern;

.field private static final SAFE_PROPS:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "Nu0vaDebugLog"

.field private static final TARGETED_PAT:Ljava/util/regex/Pattern;

.field private static final WARN_ERR_PAT:Ljava/util/regex/Pattern;

.field private static final XML_CERT_PAT:Ljava/util/regex/Pattern;

.field private static final XML_KEY_PAT:Ljava/util/regex/Pattern;

.field private static final sExporting:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method static bridge synthetic -$$Nest$sfgetsExporting()Ljava/util/concurrent/atomic/AtomicBoolean;
    .registers 1

    sget-object v0, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->sExporting:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smbuildReport(Landroid/content/Context;)Ljava/lang/String;
    .registers 1

    invoke-static {p0}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->buildReport(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smsaveToDownloads(Landroid/content/Context;Ljava/lang/String;[B)Z
    .registers 3

    invoke-static {p0, p1, p2}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->saveToDownloads(Landroid/content/Context;Ljava/lang/String;[B)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smshareOnMain(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V
    .registers 3

    invoke-static {p0, p1, p2}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->shareOnMain(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smstr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    invoke-static {p0, p1, p2}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smtoast(Landroid/content/Context;Ljava/lang/String;)V
    .registers 2

    invoke-static {p0, p1}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smwriteShareFile(Landroid/content/Context;Ljava/lang/String;[B)Ljava/io/File;
    .registers 3

    invoke-static {p0, p1, p2}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->writeShareFile(Landroid/content/Context;Ljava/lang/String;[B)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 11

    .line 24
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->sExporting:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 26
    const-string v0, "^\\d{2}-\\d{2}\\s+\\d{2}:\\d{2}:\\d{2}\\.\\d+\\s+(?:\\S+\\s+){2,3}[WEF]\\s+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->WARN_ERR_PAT:Ljava/util/regex/Pattern;

    .line 28
    const-string v0, "nu0va|trickystore|keybox|playintegrity|pifutils|choidujour|updatercontroller|keystore|attest|avc:\\s*denied|fatal exception|androidruntime|gms\\.unstable|samsungprops|gamesprops|unica|soundtrigger|cameraservice|audio_hw|timecheck|mdnie|ead_|biometric|fingerprint|refresh"

    const/4 v2, 0x2

    invoke-static {v0, v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->TARGETED_PAT:Ljava/util/regex/Pattern;

    .line 33
    const-string v0, "-----BEGIN [^-]*PRIVATE KEY-----.*?-----END [^-]*PRIVATE KEY-----"

    const/16 v3, 0x22

    invoke-static {v0, v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->PEM_KEY_PAT:Ljava/util/regex/Pattern;

    .line 35
    const-string v0, "-----BEGIN [^-]*CERTIFICATE-----.*?-----END [^-]*CERTIFICATE-----"

    invoke-static {v0, v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->PEM_CERT_PAT:Ljava/util/regex/Pattern;

    .line 37
    const-string v0, "<PrivateKey[^>]*>.*?</PrivateKey>"

    invoke-static {v0, v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->XML_KEY_PAT:Ljava/util/regex/Pattern;

    .line 39
    const-string v0, "<Certificate[^>]*>.*?</Certificate>"

    invoke-static {v0, v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->XML_CERT_PAT:Ljava/util/regex/Pattern;

    .line 41
    const-string v0, "(unica_keybox_data\\s*[:=]\\s*)([^\\r\\n]+)"

    invoke-static {v0, v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->KEYBOX_SET_PAT:Ljava/util/regex/Pattern;

    .line 43
    const-string v0, "((?:Authorization|Cookie)\\s*:\\s*)([^\\r\\n]+)"

    invoke-static {v0, v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->AUTH_HDR_PAT:Ljava/util/regex/Pattern;

    .line 45
    const-string v0, "<Certificate\\b"

    invoke-static {v0, v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->CERT_TAG_PAT:Ljava/util/regex/Pattern;

    const/16 v0, 0x16

    .line 47
    new-array v0, v0, [Ljava/lang/String;

    const-string v3, "ro.unica."

    aput-object v3, v0, v1

    const-string v3, "persist.sys.unica."

    const/4 v4, 0x1

    aput-object v3, v0, v4

    const-string v3, "persist.sys.pif."

    aput-object v3, v0, v2

    const-string v3, "ro.boot.verified"

    const/4 v5, 0x3

    aput-object v3, v0, v5

    const-string v3, "ro.boot.vbmeta"

    const/4 v6, 0x4

    aput-object v3, v0, v6

    const-string v3, "ro.boot.flash"

    const/4 v7, 0x5

    aput-object v3, v0, v7

    const-string v3, "ro.boot.warranty"

    const/4 v8, 0x6

    aput-object v3, v0, v8

    const-string v3, "ro.warranty_bit"

    const/4 v9, 0x7

    aput-object v3, v0, v9

    const/16 v3, 0x8

    const-string v10, "sys.oem_unlock_allowed"

    aput-object v10, v0, v3

    const/16 v3, 0x9

    const-string v10, "ro.hwui."

    aput-object v10, v0, v3

    const/16 v3, 0xa

    const-string v10, "debug.hwui."

    aput-object v10, v0, v3

    const/16 v3, 0xb

    const-string v10, "ro.surface_flinger."

    aput-object v10, v0, v3

    const/16 v3, 0xc

    const-string v10, "ro.lmk."

    aput-object v10, v0, v3

    const/16 v3, 0xd

    const-string v10, "ro.build.display.id"

    aput-object v10, v0, v3

    const/16 v3, 0xe

    const-string v10, "ro.build.fingerprint"

    aput-object v10, v0, v3

    const/16 v3, 0xf

    const-string v10, "ro.build.tags"

    aput-object v10, v0, v3

    const/16 v3, 0x10

    const-string v10, "ro.build.type"

    aput-object v10, v0, v3

    const/16 v3, 0x11

    const-string v10, "ro.build.version."

    aput-object v10, v0, v3

    const/16 v3, 0x12

    const-string v10, "ro.product.model"

    aput-object v10, v0, v3

    const/16 v3, 0x13

    const-string v10, "ro.product.device"

    aput-object v10, v0, v3

    const/16 v3, 0x14

    const-string v10, "ro.boot.em.model"

    aput-object v10, v0, v3

    const/16 v3, 0x15

    const-string v10, "gsm.version.baseband"

    aput-object v10, v0, v3

    sput-object v0, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->SAFE_PROPS:[Ljava/lang/String;

    .line 54
    new-array v0, v9, [Ljava/lang/String;

    const-string v3, "io.mesalabs.choidujour"

    aput-object v3, v0, v1

    const-string v1, "com.google.android.gms"

    aput-object v1, v0, v4

    const-string v1, "com.android.vending"

    aput-object v1, v0, v2

    const-string v1, "com.android.settings"

    aput-object v1, v0, v5

    const-string v1, "com.android.systemui"

    aput-object v1, v0, v6

    const-string v1, "com.sec.android.app.launcher"

    aput-object v1, v0, v7

    const-string v1, "com.sec.android.app.camera"

    aput-object v1, v0, v8

    sput-object v0, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->PACKAGES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static appendCrashLogcat(Ljava/lang/StringBuilder;)V
    .registers 8

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 216
    :try_start_2
    new-instance v2, Ljava/lang/ProcessBuilder;

    const/16 v3, 0x8

    new-array v3, v3, [Ljava/lang/String;

    const-string v4, "/system/bin/logcat"

    aput-object v4, v3, v1

    const-string v4, "-b"

    const/4 v5, 0x1

    aput-object v4, v3, v5

    const-string v4, "crash"

    const/4 v6, 0x2

    aput-object v4, v3, v6

    const-string v4, "-d"

    const/4 v6, 0x3

    aput-object v4, v3, v6

    const-string v4, "-v"

    const/4 v6, 0x4

    aput-object v4, v3, v6

    const-string v4, "threadtime"

    const/4 v6, 0x5

    aput-object v4, v3, v6

    const-string v4, "-t"

    const/4 v6, 0x6

    aput-object v4, v3, v6

    const-string v4, "150"

    const/4 v6, 0x7

    aput-object v4, v3, v6

    invoke-direct {v2, v3}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    .line 217
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v4, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_4a
    .catchall {:try_start_2 .. :try_end_4a} :catchall_70

    .line 218
    :goto_4a
    :try_start_4a
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_60

    const/16 v4, 0x9b

    if-ge v1, v4, :cond_60

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_5d
    .catchall {:try_start_4a .. :try_end_5d} :catchall_66

    add-int/lit8 v1, v1, 0x1

    goto :goto_4a

    .line 219
    :cond_60
    :try_start_60
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_63
    .catchall {:try_start_60 .. :try_end_63} :catchall_70

    if-eqz v0, :cond_89

    goto :goto_86

    :catchall_66
    move-exception v3

    .line 217
    :try_start_67
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_6a
    .catchall {:try_start_67 .. :try_end_6a} :catchall_6b

    goto :goto_6f

    :catchall_6b
    move-exception v2

    :try_start_6c
    invoke-virtual {v3, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_6f
    throw v3
    :try_end_70
    .catchall {:try_start_6c .. :try_end_70} :catchall_70

    :catchall_70
    move-exception v2

    .line 220
    :try_start_71
    const-string v3, "(crash logcat error: "

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_84
    .catchall {:try_start_71 .. :try_end_84} :catchall_91

    if-eqz v0, :cond_89

    .line 221
    :goto_86
    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    :cond_89
    if-nez v1, :cond_90

    .line 222
    const-string v0, "(no recent crashes)\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_90
    return-void

    :catchall_91
    move-exception p0

    if-eqz v0, :cond_97

    .line 221
    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    :cond_97
    throw p0
.end method

.method private static appendLogcatSections(Ljava/lang/StringBuilder;)V
    .registers 12

    .line 186
    new-instance v0, Ljava/util/ArrayDeque;

    const/16 v1, 0x1f5

    invoke-direct {v0, v1}, Ljava/util/ArrayDeque;-><init>(I)V

    new-instance v1, Ljava/util/ArrayDeque;

    const/16 v2, 0x15f

    invoke-direct {v1, v2}, Ljava/util/ArrayDeque;-><init>(I)V

    new-instance v3, Ljava/util/ArrayDeque;

    invoke-direct {v3, v2}, Ljava/util/ArrayDeque;-><init>(I)V

    const/4 v2, 0x0

    const/4 v4, 0x0

    .line 189
    :try_start_15
    new-instance v5, Ljava/lang/ProcessBuilder;

    const/4 v6, 0x6

    new-array v6, v6, [Ljava/lang/String;

    const-string v7, "/system/bin/logcat"

    aput-object v7, v6, v2

    const-string v7, "-d"

    const/4 v8, 0x1

    aput-object v7, v6, v8

    const-string v7, "-v"

    const/4 v9, 0x2

    aput-object v7, v6, v9

    const-string v7, "threadtime"

    const/4 v9, 0x3

    aput-object v7, v6, v9

    const-string v7, "-t"

    const/4 v9, 0x4

    aput-object v7, v6, v9

    const-string v7, "5000"

    const/4 v9, 0x5

    aput-object v7, v6, v9

    invoke-direct {v5, v6}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v5, v8}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v5
    :try_end_42
    .catchall {:try_start_15 .. :try_end_42} :catchall_8a

    .line 190
    :try_start_42
    new-instance v6, Ljava/io/BufferedReader;

    new-instance v7, Ljava/io/InputStreamReader;

    invoke-virtual {v5}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v8

    sget-object v9, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v7, v8, v9}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v6, v7}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_52
    .catchall {:try_start_42 .. :try_end_52} :catchall_88

    .line 191
    :goto_52
    :try_start_52
    invoke-virtual {v6}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_78

    const/16 v8, 0x2710

    if-ge v2, v8, :cond_78

    add-int/lit8 v2, v2, 0x1

    const/16 v8, 0x15e

    .line 193
    invoke-static {v3, v7, v8}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->push(Ljava/util/ArrayDeque;Ljava/lang/String;I)V

    .line 194
    invoke-static {v7}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->isWarnOrErrorLine(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_6e

    const/16 v9, 0x1f4

    invoke-static {v0, v7, v9}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->push(Ljava/util/ArrayDeque;Ljava/lang/String;I)V

    .line 195
    :cond_6e
    invoke-static {v7}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->isTargetedLogLine(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_77

    invoke-static {v1, v7, v8}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->push(Ljava/util/ArrayDeque;Ljava/lang/String;I)V
    :try_end_77
    .catchall {:try_start_52 .. :try_end_77} :catchall_7e

    :cond_77
    goto :goto_52

    .line 197
    :cond_78
    :try_start_78
    invoke-virtual {v6}, Ljava/io/BufferedReader;->close()V
    :try_end_7b
    .catchall {:try_start_78 .. :try_end_7b} :catchall_88

    if-eqz v5, :cond_97

    goto :goto_94

    :catchall_7e
    move-exception v4

    .line 190
    :try_start_7f
    invoke-virtual {v6}, Ljava/io/BufferedReader;->close()V
    :try_end_82
    .catchall {:try_start_7f .. :try_end_82} :catchall_83

    goto :goto_87

    :catchall_83
    move-exception v6

    :try_start_84
    invoke-virtual {v4, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_87
    throw v4
    :try_end_88
    .catchall {:try_start_84 .. :try_end_88} :catchall_88

    :catchall_88
    move-exception v4

    goto :goto_8e

    :catchall_8a
    move-exception v5

    move-object v10, v5

    move-object v5, v4

    move-object v4, v10

    .line 198
    :goto_8e
    :try_start_8e
    invoke-virtual {v4}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4
    :try_end_92
    .catchall {:try_start_8e .. :try_end_92} :catchall_b5

    if-eqz v5, :cond_97

    .line 199
    :goto_94
    invoke-virtual {v5}, Ljava/lang/Process;->destroy()V

    .line 200
    :cond_97
    const-string v5, "[4. ALL-SUBSYSTEM WARNINGS & ERRORS (LAST 500)]\n"

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0, v0, v4, v2}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->dump(Ljava/lang/StringBuilder;Ljava/util/ArrayDeque;Ljava/lang/String;I)V

    .line 201
    const-string v0, "\n[5. NU0VA / SPOOF / OTA / HAL DIAGNOSTICS (LAST 350)]\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0, v1, v4, v2}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->dump(Ljava/lang/StringBuilder;Ljava/util/ArrayDeque;Ljava/lang/String;I)V

    .line 202
    const-string v0, "\n[6. UNFILTERED RECENT LOGCAT TAIL (LAST 350)]\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0, v3, v4, v2}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->dump(Ljava/lang/StringBuilder;Ljava/util/ArrayDeque;Ljava/lang/String;I)V

    const/16 v0, 0xa

    .line 203
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    return-void

    :catchall_b5
    move-exception p0

    if-eqz v5, :cond_bb

    .line 199
    invoke-virtual {v5}, Ljava/lang/Process;->destroy()V

    :cond_bb
    throw p0
.end method

.method private static appendPackages(Landroid/content/Context;Ljava/lang/StringBuilder;)V
    .registers 11

    .line 178
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 179
    sget-object v0, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->PACKAGES:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_9
    if-ge v3, v1, :cond_41

    aget-object v4, v0, v3

    .line 180
    :try_start_d
    invoke-virtual {p0, v4, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v5

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const/16 v7, 0x3d

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v5, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " ("

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v5}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ")\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_34
    .catchall {:try_start_d .. :try_end_34} :catchall_35

    goto :goto_3e

    .line 181
    :catchall_35
    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "=NOT_INSTALLED\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_3e
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    :cond_41
    return-void
.end method

.method private static appendProps(Ljava/lang/StringBuilder;)V
    .registers 9

    const/16 v0, 0xa

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 124
    :try_start_5
    new-instance v4, Ljava/lang/ProcessBuilder;

    new-array v5, v1, [Ljava/lang/String;

    const-string v6, "/system/bin/getprop"

    aput-object v6, v5, v3

    invoke-direct {v4, v5}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v2

    .line 125
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/InputStreamReader;

    invoke-virtual {v2}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v6

    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, v6, v7}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_28
    .catchall {:try_start_5 .. :try_end_28} :catchall_51

    move v5, v3

    .line 126
    :goto_29
    :try_start_29
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_3f

    .line 127
    invoke-static {v6}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->isSafePropLine(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3e

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_3c
    .catchall {:try_start_29 .. :try_end_3c} :catchall_45

    add-int/lit8 v5, v5, 0x1

    :cond_3e
    goto :goto_29

    .line 129
    :cond_3f
    :try_start_3f
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_42
    .catchall {:try_start_3f .. :try_end_42} :catchall_4f

    if-eqz v2, :cond_6b

    goto :goto_68

    :catchall_45
    move-exception v6

    .line 125
    :try_start_46
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_49
    .catchall {:try_start_46 .. :try_end_49} :catchall_4a

    goto :goto_4e

    :catchall_4a
    move-exception v4

    :try_start_4b
    invoke-virtual {v6, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4e
    throw v6
    :try_end_4f
    .catchall {:try_start_4b .. :try_end_4f} :catchall_4f

    :catchall_4f
    move-exception v4

    goto :goto_53

    :catchall_51
    move-exception v4

    move v5, v3

    .line 130
    :goto_53
    :try_start_53
    const-string v6, "(getprop error: "

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v4}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, ")\n"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_66
    .catchall {:try_start_53 .. :try_end_66} :catchall_9f

    if-eqz v2, :cond_6b

    .line 131
    :goto_68
    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V

    :cond_6b
    if-nez v5, :cond_9e

    const/4 v2, 0x4

    .line 133
    new-array v4, v2, [Ljava/lang/String;

    const-string v5, "ro.unica.version"

    aput-object v5, v4, v3

    const-string v5, "persist.sys.unica.keybox"

    aput-object v5, v4, v1

    const/4 v1, 0x2

    const-string v5, "persist.sys.pif.enabled"

    aput-object v5, v4, v1

    const/4 v1, 0x3

    const-string v5, "persist.sys.pif.version"

    aput-object v5, v4, v1

    :goto_82
    if-ge v3, v2, :cond_9e

    aget-object v1, v4, v3

    .line 134
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v6, 0x3d

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v1}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_82

    :cond_9e
    return-void

    :catchall_9f
    move-exception p0

    if-eqz v2, :cond_a5

    .line 131
    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V

    :cond_a5
    throw p0
.end method

.method private static appendSpoofState(Landroid/content/Context;Ljava/lang/StringBuilder;)V
    .registers 7

    const/16 v0, 0xa

    .line 148
    :try_start_2
    const-string v1, "nu0va_spoof_service="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "nu0va_spoof"

    invoke-static {v2}, Landroid/os/ServiceManager;->checkService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v2

    if-eqz v2, :cond_13

    const-string v2, "registered"

    goto :goto_15

    :cond_13
    const-string v2, "MISSING"

    :goto_15
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_1c
    .catchall {:try_start_2 .. :try_end_1c} :catchall_1d

    goto :goto_31

    :catchall_1d
    move-exception v1

    .line 149
    const-string v2, "nu0va_spoof_service=error("

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 151
    :goto_31
    :try_start_31
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 152
    const-string v1, "unica_keybox_data"

    invoke-static {p0, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->summarizeKeyboxXml(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 153
    const-string v1, "unica_trickystore_target"

    invoke-static {p0, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 154
    const-string v2, "unica_trickystore_patch"

    invoke-static {p0, v2}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 155
    const-string v2, "trickystore_custom_targets="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2
    :try_end_58
    .catchall {:try_start_31 .. :try_end_58} :catchall_91

    const-string v3, "(default)"

    if-eqz v1, :cond_6b

    :try_start_5c
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_6b

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    goto :goto_6c

    :cond_6b
    move-object v1, v3

    :goto_6c
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 156
    const-string v1, "trickystore_custom_patch="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz p0, :cond_89

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_89

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    :cond_89
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_90
    .catchall {:try_start_5c .. :try_end_90} :catchall_91

    goto :goto_a3

    :catchall_91
    move-exception p0

    .line 157
    const-string v1, "keybox_state_error="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_a3
    return-void
.end method

.method private static buildReport(Landroid/content/Context;)Ljava/lang/String;
    .registers 5

    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    const/high16 v1, 0x10000

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 95
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyy-MM-dd HH:mm:ss \'UTC\'"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 96
    const-string v2, "UTC"

    invoke-static {v2}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 97
    const-string v2, "=== NU0VA System & Spoofing Debug Report ===\nGenerated : "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 98
    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\nROM       : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 99
    const-string v2, "ro.unica.version"

    invoke-static {v2}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "ro.unica.codename"

    invoke-static {v3}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ")\nDevice    : "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 100
    const-string v3, "ro.unica.device"

    invoke-static {v3}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " / "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v3, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")\nAndroid   : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 101
    sget-object v2, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " (SDK "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", Patch "

    .line 102
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Landroid/os/Build$VERSION;->SECURITY_PATCH:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")\nSELinux   : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 103
    const-string v2, "/sys/fs/selinux/enforce"

    invoke-static {v2}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->firstLine(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\nUptime    : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 104
    const-string v2, "/proc/uptime"

    invoke-static {v2}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->firstLine(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\nMemory    : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 105
    invoke-static {}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->memSummary()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\nKernel    : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 106
    const-string v2, "/proc/version"

    invoke-static {v2}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->firstLine(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\n[1. SYSTEM, DISPLAY, PERFORMANCE & SPOOF PROPS]\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 109
    invoke-static {v0}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->appendProps(Ljava/lang/StringBuilder;)V

    .line 110
    const-string v1, "\n[2. NU0VA ATTESTATION & KEYBOX STATE (REDACTED)]\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 111
    invoke-static {p0, v0}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->appendSpoofState(Landroid/content/Context;Ljava/lang/StringBuilder;)V

    .line 112
    const-string v1, "\n[3. KEY SYSTEM & APP PACKAGES]\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 113
    invoke-static {p0, v0}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->appendPackages(Landroid/content/Context;Ljava/lang/StringBuilder;)V

    const/16 p0, 0xa

    .line 114
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 115
    invoke-static {v0}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->appendLogcatSections(Ljava/lang/StringBuilder;)V

    .line 116
    const-string p0, "[7. RECENT CRASH BUFFER (LAST 150 LINES)]\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    invoke-static {v0}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->appendCrashLogcat(Ljava/lang/StringBuilder;)V

    .line 118
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static dump(Ljava/lang/StringBuilder;Ljava/util/ArrayDeque;Ljava/lang/String;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/StringBuilder;",
            "Ljava/util/ArrayDeque<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    if-eqz p2, :cond_12

    .line 208
    const-string p1, "(logcat error: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ")\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_42

    .line 209
    :cond_12
    invoke-virtual {p1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_28

    const-string p1, "(no matching lines; scanned "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " lines)\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_42

    .line 210
    :cond_28
    invoke-virtual {p1}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_42

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const/16 p3, 0xa

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2c

    :cond_42
    :goto_42
    return-void
.end method

.method public static exportAndShare(Landroid/content/Context;)V
    .registers 5

    if-eqz p0, :cond_2a

    .line 64
    const-string v0, "unica_debug_log_toast_collecting"

    const-string v1, "Collecting NU0VA debug log..."

    invoke-static {p0, v0, v1}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 65
    sget-object v1, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->sExporting:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v1

    if-nez v1, :cond_18

    invoke-static {p0, v0}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->toast(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_2a

    .line 66
    :cond_18
    invoke-static {p0, v0}, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 67
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lio/mesalabs/unica/settings/extra/DebugLogExporter$ExportTask;

    invoke-direct {v1, p0}, Lio/mesalabs/unica/settings/extra/DebugLogExporter$ExportTask;-><init>(Landroid/content/Context;)V

    const-string p0, "Nu0vaDebugLogExport"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_2a
    :goto_2a
    return-void
.end method

.method private static firstLine(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 297
    :try_start_0
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/FileReader;

    invoke-direct {v1, p0}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_25

    :try_start_a
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_13

    const-string p0, "(empty)"

    goto :goto_17

    :cond_13
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0
    :try_end_17
    .catchall {:try_start_a .. :try_end_17} :catchall_1b

    :goto_17
    :try_start_17
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_1a
    .catchall {:try_start_17 .. :try_end_1a} :catchall_25

    goto :goto_27

    :catchall_1b
    move-exception p0

    :try_start_1c
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_1f
    .catchall {:try_start_1c .. :try_end_1f} :catchall_20

    goto :goto_24

    :catchall_20
    move-exception v0

    :try_start_21
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_24
    throw p0
    :try_end_25
    .catchall {:try_start_21 .. :try_end_25} :catchall_25

    .line 298
    :catchall_25
    const-string p0, "(unreadable)"

    :goto_27
    return-object p0
.end method

.method public static isSafePropLine(Ljava/lang/String;)Z
    .registers 7

    const/4 v0, 0x0

    if-eqz p0, :cond_2b

    .line 139
    const-string v1, "["

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2b

    const/16 v1, 0x5d

    .line 140
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_2b

    .line 142
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 143
    sget-object v1, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->SAFE_PROPS:[Ljava/lang/String;

    array-length v3, v1

    move v4, v0

    :goto_1c
    if-ge v4, v3, :cond_2b

    aget-object v5, v1, v4

    invoke-virtual {p0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_28

    move v0, v2

    goto :goto_2b

    :cond_28
    add-int/lit8 v4, v4, 0x1

    goto :goto_1c

    :cond_2b
    :goto_2b
    return v0
.end method

.method public static isTargetedLogLine(Ljava/lang/String;)Z
    .registers 2

    if-eqz p0, :cond_10

    .line 226
    sget-object v0, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->TARGETED_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    goto :goto_11

    :cond_10
    const/4 p0, 0x0

    :goto_11
    return p0
.end method

.method public static isWarnOrErrorLine(Ljava/lang/String;)Z
    .registers 2

    if-eqz p0, :cond_10

    .line 225
    sget-object v0, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->WARN_ERR_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    goto :goto_11

    :cond_10
    const/4 p0, 0x0

    :goto_11
    return p0
.end method

.method private static memSummary()Ljava/lang/String;
    .registers 5

    .line 301
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 302
    :try_start_5
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    const-string v3, "/proc/meminfo"

    invoke-direct {v2, v3}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_11
    .catchall {:try_start_5 .. :try_end_11} :catchall_6d

    .line 303
    :goto_11
    :try_start_11
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_52

    .line 304
    const-string v3, "MemTotal:"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_37

    const-string v3, "MemAvailable:"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_37

    const-string v3, "SwapTotal:"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_37

    const-string v3, "SwapFree:"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_51

    .line 305
    :cond_37
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_42

    const-string v3, " | "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 306
    :cond_42
    const-string v3, "\\s+"

    const-string v4, " "

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_51
    .catchall {:try_start_11 .. :try_end_51} :catchall_63

    :cond_51
    goto :goto_11

    .line 309
    :cond_52
    :try_start_52
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_55
    .catchall {:try_start_52 .. :try_end_55} :catchall_6d

    .line 310
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-nez v1, :cond_5e

    const-string v0, "(empty)"

    goto :goto_6f

    :cond_5e
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_6f

    :catchall_63
    move-exception v0

    .line 302
    :try_start_64
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_67
    .catchall {:try_start_64 .. :try_end_67} :catchall_68

    goto :goto_6c

    :catchall_68
    move-exception v1

    :try_start_69
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_6c
    throw v0
    :try_end_6d
    .catchall {:try_start_69 .. :try_end_6d} :catchall_6d

    .line 309
    :catchall_6d
    const-string v0, "(unreadable)"

    :goto_6f
    return-object v0
.end method

.method private static prop(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 294
    :try_start_0
    const-string v0, ""

    invoke-static {p0, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_e

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_13

    :cond_e
    const-string p0, "(unset)"
    :try_end_10
    .catchall {:try_start_0 .. :try_end_10} :catchall_11

    goto :goto_13

    :catchall_11
    const-string p0, "(err)"

    :cond_13
    :goto_13
    return-object p0
.end method

.method private static push(Ljava/util/ArrayDeque;Ljava/lang/String;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayDeque<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .line 206
    invoke-virtual {p0}, Ljava/util/ArrayDeque;->size()I

    move-result v0

    if-lt v0, p2, :cond_9

    invoke-virtual {p0}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    :cond_9
    invoke-virtual {p0, p1}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    return-void
.end method

.method public static redactSensitive(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_5

    .line 229
    const-string p0, ""

    goto :goto_4b

    .line 230
    :cond_5
    sget-object v0, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->PEM_KEY_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string v0, "[REDACTED_PRIVATE_KEY]"

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 231
    sget-object v0, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->PEM_CERT_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string v0, "[REDACTED_CERTIFICATE]"

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 232
    sget-object v0, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->XML_KEY_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string v0, "<PrivateKey>[REDACTED]</PrivateKey>"

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 233
    sget-object v0, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->XML_CERT_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string v0, "<Certificate>[REDACTED]</Certificate>"

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 234
    sget-object v0, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->KEYBOX_SET_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string v0, "$1[REDACTED]"

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 235
    sget-object v1, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->AUTH_HDR_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_4b
    return-object p0
.end method

.method private static saveToDownloads(Landroid/content/Context;Ljava/lang/String;[B)Z
    .registers 6

    const/4 v0, 0x0

    .line 240
    :try_start_1
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 241
    const-string v2, "_display_name"

    invoke-virtual {v1, v2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 242
    const-string p1, "mime_type"

    const-string v2, "text/plain"

    invoke-virtual {v1, p1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 243
    const-string p1, "relative_path"

    sget-object v2, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-virtual {v1, p1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 244
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 245
    sget-object p1, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {p0, p1, v1}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_4f

    .line 247
    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object p0

    if-nez p0, :cond_31

    if-eqz p0, :cond_4f

    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_30
    .catchall {:try_start_1 .. :try_end_30} :catchall_47

    goto :goto_4f

    :cond_31
    :try_start_31
    invoke-virtual {p0, p2}, Ljava/io/OutputStream;->write([B)V
    :try_end_34
    .catchall {:try_start_31 .. :try_end_34} :catchall_3b

    if-eqz p0, :cond_39

    :try_start_36
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_39
    .catchall {:try_start_36 .. :try_end_39} :catchall_47

    :cond_39
    const/4 v0, 0x1

    goto :goto_4f

    :catchall_3b
    move-exception p1

    if-eqz p0, :cond_46

    :try_start_3e
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_41
    .catchall {:try_start_3e .. :try_end_41} :catchall_42

    goto :goto_46

    :catchall_42
    move-exception p0

    :try_start_43
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_46
    :goto_46
    throw p1
    :try_end_47
    .catchall {:try_start_43 .. :try_end_47} :catchall_47

    :catchall_47
    move-exception p0

    .line 249
    const-string p1, "Nu0vaDebugLog"

    const-string p2, "Downloads save failed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_4f
    :goto_4f
    return v0
.end method

.method private static shareOnMain(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V
    .registers 5

    .line 263
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lio/mesalabs/unica/settings/extra/DebugLogExporter$ShareTask;

    invoke-direct {v1, p0, p1, p2}, Lio/mesalabs/unica/settings/extra/DebugLogExporter$ShareTask;-><init>(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 290
    :try_start_0
    const-string v0, "string"

    invoke-static {v0, p1}, Lio/mesalabs/unica/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_c

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2
    :try_end_c
    .catchall {:try_start_0 .. :try_end_c} :catchall_c

    :catchall_c
    :cond_c
    return-object p2
.end method

.method public static summarizeKeyboxXml(Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    if-eqz p0, :cond_b6

    .line 161
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b6

    .line 162
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 163
    const-string v1, "algorithm=\"ecdsa\""

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_25

    const-string v1, "algorithm=\"ec\""

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_25

    move v1, v2

    goto :goto_26

    :cond_25
    const/4 v1, 0x1

    .line 164
    :goto_26
    const-string v3, "algorithm=\"rsa\""

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    .line 165
    sget-object v3, Lio/mesalabs/unica/settings/extra/DebugLogExporter;->CERT_TAG_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {v3, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    move v4, v2

    :goto_33
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-eqz v5, :cond_3c

    add-int/lit8 v4, v4, 0x1

    goto :goto_33

    .line 168
    :cond_3c
    :try_start_3c
    const-string v3, "SHA-256"

    invoke-static {v3}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v3

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v3

    .line 169
    new-instance v5, Ljava/lang/StringBuilder;

    const/16 v6, 0x8

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(I)V

    :goto_53
    const/4 v6, 0x4

    if-ge v2, v6, :cond_73

    .line 170
    array-length v6, v3

    if-ge v2, v6, :cond_73

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v7, "%02x"

    aget-byte v8, v3, v2

    and-int/lit16 v8, v8, 0xff

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    invoke-static {v6, v7, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_53

    .line 171
    :cond_73
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_77
    .catchall {:try_start_3c .. :try_end_77} :catchall_78

    goto :goto_7a

    .line 172
    :catchall_78
    const-string v2, "err"

    .line 173
    :goto_7a
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "keybox_present=true length_bytes="

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v3, " has_ec="

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " has_rsa="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " cert_count="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " sha256_prefix="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_b8

    .line 161
    :cond_b6
    const-string p0, "keybox_present=false"

    :goto_b8
    return-object p0
.end method

.method private static toast(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    .line 282
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lio/mesalabs/unica/settings/extra/DebugLogExporter$ToastTask;

    invoke-direct {v1, p0, p1}, Lio/mesalabs/unica/settings/extra/DebugLogExporter$ToastTask;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static writeShareFile(Landroid/content/Context;Ljava/lang/String;[B)Ljava/io/File;
    .registers 9

    .line 254
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    .line 255
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_2e

    .line 256
    array-length v1, v0

    const/4 v2, 0x0

    :goto_c
    if-ge v2, v1, :cond_2e

    aget-object v3, v0, v2

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "NU0VA_debug_"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2b

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, ".txt"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2b

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    :cond_2b
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    .line 257
    :cond_2e
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 258
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_38
    .catchall {:try_start_0 .. :try_end_38} :catchall_49

    :try_start_38
    invoke-virtual {p0, p2}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_3b
    .catchall {:try_start_38 .. :try_end_3b} :catchall_3f

    :try_start_3b
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_3e
    .catchall {:try_start_3b .. :try_end_3e} :catchall_49

    goto :goto_52

    :catchall_3f
    move-exception p1

    :try_start_40
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_43
    .catchall {:try_start_40 .. :try_end_43} :catchall_44

    goto :goto_48

    :catchall_44
    move-exception p0

    :try_start_45
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_48
    throw p1
    :try_end_49
    .catchall {:try_start_45 .. :try_end_49} :catchall_49

    :catchall_49
    move-exception p0

    .line 260
    const-string p1, "Nu0vaDebugLog"

    const-string p2, "Share file write failed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    :goto_52
    return-object v0
.end method
