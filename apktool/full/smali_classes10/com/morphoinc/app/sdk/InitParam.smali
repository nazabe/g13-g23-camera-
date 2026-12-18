.class public Lcom/morphoinc/app/sdk/InitParam;
.super Ljava/lang/Object;
.source "InitParam.java"


# instance fields
.field public aov_gain:D

.field public aovx:D

.field public aovy:D

.field public aspect_ratio_gain:D

.field public direction:I

.field public distortion_k1:D

.field public distortion_k2:D

.field public distortion_k3:D

.field public distortion_k4:D

.field public draw_threshold:D

.field public fast_warning:D

.field public goal_angle:D

.field public input_format:Ljava/lang/String;

.field public input_height:I

.field public input_width:I

.field public motion_detection_mode:I

.field public noiseReductionStrength:I

.field public output_format:Ljava/lang/String;

.field public output_rotation:I

.field public preview_img_height:I

.field public preview_img_width:I

.field public projection_mode:I

.field public reverse_error:D

.field public reverse_warning:D

.field public rotation_ratio:D

.field public sensor_mode:I

.field public sensor_rotation:I

.field public sensor_use_mode:I

.field public shrink_ratio:D

.field public too_far_error:D

.field public too_far_warning:D

.field public unsharpStrength:I

.field public use_deform:I

.field public use_deghost:I

.field public zrotation_coeff:D


# direct methods
.method public constructor <init>()V
    .locals 6

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide v0, 0x4076800000000000L    # 360.0

    .line 12
    iput-wide v0, p0, Lcom/morphoinc/app/sdk/InitParam;->goal_angle:D

    const/16 v0, 0x5a

    .line 15
    iput v0, p0, Lcom/morphoinc/app/sdk/InitParam;->sensor_rotation:I

    const/4 v0, 0x1

    .line 16
    iput v0, p0, Lcom/morphoinc/app/sdk/InitParam;->sensor_mode:I

    const-wide/high16 v1, 0x401e000000000000L    # 7.5

    .line 18
    iput-wide v1, p0, Lcom/morphoinc/app/sdk/InitParam;->shrink_ratio:D

    const/4 v1, 0x0

    .line 20
    iput v1, p0, Lcom/morphoinc/app/sdk/InitParam;->use_deform:I

    .line 21
    iput v0, p0, Lcom/morphoinc/app/sdk/InitParam;->use_deghost:I

    .line 22
    iput v1, p0, Lcom/morphoinc/app/sdk/InitParam;->projection_mode:I

    const-wide v2, 0x3feccccccccccccdL    # 0.9

    .line 25
    iput-wide v2, p0, Lcom/morphoinc/app/sdk/InitParam;->zrotation_coeff:D

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    .line 26
    iput-wide v2, p0, Lcom/morphoinc/app/sdk/InitParam;->draw_threshold:D

    const-wide/16 v4, 0x0

    .line 27
    iput-wide v4, p0, Lcom/morphoinc/app/sdk/InitParam;->distortion_k1:D

    .line 28
    iput-wide v4, p0, Lcom/morphoinc/app/sdk/InitParam;->distortion_k2:D

    .line 29
    iput-wide v4, p0, Lcom/morphoinc/app/sdk/InitParam;->distortion_k3:D

    .line 30
    iput-wide v4, p0, Lcom/morphoinc/app/sdk/InitParam;->distortion_k4:D

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    .line 31
    iput-wide v4, p0, Lcom/morphoinc/app/sdk/InitParam;->rotation_ratio:D

    .line 32
    iput-wide v4, p0, Lcom/morphoinc/app/sdk/InitParam;->aspect_ratio_gain:D

    .line 33
    iput-wide v4, p0, Lcom/morphoinc/app/sdk/InitParam;->aov_gain:D

    .line 35
    iput v0, p0, Lcom/morphoinc/app/sdk/InitParam;->sensor_use_mode:I

    .line 36
    iput v0, p0, Lcom/morphoinc/app/sdk/InitParam;->motion_detection_mode:I

    .line 37
    iput v1, p0, Lcom/morphoinc/app/sdk/InitParam;->noiseReductionStrength:I

    .line 38
    iput v1, p0, Lcom/morphoinc/app/sdk/InitParam;->unsharpStrength:I

    .line 40
    iput-wide v2, p0, Lcom/morphoinc/app/sdk/InitParam;->reverse_warning:D

    .line 41
    iput-wide v4, p0, Lcom/morphoinc/app/sdk/InitParam;->reverse_error:D

    .line 42
    iput-wide v2, p0, Lcom/morphoinc/app/sdk/InitParam;->too_far_warning:D

    .line 43
    iput-wide v4, p0, Lcom/morphoinc/app/sdk/InitParam;->too_far_error:D

    const-wide v0, 0x3fb999999999999aL    # 0.1

    .line 44
    iput-wide v0, p0, Lcom/morphoinc/app/sdk/InitParam;->fast_warning:D

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 3

    .line 51
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "InitParam{input_format=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/morphoinc/app/sdk/InitParam;->input_format:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", output_format=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/morphoinc/app/sdk/InitParam;->output_format:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", direction="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/morphoinc/app/sdk/InitParam;->direction:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", input_width="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/morphoinc/app/sdk/InitParam;->input_width:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", input_height="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/morphoinc/app/sdk/InitParam;->input_height:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", aovx="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/morphoinc/app/sdk/InitParam;->aovx:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", aovy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/morphoinc/app/sdk/InitParam;->aovy:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", output_rotation="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", goal_angle="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/morphoinc/app/sdk/InitParam;->goal_angle:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", preview_img_width="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/morphoinc/app/sdk/InitParam;->preview_img_width:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", preview_img_height="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/morphoinc/app/sdk/InitParam;->preview_img_height:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", sensor_rotation="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/morphoinc/app/sdk/InitParam;->sensor_rotation:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", sensor_mode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/morphoinc/app/sdk/InitParam;->sensor_mode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", shrink_ratio="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/morphoinc/app/sdk/InitParam;->shrink_ratio:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", use_deform="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/morphoinc/app/sdk/InitParam;->use_deform:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", use_deghost="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/morphoinc/app/sdk/InitParam;->use_deghost:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", projection_mode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/morphoinc/app/sdk/InitParam;->projection_mode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", zrotation_coeff="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/morphoinc/app/sdk/InitParam;->zrotation_coeff:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", draw_threshold="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/morphoinc/app/sdk/InitParam;->draw_threshold:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", distortion_k1="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/morphoinc/app/sdk/InitParam;->distortion_k1:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", distortion_k2="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/morphoinc/app/sdk/InitParam;->distortion_k2:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", distortion_k3="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/morphoinc/app/sdk/InitParam;->distortion_k3:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", distortion_k4="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/morphoinc/app/sdk/InitParam;->distortion_k4:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", rotation_ratio="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/morphoinc/app/sdk/InitParam;->rotation_ratio:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", aspect_ratio_gain="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/morphoinc/app/sdk/InitParam;->aspect_ratio_gain:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", aov_gain="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/morphoinc/app/sdk/InitParam;->aov_gain:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", sensor_use_mode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/morphoinc/app/sdk/InitParam;->sensor_use_mode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", motion_detection_mode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/morphoinc/app/sdk/InitParam;->motion_detection_mode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", noiseReductionStrength="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/morphoinc/app/sdk/InitParam;->noiseReductionStrength:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", unsharpStrength="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/morphoinc/app/sdk/InitParam;->unsharpStrength:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", reverse_warning="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/morphoinc/app/sdk/InitParam;->reverse_warning:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", reverse_error="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/morphoinc/app/sdk/InitParam;->reverse_error:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", too_far_warning="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/morphoinc/app/sdk/InitParam;->too_far_warning:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", too_far_error="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/morphoinc/app/sdk/InitParam;->too_far_error:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", fast_warning="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/morphoinc/app/sdk/InitParam;->fast_warning:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
