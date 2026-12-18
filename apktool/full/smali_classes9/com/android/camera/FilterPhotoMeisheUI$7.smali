.class Lcom/android/camera/FilterPhotoMeisheUI$7;
.super Ljava/lang/Object;
.source "FilterPhotoMeisheUI.java"

# interfaces
.implements Lcom/android/camera/ui/FilterSelectorView$OnSelectListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/FilterPhotoMeisheUI;->setContentContainer()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/FilterPhotoMeisheUI;


# direct methods
.method constructor <init>(Lcom/android/camera/FilterPhotoMeisheUI;)V
    .locals 0

    .line 310
    iput-object p1, p0, Lcom/android/camera/FilterPhotoMeisheUI$7;->this$0:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSelect(I)V
    .locals 3

    .line 313
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI$7;->this$0:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-static {v0}, Lcom/android/camera/FilterPhotoMeisheUI;->access$200(Lcom/android/camera/FilterPhotoMeisheUI;)I

    move-result v0

    if-eq p1, v0, :cond_0

    .line 314
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI$7;->this$0:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-static {v0, p1}, Lcom/android/camera/FilterPhotoMeisheUI;->access$202(Lcom/android/camera/FilterPhotoMeisheUI;I)I

    .line 315
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI$7;->this$0:Lcom/android/camera/FilterPhotoMeisheUI;

    iget-object v1, v0, Lcom/android/camera/FilterPhotoMeisheUI;->filterItemList:Ljava/util/ArrayList;

    invoke-static {v0}, Lcom/android/camera/FilterPhotoMeisheUI;->access$200(Lcom/android/camera/FilterPhotoMeisheUI;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/FilterSelectorItem;

    iget-object v1, v1, Lcom/android/camera/ui/FilterSelectorItem;->filterModelFile:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/android/camera/FilterPhotoMeisheUI;->access$302(Lcom/android/camera/FilterPhotoMeisheUI;Ljava/lang/String;)Ljava/lang/String;

    .line 316
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheUI$7;->this$0:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-static {v0}, Lcom/android/camera/FilterPhotoMeisheUI;->access$400(Lcom/android/camera/FilterPhotoMeisheUI;)Lcom/android/camera/FilterPhotoMeisheUI$OnEffectItemSelectedListener;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheUI$7;->this$0:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-static {p0}, Lcom/android/camera/FilterPhotoMeisheUI;->access$300(Lcom/android/camera/FilterPhotoMeisheUI;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0, p1}, Lcom/android/camera/FilterPhotoMeisheUI$OnEffectItemSelectedListener;->onEffectItemSelect(Ljava/lang/String;I)V

    :cond_0
    return-void
.end method
