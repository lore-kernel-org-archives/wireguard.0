Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB9BA606A68B
	for <zx2c4-wireguard@archiver.kernel.org>; Thu, 26 Nov 2026 09:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OGkNOTNl
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 3396cfc9;
	Thu, 26 Nov 2026 09:47:35 +0000 (UTC)
Received: from mail-ej1-x62b.google.com (mail-ej1-x62b.google.com
 [2a00:1450:4864:20::62b])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id ba0e8e78
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Thu, 26 Nov 2026 09:47:31 +0000 (UTC)
Received: by mail-ej1-x62b.google.com with SMTP id
 a640c23a62f3a-c513a854320so233280266b.0
 for <wireguard@lists.zx2c4.com>; Thu, 26 Nov 2026 01:47:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795686451; x=1796291251; darn=lists.zx2c4.com;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UH2IMeYVxT8rS/5LnU9w8cMAnO78HMIPaSbsms7ayDw=;
 b=OGkNOTNlZnrp4RDthhFbZI1qV+l5Z416LgiQLPKKSTLj50eOVrtYueJTOpphoaSg5J
 vUQmpS5VXlQBJ4LIioaZxFWWDHwHKGSEcUmC9ocS5NalfCU5+zQrf5eUOH/TslGPOxv4
 /YB4fGw8NBLg73snXkYCcyxLYA1kqSpvQMNAUtaIsqBOqU9w4fBzyZcF9GuCIuQJrxo3
 svRcdnfxYcAUO2e1V8jpfUfUPLZwhMDaj86tmXULxSz4AOVLb76r+6d7h8Y9ws+PeivQ
 kYXTVZbrCPMAG86zJ07o7wuhYc+aRGhTWmexG/dHsGcTbHDOlsLsyeBUspK9wb9yIlal
 LAHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795686451; x=1796291251;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=UH2IMeYVxT8rS/5LnU9w8cMAnO78HMIPaSbsms7ayDw=;
 b=etqv6fpTRsGjykG7xtpeg5Kkzn2+6h/EolT7mEJy9TGJrLiE0BftdKzM7CkKlELktW
 9lPRvdIN/dahCZXIe1zBJqY8EYxkYaxVFFXeQaxZWjJOO8IlW/nlAggsENMMKP4PjN3h
 usOHVxgmAl9TdsZkF1F+wUNTK0YxH2sPH8cjCqi30G6EqcbkRG2fXm1SuRX9KRAs70i2
 ryb1u8Yggs7uJojir9cgKAuVMWP4y8UzV/1pnjFJzpFIoGBWU2HjfDb8qV9xz+9HHgsD
 uQ2vRuHoxxqVSCdhIQe2JyeFd5J3QmZ/dlFmw+N5OQDIJtyw07Rf8dvjoA5edepDoiZf
 Sz0A==
X-Gm-Message-State: APuU4Z9c/12rgorzDqt6d6bHSgDUHgkDsVVfVpnwQD+yCbH4CVg692I3
 MXaRXeZomqSuk0HX5QOcIPK53DYcNKjQmuMaP0NXUVYMUxRpBd0Rbte7
X-Gm-Gg: AZFdTZea2B1upgUI3ECxGBNnX2rshokVNQavLmMBSxfLRO12gCrMiHykagp5qMOFnbP
 XZV/qdT5MoK/Hu9kasjeX7kU/75TYhyF5UBBZCNg+PXLkkrHwxh/IohYiVNPuOzXp+i5Sd9Npno
 FwnhfG21vG2yY0tmTyvbvtqiO49mFl0ecS3jG3lWHNlDOSJwQJ1AH5AIWwX8KjGVZ6yHl24QEKw
 7T4cA+qI1mSY1RGw1+BcSmuJVrb8n1ihYGkYTRl/wHY12yEQxcJljcSx6myone4mCZ+3OyH92na
 Adj2ORdvvMSC6dAiMM+lzy2NVGLL57xw6ajB2X963/bpAC1OpCJ1R4WzlMx2iAU1VUNwHcOB+7K
 jA9OrTNaE+6WCxFQ93WwKgCUtvzJ7EpcPxpoEzs82XMDK/LjcsyZsntNuNy+k/z4l82444RixWf
 Z7OuIeWBHGxIZLHespGlbT4r9W9MvXCLnQhs8DuPTxlA5G36zhepERCnAN6velF7k5wjkKNNpq6
 42eYzXEzeFM4et78BM216qpWfnO0FIXPAGnPaVU8A30ei5rqe2R4xYJ9JgrmpgDY+d5L8ztrquo
 TKJl1GgBuiC37aQlAPDUeMzXhqPQMguZbhNK99JmoYJ78rFC
X-Received: by 2002:a17:907:bb48:b0:c2d:c98f:4824 with SMTP id
 a640c23a62f3a-c513a9af930mr1554663266b.30.1795686450911; 
 Thu, 26 Nov 2026 01:47:30 -0800 (PST)
Received: from Air-pasichndev ([188.163.8.107])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513b002b9fsm727100666b.78.2026.11.26.01.47.30
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 26 Nov 2026 01:47:30 -0800 (PST)
From: Andrii Pasichnyk <apasichnik9@gmail.com>
To: "Jason A . Donenfeld" <Jason@zx2c4.com>
Cc: wireguard@lists.zx2c4.com, netdev@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Shuah Khan <shuah@kernel.org>,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH net v2 2/2] wireguard: selftests: remove a peer under load
Date: Thu, 26 Nov 2026 11:47:22 +0200
Message-ID: <20261126094722.73025-3-apasichnik9@gmail.com>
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

Remove a peer while a UDP flood keeps its receive queue busy, re-add it,
and repeat ten times. Packets left on the per-peer queues keep the peer
and its keypair alive, which the created/destroyed object check at the
end of netns.sh reports as "merely created".

The ping after the re-add makes the new peer handshake at once. Without
it the other side keeps using the old keypair until its own timers start
a handshake, nothing flows in the meantime, and only the first removal
happens under load.

netns.sh sets message_cost to 0, so every removal under load logs up to
about 1000 "Packet has unallowed src IP" lines. Ten of them overflow the
256 KB kernel log buffer; the object check then reads an incomplete log,
reports peers as "merely destroyed" and can miss real leaks. Raise
CONFIG_LOG_BUF_SHIFT to 20.

The loop adds about 13 seconds to a run. Without the previous patch it
fails in every run with 1 vCPU.

Signed-off-by: Andrii Pasichnyk <apasichnik9@gmail.com>
---
 tools/testing/selftests/wireguard/netns.sh         | 14 ++++++++++++++
 .../testing/selftests/wireguard/qemu/kernel.config |  2 +-
 2 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/wireguard/netns.sh b/tools/testing/selftests/wireguard/netns.sh
index a8f550aec..8303802c0 100755
--- a/tools/testing/selftests/wireguard/netns.sh
+++ b/tools/testing/selftests/wireguard/netns.sh
@@ -207,6 +207,20 @@ n0 iptables -F INPUT
 ip1 link set wg0 mtu $orig_mtu
 ip2 link set wg0 mtu $orig_mtu
 
+# Remove a peer while a UDP flood keeps its receive queue busy, then re-add it;
+# packets left on the per-peer queues would keep it from being destroyed,
+# which the created/destroyed check at the end catches.
+for ((i = 0; i < 10; ++i)); do
+	n1 iperf3 -s -1 -B 192.168.241.1 &
+	pids=( $! ); waitiperf $netns1 $!
+	n2 iperf3 -Z -t 2 -b 0 -u -l 64 -P 4 -c 192.168.241.1 >/dev/null 2>&1 &
+	pids+=( $! ); sleep 1
+	n1 wg set wg0 peer "$pub2" remove
+	kill "${pids[@]}" 2>/dev/null || true; wait "${pids[@]}" || true
+	n1 wg set wg0 peer "$pub2" preshared-key <(echo "$psk") allowed-ips 192.168.241.2/32,fd00::2/128 endpoint 127.0.0.1:2
+	n1 ping -c 1 -W 1 192.168.241.2
+done
+
 # Test using IPv4 that roaming works
 ip0 -4 addr del 127.0.0.1/8 dev lo
 ip0 -4 addr add 127.212.121.99/8 dev lo
diff --git a/tools/testing/selftests/wireguard/qemu/kernel.config b/tools/testing/selftests/wireguard/qemu/kernel.config
index 368fd9d60..c69a408a5 100644
--- a/tools/testing/selftests/wireguard/qemu/kernel.config
+++ b/tools/testing/selftests/wireguard/qemu/kernel.config
@@ -67,7 +67,7 @@ CONFIG_SYSCTL=y
 CONFIG_SYSFS=y
 CONFIG_TMPFS=y
 CONFIG_CONSOLE_LOGLEVEL_DEFAULT=15
-CONFIG_LOG_BUF_SHIFT=18
+CONFIG_LOG_BUF_SHIFT=20
 CONFIG_PRINTK_TIME=y
 CONFIG_BLK_DEV_INITRD=y
 CONFIG_LEGACY_VSYSCALL_NONE=y
-- 
2.43.0

