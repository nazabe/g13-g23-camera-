.class public Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener$Result;
.super Ljava/lang/Object;
.source "TrackingFocusFrameListener.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Result"
.end annotation


# instance fields
.field public final confidence:I

.field public final id:I

.field public pos:Landroid/graphics/Rect;


# direct methods
.method private constructor <init>(IIIIII)V
    .locals 0

    .line 159
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 160
    iput p1, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener$Result;->id:I

    .line 161
    iput p2, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener$Result;->confidence:I

    .line 162
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1, p3, p4, p5, p6}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object p1, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener$Result;->pos:Landroid/graphics/Rect;

    return-void
.end method

.method synthetic constructor <init>(IIIIIILcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener$1;)V
    .locals 0

    .line 154
    invoke-direct/range {p0 .. p6}, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener$Result;-><init>(IIIIII)V

    return-void
.end method

.method public static Copy(Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener$Result;)Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener$Result;
    .locals 8

    .line 166
    new-instance v7, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener$Result;

    iget v1, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener$Result;->id:I

    iget v2, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener$Result;->confidence:I

    iget-object p0, p0, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener$Result;->pos:Landroid/graphics/Rect;

    iget v3, p0, Landroid/graphics/Rect;->left:I

    iget v4, p0, Landroid/graphics/Rect;->top:I

    iget v5, p0, Landroid/graphics/Rect;->right:I

    iget v6, p0, Landroid/graphics/Rect;->bottom:I

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/android/camera/imageprocessor/filter/TrackingFocusFrameListener$Result;-><init>(IIIIII)V

    return-object v7
.end method
