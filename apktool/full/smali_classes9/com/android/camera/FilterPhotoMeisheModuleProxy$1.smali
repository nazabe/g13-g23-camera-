.class Lcom/android/camera/FilterPhotoMeisheModuleProxy$1;
.super Ljava/lang/Object;
.source "FilterPhotoMeisheModuleProxy.java"

# interfaces
.implements Lcom/android/camera/FilterPhotoMeisheUI$OnEffectItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/FilterPhotoMeisheModuleProxy;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/FilterPhotoMeisheModuleProxy;


# direct methods
.method constructor <init>(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)V
    .locals 0

    .line 121
    iput-object p1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$1;->this$0:Lcom/android/camera/FilterPhotoMeisheModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEffectItemSelect(Ljava/lang/String;I)V
    .locals 2

    .line 124
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[MEISHE_FILTER_PREVIEW]_onEffectItemSelect uuid = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "   position = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_MeisheFilterPhoto"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, ""

    .line 125
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 126
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$1;->this$0:Lcom/android/camera/FilterPhotoMeisheModuleProxy;

    invoke-static {v0}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->access$000(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)Lcom/android/camera/FilterPhotoMeisheUI;

    move-result-object v0

    add-int/lit8 v1, p2, -0x1

    invoke-virtual {v0, v1}, Lcom/android/camera/FilterPhotoMeisheUI;->setNvCurrentEffectSelected(I)V

    .line 127
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$1;->this$0:Lcom/android/camera/FilterPhotoMeisheModuleProxy;

    invoke-static {v0, p2}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->access$100(Lcom/android/camera/FilterPhotoMeisheModuleProxy;I)V

    .line 128
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$1;->this$0:Lcom/android/camera/FilterPhotoMeisheModuleProxy;

    invoke-static {v0, p1}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->access$202(Lcom/android/camera/FilterPhotoMeisheModuleProxy;Ljava/lang/String;)Ljava/lang/String;

    .line 129
    iget-object p1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$1;->this$0:Lcom/android/camera/FilterPhotoMeisheModuleProxy;

    invoke-static {p1}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->access$000(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)Lcom/android/camera/FilterPhotoMeisheUI;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/android/camera/FilterPhotoMeisheUI;->setRenderEffectEnable(Z)V

    .line 130
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$1;->this$0:Lcom/android/camera/FilterPhotoMeisheModuleProxy;

    invoke-static {p0, p2}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->access$302(Lcom/android/camera/FilterPhotoMeisheModuleProxy;I)I

    goto :goto_0

    .line 132
    :cond_0
    iget-object p1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$1;->this$0:Lcom/android/camera/FilterPhotoMeisheModuleProxy;

    invoke-static {p1}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->access$000(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)Lcom/android/camera/FilterPhotoMeisheUI;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/android/camera/FilterPhotoMeisheUI;->setRenderEffectEnable(Z)V

    .line 133
    iget-object p1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$1;->this$0:Lcom/android/camera/FilterPhotoMeisheModuleProxy;

    invoke-static {p1, v0}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->access$202(Lcom/android/camera/FilterPhotoMeisheModuleProxy;Ljava/lang/String;)Ljava/lang/String;

    .line 134
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$1;->this$0:Lcom/android/camera/FilterPhotoMeisheModuleProxy;

    invoke-static {p0, p2}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->access$302(Lcom/android/camera/FilterPhotoMeisheModuleProxy;I)I

    :goto_0
    return-void
.end method
