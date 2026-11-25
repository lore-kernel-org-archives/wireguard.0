Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82AF3606A32F
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 09:49:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=permerror header.d=wolfssl-com.20260707.gappssmtp.com header.i=@wolfssl-com.20260707.gappssmtp.com header.a=rsa-sha1 header.s=20260707 header.b=PuTGCanz
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id 159fdfc2;
	Sat, 19 Dec 2026 08:59:44 +0000 (UTC)
Received: from mail-pg1-x52f.google.com (mail-pg1-x52f.google.com
 [2607:f8b0:4864:20::52f])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 9d799a29
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Wed, 25 Nov 2026 20:24:47 +0000 (UTC)
Received: by mail-pg1-x52f.google.com with SMTP id
 41be03b00d2f7-cddc597d062so3751488a12.3
 for <wireguard@lists.zx2c4.com>; Wed, 25 Nov 2026 12:24:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=wolfssl-com.20260707.gappssmtp.com; s=20260707; t=1795638285; x=1796243085;
 darn=lists.zx2c4.com; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=IvZnY1KYcNI9apqX5TxwC/tu3epB5Ao8tDOVZ4v1ilE=;
 b=PuTGCanz/GnO77W54gSZLY+T+zsy7j/cSub1YHQI2tRJLPFRB5J37CFpKtFrtXaiPp
 lXSupmWwkEHiOuSe/fkOsal7fcJTY+oCuHAhYmGqyFyuqYx8tf8ZNDSLz7mNhCq0k9Xb
 V1CJ5wT6F4cjTb0gRUcFgKSt9ZydVRpaptOQ+CcJtdufFf+lwJbB6ksSudEuj/SVEmvE
 1gCTdTd/EL+8CQmikyuBalB2x6wnMPmRxzlJ1pcS0EiXYOvBzOPdZWDyNvoZPzctxEBV
 yUQdsot/lHTwuYOLUreqqih8VrKJBZQJ37YX20uznSldOqJxMERoXKIoKXx0v2mMABjS
 oH/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795638285; x=1796243085;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=IvZnY1KYcNI9apqX5TxwC/tu3epB5Ao8tDOVZ4v1ilE=;
 b=TwXhSs1mat7DkrExstCQK0EqdvGx5FdLjfNecAwH8W6AnB4if9mmyvIZchIThA4EYk
 aamQ/6T2FsiQav8hKJkeMWpdZ4ZPvcNwV6tx+Z1mQzQkO6KP2fCkZ9jgdXFyCGVR1T5r
 w4Gdw8EAfebWCFyzSgFsPiv/RKmkOjsdXhzbbGPEhiXqoza25MeO5z547LvVEt69eqKj
 1euwgJyeAcZsz+optAXs3dv/4wxv51dnQcgZt3LpQ1EiPTMhutoteDnsKSWy9sPM2AR0
 lFDN7JgIVESvTQ2sEClx+Nx6tjM0lonx/k/f2tn6ZMAgpxj3Y2EfXGbtd/QjPvt7pEZU
 lg/Q==
X-Gm-Message-State: APuU4Z8a40I6vvf+0oDbkKhW/mVz7WyWX1N8pYRExiegIQKudpXRWbLf
 gtfkcg2guyMJL0S4l8u4zJUO8O1USn9Z8Dk5OdiEr1tHhpOk/fBIazEZg9eY9gkR05yDcgY2FlM
 QDXxj
X-Gm-Gg: AZFdTZfBLj1II6J8tQLv0v7msEH5ON+344jJeyPqm7tPDs4WJC9Ve7wnSN7RDtiMO+X
 mzUL9DnFrtiF6lvDvC0ejkSM0lZllgxIxVrQpnu64WdtAn6BTTm7te/Q5UNoUlkgSGK8a0+jveR
 Ayu5Ul0LXrbmtCuCHZdzYHozcR85vojpMNpezbwyPDnCVH/+2yFps/VySsJjQwxbZgaCnbjfUNh
 jBkATKqvBsM/15wWpt3mY4JCAJCLfEbbWENhpMasfkz9BG0v1fZ7cjg2KimrKewIlRsijdZr0ad
 aLtTX0bDjUBG80q5gHF06beiLwd3kIib/1r/oMNY2NGQiFF0FszFq/IPjJj1hspwgHkJuEwXxhl
 /oZ9Gqqbhle/XsPZ39dbZRFFjijH72AbVnt4zCcVo7Juavzc91qpm+PVlM8LWtKMvU3gwx7f524
 whmQSQcyyEF3YxT7dBlE0QtGUirqU5L4wFhSNbCyybHgiatuymcCq9w3s8EtKEel/FRdJbODcPt
 phNpDtFLDeQS68cUt2vsvV+jr5pH/wCJoWNdP+AdfdnmD2ytMxoRAb9JaFLcNP3mcivHCiAwriN
 qEunAu7uTwGuI7G2mS9UkJuQYF3iAPfEEOyf17BCPZP+e0mUXxnpvL6UC/0bSw8/eUSHp71cg8i
 JU1AtUSTbCeFJQe+8d472kmcgad8ISSmO5wG+yeityLuJl08FtLS0u+sOIlf7krEkJVu5l9LzcL
 CXZYJ+4B/nFYCFeb4ZitdmS5BvGg==
X-Received: by 2002:a17:90b:3d4d:b0:3ac:95d7:2fa5 with SMTP id
 98e67ed59e1d1-3b41c959e14mr18226398a91.44.1795638285226; 
 Wed, 25 Nov 2026 12:24:45 -0800 (PST)
Received: from heft.home.arpa ([2601:600:cb00:ad4c:d83e:7dd0:80:da30])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41adcafe0sm31349653a91.16.2026.11.25.12.24.44
 for <wireguard@lists.zx2c4.com>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 25 Nov 2026 12:24:44 -0800 (PST)
From: Mark Atwood <mark@wolfssl.com>
To: wireguard@lists.zx2c4.com
Subject: [PATCH] device: noise: take static identity before handshake lock
Date: Wed, 25 Nov 2026 12:24:43 -0800
Message-ID: <20261125202443.298749-1-mark@wolfssl.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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

SetPrivateKey acquires device.staticIdentity for writing and holds it
through a deferred unlock, then calls peer.ExpireCurrentKeypairs, which
acquires peer.handshake.mutex for writing (device.go:232, 233, 278).
ConsumeMessageResponse acquired the two in the opposite order: it held
peer.handshake.mutex for reading and then asked for
device.staticIdentity (noise-protocol.go:534, 543).

A rekey concurrent with an inbound handshake response is therefore a
circular wait, and the device hangs. Two goroutines are enough; no
unusual interleaving is needed. SetPrivateKey blocks in
ExpireCurrentKeypairs waiting for the handshake lock that
ConsumeMessageResponse holds, while ConsumeMessageResponse waits for the
static identity that SetPrivateKey holds.

Taking the identity first makes the order uniform with the rest of the
package: CreateMessageInitiation and ConsumeMessageInitiation already
take staticIdentity before any handshake lock. It costs nothing here,
because the only thing that used to precede it is a comparison of
handshake.state.

Signed-off-by: Mark Atwood <mark@wolfssl.com>
---

Notes, not part of the commit.

On master, with the reproducer below dropped into device/:

    $ go test ./device/ -run TestRekeyDeadlock -count=1 -timeout 60s
    panic: test timed out after 1m0s

The two goroutines at the centre of that dump, abridged:

    goroutine [sync.Mutex.Lock]:
    sync.(*RWMutex).Lock(...)
    device.(*Peer).ExpireCurrentKeypairs(...)
            device/peer.go:242
    device.(*Device).SetPrivateKey(...)
            device/device.go:278

    goroutine [sync.RWMutex.RLock]:
    sync.(*RWMutex).RLock(...)
    device.(*Device).ConsumeMessageResponse.func1(...)
            device/noise-protocol.go:543
    device.(*Device).ConsumeMessageResponse(...)
            device/noise-protocol.go:591

The first holds staticIdentity and wants the handshake; the second holds
the handshake and wants staticIdentity.

With this patch applied, that test passes in 2s, three -race repeats are
clean, and go test ./... is green. Tested on go1.27.1, linux/amd64.

Also opened on the GitHub mirror as pull/156, if a PR is easier to read
than a mail; the mirror has its issue tracker disabled, so there was no
issue to file there.

Two things that look like the fix and are not:

 - Widening SetPrivateKey's per-peer handshake.mutex.RLock calls to Lock
   makes the hang easier to reach rather than harder, because it leaves a
   waiting writer on every peer's handshake while the identity is held.
   The read locks there are not the defect.

 - SetPrivateKey writes handshake.precomputedStaticStatic while holding
   only a read lock on the handshake (device.go:270). That reads like a
   data race and is not one: the field is guarded by staticIdentity, which
   SetPrivateKey holds for writing and which every reader and every other
   writer holds at least for reading. -race reports nothing on it across
   the reproducer.

Unrelated, noticed in passing: go vet ./device/ on master reports
device/pools_test.go:67:69: call of t.Errorf copies lock value:
sync/atomic.Uint32 contains sync/atomic.noCopy.

The reproducer:

// device/rekey_deadlock_test.go
package device

import (
	"sync"
	"testing"
	"time"
)

// TestRekeyDeadlock hangs on master. SetPrivateKey holds staticIdentity and
// then takes a handshake for writing via ExpireCurrentKeypairs;
// ConsumeMessageResponse holds a handshake and then takes staticIdentity.
//
// CreateMessageInitiation is here only to keep the handshake in
// handshakeInitiationCreated, which is what lets ConsumeMessageResponse reach
// the staticIdentity.RLock, and ExpireCurrentKeypairs only widens the window.
func TestRekeyDeadlock(t *testing.T) {
	dev := randDevice(t)

	peerKey, err := newPrivateKey()
	if err != nil {
		t.Fatal(err)
	}
	peer, err := dev.NewPeer(peerKey.publicKey())
	if err != nil {
		t.Fatal(err)
	}

	// Two identities to alternate between: SetPrivateKey returns early when
	// handed the key it already holds.
	var rekeys [2]NoisePrivateKey
	for i := range rekeys {
		k, err := newPrivateKey()
		if err != nil {
			t.Fatal(err)
		}
		rekeys[i] = k
	}

	// Gets past the handshake.state check, which is all that precedes the
	// identity lock, then fails at the Diffie-Hellman. A failed consume
	// leaves the handshake state alone.
	response := &MessageResponse{Type: MessageResponseType, Sender: 1}

	receiver := func() uint32 {
		peer.handshake.mutex.RLock()
		defer peer.handshake.mutex.RUnlock()
		return peer.handshake.localIndex
	}

	deadline := time.Now().Add(2 * time.Second)
	var wg sync.WaitGroup
	run := func(f func()) {
		wg.Add(1)
		go func() {
			defer wg.Done()
			for time.Now().Before(deadline) {
				f()
			}
		}()
	}

	run(func() {
		for i := range rekeys {
			if err := dev.SetPrivateKey(rekeys[i]); err != nil {
				t.Errorf("SetPrivateKey: %v", err)
				return
			}
		}
	})
	run(func() { dev.CreateMessageInitiation(peer) })
	run(func() {
		r := receiver()
		if r == 0 {
			return
		}
		response.Receiver = r
		dev.ConsumeMessageResponse(response)
	})
	run(func() { peer.ExpireCurrentKeypairs() })

	wg.Wait()
}
 device/noise-protocol.go | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/device/noise-protocol.go b/device/noise-protocol.go
index a0aca36..56747bd 100644
--- a/device/noise-protocol.go
+++ b/device/noise-protocol.go
@@ -529,6 +529,17 @@ func (device *Device) ConsumeMessageResponse(msg *MessageResponse) (peer *Peer)
 	)
 
 	ok := func() bool {
+		// lock private key for reading
+		//
+		// This has to be taken before the handshake lock, not after.
+		// SetPrivateKey holds staticIdentity for writing and then takes a
+		// peer's handshake for writing, by way of ExpireCurrentKeypairs, so
+		// acquiring the two in the opposite order here lets a rekey that
+		// races an inbound handshake response deadlock the device.
+
+		device.staticIdentity.RLock()
+		defer device.staticIdentity.RUnlock()
+
 		// lock handshake state
 
 		handshake.mutex.RLock()
@@ -538,11 +549,6 @@ func (device *Device) ConsumeMessageResponse(msg *MessageResponse) (peer *Peer)
 			return false
 		}
 
-		// lock private key for reading
-
-		device.staticIdentity.RLock()
-		defer device.staticIdentity.RUnlock()
-
 		// finish 3-way DH
 
 		mixHash(&hash, &handshake.hash, msg.Ephemeral[:])
-- 
2.55.0

