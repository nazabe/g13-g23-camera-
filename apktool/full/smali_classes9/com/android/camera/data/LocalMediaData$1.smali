.class Lcom/android/camera/data/LocalMediaData$1;
.super Ljava/lang/Object;
.source "LocalMediaData.java"

# interfaces
.implements Lcom/android/camera/data/PanoramaMetadataLoader$PanoramaMetadataCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/data/LocalMediaData;->isPhotoSphere(Landroid/content/Context;Lcom/android/camera/ui/FilmStripView$ImageData$PanoramaSupportCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/data/LocalMediaData;

.field final synthetic val$callback:Lcom/android/camera/ui/FilmStripView$ImageData$PanoramaSupportCallback;


# direct methods
.method constructor <init>(Lcom/android/camera/data/LocalMediaData;Lcom/android/camera/ui/FilmStripView$ImageData$PanoramaSupportCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 196
    iput-object p1, p0, Lcom/android/camera/data/LocalMediaData$1;->this$0:Lcom/android/camera/data/LocalMediaData;

    iput-object p2, p0, Lcom/android/camera/data/LocalMediaData$1;->val$callback:Lcom/android/camera/ui/FilmStripView$ImageData$PanoramaSupportCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPanoramaMetadataLoaded(Lcom/android/camera/util/PhotoSphereHelper$PanoramaMetadata;)V
    .locals 2

    .line 201
    iget-object v0, p0, Lcom/android/camera/data/LocalMediaData$1;->this$0:Lcom/android/camera/data/LocalMediaData;

    iput-object p1, v0, Lcom/android/camera/data/LocalMediaData;->mPanoramaMetadata:Lcom/android/camera/util/PhotoSphereHelper$PanoramaMetadata;

    const/4 v1, 0x0

    .line 202
    iput-object v1, v0, Lcom/android/camera/data/LocalMediaData;->mPanoramaMetadataLoader:Lcom/android/camera/data/PanoramaMetadataLoader;

    .line 203
    iget-object p0, p0, Lcom/android/camera/data/LocalMediaData$1;->val$callback:Lcom/android/camera/ui/FilmStripView$ImageData$PanoramaSupportCallback;

    iget-boolean v0, p1, Lcom/android/camera/util/PhotoSphereHelper$PanoramaMetadata;->mUsePanoramaViewer:Z

    iget-boolean p1, p1, Lcom/android/camera/util/PhotoSphereHelper$PanoramaMetadata;->mIsPanorama360:Z

    invoke-interface {p0, v0, p1}, Lcom/android/camera/ui/FilmStripView$ImageData$PanoramaSupportCallback;->panoramaInfoAvailable(ZZ)V

    return-void
.end method
