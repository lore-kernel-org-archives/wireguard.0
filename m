Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 412BF606A332
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 12:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=pm.mtasv.net header.i=@pm.mtasv.net header.a=rsa-sha256 header.s=pm20250806 header.b=eyd6oiYM;
	dkim=permerror header.d=zajc.tel header.i=marko@zajc.tel header.a=rsa-sha1 header.s=20261027161655pm header.b=ginKetTf
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 69ecad77;
	Sat, 19 Dec 2026 09:11:07 +0000 (UTC)
Received: from mta235b-ord.mtasv.net (mta235b-ord.mtasv.net [104.245.209.235])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id f1f82383
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Mon, 14 Dec 2026 23:10:16 +0000 (UTC)
X-KumoRef: eyJfQF8iOiJcXF8vIiwicmVjaXBpZW50Ijoid2lyZWd1YXJkQGxpc3RzLnp4MmM0LmNvbSJ9
DKIM-Signature: v=1; a=rsa-sha256; d=pm.mtasv.net; s=pm20250806;
 c=relaxed/relaxed; 
 bh=u3S5kKG6TmBZCK/IFQpk135VdM29M/i2ak3Z55G0f90=;
 h=from:to:subject:date:mime-version:content-type:sender:cc:date:message-id;
 t=1797289815; x=1797894615;
 b=eyd6oiYMFtNx71UXsLUi9qWByBBT84mPYCQd8z5IN2BsZKizRE63aC0arfYCXco9uuES5lyMX
 X3FF4rvpRR1i9gZjuy9qG3uURFudV9z3gWwMyNSuTVbFSR89FQL+wRjsnB6tRcq2z6CUV2ooTgo
 TxXa+8hFS4M3m9yI4v281yV5ef6RABprksN08tap+88qh8HuNqZEEzvL2msji3lJgRhSaWP0+UL
 o5TaN/BJG8kQZ4ryX/LvElIXmwN9khqHd/v/y2g5exfGpbRqWxKimQUwzz5SBN9HgDvbPfhw8mT
 oRyVfBFiJm7dKZBtDUQfDPm9DMSyC1FG5eigJONG0hKQ==;
Received: from ip-172-26-23-82.us-east-2.compute.internal (172.26.23.82)
 by production-pmta-useast2.internal.postmarkapp.com (KumoMTA 10.97.250.150) 
 with ESMTP id 85567ac1f81311f1923e0affda5b5a63 for <wireguard@lists.zx2c4.com>;
 Mon, 14 Dec 2026 23:10:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; d=zajc.tel; s=20261027161655pm;
 c=relaxed/relaxed; i=marko@zajc.tel; t=1797289814; x=1797462614;
 h=date:date:from:from:message-id:reply-to:sender:subject:subject:to:to:cc:
 references:in-reply-to:feedback-id:mime-version:content-type:
 content-transfer-encoding;
 bh=u3S5kKG6TmBZCK/IFQpk135VdM29M/i2ak3Z55G0f90=;
 b=ginKetTfseHeMKjgMWqofpNp4gD7qMdSbJF16d47o+wOlkXR5xjfs7KdAMVH5PRQpvfuTtrcZSb
 ZePO8E25B22spT7jBAs2H55cYF41yKqH0cUibM+Va9wWeptHw8WNAKFwsjbOjwC5uxjzjBL7pqbLL
 1P+7hAzWQBO79njnQ5E=
From: Marko Zajc <marko@zajc.tel>
Date: Mon, 14 Dec 2026 23:10:14 +0000
Subject: [PATCH] wg-quick: android: use 'ip addr add' instead of 'ndc
 interface setcfg'
Message-Id: <60cfd3a0-fdc7-400d-8abf-002766021394@mtasv.net>
To: wireguard@lists.zx2c4.com
Cc: Marko Zajc <marko@zajc.tel>
References: <2fa4e28e-a5d9-4777-be11-16fac0f27373@zajc.tel>
Autocrypt: addr=marko@zajc.tel; keydata=
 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
In-Reply-To: <2fa4e28e-a5d9-4777-be11-16fac0f27373@zajc.tel>
Feedback-ID: s21183599-_:s21183599:a579189:postmark
X-Complaints-To: abuse@postmarkapp.com
X-Job: 579189_21183599
X-PM-Message-Id: 60cfd3a0-fdc7-400d-8abf-002766021394
X-PM-RCPT: |bTB8NTc5MTg5fDIxMTgzNTk5fHdpcmVndWFyZEBsaXN0cy56eDJjNC5jb20=|
X-PM-Message-Options: v1;
 1.gn-K28DZ1igZRW-gTiDZzg.Px9b5M2cb6bZ5gNhofSLlAhLa7Wizx3xYBwRLBfwylrlfKAif7m-JlHvpobX7lMRZR8FFiT2Hc6UGXdXQTldrmxUQjgjO4AdtpHQVIxG0mp53Ydtqkkl7EwCttb6Vzw9oPAHwhxL4nd_KvVO3PKDTUW55qUogDxsriBuyKVezMhTVFeFAbWFPQNui78wyrvX
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-virtual-MTA: ord-104-245-209-235
X-PM-MTA-Pool: transactional-3
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The latter could only overwrite addresses, not add new ones, which meant
that multi-address interfaces didn't work.

Signed-off-by: Marko Zajc <marko@zajc.tel>
---
 src/wg-quick/android.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/src/wg-quick/android.c b/src/wg-quick/android.c
index 1263ee4..fcd33b3 100644
--- a/src/wg-quick/android.c
+++ b/src/wg-quick/android.c
@@ -930,15 +930,7 @@ static void add_addr(const char *iface, const char *ad=
dr)
 		cndc("interface ipv6 %s enable", iface);
 		cmd("ip -6 addr add '%s' dev %s", addr, iface);
 	} else {
-		_cleanup_free_ char *mut_addr =3D strdup(addr);
-		char *slash =3D strchr(mut_addr, '/');
-		unsigned char mask =3D 32;
-
-		if (slash) {
-			*slash =3D '\0';
-			mask =3D atoi(slash + 1);
-		}
-		cndc("interface setcfg %s '%s' %u", iface, mut_addr, mask);
+		cmd("ip addr add '%s' dev %s", addr, iface);
 	}
 }
=20
--=20
2.53.0
