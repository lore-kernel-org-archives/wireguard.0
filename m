Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB87E606A31A
	for <zx2c4-wireguard@archiver.kernel.org>; Tue,  1 Dec 2026 17:25:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=j1yq935Z
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 09b35469;
	Tue, 1 Dec 2026 17:25:53 +0000 (UTC)
Received: from mail-ot1-x32b.google.com (mail-ot1-x32b.google.com
 [2607:f8b0:4864:20::32b])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 4c772ea5
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>; Tue, 1 Dec 2026 17:25:50 +0000 (UTC)
Received: by mail-ot1-x32b.google.com with SMTP id
 46e09a7af769-85a5455bd3cso6566584a34.3
 for <wireguard@lists.zx2c4.com>; Tue, 01 Dec 2026 09:25:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796145949; cv=none;
 d=google.com; s=arc-20260327;
 b=aYqv44sulBescUEwtfCkCFYosjfQEqKgqkp7PNLzYbGuuwpkOuI/l4Xs0l41/DKZsd
 Cn9nc1/44+9gd1MTWvZev9wdw7Myxr4oHJbXnPHFRqM+Iazqehv4BflM9GweH9FvwFHu
 a1t4rPoKsMdHFVVm3+25CMjb5f0NB+HgUA1LbK8v0a5N9W7PvAvDtL2M+VzsJdOvXSGr
 nBZMJUCJLvMDA85Mzi0T8S30UrttMU2yp6yEc1UcadanKdBVRCiqrfxdwDXaVZnDMqux
 T7jyrqrypueuLgeJmXeePV6lp6y6l4BYRi3sIyeKuTsql6dUw+5lXnkK8zrWsVSfF1JW
 21Vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:to:subject:message-id:date:from
 :mime-version:dkim-signature;
 bh=t61HximEZaHEpLIUI9+Fj0oA9DL4zQti6rVWs/n1hDI=;
 fh=1CsOgAxkj0tSFTO0bRovl0wQS24+EZdEApJbdc/Xo54=;
 b=RSpFs1YDPnk6BDVnTP+7b64y5lhqJEfGnsc0idhtxfkhweiooAlen0yIdZtcuJxT7y
 LMrIvCWgxKNDnqZx0tcXflGMbJEnuWY9DgPrWbMXPJS87UZ3seFKa1GIUxbWIscFYJhI
 P6f4gqDQYxjfviAkD+XFPEI/Re9Se+YVvtqI0r7YcpmpZXfWOy1p4Fp3RXjiceFQtCJy
 6pbRv8vQhBpdMEe+212qmrRpFnoBBNgK7iaOt8ApW+hJZj6GSflEBaQuTdZa/kMCNGKn
 rdF1p/B5hHDHcVXvn/M1Tdcei49Yf+MPwXQPOyAMSU+akyaCF/sc3GznbXO0i3d+34JZ
 TAFQ==; darn=lists.zx2c4.com
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1796145949; x=1796750749; darn=lists.zx2c4.com;
 h=content-transfer-encoding:content-type:to:subject:message-id:date
 :from:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=t61HximEZaHEpLIUI9+Fj0oA9DL4zQti6rVWs/n1hDI=;
 b=j1yq935ZmHE36BZWG7c4G8f0kSglV6KFRa66+NZzA//zszAfz2H/a5RXWoLoem9Bh+
 1BSvy39dP/EYfoPQ+tDyAxb8nmwR5s+Bg0GuwZX8zLkKM7RdJEOHDPURxCCVfxlNeOdJ
 W+5IIJIiwQEwmGdUCpNPemTV1ylv9QS+ppAij8krAtxoU50xRZjjoNuGu8J/0xs57S3h
 9D/z5QNuLIGjdxXnnLlH3ySdSKtGQ635bdq9B8wVGVz2uKqAYTQlvFQFkdFd4ICa9+bM
 xEFU3OuhMrDRGjygU3eNOw1YXkZbFs3mrmbUJAjheDvTIA9/Vvo2QuL9c6GHzABLlqjb
 Pyjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796145949; x=1796750749;
 h=content-transfer-encoding:content-type:to:subject:message-id:date
 :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=t61HximEZaHEpLIUI9+Fj0oA9DL4zQti6rVWs/n1hDI=;
 b=D5pL4pmFjkSLZ55ERkXteXI585k6hzERxgTv1Dacj24+fz3EnQHtahXAVdNW/hWHRS
 qxeuhAGKaK+9c+h4w37vBSrM0uxa3mzmOjP+p8D4eyCoAGHoMaISzwJIf7BYdvPTq3sm
 DP79LYuZORbrWd5tFlZyWfHeRzzusDWLcNAEHgIohYLTSAa87QB6dpYD0pSEYvJCOs+q
 N+oESehxqSfVWqTgkPi6K/jzRQIPwb3fZRSb68/W1m4/U/7xQ9FI3wYdcJYAMvjS7Qi0
 NaILswUMeyrbXpfY3TdOzVPjEZLPeX8sQ7b84vRzSyVmRA0prbZ4HPmqvNyW1vz0Eo3/
 F15A==
X-Gm-Message-State: APuU4Z+pou+lSBG2al907OmMls+mpP6T8nz9NJk0Usiqnw+QUja/gffc
 jU0NbsYgqOO/N+DinN/4HLs+L21lY62x8y6I757lzmSubFKzuNCElL55QJe1aBg95AMsB7SRsp4
 qe/D++B6wsP7a4MFV+Gz6U/MJ7XGuMerphhQ4iKo=
X-Gm-Gg: AZFdTZdjt8G3e4cbZn7VMpXFvDoOjU6zWGQ96+4F5/UvafwKsZPekr8G+6jSkVMd2H8
 VJuFXfnjUCx1v6Vnw6BC2IZjBmc2RlrriC5cYTLstnt5ul2Bjd2BXvy845Jh3cbI/CxnKwbwEQo
 wFCDvHj03fZ4bcVIclhUgDIzmoFb+O0nIWFaLw1o46qhG82hFQthJsiizuVVfk4ratBqqd/vj4d
 o/oesrXUad6+1I6sHb6vymWhetxrzSYybnIPc1DffU80/cCqb859kjyW/wBWrZma06rTIb3eyPd
 WVWHMVQfKE9s24iFuyRRz/3qemNr7Qxp2iAt7/hm/ooOUCl0y6nwyT608oOgB39ceg2vXmb26H/
 RD7762QO5L7GGY4SVZZxWlw5/8OMicv8/q0JNmIS4gpjHo5+ahpPb8WhdT/SVoV8tupG/wS3WRA
 UAkWQmiP01Oz08S1skMahl9dyE
X-Received: by 2002:a05:6820:350b:10b0:708:d449:478d with SMTP id
 006d021491bc7-71b3957d98amr22343318eaf.74.1796145949139; Tue, 01 Dec 2026
 09:25:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Anton Litvinov <jnashicq@googlemail.com>
Date: Tue, 1 Dec 2026 21:25:11 +0400
X-Gm-Features: Aa3M54qROhJT_a9_EEdn1PWia5rP_GfL7XoVJ1VUpb1ENQh8QqadhEYlCbHo7OQ
Message-ID: <CAG_zMNJah7xPjCvkorm8cVyrTqEkJFdsKZGPC2rDcDJNvbYjmw@mail.gmail.com>
Subject: Bug: wg-quick's DNS-reapply-on-route-event logic causes massive
 configd/storagekitd log spam and unnecessary disk I/O on macOS when DNS= is
 set
To: wireguard@lists.zx2c4.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

## Bug
`wg-quick`'s DNS-reapply-on-route-event logic causes massive
`configd`/`storagekitd` log spam and unnecessary disk I/O on macOS
when `DNS=3D` is set

## Environment
- wireguard-tools 1.0.20260223, wireguard-go 0.0.20250522 (Homebrew on macO=
S)
- macOS 27.2.1 (Build 26B131), Apple Silicon (M4)

## Steps to reproduce
1. Configure a WireGuard tunnel with a `DNS =3D <ip>` directive in the
config (e.g. `DNS =3D 1.1.1.1`).
2. Bring the tunnel up: `wg-quick up <tunnel>`.
3. Observe background processes: `wg-quick` spawns a long-lived `route
-n monitor` process that watches the kernel routing-table socket.
4. Leave the tunnel up for a few minutes under normal network activity
(no actual interface changes needed).

## Actual behavior
`route -n monitor` reacts to **any** routing-table event =E2=80=94 not only
genuine interface/DNS-relevant changes =E2=80=94 by re-running the
DNS-reapplication path (`collect_new_service_dns` =E2=86=92 `networksetup
-getdnsservers`/`-setdnsservers` for every network service on the
system). On macOS this has a costly side effect: each `networksetup`
call touches System Configuration preferences, which triggers
`configd`'s `PreferencesMonitor` subsystem
(`syncNetworkConfigurationToPrebootVolume`) to re-sync network config
into the Preboot APFS volume via `storagekitd`
(`EnsureBooter`/`UpdatePreboot`).

In our case this produced a sustained, uninterrupted loop of
`configd:PreferencesMonitor` "sync started/complete" cycles (~20-24
per minute, essentially continuous), and `storagekitd` logged
**millions of `UpdatePreboot` lines per day** (confirmed via `log show
--predicate 'process =3D=3D "storagekitd" AND eventMessage CONTAINS
"UpdatePreboot"'` =E2=80=94 4.5-5.6M/day during the affected period). This:
- fills the unified log with noise, making real log analysis/auditing
much harder (this surfaced during an unrelated security-incident
investigation, initially mistaken for a stuck OS update or malware),
- generates continuous, unnecessary disk I/O purely from log writes
(~1 GB/day of logging alone from this behavior),
- can degrade general system responsiveness (observed symptoms: UI
input lag, mouse responsiveness issues, Finder/Chrome input
queuing/batched-action artifacts under load).

## Expected behavior
DNS should only be reapplied when there's an actual, meaningful
network change relevant to DNS resolution (e.g., primary
interface/default route actually changed, or a DNS-affecting
reconfiguration occurred) =E2=80=94 not on every routing-table event the
kernel reports.

## Root cause (as far as we could determine)
`route -n monitor`'s event handler in `wg-quick` (macOS branch)
doesn't filter/debounce routing events before calling `set_dns()`.
Combined with how often the routing table legitimately emits events
during normal network activity, this causes `set_dns()` (and therefore
`networksetup`) to run far more often than DNS actually needs
reapplying.

## Workaround found
Removing the `DNS =3D ...` line from the tunnel config and reloading the
tunnel immediately stopped the loop (verified before/after:
`syncNetworkConfigurationToPrebootVolume` and `UpdatePreboot` dropped
from ~20-24/min and millions/day respectively to ~1/min baseline). The
`route -n monitor` process itself keeps running regardless (it's
needed for route re-establishment), but without a `DNS` directive
there's nothing costly for it to reapply.

## Suggested fix
Debounce/filter the DNS-reapplication trigger in the macOS `route -n
monitor` handler =E2=80=94 e.g., only re-run `set_dns()` when the default
route or primary interface actually changed, or add a minimum interval
between reapplications, rather than firing on every routing-socket
message.


--=20
best regards,
  Anton Litvinov
