.class public Lcom/android/camera/meishecam/EffectRenderCoreWrapper$EffectRenderItem;
.super Ljava/lang/Object;
.source "EffectRenderCoreWrapper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/meishecam/EffectRenderCoreWrapper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "EffectRenderItem"
.end annotation


# instance fields
.field effectPtr:Lcom/meicam/effect/sdk/NvsEffect;

.field markTag:Ljava/lang/String;

.field startTimeStamp:J


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
