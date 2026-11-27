Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C817606A69C
	for <zx2c4-wireguard@archiver.kernel.org>; Fri, 27 Nov 2026 10:01:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rtw73yLI
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 92973e82;
	Fri, 27 Nov 2026 09:59:52 +0000 (UTC)
Received: from mail-ed1-x533.google.com (mail-ed1-x533.google.com
 [2a00:1450:4864:20::533])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 195f431c
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Fri, 27 Nov 2026 09:59:48 +0000 (UTC)
Received: by mail-ed1-x533.google.com with SMTP id
 4fb4d7f45d1cf-6bab10844b5so9204652a12.1
 for <wireguard@lists.zx2c4.com>; Fri, 27 Nov 2026 01:59:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795773588; x=1796378388; darn=lists.zx2c4.com;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HXRFd2cOQNGMDoVqNtgavt7+ro/SHVcuYq+oVmWUa/o=;
 b=Rtw73yLIr3ILPd19y8AR+/QtUahMgrVnyZB+zfiJ390xi4nY2T7BveUVU4xp8qUiyP
 04YBb41NrkYx0n7/OcqfOc6OnriLbcVB0WSewhxah0e5p9dbKcM5Kal4CUmsfBLKaD+K
 A7hvzpz1bMBf7Dd6WtHRoWw9FLpuvu2UGFoxmVuj7iP/X7uGrcRZi3qBpI4i+dGDs4Sp
 y8BC0T7Wu0eqZ354oo9Pvk9bcRQj478OESnBQ2w1wKEDf9gNFNmo6vvvadk3CtZHPc6g
 osq8xE9QP2wWVNKzaZMKROx58m833GASaRkr4/lMkOVlFDjgGjkMU/P412uftSvo4bG+
 3u3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795773588; x=1796378388;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=HXRFd2cOQNGMDoVqNtgavt7+ro/SHVcuYq+oVmWUa/o=;
 b=lpd6dX3vpLy8QUlOyYoIaKEzg37SMGy+kuEyy7qgvrH2Cv48+qzceerENmwbB/j1aE
 RpMlqoClpv8ixdUKNonpmRDSEhe3p3RbBG/REDdFqUdQ5iW3DTHa8rK4ERKS+u1k93qF
 J8lUwOhp0QjZ1QgE7FoCBoCsuQRUXmi4XKReNrnP79j3LMhBjhabchmBZRgEUBfNmRgx
 IEiblKgpVB42jzyy88+I3VZvCqrjubtzsrqWKn3H0FKAQjB+IYWLuVjfhj1Ky0mRgbMO
 pz5hwyr4dMkETlcp+j5CVfimZCnU7ZhNiCi+zqH1xQ7WD6vdkgDXr/iLI32UaG8zu71S
 7CDA==
X-Gm-Message-State: APuU4Z/1YXQFasHbt0LmMV2NXZ6BLieBHix+ZOtlzIFiLcNqDjWg7m2X
 hIE4tuMExT5YZ2YplCr3WJQpmXi7mmmHnMV/R4hxXlQMHpx1UiktaCyw
X-Gm-Gg: AZFdTZcOVfBNqvSSUFeuJMOx/QLE2QGGyXLeACCZkJMgAXlpXDPS/B7eDT8DYL17gQj
 gnmhV02DLER2d7RryfTcmJjUVN2kK6uN7mbP6UiPqUbN+NpObP3IBIpZ6BwX+7tPNzcM3MwNAiA
 AQTOgJbdjjvuUSAsaugtTDrC0HpdvPDESXKeVVLIFfM1w7R7/fkss/8MCuRGS9CBUXEY43W4AH2
 l+WbSK63uToTweFmJT3nDDW0LuN+15wRmiAnjkTq0j6oY6DmUXVdAeeSKZ+Sh+iXHX4lOm99VyB
 8cg+mQMHpVLNz9+wcx7aOSqhmNwkD6dyQun6VKbu3s0iUGVuJQhnn2oeHEjOxw6f84/KIU795G7
 hMEp7DO3b+kQzP5RIxxAmMkISqyG7RMvzrF9/9PDWUF59KYVExS1TzMISZmtatIxhP8etuwoPdn
 10P43FSGdYgn5pU4wHoYzDWH8JYUdWHAIiDQnzsCPfJVhgkiIDfkGM61SsJWZRUPMhsSDUv72py
 Eoks89CtRpKcHFO3xBjDfgFw8Qvn5fP9dDhi/sH5zdVLOCPLoxdZcCBaNQjXxV2QJNylM7/Itev
 VnVG/sHbo/2EHFFS+Vn2Wjr2clWb0WLWoKSKyuiYMK5oUg0Q3OInoTScZ6cfTUEfujG0Vg==
X-Received: by 2002:a17:907:968a:b0:c42:bc58:f21 with SMTP id
 a640c23a62f3a-c51d5adb93emr163106666b.15.1795773587905; 
 Fri, 27 Nov 2026 01:59:47 -0800 (PST)
Received: from Air-pasichndev ([188.163.8.107])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513ae8ce16sm841249266b.37.2026.11.27.01.59.47
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 27 Nov 2026 01:59:47 -0800 (PST)
From: Andrii Pasichnyk <apasichnik9@gmail.com>
To: "Jason A . Donenfeld" <Jason@zx2c4.com>
Cc: wireguard@lists.zx2c4.com, netdev@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Shuah Khan <shuah@kernel.org>,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 2/2] wireguard: selftests: remove a peer under load
Date: Fri, 27 Nov 2026 11:59:44 +0200
Message-ID: <20261127095944.17844-2-apasichnik9@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179577288974.3135.10854019193613008297@kernel.org>
References: <20261126094722.73025-3-apasichnik9@gmail.com>
 <179577288974.3135.10854019193613008297@kernel.org>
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sashiko AI review wrote:
> [Severity: Medium]
> Does 1 MiB leave enough headroom for what the new loop can log?

In the runs I made it stayed well below that: about 217 lines per
removal on average over 200 removals, and 340-400 KB for the busiest ten
in a row. But the worst case is what you computed, so v3 raises
CONFIG_LOG_BUF_SHIFT to 21.

> Would setting a non-zero message_cost while the loop runs avoid relying
> on such a thin margin?

No: the "Keypair N created/destroyed" lines are rate limited by the same
setting, and the object check at the end needs all of them.

> [Severity: Low]
> Could the commit message give the detection rate with the default
> NR_CPUS? Or it could say that NR_CPUS=1 is needed to reproduce the
> regression reliably.

I only have single unpatched runs there: one with 2 CPUs failed, one
with 4 CPUs passed. v3 says that NR_CPUS=1 is the configuration that
checks for this.

> [Severity: Low]
> Does anything confirm that the peer is actually under load when it is
> removed?

Not in the script. In the runs above every iteration had an accepted
iperf3 connection before the removal (10 of 10 and 200 of 200), on KVM;
I have not run it under TCG. I kept the loop minimal as Jason asked, and
can add a transfer check if that is preferred.

Thanks,
Andrii
