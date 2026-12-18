.class public Lcom/android/camera/ui/tabedit/CameraTabModeBean;
.super Ljava/lang/Object;
.source "CameraTabModeBean.java"


# instance fields
.field private isTabModeCanSelected:Z

.field private isTabModeFixed:Z

.field private isTabModeSelected:Z

.field private tabModeFixedIcon:I

.field private tabModeIcon:I

.field private tabModeId:I

.field private tabModeIndex:I

.field private tabModeName:Ljava/lang/String;

.field private tabModeSelectedIcon:I


# direct methods
.method public constructor <init>(Ljava/lang/String;II)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput p2, p0, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->tabModeId:I

    .line 17
    iput-object p1, p0, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->tabModeName:Ljava/lang/String;

    .line 18
    iput p3, p0, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->tabModeIcon:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IIII)V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput p2, p0, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->tabModeId:I

    .line 28
    iput-object p1, p0, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->tabModeName:Ljava/lang/String;

    .line 29
    iput p3, p0, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->tabModeIcon:I

    .line 30
    iput p4, p0, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->tabModeFixedIcon:I

    .line 31
    iput p5, p0, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->tabModeSelectedIcon:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IIZZ)V
    .locals 0

    .line 22
    invoke-direct {p0, p1, p2, p3}, Lcom/android/camera/ui/tabedit/CameraTabModeBean;-><init>(Ljava/lang/String;II)V

    .line 23
    iput-boolean p4, p0, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->isTabModeFixed:Z

    .line 24
    iput-boolean p5, p0, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->isTabModeCanSelected:Z

    return-void
.end method


# virtual methods
.method public getTabModeFixedIcon()I
    .locals 0

    .line 51
    iget p0, p0, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->tabModeFixedIcon:I

    return p0
.end method

.method public getTabModeIcon()I
    .locals 0

    .line 43
    iget p0, p0, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->tabModeIcon:I

    return p0
.end method

.method public getTabModeId()I
    .locals 0

    .line 99
    iget p0, p0, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->tabModeId:I

    return p0
.end method

.method public getTabModeIndex()I
    .locals 0

    .line 91
    iget p0, p0, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->tabModeIndex:I

    return p0
.end method

.method public getTabModeName()Ljava/lang/String;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->tabModeName:Ljava/lang/String;

    return-object p0
.end method

.method public getTabModeSelectedIcon()I
    .locals 0

    .line 59
    iget p0, p0, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->tabModeSelectedIcon:I

    return p0
.end method

.method public isTabModeCanSelected()Z
    .locals 0

    .line 83
    iget-boolean p0, p0, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->isTabModeCanSelected:Z

    return p0
.end method

.method public isTabModeFixed()Z
    .locals 0

    .line 67
    iget-boolean p0, p0, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->isTabModeFixed:Z

    return p0
.end method

.method public isTabModeSelected()Z
    .locals 0

    .line 75
    iget-boolean p0, p0, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->isTabModeSelected:Z

    return p0
.end method

.method public setTabModeCanSelected(Z)V
    .locals 0

    .line 87
    iput-boolean p1, p0, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->isTabModeCanSelected:Z

    return-void
.end method

.method public setTabModeFixed(Z)V
    .locals 0

    .line 71
    iput-boolean p1, p0, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->isTabModeFixed:Z

    return-void
.end method

.method public setTabModeFixedIcon(I)V
    .locals 0

    .line 55
    iput p1, p0, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->tabModeFixedIcon:I

    return-void
.end method

.method public setTabModeIcon(I)V
    .locals 0

    .line 47
    iput p1, p0, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->tabModeIcon:I

    return-void
.end method

.method public setTabModeIndex(I)V
    .locals 0

    .line 95
    iput p1, p0, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->tabModeIndex:I

    return-void
.end method

.method public setTabModeName(Ljava/lang/String;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->tabModeName:Ljava/lang/String;

    return-void
.end method

.method public setTabModeSelected(Z)V
    .locals 0

    .line 79
    iput-boolean p1, p0, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->isTabModeSelected:Z

    return-void
.end method

.method public setTabModeSelectedIcon(I)V
    .locals 0

    .line 63
    iput p1, p0, Lcom/android/camera/ui/tabedit/CameraTabModeBean;->tabModeSelectedIcon:I

    return-void
.end method
