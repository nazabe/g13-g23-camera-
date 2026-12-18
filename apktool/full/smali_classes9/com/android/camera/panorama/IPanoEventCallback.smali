.class public interface abstract Lcom/android/camera/panorama/IPanoEventCallback;
.super Ljava/lang/Object;
.source "IPanoEventCallback.java"


# static fields
.field public static final PANO_Error_ALL:I = 0x12c

.field public static final PANO_Error_Backward:I = 0x6f

.field public static final PANO_Error_Cannot_Match:I = 0xcb

.field public static final PANO_Error_Cannot_Stitch:I = 0xcc

.field public static final PANO_Error_Malloc_Failed:I = 0xc9

.field public static final PANO_Error_Mapping_Overflow:I = 0xcd

.field public static final PANO_Error_Move_Too_Fast:I = 0x70

.field public static final PANO_Error_Need_More_Images:I = 0xca

.field public static final PANO_Error_Not_Init:I = 0xc8

.field public static final PANO_Error_X_Axis:I = 0x64

.field public static final PANO_Error_Y_Axis:I = 0x6e

.field public static final PANO_Error_Z_Axis:I = 0x78

.field public static final PANO_MSG_BIGIMG_CB:I = 0x2

.field public static final PANO_MSG_ST_CB:I = 0x3

.field public static final PANO_MSG_THUMBNAIL_CB:I = 0x1

.field public static final PANO_Status_FINISHED:I = 0x1

.field public static final PANO_Status_OK:I = 0x0

.field public static final PANO_Warning_Backward:I = 0x1f

.field public static final PANO_Warning_Drop:I = 0x20

.field public static final PANO_Warning_Forward_Move_Fast:I = 0x21

.field public static final PANO_Warning_X_Axis:I = 0xa

.field public static final PANO_Warning_Y_Axis:I = 0x1e

.field public static final PANO_Warning_Z_Axis:I = 0x3c


# virtual methods
.method public abstract onPanoStarted()V
.end method

.method public abstract onPanoStatus(II)V
.end method
