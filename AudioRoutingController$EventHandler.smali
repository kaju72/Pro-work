# classes13.dex

.class Lio/agora/rtc/internal/AudioRoutingController$EventHandler;
.super Landroid/os/Handler;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/agora/rtc/internal/AudioRoutingController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "EventHandler"
.end annotation


# instance fields
.field public final synthetic this$0:Lio/agora/rtc/internal/AudioRoutingController;


# direct methods
.method public constructor <init>(Lio/agora/rtc/internal/AudioRoutingController;Landroid/os/Looper;)V
    .registers 3

    .line 1
    iput-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController$EventHandler;->this$0:Lio/agora/rtc/internal/AudioRoutingController;

    .line 2
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 6

    .line 1
    iget v0, p1, Landroid/os/Message;->what:I

    .line 2
    iget v1, p1, Landroid/os/Message;->arg1:I

    const/4 v2, 0x1

    if-eq v0, v2, :cond_c2

    const/4 v3, 0x2

    if-eq v0, v3, :cond_aa

    const/4 v3, 0x3

    if-eq v0, v3, :cond_94

    const/4 v3, 0x4

    if-eq v0, v3, :cond_aa

    const/16 p1, 0x16

    if-eq v0, p1, :cond_8a

    const/4 p1, 0x0

    packed-switch v0, :pswitch_data_d8

    packed-switch v0, :pswitch_data_e4

    goto/16 :goto_d7

    .line 3
    :pswitch_1d  #0x72
    iget-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController$EventHandler;->this$0:Lio/agora/rtc/internal/AudioRoutingController;

    invoke-static {p1}, Lio/agora/rtc/internal/AudioRoutingController;->access$600(Lio/agora/rtc/internal/AudioRoutingController;)I

    move-result v0

    invoke-static {p1, v0}, Lio/agora/rtc/internal/AudioRoutingController;->access$700(Lio/agora/rtc/internal/AudioRoutingController;I)I

    move-result p1

    .line 4
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController$EventHandler;->this$0:Lio/agora/rtc/internal/AudioRoutingController;

    invoke-static {v0}, Lio/agora/rtc/internal/AudioRoutingController;->access$600(Lio/agora/rtc/internal/AudioRoutingController;)I

    move-result v0

    if-eq v1, v0, :cond_d7

    const/4 v0, -0x1

    if-eq p1, v0, :cond_d7

    .line 5
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController$EventHandler;->this$0:Lio/agora/rtc/internal/AudioRoutingController;

    invoke-static {v0, v1}, Lio/agora/rtc/internal/AudioRoutingController;->access$602(Lio/agora/rtc/internal/AudioRoutingController;I)I

    .line 6
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController$EventHandler;->this$0:Lio/agora/rtc/internal/AudioRoutingController;

    invoke-static {v0, p1}, Lio/agora/rtc/internal/AudioRoutingController;->access$800(Lio/agora/rtc/internal/AudioRoutingController;I)V

    goto/16 :goto_d7

    .line 7
    :pswitch_3e  #0x71
    iget-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController$EventHandler;->this$0:Lio/agora/rtc/internal/AudioRoutingController;

    invoke-static {p1}, Lio/agora/rtc/internal/AudioRoutingController;->access$500(Lio/agora/rtc/internal/AudioRoutingController;)Lio/agora/rtc/internal/AudioRoutingController$AudioRouteState;

    move-result-object p1

    invoke-interface {p1, v0, v1}, Lio/agora/rtc/internal/AudioRoutingController$AudioRouteState;->musicStreamEvtProcess(II)V

    goto/16 :goto_d7

    .line 8
    :pswitch_49  #0x70
    iget-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController$EventHandler;->this$0:Lio/agora/rtc/internal/AudioRoutingController;

    invoke-static {p1}, Lio/agora/rtc/internal/AudioRoutingController;->access$500(Lio/agora/rtc/internal/AudioRoutingController;)Lio/agora/rtc/internal/AudioRoutingController$AudioRouteState;

    move-result-object p1

    invoke-interface {p1, v0, v1}, Lio/agora/rtc/internal/AudioRoutingController$AudioRouteState;->commStreamEvtProcess(II)V

    goto/16 :goto_d7

    .line 9
    :pswitch_54  #0xe
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController$EventHandler;->this$0:Lio/agora/rtc/internal/AudioRoutingController;

    if-lez v1, :cond_59

    goto :goto_5a

    :cond_59
    const/4 v2, 0x0

    :goto_5a
    invoke-static {v0, v2}, Lio/agora/rtc/internal/AudioRoutingController;->access$902(Lio/agora/rtc/internal/AudioRoutingController;Z)Z

    goto/16 :goto_d7

    .line 10
    :pswitch_5f  #0xd
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController$EventHandler;->this$0:Lio/agora/rtc/internal/AudioRoutingController;

    if-lez v1, :cond_64

    goto :goto_65

    :cond_64
    const/4 v2, 0x0

    :goto_65
    invoke-static {v0, v2}, Lio/agora/rtc/internal/AudioRoutingController;->access$1102(Lio/agora/rtc/internal/AudioRoutingController;Z)Z

    goto/16 :goto_d7

    .line 11
    :pswitch_6a  #0xc
    iget-object v0, p0, Lio/agora/rtc/internal/AudioRoutingController$EventHandler;->this$0:Lio/agora/rtc/internal/AudioRoutingController;

    if-lez v1, :cond_6f

    goto :goto_70

    :cond_6f
    const/4 v2, 0x0

    :goto_70
    invoke-static {v0, v2}, Lio/agora/rtc/internal/AudioRoutingController;->access$1002(Lio/agora/rtc/internal/AudioRoutingController;Z)Z

    goto :goto_d7

    :pswitch_74  #0xb
    if-nez v1, :cond_80

    .line 12
    iget-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController$EventHandler;->this$0:Lio/agora/rtc/internal/AudioRoutingController;

    invoke-static {p1}, Lio/agora/rtc/internal/AudioRoutingController;->access$500(Lio/agora/rtc/internal/AudioRoutingController;)Lio/agora/rtc/internal/AudioRoutingController$AudioRouteState;

    move-result-object p1

    invoke-interface {p1, v0, v1}, Lio/agora/rtc/internal/AudioRoutingController$AudioRouteState;->forceEarpieceProcess(II)V

    goto :goto_d7

    .line 13
    :cond_80
    iget-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController$EventHandler;->this$0:Lio/agora/rtc/internal/AudioRoutingController;

    invoke-static {p1}, Lio/agora/rtc/internal/AudioRoutingController;->access$500(Lio/agora/rtc/internal/AudioRoutingController;)Lio/agora/rtc/internal/AudioRoutingController$AudioRouteState;

    move-result-object p1

    invoke-interface {p1, v0, v1}, Lio/agora/rtc/internal/AudioRoutingController$AudioRouteState;->forceSpkProcess(II)V

    goto :goto_d7

    .line 14
    :cond_8a
    iget-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController$EventHandler;->this$0:Lio/agora/rtc/internal/AudioRoutingController;

    invoke-static {p1}, Lio/agora/rtc/internal/AudioRoutingController;->access$500(Lio/agora/rtc/internal/AudioRoutingController;)Lio/agora/rtc/internal/AudioRoutingController$AudioRouteState;

    move-result-object p1

    invoke-interface {p1, v0, v1}, Lio/agora/rtc/internal/AudioRoutingController$AudioRouteState;->phoneChangeEvtProcess(II)V

    goto :goto_d7

    :cond_94
    if-ne v1, v2, :cond_a0

    .line 15
    iget-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController$EventHandler;->this$0:Lio/agora/rtc/internal/AudioRoutingController;

    invoke-static {p1}, Lio/agora/rtc/internal/AudioRoutingController;->access$500(Lio/agora/rtc/internal/AudioRoutingController;)Lio/agora/rtc/internal/AudioRoutingController$AudioRouteState;

    move-result-object p1

    invoke-interface {p1, v0, v1}, Lio/agora/rtc/internal/AudioRoutingController$AudioRouteState;->btScoConnectProcess(II)V

    goto :goto_d7

    .line 16
    :cond_a0
    iget-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController$EventHandler;->this$0:Lio/agora/rtc/internal/AudioRoutingController;

    invoke-static {p1}, Lio/agora/rtc/internal/AudioRoutingController;->access$500(Lio/agora/rtc/internal/AudioRoutingController;)Lio/agora/rtc/internal/AudioRoutingController$AudioRouteState;

    move-result-object p1

    invoke-interface {p1, v0, v1}, Lio/agora/rtc/internal/AudioRoutingController$AudioRouteState;->btScoDisConnectProcess(II)V

    goto :goto_d7

    .line 17
    :cond_aa
    iget p1, p1, Landroid/os/Message;->arg2:I

    if-ne v1, v2, :cond_b8

    .line 18
    iget-object v2, p0, Lio/agora/rtc/internal/AudioRoutingController$EventHandler;->this$0:Lio/agora/rtc/internal/AudioRoutingController;

    invoke-static {v2}, Lio/agora/rtc/internal/AudioRoutingController;->access$500(Lio/agora/rtc/internal/AudioRoutingController;)Lio/agora/rtc/internal/AudioRoutingController$AudioRouteState;

    move-result-object v2

    invoke-interface {v2, v0, v1, p1}, Lio/agora/rtc/internal/AudioRoutingController$AudioRouteState;->btPlugInProcess(III)V

    goto :goto_d7

    .line 19
    :cond_b8
    iget-object v2, p0, Lio/agora/rtc/internal/AudioRoutingController$EventHandler;->this$0:Lio/agora/rtc/internal/AudioRoutingController;

    invoke-static {v2}, Lio/agora/rtc/internal/AudioRoutingController;->access$500(Lio/agora/rtc/internal/AudioRoutingController;)Lio/agora/rtc/internal/AudioRoutingController$AudioRouteState;

    move-result-object v2

    invoke-interface {v2, v0, v1, p1}, Lio/agora/rtc/internal/AudioRoutingController$AudioRouteState;->btPlugOutProcess(III)V

    goto :goto_d7

    :cond_c2
    if-ltz v1, :cond_ce

    .line 20
    iget-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController$EventHandler;->this$0:Lio/agora/rtc/internal/AudioRoutingController;

    invoke-static {p1}, Lio/agora/rtc/internal/AudioRoutingController;->access$500(Lio/agora/rtc/internal/AudioRoutingController;)Lio/agora/rtc/internal/AudioRoutingController$AudioRouteState;

    move-result-object p1

    invoke-interface {p1, v0, v1}, Lio/agora/rtc/internal/AudioRoutingController$AudioRouteState;->headSetPlugInProcess(II)V

    goto :goto_d7

    .line 21
    :cond_ce
    iget-object p1, p0, Lio/agora/rtc/internal/AudioRoutingController$EventHandler;->this$0:Lio/agora/rtc/internal/AudioRoutingController;

    invoke-static {p1}, Lio/agora/rtc/internal/AudioRoutingController;->access$500(Lio/agora/rtc/internal/AudioRoutingController;)Lio/agora/rtc/internal/AudioRoutingController$AudioRouteState;

    move-result-object p1

    invoke-interface {p1, v0, v1}, Lio/agora/rtc/internal/AudioRoutingController$AudioRouteState;->headSetPlugOutProcess(II)V

    :cond_d7
    :goto_d7
    return-void

    :pswitch_data_d8
    .packed-switch 0xb
        :pswitch_74  #0000000b
        :pswitch_6a  #0000000c
        :pswitch_5f  #0000000d
        :pswitch_54  #0000000e
    .end packed-switch

    :pswitch_data_e4
    .packed-switch 0x70
        :pswitch_49  #00000070
        :pswitch_3e  #00000071
        :pswitch_1d  #00000072
    .end packed-switch
.end method
