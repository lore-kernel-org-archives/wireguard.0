Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28556606A68C
	for <zx2c4-wireguard@archiver.kernel.org>; Fri, 27 Nov 2026 10:22:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aw24/vTF
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id e9157519;
	Fri, 27 Nov 2026 10:22:55 +0000 (UTC)
Received: from mail-ej1-x631.google.com (mail-ej1-x631.google.com
 [2a00:1450:4864:20::631])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 40ec2463
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Fri, 27 Nov 2026 10:22:50 +0000 (UTC)
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-c4d28f75d62so1289686066b.0
 for <wireguard@lists.zx2c4.com>; Fri, 27 Nov 2026 02:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795774970; x=1796379770; darn=lists.zx2c4.com;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BWTtel0JluNyW7ejmhmowgW5rxsZC1lv5NPPBs2x8Xs=;
 b=aw24/vTFJJ1KVTWNfV4gBBqotK9P2MoAquXxgwKK7KGy0pl1XCl5D84g//Cszpa+V/
 qNJ6ljFfdI4RjGaSA5KGlacwnneFvXreB9blPgdgzHneQEj484fBUc2+NXSznb3ySUSR
 5NosDIeau1xb4iaOGOmaz8vWsGGL508jH0aXTTm7/zej4MirqPYN/VJX4+sLLye9J7ga
 9jdMgp0sPQyIyQ/Y7e1CbS5DDftVAZC3VfxrCOSpufhqN0T62Bii7aL/0l4MISyjxFa8
 lZ0Y6t+LazMf/ZzA8mlf4+hGW8H7HvYctYb6Oi1mmBo/g6P4wlBjXlyYLKZ8GaM/o20b
 0KeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795774970; x=1796379770;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=BWTtel0JluNyW7ejmhmowgW5rxsZC1lv5NPPBs2x8Xs=;
 b=IT6E+9XLSFepwsJjjkcI6SqgGE44BX31k5e/pLf/aZSeZg8uG0y9fZJg4h9xApYjg/
 83MV20lQNxzkOasc2Lc3glRMcDw2yjEBvQH2RCOz8EHd2dZqdm+e8UcfFt1bMeNhzhNJ
 1OnL6HnTVZOXINZtNR9bLPx/kB+CaiEwE2HCt/UfiY9/afQdq7KDSO2zdAZhHIvXZkZt
 yCz7/Msc/bRBDDdPrQ4554zbDFljhw66VEdkw/nVWYvm9vEEsxVHOOisvZIazPYrm+nR
 uV4HLgc2qr1kiHc0ZBCxQpW0eQUB1b8oDw44PYTP1VCPo3NDZffRIXf64a0BzJwnOAXY
 YeqQ==
X-Gm-Message-State: APuU4Z84QF8QjwgdfhQvMX3hlPgUQ19dlmZ+p0jKZLskfvzSPXc0uvBn
 mUBEKhI7Z1PEeV1SNZgSCC6GrLzIABteFG2fazeh04WO9jU8lwnb/Xct
X-Gm-Gg: AZFdTZeR+xERb8FGDeG5PAyFuo4JFVXWcCPiQe9ASGtQVLNxx5+T69WHkU3lUZ7C0le
 3J6A0TviavJRujQwbbGzTmBE1RdFGxu7TTi/q3p1HSqYGwz4aYgvF2/MlaYHFKRa0tJGrcDeA/i
 4BHoGDWnzyIrWBGQ4Bf0NEQUv0wlo4dAYR3+vqwn63yQJR3zGeHbuZohk+acfMSzY/+Bdbki866
 h6MD5N7JQ35ROQnQvoLgVl2lIY02M+q2bFE2G5ym9ylqcx6HJwoGRULjZQUI3xqbZgLWqCQLGvv
 yESGyEtnaTiziOpTzxSJXv5Yzn1m1dKynOXYMcYOZR2GUDUfBJdXXhrSUSlpZnAurR6ssWckWZP
 V9X6/wQVaCGilApDf0Psx7jlC3lY7FbzP5u5HzZ2SmefjZNbYkwJ/ILhgl9zkXjCqmgux7ZhVZX
 dUQE6rR4xZu61SkfgupokcF1RmjsGmxpJGN14ko1yIXRNAua1CZABR5Ri1gb+2Dih6HmklepufI
 xzh/CripwjkFi0KFX7U2mAdkz70p7OiFohajGDpjhTDwfSrxiPbCEHyt042Q9E6OOFXT6haThvR
 PdS/Yn2SNB8GqgFW6QzDWSdZgZhGLsEV3nVt8cZVqIA3ViJc5w==
X-Received: by 2002:a17:907:3d0c:b0:c31:c767:adfb with SMTP id
 a640c23a62f3a-c513a274fc2mr1819372866b.0.1795774969713; 
 Fri, 27 Nov 2026 02:22:49 -0800 (PST)
Received: from Air-pasichndev ([188.163.8.107])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513acfeda1sm895871166b.6.2026.11.27.02.22.48
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 27 Nov 2026 02:22:49 -0800 (PST)
From: Andrii Pasichnyk <apasichnik9@gmail.com>
To: "Jason A . Donenfeld" <Jason@zx2c4.com>
Cc: wireguard@lists.zx2c4.com, netdev@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Shuah Khan <shuah@kernel.org>,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 0/2] wireguard: free queued packets on peer removal,
 and test it
Date: Fri, 27 Nov 2026 12:22:48 +0200
Message-ID: <20261127102248.49457-1-apasichnik9@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179568676064.3294.9567118397760540141@kernel.org>
References: <20261126094722.73025-1-apasichnik9@gmail.com>
 <179568676064.3294.9567118397760540141@kernel.org>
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

netdev-bot+sinfo@kernel.org wrote:
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

The leak was hit on a single-CPU MIPS router (Realtek RTL8196E) in
everyday use as a WireGuard gateway, and then reproduced with the
WireGuard selftest VM. v3 says so in the commit message of patch 1.

Thanks,
Andrii
