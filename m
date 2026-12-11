Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C53E8606A32F
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 10:30:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=permerror header.d=gmail.com header.i=@gmail.com header.a=rsa-sha1 header.s=20260707 header.b=fMOGU5D2
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id b2cf9dbf;
	Sat, 19 Dec 2026 09:04:43 +0000 (UTC)
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [2a00:1450:4864:20::32c])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 3c621064
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Fri, 11 Dec 2026 20:53:55 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bb6adaf0f1so10859155e9.0
 for <wireguard@lists.zx2c4.com>; Fri, 11 Dec 2026 12:53:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797022435; x=1797627235; darn=lists.zx2c4.com;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=NA4cRj//pxR6yoqJyWFV5+nExrQ7xp+shoJFHMV7AM0=;
 b=fMOGU5D2aRalQRlChibZUft1VU1yYaTpxIDZKLMPkXmo/1MOlqZ3dfl+QRO0kOkQI4
 7DZpPzEERzNFyvlYJZLmuRHPkO7nhnJcHk2M2Z2VTNRjv1CJwnN3fp8svRxmS8uvJVnu
 ZlW+q4jsLRxMprOiCLFQsFH5VOWVRy1StBh7o0lJhMXpdxkMa92pIUTnDukJNFI7uVlX
 gX3j6dh3uWokmA8jngZAv1xc5nhQbJUqPAB0Tvboc4IxCKSJwwfidS2VxWH8bQ0WBjJw
 ucmDJcFoN0+npXdd5mrqLFl60WjfSPqcShJEZoeR19iW2PoMYR2YcPifV/6VTiTnzzu+
 AtSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797022435; x=1797627235;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NA4cRj//pxR6yoqJyWFV5+nExrQ7xp+shoJFHMV7AM0=;
 b=TYpr/Fdvw5CyyS0D/uUc+NB9iLkCbVQXt3y1AiLxThAeft6ek/LVxv1b0vp9tOXWOR
 DOJXqdDvWjNu/hN0mHl17Q1kT+gHsJphITfc9yvNzU+3cWKvzG7qaKl0c6sYiI6SEFQy
 DsdUKN2seuA3W7kqV1jHkHNno76HL2wOehMNimbIpUat0iFk3mm4ib/jhwBjUA5LGah3
 wwMdQpUR9dOySDCTpUA9nVxPT4qeyCgFcZpc6AVbEaPdRMej2IViCAxnF7LmXBAXl5J4
 i8mu0esMVEdSRkCNFBpEos4813EzTsdJzHqxDhzMVhrl6jHHwNjjoBIO2W77iXp16BZx
 KWvQ==
X-Gm-Message-State: APuU4Z/my9GD+UnPAEdbUJkJ8qOEszYzndOaVGmef6QAz9mXvE3qDk56
 N+HiY1fr55r6QKi76Ub5IaAzuGrJcxUB5PJnxIvlDQsUwEakqQqRhTIl3+qEJD4b
X-Gm-Gg: AZFdTZe19maGL2hqRflF5j7YftZSgq7EVa88mehZgHdMQDtFJhbEUY8DNwbB76+K3AF
 yXSv1ddRbOGlEd4cwYM4mtm+ThaLgzjGHkhEeHb0MqA3a90IGJhumKqJi+hx4t3deBrbE0HvKsi
 wqyi5Hq8wKmbECi9T9TvDXukxgE3RHZ8I/Bp2n/97I4ktH5lCK3GyM3bTxV3EIHOAm56aoz8JW6
 KjNN+5k8YJ9FgWUNjvoz/6KriaY9DLM7+xA4etrETk35SDg+4dbeqME1z3TdCbbcAEiWh8JrMkr
 kmajWiZvN7TOOVzeWRXP0bqcVwgZG05GJutOZCAo8F9mdWthvBnmNl5eTgA2tEAsttbPcMsJpDr
 204F7wbx1Q4K4xWvkcs/kM7Fez861HEIypc8FZafKth56aUKTMdeFr9nQsIbHDNduFrwUcrn+IS
 PExNw4lgJVo+w+pwhCk9FiCIit9/FIjUu+ta324B+Gy7ZPNQ+VIBjPiWa/3MUrIlC6xDmeJls/X
 tlLemXsbZTHDkG0M86DZQw3is2A3cG5q0wjLrsz11iOL3EOqnuKdYRspUgNEQR5QhpYMj3ObysG
 EMKip6hKnufHxLwY4BkjJ2p2q5vG9+qdbNhdDSeCQiY1HmXvMLA7Qw9jwCewjkVEcncsLtBs2Tt
 0C+hvrpO0Zp/FPA==
X-Received: by 2002:a05:600c:6995:b0:4bb:5345:606b with SMTP id
 5b1f17b1804b1-4bc27a408f2mr84245695e9.31.1797022434436; 
 Fri, 11 Dec 2026 12:53:54 -0800 (PST)
Received: from localhost.localdomain ([2a0c:5a80:c30b:be01:202f:cfcd:77b:ec6c])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc27beed39sm105487125e9.1.2026.12.11.12.53.52
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 11 Dec 2026 12:53:53 -0800 (PST)
From: Yoandy Isse <yoandysse@gmail.com>
To: wireguard@lists.zx2c4.com
Cc: razvan.cremenescu@gmail.com
Subject: [PATCH wireguard-apple v2 0/7] macOS: build fix,
 resizable tunnels list, localization fixes, language menu and lint cleanups
Date: Fri, 11 Dec 2026 21:53:44 +0100
Message-ID: <20261211205351.37143-1-yoandysse@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This is v2 of the series I sent on 13 November. v1 and the v2 of 2/7
never showed up in the list archive, so I think they are still in the
moderation queue. I'm resending the whole series as v2 in one piece,
so it is easier to review. Sorry for any duplicates.

Changes since v1:
- 2/7: use our own UserDefaults flag to decide whether to set the
  initial divider position, instead of reading the undocumented key
  AppKit uses for autosaveName (suggested by Razvan Cremenescu, who
  also reviewed 3/7, 6/7 and 7/7).
- The other patches are unchanged.

The patches are small, independent fixes for the macOS app, on top of
master (2fec12a):

- 1/7 is Razvan's build fix from his multiple-tunnels series [1].
  Master doesn't build with recent Xcode (tested with 27.2) without
  it. It can be dropped if his series is applied first.
- 2/7 makes the tunnels list resizable, so long tunnel names can be
  read in full.
- 3/7 falls back to English for keys a localization lacks, instead of
  showing raw keys such as "macFieldKey (Interfaz)"; 4/7 completes the
  Spanish translation.
- 5/7 adds a Language menu, so the app's language can be changed
  without going through System Settings.
- 6/7 and 7/7 fix the remaining SwiftLint warnings.

Tested on macOS 27.2.1 (Apple Silicon) with Xcode 27.2 and Go 1.27.4.

Thanks,
Yoandy

[1] https://github.com/WireGuard/wireguard-apple/pull/63

Razvan Cremenescu (1):
  WireGuardKitC: include sys/types.h for BSD type definitions

Yoandy Isse (6):
  macOS: make the tunnels list resizable
  App: fall back to English for missing translations
  App: es: complete and fix the Spanish translation
  macOS: add a language menu
  App: fix SwiftLint warnings
  macOS: make removeButton lazy so its target is the view controller

 .swiftlint.yml                                |   3 +-
 .../Base.lproj/Localizable.strings            |  10 ++
 Sources/WireGuardApp/LocalizationHelper.swift |  26 +++-
 Sources/WireGuardApp/UI/macOS/MainMenu.swift  | 119 +++++++++++++++---
 .../ManageTunnelsRootViewController.swift     |  48 +++++--
 .../TunnelsListTableViewController.swift      |   5 +-
 .../WireGuardApp/es.lproj/Localizable.strings | 112 +++++++++++------
 Sources/WireGuardKitC/WireGuardKitC.h         |   2 +
 8 files changed, 259 insertions(+), 66 deletions(-)

-- 
2.54.0 (Apple Git-157)

