.class Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;
.super Ljava/lang/Object;
.source "VideoRecorderRaw.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FrameData"
.end annotation


# instance fields
.field private _data:[B

.field private _timestamp:J

.field final synthetic this$0:Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;


# direct methods
.method constructor <init>(Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;[BJ)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0
        }
        names = {
            "this$0",
            "data",
            "timestamp"
        }
    .end annotation

    .line 28
    iput-object p1, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;->this$0:Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p2, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;->_data:[B

    .line 30
    iput-wide p3, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;->_timestamp:J

    return-void
.end method

.method static synthetic access$300(Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;)[B
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;->_data:[B

    return-object p0
.end method

.method static synthetic access$302(Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;[B)[B
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;->_data:[B

    return-object p1
.end method

.method static synthetic access$400(Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;)J
    .locals 2

    .line 25
    iget-wide v0, p0, Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$FrameData;->_timestamp:J

    return-wide v0
.end method
