.class public abstract Lcom/morphoinc/app/panoramagp31/AttachRunnable;
.super Ljava/lang/Object;
.source "AttachRunnable.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private isNativeBuffer:Z

.field private srcImage:Lcom/morphoinc/app/sdk/CaptureImage;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 16
    iput-boolean v0, p0, Lcom/morphoinc/app/panoramagp31/AttachRunnable;->isNativeBuffer:Z

    return-void
.end method


# virtual methods
.method public closeSrc()V
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/morphoinc/app/panoramagp31/AttachRunnable;->srcImage:Lcom/morphoinc/app/sdk/CaptureImage;

    invoke-virtual {p0}, Lcom/morphoinc/app/sdk/CaptureImage;->close()V

    return-void
.end method

.method public setImage(Lcom/morphoinc/app/sdk/CaptureImage;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/morphoinc/app/panoramagp31/AttachRunnable;->srcImage:Lcom/morphoinc/app/sdk/CaptureImage;

    return-void
.end method
