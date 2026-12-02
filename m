Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B396606A322
	for <zx2c4-wireguard@archiver.kernel.org>; Wed,  2 Dec 2026 18:03:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=anTIyX/u
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 673c7b70;
	Wed, 2 Dec 2026 17:48:47 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org
 [2600:3c04:e001:324:0:1991:8:25])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 58c21921
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>; Wed, 2 Dec 2026 17:48:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 71A9B60092;
 Wed,  2 Dec 2026 17:48:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98E571F00893;
 Wed,  2 Dec 2026 17:48:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796233724;
 bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=anTIyX/u1Cw87OrjIm8gmqp1zskh+1WrMR19M5KkQ461qdX/Ap48X+LhCSPn1THhn
 JRYuZEUUQkpnXtMpJFGhP6geq4UU5+gMHUX1Nl0/P0MdQb8+FVSJbVMaheGOOgaUZp
 d8Fq2IDy2/BhbmQjbYaLOgRsTrEBN1r1aAXGKWKeLadtRiLO6j5VpGIuQkapI5QFZD
 i+dUzC7vPU0Bxlw18z+MgaraimXv/WrSahvZp2txPqH/8vUTQNMpGSY4e+A+slLlRH
 ehf9/cNj36HLehIKzY/UkkW66M/Fz1tnghtFLQbzw/DhmcOFFxe6/Dr/Cp67vHqjkX
 l0vFRK5qLQTZw==
From: netdev-bot+sinfo@kernel.org
To: Chris J Arges <carges@cloudflare.com>
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, wireguard@lists.zx2c4.com,
 netdev@vger.kernel.org, kernel-team@cloudflare.com
Subject: Re: [PATCH net v4] wireguard: drain per-peer queues with sentinels
Date: Wed, 02 Dec 2026 17:48:43 +0000
Message-ID: <179623372313.3305.15756007006935075507@kernel.org>
In-Reply-To: <20261202-fix-wg-peer-removal-v4-1-55e7d45fd250@cloudflare.com>
References: <20261202-fix-wg-peer-removal-v4-1-55e7d45fd250@cloudflare.com>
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
