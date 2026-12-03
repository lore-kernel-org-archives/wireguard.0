Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA73A606A331
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 09:49:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=permerror header.d=gmail.com header.i=@gmail.com header.a=rsa-sha1 header.s=20260707 header.b=dQaEwxJH
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id af7ea293;
	Sat, 19 Dec 2026 08:59:46 +0000 (UTC)
Received: from mail-ej1-x630.google.com (mail-ej1-x630.google.com
 [2a00:1450:4864:20::630])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id ede93f07
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>; Thu, 3 Dec 2026 12:50:59 +0000 (UTC)
Received: by mail-ej1-x630.google.com with SMTP id
 a640c23a62f3a-c4203bbb1e9so2439577266b.3
 for <wireguard@lists.zx2c4.com>; Thu, 03 Dec 2026 04:50:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796302259; x=1796907059; darn=lists.zx2c4.com;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=sdIn5OBxZwHpgPa/6eQJ7f8Zriw3+8anXFDiw/pqcgw=;
 b=dQaEwxJHnPi0xy3dqIqfHHE4QyqkQ9mAE/fWiFPr0c4ym0JT7KqZpO5eay+EORHgh2
 V/YURvDHATSTeBWdLESqXw9TagF+vRpO6Jdh0wxmYKH5qWVwPqxX9TiPl5YJjyoKpfYE
 pqpJa4OGMqxZNdnAt2NYJTIdsfqKGdxiBqMm8UvK8NgqpwiAwOlzqKeCf4w7sNL8qwBO
 WamULY2aBSObLEUbBnpDFSg4KCd25ww51iTTErrQqd1kev4zFPxenX5WtrStaTDQS8yn
 lbDPqMYC4EjvNtlD8vbZhDF5urEzxP1/TXu+kxWEaKr2kMrI4lEPa248lbKW5zC1I1Xb
 gaSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796302259; x=1796907059;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sdIn5OBxZwHpgPa/6eQJ7f8Zriw3+8anXFDiw/pqcgw=;
 b=yTaqMVpEgj73wec+0S+YjiK/eZmM2rVKfkWNoNpFB9LM5TOdKiZXoDTwQMCmgtvoZw
 aBvWlCfGg6RFhrdLRmVFrPWZczuUY0HOsh1FnUC/xLKR/dEcaYHVLYtP4od4fSyMsoPh
 63sZwfu9TP66Q7KZftAoEbDpP6l4yTrblGhuGlx8edqL/A2UY92m2rCk2VL1KE13AvVL
 o1w+q77Mtgvo5zLjkZfy4z35EUbyZq5tRg5Wf+A4UOLfOMK87JAyIVeVxppmtEAaowNQ
 CRKailAO7TnG3oChhLEtX7BA4qH52XUJ2/efOOzPS0rXDRVGqZVUhpXH25WTcb4ylVLQ
 QinQ==
X-Gm-Message-State: APuU4Z/VxVf2AFIuY3k1ywnUFDWUZXiqAso9JOifp1evBO6PDPn/yOmD
 GizGW0ygjXjNhCqcHV3FZ+zx8wCNCK1E0CMUR9aL5cXnX8vi00HonlEpzF3mmg==
X-Gm-Gg: AZFdTZeySBeWcQ6GGIot4B/tYb1Hy3RWz237vG4NqsD0idCE/YR01ps9B5mp+LKMgsX
 U1cyjxhYJeKE8adSbGsDZl2m3UpltT7uQxusNVRPPSUcluIGYkukFvSxcyQubQEKKu1WK310Eym
 fGu3J42XQt1uHdPblzJ5/QSQ+6XjkLnbH5swgGPG5Holk+ApM6AVmwITG8RgtB0CG8K4PP46uup
 knwIo4JtxXS/PO7kurdIk7+5tXhKsxEcHUWneAoCiuQMdvW/cRTBBJK7QR4Bc65hiOQDgjL9QYU
 Jky3r5MYV+mM9O7emzfUy6jfILeNAvfXPsLKAwjaulx357jggYhcnbgnxj77zfNfkBvfEmILjYe
 qPeZ0Y5TiIxSBdVoHLU7xkFpiUg+2DPuDtYhVCR5BILORZ//RtgYaf1hsJjOGqA5e3jLJBZiH56
 9s1ZHnlgwvsxtqc9Qk/Sdhzp5URibqgLOpUmpI1/7GUkXpTxa45gmSNmsyhDmct+s4xKmmFa0ms
 zCn1Gtql3R+QHcKvfzhU7kMOl9dgW/WsUyp4bJT3PrsqmxrX9w/hK3QYhzTjKdG6tK8OwNJcA8T
 5VW8Z7Hc78lG5TlNq844pNPUwWl3zR+wYRNlkL29WqkqK32nGO94NIYqs5kDWE43rSE9uWcURME
 =
X-Received: by 2002:a17:907:3ea7:b0:c52:4e14:8b56 with SMTP id
 a640c23a62f3a-c524e148cdemr126053666b.36.1796302258802; 
 Thu, 03 Dec 2026 04:50:58 -0800 (PST)
Received: from alpinem1.lan (static-ip-91-187-224-3.shlnet.pl. [91.187.224.3])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513aea28f4sm1498387066b.33.2026.12.03.04.50.58
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 03 Dec 2026 04:50:58 -0800 (PST)
From: ALPINE <alpin32k@gmail.com>
To: wireguard@lists.zx2c4.com
Cc: ALPINE <alpin32k@gmail.com>
Subject: [PATCH] wg-quick: darwin: ignore routing messages that change nothing
Date: Thu,  3 Dec 2026 13:50:48 +0100
Message-ID: <20261203125048.47794-1-alpin32k@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 19 Dec 2026 08:59:25 +0000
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The route monitor redoes its refresh for every message on the routing
socket, but several message types report nothing that changed: RTM_MISS
is sent for every failed route lookup (for example each IPv6 connection
attempt on a network without IPv6 routes), RTM_GET answers any
process's `route get`, and RTM_LOSING is a TCP hint.

With DNS = in the config this is expensive. Each such message makes the
monitor call set_dns, which runs networksetup -setdnsservers and
-setsearchdomains for every network service, and the ALRM trap runs it
once more two seconds later. On a machine with eight network services
(the WireGuard app's VPN configurations count too), one set_dns took
about five seconds, so a few RTM_MISS messages per ten seconds kept the
monitor busy all the time: about 130 networksetup invocations per 40
seconds, each one a SystemConfiguration preferences write. airportd
re-evaluates the known Wi-Fi networks after every such write; it fell
further and further behind (the "waited" time in its "Updating
SystemConfiguration interfaces" log lines grew past five minutes) and
stayed at 100% CPU while the tunnel was up.

Skip RTM_GET, RTM_MISS and RTM_LOSING. Route, address and interface
changes still reach the loop, including the ones that announce that the
interface is gone. With this change the same machine saw 32 RTM_MISS
messages in 40 seconds and no networksetup invocations, and airportd
went back to idle once it had worked through its backlog.

Signed-off-by: ALPINE <alpin32k@gmail.com>
---
 src/wg-quick/darwin.bash | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/src/wg-quick/darwin.bash b/src/wg-quick/darwin.bash
index 0179afb..b745341 100755
--- a/src/wg-quick/darwin.bash
+++ b/src/wg-quick/darwin.bash
@@ -333,7 +333,7 @@ monitor_daemon() {
 	# then too. That function should be able to gracefully cleanup if the
 	# endpoints change.
 	while read -u 19 -r event; do
-		[[ $event == RTM_* ]] || continue
+		[[ $event == RTM_* && $event != RTM_GET:* && $event != RTM_MISS:* && $event != RTM_LOSING:* ]] || continue
 		ifconfig "$REAL_INTERFACE" >/dev/null 2>&1 || break
 		[[ $AUTO_ROUTE4 -eq 1 || $AUTO_ROUTE6 -eq 1 ]] && set_endpoint_direct_route
 		[[ -z $MTU ]] && set_mtu
-- 
2.54.0 (Apple Git-157)

