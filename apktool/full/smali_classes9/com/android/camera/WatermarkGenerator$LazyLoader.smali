.class public final Lcom/android/camera/WatermarkGenerator$LazyLoader;
.super Ljava/lang/Object;
.source "WatermarkGenerator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/WatermarkGenerator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "LazyLoader"
.end annotation


# static fields
.field private static final INSTANCE:Lcom/android/camera/WatermarkGenerator;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 114
    new-instance v0, Lcom/android/camera/WatermarkGenerator;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/camera/WatermarkGenerator;-><init>(Lcom/android/camera/WatermarkGenerator$1;)V

    sput-object v0, Lcom/android/camera/WatermarkGenerator$LazyLoader;->INSTANCE:Lcom/android/camera/WatermarkGenerator;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 116
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100()Lcom/android/camera/WatermarkGenerator;
    .locals 1

    .line 113
    sget-object v0, Lcom/android/camera/WatermarkGenerator$LazyLoader;->INSTANCE:Lcom/android/camera/WatermarkGenerator;

    return-object v0
.end method
