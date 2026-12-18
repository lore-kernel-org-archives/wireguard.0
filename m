Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 812E9606A33C
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 12:45:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U/6b6NjR
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id ced6e637;
	Sat, 19 Dec 2026 09:11:19 +0000 (UTC)
Received: from mail-pf1-x435.google.com (mail-pf1-x435.google.com
 [2607:f8b0:4864:20::435])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 8b928e92
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Fri, 18 Dec 2026 13:58:07 +0000 (UTC)
Received: by mail-pf1-x435.google.com with SMTP id
 d2e1a72fcca58-8e23e2f6fb2so873056b3a.1
 for <wireguard@lists.zx2c4.com>; Fri, 18 Dec 2026 05:58:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797602286; x=1798207086; darn=lists.zx2c4.com;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=FhKR21Pc4G6qoV7mNHufgcPSfoj5Ak3hOS4a/8XGS9g=;
 b=U/6b6NjRvvRnWM1ReN6HCjPwLsXJ7YzAHBe/Mnz/hEM7FbazR2Scpkv1zp+qPiQXom
 Igp7DQesvWWZFEdSELPvNstYYHMTXXtMUzZv5DEFfwN0uxkEGIfWh0ON9Tczk9baelC+
 KNHmhzCNIw14p9kdZPcxqPCkU6Hko+yv5g8mAh5dn51nrV8vaN3ZX5D/Gj5IlwzcOIRv
 lo/Hr1b9Etf2+z5Dg0NOFY0qvokH8coER3u9Tm5bd34IBwxtZgYrWpUkIlctsib82Tmn
 EHd4VXkIGsgu9OYfQeEStrfekANGoYA7/EjyFY9lQs9vM8VbiHOF1HfDA2jJ0D+xjCP4
 S+vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797602286; x=1798207086;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=FhKR21Pc4G6qoV7mNHufgcPSfoj5Ak3hOS4a/8XGS9g=;
 b=w5oFeosFigFQmfYh3Nyxte1WcmuNX0eLfHr22zwxJyHqMSMWbBK+33IPnckOGxqjlp
 BONHQZWL4Pbi5rtv+jue/1T99hdnxXC8+Gx6syztZjaD2UhEBtxv+PqjVv6Sdqjwi8Yt
 zm/aB2N3rKwLJt7ukjJ4mVCUh0lStwgwZmDXkmLNf0++HpAwX3B/2PnRD4W1ruhXzxg1
 ZbBWJ1aZfFb4sH95D0mIRlgH704473kBATu+bP8P88JhBA1IP+cU0irG2j5osXsli9qr
 gdTv8mfX4wLOntXtTLdEIJjB2Q6mI32P+5hEaYpsXoBednUy90HAOYoP+Lrm04z8rYia
 zi5Q==
X-Gm-Message-State: AB4q+uFxGei41MU91AH8CwkwXyo9UfrtLLgwRlLZRqd6I1ppXFmzaoeY
 HcOzbqbgMOZQdKhpZ1XC6tlJKyQ1lxHhUW1nL76oFq/33TvuMrhRD3soXR1yShON
X-Gm-Gg: AZFdTZekWu/rQ7uWoICX+iFUgVuAMRj2Dk0G5sf0kTipE1a2AlR/JoqRbbPNsd6pyqX
 Rd3O6iBQ5LqkUejjciz6TQ2nmA8bFwjkYDi4+MsyOigZncmac5CECg25eWIcMppo1MeVYgb9lon
 bOhwDoZRao5PnO/7ByObifCx8uXo3r/3rq/2vW/KfPYxg+Nckce6g+nsu3rQKOwOFJk03Op1vGq
 Yn9Ti7+TXamU5ExoNhwIea+rmLW4yvvWpWpDpp2mkN5hf7pR/UGVi0LsS4T/9yRikNgebnTntEf
 JQ5QyDWMynPqUUum5X+rdohFsbizUcW/167yH8W2fyoe6UhE0tE52VtCKsSguOpQaBlvhpB2OL2
 tL3dQ5b+NarR7wy5YNi8yRgG2HNAp2b7wQaetoUd4qYhIAVty1Z3SXmzArYgyLl8+TBJAFkuvYK
 pP6MhyQtTzyVqSaz0Hdt5vjZPmh8h20IJ/2s8vKSWLX2tL+95tIdADpttbQpx0MptQeB7O1Y3m+
 s7Bc1e+R0BqBFPe189KwVwBa0sKH6ZnzcV98dayL8UwXN5vLixKzQqbPPzwTp5W2wLC3cpWDE8D
 C1Kho+0h5r6gh8x0HVKdBQa/47fNZdtMBeeBVrqtqto1AWpYxtYyx3knlHp6IxmbatZGW8ExqCP
 SHjcHPmglcIW42ARl
X-Received: by 2002:a17:90b:3946:b0:3ac:4e18:238c with SMTP id
 98e67ed59e1d1-3b98f6cee99mr1535606a91.49.1797602285336; 
 Fri, 18 Dec 2026 05:58:05 -0800 (PST)
Received: from ROG-FlowX13 ([76.28.208.182]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934ba4ccbsm21618574a91.8.2026.12.18.05.58.05
 for <wireguard@lists.zx2c4.com>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 05:58:05 -0800 (PST)
From: Sandeep Kaza <kvsc999@gmail.com>
To: wireguard@lists.zx2c4.com
Subject: [PATCH wireguard-tools 5/5] wg-quick: keep DNS search domains when
 saving config
Date: Fri, 18 Dec 2026 07:58:00 -0600
Message-ID: <20261218135800.2635-6-kvsc999@gmail.com>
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

Since 7f236c7 ("wg-quick: support dns search domains"), non-address
DNS entries are used as search domains, but save_config was not
updated, so `SaveConfig = true` dropped them from the file on every
`wg-quick down`.

On Linux and FreeBSD, read the "search" line back from resolvconf
alongside the nameservers. On Darwin and OpenBSD there is nothing that
lists search domains per interface, so write out the configured ones.

Signed-off-by: Sandeep Kaza <kvsc999@gmail.com>
---
 src/wg-quick/darwin.bash  | 2 +-
 src/wg-quick/freebsd.bash | 1 +
 src/wg-quick/linux.bash   | 1 +
 src/wg-quick/openbsd.bash | 3 +++
 4 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/src/wg-quick/darwin.bash b/src/wg-quick/darwin.bash
index 9aa8bda..850b6f3 100755
--- a/src/wg-quick/darwin.bash
+++ b/src/wg-quick/darwin.bash
@@ -383,7 +383,7 @@ save_config() {
 		[[ $address =~ inet6?\ ([^ ]+) ]] && new_config+="Address = ${BASH_REMATCH[1]}"$'\n'
 	done < <(ifconfig "$REAL_INTERFACE")
 	# TODO: actually determine current DNS for interface
-	for address in "${DNS[@]}"; do
+	for address in "${DNS[@]}" "${DNS_SEARCH[@]}"; do
 		new_config+="DNS = $address"$'\n'
 	done
 	[[ -n $MTU ]] && new_config+="MTU = $MTU"$'\n'
diff --git a/src/wg-quick/freebsd.bash b/src/wg-quick/freebsd.bash
index 8213f52..2c5d9b8 100755
--- a/src/wg-quick/freebsd.bash
+++ b/src/wg-quick/freebsd.bash
@@ -354,6 +354,7 @@ save_config() {
 	done } < <(netstat -I "$INTERFACE" -n -W -f inet6)
 	while read -r address; do
 		[[ $address =~ ^nameserver\ ([a-zA-Z0-9_=+:%.-]+)$ ]] && new_config+="DNS = ${BASH_REMATCH[1]}"$'\n'
+		[[ $address =~ ^search\ (.+)$ ]] && new_config+="DNS = ${BASH_REMATCH[1]// /, }"$'\n'
 	done < <(resolvconf -l "$INTERFACE" 2>/dev/null)
 	[[ -n $MTU ]] && new_config+="MTU = $MTU"$'\n'
 	[[ -n $TABLE ]] && new_config+="Table = $TABLE"$'\n'
diff --git a/src/wg-quick/linux.bash b/src/wg-quick/linux.bash
index 18e266c..0506e0e 100755
--- a/src/wg-quick/linux.bash
+++ b/src/wg-quick/linux.bash
@@ -261,6 +261,7 @@ save_config() {
 	done
 	while read -r address; do
 		[[ $address =~ ^nameserver\ ([a-zA-Z0-9_=+:%.-]+)$ ]] && new_config+="DNS = ${BASH_REMATCH[1]}"$'\n'
+		[[ $address =~ ^search\ (.+)$ ]] && new_config+="DNS = ${BASH_REMATCH[1]// /, }"$'\n'
 	done < <(resolvconf -l "$(resolvconf_iface_prefix)$INTERFACE" 2>/dev/null || cat "/etc/resolvconf/run/interface/$(resolvconf_iface_prefix)$INTERFACE" 2>/dev/null)
 	[[ -n $MTU && $(ip link show dev "$INTERFACE") =~ mtu\ ([0-9]+) ]] && new_config+="MTU = ${BASH_REMATCH[1]}"$'\n'
 	[[ -n $TABLE ]] && new_config+="Table = $TABLE"$'\n'
diff --git a/src/wg-quick/openbsd.bash b/src/wg-quick/openbsd.bash
index 0f8bdf7..47c4280 100755
--- a/src/wg-quick/openbsd.bash
+++ b/src/wg-quick/openbsd.bash
@@ -362,6 +362,9 @@ save_config() {
 			new_config+="DNS = $address"$'\n'
 		done
 	fi
+	for address in "${DNS_SEARCH[@]}"; do
+		new_config+="DNS = $address"$'\n'
+	done
 	[[ -n $MTU ]] && new_config+="MTU = $MTU"$'\n'
 	[[ -n $TABLE ]] && new_config+="Table = $TABLE"$'\n'
 	[[ $SAVE_CONFIG -eq 0 ]] || new_config+=$'SaveConfig = true\n'
-- 
2.56.1.windows.2

