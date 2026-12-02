Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2AF8606A327
	for <zx2c4-wireguard@archiver.kernel.org>; Wed,  2 Dec 2026 12:32:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=zx2c4.com header.i=@zx2c4.com header.a=rsa-sha256 header.s=20210105 header.b=iWFyI+Vb
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id d83fb51c;
	Wed, 2 Dec 2026 12:32:53 +0000 (UTC)
Received: from mail-pj1-x1063.google.com (mail-pj1-x1063.google.com
 [2607:f8b0:4864:20::1063])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 30cf9b12
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>; Wed, 2 Dec 2026 12:32:47 +0000 (UTC)
Received: by mail-pj1-x1063.google.com with SMTP id
 98e67ed59e1d1-3b09a83d12aso9023603a91.2
 for <wireguard@lists.zx2c4.com>; Wed, 02 Dec 2026 04:32:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796214765; x=1796819565;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:dkim-signature
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=tEXgUe9FvXXU00p4HlocjhuMoMszTdVMlCuvrOYHjRU=;
 b=NL6utHiYqJxr7Qd8gdEVMz3Nn1aBT8W5mcL3kr0FXhve4zQCjmo6y3HbtrdHotA3aN
 b3jn95moyR/K8E2M7LU0NXO1GYKIoTL+DFXzboP0QW4Ph1ixbWfMhLgeeFHYMbkP3C/I
 XDje7SLfklwS2/XtPAzLO6qRhKHgYtsxv6vXQ+7rF394bgJzo2/ronG0eftkyVWffMeM
 1WoDM1Jw2bQRO/psn8RQeB5qIO96sG06A+WK6XbReG4yhVZqaFUWsmNXea49jJD0Ofpc
 bgeUw5j3zR2Ms2uWSfMetXokw+f4Q0jSuY3Wy9PD6LztVq1921Z+hm/jFzVZ5r2wgsp5
 JNKA==
X-Forwarded-Encrypted: i=1;
 AL+hErFWlEUvbCdTZ/ZuQEizAN9Sa4oP3CDhYDWlvZAtCyCQWvRrSI+MgNvZUecAe6DSTFpNZF0GNbSsYiI=@lists.zx2c4.com
X-Gm-Message-State: APuU4Z9ib7Al4iQ/3XKjgIp9rh/l+UHFiARFJ/0fcD5GJoXzvWTvjF8C
 MA+mGk1ginWys6C3Fs+jF4cNS6lQ9XT0Csm0cHgoxLhBcgkIWB8aTIIIGT3TugXna4QRDj5pL7i
 6jQbPxxOLitpgGyJ5foQ6klvZww63k7pJZZbuHXgw3A==
X-Gm-Gg: AZFdTZfmlb/New/cxdtwn5VunFwBQthfNOkMOAW8VsPaSlQfoQWFa+wa4RkNtcWFvz4
 Kr+f14W97xR9Wp1lIYE5AyLtJcvtu6CzYfYc1+l8sxTZwlCBGiVPsmwN1pBIvlnTQCOrCdMeNp/
 mitkz7wKNxDozWy2dZ0J6DTW4fI6jMQ/sjq68cDx7kAsbhtkUtp5PgI0AE340QRtfmQVN81g4jx
 0oF8oh6Dy9K5Vy957Mu4buITl+iLib8Q0vZYYrN2t3ZiEhkQwPL789vT4nIgxSm1S/SG2Du0L94
 6Mlu9CYuP/DQA6feTykVX9LeOTrwwHEyyD6dBVe/wabiMxEKmsn6yHd/zN8Dwh6Hh9gk1ABjHGd
 oRg==
X-Received: by 2002:a17:90b:1dcd:b0:3b0:9e2c:9b57 with SMTP id
 98e67ed59e1d1-3b41c7c7a57mr44169187a91.4.1796214765303; 
 Wed, 02 Dec 2026 04:32:45 -0800 (PST)
Received: from zx2c4.com (mail.zx2c4.com. [104.131.123.232])
 by smtp-relay.gmail.com with ESMTPS id
 98e67ed59e1d1-3b41d245549sm13092058a91.2.2026.12.02.04.32.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 04:32:45 -0800 (PST)
X-Relaying-Domain: zx2c4.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=zx2c4.com; s=20210105; 
 t=1796214760;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=tEXgUe9FvXXU00p4HlocjhuMoMszTdVMlCuvrOYHjRU=;
 b=iWFyI+VbhLb4OePojrfsr2m7THl+RsJiAf+A3KDBZbruWF6AitIxBmtXzEDq+RaU+SVJ7O
 qgj0UT0p4HlH0kj+fMQKoQJlciekQ2n5LtkURILDvFKICL1XknYf6uCP+JIK9+i3lWodGY
 xmeMP+DLf6klWhiuVwF3zHnOVcne0+c=
Received: by mail.zx2c4.com (OpenSMTPD) with ESMTPSA id b06f61d8
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Wed, 2 Dec 2026 12:32:39 +0000 (UTC)
Date: Wed, 2 Dec 2026 13:32:37 +0100
From: "Jason A. Donenfeld" <Jason@zx2c4.com>
To: Paolo Abeni <pabeni@redhat.com>
Cc: Zheng Shuhao <viennaoffh@gmail.com>, netdev@vger.kernel.org,
 wireguard@lists.zx2c4.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 syzbot+434045ea68296f3f0219@syzkaller.appspotmail.com
Subject: Re: [PATCH net] wireguard: peerlookup: avoid redundant peer pointer
 store
Message-ID: <axAP5TSs9YD0Z9yt@zx2c4.com>
References: <20261124150517.565-1-viennaoffh@gmail.com>
 <444510d0-308a-4d82-8725-01ff1dea2020@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <444510d0-308a-4d82-8725-01ff1dea2020@redhat.com>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Yes, this will go via my tree.

Jason
