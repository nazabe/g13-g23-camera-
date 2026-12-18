.class public Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;
.super Ljava/lang/Object;
.source "SpecialCameraPopup.java"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/ui/SpecialCameraPopup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ModuleInfo"
.end annotation


# instance fields
.field private moduleCheckedIconId:I

.field private moduleDetailsIconId:I

.field private moduleDetailsMsgStrId:I

.field private moduleDetailsTitleStrId:I

.field private moduleId:I

.field private moduleNameStrId:I

.field private moduleUncheckedIconId:I


# direct methods
.method public constructor <init>(IIIIIII)V
    .locals 0

    .line 108
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 109
    iput p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;->moduleId:I

    .line 110
    iput p2, p0, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;->moduleNameStrId:I

    .line 111
    iput p3, p0, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;->moduleUncheckedIconId:I

    .line 112
    iput p4, p0, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;->moduleCheckedIconId:I

    .line 114
    iput p5, p0, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;->moduleDetailsIconId:I

    .line 115
    iput p6, p0, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;->moduleDetailsTitleStrId:I

    .line 116
    iput p7, p0, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;->moduleDetailsMsgStrId:I

    return-void
.end method


# virtual methods
.method public getModuleCheckedIconId()I
    .locals 0

    .line 132
    iget p0, p0, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;->moduleCheckedIconId:I

    return p0
.end method

.method public getModuleDetailsIconId()I
    .locals 0

    .line 136
    iget p0, p0, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;->moduleDetailsIconId:I

    return p0
.end method

.method public getModuleDetailsMsgStrId()I
    .locals 0

    .line 144
    iget p0, p0, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;->moduleDetailsMsgStrId:I

    return p0
.end method

.method public getModuleDetailsTitleStrId()I
    .locals 0

    .line 140
    iget p0, p0, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;->moduleDetailsTitleStrId:I

    return p0
.end method

.method public getModuleId()I
    .locals 0

    .line 120
    iget p0, p0, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;->moduleId:I

    return p0
.end method

.method public getModuleNameStrId()I
    .locals 0

    .line 124
    iget p0, p0, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;->moduleNameStrId:I

    return p0
.end method

.method public getModuleUncheckedIconId()I
    .locals 0

    .line 128
    iget p0, p0, Lcom/android/camera/ui/SpecialCameraPopup$ModuleInfo;->moduleUncheckedIconId:I

    return p0
.end method
