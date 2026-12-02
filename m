Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF2AA606A33A
	for <zx2c4-wireguard@archiver.kernel.org>; Wed,  2 Dec 2026 12:17:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iKsaDEs9
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 14b993ed;
	Wed, 2 Dec 2026 12:17:42 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 8fe60a0f
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>; Wed, 2 Dec 2026 12:17:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796213856;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=VvgNkw7ZUzgYA/5ZkK3QMz7OYQ0I1vr2vdPXFPcFIXg=;
 b=iKsaDEs9xZUThpSXTZ4pAsPAsCuJ+QXNzyeeSBmVLP3J3ku9b9lIHmX9D/dwMMZZZgN6rQ
 BZVtWPWniHx5rDg1CSqzFuBUSLZi5iQxmgaS/qZnLQrHkDuZqReiWfm8wJTttvnBBybe7Y
 W7qR2O4U2+e1qqyPMvi976vPmlhojvo=
X-MC-Rep: binary re single
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-567-RenZyytzM2-bND28SB_Spw-1; Wed, 2 Dec 2026 12:17:34 +0000
X-MC-Unique: RenZyytzM2-bND28SB_Spw-1
X-Mimecast-MFC-AGG-ID: RenZyytzM2-bND28SB_Spw_1796213854
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-4a7c864000eso7571443f8f.0
 for <wireguard@lists.zx2c4.com>; Wed, 02 Dec 2026 04:17:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796213853; x=1796818653;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VvgNkw7ZUzgYA/5ZkK3QMz7OYQ0I1vr2vdPXFPcFIXg=;
 b=jE4AEDgu0xzdWi1EFF8ZsVAHPLDx8VBZMHa8GWWrxpkREB0PpvnfcumOZhZ+Xz5hQB
 sqghVjwJa8jM/681sn29CSL9pGIpjhJgXkizsK+djf0qOlU8FrOT9xjDaT/zcbn0Gdsd
 DnsOFqDmi2vTOsv/ePSEtJrTl0Ug+JvjgKSLQVctPDbSg10nZXrqeL1ZQdGpJlH11CZR
 lzuaim1BcdWm7FMGt+cInWNQ1EZTTadgm2nENs4jTFaLQoYcLhvIp5nSVlEFbu/orPWY
 9YVpR/0xFIl8gWitTcJ4m8fAu507kgbZaQesOvhQ/l5P++8Cm3s//+XaZKjp2ujCP+zO
 z6rQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGUzUqGkQPOp1r11C7qzyUe3wMF2pg9nKDyFSlZGUkiEg2r49Yu9cJg+dJPhognqaKV6X761R1zliY=@lists.zx2c4.com
X-Gm-Message-State: APuU4Z/STz3+mgRelGqy7kGlKzhFFgsXc5HMYmtntgl9zvsu7Wsg4EHY
 qRazUKULdzC5e+8RmoDM6iVn7nDLLsQfWqyELFY2T1DOOSlqv+2s29Pi3vuwrhvcEJ6t+GPmVmQ
 cruovhJ/ru0WIO2v7nXzTmJdL4rInyxASr1yteoLqjcEyIcF6jddDcl5QNDiOIw==
X-Gm-Gg: AZFdTZdyTh7KmYDkF8BOvqhXGkD7DU2n9Cz5JebAeJ/Ui9rH/JHDOBYFyvKnaPZx0Wz
 XksAyMbc3l7G2aAJ8zlG54XFq89jRGcSbrKwYpfX1hAG6Hvl5MglF5gh8cLfc3jMnb3O67KYBWn
 O2ZB3PVkYTj3Q6xFI4M+NMibp/irUS+2HsHG4BVwoyHTdFyV0UuvpNLlcXXZXxgHTv4L9FCRbLe
 wVf1gQtVl8s+enl+Yusk+DVYhy2kiJNUitwwUA0lBohlBNsa4mji5TdiXeZiH3UvwM4Z49/+O2f
 hKa+cVPa9x+kUs10bBAUnbsbzJPsspMC1SwysUKQiVEKl9Ji0LbNtXF08gNCloOx+pSUjgV2RuD
 Pa9V6Jk/vY03o11vylqJ8tSAvTU6qC7ltOmNVKa3Q1Dqshu5oZ+lxBmODP8tGRW04tk/QmHpMgg
 1K7xgq5V09VSC+m3CAezd8JJmRp/SJKAIuMjrjIw1fmEU=
X-Received: by 2002:adf:e183:0:b0:4a7:790c:4a56 with SMTP id
 ffacd0b85a97d-4abb5cc17dcmr69392969f8f.33.1796213853717; 
 Wed, 02 Dec 2026 04:17:33 -0800 (PST)
X-Received: by 2002:adf:e183:0:b0:4a7:790c:4a56 with SMTP id
 ffacd0b85a97d-4abb5cc17dcmr69392927f8f.33.1796213853294; 
 Wed, 02 Dec 2026 04:17:33 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it.
 [82.192.128.231]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6c61f558sm79030632f8f.58.2026.12.02.04.17.32
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 04:17:32 -0800 (PST)
Message-ID: <444510d0-308a-4d82-8725-01ff1dea2020@redhat.com>
Date: Wed, 2 Dec 2026 13:17:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] wireguard: peerlookup: avoid redundant peer pointer
 store
To: Zheng Shuhao <viennaoffh@gmail.com>, netdev@vger.kernel.org
Cc: Jason@zx2c4.com, wireguard@lists.zx2c4.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 syzbot+434045ea68296f3f0219@syzkaller.appspotmail.com
References: <20261124150517.565-1-viennaoffh@gmail.com>
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261124150517.565-1-viennaoffh@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 9kxFJonpOs8pSayva9qregSxDM9zSUBgen3EEhNHszU_1796213854
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/24/26 16:05, Zheng Shuhao wrote:
> syzbot reported a KCSAN data race between
> wg_index_hashtable_lookup() and wg_packet_decrypt_worker().
> 
> wg_index_hashtable_lookup() obtains a reference to entry->peer, then
> writes the reference back to entry->peer. The peer pointer is set when
> the index entry is initialized; the lookup does not need to modify it.
> Packet workers read this field concurrently, so the redundant store
> triggers the KCSAN report.
> 
> Keep the acquired reference in a local variable and return it through
> the peer output parameter instead.
> 
> Testing:
> - Built x86_64 with CONFIG_KCSAN=y and CONFIG_KCSAN_EARLY_ENABLE=y.
>    CONFIG_KCSAN_REPORT_VALUE_CHANGE_ONLY and
>    CONFIG_KCSAN_ASSUME_PLAIN_WRITES_ATOMIC were unset.
> - Ran a 120-second local QEMU stress test with bidirectional UDP traffic
>    over two WireGuard network namespaces. Four iperf3 ports with -P 8
>    generated 32 streams per direction (64 total). The baseline reported
>    39 races involving wg_packet_decrypt_worker and 115 reports involving
>    wg_index_hashtable_lookup overall. The patched kernel reported none
>    involving wg_index_hashtable_lookup. Both runs completed successfully;
>    unrelated KCSAN reports remained in the patched run.
> - The upstream WireGuard QEMU selftest suite was not rerun with this
>    exact KCSAN configuration.
> 
> Reported-by: syzbot+434045ea68296f3f0219@syzkaller.appspotmail.com
> Fixes: e7096c131e51 ("net: WireGuard secure network tunnel")
> Closes: https://syzkaller.appspot.com/bug?extid=434045ea68296f3f0219
> Signed-off-by: Zheng Shuhao <viennaoffh@gmail.com>
@Jason: I assume this will go via your tree first, please LMK if you
prefer we take it directly.

FTR, the data race looks harmless, this is net-next material,

/P

