Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26122606A32D
	for <zx2c4-wireguard@archiver.kernel.org>; Thu, 26 Nov 2026 09:47:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VqYKeiMy
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 27cc194d;
	Thu, 26 Nov 2026 09:47:37 +0000 (UTC)
Received: from mail-ej1-x62f.google.com (mail-ej1-x62f.google.com
 [2a00:1450:4864:20::62f])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 8fc0254c
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Thu, 26 Nov 2026 09:47:30 +0000 (UTC)
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-c4d581da0aaso943326166b.2
 for <wireguard@lists.zx2c4.com>; Thu, 26 Nov 2026 01:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795686450; x=1796291250; darn=lists.zx2c4.com;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ebxm1DL45nJQcO9+sb8DXg3JXXQ3y5h9iFkKaPDLveg=;
 b=VqYKeiMyDtzC7OX3drODt8fPeJRWpxQqJDGa+TegqEwmtz088OSA1y15JMYpZsYc0s
 q40gYUWfzqr3JevhU4w9ZXVpMNwPQ1Lgkl94UkeKful278sd/G6VPWYSOWC+B933JzqX
 ngS6ZjU3ELoXqq3jPCikt8AWg7hQTUOyepr+D27DPG3b/5aozGMnGTasFBNDOmEJl1nZ
 dLL+MueQmy3beUcu0WQ2rle6vRqohhRv7ZZKC+mR0QoOWbTkl0cLShiw3v5m6MbmgdXa
 fQ2k1K1YlO6qrBvvGWXm+Z3uBeysvG79YoxroKBzqnHCNhS567SRKUM5zQQqwqhWZQJx
 robw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795686450; x=1796291250;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ebxm1DL45nJQcO9+sb8DXg3JXXQ3y5h9iFkKaPDLveg=;
 b=aTaEDxbqZ1ZUBqN/QvAN8KjqTw/KKZjEcjT4s/NU5vtHpPPQ61auQJ+TMij+HPhpfd
 4AkbUi0wX1MrPJsBUbFFndsSRxlIP0I4afv04m7i88ugiRy+521wwK5NRN10FLKelgr/
 fncZ9MlvKbfBgYnsSTGkX0O1LoINpN1r0g4dNhB1/SjDAQn0e0EuR8mMjmQNWpL1dnFx
 9jxxDgpRf4une6HIe4q5UgtF2lCMsb4wwl/Dy284g7rfUPQht0J+U9hcjY5P/bfeZNW6
 K7CMrp2B1NzfdNWFmPPFBwQ5PFJyDDCQJP6YjG0uvSuiOQ1unnZWWJfb2CIAZWACbVtZ
 un/w==
X-Gm-Message-State: APuU4Z/fXN0VLv50SfN7G5tf+7ufjfZKRBkRAtFOHTE1QaQ74tqzXLoz
 3KUjkzspRyRttcmQFNlQCyfQCOR+SzV6VEldn/lrHa5iWZ5YTQmGwFuy
X-Gm-Gg: AZFdTZd5/QSaEFjGDxW4zLPq/awdarf7PW+axWr4UmIeF8mlqrcHRpIOBhH2QeR3gh/
 3U46gDtf6eZ76Q9NSot3pEcDeUsnMMlaf+cBkFO391x1selylqo7OpZRF7MOPxkeE7bfjTCCDq7
 hKu0LAtWEtMMSUn4cuJh/Emnmyh1dlzhB3AQLOigePYkgS1NGe2v4DuqKgRxvGEUqSqnEFk7usx
 /oT2ZxD26pQgQzL64xXpHK34gl4g2u62ozqjru4H/CXRNMkRvqVuEArYWlSb3pIM4tzSOnWCX4q
 Ul5PUyeCozbP4mgHHtNXr3UJJkHzWtgr/KeTMbEG0+JkCccgL4fMb9Cyggt6yGbnFQ4f6U1H7EZ
 xUtuVTgpA+Vhi1NL8yX6ZCE6XHlwJT9bb9MomYFnLSqs4jO24xj7zHU4wm+QtGdIdh3zerJPq20
 XqFkpC+j7860QX8GkhJP4d9nxGqGjomQSc9IdfEUb2B5b6Xyvo0F1/Sz8puCG3S4yBflfD3pHka
 vZOEG3QT4UrbaWJ4XElmuygawZGYJg9IhZ6g/XAV38PQf/R5W6ImTHYGTC5AVSw8V8c5gAEFrJz
 PYbTQyCiijE5oOW93HY5bb6QtkDlcahp+KNvIy5Y7HT1+Fhg
X-Received: by 2002:a17:906:c10e:b0:c41:5e31:5184 with SMTP id
 a640c23a62f3a-c513a99abe6mr1685897766b.13.1795686450072; 
 Thu, 26 Nov 2026 01:47:30 -0800 (PST)
Received: from Air-pasichndev ([188.163.8.107])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513b002b9fsm727100666b.78.2026.11.26.01.47.29
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 26 Nov 2026 01:47:29 -0800 (PST)
From: Andrii Pasichnyk <apasichnik9@gmail.com>
To: "Jason A . Donenfeld" <Jason@zx2c4.com>
Cc: wireguard@lists.zx2c4.com, netdev@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Shuah Khan <shuah@kernel.org>,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH net v2 1/2] wireguard: peer: free packets left on the per-peer
 queues on removal
Date: Thu, 26 Nov 2026 11:47:21 +0200
Message-ID: <20261126094722.73025-2-apasichnik9@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261126094722.73025-1-apasichnik9@gmail.com>
References: <20261126094722.73025-1-apasichnik9@gmail.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
reference, so the peer is never released; the WARN_ON in rcu_release()
that checks for leftovers is never reached either.

Free whatever is left on both per-peer queues once nothing can feed them
any more: receive entries are single packets, transmit entries lists.

Reproduced with the WireGuard selftest VM (x86 KVM): remove a peer while
a UDP flood keeps its receive queue busy, re-add it, bring the session
back up, repeat, then run the selftest's created/destroyed object check.
With 1 vCPU the unpatched kernel leaks a peer and its keypair in 25-40%
of such removals ("wg0: Peer 11: merely created"); with this patch, 0 in
212 removals. The next patch adds the loop to netns.sh.

Fixes: e7096c131e51 ("net: WireGuard secure network tunnel")
Signed-off-by: Andrii Pasichnyk <apasichnik9@gmail.com>
---
 drivers/net/wireguard/peer.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/net/wireguard/peer.c b/drivers/net/wireguard/peer.c
index 1cb502a93..3e08898ce 100644
--- a/drivers/net/wireguard/peer.c
+++ b/drivers/net/wireguard/peer.c
@@ -91,6 +91,25 @@ static void peer_make_dead(struct wg_peer *peer)
 	/* The caller must now synchronize_net() for this to take effect. */
 }
 
+/* Each queue entry holds a keypair and a peer reference. Transmit entries
+ * are lists of packets, receive entries single packets.
+ */
+static void peer_purge_queue(struct wg_peer *peer, struct prev_queue *queue,
+			     bool lists)
+{
+	struct sk_buff *first;
+
+	while ((first = wg_prev_queue_peek(queue)) != NULL) {
+		wg_prev_queue_drop_peeked(queue);
+		wg_noise_keypair_put(PACKET_CB(first)->keypair, false);
+		wg_peer_put(peer);
+		if (lists)
+			kfree_skb_list(first);
+		else
+			dev_kfree_skb(first);
+	}
+}
+
 static void peer_remove_after_dead(struct wg_peer *peer)
 {
 	WARN_ON(!peer->is_dead);
@@ -122,6 +141,11 @@ static void peer_remove_after_dead(struct wg_peer *peer)
 	 * here from process context.
 	 */
 	netif_napi_del(&peer->napi);
+	/* A NAPI being disabled completes after at most one more poll, which
+	 * may leave packets on rx_queue that still hold references.
+	 */
+	peer_purge_queue(peer, &peer->rx_queue, false);
+	peer_purge_queue(peer, &peer->tx_queue, true);
 
 	/* Ensure any workstructs we own (like transmit_handshake_work or
 	 * clear_peer_work) no longer are in use.

base-commit: e509726660dd06ce107437aecf7c106c9d3fc1e7
-- 
2.43.0

