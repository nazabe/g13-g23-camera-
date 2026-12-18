.class public Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;
.super Ljava/lang/Object;
.source "SettingEntity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "TagInfo"
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "TagInfo:"


# instance fields
.field public tagChecked:Ljava/lang/String;

.field public tagDesc:I

.field public tagIcon:I

.field public tagIconDraw:Landroid/graphics/drawable/Drawable;

.field public tagId:I

.field public tagName:I

.field public tagType:I

.field final synthetic this$1:Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;


# direct methods
.method public constructor <init>(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;IIIIILjava/lang/String;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->this$1:Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    iput p2, p0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagId:I

    .line 63
    iput p3, p0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagType:I

    .line 64
    iput p4, p0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagName:I

    .line 65
    iput p5, p0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagIcon:I

    .line 66
    iput p6, p0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagDesc:I

    .line 67
    iput-object p7, p0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagChecked:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getTagIconDraw(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 71
    iget v0, p0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagIcon:I

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, p0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagIcon:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagIconDraw:Landroid/graphics/drawable/Drawable;

    .line 72
    :cond_0
    iget-object p0, p0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagIconDraw:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method public setTagIconDraw(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 76
    iput-object p1, p0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;->tagIconDraw:Landroid/graphics/drawable/Drawable;

    return-void
.end method
