.class public Lcom/android/camera/SettingsManager$SettingState;
.super Ljava/lang/Object;
.source "SettingsManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/SettingsManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SettingState"
.end annotation


# instance fields
.field public key:Ljava/lang/String;

.field public values:Lcom/android/camera/SettingsManager$Values;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/android/camera/SettingsManager$Values;)V
    .locals 0

    .line 2127
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2128
    iput-object p1, p0, Lcom/android/camera/SettingsManager$SettingState;->key:Ljava/lang/String;

    .line 2129
    iput-object p2, p0, Lcom/android/camera/SettingsManager$SettingState;->values:Lcom/android/camera/SettingsManager$Values;

    return-void
.end method
