Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2571D606A32F
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 09:49:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=permerror header.d=gmail.com header.i=@gmail.com header.a=rsa-sha1 header.s=20260707 header.b=yh+mIiYC
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 48d2f3d4;
	Sat, 19 Dec 2026 08:59:41 +0000 (UTC)
Received: from mail-pj1-x102a.google.com (mail-pj1-x102a.google.com
 [2607:f8b0:4864:20::102a])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id eac40a45
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Sat, 21 Nov 2026 01:17:24 +0000 (UTC)
Received: by mail-pj1-x102a.google.com with SMTP id
 98e67ed59e1d1-3b3d4d3bba3so858362a91.3
 for <wireguard@lists.zx2c4.com>; Fri, 20 Nov 2026 17:17:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795223842; cv=none;
 d=google.com; s=arc-20260327;
 b=OLSn5sGvy2S5FXtLh3F1/ZnYWDeKbCewDnXUcExN0DQstBYQBmXr5CWbKeexkMbEaP
 YgAyrt9WOea+BCZGgLw3bCFFBaIPNfc4cMJT99GbklHhuMSswjqnl4DLOLCy59Wgue0b
 9YZyYIPUvIJJL9bPGOu8tJ8C/BIwBbRDNc0L7YJdNa0QgZqUu2DmPGePyvxzYdHEMdpm
 e5Sp9EbrgaZoca8C3E5dphX6iHE2gkvosOQ7A6O4TecTKVm+4ND+qhXP8v/4KP0v/NJF
 M0d/rTP+2EphhLR+xO95aalYcW7lUkkEpVOFGXrghOrgw78tIqcVZX2R4xRjPwzBZYsD
 Uebg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=++6Vbp3/r7FlsMaWuNOmb6Oz5dZpwHSr5u8YGDXBIuY=;
 fh=LNCaAhJg8AEPdIGWalQTI9vpfa+M7Zb8zJV2OiRwhbk=;
 b=oGrMYRLBqJxebJwPxpM6izwqx3IVdAFuurM1vWreYbzNMUPc+bX0Z/0cV4kRitc9jl
 o9sLka8pgqL27e1b4Q8zJKOIF1xYeOUAL3VQ6ETgy5YK3x+862xi1CSGk8C3dzDpnHce
 PiB0cgswNl1Mw8cAXnznDcmcxrXEhh4KDH4iAHqoDmiyIGZs3sfde2j4hVUEBMGeHv1O
 dBuJ85Um4RYinQchhv4VxTHmuEBMD9uQjFM1PjYhF4CXp092OirrxbbQHTU6Gl1cdQxH
 3W9wi+A6CZSJ3edErfGI+eZs1C10+noxjtIgMd8HMzOvJXAET6b5czUVMijEYIE5EmE1
 R7iw==; darn=lists.zx2c4.com
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795223842; x=1795828642; darn=lists.zx2c4.com;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=++6Vbp3/r7FlsMaWuNOmb6Oz5dZpwHSr5u8YGDXBIuY=;
 b=yh+mIiYCrvb6VBS3X9EthqNyJHOk4hEbfNeK+6SNZ4+PUEU/cFAcjzl0mgpXwEU6PB
 6RUWIqvXIHVW8KixZ4384R7HNur6WxlMA4GjW7OaLzgaXrZaHVpo2zXCLSDcWUdjuGdl
 b+VsV+msnSYpz/KFmUwRITJNxDuuCMMctR2DMPuYCrZZHbfL6oCyAJd8D+JeMZNBEYiF
 mYoEc7p4kb9/qCEdlYNgNtCRpKnUlIiLyDWjLgqNYxJFq/R44VtM7qTpigEa2mouD5aX
 3GI2uX6dqhri5aTAyohTjY7O2QgW78j3W2IZ1LAMlzy2HcdxoERIEt+OgVyh8gTezsH0
 q9+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795223842; x=1795828642;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=++6Vbp3/r7FlsMaWuNOmb6Oz5dZpwHSr5u8YGDXBIuY=;
 b=VNCACXDq9acZYWbf3STPNMtLpQ3iBJXW+JeosvJht6lye2Rm4TbYbqblafFFkpyGtr
 MbegnDQBX2x0plHdFloJhhYsTT7cytCuHs13D6YJt+qVQIX7sEup3Uds0DmQxQv0Fo2C
 PBVdmpPSMqRPkpHMKuWo69EnORbaQEn0WV3fnZn7gwtd56Ky+nDpx2EFD3v7aszZ57c8
 0V/M98gPuNzB1qORZjz/ZHoUFqUT7CBdRhTn1w4PBaH5gFJSj2UnvlKRz1DYfuD5bG0Z
 KbtNsr4WT7JrRazg2/p8NzcmZCv5lgLsaezg1Yc+bcUF0i+2mHmnSNCiTwy2dWgyHRQw
 xA+Q==
X-Gm-Message-State: APuU4Z8F5HwDH0Y+E8VSLv4/8GZ+ezvvkzTnbRG6BG5RRmmWuuHufecn
 PqKqx8SzK3aJZpztjOdVYfO5y/DqRiQfSwyczFIBLs7dlwXKYQhIch8WrGozNHZrOgQEbYfhTdL
 CDPRLJPk9ibFN/zuWMuPSuOQSD4ysSvQZYFUa
X-Gm-Gg: AZFdTZcva7PnpxiF6bIKC6cPeLKUt5WO27K0uhxDRh4ki5xnLFSkb0668yWURRuNLMq
 sOPGUez+vfR+TNrroYJOX77F15+hHziX8zStmhk3N0069wnIFbQShtDkqMtSXVjjAq16IAUvHxX
 lGwLQ91thnKCHgs3WL8RznvhevM0OoUZfnBkA4ryDncNYziBaOowBZDTD1QhwXG7ZJzu83YA6Cx
 wGqe3K56cFzkLXXz6WEhKXNnUvMzSrM1XVf5yMCnkBP/H3bEVqGNG5bmjC8STS8Ot2+61Hk0xbF
 ujEXZIUwvWOdE/KCaK3LH4AMwyi/GypxNdbTbnqXZH5dtg4W+lS/gQsyMVM1P72t55CRr6iw02E
 bOfGXyVsBlY4URF0StO1MQuz93FW9FZ12Dy4baDP1qljHdjtGwefFWTPRWVJ7jnPoDkU5Fh5/vh
 5Y53FjBvii4QSXaHYnjAbM0f0Y1IGMCIKNiRKN2KU6QuxPEQku8fCEWgr2WWsKL1vYC6XgtPi1f
 YRc36f6BuDqDg==
X-Received: by 2002:a17:90b:3d4d:b0:3b3:b636:763c with SMTP id
 98e67ed59e1d1-3b41c8fe33bmr4659514a91.22.1795223842344; Fri, 20 Nov 2026
 17:17:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Angelo Florentino <angelodarosaflorentino@gmail.com>
Date: Sat, 21 Nov 2026 01:17:10 +0000
X-Gm-Features: AclHuK-xNf7PT3eXBscWechG3AfqFRyBjhw_zalcqxov9vQYKOZwqgSsnIWUb1E
Message-ID: <CAN4PPQ2Z=EMXzXpVZok7=uz+q=aNUsN2vJK93F5thidkjgXJgw@mail.gmail.com>
Subject: Responder dropping previous keypair: ~1 RTT packet loss in a rekey
 race
To: wireguard@lists.zx2c4.com
Cc: Jason@zx2c4.com
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Sat, 19 Dec 2026 08:59:25 +0000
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
X-Spam-Status: No, score=-0.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Linux (Ubuntu 6.8.0-138) and in wireguard-go, I can reproduce a rekey
sequence in which data packets encrypted with the sender's *current*
keypair reach the receiver and are dropped there. The same logic is in
current mainline. I would like to ask whether the responder branch of
add_new_keypair() in drivers/net/wireguard/noise.c is meant to behave
this way:

    /* If we're the responder, it means we can't use the new keypair
     * until we receive confirmation via the first data packet, so
     * we get rid of the existing previous one, the possibly
     * existing next one, and slide in the new next one.
     */

Sequence (A and B have both been sending with session S0):

1. B initiates S1 (here, from B's new_handshake timer). A, as
   responder, puts S1 in next. B, as initiator, now has prev=S0,
   cur=S1.
2. Nothing B sends on S1 reaches A, so A never confirms S1. A keeps
   sending with S0, and B still accepts it because S0 is B's previous.
3. A initiates S2 (here, from A's new_handshake timer). B is the
   responder, so it puts S2 in next and drops previous (S0) right away.
4. Until A receives B's response and switches to S2, everything A
   sends is still encrypted with S0, and B now drops it.

The loss lasts about one round trip, from B consuming the initiation
until A consumes the response.

Reproduction: network namespaces, netem delay on a veth pair, and a
small UDP relay between A and B. The relay first drops A's transport
packets for ~15 s, so that B's new_handshake timer fires and B
initiates S1. It then drops B's transport packets on S1, so that A
never sees a confirmation and, hearing nothing from B, initiates S2
from its own new_handshake timer ~15 s later. Handshake messages are
never dropped or injected. After the first phase, every A->B packet is
forwarded. A sends one numbered packet every 20 ms, and the table
counts packets that were forwarded to B but never came out of B's
tunnel:

    B                       delay    lost
    Linux 6.8 (4 runs)      150 ms   14-15   (~0.3 s)
    Linux 6.8 (2 runs)      300 ms   29-30   (~0.6 s)
    wireguard-go b3bc704    150 ms   15
    GotaTun 0.10.3          150 ms   0
    NepTUN 0.6.0 (52b550c)  150 ms   0
    boringtun 0.7.1         150 ms   0

(delay is one-way; A is always the Linux kernel. The boringtun-derived
implementations keep several sessions instead of three slots, and lose
nothing here.)

So the window needs one-way loss of everything B sends on S1 for long
enough that A initiates S2. That is probably rare, which is why I am
asking rather than reporting a bug:

- Is dropping previous on the responder intentional? As far as I can
  tell, today every path leaves at most two live keypairs per peer,
  and keeping previous until next is confirmed would allow three. Is
  that the reason (key erasure, memory), and is ~1 RTT of loss in this
  case an accepted trade-off?
- If not, would keeping previous until next is confirmed be
  acceptable?

I can share the reproduction scripts.

Thanks,
Angelo
