Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1705F606A32F
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 09:05:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=permerror header.d=gmail.com header.i=@gmail.com header.a=rsa-sha1 header.s=20260707 header.b=I7o9D5cB
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 1751ab75;
	Sat, 19 Dec 2026 08:59:36 +0000 (UTC)
Received: from mail-dy1-x132c.google.com (mail-dy1-x132c.google.com
 [2607:f8b0:4864:20::132c])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id bd80bb0a
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Tue, 10 Nov 2026 12:07:32 +0000 (UTC)
Received: by mail-dy1-x132c.google.com with SMTP id
 5a478bee46e88-33fb4680717so868571eec.1
 for <wireguard@lists.zx2c4.com>; Tue, 10 Nov 2026 04:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1794312451; x=1794917251; darn=lists.zx2c4.com;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=prVEcaaeDYY+OPcvzKPeeWFWN2xgS126mT2Rh4ZOB6E=;
 b=I7o9D5cB72eFwlmoA+AnN4gHcAMwumQSHUG0i0lqlOzrI7PGNhOoPslHxAfQS33XqM
 X689rX4gpWl41zAE8BxGLHBR3m60A5ulo5DtvxvPCElF4jc9LLQ3biXCH/Jtxipt2Q9B
 DPXW0QuveiMKoy3fyOPEr8/Afh+0+FpqhJnp/0Y37n5GKrF62uvP3oVmDsaQVfaOJzH5
 xzjc/xPuGJNcyWZ8bz+Ne+KUEigYeVNoETqqz9B7q2H6HKFiwFt8GJ2Mwx5k/bFHNSdQ
 NLzglorJ6caszvsVadgT/nODEprBKCLpxdCvFZz8vv8epMFx7t+OWStdu69MMtfsAV92
 /44g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1794312451; x=1794917251;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=prVEcaaeDYY+OPcvzKPeeWFWN2xgS126mT2Rh4ZOB6E=;
 b=kgETXYENgx/CC8KHDonpYBtwV+iy/2hgXNyjBML5Q3X0qjwBuKQySIzNWz3coD6Coo
 2/Mq21M/Ap5PU6yK37eDLovzwpAmmif06TBe9ZUpZezRkoyoTH8WWagta188RKn4pa44
 iZa89VasYXF37ogyFek7e3nEw9UaYvcjoSVtUejwxHSIY0WH9KZ5nb8y+ZJhwuquc4oN
 zWhq4G8jNQjF9bVcIlffd9CAqZh+e49y87oHBC1+Rapg6rrc6igW5mymcJnc/+sGYwxp
 1TNvGB+dl/RxYKZCtQ5sUsPN1LmHIBGnWAfmpvtU2tqs046K1CtxoN93LND2RejxdTtc
 KOCQ==
X-Gm-Message-State: APuU4Z+URz4bzjNUHLHdq81Pim+a644v5NBnKec2o1uCIhzQHUKO8vKS
 kYNVJ7dk1odX59HHS0FGenbMTwv/O3qWqs0IuQhcTLyg535fzzoIDVL6KbJHYFhS
X-Gm-Gg: AYBFou0Q1Vrcd4NohdILkdTypNEsHU8mXwFDUC/n+48sDLhMkarP7Nm4mNg1pQgzjKA
 TWkGXh4MJNwpUh1/ECwLqqbM8AIo6Y/ESw4GzQ6vy9dDCVB7NJSfqMPpDRHkJe1QYIpMNWIzGFV
 Esj2r8K8FBC5/5HhYhoxvnrORC01VNrkbiyYl3haSYOKwF5PM9AbndP/MAuLmxQwBTH5t0FtCC8
 FJl9QX5CbOXOk86IjJwHBiPf6m6tGt+XgYzyNah9lnXSrutZ64MxCNzvEUgaOuOV61z1o3XUkq4
 t4GdMVpqjO7XNTGwtynSzE9DLOWNbaWHZ9JZYZGTN0QH6Ou0/ho1bCoFSPhus1bQQUmDcsZQp6l
 VT44peslGvrseCAauAiLqfwTQ3OaQMpLtH3QaApryFc5KGddBRfu9A6h7cDnCKC6xUYTx7kmZkc
 VfTgnl6Yg19JHD0ofT2q+ViKccJkZ8XrktmVi2KaTY3T60xDrnrLxAlu82q/8BM3rAF8L7tYMyM
 etxHF1Rsbgc7wJk7EYXib+Zmljb+RaKrYYdxiJO/cEOBll0RWqG5JB3Z3Y3bHak7N7go5NnhvZi
 t86RFlvH84WyH9BuW/wHHtHb/CJ0W0koMcovkSmb6lW9XIhhhIHe1KxJcqmeUYWGQ5fQqBifvG/
 08s38hA==
X-Received: by 2002:a05:693c:8809:10b0:374:e25e:a533 with SMTP id
 5a478bee46e88-37520216dccmr3341203eec.35.1794312450437; 
 Tue, 10 Nov 2026 04:07:30 -0800 (PST)
Received: from localhost ([106.222.204.62]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3751fe32276sm6387816eec.8.2026.11.10.04.07.28
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 10 Nov 2026 04:07:29 -0800 (PST)
From: Aditya Merchant <adityamerchant08@gmail.com>
To: wireguard@lists.zx2c4.com
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>
Subject: [PATCH wireguard-go] tun/netstack: disable TCP RACK
Date: Tue, 10 Nov 2026 17:37:25 +0530
Message-ID: <20261110120726.17073-1-adityamerchant08@gmail.com>
X-Mailer: git-send-email 2.50.1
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

gVisor enables RACK loss detection by default. In the gVisor pinned
here, after a burst of losses takes out everything in flight, RACK
recovers only about two segments per retransmission timeout, so a
transfer sent from the netstack can stall for minutes. A 2.8 MB
response that loses its tail takes about 105 s at a 3 ms RTT with RACK
on, and 0.55 s with it off. Tailscale disabled RACK in its netstack for
the same stall, in tailscale/tailscale#22092.

Without RACK, gVisor recovers with SACK, as it does for Tailscale.

Signed-off-by: Aditya Merchant <adityamerchant08@gmail.com>
---
This is also open as https://github.com/WireGuard/wireguard-go/pull/155
(no replies since 3 Nov). I'm sending it here as well in case the list
is the better place for it.

Measured through Pangolin's newt, whose main tunnel runs on this
netstack, to Linux WireGuard and curl at a 30 ms RTT:

  2.8 MB, a burst of loss:          4 of 5 stuck at 120 s -> 0.94-0.99 s
  20 MB, 100 Mbit/s, no other loss: 4.1-48.1 s -> 2.6-2.7 s

The cost: without RACK, reordering looks like loss, so paths that
reorder get slower. flyctl and wireproxy use this netstack too. Setup
and raw results:
https://github.com/adios-404/netstack-rack-repro/tree/main/results/2026-11-03

 tun/netstack/tun.go | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/tun/netstack/tun.go b/tun/netstack/tun.go
index a7aec9e..0d8c0b6 100644
--- a/tun/netstack/tun.go
+++ b/tun/netstack/tun.go
@@ -71,6 +71,11 @@ func CreateNetTUN(localAddresses, dnsServers []netip.Addr, mtu int) (tun.Device,
 	if tcpipErr != nil {
 		return nil, nil, fmt.Errorf("could not enable TCP SACK: %v", tcpipErr)
 	}
+	recoveryOpt := tcpip.TCPRecovery(0) // TCP RACK is enabled by default, but stalls after a burst of losses
+	tcpipErr = dev.stack.SetTransportProtocolOption(tcp.ProtocolNumber, &recoveryOpt)
+	if tcpipErr != nil {
+		return nil, nil, fmt.Errorf("could not disable TCP RACK: %v", tcpipErr)
+	}
 	dev.notifyHandle = dev.ep.AddNotify(dev)
 	tcpipErr = dev.stack.CreateNIC(1, dev.ep)
 	if tcpipErr != nil {
-- 
2.50.1 (Apple Git-155)

