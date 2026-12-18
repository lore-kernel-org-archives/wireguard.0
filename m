Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CED4606A332
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 12:45:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qr84hroD
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id d2bdce8c;
	Sat, 19 Dec 2026 09:11:18 +0000 (UTC)
Received: from mail-pj1-x1029.google.com (mail-pj1-x1029.google.com
 [2607:f8b0:4864:20::1029])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 5e416335
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Fri, 18 Dec 2026 13:58:06 +0000 (UTC)
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3b4021b572dso1140622a91.2
 for <wireguard@lists.zx2c4.com>; Fri, 18 Dec 2026 05:58:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797602285; x=1798207085; darn=lists.zx2c4.com;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=zrN5rsXVyw0CbCS3YadEkjofxO/+52m5iHR51AqXusg=;
 b=qr84hroDibC8ofiPONKuXpDVU8OOOqftG+j4nj9OYmY/U+gr91D/tvHJvs3kGtHrIX
 8W999r8yrDgt5cmaAmcmzxkzfKMm2dCJvMir0YK6QK1Ajq+PhTabm4eCdw4oGhUuCTF6
 EV89hrmve56yz9mLWrZtpr1YOmQRLAdqMeiXJm5Ve3EJg/tsITf2oB4u0V6saM5dJd52
 f2DWCrmDlyrGHdfQaMyFI6t7P1awN4Ob37l6bYcxcUxeCwQ4MOd27+Sp7hfGKqkpScxP
 lntdCtULL0VgVEwyCc86Z1wBOP5M2o1F3dfhax24oIpFT31a4i3ole+7CvvwB22VBiM3
 7rMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797602285; x=1798207085;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=zrN5rsXVyw0CbCS3YadEkjofxO/+52m5iHR51AqXusg=;
 b=uyksKf3sN6t1RJKfAvy7BtoY73N10JCd1QqwYmjwC3m/zrxOdbBVDccMc7ynSb9rk0
 vLylWe+XWC3J9lk+W96fMyPDOSNLyx1n6+V705lyAfiMlQrK3AfR1lOA6yTcC/HTQaL1
 cNexHzO2au02I4Lgm7Ni5rb6Haq6NUIa3rpiJxLsdOOwoJzG7y8XDLhhoZvwe4IPje9E
 MxyAJUseJoKZEctOlbicIu6fHr1UdIyYupVEkY1hl6otdPuBegfDRhdh93Qult5GSf4k
 zRWTmFXMUbNHQHhg0e3b1ft80bi/w99BCD6vV1NG7HUCVDuXaIJ+7LEiuOUPzUM4HTWV
 LUPg==
X-Gm-Message-State: AB4q+uElcD/sYwNxAClgktz9WFl4G5UUovzF22wkoGaKgF4PAG0ggSoP
 JLW+I9m19vaeM7I71KUri0h2eiN5c2O4uge9z3zxhw8XyR0QVpaYBD+1H0zXszUV
X-Gm-Gg: AZFdTZep5tJAOHXs4q0a0FejGB6+yT7vqldAXzBgfDikwdanwK8OqfcIG+mm7U0MZAN
 43RPj0YKrdH/eSWp/TP4b8kRYM0Ptmrq5XdV/lY+K/l/DHUHbiRGU+M2EhdyqkUNPNdbcfncGuf
 0LHAuD4WOo7xduZW0tRihd8zsT0ZnfO0vdIZmUrq+PNm9VQVwkVKY3Ns+qw7/nwV4paT9NTjiXR
 5Y0YXg9gcyVlRB1yRvJusLHAODFPLdHgj+Uz2vKhisbdxC5te10euBN9U1o9zEAt6maPSvDmsc8
 J6gDYEIeo16D3JCRcbrerJa4j8YbcoqT1MWBEYCdelBJ9DqTvAl0F4IJtmuOl3uHT3g2JuZUXiM
 OMfkt6KiRe+q/k09rEEcJsEOgQQnJTm7Sdyl2cEyRlnOoUXpqDruhoCmDKPtsbkHODEmCYVx/hF
 FeHTanY2olp+QvM9nrPMClfhEPllewKb4Lj6keSexMYcJK4jKqac4c3d1DwLQKfRnHWPdLt0rlx
 w5saCqdPQmLOtoAdtK36k6LFjOlvYUI23ln/5+jwRd0/USpPVv34jtks8j9LW4Re6hrOJc+cQ2k
 KFTwfaR3EmT4FaDns9B4S9c+RgpfKHXYkoUNSTXQ6S6FTv0EWYuiz/zf4pHnpiG0FryvIwCK9Gk
 sHSRIMq4fKrgx18V4nYs4VHgYk0GsVuowq8VBcg==
X-Received: by 2002:a17:90b:1d45:b0:3b9:5ce0:fe90 with SMTP id
 98e67ed59e1d1-3b98f6d52cfmr2007602a91.64.1797602284875; 
 Fri, 18 Dec 2026 05:58:04 -0800 (PST)
Received: from ROG-FlowX13 ([76.28.208.182]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934ba4ccbsm21618574a91.8.2026.12.18.05.58.04
 for <wireguard@lists.zx2c4.com>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 05:58:04 -0800 (PST)
From: Sandeep Kaza <kvsc999@gmail.com>
To: wireguard@lists.zx2c4.com
Subject: [PATCH wireguard-tools 4/5] wg-quick: openbsd: save the nameservers
 resolvd has for the interface
Date: Fri, 18 Dec 2026 07:57:59 -0600
Message-ID: <20261218135800.2635-5-kvsc999@gmail.com>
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

Resolve the TODO in save_config. set_dns hands the nameservers to
resolvd(8) with `route nameserver`, and resolvd lists them in
/etc/resolv.conf as "nameserver ADDR # resolvd: IFACE", commented out
while unwind runs. Save those, so a change made with `route nameserver`
while the tunnel is up survives SaveConfig, as it does on Linux.

When there are none, for instance because resolvd is not running and
set_dns did nothing, keep the configured DNS entries rather than
dropping them.

Signed-off-by: Sandeep Kaza <kvsc999@gmail.com>
---
 src/wg-quick/openbsd.bash | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/src/wg-quick/openbsd.bash b/src/wg-quick/openbsd.bash
index de2efc6..0f8bdf7 100755
--- a/src/wg-quick/openbsd.bash
+++ b/src/wg-quick/openbsd.bash
@@ -344,15 +344,24 @@ set_config() {
 }
 
 save_config() {
-	local old_umask new_config current_config address network cmd
+	local old_umask new_config current_config address network cmd dns_re have_dns=0
 	new_config=$'[Interface]\n'
 	{ read -r _; while read -r _ _ network address _; do
 		[[ $network == *Link* ]] || new_config+="Address = $address"$'\n'
 	done } < <(netstat -I "$REAL_INTERFACE" -n -v)
-	# TODO: actually determine current DNS for interface
-	for address in "${DNS[@]}"; do
-		new_config+="DNS = $address"$'\n'
-	done
+	# resolvd(8) lists the nameservers proposed for an interface as
+	# "nameserver ADDR # resolvd: IFACE", commented out while unwind runs.
+	dns_re="^#?nameserver ([^ ]+) # resolvd: $REAL_INTERFACE\$"
+	while read -r address; do
+		[[ $address =~ $dns_re ]] || continue
+		new_config+="DNS = ${BASH_REMATCH[1]}"$'\n'
+		have_dns=1
+	done < /etc/resolv.conf
+	if [[ $have_dns -eq 0 ]]; then
+		for address in "${DNS[@]}"; do
+			new_config+="DNS = $address"$'\n'
+		done
+	fi
 	[[ -n $MTU ]] && new_config+="MTU = $MTU"$'\n'
 	[[ -n $TABLE ]] && new_config+="Table = $TABLE"$'\n'
 	[[ $SAVE_CONFIG -eq 0 ]] || new_config+=$'SaveConfig = true\n'
-- 
2.56.1.windows.2

