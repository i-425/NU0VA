.class public final synthetic Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Ljava/util/Map;

.field public final synthetic f$2:Landroid/os/Handler;

.field public final synthetic f$3:Ljava/util/List;

.field public final synthetic f$4:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Ljava/util/Map;Landroid/os/Handler;Ljava/util/List;Ljava/lang/Runnable;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$11;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$11;->f$1:Ljava/util/Map;

    iput-object p3, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$11;->f$2:Landroid/os/Handler;

    iput-object p4, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$11;->f$3:Ljava/util/List;

    iput-object p5, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$11;->f$4:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$11;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$11;->f$1:Ljava/util/Map;

    iget-object v2, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$11;->f$2:Landroid/os/Handler;

    iget-object v3, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$11;->f$3:Ljava/util/List;

    iget-object p0, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$11;->f$4:Ljava/lang/Runnable;

    invoke-static {v0, v1, v2, v3, p0}, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper;->lambda$showTargetsDialog$11(Landroid/content/Context;Ljava/util/Map;Landroid/os/Handler;Ljava/util/List;Ljava/lang/Runnable;)V

    return-void
.end method
