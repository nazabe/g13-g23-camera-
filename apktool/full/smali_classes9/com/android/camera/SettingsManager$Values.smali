.class public Lcom/android/camera/SettingsManager$Values;
.super Ljava/lang/Object;
.source "SettingsManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/SettingsManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Values"
.end annotation


# instance fields
.field public overriddenValue:Ljava/lang/String;

.field public value:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 2117
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2118
    iput-object p1, p0, Lcom/android/camera/SettingsManager$Values;->value:Ljava/lang/String;

    .line 2119
    iput-object p2, p0, Lcom/android/camera/SettingsManager$Values;->overriddenValue:Ljava/lang/String;

    return-void
.end method
