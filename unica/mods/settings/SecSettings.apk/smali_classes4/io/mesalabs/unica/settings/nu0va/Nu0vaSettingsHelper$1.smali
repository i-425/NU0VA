.class Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$1;
.super Landroid/widget/ArrayAdapter;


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
        "Landroid/widget/ArrayAdapter<",
        "Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$AppRow;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$active:Ljava/util/Map;

.field final synthetic val$visibleRows:Ljava/util/List;


# direct methods
.method constructor <init>(Landroid/content/Context;IILjava/util/List;Ljava/util/List;Ljava/util/Map;)V
    .registers 7

    iput-object p5, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$1;->val$visibleRows:Ljava/util/List;

    iput-object p6, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$1;->val$active:Ljava/util/Map;

    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;IILjava/util/List;)V

    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 8

    invoke-super {p0, p1, p2, p3}, Landroid/widget/ArrayAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    iget-object p3, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$1;->val$visibleRows:Ljava/util/List;

    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$AppRow;

    const p3, 0x1020014

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    const v0, 0x1020015

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object p0, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$1;->val$active:Ljava/util/Map;

    iget-object v1, p1, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$AppRow;->pkg:Ljava/lang/String;

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper;->-$$Nest$smformatModeBadge(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p1, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$AppRow;->label:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "   "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p0, :cond_4c

    const/4 p0, 0x1

    goto :goto_4d

    :cond_4c
    const/4 p0, 0x0

    :goto_4d
    const/4 v1, 0x0

    invoke-virtual {p3, v1, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    iget-object p0, p1, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$AppRow;->pkg:Ljava/lang/String;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, 0x2

    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p0, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    return-object p2
.end method
