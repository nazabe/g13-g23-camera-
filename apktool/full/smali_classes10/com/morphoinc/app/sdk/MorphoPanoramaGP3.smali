.class public interface abstract Lcom/morphoinc/app/sdk/MorphoPanoramaGP3;
.super Ljava/lang/Object;
.source "MorphoPanoramaGP3.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/morphoinc/app/sdk/MorphoPanoramaGP3$OnFrameCallback;,
        Lcom/morphoinc/app/sdk/MorphoPanoramaGP3$OnResultCallback;
    }
.end annotation


# static fields
.field public static final CAPTURE_MODE_BURST:Ljava/lang/String; = "BURST"

.field public static final CAPTURE_MODE_STILL:Ljava/lang/String; = "STILL"

.field public static final DIRECTION_AUTO:I = 0x0

.field public static final DIRECTION_HORIZONTAL:I = 0x2

.field public static final DIRECTION_HORIZONTAL_LEFT:I = 0x5

.field public static final DIRECTION_HORIZONTAL_RIGHT:I = 0x6

.field public static final DIRECTION_VERTICAL:I = 0x1

.field public static final DIRECTION_VERTICAL_DOWN:I = 0x4

.field public static final DIRECTION_VERTICAL_UP:I = 0x3

.field public static final END_MODE_CANCEL:I = 0x2

.field public static final END_MODE_MAKE_360:I = 0x0

.field public static final END_MODE_NOT_MAKE_360:I = 0x1

.field public static final END_STATUS_MAKE_360:I = 0x0

.field public static final ERROR_INVALID_DIR:I = -0x3fffffff

.field public static final MODE_PANORAMA:I = 0x0

.field public static final MODE_SCANNER:I = 0x1


# virtual methods
.method public abstract attach(Lcom/morphoinc/app/sdk/CaptureImage;[D[I)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "image",
            "cur_center",
            "attach_status"
        }
    .end annotation
.end method

.method public abstract finish()I
.end method

.method public abstract getOutputImageSize([I)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "output_size"
        }
    .end annotation
.end method

.method public abstract getVersion()Ljava/lang/String;
.end method

.method public abstract init(Lcom/morphoinc/app/sdk/InitParam;Lcom/morphoinc/app/sdk/MorphoPanoramaGP3$OnFrameCallback;)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "param",
            "frameCallback"
        }
    .end annotation
.end method

.method public abstract start()I
.end method

.method public abstract stop(Lcom/morphoinc/app/sdk/MorphoPanoramaGP3$OnResultCallback;)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "resultCallback"
        }
    .end annotation
.end method

.method public abstract stop(Lcom/morphoinc/app/sdk/MorphoPanoramaGP3$OnResultCallback;D)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "resultCallback",
            "degree"
        }
    .end annotation
.end method

.method public abstract stop(Lcom/morphoinc/app/sdk/MorphoPanoramaGP3$OnResultCallback;ID)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "resultCallback",
            "mode",
            "degree"
        }
    .end annotation
.end method
