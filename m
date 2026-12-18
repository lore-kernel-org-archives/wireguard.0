Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8428606A332
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 12:45:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DdyMnheA
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 67599960;
	Sat, 19 Dec 2026 09:11:11 +0000 (UTC)
Received: from mail-pj1-x1029.google.com (mail-pj1-x1029.google.com
 [2607:f8b0:4864:20::1029])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 444259cd
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Fri, 18 Dec 2026 13:57:58 +0000 (UTC)
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3b564fe29cfso1077238a91.3
 for <wireguard@lists.zx2c4.com>; Fri, 18 Dec 2026 05:57:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797602276; x=1798207076; darn=lists.zx2c4.com;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=rGjIWy915STx4ydu5nQJhMI7j5ya3Wljdp9+rI8HE7c=;
 b=DdyMnheAFQFVFfddpZNjqeo+xUFGy/5XNUPnQP7nfINg3PCHk5El4l2OHbUeMWFTxQ
 48P3cTctiKfZ3WLSNsRsSQcO+6byHS+P14fKdzZK3roHjfXHCSh6b1u3x0LFxVxbze4m
 8L2dBymCOMY2Y4JYfgFd9mCIwF+xlEjIHnJJ8tWz7TRaMtC3dTF5P2+OsdM3xTCYXVMF
 5IVv9AaaXA5W+toDww4vtURHFwBFkt8i3LP4CTlXrj/TNrUkmjwRiv/5wnJaVu/S7Nry
 j0dahp1UkNfVMx7GUsCx3ETFEUNz6jlyI99j4o08Ch1pI92EBXsPexC849hmBYdYunB0
 BOeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797602276; x=1798207076;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=rGjIWy915STx4ydu5nQJhMI7j5ya3Wljdp9+rI8HE7c=;
 b=WA6tMnVd+KYNX9XXBx/NYAvMKE6m6PudgxDDEvJe55fxQ4sBDwSvZS5k3kBwGrJKky
 WpfommeUYQBK9ZJ9ZirtIzJhxI/sX9wKWyf5fQrxwE68Euksh4YHf71Sdz1XqkX1Bw14
 lzbLNwVHaHGj47TumYI7kCieRpHZ5AWEID/gm4Jzf0yzjgMUCQporURtojnpjTYA303V
 yH2ZLPBNpM78Y5Qld0+Xn5rOwCoYwLPzXSRNyHADXeYRmnDSv7m50Tu1zGP6bZdQCYY7
 0HtYl2DyzppMrd1Ky/8syI0cGK5xesKlqHVU/n2k6I1XqZ8SD9W32DAgAzGmHo2n64q+
 8KvQ==
X-Gm-Message-State: AB4q+uHM+NUK0mKD+7bGUqd5p12uUxP3Ezmw76ZQI5lbzvgl54cMPqKe
 1/ThrZHD2d18eDDOXMKkb9lURkloyb/ArkdFn/kWEA/9s9LkFK+nXPp05G39HiY/
X-Gm-Gg: AZFdTZcQTfQcuHLl3OagFbPOPRb+qUFQm0OkW5/kNe8Six43rJZbrRm6tp9OgrTjAF6
 L91OkbURB2ftOeA5hft3P0LXNMWyFB6fyn1neYQ5noIRifW8mHSGI6thJPGU/3fHf65WQm3eoHF
 tAfuNSUr61FyYmpC65idok1E7gwuRdVn3KFMDT0MwinS/+gmvxH9RBC9m6nB1eRfiqOVVXZb3tp
 ayiRYhi3GR8RfnTN+aVB85BJ1i6wOsSqLQmJ1QKJqI6tto+Uc7CSur2ETUB1aiInqh1C4sraPXd
 fQV2DSTii5JBAzQAiOCnlPH9ZmkhC3KZl1udan1cMByaYBhpcy1zDv6FszfTjmA2PTu/5lBY3i6
 +g9CgvmgvpQ00I44s9iTc7n0LoVd1TMrxISSWCxeADHT4J4AXjJHujIMPlnwbeXadzi2Q9/XRDn
 hUOZZ83hdPOy0WkATZqEcGg62b7mKBGKvAsOSlBGGTwB9zybfCmTeDDBwTrEgiJVKA7R71nLUyO
 jTtwq5RGy02tz0DUnBrIfQTpwpOG+Y70sarsBPL80ZmAVBhat0rkfhDR36w8bVHd0O1oaMuxDbe
 IH9I0jhmx3bQWdcmKR8WTXLd4Dy94Nmvd1HF/KlUpCKTXB0IoAz1j3AnVeBv1bLJRKbXjmAel93
 KltVL7rXnBP8GFmk=
X-Received: by 2002:a17:90b:4b04:b0:3b3:c998:6d6d with SMTP id
 98e67ed59e1d1-3b97029eb10mr4373064a91.47.1797602275810; 
 Fri, 18 Dec 2026 05:57:55 -0800 (PST)
Received: from ROG-FlowX13 ([76.28.208.182]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef79703f22sm10985137b3a.18.2026.12.18.05.57.55
 for <wireguard@lists.zx2c4.com>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 05:57:55 -0800 (PST)
From: Sandeep Kaza <kvsc999@gmail.com>
To: wireguard@lists.zx2c4.com
Subject: [PATCH wireguard-windows 1/2] winipcfg: use %v instead of %w in test
 error messages
Date: Fri, 18 Dec 2026 07:57:50 -0600
Message-ID: <20261218135751.2615-2-kvsc999@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261218135751.2615-1-kvsc999@gmail.com>
References: <20261218135751.2615-1-kvsc999@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

testing.T.Errorf does not wrap errors, so go vet rejects %w there.
Because go test runs vet first, the package's tests did not build.

Signed-off-by: Sandeep Kaza <kvsc999@gmail.com>
---
 tunnel/winipcfg/winipcfg_test.go | 102 +++++++++++++++----------------
 1 file changed, 51 insertions(+), 51 deletions(-)

diff --git a/tunnel/winipcfg/winipcfg_test.go b/tunnel/winipcfg/winipcfg_test.go
index abef7a2..0ba79ea 100644
--- a/tunnel/winipcfg/winipcfg_test.go
+++ b/tunnel/winipcfg/winipcfg_test.go
@@ -84,7 +84,7 @@ func getTestIPInterface(family AddressFamily) (*MibIPInterfaceRow, error) {
 func TestAdaptersAddresses(t *testing.T) {
 	ifcs, err := GetAdaptersAddresses(windows.AF_UNSPEC, GAAFlagIncludeAll)
 	if err != nil {
-		t.Errorf("GetAdaptersAddresses() returned error: %w", err)
+		t.Errorf("GetAdaptersAddresses() returned error: %v", err)
 	} else if ifcs == nil {
 		t.Errorf("GetAdaptersAddresses() returned nil.")
 	} else if len(ifcs) == 0 {
@@ -108,7 +108,7 @@ func TestAdaptersAddresses(t *testing.T) {
 	for _, i := range ifcs {
 		ifc, err := i.LUID.Interface()
 		if err != nil {
-			t.Errorf("LUID.Interface() returned an error: %w", err)
+			t.Errorf("LUID.Interface() returned an error: %v", err)
 			continue
 		} else if ifc == nil {
 			t.Errorf("LUID.Interface() returned nil.")
@@ -119,7 +119,7 @@ func TestAdaptersAddresses(t *testing.T) {
 	for _, i := range ifcs {
 		guid, err := i.LUID.GUID()
 		if err != nil {
-			t.Errorf("LUID.GUID() returned an error: %w", err)
+			t.Errorf("LUID.GUID() returned an error: %v", err)
 			continue
 		}
 		if guid == nil {
@@ -129,7 +129,7 @@ func TestAdaptersAddresses(t *testing.T) {
 
 		luid, err := LUIDFromGUID(guid)
 		if err != nil {
-			t.Errorf("LUIDFromGUID() returned an error: %w", err)
+			t.Errorf("LUIDFromGUID() returned an error: %v", err)
 			continue
 		}
 		if luid != i.LUID {
@@ -142,7 +142,7 @@ func TestAdaptersAddresses(t *testing.T) {
 func TestIPInterface(t *testing.T) {
 	ifcs, err := GetAdaptersAddresses(windows.AF_UNSPEC, GAAFlagDefault)
 	if err != nil {
-		t.Errorf("GetAdaptersAddresses() returned error: %w", err)
+		t.Errorf("GetAdaptersAddresses() returned error: %v", err)
 	}
 
 	for _, i := range ifcs {
@@ -152,12 +152,12 @@ func TestIPInterface(t *testing.T) {
 			continue
 		}
 		if err != nil {
-			t.Errorf("LUID.IPInterface(%s) returned an error: %w", i.FriendlyName(), err)
+			t.Errorf("LUID.IPInterface(%s) returned an error: %v", i.FriendlyName(), err)
 		}
 
 		_, err = i.LUID.IPInterface(windows.AF_INET6)
 		if err != nil {
-			t.Errorf("LUID.IPInterface(%s) returned an error: %w", i.FriendlyName(), err)
+			t.Errorf("LUID.IPInterface(%s) returned an error: %v", i.FriendlyName(), err)
 		}
 	}
 }
@@ -165,7 +165,7 @@ func TestIPInterface(t *testing.T) {
 func TestIPInterfaces(t *testing.T) {
 	tab, err := GetIPInterfaceTable(windows.AF_UNSPEC)
 	if err != nil {
-		t.Errorf("GetIPInterfaceTable() returned an error: %w", err)
+		t.Errorf("GetIPInterfaceTable() returned an error: %v", err)
 		return
 	} else if tab == nil {
 		t.Error("GetIPInterfaceTable() returned nil.")
@@ -180,7 +180,7 @@ func TestIPInterfaces(t *testing.T) {
 func TestIPChangeMetric(t *testing.T) {
 	ipifc, err := getTestIPInterface(windows.AF_INET)
 	if err != nil {
-		t.Errorf("getTestIPInterface() returned an error: %w", err)
+		t.Errorf("getTestIPInterface() returned an error: %v", err)
 		return
 	}
 	if !runningElevated() {
@@ -199,13 +199,13 @@ func TestIPChangeMetric(t *testing.T) {
 		}
 	})
 	if err != nil {
-		t.Errorf("RegisterInterfaceChangeCallback() returned error: %w", err)
+		t.Errorf("RegisterInterfaceChangeCallback() returned error: %v", err)
 		return
 	}
 	defer func() {
 		err = cb.Unregister()
 		if err != nil {
-			t.Errorf("UnregisterInterfaceChangeCallback() returned error: %w", err)
+			t.Errorf("UnregisterInterfaceChangeCallback() returned error: %v", err)
 		}
 	}()
 
@@ -221,14 +221,14 @@ func TestIPChangeMetric(t *testing.T) {
 	ipifc.Metric = newMetric
 	err = ipifc.Set()
 	if err != nil {
-		t.Errorf("MibIPInterfaceRow.Set() returned an error: %w", err)
+		t.Errorf("MibIPInterfaceRow.Set() returned an error: %v", err)
 	}
 
 	time.Sleep(500 * time.Millisecond)
 
 	ipifc, err = getTestIPInterface(windows.AF_INET)
 	if err != nil {
-		t.Errorf("getTestIPInterface() returned an error: %w", err)
+		t.Errorf("getTestIPInterface() returned an error: %v", err)
 		return
 	}
 	if ipifc.Metric != newMetric {
@@ -246,14 +246,14 @@ func TestIPChangeMetric(t *testing.T) {
 	ipifc.Metric = metric
 	err = ipifc.Set()
 	if err != nil {
-		t.Errorf("MibIPInterfaceRow.Set() returned an error: %w", err)
+		t.Errorf("MibIPInterfaceRow.Set() returned an error: %v", err)
 	}
 
 	time.Sleep(500 * time.Millisecond)
 
 	ipifc, err = getTestIPInterface(windows.AF_INET)
 	if err != nil {
-		t.Errorf("getTestIPInterface() returned an error: %w", err)
+		t.Errorf("getTestIPInterface() returned an error: %v", err)
 		return
 	}
 	if ipifc.Metric != metric {
@@ -270,7 +270,7 @@ func TestIPChangeMetric(t *testing.T) {
 func TestIPChangeMTU(t *testing.T) {
 	ipifc, err := getTestIPInterface(windows.AF_INET)
 	if err != nil {
-		t.Errorf("getTestIPInterface() returned an error: %w", err)
+		t.Errorf("getTestIPInterface() returned an error: %v", err)
 		return
 	}
 	if !runningElevated() {
@@ -283,14 +283,14 @@ func TestIPChangeMTU(t *testing.T) {
 	ipifc.NLMTU = mtuToSet
 	err = ipifc.Set()
 	if err != nil {
-		t.Errorf("Interface.Set() returned error: %w", err)
+		t.Errorf("Interface.Set() returned error: %v", err)
 	}
 
 	time.Sleep(500 * time.Millisecond)
 
 	ipifc, err = getTestIPInterface(windows.AF_INET)
 	if err != nil {
-		t.Errorf("getTestIPInterface() returned an error: %w", err)
+		t.Errorf("getTestIPInterface() returned an error: %v", err)
 		return
 	}
 	if ipifc.NLMTU != mtuToSet {
@@ -300,14 +300,14 @@ func TestIPChangeMTU(t *testing.T) {
 	ipifc.NLMTU = prevMTU
 	err = ipifc.Set()
 	if err != nil {
-		t.Errorf("Interface.Set() returned error: %w", err)
+		t.Errorf("Interface.Set() returned error: %v", err)
 	}
 
 	time.Sleep(500 * time.Millisecond)
 
 	ipifc, err = getTestIPInterface(windows.AF_INET)
 	if err != nil {
-		t.Errorf("getTestIPInterface() returned an error: %w", err)
+		t.Errorf("getTestIPInterface() returned an error: %v", err)
 	}
 	if ipifc.NLMTU != prevMTU {
 		t.Errorf("Interface.NLMTU is %d although %d is expected.", ipifc.NLMTU, prevMTU)
@@ -317,13 +317,13 @@ func TestIPChangeMTU(t *testing.T) {
 func TestGetIfRow(t *testing.T) {
 	ifc, err := getTestInterface()
 	if err != nil {
-		t.Errorf("getTestInterface() returned an error: %w", err)
+		t.Errorf("getTestInterface() returned an error: %v", err)
 		return
 	}
 
 	row, err := ifc.LUID.Interface()
 	if err != nil {
-		t.Errorf("LUID.Interface() returned an error: %w", err)
+		t.Errorf("LUID.Interface() returned an error: %v", err)
 		return
 	}
 
@@ -336,7 +336,7 @@ func TestGetIfRow(t *testing.T) {
 func TestGetIfRows(t *testing.T) {
 	tab, err := GetIfTable2Ex(MibIfEntryNormal)
 	if err != nil {
-		t.Errorf("GetIfTable2Ex() returned an error: %w", err)
+		t.Errorf("GetIfTable2Ex() returned an error: %v", err)
 		return
 	} else if tab == nil {
 		t.Errorf("GetIfTable2Ex() returned nil")
@@ -354,7 +354,7 @@ func TestGetIfRows(t *testing.T) {
 func TestUnicastIPAddress(t *testing.T) {
 	_, err := GetUnicastIPAddressTable(windows.AF_UNSPEC)
 	if err != nil {
-		t.Errorf("GetUnicastAddresses() returned an error: %w", err)
+		t.Errorf("GetUnicastAddresses() returned an error: %v", err)
 		return
 	}
 }
@@ -362,7 +362,7 @@ func TestUnicastIPAddress(t *testing.T) {
 func TestAddDeleteIPAddress(t *testing.T) {
 	ifc, err := getTestInterface()
 	if err != nil {
-		t.Errorf("getTestInterface() returned an error: %w", err)
+		t.Errorf("getTestInterface() returned an error: %v", err)
 		return
 	}
 	if !runningElevated() {
@@ -375,7 +375,7 @@ func TestAddDeleteIPAddress(t *testing.T) {
 		t.Errorf("Unicast address %s already exists. Please set nonexistantIPv4ToAdd appropriately.", nonexistantIPv4ToAdd.Addr().String())
 		return
 	} else if err != windows.ERROR_NOT_FOUND {
-		t.Errorf("LUID.IPAddress() returned an error: %w", err)
+		t.Errorf("LUID.IPAddress() returned an error: %v", err)
 		return
 	}
 
@@ -392,7 +392,7 @@ func TestAddDeleteIPAddress(t *testing.T) {
 		}
 	})
 	if err != nil {
-		t.Errorf("RegisterUnicastAddressChangeCallback() returned an error: %w", err)
+		t.Errorf("RegisterUnicastAddressChangeCallback() returned an error: %v", err)
 	} else {
 		defer cb.Unregister()
 	}
@@ -402,7 +402,7 @@ func TestAddDeleteIPAddress(t *testing.T) {
 	}
 	err = ifc.LUID.AddIPAddresses([]netip.Prefix{nonexistantIPv4ToAdd})
 	if err != nil {
-		t.Errorf("LUID.AddIPAddresses() returned an error: %w", err)
+		t.Errorf("LUID.AddIPAddresses() returned an error: %v", err)
 	}
 
 	time.Sleep(500 * time.Millisecond)
@@ -416,7 +416,7 @@ func TestAddDeleteIPAddress(t *testing.T) {
 	}
 	addr, err = ifc.LUID.IPAddress(nonexistantIPv4ToAdd.Addr())
 	if err != nil {
-		t.Errorf("LUID.IPAddress() returned an error: %w", err)
+		t.Errorf("LUID.IPAddress() returned an error: %v", err)
 	} else if addr == nil {
 		t.Errorf("Unicast address %s still doesn't exist, although it's added successfully.", nonexistantIPv4ToAdd.Addr().String())
 	}
@@ -426,7 +426,7 @@ func TestAddDeleteIPAddress(t *testing.T) {
 
 	err = ifc.LUID.DeleteIPAddress(nonexistantIPv4ToAdd)
 	if err != nil {
-		t.Errorf("LUID.DeleteIPAddress() returned an error: %w", err)
+		t.Errorf("LUID.DeleteIPAddress() returned an error: %v", err)
 	}
 
 	time.Sleep(500 * time.Millisecond)
@@ -435,7 +435,7 @@ func TestAddDeleteIPAddress(t *testing.T) {
 	if err == nil {
 		t.Errorf("Unicast address %s still exists, although it's deleted successfully.", nonexistantIPv4ToAdd.Addr().String())
 	} else if err != windows.ERROR_NOT_FOUND {
-		t.Errorf("LUID.IPAddress() returned an error: %w", err)
+		t.Errorf("LUID.IPAddress() returned an error: %v", err)
 	}
 	if !deleted {
 		t.Errorf("Notification handler has not been called on delete.")
@@ -445,7 +445,7 @@ func TestAddDeleteIPAddress(t *testing.T) {
 func TestGetRoutes(t *testing.T) {
 	_, err := GetIPForwardTable2(windows.AF_UNSPEC)
 	if err != nil {
-		t.Errorf("GetIPForwardTable2() returned error: %w", err)
+		t.Errorf("GetIPForwardTable2() returned error: %v", err)
 	}
 }
 
@@ -474,7 +474,7 @@ func TestAddDeleteRoute(t *testing.T) {
 
 	ifc, err := getTestInterface()
 	if err != nil {
-		t.Errorf("getTestInterface() returned an error: %w", err)
+		t.Errorf("getTestInterface() returned an error: %v", err)
 		return
 	}
 	if !runningElevated() {
@@ -487,13 +487,13 @@ func TestAddDeleteRoute(t *testing.T) {
 		t.Error("LUID.Route() returned a route although it isn't added yet. Have you forgot to set nonexistentRouteIPv4ToAdd appropriately?")
 		return
 	} else if err != windows.ERROR_NOT_FOUND {
-		t.Errorf("LUID.Route() returned an error: %w", err)
+		t.Errorf("LUID.Route() returned an error: %v", err)
 		return
 	}
 
 	routes, err := findRoute(ifc.LUID, nonexistentRouteIPv4ToAdd.Destination)
 	if err != nil {
-		t.Errorf("findRoute() returned an error: %w", err)
+		t.Errorf("findRoute() returned an error: %v", err)
 	} else if len(routes) != 0 {
 		t.Errorf("findRoute() returned %d items although the route isn't added yet. Have you forgot to set nonexistentRouteIPv4ToAdd appropriately?", len(routes))
 	}
@@ -508,13 +508,13 @@ func TestAddDeleteRoute(t *testing.T) {
 		}
 	})
 	if err != nil {
-		t.Errorf("RegisterRouteChangeCallback() returned an error: %w", err)
+		t.Errorf("RegisterRouteChangeCallback() returned an error: %v", err)
 	} else {
 		defer cb.Unregister()
 	}
 	err = ifc.LUID.AddRoute(nonexistentRouteIPv4ToAdd.Destination, nonexistentRouteIPv4ToAdd.NextHop, nonexistentRouteIPv4ToAdd.Metric)
 	if err != nil {
-		t.Errorf("LUID.AddRoute() returned an error: %w", err)
+		t.Errorf("LUID.AddRoute() returned an error: %v", err)
 	}
 
 	time.Sleep(500 * time.Millisecond)
@@ -523,7 +523,7 @@ func TestAddDeleteRoute(t *testing.T) {
 	if err == windows.ERROR_NOT_FOUND {
 		t.Error("LUID.Route() returned nil although the route is added successfully.")
 	} else if err != nil {
-		t.Errorf("LUID.Route() returned an error: %w", err)
+		t.Errorf("LUID.Route() returned an error: %v", err)
 	} else if route.DestinationPrefix.RawPrefix.Addr() != nonexistentRouteIPv4ToAdd.Destination.Addr() || route.NextHop.Addr() != nonexistentRouteIPv4ToAdd.NextHop {
 		t.Error("LUID.Route() returned a wrong route!")
 	}
@@ -533,7 +533,7 @@ func TestAddDeleteRoute(t *testing.T) {
 
 	routes, err = findRoute(ifc.LUID, nonexistentRouteIPv4ToAdd.Destination)
 	if err != nil {
-		t.Errorf("findRoute() returned an error: %w", err)
+		t.Errorf("findRoute() returned an error: %v", err)
 	} else if len(routes) != 1 {
 		t.Errorf("findRoute() returned %d items although %d is expected.", len(routes), 1)
 	} else if routes[0].DestinationPrefix.RawPrefix.Addr() != nonexistentRouteIPv4ToAdd.Destination.Addr() {
@@ -542,7 +542,7 @@ func TestAddDeleteRoute(t *testing.T) {
 
 	err = ifc.LUID.DeleteRoute(nonexistentRouteIPv4ToAdd.Destination, nonexistentRouteIPv4ToAdd.NextHop)
 	if err != nil {
-		t.Errorf("LUID.DeleteRoute() returned an error: %w", err)
+		t.Errorf("LUID.DeleteRoute() returned an error: %v", err)
 	}
 
 	time.Sleep(500 * time.Millisecond)
@@ -551,7 +551,7 @@ func TestAddDeleteRoute(t *testing.T) {
 	if err == nil {
 		t.Error("LUID.Route() returned a route although it is removed successfully.")
 	} else if err != windows.ERROR_NOT_FOUND {
-		t.Errorf("LUID.Route() returned an error: %w", err)
+		t.Errorf("LUID.Route() returned an error: %v", err)
 	}
 	if !deleted {
 		t.Errorf("Route handler has not been called on delete.")
@@ -559,7 +559,7 @@ func TestAddDeleteRoute(t *testing.T) {
 
 	routes, err = findRoute(ifc.LUID, nonexistentRouteIPv4ToAdd.Destination)
 	if err != nil {
-		t.Errorf("findRoute() returned an error: %w", err)
+		t.Errorf("findRoute() returned an error: %v", err)
 	} else if len(routes) != 0 {
 		t.Errorf("findRoute() returned %d items although the route is deleted successfully.", len(routes))
 	}
@@ -568,7 +568,7 @@ func TestAddDeleteRoute(t *testing.T) {
 func TestFlushDNS(t *testing.T) {
 	ifc, err := getTestInterface()
 	if err != nil {
-		t.Errorf("getTestInterface() returned an error: %w", err)
+		t.Errorf("getTestInterface() returned an error: %v", err)
 		return
 	}
 	if !runningElevated() {
@@ -578,12 +578,12 @@ func TestFlushDNS(t *testing.T) {
 
 	prevDNSes, err := ifc.LUID.DNS()
 	if err != nil {
-		t.Errorf("LUID.DNS() returned an error: %w", err)
+		t.Errorf("LUID.DNS() returned an error: %v", err)
 	}
 
 	err = ifc.LUID.FlushDNS(syscall.AF_INET)
 	if err != nil {
-		t.Errorf("LUID.FlushDNS() returned an error: %w", err)
+		t.Errorf("LUID.FlushDNS() returned an error: %v", err)
 	}
 
 	ifc, _ = getTestInterface()
@@ -591,7 +591,7 @@ func TestFlushDNS(t *testing.T) {
 	n := 0
 	dns, err := ifc.LUID.DNS()
 	if err != nil {
-		t.Errorf("LUID.DNS() returned an error: %w", err)
+		t.Errorf("LUID.DNS() returned an error: %v", err)
 	}
 	for _, a := range dns {
 		if a.Is4() {
@@ -611,7 +611,7 @@ func TestFlushDNS(t *testing.T) {
 func TestSetDNS(t *testing.T) {
 	ifc, err := getTestInterface()
 	if err != nil {
-		t.Errorf("getTestInterface() returned an error: %w", err)
+		t.Errorf("getTestInterface() returned an error: %v", err)
 		return
 	}
 	if !runningElevated() {
@@ -621,12 +621,12 @@ func TestSetDNS(t *testing.T) {
 
 	prevDNSes, err := ifc.LUID.DNS()
 	if err != nil {
-		t.Errorf("LUID.DNS() returned an error: %w", err)
+		t.Errorf("LUID.DNS() returned an error: %v", err)
 	}
 
 	err = ifc.LUID.SetDNS(windows.AF_INET, dnsesToSet, nil)
 	if err != nil {
-		t.Errorf("LUID.SetDNS() returned an error: %w", err)
+		t.Errorf("LUID.SetDNS() returned an error: %v", err)
 		return
 	}
 
@@ -634,7 +634,7 @@ func TestSetDNS(t *testing.T) {
 
 	newDNSes, err := ifc.LUID.DNS()
 	if err != nil {
-		t.Errorf("LUID.DNS() returned an error: %w", err)
+		t.Errorf("LUID.DNS() returned an error: %v", err)
 	} else if len(newDNSes) != len(dnsesToSet) {
 		t.Errorf("dnsesToSet contains %d items, while DNSServerAddresses contains %d.", len(dnsesToSet), len(newDNSes))
 	} else {
@@ -654,7 +654,7 @@ func TestSetDNS(t *testing.T) {
 func TestAnycastIPAddress(t *testing.T) {
 	_, err := GetAnycastIPAddressTable(windows.AF_UNSPEC)
 	if err != nil {
-		t.Errorf("GetAnycastIPAddressTable() returned an error: %w", err)
+		t.Errorf("GetAnycastIPAddressTable() returned an error: %v", err)
 		return
 	}
 }
-- 
2.56.1.windows.2

