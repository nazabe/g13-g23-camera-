.class Lcom/android/camera/APSService$BitmapOutputStream;
.super Ljava/io/ByteArrayOutputStream;
.source "APSService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/APSService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "BitmapOutputStream"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/APSService;


# direct methods
.method public constructor <init>(Lcom/android/camera/APSService;I)V
    .locals 0

    .line 830
    iput-object p1, p0, Lcom/android/camera/APSService$BitmapOutputStream;->this$0:Lcom/android/camera/APSService;

    .line 831
    invoke-direct {p0, p2}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    return-void
.end method


# virtual methods
.method public getArray()[B
    .locals 0

    .line 835
    iget-object p0, p0, Ljava/io/ByteArrayOutputStream;->buf:[B

    return-object p0
.end method
