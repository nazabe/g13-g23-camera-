.class public final synthetic Lcom/android/camera/CameraActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/camera/CameraActivity;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/android/camera/CameraActivity;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/camera/CameraActivity$$ExternalSyntheticLambda1;->f$0:Lcom/android/camera/CameraActivity;

    iput-boolean p2, p0, Lcom/android/camera/CameraActivity$$ExternalSyntheticLambda1;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/android/camera/CameraActivity$$ExternalSyntheticLambda1;->f$0:Lcom/android/camera/CameraActivity;

    iget-boolean p0, p0, Lcom/android/camera/CameraActivity$$ExternalSyntheticLambda1;->f$1:Z

    invoke-static {v0, p0}, Lcom/android/camera/CameraActivity;->$r8$lambda$i25AZILKNNPW4y4bx4eEZ5Vv-VY(Lcom/android/camera/CameraActivity;Z)V

    return-void
.end method
