.class public final synthetic Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic f$0:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Runnable;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$8;->f$0:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 3

    .line 0
    iget-object p0, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$8;->f$0:Ljava/lang/Runnable;

    invoke-static {p0, p1, p2}, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper;->lambda$showTargetsDialog$7(Ljava/lang/Runnable;Landroid/widget/CompoundButton;Z)V

    return-void
.end method
