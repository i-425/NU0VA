.class public final synthetic Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Landroidx/preference/Preference;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Landroidx/preference/Preference;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$5;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$5;->f$1:Landroidx/preference/Preference;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 4

    .line 0
    iget-object v0, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$5;->f$0:Landroid/content/Context;

    iget-object p0, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$5;->f$1:Landroidx/preference/Preference;

    invoke-static {v0, p0, p1, p2}, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper;->lambda$showPifDialog$0(Landroid/content/Context;Landroidx/preference/Preference;Landroid/widget/CompoundButton;Z)V

    return-void
.end method
