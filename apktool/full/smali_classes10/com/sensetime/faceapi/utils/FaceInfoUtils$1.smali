.class Lcom/sensetime/faceapi/utils/FaceInfoUtils$1;
.super Ljava/lang/Object;
.source "FaceInfoUtils.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sensetime/faceapi/utils/FaceInfoUtils;->sortFacesByWidth([Lcom/sensetime/faceapi/model/FaceInfo;)[Lcom/sensetime/faceapi/model/FaceInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/sensetime/faceapi/model/FaceInfo;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 167
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/sensetime/faceapi/model/FaceInfo;Lcom/sensetime/faceapi/model/FaceInfo;)I
    .locals 0
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    .line 171
    iget-object p0, p2, Lcom/sensetime/faceapi/model/FaceInfo;->faceRect:Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result p0

    iget-object p1, p1, Lcom/sensetime/faceapi/model/FaceInfo;->faceRect:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    .line 167
    check-cast p1, Lcom/sensetime/faceapi/model/FaceInfo;

    check-cast p2, Lcom/sensetime/faceapi/model/FaceInfo;

    invoke-virtual {p0, p1, p2}, Lcom/sensetime/faceapi/utils/FaceInfoUtils$1;->compare(Lcom/sensetime/faceapi/model/FaceInfo;Lcom/sensetime/faceapi/model/FaceInfo;)I

    move-result p0

    return p0
.end method
