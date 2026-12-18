.class public Lcom/android/camera/ui/SettingAttrStruct;
.super Ljava/lang/Object;
.source "SettingAttrStruct.java"


# static fields
.field public static final MAC_COUNT_BTN:I = 0x3


# instance fields
.field public enable:[Z

.field public imageViewSource:Ljava/lang/String;

.field public isChoosen:[Z

.field public text:[Ljava/lang/String;

.field public visible:[I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 9
    iput-object v0, p0, Lcom/android/camera/ui/SettingAttrStruct;->imageViewSource:Ljava/lang/String;

    const/4 v0, 0x3

    new-array v1, v0, [Z

    .line 10
    iput-object v1, p0, Lcom/android/camera/ui/SettingAttrStruct;->enable:[Z

    new-array v1, v0, [I

    .line 11
    iput-object v1, p0, Lcom/android/camera/ui/SettingAttrStruct;->visible:[I

    new-array v1, v0, [Z

    .line 12
    iput-object v1, p0, Lcom/android/camera/ui/SettingAttrStruct;->isChoosen:[Z

    new-array v0, v0, [Ljava/lang/String;

    .line 13
    iput-object v0, p0, Lcom/android/camera/ui/SettingAttrStruct;->text:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getEnables(ZZZ)V
    .locals 1

    .line 18
    iget-object p0, p0, Lcom/android/camera/ui/SettingAttrStruct;->enable:[Z

    const/4 v0, 0x0

    aput-boolean p1, p0, v0

    const/4 p1, 0x1

    .line 19
    aput-boolean p2, p0, p1

    const/4 p1, 0x2

    .line 20
    aput-boolean p3, p0, p1

    return-void
.end method

.method public getIsChoosen([Z)V
    .locals 0

    .line 26
    iput-object p1, p0, Lcom/android/camera/ui/SettingAttrStruct;->isChoosen:[Z

    return-void
.end method

.method public getTexts([Ljava/lang/String;)V
    .locals 0

    .line 29
    iput-object p1, p0, Lcom/android/camera/ui/SettingAttrStruct;->text:[Ljava/lang/String;

    return-void
.end method

.method public getVisibles([I)V
    .locals 0

    .line 23
    iput-object p1, p0, Lcom/android/camera/ui/SettingAttrStruct;->visible:[I

    return-void
.end method
