Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A4E606A336
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 11:32:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=permerror header.d=gmail.com header.i=@gmail.com header.a=rsa-sha1 header.s=20260707 header.b=H+q1F53K
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 3330115a;
	Sat, 19 Dec 2026 09:11:03 +0000 (UTC)
Received: from mail-yx1-xb12a.google.com (mail-yx1-xb12a.google.com
 [2607:f8b0:4864:20::b12a])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id ac2ac7ba
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Thu, 29 Oct 2026 18:33:47 +0000 (UTC)
Received: by mail-yx1-xb12a.google.com with SMTP id
 956f58d0204a3-679a2297c55so2864580d50.1
 for <wireguard@lists.zx2c4.com>; Thu, 29 Oct 2026 11:33:47 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1793298826; cv=none;
 d=google.com; s=arc-20260327;
 b=NxAaN+UhN1ml6zjXuj2M3c83LCaEo1M9koztZ7NT3IeYzxgXJVwZMroHsYlMxfCQG3
 sPIR4oKn2uaX4Unvtat4D44Tun2zZNKCXmE3U9vMrMyXVIri4IMaY5MVKE0WfxCJ5MKE
 eJKlNuMMIp2lm4B1z8Ig9B8EKOo9L3raqLJU20EkAoZBb9nAAGjBwWOpteIq9ytlIGgl
 XdHuEXF4am3AnxsvmgKXHfG+IbB9GOSwWASCUxqBQIp3KRkd4ZFqKoCi53OtK38XCo5m
 oUBYysy1jY/hnz0QeXnLD6/Ulpy8Z99KnmM76JXVp0r6FYwYdAo4KrJXRWhIMyBhObYs
 /eVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=uh0sJSFrijPjM4KFW0NOneB8zrKY/GiqFRF/Bgvr/YY=;
 fh=1CsOgAxkj0tSFTO0bRovl0wQS24+EZdEApJbdc/Xo54=;
 b=fcG3siH/My5diuLObQ8zTt2mDKMnxkePfsmDyPrPML2J2NQ+fYpXhwH2jRsjKH26Yc
 agCHLjkb35016Hi6fuldQZgKZ+z+xbP2MlEtLzq+h1Nvwmn3K1pa5wI9x8DxXT0QAhm3
 o1R3K3mmjxxKz/AyU1phR+lPqxenfWM2JuSq3e15Wn2WgUREkw3UhSQ4Ln6OQyYzZWIN
 4W4Ux89RyVK1MTmFbNRg5bycgzL3lGlfzsWnoecjgOiPmdqxHblBcr2ETh8GMSBTgNQq
 uSc8wU6u0VW1c1OR27Ata2KMh8d0q3zJ8rFpJ8WSHgn/PhvZlslvCBuuTWq849yQTJbD
 5HKA==; darn=lists.zx2c4.com
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1793298826; x=1793903626; darn=lists.zx2c4.com;
 h=content-type:to:subject:message-id:date:from:mime-version:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=uh0sJSFrijPjM4KFW0NOneB8zrKY/GiqFRF/Bgvr/YY=;
 b=H+q1F53K5WqMGS3ZsACctEEC+9F3pESN/w6lMyWx/BsIO6TIfI/MERzUxgOf/gH6fD
 4qqL3YOoqY6yueGjIcWWWh40UnYtEvK4xRtajbKNHh795/HzlyqLXU1odryJKOlERYUO
 EI9Jqh54hksu2jcPJTwRTdVcw3keFLtSs17vqApYGuYIc9CZw1Pjx1jPcFqo1oKk0l/O
 TXvHATTXA3rZ4swWoT+yNbl/ZuXjcZeA/NiZrf8wFMiuQTE29iEL6TRZhYEclyS1Y+BO
 8ZGNKBG5ZxT8lxKTQGVGDpiDxGuNGmDuy6oVG1R2bj7Ti4w0w/QXsuIsZAyA72n4avu8
 A0UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1793298826; x=1793903626;
 h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=uh0sJSFrijPjM4KFW0NOneB8zrKY/GiqFRF/Bgvr/YY=;
 b=YWJ8sGDdu2QiyjzFGGkV5FqDM0/dHHyhLK27Zoe0qQzxyY+GG4vNdQi2EV2TzMSfGF
 rinn+OYU7ayHtE7z83+ZPOEwT0OY9XRndtElKWkGHSU05uhR7BYPoN0oDlGbr8Zm6FPV
 uyIBMkHWFp7N8qPZYBc+GDZ8dgq4R/2OS7nytAyXSPh+9KGN009LNDevq4xb5Irfm0eE
 9P549jgcMS9x2thkud1U5YPew3iBau6b2eAS6aeTwzhteZvT5ucoDP9SFdPC9NKvvcJF
 XC/ij3xCXjnJi1UxNMqbgSMkqr3rApGGui1r9rMBlKaHta9FP9FBR53ISyGKF8OnTx75
 ldhw==
X-Gm-Message-State: AFq9FYLTTtkQL++Ci9t2QdpFwnQKrYGY6n/VWwyRJu6wMN8xXZ0fhcUc
 RzdqzpvndWytm3YUwIzLvBiN7Aj6QNMOgLRp59vhwpLmkb6rzXQz3mJLI4/FtbJUmI+JPLJQe5h
 yfmMqztaJ7hz0Mpuk1+g8sWYRuGgxPPuUAxRyHs8=
X-Gm-Gg: AYBFou3IMqs2q06KAKqOMYIYVOASvQUM2XSpWyYmw0sTjPR5wF/aRUoIBe1GHMw44Y3
 WQ0d3Y1muW88vc5fmkMDRtqo/O4oMHrDInPKZMVhUCtQEctMw25uI5VClhtR0BDwjGm+5H7/Reb
 XLOTRXfGPlYpTorqvAxFf5GpXkGZgRLg7lx/64be79MK1tEWQ2OMeEzukB/+VnKuuXuHuVF60Di
 qAihGQeQ0HhorDn/b/K8ADfdoUqQNjnkBhsB2iBZU+hShjUcUOLK50hmtePQ/jlb27GtN2nTe6z
 Pq0JIOaXiBnMcpMmCdUK1qCSsNPQq9Txw0RfaLCRD3R68IfS3pp9ydCGINyqMBMREfmrR+qoxwl
 SaN2U8UpZ4zvf3Faca308I3ApNg4VTpCqSyvu
X-Received: by 2002:a05:690e:190c:b0:679:b364:12c1 with SMTP id
 956f58d0204a3-67a7bcd6e3bmr5004590d50.83.1793298825943; Thu, 29 Oct 2026
 11:33:45 -0700 (PDT)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Med Ayoub Achour <medayoubachour69@gmail.com>
Date: Thu, 29 Oct 2026 19:33:33 +0100
X-Gm-Features: AclHuK9EUZ_16pztkhobnkvZIUOt4RuAAQ4xfCS1KNH0aJWHDArZJB_LNjBYPCM
Message-ID: <CAJLvY_z9tDLusDkQ-aFRVmff8vgGBAGuWaCXyQvUEeFjfDdCHA@mail.gmail.com>
Subject: wintun: signed release with the Ring->Head race fix?
To: wireguard@lists.zx2c4.com
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Sat, 19 Dec 2026 09:11:02 +0000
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

hi Jason,

i maintain a small open source app (Net Switch) that uses wintun
0.14.1 to route each app's traffic to a chosen internet connection.

on Windows 11 ARM64 we hit the send ring corruption from the February
report ("send ring buffer get corrupted"). under heavy UDP load with
several senders, we get broken entries from the send ring a few times
a night in our CI. it happens with your official DLL too, where
WintunReceivePacket returns ERROR_INVALID_DATA. we never see it on
x64.

we added a check that copies a rejected entry twice before we move Head.
in a few cases the bytes changed between the two copies while our Head
hadn't moved, so the driver wrote over data it had already published
to us.
that looks exactly like what your commit "driver: fix race condition
at Ring->Head" (dd050927) fixes:
https://git.zx2c4.com/wintun/commit/?id=dd050927f42081dce7c2ae262be55ffd8210c11a

the driver we load reports version 0x0000000e, and wintun.net still
ships 0.14.1, so we cant use the fix since we cant sign drivers
ourselves.

would you be able to publish a signed release that includes it? happy
to test a build on ARM64 and x64 and send logs.

thanks for wintun, it's been great otherwise
