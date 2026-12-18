.class public Lcom/android/camera/CameraActivity$MusicInfo;
.super Ljava/lang/Object;
.source "CameraActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/CameraActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MusicInfo"
.end annotation


# instance fields
.field public musicDuration:I

.field public musicID:I

.field public musicPath:Ljava/lang/String;

.field public musicTitle:Ljava/lang/String;

.field final synthetic this$0:Lcom/android/camera/CameraActivity;


# direct methods
.method public constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 6251
    iput-object p1, p0, Lcom/android/camera/CameraActivity$MusicInfo;->this$0:Lcom/android/camera/CameraActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, -0x1

    .line 6252
    iput p1, p0, Lcom/android/camera/CameraActivity$MusicInfo;->musicID:I

    const/4 p1, 0x0

    .line 6253
    iput-object p1, p0, Lcom/android/camera/CameraActivity$MusicInfo;->musicPath:Ljava/lang/String;

    .line 6254
    iput-object p1, p0, Lcom/android/camera/CameraActivity$MusicInfo;->musicTitle:Ljava/lang/String;

    const/4 p1, 0x0

    .line 6255
    iput p1, p0, Lcom/android/camera/CameraActivity$MusicInfo;->musicDuration:I

    return-void
.end method
