Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CEFB606A685
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 10:52:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=permerror header.d=gmail.com header.i=@gmail.com header.a=rsa-sha1 header.s=20260707 header.b=pESwLZCu
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 23a8ea5d;
	Sat, 19 Dec 2026 09:04:47 +0000 (UTC)
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [2a00:1450:4864:20::32f])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id aa1e431c
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Fri, 11 Dec 2026 20:53:58 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bc2e1bbb7dso7982795e9.0
 for <wireguard@lists.zx2c4.com>; Fri, 11 Dec 2026 12:53:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797022438; x=1797627238; darn=lists.zx2c4.com;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sSaybqIA1tnQOxrF7ClsiDJEGFNKTaDBMMk0PFrLLEA=;
 b=pESwLZCufd1DD/TCW507VmXVT0CZM6GVEhZgpWRrfqOxjKylDtX3uJI05xOSyz/gvz
 v8OLzHDvJBlv0uodP2Ut1YwwE8U+ZG3F1ThWpBJrvEpnHbIucjbVXZo7O0xECnR8Hyqm
 ItZFcDCiQVx6F3pBcWZHDZ5nfulKB0d28DbOJuOlnD+9dPoyjnna3Qk/BQWZhUllOBh8
 1z9GdTVa412ayUvWxqm22YIThkcEyiv+bpaZoA2q58Z/PXgK88m9DbKdp8k0HDwPSehg
 H0S8cJ1hkL8Ql7hYz87pImtmcD3ohH1Z6fJsJWvBxv0TooFqB5/hN/9gWcEGTV0e765A
 axVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797022438; x=1797627238;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sSaybqIA1tnQOxrF7ClsiDJEGFNKTaDBMMk0PFrLLEA=;
 b=Nb8RDRLgaA3aIffP6l34rJGri0ENvH6ryYFiTPfF+z0ozMvVw/ouS4UGst+tydHSVQ
 sgxxgp0328drZgAl1UnAVGHB9dehpr+ozscNyybIM2//eVzeW+bA7UvVvjJC7EL+UT/w
 boy8vzmAReq9Tf34Kug84dG3WmHINpxQG5sWF03AJ+YUPg+sZ62dLGYoOc7t7kJQpUcl
 XOxnjP2AEozd++s+tNsYHPba8K+F2xWxhsDftUGJILpAkPG9DkyezPP/HyJuaRmf/Eh6
 8+4q88erIVnFrpIjvLe6F6adpKDThxuRFRAPYgzbNpAZwTnf7lHOrH2/hTBMdxNVxl9u
 YYrA==
X-Gm-Message-State: APuU4Z9TEasGYYW3UrFj/5j4MWPjZF2pXLSCZLkPSrbUfdifMAV7ev+S
 hnPISRDGaMUFrj5GWvikP/G4Iew/BLQ4/IoF2tEHSymmYE3JY5xgIQEkPbqCajLc
X-Gm-Gg: AZFdTZfZ0mbe5PRjkyO3ZlZu5qeWfrOpOoClTodraIcQ5LFlY0gXNmlcaP1ohPhHYQM
 idZY9JeBivJu/yYydBxfLbl5FM0h7vbvsRge6M+fgAG7B+WAVE5XsO2bek3vSNEBr+RMFRJ4EQW
 GIcoZ9VXFq5r/5J+RRULLiZCV8aO/KL3FxG90nctfR43MSP56zPLlIQjo64CobSJzfRHqDwWJfZ
 tvfrSPR56KqCF1fMZzsnBYHjm2PYdErBvYBC0XyyU8N+ukv6Rpw69nNyIvYoKA9jtOYSaq8QK9/
 QGiUgEiZ9CqC/4jo0f7COTOacvMtKSMV5nwijbyWd6enQ/fTBTcEAzq/A+Z80F+RL0Wak8JhOyY
 Q3lIxTJBRmJaqBqvmlRSL4J+kAQLDmgwdNaa0BNnWdDiYUCXVLrvAknf1lpR2qNwGBcRGRIPNPu
 GEHIpvC7o+m2mQsE3FjWSVmkRTgkHCp3LmCtaxg4aD1Cp+p26jzmqral5pUawfEY8vdywUiqfoM
 Yr1Os2SAbAAvEz2Zstp6cF0eWb6/i+CoGAZTsGrdmowbJmj+zWt3C7M8Db1KXDVG6xvHmKa51i7
 jFnf9YSYEGceRprwJwSiZIQtxU1Ytxc9fSh68vfOI7HR5SLoxp6294GQiSUmUjwLG1QNdsdBChI
 bjuU19kpVThtpgQ==
X-Received: by 2002:a05:600c:8011:b0:4bc:1bc5:6d79 with SMTP id
 5b1f17b1804b1-4bc27a17a59mr82486375e9.18.1797022438286; 
 Fri, 11 Dec 2026 12:53:58 -0800 (PST)
Received: from localhost.localdomain ([2a0c:5a80:c30b:be01:202f:cfcd:77b:ec6c])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc27beed39sm105487125e9.1.2026.12.11.12.53.57
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 11 Dec 2026 12:53:57 -0800 (PST)
From: Yoandy Isse <yoandysse@gmail.com>
To: wireguard@lists.zx2c4.com
Cc: razvan.cremenescu@gmail.com
Subject: [PATCH wireguard-apple v2 3/7] App: fall back to English for missing
 translations
Date: Fri, 11 Dec 2026 21:53:47 +0100
Message-ID: <20261211205351.37143-4-yoandysse@gmail.com>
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

When a key is missing from the current language's Localizable.strings,
NSLocalizedString returns the key itself, so untranslated strings show
up in the UI as raw keys such as "macFieldKey (Interface)" or
"macToggleStatusButtonEnableOnDemand".

Look the key up in the development language strings when the current
language lacks a translation, so that the English text is shown
instead. This affects every localization that lags behind Base.

Signed-off-by: Yoandy Isse <yoandysse@gmail.com>
---
 Sources/WireGuardApp/LocalizationHelper.swift | 26 +++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/Sources/WireGuardApp/LocalizationHelper.swift b/Sources/WireGuardApp/LocalizationHelper.swift
index fcf13a9..8c88e71 100644
--- a/Sources/WireGuardApp/LocalizationHelper.swift
+++ b/Sources/WireGuardApp/LocalizationHelper.swift
@@ -3,10 +3,32 @@
 
 import Foundation
 
+/// Bundle holding the development-language (English) strings, used when the
+/// current language lacks a translation, so that a missing translation shows
+/// the English text instead of the raw key.
+private let fallbackBundle: Bundle? = {
+    for name in ["Base", "en"] {
+        if let path = Bundle.main.path(forResource: name, ofType: "lproj"), let bundle = Bundle(path: path) {
+            return bundle
+        }
+    }
+    return nil
+}()
+
+private let missingTranslationMarker = "\u{0}__missing_translation__"
+
+private func localizedString(_ key: String) -> String {
+    let value = Bundle.main.localizedString(forKey: key, value: missingTranslationMarker, table: nil)
+    if value != missingTranslationMarker {
+        return value
+    }
+    return fallbackBundle?.localizedString(forKey: key, value: key, table: nil) ?? key
+}
+
 func tr(_ key: String) -> String {
-    return NSLocalizedString(key, comment: "")
+    return localizedString(key)
 }
 
 func tr(format: String, _ arguments: CVarArg...) -> String {
-    return String(format: NSLocalizedString(format, comment: ""), arguments: arguments)
+    return String(format: localizedString(format), arguments: arguments)
 }
-- 
2.54.0 (Apple Git-157)

