.class Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter$SectionDataObserver;
.super Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;
.source "SectionedRecyclerViewAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "SectionDataObserver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;


# direct methods
.method constructor <init>(Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;)V
    .locals 0

    .line 255
    iput-object p1, p0, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter$SectionDataObserver;->this$0:Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged()V
    .locals 0

    .line 258
    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter$SectionDataObserver;->this$0:Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;

    invoke-static {p0}, Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;->access$000(Lcom/android/camera/motosetting/adapter/SectionedRecyclerViewAdapter;)V

    return-void
.end method
