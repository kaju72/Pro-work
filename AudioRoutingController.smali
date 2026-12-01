# classes13.dex

.class public Lio/agora/rtc/internal/AudioRoutingController;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/agora/rtc/internal/AudioRoutingController$HeadsetState;,
        Lio/agora/rtc/internal/AudioRoutingController$BTState;,
        Lio/agora/rtc/internal/AudioRoutingController$EarpieceState;,
        Lio/agora/rtc/internal/AudioRoutingController$SpeakerState;,
        Lio/agora/rtc/internal/AudioRoutingController$StopState;,
        Lio/agora/rtc/internal/AudioRoutingController$AudioRouteBaseState;,
        Lio/agora/rtc/internal/AudioRoutingController$AudioRouteState;,
        Lio/agora/rtc/internal/AudioRoutingController$EventHandler;,
        Lio/agora/rtc/internal/AudioRoutingController$BTHeadsetBroadcastReceiver;,
        Lio/agora/rtc/internal/AudioRoutingController$HeadsetBroadcastReceiver;,
        Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;
    }
.end annotation


# static fields
.field private static final BLUETOOTH:I = 0x5

.field private static final BLUETOOTH_RESET_BT_DELAY:I = 0xbb8

.field private static final BLUETOOTH_SCO_TIMEOUT_MS:I = 0xbb8

.field private static final BT_SCO_STATE_CONNECTED:I = 0x1

.field private static final BT_SCO_STATE_CONNECTING:I = 0x0

.field private static final BT_SCO_STATE_DISCONNECTED:I = 0x3

.field private static final BT_SCO_STATE_DISCONNECTING:I = 0x2

.field public static final CMD_DEFAULT_DEVICE:I = 0xa

.field public static final CMD_FORCE_TO_SPEAKER:I = 0xb

.field public static final CMD_MUTE_VIDEO_ALL:I = 0xe

.field public static final CMD_MUTE_VIDEO_LOCAL:I = 0xc

.field public static final CMD_MUTE_VIDEO_REMOTES:I = 0xd

.field private static final EARPIECE:I = 0x1

.field public static final EVT_AUDIO_ADM_ROUTING_UPDATE:I = 0x72

.field private static final EVT_BT_HEADSET_A2DP:I = 0x2

.field private static final EVT_BT_HEADSET_HFP:I = 0x4

.field private static final EVT_BT_SCO:I = 0x3

.field private static final EVT_HEADSET:I = 0x1

.field public static final EVT_PHONE_STATE_CHANGED:I = 0x16

.field public static final EVT_USING_COMM_PARAMETERS:I = 0x70

.field public static final EVT_USING_NORM_PARAMETERS:I = 0x71

.field private static final HEADSET:I = 0x0

.field private static final MAX_SCO_CONNECT_ATTEMPS:I = 0x3

.field public static final OFF:I = 0x0

.field public static final ON:I = 0x1

.field private static final SPEAKER:I = 0x3

.field private static final STOP:I = 0x4

.field private static final TAG:Ljava/lang/String; = "AudioRoute"

.field public static final UNSET:I = -0x1


# instance fields
.field private final TryConnectBtScoRunnable:Ljava/lang/Runnable;

.field private final TrytoResetBTRunnable:Ljava/lang/Runnable;

.field public am:Landroid/media/AudioManager;

.field private dynamic_timeout:I

.field private mA2dpEnable:Z

.field private mAvailDevices:Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;

.field private mBTAdapter:Landroid/bluetooth/BluetoothAdapter;

.field private mBTHeadset:Landroid/bluetooth/BluetoothHeadset;

.field private mBTHeadsetListener:Landroid/bluetooth/BluetoothProfile$ServiceListener;

.field private mBTHeadsetReceiver:Lio/agora/rtc/internal/AudioRoutingController$BTHeadsetBroadcastReceiver;

.field private mBTState:Lio/agora/rtc/internal/AudioRoutingController$BTState;

.field private mBtA2dp:Landroid/bluetooth/BluetoothA2dp;

.field private mBtScoState:I

.field private mChannelProfile:I

.field private mContext:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field private mEarpieceState:Lio/agora/rtc/internal/AudioRoutingController$EarpieceState;

.field private mEventHandler:Lio/agora/rtc/internal/AudioRoutingController$EventHandler;

.field private mHeadsetReceiver:Lio/agora/rtc/internal/AudioRoutingController$HeadsetBroadcastReceiver;

.field private mHeadsetState:Lio/agora/rtc/internal/AudioRoutingController$HeadsetState;

.field private mHfpDeviceId:I

.field private mHfpEnable:Z

.field private mIsBTHeadsetPlugged:Z

.field private mLastNotifiedRouting:I

.field private mListener:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lio/agora/rtc/internal/AudioRoutingListener;",
            ">;"
        }
    .end annotation
.end field

.field private mMuteLocal:Z

.field private mMuteRemotes:Z

.field private mPhoneInCall:Z

.field private mScoConnectionAttemps:I

.field private mSpeakerState:Lio/agora/rtc/internal/AudioRoutingController$SpeakerState;

.field private mState:Lio/agora/rtc/internal/AudioRoutingController$AudioRouteState;

.field private mStopState:Lio/agora/rtc/internal/AudioRoutingController$StopState;

.field private mStreamType:I

.field private mTargetRoute:I

.field private mVideoDisabled:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lio/agora/rtc/internal/AudioRoutingListener;)V
    .registers 6

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    .line 3
    iput-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mStopState:Lio/agora/rtc/internal/AudioRoutingController$StopState;

    .line 4
    iput-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mSpeakerState:Lio/agora/rtc/internal/AudioRoutingController$SpeakerState;

    .line 5
    iput-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mEarpieceState:Lio/agora/rtc/internal/AudioRoutingController$EarpieceState;

    .line 6
    iput-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTState:Lio/agora/rtc/internal/AudioRoutingController$BTState;

    .line 7
    iput-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mHeadsetState:Lio/agora/rtc/internal/AudioRoutingController$HeadsetState;

    const/4 v0, -0x1

    .line 8
    iput v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mTargetRoute:I

    const/4 v1, 0x0

    .line 9
    iput-boolean v1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mIsBTHeadsetPlugged:Z

    const/4 v2, 0x1

    .line 10
    iput-boolean v2, p0, Lio/agora/rtc/internal/AudioRoutingController;->mVideoDisabled:Z

    .line 11
    iput-boolean v1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mMuteLocal:Z

    .line 12
    iput-boolean v1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mMuteRemotes:Z

    .line 13
    iput-boolean v1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mPhoneInCall:Z

    .line 14
    iput-boolean v1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mHfpEnable:Z

    .line 15
    iput-boolean v1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mA2dpEnable:Z

    .line 16
    iput v1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mStreamType:I

    .line 17
    iput v2, p0, Lio/agora/rtc/internal/AudioRoutingController;->mChannelProfile:I

    const/4 v2, 0x3

    .line 18
    iput v2, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBtScoState:I

    .line 19
    iput v1, p0, Lio/agora/rtc/internal/AudioRoutingController;->dynamic_timeout:I

    .line 20
    iput v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mLastNotifiedRouting:I

    .line 21
    iput v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mHfpDeviceId:I

    .line 22
    new-instance v0, Lio/agora/rtc/internal/AudioRoutingController$1;

    invoke-direct {v0, p0}, Lio/agora/rtc/internal/AudioRoutingController$1;-><init>(Lio/agora/rtc/internal/AudioRoutingController;)V

    iput-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->TryConnectBtScoRunnable:Ljava/lang/Runnable;

    .line 23
    new-instance v0, Lio/agora/rtc/internal/AudioRoutingController$2;

    invoke-direct {v0, p0}, Lio/agora/rtc/internal/AudioRoutingController$2;-><init>(Lio/agora/rtc/internal/AudioRoutingController;)V

    iput-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->TrytoResetBTRunnable:Ljava/lang/Runnable;

    .line 24
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mContext:Ljava/lang/ref/WeakReference;

    .line 25
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mListener:Ljava/lang/ref/WeakReference;

    .line 26
    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->getAudioManager()Landroid/media/AudioManager;

    move-result-object p1

    iput-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    return-void
.end method

.method private QuerySpeakerStatus()I
    .registers 8

    .line 1
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->getMode()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x3

    if-eq v0, v3, :cond_17

    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->getMode()I

    move-result v0

    const/4 v4, 0x2

    if-ne v0, v4, :cond_15

    goto :goto_17

    :cond_15
    const/4 v0, 0x0

    goto :goto_18

    :cond_17
    :goto_17
    const/4 v0, 0x1

    :goto_18
    const/4 v4, 0x5

    if-eqz v0, :cond_37

    .line 2
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->isSpeakerphoneOn()Z

    move-result v0

    if-eqz v0, :cond_24

    return v3

    .line 3
    :cond_24
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->isBluetoothScoOn()Z

    move-result v0

    if-eqz v0, :cond_2d

    return v4

    .line 4
    :cond_2d
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->isWiredHeadsetOn()Z

    move-result v0

    if-eqz v0, :cond_36

    return v1

    :cond_36
    return v2

    .line 5
    :cond_37
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mContext:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    .line 6
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x18

    if-lt v5, v6, :cond_6d

    if-eqz v0, :cond_6d

    const-string v5, "media_router"

    .line 7
    invoke-virtual {v0, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/MediaRouter;

    .line 8
    invoke-virtual {v0, v2}, Landroid/media/MediaRouter;->getSelectedRoute(I)Landroid/media/MediaRouter$RouteInfo;

    move-result-object v0

    .line 9
    invoke-virtual {v0}, Landroid/media/MediaRouter$RouteInfo;->getDeviceType()I

    move-result v0

    if-ne v0, v3, :cond_5a

    return v4

    .line 10
    :cond_5a
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->isWiredHeadsetOn()Z

    move-result v0

    if-eqz v0, :cond_63

    return v1

    .line 11
    :cond_63
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->isSpeakerphoneOn()Z

    move-result v0

    if-eqz v0, :cond_6c

    return v3

    :cond_6c
    return v2

    .line 12
    :cond_6d
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->isBluetoothA2dpOn()Z

    move-result v0

    if-eqz v0, :cond_76

    return v4

    .line 13
    :cond_76
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->isWiredHeadsetOn()Z

    move-result v0

    if-eqz v0, :cond_7f

    return v1

    .line 14
    :cond_7f
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->isSpeakerphoneOn()Z

    move-result v0

    if-eqz v0, :cond_88

    return v3

    :cond_88
    return v2
.end method

.method public static synthetic access$000(Lio/agora/rtc/internal/AudioRoutingController;)V
    .registers 1

    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->tryToConnectBtSco()V

    return-void
.end method

.method public static synthetic access$100(Lio/agora/rtc/internal/AudioRoutingController;)Ljava/lang/ref/WeakReference;
    .registers 1

    iget-object p0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mListener:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method public static synthetic access$1002(Lio/agora/rtc/internal/AudioRoutingController;Z)Z
    .registers 2

    iput-boolean p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mMuteLocal:Z

    return p1
.end method

.method public static synthetic access$1102(Lio/agora/rtc/internal/AudioRoutingController;Z)Z
    .registers 2

    iput-boolean p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mMuteRemotes:Z

    return p1
.end method

.method public static synthetic access$1700(Lio/agora/rtc/internal/AudioRoutingController;)Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;
    .registers 1

    iget-object p0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mAvailDevices:Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;

    return-object p0
.end method

.method public static synthetic access$1800(Lio/agora/rtc/internal/AudioRoutingController;I)Ljava/lang/String;
    .registers 2

    invoke-direct {p0, p1}, Lio/agora/rtc/internal/AudioRoutingController;->getAudioRouteDesc(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic access$1900(Lio/agora/rtc/internal/AudioRoutingController;)V
    .registers 1

    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->notifyAudioBtProfileChanged()V

    return-void
.end method

.method public static synthetic access$200(Lio/agora/rtc/internal/AudioRoutingController;)I
    .registers 1

    iget p0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mHfpDeviceId:I

    return p0
.end method

.method public static synthetic access$2000(Lio/agora/rtc/internal/AudioRoutingController;)Z
    .registers 1

    iget-boolean p0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mA2dpEnable:Z

    return p0
.end method

.method public static synthetic access$2002(Lio/agora/rtc/internal/AudioRoutingController;Z)Z
    .registers 2

    iput-boolean p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mA2dpEnable:Z

    return p1
.end method

.method public static synthetic access$202(Lio/agora/rtc/internal/AudioRoutingController;I)I
    .registers 2

    iput p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mHfpDeviceId:I

    return p1
.end method

.method public static synthetic access$2100(Lio/agora/rtc/internal/AudioRoutingController;)I
    .registers 1

    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->getBtDeviceList()I

    move-result p0

    return p0
.end method

.method public static synthetic access$2200(Lio/agora/rtc/internal/AudioRoutingController;)Z
    .registers 1

    iget-boolean p0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mPhoneInCall:Z

    return p0
.end method

.method public static synthetic access$2202(Lio/agora/rtc/internal/AudioRoutingController;Z)Z
    .registers 2

    iput-boolean p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mPhoneInCall:Z

    return p1
.end method

.method public static synthetic access$2300(Lio/agora/rtc/internal/AudioRoutingController;)V
    .registers 1

    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->checkAndUpdateRouteAfterCall()V

    return-void
.end method

.method public static synthetic access$2400(Lio/agora/rtc/internal/AudioRoutingController;)I
    .registers 1

    iget p0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mStreamType:I

    return p0
.end method

.method public static synthetic access$2402(Lio/agora/rtc/internal/AudioRoutingController;I)I
    .registers 2

    iput p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mStreamType:I

    return p1
.end method

.method public static synthetic access$2600(Lio/agora/rtc/internal/AudioRoutingController;)V
    .registers 1

    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->cancelTimer()V

    return-void
.end method

.method public static synthetic access$2700(Lio/agora/rtc/internal/AudioRoutingController;)V
    .registers 1

    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->disableBtSco()V

    return-void
.end method

.method public static synthetic access$2800(Lio/agora/rtc/internal/AudioRoutingController;)Z
    .registers 1

    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->isHeadSetConnected()Z

    move-result p0

    return p0
.end method

.method public static synthetic access$2900(Lio/agora/rtc/internal/AudioRoutingController;)Z
    .registers 1

    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->isSpeakerEnable()Z

    move-result p0

    return p0
.end method

.method public static synthetic access$300(Lio/agora/rtc/internal/AudioRoutingController;)Landroid/bluetooth/BluetoothHeadset;
    .registers 1

    iget-object p0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTHeadset:Landroid/bluetooth/BluetoothHeadset;

    return-object p0
.end method

.method public static synthetic access$3000(Lio/agora/rtc/internal/AudioRoutingController;I)V
    .registers 2

    invoke-direct {p0, p1}, Lio/agora/rtc/internal/AudioRoutingController;->notifyAudioRoutingChanged(I)V

    return-void
.end method

.method public static synthetic access$302(Lio/agora/rtc/internal/AudioRoutingController;Landroid/bluetooth/BluetoothHeadset;)Landroid/bluetooth/BluetoothHeadset;
    .registers 2

    iput-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTHeadset:Landroid/bluetooth/BluetoothHeadset;

    return-object p1
.end method

.method public static synthetic access$3100(Lio/agora/rtc/internal/AudioRoutingController;)V
    .registers 1

    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->resetBtSco()V

    return-void
.end method

.method public static synthetic access$3200(Lio/agora/rtc/internal/AudioRoutingController;I)I
    .registers 2

    invoke-direct {p0, p1}, Lio/agora/rtc/internal/AudioRoutingController;->getConnectBtHfpDeviceId(I)I

    move-result p0

    return p0
.end method

.method public static synthetic access$3300(Lio/agora/rtc/internal/AudioRoutingController;)Z
    .registers 1

    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->sysRouteToBt()Z

    move-result p0

    return p0
.end method

.method public static synthetic access$3400(Lio/agora/rtc/internal/AudioRoutingController;)Z
    .registers 1

    iget-boolean p0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mHfpEnable:Z

    return p0
.end method

.method public static synthetic access$3402(Lio/agora/rtc/internal/AudioRoutingController;Z)Z
    .registers 2

    iput-boolean p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mHfpEnable:Z

    return p1
.end method

.method public static synthetic access$3500(Lio/agora/rtc/internal/AudioRoutingController;)V
    .registers 1

    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->enableBtSco()V

    return-void
.end method

.method public static synthetic access$3600(Lio/agora/rtc/internal/AudioRoutingController;)V
    .registers 1

    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->startTimer()V

    return-void
.end method

.method public static synthetic access$3802(Lio/agora/rtc/internal/AudioRoutingController;Landroid/bluetooth/BluetoothA2dp;)Landroid/bluetooth/BluetoothA2dp;
    .registers 2

    iput-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBtA2dp:Landroid/bluetooth/BluetoothA2dp;

    return-object p1
.end method

.method public static synthetic access$402(Lio/agora/rtc/internal/AudioRoutingController;I)I
    .registers 2

    iput p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBtScoState:I

    return p1
.end method

.method public static synthetic access$500(Lio/agora/rtc/internal/AudioRoutingController;)Lio/agora/rtc/internal/AudioRoutingController$AudioRouteState;
    .registers 1

    iget-object p0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mState:Lio/agora/rtc/internal/AudioRoutingController$AudioRouteState;

    return-object p0
.end method

.method public static synthetic access$600(Lio/agora/rtc/internal/AudioRoutingController;)I
    .registers 1

    iget p0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mTargetRoute:I

    return p0
.end method

.method public static synthetic access$602(Lio/agora/rtc/internal/AudioRoutingController;I)I
    .registers 2

    iput p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mTargetRoute:I

    return p1
.end method

.method public static synthetic access$700(Lio/agora/rtc/internal/AudioRoutingController;I)I
    .registers 2

    invoke-direct {p0, p1}, Lio/agora/rtc/internal/AudioRoutingController;->routeToState(I)I

    move-result p0

    return p0
.end method

.method public static synthetic access$800(Lio/agora/rtc/internal/AudioRoutingController;I)V
    .registers 2

    invoke-direct {p0, p1}, Lio/agora/rtc/internal/AudioRoutingController;->changeState(I)V

    return-void
.end method

.method public static synthetic access$902(Lio/agora/rtc/internal/AudioRoutingController;Z)Z
    .registers 2

    iput-boolean p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mVideoDisabled:Z

    return p1
.end method

.method private btStateAsString(I)Ljava/lang/String;
    .registers 4

    if-eqz p1, :cond_26

    const/4 v0, 0x1

    if-eq p1, v0, :cond_23

    const/4 v0, 0x2

    if-eq p1, v0, :cond_20

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1d

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_28

    :cond_1d
    const-string p1, "SCO_DISCONNECTED"

    goto :goto_28

    :cond_20
    const-string p1, "SCO_DISCONNECTING"

    goto :goto_28

    :cond_23
    const-string p1, "SCO_CONNECTED"

    goto :goto_28

    :cond_26
    const-string p1, "SCO_CONNECTING"

    :goto_28
    return-object p1
.end method

.method private cancelTimer()V
    .registers 3

    const-string v0, "AudioRoute"

    const-string v1, "cancel bluetooth timer"

    .line 1
    invoke-static {v0, v1}, Lio/agora/rtc/internal/Logging;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 2
    iput v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->dynamic_timeout:I

    .line 3
    iput v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mScoConnectionAttemps:I

    .line 4
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mEventHandler:Lio/agora/rtc/internal/AudioRoutingController$EventHandler;

    iget-object v1, p0, Lio/agora/rtc/internal/AudioRoutingController;->TryConnectBtScoRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method private changeState(I)V
    .registers 5

    const/4 v0, 0x0

    const-string v1, "AudioRoute"

    if-eqz p1, :cond_7a

    const/4 v2, 0x1

    if-eq p1, v2, :cond_65

    const/4 v2, 0x3

    if-eq p1, v2, :cond_50

    const/4 v2, 0x4

    if-eq p1, v2, :cond_3b

    const/4 v2, 0x5

    if-eq p1, v2, :cond_26

    const-string p1, "--------------------Comming to UNKNOWN STATE----------- "

    .line 1
    invoke-static {v1, p1}, Lio/agora/rtc/internal/Logging;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    iget-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mSpeakerState:Lio/agora/rtc/internal/AudioRoutingController$SpeakerState;

    if-nez p1, :cond_21

    .line 3
    new-instance p1, Lio/agora/rtc/internal/AudioRoutingController$SpeakerState;

    invoke-direct {p1, p0, v0}, Lio/agora/rtc/internal/AudioRoutingController$SpeakerState;-><init>(Lio/agora/rtc/internal/AudioRoutingController;Lio/agora/rtc/internal/AudioRoutingController$1;)V

    iput-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mSpeakerState:Lio/agora/rtc/internal/AudioRoutingController$SpeakerState;

    .line 4
    :cond_21
    iget-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mSpeakerState:Lio/agora/rtc/internal/AudioRoutingController$SpeakerState;

    iput-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mState:Lio/agora/rtc/internal/AudioRoutingController$AudioRouteState;

    goto :goto_8e

    .line 5
    :cond_26
    iget-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTState:Lio/agora/rtc/internal/AudioRoutingController$BTState;

    if-nez p1, :cond_31

    .line 6
    new-instance p1, Lio/agora/rtc/internal/AudioRoutingController$BTState;

    invoke-direct {p1, p0, v0}, Lio/agora/rtc/internal/AudioRoutingController$BTState;-><init>(Lio/agora/rtc/internal/AudioRoutingController;Lio/agora/rtc/internal/AudioRoutingController$1;)V

    iput-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTState:Lio/agora/rtc/internal/AudioRoutingController$BTState;

    .line 7
    :cond_31
    iget-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTState:Lio/agora/rtc/internal/AudioRoutingController$BTState;

    iput-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mState:Lio/agora/rtc/internal/AudioRoutingController$AudioRouteState;

    const-string p1, "--------------------Comming to BLUETOOTH--------------- "

    .line 8
    invoke-static {v1, p1}, Lio/agora/rtc/internal/Logging;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8e

    .line 9
    :cond_3b
    iget-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mStopState:Lio/agora/rtc/internal/AudioRoutingController$StopState;

    if-nez p1, :cond_46

    .line 10
    new-instance p1, Lio/agora/rtc/internal/AudioRoutingController$StopState;

    invoke-direct {p1, p0, v0}, Lio/agora/rtc/internal/AudioRoutingController$StopState;-><init>(Lio/agora/rtc/internal/AudioRoutingController;Lio/agora/rtc/internal/AudioRoutingController$1;)V

    iput-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mStopState:Lio/agora/rtc/internal/AudioRoutingController$StopState;

    .line 11
    :cond_46
    iget-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mStopState:Lio/agora/rtc/internal/AudioRoutingController$StopState;

    iput-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mState:Lio/agora/rtc/internal/AudioRoutingController$AudioRouteState;

    const-string p1, "--------------------Comming to STOP-------------------- "

    .line 12
    invoke-static {v1, p1}, Lio/agora/rtc/internal/Logging;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8e

    .line 13
    :cond_50
    iget-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mSpeakerState:Lio/agora/rtc/internal/AudioRoutingController$SpeakerState;

    if-nez p1, :cond_5b

    .line 14
    new-instance p1, Lio/agora/rtc/internal/AudioRoutingController$SpeakerState;

    invoke-direct {p1, p0, v0}, Lio/agora/rtc/internal/AudioRoutingController$SpeakerState;-><init>(Lio/agora/rtc/internal/AudioRoutingController;Lio/agora/rtc/internal/AudioRoutingController$1;)V

    iput-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mSpeakerState:Lio/agora/rtc/internal/AudioRoutingController$SpeakerState;

    .line 15
    :cond_5b
    iget-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mSpeakerState:Lio/agora/rtc/internal/AudioRoutingController$SpeakerState;

    iput-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mState:Lio/agora/rtc/internal/AudioRoutingController$AudioRouteState;

    const-string p1, "--------------------Comming to SPEAKER----------------- "

    .line 16
    invoke-static {v1, p1}, Lio/agora/rtc/internal/Logging;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8e

    .line 17
    :cond_65
    iget-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mEarpieceState:Lio/agora/rtc/internal/AudioRoutingController$EarpieceState;

    if-nez p1, :cond_70

    .line 18
    new-instance p1, Lio/agora/rtc/internal/AudioRoutingController$EarpieceState;

    invoke-direct {p1, p0, v0}, Lio/agora/rtc/internal/AudioRoutingController$EarpieceState;-><init>(Lio/agora/rtc/internal/AudioRoutingController;Lio/agora/rtc/internal/AudioRoutingController$1;)V

    iput-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mEarpieceState:Lio/agora/rtc/internal/AudioRoutingController$EarpieceState;

    .line 19
    :cond_70
    iget-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mEarpieceState:Lio/agora/rtc/internal/AudioRoutingController$EarpieceState;

    iput-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mState:Lio/agora/rtc/internal/AudioRoutingController$AudioRouteState;

    const-string p1, "--------------------Comming to EARPIECE---------------- "

    .line 20
    invoke-static {v1, p1}, Lio/agora/rtc/internal/Logging;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8e

    .line 21
    :cond_7a
    iget-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mHeadsetState:Lio/agora/rtc/internal/AudioRoutingController$HeadsetState;

    if-nez p1, :cond_85

    .line 22
    new-instance p1, Lio/agora/rtc/internal/AudioRoutingController$HeadsetState;

    invoke-direct {p1, p0, v0}, Lio/agora/rtc/internal/AudioRoutingController$HeadsetState;-><init>(Lio/agora/rtc/internal/AudioRoutingController;Lio/agora/rtc/internal/AudioRoutingController$1;)V

    iput-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mHeadsetState:Lio/agora/rtc/internal/AudioRoutingController$HeadsetState;

    .line 23
    :cond_85
    iget-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mHeadsetState:Lio/agora/rtc/internal/AudioRoutingController$HeadsetState;

    iput-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mState:Lio/agora/rtc/internal/AudioRoutingController$AudioRouteState;

    const-string p1, "--------------------Comming to HEADSET----------------- "

    .line 24
    invoke-static {v1, p1}, Lio/agora/rtc/internal/Logging;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 25
    :goto_8e
    iget-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mState:Lio/agora/rtc/internal/AudioRoutingController$AudioRouteState;

    invoke-interface {p1}, Lio/agora/rtc/internal/AudioRoutingController$AudioRouteState;->switchtoTargetRoute()V

    return-void
.end method

.method private changeStateByPriority()V
    .registers 4

    .line 1
    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->getBtDeviceList()I

    move-result v0

    if-lez v0, :cond_15

    .line 2
    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->checkNeedResetBT()V

    .line 3
    iget v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mStreamType:I

    if-nez v0, :cond_10

    .line 4
    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->enableBtSco()V

    :cond_10
    const/4 v0, 0x5

    .line 5
    invoke-direct {p0, v0}, Lio/agora/rtc/internal/AudioRoutingController;->changeState(I)V

    goto :goto_2e

    .line 6
    :cond_15
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mAvailDevices:Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;

    iget v1, v0, Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;->mHeadSetRoute:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_21

    const/4 v0, 0x0

    .line 7
    invoke-direct {p0, v0}, Lio/agora/rtc/internal/AudioRoutingController;->changeState(I)V

    goto :goto_2e

    .line 8
    :cond_21
    iget v1, v0, Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;->mForcedRoute:I

    if-eq v1, v2, :cond_29

    .line 9
    invoke-direct {p0, v1}, Lio/agora/rtc/internal/AudioRoutingController;->changeState(I)V

    goto :goto_2e

    .line 10
    :cond_29
    iget v0, v0, Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;->mDefaultRoute:I

    invoke-direct {p0, v0}, Lio/agora/rtc/internal/AudioRoutingController;->changeState(I)V

    :goto_2e
    return-void
.end method

.method private checkAndUpdateRouteAfterCall()V
    .registers 4

    .line 1
    iget-boolean v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mPhoneInCall:Z

    if-eqz v0, :cond_5

    return-void

    .line 2
    :cond_5
    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->QuerySpeakerStatus()I

    move-result v0

    .line 3
    iget v1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mTargetRoute:I

    if-eq v0, v1, :cond_2a

    .line 4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "after call, sys route is different from sdk route, update to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lio/agora/rtc/internal/AudioRoutingController;->mTargetRoute:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AudioRoute"

    invoke-static {v2, v1}, Lio/agora/rtc/internal/Logging;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0x72

    .line 5
    invoke-virtual {p0, v1, v0}, Lio/agora/rtc/internal/AudioRoutingController;->sendEvent(II)V

    :cond_2a
    return-void
.end method

.method private checkFallbackA2dpIfNeed()V
    .registers 3

    .line 1
    iget-boolean v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mA2dpEnable:Z

    if-nez v0, :cond_5

    return-void

    .line 2
    :cond_5
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mListener:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/agora/rtc/internal/AudioRoutingListener;

    if-eqz v0, :cond_21

    const/4 v1, 0x2

    .line 3
    invoke-interface {v0, v1}, Lio/agora/rtc/internal/AudioRoutingListener;->onAudioBtProfileChanged(I)V

    const/4 v0, 0x5

    .line 4
    invoke-direct {p0, v0}, Lio/agora/rtc/internal/AudioRoutingController;->notifyAudioRoutingChanged(I)V

    .line 5
    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->checkNeedResetBT()V

    const-string v0, "AudioRoute"

    const-string v1, "set A2DP profile only to fallback !"

    .line 6
    invoke-static {v0, v1}, Lio/agora/rtc/internal/Logging;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_21
    return-void
.end method

.method private checkNeedResetBT()V
    .registers 5

    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mEventHandler:Lio/agora/rtc/internal/AudioRoutingController$EventHandler;

    iget-object v1, p0, Lio/agora/rtc/internal/AudioRoutingController;->TrytoResetBTRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private clearBTResource()V
    .registers 6

    .line 1
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTAdapter:Landroid/bluetooth/BluetoothAdapter;

    const/4 v1, 0x0

    if-eqz v0, :cond_2a

    const/4 v2, 0x1

    .line 2
    invoke-virtual {v0, v2}, Landroid/bluetooth/BluetoothAdapter;->getProfileConnectionState(I)I

    move-result v0

    .line 3
    iget-object v3, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTAdapter:Landroid/bluetooth/BluetoothAdapter;

    iget-object v4, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTHeadset:Landroid/bluetooth/BluetoothHeadset;

    invoke-virtual {v3, v2, v4}, Landroid/bluetooth/BluetoothAdapter;->closeProfileProxy(ILandroid/bluetooth/BluetoothProfile;)V

    const/4 v2, 0x2

    if-eq v0, v2, :cond_19

    .line 4
    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->cancelTimer()V

    .line 5
    iput-object v1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTHeadset:Landroid/bluetooth/BluetoothHeadset;

    .line 6
    :cond_19
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0, v2}, Landroid/bluetooth/BluetoothAdapter;->getProfileConnectionState(I)I

    move-result v0

    .line 7
    iget-object v3, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTAdapter:Landroid/bluetooth/BluetoothAdapter;

    iget-object v4, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBtA2dp:Landroid/bluetooth/BluetoothA2dp;

    invoke-virtual {v3, v2, v4}, Landroid/bluetooth/BluetoothAdapter;->closeProfileProxy(ILandroid/bluetooth/BluetoothProfile;)V

    if-eq v0, v2, :cond_2a

    .line 8
    iput-object v1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBtA2dp:Landroid/bluetooth/BluetoothA2dp;

    .line 9
    :cond_2a
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTHeadsetListener:Landroid/bluetooth/BluetoothProfile$ServiceListener;

    if-eqz v0, :cond_30

    .line 10
    iput-object v1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTHeadsetListener:Landroid/bluetooth/BluetoothProfile$ServiceListener;

    :cond_30
    return-void
.end method

.method private connectBTSco()V
    .registers 5

    .line 1
    :try_start_0
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTHeadset:Landroid/bluetooth/BluetoothHeadset;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "connectAudio"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 2
    iget-object v1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTHeadset:Landroid/bluetooth/BluetoothHeadset;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_17
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_17} :catch_22
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_17} :catch_1d
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_17} :catch_18

    goto :goto_27

    :catch_18
    move-exception v0

    .line 3
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_26

    :catch_1d
    move-exception v0

    .line 4
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_26

    :catch_22
    move-exception v0

    .line 5
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_26
    const/4 v0, 0x0

    .line 6
    :goto_27
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const-string v1, "AudioRoute"

    if-eqz v0, :cond_37

    const-string v0, "SCO connected successfully "

    .line 7
    invoke-static {v1, v0}, Lio/agora/rtc/internal/Logging;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3c

    :cond_37
    const-string v0, "SCO connected failed "

    .line 8
    invoke-static {v1, v0}, Lio/agora/rtc/internal/Logging;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_3c
    return-void
.end method

.method private disConnectBTSco()V
    .registers 5

    .line 1
    :try_start_0
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTHeadset:Landroid/bluetooth/BluetoothHeadset;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "disconnectAudio"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 2
    iget-object v1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTHeadset:Landroid/bluetooth/BluetoothHeadset;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_16
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_16} :catch_21
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_16} :catch_1c
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_16} :catch_17

    goto :goto_25

    :catch_17
    move-exception v0

    .line 3
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_25

    :catch_1c
    move-exception v0

    .line 4
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_25

    :catch_21
    move-exception v0

    .line 5
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_25
    return-void
.end method

.method private disableBtSco()V
    .registers 3

    .line 1
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->isBluetoothScoAvailableOffCall()Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 2
    :cond_9
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->isBluetoothScoOn()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 3
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setBluetoothScoOn(Z)V

    .line 4
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->stopBluetoothSco()V

    :cond_1c
    return-void
.end method

.method private enableBtSco()V
    .registers 3

    .line 1
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->isBluetoothScoAvailableOffCall()Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 2
    :cond_9
    :try_start_9
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->isBluetoothScoOn()Z

    move-result v0

    if-nez v0, :cond_21

    .line 3
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->startBluetoothSco()V

    .line 4
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setBluetoothScoOn(Z)V
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_1c} :catch_1d

    goto :goto_21

    :catch_1d
    move-exception v0

    .line 5
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_21
    :goto_21
    return-void
.end method

.method private getAudioManager()Landroid/media/AudioManager;
    .registers 3

    .line 1
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mContext:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    if-nez v0, :cond_c

    const/4 v0, 0x0

    return-object v0

    :cond_c
    const-string v1, "audio"

    .line 2
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    return-object v0
.end method

.method private getAudioRouteDesc(I)Ljava/lang/String;
    .registers 2

    packed-switch p1, :pswitch_data_1c

    const-string p1, "Unknown"

    return-object p1

    :pswitch_6  #0x5
    const-string p1, "HeadsetBluetooth"

    return-object p1

    :pswitch_9  #0x4
    const-string p1, "Loudspeaker"

    return-object p1

    :pswitch_c  #0x3
    const-string p1, "Speakerphone"

    return-object p1

    :pswitch_f  #0x2
    const-string p1, "HeadsetOnly"

    return-object p1

    :pswitch_12  #0x1
    const-string p1, "Earpiece"

    return-object p1

    :pswitch_15  #0x0
    const-string p1, "Headset"

    return-object p1

    :pswitch_18  #0xffffffff
    const-string p1, "UNSET"

    return-object p1

    nop

    :pswitch_data_1c
    .packed-switch -0x1
        :pswitch_18  #ffffffff
        :pswitch_15  #00000000
        :pswitch_12  #00000001
        :pswitch_f  #00000002
        :pswitch_c  #00000003
        :pswitch_9  #00000004
        :pswitch_6  #00000005
    .end packed-switch
.end method

.method private getBtDeviceList()I
    .registers 6

    const-string v0, "AudioRoute"

    .line 1
    :try_start_2
    iget-boolean v1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mA2dpEnable:Z

    if-nez v1, :cond_a

    iget-boolean v1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mHfpEnable:Z

    if-eqz v1, :cond_4d

    .line 2
    :cond_a
    iget-object v1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTHeadset:Landroid/bluetooth/BluetoothHeadset;

    if-eqz v1, :cond_45

    .line 3
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothHeadset;->getConnectedDevices()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_45

    .line 4
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_45

    .line 5
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1e
    :goto_1e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_45

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/bluetooth/BluetoothDevice;

    if-eqz v2, :cond_1e

    .line 6
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "device name: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lio/agora/rtc/internal/Logging;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_44
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_44} :catch_47

    goto :goto_1e

    :cond_45
    const/4 v0, 0x1

    return v0

    :catch_47
    move-exception v1

    const-string v2, "getBtDeviceList fail "

    .line 7
    invoke-static {v0, v2, v1}, Lio/agora/rtc/internal/Logging;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_4d
    const/4 v0, 0x0

    return v0
.end method

.method private getConnectBtHfpDeviceId(I)I
    .registers 7

    const-string v0, "AudioRoute"

    .line 1
    iget-object v1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTHeadset:Landroid/bluetooth/BluetoothHeadset;

    const/4 v2, -0x1

    if-nez v1, :cond_8

    return v2

    .line 2
    :cond_8
    :try_start_8
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothHeadset;->getConnectedDevices()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_48

    .line 3
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-nez v3, :cond_15

    goto :goto_48

    .line 4
    :cond_15
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_19
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/bluetooth/BluetoothDevice;

    .line 5
    invoke-virtual {v3}, Landroid/bluetooth/BluetoothDevice;->hashCode()I

    move-result v4

    if-eq v4, p1, :cond_19

    .line 6
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getConnectBtHfpDeviceId : "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lio/agora/rtc/internal/Logging;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    invoke-virtual {v3}, Landroid/bluetooth/BluetoothDevice;->hashCode()I

    move-result p1
    :try_end_47
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_47} :catch_49

    return p1

    :cond_48
    :goto_48
    return v2

    :catch_49
    move-exception p1

    const-string v1, "getBtDeviceList fail "

    .line 8
    invoke-static {v0, v1, p1}, Lio/agora/rtc/internal/Logging;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_4f
    return v2
.end method

.method private getEventDesc(I)Ljava/lang/String;
    .registers 3

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2d

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2a

    const/4 v0, 0x3

    if-eq p1, v0, :cond_27

    const/4 v0, 0x4

    if-eq p1, v0, :cond_24

    const/16 v0, 0xb

    if-eq p1, v0, :cond_21

    const/16 v0, 0x70

    if-eq p1, v0, :cond_1e

    const/16 v0, 0x71

    if-eq p1, v0, :cond_1b

    const-string p1, "unkown event"

    return-object p1

    :cond_1b
    const-string p1, "music stream event"

    return-object p1

    :cond_1e
    const-string p1, "communication stream event"

    return-object p1

    :cond_21
    const-string p1, "set forcespeakerphone event"

    return-object p1

    :cond_24
    const-string p1, "bt hfp connect/disconnect event"

    return-object p1

    :cond_27
    const-string p1, "sco connect/disconnect event"

    return-object p1

    :cond_2a
    const-string p1, "bt a2dp connect/disconnect event"

    return-object p1

    :cond_2d
    const-string p1, "headset connect/disconnect event"

    return-object p1
.end method

.method private isAudioOnly()Z
    .registers 2

    iget-boolean v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mVideoDisabled:Z

    if-nez v0, :cond_f

    iget-boolean v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mMuteLocal:Z

    if-eqz v0, :cond_d

    iget-boolean v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mMuteRemotes:Z

    if-eqz v0, :cond_d

    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    goto :goto_10

    :cond_f
    :goto_f
    const/4 v0, 0x1

    :goto_10
    return v0
.end method

.method private isBTConnected()Z
    .registers 4

    .line 1
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTAdapter:Landroid/bluetooth/BluetoothAdapter;

    if-nez v0, :cond_a

    .line 2
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    iput-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTAdapter:Landroid/bluetooth/BluetoothAdapter;

    .line 3
    :cond_a
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    iput-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTAdapter:Landroid/bluetooth/BluetoothAdapter;

    const/4 v1, 0x1

    .line 4
    invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothAdapter;->getProfileConnectionState(I)I

    move-result v0

    const/4 v2, 0x2

    if-eq v2, v0, :cond_23

    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTAdapter:Landroid/bluetooth/BluetoothAdapter;

    .line 5
    invoke-virtual {v0, v2}, Landroid/bluetooth/BluetoothAdapter;->getProfileConnectionState(I)I

    move-result v0

    if-ne v2, v0, :cond_21

    goto :goto_23

    :cond_21
    const/4 v0, 0x0

    return v0

    :cond_23
    :goto_23
    return v1
.end method

.method private isBtScoConnected()Z
    .registers 8

    const-string v0, "AudioRoute"

    const/4 v1, 0x0

    .line 1
    :try_start_3
    iget-object v2, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTHeadset:Landroid/bluetooth/BluetoothHeadset;

    invoke-virtual {v2}, Landroid/bluetooth/BluetoothHeadset;->getConnectedDevices()Ljava/util/List;

    move-result-object v2

    .line 2
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-gtz v3, :cond_10

    return v1

    .line 3
    :cond_10
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_14
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_2d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/bluetooth/BluetoothDevice;

    .line 4
    invoke-virtual {v3}, Landroid/bluetooth/BluetoothDevice;->hashCode()I

    move-result v5

    iget v6, p0, Lio/agora/rtc/internal/AudioRoutingController;->mHfpDeviceId:I

    if-eq v5, v6, :cond_2e

    const/4 v5, -0x1

    if-ne v6, v5, :cond_14

    goto :goto_2e

    :cond_2d
    move-object v3, v4

    :cond_2e
    :goto_2e
    if-nez v3, :cond_31

    return v1

    .line 5
    :cond_31
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_33} :catch_a2

    const/16 v5, 0x1a

    if-gt v2, v5, :cond_5c

    .line 6
    :try_start_37
    iget-object v2, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTHeadset:Landroid/bluetooth/BluetoothHeadset;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v5, "isAudioOn"

    new-array v6, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 7
    iget-object v5, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTHeadset:Landroid/bluetooth/BluetoothHeadset;

    new-array v6, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v5, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4
    :try_end_4d
    .catch Ljava/lang/NoSuchMethodException; {:try_start_37 .. :try_end_4d} :catch_58
    .catch Ljava/lang/IllegalAccessException; {:try_start_37 .. :try_end_4d} :catch_53
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_37 .. :try_end_4d} :catch_4e
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_4d} :catch_a2

    goto :goto_5c

    :catch_4e
    move-exception v2

    .line 8
    :try_start_4f
    invoke-virtual {v2}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_5c

    :catch_53
    move-exception v2

    .line 9
    invoke-virtual {v2}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_5c

    :catch_58
    move-exception v2

    .line 10
    invoke-virtual {v2}, Ljava/lang/Throwable;->printStackTrace()V

    .line 11
    :cond_5c
    :goto_5c
    iget-object v2, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTHeadset:Landroid/bluetooth/BluetoothHeadset;

    invoke-virtual {v2, v3}, Landroid/bluetooth/BluetoothHeadset;->isAudioConnected(Landroid/bluetooth/BluetoothDevice;)Z

    move-result v2

    if-nez v2, :cond_88

    if-eqz v4, :cond_6f

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_6f

    goto :goto_88

    .line 12
    :cond_6f
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SCO is not connected with "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lio/agora/rtc/internal/Logging;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    .line 13
    :cond_88
    :goto_88
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SCO connected with "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lio/agora/rtc/internal/Logging;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_a0
    .catch Ljava/lang/Exception; {:try_start_4f .. :try_end_a0} :catch_a2

    const/4 v0, 0x1

    return v0

    :catch_a2
    move-exception v2

    const-string v3, "getBtDeviceList fail "

    .line 14
    invoke-static {v0, v3, v2}, Lio/agora/rtc/internal/Logging;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const-string v2, "no bluetooth device connected."

    .line 15
    invoke-static {v0, v2}, Lio/agora/rtc/internal/Logging;->w(Ljava/lang/String;Ljava/lang/String;)V

    return v1
.end method

.method private isHeadSetConnected()Z
    .registers 2

    .line 1
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    .line 2
    :cond_6
    invoke-virtual {v0}, Landroid/media/AudioManager;->isWiredHeadsetOn()Z

    move-result v0

    return v0
.end method

.method private isSpeakerEnable()Z
    .registers 2

    .line 1
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    if-nez v0, :cond_6

    const/4 v0, 0x1

    return v0

    .line 2
    :cond_6
    invoke-virtual {v0}, Landroid/media/AudioManager;->isSpeakerphoneOn()Z

    move-result v0

    return v0
.end method

.method private modeAsString(I)Ljava/lang/String;
    .registers 4

    if-eqz p1, :cond_26

    const/4 v0, 0x1

    if-eq p1, v0, :cond_23

    const/4 v0, 0x2

    if-eq p1, v0, :cond_20

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1d

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_28

    :cond_1d
    const-string p1, "MODE_IN_COMMUNICATION"

    goto :goto_28

    :cond_20
    const-string p1, "MODE_IN_CALL"

    goto :goto_28

    :cond_23
    const-string p1, "MODE_RINGTONE"

    goto :goto_28

    :cond_26
    const-string p1, "MODE_NORMAL"

    :goto_28
    return-object p1
.end method

.method private notifyAudioBtProfileChanged()V
    .registers 7

    .line 1
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTAdapter:Landroid/bluetooth/BluetoothAdapter;

    const-string v1, "AudioRoute"

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-eqz v0, :cond_4e

    const/4 v4, 0x1

    .line 2
    invoke-virtual {v0, v4}, Landroid/bluetooth/BluetoothAdapter;->getProfileConnectionState(I)I

    move-result v0

    if-ne v2, v0, :cond_12

    .line 3
    iput-boolean v4, p0, Lio/agora/rtc/internal/AudioRoutingController;->mHfpEnable:Z

    goto :goto_14

    .line 4
    :cond_12
    iput-boolean v3, p0, Lio/agora/rtc/internal/AudioRoutingController;->mHfpEnable:Z

    .line 5
    :goto_14
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "BT headset  mHfpEnable "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v5, p0, Lio/agora/rtc/internal/AudioRoutingController;->mHfpEnable:Z

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lio/agora/rtc/internal/Logging;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0, v2}, Landroid/bluetooth/BluetoothAdapter;->getProfileConnectionState(I)I

    move-result v0

    if-ne v2, v0, :cond_35

    .line 7
    iput-boolean v4, p0, Lio/agora/rtc/internal/AudioRoutingController;->mA2dpEnable:Z

    goto :goto_37

    .line 8
    :cond_35
    iput-boolean v3, p0, Lio/agora/rtc/internal/AudioRoutingController;->mA2dpEnable:Z

    .line 9
    :goto_37
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "BT headset  mA2dpEnable "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p0, Lio/agora/rtc/internal/AudioRoutingController;->mA2dpEnable:Z

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lio/agora/rtc/internal/Logging;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_52

    .line 10
    :cond_4e
    iput-boolean v3, p0, Lio/agora/rtc/internal/AudioRoutingController;->mHfpEnable:Z

    .line 11
    iput-boolean v3, p0, Lio/agora/rtc/internal/AudioRoutingController;->mA2dpEnable:Z

    .line 12
    :goto_52
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mListener:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/agora/rtc/internal/AudioRoutingListener;

    if-eqz v0, :cond_7e

    .line 13
    iget-boolean v4, p0, Lio/agora/rtc/internal/AudioRoutingController;->mHfpEnable:Z

    or-int/2addr v4, v3

    .line 14
    iget-boolean v5, p0, Lio/agora/rtc/internal/AudioRoutingController;->mA2dpEnable:Z

    if-eqz v5, :cond_64

    goto :goto_65

    :cond_64
    const/4 v2, 0x0

    :goto_65
    or-int/2addr v2, v4

    .line 15
    invoke-interface {v0, v2}, Lio/agora/rtc/internal/AudioRoutingListener;->onAudioBtProfileChanged(I)V

    .line 16
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "BT headset  btProfile "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lio/agora/rtc/internal/Logging;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_83

    :cond_7e
    const-string v0, "failed to get audio routing listener"

    .line 17
    invoke-static {v1, v0}, Lio/agora/rtc/internal/Logging;->w(Ljava/lang/String;Ljava/lang/String;)V

    :goto_83
    return-void
.end method

.method private notifyAudioRoutingChanged(I)V
    .registers 3

    .line 1
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mListener:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/agora/rtc/internal/AudioRoutingListener;

    if-eqz v0, :cond_e

    .line 2
    invoke-interface {v0, p1}, Lio/agora/rtc/internal/AudioRoutingListener;->onAudioRoutingChanged(I)V

    goto :goto_15

    :cond_e
    const-string p1, "AudioRoute"

    const-string v0, "failed to get audio routing listener"

    .line 3
    invoke-static {p1, v0}, Lio/agora/rtc/internal/Logging;->w(Ljava/lang/String;Ljava/lang/String;)V

    :goto_15
    return-void
.end method

.method private resetBtAdapter()V
    .registers 4

    const-string v0, "AudioRoute"

    .line 1
    iget-object v1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mContext:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    .line 2
    iget-object v2, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTAdapter:Landroid/bluetooth/BluetoothAdapter;

    if-nez v2, :cond_f

    return-void

    :cond_f
    const-string v2, "android.permission.BLUETOOTH_ADMIN"

    .line 3
    invoke-virtual {p0, v1, v2}, Lio/agora/rtc/internal/AudioRoutingController;->hasPermission(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_18

    return-void

    .line 4
    :cond_18
    iget-object v1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->disable()Z

    const-wide/16 v1, 0x1f4

    .line 5
    :try_start_1f
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_22} :catch_23

    goto :goto_29

    :catch_23
    move-exception v1

    const-string v2, "resetBtAdapter failed:"

    .line 6
    invoke-static {v0, v2, v1}, Lio/agora/rtc/internal/Logging;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 7
    :goto_29
    iget-object v1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->enable()Z

    const-string v1, "resetBtAdapter Happened!"

    .line 8
    invoke-static {v0, v1}, Lio/agora/rtc/internal/Logging;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private resetBtSco()V
    .registers 1

    .line 1
    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->disableBtSco()V

    .line 2
    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->cancelTimer()V

    .line 3
    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->enableBtSco()V

    .line 4
    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->startTimer()V

    return-void
.end method

.method private routeToState(I)I
    .registers 6

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "routeToState  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AudioRoute"

    invoke-static {v1, v0}, Lio/agora/rtc/internal/Logging;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x5

    const/4 v2, 0x3

    const/4 v3, 0x1

    if-eqz p1, :cond_3b

    if-eq p1, v3, :cond_39

    if-eq p1, v2, :cond_37

    if-eq p1, v0, :cond_3c

    .line 2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unknown routing:  "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lio/agora/rtc/internal/Logging;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, -0x1

    goto :goto_3c

    :cond_37
    const/4 v0, 0x3

    goto :goto_3c

    :cond_39
    const/4 v0, 0x1

    goto :goto_3c

    :cond_3b
    const/4 v0, 0x0

    :cond_3c
    :goto_3c
    return v0
.end method

.method private setTargetRouteByPriority()I
    .registers 5

    const/4 v0, -0x1

    .line 1
    :try_start_1
    iget-object v1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mAvailDevices:Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;

    iget v1, v1, Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;->mBTRoute:I

    if-eq v1, v0, :cond_15

    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->isBTConnected()Z

    move-result v1

    if-eqz v1, :cond_15

    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->sysRouteToBt()Z

    move-result v1

    if-eqz v1, :cond_15

    const/4 v0, 0x5

    return v0

    .line 2
    :cond_15
    iget-object v1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mAvailDevices:Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;

    iget v1, v1, Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;->mHeadSetRoute:I

    if-eq v1, v0, :cond_23

    .line 3
    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->isHeadSetConnected()Z

    move-result v1

    if-eqz v1, :cond_23

    const/4 v0, 0x0

    return v0

    .line 4
    :cond_23
    iget-object v1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mAvailDevices:Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;

    iget v2, v1, Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;->mForcedRoute:I

    if-eq v2, v0, :cond_2a

    return v2

    .line 5
    :cond_2a
    iget v0, v1, Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;->mDefaultRoute:I
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_2c} :catch_2d

    return v0

    :catch_2d
    move-exception v1

    const-string v2, "AudioRoute"

    const-string v3, "fatal error setTargetRouteByPriority"

    .line 6
    invoke-static {v2, v3, v1}, Lio/agora/rtc/internal/Logging;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return v0
.end method

.method private startTimer()V
    .registers 5

    .line 1
    iget v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->dynamic_timeout:I

    add-int/lit16 v0, v0, 0xbb8

    iput v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->dynamic_timeout:I

    .line 2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "audio route start bluetooth timer "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lio/agora/rtc/internal/AudioRoutingController;->dynamic_timeout:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", times:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mScoConnectionAttemps:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AudioRoute"

    invoke-static {v1, v0}, Lio/agora/rtc/internal/Logging;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mEventHandler:Lio/agora/rtc/internal/AudioRoutingController$EventHandler;

    iget-object v1, p0, Lio/agora/rtc/internal/AudioRoutingController;->TryConnectBtScoRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private sysRouteToBt()Z
    .registers 5

    .line 1
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mContext:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    .line 2
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v2, 0x1

    const/16 v3, 0x18

    if-lt v1, v3, :cond_26

    if-eqz v0, :cond_26

    const-string v1, "media_router"

    .line 3
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/MediaRouter;

    .line 4
    invoke-virtual {v0, v2}, Landroid/media/MediaRouter;->getSelectedRoute(I)Landroid/media/MediaRouter$RouteInfo;

    move-result-object v0

    .line 5
    invoke-virtual {v0}, Landroid/media/MediaRouter$RouteInfo;->getDeviceType()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_25

    goto :goto_26

    :cond_25
    const/4 v2, 0x0

    :cond_26
    :goto_26
    return v2
.end method

.method private tryToConnectBtSco()V
    .registers 5

    .line 1
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTHeadset:Landroid/bluetooth/BluetoothHeadset;

    const-string v1, "AudioRoute"

    if-nez v0, :cond_c

    const-string v0, "no bluetooth profile connected"

    .line 2
    invoke-static {v1, v0}, Lio/agora/rtc/internal/Logging;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 3
    :cond_c
    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->isBtScoConnected()Z

    move-result v0

    if-eqz v0, :cond_13

    return-void

    .line 4
    :cond_13
    iget v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mScoConnectionAttemps:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mScoConnectionAttemps:I

    const/4 v2, 0x3

    const/4 v3, 0x0

    if-ge v0, v2, :cond_7f

    .line 5
    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->startTimer()V

    .line 6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Attemp retry sco connected  times:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lio/agora/rtc/internal/AudioRoutingController;->mScoConnectionAttemps:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "["

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBtScoState:I

    invoke-direct {p0, v2}, Lio/agora/rtc/internal/AudioRoutingController;->btStateAsString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lio/agora/rtc/internal/Logging;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->stopBluetoothSco()V

    .line 8
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    invoke-virtual {v0, v3}, Landroid/media/AudioManager;->setBluetoothScoOn(Z)V

    .line 9
    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->enableBtSco()V

    .line 10
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "start bluetooth sco on ? "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    invoke-virtual {v2}, Landroid/media/AudioManager;->isBluetoothScoOn()Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ",audiomode:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    invoke-virtual {v2}, Landroid/media/AudioManager;->getMode()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lio/agora/rtc/internal/Logging;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_ab

    :cond_7f
    const-string v0, "start bluetooth sco timeout, actual routing: "

    .line 11
    invoke-static {v1, v0}, Lio/agora/rtc/internal/Logging;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 12
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    invoke-virtual {v0, v3}, Landroid/media/AudioManager;->setMode(I)V

    .line 13
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->stopBluetoothSco()V

    .line 14
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    invoke-virtual {v0, v3}, Landroid/media/AudioManager;->setBluetoothScoOn(Z)V

    .line 15
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mListener:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_a8

    .line 16
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mListener:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/agora/rtc/internal/AudioRoutingListener;

    const/16 v1, 0x406

    invoke-interface {v0, v1}, Lio/agora/rtc/internal/AudioRoutingListener;->onAudioRoutingError(I)V

    .line 17
    :cond_a8
    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->checkFallbackA2dpIfNeed()V

    :goto_ab
    return-void
.end method


# virtual methods
.method public changeAvailDevices(II)V
    .registers 7

    const/4 v0, -0x1

    const-string v1, "AudioRoute"

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eq p1, v3, :cond_3e

    if-eq p1, v2, :cond_2c

    const/4 v2, 0x4

    if-eq p1, v2, :cond_2c

    const/16 v0, 0xa

    if-eq p1, v0, :cond_27

    const/16 v0, 0xb

    if-eq p1, v0, :cond_1a

    const-string p2, "No device changed!"

    .line 1
    invoke-static {v1, p2}, Lio/agora/rtc/internal/Logging;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4d

    :cond_1a
    if-nez p2, :cond_21

    .line 2
    iget-object p2, p0, Lio/agora/rtc/internal/AudioRoutingController;->mAvailDevices:Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;

    iput v3, p2, Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;->mForcedRoute:I

    goto :goto_4d

    .line 3
    :cond_21
    iget-object p2, p0, Lio/agora/rtc/internal/AudioRoutingController;->mAvailDevices:Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;

    const/4 v0, 0x3

    iput v0, p2, Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;->mForcedRoute:I

    goto :goto_4d

    .line 4
    :cond_27
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mAvailDevices:Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;

    iput p2, v0, Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;->mDefaultRoute:I

    goto :goto_4d

    .line 5
    :cond_2c
    iget-boolean p2, p0, Lio/agora/rtc/internal/AudioRoutingController;->mA2dpEnable:Z

    iget-boolean v2, p0, Lio/agora/rtc/internal/AudioRoutingController;->mHfpEnable:Z

    or-int/2addr p2, v2

    if-eqz p2, :cond_39

    .line 6
    iget-object p2, p0, Lio/agora/rtc/internal/AudioRoutingController;->mAvailDevices:Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;

    const/4 v0, 0x5

    iput v0, p2, Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;->mBTRoute:I

    goto :goto_4d

    .line 7
    :cond_39
    iget-object p2, p0, Lio/agora/rtc/internal/AudioRoutingController;->mAvailDevices:Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;

    iput v0, p2, Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;->mBTRoute:I

    goto :goto_4d

    :cond_3e
    if-ltz p2, :cond_49

    .line 8
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mAvailDevices:Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;

    if-lez p2, :cond_45

    goto :goto_46

    :cond_45
    const/4 v2, 0x0

    :goto_46
    iput v2, v0, Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;->mHeadSetRoute:I

    goto :goto_4d

    .line 9
    :cond_49
    iget-object p2, p0, Lio/agora/rtc/internal/AudioRoutingController;->mAvailDevices:Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;

    iput v0, p2, Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;->mHeadSetRoute:I

    .line 10
    :goto_4d
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "event device changed!"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "  mAvailDevices.mDefaultRoute"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mAvailDevices:Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;

    iget p1, p1, Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;->mDefaultRoute:I

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lio/agora/rtc/internal/Logging;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public clearListenerNativeHandle()V
    .registers 3

    const-string v0, "AudioRoute"

    const-string v1, "clearListenerNativeHandle"

    .line 1
    invoke-static {v0, v1}, Lio/agora/rtc/internal/Logging;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    iget-object v1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mListener:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/agora/rtc/internal/AudioRoutingListener;

    if-eqz v1, :cond_15

    .line 3
    invoke-interface {v1}, Lio/agora/rtc/internal/AudioRoutingListener;->onAudioRoutingDestroyed()V

    goto :goto_1a

    :cond_15
    const-string v1, "failed to get audio routing listener"

    .line 4
    invoke-static {v0, v1}, Lio/agora/rtc/internal/Logging;->w(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1a
    return-void
.end method

.method public hasPermission(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 5

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v1

    invoke-virtual {p1, p2, v0, v1}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result p1

    if-nez p1, :cond_10

    const/4 p1, 0x1

    goto :goto_11

    :cond_10
    const/4 p1, 0x0

    :goto_11
    return p1
.end method

.method public initialize()I
    .registers 10

    const-string v0, "android.media.ACTION_SCO_AUDIO_STATE_UPDATED"

    const-string v1, "AudioRoute"

    const-string v2, "initialize +"

    .line 1
    invoke-static {v1, v2}, Lio/agora/rtc/internal/Logging;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    new-instance v2, Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;

    invoke-direct {v2}, Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;-><init>()V

    iput-object v2, p0, Lio/agora/rtc/internal/AudioRoutingController;->mAvailDevices:Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;

    const/4 v3, -0x1

    .line 3
    iput v3, v2, Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;->mDefaultRoute:I

    .line 4
    iput v3, v2, Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;->mForcedRoute:I

    .line 5
    iput v3, v2, Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;->mHeadSetRoute:I

    .line 6
    iput v3, v2, Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;->mBTRoute:I

    .line 7
    iget-object v2, p0, Lio/agora/rtc/internal/AudioRoutingController;->mContext:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/Context;

    if-eqz v2, :cond_193

    .line 8
    iget-object v4, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    if-nez v4, :cond_29

    goto/16 :goto_193

    .line 9
    :cond_29
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v3, :cond_38

    .line 10
    new-instance v5, Lio/agora/rtc/internal/AudioRoutingController$EventHandler;

    invoke-direct {v5, p0, v3}, Lio/agora/rtc/internal/AudioRoutingController$EventHandler;-><init>(Lio/agora/rtc/internal/AudioRoutingController;Landroid/os/Looper;)V

    iput-object v5, p0, Lio/agora/rtc/internal/AudioRoutingController;->mEventHandler:Lio/agora/rtc/internal/AudioRoutingController$EventHandler;

    goto :goto_48

    .line 11
    :cond_38
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    if-eqz v3, :cond_46

    .line 12
    new-instance v5, Lio/agora/rtc/internal/AudioRoutingController$EventHandler;

    invoke-direct {v5, p0, v3}, Lio/agora/rtc/internal/AudioRoutingController$EventHandler;-><init>(Lio/agora/rtc/internal/AudioRoutingController;Landroid/os/Looper;)V

    iput-object v5, p0, Lio/agora/rtc/internal/AudioRoutingController;->mEventHandler:Lio/agora/rtc/internal/AudioRoutingController$EventHandler;

    goto :goto_48

    .line 13
    :cond_46
    iput-object v4, p0, Lio/agora/rtc/internal/AudioRoutingController;->mEventHandler:Lio/agora/rtc/internal/AudioRoutingController$EventHandler;

    .line 14
    :goto_48
    iget-object v3, p0, Lio/agora/rtc/internal/AudioRoutingController;->mHeadsetReceiver:Lio/agora/rtc/internal/AudioRoutingController$HeadsetBroadcastReceiver;

    if-nez v3, :cond_53

    .line 15
    new-instance v3, Lio/agora/rtc/internal/AudioRoutingController$HeadsetBroadcastReceiver;

    invoke-direct {v3, p0, v4}, Lio/agora/rtc/internal/AudioRoutingController$HeadsetBroadcastReceiver;-><init>(Lio/agora/rtc/internal/AudioRoutingController;Lio/agora/rtc/internal/AudioRoutingController$1;)V

    iput-object v3, p0, Lio/agora/rtc/internal/AudioRoutingController;->mHeadsetReceiver:Lio/agora/rtc/internal/AudioRoutingController$HeadsetBroadcastReceiver;

    :cond_53
    const/4 v3, 0x4

    .line 16
    invoke-direct {p0, v3}, Lio/agora/rtc/internal/AudioRoutingController;->changeState(I)V

    .line 17
    iget-object v3, p0, Lio/agora/rtc/internal/AudioRoutingController;->mHeadsetReceiver:Lio/agora/rtc/internal/AudioRoutingController$HeadsetBroadcastReceiver;

    invoke-virtual {v3}, Lio/agora/rtc/internal/AudioRoutingController$HeadsetBroadcastReceiver;->getRegistered()Z

    move-result v3

    const/4 v5, 0x1

    if-nez v3, :cond_71

    .line 18
    iget-object v3, p0, Lio/agora/rtc/internal/AudioRoutingController;->mHeadsetReceiver:Lio/agora/rtc/internal/AudioRoutingController$HeadsetBroadcastReceiver;

    new-instance v6, Landroid/content/IntentFilter;

    const-string v7, "android.intent.action.HEADSET_PLUG"

    invoke-direct {v6, v7}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3, v6}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 19
    iget-object v3, p0, Lio/agora/rtc/internal/AudioRoutingController;->mHeadsetReceiver:Lio/agora/rtc/internal/AudioRoutingController$HeadsetBroadcastReceiver;

    invoke-virtual {v3, v5}, Lio/agora/rtc/internal/AudioRoutingController$HeadsetBroadcastReceiver;->setRegistered(Z)V

    .line 20
    :cond_71
    iget-object v3, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTHeadsetListener:Landroid/bluetooth/BluetoothProfile$ServiceListener;

    if-eqz v3, :cond_7b

    const-string v3, "Bluetooth service Listener already been initialized"

    .line 21
    invoke-static {v1, v3}, Lio/agora/rtc/internal/Logging;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_9c

    .line 22
    :cond_7b
    :try_start_7b
    new-instance v3, Lio/agora/rtc/internal/AudioRoutingController$3;

    invoke-direct {v3, p0}, Lio/agora/rtc/internal/AudioRoutingController$3;-><init>(Lio/agora/rtc/internal/AudioRoutingController;)V

    iput-object v3, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTHeadsetListener:Landroid/bluetooth/BluetoothProfile$ServiceListener;
    :try_end_82
    .catch Ljava/lang/Exception; {:try_start_7b .. :try_end_82} :catch_83

    goto :goto_9c

    :catch_83
    move-exception v3

    .line 23
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "initialize failed: unable to create BluetoothProfile.ServiceListener, err="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lio/agora/rtc/internal/Logging;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_9c
    const-string v3, "android.permission.BLUETOOTH"

    .line 24
    invoke-virtual {p0, v2, v3}, Lio/agora/rtc/internal/AudioRoutingController;->hasPermission(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    const/4 v6, 0x0

    if-nez v3, :cond_ab

    const-string v0, "lacks BLUETOOTH permission"

    .line 25
    invoke-static {v1, v0}, Lio/agora/rtc/internal/Logging;->w(Ljava/lang/String;Ljava/lang/String;)V

    return v6

    .line 26
    :cond_ab
    :try_start_ab
    iget-object v3, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTHeadsetReceiver:Lio/agora/rtc/internal/AudioRoutingController$BTHeadsetBroadcastReceiver;

    if-nez v3, :cond_b6

    .line 27
    new-instance v3, Lio/agora/rtc/internal/AudioRoutingController$BTHeadsetBroadcastReceiver;

    invoke-direct {v3, p0, v4}, Lio/agora/rtc/internal/AudioRoutingController$BTHeadsetBroadcastReceiver;-><init>(Lio/agora/rtc/internal/AudioRoutingController;Lio/agora/rtc/internal/AudioRoutingController$1;)V

    iput-object v3, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTHeadsetReceiver:Lio/agora/rtc/internal/AudioRoutingController$BTHeadsetBroadcastReceiver;

    .line 28
    :cond_b6
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v3

    iput-object v3, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTAdapter:Landroid/bluetooth/BluetoothAdapter;

    if-eqz v3, :cond_16e

    .line 29
    iget-object v4, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTHeadsetListener:Landroid/bluetooth/BluetoothProfile$ServiceListener;

    if-eqz v4, :cond_16e

    .line 30
    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    iget-object v7, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTHeadsetListener:Landroid/bluetooth/BluetoothProfile$ServiceListener;

    invoke-virtual {v3, v4, v7, v5}, Landroid/bluetooth/BluetoothAdapter;->getProfileProxy(Landroid/content/Context;Landroid/bluetooth/BluetoothProfile$ServiceListener;I)Z

    .line 31
    iget-object v3, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    iget-object v7, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTHeadsetListener:Landroid/bluetooth/BluetoothProfile$ServiceListener;

    const/4 v8, 0x2

    invoke-virtual {v3, v4, v7, v8}, Landroid/bluetooth/BluetoothAdapter;->getProfileProxy(Landroid/content/Context;Landroid/bluetooth/BluetoothProfile$ServiceListener;I)Z

    .line 32
    iget-object v3, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v3, v5}, Landroid/bluetooth/BluetoothAdapter;->getProfileConnectionState(I)I

    move-result v3

    if-ne v8, v3, :cond_e1

    .line 33
    iput-boolean v5, p0, Lio/agora/rtc/internal/AudioRoutingController;->mHfpEnable:Z

    .line 34
    :cond_e1
    iget-object v3, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v3, v8}, Landroid/bluetooth/BluetoothAdapter;->getProfileConnectionState(I)I

    move-result v3

    if-ne v8, v3, :cond_eb

    .line 35
    iput-boolean v5, p0, Lio/agora/rtc/internal/AudioRoutingController;->mA2dpEnable:Z

    .line 36
    :cond_eb
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "BT headset setup: mA2dpEnable = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p0, Lio/agora/rtc/internal/AudioRoutingController;->mA2dpEnable:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " mHfpEnable "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p0, Lio/agora/rtc/internal/AudioRoutingController;->mHfpEnable:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTHeadset:Landroid/bluetooth/BluetoothHeadset;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lio/agora/rtc/internal/Logging;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 37
    new-instance v3, Landroid/content/IntentFilter;

    const-string v4, "android.bluetooth.headset.profile.action.CONNECTION_STATE_CHANGED"

    invoke-direct {v3, v4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const-string v4, "android.bluetooth.a2dp.profile.action.CONNECTION_STATE_CHANGED"

    .line 38
    invoke-virtual {v3, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v4, "android.bluetooth.headset.profile.action.AUDIO_STATE_CHANGED"

    .line 39
    invoke-virtual {v3, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 40
    invoke-virtual {v3, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v4, "android.bluetooth.adapter.action.STATE_CHANGED"

    .line 41
    invoke-virtual {v3, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 42
    iget-object v4, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTHeadsetReceiver:Lio/agora/rtc/internal/AudioRoutingController$BTHeadsetBroadcastReceiver;

    invoke-virtual {v4}, Lio/agora/rtc/internal/AudioRoutingController$BTHeadsetBroadcastReceiver;->getRegistered()Z

    move-result v4

    if-nez v4, :cond_16a

    .line 43
    iget-object v4, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTHeadsetReceiver:Lio/agora/rtc/internal/AudioRoutingController$BTHeadsetBroadcastReceiver;

    invoke-virtual {v2, v4, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v2

    .line 44
    iget-object v3, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTHeadsetReceiver:Lio/agora/rtc/internal/AudioRoutingController$BTHeadsetBroadcastReceiver;

    invoke-virtual {v3, v5}, Lio/agora/rtc/internal/AudioRoutingController$BTHeadsetBroadcastReceiver;->setRegistered(Z)V

    if-eqz v2, :cond_16a

    .line 45
    invoke-virtual {v2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_16a

    const-string v0, "android.media.extra.SCO_AUDIO_STATE"

    .line 46
    invoke-virtual {v2, v0, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    if-eq v0, v5, :cond_15e

    const-string v0, "initial Bluetooth SCO device unconnected"

    .line 47
    invoke-static {v1, v0}, Lio/agora/rtc/internal/Logging;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x3

    .line 48
    iput v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBtScoState:I

    goto :goto_16a

    :cond_15e
    const-string v0, "initial Bluetooth SCO device connected"

    .line 49
    invoke-static {v1, v0}, Lio/agora/rtc/internal/Logging;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    iput v5, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBtScoState:I

    .line 51
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mAvailDevices:Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;

    const/4 v2, 0x5

    iput v2, v0, Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;->mBTRoute:I

    .line 52
    :cond_16a
    :goto_16a
    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->getBtDeviceList()I

    goto :goto_18d

    :cond_16e
    const-string v0, "initialize: failed to get bluetooth adapter!!"

    .line 53
    invoke-static {v1, v0}, Lio/agora/rtc/internal/Logging;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_173
    .catch Ljava/lang/Exception; {:try_start_ab .. :try_end_173} :catch_174

    return v6

    :catch_174
    move-exception v0

    .line 54
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "unable to create BluetoothHeadsetBroadcastReceiver, err:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lio/agora/rtc/internal/Logging;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_18d
    const-string v0, "initialize -"

    .line 55
    invoke-static {v1, v0}, Lio/agora/rtc/internal/Logging;->i(Ljava/lang/String;Ljava/lang/String;)V

    return v6

    :cond_193
    :goto_193
    const-string v0, "Initilize Failed cause of invalid context or invalid audiomanager"

    .line 56
    invoke-static {v1, v0}, Lio/agora/rtc/internal/Logging;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v3
.end method

.method public muteAudioStream(Z)V
    .registers 6

    .line 1
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    const/4 v2, 0x0

    const/4 v3, 0x3

    if-lt v0, v1, :cond_1a

    if-eqz p1, :cond_12

    .line 2
    iget-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    const/16 v0, -0x64

    invoke-virtual {p1, v3, v0, v2}, Landroid/media/AudioManager;->adjustStreamVolume(III)V

    goto :goto_40

    .line 3
    :cond_12
    iget-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    const/16 v0, 0x64

    invoke-virtual {p1, v3, v0, v2}, Landroid/media/AudioManager;->adjustStreamVolume(III)V

    goto :goto_40

    :cond_1a
    if-eqz p1, :cond_23

    .line 4
    iget-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    const/4 v0, 0x1

    invoke-virtual {p1, v3, v0}, Landroid/media/AudioManager;->setStreamMute(IZ)V

    goto :goto_40

    .line 5
    :cond_23
    iget-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    invoke-virtual {p1, v3, v2}, Landroid/media/AudioManager;->setStreamMute(IZ)V
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_28} :catch_29

    goto :goto_40

    :catch_29
    move-exception p1

    .line 6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "muteAudioStream: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AudioRoute"

    invoke-static {v0, p1}, Lio/agora/rtc/internal/Logging;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_40
    return-void
.end method

.method public sendEvent(II)V
    .registers 5

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendEvent: ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1}, Lio/agora/rtc/internal/AudioRoutingController;->getEventDesc(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "], Parameters: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "... "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mEventHandler:Lio/agora/rtc/internal/AudioRoutingController$EventHandler;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AudioRoute"

    invoke-static {v1, v0}, Lio/agora/rtc/internal/Logging;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mEventHandler:Lio/agora/rtc/internal/AudioRoutingController$EventHandler;

    if-eqz v0, :cond_3a

    const/4 v1, 0x0

    .line 3
    invoke-virtual {v0, p1, p2, v1}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p1

    .line 4
    iget-object p2, p0, Lio/agora/rtc/internal/AudioRoutingController;->mEventHandler:Lio/agora/rtc/internal/AudioRoutingController$EventHandler;

    invoke-virtual {p2, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_3a
    return-void
.end method

.method public sendEvent(III)V
    .registers 6

    .line 5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendEvent: ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1}, Lio/agora/rtc/internal/AudioRoutingController;->getEventDesc(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "], Parameters: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "... "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mEventHandler:Lio/agora/rtc/internal/AudioRoutingController$EventHandler;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AudioRoute"

    invoke-static {v1, v0}, Lio/agora/rtc/internal/Logging;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mEventHandler:Lio/agora/rtc/internal/AudioRoutingController$EventHandler;

    if-eqz v0, :cond_39

    .line 7
    invoke-virtual {v0, p1, p2, p3}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p1

    .line 8
    iget-object p2, p0, Lio/agora/rtc/internal/AudioRoutingController;->mEventHandler:Lio/agora/rtc/internal/AudioRoutingController$EventHandler;

    invoke-virtual {p2, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_39
    return-void
.end method

.method public startMonitoring(II)V
    .registers 7

    .line 1
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController;->mContext:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    const-string v0, "AudioRoute"

    const-string v1, "--------------Comming to startMonitoring--------------------"

    .line 2
    invoke-static {v0, v1}, Lio/agora/rtc/internal/Logging;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->notifyAudioBtProfileChanged()V

    const/16 v1, 0xa

    .line 4
    invoke-virtual {p0, v1, p1}, Lio/agora/rtc/internal/AudioRoutingController;->changeAvailDevices(II)V

    .line 5
    iput p2, p0, Lio/agora/rtc/internal/AudioRoutingController;->mChannelProfile:I

    .line 6
    iget-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mAvailDevices:Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;

    iget p1, p1, Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;->mDefaultRoute:I

    const/4 v2, -0x1

    if-ne p1, v2, :cond_41

    const/4 p1, 0x1

    const/4 v3, 0x0

    if-nez p2, :cond_33

    .line 7
    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->isAudioOnly()Z

    move-result p2

    if-eqz p2, :cond_33

    .line 8
    invoke-virtual {p0, v1, p1}, Lio/agora/rtc/internal/AudioRoutingController;->changeAvailDevices(II)V

    .line 9
    iget-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    invoke-virtual {p1, v3}, Landroid/media/AudioManager;->setSpeakerphoneOn(Z)V

    goto :goto_41

    :cond_33
    const/4 p2, 0x3

    .line 10
    invoke-virtual {p0, v1, p2}, Lio/agora/rtc/internal/AudioRoutingController;->changeAvailDevices(II)V

    .line 11
    iget-object p2, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    invoke-virtual {p2, v3}, Landroid/media/AudioManager;->setSpeakerphoneOn(Z)V

    .line 12
    iget-object p2, p0, Lio/agora/rtc/internal/AudioRoutingController;->am:Landroid/media/AudioManager;

    invoke-virtual {p2, p1}, Landroid/media/AudioManager;->setSpeakerphoneOn(Z)V

    .line 13
    :cond_41
    :goto_41
    iput v2, p0, Lio/agora/rtc/internal/AudioRoutingController;->mTargetRoute:I

    .line 14
    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->getBtDeviceList()I

    move-result p1

    const/4 p2, 0x5

    if-lez p1, :cond_4e

    .line 15
    iget-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mAvailDevices:Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;

    iput p2, p1, Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;->mBTRoute:I

    .line 16
    :cond_4e
    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->setTargetRouteByPriority()I

    move-result p1

    .line 17
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mDefaultRoute: ,"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lio/agora/rtc/internal/AudioRoutingController;->mAvailDevices:Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;

    iget v2, v2, Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;->mDefaultRoute:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "  mAvailDevices.mForcedRoute :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lio/agora/rtc/internal/AudioRoutingController;->mAvailDevices:Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;

    iget v2, v2, Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;->mForcedRoute:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lio/agora/rtc/internal/Logging;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 18
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mBtRoute: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lio/agora/rtc/internal/AudioRoutingController;->mAvailDevices:Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;

    iget v2, v2, Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;->mBTRoute:I

    .line 19
    invoke-direct {p0, v2}, Lio/agora/rtc/internal/AudioRoutingController;->getAudioRouteDesc(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ",mAvailDevices.mHeadSetRoute :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lio/agora/rtc/internal/AudioRoutingController;->mAvailDevices:Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;

    iget v2, v2, Lio/agora/rtc/internal/AudioRoutingController$AudioDeviceList;->mHeadSetRoute:I

    .line 20
    invoke-direct {p0, v2}, Lio/agora/rtc/internal/AudioRoutingController;->getAudioRouteDesc(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 21
    invoke-static {v0, v1}, Lio/agora/rtc/internal/Logging;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-ne p1, p2, :cond_a7

    .line 22
    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->checkNeedResetBT()V

    .line 23
    :cond_a7
    invoke-direct {p0, p1}, Lio/agora/rtc/internal/AudioRoutingController;->changeState(I)V

    return-void
.end method

.method public stopMonitoring()V
    .registers 3

    const-string v0, "AudioRoute"

    const-string v1, "Stop Mornitor State process"

    .line 1
    invoke-static {v0, v1}, Lio/agora/rtc/internal/Logging;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x4

    .line 2
    invoke-direct {p0, v0}, Lio/agora/rtc/internal/AudioRoutingController;->changeState(I)V

    return-void
.end method

.method public uninitialize()V
    .registers 5

    const-string v0, "AudioRoute"

    const-string v1, "uninitialize"

    .line 1
    invoke-static {v0, v1}, Lio/agora/rtc/internal/Logging;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :try_start_7
    invoke-direct {p0}, Lio/agora/rtc/internal/AudioRoutingController;->clearBTResource()V

    .line 3
    iget-object v1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mContext:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    if-eqz v1, :cond_3d

    .line 4
    iget-object v2, p0, Lio/agora/rtc/internal/AudioRoutingController;->mHeadsetReceiver:Lio/agora/rtc/internal/AudioRoutingController$HeadsetBroadcastReceiver;

    const/4 v3, 0x0

    if-eqz v2, :cond_29

    invoke-virtual {v2}, Lio/agora/rtc/internal/AudioRoutingController$HeadsetBroadcastReceiver;->getRegistered()Z

    move-result v2

    if-eqz v2, :cond_29

    .line 5
    iget-object v2, p0, Lio/agora/rtc/internal/AudioRoutingController;->mHeadsetReceiver:Lio/agora/rtc/internal/AudioRoutingController$HeadsetBroadcastReceiver;

    invoke-virtual {v1, v2}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 6
    iget-object v2, p0, Lio/agora/rtc/internal/AudioRoutingController;->mHeadsetReceiver:Lio/agora/rtc/internal/AudioRoutingController$HeadsetBroadcastReceiver;

    invoke-virtual {v2, v3}, Lio/agora/rtc/internal/AudioRoutingController$HeadsetBroadcastReceiver;->setRegistered(Z)V

    .line 7
    :cond_29
    iget-object v2, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTHeadsetReceiver:Lio/agora/rtc/internal/AudioRoutingController$BTHeadsetBroadcastReceiver;

    if-eqz v2, :cond_3d

    invoke-virtual {v2}, Lio/agora/rtc/internal/AudioRoutingController$BTHeadsetBroadcastReceiver;->getRegistered()Z

    move-result v2

    if-eqz v2, :cond_3d

    .line 8
    iget-object v2, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTHeadsetReceiver:Lio/agora/rtc/internal/AudioRoutingController$BTHeadsetBroadcastReceiver;

    invoke-virtual {v1, v2}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 9
    iget-object v1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTHeadsetReceiver:Lio/agora/rtc/internal/AudioRoutingController$BTHeadsetBroadcastReceiver;

    invoke-virtual {v1, v3}, Lio/agora/rtc/internal/AudioRoutingController$BTHeadsetBroadcastReceiver;->setRegistered(Z)V

    :cond_3d
    const/4 v1, 0x0

    .line 10
    iput-object v1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mHeadsetReceiver:Lio/agora/rtc/internal/AudioRoutingController$HeadsetBroadcastReceiver;

    .line 11
    iput-object v1, p0, Lio/agora/rtc/internal/AudioRoutingController;->mBTHeadsetReceiver:Lio/agora/rtc/internal/AudioRoutingController$BTHeadsetBroadcastReceiver;
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_42} :catch_43

    goto :goto_49

    :catch_43
    move-exception v1

    const-string v2, "AudioRoutingController uninitialize fail: "

    .line 12
    invoke-static {v0, v2, v1}, Lio/agora/rtc/internal/Logging;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_49
    return-void
.end method
