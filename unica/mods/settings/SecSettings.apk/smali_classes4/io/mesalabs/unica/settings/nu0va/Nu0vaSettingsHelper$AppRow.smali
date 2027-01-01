.class final Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$AppRow;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "AppRow"
.end annotation


# instance fields
.field final isSystem:Z

.field final label:Ljava/lang/String;

.field final pkg:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$AppRow;->label:Ljava/lang/String;

    iput-object p2, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$AppRow;->pkg:Ljava/lang/String;

    iput-boolean p3, p0, Lio/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper$AppRow;->isSystem:Z

    return-void
.end method
