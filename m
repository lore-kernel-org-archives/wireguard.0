Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D881606A336
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 11:32:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=DZL13HrJ
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 55a30e0b;
	Sat, 19 Dec 2026 09:08:32 +0000 (UTC)
Received: from sonic.asd.mail.yahoo.com (sonic-asso1-0020.asd.mail.yahoo.com
 [34.2.90.19]) by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 6c74ca46
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>; Wed, 4 Nov 2026 18:55:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1793818510; bh=3PuY7kGLv+98MouJdhn9xOVP8duRbL8beBY2WcGM90Q=;
 h=Date:From:To:References:Subject:From:Subject:Reply-To;
 b=DZL13HrJmyg0AwuUY6+ePnaD9TI/lWzizXK/+5ynVE2z6FIm036FyLb0l/Fa7Kkv6kuhJlqzwPFP4IFSUzrr+ZRLwo/Av4zMK4D1tIH5Z53INwrH1x7AiQ1XOP4zVZ4KDN9MKHu9sfuznAt6n32gFz5CNmYyUI99MF7J8/siQKhP8QQzD1iA4rrZFsPyfsqy/e/ADJ9KnTfy0zNTta57I5JCF5RXvFFFNtZJhE87ZZ9/ecvtOuRkL6/E9QoDoNXOVMaFUe9P4/PTKPF3jPMrJfLXV6zDC758+xwdlPMVTQlazSehNWYxc91cwcPmOeKZUAJ/CkCHHuqcwgEbdbocnA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1793818510; bh=GSL7A6ka+zYvzM8qtWlqfZgFtC70Nq7X6UJZvZtmUA1=;
 h=X-Sonic-MF:Date:From:To:Subject:From:Subject;
 b=VAkqSdkdzxYF5rdXWQk8Lg2MfaXaL6gEXmhzYaMoZmUsQLshlOV7RKTLhd1ADtLljRO1w/+EwXS0HHZfNiShdmTlYJMi3Jhcse5PMJ1SedkpBibIEsDlfGvO6kBmVp3iefTXtCrDazqKpU1BDLph38auTGFXI5OJOS5k07MVLez8m6qInbuto8WcfnqvEAgL/lN0T5J2qcyqrSV1MZ2AI43jFUyYK4kSeUuwjSAkFLEEzp3tNPRZwJ9Xi+tByNoI92FsMuZrAzrjru4o//oxDRcGx4MF/VJrPsoR2XdFyv1SfXbIxhpakTQU/wn9MQJX0YB4x3RkbFvKlhbgqNP7KQ==
X-YMail-OSG: CblQOeYVM1lGc2MOIYKVoIfb0Exa4gTC0jEyKDt462W8ISUBtIRX.im9QPWEUuq
 EcUf51Y7JixyUrIheTRcisrMcLc14zMBkQtSHJvvC8dn5o3IcU9t_Ci9e1OrtoK5fX3WcTqycH7s
 vCTtKacTJyf0WLPAhERCDwrNCkZLC7bNnHU0_SZE_hLkiTeoSygdb62..Z9T7EggdSYx1Zgo1YUo
 VFgw.qdtZGxNL9t5GMi9C8Qt1MpRymsIL4JFpf1wnk2KeZ15BxXEldDqEfpdUDrjYcaf4KoAEw.B
 vkwNYbnaTHK1_rxMVti_r1zuZGQBd98Nr0bZIk_SNOQ3QUCoupMFYWMF2auEdc.p.V969Iwia2xG
 zKwzxKAe96u5lCO6q0xxW5J5E36wXU3MTau1tLZBX9wikQyWGgRiO1KwIXZn6gv69e_sDcFka8r5
 pp3SJcYKa9ZOvEcCoPSMpZGo4LVWy5fQV87lj6Ef3eZ.SQG2yOwBOIDzvyWj9nbTOLQp0LYiQEjB
 9EQfuN1GGTCp0DtitfzeYJ1uCRTWJrAF0B4hcLioFbQOfqfXMxMlWsMzLoJLQBg9cESC.mdI.xUF
 GqC_V4K1clGrvzEEYjlY7DJBC8svvt3TDDOrUPG7SLfImgqImpQZ3kmQSPQklSXlVFziZxjMUglX
 wj5HB3EA4EVhx4.PQR04yBvFQoOb1fbGQRNCLijzB30fVpcJXzw_PzII1WECMWigTXyWFI9IYQpM
 fPe8v9iYVMXOyXSoTj69v.7qA5Dvv_i2fAh4RoeKdWcbVyrPwb1xBT1l.j7ZxftPRXSpAoU2KQki
 4MahlXOe8AvjNtrvA1QgyZ3Tr5XM1monPvE3bl2mYzWk6HjUhNFbcavN6f9.bK49kFcTlMNSVupQ
 7lpLf05Qgby9f2Q_M0Vx.pt5aBUAakqIxhq1qEIWv7ISz8XTyffkoDvHmWx0QQXsylXGzAt6V1uy
 DAcJLNuMAe2ask06uN2U7DqIHdf406uv1vC8vJeGw8Rfacno43O64sYbG_MIdnDCFUDEIEPjm5.F
 4yb8z.dUomXxEcOXpJq023fjPlBpwm3F0OGOf_ARwxRXZV44Wf_bIgsBOddHHhhXpE0CJ9oaRr9i
 oYbhX5HIQVUbR2wFbr4x0w01r4EfOQhD5GRoDkIgML_.WsSlNOB3FotPL_8Cp3k7FJohGXB43vpW
 Qa7EwN1Fw10dqN9eHrAtnB.kc6Fxd.BjL0Se52yBT7d.brUvor9EkJmVr0R7cnuZ4ckBMqm4YPtG
 h3qqQ2ArsQiSRNUlC0clcCYjO.voMBxV2AanKFilweynL53JL4A9QbSbhiEoJR694qIEmqlM6Fi0
 8WUEd9E0f6AhjK9rhYn0GBYvanPv7TW02xBhHC84ghf2b2JEonXgaygK0KKL46UkeqAHEBsGUHTR
 WCfxvRoHBj3SUi9JhHgu7SVo8QPw16QXFdkvfDUtN4rzeRylJSILWd5j3VUPaBRcX6DXFKl.fLi5
 vYm7VwBk4PxhhwZmKWdGKoO0x70ObLUmU8Jp932zCdreMc1BXJQwbuXr7.J3ig.yGWYIB7YJTroq
 Aqs311zuessjfZHP.gjIcAdoZsNcgDJduRl9I2DrCWyy7MRuydFN8MFYweP9w8ZkdDq0CuM6HMZK
 w_irVW88zOzDC1p71L9tzhHldvZZB9B4MyzbQ62tBfOgVSYEeMVasVcyW6B_cQk4u4DeYLTGBJkK
 m9kitSsbmsB6lzZ.Q9Lm3C3E3r92BB1pyklLlzV8jQxSlOnvql8geTQlTUfVHCK.9scKEUTcVHb4
 GtfhDq5FbsgLKKJdn719VSBEJ9f_dH_eWhiQ_77Z9y3iX4U9VS8F5bOACo3ijDWG5ynhmWk7D39v
 igzo82McPdBTE0kbHgLAf5RVoi8y1pKdpEE82_142RwwBVlVFBTz0MS11B37ZM.r7bGn3pSlTt7_
 qWaSB_ytDqZuwB0MYxExFY4e19FKcylkbzQ0xHAx1.WFUnYjwE10BdjgF1eXVUAf4oguWtVs3jij
 gRG5iZGjrzdfxvpppfOVDT0sRWBUYnnZmtPUUgby0dK7Eg4sUvTvKr3pTO1yZViy0vIVn8kahsb0
 xmxjoIo9PWEESWpzI19VTp4IvKRyikLgE_GEcstwGDabLWpZtzA5kqEY-
X-Sonic-MF: <sanandchoubey@yahoo.com>
X-Sonic-ID: a66a048d-4342-47cf-9ebc-1cfdcdf31e24
Received: from sonic.gate.mail.ne1.yahoo.com by
 mail-asdoutdeli-p-cin-asso1-prod-sonicconsumer-svc-104 with HTTP;
 Wed, 4 Nov 2026 18:55:10 +0000
Date: Wed, 4 Nov 2026 18:55:07 +0000 (UTC)
From: Anand Choubey <sanandchoubey@yahoo.com>
To: "wireguard@lists.zx2c4.com" <wireguard@lists.zx2c4.com>
Message-ID: <744973098.592686.1793818507490@mail.yahoo.com>
References: <744973098.592686.1793818507490.ref@mail.yahoo.com>
Subject: Wintun 0.14: Intermittent adapter creation failure (0x12 / 0xC0000493)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.26943 YMailCLDNovation
X-Mailman-Approved-At: Sat, 19 Dec 2026 09:08:29 +0000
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
X-Spam-Status: No, score=-1.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_YAHOO_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi WireGuard/Wintun Team,


We are experiencing an intermittent issue with Wintun adapter initialization on Windows, where the virtual network adapter fails to initialize. Subsequent attempts to recreate the adapter or reinstall the Wintun driver also fail.


We have observed that some occurrences appear to follow Windows updates, although we have not established a definitive correlation. Unfortunately, we have not been able to reproduce the issue reliably in our test environment.


Wintun version: 0.14


Relevant logs:


Installing driver 0.14
Extracting driver
Installing driver
Creating adapter


Timed out waiting for device query:
The wait operation timed out. (Code 0x00000102)


Failed to setup adapter (problem code: 0x12, ntstatus: 0xC0000493):
The property set specified does not exist on the object. (Code 0x00000492)


Retrying adapter creation after failure (T+4m11.796s):
The property set specified does not exist on the object.


From the error codes, Windows appears to be reporting CM_PROB_REINSTALL (0x12) along with STATUS_PNP_DRIVER_CONFIGURATION_INCOMPLETE (0xC0000493).


Recovery attempted:


The only recovery method we have found effective involves:


1. Manually removing the relevant Wintun device/registry entries.
2. Removing the associated driver package using:
pnputil /delete-driver oemXX.inf /force /uninstall
3. Reinstalling the Wintun adapter.


However, this is an intrusive workaround and not a suitable long-term solution for production endpoints.


We would appreciate your guidance on the following:


1. Have you encountered similar failures, particularly following Windows updates?


2. What could cause Windows to leave a Wintun device in the CM_PROB_REINSTALL / 0xC0000493 state, even after reinstalling the driver?


3. Is there a recommended or supported recovery mechanism through Wintun, SetupAPI, or Windows PnP APIs that avoids direct registry manipulation?


4. Are there specific diagnostic logs or traces we should collect to identify the underlying cause?


Any insights into the potential root cause, recommended diagnostics, or more reliable recovery mechanisms would be greatly appreciated.


Thanks!
