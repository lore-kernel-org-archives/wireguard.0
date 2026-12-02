Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E8D606A32C
	for <zx2c4-wireguard@archiver.kernel.org>; Wed,  2 Dec 2026 17:47:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=K5ZM9Q+1
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 1132d0a4;
	Wed, 2 Dec 2026 17:47:56 +0000 (UTC)
Received: from mail-ot1-x32e.google.com (mail-ot1-x32e.google.com
 [2607:f8b0:4864:20::32e])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 2ddea47c
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>; Wed, 2 Dec 2026 17:47:54 +0000 (UTC)
Received: by mail-ot1-x32e.google.com with SMTP id
 46e09a7af769-862aca1ed4dso5096720a34.0
 for <wireguard@lists.zx2c4.com>; Wed, 02 Dec 2026 09:47:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloudflare.com; s=google09082023; t=1796233673; x=1796838473;
 darn=lists.zx2c4.com; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=DhxHl5jJMsM+ZsTEHphr5MfPKUriINvPUdrItrmuBP0=;
 b=K5ZM9Q+1M3vbFPHaWN+C3gqOv/wFdzjTu8aEDFDgVRsOuDsyi8z6xb4miHq4nmoIKE
 Wc9GjOVCsSivf7kwu0CTKx0dEvN3wXyX/a6493eZh9eeek+BzZMgipNfMiIlAs1qk4g9
 /TJxMCOH+yyVuLzIOdY75xkKzoS+h6cnegKnQqeWPZnPPjPffG/k7q/dyDmItsVOcGvE
 pyFmjctXXX7NVCmTVUrlscpgirQg6bfG52XMzTaG0SQHJMQZ6MugmaXzQTGh4FAkbxwA
 DsNxuJVedAU6ro9czm0boratC4Tzoi6OGBBCJbdHotXQx7tstX1AP1J43hJMJkoUwYWN
 eWyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796233673; x=1796838473;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=DhxHl5jJMsM+ZsTEHphr5MfPKUriINvPUdrItrmuBP0=;
 b=lUP3GFGEbNHZ8yJPovEB7zKdEC7pHNxD71QxxZFym91qXXXvtCBm2uCBQ05paSi+vi
 pY0srKssJQ7eG2grnbHLr8ZwDybCRugK6QOeqbXaykJ740rohzhcD4lmX15VShKu4d81
 GXGuqPcs55XF7zyPM9f4AR+R5BuVfKf6DlFK2xxdgb/lUfR/ifoz0getC+QaT3JJoB4O
 svxgUlzxSjGjYoWctRlchxfwky+iWU0qtsvlp2eV4Hz56WiODMK7LShMfBI7BNERMyBD
 UqDharzVNiu/LlRtoKpEXm3SMX/AkWnSVdZYVEX98pWhlEu6Bbdp/kxNFHi8hjiKmm11
 b7AQ==
X-Gm-Message-State: APuU4Z9LBtHN3epfbwCH1ub9LD4p58gve1Yg9akoWNgsvH92eGdCe1IM
 QHLeCwiEDVeN6bEZQ1vu2TgCf4P3HLy7rG18RKGJePjiFY0R+I/pGxDPJZcWSngkPN4=
X-Gm-Gg: AZFdTZegg8xQeahyDZQ892e4/wwRW0admMmJlHf099Lf7G/zfNB8Gdeyn2klmYshrdO
 RjpVgMvRfarjV72tYUx+/tZfEVj32snJdkuTK6GUKOSbjccX0pLhdAbmJorcG7R3ubpbSbUJBD4
 rF/T2QQA2nlKdMFem5P6vpTQXT0HUl/YuJ/GRQuSJTLKYmIHttpnyGOGnYaEWQQLX5ry9SConKz
 2seUcIzmVfzHXptFmEe+Va6Wy+pCr2iMKMhQbM7hRu7+HfKMKrI2Gu7WHmNkVZdRqGcYziUGbN2
 rxJeqywM+uQOAjt0nSQ4SMyHilsqwcYUNQdrdDWTX+ung3zb86Wwf6muR/Jeei30NtD/9Qo8+nk
 LRHtArAUQo/GvOIsBJ+lA4hR2h6rggY+A67TdQsIXYVq/L08v03zsUefcyktybMcNiL+lFhYXqH
 Gxpl+dVXnVSbTZjgic1h0TiHjfbx2cmYnWNlRMvyb+sqYWQmoROqeo2oIw5e+SE03Nj1S/fpnBq
 Whj4wpoQLmDWFYx1BMWogGQSokT38S+nzTQE/wcI1ncpx1XVCrYymoGi5GvtUSrhpLXISg6tNVN
 LYhwbJ4I6UXz1IVUow==
X-Received: by 2002:a05:6830:43a0:b0:862:bb04:b567 with SMTP id
 46e09a7af769-86315932b63mr42370780a34.29.1796233672675; 
 Wed, 02 Dec 2026 09:47:52 -0800 (PST)
Received: from [127.0.1.1] ([2a09:bac6:bf21:3b05::5e1:2c])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8639242b7eesm13803946a34.24.2026.12.02.09.47.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 09:47:52 -0800 (PST)
From: Chris J Arges <carges@cloudflare.com>
Date: Wed, 02 Dec 2026 11:47:39 -0600
Subject: [PATCH net v4] wireguard: drain per-peer queues with sentinels
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-fix-wg-peer-removal-v4-1-55e7d45fd250@cloudflare.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23NQW7CMBAF0Ksgr2vk8SSkZsU9EAszHoOrECM7m
 FYod8ekVVWpWf7Rn/cfInMKnMV29RCJS8ghDjU0bytBZzucWAZXs9BKb5RRIH34lPeTvDInmfg
 Si+1lg57QKKcQQNTPa+Jam9W9GHgUh+9jvh0/mMaX96qdQx5j+pq3C8zlnxm9OFNAguysAqN8S
 +4IO+rjzfneJl5TvMwzRf+BAJchXSFF1rF5b3XT2kUIfyEA6JYhrBBuyHeIpJ1p/kHTND0BEjH
 H+GQBAAA=
X-Change-ID: 20260901-fix-wg-peer-removal-43fc390d0311
To: "Jason A. Donenfeld" <Jason@zx2c4.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: wireguard@lists.zx2c4.com, netdev@vger.kernel.org, 
 kernel-team@cloudflare.com, Chris J Arges <carges@cloudflare.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796233671; l=9967;
 i=carges@cloudflare.com; h=from:subject:message-id;
 bh=cU2hdTGFqWAFkpf5wUkHQ2qS6xu5RxpCDzlxJB7SxME=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgaxY1IIT5oTohBZJmhnVgJo2HsM7Sv
 9I0LdJCgpeGX6gAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QO84MIXqdnBOlN7qFtzbTd4fOZWc2MMfKnnh9fayxo0Xxqvi0g5g6RuO7Ll2cd/OhBhaGQ6sK8M
 JAK3Gj+xUOQY=
X-Developer-Key: i=carges@cloudflare.com; a=openssh;
 fpr=SHA256:Cun99EBiH0EV7wvmfTBF9eDrld2NJx+aD4ScWZ45Q5M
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

peer_remove_after_dead() flushes device-wide packet crypto and handshake
workqueues while holding RTNL. Unrelated peers can keep those workqueues
busy, delaying removal and other users of RTNL.

After closing packet admission, append an internal sentinel to each of
the peer's TX and RX queues and wait for their completions. The serial
consumers reach each sentinel only after handling all preceding packets.
Reserve an extra queue slot for each sentinel so full queues can drain.

A crypto helper can publish a packet's final state before queuing TX work
or scheduling NAPI. An already-running consumer can process the packet
and its following sentinel during that interval. Guard publication and
notification in RCU read-side sections, then wait for a grace period after
both completions. This finishes those notification calls before flushing
the peer's TX work and disabling NAPI. Use synchronize_net() to expedite
this wait while RTNL is held.

Keep the sentinels on the remover's stack until the consumers finish, and
recognize them before normal packet, keypair and reference handling.
Flush only this peer's handshake work; timer teardown already flushes its
key-clearing work.

Signed-off-by: Chris J Arges <carges@cloudflare.com>
---
Changes in v4:
- Use synchronize_net() for grace period sync
- Clarify and update comments.
- Link to v3: https://patch.msgid.link/20261117-fix-wg-peer-removal-v3-1-36cf733c2d94@cloudflare.com

Changes in v3:
- Use sentinel approach and not use atomic counts for every RX/TX packet.
- Link to v2: https://patch.msgid.link/20260913-fix-wg-peer-removal-v2-1-0cade985245a@cloudflare.com

Changes in v2:
- wait for RX packets to drain from peer’s NAPI queue
- Link to v1: https://patch.msgid.link/20260902-fix-wg-peer-removal-v1-1-7a0190f5cdb1@cloudflare.com
---
 drivers/net/wireguard/peer.c     | 42 ++++++++++++++++++++++++----------------
 drivers/net/wireguard/queueing.c | 10 ++++++++++
 drivers/net/wireguard/queueing.h | 27 ++++++++++++++++++--------
 drivers/net/wireguard/receive.c  |  4 ++++
 drivers/net/wireguard/send.c     |  4 ++++
 5 files changed, 62 insertions(+), 25 deletions(-)

diff --git a/drivers/net/wireguard/peer.c b/drivers/net/wireguard/peer.c
index 1cb502a932e0..0aa17fa0a082 100644
--- a/drivers/net/wireguard/peer.c
+++ b/drivers/net/wireguard/peer.c
@@ -93,6 +93,10 @@ static void peer_make_dead(struct wg_peer *peer)
 
 static void peer_remove_after_dead(struct wg_peer *peer)
 {
+	struct sk_buff tx = { }, rx = { };
+	DECLARE_COMPLETION_ONSTACK(tx_done);
+	DECLARE_COMPLETION_ONSTACK(rx_done);
+
 	WARN_ON(!peer->is_dead);
 
 	/* No more keypairs can be created for this peer, since is_dead protects
@@ -105,28 +109,32 @@ static void peer_remove_after_dead(struct wg_peer *peer)
 	 */
 	wg_timers_stop(peer);
 
-	/* The transition between packet encryption/decryption queues isn't
-	 * guarded by is_dead, but each reference's life is strictly bounded by
-	 * two generations: once for parallel crypto and once for serial
-	 * ingestion, so we can simply flush twice, and be sure that we no
-	 * longer have references inside these queues.
+	/* While is_dead guards against new TX/RX, there may be existing items
+	 * in encryption/decryption queues. To address that, queue a sentinel
+	 * on those queues and wait for completion for both tx/rx queues.
+	 */
+	wg_prev_queue_enqueue_sentinel(&peer->tx_queue, &tx, &tx_done);
+	wg_prev_queue_enqueue_sentinel(&peer->rx_queue, &rx, &rx_done);
+	queue_work_on(wg_cpumask_choose_online(&peer->serial_work_cpu, peer->internal_id),
+		      peer->device->packet_crypt_wq, &peer->transmit_packet_work);
+	napi_schedule(&peer->napi);
+	wait_for_completion(&tx_done);
+	wait_for_completion(&rx_done);
+
+	/* Handle edge cases where a consumer can finish a packet before crypto
+	 * helper schedules the consumer again. Use RCU sync to ensure that all
+	 * notification helpers finish. Expedite the grace period under RTNL.
 	 */
+	synchronize_net();
 
-	/* a) For encrypt/decrypt. */
-	flush_workqueue(peer->device->packet_crypt_wq);
-	/* b.1) For send (but not receive, since that's napi). */
-	flush_workqueue(peer->device->packet_crypt_wq);
-	/* b.2.1) For receive (but not send, since that's wq). */
+	/* Keep the sentinels alive until both consumers have finished. */
+	flush_work(&peer->transmit_packet_work);
 	napi_disable(&peer->napi);
-	/* b.2.1) It's now safe to remove the napi struct, which must be done
-	 * here from process context.
-	 */
+	/* netif_napi_del() must run in process context. */
 	netif_napi_del(&peer->napi);
 
-	/* Ensure any workstructs we own (like transmit_handshake_work or
-	 * clear_peer_work) no longer are in use.
-	 */
-	flush_workqueue(peer->device->handshake_send_wq);
+	/* wg_timers_stop() already flushed clear_peer_work. */
+	flush_work(&peer->transmit_handshake_work);
 
 	/* After the above flushes, a peer might still be active in a few
 	 * different contexts: 1) from xmit(), before hitting is_dead and
diff --git a/drivers/net/wireguard/queueing.c b/drivers/net/wireguard/queueing.c
index 26d235d15235..db3b94e57db7 100644
--- a/drivers/net/wireguard/queueing.c
+++ b/drivers/net/wireguard/queueing.c
@@ -77,6 +77,16 @@ bool wg_prev_queue_enqueue(struct prev_queue *queue, struct sk_buff *skb)
 	return true;
 }
 
+void wg_prev_queue_enqueue_sentinel(struct prev_queue *queue, struct sk_buff *skb,
+				    struct completion *completion)
+{
+	PACKET_CB(skb)->completion = completion;
+	atomic_set_release(&PACKET_CB(skb)->state, PACKET_STATE_DRAIN);
+	/* Reserve an extra slot even if the queue is full. */
+	atomic_inc(&queue->count);
+	__wg_prev_queue_enqueue(queue, skb);
+}
+
 struct sk_buff *wg_prev_queue_dequeue(struct prev_queue *queue)
 {
 	struct sk_buff *tail = queue->tail, *next = smp_load_acquire(&NEXT(tail));
diff --git a/drivers/net/wireguard/queueing.h b/drivers/net/wireguard/queueing.h
index 663b19b78395..253dbe6db506 100644
--- a/drivers/net/wireguard/queueing.h
+++ b/drivers/net/wireguard/queueing.h
@@ -7,6 +7,7 @@
 #define _WG_QUEUEING_H
 
 #include "peer.h"
+#include <linux/completion.h>
 #include <linux/types.h>
 #include <linux/skbuff.h>
 #include <linux/ip.h>
@@ -53,12 +54,16 @@ void wg_packet_encrypt_worker(struct work_struct *work);
 enum packet_state {
 	PACKET_STATE_UNCRYPTED,
 	PACKET_STATE_CRYPTED,
-	PACKET_STATE_DEAD
+	PACKET_STATE_DEAD,
+	PACKET_STATE_DRAIN
 };
 
 struct packet_cb {
 	u64 nonce;
-	struct noise_keypair *keypair;
+	union {
+		struct noise_keypair *keypair;
+		struct completion *completion;
+	};
 	atomic_t state;
 	u32 mtu;
 	u8 ds;
@@ -133,6 +138,10 @@ void wg_prev_queue_init(struct prev_queue *queue);
 /* Multi producer */
 bool wg_prev_queue_enqueue(struct prev_queue *queue, struct sk_buff *skb);
 
+/* Called only after packet admission has stopped. */
+void wg_prev_queue_enqueue_sentinel(struct prev_queue *queue, struct sk_buff *skb,
+				    struct completion *completion);
+
 /* Single consumer */
 struct sk_buff *wg_prev_queue_dequeue(struct prev_queue *queue);
 
@@ -176,27 +185,29 @@ static inline int wg_queue_enqueue_per_device_and_peer(
 
 static inline void wg_queue_enqueue_per_peer_tx(struct sk_buff *skb, enum packet_state state)
 {
-	/* We take a reference, because as soon as we call atomic_set, the
-	 * peer can be freed from below us.
-	 */
+	/* Keep the peer alive across state publication and TX scheduling. */
 	struct wg_peer *peer = wg_peer_get(PACKET_PEER(skb));
 
+	/* Teardown waits for this section after the drain sentinel completes. */
+	rcu_read_lock();
 	atomic_set_release(&PACKET_CB(skb)->state, state);
 	queue_work_on(wg_cpumask_choose_online(&peer->serial_work_cpu, peer->internal_id),
 		      peer->device->packet_crypt_wq, &peer->transmit_packet_work);
 	wg_peer_put(peer);
+	rcu_read_unlock();
 }
 
 static inline void wg_queue_enqueue_per_peer_rx(struct sk_buff *skb, enum packet_state state)
 {
-	/* We take a reference, because as soon as we call atomic_set, the
-	 * peer can be freed from below us.
-	 */
+	/* Keep the peer alive across state publication and RX scheduling. */
 	struct wg_peer *peer = wg_peer_get(PACKET_PEER(skb));
 
+	/* Teardown waits for this section after the drain sentinel completes. */
+	rcu_read_lock();
 	atomic_set_release(&PACKET_CB(skb)->state, state);
 	napi_schedule(&peer->napi);
 	wg_peer_put(peer);
+	rcu_read_unlock();
 }
 
 #ifdef DEBUG
diff --git a/drivers/net/wireguard/receive.c b/drivers/net/wireguard/receive.c
index 824bbefce61c..beca1e6308dd 100644
--- a/drivers/net/wireguard/receive.c
+++ b/drivers/net/wireguard/receive.c
@@ -452,6 +452,10 @@ int wg_packet_rx_poll(struct napi_struct *napi, int budget)
 	       (state = atomic_read_acquire(&PACKET_CB(skb)->state)) !=
 		       PACKET_STATE_UNCRYPTED) {
 		wg_prev_queue_drop_peeked(&peer->rx_queue);
+		if (unlikely(state == PACKET_STATE_DRAIN)) {
+			complete(PACKET_CB(skb)->completion);
+			break;
+		}
 		keypair = PACKET_CB(skb)->keypair;
 		free = true;
 
diff --git a/drivers/net/wireguard/send.c b/drivers/net/wireguard/send.c
index 67d01478eb76..e72264b64e72 100644
--- a/drivers/net/wireguard/send.c
+++ b/drivers/net/wireguard/send.c
@@ -270,6 +270,10 @@ void wg_packet_tx_worker(struct work_struct *work)
 	       (state = atomic_read_acquire(&PACKET_CB(first)->state)) !=
 		       PACKET_STATE_UNCRYPTED) {
 		wg_prev_queue_drop_peeked(&peer->tx_queue);
+		if (unlikely(state == PACKET_STATE_DRAIN)) {
+			complete(PACKET_CB(first)->completion);
+			break;
+		}
 		keypair = PACKET_CB(first)->keypair;
 
 		if (likely(state == PACKET_STATE_CRYPTED))

---
base-commit: 0e4c3240b03093264d501ab24c65726d29921987
change-id: 20260901-fix-wg-peer-removal-43fc390d0311

Best regards,
--  
Chris J Arges <carges@cloudflare.com>

