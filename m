Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D379606A31A
	for <zx2c4-wireguard@archiver.kernel.org>; Fri, 11 Dec 2026 10:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQxfkhxW
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 58b3ef9e;
	Fri, 11 Dec 2026 10:03:25 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org
 [2600:3c04:e001:324:0:1991:8:25])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id b8371bcb
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Fri, 11 Dec 2026 10:03:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AB25561284;
 Fri, 11 Dec 2026 10:03:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA94F1F00A10;
 Fri, 11 Dec 2026 10:03:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796983402;
 bh=BpTPmJZrsol12x11rjizbihEvH0B3bavmTIWZfa/2oo=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=TQxfkhxWqkBUQ2ASF3GiXpBXb4MVkpTxe+Tg0QEl0djCTFYuLGAHa/bDpsYFtMAkI
 hRBMSxYrUSJWv+ZOY2AtP76YOCkwxSuzhdp2oFfZ8g4R2N5MhuSa8vQC5OddkYj3SC
 lCjdc0jHjUHxFVwO9QNlqqUGxowh6A51mqsHaIa8zulSdnNBO/ngKn8d9FK7QyCbYb
 7f/upifdHVOJ3AfKnerBMbTxCsyvI6I+iBaWYKYYAVx8QeBjp/IQlhSCBbpnN1kPsr
 GoxZ+krHz0yWNP8clOp3c9g1i6POFhGeEiAoEuV3otA4wJLn6vYFv7vFxfpJwl14ZF
 00zcyRsjtmNDA==
Subject: Re: [PATCH net] wireguard: device: wait for receive processing in
 wg_stop()
From: netdev-bot+sashiko@kernel.org
To: theodorlarionov@gmail.com
Cc: Jason@zx2c4.com, wireguard@lists.zx2c4.com, netdev@vger.kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com
Date: Fri, 11 Dec 2026 10:03:21 +0000
Message-ID: <179698340138.3148.12509436963172525687@kernel.org>
In-Reply-To: <20261209100126.123746-1-theodorlarionov@gmail.com>
References: <20261209100126.123746-1-theodorlarionov@gmail.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BeenThere: wireguard@lists.zx2c4.com
X-Mailman-Version: 2.1.30rc1
Precedence: list
List-Id: Development discussion of WireGuard <wireguard.lists.zx2c4.com>
List-Archive: <http://lists.zx2c4.com/pipermail/wireguard/>
List-Post: <mailto:wireguard@lists.zx2c4.com>
List-Help: <mailto:wireguard-request@lists.zx2c4.com?subject=help>
List-Subscribe: <https://lists.zx2c4.com/mailman/listinfo/wireguard>,
 <mailto:wireguard-request@lists.zx2c4.com?subject=subscribe>
Sender: "WireGuard" <wireguard-bounces@lists.zx2c4.com>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] wireguard: napi_synchronize() in wg_stop() is a no-op on
  !CONFIG_SMP
- [Medium] wg_stop() runs as ndo_stop, so it is called with rtnl_lock
  held.

--

wireguard: device: wait for receive processing in wg_stop()

This patch makes wg_stop() wait for receive processing that is still in
flight after the sockets are closed. The goal is to stop update_rx_stats()
from running after netdev_run_todo() has freed dev->tstats. It adds
synchronize_net(), flushes the handshake receive and crypt workqueues, and
calls napi_synchronize() for each peer.

> diff --git a/drivers/net/wireguard/device.c b/drivers/net/wireguard/device.c
> index 67b07ee2d6600..0e5b0d4a47ffc 100644
> --- a/drivers/net/wireguard/device.c
> +++ b/drivers/net/wireguard/device.c
> @@ -131,6 +131,13 @@ static int wg_stop(struct net_device *dev)
>  		kfree_skb(skb);
>  	atomic_set(&wg->handshake_queue_len, 0);
>  	wg_socket_reinit(wg, NULL, NULL);
> +	synchronize_net();
> +	flush_workqueue(wg->handshake_receive_wq);

[Severity: Medium]
Can this flush hang system suspend?

wg_stop() is the ndo_stop callback, so __dev_close_many() calls it with
rtnl_lock held. handshake_receive_wq is a freezable workqueue:

drivers/net/wireguard/device.c:wg_newlink() {
    ...
	wg->handshake_receive_wq = alloc_workqueue("wg-kex-%s",
			WQ_CPU_INTENSIVE | WQ_FREEZABLE | WQ_PERCPU, 0,
    ...
}

After freeze_workqueues_begin() has run, wq_adjust_max_active() sets
max_active to 0 for freezable workqueues:

kernel/workqueue.c:wq_adjust_max_active() {
    ...
	if ((wq->flags & WQ_FREEZABLE) && workqueue_freezing) {
		new_max = 0;
    ...
}

Work queued after that point goes onto pwq->inactive_works in
__queue_work(), but it is still counted in nr_in_flight. So
flush_workqueue() keeps waiting for it until thaw_workqueues() runs.

Suspend leaves the sockets open, because wg_pm_notification() only clears
keys. An incoming handshake during the freeze window can therefore still
queue work from softirq:

drivers/net/wireguard/receive.c:wg_packet_receive() {
    ...
		queue_work_on(cpu, wg->handshake_receive_wq,
			      &per_cpu_ptr(wg->handshake_queue.worker, cpu)->work);
    ...
}

wg_stop() might then be reached from a context that is not frozen. One
example is netns teardown, which runs on the non-freezable netns_wq:

cleanup_net()
  default_device_exit_batch()
    unregister_netdevice_many()
      dev_close_many()
        wg_stop()
          flush_workqueue(wg->handshake_receive_wq)

In that case wg_stop() would sleep with RTNL held until thaw. Device
suspend callbacks that take rtnl_lock would then block behind it, for
example wiphy_suspend() in net/wireless/sysfs.c. Thaw only happens after
device suspend finishes, so it would never come.

Before this patch, the only drain of this workqueue was destroy_workqueue()
in wg_destruct(). That runs from netdev_run_todo() after RTNL has been
dropped.

Is there a way to drain handshake_receive_wq without holding rtnl_lock,
or without waiting on a freezable workqueue from ndo_stop?

> +	flush_workqueue(wg->packet_crypt_wq);

[ ... ]

> @@ -131,6 +131,13 @@ static int wg_stop(struct net_device *dev)
>  		kfree_skb(skb);
>  	atomic_set(&wg->handshake_queue_len, 0);
>  	wg_socket_reinit(wg, NULL, NULL);
> +	synchronize_net();
> +	flush_workqueue(wg->handshake_receive_wq);
> +	flush_workqueue(wg->packet_crypt_wq);
> +	mutex_lock(&wg->device_update_lock);
> +	list_for_each_entry(peer, &wg->peer_list, peer_list)
> +		napi_synchronize(&peer->napi);
> +	mutex_unlock(&wg->device_update_lock);
>  	return 0;
>  }
>  

[Severity: High]
Does this actually wait for anything on a !CONFIG_SMP kernel?

napi_synchronize() only polls NAPI_STATE_SCHED when CONFIG_SMP is
enabled. Otherwise it is just a compiler barrier:

include/linux/netdevice.h:napi_synchronize() {
	if (IS_ENABLED(CONFIG_SMP))
		while (test_bit(NAPI_STATE_SCHED, &n->state))
			msleep(1);
	else
		barrier();
}

That shortcut assumes nothing can still be pending on a uniprocessor
kernel. Wireguard, however, enables threaded NAPI unconditionally in
wg_newlink() with netif_threaded_enable(dev). napi_schedule() from
wg_queue_enqueue_per_peer_rx() goes through ____napi_schedule(), which
sets NAPI_STATE_SCHED_THREADED and only wakes the per-peer kthread
with wake_up_process().

So the packet_crypt_wq flush just above can leave peer->napi
scheduled but not yet polled. Even once the thread is running,
napi_threaded_poll_loop() calls cond_resched() between 64 packet
budgets with NAPI_STATE_SCHED still set, and peer->rx_queue can hold
up to MAX_QUEUED_PACKETS. With threaded NAPI turned off via sysfs,
NET_RX_SOFTIRQ can likewise be deferred to ksoftirqd.

On UP, wg_stop() therefore returns with the poll still outstanding.
netdev_run_todo() then frees dev->tstats in
netdev_do_free_pcpu_stats() before priv_destructor calls
wg_destruct(). wg_destruct() sleeps on rtnl_lock(),
device_update_lock and synchronize_net() before wg_peer_remove_all()
gets as far as napi_disable().

If the NAPI thread runs in that window, wg_packet_rx_poll() reaches
update_rx_stats(), and dev_sw_netstats_rx_add() writes into the freed
per-cpu stats. That is the same use-after-free this patch is meant to
close.

CONFIG_WIREGUARD has no dependency on SMP. With user namespaces, an
unprivileged user can create the device, add a peer, feed it data
over loopback and delete it, all from inside their own netns.

Would it work to napi_disable() the peers in wg_stop() and
napi_enable() them again in wg_open()? napi_disable() waits for
NAPI_STATE_SCHED regardless of CONFIG_SMP. That change would have to
stay consistent with the napi_enable() in wg_peer_create() and the
napi_disable() on peer removal, for peers that are added or removed
while the device is down. Or is there another way you would prefer
to drain the peer NAPI instances?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209100126.123746-1-theodorlarionov%40gmail.com
