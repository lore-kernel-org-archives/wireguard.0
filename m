Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 414FD606A337
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 10:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=XNl5cstd
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 56cb0cba;
	Sat, 19 Dec 2026 09:01:19 +0000 (UTC)
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com
 [111.22.67.151])
 by lists.zx2c4.com (OpenSMTPD) with ESMTP id 9bf47eca
 for <wireguard@lists.zx2c4.com>;
 Thu, 12 Nov 2026 03:05:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cmss.chinamobile.com; s=default; l=0;
 h=from:subject:message-id:to:cc:mime-version;
 bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
 b=XNl5cstdPNUdtFQJCAAnf7WhvTCbxRa0kFA6BXgfygEiKpvCXYZ4S77WU31BgpTM7Giz+K7R6X1Wc
 m3GFCrT5HEAEK6hXjcCMN4VVmbd+UTyHNRLN4QvdvQJRc6VShnXgQ4TKk8wlUrxtU4IGD9Bgiw/ge2
 tv+kUc5FcArOtSgo=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from spf.mail.chinamobile.com (unknown[10.188.0.87])
 by rmmx-syy-dmz-app02-12002 (RichMail) with SMTP id 2ee26af52cde00c-18f75;
 Thu, 12 Nov 2026 11:05:02 +0800 (CST)
X-RM-TRANSID: 2ee26af52cde00c-18f75
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from devin-VMware-Virtual-Platform.localdomain (unknown[10.55.1.72])
 by rmsmtp-syy-appsvr01-12001 (RichMail) with SMTP id
 2ee16af52cdd13e-f04cd; Thu, 12 Nov 2026 11:05:02 +0800 (CST)
X-RM-TRANSID: 2ee16af52cdd13e-f04cd
From: Zhu Jun <zhujun2@cmss.chinamobile.com>
To: netdev-bot+sinfo@kernel.org
Cc: Jason@zx2c4.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 wireguard@lists.zx2c4.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, zhujun2@cmss.chinamobile.com
Subject: Re: [PATCH] wireguard: Mark concurrent accesses to reused indices
Date: Thu, 12 Nov 2026 11:05:01 +0800
Message-ID: <20261112030501.119509-1-zhujun2@cmss.chinamobile.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <179445106063.2168702.961983939936124723@kernel.org>
References: <179445106063.2168702.961983939936124723@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 19 Dec 2026 09:01:15 +0000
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

The access pair addressed by this patch was observed at runtime by
syzbot/KCSAN. The report is available here:
https://syzbot.org/bug?extid=54fe9e7dbf4babbaeea3

It records a 4-byte write in wg_index_hashtable_insert()
(drivers/net/wireguard/peerlookup.c:132) racing with a 4-byte read in
wg_index_hashtable_lookup() (drivers/net/wireguard/peerlookup.c:211).

I have not reproduced the race locally or verified at runtime that this
patch eliminates the report. My local validation was limited to W=1
builds of the affected object on x86-64 and i386, including an x86-64
KCSAN_STRICT build. I have not demonstrated a functional failure such as
a crash or incorrect packet processing beyond the reported data race.

If another revision is needed for other reasons, I will include this
report and the validation limitations in the commit message.

Thanks,
Zhu Jun


