Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E75F606A32F
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 10:48:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=permerror header.d=gmail.com header.i=@gmail.com header.a=rsa-sha1 header.s=20260707 header.b=EvzI3NmO
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 730fb399;
	Sat, 19 Dec 2026 09:04:47 +0000 (UTC)
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [2a00:1450:4864:20::333])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 20ad52c9
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Fri, 11 Dec 2026 20:53:57 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bc28257948so12508675e9.3
 for <wireguard@lists.zx2c4.com>; Fri, 11 Dec 2026 12:53:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797022437; x=1797627237; darn=lists.zx2c4.com;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=N+YB9smsJxUwGZDDbrfzf8pZzbqTUWPM/DEn+EpXIrI=;
 b=EvzI3NmOwLNzHx8NtR1z2FuWa+OhF0HF+DPjUPASOL30TofCwtfU/uZRWr1mnLWsVI
 50ZUIHHLxRVFuuS8oQmaBSImWKEhnofQc2TRr+gjUu3WKJIJHi1JdVHByuW6ycs76Act
 9ddyXfhrwlDgx1v2eLHrCleOD2v6k7YorYE9JQBMVf8neKej7SDF4HDtgDAEaUIr4aL1
 MrRKwyUJn7VApSU1ug3tV6tg/WWW26JLIWN5EMJSZgExk+Bp68vndMLaUdZmMGwDLVMd
 T3N2g3hXUXph4kD/ssYKqIGsdTagRxfhtpDo1J+EuhDfVeEGDK/J7fCoitB4n5rPhTXe
 hRWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797022437; x=1797627237;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=N+YB9smsJxUwGZDDbrfzf8pZzbqTUWPM/DEn+EpXIrI=;
 b=2X2PQHMPFkwrqR59RZ6rjp9dVg8Sun3NWRcqp+S5/k/6veLITkzSgh0ZvzlXgZR9YV
 B3hmCyEFdJQgTQt0Ed3lwRPhA1volW8mT18jKJhVNC+UhzEsPyBGCxjVKg/ODM4NOeS2
 p3OtXfLVzevEzrczPh+ycGwZfD+mTS1zd11+TaRRH3EItWIYLUJyYiQxwBc2Ed4GOOmM
 jMzEhTAWpX6Ys5kqn+JIDq7L3jD3IPI7OLnbhGbQfSnnh71W8P7SnL6z6sI+keKLcqOU
 I5XrDEk0ld5wMI4h0+pWk+MyBlMc8OzAl4dA7GN7cRHsP+yPFikjFOjUgKNk9VIxyzT5
 YuLA==
X-Gm-Message-State: APuU4Z80x8K7GyTPj5OJlqEO43OnadIsX5zYIWJYpj9OnPMImGPo5YVO
 WxBchJdYQdF/YR94tIvlPIoQDdrQ06PcRewA32AFCTaO9QPEqldkn1STnMD/zNv8
X-Gm-Gg: AZFdTZdFQK8jTWO2P/F4EphglDO/FBYamu5zAys4j4NmNCsb2p9NRKICQeZ+/04BDOz
 z8l27FXh35spX7K4hkOGLCZFV8lf1JOSIKWIOOyj2sKHpY52WWNuUBhEvg3+xosYTTzMWebwOGO
 0+zHxkhjY8d5MNUdFy6eHJm79DlLXvaAJIbOi5jIoUzxy4Qcnn6MPGm4JIYev6tHcTiy13++zcu
 9NHTmU2vDyy3yUfmFwDiDrpU44idEBkKO67dN9/WdSWFC5TLA6vMzz1sxmJv5Ld4w2KEH1ZqiNH
 t42+brG0GFjyk1nWIfft8ZI7jm0QEUtjMnCv4AIIq20VAwsN9GqUopJMdjpxw2wuII/rgvE35Mb
 C6yYG3qUPR1zOOg/ozA/diwbpPFUMSsuGjVJKUc3jj2XDEIma4hvIzJBRd43PXVh5yS/NUGPpcO
 eoZe+d1G9pvZpkuqSrRtEJ8vYC3X4t0K6rqU6JsYOF84PKOAUaCfKAbnsfaS9cqo4XH93rxtHZx
 UOtMs/u5ilVa/tSDPwAY3iEorRmjqqYhXalcZRLcn7ElmyDaQrA83qPHufcVXnQwPQwzDo/j+Yh
 n+OXQZKnNDPL6U6G65HV6dsqBLPVVWsTjgd23eDiTmZ3h8DNAK3V45xjZzucB6X9iMl5QbpIVSq
 0d8ysYezRZBHacA==
X-Received: by 2002:a05:600c:5488:b0:4a2:392:9de2 with SMTP id
 5b1f17b1804b1-4bc27a3d99dmr79494835e9.28.1797022437158; 
 Fri, 11 Dec 2026 12:53:57 -0800 (PST)
Received: from localhost.localdomain ([2a0c:5a80:c30b:be01:202f:cfcd:77b:ec6c])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc27beed39sm105487125e9.1.2026.12.11.12.53.56
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 11 Dec 2026 12:53:56 -0800 (PST)
From: Yoandy Isse <yoandysse@gmail.com>
To: wireguard@lists.zx2c4.com
Cc: razvan.cremenescu@gmail.com
Subject: [PATCH wireguard-apple v2 2/7] macOS: make the tunnels list resizable
Date: Fri, 11 Dec 2026 21:53:46 +0100
Message-ID: <20261211205351.37143-3-yoandysse@gmail.com>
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

The tunnels list had a fixed width of 180 points, so long tunnel names
were truncated with no way to see them in full.

Put the list and the detail view in a split view with a draggable
divider. The list can be resized between 150 and 500 points, keeps its
width when the window is resized, and the chosen width is remembered
across launches.

Signed-off-by: Yoandy Isse <yoandysse@gmail.com>
---
Changes since v1:
- Use our own UserDefaults flag to decide whether to set the initial
  divider position, instead of reading the undocumented key AppKit
  uses internally for autosaveName (suggested by Razvan Cremenescu).

 .../ManageTunnelsRootViewController.swift     | 48 +++++++++++++++----
 .../TunnelsListTableViewController.swift      |  3 +-
 2 files changed, 40 insertions(+), 11 deletions(-)

diff --git a/Sources/WireGuardApp/UI/macOS/ViewController/ManageTunnelsRootViewController.swift b/Sources/WireGuardApp/UI/macOS/ViewController/ManageTunnelsRootViewController.swift
index 88eb8be..91c12f8 100644
--- a/Sources/WireGuardApp/UI/macOS/ViewController/ManageTunnelsRootViewController.swift
+++ b/Sources/WireGuardApp/UI/macOS/ViewController/ManageTunnelsRootViewController.swift
@@ -41,21 +41,49 @@ class ManageTunnelsRootViewController: NSViewController {
         let tunnelsListView = tunnelsListVC!.view
 
         addChild(tunnelsListVC!)
-        view.addSubview(tunnelsListView)
-        view.addSubview(tunnelDetailContainerView)
 
-        tunnelsListView.translatesAutoresizingMaskIntoConstraints = false
+        // The tunnels list and the detail view are separated by a draggable
+        // divider, so that long tunnel names can be shown in full. The list
+        // keeps its width when the window is resized, and the chosen width is
+        // remembered across launches.
+        let detailWrapperView = NSView()
+        detailWrapperView.addSubview(tunnelDetailContainerView)
         tunnelDetailContainerView.translatesAutoresizingMaskIntoConstraints = false
+        NSLayoutConstraint.activate([
+            tunnelDetailContainerView.topAnchor.constraint(equalTo: detailWrapperView.topAnchor),
+            tunnelDetailContainerView.bottomAnchor.constraint(equalTo: detailWrapperView.bottomAnchor),
+            tunnelDetailContainerView.leadingAnchor.constraint(equalTo: detailWrapperView.leadingAnchor, constant: centralSpacing),
+            tunnelDetailContainerView.trailingAnchor.constraint(equalTo: detailWrapperView.trailingAnchor),
+            detailWrapperView.widthAnchor.constraint(greaterThanOrEqualToConstant: 320)
+        ])
+
+        let splitView = NSSplitView()
+        splitView.isVertical = true
+        splitView.dividerStyle = .thin
+        splitView.addArrangedSubview(tunnelsListView)
+        splitView.addArrangedSubview(detailWrapperView)
+        splitView.setHoldingPriority(NSLayoutConstraint.Priority(260), forSubviewAt: 0)
+        splitView.setHoldingPriority(NSLayoutConstraint.Priority(250), forSubviewAt: 1)
+        view.addSubview(splitView)
 
+        splitView.translatesAutoresizingMaskIntoConstraints = false
         NSLayoutConstraint.activate([
-            tunnelsListView.topAnchor.constraint(equalTo: container.topAnchor),
-            tunnelsListView.bottomAnchor.constraint(equalTo: container.bottomAnchor),
-            tunnelsListView.leadingAnchor.constraint(equalTo: container.leadingAnchor),
-            tunnelDetailContainerView.topAnchor.constraint(equalTo: container.topAnchor),
-            tunnelDetailContainerView.bottomAnchor.constraint(equalTo: container.bottomAnchor),
-            tunnelDetailContainerView.leadingAnchor.constraint(equalTo: tunnelsListView.trailingAnchor, constant: centralSpacing),
-            tunnelDetailContainerView.trailingAnchor.constraint(equalTo: container.trailingAnchor)
+            splitView.topAnchor.constraint(equalTo: container.topAnchor),
+            splitView.bottomAnchor.constraint(equalTo: container.bottomAnchor),
+            splitView.leadingAnchor.constraint(equalTo: container.leadingAnchor),
+            splitView.trailingAnchor.constraint(equalTo: container.trailingAnchor)
         ])
+
+        // Set the initial width of the list only the first time, and let
+        // autosaveName restore the user's chosen width afterwards.
+        splitView.autosaveName = "ManageTunnelsSplitView"
+        let initialPositionKey = "ManageTunnelsSplitViewInitialPositionSet"
+        if !UserDefaults.standard.bool(forKey: initialPositionKey) {
+            UserDefaults.standard.set(true, forKey: initialPositionKey)
+            DispatchQueue.main.async {
+                splitView.setPosition(180, ofDividerAt: 0)
+            }
+        }
     }
 
     private func setTunnelDetailContentVC(_ contentVC: NSViewController) {
diff --git a/Sources/WireGuardApp/UI/macOS/ViewController/TunnelsListTableViewController.swift b/Sources/WireGuardApp/UI/macOS/ViewController/TunnelsListTableViewController.swift
index a6cc5c5..659c8eb 100644
--- a/Sources/WireGuardApp/UI/macOS/ViewController/TunnelsListTableViewController.swift
+++ b/Sources/WireGuardApp/UI/macOS/ViewController/TunnelsListTableViewController.swift
@@ -129,7 +129,8 @@ class TunnelsListTableViewController: NSViewController {
         ])
 
         NSLayoutConstraint.activate([
-            containerView.widthAnchor.constraint(equalToConstant: 180),
+            containerView.widthAnchor.constraint(greaterThanOrEqualToConstant: 150),
+            containerView.widthAnchor.constraint(lessThanOrEqualToConstant: 500),
             containerView.heightAnchor.constraint(greaterThanOrEqualToConstant: 120)
         ])
 
-- 
2.54.0 (Apple Git-157)

