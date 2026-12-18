.class public Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;
.super Ljava/lang/Thread;
.source "MorphoPanoramaGP3Thread.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetMotionDetectionModeParam;,
        Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetAspectRatioGainParam;,
        Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetProjectionModeParam;,
        Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$PreparePanorama360Param;,
        Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SavePanorama360Param;,
        Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetDistortionCorrectionParamParam;,
        Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetNoiseReductionParamParam;,
        Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetSensorUseModeParam;,
        Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetRotationRatioParam;,
        Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetAovGainParam;,
        Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetUnsharpStrengthParam;,
        Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetRotationVectorParam;,
        Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetGyroscopeDataParam;,
        Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetDrawThresholdParam;,
        Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetZrotationCoeffParam;,
        Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetSeamsearchRatioParam;,
        Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetUseLuminanceCorrectionParam;,
        Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetUseDeformParam;,
        Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetInitialRotationByGravityParam;,
        Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetCalcseamPixnumParam;,
        Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetShrinkRatioParam;,
        Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$GetClippingRectParam;,
        Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetPreviewImageParam;,
        Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$UpdatePreviewImageParam;,
        Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$FinishParam;,
        Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$EndParam;,
        Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$AttachParam;,
        Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$StartParam;,
        Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$InitializeParam;,
        Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$EngineResult;,
        Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;
    }
.end annotation


# instance fields
.field private mApiQueue:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;",
            ">;"
        }
    .end annotation
.end field

.field private mAttachParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$AttachParam;

.field private mEndParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$EndParam;

.field private mFinishParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$FinishParam;

.field private mGetClippingRectParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$GetClippingRectParam;

.field private mInitializeParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$InitializeParam;

.field private mMorphoPanoramaGP:Lcom/morphoinc/core/MorphoPanoramaGP3;

.field private mPreparePanorama360Param:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$PreparePanorama360Param;

.field private mResultQueue:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$EngineResult;",
            ">;"
        }
    .end annotation
.end field

.field private mSavePanorama360Param:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SavePanorama360Param;

.field private mSetAovGainParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetAovGainParam;

.field private mSetAspectRatioGainParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetAspectRatioGainParam;

.field private mSetCalcseamPixnumParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetCalcseamPixnumParam;

.field private mSetDistortionCorrectionParamParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetDistortionCorrectionParamParam;

.field private mSetDrawThresholdParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetDrawThresholdParam;

.field private mSetGyroscopeDataParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetGyroscopeDataParam;

.field private mSetInitialRotationByGravityParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetInitialRotationByGravityParam;

.field private mSetMotionDetectionModeParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetMotionDetectionModeParam;

.field private mSetNoiseReductionParamParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetNoiseReductionParamParam;

.field private mSetPreviewImageParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetPreviewImageParam;

.field private mSetProjectionModeParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetProjectionModeParam;

.field private mSetRotationRatioParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetRotationRatioParam;

.field private mSetRotationVectorParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetRotationVectorParam;

.field private mSetSeamsearchRatioParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetSeamsearchRatioParam;

.field private mSetSensorUseModeParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetSensorUseModeParam;

.field private mSetShrinkRatioParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetShrinkRatioParam;

.field private mSetUnsharpStrengthParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetUnsharpStrengthParam;

.field private mSetUseDeformParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetUseDeformParam;

.field private mSetUseLuminanceCorrectionParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetUseLuminanceCorrectionParam;

.field private mSetZrotationCoeffParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetZrotationCoeffParam;

.field private mStartParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$StartParam;

.field private mUpdatePreviewImageParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$UpdatePreviewImageParam;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 54
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 52
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mApiQueue:Ljava/util/concurrent/BlockingQueue;

    .line 53
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0, v1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mResultQueue:Ljava/util/concurrent/BlockingQueue;

    .line 198
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$InitializeParam;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$InitializeParam;-><init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$1;)V

    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mInitializeParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$InitializeParam;

    .line 209
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$StartParam;

    invoke-direct {v0, p0, v1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$StartParam;-><init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$1;)V

    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mStartParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$StartParam;

    .line 233
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$AttachParam;

    invoke-direct {v0, p0, v1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$AttachParam;-><init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$1;)V

    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mAttachParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$AttachParam;

    .line 268
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$EndParam;

    invoke-direct {v0, p0, v1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$EndParam;-><init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$1;)V

    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mEndParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$EndParam;

    .line 281
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$FinishParam;

    invoke-direct {v0, p0, v1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$FinishParam;-><init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$1;)V

    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mFinishParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$FinishParam;

    .line 427
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$UpdatePreviewImageParam;

    invoke-direct {v0, p0, v1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$UpdatePreviewImageParam;-><init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$1;)V

    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mUpdatePreviewImageParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$UpdatePreviewImageParam;

    .line 435
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetPreviewImageParam;

    invoke-direct {v0, p0, v1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetPreviewImageParam;-><init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$1;)V

    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSetPreviewImageParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetPreviewImageParam;

    .line 447
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$GetClippingRectParam;

    invoke-direct {v0, p0, v1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$GetClippingRectParam;-><init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$1;)V

    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mGetClippingRectParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$GetClippingRectParam;

    .line 452
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetShrinkRatioParam;

    invoke-direct {v0, p0, v1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetShrinkRatioParam;-><init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$1;)V

    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSetShrinkRatioParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetShrinkRatioParam;

    .line 458
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetCalcseamPixnumParam;

    invoke-direct {v0, p0, v1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetCalcseamPixnumParam;-><init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$1;)V

    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSetCalcseamPixnumParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetCalcseamPixnumParam;

    .line 470
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetInitialRotationByGravityParam;

    invoke-direct {v0, p0, v1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetInitialRotationByGravityParam;-><init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$1;)V

    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSetInitialRotationByGravityParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetInitialRotationByGravityParam;

    .line 482
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetUseDeformParam;

    invoke-direct {v0, p0, v1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetUseDeformParam;-><init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$1;)V

    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSetUseDeformParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetUseDeformParam;

    .line 492
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetUseLuminanceCorrectionParam;

    invoke-direct {v0, p0, v1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetUseLuminanceCorrectionParam;-><init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$1;)V

    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSetUseLuminanceCorrectionParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetUseLuminanceCorrectionParam;

    .line 502
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetSeamsearchRatioParam;

    invoke-direct {v0, p0, v1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetSeamsearchRatioParam;-><init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$1;)V

    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSetSeamsearchRatioParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetSeamsearchRatioParam;

    .line 512
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetZrotationCoeffParam;

    invoke-direct {v0, p0, v1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetZrotationCoeffParam;-><init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$1;)V

    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSetZrotationCoeffParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetZrotationCoeffParam;

    .line 517
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetDrawThresholdParam;

    invoke-direct {v0, p0, v1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetDrawThresholdParam;-><init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$1;)V

    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSetDrawThresholdParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetDrawThresholdParam;

    .line 523
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetGyroscopeDataParam;

    invoke-direct {v0, p0, v1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetGyroscopeDataParam;-><init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$1;)V

    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSetGyroscopeDataParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetGyroscopeDataParam;

    .line 533
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetRotationVectorParam;

    invoke-direct {v0, p0, v1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetRotationVectorParam;-><init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$1;)V

    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSetRotationVectorParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetRotationVectorParam;

    .line 543
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetUnsharpStrengthParam;

    invoke-direct {v0, p0, v1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetUnsharpStrengthParam;-><init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$1;)V

    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSetUnsharpStrengthParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetUnsharpStrengthParam;

    .line 548
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetAovGainParam;

    invoke-direct {v0, p0, v1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetAovGainParam;-><init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$1;)V

    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSetAovGainParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetAovGainParam;

    .line 553
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetRotationRatioParam;

    invoke-direct {v0, p0, v1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetRotationRatioParam;-><init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$1;)V

    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSetRotationRatioParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetRotationRatioParam;

    .line 558
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetSensorUseModeParam;

    invoke-direct {v0, p0, v1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetSensorUseModeParam;-><init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$1;)V

    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSetSensorUseModeParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetSensorUseModeParam;

    .line 563
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetNoiseReductionParamParam;

    invoke-direct {v0, p0, v1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetNoiseReductionParamParam;-><init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$1;)V

    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSetNoiseReductionParamParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetNoiseReductionParamParam;

    .line 571
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetDistortionCorrectionParamParam;

    invoke-direct {v0, p0, v1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetDistortionCorrectionParamParam;-><init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$1;)V

    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSetDistortionCorrectionParamParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetDistortionCorrectionParamParam;

    .line 585
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SavePanorama360Param;

    invoke-direct {v0, p0, v1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SavePanorama360Param;-><init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$1;)V

    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSavePanorama360Param:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SavePanorama360Param;

    .line 619
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$PreparePanorama360Param;

    invoke-direct {v0, p0, v1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$PreparePanorama360Param;-><init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$1;)V

    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mPreparePanorama360Param:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$PreparePanorama360Param;

    .line 634
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetProjectionModeParam;

    invoke-direct {v0, p0, v1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetProjectionModeParam;-><init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$1;)V

    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSetProjectionModeParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetProjectionModeParam;

    .line 644
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetAspectRatioGainParam;

    invoke-direct {v0, p0, v1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetAspectRatioGainParam;-><init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$1;)V

    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSetAspectRatioGainParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetAspectRatioGainParam;

    .line 654
    new-instance v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetMotionDetectionModeParam;

    invoke-direct {v0, p0, v1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetMotionDetectionModeParam;-><init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$1;)V

    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSetMotionDetectionModeParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetMotionDetectionModeParam;

    .line 56
    new-instance v0, Lcom/morphoinc/core/MorphoPanoramaGP3;

    invoke-direct {v0}, Lcom/morphoinc/core/MorphoPanoramaGP3;-><init>()V

    iput-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mMorphoPanoramaGP:Lcom/morphoinc/core/MorphoPanoramaGP3;

    return-void
.end method

.method public static convertSensorDataFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "dirPath",
            "filename",
            "instance"
        }
    .end annotation

    .line 417
    invoke-static {p0, p1, p2}, Lcom/morphoinc/core/MorphoPanoramaGP3;->convertSensorDataFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public static getFD(Ljava/io/FileDescriptor;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "fd"
        }
    .end annotation

    .line 361
    invoke-static {p0}, Lcom/morphoinc/core/MorphoPanoramaGP3;->getFD(Ljava/io/FileDescriptor;)I

    move-result p0

    return p0
.end method

.method private process(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "api"
        }
    .end annotation

    .line 174
    iget-object p0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mApiQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {p0, p1}, Ljava/util/concurrent/BlockingQueue;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private processAndWait(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "api"
        }
    .end annotation

    .line 178
    invoke-direct {p0, p1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->process(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;)V

    .line 179
    invoke-direct {p0}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->waitProcessing()I

    move-result p0

    return p0
.end method

.method public static renderByteArrayForEncoder([BLcom/morphoinc/app/sdk/CaptureImage;)I
    .locals 0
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

    .line 373
    invoke-static {p0, p1}, Lcom/morphoinc/core/MorphoPanoramaGP3;->renderByteArrayForEncoder([BLcom/morphoinc/app/sdk/CaptureImage;)I

    move-result p0

    return p0
.end method

.method public static renderByteBuffer(Ljava/nio/ByteBuffer;Lcom/morphoinc/app/sdk/CaptureImage;)I
    .locals 0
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

    .line 369
    invoke-static {p0, p1}, Lcom/morphoinc/core/MorphoPanoramaGP3;->renderByteBuffer(Ljava/nio/ByteBuffer;Lcom/morphoinc/app/sdk/CaptureImage;)I

    move-result p0

    return p0
.end method

.method public static saveNotPanorama(Lcom/morphoinc/app/sdk/CaptureImage;Ljava/io/FileDescriptor;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "captureImage",
            "fd"
        }
    .end annotation

    .line 409
    invoke-static {p0, p1}, Lcom/morphoinc/core/MorphoPanoramaGP3;->saveNotPanorama(Lcom/morphoinc/app/sdk/CaptureImage;Ljava/io/FileDescriptor;)I

    move-result p0

    return p0
.end method

.method public static saveNotPanorama(Lcom/morphoinc/app/sdk/CaptureImage;Ljava/lang/String;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "captureImage",
            "path"
        }
    .end annotation

    .line 413
    invoke-static {p0, p1}, Lcom/morphoinc/core/MorphoPanoramaGP3;->saveNotPanorama(Lcom/morphoinc/app/sdk/CaptureImage;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private waitProcessing()I
    .locals 0

    .line 185
    :try_start_0
    iget-object p0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mResultQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {p0}, Ljava/util/concurrent/BlockingQueue;->take()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$EngineResult;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 190
    iget p0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$EngineResult;->result:I

    return p0

    :catch_0
    move-exception p0

    .line 187
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p0, -0x1

    return p0
.end method

.method public static yuv2Bitmap8888([BIILandroid/graphics/Bitmap;I)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "data",
            "src_width",
            "src_height",
            "dst",
            "rotate"
        }
    .end annotation

    .line 377
    invoke-static {p0, p1, p2, p3, p4}, Lcom/morphoinc/core/MorphoPanoramaGP3;->yuv2Bitmap8888([BIILandroid/graphics/Bitmap;I)I

    move-result p0

    return p0
.end method

.method public static yvu2Bitmap8888([BIILandroid/graphics/Bitmap;I)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "data",
            "src_width",
            "src_height",
            "dst",
            "rotate"
        }
    .end annotation

    .line 385
    invoke-static {p0, p1, p2, p3, p4}, Lcom/morphoinc/core/MorphoPanoramaGP3;->yvu2Bitmap8888([BIILandroid/graphics/Bitmap;I)I

    move-result p0

    return p0
.end method


# virtual methods
.method public attach(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIIIILcom/morphoinc/core/SensorInfoManager;[DLandroid/content/Context;Ljava/lang/Object;[I)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "yBuffer",
            "uBuffer",
            "vBuffer",
            "yRowStride",
            "uRowStride",
            "vRowStride",
            "yPixelStride",
            "uPixelStride",
            "vPixelStride",
            "sensorInfoManager",
            "cur_center",
            "context",
            "instance",
            "attach_status"
        }
    .end annotation

    .line 245
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mAttachParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$AttachParam;

    iput-object p1, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$AttachParam;->yBuffer:Ljava/nio/ByteBuffer;

    .line 246
    iput-object p2, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$AttachParam;->uBuffer:Ljava/nio/ByteBuffer;

    .line 247
    iput-object p3, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$AttachParam;->vBuffer:Ljava/nio/ByteBuffer;

    .line 248
    iput p4, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$AttachParam;->yRowStride:I

    .line 249
    iput p5, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$AttachParam;->uRowStride:I

    .line 250
    iput p6, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$AttachParam;->vRowStride:I

    .line 251
    iput p7, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$AttachParam;->yPixelStride:I

    .line 252
    iput p8, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$AttachParam;->uPixelStride:I

    .line 253
    iput p9, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$AttachParam;->vPixelStride:I

    .line 254
    iput-object p10, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$AttachParam;->sensorInfoManager:Lcom/morphoinc/core/SensorInfoManager;

    .line 255
    iput-object p11, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$AttachParam;->cur_center:[D

    .line 256
    iput-object p12, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$AttachParam;->context:Landroid/content/Context;

    .line 257
    iput-object p13, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$AttachParam;->instance:Ljava/lang/Object;

    .line 258
    iput-object p14, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$AttachParam;->attach_status:[I

    .line 259
    sget-object p1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->Attach:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    invoke-direct {p0, p1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->processAndWait(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;)I

    move-result p0

    return p0
.end method

.method public createNativeOutputInfo()I
    .locals 0

    .line 389
    iget-object p0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mMorphoPanoramaGP:Lcom/morphoinc/core/MorphoPanoramaGP3;

    invoke-virtual {p0}, Lcom/morphoinc/core/MorphoPanoramaGP3;->createNativeOutputInfo()I

    move-result p0

    return p0
.end method

.method public createOutputImage(Landroid/graphics/Rect;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rect"
        }
    .end annotation

    .line 397
    iget-object p0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mMorphoPanoramaGP:Lcom/morphoinc/core/MorphoPanoramaGP3;

    invoke-virtual {p0, p1}, Lcom/morphoinc/core/MorphoPanoramaGP3;->createOutputImage(Landroid/graphics/Rect;)I

    move-result p0

    return p0
.end method

.method public deleteNativeOutputInfo()I
    .locals 0

    .line 393
    iget-object p0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mMorphoPanoramaGP:Lcom/morphoinc/core/MorphoPanoramaGP3;

    invoke-virtual {p0}, Lcom/morphoinc/core/MorphoPanoramaGP3;->deleteNativeOutputInfo()I

    move-result p0

    return p0
.end method

.method public deleteObject()I
    .locals 0

    .line 289
    iget-object p0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mMorphoPanoramaGP:Lcom/morphoinc/core/MorphoPanoramaGP3;

    invoke-virtual {p0}, Lcom/morphoinc/core/MorphoPanoramaGP3;->deleteObject()I

    move-result p0

    return p0
.end method

.method public disableSaveInputImages()V
    .locals 0

    .line 0
    return-void
.end method

.method public enableSaveInputImages(Ljava/lang/String;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "path",
            "raw"
        }
    .end annotation

    .line 0
    return-void
.end method

.method public enableSaveInputImages(Ljava/lang/String;ZI)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "path",
            "raw",
            "num"
        }
    .end annotation

    .line 0
    return-void
.end method

.method public end([IIDLjava/lang/Object;)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "rect",
            "mode",
            "hw_degree",
            "instance"
        }
    .end annotation

    .line 271
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mEndParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$EndParam;

    iput p2, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$EndParam;->mode:I

    .line 272
    iput-wide p3, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$EndParam;->hw_degree:D

    .line 273
    iput-object p5, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$EndParam;->instance:Ljava/lang/Object;

    .line 274
    iput-object p1, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$EndParam;->rect:[I

    .line 275
    sget-object p1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->End:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    invoke-direct {p0, p1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->processAndWait(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;)I

    move-result p0

    return p0
.end method

.method public finish(Z)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "delete"
        }
    .end annotation

    .line 284
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mFinishParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$FinishParam;

    iput-boolean p1, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$FinishParam;->delete:Z

    .line 285
    sget-object p1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->Finish:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    invoke-direct {p0, p1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->processAndWait(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;)I

    move-result p0

    return p0
.end method

.method public getAttachAve()F
    .locals 0

    .line 0
    const/high16 p0, -0x40800000    # -1.0f

    return p0
.end method

.method public getAttachCount()J
    .locals 2

    .line 317
    iget-object p0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mMorphoPanoramaGP:Lcom/morphoinc/core/MorphoPanoramaGP3;

    invoke-virtual {p0}, Lcom/morphoinc/core/MorphoPanoramaGP3;->getAttachCount()J

    move-result-wide v0

    return-wide v0
.end method

.method public getAttachFps()F
    .locals 0

    .line 0
    const/high16 p0, -0x40800000    # -1.0f

    return p0
.end method

.method public getAttachStandardDeviation()F
    .locals 0

    .line 0
    const/high16 p0, -0x40800000    # -1.0f

    return p0
.end method

.method public getDirection()I
    .locals 0

    .line 341
    iget-object p0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mMorphoPanoramaGP:Lcom/morphoinc/core/MorphoPanoramaGP3;

    invoke-virtual {p0}, Lcom/morphoinc/core/MorphoPanoramaGP3;->getDirection()I

    move-result p0

    return p0
.end method

.method public getEndStatus()I
    .locals 0

    .line 0
    const/4 p0, -0x1

    return p0
.end method

.method public getGain(Landroid/media/Image;)D
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "image"
        }
    .end annotation

    .line 337
    iget-object p0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mMorphoPanoramaGP:Lcom/morphoinc/core/MorphoPanoramaGP3;

    invoke-virtual {p0, p1}, Lcom/morphoinc/core/MorphoPanoramaGP3;->getGain(Landroid/media/Image;)D

    move-result-wide p0

    return-wide p0
.end method

.method public getImage([BLandroid/graphics/Rect;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "output_image",
            "rect"
        }
    .end annotation

    .line 305
    iget-object p0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mMorphoPanoramaGP:Lcom/morphoinc/core/MorphoPanoramaGP3;

    invoke-virtual {p0, p1, p2}, Lcom/morphoinc/core/MorphoPanoramaGP3;->getImage([BLandroid/graphics/Rect;)I

    move-result p0

    return p0
.end method

.method public getInputFolderPath()Ljava/lang/String;
    .locals 0

    .line 0
    const-string p0, ""

    return-object p0
.end method

.method public getInputImageFormat()Ljava/lang/String;
    .locals 0

    .line 309
    iget-object p0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mMorphoPanoramaGP:Lcom/morphoinc/core/MorphoPanoramaGP3;

    invoke-virtual {p0}, Lcom/morphoinc/core/MorphoPanoramaGP3;->getInputImageFormat()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getLastGravity()Lcom/morphoinc/core/MorphoPanoramaGP3$GravityParam;
    .locals 0

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getOutputImage([BLandroid/graphics/Rect;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "output_image",
            "rect"
        }
    .end annotation

    .line 353
    iget-object p0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mMorphoPanoramaGP:Lcom/morphoinc/core/MorphoPanoramaGP3;

    invoke-virtual {p0, p1, p2}, Lcom/morphoinc/core/MorphoPanoramaGP3;->getOutputImage([BLandroid/graphics/Rect;)I

    move-result p0

    return p0
.end method

.method public getOutputImageSize([I)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "size"
        }
    .end annotation

    .line 349
    iget-object p0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mMorphoPanoramaGP:Lcom/morphoinc/core/MorphoPanoramaGP3;

    invoke-virtual {p0, p1}, Lcom/morphoinc/core/MorphoPanoramaGP3;->getOutputImageSize([I)I

    move-result p0

    return p0
.end method

.method public getRotatedSmallImage([BLandroid/graphics/Rect;II)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "output_image",
            "rect",
            "shrink_ratio",
            "angle"
        }
    .end annotation

    .line 0
    const/4 p0, -0x1

    return p0
.end method

.method public getVersion()Ljava/lang/String;
    .locals 0

    .line 236
    iget-object p0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mMorphoPanoramaGP:Lcom/morphoinc/core/MorphoPanoramaGP3;

    invoke-virtual {p0}, Lcom/morphoinc/core/MorphoPanoramaGP3;->getVersion()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public initialize(Lcom/morphoinc/app/sdk/InitParam;)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "param"
        }
    .end annotation

    .line 201
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mInitializeParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$InitializeParam;

    iput-object p1, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$InitializeParam;->param:Lcom/morphoinc/app/sdk/InitParam;

    .line 202
    sget-object p1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->Initialize:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    invoke-direct {p0, p1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->processAndWait(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;)I

    move-result p0

    return p0
.end method

.method public preparePanorama360(IILjava/lang/String;Ljava/lang/String;ZLcom/morphoinc/core/MorphoPanoramaGP3$GalleryInfoData;)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "width",
            "height",
            "first_date",
            "last_date",
            "addMargin",
            "galleryInfoData"
        }
    .end annotation

    .line 622
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mPreparePanorama360Param:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$PreparePanorama360Param;

    iput p1, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$PreparePanorama360Param;->width:I

    .line 623
    iput p2, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$PreparePanorama360Param;->height:I

    .line 624
    iput-object p3, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$PreparePanorama360Param;->first_date:Ljava/lang/String;

    .line 625
    iput-object p4, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$PreparePanorama360Param;->last_date:Ljava/lang/String;

    .line 626
    iput-boolean p5, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$PreparePanorama360Param;->addMargin:Z

    .line 627
    iput-object p6, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$PreparePanorama360Param;->galleryInfoData:Lcom/morphoinc/core/MorphoPanoramaGP3$GalleryInfoData;

    .line 628
    sget-object p1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->PreparePanorama360:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    invoke-direct {p0, p1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->processAndWait(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;)I

    move-result p0

    return p0
.end method

.method public run()V
    .locals 14

    .line 74
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mApiQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 78
    sget-object v1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$1;->$SwitchMap$com$morphoinc$app$sdk$pg3$MorphoPanoramaGP3Thread$Api:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/16 v2, 0x9

    if-eq v1, v2, :cond_4

    const/16 v2, 0x14

    if-eq v1, v2, :cond_3

    const/16 v2, 0xd

    if-eq v1, v2, :cond_2

    const/16 v2, 0xe

    if-eq v1, v2, :cond_1

    packed-switch v1, :pswitch_data_0

    const/4 v1, 0x0

    goto/16 :goto_0

    .line 99
    :pswitch_0
    iget-object v1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mMorphoPanoramaGP:Lcom/morphoinc/core/MorphoPanoramaGP3;

    iget-object v2, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSetPreviewImageParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetPreviewImageParam;

    iget v3, v2, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetPreviewImageParam;->width:I

    iget v4, v2, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetPreviewImageParam;->height:I

    iget-object v2, v2, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetPreviewImageParam;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1, v3, v4, v2}, Lcom/morphoinc/core/MorphoPanoramaGP3;->setPreviewImageSize(IILandroid/graphics/Bitmap;)I

    move-result v1

    goto/16 :goto_0

    .line 96
    :pswitch_1
    iget-object v1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mMorphoPanoramaGP:Lcom/morphoinc/core/MorphoPanoramaGP3;

    iget-object v2, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mEndParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$EndParam;

    iget-object v3, v2, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$EndParam;->rect:[I

    iget v4, v2, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$EndParam;->mode:I

    iget-wide v5, v2, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$EndParam;->hw_degree:D

    invoke-virtual {v1, v3, v4, v5, v6}, Lcom/morphoinc/core/MorphoPanoramaGP3;->end([IID)I

    move-result v1

    goto :goto_0

    .line 91
    :pswitch_2
    iget-object v2, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mMorphoPanoramaGP:Lcom/morphoinc/core/MorphoPanoramaGP3;

    iget-object v1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mAttachParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$AttachParam;

    iget-object v3, v1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$AttachParam;->yBuffer:Ljava/nio/ByteBuffer;

    iget-object v4, v1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$AttachParam;->uBuffer:Ljava/nio/ByteBuffer;

    iget-object v5, v1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$AttachParam;->vBuffer:Ljava/nio/ByteBuffer;

    iget v6, v1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$AttachParam;->yRowStride:I

    iget v7, v1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$AttachParam;->uRowStride:I

    iget v8, v1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$AttachParam;->vRowStride:I

    iget v9, v1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$AttachParam;->yPixelStride:I

    iget v10, v1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$AttachParam;->uPixelStride:I

    iget v11, v1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$AttachParam;->vPixelStride:I

    iget-object v12, v1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$AttachParam;->cur_center:[D

    iget-object v13, v1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$AttachParam;->attach_status:[I

    invoke-virtual/range {v2 .. v13}, Lcom/morphoinc/core/MorphoPanoramaGP3;->attach(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIIII[D[I)I

    move-result v1

    goto :goto_0

    .line 88
    :pswitch_3
    iget-object v1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mMorphoPanoramaGP:Lcom/morphoinc/core/MorphoPanoramaGP3;

    iget-object v2, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mStartParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$StartParam;

    iget v3, v2, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$StartParam;->width:I

    iget v2, v2, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$StartParam;->height:I

    invoke-virtual {v1, v3, v2}, Lcom/morphoinc/core/MorphoPanoramaGP3;->start(II)I

    move-result v1

    goto :goto_0

    .line 85
    :pswitch_4
    iget-object v1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mMorphoPanoramaGP:Lcom/morphoinc/core/MorphoPanoramaGP3;

    invoke-virtual {v1}, Lcom/morphoinc/core/MorphoPanoramaGP3;->finish()I

    move-result v1

    goto :goto_0

    .line 82
    :pswitch_5
    iget-object v1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mMorphoPanoramaGP:Lcom/morphoinc/core/MorphoPanoramaGP3;

    iget-object v2, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mInitializeParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$InitializeParam;

    iget-object v2, v2, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$InitializeParam;->param:Lcom/morphoinc/app/sdk/InitParam;

    invoke-virtual {v1, v2}, Lcom/morphoinc/core/MorphoPanoramaGP3;->initialize(Lcom/morphoinc/app/sdk/InitParam;)I

    move-result v1

    goto :goto_0

    .line 120
    :cond_1
    iget-object v1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mMorphoPanoramaGP:Lcom/morphoinc/core/MorphoPanoramaGP3;

    iget-object v2, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSetRotationVectorParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetRotationVectorParam;

    iget-object v2, v2, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetRotationVectorParam;->val:[D

    invoke-virtual {v1, v2}, Lcom/morphoinc/core/MorphoPanoramaGP3;->setRotationVector([D)I

    move-result v1

    goto :goto_0

    .line 117
    :cond_2
    iget-object v1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mMorphoPanoramaGP:Lcom/morphoinc/core/MorphoPanoramaGP3;

    iget-object v2, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSetGyroscopeDataParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetGyroscopeDataParam;

    iget-object v2, v2, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetGyroscopeDataParam;->sensor_data:[Lcom/morphoinc/core/MorphoSensorFusion$SensorData;

    invoke-virtual {v1, v2}, Lcom/morphoinc/core/MorphoPanoramaGP3;->setGyroscopeData([Lcom/morphoinc/core/MorphoSensorFusion$SensorData;)I

    move-result v1

    goto :goto_0

    .line 160
    :cond_3
    iget-object v1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mMorphoPanoramaGP:Lcom/morphoinc/core/MorphoPanoramaGP3;

    iget-object v2, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mInitializeParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$InitializeParam;

    iget-object v2, v2, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$InitializeParam;->param:Lcom/morphoinc/app/sdk/InitParam;

    invoke-virtual {v1, v2}, Lcom/morphoinc/core/MorphoPanoramaGP3;->setRunParams(Lcom/morphoinc/app/sdk/InitParam;)I

    move-result v1

    goto :goto_0

    .line 105
    :cond_4
    iget-object v2, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mMorphoPanoramaGP:Lcom/morphoinc/core/MorphoPanoramaGP3;

    iget-object v1, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSetInitialRotationByGravityParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetInitialRotationByGravityParam;

    iget-wide v3, v1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetInitialRotationByGravityParam;->x:D

    iget-wide v5, v1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetInitialRotationByGravityParam;->y:D

    iget-wide v7, v1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetInitialRotationByGravityParam;->z:D

    invoke-virtual/range {v2 .. v8}, Lcom/morphoinc/core/MorphoPanoramaGP3;->setInitialRotationByGravity(DDD)I

    move-result v1

    .line 166
    :goto_0
    iget-object v2, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mResultQueue:Ljava/util/concurrent/BlockingQueue;

    new-instance v3, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$EngineResult;

    invoke-direct {v3, p0, v1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$EngineResult;-><init>(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;I)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/BlockingQueue;->add(Ljava/lang/Object;)Z

    .line 167
    sget-object v1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->Terminate:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    if-ne v0, v1, :cond_0

    :catch_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public saveLog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "path",
            "log",
            "instance"
        }
    .end annotation

    .line 0
    const/4 p0, -0x1

    return p0
.end method

.method public savePanorama360(IILjava/io/FileDescriptor;Ljava/lang/String;Ljava/lang/String;ZLcom/morphoinc/core/MorphoPanoramaGP3$GalleryInfoData;Z)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "width",
            "height",
            "fd",
            "first_date",
            "last_date",
            "addMargin",
            "galleryInfoData",
            "useEndStatus"
        }
    .end annotation

    .line 600
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSavePanorama360Param:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SavePanorama360Param;

    iput p1, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SavePanorama360Param;->width:I

    .line 601
    iput p2, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SavePanorama360Param;->height:I

    .line 602
    iput-object p3, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SavePanorama360Param;->fd:Ljava/io/FileDescriptor;

    .line 603
    iput-object p4, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SavePanorama360Param;->first_date:Ljava/lang/String;

    .line 604
    iput-object p5, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SavePanorama360Param;->last_date:Ljava/lang/String;

    .line 605
    iput-boolean p6, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SavePanorama360Param;->addMargin:Z

    .line 606
    iput-object p7, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SavePanorama360Param;->galleryInfoData:Lcom/morphoinc/core/MorphoPanoramaGP3$GalleryInfoData;

    .line 607
    iput-boolean p8, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SavePanorama360Param;->useEndStatus:Z

    .line 608
    sget-object p1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->SavePanorama360FD:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    invoke-direct {p0, p1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->processAndWait(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;)I

    move-result p0

    return p0
.end method

.method public savePanorama360(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLcom/morphoinc/core/MorphoPanoramaGP3$GalleryInfoData;Z)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "width",
            "height",
            "path",
            "first_date",
            "last_date",
            "addMargin",
            "galleryInfoData",
            "useEndStatus"
        }
    .end annotation

    .line 588
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSavePanorama360Param:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SavePanorama360Param;

    iput p1, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SavePanorama360Param;->width:I

    .line 589
    iput p2, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SavePanorama360Param;->height:I

    .line 590
    iput-object p3, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SavePanorama360Param;->path:Ljava/lang/String;

    .line 591
    iput-object p4, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SavePanorama360Param;->first_date:Ljava/lang/String;

    .line 592
    iput-object p5, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SavePanorama360Param;->last_date:Ljava/lang/String;

    .line 593
    iput-boolean p6, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SavePanorama360Param;->addMargin:Z

    .line 594
    iput-object p7, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SavePanorama360Param;->galleryInfoData:Lcom/morphoinc/core/MorphoPanoramaGP3$GalleryInfoData;

    .line 595
    iput-boolean p8, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SavePanorama360Param;->useEndStatus:Z

    .line 596
    sget-object p1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->SavePanorama360:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    invoke-direct {p0, p1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->processAndWait(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;)I

    move-result p0

    return p0
.end method

.method public savePanorama360Delay(Ljava/io/FileDescriptor;ZIZ)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "fd",
            "use_wdr2",
            "endStatus",
            "useEndStatus"
        }
    .end annotation

    .line 0
    const/4 p0, -0x1

    return p0
.end method

.method public savePanorama360Delay(Ljava/lang/String;ZIZ)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "path",
            "use_wdr2",
            "endStatus",
            "useEndStatus"
        }
    .end annotation

    .line 0
    const/4 p0, -0x1

    return p0
.end method

.method public setAspectRatioGain(D)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "val"
        }
    .end annotation

    .line 647
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSetAspectRatioGainParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetAspectRatioGainParam;

    iput-wide p1, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetAspectRatioGainParam;->val:D

    .line 648
    sget-object p1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->SetAspectRatioGain:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    invoke-direct {p0, p1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->processAndWait(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;)I

    move-result p0

    return p0
.end method

.method public setAttachEnabled(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enabled"
        }
    .end annotation

    .line 421
    iget-object p0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mMorphoPanoramaGP:Lcom/morphoinc/core/MorphoPanoramaGP3;

    invoke-virtual {p0, p1}, Lcom/morphoinc/core/MorphoPanoramaGP3;->setAttachEnabled(Z)V

    return-void
.end method

.method public setCalcseamPixnum(I)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pixnum"
        }
    .end annotation

    .line 461
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSetCalcseamPixnumParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetCalcseamPixnumParam;

    iput p1, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetCalcseamPixnumParam;->pixnum:I

    .line 462
    sget-object p1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->SetCalcseamPixnum:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    invoke-direct {p0, p1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->processAndWait(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;)I

    move-result p0

    return p0
.end method

.method public setGyroscopeData([Lcom/morphoinc/core/MorphoSensorFusion$SensorData;)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sensor_data"
        }
    .end annotation

    .line 526
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSetGyroscopeDataParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetGyroscopeDataParam;

    iput-object p1, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetGyroscopeDataParam;->sensor_data:[Lcom/morphoinc/core/MorphoSensorFusion$SensorData;

    .line 527
    sget-object p1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->SetGyroscopeData:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    invoke-direct {p0, p1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->processAndWait(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;)I

    move-result p0

    return p0
.end method

.method public setInitialRotationByGravity(DDD)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "x",
            "y",
            "z"
        }
    .end annotation

    .line 473
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSetInitialRotationByGravityParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetInitialRotationByGravityParam;

    iput-wide p1, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetInitialRotationByGravityParam;->x:D

    .line 474
    iput-wide p3, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetInitialRotationByGravityParam;->y:D

    .line 475
    iput-wide p5, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetInitialRotationByGravityParam;->z:D

    .line 476
    sget-object p1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->SetInitialRotationByGravity:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    invoke-direct {p0, p1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->processAndWait(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;)I

    move-result p0

    return p0
.end method

.method public setInputImageFormat(Ljava/lang/String;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "format"
        }
    .end annotation

    .line 313
    iget-object p0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mMorphoPanoramaGP:Lcom/morphoinc/core/MorphoPanoramaGP3;

    invoke-virtual {p0, p1}, Lcom/morphoinc/core/MorphoPanoramaGP3;->setInputImageFormat(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public setPreviewImageSize(IILandroid/graphics/Bitmap;)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "width",
            "height",
            "bitmap"
        }
    .end annotation

    .line 438
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSetPreviewImageParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetPreviewImageParam;

    iput p1, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetPreviewImageParam;->width:I

    .line 439
    iput p2, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetPreviewImageParam;->height:I

    .line 440
    iput-object p3, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetPreviewImageParam;->bitmap:Landroid/graphics/Bitmap;

    .line 441
    sget-object p1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->SetPreviewImageSize:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    invoke-direct {p0, p1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->processAndWait(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;)I

    move-result p0

    return p0
.end method

.method public setProjectionMode(I)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mode"
        }
    .end annotation

    .line 637
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSetProjectionModeParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetProjectionModeParam;

    iput p1, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetProjectionModeParam;->mode:I

    .line 638
    sget-object p1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->SetProjectionMode:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    invoke-direct {p0, p1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->processAndWait(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;)I

    move-result p0

    return p0
.end method

.method public setRotationVector([D)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "val"
        }
    .end annotation

    .line 536
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSetRotationVectorParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetRotationVectorParam;

    iput-object p1, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetRotationVectorParam;->val:[D

    .line 537
    sget-object p1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->SetRotationVector:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    invoke-direct {p0, p1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->processAndWait(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;)I

    move-result p0

    return p0
.end method

.method public setSeamsearchRatio(D)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "val"
        }
    .end annotation

    .line 505
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSetSeamsearchRatioParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetSeamsearchRatioParam;

    iput-wide p1, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetSeamsearchRatioParam;->val:D

    .line 506
    sget-object p1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->SetSeamsearchRatio:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    invoke-direct {p0, p1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->processAndWait(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;)I

    move-result p0

    return p0
.end method

.method public setUseDeform(Z)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "use"
        }
    .end annotation

    .line 485
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSetUseDeformParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetUseDeformParam;

    iput-boolean p1, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetUseDeformParam;->use:Z

    .line 486
    sget-object p1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->SetUseDeform:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    invoke-direct {p0, p1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->processAndWait(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;)I

    move-result p0

    return p0
.end method

.method public setUseLuminanceCorrection(Z)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "use"
        }
    .end annotation

    .line 495
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mSetUseLuminanceCorrectionParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetUseLuminanceCorrectionParam;

    iput-boolean p1, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$SetUseLuminanceCorrectionParam;->use:Z

    .line 496
    sget-object p1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->SetUseLuminanceCorrection:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    invoke-direct {p0, p1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->processAndWait(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;)I

    move-result p0

    return p0
.end method

.method public start(II)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "width",
            "height"
        }
    .end annotation

    .line 212
    iget-object v0, p0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->mStartParam:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$StartParam;

    iput p1, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$StartParam;->width:I

    .line 213
    iput p2, v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$StartParam;->height:I

    .line 214
    sget-object p1, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->Start:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    invoke-direct {p0, p1}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->processAndWait(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;)I

    move-result p0

    return p0
.end method

.method public terminate()V
    .locals 1

    .line 60
    sget-object v0, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;->Terminate:Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;

    invoke-direct {p0, v0}, Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread;->process(Lcom/morphoinc/app/sdk/pg3/MorphoPanoramaGP3Thread$Api;)V

    .line 62
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Thread;->join()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 64
    invoke-virtual {p0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_0
    return-void
.end method
