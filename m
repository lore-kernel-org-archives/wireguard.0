Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 302D6606A31F
	for <zx2c4-wireguard@archiver.kernel.org>; Wed, 30 Dec 2026 07:34:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+KSrne5
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 0eeb7fc7;
	Wed, 30 Dec 2026 07:34:52 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 8c18cfe0
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Wed, 30 Dec 2026 07:34:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C058C405F8;
 Wed, 30 Dec 2026 07:34:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2092B1F000D9;
 Wed, 30 Dec 2026 07:34:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798616088;
 bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=K+KSrne59B3X6quNA47MuJZDuMfWDU1Y59QBC+1+oM05rwWmEgC/ZLelkEPdtBiUd
 vmNfO4NRWIoEDrQXtGmOCcxndzmfjeKrZeBKrHPCpEcWspcXEvDj026SAsJWsxsSHT
 hbCZMzAvsodMb5Q81yIfn20PaPM2s/g6zZeAtcNXSqy8IR8NkeraaSmRo9rc5KtPV3
 g9gQwtcBYbLaB237o8/b2c8w0B1oaGCeLKP5UvjX6HrLUUZ37Cg93iGJl3bH2hfPSr
 LI6wpCJP/RWtauaZnKv2pzlAN/HWOgTAgIFC3de+8hs1auTM+at8m10JC3DrOFOoJp
 +qYVy0t/iqNFg==
From: netdev-bot+sinfo@kernel.org
To: Qingfang Deng <qingfang.deng@linux.dev>
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, wireguard@lists.zx2c4.com,
 netdev@vger.kernel.org, Antonio Quartulli <antonio@mandelbit.com>,
 stable@vger.kernel.org
Subject: Re: [PATCH net] wireguard: receive: let the stack verify inner
 checksums
Date: Wed, 30 Dec 2026 07:34:47 +0000
Message-ID: <179861608770.3287.13912993662595239399@kernel.org>
In-Reply-To: <20261230072926.25330-1-qingfang.deng@linux.dev>
References: <20261230072926.25330-1-qingfang.deng@linux.dev>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
