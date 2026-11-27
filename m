Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2184606A6A9
	for <zx2c4-wireguard@archiver.kernel.org>; Fri, 27 Nov 2026 10:22:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OQ0ohi3U
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 678d4361;
	Fri, 27 Nov 2026 10:22:49 +0000 (UTC)
Received: from mail-ed1-x529.google.com (mail-ed1-x529.google.com
 [2a00:1450:4864:20::529])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id fd9681ca
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Fri, 27 Nov 2026 10:22:46 +0000 (UTC)
Received: by mail-ed1-x529.google.com with SMTP id
 4fb4d7f45d1cf-6b894d9a075so8782590a12.2
 for <wireguard@lists.zx2c4.com>; Fri, 27 Nov 2026 02:22:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795774966; x=1796379766; darn=lists.zx2c4.com;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=7jTZ/KAYP4zd4AjB9WmJy6KqD+4+vtAh077IXDg85bs=;
 b=OQ0ohi3Uz9xFoZzDsSOsaJH3MZB6XCES5bRErb4AOqyYrVKIs+3Pye1+NEfuABPZRT
 E0819iXdqsUQCqc/xKPsjqlu/ut6cPqDyAN3XpMXjOwAxSS+ztAGOcHE2TNxk6AE58N2
 uWYIwghP08JK6rP+8VlqPBw09kV/eLow+DKtcz0yji/29yoIO6Kkdl47Kn8nmEqrJrG4
 sUJ8WSPt3pPpTRa281HGCVS85GmHNvAE8zK/fhfVfivVPG16qPodjDrRf1tNfWbHj1qO
 vN6IGszrxuiZOxsQrhzmApq/pe9TMbtMIMBB2ztcCjyQGKPFRjMm/btY6M3oGDx1hHpB
 xliw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795774966; x=1796379766;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7jTZ/KAYP4zd4AjB9WmJy6KqD+4+vtAh077IXDg85bs=;
 b=uqDE8EAAseWpyfSAkj+G9hNjp3ncn0oistHDxVKH+aLu1dlC2ufiZ7OiSVhJXHqGsu
 Uyw+tLsRr2aXHgVSNt6Kb/o2AO45wIJzuL6zRn32ylHB0oo8PkaLZ2VO2m4HP5hmksy7
 IFzTVJU+oyvO23NoFKi+6LpV6f16CQuovNb7ttli1HlovG6bM+vA97FP1HmhCGF7RGmm
 +7vi2Sz1PUwNnopVDATWNN4wXz4WGqzr+EW3OQf0G6gekHhJUz6O5TXmbo0aVQSoWGxZ
 iFRubC5sDCp0FqL9PmGkkfB8nwzojOibpAFx+xFs7Igp/Ihg567f4KTgam8DdSHoWxvA
 Rfbw==
X-Gm-Message-State: APuU4Z8jruKoSzGWmneynXnYHvNQ4CWKI9Zlhv6hr8H0mNxbthXIlbTJ
 9A/di50pU99eZWbyNBe1EfQ6yeRH9761JcB/nOuaqc7cvyVMv441u81H7kIcHGwn
X-Gm-Gg: AZFdTZcmnLZuaUnt2x1Edh/xWpBx8SI9mKTfzCao8VhTsqnatgj6GBFjY/k7UQZa5Mc
 nVMPQtVoP0Fz1Nk7iGUHdW+aWgjvN22uwGfg3xP6nTOAyJv8RsUNNIQ+qKhJ5yK+gZyeUoNZMjq
 MLLPGdEp0ctxEdcCamt+mp7TDgM7aZNClHgXwXsfZoM7nBq6lXbtnHlsLhN0tzlPhm0vEFct6dU
 aOEGp2OQ9trofxhSN1kFkDRZTHsA4uviQFu0v/HeT2eRHuGTmLTQEV24Ab9spSgGkbjbJDSPqy5
 bCh7ASVSp7u4WhMnPqkkwMxPbHa0O36DA+xRKUnychiPyF0CC4B7mcnJ1rsiXh5XN4qzMqWgzcb
 Qo9qr18nXKKEtxlw8qiD7dBntITVTDIo5pQWUtdazwAhDOiZTQ1fwf7HKoCdukCSQU9cCYVOzao
 zEfni5B21UTSM0uTevhtQ1XVEvgm5CK3VoneWt5WRuzpdSl2k5RlszBVD4aDAZGPhbIu6++joIT
 PEDA9novCVl08+7PGVrO9kcC/A6xBWAHwJto1/Vn99+mcXYISNXUlFGsBDOhlhHFljzdJivCoCX
 guF3UWb3MLxKUzNiwX7K6c+bGn+VRDdm/gbyr/Jzgud3f+8P
X-Received: by 2002:a05:6402:1e90:b0:6b7:245a:a509 with SMTP id
 4fb4d7f45d1cf-6ba37ebe297mr15514613a12.40.1795774965920; 
 Fri, 27 Nov 2026 02:22:45 -0800 (PST)
Received: from Air-pasichndev ([188.163.8.107])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ba370cbb80sm10886407a12.9.2026.11.27.02.22.45
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 27 Nov 2026 02:22:45 -0800 (PST)
From: Andrii Pasichnyk <apasichnik9@gmail.com>
To: "Jason A . Donenfeld" <Jason@zx2c4.com>
Cc: wireguard@lists.zx2c4.com, netdev@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Shuah Khan <shuah@kernel.org>,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH net v3 0/2] wireguard: free receive queue packets on peer
 removal, and test it
Date: Fri, 27 Nov 2026 12:22:41 +0200
Message-ID: <20261127102243.49405-1-apasichnik9@gmail.com>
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Removing a peer while its receive queue is busy can leave packets on
the per-peer receive queue. Each of them holds a keypair and a peer
reference, so the peer and the keypair are never freed. Patch 1 frees
what is left; patch 2 adds the test Jason asked for in the v1 thread to
netns.sh.

Tested on net e9e45fcb6 with the WireGuard selftest VM (x86_64 KVM):

  both patches, 4 vCPUs:                  pass
  both patches, NR_CPUS=1:                pass
  both patches, NR_CPUS=1, 200 removals:  pass, nothing leaked
  patch 2 only, NR_CPUS=1:                fail, a peer and a keypair
                                          "merely created"

Changes in v3:
- Patch 1: purge rx_queue only. The tx_queue purge in v2 could run
  beside a transmit_packet_work that was queued during the second
  flush, as the Sashiko review pointed out, and it was not needed: the
  leak is on rx_queue. The older comment in peer_remove_after_dead() is
  updated, the subject follows, and the commit message says how the bug
  was found.
- Patch 2: CONFIG_LOG_BUF_SHIFT is 21 instead of 20, which covers the
  worst case of the loop; the commit message says that NR_CPUS=1 is the
  configuration that checks for the leak.
- Rebased on current net.

v2: https://lore.kernel.org/netdev/20261126094722.73025-1-apasichnik9@gmail.com/
v1: https://lore.kernel.org/netdev/20261003201625.4572-1-apasichnik9@gmail.com/

Andrii Pasichnyk (2):
  wireguard: peer: free packets left on the receive queue on removal
  wireguard: selftests: remove a peer under load

 drivers/net/wireguard/peer.c                  | 25 +++++++++++++++++--
 tools/testing/selftests/wireguard/netns.sh    | 14 +++++++++++
 .../selftests/wireguard/qemu/kernel.config    |  2 +-
 3 files changed, 38 insertions(+), 3 deletions(-)


base-commit: e9e45fcb6d39bee9325e6a7dca72bd14e82760f3
-- 
2.43.0

