.class public Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;
.super Ljava/lang/Object;
.source "SettingEntity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/motosetting/entity/SettingEntity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "TagsEntity"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;
    }
.end annotation


# instance fields
.field public tagInfoList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;",
            ">;"
        }
    .end annotation
.end field

.field public tagsDesc:I

.field public tagsIcon:I

.field public tagsIconDraw:Landroid/graphics/drawable/Drawable;

.field public tagsName:I

.field final synthetic this$0:Lcom/android/camera/motosetting/entity/SettingEntity;


# direct methods
.method public constructor <init>(Lcom/android/camera/motosetting/entity/SettingEntity;IIILandroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 23
    iput-object p1, p0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->this$0:Lcom/android/camera/motosetting/entity/SettingEntity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    new-instance p1, Ljava/util/ArrayList;

    const/16 v0, 0xa

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p1, p0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->tagInfoList:Ljava/util/ArrayList;

    .line 25
    iput p2, p0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->tagsName:I

    .line 26
    iput p3, p0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->tagsDesc:I

    .line 27
    iput p4, p0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->tagsIcon:I

    .line 28
    iput-object p5, p0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->tagsIconDraw:Landroid/graphics/drawable/Drawable;

    return-void
.end method


# virtual methods
.method public addTagInfoToEntity(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;)V
    .locals 2

    .line 32
    iget-object v0, p0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->tagInfoList:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->tagInfoList:Ljava/util/ArrayList;

    .line 33
    :cond_0
    iget-object p0, p0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->tagInfoList:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public getTagsIconDraw()Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->tagsIconDraw:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method public getTagsSize()I
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->tagInfoList:Ljava/util/ArrayList;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public setTagsIconDraw(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->tagsIconDraw:Landroid/graphics/drawable/Drawable;

    return-void
.end method
