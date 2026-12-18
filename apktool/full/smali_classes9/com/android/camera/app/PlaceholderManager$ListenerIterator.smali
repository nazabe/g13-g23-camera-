.class Lcom/android/camera/app/PlaceholderManager$ListenerIterator;
.super Ljava/lang/Object;
.source "PlaceholderManager.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/app/PlaceholderManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ListenerIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Lcom/android/camera/ImageTaskManager$TaskListener;",
        ">;"
    }
.end annotation


# instance fields
.field private mIndex:I

.field private mNext:Lcom/android/camera/ImageTaskManager$TaskListener;

.field final synthetic this$0:Lcom/android/camera/app/PlaceholderManager;


# direct methods
.method private constructor <init>(Lcom/android/camera/app/PlaceholderManager;)V
    .locals 0

    .line 103
    iput-object p1, p0, Lcom/android/camera/app/PlaceholderManager$ListenerIterator;->this$0:Lcom/android/camera/app/PlaceholderManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 104
    iput p1, p0, Lcom/android/camera/app/PlaceholderManager$ListenerIterator;->mIndex:I

    const/4 p1, 0x0

    .line 105
    iput-object p1, p0, Lcom/android/camera/app/PlaceholderManager$ListenerIterator;->mNext:Lcom/android/camera/ImageTaskManager$TaskListener;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/camera/app/PlaceholderManager;Lcom/android/camera/app/PlaceholderManager$1;)V
    .locals 0

    .line 103
    invoke-direct {p0, p1}, Lcom/android/camera/app/PlaceholderManager$ListenerIterator;-><init>(Lcom/android/camera/app/PlaceholderManager;)V

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 2

    .line 109
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/android/camera/app/PlaceholderManager$ListenerIterator;->mNext:Lcom/android/camera/ImageTaskManager$TaskListener;

    if-nez v0, :cond_1

    iget v0, p0, Lcom/android/camera/app/PlaceholderManager$ListenerIterator;->mIndex:I

    iget-object v1, p0, Lcom/android/camera/app/PlaceholderManager$ListenerIterator;->this$0:Lcom/android/camera/app/PlaceholderManager;

    invoke-static {v1}, Lcom/android/camera/app/PlaceholderManager;->access$100(Lcom/android/camera/app/PlaceholderManager;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 110
    iget-object v0, p0, Lcom/android/camera/app/PlaceholderManager$ListenerIterator;->this$0:Lcom/android/camera/app/PlaceholderManager;

    invoke-static {v0}, Lcom/android/camera/app/PlaceholderManager;->access$100(Lcom/android/camera/app/PlaceholderManager;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/android/camera/app/PlaceholderManager$ListenerIterator;->mIndex:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ImageTaskManager$TaskListener;

    iput-object v0, p0, Lcom/android/camera/app/PlaceholderManager$ListenerIterator;->mNext:Lcom/android/camera/ImageTaskManager$TaskListener;

    if-nez v0, :cond_0

    .line 112
    iget-object v0, p0, Lcom/android/camera/app/PlaceholderManager$ListenerIterator;->this$0:Lcom/android/camera/app/PlaceholderManager;

    invoke-static {v0}, Lcom/android/camera/app/PlaceholderManager;->access$100(Lcom/android/camera/app/PlaceholderManager;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/android/camera/app/PlaceholderManager$ListenerIterator;->mIndex:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_0

    .line 115
    :cond_1
    iget-object p0, p0, Lcom/android/camera/app/PlaceholderManager$ListenerIterator;->mNext:Lcom/android/camera/ImageTaskManager$TaskListener;

    if-eqz p0, :cond_2

    const/4 p0, 0x1

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method public next()Lcom/android/camera/ImageTaskManager$TaskListener;
    .locals 2

    .line 120
    invoke-virtual {p0}, Lcom/android/camera/app/PlaceholderManager$ListenerIterator;->hasNext()Z

    .line 121
    iget v0, p0, Lcom/android/camera/app/PlaceholderManager$ListenerIterator;->mIndex:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/camera/app/PlaceholderManager$ListenerIterator;->mIndex:I

    .line 122
    iget-object v0, p0, Lcom/android/camera/app/PlaceholderManager$ListenerIterator;->mNext:Lcom/android/camera/ImageTaskManager$TaskListener;

    const/4 v1, 0x0

    .line 123
    iput-object v1, p0, Lcom/android/camera/app/PlaceholderManager$ListenerIterator;->mNext:Lcom/android/camera/ImageTaskManager$TaskListener;

    return-object v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 0

    .line 103
    invoke-virtual {p0}, Lcom/android/camera/app/PlaceholderManager$ListenerIterator;->next()Lcom/android/camera/ImageTaskManager$TaskListener;

    move-result-object p0

    return-object p0
.end method

.method public remove()V
    .locals 0

    .line 129
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method
