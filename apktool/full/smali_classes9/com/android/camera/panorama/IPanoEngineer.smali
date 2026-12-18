.class public interface abstract Lcom/android/camera/panorama/IPanoEngineer;
.super Ljava/lang/Object;
.source "IPanoEngineer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/panorama/IPanoEngineer$PanoListener;
    }
.end annotation


# static fields
.field public static final NATIVE_CALLBACK_ATTCH:I = 0x2

.field public static final NATIVE_CALLBACK_FAIL:I = 0x0

.field public static final NATIVE_CALLBACK_SH_ATTCH:I = 0x65

.field public static final NATIVE_CALLBACK_SH_SUC:I = 0x64

.field public static final NATIVE_CALLBACK_SUC:I = 0x1


# virtual methods
.method public abstract Init(Landroid/content/Context;)V
.end method

.method public abstract Init(Landroid/content/Context;Lcom/android/camera/panorama/IPanoEngineer$PanoListener;IIIIZ)V
.end method

.method public abstract InitEngineer(III)V
.end method

.method public abstract IsInited()Z
.end method

.method public abstract Process([BI)I
.end method

.method public abstract UnInit()V
.end method

.method public abstract UnitEngineer()V
.end method

.method public abstract getProcessSta()Z
.end method

.method public abstract isProcessing()Z
.end method

.method public abstract onPause()V
.end method

.method public abstract onResume()V
.end method

.method public abstract setCameraId(I)V
.end method

.method public abstract setOnPanoActionCallback(Lcom/android/camera/panorama/IPanoEventCallback;)V
.end method

.method public abstract setPreviewStride([I)V
.end method

.method public abstract stopProcess(I)V
.end method
