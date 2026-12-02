Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B56D2606A322
	for <zx2c4-wireguard@archiver.kernel.org>; Wed,  2 Dec 2026 21:06:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zx2c4.com header.i=@zx2c4.com header.a=rsa-sha256 header.s=20261015.g header.b=Ra/vQ6Ru
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id d44a2e78;
	Wed, 2 Dec 2026 21:06:03 +0000 (UTC)
Received: from mail-ej1-x633.google.com (mail-ej1-x633.google.com
 [2a00:1450:4864:20::633])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 390877dd
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>; Wed, 2 Dec 2026 21:06:01 +0000 (UTC)
Received: by mail-ej1-x633.google.com with SMTP id
 a640c23a62f3a-c4cac7a7d3cso2045575766b.3
 for <wireguard@lists.zx2c4.com>; Wed, 02 Dec 2026 13:06:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796245561; cv=none;
 d=google.com; s=arc-20260327;
 b=mqhF5svE8RKVtlHy7NCkkuFvnuj62hI/QA8YFXZZsHRKZO50B7UUDKYBVV9jGHF47a
 0raWQSYYz+8oMdI73xt0n15nxMrucinIoDoDmU5CWCc5GUMaFIPGGaxkFwoHNDyBGNT6
 js/K56o+iwkPhuGy12e2iX1XCBnMsFcW3uEjLx/Pbn2XrBSC4SQcJtZbnG9IEE3+VIxi
 ixn9egU3ehHiQHvsCx8pLA6RQryCEMuj0d4ZoyzOSW9n9qmeJKfp8g3YXGgfIUqC1gAr
 EWsC6HVHpJ7zhVBEq4EU90GpSZd6aqZLpdmwKXd/bN5Be+gb5rU3Cc+LV6bkaM6YADn1
 2w+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=tEH34h5ocMygF/z1A627ManZPGGS+5cs3x/TpesGcTg=;
 fh=cbmrBJ2VTeHqed1EleqxTMgZ85mXXqMyAM7gH97enkQ=;
 b=mAAhX2kkzsQfE1F8E3GJR3lYPuChFOkKbgTvJ/Ql1TKpL1DrRF7W1b4w64MpjbrSt5
 UTw/huqtSjaHeG1QipWs+s+R88/5TR/IEwuBc9pcGE5/aaZrSSKkdtkI/8jebSfMBSKz
 /0FkxpLyZhjF3iWK+g70c0LkJnvqkPxQUUTEOTr+hgDzu1dTu26VGWczisVqlfJ9Jqx0
 lguikYmIgh+y3aCY192us6WMUmmpJciqgicLnaSQY0cS+DOWMVPXlDv+PdKzTIvI93El
 0jpOkOw8kKnNszQVa5xn1PFJ22H2RI/QH78EA/mQZ7myZkxiYPK355bzHe+LxFtfQnqh
 +Ihg==; darn=lists.zx2c4.com
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=zx2c4.com; s=20261015.g; t=1796245561; x=1796850361; darn=lists.zx2c4.com;
 h=content-type:to:subject:message-id:date:from:mime-version:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=tEH34h5ocMygF/z1A627ManZPGGS+5cs3x/TpesGcTg=;
 b=Ra/vQ6RuZNSM3B1VQ9qqtkUF/KY0h6hzdJSGaAmI7KeKH8AMKjA8MOLkfY0mwU8mar
 Fyt+epdHibcGtbuXqNk1kI6eZ1I+0I6H1a9f9LgJ/F4QhyQ7sqyhym0BuZsOz1IuK5LO
 qDePpOQCdSTvjCxw/V1rg9bLgl1ZAmZ5KE74laO7MFEDTKe9qdjsI0AzSzkqwgKZSA7X
 oZ8r/m/yPzbS3gb5FRTsSgMRIqjkWz/zQZWMalnGBRtC1gDJMcFA+Yw3o8X/oaS/888D
 AmQI7//A3JifoBBOQyhpu83jBlYdWm7F+4jC21RqdQwlYuKIWzTzN3Zu0k0X+tW05b9B
 sNiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796245561; x=1796850361;
 h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tEH34h5ocMygF/z1A627ManZPGGS+5cs3x/TpesGcTg=;
 b=Qn+3t8dsJDrHW59QrU8Vu5Fg81/zwhaznNPsSAEJdAXE0+LNwpRqgP1Go19p7NrUhQ
 7PUQA133EypD0iVPuWm3dQot4iKwCsBmig2N6kbwX57bP7qxfu46Ko8ohku+2LsS8nz8
 BMOSw08DmNYcKpoUw/nO77gC12Ej/BSp7q07wKlGKLwIxjBBh8Q6W5duCZSuESDwn3VT
 ZNLEThRlvnpoQhceJsQ9Qx6nnNRSpVbtJ7E7YH3QKR9pRr/m8PQeslVmgg1peGp2F41M
 LrAoGdvumhuyoAgsaKVzUnuC+imw8kg+KJjSPmxvg+70fC10vi6vGlglz0nmExTj4OBL
 jNRw==
X-Gm-Message-State: APuU4Z+tsuMdPiMXxcCJ/G6s8JyWQDrhNNGZvoE/YfjGGz00O86iYj1n
 xOxfEhATESzcPNBvbKHP8k66xzOgB9F60siAOs5kxBbG+qxQwCMICiPgdkTUoVEWqKhPpD5ADFS
 miYwE0fpCTqacvG84jupjdTy0Pu9togqa3P3kx6OGl4aygwyWMJone6PeWXdyyoES
X-Gm-Gg: AZFdTZdGk/AYCfwKVSZaZarh+KA6QUQZBHpmyW1JiR7HWQw+XNhMqolLmKHN/2l5eeW
 qNzaSOFQxSbupRBrvB3RUw5sII6zJNvv3CyXyqGBXUyL9QzhB7yeXk5OXb1fr+AzzNJ36i3ZHuE
 6enke3siQ4SJ3fomWYaMBSK/rn0o+u8FjNPsbfcgxQC9SjjSpR96EEGUhcmEgIp9VGJGhb0RH7o
 a5wFYONDnegw+ATypFebyQP+HIDtu1KwRPKCfCHOsp89RZvoUACgilUZR2nZr+SdqPLJ6WkkEup
 uT1V3qa7QWkS3UBMXto8vNgOxCLpgBrHKSaN2r9b2wPEmMwB/eHtbJ3IyskKrS3CWNZDekL2YpB
 9Hw2n/E7tdnrOLjqKDJ1iaGFeY5Xkgdw+BOzlSWxpi0HBUXnHcPwIddUta9Cy13cDOAS2QZf+ie
 Xr1zSKvGNjW1mj4IO1Zv65Di7Dbc3xqpk3gqwEO+GrGlqHsYg7YtpUTp6AZYQhMSp1EU2dk7I=
X-Received: by 2002:a17:907:d402:b0:c50:d92b:783b with SMTP id
 a640c23a62f3a-c513a88a860mr3456990666b.10.1796245561185; Wed, 02 Dec 2026
 13:06:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: "Jason A. Donenfeld" <jason@zx2c4.com>
Date: Wed, 2 Dec 2026 22:05:49 +0100
X-Gm-Features: Aa3M54rk7GdJM4i1gP0ZRrw8Mx-zxkB7L3CNzMsGH-Cueb3W90ltTpM5QhUNIyo
Message-ID: <CAHmME9q2tX3jgwndv3ky1QNqVrgP8FimK+oeHUVe6Wm_12iz6Q@mail.gmail.com>
Subject: Post Quantum WireGuard, WireGuard v2, ongoing AI discoveries,
 and so forth
To: WireGuard mailing list <wireguard@lists.zx2c4.com>
Content-Type: text/plain; charset="UTF-8"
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

Hey folks,

If you've been following the Internet lately, I'm sure you've noticed
the recent chatter [1] about mathematical advances via AI that might
impact cryptographic security. I wanted to email you all to let you
know that the WireGuard Project is aware of this, and is actively
charting a path forward.

Firstly, it seems this is as good of a time as any to mention that
WireGuard has a 256-bit pre-shared key option. If you have the ability
to use this, and you're worried about the implications of the various
advances being made, you might consider using it. If you can actually
pre-share a key over a secure offline means, the security of the
WireGuard protocol comes down to breaking that 256-bit ChaCha20 key,
which isn't going to happen, rather than any asymmetric primitive. If
you can't pre-share a key like that, you can run a variety of PQ key
exchanges (which I suppose now has come to implicitly stand in for,
"primitives that are not yet broken by AI"), or multiple of such key
exchanges combined, through an established WireGuard tunnel, and then
pop the result into the pre-shared key slot. I believe some VPN
providers are already doing this. These are both good solutions as
things stand now.

Moving forward, I've already begun investigating updating the protocol
for a WireGuard v2. This is not an invitation to "let's all design it
in a mailing list thread" or something. Rather, this is to inform you
that things are in the works. As you know, WireGuard is designed
around "versioned crypto." It seems like as things are broken, and we
need to roll out new primitives and new ideas, being able to increment
the version when needed is a good thing. When things are broken (well,
hopefully before things are broken), we'll roll out new software, just
like every other software issue that gets fixed.

I should be frank though - it is certainly challenging (though
hopefully not impossible) to come up with something really elegant
that preserves all the properties we know and love about WireGuard,
using the current crop of PQ crypto primitives. ECC was really in an
ergonomic sweet spot, which we'll have to move on from. But so it
goes. Cryptanalytic progress moves forward, and so will WireGuard.

Jason

[1] https://www.nsa.gov/Press-Room/Press-Releases-Statements/Press-Release-View/Article/4662430/nsa-advises-immediate-transition-to-post-quantum-cryptography-to-protect-nation/
