.class public Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext$LineInfo;
.super Ljava/lang/Object;
.source "NvAndroidTextLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LineInfo"
.end annotation


# instance fields
.field public lineLeft:F

.field public lineRight:F


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 468
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 470
    iput v0, p0, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext$LineInfo;->lineLeft:F

    .line 471
    iput v0, p0, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext$LineInfo;->lineRight:F

    return-void
.end method
