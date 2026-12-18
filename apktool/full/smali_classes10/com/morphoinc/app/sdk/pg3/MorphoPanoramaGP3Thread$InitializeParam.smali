.class Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$InitializeParam;
.super Ljava/lang/Object;
.source "MorphoPanoramaGP3Thread.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "InitializeParam"
.end annotation


# instance fields
.field public param:Lcom/morphoinc/app/sdk/InitParam;

.field final synthetic this$0:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;


# direct methods
.method private constructor <init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 195
    iput-object p1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$InitializeParam;->this$0:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$1;)V
    .locals 0

    .line 195
    invoke-direct {p0, p1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$InitializeParam;-><init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;)V

    return-void
.end method
