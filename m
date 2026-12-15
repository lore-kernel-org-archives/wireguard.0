Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B63B5606A331
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 09:50:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TSWIinfy
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 3f7cbb0e;
	Sat, 19 Dec 2026 08:59:49 +0000 (UTC)
Received: from mail-pf1-x435.google.com (mail-pf1-x435.google.com
 [2607:f8b0:4864:20::435])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 6a3a1430
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Tue, 15 Dec 2026 13:46:06 +0000 (UTC)
Received: by mail-pf1-x435.google.com with SMTP id
 d2e1a72fcca58-8dc85e3adb1so374491b3a.0
 for <wireguard@lists.zx2c4.com>; Tue, 15 Dec 2026 05:46:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797342365; x=1797947165; darn=lists.zx2c4.com;
 h=content-transfer-encoding:content-type:in-reply-to:from:to
 :references:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=153+FgLl0FFUlKUAxkoJ8F4mmyp2siceGfAanHea0hg=;
 b=TSWIinfyRBft0zrRxOKpZT69Q3Sz/lX/s6GAqzBZsCWyetyCCHyldE7qQJWvi6Q0l0
 7GiWPjTKZ13V6SO41Y/lmYeAljjuhE06vEw/H0cz3jVvlQpcTV1hTTNg9lTMrrWuNwaw
 LB+NHVy/CvjcNHkHMTeQbn1JbJg6SLVpBEoQ7nyPGK/cpCdSmPSS/K4ubx/iUgA7GUWn
 cMyfqPpJLZ4GoOz09TIXgZ4+i0aMVLJ4dcMz0CgzCeFK7W7uUj0+w/jDpYRkoXQfWRmN
 4mqW09juyHA8A8nuTdYf8gXWWbjMCcKmnpyv5ZAoEkwdLoYcVqx2l614Wx+8r30H56Hi
 4sqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797342365; x=1797947165;
 h=content-transfer-encoding:content-type:in-reply-to:from:to
 :references:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=153+FgLl0FFUlKUAxkoJ8F4mmyp2siceGfAanHea0hg=;
 b=ZX6VHCnECNTkXGBXTgqGDOi/W3fBMirvyaRxpX6prkMIVuY9ZQkFsfGmdF0vmtyvsZ
 QZwwe1l71pOFfyfkDWfI2fpCjQrDldmJ2aWucTWhhMCGXzgsiixVA2/iRZo7tr58Hapd
 vro/voFhJUsvPSDPI/ihZajKhxn790+xKbrcX01sFWDC8rHZe1kFUZ42xVzAvQf/Lo4l
 nWdtBgq3NroyNdaP7OihGgWQrQjnqnj6DyyEwoSPbO7fBAYM35eH1vsFVupDfgGXFIsy
 dDJJZ5hZ8cGaaXEnDsJhQ/3vNCIolYUY/a3LuxhWhswNUD0QwIOD2dIAqxV1blmjjQaS
 2Zhw==
X-Gm-Message-State: AB4q+uHdf71luV9dkMg43nStVGXGX/SWFCgU9js94rUVavCPuZBjn0vA
 jNlfHTRaEMFLG46shFoPW5Jn/6bxFfXEQqXQyKSl2H27w/BHfQugs+PorTphIA==
X-Gm-Gg: AZFdTZc8Qj/XrGHdavkUqCOg0cgnUIIRrnqZFdQaeGM7aQg2oTRwPmiGwVnturaEus0
 9EtIFR73mZaJBBu5NGyg4HTpJqSnvI7rm1k8YfiaL647yz3wEQYvd/aYMobR9+s35VbqB47q0Id
 33EhMFoC1b+fu+R4wd6oKgRpxWTVZqpORpLslfn2m2xeB1iO3La+LBxwZcw+DCxjDRlfg9wvmrf
 xgsaxxXsnr/iTEvkBA9x57/bS4cZeKM7BwPKYyAqVoEl5u6SDz9UBItU9JswLphdDB1GP2bVeD4
 f9elE+ri1djEJ/UsepVYs5NRMkP4lcNelSHR0E4JR0IpQF0Ny3RFTVj+ziOpVYP8/UGXZ02wql2
 +aoWk6ZTajh7tyyX8PCsdDecR6pDZ99ASSE013i1zS1ciBouMC1UsFKV/3F4LQCod1ZBEhRjhRe
 34QYRzQFUTQbNg5HNgN525nQNJGlaJhwsomCRhjJjp5BuWl6ykK3rMk+DcM7ArjG1iLK8WqZVvr
 9NfGW93A2uEvjVSXaov2lZ79O8JWCPIXJjFZi1ltswKxQct+m9Gl1gViSg2TJGwR0BkZaSr6ZoF
 EeJiZ9HTs/wu+uUUyFcTHt8=
X-Received: by 2002:a05:6a00:92a6:b0:8e2:3cd6:4243 with SMTP id
 d2e1a72fcca58-8e9ea9c6c82mr7873264b3a.22.1797342364203; 
 Tue, 15 Dec 2026 05:46:04 -0800 (PST)
Received: from [192.168.254.161] ([200.61.41.6])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7ab74110sm2118637b3a.57.2026.12.15.05.46.03
 for <wireguard@lists.zx2c4.com>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 05:46:03 -0800 (PST)
Message-ID: <315d3854-5b6d-43d2-a18c-8d0ecc6d92c8@gmail.com>
Date: Tue, 15 Dec 2026 10:46:27 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Wireguard client Windows
Content-Language: es-AR
References: <debafe26-2bc8-4db3-803b-4fa3d0a98ef2@gmail.com>
To: wireguard@lists.zx2c4.com
From: "Fontana Daniel (DESARTEC S.R.L.)" <desartecsrl@gmail.com>
In-Reply-To: <debafe26-2bc8-4db3-803b-4fa3d0a98ef2@gmail.com>
X-Forwarded-Message-Id: <debafe26-2bc8-4db3-803b-4fa3d0a98ef2@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Antivirus: Avast (VPS 261215-2, 15/12/2026), Outbound message
X-Antivirus-Status: Clean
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
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

I have a question regarding the WireGuard client on Windows. We 
frequently experience an issue where the VPN tunnel does not start 
automatically after Windows boots. We found that the tunnel service 
starts before |WireGuardManager|, causing the tunnel to fail and abort 
startup. We resolved this initial issue by adding |WireGuardManager| as 
a service dependency for the tunnel service.

However, we are now encountering a second issue: the tunnel service 
conflicts or shuts down when the link drops or for some unknown reason 
(such as temporary DNS unavailability during boot).

Here is an excerpt from the WireGuard log:

Plaintext

|12:15:02 [TUN] Starting at boot WireGuard/1.1.1 12:15:02 [TUN] SCM 
locked for 2s by NT Service Control Manager, marking service as started 
12:15:02 [TUN] Watching network interfaces 12:15:03 [TUN] Resolving DNS 
names 12:15:08 [MGR] Failed to find matching adapter name 12:15:15 [TUN] 
Host not found when resolving domain.subdomain.com at boot time |

This is conclusive regarding that startup attempt: WireGuard could not 
resolve |domain.subdomain.com| and ended up shutting down the service:

Plaintext

|12:17:43 [TUN] Unable to resolve one or more DNS hostname endpoints: 
Unknown host. 12:17:43 [TUN] Shutting down |

Windows Event Viewer also confirms the failure:

Plaintext

|13/12/2026 12:17:43 Event ID: 7023 The WireGuard Tunnel service 
terminated with the following error: No such host is known. (Unknown host.)=
 |

Additionally, we noticed in the WireGuard source code that when 
|InstallTunnel()| is executed, it configures the service as follows:

Go

|config :=3D mgr.Config{ ServiceType: windows.SERVICE_WIN32_OWN_PROCESS, 
StartType: mgr.StartAutomatic, ErrorControl: mgr.ErrorNormal, 
Dependencies: []string{"Nsi", "TcpIp"}, } |

Shouldn't |WireGuardManager| also be included in the service 
dependencies by default, like this?

Go

|config :=3D mgr.Config{ ServiceType: windows.SERVICE_WIN32_OWN_PROCESS, 
StartType: mgr.StartAutomatic, ErrorControl: mgr.ErrorNormal, 
Dependencies: []string{"Nsi", "TcpIp", "WireGuardManager"}, } |

Also, is there any recommended way to prevent the tunnel service from 
terminating completely when DNS resolution temporarily fails at boot or 
after a connection drop?

Thank you.



-- 
Este correo electr=C3=B3nico ha sido analizado en busca de virus por el sof=
tware antivirus de Avast.
www.avast.com
