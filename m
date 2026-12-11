Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63107606A681
	for <zx2c4-wireguard@archiver.kernel.org>; Fri, 11 Dec 2026 09:19:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gvLuUSrq
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 5913518e;
	Fri, 11 Dec 2026 09:19:28 +0000 (UTC)
Received: from mail-ej1-x62c.google.com (mail-ej1-x62c.google.com
 [2a00:1450:4864:20::62c])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 15b47721
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Fri, 11 Dec 2026 09:19:19 +0000 (UTC)
Received: by mail-ej1-x62c.google.com with SMTP id
 a640c23a62f3a-c526cd606f0so106762766b.3
 for <wireguard@lists.zx2c4.com>; Fri, 11 Dec 2026 01:19:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796980759; x=1797585559; darn=lists.zx2c4.com;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eOLmWpen/6OMKJPh7tNnKxtszHY9Fn4h8gwBkRmTytM=;
 b=gvLuUSrqWHxAyYEjUyMy0xpTXMynOH4WVekO4HbflGipJdz4LyEG5T3Uv9idmRtssm
 RREUZqkUEdzJDFKpRzFmwDMrYtJ7XLxybNxHd6YWeo+MXLPJThgFvd4K8kQKZgco02X2
 H4K/0+mOkRzsOM+6k41QoAKKlyRmgHbh62rs6wPjRbbGTOG6y4oyGl4jCNtZDKv81Lsd
 ib9nBk6SXjQAG7VaA/pQtNSVO+839zNMJRjBJWRew+WV0NAFdSIR9VNoSpwczXafql6s
 AEFswua3N14UsurNIXZ+z1/0pIHMqYHffctw2nS/tqXDK2F28oeT8DpuEcIfu8YlS82s
 x2jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796980759; x=1797585559;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=eOLmWpen/6OMKJPh7tNnKxtszHY9Fn4h8gwBkRmTytM=;
 b=LgLMr5+JMoJGIs5Qzy5XA7eSeVqLirifrkt6uSFujOmYPyE3vepTOT7YNlf/2jARAk
 ILAGxeGNsgiftHX6kUpoMSt4hbGl+elR+qC44hDlmTczYCdjIsSpdNN6pEC96zcr0Teo
 JpSAhYv85pMJHF1aj0srT40NNQ2GKIY6CXFYo6ym2NyFxMSIFSQOO+5K1AGeN0QBihq5
 J6v9OtDuBATeOGQLgPaqOavqaUepjjE+4w2Vr3/2BEaIAC08UZCFHYhmN1VnMpEuyegc
 kfCw1HUY/k7Dr+hkZL9IIe5bJCCpUCn58nercAnxcZiSoFdjlCnYf60DVwmyOlL60LbE
 eziA==
X-Gm-Message-State: AB4q+uHyKme81eKTVUfl1AZ3bjtzvB23kle8RSxj7OgIDY2Jn1vcXNxZ
 0oHqMeC0hh5MZ9HYLzecbevjJq73K98nVhA6FsEwnPaVOJFEB7xZhlTC
X-Gm-Gg: AZFdTZeAQUFof7MzTUYqDAMn4Pe15/2omHBE80P2Kqb1VUMqfpKXhnPhIY6dd9YD5Hm
 orJl1ZIbwDmS0/4QROUuwmFcJ84xMqn/+adGKyLFjxCWskTNuL2c8DdintkqpnvDjj78pMjMSaU
 o5APkRf++TH4O0Q+tAUK7NoHSEO9kScdnYT2tUqvQHDHsMghVxYilrREoPPLXMGsLixVqc6Y0BH
 ikyG/e1IdtbfskfTHMriblSAmMFNhw5o0lLpVLd/oXma5N0ACH/E3nfnX0+EfVEBtSCLX1ktKlS
 vwKShKLPPkpyF7Xl8S+QHpZG3WFZt46qqk9llnIWZ9gf++dHhXOCTzT20yZW35buhFLgt6q1dc4
 c4jJg9KKSGlWQlsYkkmA1mUVq/fcgp/yTXcttFH1NY8b0wnF87Km9StTPL30uN1UXKm/+H9YU3b
 XuTMyj4c+L+oWOW2sqillCt2gFXDtmm7CUilmBDHD/zd3HYMqBszLn7VQXHX+YXPnZITi1V3uen
 aevCsm7GOU6L1/PWIEGrMAro/crJF0WnLWZVAsG06AZ71Q3oXqiqSjEplz72MgiAhhkK/Oa6WjR
 fiktxtRHtA13x+A7WGsN6QXGSrLmjVuM+cnaCVFfds1pFu1h
X-Received: by 2002:a17:907:1609:b0:c55:8fff:b92b with SMTP id
 a640c23a62f3a-c55d1170919mr148339066b.37.1796980758602; 
 Fri, 11 Dec 2026 01:19:18 -0800 (PST)
Received: from Air-pasichndev ([188.163.8.107])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55d0bc812dsm60074866b.77.2026.12.11.01.19.17
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 11 Dec 2026 01:19:18 -0800 (PST)
From: Andrii Pasichnyk <apasichnik9@gmail.com>
To: "Jason A . Donenfeld" <Jason@zx2c4.com>
Cc: wireguard@lists.zx2c4.com, netdev@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Shuah Khan <shuah@kernel.org>,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH net v4 3/3] wireguard: selftests: remove a peer under load
Date: Fri, 11 Dec 2026 11:19:14 +0200
Message-ID: <20261211091914.20358-4-apasichnik9@gmail.com>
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

Remove a peer while a UDP flood keeps its receive queue busy, re-add it,
and repeat ten times. Packets left on the per-peer receive queue keep
the peer and its keypair alive, which the created/destroyed object check
at the end of netns.sh reports as "merely created".

The ping after the re-add makes the new peer handshake at once. Without
it the other side keeps using the old keypair until its own timers start
a handshake, nothing flows in the meantime, and only the first removal
happens under load.

netns.sh sets message_cost to 0, so every removal under load logs up to
1024 "Packet has unallowed src IP" lines, one per queued packet. Ten of
them overflow the 256 KB kernel log buffer; the object check then reads
an incomplete log, reports peers as "merely destroyed" and can miss real
leaks. In the worst case the loop logs about 1 MB, so raise
CONFIG_LOG_BUF_SHIFT to 21.

The loop adds about 13 seconds to a run. Without the previous patch it
fails in every run with NR_CPUS=1. With the default four CPUs the leak
is hit much less often, so NR_CPUS=1 is the configuration that checks
for it; the comment above the loop says so.

Signed-off-by: Andrii Pasichnyk <apasichnik9@gmail.com>
---
 tools/testing/selftests/wireguard/netns.sh       | 16 ++++++++++++++++
 .../selftests/wireguard/qemu/kernel.config       |  2 +-
 2 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/wireguard/netns.sh b/tools/testing/selftests/wireguard/netns.sh
index a8f550aec..78b7c421d 100755
--- a/tools/testing/selftests/wireguard/netns.sh
+++ b/tools/testing/selftests/wireguard/netns.sh
@@ -207,6 +207,22 @@ n0 iptables -F INPUT
 ip1 link set wg0 mtu $orig_mtu
 ip2 link set wg0 mtu $orig_mtu
 
+# Remove a peer while a UDP flood keeps its receive queue busy, then re-add it;
+# packets left on the per-peer receive queue would keep it from being destroyed,
+# which the created/destroyed check at the end catches. The leak needs more
+# than one NAPI budget of packets still queued at the removal, which is only
+# reliably the case with one CPU: run with NR_CPUS=1 to check for it.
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
index 368fd9d60..1adf7cb6e 100644
--- a/tools/testing/selftests/wireguard/qemu/kernel.config
+++ b/tools/testing/selftests/wireguard/qemu/kernel.config
@@ -67,7 +67,7 @@ CONFIG_SYSCTL=y
 CONFIG_SYSFS=y
 CONFIG_TMPFS=y
 CONFIG_CONSOLE_LOGLEVEL_DEFAULT=15
-CONFIG_LOG_BUF_SHIFT=18
+CONFIG_LOG_BUF_SHIFT=21
 CONFIG_PRINTK_TIME=y
 CONFIG_BLK_DEV_INITRD=y
 CONFIG_LEGACY_VSYSCALL_NONE=y
-- 
2.43.0

