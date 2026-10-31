Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEFE7606A32F
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 09:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=permerror header.d=matm.xyz header.i=@matm.xyz header.a=rsa-sha1 header.s=protonmail header.b=LtN34/Oo
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id f70cfa37;
	Sat, 19 Dec 2026 08:59:27 +0000 (UTC)
Received: from mail-4323.protonmail.ch (mail-4323.protonmail.ch [185.70.43.23])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 93cbc5ce
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Sat, 31 Oct 2026 15:42:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=matm.xyz;
 s=protonmail; t=1793461320; x=1793720520;
 bh=xHKXeMDu3wYC5IU6BQ7Ljo4LNAsf+Q1fCBSRBRxE8uk=;
 h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=LtN34/OoPdtDYoBHDV/P8J9wNzA3RL7tJYPCyFLaPtrj1ok5gGAyt2JCWbxekrLoX
 0QnK1ROJLz43eyIVsbeso68CuB1/1+TPw6kOrRlZugAik2t75cCGHckyv4thSIXY5i
 wFnbMtpd5YQpWgJcb5m08OVaEs4xUZumsXcR/wy/DHRm4o+poT68LRRH18GpxXVaTD
 TwEvmrdYaRZ6GX24+EeJMC6EgcrBIXeS6WG0pFxm7MJuQiuZ39lzku9ztPZlEvnN/q
 MCH/hRsaXhNjfqAw9JS4hlCv6ax+H5Umw45q6ZJBKzLM7h3G+ofMh6PO58uGJAzH37
 PYxwD3nNAErKg==
Date: Sat, 31 Oct 2026 15:41:54 +0000
To: "wireguard@lists.zx2c4.com" <wireguard@lists.zx2c4.com>
From: "Martins, Manuel Tarouca" <manuel@matm.xyz>
Subject: [PATCH] device: reject invalid prefixes in AllowedIPs
Message-ID: <xybFBsRrZv-091wf1oY3UOVp2hEeC570oAP9n44MtXpKc-UrNASi09lgY0oY9CmEy3d2NULV8DXn88GnqOZPGExVwtD_N68YDNoj4D1uRWs=@matm.xyz>
Feedback-ID: 41199905:user:proton
X-Pm-Message-ID: 9b63cecc2fbf9a83343797880e4e75d206f6a645
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,FROM_SUSPICIOUS_NTLD,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_PDS_OTHER_BAD_TLD autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Manuel Tarouca <manuel@matm.xyz>

netip.PrefixFrom returns a prefix with Bits() =3D=3D -1 when the length is
out of range. Insert and Remove convert that to a cidr of 255. Insert
then stores an unmasked node that lookups never reach. Inserting the
same prefix again panics, as does inserting or removing such a prefix
while a /32 or /128 for the same address is present, or inserting that
/32 or /128 afterwards: choose() is called on a node whose cidr is the
full address length, which indexes past the end of the address:

    panic: runtime error: index out of range [4] with length 4

The uapi path cannot hit this, since netip.ParsePrefix only returns
valid prefixes, but other users of AllowedIPs can. Panic early instead,
as is already done for unknown address types.

Signed-off-by: Manuel Tarouca <manuel@matm.xyz>
---
 device/allowedips.go      |  6 ++++++
 device/allowedips_test.go | 36 ++++++++++++++++++++++++++++++++++++
 2 files changed, 42 insertions(+)

diff --git a/device/allowedips.go b/device/allowedips.go
index d15373c..cd55151 100644
--- a/device/allowedips.go
+++ b/device/allowedips.go
@@ -259,6 +259,9 @@ func (node *trieEntry) remove() {
 func (table *AllowedIPs) Remove(prefix netip.Prefix, peer *Peer) {
 =09table.mutex.Lock()
 =09defer table.mutex.Unlock()
+=09if !prefix.IsValid() {
+=09=09panic(errors.New("removing invalid prefix"))
+=09}
 =09var node *trieEntry
 =09var exact bool
=20
@@ -292,6 +295,9 @@ func (table *AllowedIPs) Insert(prefix netip.Prefix, pe=
er *Peer) {
 =09table.mutex.Lock()
 =09defer table.mutex.Unlock()
=20
+=09if !prefix.IsValid() {
+=09=09panic(errors.New("inserting invalid prefix"))
+=09}
 =09if prefix.Addr().Is6() {
 =09=09ip :=3D prefix.Addr().As16()
 =09=09parentIndirection{&table.IPv6, 2}.insert(ip[:], uint8(prefix.Bits())=
, peer)
diff --git a/device/allowedips_test.go b/device/allowedips_test.go
index a4b08a3..ddbffc7 100644
--- a/device/allowedips_test.go
+++ b/device/allowedips_test.go
@@ -302,3 +302,39 @@ func TestTrieIPv6(t *testing.T) {
 =09remove(a, 0x24446800, 0xf0e40800, 0xeeaebeef, 0, 98)
 =09assertNEQ(a, 0x24446800, 0xf0e40800, 0xeeaebeef, 0x10101010)
 }
+
+func TestTrieInvalidPrefix(t *testing.T) {
+=09var allowedIPs AllowedIPs
+=09a :=3D &Peer{}
+
+=09invalid :=3D []netip.Prefix{
+=09=09netip.PrefixFrom(netip.MustParseAddr("10.0.0.1"), 33),
+=09=09netip.PrefixFrom(netip.MustParseAddr("fd00::1"), 129),
+=09}
+=09check :=3D func(name string, fn func(netip.Prefix, *Peer)) {
+=09=09for _, prefix :=3D range invalid {
+=09=09=09func() {
+=09=09=09=09defer func() {
+=09=09=09=09=09if recover() =3D=3D nil {
+=09=09=09=09=09=09t.Errorf("%s(%v/%d) did not panic", name, prefix.Addr(),=
 prefix.Bits())
+=09=09=09=09=09}
+=09=09=09=09}()
+=09=09=09=09fn(prefix, a)
+=09=09=09}()
+=09=09}
+=09}
+
+=09check("Insert", allowedIPs.Insert)
+=09check("Remove", allowedIPs.Remove)
+=09allowedIPs.Insert(netip.MustParsePrefix("10.0.0.1/32"), a)
+=09allowedIPs.Insert(netip.MustParsePrefix("fd00::1/128"), a)
+=09check("Insert", allowedIPs.Insert)
+=09check("Remove", allowedIPs.Remove)
+
+=09if allowedIPs.Lookup(netip.MustParseAddr("10.0.0.1").AsSlice()) !=3D a =
{
+=09=09t.Error("10.0.0.1/32 not found")
+=09}
+=09if allowedIPs.Lookup(netip.MustParseAddr("fd00::1").AsSlice()) !=3D a {
+=09=09t.Error("fd00::1/128 not found")
+=09}
+}
--=20
2.56.0

