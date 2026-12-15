Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7094C606A32F
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 11:32:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nHtS8gyJ
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id fa45a8bf;
	Sat, 19 Dec 2026 09:07:11 +0000 (UTC)
Received: from mail-ej1-x62b.google.com (mail-ej1-x62b.google.com
 [2a00:1450:4864:20::62b])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id ceba17b3
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Tue, 15 Dec 2026 07:52:36 +0000 (UTC)
Received: by mail-ej1-x62b.google.com with SMTP id
 a640c23a62f3a-c5235be7be9so73328966b.2
 for <wireguard@lists.zx2c4.com>; Mon, 14 Dec 2026 23:52:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797321156; x=1797925956; darn=lists.zx2c4.com;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=xkltmk732nBzU/h77F8dlPHWfI0WMMY+i7oW/0cD5hY=;
 b=nHtS8gyJErRZsbQjhJLkOXXr/J8pSGmemXc9QOmeUZrZs/7ye+RusZ9pgLWJSy7Wmw
 6fpdBRP0SiQCa3fp4CR1xCHIbLeZv5jjtbH8+ByprGy0Qvwv3yPlXBO1uukCE3h0TkPq
 QS+2JqojGGuX8k1rgAmJsjyNAEl7Thse/+jLfCpKiB6VXMbTR51rdy1gr5IH14ifTF+n
 TgLTyd8rpBqB1xT5PagVJe+mvbH9bJW8VHb4ZQRU5Vc49vk6QkYBddOQrjXlIwt7nXJf
 cvvYstBXFn/f9y4sFE9pi3T90X0kVZdxW9LEDuY0BGdjBCkw8JMXAHSCqCCEH+LkZj6+
 +ZvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797321156; x=1797925956;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xkltmk732nBzU/h77F8dlPHWfI0WMMY+i7oW/0cD5hY=;
 b=b2aRI4rBnDOMHY8f8e1pRTGO744nSAYDtPBNzKT5JcIyFp/NGZxCunz+2I61FbNVVu
 T9RkwU9NgP4rfCx0JPxKuUQqEcnhIHbh0VkJiqYaBk7dtIwgq9Uo0iJI5gW4ChP/faFw
 S4VStfGxYPeItpVrB7Xswj/fzWKL1nlJl2psbudzsqawZykL5XeWXudyn0aMm24vjsvP
 apzZu58APLYO7RIQKOU7s2BB+20U9W5/2kyaVs6uKV2CNf4Gfvxwok8QaCKrTC191Z68
 /8gKbNkND/CYhgnBtjorJkUQRygUocUhbVCx98GvyjhRsamqGhuVzuxy1WWcoEO8qxBp
 DhWg==
X-Gm-Message-State: APuU4Z/vRkxndvwnZMmaJLMCzNOb3i/9CNNQSM47D89Q9CdpwHSIGWaC
 FzChF6nkp2Wz3hd3Vt1eFT3noStWwPFvyRLuLFdmtnxU6hd1lp1VrbZ/
X-Gm-Gg: AZFdTZetvQ8cM09rhHMAGE+3FPTO4IFouUzvVy+upqMd1HwcdR+ySQQvsQXuUe4CAAQ
 Dpus6tSM6AdWRsgkdDpEAtpn+zV6zE7hob9CBYKjkBYflBS/XIOiB8OoNcAgWqEu9xiTODD+9oj
 sARCP27tO5fx3NSfYMeC2guKyMgs3ZNu580iFKXC/rsd830gac6LnECoax4LtzSRC+0aTVsHuGm
 5iUoo5TfOaSpZuujPOLD6KlryAudr+Ajh4HdmCjtHylhRfHwIC7beeSTs1zs8ZObrEhbUCOvfEc
 KeaFOHEJ2ZdruJlJBel8H4DR0JNfYvszGTVZJijAQSFhDe4yc/Vk80S/AwOdoYS5hd+xImJ/0Xx
 gqjd1U9QOn1M5I1wF4EmXup8sIpl/9G3Bb1vlyeIqiR0XkDmrtuWwJdfZ+JAMJ4cjbBLkJaZR3A
 klTYO6GTlovXoDsLT+1fgLvunZJxkuceq7Zs/wmP23Un9grJ96JGulwodbLLfqBAYT8429VRQL4
 zv52QnT7mcIOBkoZiXdlHqnB4VTKx+l4ewPJtVLzZTFJnBuMoyxXLKGgtoxk81ih1dtDUE5YjQO
 ToHpBxQgsBMbwgbS+SqC3cp3bwuA6L3pgWHz35pvHDslnvaQrxI30tEfYHsL7Q==
X-Received: by 2002:a17:907:2d09:b0:c55:8af2:d1d5 with SMTP id
 a640c23a62f3a-c564b8654b3mr88097966b.39.1797321156017; 
 Mon, 14 Dec 2026 23:52:36 -0800 (PST)
Received: from theodors-laptop.. ([5.255.118.7])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c565791edb3sm28636366b.87.2026.12.14.23.52.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 23:52:35 -0800 (PST)
From: Theodor Arsenij Larionov Trichkine <theodorlarionov@gmail.com>
To: "Jason A . Donenfeld" <Jason@zx2c4.com>
Cc: wireguard@lists.zx2c4.com, netdev@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Theodor Arsenij Larionov Trichkine <theodorlarionov@gmail.com>
Subject: [PATCH net v2] wireguard: device: wait for receive processing in
 wg_stop()
Date: Tue, 15 Dec 2026 10:52:20 +0300
Message-Id: <20261215075220.973519-1-theodorlarionov@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 19 Dec 2026 09:07:09 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit db2952dfbdf1 ("wireguard: device: leverage core stats
allocator"), netdev_run_todo() frees dev->tstats before it calls
wg_destruct(). wg_stop() closes the sockets but does not wait for
receive processing that is already running, so a handshake receive
worker or a NAPI poll can call update_rx_stats() after the stats are
freed. This use-after-free write corrupts the per-cpu object allocated
there next. When that object is a fib6 route cache, route teardown
crashes:

  KASAN: null-ptr-deref in range [0x0000000000000118-0x000000000000011f]
  RIP: 0010:__fib6_drop_pcpu_from.part.0+0x103/0x310

After closing the sockets, wait for wg_receive() calls that are still
running, drain the handshake queue and cancel the handshake receive
workers, flush the crypt workqueue, and quiesce each peer's NAPI with
napi_disable() and napi_enable().

cancel_work_sync() waits only for a worker that is running. Work that
the freezer holds back on the freezable handshake workqueue is
cancelled, so wg_stop() never sleeps on it under RTNL. napi_disable()
waits for a scheduled poll on !CONFIG_SMP as well, where
napi_synchronize() returns immediately.

Transmit needs no change: send4() and send6() return before updating
the stats once the sockets are cleared, and wg_socket_reinit() waits
for senders already past that check.

Fixes: db2952dfbdf1 ("wireguard: device: leverage core stats allocator")
Suggested-by: Paolo Abeni <pabeni@redhat.com>
Cc: stable@vger.kernel.org
Signed-off-by: Theodor Arsenij Larionov Trichkine <theodorlarionov@gmail.com>
---
Found with a custom syzkaller-based fuzzer.

Changes in v2:
- Drain the handshake queue and cancel the handshake receive workers;
  v1 flushed the freezable handshake workqueue under RTNL.
- Quiesce peer NAPI with napi_disable() and napi_enable();
  napi_synchronize() returns immediately on !CONFIG_SMP.
- Link to v1: https://lore.kernel.org/netdev/20261209100126.123746-1-theodorlarionov@gmail.com/

syzbot has reported crashes that fit this bug, closed as invalid or
obsoleted:

  general protection fault in __fib6_drop_pcpu_from (6)
  https://syzkaller.appspot.com/bug?extid=1e7754bbf472315fa1e2
  general protection fault in __fib6_drop_pcpu_from (7)
  https://syzkaller.appspot.com/bug?id=2faf8b62933cd4c2221c6e1babc5cc0a2f3c00b5
  general protection fault in __fib6_drop_pcpu_from (8)
  https://syzkaller.appspot.com/bug?id=720b4a284d4d0cd43e38c0b918c21038cf8b5b70
  general protection fault in dst_dev_put (7)
  https://syzkaller.appspot.com/bug?id=780f554e4d489bd0205400f9fcfcd4f3d7b4e5ea
  general protection fault in dst_dev_put (8)
  https://syzkaller.appspot.com/bug?id=ac1d140e92ae45461c3d66eae7bb4df980be0d7b
  general protection fault in wg_packet_receive
  https://syzkaller.appspot.com/bug?id=508816a33dbf17dd721533884e51359373912e81
  general protection fault in wg_packet_send_staged_packets
  https://syzkaller.appspot.com/bug?extid=74b619ee17a93629f02c
  general protection fault in get_work_pool (2)
  https://syzkaller.appspot.com/bug?id=de35c5142a1ab96aa894e0e461a74cff9ea38c5a
  general protection fault in get_work_pool (3)
  https://syzkaller.appspot.com/bug?extid=4e0017337d722bcb26a9

 drivers/net/wireguard/device.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireguard/device.c b/drivers/net/wireguard/device.c
index 67b07ee2d660..69faedee8009 100644
--- a/drivers/net/wireguard/device.c
+++ b/drivers/net/wireguard/device.c
@@ -117,6 +117,7 @@ static int wg_stop(struct net_device *dev)
 	struct wg_device *wg = netdev_priv(dev);
 	struct wg_peer *peer;
 	struct sk_buff *skb;
+	int cpu;
 
 	mutex_lock(&wg->device_update_lock);
 	list_for_each_entry(peer, &wg->peer_list, peer_list) {
@@ -127,10 +128,20 @@ static int wg_stop(struct net_device *dev)
 		wg_noise_reset_last_sent_handshake(&peer->last_sent_handshake);
 	}
 	mutex_unlock(&wg->device_update_lock);
+	wg_socket_reinit(wg, NULL, NULL);
+	synchronize_net();
 	while ((skb = ptr_ring_consume(&wg->handshake_queue.ring)) != NULL)
 		kfree_skb(skb);
+	for_each_possible_cpu(cpu)
+		cancel_work_sync(&per_cpu_ptr(wg->handshake_queue.worker, cpu)->work);
 	atomic_set(&wg->handshake_queue_len, 0);
-	wg_socket_reinit(wg, NULL, NULL);
+	flush_workqueue(wg->packet_crypt_wq);
+	mutex_lock(&wg->device_update_lock);
+	list_for_each_entry(peer, &wg->peer_list, peer_list) {
+		napi_disable(&peer->napi);
+		napi_enable(&peer->napi);
+	}
+	mutex_unlock(&wg->device_update_lock);
 	return 0;
 }
 
-- 
2.34.1

