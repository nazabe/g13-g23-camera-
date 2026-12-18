.class Lcom/android/camera/qrcode/result/WifiResultHandler$1;
.super Ljava/lang/Object;
.source "WifiResultHandler.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/qrcode/result/WifiResultHandler;->saveWifi(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/qrcode/result/WifiResultHandler;

.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$hasSaved:Z


# direct methods
.method constructor <init>(Lcom/android/camera/qrcode/result/WifiResultHandler;ZLandroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 116
    iput-object p1, p0, Lcom/android/camera/qrcode/result/WifiResultHandler$1;->this$0:Lcom/android/camera/qrcode/result/WifiResultHandler;

    iput-boolean p2, p0, Lcom/android/camera/qrcode/result/WifiResultHandler$1;->val$hasSaved:Z

    iput-object p3, p0, Lcom/android/camera/qrcode/result/WifiResultHandler$1;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 119
    iget-boolean v0, p0, Lcom/android/camera/qrcode/result/WifiResultHandler$1;->val$hasSaved:Z

    if-nez v0, :cond_0

    .line 120
    iget-object p0, p0, Lcom/android/camera/qrcode/result/WifiResultHandler$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const v0, 0x7f1209bc

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_0
    return-void
.end method
