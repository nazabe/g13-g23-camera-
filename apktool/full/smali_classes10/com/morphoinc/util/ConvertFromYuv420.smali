.class public Lcom/morphoinc/util/ConvertFromYuv420;
.super Ljava/lang/Object;
.source "ConvertFromYuv420.java"

# interfaces
.implements Lcom/morphoinc/util/IImage2BytesConverter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/morphoinc/util/ConvertFromYuv420$ConvertFromYuv420Null;
    }
.end annotation


# instance fields
.field private mImage2BytesConverter:Lcom/morphoinc/util/IImage2BytesConverter;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v0, Lcom/morphoinc/util/ConvertFromYuv420$ConvertFromYuv420Null;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/morphoinc/util/ConvertFromYuv420$ConvertFromYuv420Null;-><init>(Lcom/morphoinc/util/ConvertFromYuv420;Lcom/morphoinc/util/ConvertFromYuv420$1;)V

    iput-object v0, p0, Lcom/morphoinc/util/ConvertFromYuv420;->mImage2BytesConverter:Lcom/morphoinc/util/IImage2BytesConverter;

    return-void
.end method

.method static synthetic access$100(Lcom/morphoinc/util/ConvertFromYuv420;)Lcom/morphoinc/util/IImage2BytesConverter;
    .locals 0

    .line 14
    iget-object p0, p0, Lcom/morphoinc/util/ConvertFromYuv420;->mImage2BytesConverter:Lcom/morphoinc/util/IImage2BytesConverter;

    return-object p0
.end method

.method static synthetic access$102(Lcom/morphoinc/util/ConvertFromYuv420;Lcom/morphoinc/util/IImage2BytesConverter;)Lcom/morphoinc/util/IImage2BytesConverter;
    .locals 0

    .line 14
    iput-object p1, p0, Lcom/morphoinc/util/ConvertFromYuv420;->mImage2BytesConverter:Lcom/morphoinc/util/IImage2BytesConverter;

    return-object p1
.end method


# virtual methods
.method public image2bytes(Landroid/media/Image;)[B
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "image"
        }
    .end annotation

    .line 23
    iget-object p0, p0, Lcom/morphoinc/util/ConvertFromYuv420;->mImage2BytesConverter:Lcom/morphoinc/util/IImage2BytesConverter;

    invoke-interface {p0, p1}, Lcom/morphoinc/util/IImage2BytesConverter;->image2bytes(Landroid/media/Image;)[B

    move-result-object p0

    return-object p0
.end method
