.class public final synthetic Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# instance fields
.field public final synthetic f$0:Landroid/app/AlertDialog;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:Landroid/widget/EditText;

.field public final synthetic f$3:Landroid/widget/EditText;

.field public final synthetic f$4:Landroid/widget/EditText;

.field public final synthetic f$5:Landroid/content/Context;

.field public final synthetic f$6:Landroidx/preference/Preference;


# direct methods
.method public synthetic constructor <init>(Landroid/app/AlertDialog;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/Context;Landroidx/preference/Preference;)V
    .registers 8

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$14;->f$0:Landroid/app/AlertDialog;

    iput-object p2, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$14;->f$1:Landroid/widget/EditText;

    iput-object p3, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$14;->f$2:Landroid/widget/EditText;

    iput-object p4, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$14;->f$3:Landroid/widget/EditText;

    iput-object p5, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$14;->f$4:Landroid/widget/EditText;

    iput-object p6, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$14;->f$5:Landroid/content/Context;

    iput-object p7, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$14;->f$6:Landroidx/preference/Preference;

    return-void
.end method


# virtual methods
.method public final onShow(Landroid/content/DialogInterface;)V
    .registers 10

    .line 0
    iget-object v0, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$14;->f$0:Landroid/app/AlertDialog;

    iget-object v1, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$14;->f$1:Landroid/widget/EditText;

    iget-object v2, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$14;->f$2:Landroid/widget/EditText;

    iget-object v3, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$14;->f$3:Landroid/widget/EditText;

    iget-object v4, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$14;->f$4:Landroid/widget/EditText;

    iget-object v5, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$14;->f$5:Landroid/content/Context;

    iget-object v6, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$14;->f$6:Landroidx/preference/Preference;

    move-object v7, p1

    invoke-static/range {v0 .. v7}, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper;->lambda$showPatchDialog$4(Landroid/app/AlertDialog;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/Context;Landroidx/preference/Preference;Landroid/content/DialogInterface;)V

    return-void
.end method
