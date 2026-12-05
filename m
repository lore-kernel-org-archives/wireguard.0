Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E01A5606A336
	for <zx2c4-wireguard@archiver.kernel.org>; Sat,  5 Dec 2026 12:49:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SyPFDo92
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 0a5c7934;
	Sat, 5 Dec 2026 12:49:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org
 [2600:3c04:e001:324:0:1991:8:25])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id e8abc390
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>; Sat, 5 Dec 2026 12:49:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4BF0960D46;
 Sat,  5 Dec 2026 12:48:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E08061F00936;
 Sat,  5 Dec 2026 12:48:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796474939;
 bh=w0yeMPWFkhGy4qDPScnxNcDKwvAahlltaIhdgCiroLQ=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=SyPFDo92RtfGwRa+q/q5/6N3bjH0BkRc0tHuoFEOPXeI8Hpu2k95zuwLU1q2hpT/i
 k7yVDmBM2FsvD7bzRFw9r1hQ4GCFKzFZryXR/xseIOa/l93L6MocheQFizWpmIDp7L
 87XI37QFpad3SovGsthxwW0ZMaq5hkG3SKQ1evyXF/ceTHV+pU99DFddOD4cTQ5ohc
 IMgOMuM5XtPAlv8iQSPafgOwivpxlM3dFv15EG+5LIvJfN8yM3AerWMq0pmJi2O/av
 GF7y7QLqilB5pDJyrtTumI/xqUeIlLbJgn6OZUEAI7IcFf0F9uknYq+zSogycGtOfj
 +Y+mqz09B8qpA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
 Shardul Bankar <shardul.b@mpiricsoftware.com>, Jason@zx2c4.com,
 Jakub Kicinski <kuba@kernel.org>, wireguard@lists.zx2c4.com,
 netdev@vger.kernel.org,
 Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
 Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.6.y] wireguard: device: use exit_rtnl callback instead
 of manual rtnl_lock in pre_exit
Date: Sat,  5 Dec 2026 07:48:49 -0500
Message-ID: <2026-12-04-2-daily-reply-0004@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204-wg-exitrtnl-66-v1-1-3cd293142574@certik.com>
References: <20261204-wg-exitrtnl-66-v1-1-3cd293142574@certik.com>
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> commit 60a25ef8dacb3566b1a8c4de00572a498e2a3bf9 upstream.
>
> wg_netns_pre_exit() manually acquires rtnl_lock() inside the
> pernet .pre_exit callback.

Queued for 6.6, thanks.

-- 
Thanks,
Sasha
