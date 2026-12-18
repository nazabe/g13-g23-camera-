.class Lcom/android/camera/APSService$LocalBinder;
.super Landroid/os/Binder;
.source "APSService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/APSService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "LocalBinder"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/APSService;


# direct methods
.method constructor <init>(Lcom/android/camera/APSService;)V
    .locals 0

    .line 157
    iput-object p1, p0, Lcom/android/camera/APSService$LocalBinder;->this$0:Lcom/android/camera/APSService;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    return-void
.end method


# virtual methods
.method public getService()Lcom/android/camera/APSService;
    .locals 0

    .line 159
    iget-object p0, p0, Lcom/android/camera/APSService$LocalBinder;->this$0:Lcom/android/camera/APSService;

    return-object p0
.end method
