.class Lcom/android/camera/SDCard$1;
.super Landroid/content/BroadcastReceiver;
.source "SDCard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/SDCard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/SDCard;


# direct methods
.method constructor <init>(Lcom/android/camera/SDCard;)V
    .locals 0

    .line 171
    iput-object p1, p0, Lcom/android/camera/SDCard$1;->this$0:Lcom/android/camera/SDCard;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 174
    iget-object p0, p0, Lcom/android/camera/SDCard$1;->this$0:Lcom/android/camera/SDCard;

    invoke-static {p0}, Lcom/android/camera/SDCard;->access$000(Lcom/android/camera/SDCard;)V

    return-void
.end method
