.class public final Lorg/tensorflow/lite/schema/SkipGramOptions;
.super Lcom/google/flatbuffers/Table;
.source "SkipGramOptions.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/tensorflow/lite/schema/SkipGramOptions$Vector;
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
    invoke-static {p0, p1}, Lorg/tensorflow/lite/schema/SkipGramOptions;->__indirect(ILjava/nio/ByteBuffer;)I

    move-result p0

    return p0
.end method

.method public static addIncludeAllNgrams(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2

    const/4 v0, 0x2

    const/4 v1, 0x0

    .line 36
    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addMaxSkipSize(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 35
    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addNgramSize(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 1

    const/4 v0, 0x0

    .line 34
    invoke-virtual {p0, v0, p1, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static createSkipGramOptions(Lcom/google/flatbuffers/FlatBufferBuilder;IIZ)I
    .locals 1

    const/4 v0, 0x3

    .line 26
    invoke-virtual {p0, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->startTable(I)V

    .line 27
    invoke-static {p0, p2}, Lorg/tensorflow/lite/schema/SkipGramOptions;->addMaxSkipSize(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 28
    invoke-static {p0, p1}, Lorg/tensorflow/lite/schema/SkipGramOptions;->addNgramSize(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 29
    invoke-static {p0, p3}, Lorg/tensorflow/lite/schema/SkipGramOptions;->addIncludeAllNgrams(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 30
    invoke-static {p0}, Lorg/tensorflow/lite/schema/SkipGramOptions;->endSkipGramOptions(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result p0

    return p0
.end method

.method public static endSkipGramOptions(Lcom/google/flatbuffers/FlatBufferBuilder;)I
    .locals 0

    .line 38
    invoke-virtual {p0}, Lcom/google/flatbuffers/FlatBufferBuilder;->endTable()I

    move-result p0

    return p0
.end method

.method public static getRootAsSkipGramOptions(Ljava/nio/ByteBuffer;)Lorg/tensorflow/lite/schema/SkipGramOptions;
    .locals 1

    .line 13
    new-instance v0, Lorg/tensorflow/lite/schema/SkipGramOptions;

    invoke-direct {v0}, Lorg/tensorflow/lite/schema/SkipGramOptions;-><init>()V

    invoke-static {p0, v0}, Lorg/tensorflow/lite/schema/SkipGramOptions;->getRootAsSkipGramOptions(Ljava/nio/ByteBuffer;Lorg/tensorflow/lite/schema/SkipGramOptions;)Lorg/tensorflow/lite/schema/SkipGramOptions;

    move-result-object p0

    return-object p0
.end method

.method public static getRootAsSkipGramOptions(Ljava/nio/ByteBuffer;Lorg/tensorflow/lite/schema/SkipGramOptions;)Lorg/tensorflow/lite/schema/SkipGramOptions;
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

    invoke-virtual {p1, v0, p0}, Lorg/tensorflow/lite/schema/SkipGramOptions;->__assign(ILjava/nio/ByteBuffer;)Lorg/tensorflow/lite/schema/SkipGramOptions;

    move-result-object p0

    return-object p0
.end method

.method public static startSkipGramOptions(Lcom/google/flatbuffers/FlatBufferBuilder;)V
    .locals 1

    const/4 v0, 0x3

    .line 33
    invoke-virtual {p0, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->startTable(I)V

    return-void
.end method


# virtual methods
.method public __assign(ILjava/nio/ByteBuffer;)Lorg/tensorflow/lite/schema/SkipGramOptions;
    .locals 0

    .line 16
    invoke-virtual {p0, p1, p2}, Lorg/tensorflow/lite/schema/SkipGramOptions;->__init(ILjava/nio/ByteBuffer;)V

    return-object p0
.end method

.method public __init(ILjava/nio/ByteBuffer;)V
    .locals 0

    .line 15
    invoke-virtual {p0, p1, p2}, Lorg/tensorflow/lite/schema/SkipGramOptions;->__reset(ILjava/nio/ByteBuffer;)V

    return-void
.end method

.method public includeAllNgrams()Z
    .locals 3

    const/16 v0, 0x8

    .line 20
    invoke-virtual {p0, v0}, Lorg/tensorflow/lite/schema/SkipGramOptions;->__offset(I)I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lorg/tensorflow/lite/schema/SkipGramOptions;->bb:Ljava/nio/ByteBuffer;

    iget p0, p0, Lorg/tensorflow/lite/schema/SkipGramOptions;->bb_pos:I

    add-int/2addr v0, p0

    invoke-virtual {v2, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p0

    if-eqz p0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public maxSkipSize()I
    .locals 2

    const/4 v0, 0x6

    .line 19
    invoke-virtual {p0, v0}, Lorg/tensorflow/lite/schema/SkipGramOptions;->__offset(I)I

    move-result v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lorg/tensorflow/lite/schema/SkipGramOptions;->bb:Ljava/nio/ByteBuffer;

    iget p0, p0, Lorg/tensorflow/lite/schema/SkipGramOptions;->bb_pos:I

    add-int/2addr v0, p0

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public ngramSize()I
    .locals 2

    const/4 v0, 0x4

    .line 18
    invoke-virtual {p0, v0}, Lorg/tensorflow/lite/schema/SkipGramOptions;->__offset(I)I

    move-result v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lorg/tensorflow/lite/schema/SkipGramOptions;->bb:Ljava/nio/ByteBuffer;

    iget p0, p0, Lorg/tensorflow/lite/schema/SkipGramOptions;->bb_pos:I

    add-int/2addr v0, p0

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
