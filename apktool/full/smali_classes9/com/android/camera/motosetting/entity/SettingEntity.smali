.class public Lcom/android/camera/motosetting/entity/SettingEntity;
.super Ljava/lang/Object;
.source "SettingEntity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "CAM_SettingEntity"


# instance fields
.field public allTagsList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
