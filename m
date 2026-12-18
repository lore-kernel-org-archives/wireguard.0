Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99E9E606A32F
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 12:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xAmFemNM
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id bbc001b5;
	Sat, 19 Dec 2026 09:11:16 +0000 (UTC)
Received: from mail-pg1-x536.google.com (mail-pg1-x536.google.com
 [2607:f8b0:4864:20::536])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 4064ff58
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Fri, 18 Dec 2026 13:58:05 +0000 (UTC)
Received: by mail-pg1-x536.google.com with SMTP id
 41be03b00d2f7-ce1bf5f41deso827712a12.3
 for <wireguard@lists.zx2c4.com>; Fri, 18 Dec 2026 05:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797602284; x=1798207084; darn=lists.zx2c4.com;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=nRn0UxD1MHI8+wH+MMuO4oa4/jVdfN4v9g6i36+mCtU=;
 b=xAmFemNMC1F6Y/dG4Q/Ks5vtwKlW4+q7KKWlSJ3eyJ/iGzVlgT+CZ12fwATH1A8Er+
 n/3AwDsIwXX1n97HgzpnkXI8n4jcGjA/QQmwOujrEHVEtcRzPLiSSvbUvlRyFMQEOIbx
 iDZlLoeP7WnB5jgq0xWoax6mvTpZqOxCsNRLJdmf3F7gQHwr+9+1TQRU7Ts9/T5jiNBS
 QbUQOqbOu7g2gyVCdppetK7rvbVTwWDM5g/JHB5hEWjinMpgJAbe/MCpTRbHQseU2UdM
 VNQV19e7vq28MkIaNc2g/iMsklRcUXvi0tci2J84UxMYK4OfmxDUGKPg7iGH8uQAQdf3
 HDBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797602284; x=1798207084;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=nRn0UxD1MHI8+wH+MMuO4oa4/jVdfN4v9g6i36+mCtU=;
 b=U1tKuRbAvid34BzN0bPZvhvQlgLE1/FiT3zwPFcPhr08F2TGFYaGm3r2qHxOr646KN
 VQX4e1pMWk2FIoHkLjOsZl/tP/2BRc9N3Hr0V83iX2aGC/KVJimybXHUfml2FQ7uVu7E
 EiI0R/hpCGkfV0gtG5pamC3wMbBF7ffNWG5IEYid+CEVPz/mSI+/+/MHdJMKZgUj4WHi
 zj9f4a0Py2zSRa+9v1Mr158EllbEwvfyzu5owvmPE1RDcUxQofpWcGQ9VoKWyr4vIliA
 lFYEQCDf8Bftf82rKwl8Q0ad9uBoTSTeS6Sor4p3mj/9Ke5m9LGIfryj2mWMlaZYqrcF
 TjrA==
X-Gm-Message-State: AB4q+uGChw7maExfl+BB40tTKVpfQBBlBP07QsTuBUOSTNtpiNgGX0vK
 KQ0d67hR5WwsPPMwj3DOzd6t2myl/Grl/n6VTpXyqYXNzfHsxZqz4cKBQNpSadn8
X-Gm-Gg: AZFdTZcrCY0Bd7i/0CIhCiGI+Up+YyLsPTI1LmaqOF1cBiWbC5KFg8Zqo0pOYAjTrl2
 fRuB3h1Q/N447tDgxdKJiUa8TMK93uvLrfRaDWA5gSHIy7zf8DTIJJ+wG7X46mlSHYWvVSpZYz0
 jSIGEtIw1gHXAz0/WWiDbvVy2HYGEzNDE+TcR8t0FYz39/ImioTEpHmu/dn1Q+2jbijacd+TvEl
 s0W/Yl56S0myZUyORfvyDZtKTpINdc9fVcvwI0eyKzhCOnrMuz/fTCpiG7SbyloKfinmq7NyzB7
 l8kIpr6fxNbY9INuxXvlnOOSSJCcc4B6QSf0Yc9KX9bWf4w/jaI6V//9v+fWgR/peFo1Qq05Ygh
 pAuzmVkDrd7OOVroRhtp7a9pw3zcuZjqMWm6RaCW7Tx986U6zKLl0piSD44DUui5Kz5MNLFTxHu
 DOXkEOpOzHkhR3T1pFDAmrxfbCR5GQyF++VqFAfGa5toePOSlWhDs6mL/i3QC/iOVIDU0kb2Tte
 hl25Aq2XwUiW5gcu54Gd6e2QNtnKgc2HEaZ09q5NOhyg2Gch/1igH11TriaPecMlyqYEGb+sjkY
 YGzs3iGBXsAmoF56pmBmCN4ag2+yT3t92bvRlX6GvtSkyaKC91hbRhRZyoGqDD8uDLz2slBHMvq
 fxu87tmar6J4wTXDV
X-Received: by 2002:a17:90b:3b44:b0:3ae:6fda:78b1 with SMTP id
 98e67ed59e1d1-3b96ffd5bf9mr4754303a91.43.1797602283418; 
 Fri, 18 Dec 2026 05:58:03 -0800 (PST)
Received: from ROG-FlowX13 ([76.28.208.182]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934ba4ccbsm21618574a91.8.2026.12.18.05.58.03
 for <wireguard@lists.zx2c4.com>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 05:58:03 -0800 (PST)
From: Sandeep Kaza <kvsc999@gmail.com>
To: wireguard@lists.zx2c4.com
Subject: [PATCH wireguard-tools 1/5] wg-quick: freebsd,
 openbsd: read all of route get output for default MTU
Date: Fri, 18 Dec 2026 07:57:56 -0600
Message-ID: <20261218135800.2635-2-kvsc999@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261218135800.2635-1-kvsc999@gmail.com>
References: <20261218135800.2635-1-kvsc999@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 19 Dec 2026 09:11:02 +0000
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

When no endpoint yields a route, set_mtu falls back to the interface
of the default route. It reads the output of `route -n get default`
with read -r, which stops at the first line, "route to: default". The
"interface:" line comes later, so the fallback never matched and the
MTU always ended up as 1500 - 80, whatever the default interface's MTU.

Capture the whole output, as the endpoint loop above already does.

Signed-off-by: Sandeep Kaza <kvsc999@gmail.com>
---
 src/wg-quick/freebsd.bash | 2 +-
 src/wg-quick/openbsd.bash | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/src/wg-quick/freebsd.bash b/src/wg-quick/freebsd.bash
index a76638f..d9f46a1 100755
--- a/src/wg-quick/freebsd.bash
+++ b/src/wg-quick/freebsd.bash
@@ -195,7 +195,7 @@ set_mtu() {
 		[[ $output =~ interface:\ ([^ ]+)$'\n' && $(ifconfig "${BASH_REMATCH[1]}") =~ mtu\ ([0-9]+) && ${BASH_REMATCH[1]} -gt $mtu ]] && mtu="${BASH_REMATCH[1]}"
 	done < <(wg show "$INTERFACE" endpoints)
 	if [[ $mtu -eq 0 ]]; then
-		read -r output < <(route -n get default || true) || true
+		output="$(route -n get default || true)"
 		[[ $output =~ interface:\ ([^ ]+)$'\n' && $(ifconfig "${BASH_REMATCH[1]}") =~ mtu\ ([0-9]+) && ${BASH_REMATCH[1]} -gt $mtu ]] && mtu="${BASH_REMATCH[1]}"
 	fi
 	[[ $mtu -gt 0 ]] || mtu=1500
diff --git a/src/wg-quick/openbsd.bash b/src/wg-quick/openbsd.bash
index c1c0c65..406a399 100755
--- a/src/wg-quick/openbsd.bash
+++ b/src/wg-quick/openbsd.bash
@@ -178,7 +178,7 @@ set_mtu() {
 		[[ $output =~ interface:\ ([^ ]+)$'\n' && $(ifconfig "${BASH_REMATCH[1]}") =~ mtu\ ([0-9]+) && ${BASH_REMATCH[1]} -gt $mtu ]] && mtu="${BASH_REMATCH[1]}"
 	done < <(wg show "$REAL_INTERFACE" endpoints)
 	if [[ $mtu -eq 0 ]]; then
-		read -r output < <(route -n get default || true) || true
+		output="$(route -n get default || true)"
 		[[ $output =~ interface:\ ([^ ]+)$'\n' && $(ifconfig "${BASH_REMATCH[1]}") =~ mtu\ ([0-9]+) && ${BASH_REMATCH[1]} -gt $mtu ]] && mtu="${BASH_REMATCH[1]}"
 	fi
 	[[ $mtu -gt 0 ]] || mtu=1500
-- 
2.56.1.windows.2

