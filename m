Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D75E606A31D
	for <zx2c4-wireguard@archiver.kernel.org>; Wed, 16 Dec 2026 13:52:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PL+0/T/E
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id e8b8d532;
	Wed, 16 Dec 2026 13:51:59 +0000 (UTC)
Received: from mail-qk1-x72d.google.com (mail-qk1-x72d.google.com
 [2607:f8b0:4864:20::72d])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 836b89e2
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Wed, 16 Dec 2026 13:51:57 +0000 (UTC)
Received: by mail-qk1-x72d.google.com with SMTP id
 af79cd13be357-93f269e335eso199398385a.3
 for <wireguard@lists.zx2c4.com>; Wed, 16 Dec 2026 05:51:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797429116; cv=none;
 d=google.com; s=arc-20260327;
 b=J2HGnG/uBNiblRRCsWLaKD+QDPonWFXZ8ecog/dMfYmLDV0tCf/5G4A8gYBmfyf5n3
 LPluNQBpzvQ+Aa8cLZYHpH+h1RmwHNaezbCzuEpum87R1nPWEcGuvmyhC28apyyuw1sf
 NR44Wp+W/pgte6idLnMXcPaf8+rVhbrpC0x5wZT759FSMbaUH9aBiJ0aPo+c7tB0Kdsb
 J9LQp5P1Mj6uLW2nGOZ7K1FXQDL6BE0dOKx5XDE8pfnLbLI5JvHPsWtXVVu5AJViCUb4
 iYsATlOez9+oc0vJRGUUiMPtJxj0wQRiGXNOdHMzcQC30EW5x6AEJOTSkl7la0oqOT+u
 JMyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=HEYbtY2fPQ2WFInTCgDGKm+wptaVNjp+bQtFZO2L7bA=;
 fh=3p6Oqp6UIdnAlB0kw1yiMpmTH49sk65ipQZ7Jaf6x74=;
 b=fLfdMtA0QjtDxyx589SleEhQBgQKeaJsNWte6ska2/ga/ld2QIIAI2GxdVQFxFd4Vf
 jIXuHpWIuGWCkiscYdNTNSmbAwzlJTa9mAzetQFwv5VjkSPjiKSM6CFxnpluAOV/xggV
 AH2cron+uhPXqS/XV/w+lUpG/gmT8FTZk35exvTm7gUzLb6XYNbUwUf+svAJDp6q2gTC
 NKSBtz7ReaVqyEEpYot/wLGSifKKjnnuiqH18YVoo0NU4yvvwTljt6cnaMzEsVOMa2UR
 6QbptO1XISGpTq836Nb2WkGgme/NRQytois387BpK6K+4IwnI2ghdjIjvqixkvh4gGO+
 8diA==; darn=lists.zx2c4.com
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797429116; x=1798033916; darn=lists.zx2c4.com;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=HEYbtY2fPQ2WFInTCgDGKm+wptaVNjp+bQtFZO2L7bA=;
 b=PL+0/T/EXv6ov3MMXS9uGiggD4UZYYxrb+TvBkAEt4mvBNOdS7nd7JGNC8+EqABqlY
 LBEPA3Eb3SWi6f+hk4JxjlE74pwu5GJHgRW2UN6cSUe6pYiJLBt17cT5IO6x4a4DPl9z
 bUNztUkGK8MedEAQ/txXBs3R/M0LoMVDGWcUrw7IHBJyeGbm9yYO60PbuKjgjwclWAsB
 njdH1zTbTz85/+nz4G39sTFoxr+ZebsVPq2fwhiSOiWMmL+5vP8JubIwThUQU8/UBJ4o
 svEsOGNGgurY7GAHqFiAMlVX5fnhGWQ0rLgOnaRT3yccOoOz4R7K2DUGWjPs21Fydzra
 9+Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797429116; x=1798033916;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=HEYbtY2fPQ2WFInTCgDGKm+wptaVNjp+bQtFZO2L7bA=;
 b=kk9s702/I4qdNTyjHfLTjK3H80ZOaSvIiYXu5LnR1sEugVNuXG9sxF1opfxRdLlCCq
 SO3PQMOmvoZS2BfrMRtUdS2bQzaOk7gpDzq7YUorqhqO8R+/lqykqltJZplLpgwMKTCT
 xLsJn+S1NOG27i6IEnyZezf1yqyLCeRvhuWx15qx22RavcbXx+HhR5980S0dN+JUUcCp
 23/a5ubCkVhmkXDQUfZh1r/17ZgbUxAIrMbOM/gnQvqSFBIptFCWYT83kwGvdtBTUjlr
 2KOP7cXz+fgeOMDdChQyWYcm6PDe4C3qxp3CjFRxcOKxatqQTVz+1zmORdtyveCXbvEC
 aK9Q==
X-Gm-Message-State: AB4q+uF1ZB1CqLxwPwFeNDty/RWpizWTU63ie1C5efLhSTzlZfHbsvYO
 IupYhTlKQK8KKsoip2M/wb0KLhsKIvBPNgsHFftPdXWrysEFf50Mb0chBqSBhSarVNVzTMNVg2x
 cvYlrvKDZAISZ/FaHdRok7qjyT9DsBPM=
X-Gm-Gg: AZFdTZcjct2e3mCNcGeApFMVEzyN69qE3V+RKbMOt40XjLbNjpZEeh1eaEnBQSGHS/M
 ugPfwTEgbsaJWLIHUZPnrillFJ9pJn1dUbs60PSU99RU4tI7u2TejPbrpMi0EaUCUjP5gfBU/QB
 2zU22cCx9vCosQYAVKXQ/uqUB3WfFxNz6N0vSOc/mmjMGLqmiLTQteXYaKN7UXG8quvn0hnqoJ3
 dt+s8QWscXHysPXBN7RbxXeonSi1cVQWRm/q88PzmcGbz9ARClsLkFmd2uxsfWrNTX5Zh7GwihF
 tDSKJNVH7CDIEWg8tFHNNzjdunNNRTSmmIfxzFP87oMtpuZQy1375CacpapMLXBOXhk+FdP3KtB
 Kxiwx35ZES/PJ14yBLoP7ZENEcMmf4utmA13vgFY1s+FgBJmXSJqKkR4bleRZ
X-Received: by 2002:a05:620a:7005:b0:947:8018:978e with SMTP id
 af79cd13be357-94d7c8acf60mr336784485a.6.1797429115752; Wed, 16 Dec 2026
 05:51:55 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Wed, 16 Dec 2026 05:51:55 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Wed, 16 Dec 2026 05:39:47 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Yue Sun <samsun1006219@gmail.com>
Date: Wed, 16 Dec 2026 05:51:55 -0800
X-Gm-Features: Aa3M54rC1r0z69lf9lZ7ZSauJk_yR_zDJYWhxiX2UeEkVUJTNy6CSaqE7JSr6N8
Message-ID: <CAEkJfYNNm3+1sENbgSmXquvDFNrAjMYX6_khtEn4__LZMaLKMA@mail.gmail.com>
Subject: [PATCH net] wireguard: netlink: check credentials in the creating
 netns
To: Jason@zx2c4.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Cc: wireguard@lists.zx2c4.com, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

After a WireGuard device moves to another network namespace, changes
to its listen port or fwmark still require CAP_NET_ADMIN in the
namespace where it was created. GENL_UNS_ADMIN_PERM covers the
netlink socket's namespace. The separate ns_capable() check in
wg_set_device_doit() covers only the sender, so an authorized sender
can make the change even if the socket opener lacks that permission
in the original namespace.

Use netlink_ns_capable() for the original namespace. It checks both
the opener and the sender for messages with an implicit destination.
Messages with an explicit destination retain the sender check.

AI-assisted code review identified the discrepancy. A userspace test
in QEMU reproduced the port change on an unmodified Linux 7.4-rc7
kernel. The test log shows no fault injection. The patched kernel
rejected the same request and allowed ordinary port and fwmark
updates. Testing did not include upstream kernel selftests or
physical network devices.

Fixes: e7096c131e51 ("net: WireGuard secure network tunnel")
Cc: stable@vger.kernel.org
Signed-off-by: Yue Sun <samsun1006219@gmail.com>
---
The reproducer is available to maintainers privately. AI tools helped
review the checks and draft the change and commit message. Codex also
checked the submission and rebuilt the WireGuard netlink object with
Clang 18 and W=1 on the net tree.

 drivers/net/wireguard/netlink.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireguard/netlink.c b/drivers/net/wireguard/netlink.c
index 1da7e98d0d50..1dbdd8640bd1 100644
--- a/drivers/net/wireguard/netlink.c
+++ b/drivers/net/wireguard/netlink.c
@@ -489,9 +489,12 @@ int wg_set_device_doit(struct sk_buff *skb,
struct genl_info *info)

 	if (info->attrs[WGDEVICE_A_LISTEN_PORT] || info->attrs[WGDEVICE_A_FWMARK]) {
 		struct net *net;
+
 		rcu_read_lock();
 		net = rcu_dereference(wg->creating_net);
-		ret = !net || !ns_capable(net->user_ns, CAP_NET_ADMIN) ? -EPERM : 0;
+		ret = 0;
+		if (!net || !netlink_ns_capable(skb, net->user_ns, CAP_NET_ADMIN))
+			ret = -EPERM;
 		rcu_read_unlock();
 		if (ret)
 			goto out;

base-commit: 4f5fcf28ef40d1da0e6d7fd8334500a1d96b9165
