Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82135606A32F
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 09:05:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=permerror header.d=netquest.com header.i=@netquest.com header.a=rsa-sha1 header.s=google header.b=uCt2iDk2
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id b52537ef;
	Sat, 19 Dec 2026 08:59:33 +0000 (UTC)
Received: from mail-ej1-x634.google.com (mail-ej1-x634.google.com
 [2a00:1450:4864:20::634])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id de7965ac
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>; Tue, 3 Nov 2026 13:17:21 +0000 (UTC)
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-c49c32650adso536345466b.0
 for <wireguard@lists.zx2c4.com>; Tue, 03 Nov 2026 05:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=netquest.com; s=google; t=1793711841; x=1794316641; darn=lists.zx2c4.com;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=bRhheoprD/LD+MQbOGO4iphoEC5Uv2YnqYmAZt+AfiQ=;
 b=uCt2iDk2a+ABTnVIsXKM3M6M1OFQIuD6fDuKgBHyoy6dNv1wGzKZDCmN5Sfr1r+Gcu
 QABKYeJoiHSEt7p+bixTKlf03Uuhyu9pM/0uA9tqZuIu8G1haUB+3mBYtRnd48Elgqat
 Y+dlNC8n0mRySzzFm8QoH+jANHWKQlQG/8C+I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1793711841; x=1794316641;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=bRhheoprD/LD+MQbOGO4iphoEC5Uv2YnqYmAZt+AfiQ=;
 b=CgWsTCwljp/Nk2KI2SWqrNju2y73Ap7nhpusq0n5S2jSjfkjNpN9jkbVUouUFzzaxc
 QedkIbez5EtJLO7j3uJtf8YGEjnzGoiBPT+9tCpiUm1orgA1zvCmR9lTYqTv4stSwPn4
 DFQnJjWtzvop154Gc2MYanzw627C1vWglAI9pLRTdRBbFMzYb8ZjE6hzQWZAbv7EYin9
 FdRGOGHqll+UxWlJB5LRczM9jFkj4pi424fY8wUJq44e2QjS4Vy25J/o61ac5wIN2TrW
 10T+IyUE4xWlQ/4a3SCvTLmUQQSCX5TBgMpo1oicSEM+4x7+WhSztsf9WxV3VgXH054f
 p/lQ==
X-Gm-Message-State: AFq9FYK7cj9/9NGqxu2TKj7jleQuFleU0o/uWSYASoPZvGpmsN+6Gi/9
 c12C0v3jYKYm2myVRDg9p5k5UhNY9DM5rYOco/CHpVv4ZU3p0JDmxoHVOtjEjAaMsXrQrUnVCwK
 e6re7xu0=
X-Gm-Gg: AYBFou0eYWo+v5bbkshsCrGWAnSYo0ZA8hHw6/3zVL58AlLFcl03cwHj8yj8n7PquR8
 mpth9HOTEicdLs1bU2jcbPDsJ6Yz4C+Bd5y+1iazdp9PphUYyqd7PjhAlyZv8ruGGVn5E7cfd5c
 W5VirenRtH6Z1CGfcXLCTi4BPx39T7dNQhw6VZfzgBb5DKxEp/jTPKghfE7Ng7QGb9BzpffuNgF
 /qhrXlMR5OKV3Uzu8vmJ08fju4HBSJdB19J1ihlHT2VyXiOVzOCw9YLYHxEZIm/HSKPCXiMc5vB
 FoYiGmAcEonMXk1npQlAYPnzYoaOrWAvsLmPMbVTpJw+evcMXsejQqcsyjmwWzoRVKdDIKEvv4y
 kH0+waKiw+djrnzHbr7Cdxzrwv+ATmfco+Tw4lagcnR9Ig0SnX/48+1cJQGpkd1NtxgG6GUGptq
 FfPc2yVEksmvbyfBZ3yLHIvIuafOVJaQEr8mL542BLurMT0UtL7RSLHMMSp/58SvFA0ZJMdixNS
 gqRlsZc2F7YrzXgyE58RnNGR/aP5/f+rlI0l09bT9zMEaK9Sc3WROT3zkYIJQWx8NEggK+Jz6Gh
 OQQXGawrpKDLOPMvu9nOjtZU8Znj9pKPAvPR/G7conOmPHPeaCdV1eeI6nVTZS12a3fDUi63J9V
 3ihslWqySyn7RtP2bb0oXwytqXJZA8RRKRyrdua1oXTKRXgUKgtBnRnCcs+akyfuHhXowV9Ha5r
 rZEJJqOzAqAZ81F9TMPw==
X-Received: by 2002:a17:906:c109:b0:c49:cfcd:69e5 with SMTP id
 a640c23a62f3a-c4ca7b43842mr1012958166b.32.1793711840913; 
 Tue, 03 Nov 2026 05:17:20 -0800 (PST)
Received: from localhost.localdomain ([62.97.104.243])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-48e77409821sm20856607f8f.0.2026.11.03.05.17.20
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 03 Nov 2026 05:17:20 -0800 (PST)
From: =?UTF-8?q?Ricardo=20C=C3=A1mara?= <rcamara@netquest.com>
To: wireguard@lists.zx2c4.com
Cc: =?UTF-8?q?Ricardo=20C=C3=A1mara?= <rcamara@netquest.com>
Subject: [PATCH] WireGuardKit: prefer IPv6 endpoint on iOS when the network
 has IPv6
Date: Tue,  3 Nov 2026 14:17:12 +0100
Message-ID: <20261103131712.66466-1-rcamara@netquest.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a peer endpoint is a hostname, DNSResolver stopped at the first A
record and always returned the IPv4 address, discarding any AAAA record.
That address was then kept for the lifetime of the tunnel and only
re-resolved for NAT64 on network changes, so the tunnel never used IPv6
to reach the peer, even on networks with native IPv6.

This has been reported to cause problems on networks where IPv4 is the
worse path, such as DS-Lite deployments (e.g. Ziggo in the Netherlands)
where IPv4 is tunneled over IPv6 through a carrier-grade NAT, while
native IPv6 to the peer works.

Instead, keep up to one IPv4 and one IPv6 address per peer, and choose
between them every time the endpoint is applied: at start, on
configuration update and on every path change. On iOS, the IPv6 address
is used when the primary physical interface of the current path has a
global unicast IPv6 address, and the IPv4 address otherwise, so roaming
to an IPv4-only network still works, as does NAT64 through the existing
re-resolution. NWPath.supportsIPv6 is not used since it may account for
the tunnel interface itself. On macOS, where endpoints are not
re-resolved on path changes, the IPv4 address is still always used.

Since AI_ALL is used, AAAA answers on DNS64 networks may be synthesized
from the A records. Those only work on the current network, so drop
addresses within the well-known NAT64 prefixes, or ending with one of
the resolved IPv4 addresses, in which case the IPv4 address is used as
before. Synthesized addresses using a network-specific prefix shorter
than /96 are not detected.

Signed-off-by: Ricardo Cámara <rcamara@netquest.com>
---
 Sources/WireGuardKit/DNSResolver.swift        | 76 ++++++++++++++-----
 .../PacketTunnelSettingsGenerator.swift       | 12 +--
 Sources/WireGuardKit/WireGuardAdapter.swift   | 65 ++++++++++++++--
 3 files changed, 122 insertions(+), 31 deletions(-)

diff --git a/Sources/WireGuardKit/DNSResolver.swift b/Sources/WireGuardKit/DNSResolver.swift
index cf4fde6..812a2e6 100644
--- a/Sources/WireGuardKit/DNSResolver.swift
+++ b/Sources/WireGuardKit/DNSResolver.swift
@@ -11,22 +11,25 @@ extension DNSResolver {
     /// Concurrent queue used for DNS resolutions
     private static let resolverQueue = DispatchQueue(label: "DNSResolverQueue", qos: .default, attributes: .concurrent)
 
-    static func resolveSync(endpoints: [Endpoint?]) -> [Result<Endpoint, DNSResolutionError>?] {
+    /// Resolves the given endpoints. Each successful result holds at most one IPv4 and at most one
+    /// IPv6 endpoint, IPv4 first, so that the address family can be chosen later depending on the
+    /// network the device is on.
+    static func resolveSync(endpoints: [Endpoint?]) -> [Result<[Endpoint], DNSResolutionError>?] {
         let isAllEndpointsAlreadyResolved = endpoints.allSatisfy { maybeEndpoint -> Bool in
             return maybeEndpoint?.hasHostAsIPAddress() ?? true
         }
 
         if isAllEndpointsAlreadyResolved {
             return endpoints.map { endpoint in
-                return endpoint.map { .success($0) }
+                return endpoint.map { .success([$0]) }
             }
         }
 
-        return endpoints.concurrentMap(queue: resolverQueue) { endpoint -> Result<Endpoint, DNSResolutionError>? in
+        return endpoints.concurrentMap(queue: resolverQueue) { endpoint -> Result<[Endpoint], DNSResolutionError>? in
             guard let endpoint = endpoint else { return nil }
 
             if endpoint.hasHostAsIPAddress() {
-                return .success(endpoint)
+                return .success([endpoint])
             } else {
                 return Result { try DNSResolver.resolveSync(endpoint: endpoint) }
                     .mapError { error -> DNSResolutionError in
@@ -37,9 +40,9 @@ extension DNSResolver {
         }
     }
 
-    private static func resolveSync(endpoint: Endpoint) throws -> Endpoint {
+    private static func resolveSync(endpoint: Endpoint) throws -> [Endpoint] {
         guard case .name(let name, _) = endpoint.host else {
-            return endpoint
+            return [endpoint]
         }
 
         var hints = addrinfo()
@@ -58,8 +61,8 @@ extension DNSResolver {
             throw DNSResolutionError(errorCode: errorCode, address: name)
         }
 
-        var ipv4Address: IPv4Address?
-        var ipv6Address: IPv6Address?
+        var ipv4Addresses = [IPv4Address]()
+        var ipv6Addresses = [IPv6Address]()
 
         var next: UnsafeMutablePointer<addrinfo>? = resultPointer
         let iterator = AnyIterator { () -> addrinfo? in
@@ -70,23 +73,60 @@ extension DNSResolver {
 
         for addrInfo in iterator {
             if let maybeIpv4Address = IPv4Address(addrInfo: addrInfo) {
-                ipv4Address = maybeIpv4Address
-                break // If we found an IPv4 address, we can stop
+                ipv4Addresses.append(maybeIpv4Address)
             } else if let maybeIpv6Address = IPv6Address(addrInfo: addrInfo) {
-                ipv6Address = maybeIpv6Address
-                continue // If we already have an IPv6 address, we can skip this one
+                ipv6Addresses.append(maybeIpv6Address)
             }
         }
 
-        // We prefer an IPv4 address over an IPv6 address
-        if let ipv4Address = ipv4Address {
-            return Endpoint(host: .ipv4(ipv4Address), port: endpoint.port)
-        } else if let ipv6Address = ipv6Address {
-            return Endpoint(host: .ipv6(ipv6Address), port: endpoint.port)
-        } else {
+        let ipv4Address = ipv4Addresses.first
+        // On DNS64 networks the AAAA answers may be synthesized from the A records. Those only work
+        // on the current network, so they must not be kept. The IPv4 address is re-resolved through
+        // NAT64 by `withReresolvedIP()` instead.
+        let ipv6Address = ipv6Addresses.first { !$0.isLikelySynthesized(from: ipv4Addresses) }
+
+        // Keep both address families. The IPv4 address comes first since it is the one that works on
+        // the most networks, including IPv6-only DNS64/NAT64 networks after re-resolution. The IPv6
+        // address is used instead when the network the device is on supports IPv6.
+        let resolvedEndpoints = [
+            ipv4Address.map { Endpoint(host: .ipv4($0), port: endpoint.port) },
+            ipv6Address.map { Endpoint(host: .ipv6($0), port: endpoint.port) }
+        ].compactMap { $0 }
+
+        if resolvedEndpoints.isEmpty {
             // Must never happen
             fatalError()
         }
+        return resolvedEndpoints
+    }
+}
+
+private extension IPv6Address {
+    /// Whether this address looks like it was synthesized by DNS64 (RFC 6147) from one of the given
+    /// IPv4 addresses, that is, whether it is in a well-known NAT64 prefix (RFC 6052, RFC 8215) or
+    /// ends with one of the given IPv4 addresses.
+    func isLikelySynthesized(from ipv4Addresses: [IPv4Address]) -> Bool {
+        let bytes = [UInt8](rawValue)
+        let isWellKnownPrefix = bytes[0..<12].elementsEqual([0x00, 0x64, 0xff, 0x9b, 0, 0, 0, 0, 0, 0, 0, 0])
+        let isLocalUsePrefix = bytes[0..<6].elementsEqual([0x00, 0x64, 0xff, 0x9b, 0x00, 0x01])
+        let isEmbeddingIPv4 = ipv4Addresses.contains { bytes[12..<16].elementsEqual($0.rawValue) }
+        return isWellKnownPrefix || isLocalUsePrefix || isEmbeddingIPv4
+    }
+}
+
+extension Array where Element == Endpoint {
+    /// Picks the endpoint to use from the endpoints resolved for a single peer.
+    /// - Parameter preferIPv6: whether the network the device is on supports IPv6.
+    /// - Returns: the IPv6 endpoint if `preferIPv6` is `true` and there is one, otherwise the
+    ///   first endpoint.
+    func preferredEndpoint(preferIPv6: Bool) -> Endpoint? {
+        if preferIPv6, let ipv6Endpoint = first(where: { endpoint in
+            if case .ipv6 = endpoint.host { return true }
+            return false
+        }) {
+            return ipv6Endpoint
+        }
+        return first
     }
 }
 
diff --git a/Sources/WireGuardKit/PacketTunnelSettingsGenerator.swift b/Sources/WireGuardKit/PacketTunnelSettingsGenerator.swift
index 3658956..4bd420b 100644
--- a/Sources/WireGuardKit/PacketTunnelSettingsGenerator.swift
+++ b/Sources/WireGuardKit/PacketTunnelSettingsGenerator.swift
@@ -14,14 +14,14 @@ typealias EndpointResolutionResult = Result<(Endpoint, Endpoint), DNSResolutionE
 
 class PacketTunnelSettingsGenerator {
     let tunnelConfiguration: TunnelConfiguration
-    let resolvedEndpoints: [Endpoint?]
+    let resolvedEndpoints: [[Endpoint]?]
 
-    init(tunnelConfiguration: TunnelConfiguration, resolvedEndpoints: [Endpoint?]) {
+    init(tunnelConfiguration: TunnelConfiguration, resolvedEndpoints: [[Endpoint]?]) {
         self.tunnelConfiguration = tunnelConfiguration
         self.resolvedEndpoints = resolvedEndpoints
     }
 
-    func endpointUapiConfiguration() -> (String, [EndpointResolutionResult?]) {
+    func endpointUapiConfiguration(preferIPv6: Bool) -> (String, [EndpointResolutionResult?]) {
         var resolutionResults = [EndpointResolutionResult?]()
         var wgSettings = ""
 
@@ -29,7 +29,7 @@ class PacketTunnelSettingsGenerator {
         for (peer, resolvedEndpoint) in zip(self.tunnelConfiguration.peers, self.resolvedEndpoints) {
             wgSettings.append("public_key=\(peer.publicKey.hexKey)\n")
 
-            let result = resolvedEndpoint.map(Self.reresolveEndpoint)
+            let result = resolvedEndpoint?.preferredEndpoint(preferIPv6: preferIPv6).map(Self.reresolveEndpoint)
             if case .success((_, let resolvedEndpoint)) = result {
                 if case .name = resolvedEndpoint.host { assert(false, "Endpoint is not resolved") }
                 wgSettings.append("endpoint=\(resolvedEndpoint.stringRepresentation)\n")
@@ -40,7 +40,7 @@ class PacketTunnelSettingsGenerator {
         return (wgSettings, resolutionResults)
     }
 
-    func uapiConfiguration() -> (String, [EndpointResolutionResult?]) {
+    func uapiConfiguration(preferIPv6: Bool) -> (String, [EndpointResolutionResult?]) {
         var resolutionResults = [EndpointResolutionResult?]()
         var wgSettings = ""
         wgSettings.append("private_key=\(tunnelConfiguration.interface.privateKey.hexKey)\n")
@@ -57,7 +57,7 @@ class PacketTunnelSettingsGenerator {
                 wgSettings.append("preshared_key=\(preSharedKey)\n")
             }
 
-            let result = resolvedEndpoint.map(Self.reresolveEndpoint)
+            let result = resolvedEndpoint?.preferredEndpoint(preferIPv6: preferIPv6).map(Self.reresolveEndpoint)
             if case .success((_, let resolvedEndpoint)) = result {
                 if case .name = resolvedEndpoint.host { assert(false, "Endpoint is not resolved") }
                 wgSettings.append("endpoint=\(resolvedEndpoint.stringRepresentation)\n")
diff --git a/Sources/WireGuardKit/WireGuardAdapter.swift b/Sources/WireGuardKit/WireGuardAdapter.swift
index f7be19b..9c0c5da 100644
--- a/Sources/WireGuardKit/WireGuardAdapter.swift
+++ b/Sources/WireGuardKit/WireGuardAdapter.swift
@@ -191,7 +191,9 @@ public class WireGuardAdapter {
                 let settingsGenerator = try self.makeSettingsGenerator(with: tunnelConfiguration)
                 try self.setNetworkSettings(settingsGenerator.generateNetworkSettings())
 
-                let (wgConfig, resolutionResults) = settingsGenerator.uapiConfiguration()
+                let (wgConfig, resolutionResults) = settingsGenerator.uapiConfiguration(
+                    preferIPv6: networkMonitor.currentPath.hasGlobalIPv6OnPrimaryInterface
+                )
                 self.logEndpointResolutionResults(resolutionResults)
 
                 self.state = .started(
@@ -259,7 +261,9 @@ public class WireGuardAdapter {
 
                 switch self.state {
                 case .started(let handle, _):
-                    let (wgConfig, resolutionResults) = settingsGenerator.uapiConfiguration()
+                    let (wgConfig, resolutionResults) = settingsGenerator.uapiConfiguration(
+                        preferIPv6: self.networkMonitor?.currentPath.hasGlobalIPv6OnPrimaryInterface ?? false
+                    )
                     self.logEndpointResolutionResults(resolutionResults)
 
                     wgSetConfig(handle, wgConfig)
@@ -340,8 +344,8 @@ public class WireGuardAdapter {
     /// Resolve peers of the given tunnel configuration.
     /// - Parameter tunnelConfiguration: tunnel configuration.
     /// - Throws: an error of type `WireGuardAdapterError`.
-    /// - Returns: The list of resolved endpoints.
-    private func resolvePeers(for tunnelConfiguration: TunnelConfiguration) throws -> [Endpoint?] {
+    /// - Returns: The list of resolved endpoints, holding up to one IPv4 and one IPv6 endpoint per peer.
+    private func resolvePeers(for tunnelConfiguration: TunnelConfiguration) throws -> [[Endpoint]?] {
         let endpoints = tunnelConfiguration.peers.map { $0.endpoint }
         let resolutionResults = DNSResolver.resolveSync(endpoints: endpoints)
         let resolutionErrors = resolutionResults.compactMap { result -> DNSResolutionError? in
@@ -356,7 +360,7 @@ public class WireGuardAdapter {
             throw WireGuardAdapterError.dnsResolution(resolutionErrors)
         }
 
-        let resolvedEndpoints = resolutionResults.map { result -> Endpoint? in
+        let resolvedEndpoints = resolutionResults.map { result -> [Endpoint]? in
             // swiftlint:disable:next force_try
             return try! result?.get()
         }
@@ -424,7 +428,9 @@ public class WireGuardAdapter {
         switch self.state {
         case .started(let handle, let settingsGenerator):
             if path.status.isSatisfiable {
-                let (wgConfig, resolutionResults) = settingsGenerator.endpointUapiConfiguration()
+                let (wgConfig, resolutionResults) = settingsGenerator.endpointUapiConfiguration(
+                    preferIPv6: path.hasGlobalIPv6OnPrimaryInterface
+                )
                 self.logEndpointResolutionResults(resolutionResults)
 
                 wgSetConfig(handle, wgConfig)
@@ -445,7 +451,9 @@ public class WireGuardAdapter {
             do {
                 try self.setNetworkSettings(settingsGenerator.generateNetworkSettings())
 
-                let (wgConfig, resolutionResults) = settingsGenerator.uapiConfiguration()
+                let (wgConfig, resolutionResults) = settingsGenerator.uapiConfiguration(
+                    preferIPv6: path.hasGlobalIPv6OnPrimaryInterface
+                )
                 self.logEndpointResolutionResults(resolutionResults)
 
                 self.state = .started(
@@ -485,3 +493,46 @@ private extension Network.NWPath.Status {
         }
     }
 }
+
+private extension Network.NWPath {
+    /// Returns `true` if the primary physical interface of the path has a global unicast IPv6
+    /// address, in which case the IPv6 address of a peer is preferred.
+    ///
+    /// `supportsIPv6` is not used, since it may account for the tunnel interface itself, and the
+    /// interfaces are inspected directly so that, for instance, an IPv6-capable cellular interface
+    /// is not taken into account while on an IPv4-only Wi-Fi network.
+    ///
+    /// This always returns `false` on macOS, where endpoints are not re-resolved on network changes,
+    /// so that an IPv6 endpoint is never kept after moving to an IPv4-only network.
+    var hasGlobalIPv6OnPrimaryInterface: Bool {
+        #if os(iOS)
+        guard let primaryInterface = availableInterfaces.first(where: { $0.type != .other && $0.type != .loopback }) else {
+            return false
+        }
+
+        var ifaddrsPointer: UnsafeMutablePointer<ifaddrs>?
+        guard getifaddrs(&ifaddrsPointer) == 0 else { return false }
+        defer { freeifaddrs(ifaddrsPointer) }
+
+        var next = ifaddrsPointer
+        while let current = next {
+            defer { next = current.pointee.ifa_next }
+
+            guard String(cString: current.pointee.ifa_name) == primaryInterface.name,
+                  let addr = current.pointee.ifa_addr,
+                  addr.pointee.sa_family == UInt8(AF_INET6) else { continue }
+
+            let firstByte = addr.withMemoryRebound(to: sockaddr_in6.self, capacity: 1) { sin6 in
+                return sin6.pointee.sin6_addr.__u6_addr.__u6_addr8.0
+            }
+            // Global unicast addresses are in 2000::/3, which excludes link-local and unique local
+            if firstByte & 0xe0 == 0x20 {
+                return true
+            }
+        }
+        return false
+        #else
+        return false
+        #endif
+    }
+}
-- 
2.54.0 (Apple Git-157)

