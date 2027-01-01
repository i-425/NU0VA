.class public final synthetic Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public final synthetic f$0:Ljava/util/List;

.field public final synthetic f$1:Ljava/util/Map;

.field public final synthetic f$2:Landroid/widget/ArrayAdapter;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;Ljava/util/Map;Landroid/widget/ArrayAdapter;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$7;->f$0:Ljava/util/List;

    iput-object p2, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$7;->f$1:Ljava/util/Map;

    iput-object p3, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$7;->f$2:Landroid/widget/ArrayAdapter;

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 14

    .line 0
    iget-object v0, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$7;->f$0:Ljava/util/List;

    iget-object v1, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$7;->f$1:Ljava/util/Map;

    iget-object v2, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$7;->f$2:Landroid/widget/ArrayAdapter;

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move-wide v6, p4

    invoke-static/range {v0 .. v7}, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper;->lambda$showTargetsDialog$6(Ljava/util/List;Ljava/util/Map;Landroid/widget/ArrayAdapter;Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method
