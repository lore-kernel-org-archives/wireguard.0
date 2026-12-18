Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65439606A333
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 12:45:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PK5x8SaL
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 07e14ff6;
	Sat, 19 Dec 2026 09:11:15 +0000 (UTC)
Received: from mail-pj1-x1029.google.com (mail-pj1-x1029.google.com
 [2607:f8b0:4864:20::1029])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 9ed33d75
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Fri, 18 Dec 2026 13:58:04 +0000 (UTC)
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3b3fb193c03so1030926a91.2
 for <wireguard@lists.zx2c4.com>; Fri, 18 Dec 2026 05:58:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797602283; x=1798207083; darn=lists.zx2c4.com;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=p4pwIB3tykV3rVWO6QQ2Ey2gYuOU2G9amdBTCBzj7Yo=;
 b=PK5x8SaLruVqzzPFVY8Ia+2l0ze1VkDZvE7yJS4lFccexCiEsy9LFnKHGJxTUVA7mN
 Wvx5KIBDFzudecPawOZM5rqDkyYfHhkGL0tBzghpgz/j9H2x+lx/Z66HVoxecw4ra4lZ
 eBV6MLW0gzwWfdphzRGHKNmmSfystJWfp3QAp5rqC23QymKDxuf7FV/LLdwT+fmJjO0k
 SH5z+08MIHWk4rFoeJDLYqPQWPhC0pkW28kCxUwMFOYLBO0zaZnzP8vMMrggZHPzOwlu
 VmbHqTYHDAXfwcP+kTQXXtapSg9Srcq+jL4kW19NfkAMXWEm7GmjOCtIMFW6zDGvc9K+
 l/cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797602283; x=1798207083;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=p4pwIB3tykV3rVWO6QQ2Ey2gYuOU2G9amdBTCBzj7Yo=;
 b=0SRXnUcHe69l59sByXmSCkz2laI80dF/uBYYwZcZalgDZ/y/NxzltoRhbh7+N45gs8
 AFt3BA6NdJOdT9FmDScD23iuAm86mbnDcsp8EMPMoJGQUM0/MpayTM+nYt5/hPIM8TxZ
 z84HtXBLO5rnJr1S7wZ+aNLhE1C+onuDCF3V70Q8oNEcUUIAOoKPWq1fBL+TqiTsnPgy
 mCU7307iAp+R+L4bW15kEYvdK5aL0knR7ZbjR2XYVbJffzQtaheLdZvCW6Eg5G6bXjYQ
 SUTJHmq5RnhsQ3kkNAxPExUY9b08mrQS3GuXVoeR0WVkRxCTsqTEaSRVdH3ujw4X4iUL
 h/jA==
X-Gm-Message-State: AB4q+uF6K4oHMC1vbKxvD1cEV4Tqp7atwWM7z2OmQrzu9cZ937OatdyM
 qev00tx8RJTztGk3HXl5lmKM1jwT0yRvYdqu8gwIFPcOwTb1bNHwrK5X5FDAJg==
X-Gm-Gg: AZFdTZco00ob8PI6hVIi7YaeWC/bypcmrczmBsuD6HlJlCBg/PWEvOB7lTPgfdfXqCS
 WZF+AVQzN5jC0Io65bebd9H9EChEeoPaD36vVkFS9L7dIeb2WyGT9vhjSARcOvtttBeE2DZsHX8
 uOHCGq2yGDF0GfHuFJw16bBR2Ew7jCGnD35UnPHBwScm1QdMSq3tD2aIpbLtKZL84OYwVxiOb5r
 vo2BbWAfaw7z978AwPZY9zWVdrTSCE0Rq2zbU8FeMbB3Bg67cH//eNRWdWRcuF1JIMu//qHFpCY
 fksRSeKFCFXKTNib7HnhxGx7kSLCIGOOOrJ8Bo2GtI0maPF5wstYDfuGoM0O2t+yy3wvBUfQe0I
 VPXIUgNzZaanI/MjwFGpmhzZVyi+ZbrSW8Ry2J0TkGs4T0tUhuPwmboTUJYKyEzb5ghIjCMplxq
 XRE+eSHnWsPsRO+9uUG3FQmPGjgy5dhB9LQY1/K7WbPHaTt02Km3E9V49u4ckdI/tLOuNx9CVx5
 hChZKLaOm3dtjuT/2oAuLk8Sw3hbvR28jaHi3KytSnrGxY+YCNdWNHwBBGll5UbVkZSpnK+Ht0Q
 GiqS6No+4dfEiRO5C4jS/PgNFDEQqwe4TRkyCGM1/QKfSEIuf0tXEvfJWFenXSJWTzgXo6cMhLb
 ip+dJ2VUAFxlHCrx+
X-Received: by 2002:a17:90b:4fc7:b0:3b3:afdc:2e5 with SMTP id
 98e67ed59e1d1-3b98f69a97amr1770637a91.30.1797602282990; 
 Fri, 18 Dec 2026 05:58:02 -0800 (PST)
Received: from ROG-FlowX13 ([76.28.208.182]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934ba4ccbsm21618574a91.8.2026.12.18.05.58.02
 for <wireguard@lists.zx2c4.com>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 05:58:02 -0800 (PST)
From: Sandeep Kaza <kvsc999@gmail.com>
To: wireguard@lists.zx2c4.com
Subject: [PATCH wireguard-tools 0/5] wg-quick: MTU and DNS fixes for darwin
 and the BSDs
Date: Fri, 18 Dec 2026 07:57:55 -0600
Message-ID: <20261218135800.2635-1-kvsc999@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This resolves three TODOs in wg-quick and fixes two bugs found
along the way.

1/5 fixes the default-route fallback of set_mtu on FreeBSD and
    OpenBSD, which read only the first line of `route -n get default`
    and so never found the interface: the MTU was always 1420.
2/5 moves darwin to the endpoint-based MTU algorithm (TODO).
3/5 lets the FreeBSD and OpenBSD route monitors update the MTU while
    the interface is up (TODO), guarded against setting an unchanged
    MTU and against counting the tunnel's own interface.
4/5 makes OpenBSD save the nameservers resolvd lists for the tunnel
    (TODO).
5/5 keeps DNS search domains on SaveConfig, which every platform has
    dropped since search domains were added.

Testing: 5/5 was run for real on Linux, on x86_64 (WSL2, 5.15) and on
aarch64 (Ubuntu 22.04, 6.8): wg-quick up, down with SaveConfig and a
search domain, then up again from the saved file, with resolvconf
stubbed. Before, the saved file lost the search domains and the second
up no longer passed them to resolvconf; after, both work.
I do not have macOS, FreeBSD or OpenBSD machines, so for 1-4 I ran each
script's set_mtu, and the new regexes, against stubbed route, ifconfig,
wg and resolv.conf output in those systems' formats: endpoint on a
jumbo-frame interface, IPv6 endpoint, no endpoint with a jumbo default
route, endpoint routed through the tunnel, and MTU already right. The
old code gets 2 of 5 wrong on darwin and 2 of 5 wrong on each BSD; the
new code gets all of them right. Testing on real systems would be very
welcome.

The darwin "TODO: actually determine current DNS for interface" is left
alone: darwin sets DNS per network service with networksetup, not per
interface, so there is nothing per-tunnel to read back.

Thanks,
Sandeep Kaza

Sandeep Kaza (5):
  wg-quick: freebsd, openbsd: read all of route get output for default
    MTU
  wg-quick: darwin: base automatic MTU on the endpoints' routes
  wg-quick: freebsd, openbsd: update automatic MTU from route monitor
  wg-quick: openbsd: save the nameservers resolvd has for the interface
  wg-quick: keep DNS search domains when saving config

 src/wg-quick/darwin.bash  | 23 +++++++++++++----------
 src/wg-quick/freebsd.bash | 17 ++++++++++-------
 src/wg-quick/linux.bash   |  1 +
 src/wg-quick/openbsd.bash | 34 ++++++++++++++++++++++++----------
 4 files changed, 48 insertions(+), 27 deletions(-)

-- 
2.56.1.windows.2

