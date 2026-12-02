Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF9EE606A333
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 11:32:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tafkas.de header.i=@tafkas.de header.a=rsa-sha256 header.s=kas202610290051 header.b=X2SezHOS
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id aff42d44;
	Sat, 19 Dec 2026 09:06:28 +0000 (UTC)
Received: from dd45328.kasserver.com (dd45328.kasserver.com [85.13.146.243])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 0a436088
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>; Wed, 2 Dec 2026 13:15:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tafkas.de;
 s=kas202610290051; t=1796217340;
 bh=kfF/3FEnNcmH8kPbN0o2Qkt302X6C2MTnRLmChWVcPU=;
 h=Date:From:To:Subject:From;
 b=X2SezHOSrm7UvSQrYWRQbBYyolIJvNOgzmmnTs29wHA3AFnO1cE/njSLAsZwI7/4E
 x3nZx4c+hLgq3RUArf+EjlVLqSKM5J9E94R11mGIjlXfZpb4YjN0UW1Yeje/4Vb8z5
 VgxIEOqZ74v+lvwQZri9ETVqHGMInDWvokFopjwTTiOb+jc77bN7uTry0aIKZYNNBK
 O+UAVJFL96Q2US05XYndxo2mAVdNDIQrdezTiDbku+ZmAQjPd2JyUXP1FtUZM4ezQh
 e4tTSAJngXsE3DV+DqlRq0yYYOm36/IXSIvPzli4EQVuAf6zKv7CegTtMAG8AxR42R
 P2wqVMW0ONIrw==
X-KAS-Sym: v3:f51bdf72230551df:IYrvFCNAMA6oUynSO3JnO29fK6WHLk1Pti/iGKddkMp9h
 66CDwr74Ms+pTkOCfpQFsc0mj1R318LLl3vg8zFkexlIBNx3fILoPXNvve/xDrtLg1C+RtWL/WX
 tczH4JeZSJ9GRs5/B/wwONybcxB2nLGT+AjrluVx/oM55NTLuNf2uDtKQReLb7WnbEd+6xLKk6y
 M7K8pBjLTb/8+zJ4E+BNT3uaTPCZl9SKa9tU8oduRGAHC33r5LM6VkNcPqTX7yKbDXgRiOV0U6L
 z3+VKSjZnN8FC5m1wea5/iKCLP1cl4Z1p7CIbGgORcLNEb1NRHx1Zw+sJIT01SOjABPJ1klA==:
 51Qd7++m9U5iTqiPgwkb8AJvCg3WzJGQqd+nFoRtdTHl4LJcNbWCs5lReunvYuoWsj+WrOUQeQ2
 GHRHTNyV08d8szlGFdAC846Kj/TmWADpfvQSD/k3PznSnnkY8ESlRUrutRR/8aQPlLCdyx69I3g
 18oekGfwzOG4OauysMLp/DLFVvrk0Fu7RN7/YuJ6B6cdLAs1UGSFVlmwrkyEme5q5P+RZN/vocl
 5/cuCoJxq79jYuuf5jGxvfy5iA/pzE63+zbM1Sq+CmGTNrpOL2+oVq4gFFro5Ia5BwmIAOJ5KNj
 5dCfE3tEq8DnClSKNk2cx1NkX8GSOhihBCyIzvUin1t4zDu2zu/Sqqrb3ro/da5dKjuRQmp8FT2
 cQMypd/u0YTKBmrbSAXEDyJtwMrXP+C317O/uKP5+XHufiLbUuB6P+hDOQn74KAYgGsxqwG5EUd
 2u5LcZ1TQAP3FNQlQBmnKM2MaHF7bwQZN9hOC8kvcZ9palnPFtbS0+OOsu1jI+ZkYytsvG2dpzE
 gg3WvHxG+0nvsRgTqrIipmqB6W/qN8Yc7RJ4SWJBbucu0rTm/ji34f32Bx6hwZ9fu6SD1jalPCh
 qxqNfgUSqaBcwzrGpGWsq3WKIhTO
Received: from post.tafkas.de (dd45328.kasserver.com [85.13.146.243])
 by dd45328.kasserver.com (Postfix) with ESMTPSA id 2D57B270007C
 for <wireguard@lists.zx2c4.com>; Wed,  2 Dec 2026 14:15:40 +0100 (CET)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 02 Dec 2026 14:15:40 +0100
From: Stefan Weber <wireguard@tafkas.de>
To: wireguard@lists.zx2c4.com
Subject: [PATCH] conf: respect resolver order when selecting endpoints
Message-ID: <ff9b55207222ec687eb80e41711d341f@tafkas.de>
X-Sender: wireguard@tafkas.de
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Spamd-Bar: ---
X-Mailman-Approved-At: Sat, 19 Dec 2026 09:06:27 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Windows client currently selects an IPv4 address even when the
resolver returns an IPv6 address first. Use the first supported address
in resolver order instead, matching the behavior of wg(8).

Signed-off-by: Stefan Weber <git.commit@tafkas.de>
---
Tested on Windows: the resolver returned IPv6 first for a dual-stack
endpoint, and the patched client completed its initial handshake over
IPv6.

  conf/dnsresolver_windows.go | 9 +--------
  1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/conf/dnsresolver_windows.go b/conf/dnsresolver_windows.go
index 4b6264c..629c242 100644
--- a/conf/dnsresolver_windows.go
+++ b/conf/dnsresolver_windows.go
@@ -7,7 +7,6 @@ package conf
   import (
  	"log"
-	"net/netip"
  	"time"
  	"unsafe"
  @@ -63,21 +62,15 @@ func resolveHostnameOnce(name string) 
(resolvedIPString string, err error) {
  		return
  	}
  	defer windows.FreeAddrInfoW(result)
-	var v6 netip.Addr
  	for ; result != nil; result = result.Next {
  		if result.Family != windows.AF_INET && result.Family != 
windows.AF_INET6 {
  			continue
  		}
  		addr := 
(*winipcfg.RawSockaddrInet)(unsafe.Pointer(result.Addr)).Addr()
-		if addr.Is4() {
+		if addr.IsValid() {
  			return addr.String(), nil
-		} else if !v6.IsValid() && addr.Is6() {
-			v6 = addr
  		}
  	}
-	if v6.IsValid() {
-		return v6.String(), nil
-	}
  	err = windows.WSAHOST_NOT_FOUND
  	return
  }
-- 
2.47.3

