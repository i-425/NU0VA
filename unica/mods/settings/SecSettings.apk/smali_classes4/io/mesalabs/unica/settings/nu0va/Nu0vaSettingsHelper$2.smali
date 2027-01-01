.class Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper;->showTargetsDialog(Landroid/content/Context;Landroidx/preference/Preference;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$AppRow;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$active:Ljava/util/Map;


# direct methods
.method constructor <init>(Ljava/util/Map;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$2;->val$active:Ljava/util/Map;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$AppRow;Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$AppRow;)I
    .registers 5

    iget-object v0, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$2;->val$active:Ljava/util/Map;

    iget-object v1, p1, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$AppRow;->pkg:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    iget-object p0, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$2;->val$active:Ljava/util/Map;

    iget-object v1, p2, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$AppRow;->pkg:Ljava/lang/String;

    invoke-interface {p0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-eq v0, p0, :cond_18

    if-eqz v0, :cond_16

    const/4 p0, -0x1

    goto :goto_20

    :cond_16
    const/4 p0, 0x1

    goto :goto_20

    :cond_18
    iget-object p0, p1, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$AppRow;->label:Ljava/lang/String;

    iget-object p1, p2, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$AppRow;->label:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p0

    :goto_20
    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    check-cast p1, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$AppRow;

    check-cast p2, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$AppRow;

    invoke-virtual {p0, p1, p2}, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$2;->compare(Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$AppRow;Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$AppRow;)I

    move-result p0

    return p0
.end method
