Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE62A606A32F
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 09:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=permerror header.d=gmail.com header.i=@gmail.com header.a=rsa-sha1 header.s=20260707 header.b=J4pHnnbi
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id ba85d5d0;
	Sat, 19 Dec 2026 08:59:46 +0000 (UTC)
Received: from mail-pf1-x436.google.com (mail-pf1-x436.google.com
 [2607:f8b0:4864:20::436])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 6d9fc5c7
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Thu, 26 Nov 2026 06:27:13 +0000 (UTC)
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-8b5a6f2f27fso2694849b3a.3
 for <wireguard@lists.zx2c4.com>; Wed, 25 Nov 2026 22:27:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795674432; cv=none;
 d=google.com; s=arc-20260327;
 b=ji9HucbUKJCSoXRQSJA+geZ0mNppkWpas7rXJMRX2wsYK7cItzDnq5IsAAI9dMWt+X
 IKTb7YWh4txKn6Pprp7+a5IMYrkKazjm5m+P6SVi2MJ2nZMKLuSQcfEGKSV54TvOvsme
 o0324nvmZSK2pXeyRUU6Xa0p99T7MAtOxRFosA51Qzsj22908VNVnQud5XpygDvdBsNN
 z2q6CBbdZIliwe6yLwFDaOJJ7w6ihuLotK+8loR4lwDBTUkNgR5+E5vsyU2Wmx9OuQUi
 gUWWfwdgAUB0pjQxBFLjD4IDMS6Y2mpq1WJ3HgCVATeCtXxhFdtdTAV9ObPettv1QZXl
 rbxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=3NsQF55AIZcwcMxq/UKd9a2Bzy8FQy5TS3Y74UqDMHI=;
 fh=1CsOgAxkj0tSFTO0bRovl0wQS24+EZdEApJbdc/Xo54=;
 b=sLy3Sgcj9lxZIyCMJO/+ExVgKNqWePaRgn8vVIQ8/c0aSrgFDjefpRgqhsLB2rOTTT
 eDPa0/i0WUyhF+6/ycOliKX3JZqibAbiBP9oBihopObPUqua2mQqFwVZ33H1CfSY61eC
 K6PUq5vOAZMWH9G/la7g+0IZXZhd1bqKN+qQYUnAYYtcgEzHmnjn72fPXciySancmcaX
 9M9tzYFjTZqi/n6JBh1htJRWzPKs9D8a5KKvaDufwSn6AyANh26JuJc8JTTikBXgF+DJ
 M/cdbrgzEw/H2bUOeuCFppJ96Bg9T971uW0nWSeJM5fmxXti65iA3apwbhkM/6X+zdqJ
 OMMQ==; darn=lists.zx2c4.com
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795674432; x=1796279232; darn=lists.zx2c4.com;
 h=content-type:to:subject:message-id:date:from:mime-version:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=3NsQF55AIZcwcMxq/UKd9a2Bzy8FQy5TS3Y74UqDMHI=;
 b=J4pHnnbiRtpKrOBaoZrTC1hRQHNeuSFEhe7zzdzh7c1A90I+fVtj6leDPj2wXEZcWk
 OX+PVpgC6G2wNXRGEl91WNsu6QPzZ5waMT3wQE/XNtRFNZioRLdmEEATUYt4efLLs/vn
 bLeKk4/KQpPCHf5+5xjupQvp+yUyw1VsZ+0MBCswNZ8MAolBw2poaZ0gSEApdFNyO+if
 wUnO2NXoHWeuZAJ4kmzFYwpeDnR5mu+vp4INElplkEZ2rMXuG4epks+A8O/opQNf7ozt
 sBFruIQqJ+ve549ngIBIs2TDoTqkwIhL4QtXUORdxliv/dnGJD7EsEBhbrYjbG8U/Gw/
 YNRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795674432; x=1796279232;
 h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3NsQF55AIZcwcMxq/UKd9a2Bzy8FQy5TS3Y74UqDMHI=;
 b=lBux5sCXPAz9kWB0mCqgaaUO/bnx1aflJcipoWQJlxYaZ8IS109aOEpStxNPw8Igqq
 ovyvii3KuZ7FGOWCVPkr5YMK8R43ZGaITA0t6MK9+eo5u3e0GCei+U/UkxT2zetKkWaz
 PyMxr5hpqhENsBdZSqyb1SILxQuTOuvztsfEZHZ2RMxkBbVNOM87PnnLperNw8i40bzT
 Qd2Zv9kqMo2bEWrMFohdgNR9Nm3a11k9RAyKijqGB7MQo6flEqHq5ErMiqbE6aIv5B8Z
 KuDGtY04hJUGULlDPfKT9I1ZsZH+x5Lsmli50WT9O4T6wioik81eY2rmeYYGmt+7AsQ4
 7pug==
X-Gm-Message-State: APuU4Z9dCQlRus3FUDHmp65YBQQV9fBF5l1HNe16WEt9PWgHAKUVrreX
 7xmIwg/xbo17CiSAwa42gyTgFgFVwYw67EQB+Hy01Juu5qNDziLCXzqH92cyDyfVjhWewlJ3NCY
 cln71E6pbv3BR+x6UtkDSyMxXB0mKN63UaTwT
X-Gm-Gg: AZFdTZdHqt64mNBFxpIv/A5yVsK8H1DDFk1wCAkTZPjU1XlSs1t4gHyB81GzksBSJuI
 vNqbYHyJQtEMV0GEsiYAr5EBl0QIriOxFidoiDNMma+Fidr1c8Zi5p4/Dkbjp7H9iPdwU+HIWWo
 udi9yVYZEc3wLUz/NcHTcfM23XKeuc45qhy39ZDAnw8JgLGqgRlhL9hcKV6i+DnSftYjm/GJMSl
 SyrGyQs4rbphoxUZDQF3LWBH0op0aEhRKE80D4mxyyi8DWQUzyi2SRsOyXrTKLj8zYp6HqQ7Df8
 6gkS2IzZQxkqfQgS++AgrMqoa3cKd1Qwp4k5Td5pFKGDEHwIA3gu66+/AkWWqJkmOlsO8/zCI2C
 b3K+0bvd/yB5V91tfEGxazat5qH7w9sTsY70=
X-Received: by 2002:a05:6a00:a0b:b0:881:4b47:f30b with SMTP id
 d2e1a72fcca58-8c87baca629mr17283175b3a.12.1795674431842; Wed, 25 Nov 2026
 22:27:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Alexander Shulman <leadaxe@gmail.com>
Date: Thu, 26 Nov 2026 09:27:00 +0300
X-Gm-Features: Aa3M54ox6YAjbXkOU7JYm2Gx2huMOHgr4kQ9-JqZq8w95BDOwcnliXIcAr6Iuxg
Message-ID: <CALF1pjg-hCUBQ_GsrmODFMcCBETd1uJ9AiEwLN_SJakZ179-nA@mail.gmail.com>
Subject: wireguard-go: StdNetBind send cost with a single peer
To: wireguard@lists.zx2c4.com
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

I maintain sing-box-lx, a fork of sing-box that uses wireguard-go
through the SagerNet fork. On a client with a single peer I found two
per-datagram costs in StdNetBind. Both are present in wireguard-go
master (b3bc704).

1. putMessages resets all IdealBatchSize (128) messages after every
send and receive, even when only one was filled. The client's stack
hands packets over one at a time. In the client profile this reset
took 6.6-7.4% of CPU time. Resetting only the used messages raised
upload from 120 to 140 Mbit/s and cut client CPU per byte by 20%.

My change:
https://github.com/Leadaxe/wireguard-go-awg2-lx/blob/e587a0f47cfe9b103f134437ebe9a6751677265b/conn/lx_messages.go
Tailscale's fork reached the same fix independently, as
putMessages(msgs, usedMsgs):
https://github.com/tailscale/wireguard-go/pull/87

2. The socket is not connected to the peer address. Every datagram
carries the destination address and, on Linux, the source-address
control message, and the kernel looks the route up again for each
one. With a single peer, a known endpoint and no listen port, the
socket can be connected to the peer. On top of the first change this
raised upload from 140 to 150.6 Mbit/s.

A connected socket needs four cases handled: an ICMP error on read
(otherwise the device treats the socket as dead and stops
receiving), a source address change after a network switch, a reply
from a different peer address, and keeping the port when the socket
is disconnected. My implementation, behind an option:
https://github.com/Leadaxe/wireguard-go-awg2-lx/blob/e587a0f47cfe9b103f134437ebe9a6751677265b/conn/lx_connect_linux.go

This one needs a new interface. StdNetBind receives an address with
every send and does not know that the device has a single peer.
Connecting the socket with several peers or with a listen port is
wrong: it would stop receiving from the others. The SagerNet fork
solves this with a "single peer" signal from the application. I am
asking whether such an interface is of interest to wireguard-go.

Setup: NanoPi (4x Cortex-A55, Linux 6.1), two sing-box instances over
loopback, 8 TCP streams, 20 s, median of three runs. The fork carries
AmneziaWG. Not tested on a real NIC or on a phone. Numbers and
analysis:
https://github.com/Leadaxe/sing-box-lx/blob/lx/SPECS/TASKS/160-WG_DIRECT_SEND_COST/SPEC.md
