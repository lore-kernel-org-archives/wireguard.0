Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C3E606A321
	for <zx2c4-wireguard@archiver.kernel.org>; Thu, 26 Nov 2026 09:47:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HGFhm3UE
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 140fe416;
	Thu, 26 Nov 2026 09:47:39 +0000 (UTC)
Received: from mail-ej1-x631.google.com (mail-ej1-x631.google.com
 [2a00:1450:4864:20::631])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id fdd5dd8f
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Thu, 26 Nov 2026 09:47:30 +0000 (UTC)
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-c5133831027so956419566b.2
 for <wireguard@lists.zx2c4.com>; Thu, 26 Nov 2026 01:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795686449; x=1796291249; darn=lists.zx2c4.com;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=XpcFE5yH6jbDnsuHPatF5o9jlPyNmnuNxlmeldGFfP8=;
 b=HGFhm3UExDu/VVcbQQ6jmeV5O8aKM6gj/yb0YSkDmPwDwvl8rOTJKMatMz37IOZMz2
 1/KH+vLHnrD3ocQ201tActAJbHAxNgPFENYeFxcscd3XcVjswJQeC0XFrlMR5R8Beftx
 gUrxrlTHh9XVsRGcYggCwgU9myz+TN6Ge932uDPwrjYlY3+ZtmZiUNnh/O9lPCMsl6aE
 6fmYbzr8OT4ApTPY4TG9YnX+rOf9pJh5r5X4Q/2W6CcVTz78Zdbh+jGTPALfeaivZS56
 tpi+e0WdHF8nb79WHNiK9sP/hWr9p+qGziLAiar7O/cJvOuj1KXsBvfYqQVEHrsenhxv
 lr0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795686449; x=1796291249;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XpcFE5yH6jbDnsuHPatF5o9jlPyNmnuNxlmeldGFfP8=;
 b=HftaW/kaE3uJrFXimWD6OuDbcE2jzGhCqYyRACSN8B14xUjXT1mWuDcx2OXg+lmTTq
 7170t4/N6WIvsekJZbunPYIe4tBphlWximlBK0F5Lelbkb4/YsS0MSMdQHj2jbhqIL+y
 rnaaytq5VyMmkESg0hy2NXmCAMiyBAqtcEPeMnnoNTtQ854SRTVvr9ifyMnsAPuXp0uf
 LC/OksiM0htCAM2DVbFvy8SRY4vxrReaYqV22BF/YipvO+KaF8jTlTaBvF+moOT16yD+
 CL/hUzBqhfx+wmGcC5WwP+69I6zSUnmNeZxZLixZn1J1e0QFTQuLnKJMCrNPT0f4Rt02
 egbA==
X-Gm-Message-State: APuU4Z/ldtvrT6KvenfAj/l5CS/VF2EbaYcOsD0oLC7InQdclbPeRvli
 KkIJsdokahSuLd5RCWRrPIo6+O1FSK1uXp1jUIRi09WH/lQV27h4+D5V
X-Gm-Gg: AZFdTZdgBSNCo5HvdiwxZK1S9nJcfoHXf2nRe966S4xe9bT2tiMWc0QKn32UTbX+Rj5
 gXpYu7bABBvmB+EuiOkWVB3+iWUuwtBdbmJe0Ig69atCmx2IiTBAYz0YXbeO4BiyVYe9c3w7Adb
 E41WOR7+r90KhpDBUodePk0MUhK2sA8W6U2tI9fjtCfRHp5UklVPDDS/XLkbLSOLcvmOvwudLBn
 CtQKdH9Uk9egg1SFv2CZ1+WglpHABCJ8+54EKHts5jKnZBXXUbwNAv5Whp9LSyWLW/t3kERppMd
 bvRBxL8WRez4u1gFW+DsF3IEgHQ4IFfA9fQTdXXIeH0e8IWJHcZQtBhg2SgDD6Y1s3R+soumXv3
 Issph+kdyFfJL8mgkPucLxDYhoDX/bMR87v6iCbuv1vb6Cg8yTgyvpoW1/q2lk1iTM91iiWfx2P
 J2jr+qssNGYQvVkb6YF2FDzd4Kzo+iPx02dOsegmGnO2Kl5o3g/E0UCy3PIKCmD7iSbPy/g+1pG
 RY660FjKmCgD+Jn3N4Axd5aZrgTp38F7HUm/q/mAmG1LeCMwmVl7NtbU6GB3Z1LoF1tfePE1pyF
 bMJcLCZ0hgrqCf1TdB9Ybsbjm6tmV7mE3pPlhRMYqQDqXL7f
X-Received: by 2002:a17:907:3f1b:b0:c51:5547:1771 with SMTP id
 a640c23a62f3a-c5155471892mr1472031966b.13.1795686449194; 
 Thu, 26 Nov 2026 01:47:29 -0800 (PST)
Received: from Air-pasichndev ([188.163.8.107])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513b002b9fsm727100666b.78.2026.11.26.01.47.28
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 26 Nov 2026 01:47:28 -0800 (PST)
From: Andrii Pasichnyk <apasichnik9@gmail.com>
To: "Jason A . Donenfeld" <Jason@zx2c4.com>
Cc: wireguard@lists.zx2c4.com, netdev@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Shuah Khan <shuah@kernel.org>,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH net v2 0/2] wireguard: free queued packets on peer removal,
 and test it
Date: Thu, 26 Nov 2026 11:47:20 +0200
Message-ID: <20261126094722.73025-1-apasichnik9@gmail.com>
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

Removing a peer while its receive queue is busy can leave packets on the
per-peer queues. Each of them holds a keypair and a peer reference, so
the peer and the keypair are never freed. Patch 1 frees what is left;
patch 2 adds the test Jason asked for in the v1 thread to netns.sh.

Tested on net e50972666 with the WireGuard selftest VM (x86_64 KVM):

  both patches, 4 vCPUs:      pass
  both patches, NR_CPUS=1:    pass
  patch 2 only, NR_CPUS=1:    fail, 4 peers and 4 keypairs
                              "merely created" in 10 removals

Changes in v2:
- Patch 1: code unchanged. The reproduction paragraph in the commit
  message is corrected: the first reproducer only put load on the first
  removal of each run, so "5 in 2140" understated how often this
  happens. Under load it is 25-40% of removals with 1 vCPU.
- Patch 2: new, the netns.sh loop from my reply in the v1 thread plus
  the larger log buffer it needs.
- Rebased on current net.

v1: https://lore.kernel.org/netdev/20261003201625.4572-1-apasichnik9@gmail.com/

Andrii Pasichnyk (2):
  wireguard: peer: free packets left on the per-peer queues on removal
  wireguard: selftests: remove a peer under load

 drivers/net/wireguard/peer.c                  | 24 +++++++++++++++++++
 tools/testing/selftests/wireguard/netns.sh    | 14 +++++++++++
 .../selftests/wireguard/qemu/kernel.config    |  2 +-
 3 files changed, 39 insertions(+), 1 deletion(-)


base-commit: e509726660dd06ce107437aecf7c106c9d3fc1e7
-- 
2.43.0

