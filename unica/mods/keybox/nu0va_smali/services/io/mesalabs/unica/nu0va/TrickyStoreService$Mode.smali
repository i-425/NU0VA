.class public final enum Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;
.super Ljava/lang/Enum;
.source "TrickyStoreService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/mesalabs/unica/nu0va/TrickyStoreService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Mode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

.field public static final enum AUTO:Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

.field public static final enum GENERATE:Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

.field public static final enum LEAF_HACK:Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

.field public static final enum SKIP:Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;


# direct methods
.method private static synthetic $values()[Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;
    .registers 4

    .line 162
    sget-object v0, Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;->AUTO:Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    sget-object v1, Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;->LEAF_HACK:Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    sget-object v2, Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;->GENERATE:Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    sget-object v3, Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;->SKIP:Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    filled-new-array {v0, v1, v2, v3}, [Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 163
    new-instance v0, Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    const-string v1, "AUTO"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;->AUTO:Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    new-instance v0, Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    const-string v1, "LEAF_HACK"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;->LEAF_HACK:Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    new-instance v0, Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    const-string v1, "GENERATE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;->GENERATE:Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    new-instance v0, Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    const-string v1, "SKIP"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;->SKIP:Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    .line 162
    invoke-static {}, Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;->$values()[Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    move-result-object v0

    sput-object v0, Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;->$VALUES:[Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 162
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;
    .registers 2

    .line 162
    const-class v0, Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    return-object p0
.end method

.method public static values()[Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;
    .registers 1

    .line 162
    sget-object v0, Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;->$VALUES:[Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    invoke-virtual {v0}, [Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/mesalabs/unica/nu0va/TrickyStoreService$Mode;

    return-object v0
.end method
