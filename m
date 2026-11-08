Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0997606A32F
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 09:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=permerror header.d=gmail.com header.i=@gmail.com header.a=rsa-sha1 header.s=20260707 header.b=MPtBdMTP
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 3d8e1aec;
	Sat, 19 Dec 2026 08:59:35 +0000 (UTC)
Received: from mail-ot1-x336.google.com (mail-ot1-x336.google.com
 [2607:f8b0:4864:20::336])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id e12c3fb2
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>; Sun, 8 Nov 2026 12:15:14 +0000 (UTC)
Received: by mail-ot1-x336.google.com with SMTP id
 46e09a7af769-85ac281604dso30854a34.0
 for <wireguard@lists.zx2c4.com>; Sun, 08 Nov 2026 04:15:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1794140113; cv=none;
 d=google.com; s=arc-20260327;
 b=KdGV1zuOizXfkDeBVYaajnMcw/gpMBQjOe8g6HrG3iyh3+JR0BuwO7QPLKjM2RdaG9
 sFXRBa4zXtaSMy+CF1kKHCVyD9XjRxIPyJZZRVK5M5aYbFnMg9U1DsERlS7/s/q0xo56
 pCFurZ7vFHIhjwLko/6zNQoZEZqp6vKjTp9CT4u9jpyGWPrx45mh6422bzOY/Fp9othq
 lUY0Prkz78EjTcpz8cVoVolfxR9wHdhGKPGiKYfNKOfK6RQMXQ5w/b93Xy29xvp1uMqP
 ZGD69kY1Bp8Lnuo7u1rm37aPBqsGqrPmTMvUNlmFHB1TvFmC49kQexT+QosHOrN0z5Vd
 uhlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=vfxDc2FJ2heM4+WQRIbH51ClqFkoSocCGKCJEsnSyec=;
 fh=1CsOgAxkj0tSFTO0bRovl0wQS24+EZdEApJbdc/Xo54=;
 b=nXfW4RmfNaZ36TuQwtaw4F3GSuz456EV/YlLtgOb5sebaZWSfhf+MsU3ZZNDkHm9gg
 C9NHAGRRPjAvNi8gn3/RNFaF/hk9jSWQL9t/Td+59hBwc4D32OPMUhHAcUA7uZEM8ePS
 EUNt8eFMC6Y4Q6yKPYdwyXCIT2SMuI2H6NwvQvwJ2wowoiv1qh8T1crONXXkuxwFO6iB
 il/yOvwMSoYd831j9Jiz+65/gA/IMkKHfoz0eN2aX6H+l+/ZnwcEiGqYUMk+lTG1l9IG
 MTaeB4BMpJLrp0DgTAQSr3/ZawFioMG4RApDoqdkjeuwRtu++jVU9lDmzNOp+PoBW/WY
 HwkA==; darn=lists.zx2c4.com
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1794140113; x=1794744913; darn=lists.zx2c4.com;
 h=content-type:to:subject:message-id:date:from:mime-version:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=vfxDc2FJ2heM4+WQRIbH51ClqFkoSocCGKCJEsnSyec=;
 b=MPtBdMTP6fOkxG9lKpt+3kpOZuHJCP4jL/65smVy4GnXUHeibOhjp9pAlTOEXX07rs
 eYqOhdmLqPkypS7JTCVAf7DORwtkO9yyQaA2VU5v+tGwVplTcXiF359/30evbZU1j+yv
 x1V2sTrxzSZmA2+sS1UlYQgfNNCrLchEQ8KF3rv58VLKRiaLBCgehtQprfXrM7vPuL+v
 LrcOraBnDFuYZRMANQ4NsQCc3p48vmvT2sgwnzOXc/AMJiQgwsHwZh2W0bpWENo0iTuh
 JBcs9lKJo+dAN7OZaVRXwvdFo3cCEIGv5LbT1VeKXwWleDsnnp1BDf5qkPX5+qItAA+L
 aWZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1794140113; x=1794744913;
 h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vfxDc2FJ2heM4+WQRIbH51ClqFkoSocCGKCJEsnSyec=;
 b=ptu8Yl+HH3PkknTzMxzQ5H0tCRAEzIjFIk/5QzgvJmmn0FMoBNl3YmLN79HbjCdGKx
 8Eu1K/nm3rurfeu97QQEm6FY1vpoHyBAc4kAPSgQk1ticg2xsANS8txzvqCf5YkH5hOU
 TwBee5HvmG01CY7FPbTbQpSbRFQ4bDkycYtBilcBNocKtE4DFiH1ZtnjcyNEsTEsc4MJ
 PpF9VUZNI2iGHGaT2cB1lQHrAC1qdxCWymLxKuJnTfdhILm+85koCphkvT0Cxg1eh4MJ
 iybskeF35pmhX3mRWFoXMHGsq+QvkUnlseHsmLa9skjPCy/IAWWa/Pc3LiW9dkDAHrUY
 mjTQ==
X-Gm-Message-State: APuU4Z+e5JeSzLrhJE/b7zXV7VqN9Q1CX+obQUtwdhu8uPMM2RBXJmJr
 uBgv4C0WZDd6X6/ylUwzpWWL51KqkhEeD9CHLKn43w1lNGkFYHytZPrynUgM6zeJE0m34wG8MkS
 Z+91OoHL4lLNdQeOeDuptwaz/CtQVqVb/cS4ikAAPQg==
X-Gm-Gg: AYBFou17VxKGSMNHrZNDoy58Fhp6292GfEmmQIpbWpVN5FBqKcU08tibTn5pPQQVDGW
 a+yp2hdzy6Qzkt9q2lc2MI9YLiApE6VmKFwkXuo2zCayFe3ewGBg6whWP2ozS/RlyQAszOiEwdd
 7/+luBDVFahXJYSZTev8QSqRrc8FwPNfA4JwmxuXVtWX9ZTYMMpcRooMKSDO0VPRbGdd8TJbaKK
 7qN8bFQeRa4gNGaQVfZJLB83GE62gebXJQ5z2H/Dhrvh59lZmuW+5+ekgvzay9eyzSg9bEOZKq1
 Y5TNMcjj0a51oBr4mRS/Eksd1B9/ALVM239x01T3ApcUm6AvqtNemlugewpwRhQsqcivHjzLhxt
 5RSg3fezghbAefUnvvBS+y4v5IJ7kLUzjJzVrSrqOubPZFVL0527JRWPpVgx22BpeaYZaBGtGZ9
 DGUvMwSpS1cQ54CWd4yKletnZ+PQWdVJMCGASDsXRd7VNelnuESPxXL9fmD6GyC1+gW+c8vRp6v
 uZShHe05vXt4zg+3E97wRw=
X-Received: by 2002:a05:6808:e88:b0:4d5:2b09:a6a8 with SMTP id
 5614622812f47-5681442bfc3mr756746b6e.66.1794140112935; Sun, 08 Nov 2026
 04:15:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Gianluca Cacace <gianluca.cacace@gmail.com>
Date: Sun, 8 Nov 2026 12:15:06 +0000
X-Gm-Features: AclHuK8zp60bn2aGsCw9cGunvG0PPjHPczxvrf-JaoYMo9qxpndZnOfyxQ1UV7k
Message-ID: <CAHvd18rE92iOi5e4Ln9WiYwz7mvQLL_NW+t-G0WL0fE2DW1CfA@mail.gmail.com>
Subject: [RFC] wireguard-android: per-tunnel Wifi on-demand rules (Any / Only
 / Except SSIDs)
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
X-Spam-Status: No, score=-0.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The planning doc for Android lists "Mimic iOS' on-demand feature via
Wi-Fi SSID" as a todo for the Android app. I have a working prototype
and would like to know whether it is wanted, and in what shape, before
I polish it into a series.

Behaviour, per tunnel:

- Any Wifi network (default): no rule.
- Only these Wifi networks: the tunnel is up only on the listed SSIDs.
- Except these Wifi networks: the tunnel is up everywhere but on the
listed SSIDs. My use case is a home tunnel that should not stay up on
my home Wifi.
- A switch decides whether the tunnel stays up when not on any Wifi
(mobile data). It defaults to on for "Except" and off for "Only".

This pauses and resumes a tunnel the user turned on. It never connects
a tunnel the user left off, which differs from iOS on-demand. A paused
tunnel is shown as on, and turning it off cancels the pause. A Wifi
network without working internet counts as not connected, so the
tunnel resumes when the home Wifi dies. Wifi names that can't be read
never count as listed: they keep a tunnel up in "except" mode and
leave it untouched in "only" mode.

Design:

- The rule is stored in <name>.wifiondemand next to <name>.conf.
Keeping it out of the config keeps the .conf standard wg-quick.
FileConfigStore moves and deletes the file along with the .conf.
- A foreground service holds a ConnectivityManager network callback
for Wifi, and runs only while a tunnel with a rule is up or paused.
- Reading the SSID needs location. The editor asks for location,
background location and notifications when a mode is selected.

The cost is the biggest question: ACCESS_BACKGROUND_LOCATION, a
location-type foreground service, a persistent low-priority
notification, and POST_NOTIFICATIONS.

Testing: Pixel 9, Android 17, debug build, "except" mode with my home
SSIDs. The tunnel pauses on the home Wifi and resumes immediately when
Wifi is turned off. I have no automated tests; the app has none.

Open questions:

- Is this feature wanted, given the permission cost? Other alternative
apps for Android (e.g.: WG Tunnel) already offer this feature, it'd be
great having that in the official app too.
- Pause/resume, as above, or full connect-on-demand like iOS?
- Is the list the right place to send this, or would you prefer a pull
request on the GitHub mirror?

I would send it as four patches: rule and storage, tunnel state, Wifi
monitoring, editor UI, each building on its own.

I developed this with an AI coding assistant (Anthropic's Claude); I
reviewed and tested the result and take responsibility for it.

Gianluca Cacace
