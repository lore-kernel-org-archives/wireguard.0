Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A48C606A332
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 09:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uArqraRH
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id a8b87c2e;
	Sat, 19 Dec 2026 08:59:48 +0000 (UTC)
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com
 [2a00:1450:4864:20::336])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 886e68ae
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Sat, 12 Dec 2026 17:14:04 +0000 (UTC)
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bc1c1fd5bfso16782265e9.1
 for <wireguard@lists.zx2c4.com>; Sat, 12 Dec 2026 09:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797095644; x=1797700444; darn=lists.zx2c4.com;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=7cyWA336+lw2HQnR6H7kpivaD2T2aNygEWfe0p5cpOU=;
 b=uArqraRHF9g3CNo9f4SzsVUleQUkdohuQ5Tyc8k1EVgkP2jMNj41WgzRfZ1KYVVPI0
 rOv92WlfgZQJtRy7p7mfJ+hsAGLhzQAEj8WVGx5CmSsm4+TlAUwmbV+vETRp73hoOCCH
 u8JSGGE90DQjftKaY+6+zdPQHyTsGdPtPEB0wBv7pT/tCIzE5TI9j27n0aOmBMPeW7Cz
 h3U5I015TqcVe7JtdTaOvM/uWgInkMxfMuJBgV099QFuCT8ghYNc5wXQCrmyHJo0eBt7
 eR+/62RqP1Rt7e5ZI7R14xG08Mxri0bEkXY2T+ptE8EoD8q+3oZrHna6l7SOjR5Xt8W6
 O3nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797095644; x=1797700444;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7cyWA336+lw2HQnR6H7kpivaD2T2aNygEWfe0p5cpOU=;
 b=ZpgBZEMCnjw8phEdAbrdY3AY86/6xeS7fpJh2WPmoV1/XE5QnN2u35VWbknrCUxRzb
 4EJucNwSNBE+OUwp2YuAQQK135e0lKFLPG9YAVGv2xgazpr7Du0caf9OU6dtBuOhqhsz
 L4o+IgdDANMflex4K9BirjuE7J93sBM88wvSJ9BdiZu7LscVNMkmST+2qX4my5Lf/5ab
 piG4XrNXurnpEBEbVWByKU5CdlXWsnurZPE/dK6OhkaLsqejaIzjp2vxyetCvMTWIGI6
 wlMUVJ4jbdAiA87IgNsKGHW+9DRElW5fekWwoaTWhqQgpiTHCFtCwn81E0kfJ0eP6vSw
 LA9A==
X-Gm-Message-State: APuU4Z/CnY7r6Z4v8lQmebuN3N7VCja3vd47kNDMg/l7TYqtmSuopDWY
 KNW2hAbO7MgmABUVXwZETwqjo5OMA82rCzp/2tZp0rqdQ4OI3+kPlk7F+ZYshofViYozqw==
X-Gm-Gg: AZFdTZeAHqx3/JkWZIIzK6v8Kp3CESsxE9D56qP4CTq0IxesmHgOK2aD0HOLQsTM2Hm
 l0Ak1tlgCHXT8fJ/ESBjREiihB7ziRvUgkM5U3kdHinzCNOiulDpquh5GyOh3YFjHofO59Fcbja
 BXK/CWv+6FXfZcyxMOAGIrf8AVt9ueO4hKdkBqT5NFWp/TNzaE9kKwPXKgF9yNm9QlcHRkSmksI
 5s5Xv5XgZJ7A3houdaJkzdVVkM3pmurS42Vj2Prjg/0l0Tj5Y1Y4UfHuVok/hao1ivgNgE2mlR5
 QzvxA4fJUVFmZu/qS8SRivmf+Z/mYC9PoM8LsFYOO+Af6tACs2opJ5IdO948zUyVF32DvlJ5d4Y
 AYQ0xuAC4HOjVdWzNGvPWj3ZaBHFTPqGGZqSJDljwDi60gFFK33pLUk9QWjMAi++ubAPV3l9bCC
 1yIKrwP5BnTCaHphIJY+ZwaYSuHhfkOzxygFmICJ/k+nhpnemylciVGbZLOZexxokUpkgpjJE7d
 VQ+rlmh/0vK8z1a0cN2V5ti6xdJIJXq/7n+H6uZDI9t1OutY73mHqxf1WSMtmfYQy2T1L5FlCpK
 650g0x74BsXAGx0JhtjiNzu+8hAcJXH6dbkeWm+J2x7ItYZsRdTZISDPODaZ+Vvi9A==
X-Received: by 2002:a05:600c:1991:b0:4bc:2d6f:cea5 with SMTP id
 5b1f17b1804b1-4bc36818c8fmr27297035e9.2.1797095643594; 
 Sat, 12 Dec 2026 09:14:03 -0800 (PST)
Received: from toolbx.petri.internal ([151.30.177.104])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e34290bac8sm14456862f8f.48.2026.12.12.09.14.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 09:14:03 -0800 (PST)
From: Giacomo Bersani <bersanig27@gmail.com>
To: wireguard@lists.zx2c4.com
Cc: Giacomo Bersani <bersanig27@gmail.com>
Subject: [PATCH wireguard-android] tunnel: avoid leaking wireguard-go devices
 when setState races
Date: Sat, 12 Dec 2026 18:14:00 +0100
Message-ID: <20261212171400.180613-1-bersanig27@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

GoBackend.setState() isn't synchronized. If two requests to bring a
tunnel up overlap, for example a double tap on the quick settings
tile, both start a wireguard-go device and only the second handle is
kept. The first device can't be turned off anymore. It keeps
handshaking with the peer using the same key, even after the tunnel
is turned off, and makes the real tunnel drop out once it is turned
back on.

Hold a lock for the whole state change, in the getters, and
VpnService.onDestroy(). Resolve endpoints before taking the lock, so
that DNS retries never block onDestroy() on the main thread.

Signed-off-by: Giacomo Bersani <bersanig27@gmail.com>
---
Reproduced on an emulator with a 3 second sleep before establish():
without this patch a second device stays alive after the tunnel is
turned off; with it, there is only ever one.
The bug can also be reproduced by repetedly tapping the quick settings
tile, without the need for an artificial wait.

Fix tested on an emulator and on a Samsung A52s.

Disclosure: the patch was written with the help of Claude Opus.
I encountered the bug during everyday usage of the app, likely due
to slow DNS.

---
 .../wireguard/android/backend/GoBackend.java  | 75 +++++++++++--------
 1 file changed, 44 insertions(+), 31 deletions(-)

diff --git a/tunnel/src/main/java/com/wireguard/android/backend/GoBackend.java b/tunnel/src/main/java/com/wireguard/android/backend/GoBackend.java
index 1b91aeda..4fa9221e 100644
--- a/tunnel/src/main/java/com/wireguard/android/backend/GoBackend.java
+++ b/tunnel/src/main/java/com/wireguard/android/backend/GoBackend.java
@@ -87,7 +87,7 @@ public final class GoBackend implements Backend {
      * @return A set of string values denoting names of running tunnels.
      */
     @Override
-    public Set<String> getRunningTunnelNames() {
+    public synchronized Set<String> getRunningTunnelNames() {
         if (currentTunnel != null) {
             final Set<String> runningTunnels = new ArraySet<>();
             runningTunnels.add(currentTunnel.getName());
@@ -103,7 +103,7 @@ public final class GoBackend implements Backend {
      * @return {@link State} associated with the given tunnel.
      */
     @Override
-    public State getState(final Tunnel tunnel) {
+    public synchronized State getState(final Tunnel tunnel) {
         return currentTunnel == tunnel ? State.UP : State.DOWN;
     }
 
@@ -114,7 +114,7 @@ public final class GoBackend implements Backend {
      * @return {@link Statistics} associated with the given tunnel.
      */
     @Override
-    public Statistics getStatistics(final Tunnel tunnel) {
+    public synchronized Statistics getStatistics(final Tunnel tunnel) {
         final Statistics stats = new Statistics();
         if (tunnel != currentTunnel || currentTunnelHandle == -1)
             return stats;
@@ -215,7 +215,14 @@ public final class GoBackend implements Backend {
      * @throws Exception Exception raised while changing tunnel state.
      */
     @Override
-    public State setState(final Tunnel tunnel, State state, @Nullable final Config config) throws Exception {
+    public State setState(final Tunnel tunnel, final State state, @Nullable final Config config) throws Exception {
+        if (config != null && (state == State.UP || (state == State.TOGGLE && getState(tunnel) == State.DOWN)))
+            resolveEndpoints(config, DNS_RESOLUTION_RETRIES);
+        return setStateLocked(tunnel, state, config);
+    }
+
+    private synchronized State setStateLocked(final Tunnel tunnel, State state, @Nullable final Config config)
+            throws Exception {
         final State originalState = getState(tunnel);
 
         if (state == State.TOGGLE)
@@ -240,6 +247,26 @@ public final class GoBackend implements Backend {
         return getState(tunnel);
     }
 
+    private static void resolveEndpoints(final Config config, final int attempts) throws Exception {
+        dnsRetry: for (int i = 0; i < attempts; ++i) {
+            // Pre-resolve IPs so they're cached when building the userspace string
+            for (final Peer peer : config.getPeers()) {
+                final InetEndpoint ep = peer.getEndpoint().orElse(null);
+                if (ep == null)
+                    continue;
+                if (ep.getResolved().orElse(null) == null) {
+                    if (i < attempts - 1) {
+                        Log.w(TAG, "DNS host \"" + ep.getHost() + "\" failed to resolve; trying again");
+                        Thread.sleep(1000);
+                        continue dnsRetry;
+                    } else
+                        throw new BackendException(Reason.DNS_RESOLUTION_FAILURE, ep.getHost());
+                }
+            }
+            break;
+        }
+    }
+
     private void setStateInternal(final Tunnel tunnel, @Nullable final Config config, final State state)
             throws Exception {
         Log.i(TAG, "Bringing tunnel " + tunnel.getName() + ' ' + state);
@@ -271,24 +298,7 @@ public final class GoBackend implements Backend {
                 return;
             }
 
-
-            dnsRetry: for (int i = 0; i < DNS_RESOLUTION_RETRIES; ++i) {
-                // Pre-resolve IPs so they're cached when building the userspace string
-                for (final Peer peer : config.getPeers()) {
-                    final InetEndpoint ep = peer.getEndpoint().orElse(null);
-                    if (ep == null)
-                        continue;
-                    if (ep.getResolved().orElse(null) == null) {
-                        if (i < DNS_RESOLUTION_RETRIES - 1) {
-                            Log.w(TAG, "DNS host \"" + ep.getHost() + "\" failed to resolve; trying again");
-                            Thread.sleep(1000);
-                            continue dnsRetry;
-                        } else
-                            throw new BackendException(Reason.DNS_RESOLUTION_FAILURE, ep.getHost());
-                    }
-                }
-                break;
-            }
+            resolveEndpoints(config, 1);
 
             // Build config
             final String goConfig = config.toWgUserspaceString();
@@ -378,7 +388,7 @@ public final class GoBackend implements Backend {
      * {@link android.net.VpnService} implementation for {@link GoBackend}
      */
     public static class VpnService extends android.net.VpnService {
-        @Nullable private GoBackend owner;
+        @Nullable private volatile GoBackend owner;
 
         public Builder getBuilder() {
             return new Builder();
@@ -392,15 +402,18 @@ public final class GoBackend implements Backend {
 
         @Override
         public void onDestroy() {
+            final GoBackend owner = this.owner;
             if (owner != null) {
-                final Tunnel tunnel = owner.currentTunnel;
-                if (tunnel != null) {
-                    if (owner.currentTunnelHandle != -1)
-                        wgTurnOff(owner.currentTunnelHandle);
-                    owner.currentTunnel = null;
-                    owner.currentTunnelHandle = -1;
-                    owner.currentConfig = null;
-                    tunnel.onStateChange(State.DOWN);
+                synchronized (owner) {
+                    final Tunnel tunnel = owner.currentTunnel;
+                    if (tunnel != null) {
+                        if (owner.currentTunnelHandle != -1)
+                            wgTurnOff(owner.currentTunnelHandle);
+                        owner.currentTunnel = null;
+                        owner.currentTunnelHandle = -1;
+                        owner.currentConfig = null;
+                        tunnel.onStateChange(State.DOWN);
+                    }
                 }
             }
             if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S)
-- 
2.56.1

