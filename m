Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC7AD606A32F
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 10:16:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=permerror header.d=gmail.com header.i=@gmail.com header.a=rsa-sha1 header.s=20260707 header.b=OvAUW6J4
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 9b9660a0;
	Sat, 19 Dec 2026 09:04:41 +0000 (UTC)
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [2a00:1450:4864:20::32a])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id b53913e6
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Fri, 13 Nov 2026 17:54:22 +0000 (UTC)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4a5177d78c7so17948305e9.2
 for <wireguard@lists.zx2c4.com>; Fri, 13 Nov 2026 09:54:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1794592462; x=1795197262; darn=lists.zx2c4.com;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7xWbj1tDmgiQt4puLQJN76N5Proc8v4NauDNDhOghFY=;
 b=OvAUW6J4gbelVXoL7WiXoE/8ADRBXPoO6ulkdopBqE/W8HjX79/jsaCurZ/1pQvtoo
 eQA0K1JM0YCzY6ZGuZjnJrDlXS6gcm/QKu8xANH9BvtQAHpRZOaD2YBvz8xG7ddNwBuF
 Wuht3ML8ng0sL3cbxP72p9I6SiJpPP9y0ZTXn+RsHgBwtLdsnfTmHWfVoay8kN1tjJJm
 olhbbZHUqTa/8FjreVdDLtWHAsNrjc5fDkniQX2+9TYY0QrIeNZ6NqM7GdsCGaBZU0xo
 4slHunMRl9b8RKKePFBOHzSJnabTfiGlHBc7R/xddmId9YPc9MI4mzdopwdWW9YeEr6C
 t5Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1794592462; x=1795197262;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7xWbj1tDmgiQt4puLQJN76N5Proc8v4NauDNDhOghFY=;
 b=ef5BfOjJf81Gp8YkZsb2ewjtag81FVYghZS87+q0rnxbJJDs74ZllP99v5ju/0FMOm
 wgSUdddGcVrSlqAQmhov6PU4BTOk0EOiLg1QknMACrsz4gXSjRlNm+w+ei0sD/b9gMY9
 pSkFhzuYCV5UNpnPm/YKG3YhJlLQqUUatnuOk+R/DTVy1vnKfT/cFdjLRLGT0051WVYi
 rWi+cMlWq++j3eFC8/52zmC+m09vfTPJsiK3k2xlXWFPli7Tdn9ckq1iuD+UrV4p9J03
 wqOK3Ap/QEaNXCyZ8jv93D/fRdiWjFLw1WVJZsW+QpUaFEhC8RhdIaoV10vpryq1FLr2
 gzLA==
X-Gm-Message-State: APuU4Z/qqAW05WWXE5OQBFZRUE+3OpJDw4U83aAegZBgH2q8vzLK1nPh
 KBQcDOT669AL9eYJQmweEHobd0veZ2gshHV5BzxXzRZyVTEGghiBNikoUgNrjN54
X-Gm-Gg: AYBFou3LvZEqa45LtrSkAtX1xTYSgCq5pEIn+igWk5b2zavwQIF8CbSxfQBC7QGOUMD
 Qkl1fgsyT466FssXWINcldrJHf7XxoFQqiKS/OCAvAKEv+DtQgk3KjlFqblNIfcTxB0+MYKXJkU
 mCrF6ePStY3ytxP6KGo0jBm8tZyWjeO0ZXXlSKS7cp+HGsmbMkvkvA6rt8pfGJHZYx4bPylqomN
 Nd7QpkSy+mV6Psv2WVx1gi86K3XrccXiHGQYYsttCBdKbczqzh7Zq9aG6l4cmsBa2Y4m8ut05TH
 WfP5D9DXx3NknS3akR2NUjRx1/6gBleN7RfpER7NuSNNbnshWK2whI/A6srRBOB8TvcMs9QAy9U
 ToMSxzNMD+MhTeAV2Ui88LeIxLw5J8xB95djMW9uWI5WagIZpjjrGFn623IhhW42PfzEIo9O22V
 ep+l9SrhLIWdOVRdoegUUvDVLb5rCJQ1dyV/W6z0W4XhHeLY4H2ezF4GtNSfzI7rsBwPwRW5npa
 QFZigmr6S9QMsg5YiNikkqnGsl0oatKJNUUTx1cAruwci2CGGWcL76++ReaTYEwU4fVP70bXaLe
 JdOWmeC7yRRvs+125x/LPBFqqhtXaOlpsGgU/7NsIoWaJvA0Ltxl6Qn8ve5QERfe1rBrISjViXj
 DbjYA3wBXFhfT
X-Received: by 2002:a05:600c:3486:b0:4a2:c2b:a91b with SMTP id
 5b1f17b1804b1-4bb55a6a828mr76064525e9.10.1794592461829; 
 Fri, 13 Nov 2026 09:54:21 -0800 (PST)
Received: from localhost.localdomain ([2a0c:5a80:c30b:be01:1c9:b0e0:f274:420c])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb4e2acf81sm155365845e9.14.2026.11.13.09.54.21
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 13 Nov 2026 09:54:21 -0800 (PST)
From: Yoandy Isse <yoandysse@gmail.com>
To: wireguard@lists.zx2c4.com
Cc: razvan.cremenescu@gmail.com,
	Yoandy Isse <yoandysse@gmail.com>
Subject: Re: [RESEND PATCH wireguard-apple 00/10] macOS: support multiple
 simultaneous tunnels
Date: Fri, 13 Nov 2026 18:54:10 +0100
Message-ID: <20261113175410.39632-1-yoandysse@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20260831071537.12966-1-razvan.cremenescu@gmail.com>
References: <20260831071537.12966-1-razvan.cremenescu@gmail.com>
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Razvan,

I built and tested this series from your macos-multiple-tunnels branch
(head 6632859) on macOS 27.2.1 (Apple Silicon), with Xcode 27.2 and
Go 1.27.4, signed with my own developer team.

Two tunnels can be activated at the same time and both stay connected:
activating the second one no longer stops the first. The status menu
shows the number of active tunnels and "Deactivate All" works.

Tested-by: Yoandy Isse <yoandysse@gmail.com>

Thanks,
Yoandy
