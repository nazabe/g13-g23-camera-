.class Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$EncodeRunnable;
.super Ljava/lang/Object;
.source "VideoRecorderRaw.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "EncodeRunnable"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;


# direct methods
.method private constructor <init>(Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 178
    iput-object p1, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$EncodeRunnable;->this$0:Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$1;)V
    .locals 0

    .line 178
    invoke-direct {p0, p1}, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$EncodeRunnable;-><init>(Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 184
    :goto_0
    :try_start_0
    iget-object v0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$EncodeRunnable;->this$0:Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;

    invoke-static {v0}, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;->access$100(Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;)Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;

    move-result-object v0

    iget-object v1, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$EncodeRunnable;->this$0:Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;

    invoke-static {v1}, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;->access$200(Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;)Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;

    move-result-object v1

    if-eq v0, v1, :cond_0

    .line 185
    iget-object v1, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$EncodeRunnable;->this$0:Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;

    invoke-static {v0}, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;->access$300(Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;)[B

    move-result-object v2

    invoke-static {v0}, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;->access$400(Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;)J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;->encodeFrame([BJ)V

    const/4 v1, 0x0

    .line 186
    invoke-static {v0, v1}, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;->access$302(Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;[B)[B
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 189
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 191
    :cond_0
    iget-object p0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$EncodeRunnable;->this$0:Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;

    invoke-static {p0}, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;->access$500(Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;)V

    return-void
.end method
