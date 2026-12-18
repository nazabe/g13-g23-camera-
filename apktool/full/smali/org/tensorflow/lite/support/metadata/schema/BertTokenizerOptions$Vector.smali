.class public final Lorg/tensorflow/lite/support/metadata/schema/BertTokenizerOptions$Vector;
.super Lcom/google/flatbuffers/BaseVector;
.source "BertTokenizerOptions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/tensorflow/lite/support/metadata/schema/BertTokenizerOptions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Vector"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/google/flatbuffers/BaseVector;-><init>()V

    return-void
.end method


# virtual methods
.method public __assign(IILjava/nio/ByteBuffer;)Lorg/tensorflow/lite/support/metadata/schema/BertTokenizerOptions$Vector;
    .locals 0

    .line 41
    invoke-virtual {p0, p1, p2, p3}, Lorg/tensorflow/lite/support/metadata/schema/BertTokenizerOptions$Vector;->__reset(IILjava/nio/ByteBuffer;)V

    return-object p0
.end method

.method public get(I)Lorg/tensorflow/lite/support/metadata/schema/BertTokenizerOptions;
    .locals 1

    .line 43
    new-instance v0, Lorg/tensorflow/lite/support/metadata/schema/BertTokenizerOptions;

    invoke-direct {v0}, Lorg/tensorflow/lite/support/metadata/schema/BertTokenizerOptions;-><init>()V

    invoke-virtual {p0, v0, p1}, Lorg/tensorflow/lite/support/metadata/schema/BertTokenizerOptions$Vector;->get(Lorg/tensorflow/lite/support/metadata/schema/BertTokenizerOptions;I)Lorg/tensorflow/lite/support/metadata/schema/BertTokenizerOptions;

    move-result-object p0

    return-object p0
.end method

.method public get(Lorg/tensorflow/lite/support/metadata/schema/BertTokenizerOptions;I)Lorg/tensorflow/lite/support/metadata/schema/BertTokenizerOptions;
    .locals 1

    .line 44
    invoke-virtual {p0, p2}, Lorg/tensorflow/lite/support/metadata/schema/BertTokenizerOptions$Vector;->__element(I)I

    move-result p2

    iget-object v0, p0, Lorg/tensorflow/lite/support/metadata/schema/BertTokenizerOptions$Vector;->bb:Ljava/nio/ByteBuffer;

    invoke-static {p2, v0}, Lorg/tensorflow/lite/support/metadata/schema/BertTokenizerOptions;->access$000(ILjava/nio/ByteBuffer;)I

    move-result p2

    iget-object p0, p0, Lorg/tensorflow/lite/support/metadata/schema/BertTokenizerOptions$Vector;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, p2, p0}, Lorg/tensorflow/lite/support/metadata/schema/BertTokenizerOptions;->__assign(ILjava/nio/ByteBuffer;)Lorg/tensorflow/lite/support/metadata/schema/BertTokenizerOptions;

    move-result-object p0

    return-object p0
.end method
