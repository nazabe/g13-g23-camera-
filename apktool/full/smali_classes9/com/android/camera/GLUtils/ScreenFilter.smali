.class public Lcom/android/camera/GLUtils/ScreenFilter;
.super Lcom/android/camera/GLUtils/BaseFilter;
.source "ScreenFilter.java"


# static fields
.field private static frag:Ljava/lang/String; = "precision mediump float;\n\nvarying vec2 aCoord;\n\nuniform sampler2D vTexture;\n\nvoid main(){\n    gl_FragColor = texture2D(vTexture, aCoord);\n}"

.field private static vertex:Ljava/lang/String; = "attribute vec4 vPosition;\nattribute vec2 vCoord;\n\nvarying vec2 aCoord;\n\nvoid main(){\n    gl_Position = vPosition;\n    aCoord = vCoord;\n}"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 30
    sget-object v0, Lcom/android/camera/GLUtils/ScreenFilter;->vertex:Ljava/lang/String;

    sget-object v1, Lcom/android/camera/GLUtils/ScreenFilter;->frag:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v1}, Lcom/android/camera/GLUtils/BaseFilter;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
