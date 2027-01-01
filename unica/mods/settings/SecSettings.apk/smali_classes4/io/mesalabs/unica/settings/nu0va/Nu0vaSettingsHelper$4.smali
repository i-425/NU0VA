.class public final synthetic Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/EditText;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:Landroid/widget/EditText;

.field public final synthetic f$3:Landroid/widget/EditText;

.field public final synthetic f$4:Landroid/content/Context;

.field public final synthetic f$5:Landroidx/preference/Preference;

.field public final synthetic f$6:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/Context;Landroidx/preference/Preference;Landroid/app/AlertDialog;)V
    .registers 8

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$4;->f$0:Landroid/widget/EditText;

    iput-object p2, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$4;->f$1:Landroid/widget/EditText;

    iput-object p3, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$4;->f$2:Landroid/widget/EditText;

    iput-object p4, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$4;->f$3:Landroid/widget/EditText;

    iput-object p5, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$4;->f$4:Landroid/content/Context;

    iput-object p6, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$4;->f$5:Landroidx/preference/Preference;

    iput-object p7, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$4;->f$6:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 10

    .line 0
    iget-object v0, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$4;->f$0:Landroid/widget/EditText;

    iget-object v1, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$4;->f$1:Landroid/widget/EditText;

    iget-object v2, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$4;->f$2:Landroid/widget/EditText;

    iget-object v3, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$4;->f$3:Landroid/widget/EditText;

    iget-object v4, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$4;->f$4:Landroid/content/Context;

    iget-object v5, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$4;->f$5:Landroidx/preference/Preference;

    iget-object v6, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$4;->f$6:Landroid/app/AlertDialog;

    move-object v7, p1

    invoke-static/range {v0 .. v7}, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper;->lambda$showPatchDialog$3(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/Context;Landroidx/preference/Preference;Landroid/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method
