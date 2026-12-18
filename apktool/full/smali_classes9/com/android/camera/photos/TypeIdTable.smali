.class final Lcom/android/camera/photos/TypeIdTable;
.super Ljava/lang/Object;
.source "TypeIdTable.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/photos/TypeIdTable$Columns;
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static getCreateSql()Ljava/lang/String;
    .locals 1

    .line 0
    const-string v0, "CREATE TABLE type_uri (media_store_id INTEGER PRIMARY KEY, special_type_id TEXT NOT NULL)"

    return-object v0
.end method
