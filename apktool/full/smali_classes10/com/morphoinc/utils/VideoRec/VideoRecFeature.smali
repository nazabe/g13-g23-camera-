.class public Lcom/morphoinc/utils/VideoRec/VideoRecFeature;
.super Ljava/lang/Object;
.source "VideoRecFeature.java"


# static fields
.field public static final FEATURE_VIDEO_REC:Z = true

.field public static final enable_rec:Z = false


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isEnableVideoRec()Z
    .locals 1

    .line 19
    invoke-static {}, Lcom/morphoinc/utils/VideoRec/VideoRecFeature;->isSupportVideoRec()Z

    const/4 v0, 0x0

    return v0
.end method

.method public static isSupportVideoRec()Z
    .locals 1

    .line 13
    invoke-static {}, Lcom/morphoinc/utils/os/BuildUtil;->isOverJellyBeanMr2()Z

    move-result v0

    return v0
.end method
