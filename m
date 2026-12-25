Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 103D5606A336
	for <zx2c4-wireguard@archiver.kernel.org>; Fri, 25 Dec 2026 10:28:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k0+5G1zJ
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 6bbdb000;
	Fri, 25 Dec 2026 10:28:35 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id ad38d578
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Fri, 25 Dec 2026 10:28:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B1EE844529;
 Fri, 25 Dec 2026 10:28:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 145A41F000E4;
 Fri, 25 Dec 2026 10:28:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798194510;
 bh=zSglwNj7E9GgTHsOP8vOw5pPQJBQjnCrDWm9Gt3chIY=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=k0+5G1zJDWhUQgA/CkiO10vOT+8ikikdVuVHPxCHDV5I3uhKTNq5FzicBc4zbY4tm
 fDceREsbmcibIZkP8mBel1jCP+13yFXLWpG0tjbEe7/BmyvEe/TeqNLL7OD4YSBOsP
 06hlW0ICtUlXYxdhuFU5EZPKkiKLdsLzWM95rzgsnbPFVn99wc4b4Eg8Q6Lp6pjltE
 CfGBsX5fC2orXSYJ81ULhfSsUTPG4YgviiIyf1a2EmSWyXeyZ9JV1fndGe6/PI1+CK
 9WMsIMVrj/Flqkm056DMu27UO2hH5M1pqgQ2FScOcZ/8pBQoxMkxBoz88f8nfZJSNe
 GnKgZkCswc5tw==
Subject: Re: [PATCH net v3] net: free core-allocated per-cpu stats after
 priv_destructor()
From: netdev-bot+sashiko@kernel.org
To: theodorlarionov@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 netdev@vger.kernel.org, Jason@zx2c4.com, wireguard@lists.zx2c4.com
Date: Fri, 25 Dec 2026 10:28:29 +0000
Message-ID: <179819450962.179043.925047362233662725@kernel.org>
In-Reply-To: <20261223102725.383490-1-theodorlarionov@gmail.com>
References: <20261223102725.383490-1-theodorlarionov@gmail.com>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix covers only one of the two core sites that free the
  core-allocated per-cpu stats before the driver has quiesced.

--

net: free core-allocated per-cpu stats after priv_destructor()

This commit moves netdev_do_free_pcpu_stats() after dev->priv_destructor() in
netdev_run_todo(), so that drivers which only quiesce their datapath in the
destructor cannot update per-cpu stats that were already freed. The commit
message describes this use-after-free for WireGuard.

> diff --git a/net/core/dev.c b/net/core/dev.c
> index c28fc8e415edb..2b56dfa5170be 100644
> --- a/net/core/dev.c
> +++ b/net/core/dev.c
> @@ -12183,9 +12183,9 @@ void netdev_run_todo(void)
>  
>  		netdev_name_node_alt_flush(dev);
>  		netdev_name_node_free(dev->name_node);
> -		netdev_do_free_pcpu_stats(dev);
>  		if (dev->priv_destructor)
>  			dev->priv_destructor(dev);
> +		netdev_do_free_pcpu_stats(dev);

[Severity: High]
Should the error unwind in register_netdevice() get the same reordering? It
still frees the stats before both driver callbacks:

net/core/dev.c:register_netdevice() {
    ...
err_free_pcpu:
	netdev_do_free_pcpu_stats(dev);
err_uninit:
	if (dev->netdev_ops->ndo_uninit)
		dev->netdev_ops->ndo_uninit(dev);
	if (dev->priv_destructor)
		dev->priv_destructor(dev);
    ...
}

netdev_do_free_pcpu_stats() does not clear dev->lstats, dev->tstats or
dev->dstats, so the pointer dangles while ndo_uninit() and priv_destructor()
run.

This unwind is reached when dev_index_reserve(), a NETDEV_POST_INIT notifier
or netdev_register_kobject() fails after the stats were allocated.

If a driver's receive path goes live in ndo_init() and is only stopped in
ndo_uninit() or priv_destructor(), can it write to the freed per-cpu area
here?

hfi1 IPoIB looks like it matches this pattern. hfi1_ipoib_dev_init() makes the
netdev visible to the shared receive path from ndo_init():

drivers/infiniband/hw/hfi1/ipoib_main.c:hfi1_ipoib_dev_init() {
    ...
	ret = hfi1_netdev_add_data(priv->dd,
				   qpn_from_mac(priv->netdev->dev_addr),
				   dev);
    ...
}

and only hfi1_ipoib_dev_uninit() removes it again.

If another IPoIB interface on the same HCA is already up, the shared receive
NAPI contexts are running. Could this sequence then happen when creating a
child interface?

CPU1
register_netdevice()
  ndo_init()
    hfi1_ipoib_dev_init()
      hfi1_netdev_add_data()
  netdev_do_alloc_pcpu_stats()
  dev_index_reserve() returns -EBUSY
  netdev_do_free_pcpu_stats()
    free_percpu(dev->tstats)

CPU2
hfi1_ipoib_ib_rcv()
  netdev = hfi1_netdev_get_data(rcd->dd, qpnum)
  dev_sw_netstats_rx_add(netdev, skb->len)   <- writes to freed tstats

CPU1
  ndo_uninit()
    ipoib_ndo_uninit()
      ipoib_neigh_hash_uninit()              <- waits for an RCU callback
      ipoib_ib_dev_cleanup()
        hfi1_ipoib_dev_uninit()
          hfi1_netdev_remove_data()

The -EBUSY case looks possible with a user-supplied ifindex that is already in
use in the target netns.

hfi1_ipoib_ib_rcv() does not check device or QP state between the lookup and
the stats update. The hardware steering rule set up in hfi1_init_aip_rsm()
matches only the destination QPN prefix, so delivery does not appear to depend
on the new interface having been opened.

This comes from code inspection and was not reproduced. It needs hfi1
hardware, CAP_NET_ADMIN, a late registration failure and a packet addressed to
the new QPN.

WireGuard does not appear to be affected on this path, since wg_newlink() sets
priv_destructor only after register_netdevice() succeeds, and the device has
no peers or socket at that point.

Would it work to move netdev_do_free_pcpu_stats() after the ndo_uninit() and
priv_destructor() calls in register_netdevice() as well?

The helper looks safe when reached through err_uninit without a successful
allocation, since free_percpu(NULL) is a no-op and an unknown pcpu_stat_type
matches no switch case.

For hfi1, a NAPI poll that looked up the netdev just before
hfi1_netdev_remove_data() may still be in flight. Would that driver also need
an RCU or NAPI synchronization after removing the entry?

>  		if (dev->needs_free_netdev)
>  			free_netdev(dev);
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223102725.383490-1-theodorlarionov%40gmail.com
