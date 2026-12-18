.class public Lcom/android/camera/ui/dragrecycleview/entity/Subject;
.super Lcom/android/camera/ui/tabedit/CameraTabModeBean;
.source "Subject.java"


# instance fields
.field private isDrag:Z


# direct methods
.method public constructor <init>(Lcom/android/camera/ui/tabedit/CameraTabModeBean;Z)V
    .locals 6

    .line 12
    invoke-virtual {p1}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->getTabModeName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->getTabModeId()I

    move-result v2

    invoke-virtual {p1}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->getTabModeIcon()I

    move-result v3

    invoke-virtual {p1}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->isTabModeFixed()Z

    move-result v4

    invoke-virtual {p1}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->isTabModeSelected()Z

    move-result v5

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;-><init>(Ljava/lang/String;IIZZ)V

    .line 13
    iput-boolean p2, p0, Lcom/android/camera/ui/dragrecycleview/entity/Subject;->isDrag:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IIZ)V
    .locals 6

    const/4 v4, 0x1

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    .line 17
    invoke-direct/range {v0 .. v5}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;-><init>(Ljava/lang/String;IIZZ)V

    .line 18
    iput-boolean p4, p0, Lcom/android/camera/ui/dragrecycleview/entity/Subject;->isDrag:Z

    return-void
.end method


# virtual methods
.method public getImg()I
    .locals 0

    .line 30
    invoke-virtual {p0}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->getTabModeIcon()I

    move-result p0

    return p0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 0

    .line 22
    invoke-virtual {p0}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->getTabModeName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public isDrag()Z
    .locals 0

    .line 38
    iget-boolean p0, p0, Lcom/android/camera/ui/dragrecycleview/entity/Subject;->isDrag:Z

    return p0
.end method

.method public setDrag(Z)V
    .locals 0

    .line 42
    iput-boolean p1, p0, Lcom/android/camera/ui/dragrecycleview/entity/Subject;->isDrag:Z

    return-void
.end method

.method public setImg(I)V
    .locals 0

    .line 34
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->setTabModeIcon(I)V

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 26
    invoke-virtual {p0, p1}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->setTabModeName(Ljava/lang/String;)V

    return-void
.end method
