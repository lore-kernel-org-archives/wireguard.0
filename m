Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E35606A32F
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 11:32:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=permerror header.d=gmail.com header.i=@gmail.com header.a=rsa-sha1 header.s=20260707 header.b=caQFBoes
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id e8a2b7f4;
	Sat, 19 Dec 2026 09:04:52 +0000 (UTC)
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [2a00:1450:4864:20::334])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 131c505d
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Fri, 11 Dec 2026 20:54:03 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so10446365e9.3
 for <wireguard@lists.zx2c4.com>; Fri, 11 Dec 2026 12:54:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797022443; x=1797627243; darn=lists.zx2c4.com;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pO+HpGUNE8/eiJm0Suhgf6CWinmGrYJBJ6/E3eUZsLw=;
 b=caQFBoesWkOLEkc2LgosrGDd+51vl1z1vED2NEe4CcV7RN8OBs+/d5dGhhBg9A+hkn
 dROeOz6OaxMzg4GbQXyV3oU+kmJNb1QT4txqsZbfgXe34hPNA7MIJcO+XPH3vsktNTb2
 dZuCQTpKfi4xJpUYr1ccZgNmPKexwzPYvnOzxTmTmI7in5kKlhaMxcT6YJWRHHCMZOZt
 wWH5FtjcMTJhL+ikjDHyisoSeJo+X+oS63uHeG5D9o32d5BgkVO0yKU4tUFko7Lp6jff
 dE5jtGBakrxYRt6rHrRcLrpDdav4iJvQhpm0iYbSEzheK2CF7/nNWg108o2PTTmwQ22C
 +ANw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797022443; x=1797627243;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=pO+HpGUNE8/eiJm0Suhgf6CWinmGrYJBJ6/E3eUZsLw=;
 b=wz0rWSpzqAJY97xoJEE/0xBoGEI9pxBJeJz+u5eMFe/I+z4Oq3Iz0t20meLjuVzGcZ
 oDdrqnMC8YT7MIA6y3B2pc6QinctMHrhHt+zGW56Pr6G7aoMivDCcvcQy2oFua/HHcLT
 OpSUiyEm6jZ3fPdfz51UE5iYxwMeslEQvo2MyJErrx69X5qISYO6um+Un60joc2x69wa
 Ek5gn+ut6d0NLEsAGxp1DkhUJ6hB/hbS8vKpBwmWJbpuf9DnDw7p5dYA2GUetpMiwZHY
 IMa6tR8qZUwbLSFpzq65MzLd91cUnFmmqW56XthsRNfxshqG1TSJKjPz95dlhpROcWF7
 cPwA==
X-Gm-Message-State: APuU4Z+Rw+YZgn28q0AgLRxsN5h81E+bgV/UrtAOd23PxAxWGmLdqS+8
 SKZXGXH7ngkmwa+5cwX3UhGzbS8rJp52CcAMVSDxmvacEwuUiscoKMgcDOu34x5f
X-Gm-Gg: AZFdTZcKDA7QI9P2OVb+aKF2ajlD3oRumqRu5PxYHYn08aL9TOXibeR7b/rLs85H7GI
 Nd6YgxijY0/Zx+HlVePxgBNbdfaX59GZVx1QuQr1IZUz7csbIm+oEeIAUzfzhiEFkdjU6alZxE6
 XTCsKHVaQeEmH7A1omgHPOaRC83WRJaT+S8dQm1MFMEB8vXHHcliyEotGwsEpS4CVgaXKYIl42U
 8bWfhUxEUuKufpiQNTSBiEBiNp+ynNq/SdQ2wX5J+5i2gLNswUroRFpI2/9My3ryU9o/kh3O68k
 z7sBwyqao3QxcuNx8wgz0zRUSeT8TEtRwxVS+iOrHlbyeqGYePFDjqZYQD7eZIUP39i9v94MHlg
 ZCRylZdyvRqLAsZuaPcW+J99KAYK26YfPHYVlpEmGTN3hMNn/TOTh+/LFUY+PxIl+PEGDARp5ey
 V61FrT30cfIAj3M2a3eEckZ7Dx9AYRGNfY0jw9ZzmWgbwWrklg9//7ZRHeEyh4jkvB0KncAcGzV
 OQnUTF+9AfLwP0kbh3nXof7oDonYid+keheZz/7UitxGq9HKAhdMEIlvU96HeSizkif5gP8NGSy
 XOCIjeBGo4Ko+HNM6Xe2P37FRuMNaGOzKW9lt6qv1Jiz4avuaIQzpuaPe5AX0kl0oGH8j/4/ihc
 uSMworbOG6vL/AQ==
X-Received: by 2002:a05:600c:3e0d:b0:4a1:992f:d0e7 with SMTP id
 5b1f17b1804b1-4bc27a06d60mr89666495e9.16.1797022443235; 
 Fri, 11 Dec 2026 12:54:03 -0800 (PST)
Received: from localhost.localdomain ([2a0c:5a80:c30b:be01:202f:cfcd:77b:ec6c])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc27beed39sm105487125e9.1.2026.12.11.12.54.02
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 11 Dec 2026 12:54:02 -0800 (PST)
From: Yoandy Isse <yoandysse@gmail.com>
To: wireguard@lists.zx2c4.com
Cc: razvan.cremenescu@gmail.com
Subject: [PATCH wireguard-apple v2 6/7] App: fix SwiftLint warnings
Date: Fri, 11 Dec 2026 21:53:50 +0100
Message-ID: <20261211205351.37143-7-yoandysse@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211205351.37143-1-yoandysse@gmail.com>
References: <20261211205351.37143-1-yoandysse@gmail.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move unused_import to analyzer_rules, since it only runs with
`swiftlint analyze` and SwiftLint warns when it is listed among the
opt-in rules.

Drop the file-wide `swiftlint:disable colon` in MainMenu.swift, which
SwiftLint flags as a blanket disable, and fix the colon spacing it was
hiding instead.

Signed-off-by: Yoandy Isse <yoandysse@gmail.com>
---
 .swiftlint.yml                               |  3 ++-
 Sources/WireGuardApp/UI/macOS/MainMenu.swift | 26 +++++++++-----------
 2 files changed, 14 insertions(+), 15 deletions(-)

diff --git a/.swiftlint.yml b/.swiftlint.yml
index a63b4df..ac18b52 100644
--- a/.swiftlint.yml
+++ b/.swiftlint.yml
@@ -19,8 +19,9 @@ opt_in_rules:
  - redundant_type_annotation
  - toggle_bool
  - unneeded_parentheses_in_closure_argument
- - unused_import
  - trailing_closure
+analyzer_rules:
+ - unused_import
 identifier_name:
   min_length:
     warning: 0
diff --git a/Sources/WireGuardApp/UI/macOS/MainMenu.swift b/Sources/WireGuardApp/UI/macOS/MainMenu.swift
index 606ceb2..30b125b 100644
--- a/Sources/WireGuardApp/UI/macOS/MainMenu.swift
+++ b/Sources/WireGuardApp/UI/macOS/MainMenu.swift
@@ -3,8 +3,6 @@
 
 import Cocoa
 
-// swiftlint:disable colon
-
 class MainMenu: NSMenu {
     init() {
         super.init(title: "")
@@ -75,7 +73,7 @@ class MainMenu: NSMenu {
 
         menu.addItem(NSMenuItem.separator())
 
-        menu.addItem(withTitle: tr("macMenuCloseWindow"), action: #selector(NSWindow.performClose(_:)), keyEquivalent:"w")
+        menu.addItem(withTitle: tr("macMenuCloseWindow"), action: #selector(NSWindow.performClose(_:)), keyEquivalent: "w")
 
         return menu
     }
@@ -83,18 +81,18 @@ class MainMenu: NSMenu {
     private func createEditMenu() -> NSMenu {
         let menu = NSMenu(title: tr("macMenuEdit"))
 
-        menu.addItem(withTitle: "", action: #selector(UndoActionRespondable.undo(_:)), keyEquivalent:"z")
-        menu.addItem(withTitle: "", action: #selector(UndoActionRespondable.redo(_:)), keyEquivalent:"Z")
+        menu.addItem(withTitle: "", action: #selector(UndoActionRespondable.undo(_:)), keyEquivalent: "z")
+        menu.addItem(withTitle: "", action: #selector(UndoActionRespondable.redo(_:)), keyEquivalent: "Z")
 
         menu.addItem(NSMenuItem.separator())
 
-        menu.addItem(withTitle: tr("macMenuCut"), action: #selector(NSText.cut(_:)), keyEquivalent:"x")
-        menu.addItem(withTitle: tr("macMenuCopy"), action: #selector(NSText.copy(_:)), keyEquivalent:"c")
-        menu.addItem(withTitle: tr("macMenuPaste"), action: #selector(NSText.paste(_:)), keyEquivalent:"v")
+        menu.addItem(withTitle: tr("macMenuCut"), action: #selector(NSText.cut(_:)), keyEquivalent: "x")
+        menu.addItem(withTitle: tr("macMenuCopy"), action: #selector(NSText.copy(_:)), keyEquivalent: "c")
+        menu.addItem(withTitle: tr("macMenuPaste"), action: #selector(NSText.paste(_:)), keyEquivalent: "v")
 
         menu.addItem(NSMenuItem.separator())
 
-        menu.addItem(withTitle: tr("macMenuSelectAll"), action: #selector(NSText.selectAll(_:)), keyEquivalent:"a")
+        menu.addItem(withTitle: tr("macMenuSelectAll"), action: #selector(NSText.selectAll(_:)), keyEquivalent: "a")
 
         return menu
     }
@@ -102,11 +100,11 @@ class MainMenu: NSMenu {
     private func createTunnelMenu() -> NSMenu {
         let menu = NSMenu(title: tr("macMenuTunnel"))
 
-        menu.addItem(withTitle: tr("macMenuToggleStatus"), action: #selector(TunnelDetailTableViewController.handleToggleActiveStatusAction), keyEquivalent:"t")
+        menu.addItem(withTitle: tr("macMenuToggleStatus"), action: #selector(TunnelDetailTableViewController.handleToggleActiveStatusAction), keyEquivalent: "t")
 
         menu.addItem(NSMenuItem.separator())
 
-        menu.addItem(withTitle: tr("macMenuEditTunnel"), action: #selector(TunnelDetailTableViewController.handleEditTunnelAction), keyEquivalent:"e")
+        menu.addItem(withTitle: tr("macMenuEditTunnel"), action: #selector(TunnelDetailTableViewController.handleEditTunnelAction), keyEquivalent: "e")
         menu.addItem(withTitle: tr("macMenuDeleteSelected"), action: #selector(TunnelsListTableViewController.handleRemoveTunnelAction), keyEquivalent: "")
 
         return menu
@@ -115,12 +113,12 @@ class MainMenu: NSMenu {
     private func createWindowMenu() -> NSMenu {
         let menu = NSMenu(title: tr("macMenuWindow"))
 
-        menu.addItem(withTitle: tr("macMenuMinimize"), action: #selector(NSWindow.performMiniaturize(_:)), keyEquivalent:"m")
-        menu.addItem(withTitle: tr("macMenuZoom"), action: #selector(NSWindow.performZoom(_:)), keyEquivalent:"")
+        menu.addItem(withTitle: tr("macMenuMinimize"), action: #selector(NSWindow.performMiniaturize(_:)), keyEquivalent: "m")
+        menu.addItem(withTitle: tr("macMenuZoom"), action: #selector(NSWindow.performZoom(_:)), keyEquivalent: "")
 
         menu.addItem(NSMenuItem.separator())
 
-        let fullScreenMenuItem = menu.addItem(withTitle: "", action: #selector(NSWindow.toggleFullScreen(_:)), keyEquivalent:"f")
+        let fullScreenMenuItem = menu.addItem(withTitle: "", action: #selector(NSWindow.toggleFullScreen(_:)), keyEquivalent: "f")
         fullScreenMenuItem.keyEquivalentModifierMask = [.command, .control]
 
         return menu
-- 
2.54.0 (Apple Git-157)

