.class public interface abstract Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw$RawRenderListener;
.super Ljava/lang/Object;
.source "VideoRecorderRaw.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/morphoinc/utils/VideoRec/VideoRecorderRaw;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "RawRenderListener"
.end annotation


# virtual methods
.method public abstract onDraw(Ljava/nio/ByteBuffer;Lcom/morphoinc/app/sdk/CaptureImage;)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "buffer",
            "srcImage"
        }
    .end annotation
.end method
