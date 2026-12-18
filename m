Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E802606A332
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 12:45:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OIqN/SFC
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 5250793b;
	Sat, 19 Dec 2026 09:11:13 +0000 (UTC)
Received: from mail-pf1-x436.google.com (mail-pf1-x436.google.com
 [2607:f8b0:4864:20::436])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 1a56f913
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Fri, 18 Dec 2026 13:57:58 +0000 (UTC)
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-8e23e2f6fb2so873005b3a.1
 for <wireguard@lists.zx2c4.com>; Fri, 18 Dec 2026 05:57:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797602277; x=1798207077; darn=lists.zx2c4.com;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=+GJoIyvHOvFKsiZmYh+iNXP59unUPLluQvTwcrrnbks=;
 b=OIqN/SFCN8qiIGn9zUAYJyYNkGbXDEKhfvBUXBfauYtFa3zeAoZlfVgMYonfSct0GK
 pXj3otG20bbwPc33pDYNjRw2nD439GskuHkO3STq3sBrMPHsNBKFKptakFPbTk6rvOrC
 zTp/PMeb1LODXxyQ5bFUCY/bxLfl2Cf4ZlafcwleEphUH8oy3u44SJvD8j1pFQaKGd4E
 4N2hz6P1NnC31APk0UTR7gsfh7luxpse9hxwIOUcVVXxkR3lz/6567yR3u4rDbkW/Kvw
 4EEmIgN4SaSTPAxZ67ATAzoKKDqi/b4IrxDYC36O1jg6FHEWSjhBgGGBJHKcdyir8jOy
 0DNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797602277; x=1798207077;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=+GJoIyvHOvFKsiZmYh+iNXP59unUPLluQvTwcrrnbks=;
 b=NDgvsblhw+h7UoIep8eFhug6gIO+an3eytqdsQ9F5K5aOG/ndUFoyFDpG7lT4GcLGs
 +SMG5v/qd1eta3eFJaRvUyXQMbk6WVwm5kxBWEoKropNhRcT6+H75iN+7RPbYuk11aRB
 P0TdW8jh2FoFJXeQYMv0GjsdpO9EUdkNRRPLyBPiydqFXWki+K1YVNbLPtyOQl5qCJzl
 CxiIOS//qpY/bjHbmWzhQdp4V2Vr99FJAsy68g+lQF7hEvhBZQ79ffv2Yl8KfVgGfpLQ
 ZAky/Qwn6Paie9tdhOCTmSLa1PlQY6SDx1Hjp64Tm/X01G/3/UInTcTPFroOwbEFLJmo
 kUSg==
X-Gm-Message-State: AB4q+uFcS/ERusj7SwH+F2PeWu95OMgRURhef3wBFcbObDpHjW6ucjEP
 6fqhgOBgFN8JTEuZYrexrG+FhVKcacjbIiN9tFYxNbz6t+4adN6V1Jv8pThobymb
X-Gm-Gg: AZFdTZdAwIt2/qdfXyM+S30s/9uvyD/UBM1GYuYoNZsZxAD7nI6SG2/fQAPNoWdSE6N
 kmWmYlh6EXcZ00TPyh3BBoeS4P30ZTfxt/sjfvAcQpGtXvPs0f9wn5LPEQxVToEIa1mROzrivC8
 hkk7bVhLbD2XYeJ/ya25qygs0t5LY6U0wKXQfjK33tTADXSrUB35yzf7NH0GZcMJnLkfSg+WQg6
 BmmG2pSIEf/ZwGpXwtzmR7GOT0orOYul0hr1/HDOXW83Zm4GEHQgkeMG2lHdNvuySIrXLdqWSxd
 oLkSOMMlFXhSnkWVUa099/TkpauW3eWq/t008GvHNiBLHB9NBtqj/a81RoHyJDHeQKhnjyc75h5
 433I2UP0o5mdDQn0gy+HeIVvciMPvz+ZxJ5abTqKxQ5gyht5Ml+9sru99tt70neezqLziqVVuLf
 8qZ6cE3BNGkuR+S1C5KrkLEocD4Y6uzqp0v7hlaH8mVULfYxBQFhJY3Xqp20a2kPeymX3n/RQ5b
 ioujYwaNgoP/PB7MN+cmkNsBbbmyjPNTJ8nv8jcHMoPTfMUvXZODwUU/pE0JYuAfwELdU2yK/3t
 Rt3ZUZRiEkrbTBx7GOwqFrqzrbUS9k4wlBEG5t6xGAmW1RO8oPRFSaxn03JID9uVC62TdKj+4HF
 NFjiCbdAT+b0g3Qw=
X-Received: by 2002:a05:6a00:b8f:b0:8e0:3ea0:803b with SMTP id
 d2e1a72fcca58-8f22bd2e4femr1767104b3a.0.1797602276542; 
 Fri, 18 Dec 2026 05:57:56 -0800 (PST)
Received: from ROG-FlowX13 ([76.28.208.182]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef79703f22sm10985137b3a.18.2026.12.18.05.57.56
 for <wireguard@lists.zx2c4.com>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 05:57:56 -0800 (PST)
From: Sandeep Kaza <kvsc999@gmail.com>
To: wireguard@lists.zx2c4.com
Subject: [PATCH wireguard-windows 2/2] winipcfg: run address,
 route and DNS tests for IPv6 too
Date: Fri, 18 Dec 2026 07:57:51 -0600
Message-ID: <20261218135751.2615-3-kvsc999@gmail.com>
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

TestAddDeleteIPAddress, TestAddDeleteRoute, TestFlushDNS and TestSetDNS
only exercised IPv4. Run each as a subtest per address family, and
resolve the TODO asking for IPv6 tests.

The IPv6 route uses a ULA next hop rather than a link-local one,
because link-local next hops come back with a zone and would not
compare equal. When an interface has no IPv6 DNS servers, Windows lists
fec0:0:0:ffff::1-3, so the IPv6 flush check ignores those.

Also document that the test adapter needs an IPv4 and an IPv6 address:
without one, Windows sends no change notifications for that family and
the notification checks fail, upstream IPv4 tests included.

Signed-off-by: Sandeep Kaza <kvsc999@gmail.com>
---
 tunnel/winipcfg/winipcfg_test.go | 157 ++++++++++++++++++++++---------
 1 file changed, 113 insertions(+), 44 deletions(-)

diff --git a/tunnel/winipcfg/winipcfg_test.go b/tunnel/winipcfg/winipcfg_test.go
index 0ba79ea..d37a324 100644
--- a/tunnel/winipcfg/winipcfg_test.go
+++ b/tunnel/winipcfg/winipcfg_test.go
@@ -13,6 +13,10 @@ Some tests in this file require:
 	Tests will add, remove, flush DNS servers, change adapter IP address, manipulate
 	routes etc.
 	The adapter will not be returned to previous state, so use an expendable one.
+	The adapter needs both an IPv4 and an IPv6 address, preferably in
+	172.16.1.0/24 and fd00:ac10:1::/64 so the test routes' next hops are
+	on-link: Windows sends no change notifications for a family that has no
+	address, and the notification checks would then fail.
 
 - Elevation
 	Run go test as Administrator
@@ -24,7 +28,6 @@ package winipcfg
 import (
 	"net/netip"
 	"strings"
-	"syscall"
 	"testing"
 	"time"
 
@@ -35,17 +38,56 @@ const (
 	testInterfaceMarker = "winipcfg_test" // The interface we will use for testing must contain this string in its name
 )
 
-// TODO: Add IPv6 tests.
 var (
-	nonexistantIPv4ToAdd      = netip.MustParsePrefix("172.16.1.114/24")
-	nonexistentRouteIPv4ToAdd = RouteData{
-		Destination: netip.MustParsePrefix("172.16.200.0/24"),
-		NextHop:     netip.MustParseAddr("172.16.1.2"),
-		Metric:      0,
-	}
-	dnsesToSet = []netip.Addr{netip.MustParseAddr("8.8.8.8"), netip.MustParseAddr("8.8.4.4")}
+	nonexistentIPsToAdd = []netip.Prefix{
+		netip.MustParsePrefix("172.16.1.114/24"),
+		netip.MustParsePrefix("fd00:ac10:1::114/64"),
+	}
+	nonexistentRoutesToAdd = []RouteData{
+		{
+			Destination: netip.MustParsePrefix("172.16.200.0/24"),
+			NextHop:     netip.MustParseAddr("172.16.1.2"),
+			Metric:      0,
+		},
+		{
+			// Not link-local: those come back from Windows with a zone, which would not compare equal.
+			Destination: netip.MustParsePrefix("fd00:ac10:c8::/64"),
+			NextHop:     netip.MustParseAddr("fd00:ac10:1::2"),
+			Metric:      0,
+		},
+	}
+	dnsesToSet = []netip.Addr{
+		netip.MustParseAddr("8.8.8.8"),
+		netip.MustParseAddr("8.8.4.4"),
+		netip.MustParseAddr("2001:4860:4860::8888"),
+		netip.MustParseAddr("2001:4860:4860::8844"),
+	}
+	families = []AddressFamily{windows.AF_INET, windows.AF_INET6}
+	// fec0:0:0:ffff::1, ::2 and ::3, which Windows lists when an interface has no IPv6 DNS servers.
+	windowsDefaultIPv6DNS = netip.MustParsePrefix("fec0:0:0:ffff::/126")
 )
 
+func familyName(family AddressFamily) string {
+	if family == windows.AF_INET6 {
+		return "IPv6"
+	}
+	return "IPv4"
+}
+
+func isFamily(a netip.Addr, family AddressFamily) bool {
+	return (family == windows.AF_INET && a.Is4()) || (family == windows.AF_INET6 && a.Is6())
+}
+
+func filterFamily(addrs []netip.Addr, family AddressFamily) []netip.Addr {
+	var r []netip.Addr
+	for _, a := range addrs {
+		if isFamily(a, family) {
+			r = append(r, a)
+		}
+	}
+	return r
+}
+
 func runningElevated() bool {
 	var process windows.Token
 	err := windows.OpenProcessToken(windows.CurrentProcess(), windows.TOKEN_QUERY, &process)
@@ -360,6 +402,12 @@ func TestUnicastIPAddress(t *testing.T) {
 }
 
 func TestAddDeleteIPAddress(t *testing.T) {
+	for _, ipToAdd := range nonexistentIPsToAdd {
+		t.Run(ipToAdd.String(), func(t *testing.T) { testAddDeleteIPAddress(t, ipToAdd) })
+	}
+}
+
+func testAddDeleteIPAddress(t *testing.T, ipToAdd netip.Prefix) {
 	ifc, err := getTestInterface()
 	if err != nil {
 		t.Errorf("getTestInterface() returned an error: %v", err)
@@ -370,9 +418,9 @@ func TestAddDeleteIPAddress(t *testing.T) {
 		return
 	}
 
-	addr, err := ifc.LUID.IPAddress(nonexistantIPv4ToAdd.Addr())
+	addr, err := ifc.LUID.IPAddress(ipToAdd.Addr())
 	if err == nil {
-		t.Errorf("Unicast address %s already exists. Please set nonexistantIPv4ToAdd appropriately.", nonexistantIPv4ToAdd.Addr().String())
+		t.Errorf("Unicast address %s already exists. Please set nonexistentIPsToAdd appropriately.", ipToAdd.Addr().String())
 		return
 	} else if err != windows.ERROR_NOT_FOUND {
 		t.Errorf("LUID.IPAddress() returned an error: %v", err)
@@ -400,7 +448,7 @@ func TestAddDeleteIPAddress(t *testing.T) {
 	for addr := ifc.FirstUnicastAddress; addr != nil; addr = addr.Next {
 		count--
 	}
-	err = ifc.LUID.AddIPAddresses([]netip.Prefix{nonexistantIPv4ToAdd})
+	err = ifc.LUID.AddIPAddresses([]netip.Prefix{ipToAdd})
 	if err != nil {
 		t.Errorf("LUID.AddIPAddresses() returned an error: %v", err)
 	}
@@ -414,26 +462,26 @@ func TestAddDeleteIPAddress(t *testing.T) {
 	if count != 1 {
 		t.Errorf("After adding there are %d new interface(s).", count)
 	}
-	addr, err = ifc.LUID.IPAddress(nonexistantIPv4ToAdd.Addr())
+	addr, err = ifc.LUID.IPAddress(ipToAdd.Addr())
 	if err != nil {
 		t.Errorf("LUID.IPAddress() returned an error: %v", err)
 	} else if addr == nil {
-		t.Errorf("Unicast address %s still doesn't exist, although it's added successfully.", nonexistantIPv4ToAdd.Addr().String())
+		t.Errorf("Unicast address %s still doesn't exist, although it's added successfully.", ipToAdd.Addr().String())
 	}
 	if !created {
 		t.Errorf("Notification handler has not been called on add.")
 	}
 
-	err = ifc.LUID.DeleteIPAddress(nonexistantIPv4ToAdd)
+	err = ifc.LUID.DeleteIPAddress(ipToAdd)
 	if err != nil {
 		t.Errorf("LUID.DeleteIPAddress() returned an error: %v", err)
 	}
 
 	time.Sleep(500 * time.Millisecond)
 
-	addr, err = ifc.LUID.IPAddress(nonexistantIPv4ToAdd.Addr())
+	addr, err = ifc.LUID.IPAddress(ipToAdd.Addr())
 	if err == nil {
-		t.Errorf("Unicast address %s still exists, although it's deleted successfully.", nonexistantIPv4ToAdd.Addr().String())
+		t.Errorf("Unicast address %s still exists, although it's deleted successfully.", ipToAdd.Addr().String())
 	} else if err != windows.ERROR_NOT_FOUND {
 		t.Errorf("LUID.IPAddress() returned an error: %v", err)
 	}
@@ -450,6 +498,12 @@ func TestGetRoutes(t *testing.T) {
 }
 
 func TestAddDeleteRoute(t *testing.T) {
+	for _, routeToAdd := range nonexistentRoutesToAdd {
+		t.Run(routeToAdd.Destination.String(), func(t *testing.T) { testAddDeleteRoute(t, routeToAdd) })
+	}
+}
+
+func testAddDeleteRoute(t *testing.T, routeToAdd RouteData) {
 	findRoute := func(luid LUID, dest netip.Prefix) ([]MibIPforwardRow2, error) {
 		var family AddressFamily
 		if dest.Addr().Is4() {
@@ -482,20 +536,20 @@ func TestAddDeleteRoute(t *testing.T) {
 		return
 	}
 
-	_, err = ifc.LUID.Route(nonexistentRouteIPv4ToAdd.Destination, nonexistentRouteIPv4ToAdd.NextHop)
+	_, err = ifc.LUID.Route(routeToAdd.Destination, routeToAdd.NextHop)
 	if err == nil {
-		t.Error("LUID.Route() returned a route although it isn't added yet. Have you forgot to set nonexistentRouteIPv4ToAdd appropriately?")
+		t.Error("LUID.Route() returned a route although it isn't added yet. Have you forgot to set nonexistentRoutesToAdd appropriately?")
 		return
 	} else if err != windows.ERROR_NOT_FOUND {
 		t.Errorf("LUID.Route() returned an error: %v", err)
 		return
 	}
 
-	routes, err := findRoute(ifc.LUID, nonexistentRouteIPv4ToAdd.Destination)
+	routes, err := findRoute(ifc.LUID, routeToAdd.Destination)
 	if err != nil {
 		t.Errorf("findRoute() returned an error: %v", err)
 	} else if len(routes) != 0 {
-		t.Errorf("findRoute() returned %d items although the route isn't added yet. Have you forgot to set nonexistentRouteIPv4ToAdd appropriately?", len(routes))
+		t.Errorf("findRoute() returned %d items although the route isn't added yet. Have you forgot to set nonexistentRoutesToAdd appropriately?", len(routes))
 	}
 
 	var created, deleted bool
@@ -512,42 +566,42 @@ func TestAddDeleteRoute(t *testing.T) {
 	} else {
 		defer cb.Unregister()
 	}
-	err = ifc.LUID.AddRoute(nonexistentRouteIPv4ToAdd.Destination, nonexistentRouteIPv4ToAdd.NextHop, nonexistentRouteIPv4ToAdd.Metric)
+	err = ifc.LUID.AddRoute(routeToAdd.Destination, routeToAdd.NextHop, routeToAdd.Metric)
 	if err != nil {
 		t.Errorf("LUID.AddRoute() returned an error: %v", err)
 	}
 
 	time.Sleep(500 * time.Millisecond)
 
-	route, err := ifc.LUID.Route(nonexistentRouteIPv4ToAdd.Destination, nonexistentRouteIPv4ToAdd.NextHop)
+	route, err := ifc.LUID.Route(routeToAdd.Destination, routeToAdd.NextHop)
 	if err == windows.ERROR_NOT_FOUND {
 		t.Error("LUID.Route() returned nil although the route is added successfully.")
 	} else if err != nil {
 		t.Errorf("LUID.Route() returned an error: %v", err)
-	} else if route.DestinationPrefix.RawPrefix.Addr() != nonexistentRouteIPv4ToAdd.Destination.Addr() || route.NextHop.Addr() != nonexistentRouteIPv4ToAdd.NextHop {
+	} else if route.DestinationPrefix.RawPrefix.Addr() != routeToAdd.Destination.Addr() || route.NextHop.Addr() != routeToAdd.NextHop {
 		t.Error("LUID.Route() returned a wrong route!")
 	}
 	if !created {
 		t.Errorf("Route handler has not been called on add.")
 	}
 
-	routes, err = findRoute(ifc.LUID, nonexistentRouteIPv4ToAdd.Destination)
+	routes, err = findRoute(ifc.LUID, routeToAdd.Destination)
 	if err != nil {
 		t.Errorf("findRoute() returned an error: %v", err)
 	} else if len(routes) != 1 {
 		t.Errorf("findRoute() returned %d items although %d is expected.", len(routes), 1)
-	} else if routes[0].DestinationPrefix.RawPrefix.Addr() != nonexistentRouteIPv4ToAdd.Destination.Addr() {
-		t.Errorf("findRoute() returned a wrong route. Dest: %s; expected: %s.", routes[0].DestinationPrefix.RawPrefix.Addr().String(), nonexistentRouteIPv4ToAdd.Destination.Addr().String())
+	} else if routes[0].DestinationPrefix.RawPrefix.Addr() != routeToAdd.Destination.Addr() {
+		t.Errorf("findRoute() returned a wrong route. Dest: %s; expected: %s.", routes[0].DestinationPrefix.RawPrefix.Addr().String(), routeToAdd.Destination.Addr().String())
 	}
 
-	err = ifc.LUID.DeleteRoute(nonexistentRouteIPv4ToAdd.Destination, nonexistentRouteIPv4ToAdd.NextHop)
+	err = ifc.LUID.DeleteRoute(routeToAdd.Destination, routeToAdd.NextHop)
 	if err != nil {
 		t.Errorf("LUID.DeleteRoute() returned an error: %v", err)
 	}
 
 	time.Sleep(500 * time.Millisecond)
 
-	_, err = ifc.LUID.Route(nonexistentRouteIPv4ToAdd.Destination, nonexistentRouteIPv4ToAdd.NextHop)
+	_, err = ifc.LUID.Route(routeToAdd.Destination, routeToAdd.NextHop)
 	if err == nil {
 		t.Error("LUID.Route() returned a route although it is removed successfully.")
 	} else if err != windows.ERROR_NOT_FOUND {
@@ -557,7 +611,7 @@ func TestAddDeleteRoute(t *testing.T) {
 		t.Errorf("Route handler has not been called on delete.")
 	}
 
-	routes, err = findRoute(ifc.LUID, nonexistentRouteIPv4ToAdd.Destination)
+	routes, err = findRoute(ifc.LUID, routeToAdd.Destination)
 	if err != nil {
 		t.Errorf("findRoute() returned an error: %v", err)
 	} else if len(routes) != 0 {
@@ -566,6 +620,12 @@ func TestAddDeleteRoute(t *testing.T) {
 }
 
 func TestFlushDNS(t *testing.T) {
+	for _, family := range families {
+		t.Run(familyName(family), func(t *testing.T) { testFlushDNS(t, family) })
+	}
+}
+
+func testFlushDNS(t *testing.T, family AddressFamily) {
 	ifc, err := getTestInterface()
 	if err != nil {
 		t.Errorf("getTestInterface() returned an error: %v", err)
@@ -581,34 +641,41 @@ func TestFlushDNS(t *testing.T) {
 		t.Errorf("LUID.DNS() returned an error: %v", err)
 	}
 
-	err = ifc.LUID.FlushDNS(syscall.AF_INET)
+	err = ifc.LUID.FlushDNS(family)
 	if err != nil {
 		t.Errorf("LUID.FlushDNS() returned an error: %v", err)
 	}
 
 	ifc, _ = getTestInterface()
 
-	n := 0
 	dns, err := ifc.LUID.DNS()
 	if err != nil {
 		t.Errorf("LUID.DNS() returned an error: %v", err)
 	}
+	var left []netip.Addr
 	for _, a := range dns {
-		if a.Is4() {
-			n++
+		// With no IPv6 DNS servers configured, Windows reports its well-known site-local defaults.
+		if isFamily(a, family) && !windowsDefaultIPv6DNS.Contains(a) {
+			left = append(left, a)
 		}
 	}
-	if n != 0 {
-		t.Errorf("DNSServerAddresses contains %d items, although FlushDNS is executed successfully.", n)
+	if len(left) != 0 {
+		t.Errorf("DNSServerAddresses contains %d items (%v), although FlushDNS is executed successfully.", len(left), left)
 	}
 
-	err = ifc.LUID.SetDNS(windows.AF_INET, prevDNSes, nil)
+	err = ifc.LUID.SetDNS(family, prevDNSes, nil)
 	if err != nil {
 		t.Errorf("LUID.SetDNS() returned an error: %v.", err)
 	}
 }
 
 func TestSetDNS(t *testing.T) {
+	for _, family := range families {
+		t.Run(familyName(family), func(t *testing.T) { testSetDNS(t, family) })
+	}
+}
+
+func testSetDNS(t *testing.T, family AddressFamily) {
 	ifc, err := getTestInterface()
 	if err != nil {
 		t.Errorf("getTestInterface() returned an error: %v", err)
@@ -624,7 +691,7 @@ func TestSetDNS(t *testing.T) {
 		t.Errorf("LUID.DNS() returned an error: %v", err)
 	}
 
-	err = ifc.LUID.SetDNS(windows.AF_INET, dnsesToSet, nil)
+	err = ifc.LUID.SetDNS(family, dnsesToSet, nil)
 	if err != nil {
 		t.Errorf("LUID.SetDNS() returned an error: %v", err)
 		return
@@ -632,20 +699,22 @@ func TestSetDNS(t *testing.T) {
 
 	ifc, _ = getTestInterface()
 
+	wantDNSes := filterFamily(dnsesToSet, family)
 	newDNSes, err := ifc.LUID.DNS()
+	newDNSes = filterFamily(newDNSes, family)
 	if err != nil {
 		t.Errorf("LUID.DNS() returned an error: %v", err)
-	} else if len(newDNSes) != len(dnsesToSet) {
-		t.Errorf("dnsesToSet contains %d items, while DNSServerAddresses contains %d.", len(dnsesToSet), len(newDNSes))
+	} else if len(newDNSes) != len(wantDNSes) {
+		t.Errorf("dnsesToSet contains %d items, while DNSServerAddresses contains %d.", len(wantDNSes), len(newDNSes))
 	} else {
-		for i := range dnsesToSet {
-			if dnsesToSet[i] != newDNSes[i] {
-				t.Errorf("dnsesToSet[%d] = %s while DNSServerAddresses[%d] = %s.", i, dnsesToSet[i].String(), i, newDNSes[i].String())
+		for i := range wantDNSes {
+			if wantDNSes[i] != newDNSes[i] {
+				t.Errorf("dnsesToSet[%d] = %s while DNSServerAddresses[%d] = %s.", i, wantDNSes[i].String(), i, newDNSes[i].String())
 			}
 		}
 	}
 
-	err = ifc.LUID.SetDNS(windows.AF_INET, prevDNSes, nil)
+	err = ifc.LUID.SetDNS(family, prevDNSes, nil)
 	if err != nil {
 		t.Errorf("LUID.SetDNS() returned an error: %v.", err)
 	}
-- 
2.56.1.windows.2

