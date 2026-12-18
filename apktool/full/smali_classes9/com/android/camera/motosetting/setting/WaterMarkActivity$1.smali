.class Lcom/android/camera/motosetting/setting/WaterMarkActivity$1;
.super Ljava/lang/Object;
.source "WaterMarkActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/motosetting/setting/WaterMarkActivity;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/motosetting/setting/WaterMarkActivity;


# direct methods
.method constructor <init>(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)V
    .locals 0

    .line 107
    iput-object p1, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity$1;->this$0:Lcom/android/camera/motosetting/setting/WaterMarkActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    .line 0
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 0
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 115
    iget-object p2, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity$1;->this$0:Lcom/android/camera/motosetting/setting/WaterMarkActivity;

    invoke-static {p2}, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->access$000(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)Lcom/android/camera/motosetting/entity/ImageSlideshow;

    move-result-object p2

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->setSignText(Ljava/lang/String;)V

    .line 116
    iget-object p2, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity$1;->this$0:Lcom/android/camera/motosetting/setting/WaterMarkActivity;

    invoke-static {p2}, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->access$000(Lcom/android/camera/motosetting/setting/WaterMarkActivity;)Lcom/android/camera/motosetting/entity/ImageSlideshow;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/camera/motosetting/entity/ImageSlideshow;->commit()V

    .line 117
    iget-object p0, p0, Lcom/android/camera/motosetting/setting/WaterMarkActivity$1;->this$0:Lcom/android/camera/motosetting/setting/WaterMarkActivity;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/camera/motosetting/setting/WaterMarkActivity;->access$100(Lcom/android/camera/motosetting/setting/WaterMarkActivity;Ljava/lang/String;)V

    return-void
.end method
