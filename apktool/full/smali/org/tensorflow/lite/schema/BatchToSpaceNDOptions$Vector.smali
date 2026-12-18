.class public final Lorg/tensorflow/lite/schema/BatchToSpaceNDOptions$Vector;
.super Lcom/google/flatbuffers/BaseVector;
.source "BatchToSpaceNDOptions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/tensorflow/lite/schema/BatchToSpaceNDOptions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Vector"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Lcom/google/flatbuffers/BaseVector;-><init>()V

    return-void
.end method


# virtual methods
.method public __assign(IILjava/nio/ByteBuffer;)Lorg/tensorflow/lite/schema/BatchToSpaceNDOptions$Vector;
    .locals 0

    .line 26
    invoke-virtual {p0, p1, p2, p3}, Lorg/tensorflow/lite/schema/BatchToSpaceNDOptions$Vector;->__reset(IILjava/nio/ByteBuffer;)V

    return-object p0
.end method

.method public get(I)Lorg/tensorflow/lite/schema/BatchToSpaceNDOptions;
    .locals 1

    .line 28
    new-instance v0, Lorg/tensorflow/lite/schema/BatchToSpaceNDOptions;

    invoke-direct {v0}, Lorg/tensorflow/lite/schema/BatchToSpaceNDOptions;-><init>()V

    invoke-virtual {p0, v0, p1}, Lorg/tensorflow/lite/schema/BatchToSpaceNDOptions$Vector;->get(Lorg/tensorflow/lite/schema/BatchToSpaceNDOptions;I)Lorg/tensorflow/lite/schema/BatchToSpaceNDOptions;

    move-result-object p0

    return-object p0
.end method

.method public get(Lorg/tensorflow/lite/schema/BatchToSpaceNDOptions;I)Lorg/tensorflow/lite/schema/BatchToSpaceNDOptions;
    .locals 1

    .line 29
    invoke-virtual {p0, p2}, Lorg/tensorflow/lite/schema/BatchToSpaceNDOptions$Vector;->__element(I)I

    move-result p2

    iget-object v0, p0, Lorg/tensorflow/lite/schema/BatchToSpaceNDOptions$Vector;->bb:Ljava/nio/ByteBuffer;

    invoke-static {p2, v0}, Lorg/tensorflow/lite/schema/BatchToSpaceNDOptions;->access$000(ILjava/nio/ByteBuffer;)I

    move-result p2

    iget-object p0, p0, Lorg/tensorflow/lite/schema/BatchToSpaceNDOptions$Vector;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, p2, p0}, Lorg/tensorflow/lite/schema/BatchToSpaceNDOptions;->__assign(ILjava/nio/ByteBuffer;)Lorg/tensorflow/lite/schema/BatchToSpaceNDOptions;

    move-result-object p0

    return-object p0
.end method
