Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45173606A32F
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 11:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=permerror header.d=gmail.com header.i=@gmail.com header.a=rsa-sha1 header.s=20260707 header.b=CKLieF24
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 3554b0c7;
	Sat, 19 Dec 2026 09:06:46 +0000 (UTC)
Received: from mail-pf1-x42f.google.com (mail-pf1-x42f.google.com
 [2607:f8b0:4864:20::42f])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id c82d95c1
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Tue, 24 Nov 2026 15:05:26 +0000 (UTC)
Received: by mail-pf1-x42f.google.com with SMTP id
 d2e1a72fcca58-8c20d68c83fso3092103b3a.0
 for <wireguard@lists.zx2c4.com>; Tue, 24 Nov 2026 07:05:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795532724; x=1796137524; darn=lists.zx2c4.com;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=9kRZ+ZH4LdMBWC6ve/Az3ANmhhc0zTDCEND6X4yuJN8=;
 b=CKLieF24q3xh/CBqhhAeVCm2i/bOhfEcZbjSa6qdR18fCImxZo8fXQPw6TFejP0rYI
 B5P7kvLXesIdVLmhvCKs0sUch67EPd3so893f+GvNIJAG6vZ1sxr0uGbFKjW/DTdW8i4
 9hM/Lhbbb6thx16kH9iol+PLzcQfQwPW8vIJKZ7/5+68UJUeqkXwM8JOHX7G2RM6vU5M
 UZaIcJecYAd/QFRQikubekHx6B8C9zkcy2ZbE2L+bh0a97TZbeUWPYvubwAtKltJMz0G
 v9KpwfXc+Ne9B1K34Z4jVzhjHCUqfezK0fZLiIwUFvGKRZdVTN6sn8O96QI9sLg0+26k
 YSOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795532724; x=1796137524;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9kRZ+ZH4LdMBWC6ve/Az3ANmhhc0zTDCEND6X4yuJN8=;
 b=wD3SmBSy4UF+yGqWqL7X8czN1gvN8HxWFJZL89wWhTBh++QVvhXSGrje8uENyGIYXW
 vWXFNE7gEqF4LFCtQCMlv92nQRA5x0fBiXn4WuFLByclCqZ8m3To+SZxWavpVHIZeV8n
 8QFR2BxgoRUJVwCSDHXHbpJVxQOjyCbyllxEaKabD7e9bsjwhff0MuhAwPTGDI+bjL2d
 aYoiA2ITdiCNhDE/4splPM7ylQlWkrAzJib5gryiNim5A3oO7G/1JLYFtsUZXiehPwj2
 NWw4HRpVKW4CSFgN4R1SLgdru/FrQ+bLAcwy4Nie5A9wT8s/c/8RllCjpmWA4HacBEsD
 VdRQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEabMiSv5mXD46smLvdS3tvpwE5V58FwUB9jS0lfxnklV/b4ubibEU44K96eHlWAU481PLZR4otptU=@lists.zx2c4.com
X-Gm-Message-State: APuU4Z9IaJ8fLDWQVHUDYan8B4kNaLs1S4SeOHJP3+LbJXpA7QgA9va/
 B275M80c4JlJ+KUDDKaoCpFDB0d/vS1gp1w5TkcAdkwc3GZVzk2szpQc
X-Gm-Gg: AZFdTZdTckGSmJ9lO9mUGTpA85IvTpqvpoQugNVimF+wsdJ7T0lVaONK/w2xXC2wiT5
 3a8u+xxJblHZ65KttQwA15N11/AvO5+nFYgWqQqAae80KPukerpi3KRBXj2kJuuR9ugwF5kJ2S2
 AcQ7dpPgY9+1WLOKIFw+mT3A1sVTpqXtsxtj5YpAJqGezQK76mGtShDlKzZaK2OOpZbI4Zh8no0
 CooL/9fUtjBb9+BzdZgD1actXWj/HywPW0sLJsKI2Mrsz1enVCJhvXgTYBGuXBsOiy3z+om2fcP
 CRqvFrVz3Ek3Dt29eTz9t928TAut5WBFLqM88Cpm5pvs+arFvqPoTHM8vTwaeqGlL1a793xSBck
 eRzm3IC7DLzO/9s59aDfgQUCyYmmJRyAb240o7+DUEH7m+B2oLzkw+OPt1XOWHPJNSbQDZsS/G7
 KuPj2EGXxTbHeWLWUr/EVzDHT5sE4/W+JPb8+woD3BrUCq4rUV0wx6adUWgFZW1b7e5pnob2YTu
 BQmCpj/LuR6D3CwGl7pyMWU1KfoMgEGBY16jtt2lExwkqVTwRDFCDsmkf2r3sdPpkpJhTBxqV85
 DcLQo7rt0IlnzOingiIyTezkjaDkurhSAFFnMu4lktS4VTZ2TSpb8TKp/sdLd9H22X6kcAD6TjY
 =
X-Received: by 2002:a05:6a00:b90:b0:8b6:ca80:1ade with SMTP id
 d2e1a72fcca58-8c7dea69446mr10370274b3a.48.1795532724271; 
 Tue, 24 Nov 2026 07:05:24 -0800 (PST)
Received: from DESKTOP-UCPRL76.localdomain ([113.200.174.114])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c87285c263sm7377372b3a.11.2026.11.24.07.05.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 24 Nov 2026 07:05:23 -0800 (PST)
From: Zheng Shuhao <viennaoffh@gmail.com>
To: netdev@vger.kernel.org
Cc: Jason@zx2c4.com, wireguard@lists.zx2c4.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, syzbot+434045ea68296f3f0219@syzkaller.appspotmail.com
Subject: [PATCH net] wireguard: peerlookup: avoid redundant peer pointer store
Date: Tue, 24 Nov 2026 23:05:16 +0800
Message-ID: <20261124150517.565-1-viennaoffh@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 19 Dec 2026 09:06:44 +0000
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

syzbot reported a KCSAN data race between
wg_index_hashtable_lookup() and wg_packet_decrypt_worker().

wg_index_hashtable_lookup() obtains a reference to entry->peer, then
writes the reference back to entry->peer. The peer pointer is set when
the index entry is initialized; the lookup does not need to modify it.
Packet workers read this field concurrently, so the redundant store
triggers the KCSAN report.

Keep the acquired reference in a local variable and return it through
the peer output parameter instead.

Testing:
- Built x86_64 with CONFIG_KCSAN=y and CONFIG_KCSAN_EARLY_ENABLE=y.
  CONFIG_KCSAN_REPORT_VALUE_CHANGE_ONLY and
  CONFIG_KCSAN_ASSUME_PLAIN_WRITES_ATOMIC were unset.
- Ran a 120-second local QEMU stress test with bidirectional UDP traffic
  over two WireGuard network namespaces. Four iperf3 ports with -P 8
  generated 32 streams per direction (64 total). The baseline reported
  39 races involving wg_packet_decrypt_worker and 115 reports involving
  wg_index_hashtable_lookup overall. The patched kernel reported none
  involving wg_index_hashtable_lookup. Both runs completed successfully;
  unrelated KCSAN reports remained in the patched run.
- The upstream WireGuard QEMU selftest suite was not rerun with this
  exact KCSAN configuration.

Reported-by: syzbot+434045ea68296f3f0219@syzkaller.appspotmail.com
Fixes: e7096c131e51 ("net: WireGuard secure network tunnel")
Closes: https://syzkaller.appspot.com/bug?extid=434045ea68296f3f0219
Signed-off-by: Zheng Shuhao <viennaoffh@gmail.com>
---
 drivers/net/wireguard/peerlookup.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireguard/peerlookup.c b/drivers/net/wireguard/peerlookup.c
index 99651a86ac953..6c8d41f12cc6d 100644
--- a/drivers/net/wireguard/peerlookup.c
+++ b/drivers/net/wireguard/peerlookup.c
@@ -204,6 +204,7 @@ wg_index_hashtable_lookup(struct index_hashtable *table,
 			  const __le32 index, struct wg_peer **peer)
 {
 	struct index_hashtable_entry *iter_entry, *entry = NULL;
+	struct wg_peer *peer_ref;
 
 	rcu_read_lock_bh();
 	hlist_for_each_entry_rcu_bh(iter_entry, index_bucket(table, index),
@@ -215,9 +216,9 @@ wg_index_hashtable_lookup(struct index_hashtable *table,
 		}
 	}
 	if (likely(entry)) {
-		entry->peer = wg_peer_get_maybe_zero(entry->peer);
-		if (likely(entry->peer))
-			*peer = entry->peer;
+		peer_ref = wg_peer_get_maybe_zero(entry->peer);
+		if (likely(peer_ref))
+			*peer = peer_ref;
 		else
 			entry = NULL;
 	}
