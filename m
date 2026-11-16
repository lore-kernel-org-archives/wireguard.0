Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 998B0606A32F
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 09:49:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=permerror header.d=gmail.com header.i=@gmail.com header.a=rsa-sha1 header.s=20260707 header.b=Km/CVcrF
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id b4e0156b;
	Sat, 19 Dec 2026 08:59:38 +0000 (UTC)
Received: from mail-pl1-x631.google.com (mail-pl1-x631.google.com
 [2607:f8b0:4864:20::631])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 47d44dec
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Mon, 16 Nov 2026 00:25:49 +0000 (UTC)
Received: by mail-pl1-x631.google.com with SMTP id
 d9443c01a7336-2e99b1e5b4cso16176765ad.0
 for <wireguard@lists.zx2c4.com>; Sun, 15 Nov 2026 16:25:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1794788748; x=1795393548; darn=lists.zx2c4.com;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=4z5debMFLOXIAafQHaMm/j5f4+tm6EfTYaF76WUjGLI=;
 b=Km/CVcrF0xSP+IxV8D3yhRNcq18+jK0C/zKuRA/uG3M3bVAA2jmH4NNC5pReveHP9h
 kehVEyn2xU9Xi5O3t8G6g9Y7w5nehgRNWCgOLnJKYSfNxwR1pnd3YGakpIVEagUEpVy/
 xGIbm4lFGB/WLdH9kQ8obW/CpwL8O8ymAp7ouddUIPc81gAteJEr68QJoESb68RGmaA9
 Fot71PGI9wDreP9wthvQth5/swdK7iVQ5w0A6k7PrpGXSrfch7uZc+lgMXg4gEJ5We1p
 JTy3rrehx2GAb9UXUZ2G+K8NXqYmK+IO0BK5YbFSViflubVQAD5V8QsdZHl9u2304U8L
 xQ1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1794788748; x=1795393548;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4z5debMFLOXIAafQHaMm/j5f4+tm6EfTYaF76WUjGLI=;
 b=oHmy+MJMb3IsIydGmZ1oYiBvvV6DX6OervQVZHdSM/m9/bz8puM/1SnUFlTZ1S0G+0
 QXJ+Yo6dpSEYDaiy1AsDazintys0ITrsID/5BCYLcf9P+CUbwTA9tl15E8eY1ENrjGAo
 5gC/GlNsiwa4PGgplMPXy8N1tHET5ODA7af4GOCBOWp1wdvwTB92pArlnT444h4DgtMC
 d7u8hvROxzKfOCz+2E07Yc5yRiMT1NbQCA7m9DEAFHyJORSsiBvAX9/4bMBi+RlXQlZU
 xSTTCY4SCDN+aoGTm56I6d79NZfmLbt8TEUtnydgbjn1dCX/jdpOtgmueZq12ybo2B6i
 eneA==
X-Gm-Message-State: APuU4Z8nEn6SsWdNbFZt6cV7rcBA91ovmpthlhEYJbjiQ2lew4cRBVPq
 QGfm2XTgWADi4ql/CiTic2s5NdNqDwqzJSZHmD1tfLl6CWfVS1XnauVfVdgV+MQ+
X-Gm-Gg: AYBFou1KFwf9IT4+uEscwHBUk+ihz1GFQyrzSQUaoeM0KUlrGOJ0vDy9HSGhnaUXsWj
 D2/c/A7uk11cSl4UIjpECO9r44l16hQ3oBRS7o+XWOaaS/iwe5Cs3HkpDtSQBCFPLx9V5r/G0TY
 fUFp4hgU3Y3swKx5R5Decw7nhhILeByfU2lf3/UTQgS1qWlYblwupaAnOrTyhQvoFzYwI2OTxUP
 43o+YPR9pZK6EcmxmhHhk3kocYeGJoQ70gFA48WeaC9n9U6a4RC/0ULjy9v2LMgWyb1p+j6cd1l
 geh5m/ckjjOIocdkO36lbJw4DmMsZEqXkPKvlH/gH9Dq67SQGA5J+gxQdFigSuiFljHzjA8dBU2
 5DZKRTXXZOPlAVwU3U1ZqVQTUP9FqRAIroFT5jUoRs6mPuPnBzqtPXC91j8dbu8Efdt/gEsI3Sv
 nbM9eYilpessPXLiJtltj3cRsyO3MTzV9P7XZDlhrQbCm1dPpyrJO9WyXcMHojvi7aTCRBlyx5U
 ehLHjJ335DZ9yyawp9lfwwUMgsy3LNgF1ex9j5G+N+LQvEN/yXeZjtl1AHt1uEhFY7illBLyG5D
 ZF3J3Oq4QMcyy/b1lqW6Ou1BvvU=
X-Received: by 2002:a17:903:2b04:b0:2e9:4d43:d58a with SMTP id
 d9443c01a7336-2ee0d65fb59mr87026255ad.1.1794788747687; 
 Sun, 15 Nov 2026 16:25:47 -0800 (PST)
Received: from localhost ([140.213.4.239]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2ee0f76007bsm30476145ad.24.2026.11.15.16.25.45
 for <wireguard@lists.zx2c4.com>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 15 Nov 2026 16:25:45 -0800 (PST)
From: delay.split69@gmail.com
To: wireguard@lists.zx2c4.com
Subject: WireGuard Android: tunnel restored at boot despite "Connect on boot"
 disabled
Date: Mon, 16 Nov 2026 07:25:36 +0700
Message-ID: <1794788736.844@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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

Hello,

I would like to report a bug in the WireGuard Android app. A tunnel is
brought up automatically after reboot even though "Connect on boot" is
disabled.

Environment
-----------
- Device: Motorola moto g45 5G
- OS: Android 16
- App: com.wireguard.android 1.0.20260315 (latest tag; the same code is
  still present on master as of 2026-11-16)
- Backend: GoBackend (userspace; enable_kernel_module is not set)
- Only user 0 exists on the device
- The device is rooted with KernelSU. Root was only used later to disable
  the receiver as a workaround; the automatic connection itself uses the
  normal userspace backend.

Steps to reproduce
------------------
1. Turn off "Connect on boot" in the app settings
   (restore_on_boot=false).
2. Connect a tunnel.
3. Reboot the device without disconnecting the tunnel first.
4. The tunnel is connected automatically after boot.
5. Disconnect, reboot again: same result.

Expected behavior
-----------------
With "Connect on boot" disabled, no tunnel should be started at boot.

Actual behavior
---------------
The tunnel that was active before shutdown is restored automatically.

Evidence
--------
- settings.preferences_pb contains:
    last_used_tunnel = warp
    restore_on_boot = false
- logcat around boot shows:
    06:25:58.110  process started for
                  com.wireguard.android/.BootShutdownReceiver
    06:25:58.883  Vpn.establish
    06:25:58.930  netd: created tun0 VPN network
- The receiver is declared in the manifest and enabled by default.

Root cause
----------
BootShutdownReceiver.onReceive() calls tunnelManager.restoreState(false),
which does respect the preference:

    if (!haveLoaded || (!force && !UserKnobs.restoreOnBoot.first()))
        return

However, delivering BOOT_COMPLETED starts the app process. During process
startup, Application.onCreate() calls TunnelManager.onCreate(), and
onTunnelsLoaded() unconditionally calls:

    restoreState(true)

The force=true argument skips the restoreOnBoot check, so the saved
runningTunnels set (enabled_configs, written while the tunnel was up) is
restored regardless of the user setting. The receiver's own
restoreState(false) call is effectively redundant and may even return
early because haveLoaded is not set yet.

Relevant files (tag 1.0.20260315):
- ui/src/main/java/com/wireguard/android/BootShutdownReceiver.kt
- ui/src/main/java/com/wireguard/android/model/TunnelManager.kt
- ui/src/main/java/com/wireguard/android/Application.kt

Temporary workaround
--------------------
Disabling the receiver prevents the process from being started at boot:

    pm disable --user 0 com.wireguard.android/.BootShutdownReceiver

With that component disabled, the device no longer auto-connects after a
reboot. This confirms the receiver is the trigger. It requires root or
ADB and is not something regular users can do.

Suggested fix
-------------
The forced restore should be limited to cases that genuinely need it
(e.g. the always-on VPN callback, GoBackend.setAlwaysOnCallback), while
normal process startup should honor restoreOnBoot. One possible fix is to
call restoreState(false) from onTunnelsLoaded() and keep restoreState(true)
for the always-on callback. If restoring after a process kill is
intentional, the boot path should be distinguished from an ordinary app
start so that force=true is not used at boot when restore_on_boot is
false.

I am happy to test a patch or provide more logs.

Thanks,
