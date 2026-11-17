Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3FE2606A331
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 09:49:51 +0000 (UTC)
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 57a6c76e;
	Sat, 19 Dec 2026 08:59:40 +0000 (UTC)
Received: from mailstore.flatline.de (mailstore.flatline.de [194.29.232.123])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id f8c0f22a
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Tue, 17 Nov 2026 11:55:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2ACDF702CF6
 for <wireguard@lists.zx2c4.com>; Tue, 17 Nov 2026 12:55:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flatline.de; s=dkim;
 t=1794916539; h=from:subject:date:message-id:to:mime-version:content-type:
 content-transfer-encoding:content-language;
 bh=yNmt4MphjDR3/2D/2yJN7E7eKs0nuwVpEtqNSs3BOaw=;
 b=MXIRYEvB4VMjNtEwQEOs3oegN4v4k9J/PkZ09OPUiuxT2RvHhmUKXLPYhuoQ0gSTtRyyV4
 lBcnHSaarM4mCeX1qAB/NE0drNFTiu1J7H1OenFfURb3oEJicupCckA3u29j49qllTkJAT
 ZpO6++hfkfPAM1a9XbuZLzYbHjXGoBaAgULGlAWCyIfwwJAuHOlxjTVYABWATriHL0uEwF
 GeWABdY87j5A3qKb/1OMt18qgppvkFXb9RPVxmq0ay4sHXOShd8kqeHQd8DI94kKB901ll
 Ie2hi4YwNDl8/4E4s8DZL5Q6u2MgTI61N5uUcgzumIBpkkRIbt5LLkg9N8B18w==
Message-ID: <f97fa5b3-b98f-4f27-90c5-9bccc3c7536f@flatline.de>
Date: Tue, 17 Nov 2026 12:55:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Andreas 'count' Kotes <count-wireguard@flatline.de>
Subject: following endpoints with Dynamic DNS entries by honoring
 A/AAAA-record TTLs?
To: wireguard@lists.zx2c4.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Jason et al,

first of all: thanks for this awesome bit of protocol and software - I 
know it's an effort evolving a lot of people, but I've benefited 
tremendously from the Linux, Windows, macOS and iOS implementations all, 
so - thanks!!

My issue (which I've searched for in the archives, and seems to be the 
same problem as 
https://lists.zx2c4.com/pipermail/wireguard/2020-November/006091.html 
has, with no later traffic about it) relates to stu^Winteresting 
commercially driven decisions of German DSL infrastructure, mainly 
automatic disconnection of the PPPoE channel used to deliver IPv4/IPv6 
over the (always-on) DSL-channel in German networks to refresh/recheck 
validity of the RADIUS-account backing the user subscription in this 
infrastructure.

Net result for WireGuard is that the user endpoint very likely gets a 
new IP-address every 24 hours. While connecting _from_ such an endpoint 
to another endpoint (with a static IP) is supported very well, 
connecting _to_ such an endpoint runs into problems when the IP address 
changes.

Connecting to such an endpoint requires knowing the current IP of it - 
this is usually solved by the endpoint publishing its IP address to an A 
and/or AAAA DNS record with a low TTL (usually 300s, 900s or similar), 
and WireGuard supports this just fine.

Where things break is when the DNS entry changes - WireGuard doesn't 
seem to notice or care (yet), so the connection just stops working or 
even seeing handshakes, mostly because its just sending its packets to 
and IP address where the endpoint no longer lives, and even a different 
user might already live. Packets from the endpoint might still arrive, 
but from a new/different IP address. The counter for the "Last 
Handshake" keeps on rising all the same, and the VPN connection is 
essentially broken - and unsolvable until something or somebody triggers 
a "disconnect/connect", or the host reverts to the previous IP by pure 
chance, which is usually highly unlikely.

My proposal would be to add the following logic:

- If the "Last Handshake" time is higher than the TTL of the DNS-record 
(A or AAAA) used to resolve the endpoint address on connection, e.g. the 
DNS-record expired:
- fetch the DNS-record again, verify the new entry with the old entry, 
e.g. whether the resolved endpoint address changed
- if the resolved endpoint address has changed, log and update for our 
connection
- hope for the best - uh, give the user a most likely working VPN 
connection again without disconnecting/reconnecting

I'm willing to help with implementing/testing and would benefit 
immediately for an update for the Windows 11 client. I can also test on 
macOS/iOS and can touch code and test on Linux.

Thanks for having a look!!

    count

