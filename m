Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE47606A32F
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 10:43:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=permerror header.d=gmail.com header.i=@gmail.com header.a=rsa-sha1 header.s=20260707 header.b=IBPemgdE
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id b55aa663;
	Sat, 19 Dec 2026 09:04:45 +0000 (UTC)
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com
 [2a00:1450:4864:20::330])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 3dc7815f
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Fri, 11 Dec 2026 20:53:56 +0000 (UTC)
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so13762985e9.1
 for <wireguard@lists.zx2c4.com>; Fri, 11 Dec 2026 12:53:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797022436; x=1797627236; darn=lists.zx2c4.com;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7MvIzAqstRta6MvTn8F8IAMqTnMcvPkrD8d9ilix4LI=;
 b=IBPemgdEibgRYkHnJcCCmNePUUgf5syVit1pq114HtIBZuoqa5kEU/JkuIPSme4v6Q
 uLqrOJCZ29LrAu4YLQctmpLZS0i3Qk/c1o+QSTDe7zqvwGM+1yUgJlOJ+KkEQuuITyMM
 rNNscS8M0f5tnJwM42Z32jIlG09ZI2lOhQKl9qhfqz/RiQbmUOM7TVp8SAOZvtQ+OZw4
 3t8C7vxpjmePsABmqmTynJJvtScDYVJ36X7g0aPNTg3zh+iPrgP14oP5ODfynWyps/lN
 Qj8PyG2orV7vi1I7rQg+hdjamGmBVrNFLS1ouPQ37sAe7A2fLZau+NIvV+AzmwCecBwR
 VDkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797022436; x=1797627236;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7MvIzAqstRta6MvTn8F8IAMqTnMcvPkrD8d9ilix4LI=;
 b=1j1hCu0XWLm16f33Qen6xvQssUJv5tAPD7GnZS5fNODj8z00QMazj+ZonXJlsuKNaR
 JsdAyotcrJPh/SJAZjLm3pqW5lc/GUwVCOT4wQlYxxcqvd9oB/dOGCZZ/dJw8GenoniZ
 iaNZuhS5WBRtp1AnEbDJQCdg4tU7HAU/I09rBK0dJizlSGk2XZ4WBdXzAGp5Lbem42GN
 xzLbpEXItuUMLkEoa2xycJyb20agnklsQVHUw87f3FdOqCx90LLNz8rDD4PxgDb3/LmK
 ymoE+bRqbN2kBodWOZnuF9zK6aNLBw1QztaeTN6QZZsr12V0QniWph8wyBrk4cj5juAT
 5y0g==
X-Gm-Message-State: APuU4Z8d6cZeMdgn/i7DDoGmnEhlTbtDombRnYT+mfWmYzIY3c6VRA1y
 2DI5ov3GAGh3/7v8Az1pHVCYHQY8ntifBwGg0TMiGnF9SJSxxdEhtGKkgRT/cjJF
X-Gm-Gg: AZFdTZcPuw5uoPbIEvfBIDMHZSi/YY1VazHopNQ9GxsMKpkJMBEINlMYvrUzqjNwz8d
 p8cGEDaY72X0eIt7pyIbu8mKm5s+TmgZmcagKEZY7tQXqw5776JBFeVbJf0jpznoPE45m+iCljI
 whCEivxPwvkXy1VDXTQe4TY2ImmSPTAkRdH9Xt0Cost+0uwZCFJI44x93p5aAd4h6bC6beTZ5R0
 /FjX8pB6AYam2fr7aefMIPX1mBGBZmlae3JymO/mlfMWRVq+wgf4b1WDtYUu8j95xQbDME+MnEL
 g/G0ajS8c2YpViwZCR0yOp3/nXZL1G96IWAhVAuTstbTJ/jsft/EOnsktHiLvJ0Nk3AUgmJJwTG
 Zagm7hjNP572uf+Rsu/eIBTCVKkBxJLDzwIqc++PHEJJ1zcGMFt/JvniwewqIfUhWKYH2lN9UaQ
 VsbeLPFRKj6GxGHuqxWzJr4TdLgFNkIMz4rvOvkXjQ2tY5nyDPJuHFTedL8KgiFLXt9GGZPJHFg
 LDcRevI5j0xjByx4fMe7TQiMSKSOKZbxGt8tmov0Lg/rkU5/RiWMy5gsWetHHJsIwO+gXXHlYLF
 4m4yOhxOzgwTpzt5gbHXvrcL5z4MviugZBJDSK1PZwrsMigCxPt1ZtedpaP5N0ZM5p6rAjMARpQ
 rS3VHi6uaR9rTWw==
X-Received: by 2002:a05:600c:64c7:b0:4bb:ddc1:b729 with SMTP id
 5b1f17b1804b1-4bc27a20e7cmr74512595e9.16.1797022436003; 
 Fri, 11 Dec 2026 12:53:56 -0800 (PST)
Received: from localhost.localdomain ([2a0c:5a80:c30b:be01:202f:cfcd:77b:ec6c])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc27beed39sm105487125e9.1.2026.12.11.12.53.54
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 11 Dec 2026 12:53:54 -0800 (PST)
From: Yoandy Isse <yoandysse@gmail.com>
To: wireguard@lists.zx2c4.com
Cc: razvan.cremenescu@gmail.com
Subject: [PATCH wireguard-apple v2 1/7] WireGuardKitC: include sys/types.h for
 BSD type definitions
Date: Fri, 11 Dec 2026 21:53:45 +0100
Message-ID: <20261211205351.37143-2-yoandysse@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211205351.37143-1-yoandysse@gmail.com>
References: <20261211205351.37143-1-yoandysse@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 19 Dec 2026 09:04:38 +0000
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Razvan Cremenescu <razvan.cremenescu@gmail.com>

The ctl_info and sockaddr_ctl definitions use u_char, u_int16_t and
u_int32_t without including <sys/types.h>. Newer clang versions with
strict module verification (Xcode 16 and later) refuse to build the
module because these declarations must be imported before use.

Signed-off-by: Razvan Cremenescu <razvan.cremenescu@gmail.com>
Signed-off-by: Yoandy Isse <yoandysse@gmail.com>
---
 Sources/WireGuardKitC/WireGuardKitC.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Sources/WireGuardKitC/WireGuardKitC.h b/Sources/WireGuardKitC/WireGuardKitC.h
index 54e4783..84c53f7 100644
--- a/Sources/WireGuardKitC/WireGuardKitC.h
+++ b/Sources/WireGuardKitC/WireGuardKitC.h
@@ -1,6 +1,8 @@
 // SPDX-License-Identifier: MIT
 // Copyright © 2018-2023 WireGuard LLC. All Rights Reserved.
 
+#include <sys/types.h>
+
 #include "key.h"
 #include "x25519.h"
 
-- 
2.54.0 (Apple Git-157)

