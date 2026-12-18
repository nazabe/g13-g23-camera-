.class public interface abstract Lcom/morphoinc/app/sdk/MorphoPanoramaGP3$OnResultCallback;
.super Ljava/lang/Object;
.source "MorphoPanoramaGP3.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/morphoinc/app/sdk/MorphoPanoramaGP3;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnResultCallback"
.end annotation


# virtual methods
.method public abstract onDataAvailable([BLcom/morphoinc/app/sdk/MorphoPanoramaImageFormat$ImageType;II)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "data",
            "imageType",
            "width",
            "height"
        }
    .end annotation
.end method
