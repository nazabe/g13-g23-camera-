.class public final Lorg/tensorflow/lite/support/metadata/schema/ScoreThresholdingOptions;
.super Lcom/google/flatbuffers/Table;
.source "ScoreThresholdingOptions.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/tensorflow/lite/support/metadata/schema/ScoreThresholdingOptions$Vector;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Lcom/google/flatbuffers/Table;-><init>()V

    return-void
.end method

.method public static ValidateVersion()V
    .locals 0

    .line 12
    invoke-static {}, Lcom/google/flatbuffers/Constants;->FLATBUFFERS_1_12_0()V

    return-void
.end method

.method static synthetic access$000(ILjava/nio/ByteBuffer;)I
    .locals 0

    .line 11
    invoke-static {p0, p1}, Lorg/tensorflow/lite/support/metadata/schema/ScoreThresholdingOptions;->__indirect(ILjava/nio/ByteBuffer;)I

    move-result p0

    return p0
.end method

.method public static addGlobalScoreThreshold(Lcom/google/flatbuffers/FlatBufferBuilder;F)V
    .locals 3

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    .line 28
    invoke-virtual {p0, v0, p1, v1, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addFloat(IFD)V

    return-void
.end method

.method public static createScoreThresholdingOptions(Lcom/google/flatbuffers/FlatBufferBuilder;F)I
    .locals 1

    const/4 v0, 0x1

    .line 22
    invoke-virtual {p0, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->startTable(I)V

    .line 23
    invoke-static {p0, p1}, Lorg/tensorflow/lite/support/metadata/schema/ScoreThresholdingOptions;->addGlobalScoreThreshold(Lcom/google/flatbuffers/FlatBufferBuilder;F)V

    .line 24
    invoke-static {p0}, Lorg/tensorflow/lite/support/metadata/schema/ScoreThresholdingOptions;->endScoreThresholdingOptions(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result p0

    return p0
.end method

.method public static endScoreThresholdingOptions(Lcom/google/flatbuffers/FlatBufferBuilder;)I
    .locals 0

    .line 30
    invoke-virtual {p0}, Lcom/google/flatbuffers/FlatBufferBuilder;->endTable()I

    move-result p0

    return p0
.end method

.method public static getRootAsScoreThresholdingOptions(Ljava/nio/ByteBuffer;)Lorg/tensorflow/lite/support/metadata/schema/ScoreThresholdingOptions;
    .locals 1

    .line 13
    new-instance v0, Lorg/tensorflow/lite/support/metadata/schema/ScoreThresholdingOptions;

    invoke-direct {v0}, Lorg/tensorflow/lite/support/metadata/schema/ScoreThresholdingOptions;-><init>()V

    invoke-static {p0, v0}, Lorg/tensorflow/lite/support/metadata/schema/ScoreThresholdingOptions;->getRootAsScoreThresholdingOptions(Ljava/nio/ByteBuffer;Lorg/tensorflow/lite/support/metadata/schema/ScoreThresholdingOptions;)Lorg/tensorflow/lite/support/metadata/schema/ScoreThresholdingOptions;

    move-result-object p0

    return-object p0
.end method

.method public static getRootAsScoreThresholdingOptions(Ljava/nio/ByteBuffer;Lorg/tensorflow/lite/support/metadata/schema/ScoreThresholdingOptions;)Lorg/tensorflow/lite/support/metadata/schema/ScoreThresholdingOptions;
    .locals 2

    .line 14
    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    add-int/2addr v0, v1

    invoke-virtual {p1, v0, p0}, Lorg/tensorflow/lite/support/metadata/schema/ScoreThresholdingOptions;->__assign(ILjava/nio/ByteBuffer;)Lorg/tensorflow/lite/support/metadata/schema/ScoreThresholdingOptions;

    move-result-object p0

    return-object p0
.end method

.method public static startScoreThresholdingOptions(Lcom/google/flatbuffers/FlatBufferBuilder;)V
    .locals 1

    const/4 v0, 0x1

    .line 27
    invoke-virtual {p0, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->startTable(I)V

    return-void
.end method


# virtual methods
.method public __assign(ILjava/nio/ByteBuffer;)Lorg/tensorflow/lite/support/metadata/schema/ScoreThresholdingOptions;
    .locals 0

    .line 16
    invoke-virtual {p0, p1, p2}, Lorg/tensorflow/lite/support/metadata/schema/ScoreThresholdingOptions;->__init(ILjava/nio/ByteBuffer;)V

    return-object p0
.end method

.method public __init(ILjava/nio/ByteBuffer;)V
    .locals 0

    .line 15
    invoke-virtual {p0, p1, p2}, Lorg/tensorflow/lite/support/metadata/schema/ScoreThresholdingOptions;->__reset(ILjava/nio/ByteBuffer;)V

    return-void
.end method

.method public globalScoreThreshold()F
    .locals 2

    const/4 v0, 0x4

    .line 18
    invoke-virtual {p0, v0}, Lorg/tensorflow/lite/support/metadata/schema/ScoreThresholdingOptions;->__offset(I)I

    move-result v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lorg/tensorflow/lite/support/metadata/schema/ScoreThresholdingOptions;->bb:Ljava/nio/ByteBuffer;

    iget p0, p0, Lorg/tensorflow/lite/support/metadata/schema/ScoreThresholdingOptions;->bb_pos:I

    add-int/2addr v0, p0

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->getFloat(I)F

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
