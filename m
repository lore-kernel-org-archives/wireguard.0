Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F15B606A31D
	for <zx2c4-wireguard@archiver.kernel.org>; Fri, 11 Dec 2026 09:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IJj7pvqw
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 94437e28;
	Fri, 11 Dec 2026 09:19:25 +0000 (UTC)
Received: from mail-ej1-x62d.google.com (mail-ej1-x62d.google.com
 [2a00:1450:4864:20::62d])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 12b23029
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Fri, 11 Dec 2026 09:19:18 +0000 (UTC)
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-c5198302d38so81379166b.0
 for <wireguard@lists.zx2c4.com>; Fri, 11 Dec 2026 01:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796980758; x=1797585558; darn=lists.zx2c4.com;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=H7AguWI0QipMIA3+UDeBxK2DFc3aKTaoAF264HhVA2s=;
 b=IJj7pvqwZbyb1zHvYw0FgT1I8LBPHLrmTMagXI7nxBWYLQ+Gl2QWBwVw5dcUrVuCOh
 rToBvgev8SBFItNl7pw8l2s/0q84CU3dAyC7zO/gE2FJ7Xxo4Ccr1q0JLsMXlaVyJ/x/
 vx7dGItAHay6OA0apJSp+QxaVIGLk1RSOYPN9dH/AMJ5UvYVTldh+0XbkrxD7/P8IMqW
 vvZzEm0Ez9OAHlXMRTqmHdXbVaCjCGmiqrukn/t1zUz9/dE56Q4FhiagfsS50oqgBWNu
 GGCI/2JA0RSVoebjmzQPSvGbmcBkFTIvyZSXwr21UXLQCXE1n4Co5BuB7zTF+IRfmu/7
 uwmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796980758; x=1797585558;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=H7AguWI0QipMIA3+UDeBxK2DFc3aKTaoAF264HhVA2s=;
 b=PhPH1ia+sN65Abcvqcc7Xzf8ckvro/ZjhKYjpmwVG5AeHyNPnYlUHADa2egYaPzq4D
 iqOWdNsV2BhpZQLVccTpoN9ux84bOkiJFUzUCZv//B2NVCO49mkzPDezcVd7QdCyRKyW
 ZYvrXiB/zo+he0CRniQ27ITKycowOS/tclSuJgiYi0o2YF+8fsFdg/pu7FTEcTWCd4yP
 JZH74ZUZFAGDDbfxPXwKv3b8ufC9X2IgW+ueVeGZ34eJLKtPY9m+t6IDKrBbfCpmEwwI
 LpXNhqVfSGfDlpMcU18SSak3Em/3WbLqh7yfArXMaQISqVrskWTI51imsjdouWUY1LA7
 6gcQ==
X-Gm-Message-State: AB4q+uHWsYsXYKbEXDyHCAVBTNg/g9F2QcOEQ8RG+zgR0RYVsuRpb+bo
 1bx4Y2Pug1pZSTiKaE/urzmVKiND0jrarvvgvdO6QM9TdZHZzTOXQp+q
X-Gm-Gg: AZFdTZfq94BEcGeEc8tmrVtNLKRcfYmvXPr6JS0UtgkMvm/GRONjqCiUWF9/oxrdRHf
 4oefEXYgrfkz9/vGDvQYXLeKmQVfAoyVS8+YtanDMw9n0YGDp1+iAh0ugeCRd4BtLAgA7WDKhA2
 2zb6RC/i3ZVfsKrSJvkIGvQeOpPBRA0AbebordKSEImGAFsUMkWYpB5tVuqfEkQmu4TO1oADb1B
 7OQVWQgnxhP3f1pgM933FikTrfBBBgCW3C4tXnU49J50UcVVqecb7rJOQtxUV/Yy/VJ5MNvrj+Y
 XnlY/xIhz7MfjaL9g29sXbip8Z5GnEcn/Ih4JL1DQXtqtMOhqmAsccdR5wn//JlDjjj0xThBfZG
 /4mJvsj5qLVaiFOfpt+Y7vYIzQi7nWXGy151/7JQLaELAYMtLAIfn7OCKVqJJcTieMfhiGshPMB
 4X27W+dcb8eTYJLlcxz86t3wPVMS2jEnis32ktBtHZt/jXXj2a89GHmgBQy6Djub44ZOblAPGJk
 I7636Bo3jfaW6asMDCkK3MSy2RgIdhAUsROYdOTD306HBXYXidqOYRJxN8dO8K0XUPqxdeCSULV
 V/dBaKX/hpJ1w9FySOZ2aYUuSujQNRw0DSP4vWisZJg67eaXaxfW9/Q9UDZmlqQmmas8uA==
X-Received: by 2002:a17:907:1caa:b0:c55:8c17:3798 with SMTP id
 a640c23a62f3a-c55d11792e9mr130401366b.33.1796980757543; 
 Fri, 11 Dec 2026 01:19:17 -0800 (PST)
Received: from Air-pasichndev ([188.163.8.107])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55d0bc812dsm60074866b.77.2026.12.11.01.19.16
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 11 Dec 2026 01:19:17 -0800 (PST)
From: Andrii Pasichnyk <apasichnik9@gmail.com>
To: "Jason A . Donenfeld" <Jason@zx2c4.com>
Cc: wireguard@lists.zx2c4.com, netdev@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Shuah Khan <shuah@kernel.org>,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH net v4 2/3] wireguard: peer: wait for transmit_packet_work on
 removal
Date: Fri, 11 Dec 2026 11:19:13 +0200
Message-ID: <20261211091914.20358-3-apasichnik9@gmail.com>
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

peer_remove_after_dead() flushes packet_crypt_wq twice, the second time
to wait for the peer's transmit_packet_work. That does not always cover
it. All peers share one encrypt ring, so an encrypt worker that was
queued for another peer after the first flush began can take a packet of
the peer being removed. The second flush waits for that worker, but the
transmit_packet_work it queues is queued after the second flush began,
and nothing waits for that.

wg_packet_tx_worker() can then still be running when
peer_remove_after_dead() drops its reference. The worker's
wg_peer_put() for the last entry on tx_queue is then the final one, and
the loop goes on to peek peer->tx_queue. If a grace period ends in
between, for instance across the cond_resched() in the loop,
rcu_release() has zeroed and freed the peer by then.

Flush transmit_packet_work after the second workqueue flush. By then no
encrypt worker holds a packet of this peer, so the work cannot be queued
again, and tx_queue is empty when the flush returns.

Pointed out by the Sashiko review of v3 of the previous patch. I have
not reproduced it; the change follows from reading the code.

Fixes: e7096c131e51 ("net: WireGuard secure network tunnel")
Link: https://lore.kernel.org/netdev/179586151692.3135.13303430947283381708@kernel.org/
Signed-off-by: Andrii Pasichnyk <apasichnik9@gmail.com>
---
 drivers/net/wireguard/peer.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireguard/peer.c b/drivers/net/wireguard/peer.c
index a1eb33b07..42bcc33df 100644
--- a/drivers/net/wireguard/peer.c
+++ b/drivers/net/wireguard/peer.c
@@ -130,6 +130,14 @@ static void peer_remove_after_dead(struct wg_peer *peer)
 	flush_workqueue(peer->device->packet_crypt_wq);
 	/* b.1) For send (but not receive, since that's napi). */
 	flush_workqueue(peer->device->packet_crypt_wq);
+	/* The encrypt workers share one ring, so a worker queued for another
+	 * peer after the first flush began can take a packet of this peer and
+	 * queue transmit_packet_work after the second flush began, which then
+	 * does not wait for it. wg_packet_tx_worker() reads peer->tx_queue
+	 * after its last wg_peer_put(), so it must be done before we drop our
+	 * reference below.
+	 */
+	flush_work(&peer->transmit_packet_work);
 	/* b.2.1) For receive (but not send, since that's wq). */
 	napi_disable(&peer->napi);
 	/* b.2.1) It's now safe to remove the napi struct, which must be done
-- 
2.43.0

