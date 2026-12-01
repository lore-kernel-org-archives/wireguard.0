Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D5E606A32F
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 08:58:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=permerror header.d=gmail.com header.i=@gmail.com header.a=rsa-sha1 header.s=20260707 header.b=QNZ7NebU
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 0897640b;
	Sat, 19 Dec 2026 08:55:21 +0000 (UTC)
Received: from mail-pl1-x633.google.com (mail-pl1-x633.google.com
 [2607:f8b0:4864:20::633])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 34863a48
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>; Tue, 1 Dec 2026 11:27:47 +0000 (UTC)
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f11330e550so23283505ad.0
 for <wireguard@lists.zx2c4.com>; Tue, 01 Dec 2026 03:27:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796124466; x=1796729266; darn=lists.zx2c4.com;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=e9inus4CRKx1qiSksmJgjEGmDydFux2Zeo05B04O3Gs=;
 b=QNZ7NebUIZQJqdvMr+iAIOMb8fNEiZkdCqKg41wwCBc0ciYEqMsC4sYV7sZIM4wbPV
 D48leQVF10//a9Yw+MKerPjtYGSZwMu16/asP1UzQE1Ef+zH/5RAgqk0McWdpWfR47fS
 FnnVTJdDFRn7bfQpjKHa/7kohSUS3Lio03+4ZFWBxm7F76X6CGKg3/SnC9cr1qyTHLSC
 DXGtL10VzwGfMxDpMZD8LvP/zHIN2nLgiEduKqH5gB/2ZX9bpE+6kPHcyv9nRoyNhFyF
 b93rJBTK1TLjB9S2OAQdn3I1Iy9WBmeCEJE1Cin4CLux0wmYoBZIQIxXq4RJ/8b2yaZW
 yuIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796124466; x=1796729266;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=e9inus4CRKx1qiSksmJgjEGmDydFux2Zeo05B04O3Gs=;
 b=cbKCdy39Pb7A8JK0L3clOl1nym0iYl31NoTiJgs+C1o4dtqTixdAI9A2/vURjkw6Nx
 U7aHpO/4R4JwFo3Yhr32cOTIlAChdReUxZh3Rpowmbk8dgw+oJ+o7lXfy/xgSTaGYRQx
 L+XbZXISaTvuTi9WJdnE32S1vbndk6dmI6qIU9zZ1sXmYyaX553UjBu9a57yGgxTd+ue
 +Pf+ClITiCtCNkF1O679sWdHHjzvgAFZSNATKu/ltDkv/61W1SCw9dQrHQ6BRFLigrlh
 517SGHlE53BGntN6oVpTEtbYfkSfcOc7PLjTULZzIPDXaZOKoK86XHznb0cJsnP/UUSA
 MY2A==
X-Forwarded-Encrypted: i=1;
 AL+hErEqrTBn/WLmOyjye7Wa3lUmTU5Mnfs5cJYT9gAP5iaAJ9Q8nQd+SZiUfUjhVYIMfMIXrE2jb9OQw8s=@lists.zx2c4.com
X-Gm-Message-State: APuU4Z/AO4d+sjhC16hBc1AKFJIaC3PvF6MWflCbeI7vuetbrQSUe/1C
 Fdez4sLSeRYwb3bVcmfhsnHWz6dtVRuMxrRHiBHtl/vslc9s4Y1clnAN
X-Gm-Gg: AZFdTZc19Gy6Ah+dYsUP/jjD4sD/QoTkED4DP7fBAZRyZpfQVDXoA+srtChqEfdTT4p
 vUxg193zu+wIga/MtRaDxBfqZo2C0h48D3qoI7GffF8aaV7O2CjuB2AUKjW7zxlqHVt9WHA4nO3
 3lprSLb/S0n/AZsNvYIlOHCxVmleIsBYWqKt1ohCsvYLc95gbcF3KT9HzbZABuOeF6he9gLpPZY
 v7QEcBfdIdPnPbTUondn5cB4CpbEkONw9bjq8XHy0k+S3S4rT0S+D4GjuHHV3vtpHQ/MKW95+sT
 qZgEz/YvndERzwDOAPFo/KlK2L7TT+Nb4vIXKnSwp6Pi/s6svrAGgotGYXx2yA8Ak8jthHbxWQq
 02QYDRoXHApGLPj+6dGONGA0ifPU6JfxqAH9IidXgNAZBBnpLFa/dKa4koXs3mRritz0U6pCQkQ
 Hl9dA2e2HUFvjiBeLwCp5XpBqdYEQ/4Mba4c21rcXmB6MYvjOB3DVpD5jSANlRrNTiQlvaE+Ai/
 jKZv4uDU6iKakKpL64w8kjP1XIeUv6IGO+vGj5nDZFpqv1FUOSXjo8PtyfoNKjrMg4swZIQEcSm
 NrOybg/tdFqJiKYf+RHibv4R45TOCKvuHFXzYGmUxkdSm7tvn+5iiwNLc/jcoacgjAxFxUmg9jM
 1ttb1gCqKbmQe
X-Received: by 2002:a17:903:3250:b0:2ef:e59b:f562 with SMTP id
 d9443c01a7336-2f03f203247mr432232485ad.58.1796124465403; 
 Tue, 01 Dec 2026 03:27:45 -0800 (PST)
Received: from JUNVYYANG-MC1.tencent.com ([43.132.141.24])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f1215d7sm178134825ad.65.2026.12.01.03.27.42
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 01 Dec 2026 03:27:44 -0800 (PST)
From: Jun Yang <juny24602@gmail.com>
To: jason@zx2c4.com
Cc: andrew+netdev@lunn.ch, corvus@tencent.com, davem@davemloft.net,
 edumazet@kernel.org, junvyyang@tencent.com, juny24602@gmail.com,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 stable@kernel.org, wireguard@lists.zx2c4.com
Subject: Re: [PATCH net] wireguard: flush endpoint dst cache when a peer is
 removed
Date: Tue,  1 Dec 2026 19:27:39 +0800
Message-ID: <20261201112740.86971-1-juny24602@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <avNM0VAw0fpqzpgv@zx2c4.com>
References: <avNM0VAw0fpqzpgv@zx2c4.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Sat, 19 Dec 2026 08:55:20 +0000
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Here is my proposed text for the commit message:=0D
=0D
When a WireGuard device is moved to another network namespace, the =0D
endpoint_cache of a peer may still hold routes belonging to that =0D
original namespace.=0D
=0D
peer_make_dead() removes a peer from wg->peer_list=0D
but fails to clear peer->endpoint_cache. If a netlink query still holds a=0D
reference to the peer, the peer remains alive, and its endpoint_cache may=0D
continue to hold an IPv6 route (marked with the RTF_CACHE flag) from the=0D
original namespace. When the original namespace exits, wg_netns_exit_rtnl()=
=0D
only cleans up the endpoint_cache for peers still present in wg->peer_list.=
=0D
Since the peer in question has already been removed from the list,=0D
wg_netns_exit_rtnl() does not release its endpoint_cache reference to the=0D
route. Subsequently, ip6_route_net_exit() destroys the IPv6 route counter=0D
for the original namespace.=0D
=0D
When the peer is eventually reclaimed, rcu_release() calls=0D
dst_cache_destroy(&peer->endpoint_cache). dst_cache_destroy() invokes=0D
dst_release(dst) for the cached route. If this is the final reference to=0D
the dst object, dst_release() calls dst_count_dec()=E2=80=94attempting to d=
ecrement=0D
the IPv6 route counter of the original namespace=E2=80=94which triggers a=0D
Use-After-Free.=0D
=0D
By acquiring the endpoint_lock (write lock) within peer_make_dead(), we can=
=0D
mark the peer as is_dead and immediately clear its endpoint_cache. Any=0D
ongoing send operations that already hold the read lock will complete, and=
=0D
their newly cached routes will also be cleared. Subsequent send operations=
=0D
that acquire the read lock will observe the is_dead flag and bypass the=0D
cache. Thus, even if a netlink query retains a reference to the peer, the=0D
peer=E2=80=99s endpoint_cache will have already released its references to =
the=0D
routes.=0D
=0D
If this text looks good to you, I will proceed to submit a v2 patch;=0D
otherwise, I am happy to make further adjustments.=0D
=0D
I previously sent you the PoC code privately=E2=80=94I am not sure if you r=
eceived=0D
it, but I can resend it if necessary.=0D
