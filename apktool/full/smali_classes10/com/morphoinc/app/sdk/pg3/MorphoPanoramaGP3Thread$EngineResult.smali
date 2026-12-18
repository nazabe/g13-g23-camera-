.class Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$EngineResult;
.super Ljava/lang/Object;
.source "MorphoPanoramaGP3Thread.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "EngineResult"
.end annotation


# instance fields
.field result:I

.field final synthetic this$0:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;


# direct methods
.method constructor <init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            "this$0",
            "aResult"
        }
    .end annotation

    .line 47
    iput-object p1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$EngineResult;->this$0:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput p2, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$EngineResult;->result:I

    return-void
.end method
