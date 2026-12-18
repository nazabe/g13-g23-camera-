.class Lcom/android/camera/FilterPhotoMeisheModuleProxy$2;
.super Ljava/lang/Object;
.source "FilterPhotoMeisheModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/FilterPhotoMeisheModuleProxy;->unInit()V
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

    .line 158
    iput-object p1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$2;->this$0:Lcom/android/camera/FilterPhotoMeisheModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 160
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$2;->this$0:Lcom/android/camera/FilterPhotoMeisheModuleProxy;

    invoke-static {v0}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->access$400(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)Lcom/android/camera/meishecam/engine/EffectEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/meishecam/engine/EffectEngine;->uninitSmall()V

    .line 161
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$2;->this$0:Lcom/android/camera/FilterPhotoMeisheModuleProxy;

    invoke-static {v0}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->access$500(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 162
    :goto_0
    iget-object v1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$2;->this$0:Lcom/android/camera/FilterPhotoMeisheModuleProxy;

    invoke-static {v1}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->access$500(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 163
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[MEISHE_FILTER_UNINIT]_mNvsEffectsList.release() = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$2;->this$0:Lcom/android/camera/FilterPhotoMeisheModuleProxy;

    invoke-static {v2}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->access$500(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "   i = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CAM_MeisheFilterPhoto"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    iget-object v1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$2;->this$0:Lcom/android/camera/FilterPhotoMeisheModuleProxy;

    invoke-static {v1}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->access$500(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/meicam/effect/sdk/NvsEffect;

    invoke-virtual {v1}, Lcom/meicam/effect/sdk/NvsEffect;->release()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 167
    :cond_0
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$2;->this$0:Lcom/android/camera/FilterPhotoMeisheModuleProxy;

    invoke-static {v0}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->access$400(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)Lcom/android/camera/meishecam/engine/EffectEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/meishecam/engine/EffectEngine;->closeNvsEffectContext()V

    .line 168
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$2;->this$0:Lcom/android/camera/FilterPhotoMeisheModuleProxy;

    invoke-static {p0}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->access$500(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method
