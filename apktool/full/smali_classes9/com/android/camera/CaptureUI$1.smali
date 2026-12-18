.class Lcom/android/camera/CaptureUI$1;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/CaptureUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureUI;


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureUI;)V
    .locals 0

    .line 440
    iput-object p1, p0, Lcom/android/camera/CaptureUI$1;->this$0:Lcom/android/camera/CaptureUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 1

    .line 444
    iget-object p3, p0, Lcom/android/camera/CaptureUI$1;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p3}, Lcom/android/camera/CaptureUI;->access$000(Lcom/android/camera/CaptureUI;)Z

    move-result p3

    if-nez p3, :cond_0

    return-void

    .line 446
    :cond_0
    invoke-static {p2}, Lcom/android/camera/CaptureUI;->access$102(I)I

    const/16 p3, 0x30

    if-le p2, p3, :cond_1

    add-int/lit8 p2, p2, -0x32

    .line 449
    invoke-static {}, Lcom/android/camera/CaptureUI;->access$200()I

    move-result p3

    mul-int/2addr p2, p3

    div-int/lit8 p2, p2, 0x32

    add-int/lit8 p2, p2, 0x0

    .line 451
    iget-object p3, p0, Lcom/android/camera/CaptureUI$1;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p3}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p3

    invoke-virtual {p3}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const v0, 0x7f0801a8

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/SeekBar;->setThumb(Landroid/graphics/drawable/Drawable;)V

    .line 452
    invoke-virtual {p1}, Landroid/widget/SeekBar;->invalidate()V

    goto :goto_0

    :cond_1
    rsub-int/lit8 p2, p2, 0x32

    .line 454
    invoke-static {}, Lcom/android/camera/CaptureUI;->access$400()I

    move-result p3

    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result p3

    mul-int/2addr p2, p3

    div-int/lit8 p2, p2, 0x32

    rsub-int/lit8 p2, p2, 0x0

    .line 456
    iget-object p3, p0, Lcom/android/camera/CaptureUI$1;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p3}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object p3

    invoke-virtual {p3}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const v0, 0x7f0801a9

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/SeekBar;->setThumb(Landroid/graphics/drawable/Drawable;)V

    .line 457
    invoke-virtual {p1}, Landroid/widget/SeekBar;->invalidate()V

    .line 460
    :goto_0
    iget-object p1, p0, Lcom/android/camera/CaptureUI$1;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/android/camera/CaptureModule;->setExposValue(I)V

    .line 461
    iget-object p1, p0, Lcom/android/camera/CaptureUI$1;->this$0:Lcom/android/camera/CaptureUI;

    iget-object p1, p1, Lcom/android/camera/CaptureUI;->mPieRenderer:Lcom/android/camera/ui/PieRenderer;

    invoke-virtual {p1}, Lcom/android/camera/ui/PieRenderer;->resetFocusDisappear()V

    .line 462
    iget-object p0, p0, Lcom/android/camera/CaptureUI$1;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p0}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->resetTouchFocus()V

    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 0
    return-void
.end method
