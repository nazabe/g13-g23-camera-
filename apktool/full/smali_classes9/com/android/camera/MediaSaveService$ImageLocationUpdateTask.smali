.class Lcom/android/camera/MediaSaveService$ImageLocationUpdateTask;
.super Landroid/os/AsyncTask;
.source "MediaSaveService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/MediaSaveService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ImageLocationUpdateTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field private loc:Landroid/location/Location;

.field private resolver:Landroid/content/ContentResolver;

.field final synthetic this$0:Lcom/android/camera/MediaSaveService;

.field private uri:Landroid/net/Uri;


# direct methods
.method public constructor <init>(Lcom/android/camera/MediaSaveService;Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/location/Location;)V
    .locals 0

    .line 487
    iput-object p1, p0, Lcom/android/camera/MediaSaveService$ImageLocationUpdateTask;->this$0:Lcom/android/camera/MediaSaveService;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 488
    iput-object p2, p0, Lcom/android/camera/MediaSaveService$ImageLocationUpdateTask;->resolver:Landroid/content/ContentResolver;

    .line 489
    iput-object p3, p0, Lcom/android/camera/MediaSaveService$ImageLocationUpdateTask;->uri:Landroid/net/Uri;

    .line 490
    iput-object p4, p0, Lcom/android/camera/MediaSaveService$ImageLocationUpdateTask;->loc:Landroid/location/Location;

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 483
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/android/camera/MediaSaveService$ImageLocationUpdateTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p0

    return-object p0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 3

    .line 498
    invoke-static {}, Lcom/android/camera/MediaSaveService;->access$200()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ImageLocationUpdateTask doInBackground"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/MediaSaveService$ImageLocationUpdateTask;->uri:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ";latitude = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/MediaSaveService$ImageLocationUpdateTask;->loc:Landroid/location/Location;

    invoke-virtual {v1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ";Longitude = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/MediaSaveService$ImageLocationUpdateTask;->loc:Landroid/location/Location;

    invoke-virtual {v1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 499
    iget-object p1, p0, Lcom/android/camera/MediaSaveService$ImageLocationUpdateTask;->resolver:Landroid/content/ContentResolver;

    iget-object v0, p0, Lcom/android/camera/MediaSaveService$ImageLocationUpdateTask;->uri:Landroid/net/Uri;

    iget-object p0, p0, Lcom/android/camera/MediaSaveService$ImageLocationUpdateTask;->loc:Landroid/location/Location;

    invoke-static {p1, v0, p0}, Lcom/android/camera/Storage;->updateImageLocation(Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/location/Location;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method protected onPreExecute()V
    .locals 0

    .line 0
    return-void
.end method
