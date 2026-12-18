.class public final Lcom/camera/panorama/NativeObject;
.super Ljava/lang/Object;
.source "NativeObject.java"


# static fields
.field private static mInstance:Lcom/camera/panorama/NativeObject;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    :try_start_0
    const-string v0, "panostitch"

    .line 78
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 84
    invoke-virtual {v0}, Ljava/lang/SecurityException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception v0

    .line 81
    invoke-virtual {v0}, Ljava/lang/UnsatisfiedLinkError;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected static getInstance()Lcom/camera/panorama/NativeObject;
    .locals 1

    .line 9
    sget-object v0, Lcom/camera/panorama/NativeObject;->mInstance:Lcom/camera/panorama/NativeObject;

    if-nez v0, :cond_0

    .line 11
    new-instance v0, Lcom/camera/panorama/NativeObject;

    invoke-direct {v0}, Lcom/camera/panorama/NativeObject;-><init>()V

    sput-object v0, Lcom/camera/panorama/NativeObject;->mInstance:Lcom/camera/panorama/NativeObject;

    .line 13
    :cond_0
    sget-object v0, Lcom/camera/panorama/NativeObject;->mInstance:Lcom/camera/panorama/NativeObject;

    return-object v0
.end method


# virtual methods
.method protected native GetFullImg()Lcom/camera/panorama/YuvObject;
.end method

.method protected native InitStitch(IIII[IIIII)I
.end method

.method protected native SetDirection(I)I
.end method

.method protected native StitchImg([BIIIFFF)Lcom/camera/panorama/YuvObject;
.end method

.method protected native UnInitStitch()I
.end method
