.class public final synthetic Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/EditText;

.field public final synthetic f$1:Landroid/widget/CheckBox;

.field public final synthetic f$2:Ljava/util/List;

.field public final synthetic f$3:Ljava/util/List;

.field public final synthetic f$4:Ljava/util/Map;

.field public final synthetic f$5:Landroid/widget/ArrayAdapter;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/EditText;Landroid/widget/CheckBox;Ljava/util/List;Ljava/util/List;Ljava/util/Map;Landroid/widget/ArrayAdapter;)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$6;->f$0:Landroid/widget/EditText;

    iput-object p2, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$6;->f$1:Landroid/widget/CheckBox;

    iput-object p3, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$6;->f$2:Ljava/util/List;

    iput-object p4, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$6;->f$3:Ljava/util/List;

    iput-object p5, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$6;->f$4:Ljava/util/Map;

    iput-object p6, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$6;->f$5:Landroid/widget/ArrayAdapter;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    .line 0
    iget-object v0, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$6;->f$0:Landroid/widget/EditText;

    iget-object v1, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$6;->f$1:Landroid/widget/CheckBox;

    iget-object v2, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$6;->f$2:Ljava/util/List;

    iget-object v3, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$6;->f$3:Ljava/util/List;

    iget-object v4, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$6;->f$4:Ljava/util/Map;

    iget-object v5, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$6;->f$5:Landroid/widget/ArrayAdapter;

    invoke-static/range {v0 .. v5}, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper;->lambda$showTargetsDialog$5(Landroid/widget/EditText;Landroid/widget/CheckBox;Ljava/util/List;Ljava/util/List;Ljava/util/Map;Landroid/widget/ArrayAdapter;)V

    return-void
.end method
