Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F35E606A330
	for <zx2c4-wireguard@archiver.kernel.org>; Fri, 11 Dec 2026 09:19:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tfILCFlD
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id dbe4d816;
	Fri, 11 Dec 2026 09:19:23 +0000 (UTC)
Received: from mail-ej1-x630.google.com (mail-ej1-x630.google.com
 [2a00:1450:4864:20::630])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 635672ed
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Fri, 11 Dec 2026 09:19:17 +0000 (UTC)
Received: by mail-ej1-x630.google.com with SMTP id
 a640c23a62f3a-c5336a723adso93802866b.2
 for <wireguard@lists.zx2c4.com>; Fri, 11 Dec 2026 01:19:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796980757; x=1797585557; darn=lists.zx2c4.com;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=152vXEMgE3NjfvCTnYkNUX8WNJbjDzqe+hBYyDlL098=;
 b=tfILCFlDzuytcgreknKfk/uxxBB2iOpd4QamVnCw29hiFhcU5JkgnP0KE3Advf8F9+
 boiFy6uvFpmeYFNSXP5utMB/ZLiz2KZPkFFb6wOPR6c87FhR1fSgW9zc6Mkpm9KvX/7o
 1YCOsWSYNPPj5tScQmL5ktfuMY+RQ0+LUeEBarRz9wsSdAxmHPW6Y5j3+89SLbkp8Tl7
 15VafpsNVYYu0pkLzVEQ4Pp++MLddvNpyZvPR0TjjwWYxfG7pGApl9OtQph5L1pGTVVU
 0qa794LaiI9Di1hblNTvRw4aILGsGIXWQfJmrnNEbIq2Y0+hEucgxxuT1n4a8Nhbl+Qz
 F5Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796980757; x=1797585557;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=152vXEMgE3NjfvCTnYkNUX8WNJbjDzqe+hBYyDlL098=;
 b=lAquRU9KZu8r+E0w46yzD6+HK7599rnmKh6yoR7FWWZKSJqbhOXVLfUHAx8W+ffCE/
 Ijv/YL1yP8iJeLv1AuFZiVWOkn3EgfVussQ/AfxPNtuwTG++xkjUbYIHOqPvXIq8jQfq
 ImxUwOXMGsoerieRqDlLqbRA3ghbuhfRCAEkojLfYMSTjfF7wjMeUn91RB6Wx92d9/OA
 9MHtS9gnY8gu1c1bjS3yEWHCCuaPUlKCLkdkNL+RgTsoi5VzOb8YHOeNKLuv0SRRlOGB
 EgtS13GKcWxcLgMmKBpiVlMjfAqh/bGKNSm/WHHRfTYZ9ZjAcbmRpTE2NCMPClSEdFWh
 cSxg==
X-Gm-Message-State: APuU4Z8TNJIVVNTKNirtCay1C46cv41lf2EYin81ZStTLQ9thQF6HBbL
 dy6PSXJdfL9LCpuQkdNmL7ObWAB+P7vY4IIid1LOB4mN7KoqXUaalZjg
X-Gm-Gg: AZFdTZeiEu3nPyW/ZcpDAXtvCZ6JxF7fhafJgErcqtye+0JzF9sxX3w9gBoCB1Qwr2b
 T8AvDyx75L64am8+hNWMMlOdkdHQd1IcAl+xl8lZ0qqfZ/AR3p2YxBAP6KBKtmgCeSebUcBqKbK
 wtwdKSStz9rud/pGs/pWQHi/wLYg8xXmGQwxKvRsfMmpI8aRtbBWginrOR9w2kfW5TfvB5rR+X2
 34HhoPFAEEr/cX1qwtVFxvcwI9fnsjdWtHUoZ9tJ0rx2iel3Foj5/gsaaNeR1IwYMaEd+gqORjN
 lnskax24hVSINEZEd3XtYVXh7ajhK9U3hf/q9ew76uGp/U+pWCLA9OjXaYAE4y7s2JdJBHAuC5u
 dU+yyqoIHAiksb69Jco02BhicYwCF2G3xnkQOJhrjOqGgk+ZlCNTNRIZmqwQ81kHcS3CFAuqsy6
 qpwxssCrvVK8bRNO0CFseZPoud5R7aA8GwMjik8+RRwsmuF4J3XxktOm9cJPcZTuWwWPUcKzH7r
 sUHIwd1Aj9Dkku62A69dZqGew1KOFb8Qac4MaDZJza5xD864UMR8tH1Kzec5VXtPW31fa6nOb8E
 EtMvbZx3YMh1Mel8T/i79oPil/Us+yknwLLV2uYZ8c6NBq4S
X-Received: by 2002:a17:906:9c89:b0:c55:4ffb:cd96 with SMTP id
 a640c23a62f3a-c55d10fabcbmr147064266b.10.1796980756637; 
 Fri, 11 Dec 2026 01:19:16 -0800 (PST)
Received: from Air-pasichndev ([188.163.8.107])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55d0bc812dsm60074866b.77.2026.12.11.01.19.15
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 11 Dec 2026 01:19:16 -0800 (PST)
From: Andrii Pasichnyk <apasichnik9@gmail.com>
To: "Jason A . Donenfeld" <Jason@zx2c4.com>
Cc: wireguard@lists.zx2c4.com, netdev@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Shuah Khan <shuah@kernel.org>,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH net v4 1/3] wireguard: peer: free packets left on the receive
 queue on removal
Date: Fri, 11 Dec 2026 11:19:12 +0200
Message-ID: <20261211091914.20358-2-apasichnik9@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211091914.20358-1-apasichnik9@gmail.com>
References: <20261211091914.20358-1-apasichnik9@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

peer_remove_after_dead() flushes the crypt workqueue and then disables
the peer's NAPI. Once a disable is pending, __napi_poll() completes the
instance after the poll returns even if it used its whole budget, so a
peer removed while more than one budget of decrypted packets waits on
rx_queue keeps the rest there. Each entry holds a keypair and a peer
reference, so neither is ever released; the WARN_ON in rcu_release()
that checks for leftovers is never reached either.

This is more than lost memory. rcu_release() is what zeroes the peer,
and with it the preshared key and the precomputed static-static secret,
and keypair_free_rcu() is what frees the session keys, so that key
material stays in memory. kref_release() is also what takes the peer's
handshake entry out of index_hashtable, so the removed peer stays
reachable through it.

Free what is left on rx_queue once the NAPI is gone and nothing reads
the queue any more.

Found by an LLM review of the peer removal path (Claude). I checked it
by hand against __napi_poll() and on a single-CPU MIPS router (Realtek
RTL8196E), and reproduced it with the WireGuard selftest VM (x86 KVM):
remove a peer while a UDP flood keeps its receive queue busy, re-add it,
bring the session back up, repeat, then run the selftest's
created/destroyed object check. With 1 vCPU the unpatched kernel leaks a
peer and its keypair in 25-40% of such removals ("wg0: Peer 11: merely
created"); with this patch, 0 in 210. Patch 3 adds the loop to
netns.sh.

Fixes: e7096c131e51 ("net: WireGuard secure network tunnel")
Signed-off-by: Andrii Pasichnyk <apasichnik9@gmail.com>
---
 drivers/net/wireguard/peer.c | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireguard/peer.c b/drivers/net/wireguard/peer.c
index 1cb502a93..a1eb33b07 100644
--- a/drivers/net/wireguard/peer.c
+++ b/drivers/net/wireguard/peer.c
@@ -91,6 +91,19 @@ static void peer_make_dead(struct wg_peer *peer)
 	/* The caller must now synchronize_net() for this to take effect. */
 }
 
+/* Each receive queue entry holds a keypair and a peer reference. */
+static void peer_purge_rx_queue(struct wg_peer *peer)
+{
+	struct sk_buff *skb;
+
+	while ((skb = wg_prev_queue_peek(&peer->rx_queue)) != NULL) {
+		wg_prev_queue_drop_peeked(&peer->rx_queue);
+		wg_noise_keypair_put(PACKET_CB(skb)->keypair, false);
+		wg_peer_put(peer);
+		dev_kfree_skb(skb);
+	}
+}
+
 static void peer_remove_after_dead(struct wg_peer *peer)
 {
 	WARN_ON(!peer->is_dead);
@@ -108,8 +121,9 @@ static void peer_remove_after_dead(struct wg_peer *peer)
 	/* The transition between packet encryption/decryption queues isn't
 	 * guarded by is_dead, but each reference's life is strictly bounded by
 	 * two generations: once for parallel crypto and once for serial
-	 * ingestion, so we can simply flush twice, and be sure that we no
-	 * longer have references inside these queues.
+	 * ingestion, so we can simply flush twice, and be sure that no crypto
+	 * worker still holds a packet of this peer. rx_queue may still hold
+	 * packets after that; see below.
 	 */
 
 	/* a) For encrypt/decrypt. */
@@ -122,6 +136,11 @@ static void peer_remove_after_dead(struct wg_peer *peer)
 	 * here from process context.
 	 */
 	netif_napi_del(&peer->napi);
+	/* A NAPI that is being disabled completes after the poll in progress,
+	 * even if that poll used its whole budget, so rx_queue may still hold
+	 * packets, and nothing reads it any more.
+	 */
+	peer_purge_rx_queue(peer);
 
 	/* Ensure any workstructs we own (like transmit_handshake_work or
 	 * clear_peer_work) no longer are in use.

base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
-- 
2.43.0

