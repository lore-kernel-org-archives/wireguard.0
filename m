Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8058C606A32F
	for <zx2c4-wireguard@archiver.kernel.org>; Fri, 11 Dec 2026 09:19:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MAmN4jLp
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 0b813d55;
	Fri, 11 Dec 2026 09:19:16 +0000 (UTC)
Received: from mail-ed1-x52c.google.com (mail-ed1-x52c.google.com
 [2a00:1450:4864:20::52c])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id c8443321
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Fri, 11 Dec 2026 09:19:14 +0000 (UTC)
Received: by mail-ed1-x52c.google.com with SMTP id
 4fb4d7f45d1cf-6b8a1f59d5eso716470a12.3
 for <wireguard@lists.zx2c4.com>; Fri, 11 Dec 2026 01:19:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796980754; x=1797585554; darn=lists.zx2c4.com;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=s00lHGxK598MP4Aj1DsGOpN3AHRY9/e22eXtyeEPoIQ=;
 b=MAmN4jLp2R32TmJf6QkNx0mNQZ0kccuExiPhhUyQl1ogVQzSdGeEydUvTSiax+v/nZ
 rF43KQZ2TiOPDScfKhK/vLZaKVji4mzIfKoqGxxf+cw8u59OVdreYc2A8BpzLDGdWb9z
 TVUra49zkTAe6ZpeUjhZmt5+eMdvveHm6tQRrNRHRUDP9c4G5H5wXTd727iV60XXgFxc
 LNs793z2Dfjaxs/zZnmC9KD59GtfBki5I8xscjduMpnXqrDYO7JEdQYH4VWfJJ7Yb1Le
 N2OejvRo6YPipz/E8z/1X0Zi1aSWRxeAfKeUHaJxkvuaNbu+TD/EbHspu3WXPSavLhOn
 hm8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796980754; x=1797585554;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=s00lHGxK598MP4Aj1DsGOpN3AHRY9/e22eXtyeEPoIQ=;
 b=ofQ90PaTMZ87Ox7GDtZeAXtdeuckdnzKyKLHByXl8xZnjUDeQ7ptdUa+wS0WwHql7r
 6eDNCOrYyDM0Tx5fA/9F7AMi2OynnNc3R4GyUCuQJYu3qA6L9wUSqodmHzWF+MBJ6m1x
 ADJY9MbH6ltDtRU4NjCPtx+Fc2/To1Qs8J95C52S41AeZKTJ6Q6VIPxM/Jc8nYAdhZSk
 39LfhXdRJATAg0AdKRUQlQmpB2zUqINWMq19/b2YG2sIwx4hXurtnjq0P3jKKRY9vDqE
 cTVVQMm4Z1klIC8L4X/1benuYdrIc2MKNfVyPcTXT/bAO5wvbxDgI90vGq+f1wTV731v
 GXBw==
X-Gm-Message-State: AB4q+uGfJbVEIM8Oi6li8DFNY9cua9Uw4rBrm4YaVH1QQWtUez3ryV57
 HRfmpLJc5Lfz8sY0xTJms1HFNefVDuqynVLcMJXmkI7S8VRIqERkWTgM
X-Gm-Gg: AZFdTZegNQMZ8MFBo+sBHmrAMEQb19Nz+cQflEy6iW/oblhoJAqdeYSfsbNS+ua73on
 v42bx2pzBtaUwAQiCOUiKg2GHhELcmPoKpuyXJUNSsZEXMBkKCrqP38QzAEaMBoPbP2E7ztYZNb
 sdXlTxno+LoZDuGDNMJtxmmL1c520S0gUoMdDltWm4XNP2T686mjMpb9zqRSP8oUyciK50IzEiy
 9numRMtb9eyHwxfQtbVoYFYQtqrDXuUSE1+Egx4If4Vjpsz5OhOCGXze8hp7uhCnx1MBALO3hx9
 OzzroW0MoECkBtKrXR5eGZ7Z6sy9rOZITmzNvAn1CwSJq4k+MxFalVxdhI5CcrnQ75SxmpqS0Ey
 tlAp2AJW7O1eUWKIKJ4XGn0qvrhAF1h99AV/0vcRXt5HKNU/Ds7pyZSLAfwVOJ9OjrmpFttCry0
 6BdtDoex0QBknCQkpDx4MBkN+BPYMNqt6ZEgW14m4OOFNfyZD/rKrVsFe926Gm+PjYU76g/uHNi
 wUYGK1fhI2f4+Gt3HH0ff8YshKw9tnxzCo9KhONHTqq3grIVaPZdR3BuxvRNM6AALzau8sRrXLp
 vsgvQWOM1u5PoVuI2+YmKDlMDsvDotraPb4mSvhyp4asupPr
X-Received: by 2002:a05:6402:2b91:b0:6b1:c7d9:b631 with SMTP id
 4fb4d7f45d1cf-6c16bf02a41mr1221123a12.23.1796980753911; 
 Fri, 11 Dec 2026 01:19:13 -0800 (PST)
Received: from Air-pasichndev ([188.163.8.107])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c1609437dfsm523702a12.25.2026.12.11.01.19.13
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 11 Dec 2026 01:19:13 -0800 (PST)
From: Andrii Pasichnyk <apasichnik9@gmail.com>
To: "Jason A . Donenfeld" <Jason@zx2c4.com>
Cc: wireguard@lists.zx2c4.com, netdev@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Shuah Khan <shuah@kernel.org>,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3 1/2] wireguard: peer: free packets left on the
 receive queue on removal
Date: Fri, 11 Dec 2026 11:19:11 +0200
Message-ID: <20261211091911.20305-1-apasichnik9@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179586151692.3135.13303430947283381708@kernel.org>
References: <20261127102243.49405-2-apasichnik9@gmail.com>
 <179586151692.3135.13303430947283381708@kernel.org>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sashiko AI review wrote:
> [Severity: High]
>
> Do tx_queue entries really keep the peer alive until draining is done?

No, that claim was wrong. They keep it alive until the worker's put for
the last entry, and the worker reads peer->tx_queue once more after
that. If peer_remove_after_dead() has dropped its reference by then,
that put is the final one, and the peek that follows can run on a peer
that rcu_release() has already freed.

> wg_packet_tx_worker() predates this patch, but the new comment relies on
> this lifetime guarantee to skip tx_queue. Does something need to wait for
> transmit_packet_work before the final wg_peer_put() in
> peer_remove_after_dead()?

Yes. v4 adds a patch that calls flush_work(&peer->transmit_packet_work)
after the second flush of packet_crypt_wq. By then no encrypt worker
holds a packet of the peer, so the work cannot be queued again. It is a
separate patch because the window is there without this series too. I
have not reproduced it; the patch follows from reading the code.

The rx_queue patch no longer says anything about tx_queue.

> [Severity: Low]
>
> This isn't a bug in the code, but could the message also mention the
> other effects of the leak?

Yes, v4 mentions the key material that is never zeroed and the
handshake entry that stays in index_hashtable.

> [Severity: Low]
>
> That list does not include a wg_packet_tx_worker() that is still
> running, even though the new comment says one can be. Should these two
> comments be updated to match?

With the flush_work() in place the transmit worker is done at that
point, so the list is right again, and the comment that said otherwise
is gone.

On the selftest patch: v4 says in the comment above the loop that the
leak is only caught reliably with NR_CPUS=1. I have left the Makefile
default alone.

Thanks,
Andrii

pw-bot: cr
