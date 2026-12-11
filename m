Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02194606A333
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 10:59:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=permerror header.d=gmail.com header.i=@gmail.com header.a=rsa-sha1 header.s=20260707 header.b=XjuGF653
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 944ffd10;
	Sat, 19 Dec 2026 09:04:51 +0000 (UTC)
Received: from mail-wr1-x42d.google.com (mail-wr1-x42d.google.com
 [2a00:1450:4864:20::42d])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 49437dd1
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Fri, 11 Dec 2026 20:54:03 +0000 (UTC)
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58c9aso876219f8f.0
 for <wireguard@lists.zx2c4.com>; Fri, 11 Dec 2026 12:54:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797022442; x=1797627242; darn=lists.zx2c4.com;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=d1lMFO9jdtC2ijNTPGuoUGzlhsoUGwFXacJ7H18M84o=;
 b=XjuGF653NrjGlRI2OKF0BtXL4Bd4G/ij3WkpsiuN9A9+JC6K8wv5/MpDJpYKEmM1Le
 k/7hUJR4taOshXg82c/MOzsXrXlNT6HZ7RjefupyR9C3zuDVxzdFztDePuqia/KM8GcL
 D0KwXm/VE7sZn5PiGUATqrL0W9xKbD8Y0tMaeta25i87RRcEkOfeLNi1QUbQdZuN4ale
 3Qex/2hBTL0G9UCfg3nl3bIMRJ1dSwDOeyFMFsWkhe7O0/lsc9gWyOX2Mv2niAlXRHqB
 K59B5bZa3PeoxVLB61kK4A0vulXMpDXnxEuBKMwUuPnRb9q9OUqF4xKyeneATHA9XNKK
 LptQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797022442; x=1797627242;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=d1lMFO9jdtC2ijNTPGuoUGzlhsoUGwFXacJ7H18M84o=;
 b=jzivLSFwqPP1LXgrFT9NGJSoxrxMM5E5CVulPeeEvd5I6tmQQ8rCs7/JxX9dj1QE24
 3ODSKZgKuj29tAPKP9LaO6eA+wiDQ9buahK3VkeUr3zARFNAMWMTL7ckG8S2jpnAyYzV
 o6AFbK0U/VBkBQMnIceFXx7p3dV8JuvH5/9B4Id8f1MiyPjT4kwCi+AEopQks8aY4uF3
 k+QA0Q5r5a98vxujoRe1Y4qIyaT5UPI5Da1rL7/aoDwQICm71WAtzRJgZ8cZ659Mv9JX
 GhXnbX/ziHZ54F78VYkw2SlNR3eLWueQtqwi+eWXAuISDxrLNcrqNUOpu0tInya57/xB
 fNQg==
X-Gm-Message-State: APuU4Z/Zi5gIFjkI4lpedITo07iW3kSHnzejWkP0PWydnoIF+kjnpyXx
 dD6ACerJ+bdYsznxKcx9bKBDGnD5S1wvhZfvsg45mgAVU2sWYztzUnNQ7JR9MzUd
X-Gm-Gg: AZFdTZfNv6ZHXTYHT3IACGac7vzJO5etvFAbTN+78ybxu/kJHHzXUp3EFPAMz29jZjc
 Mw/RzIHE5p5S2TjyXe50dws/9jvwZngIDl0HpgQJI52QA+YFwUvln/jIPYBQk8aKA3XpcKXXaWf
 Qpoe+F80A9Nf7ReMT9vKE1kkCjiuffRPkR2YdRf2ELsBvPCtHNMFVhBUQUHKW/LmFX4h+PXWCqk
 XtTs9GbpLZcrgmazOL+ovoSXE2UOtZHC99RwzSaE4jjBxKucn5vuCS3j+voHGkUUg676pwR0/w9
 9a23itjzTw9SShcfr/acZzyNaSOU7m2ufq2LKfdFJcfbOs9BJ80LiiDsgQVj5TPEdyz8uimILZI
 MJ0quY2D81943BXswKeqW7rP/HPjPyeXKLczLYw9VB9kmcbdg1eEKKwQmIRX/TjLbalmv5Ulfeb
 /3j5Drjt9rKYDMVbavoqXyCoAXkwVY5GgnhVhXXmygI1rH1zUoAgClB066K46tDj4XvUUMvhTi8
 hF/xJEFd2STTLZt6jQn+AxTPi0EquQZSRhK8YKeQ10ckA7GnDx36O3gnHe0poHPYlkpe3NsJVXV
 Fl1j2u7h0ks21+qobQ4BcGF1Dk5KEZZ2Azv3oDrIOH+sI+5jyfQJQOl5pu1vKj+trSE5lgnyZLO
 nor2aTHawEn0O1g==
X-Received: by 2002:a05:600d:8645:20b0:4bc:2406:bfc3 with SMTP id
 5b1f17b1804b1-4bc279f8e61mr61846735e9.8.1797022442360; 
 Fri, 11 Dec 2026 12:54:02 -0800 (PST)
Received: from localhost.localdomain ([2a0c:5a80:c30b:be01:202f:cfcd:77b:ec6c])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc27beed39sm105487125e9.1.2026.12.11.12.54.00
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 11 Dec 2026 12:54:00 -0800 (PST)
From: Yoandy Isse <yoandysse@gmail.com>
To: wireguard@lists.zx2c4.com
Cc: razvan.cremenescu@gmail.com
Subject: [PATCH wireguard-apple v2 5/7] macOS: add a language menu
Date: Fri, 11 Dec 2026 21:53:49 +0100
Message-ID: <20261211205351.37143-6-yoandysse@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211205351.37143-1-yoandysse@gmail.com>
References: <20261211205351.37143-1-yoandysse@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

The app always follows the system language, and the only way to run it
in another language is the per-app setting buried in System Settings.

Add a Language submenu to the application menu, listing "System
Default" and every localization shipped in the bundle by its native
name. The choice is stored in the app's AppleLanguages default, which
is the same setting System Settings uses, so both stay in sync. Since
the new language only applies after a relaunch, offer to relaunch the
app; active tunnels run in the network extension and stay up.

Signed-off-by: Yoandy Isse <yoandysse@gmail.com>
---
 .../Base.lproj/Localizable.strings            | 10 ++
 Sources/WireGuardApp/UI/macOS/MainMenu.swift  | 93 +++++++++++++++++++
 .../WireGuardApp/es.lproj/Localizable.strings | 10 ++
 3 files changed, 113 insertions(+)

diff --git a/Sources/WireGuardApp/Base.lproj/Localizable.strings b/Sources/WireGuardApp/Base.lproj/Localizable.strings
index f181953..6b45c1c 100644
--- a/Sources/WireGuardApp/Base.lproj/Localizable.strings
+++ b/Sources/WireGuardApp/Base.lproj/Localizable.strings
@@ -452,3 +452,13 @@
 // Donation
 
 "donateLink" = "♥ Donate to the WireGuard Project";
+
+
+// Language menu
+
+"macMenuLanguage" = "Language";
+"macMenuLanguageSystem" = "System Default";
+"macAlertLanguageChangedTitle" = "Language changed";
+"macAlertLanguageChangedInfo" = "WireGuard needs to be relaunched to use the new language. Active tunnels will stay connected.";
+"macAlertLanguageRelaunchNow" = "Relaunch Now";
+"macAlertLanguageRelaunchLater" = "Later";
diff --git a/Sources/WireGuardApp/UI/macOS/MainMenu.swift b/Sources/WireGuardApp/UI/macOS/MainMenu.swift
index 92fca4b..606ceb2 100644
--- a/Sources/WireGuardApp/UI/macOS/MainMenu.swift
+++ b/Sources/WireGuardApp/UI/macOS/MainMenu.swift
@@ -36,6 +36,9 @@ class MainMenu: NSMenu {
         menu.addItem(withTitle: tr("macMenuViewLog"),
                      action: #selector(TunnelsListTableViewController.handleViewLogAction), keyEquivalent: "")
 
+        let languageMenuItem = menu.addItem(withTitle: tr("macMenuLanguage"), action: nil, keyEquivalent: "")
+        menu.setSubmenu(LanguageMenu.shared.makeMenu(), for: languageMenuItem)
+
         menu.addItem(NSMenuItem.separator())
 
         let hideMenuItem = menu.addItem(withTitle: tr("macMenuHideApp"),
@@ -124,6 +127,96 @@ class MainMenu: NSMenu {
     }
 }
 
+/// Lets the user pick the app's language independently of the system
+/// language. The choice is stored in the app's `AppleLanguages` default,
+/// the same setting macOS uses for per-app languages in System Settings,
+/// and takes effect after the app is relaunched.
+class LanguageMenu: NSObject {
+    static let shared = LanguageMenu()
+
+    private static let appleLanguagesKey = "AppleLanguages"
+
+    /// Localizations shipped in the app bundle, sorted by their native name.
+    private var availableLanguages: [(code: String, name: String)] {
+        // English lives in Base.lproj, so make sure it is offered.
+        var codes = Set(Bundle.main.localizations.filter { $0 != "Base" })
+        codes.insert("en")
+        return codes
+            .map { code -> (code: String, name: String) in
+                let locale = Locale(identifier: code)
+                let name = locale.localizedString(forIdentifier: code) ?? code
+                return (code, name.prefix(1).uppercased() + name.dropFirst())
+            }
+            .sorted { $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedAscending }
+    }
+
+    /// The language explicitly chosen for this app, or nil when following the system.
+    private var selectedLanguage: String? {
+        guard UserDefaults.standard.persistentDomain(forName: Bundle.main.bundleIdentifier ?? "")?[Self.appleLanguagesKey] != nil else {
+            return nil
+        }
+        return (UserDefaults.standard.array(forKey: Self.appleLanguagesKey) as? [String])?.first
+    }
+
+    func makeMenu() -> NSMenu {
+        let menu = NSMenu(title: tr("macMenuLanguage"))
+        let selected = selectedLanguage
+
+        let systemItem = menu.addItem(withTitle: tr("macMenuLanguageSystem"), action: #selector(languageSelected(_:)), keyEquivalent: "")
+        systemItem.target = self
+        systemItem.representedObject = nil
+        systemItem.state = selected == nil ? .on : .off
+
+        menu.addItem(NSMenuItem.separator())
+
+        for language in availableLanguages {
+            let item = menu.addItem(withTitle: language.name, action: #selector(languageSelected(_:)), keyEquivalent: "")
+            item.target = self
+            item.representedObject = language.code
+            item.state = selected == language.code ? .on : .off
+        }
+        return menu
+    }
+
+    @objc private func languageSelected(_ sender: NSMenuItem) {
+        let code = sender.representedObject as? String
+        guard code != selectedLanguage else { return }
+
+        if let code = code {
+            UserDefaults.standard.set([code], forKey: Self.appleLanguagesKey)
+        } else {
+            UserDefaults.standard.removeObject(forKey: Self.appleLanguagesKey)
+        }
+        UserDefaults.standard.synchronize()
+
+        if let menu = sender.menu {
+            for item in menu.items {
+                item.state = (item.representedObject as? String) == code && !item.isSeparatorItem ? .on : .off
+            }
+        }
+
+        let alert = NSAlert()
+        alert.messageText = tr("macAlertLanguageChangedTitle")
+        alert.informativeText = tr("macAlertLanguageChangedInfo")
+        alert.addButton(withTitle: tr("macAlertLanguageRelaunchNow"))
+        alert.addButton(withTitle: tr("macAlertLanguageRelaunchLater"))
+        NSApp.activate(ignoringOtherApps: true)
+        if alert.runModal() == .alertFirstButtonReturn {
+            relaunch()
+        }
+    }
+
+    /// Relaunch the app. Active tunnels run in the network extension and stay up.
+    private func relaunch() {
+        let bundlePath = Bundle.main.bundlePath
+        let task = Process()
+        task.executableURL = URL(fileURLWithPath: "/bin/sh")
+        task.arguments = ["-c", "sleep 1; /usr/bin/open \"$0\"", bundlePath]
+        try? task.run()
+        NSApp.terminate(nil)
+    }
+}
+
 @objc protocol UndoActionRespondable {
     func undo(_ sender: AnyObject)
     func redo(_ sender: AnyObject)
diff --git a/Sources/WireGuardApp/es.lproj/Localizable.strings b/Sources/WireGuardApp/es.lproj/Localizable.strings
index d47ef71..b7f9b0c 100644
--- a/Sources/WireGuardApp/es.lproj/Localizable.strings
+++ b/Sources/WireGuardApp/es.lproj/Localizable.strings
@@ -420,3 +420,13 @@
 "macConfirmAndQuitInfoWithActiveTunnel (%@)" = "Si cierras el gestor de túneles, WireGuard seguirá disponible desde el icono de la barra de menús.\n\nTen en cuenta que si sales completamente de WireGuard, el túnel activo ('%@') seguirá activo hasta que lo desactives desde esta aplicación o desde el panel Red de Ajustes del Sistema.";
 "macAppStoreUpdatingAlertInfoWithOnDemand (%@)" = "Desactiva el modo bajo demanda del túnel ‘%@’, desactívalo y continúa con la actualización en la App Store.";
 "macAppStoreUpdatingAlertInfoWithoutOnDemand (%@)" = "Desactiva el túnel ‘%@’ y continúa con la actualización en la App Store.";
+
+
+// Language menu
+
+"macMenuLanguage" = "Idioma";
+"macMenuLanguageSystem" = "Predeterminado del sistema";
+"macAlertLanguageChangedTitle" = "Idioma cambiado";
+"macAlertLanguageChangedInfo" = "Hay que reiniciar WireGuard para usar el nuevo idioma. Los túneles activos seguirán conectados.";
+"macAlertLanguageRelaunchNow" = "Reiniciar ahora";
+"macAlertLanguageRelaunchLater" = "Más tarde";
-- 
2.54.0 (Apple Git-157)

