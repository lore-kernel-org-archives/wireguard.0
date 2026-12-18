Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74BAA606A332
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 12:45:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wjE8agE/
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 10903d68;
	Sat, 19 Dec 2026 09:11:09 +0000 (UTC)
Received: from mail-pf1-x431.google.com (mail-pf1-x431.google.com
 [2607:f8b0:4864:20::431])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 61c91914
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Fri, 18 Dec 2026 13:57:57 +0000 (UTC)
Received: by mail-pf1-x431.google.com with SMTP id
 d2e1a72fcca58-8e9cec84da4so1358267b3a.3
 for <wireguard@lists.zx2c4.com>; Fri, 18 Dec 2026 05:57:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797602275; x=1798207075; darn=lists.zx2c4.com;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=QB50BYIJ9RYVW55NobLS16LqFMFsndWQp21Xg44xD54=;
 b=wjE8agE/0EZHZwrKyC+5b+GlQnfnayb1c+6SmYJrIv55Jzm51Fclt+Ypk4y+OkCzcl
 8EztpToKMXNLd4g2pG2C8hY2fkdMVCdPV15yochizxByuVVjCGuRao7+q1prLJPgsgQd
 1nkgJ6KcH+pYtV1J3xNl5RFkwiwyIAtmJ4xKRsSr74ZpuLYz56u2rAT5Yo9HM0xRW/NT
 812VNlfETMEV4YUqCsh8VVyLF+1NYJmqyLowcvq+ukzBCBA/PamEXOyUqfNcDYmj/eib
 etPvm6Mk4LbZo0BfA2FGpad97XG4QbuYvdEbrwuj7tc3btHpICMMPiK1h0SWhsDrIZzu
 vhtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797602276; x=1798207076;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=QB50BYIJ9RYVW55NobLS16LqFMFsndWQp21Xg44xD54=;
 b=tWdK90WADVf+tzdBpWmvq6/k9TJoDWSOc5p8UO2lFLN38W3JyQfvMLtAiQMcV/zmPu
 MmNk8gWgnQt/7Fi/JAwiLJfm5b6QS1ebN8jZBcE3FPW58IPwvK6Hyk/K/kd+ksaNd1on
 XkfDxnL6GbSEA0Me/X4VAAnLLk4sT1kOpWdVA/hJlCugZNIFzObzdLtA9rYkkhuJUU+1
 9ISxcFL9K//dNYiBuG6a+7pkyBBqXCEi+XrD35cPF9R5B8C/R2b4UQbv2LcFPG5MvhgK
 6DnSSPeFOPGS1GkPLnC5PhXPaLh9EtoW0FV7KXRh0Hs4W700pSYK2T/nIj+70NpjxPRw
 4qZw==
X-Gm-Message-State: AB4q+uFIXj6XAY9w0K3Br9cYfP/XnmaiahHdAPcruPHp80IhKLLxsOkz
 Ni1GVnoYZEj+HqAH3/sS/34zwxgCxkwuujgUCDpkEBUgPYDDizYbwq+WusmmXEXU
X-Gm-Gg: AZFdTZdT6ys/47TIzOPsEM8+5yOGUfAUTB/0K9qSX0xuWXeP1ybA1HJ2+TZo7z1ifsu
 W6iqubONSMKrxzbZfb1MlOdpkIH8kWCxKMdy5ZJ7acLrktf9lKvatPXjkjFCzrJ3vhROnaw/5ts
 vcF1s2WWjmsgSCNyRZ/blPwI8Y6gwLlREhCsfs46R+7kLZ41u5ZBanw2caw9oSr2QNgiNRtTnZh
 L8XYTa9PeFqBf2uXbYt0E75rm243MSUqMHlAjv0iHrNyrxR532qByFRMJ5LqF2bzrdF37P8J5xG
 zMSYg90bBaO2r41C09Mw47+d5ozymc5NVYUSNUr4L7T18iuYK22ZeueufcKPbfV7utHJKGGKjf+
 L/SawCjBArw21WNLVaJUaMImguA/F5k0Llz0CBOwf9OsJKMuejxxp3iRxnrw7ucnovApOcn6pvN
 eUMFzkoMVlLeBF2l9LHGWroaL5N9eUBKcMxL+dQywbry1rtntlKUxKTFKS48CIGGJs/wMp4HnkR
 7+kYifufoNX7vz13WeIjPVmlMBV7LDoMwi+6yAXo2qBBuVlXNZoSba7QVmVejRz4jiOvjOkb7V0
 QoyIAB+Ozf8Em0arrbUm+V3RKMtJrQUpa06+vltm+fB3c6YkrJSXIZkrCtUF+zUwBClu2hlsZ2e
 JgRGYyQQilZ2Bv8A=
X-Received: by 2002:a05:6a00:8c4:b0:8f0:6731:1975 with SMTP id
 d2e1a72fcca58-8f22c5729e6mr2382053b3a.14.1797602275280; 
 Fri, 18 Dec 2026 05:57:55 -0800 (PST)
Received: from ROG-FlowX13 ([76.28.208.182]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef79703f22sm10985137b3a.18.2026.12.18.05.57.54
 for <wireguard@lists.zx2c4.com>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 05:57:55 -0800 (PST)
From: Sandeep Kaza <kvsc999@gmail.com>
To: wireguard@lists.zx2c4.com
Subject: [PATCH wireguard-windows 0/2] winipcfg: make the tests build again
 and cover IPv6
Date: Fri, 18 Dec 2026 07:57:49 -0600
Message-ID: <20261218135751.2615-1-kvsc999@gmail.com>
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

The winipcfg tests currently do not build under go test: vet rejects
%w in t.Errorf, in 51 places. Patch 1 fixes that.

Patch 2 resolves the "TODO: Add IPv6 tests" in winipcfg_test.go by
running the address, route and DNS tests once per address family.

Tested on Windows 11 (26200), elevated, against a WireGuardNT adapter
named winipcfg_test with 172.16.1.1/24 and fd00:ac10:1::1/64: the four
changed tests pass 5 runs out of 5 (go test -count=5).

While testing I found that without an address of a given family on the
adapter, Windows sends no change notifications for that family, so the
notification checks fail, upstream's IPv4 ones included. Patch 2
documents that requirement in the file header.

Thanks,
Sandeep Kaza

Sandeep Kaza (2):
  winipcfg: use %v instead of %w in test error messages
  winipcfg: run address, route and DNS tests for IPv6 too

 tunnel/winipcfg/winipcfg_test.go | 259 +++++++++++++++++++------------
 1 file changed, 164 insertions(+), 95 deletions(-)

-- 
2.56.1.windows.2

