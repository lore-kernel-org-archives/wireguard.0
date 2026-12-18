Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF51F606A32F
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 12:45:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKPX251q
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id a0546c7d;
	Sat, 19 Dec 2026 09:11:17 +0000 (UTC)
Received: from mail-pf1-x434.google.com (mail-pf1-x434.google.com
 [2607:f8b0:4864:20::434])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 6e335f62
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Fri, 18 Dec 2026 13:58:05 +0000 (UTC)
Received: by mail-pf1-x434.google.com with SMTP id
 d2e1a72fcca58-8c700d6cc0bso357150b3a.1
 for <wireguard@lists.zx2c4.com>; Fri, 18 Dec 2026 05:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797602284; x=1798207084; darn=lists.zx2c4.com;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=JEe6QXXF4/s1/Mh5gr9/OPq6aXJsZy5h7+4SW565YX4=;
 b=PKPX251qQH3JABwFVNM+zRC42MpvH3C6oQgM7BODFO3xse/opAu8+cUWdOOAfuPhaT
 nMlnD2wXfBAz1PZSfFEN6bjBVHfA27bmbR4cAm3SN9AIjCNVAiNrjZNp+NFPwWBpGt7j
 vTMpSz+aPn5/D9ntHOccczbYlSrcLHrgJfQSHY9lW/Z/UjI45bdxJ5gf1BF4eY4LQ0Gk
 qSbgYZg/scb2PkD4gOwu5WH0BEYN1ccAbtrmBoJAikuJb+ZFg5p6rKKvku/CqWxwfsk7
 eeU52yCroIq1AGY8FrEXLsUZo54a+EN4gphwRbh05h1ddtuiSscvlwRbxqChB/bs8BRn
 TxqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797602284; x=1798207084;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=JEe6QXXF4/s1/Mh5gr9/OPq6aXJsZy5h7+4SW565YX4=;
 b=zr6+7uT6i5CvoW5/QTc/DIZrVmIA1yxR2gd6/4dDcqRLPhPB4mbyRE5AMl32UH+6tb
 Tw5AVenFrXXMDJxC8Lenn6B7UJnna0TKUghM70yRJcKmnGGCyjY4AKe9mtBsJH+UV2Im
 oxVuGSohykcaxjI5uYXIPbRGav5QkJZ26DzBuGgyEJX5tBKjPgqx8L/ZKaJsiGOoWE3G
 ydbde1Qss+7HrJig76uv7D9gop3t6i4OGGtoSBKcufzA2yVDjlf0x5R/DWNtC8D/dci7
 SiCmW95o2DomlgZ3kExMZgviDVRQvC70FqK/XQr/3jVpqrrl3ZeKvud/4VGnYx6lRQMi
 HpOg==
X-Gm-Message-State: AB4q+uFqAjEjEruQUG4SxgXJfNnFTrBAIzAWLb+vrnNV/H3VqTMFc4EO
 y3KX72ylebViFZQrSsVeRJPYOtcFPbfmOdWBbkGuAbmwg48EixoQiGDK8Ui7Xnr5
X-Gm-Gg: AZFdTZfeM6O9H4iOUiIDJijJwQZetU5Q7mvrOYbrHaOmEld/ldwbGj2h7oW19y60zuL
 ImV58RyTvlfp8weJzaYCkE2gkJcr0XFFASsCcsPQz67PsXnwALPwodbpQuvL7S0KrMCqwX2E7yt
 8pk+VOF5/i7ormLAS9NvV5cnlWb7LRlNZzeq1abh6//pOQXqaxEl6nLsn7qydfqTsefUDUhq4o2
 8soq7MCTTlSPKdRhlR7HrpfqTKrvbVERm+Razvo4GR6ALad2nzPHqAU6R4ymjjlxVpkSE3rzmvh
 wcu8CaOV4wW4/shwlinvD/EBPj01fMRKzIAW6c77gf0ZRRtEWhlDToFPdudLZeP9DgsLLrxhsIV
 fL0+FLKXxjl8gq6RfRLj/pFGRRPX2t9TtLJ765kNQHdPEpl4U/17GvQ4PzjzeGRcps8CbztYFkU
 al3KPd8kbgZz6uy2ch6FKoqiz9wph70YOQSM8UHrrZ+ODdmCZyRRRWHCLZxPD6yvKPsSIFcaRaL
 +UjIPRXPQexrjuQ2eofO5xjqwy1enyCnAHg26Im8DJfzjq5Hz0v3T4BKYIesWxRqtT2qvh4Uwth
 UsXAh9R4ATbuV9Ezj+mxE7zKEccWotxualxudggV7/c5jeNAbpJCLXI0EwYPE0olyX2JVk3Oa5H
 YX4kzOiEY8P7sOxexxlFOc9m+VS8cufZ9HJCV0g==
X-Received: by 2002:a17:90b:2ecb:b0:3b0:9bfa:72ac with SMTP id
 98e67ed59e1d1-3b97013dd5bmr3097113a91.21.1797602283929; 
 Fri, 18 Dec 2026 05:58:03 -0800 (PST)
Received: from ROG-FlowX13 ([76.28.208.182]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934ba4ccbsm21618574a91.8.2026.12.18.05.58.03
 for <wireguard@lists.zx2c4.com>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 05:58:03 -0800 (PST)
From: Sandeep Kaza <kvsc999@gmail.com>
To: wireguard@lists.zx2c4.com
Subject: [PATCH wireguard-tools 2/5] wg-quick: darwin: base automatic MTU on
 the endpoints' routes
Date: Fri, 18 Dec 2026 07:57:57 -0600
Message-ID: <20261218135800.2635-3-kvsc999@gmail.com>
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

Resolve the TODO in set_mtu by using the algorithm freebsd.bash and
openbsd.bash already use: take the largest MTU among the interfaces
that route to the peers' endpoints, falling back to the interface of
the default route, then subtract 80. Previously darwin only looked at
the first IPv4 default route, so a tunnel whose endpoints are reached
over a different interface, or over IPv6, got the wrong MTU.

Keep darwin's check that only calls ifconfig when the MTU changes,
because set_mtu runs from the route monitor and setting the MTU itself
emits routing messages. Skip routes through the tunnel interface
itself: an endpoint can be routed through the tunnel before its direct
route exists, and counting the tunnel's own MTU would shrink it by 80
on every routing event.

Signed-off-by: Sandeep Kaza <kvsc999@gmail.com>
---
 src/wg-quick/darwin.bash | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/src/wg-quick/darwin.bash b/src/wg-quick/darwin.bash
index 0179afb..9aa8bda 100755
--- a/src/wg-quick/darwin.bash
+++ b/src/wg-quick/darwin.bash
@@ -171,19 +171,22 @@ add_addr() {
 }
 
 set_mtu() {
-	# TODO: use better set_mtu algorithm from freebsd.bash
-	local mtu=0 current_mtu=-1 destination netif defaultif
+	local mtu=0 current_mtu=-1 endpoint output family
 	if [[ -n $MTU ]]; then
 		cmd ifconfig "$REAL_INTERFACE" mtu "$MTU"
 		return
 	fi
-	while read -r destination _ _ netif _; do
-		if [[ $destination == default ]]; then
-			defaultif="$netif"
-			break
-		fi
-	done < <(netstat -nr -f inet)
-	[[ -n $defaultif && $(ifconfig "$defaultif") =~ mtu\ ([0-9]+) ]] && mtu="${BASH_REMATCH[1]}"
+	while read -r _ endpoint; do
+		[[ $endpoint =~ ^\[?([a-z0-9:.]+)\]?:[0-9]+$ ]] || continue
+		family=inet
+		[[ ${BASH_REMATCH[1]} == *:* ]] && family=inet6
+		output="$(route -n get "-$family" "${BASH_REMATCH[1]}" || true)"
+		[[ $output =~ interface:\ ([^ ]+)$'\n' && ${BASH_REMATCH[1]} != "$REAL_INTERFACE" && $(ifconfig "${BASH_REMATCH[1]}") =~ mtu\ ([0-9]+) && ${BASH_REMATCH[1]} -gt $mtu ]] && mtu="${BASH_REMATCH[1]}"
+	done < <(wg show "$REAL_INTERFACE" endpoints)
+	if [[ $mtu -eq 0 ]]; then
+		output="$(route -n get default || true)"
+		[[ $output =~ interface:\ ([^ ]+)$'\n' && ${BASH_REMATCH[1]} != "$REAL_INTERFACE" && $(ifconfig "${BASH_REMATCH[1]}") =~ mtu\ ([0-9]+) && ${BASH_REMATCH[1]} -gt $mtu ]] && mtu="${BASH_REMATCH[1]}"
+	fi
 	[[ $mtu -gt 0 ]] || mtu=1500
 	mtu=$(( mtu - 80 ))
 	[[ $(ifconfig "$REAL_INTERFACE") =~ mtu\ ([0-9]+) ]] && current_mtu="${BASH_REMATCH[1]}"
-- 
2.56.1.windows.2

