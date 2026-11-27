Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70D3B606A691
	for <zx2c4-wireguard@archiver.kernel.org>; Fri, 27 Nov 2026 10:22:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rhfQqNLe
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 56965f16;
	Fri, 27 Nov 2026 10:22:53 +0000 (UTC)
Received: from mail-ed1-x52a.google.com (mail-ed1-x52a.google.com
 [2a00:1450:4864:20::52a])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 80361bb4
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Fri, 27 Nov 2026 10:22:48 +0000 (UTC)
Received: by mail-ed1-x52a.google.com with SMTP id
 4fb4d7f45d1cf-6bab377105dso6843895a12.1
 for <wireguard@lists.zx2c4.com>; Fri, 27 Nov 2026 02:22:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795774968; x=1796379768; darn=lists.zx2c4.com;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rcLiYjm+Bw7UNaKZxYLwAijXLTVgk+NU4KBS0kQqv3U=;
 b=rhfQqNLeGkU3HD9S8W/7jmKoZpoaDGW57yBd0cRRyPgrbpCwTj7Isppewf9ZbSganp
 0q+fQzsS02ZgivDbXXojNPs75L9XzBY1+Q0dIXp7WDX/MNPsUqnrkZl7OmfVdHOM/tle
 Olch5t8gIdzeu9hFjUIXk2orM1nNAJDnRyFx0cTRfPkJ5zzSU+/QbEuy8zP5eKj2ABJt
 HtAxjnIcsT7G6cEdpYsTMyWsCpTzl7sTYXZNhxMSK1nc41Qp25qDeC6Uk/ZIFLE+AmyE
 m3t8jaxTE5gm9eGoYq4EPAXMs4GQ20d7a1SIyDIrSkg1SRp4krpfO6W8UJzQBxb0yrwW
 Jgzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795774968; x=1796379768;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rcLiYjm+Bw7UNaKZxYLwAijXLTVgk+NU4KBS0kQqv3U=;
 b=kUjfF92dhBoGSso10Nw/UhxWxHKAp+bacI3pyY1/olQO8zQe0ic7UxU/LqO9ylMKPy
 mpNS6GkfY0JdJNxWsoWxImm4OfQj4+atSry8QFTx8ODZMA4Pfghd5j+4TlssbtuiC2Lk
 Lz+QglWVij0JzWKSk0RakHMjAYBLKK6e59eSwJvGNguLk4bP+qpDRazNM60CRj5sNUwR
 /xlUg8AvAYsgzx5HAi44ogmy4Bv7GYha8eArm5vrM1/ypGRsBz/nMFmaZQrf2hN1bU3X
 v8rz6ETU1IbKU5IZDToQIhsg9fCXfamBt/JLAMV84CNpKhbU1XzE++/muyqoUQxPScvd
 qIMQ==
X-Gm-Message-State: APuU4Z++ESWS5XBmpsNi3hFcRlEwAbOiwS0iUSaCf+ZD++BRWrDMlBn7
 PdAaV0SnNHjfRAm0hmZKDPdvNL8TUrnWc6ZBSTH/3yVRY2npSKo0kHKm
X-Gm-Gg: AZFdTZeS7YdZ/XZ8yVbY4xpR+pTODAiM79dg8NadKMXi3HIuZZq5ycErn0/lK7u0srt
 0k6y7tgOGQ3xvvbYG3OlAFM9YNT4GAeR+TASHLMjHfiOamwRjbRteNIgwr51IoWioFhFli2MncF
 zAwmZHtOfNLnODi16HCReFYWTsYirJMdsptUu1bZYgMUxE1ARptL9YDH35NpxyfQSvsL4vaIrUm
 TBBiFWsvRPRFs9CysmdwpAXq68QaKsx9WUd6JLaZoERlOTKSfl0t0qrL9OO+NK9yoXJSiyrNZE7
 28Jy+QbAugUkaeaPsOOAasgsIqEU4gqA/9UKThYuHB69Q1eE5giR8ay6oiQGDyq4IFMZo6gQVPB
 qFh9fR4M4XfTlwXrwqTueuJAaV+KoGLqPxvomDLmi2fnL8IywFmCNTzt+zXsyy15YGQNB5yoLws
 TgRIQWUVGt2QalgwR8KLJ8q+jywB0LjpYQyOT6SE85LEPqFp0mH1hc8x+dPRchQA7KFLuwt9Ktn
 wFx5gS2sVyRUJ6DBz6YHc/nHJ6hae+sc7NZHy43/jqEOn/D2SKvEbIco327AD588G6drJVE7sAG
 F8J8a4maE/MN0aZbbRUkgXKgKvyUu9uRHK39miOxa4pAeLMraKxCCbYhhGs6QhBeUOsEvg==
X-Received: by 2002:a05:6402:2105:b0:6b8:7e86:3eb0 with SMTP id
 4fb4d7f45d1cf-6ba37ec50b2mr16425783a12.40.1795774967795; 
 Fri, 27 Nov 2026 02:22:47 -0800 (PST)
Received: from Air-pasichndev ([188.163.8.107])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ba370cbb80sm10886407a12.9.2026.11.27.02.22.47
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 27 Nov 2026 02:22:47 -0800 (PST)
From: Andrii Pasichnyk <apasichnik9@gmail.com>
To: "Jason A . Donenfeld" <Jason@zx2c4.com>
Cc: wireguard@lists.zx2c4.com, netdev@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Shuah Khan <shuah@kernel.org>,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH net v3 2/2] wireguard: selftests: remove a peer under load
Date: Fri, 27 Nov 2026 12:22:43 +0200
Message-ID: <20261127102243.49405-3-apasichnik9@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127102243.49405-1-apasichnik9@gmail.com>
References: <20261127102243.49405-1-apasichnik9@gmail.com>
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
for it.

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

