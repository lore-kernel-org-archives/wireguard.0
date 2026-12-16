Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 846EA606A332
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 09:50:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=orpheum.tv header.i=@orpheum.tv header.a=rsa-sha256 header.s=zoho header.b=IFIR6RD4
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 7a44af4c;
	Sat, 19 Dec 2026 08:59:50 +0000 (UTC)
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com
 [165.173.180.15])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id f5adb71a
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Wed, 16 Dec 2026 17:21:21 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1797441678; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=iP05jSVqQO/sOqphi1TXOjOEht6+d+3PWHh6qIKCNvCNLR0ySHSIb5M/4BT2lxkDDaTZ1BkMcp3a9qQJmlgVYDmxmK7h+n8EaJTeCdLxaChZGqMemT8Pip9zMLIMpeAC9M6/lHgFVQ9M18AM+Up9FBl/dXLuqqn/TO6JvS7K61o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1797441678;
 h=Content-Type:Content-Transfer-Encoding:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To:Cc;
 bh=QbEe5b8/s1+kf+D5ww7MatNZ64YcQRf8m6zNlWZ0jIw=; 
 b=gKGDI5WY0X+BZRp7uP/6PFCsgnJHBRxISHqlxipLaIz1d8Kr1KSA+TjWDSiJ1v5y79C+qHmusNl1L11eLsiTjPi0rpOouQxsrTxWSAlF9/U4RxSUNind84LFwOIg+A33t8CXfnqvUWj3lG80j6AcdcdNh/651nl1yD3wyflHn84=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=orpheum.tv;
 spf=pass  smtp.mailfrom=developer@orpheum.tv;
 dmarc=pass header.from=<developer@orpheum.tv>
DKIM-Signature: a=rsa-sha256;
 b=IFIR6RD4j3Wfo+oZ0TCUz28fjvKh8H1jGY8+W/ApOyzQpPrXfD67JrOKgtv3zRy7S2nTWZMY7diO3gQ8bE4FaLTlbcj5yqduNNZcFGL2kHwIKnNxslvDmNTra5iDqewrzjECH3ScX5fd1P4PVOGtafNH/psSXdfBpRu0Aom0BXCJWs5fCvloQaBnGdmkUVEe/zPofUMG6exNzzrJKiYe12z1jCslPF6hckAcm+VsU8KRr2EnPEpWQjopDC2dAqEI18Moz3+DbDU8dshNKs7+R2LV/cOZszR4sVPrJrnLqOAZo1e4dvJ8BXXm9qrtAPx1wREm0Z79udlWeVQE4Dh0FQ==;
 c=relaxed/relaxed; s=zoho; d=orpheum.tv; v=1;
 bh=QbEe5b8/s1+kf+D5ww7MatNZ64YcQRf8m6zNlWZ0jIw=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: from mail.zoho.com by mx.zohomail.com
 with SMTP id 1797441675112616.7505215422643;
 Wed, 16 Dec 2026 09:21:15 -0800 (PST)
Date: Wed, 16 Dec 2026 07:21:15 -1000
From: Development Manager <developer@orpheum.tv>
To: "wireguard" <wireguard@lists.zx2c4.com>
Message-ID: <1a27fdf5f02.3a6b500a186682.3306617440384149648@orpheum.tv>
In-Reply-To: <1a27fd93fe0.7cdbe0d2181662.6783977478855670302@orpheum.tv>
References: <1a27fd93fe0.7cdbe0d2181662.6783977478855670302@orpheum.tv>
Subject: Fwd: device: a rate-limited handshake retry is dropped without
 re-arming the retransmit timer, so crossed initiations can stall a session
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
Importance: Medium
User-Agent: Zoho Mail
X-Mailer: Zoho Mail
X-Mailman-Approved-At: Sat, 19 Dec 2026 08:59:25 +0000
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

Hello, while developing something around wiregard-go I noticed a retry problem that causes sessions to drop from handshake interruptions, and one retry would fix it. 
 
 > Affected version: current master, commit b3bc704ef0ee21a36298601a9e1e5ff90377ac52, tested on Windows only.
 > 
 > When two peers send handshake initiations to each other at about the same time, both handshakes fail. The 5-second retransmit that should recover is then often skipped by the rate limit in SendHandshakeInitiation, and the skipped call does not re-arm the timer. No further retry is scheduled. Recovery waits for the next outbound packet or persistent keepalive, which tend to fire in step on both sides and cross again.
 > 
 > 
 > How it happens:
 > 1)  Both peers call SendHandshakeInitiation at about the same time.
 > Each sets lastSentHandshake = T(device/send.go:115) and arms retransmitHandshake for 5 s jitter (send.go:137, timersHandshakeInitiated, device/timers.go:170-174).
 > 
 > 2) At T+d (d = one-way delay) each receives the other's initiation. ConsumeMessageInitiation replaces the pending handshake state (device/noise-protocol.go:434), and SendHandshakeResponse sets lastSentHandshake = T+d (send.go:142-146).
 > 
 > 3) At T+2d each receives the other's response. ConsumeMessageResponse rejects it because the state is no longer handshakeInitiationCreated (noise-protocol.go:537); the log shows "Received invalid response message". Each side now holds only a responder keypair in next, with no current, so neither can send data.
 > 
 > 4) At T+5s+jitter, expiredRetransmitHandshake calls SendHandshakeInitiation(true) (timers.go:105). If jitter < d, then time.Since(lastSentHandshake) < RekeyTimeout and the function returns nil at send.go:104-107 (or 111-114), before timersHandshakeInitiated. The caller ignores the result. (*************HERE!**********) 
 > 
 > 5) retransmitHandshake.Mod is called only from timersHandshakeInitiated, so the timer stays unarmed. handshakeAttempts has been incremented, but no attempt was made.
 > After that, a new initiation is sent only by SendStagedPackets (send.go:343-346) when a packet is queued, or by the persistent keepalive. Both are aligned on the two peers: the keepalive timer was last reset at T+d on each side, and the rate limit opens at T+d+5s on each side. So the next attempts also cross.
 > 
 > Conditions that reproduce this thing: 
 > 
 > -Both peers initiate within about one one-way delay of each other which can happen if they start on a timer for example 
 > 
 > -One-way delay larger than the retransmit jitter drawn. Above about 334 ms the retry is skipped every time.
 > 
 > 
 > Possible fix: 
 > 
 > Either do not let the timestamp written by SendHandshakeResponse suppress a timer-driven retry
 > OR re-arm retransmitHandshake for the remaining interval when a retry is rate-limited. 
 > 
 > Note that when the delay exceeds the jitter range, retries that do fire on both sides would cross again, so a tie-break between the two peers may also be needed.
 > 
 > 


