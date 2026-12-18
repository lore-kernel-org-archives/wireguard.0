Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11EC0606A32F
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 12:45:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J59VEtlz
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 583d0958;
	Sat, 19 Dec 2026 09:11:18 +0000 (UTC)
Received: from mail-pf1-x433.google.com (mail-pf1-x433.google.com
 [2607:f8b0:4864:20::433])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 4610ec8c
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Fri, 18 Dec 2026 13:58:06 +0000 (UTC)
Received: by mail-pf1-x433.google.com with SMTP id
 d2e1a72fcca58-8e62bd929acso1276197b3a.1
 for <wireguard@lists.zx2c4.com>; Fri, 18 Dec 2026 05:58:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797602285; x=1798207085; darn=lists.zx2c4.com;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=bLxOJFIPpxkxB6m0nQRlQ0eNXf3tQmnVTxOMC40693k=;
 b=J59VEtlzUrpfsgTO7wHIaHKXYvyy6D/P6W9HZUEKt0aqSjkmF6JQ4btKiqXIFgSEV9
 HC7w+5fXGqtI5cGre71bmW+TNOenmkr2yR1vldHnyWhWJEud9alh3iX2+FnSiB8I1UHQ
 jku6sFRlaY+bpaQgJbn4nlhzJhXonCWNSnAqZrtmBSiyxJx/SQsFFSCl8Aek1NZfNTUP
 xTbkMIHP1XsfJwjV9cvgGZB4j6kuW4/IwgetQlcayc4asIBfG56LqOtI54327ORqAybK
 ocs/MslP9CAXV9aJsnJoG0w+Li4asCbPBVmjrSr4/Hlu5UHwa1rIgji20+v29HRsbUB9
 ey/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797602285; x=1798207085;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=bLxOJFIPpxkxB6m0nQRlQ0eNXf3tQmnVTxOMC40693k=;
 b=AkCrlkqAJJa+u+ZXrsbXeYeH4OBC9wVC+VHgKj6gjNncnIQszm5M05dznPb0WhrTgm
 9nUOZywW2YcC/9iWVOfdYju7DNTfN++sDG2lLr5X954N+cpLzTYteHlGNOhQJxF+ch00
 zRtFgAvOn9gNkVi2vL1hZC4A5vLpOQLhXPTFCUP/W7MJ6665BWEi7TvNEogZpZys0gVO
 bVF1epX3U6i9NHVYwMkxlcghlqiDZJKSAHhcaHtEQkGLZEoXIukLIYaZP9TN6ub/uDnb
 RDPEO04L4+Xz2yTQdgK+3HtBFG0FwGP5kqBb9NG+nMwaW8K5k6a1guRbCNxADPPD9ONj
 Wzlg==
X-Gm-Message-State: AB4q+uGPIy9fm0gQ5Ty/I8rqjUCGcD0zrrhhyNL/6m35Iwc0anIGkmRh
 lUWU2AjI5t57kdCUVgIKkdpKqpN3g+rQJGlc2uSxZaOUJaJVpKDpQ5oqJV7DfPx+
X-Gm-Gg: AZFdTZd/knl103hi/IDxram8FGQLCY13/hDGt5v/PHkkPg7Fg7DxHwaz+dbf+xErQqB
 yNkuh9imTZUxv+XDlhHT406pC9tziGiRGnXZCe6edM4mvbyUyf8tCpyITMr+R/yYTbTPW229pfe
 FCra3dU49NkO0UYmOa6ZxHO1g+Xnb77UM0zsEFxn2nsVlnBUL0HVKjxPBdGB0lrSNUEwS6DtYuj
 VDUu0ddOUf8WgOqRMt1muhMHN162Wok+AFvGCnZJRt9X0aHXowYOySXt8JKi+pjzoBjUpYOUAe1
 Kkpmjy8tku11S+KMwXOV1pK6x3DWKa/hOYijyXEmdf7J2OaRAkamOsEXUXNcUYTYJaWCs/cFBq5
 M/UYyWRJagYeyQwtz0mVOyRnPa7OicmnnTKhjU7aQ1jhFkhFulCikVsXzgwfefg4u46VGBHGrsH
 8AhIb8WRx42jbOm596HKchnIrFG5r69vbgiyWsMJVNiOS7Mm+TN900f+UITBztoqytBI6XvGkKj
 WWdC7ErcuK3vs+2FNM63R3lusZbwOxSeF1U9B/B67Ciq9mt6VCgxFd+TwEJepewl1Ib3thqQjB+
 LSEF4gbmp2XqJiSwd6z8vQmRRcxklBCS1/osksG8ohpYgj+MbYvKMmqO2WCNs8pP/GJkMbbRvs9
 P12j7NnLhcNCURQtv
X-Received: by 2002:a17:90a:1648:b0:3b9:7576:354b with SMTP id
 98e67ed59e1d1-3b975763cb2mr3341284a91.39.1797602284369; 
 Fri, 18 Dec 2026 05:58:04 -0800 (PST)
Received: from ROG-FlowX13 ([76.28.208.182]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934ba4ccbsm21618574a91.8.2026.12.18.05.58.04
 for <wireguard@lists.zx2c4.com>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 05:58:04 -0800 (PST)
From: Sandeep Kaza <kvsc999@gmail.com>
To: wireguard@lists.zx2c4.com
Subject: [PATCH wireguard-tools 3/5] wg-quick: freebsd,
 openbsd: update automatic MTU from route monitor
Date: Fri, 18 Dec 2026 07:57:58 -0600
Message-ID: <20261218135800.2635-4-kvsc999@gmail.com>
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

Resolve the TODO in monitor_daemon: when no MTU is configured and the
interface is up, recompute the MTU on routing changes, as darwin does,
so the tunnel follows the endpoints when the network changes.

Only call ifconfig when the MTU actually changes, since setting it
emits routing messages that would otherwise wake the monitor forever,
and skip routes through the tunnel interface itself, which would
shrink the MTU by 80 on every routing event.

Signed-off-by: Sandeep Kaza <kvsc999@gmail.com>
---
 src/wg-quick/freebsd.bash | 14 ++++++++------
 src/wg-quick/openbsd.bash | 14 ++++++++------
 2 files changed, 16 insertions(+), 12 deletions(-)

diff --git a/src/wg-quick/freebsd.bash b/src/wg-quick/freebsd.bash
index d9f46a1..8213f52 100755
--- a/src/wg-quick/freebsd.bash
+++ b/src/wg-quick/freebsd.bash
@@ -182,7 +182,7 @@ add_addr() {
 }
 
 set_mtu() {
-	local mtu=0 endpoint output family
+	local mtu=0 current_mtu=-1 endpoint output family
 	if [[ -n $MTU ]]; then
 		cmd ifconfig "$INTERFACE" mtu "$MTU"
 		return
@@ -192,14 +192,16 @@ set_mtu() {
 		family=inet
 		[[ ${BASH_REMATCH[1]} == *:* ]] && family=inet6
 		output="$(route -n get "-$family" "${BASH_REMATCH[1]}" || true)"
-		[[ $output =~ interface:\ ([^ ]+)$'\n' && $(ifconfig "${BASH_REMATCH[1]}") =~ mtu\ ([0-9]+) && ${BASH_REMATCH[1]} -gt $mtu ]] && mtu="${BASH_REMATCH[1]}"
+		[[ $output =~ interface:\ ([^ ]+)$'\n' && ${BASH_REMATCH[1]} != "$INTERFACE" && $(ifconfig "${BASH_REMATCH[1]}") =~ mtu\ ([0-9]+) && ${BASH_REMATCH[1]} -gt $mtu ]] && mtu="${BASH_REMATCH[1]}"
 	done < <(wg show "$INTERFACE" endpoints)
 	if [[ $mtu -eq 0 ]]; then
 		output="$(route -n get default || true)"
-		[[ $output =~ interface:\ ([^ ]+)$'\n' && $(ifconfig "${BASH_REMATCH[1]}") =~ mtu\ ([0-9]+) && ${BASH_REMATCH[1]} -gt $mtu ]] && mtu="${BASH_REMATCH[1]}"
+		[[ $output =~ interface:\ ([^ ]+)$'\n' && ${BASH_REMATCH[1]} != "$INTERFACE" && $(ifconfig "${BASH_REMATCH[1]}") =~ mtu\ ([0-9]+) && ${BASH_REMATCH[1]} -gt $mtu ]] && mtu="${BASH_REMATCH[1]}"
 	fi
 	[[ $mtu -gt 0 ]] || mtu=1500
-	cmd ifconfig "$INTERFACE" mtu $(( mtu - 80 ))
+	mtu=$(( mtu - 80 ))
+	[[ $(ifconfig "$INTERFACE") =~ mtu\ ([0-9]+) ]] && current_mtu="${BASH_REMATCH[1]}"
+	[[ $mtu -eq $current_mtu ]] || cmd ifconfig "$INTERFACE" mtu "$mtu"
 }
 
 
@@ -286,7 +288,7 @@ monitor_daemon() {
 	trap 'del_routes; clean_temp; exit 0' INT TERM EXIT
 	exec >/dev/null 2>&1
 	exec 19< <(exec route -n monitor)
-	local event pid=$!
+	local event pid=$! up_re='flags=[0-9a-f]+<UP[,>]'
 	# TODO: this should also check to see if the endpoint actually changes
 	# in response to incoming packets, and then call set_endpoint_direct_route
 	# then too. That function should be able to gracefully cleanup if the
@@ -295,7 +297,7 @@ monitor_daemon() {
 		[[ $event == RTM_* ]] || continue
 		ifconfig "$INTERFACE" >/dev/null 2>&1 || break
 		[[ $AUTO_ROUTE4 -eq 1 || $AUTO_ROUTE6 -eq 1 ]] && set_endpoint_direct_route
-		# TODO: set the mtu as well, but only if up
+		[[ -z $MTU && $(ifconfig "$INTERFACE") =~ $up_re ]] && set_mtu
 	done
 	kill $pid) & disown
 }
diff --git a/src/wg-quick/openbsd.bash b/src/wg-quick/openbsd.bash
index 406a399..de2efc6 100755
--- a/src/wg-quick/openbsd.bash
+++ b/src/wg-quick/openbsd.bash
@@ -165,7 +165,7 @@ add_addr() {
 }
 
 set_mtu() {
-	local mtu=0 endpoint output family
+	local mtu=0 current_mtu=-1 endpoint output family
 	if [[ -n $MTU ]]; then
 		cmd ifconfig "$REAL_INTERFACE" mtu "$MTU"
 		return
@@ -175,14 +175,16 @@ set_mtu() {
 		family=inet
 		[[ ${BASH_REMATCH[1]} == *:* ]] && family=inet6
 		output="$(route -n get "-$family" "${BASH_REMATCH[1]}" || true)"
-		[[ $output =~ interface:\ ([^ ]+)$'\n' && $(ifconfig "${BASH_REMATCH[1]}") =~ mtu\ ([0-9]+) && ${BASH_REMATCH[1]} -gt $mtu ]] && mtu="${BASH_REMATCH[1]}"
+		[[ $output =~ interface:\ ([^ ]+)$'\n' && ${BASH_REMATCH[1]} != "$REAL_INTERFACE" && $(ifconfig "${BASH_REMATCH[1]}") =~ mtu\ ([0-9]+) && ${BASH_REMATCH[1]} -gt $mtu ]] && mtu="${BASH_REMATCH[1]}"
 	done < <(wg show "$REAL_INTERFACE" endpoints)
 	if [[ $mtu -eq 0 ]]; then
 		output="$(route -n get default || true)"
-		[[ $output =~ interface:\ ([^ ]+)$'\n' && $(ifconfig "${BASH_REMATCH[1]}") =~ mtu\ ([0-9]+) && ${BASH_REMATCH[1]} -gt $mtu ]] && mtu="${BASH_REMATCH[1]}"
+		[[ $output =~ interface:\ ([^ ]+)$'\n' && ${BASH_REMATCH[1]} != "$REAL_INTERFACE" && $(ifconfig "${BASH_REMATCH[1]}") =~ mtu\ ([0-9]+) && ${BASH_REMATCH[1]} -gt $mtu ]] && mtu="${BASH_REMATCH[1]}"
 	fi
 	[[ $mtu -gt 0 ]] || mtu=1500
-	cmd ifconfig "$REAL_INTERFACE" mtu $(( mtu - 80 ))
+	mtu=$(( mtu - 80 ))
+	[[ $(ifconfig "$REAL_INTERFACE") =~ mtu\ ([0-9]+) ]] && current_mtu="${BASH_REMATCH[1]}"
+	[[ $mtu -eq $current_mtu ]] || cmd ifconfig "$REAL_INTERFACE" mtu "$mtu"
 }
 
 
@@ -268,7 +270,7 @@ monitor_daemon() {
 	(trap 'del_routes; exit 0' INT TERM EXIT
 	exec >/dev/null 2>&1
 	exec 19< <(exec route -n monitor)
-	local event pid=$!
+	local event pid=$! up_re='flags=[0-9a-f]+<UP[,>]'
 	# TODO: this should also check to see if the endpoint actually changes
 	# in response to incoming packets, and then call set_endpoint_direct_route
 	# then too. That function should be able to gracefully cleanup if the
@@ -277,7 +279,7 @@ monitor_daemon() {
 		[[ $event == RTM_* ]] || continue
 		ifconfig "$REAL_INTERFACE" >/dev/null 2>&1 || break
 		[[ $AUTO_ROUTE4 -eq 1 || $AUTO_ROUTE6 -eq 1 ]] && set_endpoint_direct_route
-		# TODO: set the mtu as well, but only if up
+		[[ -z $MTU && $(ifconfig "$REAL_INTERFACE") =~ $up_re ]] && set_mtu
 	done
 	kill $pid) & disown
 }
-- 
2.56.1.windows.2

