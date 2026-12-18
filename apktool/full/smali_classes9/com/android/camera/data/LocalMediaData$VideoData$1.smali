.class Lcom/android/camera/data/LocalMediaData$VideoData$1;
.super Ljava/lang/Object;
.source "LocalMediaData.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/data/LocalMediaData$VideoData;->getView(Landroid/app/Activity;IILandroid/graphics/drawable/Drawable;Lcom/android/camera/data/LocalDataAdapter;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/data/LocalMediaData$VideoData;

.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Lcom/android/camera/data/LocalMediaData$VideoData;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 857
    iput-object p1, p0, Lcom/android/camera/data/LocalMediaData$VideoData$1;->this$0:Lcom/android/camera/data/LocalMediaData$VideoData;

    iput-object p2, p0, Lcom/android/camera/data/LocalMediaData$VideoData$1;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 860
    iget-object p1, p0, Lcom/android/camera/data/LocalMediaData$VideoData$1;->val$activity:Landroid/app/Activity;

    iget-object v0, p0, Lcom/android/camera/data/LocalMediaData$VideoData$1;->this$0:Lcom/android/camera/data/LocalMediaData$VideoData;

    invoke-virtual {v0}, Lcom/android/camera/data/LocalMediaData$VideoData;->getContentUri()Landroid/net/Uri;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/data/LocalMediaData$VideoData$1;->this$0:Lcom/android/camera/data/LocalMediaData$VideoData;

    iget-object p0, p0, Lcom/android/camera/data/LocalMediaData;->mTitle:Ljava/lang/String;

    invoke-static {p1, v0, p0}, Lcom/android/camera/util/CameraUtil;->playVideo(Landroid/app/Activity;Landroid/net/Uri;Ljava/lang/String;)V

    return-void
.end method
