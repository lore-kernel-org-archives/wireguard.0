Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B81A4606A337
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 12:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R6ZwwvUG
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 36fd82a7;
	Sat, 19 Dec 2026 09:11:20 +0000 (UTC)
Received: from mail-pf1-x42d.google.com (mail-pf1-x42d.google.com
 [2607:f8b0:4864:20::42d])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 7b9fe982
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Fri, 18 Dec 2026 14:14:22 +0000 (UTC)
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-8b271e573adso913315b3a.2
 for <wireguard@lists.zx2c4.com>; Fri, 18 Dec 2026 06:14:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797603261; x=1798208061; darn=lists.zx2c4.com;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=tShdEXmZtBJWYM/hmyDnjxf/vqrLyI73+w/rIn5Lkqs=;
 b=R6ZwwvUGHuXk+RabEkQTkCRuYg2SdrRsBSsVxmtwMiQtfFa1y3xaIfMCDei/XNDtnI
 GSRwDxRB3twczOrb14AoUEje22glxkEl1BPZe+JZTvQgMhz7BDFmfYF/es9SUsGkb8oX
 hoyT60Ij7pKI7ZeO1hy3bVd3XDaG4IqWQMLck/4c5Y7feUqzuOjMR9/LFS9H9rkbQxeY
 S93b+SEJcLBTEvbTVh/eJwvPlbkxEjIDTbdbyh3zsWaR4mSscSL1yZVVoCxoHFmK4wGB
 WodcFmydS2+0ycQOw2FEKGVctv+COEhh0Xrxs3DBOL5ZtWOrDVEuJmNvbiiyBqOXFcNq
 BxFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797603261; x=1798208061;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=tShdEXmZtBJWYM/hmyDnjxf/vqrLyI73+w/rIn5Lkqs=;
 b=Ul1YpLwzFCGYCxRjTH51ZL9EBiSfx/ktCHHG/wHqAlRTdrxiB9y/BOQJiO5EXmeAsg
 oGpl5O8JISOiY7uPYlCF/KNBnZXpsVqjVDXNSyvNlwqQcBKvJwZmJINal4OlQt//SiKA
 cIxvPQpbsk2NmK/fnCDvZk3tQgfg8PJZI5X0EnESzBoBmsjpUKMEPeaxHaIlXdCsNkp/
 wvciOvGPVguB46gSn9DOqwpJWoYDIVk/T5ze8ERGx/NxcT6J4D2m15lEl0tiFKhbBwhe
 wLVHK0TvhQdcCF0tfahWawjeM0tTkHJL5JjyucLcVbxWXm4s2IycYzr6E9/9ARmo5Pqw
 dusg==
X-Gm-Message-State: AB4q+uGFyYjn2ayJJETPD0npGy+ZQEHVlPdkti59CmI3yx/vX+vUgUIW
 mpcId2frwOHfjuvOt2/PEkdD7v/4MPbPFdf1qHZCoqPZ+tQQdgCaq2AvlMh4HAHi
X-Gm-Gg: AZFdTZdWTx1JzCFy82enUxF3Q7P6fAGFcEKBggiC7QOZ2tBCcqJrRHeAtw62+mnfONv
 JN8PPKV1j3x9g05vA3nZvTCJXNAoofzsgNbVpqEYQcPXhzKoJkZskT7Pd6O3ttBPHaY72EL7aml
 w2/2Cs2o79BHNYBsy8Kv5xRruICNet8NRwyxsOEKsJIG7ZolzbF6A2GV0iTT9D+IVRkyskEC1df
 wF5zYrzyVjZMMTguXXKDbJBtQm9kaEemun7AoU+K0y+3X0qgx01voxTFDCopXGEMOTonY8Gfrkb
 Y1hOuOQlzRA6txJL5KjjxAT1YEOh5YY3BPe8XZf4XIMZpcGvsh5JQeOr++RvkpfY2CXdXfwEi+B
 B7TVoxthZMqapxIz2ThHG9lHqWkAIcYp7dLd7aDN6VMWPTjITthID0twivKZB87GujYd7gCgP5u
 x33fHUURwwccye9WaoIx26rM79HvidT01pe21pCpc4MLDKabeYhjlx2cpcoSBCtpzP89qJQXPN/
 0Hxw5rwmx1+BpHwuHLTsL0zI34fCRHlUyYko9ihDMGUTNUyiQKwVSn9wfdtsOH+DYp3QcPeSvs+
 8c4HVdUum40Ir99I277nZpWcdEvHuO70TNO4njcGbgpG4wJtwpfvUDNDC1C+g9i2Bz+hUHctCbJ
 VyuopUO0neSnWLje3
X-Received: by 2002:a05:6a00:988:b0:8e2:eb33:2656 with SMTP id
 d2e1a72fcca58-8f210a1185dmr4016701b3a.30.1797603260345; 
 Fri, 18 Dec 2026 06:14:20 -0800 (PST)
Received: from ROG-FlowX13 ([76.28.208.182]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef79703f22sm11017093b3a.18.2026.12.18.06.14.19
 for <wireguard@lists.zx2c4.com>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 06:14:20 -0800 (PST)
From: Sandeep Kaza <kvsc999@gmail.com>
To: wireguard@lists.zx2c4.com
Subject: [PATCH wireguard-go] tun: windows: read batches of packets from the
 Wintun ring
Date: Fri, 18 Dec 2026 08:14:17 -0600
Message-ID: <20261218141417.2869-1-kvsc999@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 19 Dec 2026 09:11:02 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Resolve the TODO in BatchSize: after the first packet, keep taking
packets that are already in the ring, without waiting, until the batch
is full or the ring is empty, and report conn.IdealBatchSize. Write
already handles batches.

An error after the first packet ends the batch early; it is returned
by the next Read, which gets it again from the ring.

Measured on Windows 11 (x86_64) with a wireguard-go device on Wintun
0.14.1 sending one TCP stream through the tunnel to kernel WireGuard in
a local WSL2 VM, 9 runs of 10 seconds each, alternating old and new:

                 before           after
  throughput     250.9 +- 12.6    253.1 +- 6.2   Mbit/s  (no change)
  process CPU     57.1 +-  2.7     53.7 +- 1.0   s per GB  (-5.9%)

The CPU figure includes the TCP sender in the same process.

Signed-off-by: Sandeep Kaza <kvsc999@gmail.com>
---
 tun/tun_windows.go | 26 +++++++++++++++++++-------
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/tun/tun_windows.go b/tun/tun_windows.go
index de65fb4..6bf98c6 100644
--- a/tun/tun_windows.go
+++ b/tun/tun_windows.go
@@ -16,6 +16,7 @@ import (
 
 	"golang.org/x/sys/windows"
 	"golang.zx2c4.com/wintun"
+	"golang.zx2c4.com/wireguard/conn"
 )
 
 const (
@@ -138,8 +139,7 @@ func (tun *NativeTun) ForceMTU(mtu int) {
 }
 
 func (tun *NativeTun) BatchSize() int {
-	// TODO: implement batching with wintun
-	return 1
+	return conn.IdealBatchSize
 }
 
 // Note: Read() and Write() assume the caller comes only from a single thread; there's no locking.
@@ -160,11 +160,23 @@ retry:
 		packet, err := tun.session.ReceivePacket()
 		switch err {
 		case nil:
-			n := copy(bufs[0][offset:], packet)
-			sizes[0] = n
-			tun.session.ReleaseReceivePacket(packet)
-			tun.rate.update(uint64(n))
-			return 1, nil
+			// Take what else is already in the ring, without waiting, up to len(bufs).
+			count := 0
+			for {
+				n := copy(bufs[count][offset:], packet)
+				sizes[count] = n
+				tun.session.ReleaseReceivePacket(packet)
+				tun.rate.update(uint64(n))
+				count++
+				if count == len(bufs) {
+					return count, nil
+				}
+				packet, err = tun.session.ReceivePacket()
+				if err != nil {
+					// Errors other than an empty ring come back from the next call.
+					return count, nil
+				}
+			}
 		case windows.ERROR_NO_MORE_ITEMS:
 			if !shouldSpin || uint64(nanotime()-start) >= spinloopDuration {
 				windows.WaitForSingleObject(tun.readWait, windows.INFINITE)
-- 
2.56.1.windows.2

