Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9438B606A33B
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 11:32:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=permerror header.d=gmail.com header.i=@gmail.com header.a=rsa-sha1 header.s=20260707 header.b=oH/8OPas
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id edbefeee;
	Sat, 19 Dec 2026 09:04:53 +0000 (UTC)
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [2a00:1450:4864:20::335])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 3c1d788d
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Fri, 11 Dec 2026 20:54:04 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bc2bef5e0bso7323925e9.0
 for <wireguard@lists.zx2c4.com>; Fri, 11 Dec 2026 12:54:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797022444; x=1797627244; darn=lists.zx2c4.com;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4A7WdYCp5aFwRm9N501DSFZHqLhu5s9Bxg9hWyG3z2w=;
 b=oH/8OPashr0tdAqavp0BDGf2eCa2yygta95s+QEeMbMobEtwNar8JhlWRKlb2zZmKR
 O8tUznWtf8kNPa5whEvejMOBVIVYQA4CfmX0B3XDrWa355RFw1CpVmZ1bW6d8VHGTOJh
 bXqejCUzfenzmLdnD6kDVJry5oKKvilV6FfA+PoUpinwdBeE2YNN+p9bdhEll2UpkNzN
 jdCl7TbhoVwH5ndpLfza8mM5weHmrat/l8ZHzNYXxrIx4kZlpSC22RMIpBdyetHQFnyl
 4mvIpsX8qCcd1ys+7799X/DX0/Cbo1ANxYNXczmd9lnMhiExdSlTZHF2pimWGXBjZD2B
 JBtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797022444; x=1797627244;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=4A7WdYCp5aFwRm9N501DSFZHqLhu5s9Bxg9hWyG3z2w=;
 b=CCAGCD3HDIAFPLojWPmw9NEZsEDysur636Tqarizk/+NPguYKic0LMR9N2RVVlS8bB
 zCf+GJ7mFHFefo9chHf+TLvJxnWeTqBP/xlQGCzCQyVfAzB31fjc/MndUl4tIGq7R2Hs
 jlS9lE61pHzkWYuPhdj6i5v1Ya1QCeS7+M3WwpDxz9dYZKK9zjP9YiTaxSw8Xf6r6yNz
 Lk9sg3ezdegvCYTYCm7ne+XjFRsAGMcAgdBavspmGuSHODQn2qS4si8vKrXKQqVYyWiW
 XayA+FhFsFTJIDomjIxGTv/IOdXxg/oCflJe2Y4SwS8i8AyABeaeb/AgbOgSpVt/JRJD
 SZpA==
X-Gm-Message-State: APuU4Z+8Yz/s2IKG5AmjsBN15aRuYpPWLMQWorU9plJTbd9PdbiGdy2y
 rvox6CjsyU/yRCLyaeYNnT63rDmDinPam4NkZuaPWct3gZdWzA/eCw2/WAsc7wAJ
X-Gm-Gg: AZFdTZc0ENrh/vymBT8eoWqUbEGk+FQ/3rpJnkVORr5zGTUCQVGItTULeQSRcSaQNXr
 CgmAv+hUPzy95xpcPIqlxfsdEHJ2FgpWsfHjPMwb8bnpSlq9NqCT29nhS2sRMSyrrqGH5uEoDhw
 4xIOAB5Hv3n0YSvY1/gqwwljvRyTFT+yjDI62i5rM90DGc9E/Yd/wUMMqYTjgNFNYCQ9YsCsp3G
 fat2wWzs0w3kWYrmvoqV/+dZh3wCep+ARy0qwi/jkZL4EMqyIEtVzpo+If/ZL624YtvOjzRnGVi
 2Nk4n6UsG0PX3KJgstg3Xe+aUQHyLcc4kaeQiJ6wjIKkee92uukCfMFn+eWZ5wTbx/JDYiyLb7F
 CH3AmADNWIHT+RSLSKBPb6Oew6ALJnACu4KqyxpbAJLO72fyiW0TKwuy3V0lqkUTaqdKJTwbmkm
 M2ZQQFEuHFiKv3hU0SEXr/4B4Nkh1dMvhtQPW8yuleoDDB2edkdX5lotSNwYxv1VpvVmMMHLpgl
 mCUGlWzo/E4BRhF8qNI5j0ogg07zVMqTcDOMJygsUO6ZXlZIS8bihl8A5+Re+hd0CwUccOUsUGK
 BUmkjsHLpAaSxEEMapxi8hfS746w7pAXIUCcQE7FwMCPjqn0k3dJSInMVmGwhf+X/eJjC2cg0q1
 zy/EPjFJpKRBMAw==
X-Received: by 2002:a05:600c:34c8:b0:4bc:587:fd64 with SMTP id
 5b1f17b1804b1-4bc27b89375mr85842495e9.24.1797022444312; 
 Fri, 11 Dec 2026 12:54:04 -0800 (PST)
Received: from localhost.localdomain ([2a0c:5a80:c30b:be01:202f:cfcd:77b:ec6c])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc27beed39sm105487125e9.1.2026.12.11.12.54.03
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 11 Dec 2026 12:54:03 -0800 (PST)
From: Yoandy Isse <yoandysse@gmail.com>
To: wireguard@lists.zx2c4.com
Cc: razvan.cremenescu@gmail.com
Subject: [PATCH wireguard-apple v2 7/7] macOS: make removeButton lazy so its
 target is the view controller
Date: Fri, 11 Dec 2026 21:53:51 +0100
Message-ID: <20261211205351.37143-8-yoandysse@gmail.com>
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

removeButton is a stored property initialized with a closure that
passes `self` as the button's target. In a non-lazy stored property
initializer, `self` does not refer to the instance being initialized,
as SwiftLint's self_in_property_initialization rule points out.

Make it lazy, so that `self` is the view controller.

Signed-off-by: Yoandy Isse <yoandysse@gmail.com>
---
 .../macOS/ViewController/TunnelsListTableViewController.swift   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Sources/WireGuardApp/UI/macOS/ViewController/TunnelsListTableViewController.swift b/Sources/WireGuardApp/UI/macOS/ViewController/TunnelsListTableViewController.swift
index 659c8eb..ad35b14 100644
--- a/Sources/WireGuardApp/UI/macOS/ViewController/TunnelsListTableViewController.swift
+++ b/Sources/WireGuardApp/UI/macOS/ViewController/TunnelsListTableViewController.swift
@@ -40,7 +40,7 @@ class TunnelsListTableViewController: NSViewController {
         return button
     }()
 
-    let removeButton: NSButton = {
+    lazy var removeButton: NSButton = {
         let image = NSImage(named: NSImage.removeTemplateName)!
         let button = NSButton(image: image, target: self, action: #selector(handleRemoveTunnelAction))
         button.bezelStyle = .smallSquare
-- 
2.54.0 (Apple Git-157)

