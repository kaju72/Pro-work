# classes13.dex

.class public Lio/agora/rtc/internal/DeviceUtils;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final CPU_FILTER:Ljava/io/FileFilter;

.field public static final DEVICE_INFO_UNKNOWN:I = -0x1

.field private static final H264_HW_BLACKLIST:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "DeviceUtils"


# direct methods
.method public static constructor <clinit>()V
    .registers 8

    const-string v0, "SAMSUNG-SGH-I337"

    const-string v1, "Nexus 7"

    const-string v2, "Nexus 4"

    const-string v3, "P6-C00"

    const-string v4, "HM 2A"

    const-string v5, "XT105"

    const-string v6, "XT109"

    const-string v7, "XT1060"

    .line 1
    filled-new-array/range {v0 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/agora/rtc/internal/DeviceUtils;->H264_HW_BLACKLIST:[Ljava/lang/String;

    .line 2
    new-instance v0, Lio/agora/rtc/internal/DeviceUtils$1;

    invoke-direct {v0}, Lio/agora/rtc/internal/DeviceUtils$1;-><init>()V

    sput-object v0, Lio/agora/rtc/internal/DeviceUtils;->CPU_FILTER:Ljava/io/FileFilter;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static buildDeviceId()Ljava/lang/String;
    .registers 5

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Landroid/os/Build;->PRODUCT:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "os.version"

    invoke-static {v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_42

    .line 2
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 3
    :cond_42
    sget-object v1, Landroid/os/Build;->ID:Ljava/lang/String;

    const-string v3, ".*[A-Z][A-M][0-9]$"

    .line 4
    invoke-static {v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    .line 5
    invoke-virtual {v3, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 6
    sget-object v3, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    const-string v4, "samsung"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6b

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const-string v3, "cs02"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6b

    .line 7
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    :cond_6b
    return-object v0
.end method

.method private static extractValue([BI)I
    .registers 5

    .line 1
    :goto_0
    array-length v0, p0

    if-ge p1, v0, :cond_30

    aget-byte v0, p0, p1

    const/16 v1, 0xa

    if-eq v0, v1, :cond_30

    .line 2
    aget-byte v0, p0, p1

    invoke-static {v0}, Ljava/lang/Character;->isDigit(I)Z

    move-result v0

    if-eqz v0, :cond_2d

    add-int/lit8 v0, p1, 0x1

    .line 3
    :goto_13
    array-length v1, p0

    if-ge v0, v1, :cond_21

    aget-byte v1, p0, v0

    invoke-static {v1}, Ljava/lang/Character;->isDigit(I)Z

    move-result v1

    if-eqz v1, :cond_21

    add-int/lit8 v0, v0, 0x1

    goto :goto_13

    .line 4
    :cond_21
    new-instance v1, Ljava/lang/String;

    const/4 v2, 0x0

    sub-int/2addr v0, p1

    invoke-direct {v1, p0, v2, p1, v0}, Ljava/lang/String;-><init>([BIII)V

    .line 5
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    return p0

    :cond_2d
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_30
    const/4 p0, -0x1

    return p0
.end method

.method public static getCPUMaxFreqKHz()I
    .registers 9

    const/4 v0, 0x0

    const/4 v1, -0x1

    const/4 v2, 0x0

    const/4 v3, -0x1

    .line 1
    :goto_4
    :try_start_4
    invoke-static {}, Lio/agora/rtc/internal/DeviceUtils;->getNumberOfCPUCores()I

    move-result v4

    if-ge v2, v4, :cond_68

    .line 2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "/sys/devices/system/cpu/cpu"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "/cpufreq/cpuinfo_max_freq"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 3
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 4
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_65

    const/16 v4, 0x80

    new-array v6, v4, [B

    .line 5
    new-instance v7, Ljava/io/FileInputStream;

    invoke-direct {v7, v5}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_34
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_34} :catch_86

    .line 6
    :try_start_34
    invoke-virtual {v7, v6}, Ljava/io/FileInputStream;->read([B)I

    const/4 v5, 0x0

    .line 7
    :goto_38
    aget-byte v8, v6, v5

    invoke-static {v8}, Ljava/lang/Character;->isDigit(I)Z

    move-result v8

    if-eqz v8, :cond_45

    if-ge v5, v4, :cond_45

    add-int/lit8 v5, v5, 0x1

    goto :goto_38

    .line 8
    :cond_45
    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, v6, v0, v5}, Ljava/lang/String;-><init>([BII)V

    .line 9
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 10
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-le v5, v3, :cond_5c

    .line 11
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v3
    :try_end_5c
    .catch Ljava/lang/NumberFormatException; {:try_start_34 .. :try_end_5c} :catch_5c
    .catchall {:try_start_34 .. :try_end_5c} :catchall_60

    .line 12
    :catch_5c
    :cond_5c
    :try_start_5c
    invoke-virtual {v7}, Ljava/io/FileInputStream;->close()V

    goto :goto_65

    :catchall_60
    move-exception v0

    invoke-virtual {v7}, Ljava/io/FileInputStream;->close()V

    .line 13
    throw v0

    :cond_65
    :goto_65
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_68
    if-ne v3, v1, :cond_85

    .line 14
    new-instance v0, Ljava/io/FileInputStream;

    const-string v2, "/proc/cpuinfo"

    invoke-direct {v0, v2}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_71
    .catch Ljava/io/IOException; {:try_start_5c .. :try_end_71} :catch_86

    :try_start_71
    const-string v2, "cpu MHz"

    .line 15
    invoke-static {v2, v0}, Lio/agora/rtc/internal/DeviceUtils;->parseFileForValue(Ljava/lang/String;Ljava/io/FileInputStream;)I

    move-result v2
    :try_end_77
    .catchall {:try_start_71 .. :try_end_77} :catchall_80

    mul-int/lit16 v2, v2, 0x3e8

    if-le v2, v3, :cond_7c

    move v3, v2

    .line 16
    :cond_7c
    :try_start_7c
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    goto :goto_85

    :catchall_80
    move-exception v2

    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 17
    throw v2
    :try_end_85
    .catch Ljava/io/IOException; {:try_start_7c .. :try_end_85} :catch_86

    :cond_85
    :goto_85
    move v1, v3

    :catch_86
    return v1
.end method

.method private static getCoresFromCPUFileList()I
    .registers 2

    new-instance v0, Ljava/io/File;

    const-string v1, "/sys/devices/system/cpu"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sget-object v1, Lio/agora/rtc/internal/DeviceUtils;->CPU_FILTER:Ljava/io/FileFilter;

    invoke-virtual {v0, v1}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object v0

    array-length v0, v0

    return v0
.end method

.method private static getCoresFromFileInfo(Ljava/lang/String;)I
    .registers 5

    const-string v0, "close file stream"

    const-string v1, "DeviceUtils"

    const/4 v2, 0x0

    .line 1
    :try_start_5
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_a} :catch_39
    .catchall {:try_start_5 .. :try_end_a} :catchall_2d

    .line 2
    :try_start_a
    new-instance p0, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-direct {v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p0, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 3
    invoke-virtual {p0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    .line 4
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 5
    invoke-static {p0}, Lio/agora/rtc/internal/DeviceUtils;->getCoresFromFileString(Ljava/lang/String;)I

    move-result p0
    :try_end_1f
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_1f} :catch_2b
    .catchall {:try_start_a .. :try_end_1f} :catchall_28

    .line 6
    :try_start_1f
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_22
    .catch Ljava/io/IOException; {:try_start_1f .. :try_end_22} :catch_23

    goto :goto_27

    :catch_23
    move-exception v2

    .line 7
    invoke-static {v1, v0, v2}, Lio/agora/rtc/internal/Logging;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_27
    return p0

    :catchall_28
    move-exception p0

    move-object v2, v3

    goto :goto_2e

    :catch_2b
    move-object v2, v3

    goto :goto_3a

    :catchall_2d
    move-exception p0

    :goto_2e
    if-eqz v2, :cond_38

    .line 8
    :try_start_30
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_33
    .catch Ljava/io/IOException; {:try_start_30 .. :try_end_33} :catch_34

    goto :goto_38

    :catch_34
    move-exception v2

    .line 9
    invoke-static {v1, v0, v2}, Lio/agora/rtc/internal/Logging;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 10
    :cond_38
    :goto_38
    throw p0

    :catch_39
    nop

    :goto_3a
    const/4 p0, -0x1

    if-eqz v2, :cond_45

    .line 11
    :try_start_3d
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_40
    .catch Ljava/io/IOException; {:try_start_3d .. :try_end_40} :catch_41

    goto :goto_45

    :catch_41
    move-exception v2

    .line 12
    invoke-static {v1, v0, v2}, Lio/agora/rtc/internal/Logging;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_45
    :goto_45
    return p0
.end method

.method private static getCoresFromFileString(Ljava/lang/String;)I
    .registers 2

    if-eqz p0, :cond_1b

    const-string v0, "0-[\\d]+$"

    .line 1
    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_1b

    :cond_b
    const/4 v0, 0x2

    .line 2
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    return p0

    :cond_1b
    :goto_1b
    const/4 p0, -0x1

    return p0
.end method

.method public static getCpuABI()Ljava/lang/String;
    .registers 1

    sget-object v0, Landroid/os/Build;->CPU_ABI:Ljava/lang/String;

    return-object v0
.end method

.method public static getCpuName()Ljava/lang/String;
    .registers 8

    const-string v0, "failed to close proc file"

    const-string v1, "DeviceUtils"

    const/4 v2, 0x0

    .line 1
    :try_start_5
    new-instance v3, Ljava/io/FileReader;

    const-string v4, "/proc/cpuinfo"

    invoke-direct {v3, v4}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V
    :try_end_c
    .catch Ljava/io/FileNotFoundException; {:try_start_5 .. :try_end_c} :catch_48
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_c} :catch_3b
    .catchall {:try_start_5 .. :try_end_c} :catchall_36

    .line 2
    :try_start_c
    new-instance v4, Ljava/io/BufferedReader;

    invoke-direct {v4, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 3
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4

    const-string v5, ":\\s+"

    const/4 v6, 0x2

    .line 4
    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    .line 5
    :goto_1d
    array-length v6, v4

    if-ge v5, v6, :cond_23

    add-int/lit8 v5, v5, 0x1

    goto :goto_1d

    .line 6
    :cond_23
    invoke-virtual {v3}, Ljava/io/Reader;->close()V

    const/4 v5, 0x1

    .line 7
    aget-object v2, v4, v5
    :try_end_29
    .catch Ljava/io/FileNotFoundException; {:try_start_c .. :try_end_29} :catch_34
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_29} :catch_32
    .catchall {:try_start_c .. :try_end_29} :catchall_5a

    .line 8
    :try_start_29
    invoke-virtual {v3}, Ljava/io/Reader;->close()V
    :try_end_2c
    .catch Ljava/io/IOException; {:try_start_29 .. :try_end_2c} :catch_2d

    goto :goto_31

    :catch_2d
    move-exception v3

    .line 9
    invoke-static {v1, v0, v3}, Lio/agora/rtc/internal/Logging;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_31
    return-object v2

    :catch_32
    move-exception v4

    goto :goto_3d

    :catch_34
    move-exception v4

    goto :goto_4a

    :catchall_36
    move-exception v3

    move-object v7, v3

    move-object v3, v2

    move-object v2, v7

    goto :goto_5b

    :catch_3b
    move-exception v4

    move-object v3, v2

    :goto_3d
    :try_start_3d
    const-string v5, "getCpuName failed,"

    .line 10
    invoke-static {v1, v5, v4}, Lio/agora/rtc/internal/Logging;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_42
    .catchall {:try_start_3d .. :try_end_42} :catchall_5a

    if-eqz v3, :cond_59

    .line 11
    :try_start_44
    invoke-virtual {v3}, Ljava/io/Reader;->close()V
    :try_end_47
    .catch Ljava/io/IOException; {:try_start_44 .. :try_end_47} :catch_55

    goto :goto_59

    :catch_48
    move-exception v4

    move-object v3, v2

    :goto_4a
    :try_start_4a
    const-string v5, "getCpuName failed, no /proc/cpuinfo found in system"

    .line 12
    invoke-static {v1, v5, v4}, Lio/agora/rtc/internal/Logging;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_4f
    .catchall {:try_start_4a .. :try_end_4f} :catchall_5a

    if-eqz v3, :cond_59

    .line 13
    :try_start_51
    invoke-virtual {v3}, Ljava/io/Reader;->close()V
    :try_end_54
    .catch Ljava/io/IOException; {:try_start_51 .. :try_end_54} :catch_55

    goto :goto_59

    :catch_55
    move-exception v3

    .line 14
    invoke-static {v1, v0, v3}, Lio/agora/rtc/internal/Logging;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_59
    :goto_59
    return-object v2

    :catchall_5a
    move-exception v2

    :goto_5b
    if-eqz v3, :cond_65

    .line 15
    :try_start_5d
    invoke-virtual {v3}, Ljava/io/Reader;->close()V
    :try_end_60
    .catch Ljava/io/IOException; {:try_start_5d .. :try_end_60} :catch_61

    goto :goto_65

    :catch_61
    move-exception v3

    .line 16
    invoke-static {v1, v0, v3}, Lio/agora/rtc/internal/Logging;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 17
    :cond_65
    :goto_65
    throw v2
.end method

.method public static getDeviceInfo()Ljava/lang/String;
    .registers 3

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Landroid/os/Build;->HARDWARE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_26

    .line 2
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    :cond_26
    return-object v0
.end method

.method public static getNumberOfCPUCores()I
    .registers 2

    const/4 v0, -0x1

    :try_start_1
    const-string v1, "/sys/devices/system/cpu/possible"

    .line 1
    invoke-static {v1}, Lio/agora/rtc/internal/DeviceUtils;->getCoresFromFileInfo(Ljava/lang/String;)I

    move-result v1

    if-ne v1, v0, :cond_f

    const-string v1, "/sys/devices/system/cpu/present"

    .line 2
    invoke-static {v1}, Lio/agora/rtc/internal/DeviceUtils;->getCoresFromFileInfo(Ljava/lang/String;)I

    move-result v1

    :cond_f
    if-ne v1, v0, :cond_16

    .line 3
    invoke-static {}, Lio/agora/rtc/internal/DeviceUtils;->getCoresFromCPUFileList()I

    move-result v0
    :try_end_15
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_15} :catch_17
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_15} :catch_17

    goto :goto_17

    :cond_16
    move v0, v1

    :catch_17
    :goto_17
    return v0
.end method

.method public static getNumberOfCameras(Landroid/content/Context;)I
    .registers 1

    invoke-static {p0}, Lio/agora/rtc/utils/CameraUtils;->getNumberOfCameras(Landroid/content/Context;)I

    move-result p0

    return p0
.end method

.method public static getRecommendedEncoderType()I
    .registers 3

    .line 1
    sget-object v0, Lio/agora/rtc/internal/DeviceUtils;->H264_HW_BLACKLIST:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 2
    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Model: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " has black listed H.264 encoder."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DeviceUtils"

    invoke-static {v1, v0}, Lio/agora/rtc/internal/Logging;->w(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    return v0

    :cond_2b
    const/4 v0, 0x0

    return v0
.end method

.method public static getSystemInfo()Ljava/lang/String;
    .registers 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Android/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static parseFileForValue(Ljava/lang/String;Ljava/io/FileInputStream;)I
    .registers 8

    const/16 v0, 0x400

    new-array v0, v0, [B

    .line 1
    :try_start_4
    invoke-virtual {p1, v0}, Ljava/io/FileInputStream;->read([B)I

    move-result p1

    const/4 v1, 0x0

    :goto_9
    if-ge v1, p1, :cond_3a

    .line 2
    aget-byte v2, v0, v1

    const/16 v3, 0xa

    if-eq v2, v3, :cond_13

    if-nez v1, :cond_37

    .line 3
    :cond_13
    aget-byte v2, v0, v1

    if-ne v2, v3, :cond_19

    add-int/lit8 v1, v1, 0x1

    :cond_19
    move v2, v1

    :goto_1a
    if-ge v2, p1, :cond_37

    sub-int v3, v2, v1

    .line 4
    aget-byte v4, v0, v2

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-eq v4, v5, :cond_27

    goto :goto_37

    .line 5
    :cond_27
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    if-ne v3, v4, :cond_34

    .line 6
    invoke-static {v0, v2}, Lio/agora/rtc/internal/DeviceUtils;->extractValue([BI)I

    move-result p0
    :try_end_33
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_33} :catch_3a
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_33} :catch_3a

    return p0

    :cond_34
    add-int/lit8 v2, v2, 0x1

    goto :goto_1a

    :cond_37
    :goto_37
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :catch_3a
    :cond_3a
    const/4 p0, -0x1

    return p0
.end method

.method public static selectFrontCamera(Landroid/content/Context;)I
    .registers 1

    invoke-static {p0}, Lio/agora/rtc/utils/CameraUtils;->selectFrontCamera(Landroid/content/Context;)I

    move-result p0

    return p0
.end method
