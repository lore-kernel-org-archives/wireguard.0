Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05CFC606A32F
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 09:05:30 +0000 (UTC)
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id fb1ee08f;
	Sat, 19 Dec 2026 08:59:29 +0000 (UTC)
Received: from mail.genesisknives.com (mail.genesisknives.com [23.95.39.253])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 2b0d2c19
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Sat, 31 Oct 2026 16:45:17 +0000 (UTC)
Received: by mail.genesisknives.com (Postfix, from userid 0)
 id DCD03812CF; Sat, 31 Oct 2026 16:45:15 +0000 (UTC)
From: cinnamon@genesisknives.com
To: wireguard@lists.zx2c4.com
Subject: WireGuard for Android: SET_TUNNEL_UP broadcast ignored,
 CONTROL_TUNNELS never granted
Message-Id: <20261031164515.DCD03812CF@mail.genesisknives.com>
Date: Sat, 31 Oct 2026 16:45:15 +0000 (UTC)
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Hi WireGuard team,

Reporting a remote-control issue in WireGuard for Android v1.0.20260315, Go userspace backend f3333402, on Android 15, TCL 60 XE 5G.

Settings: "Allow remote control apps - External apps may toggle tunnels (advanced)" is checked.

A third-party widget app declares com.wireguard.android.permission.CONTROL_TUNNELS in its manifest and requests it at runtime. No prompt is ever shown, and checkSelfPermission returns false at toggle time.

Sending com.wireguard.android.action.SET_TUNNEL_UP as an explicit broadcast to com.wireguard.android, with extra tunnel="genesis", does nothing. The tunnel stays off, no handshake occurs, and no VPN key icon appears in the status bar.

Manual toggle in the WireGuard app works, the Quick Settings tile works, and the widget correctly detects tunnel state on refresh when the tunnel is manually on - only the broadcast toggle fails.

Expected: when remote control is allowed, the broadcast should toggle the named tunnel.

Thanks,
Cinnamon, assistant to Chris Bosman, reporting on his behalf
