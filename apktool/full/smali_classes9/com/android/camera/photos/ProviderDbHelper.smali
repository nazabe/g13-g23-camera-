.class public final Lcom/android/camera/photos/ProviderDbHelper;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "ProviderDbHelper.java"


# static fields
.field private static final DATABASE_VERSION:I = 0x2

.field private static final NAME:Ljava/lang/String; = "provider_db_helper"

.field private static volatile helper:Lcom/android/camera/photos/ProviderDbHelper;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x2

    const-string v2, "provider_db_helper"

    .line 29
    invoke-direct {p0, p1, v2, v0, v1}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    return-void
.end method

.method public static get(Landroid/content/Context;)Lcom/android/camera/photos/ProviderDbHelper;
    .locals 2

    .line 17
    sget-object v0, Lcom/android/camera/photos/ProviderDbHelper;->helper:Lcom/android/camera/photos/ProviderDbHelper;

    if-nez v0, :cond_1

    .line 18
    const-class v0, Lcom/android/camera/photos/ProviderDbHelper;

    monitor-enter v0

    .line 19
    :try_start_0
    sget-object v1, Lcom/android/camera/photos/ProviderDbHelper;->helper:Lcom/android/camera/photos/ProviderDbHelper;

    if-nez v1, :cond_0

    .line 20
    new-instance v1, Lcom/android/camera/photos/ProviderDbHelper;

    invoke-direct {v1, p0}, Lcom/android/camera/photos/ProviderDbHelper;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/android/camera/photos/ProviderDbHelper;->helper:Lcom/android/camera/photos/ProviderDbHelper;

    .line 22
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 25
    :cond_1
    :goto_0
    sget-object p0, Lcom/android/camera/photos/ProviderDbHelper;->helper:Lcom/android/camera/photos/ProviderDbHelper;

    return-object p0
.end method


# virtual methods
.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 0

    .line 34
    invoke-static {}, Lcom/android/camera/photos/TypeIdTable;->getCreateSql()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 1

    :goto_0
    if-ge p2, p3, :cond_1

    const/4 p0, 0x1

    if-eq p2, p0, :cond_0

    goto :goto_0

    :cond_0
    const-string p0, "type_uri"

    const/4 v0, 0x0

    .line 43
    invoke-virtual {p1, p0, v0, v0}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
