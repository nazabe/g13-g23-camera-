.class public interface abstract Lcom/android/camera/CaptureModule$PreviewDataListener;
.super Ljava/lang/Object;
.source "CaptureModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/CaptureModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "PreviewDataListener"
.end annotation


# virtual methods
.method public abstract onImageAvailable(Landroid/media/ImageReader;)V
.end method

.method public abstract onPreviewData([B)V
.end method
