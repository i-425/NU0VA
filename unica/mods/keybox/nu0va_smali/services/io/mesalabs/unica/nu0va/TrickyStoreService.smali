.class public Lio/mesalabs/unica/nu0va/TrickyStoreService;
.super Ljava/lang/Object;
.source "TrickyStoreService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/mesalabs/unica/nu0va/TrickyStoreService$ConfigSource;,
        Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfig;,
        Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;,
        Lio/mesalabs/unica/nu0va/TrickyStoreService$FetchResult;,
        Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;,
        Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfigBuilder;
    }
.end annotation


# static fields
.field private static final CACHE_TRUST_WINDOW_MS:J = 0x240c8400L

.field private static final CONFIG_REFRESH_COOLDOWN_MS:J = 0x1388L

.field public static final DEFAULT_TARGET_LIST:Ljava/lang/String;

.field private static final ENABLE_REVOCATION_CHECK:Z = false

.field private static final PATCH_STALE_THRESHOLD_MS:J = 0x757b12c00L

.field private static final PATCH_TEMPLATE:Ljava/util/regex/Pattern;

.field private static final REVOCATION_CACHE_FILE:Ljava/io/File;

.field private static final REVOCATION_CHECK_COOLDOWN_MS:J = 0x5265c00L

.field private static final TAG:Ljava/lang/String; = "TrickyStoreService"

.field private static final TARGETS_REFRESH_COOLDOWN_MS:J = 0x1388L

.field public static final XPOSED_PACKAGES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sConfigSource:Lio/mesalabs/unica/nu0va/TrickyStoreService$ConfigSource;

.field private static sInstance:Lio/mesalabs/unica/nu0va/TrickyStoreService;


# instance fields
.field private final mKeyBoxManager:Lio/mesalabs/unica/nu0va/KeyBoxManager;

.field private final mKeyboxRefreshLock:Ljava/lang/Object;

.field private volatile mLastKeyboxFingerprint:Ljava/lang/String;

.field private volatile mLastKeyboxRefreshElapsedMs:J

.field private volatile mLastPatchRefreshElapsedMs:J

.field private volatile mLastRevocationCheckMs:J

.field private volatile mLastTargetsRefreshMs:J

.field private volatile mPackageModes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;",
            ">;"
        }
    .end annotation
.end field

.field private volatile mPatchConfig:Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfig;

.field private final mPatchRefreshLock:Ljava/lang/Object;


# direct methods
.method public static synthetic $r8$lambda$QFwZoIjjKzXYGAvHlZmmxuKpd2I(Lio/mesalabs/unica/nu0va/TrickyStoreService;Ljava/lang/String;J)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->lambda$checkKeyboxRevocation$0(Ljava/lang/String;J)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 8

    .line 107
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/system/trickystore/revocation_cache.json"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->REVOCATION_CACHE_FILE:Ljava/io/File;

    .line 114
    const-string v6, "com.topjohnwu.lsplant.manager"

    const-string v7, "me.weishu.exposed"

    const-string v0, "org.lsposed.manager"

    const-string v1, "io.github.lsposed.manager"

    const-string v2, "de.robv.android.xposed.installer"

    const-string v3, "org.meowcat.edxposed.manager"

    const-string v4, "com.solohsu.android.edxp.manager"

    const-string v5, "io.va.exposed"

    invoke-static/range {v0 .. v7}, Ljava/util/Set;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->XPOSED_PACKAGES:Ljava/util/Set;

    const/16 v0, 0x18

    .line 128
    new-array v0, v0, [Ljava/lang/CharSequence;

    const/4 v1, 0x0

    const-string v2, "android"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "com.android.vending"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "com.google.android.gsf"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "com.google.android.gms"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "com.google.android.contactkeys"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "com.google.android.ims"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "com.google.android.safetycore"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "com.google.android.apps.walletnfcrel"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "com.google.android.apps.nbu.paisa.user"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "com.revolut.revolut!"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "io.github.qwq233.keyattestation?"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "io.github.vvb2060.keyattestation?"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "io.github.vvb2060.mahoshojo?"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "icu.nullptr.nativetest?"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "com.reveny.nativecheck?"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string v2, "com.zhenxi.hunter?"

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const-string v2, "com.android.nativetest?"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string v2, "io.liankong.riskdetector?"

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const-string v2, "luna.safe.luna?"

    aput-object v2, v0, v1

    const/16 v1, 0x13

    const-string v2, "com.eltavine.duckdetector?"

    aput-object v2, v0, v1

    const/16 v1, 0x14

    const-string v2, "com.rem01gaming.disclosure?"

    aput-object v2, v0, v1

    const/16 v1, 0x15

    const-string v2, "wu.keyChain.test?"

    aput-object v2, v0, v1

    const/16 v1, 0x16

    const-string v2, "com.kikyps.crackme?"

    aput-object v2, v0, v1

    const/16 v1, 0x17

    const-string v2, "com.chunqiunativecheck?"

    aput-object v2, v0, v1

    const-string v1, "\n"

    invoke-static {v1, v0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->DEFAULT_TARGET_LIST:Ljava/lang/String;

    .line 440
    const-string v0, "^(YYYY|\\d{4})-(MM|\\d{2})(?:-(DD|\\d{2}))?$"

    .line 441
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->PATCH_TEMPLATE:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .registers 4

    .line 181
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 92
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mPackageModes:Ljava/util/Map;

    const-wide/16 v0, 0x0

    .line 94
    iput-wide v0, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mLastRevocationCheckMs:J

    .line 95
    iput-wide v0, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mLastTargetsRefreshMs:J

    .line 101
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mKeyboxRefreshLock:Ljava/lang/Object;

    .line 102
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mPatchRefreshLock:Ljava/lang/Object;

    .line 103
    iput-wide v0, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mLastKeyboxRefreshElapsedMs:J

    .line 104
    iput-wide v0, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mLastPatchRefreshElapsedMs:J

    .line 109
    new-instance v0, Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfig;

    .line 110
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfig;-><init>(Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;Ljava/util/Map;)V

    iput-object v0, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mPatchConfig:Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfig;

    .line 157
    iput-object v2, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mLastKeyboxFingerprint:Ljava/lang/String;

    .line 182
    new-instance v0, Lio/mesalabs/unica/nu0va/KeyBoxManager;

    invoke-direct {v0}, Lio/mesalabs/unica/nu0va/KeyBoxManager;-><init>()V

    iput-object v0, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mKeyBoxManager:Lio/mesalabs/unica/nu0va/KeyBoxManager;

    return-void
.end method

.method private checkCachedRevocation(Ljava/util/List;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 631
    const-string p0, "TrickyStoreService"

    .line 0
    const-string v0, "Keybox serial "

    .line 631
    sget-object v1, Lio/mesalabs/unica/nu0va/TrickyStoreService;->REVOCATION_CACHE_FILE:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_69

    .line 633
    :try_start_c
    new-instance v2, Ljava/lang/String;

    .line 634
    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    invoke-static {v1}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v1

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v1, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 636
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 637
    const-string v2, "cachedAt"

    const-wide/16 v3, 0x0

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    cmp-long v2, v5, v3

    if-eqz v2, :cond_69

    .line 639
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v5

    const-wide/32 v4, 0x240c8400

    cmp-long v2, v2, v4

    if-gtz v2, :cond_69

    .line 642
    const-string v2, "serial"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 643
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_69

    invoke-interface {p1, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_69

    .line 644
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " was cached as revoked/suspended (offline fallback, live check unavailable)"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_62
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_62} :catch_63

    goto :goto_69

    :catch_63
    move-exception p1

    .line 649
    const-string v0, "Failed to read revocation cache"

    invoke-static {p0, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_69
    :goto_69
    return-void
.end method

.method private checkKeyboxRevocation(Ljava/lang/String;)V
    .registers 8

    .line 557
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 558
    iget-wide v2, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mLastRevocationCheckMs:J

    sub-long v2, v0, v2

    const-wide/32 v4, 0x5265c00

    cmp-long v2, v2, v4

    if-gez v2, :cond_17

    .line 559
    const-string p0, "TrickyStoreService"

    const-string p1, "Skipping revocation check \u2014 ran within 24h"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_26

    .line 562
    :cond_17
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lio/mesalabs/unica/nu0va/TrickyStoreService$2;

    invoke-direct {v3, p0, p1, v0, v1}, Lio/mesalabs/unica/nu0va/TrickyStoreService$2;-><init>(Lio/mesalabs/unica/nu0va/TrickyStoreService;Ljava/lang/String;J)V

    const-string p0, "TrickyStore-RevocationCheck"

    invoke-direct {v2, v3, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 600
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    :goto_26
    return-void
.end method

.method private decodeKeybox(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 362
    invoke-static {p1}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->stripLeadingKeyboxMarkers(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 363
    const-string p1, "<"

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_26

    .line 367
    :try_start_c
    invoke-static {}, Ljava/util/Base64;->getDecoder()Ljava/util/Base64$Decoder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    move-result-object p0

    .line 368
    new-instance v0, Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-static {v0}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->stripLeadingKeyboxMarkers(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 370
    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1
    :try_end_23
    .catch Ljava/lang/IllegalArgumentException; {:try_start_c .. :try_end_23} :catch_25

    if-nez p1, :cond_26

    :catch_25
    const/4 p0, 0x0

    :cond_26
    return-object p0
.end method

.method private extractCertSerials(Ljava/lang/String;)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 654
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 655
    const-string v0, "-----BEGIN CERTIFICATE-----([\\s\\S]+?)-----END CERTIFICATE-----"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 657
    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 660
    :try_start_f
    const-string v0, "X.509"

    invoke-static {v0}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object v0
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_15} :catch_54

    .line 664
    :goto_15
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_54

    .line 666
    :try_start_1b
    invoke-static {}, Ljava/util/Base64;->getDecoder()Ljava/util/Base64$Decoder;

    move-result-object v1

    const/4 v2, 0x1

    .line 667
    invoke-virtual {p1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\\s"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 666
    invoke-virtual {v1, v2}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    move-result-object v1

    .line 668
    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-direct {v2, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 670
    invoke-virtual {v0, v2}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    move-result-object v1

    check-cast v1, Ljava/security/cert/X509Certificate;

    .line 674
    invoke-virtual {v1}, Ljava/security/cert/X509Certificate;->getSerialNumber()Ljava/math/BigInteger;

    move-result-object v2

    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Ljava/math/BigInteger;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 675
    invoke-virtual {v1}, Ljava/security/cert/X509Certificate;->getSerialNumber()Ljava/math/BigInteger;

    move-result-object v1

    invoke-virtual {v1}, Ljava/math/BigInteger;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_53
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_53} :catch_53

    :catch_53
    goto :goto_15

    :catch_54
    :cond_54
    return-object p0
.end method

.method private fetchConfig(Ljava/util/function/Function;)Lio/mesalabs/unica/nu0va/TrickyStoreService$FetchResult;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Function<",
            "Lio/mesalabs/unica/nu0va/TrickyStoreService$ConfigSource;",
            "Ljava/lang/String;",
            ">;)",
            "Lio/mesalabs/unica/nu0va/TrickyStoreService$FetchResult;"
        }
    .end annotation

    .line 201
    sget-object p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->sConfigSource:Lio/mesalabs/unica/nu0va/TrickyStoreService$ConfigSource;

    const/4 v0, 0x0

    const/4 v1, 0x0

    if-nez p0, :cond_c

    .line 203
    new-instance v2, Lio/mesalabs/unica/nu0va/TrickyStoreService$FetchResult;

    invoke-direct {v2, v1, v0}, Lio/mesalabs/unica/nu0va/TrickyStoreService$FetchResult;-><init>(ZLjava/lang/String;)V

    goto :goto_26

    .line 206
    :cond_c
    :try_start_c
    new-instance v2, Lio/mesalabs/unica/nu0va/TrickyStoreService$FetchResult;

    invoke-interface {p1, p0}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    const/4 p1, 0x1

    invoke-direct {v2, p1, p0}, Lio/mesalabs/unica/nu0va/TrickyStoreService$FetchResult;-><init>(ZLjava/lang/String;)V
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_18} :catch_19

    goto :goto_26

    :catch_19
    move-exception p0

    .line 208
    const-string p1, "TrickyStoreService"

    const-string v2, "Failed to fetch trickystore config; retaining existing values"

    invoke-static {p1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 209
    new-instance v2, Lio/mesalabs/unica/nu0va/TrickyStoreService$FetchResult;

    invoke-direct {v2, v1, v0}, Lio/mesalabs/unica/nu0va/TrickyStoreService$FetchResult;-><init>(ZLjava/lang/String;)V

    :goto_26
    return-object v2
.end method

.method private flushPatchSection(Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfigBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    if-nez p3, :cond_8

    if-nez p4, :cond_8

    if-nez p5, :cond_8

    if-eqz p6, :cond_38

    .line 499
    :cond_8
    const-string p0, "all"

    invoke-static {p6, p0, p2}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->resolveValidatedPatchValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 500
    const-string p6, "system"

    invoke-static {p3, p6, p2}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->resolveValidatedPatchValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 501
    const-string p6, "vendor"

    invoke-static {p4, p6, p2}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->resolveValidatedPatchValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    .line 502
    const-string p6, "boot"

    invoke-static {p5, p6, p2}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->resolveValidatedPatchValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    .line 503
    new-instance p6, Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;

    if-nez p3, :cond_25

    move-object p3, p0

    :cond_25
    if-nez p4, :cond_28

    move-object p4, p0

    :cond_28
    if-nez p5, :cond_2b

    move-object p5, p0

    .line 506
    :cond_2b
    invoke-direct {p6, p3, p4, p5, p0}, Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    if-nez p2, :cond_33

    .line 510
    iput-object p6, p1, Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfigBuilder;->global:Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;

    goto :goto_38

    .line 512
    :cond_33
    iget-object p0, p1, Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfigBuilder;->byPackage:Ljava/util/Map;

    invoke-interface {p0, p2, p6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_38
    :goto_38
    return-void
.end method

.method public static declared-synchronized getInstance()Lio/mesalabs/unica/nu0va/TrickyStoreService;
    .registers 2

    const-class v0, Lio/mesalabs/unica/nu0va/TrickyStoreService;

    monitor-enter v0

    .line 186
    :try_start_3
    sget-object v1, Lio/mesalabs/unica/nu0va/TrickyStoreService;->sInstance:Lio/mesalabs/unica/nu0va/TrickyStoreService;

    if-nez v1, :cond_11

    .line 187
    new-instance v1, Lio/mesalabs/unica/nu0va/TrickyStoreService;

    invoke-direct {v1}, Lio/mesalabs/unica/nu0va/TrickyStoreService;-><init>()V

    sput-object v1, Lio/mesalabs/unica/nu0va/TrickyStoreService;->sInstance:Lio/mesalabs/unica/nu0va/TrickyStoreService;

    .line 188
    invoke-virtual {v1}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->initialize()V

    .line 190
    :cond_11
    sget-object v1, Lio/mesalabs/unica/nu0va/TrickyStoreService;->sInstance:Lio/mesalabs/unica/nu0va/TrickyStoreService;
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_17

    monitor-exit v0

    return-object v1

    :goto_15
    :try_start_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_15 .. :try_end_16} :catchall_17

    throw v1

    :catchall_17
    move-exception v1

    goto :goto_15
.end method

.method public static isPatchLevelStale(Ljava/lang/String;)Z
    .registers 6

    const/4 v0, 0x0

    if-eqz p0, :cond_30

    .line 777
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_30

    .line 779
    :try_start_9
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyy-MM-dd"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 781
    invoke-virtual {v1, v0}, Ljava/text/SimpleDateFormat;->setLenient(Z)V

    .line 782
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    move-result-wide v1

    .line 783
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_25} :catch_30

    sub-long/2addr v3, v1

    const-wide v1, 0x757b12c00L

    cmp-long p0, v3, v1

    if-lez p0, :cond_30

    const/4 v0, 0x1

    :catch_30
    :cond_30
    return v0
.end method

.method public static isValidPatchValue(Ljava/lang/String;)Z
    .registers 2

    if-nez p0, :cond_4

    const/4 p0, 0x0

    goto :goto_22

    .line 480
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 481
    const-string v0, "no"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_21

    const-string v0, "prop"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_21

    .line 482
    invoke-static {p0}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->resolvePatchTemplate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lio/mesalabs/unica/nu0va/AttestationUtils;->isValidPatchLevel(Ljava/lang/String;)Z

    move-result p0

    goto :goto_22

    :cond_21
    const/4 p0, 0x1

    :goto_22
    return p0
.end method

.method private synthetic lambda$checkKeyboxRevocation$0(Ljava/lang/String;J)V
    .registers 11

    .line 564
    const-string v0, "TrickyStoreService"

    :try_start_2
    invoke-direct {p0, p1}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->extractCertSerials(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 565
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_be

    .line 566
    new-instance v2, Ljava/net/URL;

    const-string v3, "https://android.googleapis.com/attestation/status?encrypted=0"

    invoke-direct {v2, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 569
    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;

    const/16 v3, 0x2710

    .line 570
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 571
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 572
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    const/16 v4, 0xc8

    if-eq v3, v4, :cond_2d

    .line 573
    invoke-direct {p0, v1}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->checkCachedRevocation(Ljava/util/List;)V

    return-void

    .line 576
    :cond_2d
    new-instance v3, Ljava/lang/String;

    .line 577
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/InputStream;->readAllBytes()[B

    move-result-object v2

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v2, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 578
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v3, "entries"

    .line 579
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_be

    .line 581
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 582
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_a6

    .line 584
    const-string v5, "status"

    const-string v6, ""

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 585
    const-string v5, "REVOKED"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_7d

    const-string v5, "SUSPENDED"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a6

    .line 586
    :cond_7d
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Keybox serial "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " is "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u2014 attestation may fail"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 588
    invoke-direct {p0, v3}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->writeCachedRevokedSerial(Ljava/lang/String;)V

    :cond_a6
    goto :goto_4d

    .line 591
    :cond_a7
    iput-wide p2, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mLastRevocationCheckMs:J
    :try_end_a9
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_a9} :catch_aa

    goto :goto_be

    :catch_aa
    move-exception p2

    .line 593
    const-string p3, "Keybox revocation check failed, trying offline cache"

    invoke-static {v0, p3, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 595
    :try_start_b0
    invoke-direct {p0, p1}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->extractCertSerials(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->checkCachedRevocation(Ljava/util/List;)V
    :try_end_b7
    .catch Ljava/lang/Exception; {:try_start_b0 .. :try_end_b7} :catch_b8

    goto :goto_be

    :catch_b8
    move-exception p0

    .line 597
    const-string p1, "Offline revocation cache check also failed"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_be
    :goto_be
    return-void
.end method

.method private maybeRefreshKeyBox()V
    .registers 11

    .line 716
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 717
    iget-wide v2, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mLastKeyboxRefreshElapsedMs:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    const-wide/16 v6, 0x1388

    if-eqz v2, :cond_15

    iget-wide v2, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mLastKeyboxRefreshElapsedMs:J

    sub-long/2addr v0, v2

    cmp-long v0, v0, v6

    if-ltz v0, :cond_30

    .line 721
    :cond_15
    iget-object v0, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mKeyboxRefreshLock:Ljava/lang/Object;

    monitor-enter v0

    .line 722
    :try_start_18
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 723
    iget-wide v8, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mLastKeyboxRefreshElapsedMs:J

    cmp-long v3, v8, v4

    if-eqz v3, :cond_2a

    iget-wide v3, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mLastKeyboxRefreshElapsedMs:J

    sub-long v3, v1, v3

    cmp-long v3, v3, v6

    if-ltz v3, :cond_2f

    .line 725
    :cond_2a
    iput-wide v1, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mLastKeyboxRefreshElapsedMs:J

    .line 726
    invoke-direct {p0}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->refreshKeyBoxLocked()V

    .line 728
    :cond_2f
    monitor-exit v0

    :cond_30
    return-void

    :goto_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_18 .. :try_end_32} :catchall_33

    throw p0

    :catchall_33
    move-exception p0

    goto :goto_31
.end method

.method private maybeRefreshPatchLevel()V
    .registers 11

    .line 732
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 733
    iget-wide v2, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mLastPatchRefreshElapsedMs:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    const-wide/16 v6, 0x1388

    if-eqz v2, :cond_15

    iget-wide v2, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mLastPatchRefreshElapsedMs:J

    sub-long/2addr v0, v2

    cmp-long v0, v0, v6

    if-ltz v0, :cond_30

    .line 737
    :cond_15
    iget-object v0, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mPatchRefreshLock:Ljava/lang/Object;

    monitor-enter v0

    .line 738
    :try_start_18
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 739
    iget-wide v8, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mLastPatchRefreshElapsedMs:J

    cmp-long v3, v8, v4

    if-eqz v3, :cond_2a

    iget-wide v3, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mLastPatchRefreshElapsedMs:J

    sub-long v3, v1, v3

    cmp-long v3, v3, v6

    if-ltz v3, :cond_2f

    .line 741
    :cond_2a
    iput-wide v1, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mLastPatchRefreshElapsedMs:J

    .line 742
    invoke-direct {p0}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->refreshPatchLevelLocked()V

    .line 744
    :cond_2f
    monitor-exit v0

    :cond_30
    return-void

    :goto_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_18 .. :try_end_32} :catchall_33

    throw p0

    :catchall_33
    move-exception p0

    goto :goto_31
.end method

.method private maybeRefreshTargets()V
    .registers 7

    .line 708
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 709
    iget-wide v2, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mLastTargetsRefreshMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1388

    cmp-long v2, v2, v4

    if-ltz v2, :cond_13

    .line 710
    iput-wide v0, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mLastTargetsRefreshMs:J

    .line 711
    invoke-virtual {p0}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->refreshTargets()V

    :cond_13
    return-void
.end method

.method private parsePatchJson(Ljava/lang/String;Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfigBuilder;)V
    .registers 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 518
    new-instance v1, Landroid/util/JsonReader;

    new-instance v0, Ljava/io/StringReader;

    move-object/from16 v2, p1

    invoke-direct {v0, v2}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v0}, Landroid/util/JsonReader;-><init>(Ljava/io/Reader;)V

    .line 519
    :try_start_c
    invoke-virtual {v1}, Landroid/util/JsonReader;->beginObject()V

    const/4 v0, 0x0

    move-object v5, v0

    move-object v6, v5

    move-object v7, v6

    move-object v8, v7

    .line 520
    :goto_14
    invoke-virtual {v1}, Landroid/util/JsonReader;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_d0

    .line 521
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextName()Ljava/lang/String;

    move-result-object v2

    .line 522
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v3
    :try_end_22
    .catchall {:try_start_c .. :try_end_22} :catchall_df

    const-string v4, "boot"

    const-string v9, "all"

    const-string v10, "vendor"

    const-string v11, "system"

    sparse-switch v3, :sswitch_data_ea

    goto/16 :goto_cb

    :sswitch_2f
    :try_start_2f
    const-string v3, "packages"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_cb

    .line 528
    invoke-virtual {v1}, Landroid/util/JsonReader;->beginObject()V

    .line 529
    :goto_3a
    invoke-virtual {v1}, Landroid/util/JsonReader;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9b

    .line 530
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextName()Ljava/lang/String;

    move-result-object v14

    .line 532
    invoke-virtual {v1}, Landroid/util/JsonReader;->beginObject()V

    move-object v15, v0

    move-object/from16 v16, v15

    move-object/from16 v17, v16

    move-object/from16 v18, v17

    .line 533
    :goto_4e
    invoke-virtual {v1}, Landroid/util/JsonReader;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_90

    .line 534
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextName()Ljava/lang/String;

    move-result-object v2

    .line 535
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v3

    sparse-switch v3, :sswitch_data_100

    goto :goto_8c

    :sswitch_60
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8c

    .line 538
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v17

    goto :goto_8f

    .line 535
    :sswitch_6b
    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8c

    .line 539
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v18

    goto :goto_8f

    .line 535
    :sswitch_76
    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8c

    .line 537
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v16

    goto :goto_8f

    .line 535
    :sswitch_81
    invoke-virtual {v2, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8c

    .line 536
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v15

    goto :goto_8f

    .line 540
    :cond_8c
    :goto_8c
    invoke-virtual {v1}, Landroid/util/JsonReader;->skipValue()V

    :goto_8f
    goto :goto_4e

    .line 543
    :cond_90
    invoke-virtual {v1}, Landroid/util/JsonReader;->endObject()V

    move-object/from16 v12, p0

    move-object/from16 v13, p2

    .line 544
    invoke-direct/range {v12 .. v18}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->flushPatchSection(Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfigBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3a

    .line 546
    :cond_9b
    invoke-virtual {v1}, Landroid/util/JsonReader;->endObject()V

    goto :goto_ce

    .line 522
    :sswitch_9f
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_cb

    .line 525
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v7

    goto :goto_ce

    .line 522
    :sswitch_aa
    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_cb

    .line 526
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v8

    goto :goto_ce

    .line 522
    :sswitch_b5
    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_cb

    .line 524
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v6

    goto :goto_ce

    .line 522
    :sswitch_c0
    invoke-virtual {v2, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_cb

    .line 523
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v5

    goto :goto_ce

    .line 548
    :cond_cb
    :goto_cb
    invoke-virtual {v1}, Landroid/util/JsonReader;->skipValue()V

    :goto_ce
    goto/16 :goto_14

    .line 551
    :cond_d0
    invoke-virtual {v1}, Landroid/util/JsonReader;->endObject()V
    :try_end_d3
    .catchall {:try_start_2f .. :try_end_d3} :catchall_df

    .line 552
    invoke-virtual {v1}, Landroid/util/JsonReader;->close()V

    const/4 v4, 0x0

    move-object/from16 v2, p0

    move-object/from16 v3, p2

    .line 553
    invoke-direct/range {v2 .. v8}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->flushPatchSection(Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfigBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_df
    move-exception v0

    move-object v2, v0

    .line 518
    :try_start_e1
    invoke-virtual {v1}, Landroid/util/JsonReader;->close()V
    :try_end_e4
    .catchall {:try_start_e1 .. :try_end_e4} :catchall_e5

    goto :goto_e9

    :catchall_e5
    move-exception v0

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_e9
    throw v2

    :sswitch_data_ea
    .sparse-switch
        -0x34e38dd1 -> :sswitch_c0
        -0x30e15ab8 -> :sswitch_b5
        0x179a1 -> :sswitch_aa
        0x2e3af2 -> :sswitch_9f
        0x2cc154ed -> :sswitch_2f
    .end sparse-switch

    :sswitch_data_100
    .sparse-switch
        -0x34e38dd1 -> :sswitch_81
        -0x30e15ab8 -> :sswitch_76
        0x179a1 -> :sswitch_6b
        0x2e3af2 -> :sswitch_60
    .end sparse-switch
.end method

.method private parsePatchText(Ljava/lang/String;Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfigBuilder;)V
    .registers 18

    .line 411
    const-string v0, "\n"

    move-object/from16 v1, p1

    invoke-virtual {v1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v7, v2

    move-object v8, v7

    move-object v9, v8

    move-object v10, v9

    move-object v11, v10

    move v4, v3

    :goto_11
    if-ge v4, v1, :cond_b4

    aget-object v5, v0, v4

    .line 412
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    .line 413
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_b0

    const-string v5, "#"

    invoke-virtual {v12, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_b0

    .line 415
    const-string v5, "["

    invoke-virtual {v12, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    const/4 v13, 0x1

    if-eqz v5, :cond_51

    const-string v5, "]"

    invoke-virtual {v12, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_51

    move-object v5, p0

    move-object/from16 v6, p2

    .line 416
    invoke-direct/range {v5 .. v11}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->flushPatchSection(Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfigBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 417
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v5

    sub-int/2addr v5, v13

    invoke-virtual {v12, v13, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    move-object v8, v2

    move-object v9, v8

    move-object v10, v9

    move-object v11, v10

    goto/16 :goto_b0

    :cond_51
    const/16 v5, 0x3d

    .line 422
    invoke-virtual {v12, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-lez v5, :cond_af

    .line 424
    invoke-virtual {v12, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    .line 425
    invoke-virtual {v12, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 426
    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v12

    const/4 v14, -0x1

    sparse-switch v12, :sswitch_data_bc

    goto :goto_a0

    :sswitch_7b
    const-string v12, "boot"

    invoke-virtual {v6, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a0

    const/4 v13, 0x3

    goto :goto_a3

    :sswitch_85
    const-string v12, "all"

    invoke-virtual {v6, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a0

    const/4 v13, 0x2

    goto :goto_a3

    :sswitch_8f
    const-string v12, "vendor"

    invoke-virtual {v6, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_a3

    goto :goto_a0

    :sswitch_98
    const-string v12, "system"

    invoke-virtual {v6, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_a2

    :cond_a0
    :goto_a0
    move v13, v14

    goto :goto_a3

    :cond_a2
    move v13, v3

    :cond_a3
    :goto_a3
    packed-switch v13, :pswitch_data_ce

    goto :goto_b0

    :pswitch_a7
    move-object v10, v5

    goto :goto_b0

    :pswitch_a9
    move-object v11, v5

    goto :goto_b0

    :pswitch_ab
    move-object v9, v5

    goto :goto_b0

    :pswitch_ad
    move-object v8, v5

    goto :goto_b0

    :cond_af
    move-object v11, v12

    :cond_b0
    :goto_b0
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_11

    :cond_b4
    move-object v5, p0

    move-object/from16 v6, p2

    .line 436
    invoke-direct/range {v5 .. v11}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->flushPatchSection(Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfigBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    nop

    :sswitch_data_bc
    .sparse-switch
        -0x34e38dd1 -> :sswitch_98
        -0x30e15ab8 -> :sswitch_8f
        0x179a1 -> :sswitch_85
        0x2e3af2 -> :sswitch_7b
    .end sparse-switch

    :pswitch_data_ce
    .packed-switch 0x0
        :pswitch_ad
        :pswitch_ab
        :pswitch_a9
        :pswitch_a7
    .end packed-switch
.end method

.method private parseTargetsJson(Ljava/lang/String;)Ljava/util/Map;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 256
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    .line 257
    new-instance v0, Landroid/util/JsonReader;

    new-instance v1, Ljava/io/StringReader;

    invoke-direct {v1, p1}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Landroid/util/JsonReader;-><init>(Ljava/io/Reader;)V

    .line 258
    :try_start_f
    invoke-virtual {v0}, Landroid/util/JsonReader;->beginArray()V

    .line 259
    :goto_12
    invoke-virtual {v0}, Landroid/util/JsonReader;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_68

    .line 260
    invoke-virtual {v0}, Landroid/util/JsonReader;->beginObject()V

    .line 262
    const-string p1, "AUTO"

    const/4 v1, 0x0

    .line 263
    :goto_1e
    invoke-virtual {v0}, Landroid/util/JsonReader;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_46

    .line 264
    invoke-virtual {v0}, Landroid/util/JsonReader;->nextName()Ljava/lang/String;

    move-result-object v2

    .line 265
    const-string v3, "package"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_35

    .line 266
    invoke-virtual {v0}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v1

    goto :goto_45

    .line 267
    :cond_35
    const-string v3, "mode"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_42

    .line 268
    invoke-virtual {v0}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    goto :goto_45

    .line 270
    :cond_42
    invoke-virtual {v0}, Landroid/util/JsonReader;->skipValue()V

    :goto_45
    goto :goto_1e

    .line 273
    :cond_46
    invoke-virtual {v0}, Landroid/util/JsonReader;->endObject()V
    :try_end_49
    .catchall {:try_start_f .. :try_end_49} :catchall_6f

    if-eqz v1, :cond_67

    .line 277
    :try_start_4b
    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;->valueOf(Ljava/lang/String;)Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    move-result-object p1
    :try_end_53
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4b .. :try_end_53} :catch_54
    .catchall {:try_start_4b .. :try_end_53} :catchall_6f

    goto :goto_56

    .line 279
    :catch_54
    :try_start_54
    sget-object p1, Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;->AUTO:Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    .line 281
    :goto_56
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_67

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_67
    goto :goto_12

    .line 283
    :cond_68
    invoke-virtual {v0}, Landroid/util/JsonReader;->endArray()V
    :try_end_6b
    .catchall {:try_start_54 .. :try_end_6b} :catchall_6f

    .line 284
    invoke-virtual {v0}, Landroid/util/JsonReader;->close()V

    return-object p0

    :catchall_6f
    move-exception p0

    .line 257
    :try_start_70
    invoke-virtual {v0}, Landroid/util/JsonReader;->close()V
    :try_end_73
    .catchall {:try_start_70 .. :try_end_73} :catchall_74

    goto :goto_78

    :catchall_74
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_78
    throw p0
.end method

.method private parseTargetsText(Ljava/lang/String;)Ljava/util/Map;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;",
            ">;"
        }
    .end annotation

    .line 232
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    .line 233
    const-string v0, "\n"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_e
    if-ge v2, v0, :cond_93

    aget-object v3, p1, v2

    .line 234
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 235
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_8f

    const-string v4, "#"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_8f

    .line 239
    const-string v4, "!"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_46

    .line 240
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {v3, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 241
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_8f

    sget-object v4, Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;->GENERATE:Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    invoke-interface {p0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8f

    .line 242
    :cond_46
    const-string v4, "?"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_68

    .line 243
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {v3, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 244
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_8f

    sget-object v4, Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;->LEAF_HACK:Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    invoke-interface {p0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8f

    .line 245
    :cond_68
    const-string v4, "-"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_8a

    .line 246
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {v3, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 247
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_8f

    sget-object v4, Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;->SKIP:Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    invoke-interface {p0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8f

    .line 249
    :cond_8a
    sget-object v4, Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;->AUTO:Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    invoke-interface {p0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8f
    :goto_8f
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_e

    :cond_93
    return-object p0
.end method

.method private refreshKeyBoxLocked()V
    .registers 6

    .line 296
    new-instance v0, Lio/mesalabs/unica/nu0va/TrickyStoreService$1;

    invoke-direct {v0}, Lio/mesalabs/unica/nu0va/TrickyStoreService$1;-><init>()V

    invoke-direct {p0, v0}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->fetchConfig(Ljava/util/function/Function;)Lio/mesalabs/unica/nu0va/TrickyStoreService$FetchResult;

    move-result-object v0

    .line 297
    iget-boolean v1, v0, Lio/mesalabs/unica/nu0va/TrickyStoreService$FetchResult;->success:Z

    if-eqz v1, :cond_69

    .line 298
    iget-object v0, v0, Lio/mesalabs/unica/nu0va/TrickyStoreService$FetchResult;->value:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_62

    .line 299
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_62

    .line 305
    invoke-static {v0}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->sha256(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 306
    iget-object v3, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mLastKeyboxFingerprint:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_69

    .line 309
    invoke-direct {p0, v0}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->decodeKeybox(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 310
    const-string v3, "TrickyStoreService"

    if-nez v0, :cond_36

    .line 311
    const-string p0, "Keybox payload not recognised as XML or base64-encoded XML"

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_69

    .line 318
    :cond_36
    :try_start_36
    iget-object v4, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mKeyBoxManager:Lio/mesalabs/unica/nu0va/KeyBoxManager;

    invoke-virtual {v4, v0}, Lio/mesalabs/unica/nu0va/KeyBoxManager;->parseKeybox(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_41

    .line 321
    iput-object v1, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mLastKeyboxFingerprint:Ljava/lang/String;

    goto :goto_69

    .line 324
    :cond_41
    iget-object v0, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mKeyBoxManager:Lio/mesalabs/unica/nu0va/KeyBoxManager;

    invoke-virtual {v0}, Lio/mesalabs/unica/nu0va/KeyBoxManager;->hasKeyboxes()Z

    move-result v0

    if-eqz v0, :cond_51

    .line 325
    iput-object v2, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mLastKeyboxFingerprint:Ljava/lang/String;

    .line 326
    const-string v0, "Keybox updated successfully"

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_69

    .line 328
    :cond_51
    iput-object v1, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mLastKeyboxFingerprint:Ljava/lang/String;

    .line 329
    const-string v0, "Keybox parse produced no usable entries"

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_58
    .catch Ljava/lang/Exception; {:try_start_36 .. :try_end_58} :catch_59

    goto :goto_69

    :catch_59
    move-exception v0

    .line 332
    iput-object v1, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mLastKeyboxFingerprint:Ljava/lang/String;

    .line 333
    const-string p0, "Failed to update keybox"

    invoke-static {v3, p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_69

    .line 301
    :cond_62
    iget-object v0, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mKeyBoxManager:Lio/mesalabs/unica/nu0va/KeyBoxManager;

    invoke-virtual {v0}, Lio/mesalabs/unica/nu0va/KeyBoxManager;->clear()V

    .line 302
    iput-object v1, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mLastKeyboxFingerprint:Ljava/lang/String;

    :cond_69
    :goto_69
    return-void
.end method

.method private refreshPatchLevelLocked()V
    .registers 4

    .line 386
    new-instance v0, Lio/mesalabs/unica/nu0va/TrickyStoreService$3;

    invoke-direct {v0}, Lio/mesalabs/unica/nu0va/TrickyStoreService$3;-><init>()V

    invoke-direct {p0, v0}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->fetchConfig(Ljava/util/function/Function;)Lio/mesalabs/unica/nu0va/TrickyStoreService$FetchResult;

    move-result-object v0

    .line 387
    iget-boolean v1, v0, Lio/mesalabs/unica/nu0va/TrickyStoreService$FetchResult;->success:Z

    if-eqz v1, :cond_4f

    .line 388
    iget-object v0, v0, Lio/mesalabs/unica/nu0va/TrickyStoreService$FetchResult;->value:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_44

    .line 389
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_44

    .line 394
    :try_start_1c
    new-instance v2, Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfigBuilder;

    invoke-direct {v2, v1}, Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfigBuilder;-><init>(Lio/mesalabs/unica/nu0va/TrickyStoreService-IA;)V

    .line 395
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 396
    const-string v1, "{"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_31

    .line 397
    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->parsePatchJson(Ljava/lang/String;Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfigBuilder;)V

    goto :goto_34

    .line 399
    :cond_31
    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->parsePatchText(Ljava/lang/String;Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfigBuilder;)V

    .line 401
    :goto_34
    invoke-virtual {v2}, Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfigBuilder;->build()Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfig;

    move-result-object v0

    iput-object v0, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mPatchConfig:Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfig;
    :try_end_3a
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_3a} :catch_3b

    goto :goto_4f

    :catch_3b
    move-exception p0

    .line 403
    const-string v0, "TrickyStoreService"

    const-string v1, "Invalid patch levels; retaining previous configuration"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_4f

    .line 390
    :cond_44
    new-instance v0, Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfig;

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfig;-><init>(Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;Ljava/util/Map;)V

    iput-object v0, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mPatchConfig:Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfig;

    :cond_4f
    :goto_4f
    return-void
.end method

.method public static resolvePatchTemplate(Ljava/lang/String;)Ljava/lang/String;
    .registers 13

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 446
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 447
    const-string v0, "UTC"

    .line 448
    invoke-static {v0}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v0

    .line 447
    invoke-static {v0}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    move-result-object v0

    const/4 v1, 0x1

    .line 449
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v2

    const/4 v3, 0x2

    .line 450
    invoke-virtual {v0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v4

    add-int/2addr v4, v1

    const/4 v5, 0x5

    .line 451
    invoke-virtual {v0, v5}, Ljava/util/Calendar;->get(I)I

    move-result v0

    .line 452
    const-string v5, "today"

    invoke-virtual {v5, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    const-string v6, "%04d-%02d-%02d"

    if-eqz v5, :cond_43

    .line 453
    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 454
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v1, v2, v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 453
    invoke-static {p0, v6, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 456
    :cond_43
    sget-object v5, Lio/mesalabs/unica/nu0va/TrickyStoreService;->PATCH_TEMPLATE:Ljava/util/regex/Pattern;

    invoke-virtual {v5, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    .line 457
    invoke-virtual {v5}, Ljava/util/regex/Matcher;->matches()Z

    move-result v7

    if-eqz v7, :cond_dd

    .line 458
    const-string v7, "YYYY"

    invoke-virtual {v5, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    .line 459
    const-string v8, "MM"

    invoke-virtual {v5, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    .line 460
    const-string v9, "DD"

    const/4 v10, 0x3

    invoke-virtual {v5, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v7, :cond_74

    if-nez v8, :cond_74

    if-eqz v9, :cond_dd

    :cond_74
    if-nez v7, :cond_7e

    .line 463
    invoke-virtual {v5, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    :cond_7e
    if-nez v8, :cond_88

    .line 464
    invoke-virtual {v5, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    :cond_88
    if-lt v2, v1, :cond_dd

    const/16 v3, 0x270f

    if-gt v2, v3, :cond_dd

    if-lt v4, v1, :cond_dd

    const/16 v3, 0xc

    if-gt v4, v3, :cond_dd

    .line 466
    invoke-virtual {v5, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_af

    .line 467
    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%04d-%02d"

    invoke-static {p0, v1, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_dd

    :cond_af
    if-nez v9, :cond_b9

    .line 469
    invoke-virtual {v5, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 471
    :cond_b9
    invoke-static {v2, v4}, Ljava/time/YearMonth;->of(II)Ljava/time/YearMonth;

    move-result-object v3

    invoke-virtual {v3}, Ljava/time/YearMonth;->lengthOfMonth()I

    move-result v3

    if-lt v0, v1, :cond_dd

    .line 473
    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result p0

    .line 474
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, v6, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    :cond_dd
    :goto_dd
    return-object p0
.end method

.method private static resolveValidatedPatchValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    if-nez p0, :cond_4

    const/4 p0, 0x0

    goto :goto_4b

    .line 488
    :cond_4
    invoke-static {p0}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->isValidPatchValue(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_47

    .line 489
    new-instance v0, Ljava/lang/IllegalArgumentException;

    if-nez p2, :cond_11

    .line 490
    const-string p2, "global configuration"

    goto :goto_20

    :cond_11
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "package "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_20
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " patch level for "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ": "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 493
    :cond_47
    invoke-static {p0}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->resolvePatchTemplate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_4b
    return-object p0
.end method

.method public static setConfigSource(Lio/mesalabs/unica/nu0va/TrickyStoreService$ConfigSource;)V
    .registers 1

    .line 55
    sput-object p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->sConfigSource:Lio/mesalabs/unica/nu0va/TrickyStoreService$ConfigSource;

    return-void
.end method

.method private static sha256(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 339
    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 340
    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 341
    invoke-static {p0}, Lio/mesalabs/unica/nu0va/AttestationUtils;->bytesToHex([B)Ljava/lang/String;

    move-result-object p0
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_14} :catch_15

    return-object p0

    :catch_15
    move-exception p0

    .line 343
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "SHA-256 unavailable"

    invoke-direct {v0, v1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private static stripLeadingKeyboxMarkers(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x0

    .line 350
    :goto_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_29

    .line 351
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 352
    invoke-static {v1}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v2

    if-nez v2, :cond_26

    const v2, 0xfeff

    if-eq v1, v2, :cond_26

    const/16 v2, 0x200b

    if-eq v1, v2, :cond_26

    const/16 v2, 0x200c

    if-eq v1, v2, :cond_26

    const/16 v2, 0x200d

    if-eq v1, v2, :cond_26

    const/16 v2, 0x2060

    if-ne v1, v2, :cond_29

    :cond_26
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 358
    :cond_29
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private writeCachedRevokedSerial(Ljava/lang/String;)V
    .registers 5

    .line 610
    :try_start_0
    sget-object p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->REVOCATION_CACHE_FILE:Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 611
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 612
    const-string v1, "serial"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 613
    const-string p1, "cachedAt"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 614
    new-instance p1, Ljava/io/FileWriter;

    invoke-direct {p1, p0}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_21} :catch_3f

    .line 615
    :try_start_21
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V
    :try_end_28
    .catchall {:try_start_21 .. :try_end_28} :catchall_35

    .line 616
    :try_start_28
    invoke-virtual {p1}, Ljava/io/FileWriter;->close()V

    .line 617
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0x180

    invoke-static {p0, p1}, Landroid/system/Os;->chmod(Ljava/lang/String;I)V
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_34} :catch_3f

    goto :goto_47

    :catchall_35
    move-exception p0

    .line 614
    :try_start_36
    invoke-virtual {p1}, Ljava/io/FileWriter;->close()V
    :try_end_39
    .catchall {:try_start_36 .. :try_end_39} :catchall_3a

    goto :goto_3e

    :catchall_3a
    move-exception p1

    :try_start_3b
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3e
    throw p0
    :try_end_3f
    .catch Ljava/lang/Exception; {:try_start_3b .. :try_end_3f} :catch_3f

    :catch_3f
    move-exception p0

    .line 619
    const-string p1, "TrickyStoreService"

    const-string v0, "Failed to write revocation cache"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_47
    return-void
.end method


# virtual methods
.method public getCustomPatchLevel()Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;
    .registers 1

    .line 753
    invoke-direct {p0}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->maybeRefreshPatchLevel()V

    .line 754
    iget-object p0, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mPatchConfig:Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfig;

    iget-object p0, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfig;->global:Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;

    return-object p0
.end method

.method public getCustomPatchLevelForPackage([Ljava/lang/String;)Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;
    .registers 6

    .line 758
    invoke-direct {p0}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->maybeRefreshPatchLevel()V

    .line 759
    iget-object p0, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mPatchConfig:Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfig;

    if-eqz p1, :cond_1a

    .line 761
    array-length v0, p1

    const/4 v1, 0x0

    :goto_9
    if-ge v1, v0, :cond_1a

    aget-object v2, p1, v1

    .line 762
    iget-object v3, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfig;->byPackage:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;

    if-nez v2, :cond_1c

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 766
    :cond_1a
    iget-object v2, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService$PatchConfig;->global:Lio/mesalabs/unica/nu0va/TrickyStoreService$CustomPatchLevel;

    :cond_1c
    return-object v2
.end method

.method public getKeyBoxManager()Lio/mesalabs/unica/nu0va/KeyBoxManager;
    .registers 1

    .line 748
    invoke-direct {p0}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->maybeRefreshKeyBox()V

    .line 749
    iget-object p0, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mKeyBoxManager:Lio/mesalabs/unica/nu0va/KeyBoxManager;

    return-object p0
.end method

.method public hasKeyboxes()Z
    .registers 1

    .line 790
    invoke-direct {p0}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->maybeRefreshKeyBox()V

    .line 791
    iget-object p0, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mKeyBoxManager:Lio/mesalabs/unica/nu0va/KeyBoxManager;

    invoke-virtual {p0}, Lio/mesalabs/unica/nu0va/KeyBoxManager;->hasKeyboxes()Z

    move-result p0

    return p0
.end method

.method public initialize()V
    .registers 2

    .line 194
    invoke-virtual {p0}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->refreshTargets()V

    .line 195
    invoke-virtual {p0}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->refreshKeyBox()V

    .line 196
    invoke-virtual {p0}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->refreshPatchLevel()V

    .line 197
    const-string p0, "TrickyStoreService"

    const-string v0, "TrickyStoreService initialized"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public isAttestationTarget(I[Ljava/lang/String;)Z
    .registers 7

    const/4 p1, 0x0

    if-eqz p2, :cond_27

    .line 698
    invoke-direct {p0}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->maybeRefreshTargets()V

    .line 699
    array-length v0, p2

    move v1, p1

    :goto_8
    if-ge v1, v0, :cond_27

    aget-object v2, p2, v1

    .line 700
    sget-object v3, Lio/mesalabs/unica/nu0va/TrickyStoreService;->XPOSED_PACKAGES:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_24

    .line 701
    iget-object v3, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mPackageModes:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    if-eqz v2, :cond_24

    .line 702
    sget-object v3, Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;->SKIP:Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    if-eq v2, v3, :cond_24

    const/4 p1, 0x1

    goto :goto_27

    :cond_24
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_27
    :goto_27
    return p1
.end method

.method public refreshKeyBox()V
    .registers 4

    .line 289
    iget-object v0, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mKeyboxRefreshLock:Ljava/lang/Object;

    monitor-enter v0

    .line 290
    :try_start_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mLastKeyboxRefreshElapsedMs:J

    .line 291
    invoke-direct {p0}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->refreshKeyBoxLocked()V

    .line 292
    monitor-exit v0

    return-void

    :goto_e
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_10

    throw p0

    :catchall_10
    move-exception p0

    goto :goto_e
.end method

.method public refreshPatchLevel()V
    .registers 4

    .line 379
    iget-object v0, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mPatchRefreshLock:Ljava/lang/Object;

    monitor-enter v0

    .line 380
    :try_start_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mLastPatchRefreshElapsedMs:J

    .line 381
    invoke-direct {p0}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->refreshPatchLevelLocked()V

    .line 382
    monitor-exit v0

    return-void

    :goto_e
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_10

    throw p0

    :catchall_10
    move-exception p0

    goto :goto_e
.end method

.method public declared-synchronized refreshTargets()V
    .registers 5

    const-string v0, "Updated target policies: "

    monitor-enter p0

    .line 214
    :try_start_3
    new-instance v1, Lio/mesalabs/unica/nu0va/TrickyStoreService$0;

    invoke-direct {v1}, Lio/mesalabs/unica/nu0va/TrickyStoreService$0;-><init>()V

    invoke-direct {p0, v1}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->fetchConfig(Ljava/util/function/Function;)Lio/mesalabs/unica/nu0va/TrickyStoreService$FetchResult;

    move-result-object v1

    .line 215
    iget-boolean v2, v1, Lio/mesalabs/unica/nu0va/TrickyStoreService$FetchResult;->success:Z
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_6a

    if-nez v2, :cond_12

    monitor-exit p0

    goto :goto_67

    .line 216
    :cond_12
    :try_start_12
    iget-object v2, v1, Lio/mesalabs/unica/nu0va/TrickyStoreService$FetchResult;->value:Ljava/lang/String;

    if-eqz v2, :cond_60

    iget-object v2, v1, Lio/mesalabs/unica/nu0va/TrickyStoreService$FetchResult;->value:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_60

    .line 220
    iget-object v1, v1, Lio/mesalabs/unica/nu0va/TrickyStoreService$FetchResult;->value:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1
    :try_end_28
    .catchall {:try_start_12 .. :try_end_28} :catchall_6a

    .line 222
    :try_start_28
    const-string v2, "["

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_35

    .line 223
    invoke-direct {p0, v1}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->parseTargetsJson(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    goto :goto_39

    :cond_35
    invoke-direct {p0, v1}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->parseTargetsText(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    .line 224
    :goto_39
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v2

    iput-object v2, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mPackageModes:Ljava/util/Map;

    .line 225
    const-string v2, "TrickyStoreService"

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_55
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_55} :catch_56
    .catchall {:try_start_28 .. :try_end_55} :catchall_6a

    goto :goto_5e

    :catch_56
    move-exception v0

    .line 227
    :try_start_57
    const-string v1, "TrickyStoreService"

    const-string v2, "Invalid target policies; retaining previous configuration"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_5e
    .catchall {:try_start_57 .. :try_end_5e} :catchall_6a

    .line 229
    :goto_5e
    monitor-exit p0

    goto :goto_67

    .line 217
    :cond_60
    :try_start_60
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mPackageModes:Ljava/util/Map;
    :try_end_66
    .catchall {:try_start_60 .. :try_end_66} :catchall_6a

    .line 218
    monitor-exit p0

    :goto_67
    return-void

    :goto_68
    :try_start_68
    monitor-exit p0
    :try_end_69
    .catchall {:try_start_68 .. :try_end_69} :catchall_6a

    throw v0

    :catchall_6a
    move-exception v0

    goto :goto_68
.end method

.method public resolveMode([Ljava/lang/String;)Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;
    .registers 7

    const/4 v0, 0x0

    if-eqz p1, :cond_32

    .line 684
    invoke-direct {p0}, Lio/mesalabs/unica/nu0va/TrickyStoreService;->maybeRefreshTargets()V

    .line 686
    array-length v1, p1

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v1, :cond_32

    aget-object v3, p1, v2

    .line 687
    sget-object v4, Lio/mesalabs/unica/nu0va/TrickyStoreService;->XPOSED_PACKAGES:Ljava/util/Set;

    invoke-interface {v4, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2f

    .line 688
    iget-object v4, p0, Lio/mesalabs/unica/nu0va/TrickyStoreService;->mPackageModes:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    if-eqz v3, :cond_2f

    .line 689
    sget-object v4, Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;->SKIP:Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    if-eq v3, v4, :cond_2f

    .line 690
    sget-object v4, Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;->GENERATE:Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    if-ne v3, v4, :cond_28

    move-object v0, v3

    goto :goto_32

    .line 691
    :cond_28
    sget-object v4, Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;->LEAF_HACK:Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    if-eq v3, v4, :cond_2e

    if-nez v0, :cond_2f

    :cond_2e
    move-object v0, v3

    :cond_2f
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_32
    :goto_32
    return-object v0
.end method
