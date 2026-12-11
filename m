Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5880960A2604
	for <zx2c4-wireguard@archiver.kernel.org>; Fri, 11 Dec 2026 09:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RkxxoYIe
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id d03dd69d;
	Fri, 11 Dec 2026 09:19:20 +0000 (UTC)
Received: from mail-ed1-x535.google.com (mail-ed1-x535.google.com
 [2a00:1450:4864:20::535])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 5cb11e24
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Fri, 11 Dec 2026 09:19:16 +0000 (UTC)
Received: by mail-ed1-x535.google.com with SMTP id
 4fb4d7f45d1cf-6bc0eb8c77dso781851a12.3
 for <wireguard@lists.zx2c4.com>; Fri, 11 Dec 2026 01:19:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796980756; x=1797585556; darn=lists.zx2c4.com;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=FkrmiBS3+MpwAy0n77s6HzvhR1pR6PkShEOO99K6iv0=;
 b=RkxxoYIezbqm983HY/g2dotTogH6DdvSqzoL0QYlLIQjaqeKWLHk46+3NurmIruXFT
 9nWvUFfjJPLKUwqBTgRTnM9oe8MaUGW6Q8LPoLo9YkWwUAS5Zda6X7xzOpFmpzD270VZ
 81d+14GYHdiuVBV1KrCNTeTsncb3tU2V4oVD8z2tSP91iArI4xyNgOGlFgpzzKt3vu8i
 RpFxv/S2JFIEnALu8cD+UPL1ErrBVP9EmV12ppnBGF55BPUXCN6V5nzP6iAUT1Jp6uPT
 SdewNsLhYv5O/0kUfLeAXVeZcTKsC3X2lv+eNNCCg7eVBi5R8q+mRAAIvD3+g1vZ7mCF
 5qZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796980756; x=1797585556;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FkrmiBS3+MpwAy0n77s6HzvhR1pR6PkShEOO99K6iv0=;
 b=nO0UmNpJss/cjpORJzUXwdhMfp8NdyVezQuq4NXcXRv6ePAFvg6dFgFaWLcRFMi/G8
 bt77cDL8b8/vX+o8uhG8FWC0VxgPC6HsOfYTjWSy8IT4fYqx7rcUxJ5hmG4SZf4w3tDt
 GBqBkyFufAuYTdMYisRHX+ZFJcU96j2qit1izgjLG0ZpkZkcHWenAHUzyzp8sCixdl1x
 norokXOAx2vNcQyN8RwCcii64KTPtvWEShw01nfL2i9ebCR6WJls6HqHgujmBq6T7wq4
 F9X7dwyIV5UFDGZLyL9t7kP4SdrRiYc5FRVJ0zSmJztcNYjH530fLKXOaJq8Xxlz1yLT
 ba8w==
X-Gm-Message-State: AB4q+uEzJlodTDPcoq3Y2fDSFL1kllP32dpCI0PZQuD1JTN8D0ojkwAb
 W8t8uq540ejomQSWJU1woJ2ryumPUtXnBvwiiEZROYIsvawbkCKr2Z3w
X-Gm-Gg: AZFdTZeoNyf1hsrNziOnZFORTDHkk0xQeJRlfAnGZmiTVxfikgLaCJ/UgjG+Ce74z+4
 cHocwCK6MwwKC6YNLL2mF+5crc9Yr3ippULP3ew/Q2VLo+ngzmNQ8OseqnkuoILQ2iFU8/cJkrC
 vCG2cdjiT4YWZ3VCmiBT1HVj7e/lHoLRv8hFeVXF39cxQ2QlNsrKIlbnDYAX7Vffr9LQdkwCh+l
 xy6xuvFHABkWIpTtmIMfF/oZHbXTyPF5lGtnU1ubcTI0YOYfzFSixQT/TTihpTfr8du2cEkPb6N
 DNSWoGh1DkA2ZeI1wk7P+3yY+7qYPsu+BfpziaZPdxwXjthMtOvMGj1DcaCwZX3fRCElsi9v0j2
 TnJqo4konruT+0iEq7ZJeUdrm+N+4Dx1r0dXwPZZdvkRMGTM0lxYVfdj5XmuojPscB56+Ai6a4o
 G7M8L9dCwcmjo6RMwiutDk19BCGpNJMiqeZPBnFdIHiJObBDH83rQF5wAvfc4wXf3pTTKr7+Xja
 P8u+Rlw4uEb9U54sIvxqCaQiyLm4VIpd+Rf4JA4NWHBIuofGUVEjzAGAM/9HzIE6c5bUQokwZYz
 BDOktR2C6AyTGquInylSEI/OZ/KqUlBUXbS7vQ3BgvKf2noA
X-Received: by 2002:a17:907:9611:b0:c50:5cd7:2901 with SMTP id
 a640c23a62f3a-c55d114ce3bmr146882966b.23.1796980755750; 
 Fri, 11 Dec 2026 01:19:15 -0800 (PST)
Received: from Air-pasichndev ([188.163.8.107])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55d0bc812dsm60074866b.77.2026.12.11.01.19.14
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 11 Dec 2026 01:19:15 -0800 (PST)
From: Andrii Pasichnyk <apasichnik9@gmail.com>
To: "Jason A . Donenfeld" <Jason@zx2c4.com>
Cc: wireguard@lists.zx2c4.com, netdev@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Shuah Khan <shuah@kernel.org>,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH net v4 0/3] wireguard: two fixes for peer removal,
 and a selftest
Date: Fri, 11 Dec 2026 11:19:11 +0200
Message-ID: <20261211091914.20358-1-apasichnik9@gmail.com>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Removing a peer while its receive queue is busy can leave packets on
the per-peer receive queue. Each of them holds a keypair and a peer
reference, so the peer and the keypair are never freed, their key
material is never zeroed, and the peer stays in index_hashtable. Patch 1
frees what is left.

Patch 2 closes a window that the Sashiko review of v3 pointed out: the
peer's transmit_packet_work can still be running when
peer_remove_after_dead() drops its reference, and the worker reads the
peer after its own last put. I have not reproduced this one.

Patch 3 adds the test Jason asked for in the v1 thread to netns.sh. It
covers patch 1 only.

Tested on mainline b3b75d4f18c4 (7.4-rc6+) with the WireGuard selftest
VM (x86_64 KVM):

  all three, 4 vCPUs:                       pass
  all three, NR_CPUS=1:                     pass
  all three, NR_CPUS=1, 200 removals:       pass, nothing leaked
  all three, NR_CPUS=1, DEBUG_KERNEL=yes:   pass
  all three, 4 vCPUs, DEBUG_KERNEL=yes:     pass
  patch 3 only, NR_CPUS=1:                  fail, 4 peers and 4 keypairs
                                            "merely created"

The DEBUG_KERNEL runs (KASAN, kmemleak, lockdep) reported nothing, but
the flood is slow there and few packets are queued at the removals, so
they say little about the leak itself. No run exercises the window
patch 2 closes.

Changes in v4:
- Patch 1: the comment and the commit message no longer claim that
  tx_queue entries keep the peer alive, which was wrong. The commit
  message mentions the key material and the index_hashtable entry that
  a leaked peer leaves behind. It also corrects how the bug was found:
  by an LLM review of the removal path, then checked by hand and on the
  router, not first hit on the router as v3 and my reply to the v2
  thread said.
- Patch 2: new, flush transmit_packet_work before the final put.
- Patch 3: the comment above the loop says that the leak is only caught
  reliably with NR_CPUS=1.
- Rebased on mainline b3b75d4f18c4.

v3: https://lore.kernel.org/netdev/20261127102243.49405-1-apasichnik9@gmail.com/
v2: https://lore.kernel.org/netdev/20261126094722.73025-1-apasichnik9@gmail.com/
v1: https://lore.kernel.org/netdev/20261003201625.4572-1-apasichnik9@gmail.com/

Andrii Pasichnyk (3):
  wireguard: peer: free packets left on the receive queue on removal
  wireguard: peer: wait for transmit_packet_work on removal
  wireguard: selftests: remove a peer under load

 drivers/net/wireguard/peer.c                  | 31 +++++++++++++++++--
 tools/testing/selftests/wireguard/netns.sh    | 16 ++++++++++
 .../selftests/wireguard/qemu/kernel.config    |  2 +-
 3 files changed, 46 insertions(+), 3 deletions(-)


base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
-- 
2.43.0

