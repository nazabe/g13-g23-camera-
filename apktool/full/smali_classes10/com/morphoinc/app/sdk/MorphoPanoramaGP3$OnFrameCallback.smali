.class public interface abstract Lcom/morphoinc/app/sdk/MorphoPanoramaGP3$OnFrameCallback;
.super Ljava/lang/Object;
.source "MorphoPanoramaGP3.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/morphoinc/app/sdk/MorphoPanoramaGP3;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnFrameCallback"
.end annotation


# virtual methods
.method public abstract onDirectionUpdate(I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "direction"
        }
    .end annotation
.end method

.method public abstract onPreviewUpdate(Landroid/graphics/Bitmap;II)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "previewImage",
            "previewImageWidth",
            "previewImageHeight"
        }
    .end annotation
.end method
