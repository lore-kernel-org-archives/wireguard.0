Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED0E606A332
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 12:45:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=pm.mtasv.net header.i=@pm.mtasv.net header.a=rsa-sha256 header.s=pm20250806 header.b=hjOQ2HM6;
	dkim=permerror header.d=zajc.tel header.i=marko@zajc.tel header.a=rsa-sha1 header.s=20261027161655pm header.b=ShQedP5M
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id f502d96c;
	Sat, 19 Dec 2026 09:11:05 +0000 (UTC)
Received: from mta204-ab1.mtasv.net (mta204-ab1.mtasv.net [50.31.205.204])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id a1dc774f
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Mon, 14 Dec 2026 23:08:53 +0000 (UTC)
X-KumoRef: eyJfQF8iOiJcXF8vIiwicmVjaXBpZW50Ijoid2lyZWd1YXJkQGxpc3RzLnp4MmM0LmNvbSJ9
DKIM-Signature: v=1; a=rsa-sha256; d=pm.mtasv.net; s=pm20250806;
 c=relaxed/relaxed; 
 bh=2fHMcMI0Gns/OTjpAwIHc3mIZmrP48+002WOGjG95A8=;
 h=from:to:subject:date:mime-version:content-type:sender:cc:date:message-id;
 t=1797289732; x=1797894532;
 b=hjOQ2HM6L8xC/Lr0TgZH7QXo40ugzIqyqCWfV/+N3IUMVN4VVPGdHWwwfb6lzevKzI+qLvKC7
 6ZnaSul1bXmNIjMytsbvM7q6SQoESWbUUzZt9cfXeOqbEM/BS4fGTUSCfOr0EVsGcTTXP0AjPJW
 74GNxZZY8a7QGCtcmjxj+ISfTxmpmKtKFQTEJ6QLeaZrRdlA5l7JQnXv73BS1OxDeEODazmaUJF
 Thb1i114RVRJB6MpX6x6ykWwohjtxcfP4RED57Yo4U/5VLJR+6TWoTIYDRcwSR8D50VssDbzLXt
 rO993OkM/htwGRMDJfFff2TlfDo1JbUaWbuo0lg1xeeQ==;
Received: from ip-172-26-33-57.us-east-2.compute.internal (172.26.33.57)
 by production-pmta-useast2.internal.postmarkapp.com (KumoMTA 10.97.243.192) 
 with ESMTP id 53f6c96cf81311f1aaed02fff743b9cf for <wireguard@lists.zx2c4.com>;
 Mon, 14 Dec 2026 23:08:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; d=zajc.tel; s=20261027161655pm;
 c=relaxed/relaxed; i=marko@zajc.tel; t=1797289732; x=1797462532;
 h=date:date:from:from:message-id:reply-to:sender:subject:subject:to:to:cc:
 feedback-id:mime-version:content-type;
 bh=2fHMcMI0Gns/OTjpAwIHc3mIZmrP48+002WOGjG95A8=;
 b=ShQedP5MR8ibvcuu5mcndm5hU7eSxh5pXCHUE4Y1RmAiCnqpK6PlCcEOdUsQK51kotZy7ymX9Mg
 olurSzeQldzRfgD0qP1G4vg2Dvj4zM9NcXy0imo5/LUwKrBsoafEsjzQ5w/H1Ql+4BBTHcXF4xYIN
 aU+1nwD/BeTm0p7QASw=
From: Marko Zajc <marko@zajc.tel>
Date: Mon, 14 Dec 2026 23:08:51 +0000
Subject: Bug: WireGuard on Android does not work with multiple addresses
Message-Id: <253d928b-d663-4ad3-a5bc-4f2e6d3e948c@mtasv.net>
To: wireguard@lists.zx2c4.com
Cc: Marko Zajc <marko@zajc.tel>
Autocrypt: addr=marko@zajc.tel; keydata=
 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
Feedback-ID: s21183599-_:s21183599:a579189:postmark
X-Complaints-To: abuse@postmarkapp.com
X-Job: 579189_21183599
X-PM-Message-Id: 253d928b-d663-4ad3-a5bc-4f2e6d3e948c
X-PM-RCPT: |bTB8NTc5MTg5fDIxMTgzNTk5fHdpcmVndWFyZEBsaXN0cy56eDJjNC5jb20=|
X-PM-Message-Options: v1;
 1._oQT5YPK1lG42ZF1BC_LXA.M9nJyVaKZvifaPyxy2LkM9ZbcI7Wq9BHg6YKWXJHtTzrvc155CO3l2r3EyYSjTMOSL2pKdzgIeBC9wjjrcA15bDz9AdnGtfj-90j-8JHMGpj0xI1dlWpR_ope2Tc3s6xpIsj54EnE-No3i_1U2-LgpbgYiWe10Y7boomgMVDSN0-9HpLJYGMN9v4fQl1f5ru
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-virtual-MTA: mta204-ab1
X-PM-MTA-Pool: transactional-3
Content-Type: multipart/mixed; boundary=mk3-78ab75e471c34a889f54e63c1ca97de6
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--mk3-78ab75e471c34a889f54e63c1ca97de6
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

WireGuard tunnels can be configured to use multiple addresses, for example:

	[Interface]
	Address =3D 10.0.0.1/32, 10.0.1.1/32

When a tunnel is configured this way on Android with the kernel module (wg-=
quick) backend, only the last address is used; `wg-quick up` for the exampl=
e above would produce an interface with only the 10.0.1.1/32 address.

This happens because wg-quick adds addresses using `ndc interface setcfg`[0=
]. I'm attaching a patch that changes it to an `ip addr add` call, which se=
ems to work as expected.

[0] ndc seems poorly documented, but NdcDispatcher::InterfaceCmd::runComman=
d's case for setcfg calls mNetd->interfaceSetCfg, which calls InterfaceCont=
roller::setCfg, which uses the SIOCSIFADDR ioctl with an ifreq with no ifr_=
addr, which (according to the man 7 netdevice) removes the address. Conside=
ring all names use 'set' instead of 'add', I assume that's by design.

--mk3-78ab75e471c34a889f54e63c1ca97de6
Content-Type: application/pgp-signature; name=OpenPGP_signature.asc
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename=OpenPGP_signature.asc

LS0tLS1CRUdJTiBQR1AgU0lHTkFUVVJFLS0tLS0KCndzRjVCQUFCQ0FBakZpRUU1eU8vRnZ2Y3BQ
cjRyUDVBMTJQL2ErYnlwNm9GQW1zZ2R3RUZBd0FBQUFBQUNna1ExMlAvYStieXA2cmoKMHhBQXJE
UEpST1dVVWp5WTduSlBoNkQ1YlNXcWdGcHdxejRGeVhCMzFwSVRKemxJUkxWNGxacDlnVkducTIx
b2ZScHAydUdhbjVPcgpOdXBjOHpiREJmZkoybUpwTjRobmwwZ1ZkZS9sQzRJOVcyck42b2lGa0Rs
V0l3Mjc4Zkg5TVVPd1FJQkZzc256dXBVdDlXT3I2LzI0Ck5xcmRNZVc4U3pBUjBiT0dwbU9RbTlL
WDYweHZRYldqZU5RdFh3NEdFVG9nazNlQldWV3BTTktublpGU2NWZGZVb3BuZzJreC8rRHkKL1N6
UUJBZVhyVlFZUDFUbkdmNHZ3RFZINlVuZHBVcEo4ellHekNqeG9yMmRsK3pydDBRSHZNc0lPVFMw
Y2JaNXhWclRnWUR4UitVTQpJaTlmUlBtZUt3UStvSy9SQ2xEaGlWT1lIclMwYktqM0NQL3RicXNI
aHJQK2lLKytrREpWclE0d0RoMytLcjB2ang4YkNERjd5MmJYCnl2VkZuQk0xM2lUdVhhTkxjcEdS
Z0ZsWlB3T01HYjlpcnJka1R3SlNDc1RlY3lPY0lKOWRMTm50RXE1NXhMZVZINTdNQWJKMjFia2MK
UUFCVDcwYmd0OWkzaWRQbGd4UUN6MnJ3dU11SUJGSEl3QjQ5WDJGUzhDMjRqUlFUaDE2VzdqWkVK
bFJNMmwyTWN4Mlc4NXAybFZqVgo0bXJyZzlUQzVxQjhYN3NUc0hFdERUZW9QYW5kaU5oMzZqZy9q
WlpoMEJ1Wk1xSjFLUmZkSUQ5VlpzTmk0S2JTVmY1ZHZmaytOQ2Z6CmI2bmVCdE9iWHQ0TVMwbFR0
djBEWXJNRXAyaHNBa3l0ckl5Tkx1VGN4Yy81SVR6R1k2Ums3dFB0Q3hLTU91MEtRa05lNE9VK1A3
eSsKZkpzPQo9SXQ5VgotLS0tLUVORCBQR1AgU0lHTkFUVVJFLS0tLS0K

--mk3-78ab75e471c34a889f54e63c1ca97de6--
