.class public Lcom/android/camera/ui/RoundTextureView;
.super Landroid/view/TextureView;
.source "RoundTextureView.java"


# static fields
.field private static final RATIO_16_9:F = 1.7777778f

.field private static final RATIO_4_3:F = 1.3333334f

.field private static final RATIO_FULL:F = 2.2222223f

.field private static final TAG:Ljava/lang/String; = "CAM_RoundTextureView"


# instance fields
.field private mActivity:Lcom/android/camera/CameraActivity;

.field private mAspectRatio:F

.field private mCameraId:I

.field private mRadius:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 44
    invoke-direct {p0, p1, p2}, Landroid/view/TextureView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/16 p2, 0x18

    .line 38
    iput p2, p0, Lcom/android/camera/ui/RoundTextureView;->mRadius:I

    const p2, 0x3faaaaab

    .line 39
    iput p2, p0, Lcom/android/camera/ui/RoundTextureView;->mAspectRatio:F

    const/4 p2, 0x0

    .line 40
    iput p2, p0, Lcom/android/camera/ui/RoundTextureView;->mCameraId:I

    .line 45
    check-cast p1, Lcom/android/camera/CameraActivity;

    iput-object p1, p0, Lcom/android/camera/ui/RoundTextureView;->mActivity:Lcom/android/camera/CameraActivity;

    .line 46
    new-instance p1, Lcom/android/camera/ui/RoundTextureView$1;

    invoke-direct {p1, p0}, Lcom/android/camera/ui/RoundTextureView$1;-><init>(Lcom/android/camera/ui/RoundTextureView;)V

    invoke-virtual {p0, p1}, Landroid/view/TextureView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    const/4 p1, 0x1

    .line 92
    invoke-virtual {p0, p1}, Landroid/view/TextureView;->setClipToOutline(Z)V

    return-void
.end method

.method static synthetic access$000(Lcom/android/camera/ui/RoundTextureView;)Lcom/android/camera/CameraActivity;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/android/camera/ui/RoundTextureView;->mActivity:Lcom/android/camera/CameraActivity;

    return-object p0
.end method

.method static synthetic access$100(Lcom/android/camera/ui/RoundTextureView;)I
    .locals 0

    .line 33
    iget p0, p0, Lcom/android/camera/ui/RoundTextureView;->mCameraId:I

    return p0
.end method

.method static synthetic access$200(Lcom/android/camera/ui/RoundTextureView;)F
    .locals 0

    .line 33
    iget p0, p0, Lcom/android/camera/ui/RoundTextureView;->mAspectRatio:F

    return p0
.end method

.method static synthetic access$202(Lcom/android/camera/ui/RoundTextureView;F)F
    .locals 0

    .line 33
    iput p1, p0, Lcom/android/camera/ui/RoundTextureView;->mAspectRatio:F

    return p1
.end method

.method static synthetic access$300(Lcom/android/camera/ui/RoundTextureView;)I
    .locals 0

    .line 33
    iget p0, p0, Lcom/android/camera/ui/RoundTextureView;->mRadius:I

    return p0
.end method


# virtual methods
.method public changeRoundSize(FI)V
    .locals 0

    .line 96
    iput p1, p0, Lcom/android/camera/ui/RoundTextureView;->mAspectRatio:F

    .line 97
    iput p2, p0, Lcom/android/camera/ui/RoundTextureView;->mCameraId:I

    .line 98
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "changeRoundSize mAspectRatio = "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/android/camera/ui/RoundTextureView;->mAspectRatio:F

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "CAM_RoundTextureView"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    invoke-virtual {p0}, Landroid/view/TextureView;->invalidateOutline()V

    return-void
.end method

.method public getRadius()I
    .locals 0

    .line 107
    iget p0, p0, Lcom/android/camera/ui/RoundTextureView;->mRadius:I

    return p0
.end method

.method public setRadius(I)V
    .locals 0

    .line 103
    iput p1, p0, Lcom/android/camera/ui/RoundTextureView;->mRadius:I

    return-void
.end method
