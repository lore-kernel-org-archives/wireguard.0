Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D80606A32F
	for <zx2c4-wireguard@archiver.kernel.org>; Sat, 19 Dec 2026 09:49:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=permerror header.d=erisc.se header.i=@erisc.se header.a=rsa-sha1 header.s=protonmail2 header.b=QfpQ+8PN
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id aafe716d;
	Sat, 19 Dec 2026 08:59:47 +0000 (UTC)
Received: from mail-106113.protonmail.ch (mail-106113.protonmail.ch
 [79.135.106.113])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id cfccf03e
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>;
 Fri, 11 Dec 2026 07:54:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=erisc.se;
 s=protonmail2; t=1796975666; x=1797234866;
 bh=T6GimzwjfNszW2akghdOhUGf4V82xs7axXnytxuZdbM=;
 h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=QfpQ+8PN0XmRcuIZrPTOXR76GWvxnhBwRaMonOqWRbF26/4Bkv2iSi+N9fDcqMXha
 dG/NMgR76VlpCOlNaIGig0N5+Q7Z9eGwvnj7xS/yrQh0WwmCR6fJMrbl8XGXFexOSy
 y2HLnLD91VaoCKvFI4sQtRyGNd2+px4gNObEGsAn279O4/73RAtw7cW9SJ6wTKEVGI
 YBSPCWIPPOpell3DCnzSvLmIriwIwjJ4+1n60DlqmxSh1PAbJhAEXxiyOcxAMI/fxN
 TC3F8OLi7b4CVQG/ZHTJHvc6IPxj7hkbnRYpSrYRdsmIEifJgsRFUfSyvS2dNnV+hm
 NyY3/V2AJaNnQ==
X-Pm-Submission-Id: 4jm20H0wDCz2SchC
From: Erik Schlyter <erik@erisc.se>
To: wireguard@lists.zx2c4.com
Cc: Erik Schlyter <erik@erisc.se>
Subject: [PATCH wireguard-go] device: inline data path and remove per-peer and
 crypto queues
Date: Fri, 11 Dec 2026 08:54:02 +0100
Message-ID: <20261211075402.14050-1-erik@erisc.se>
X-Mailer: git-send-email 2.49.1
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

Remove the encryption/decryption worker pools, as well as the
inbound/outbound queues and goroutines (RoutineSequentialReceiver and
RoutineSequentialSender). Only the handshake and staged packet queues
remain.

RoutineReceiveIncoming now performs decryption and validation in-place,
and flushes the decrypted batch to the TUN device in a single write.
RoutineReadFromTUN performs encryption in-place and sends directly on a
fast-path, and resorts to SendStagedPackets only when a handshake is
needed.

This eliminates allocations, channel synchronization, and idle per-peer
goroutine overhead at scale.

Simulations with 1 to 10,000 active peers show that CPU usage hovers
around 50%, even when the network is fully saturated with interleaved
traffic from all peers. Previously, CPU usage fluctuated between
100-350% even with very few peers, causing latency spikes.

For 10,000 users, memory usage (VmRSS) drops by ~83% when loading such
large configurations (357,644 kB vs 58,292 kB), and by ~71% during
traffic (583,664 kB vs 165,732 kB).

Signed-off-by: Erik Schlyter <erik@erisc.se>
---
 device/channels.go               | 137 --------------
 device/device.go                 |  56 +++---
 device/peer.go                   |  40 +---
 device/pools.go                  |  31 ----
 device/queueconstants_android.go |   2 -
 device/queueconstants_default.go |   2 -
 device/queueconstants_ios.go     |   2 -
 device/queueconstants_windows.go |   2 -
 device/receive.go                | 300 ++++++++++--------------------
 device/send.go                   | 310 ++++++++++++++-----------------
 10 files changed, 275 insertions(+), 607 deletions(-)
 delete mode 100644 device/channels.go

diff --git a/device/channels.go b/device/channels.go
deleted file mode 100644
index be15d1c..0000000
--- a/device/channels.go
+++ /dev/null
@@ -1,137 +0,0 @@
-/* SPDX-License-Identifier: MIT
- *
- * Copyright (C) 2017-2025 WireGuard LLC. All Rights Reserved.
- */
-
-package device
-
-import (
-	"runtime"
-	"sync"
-)
-
-// An outboundQueue is a channel of QueueOutboundElements awaiting encryption.
-// An outboundQueue is ref-counted using its wg field.
-// An outboundQueue created with newOutboundQueue has one reference.
-// Every additional writer must call wg.Add(1).
-// Every completed writer must call wg.Done().
-// When no further writers will be added,
-// call wg.Done to remove the initial reference.
-// When the refcount hits 0, the queue's channel is closed.
-type outboundQueue struct {
-	c  chan *QueueOutboundElementsContainer
-	wg sync.WaitGroup
-}
-
-func newOutboundQueue() *outboundQueue {
-	q := &outboundQueue{
-		c: make(chan *QueueOutboundElementsContainer, QueueOutboundSize),
-	}
-	q.wg.Add(1)
-	go func() {
-		q.wg.Wait()
-		close(q.c)
-	}()
-	return q
-}
-
-// A inboundQueue is similar to an outboundQueue; see those docs.
-type inboundQueue struct {
-	c  chan *QueueInboundElementsContainer
-	wg sync.WaitGroup
-}
-
-func newInboundQueue() *inboundQueue {
-	q := &inboundQueue{
-		c: make(chan *QueueInboundElementsContainer, QueueInboundSize),
-	}
-	q.wg.Add(1)
-	go func() {
-		q.wg.Wait()
-		close(q.c)
-	}()
-	return q
-}
-
-// A handshakeQueue is similar to an outboundQueue; see those docs.
-type handshakeQueue struct {
-	c  chan QueueHandshakeElement
-	wg sync.WaitGroup
-}
-
-func newHandshakeQueue() *handshakeQueue {
-	q := &handshakeQueue{
-		c: make(chan QueueHandshakeElement, QueueHandshakeSize),
-	}
-	q.wg.Add(1)
-	go func() {
-		q.wg.Wait()
-		close(q.c)
-	}()
-	return q
-}
-
-type autodrainingInboundQueue struct {
-	c chan *QueueInboundElementsContainer
-}
-
-// newAutodrainingInboundQueue returns a channel that will be drained when it gets GC'd.
-// It is useful in cases in which is it hard to manage the lifetime of the channel.
-// The returned channel must not be closed. Senders should signal shutdown using
-// some other means, such as sending a sentinel nil values.
-func newAutodrainingInboundQueue(device *Device) *autodrainingInboundQueue {
-	q := &autodrainingInboundQueue{
-		c: make(chan *QueueInboundElementsContainer, QueueInboundSize),
-	}
-	runtime.SetFinalizer(q, device.flushInboundQueue)
-	return q
-}
-
-func (device *Device) flushInboundQueue(q *autodrainingInboundQueue) {
-	for {
-		select {
-		case elemsContainer := <-q.c:
-			elemsContainer.Lock()
-			for _, elem := range elemsContainer.elems {
-				device.PutMessageBuffer(elem.buffer)
-				device.PutInboundElement(elem)
-			}
-			device.PutInboundElementsContainer(elemsContainer)
-		default:
-			return
-		}
-	}
-}
-
-type autodrainingOutboundQueue struct {
-	c chan *QueueOutboundElementsContainer
-}
-
-// newAutodrainingOutboundQueue returns a channel that will be drained when it gets GC'd.
-// It is useful in cases in which is it hard to manage the lifetime of the channel.
-// The returned channel must not be closed. Senders should signal shutdown using
-// some other means, such as sending a sentinel nil values.
-// All sends to the channel must be best-effort, because there may be no receivers.
-func newAutodrainingOutboundQueue(device *Device) *autodrainingOutboundQueue {
-	q := &autodrainingOutboundQueue{
-		c: make(chan *QueueOutboundElementsContainer, QueueOutboundSize),
-	}
-	runtime.SetFinalizer(q, device.flushOutboundQueue)
-	return q
-}
-
-func (device *Device) flushOutboundQueue(q *autodrainingOutboundQueue) {
-	for {
-		select {
-		case elemsContainer := <-q.c:
-			elemsContainer.Lock()
-			for _, elem := range elemsContainer.elems {
-				device.PutMessageBuffer(elem.buffer)
-				device.PutOutboundElement(elem)
-			}
-			device.PutOutboundElementsContainer(elemsContainer)
-		default:
-			return
-		}
-	}
-}
diff --git a/device/device.go b/device/device.go
index 6854ed8..99854e9 100644
--- a/device/device.go
+++ b/device/device.go
@@ -17,6 +17,25 @@ import (
 	"golang.zx2c4.com/wireguard/tun"
 )
 
+// A handshakeQueue buffers incoming handshake packets for the handshake workers
+// and closes its channel once all producers have exited.
+type handshakeQueue struct {
+	c  chan QueueHandshakeElement
+	wg sync.WaitGroup
+}
+
+func newHandshakeQueue() *handshakeQueue {
+	q := &handshakeQueue{
+		c: make(chan QueueHandshakeElement, QueueHandshakeSize),
+	}
+	q.wg.Add(1)
+	go func() {
+		q.wg.Wait()
+		close(q.c)
+	}()
+	return q
+}
+
 type Device struct {
 	state struct {
 		// state holds the device's state. It is accessed atomically.
@@ -68,18 +87,12 @@ type Device struct {
 	cookieChecker CookieChecker
 
 	pool struct {
-		inboundElementsContainer  *WaitPool
 		outboundElementsContainer *WaitPool
 		messageBuffers            *WaitPool
-		inboundElements           *WaitPool
 		outboundElements          *WaitPool
 	}
 
-	queue struct {
-		encryption *outboundQueue
-		decryption *inboundQueue
-		handshake  *handshakeQueue
-	}
+	handshake *handshakeQueue
 
 	tun struct {
 		device tun.Device
@@ -217,7 +230,7 @@ func (device *Device) Down() error {
 func (device *Device) IsUnderLoad() bool {
 	// check if currently under load
 	now := time.Now()
-	underLoad := len(device.queue.handshake.c) >= QueueHandshakeSize/8
+	underLoad := len(device.handshake.c) >= QueueHandshakeSize/8
 	if underLoad {
 		device.rate.underLoadUntil.Store(now.Add(UnderLoadAfterTime).UnixNano())
 		return true
@@ -300,25 +313,19 @@ func NewDevice(tunDevice tun.Device, bind conn.Bind, logger *Logger) *Device {
 
 	device.PopulatePools()
 
-	// create queues
+	// create handshake queue
 
-	device.queue.handshake = newHandshakeQueue()
-	device.queue.encryption = newOutboundQueue()
-	device.queue.decryption = newInboundQueue()
+	device.handshake = newHandshakeQueue()
 
 	// start workers
 
 	cpus := runtime.NumCPU()
 	device.state.stopping.Wait()
-	device.queue.encryption.wg.Add(cpus) // One for each RoutineHandshake
 	for i := 0; i < cpus; i++ {
-		go device.RoutineEncryption(i + 1)
-		go device.RoutineDecryption(i + 1)
 		go device.RoutineHandshake(i + 1)
 	}
 
-	device.state.stopping.Add(1)      // RoutineReadFromTUN
-	device.queue.encryption.wg.Add(1) // RoutineReadFromTUN
+	device.state.stopping.Add(1) // RoutineReadFromTUN
 	go device.RoutineReadFromTUN()
 	go device.RoutineTUNEventReader()
 
@@ -381,16 +388,10 @@ func (device *Device) Close() {
 	device.tun.device.Close()
 	device.downLocked()
 
-	// Remove peers before closing queues,
-	// because peers assume that queues are active.
+	// Remove peers before closing handshake queue,
+	// because peers assume that the queue is active.
 	device.RemoveAllPeers()
-
-	// We kept a reference to the encryption and decryption queues,
-	// in case we started any new peers that might write to them.
-	// No new peers are coming; we are done with these queues.
-	device.queue.encryption.wg.Done()
-	device.queue.decryption.wg.Done()
-	device.queue.handshake.wg.Done()
+	device.handshake.wg.Done()
 	device.state.stopping.Wait()
 
 	device.rate.limiter.Close()
@@ -517,8 +518,7 @@ func (device *Device) BindUpdate() error {
 
 	// start receiving routines
 	device.net.stopping.Add(len(recvFns))
-	device.queue.decryption.wg.Add(len(recvFns)) // each RoutineReceiveIncoming goroutine writes to device.queue.decryption
-	device.queue.handshake.wg.Add(len(recvFns))  // each RoutineReceiveIncoming goroutine writes to device.queue.handshake
+	device.handshake.wg.Add(len(recvFns)) // each RoutineReceiveIncoming goroutine writes to device.handshake
 	batchSize := netc.bind.BatchSize()
 	for _, fn := range recvFns {
 		go device.RoutineReceiveIncoming(batchSize, fn)
diff --git a/device/peer.go b/device/peer.go
index ebf25f9..47505bb 100644
--- a/device/peer.go
+++ b/device/peer.go
@@ -16,14 +16,15 @@ import (
 )
 
 type Peer struct {
+	rxMu              sync.Mutex
+	txMu              sync.Mutex
 	isRunning         atomic.Bool
 	keypairs          Keypairs
 	handshake         Handshake
 	device            *Device
-	stopping          sync.WaitGroup // routines pending stop
-	txBytes           atomic.Uint64  // bytes send to peer (endpoint)
-	rxBytes           atomic.Uint64  // bytes received from peer
-	lastHandshakeNano atomic.Int64   // nano seconds since epoch
+	txBytes           atomic.Uint64 // bytes send to peer (endpoint)
+	rxBytes           atomic.Uint64 // bytes received from peer
+	lastHandshakeNano atomic.Int64  // nano seconds since epoch
 
 	endpoint struct {
 		sync.Mutex
@@ -47,11 +48,7 @@ type Peer struct {
 		sync.Mutex // protects against concurrent Start/Stop
 	}
 
-	queue struct {
-		staged   chan *QueueOutboundElementsContainer // staged packets before a handshake is available
-		outbound *autodrainingOutboundQueue           // sequential ordering of udp transmission
-		inbound  *autodrainingInboundQueue            // sequential ordering of tun writing
-	}
+	staged chan *QueueOutboundElementsContainer // staged packets before a handshake is available
 
 	cookieGenerator             CookieGenerator
 	trieEntries                 list.List
@@ -80,9 +77,7 @@ func (device *Device) NewPeer(pk NoisePublicKey) (*Peer, error) {
 
 	peer.cookieGenerator.Init(pk)
 	peer.device = device
-	peer.queue.outbound = newAutodrainingOutboundQueue(device)
-	peer.queue.inbound = newAutodrainingInboundQueue(device)
-	peer.queue.staged = make(chan *QueueOutboundElementsContainer, QueueStagedSize)
+	peer.staged = make(chan *QueueOutboundElementsContainer, QueueStagedSize)
 
 	// map public key
 	_, ok := device.peers.keyMap[pk]
@@ -187,27 +182,11 @@ func (peer *Peer) Start() {
 	device := peer.device
 	device.log.Verbosef("%v - Starting", peer)
 
-	// reset routine state
-	peer.stopping.Wait()
-	peer.stopping.Add(2)
-
 	peer.handshake.mutex.Lock()
 	peer.handshake.lastSentHandshake = time.Now().Add(-(RekeyTimeout + time.Second))
 	peer.handshake.mutex.Unlock()
 
-	peer.device.queue.encryption.wg.Add(1) // keep encryption queue open for our writes
-
 	peer.timersStart()
-
-	device.flushInboundQueue(peer.queue.inbound)
-	device.flushOutboundQueue(peer.queue.outbound)
-
-	// Use the device batch size, not the bind batch size, as the device size is
-	// the size of the batch pools.
-	batchSize := peer.device.BatchSize()
-	go peer.RoutineSequentialSender(batchSize)
-	go peer.RoutineSequentialReceiver(batchSize)
-
 	peer.isRunning.Store(true)
 }
 
@@ -267,11 +246,6 @@ func (peer *Peer) Stop() {
 	peer.device.log.Verbosef("%v - Stopping", peer)
 
 	peer.timersStop()
-	// Signal that RoutineSequentialSender and RoutineSequentialReceiver should exit.
-	peer.queue.inbound.c <- nil
-	peer.queue.outbound.c <- nil
-	peer.stopping.Wait()
-	peer.device.queue.encryption.wg.Done() // no more writes to encryption queue from us
 
 	peer.ZeroAndFlushAll()
 }
diff --git a/device/pools.go b/device/pools.go
index 2c18f41..3a35f12 100644
--- a/device/pools.go
+++ b/device/pools.go
@@ -47,10 +47,6 @@ func (p *WaitPool) Put(x any) {
 }
 
 func (device *Device) PopulatePools() {
-	device.pool.inboundElementsContainer = NewWaitPool(PreallocatedBuffersPerPool, func() any {
-		s := make([]*QueueInboundElement, 0, device.BatchSize())
-		return &QueueInboundElementsContainer{elems: s}
-	})
 	device.pool.outboundElementsContainer = NewWaitPool(PreallocatedBuffersPerPool, func() any {
 		s := make([]*QueueOutboundElement, 0, device.BatchSize())
 		return &QueueOutboundElementsContainer{elems: s}
@@ -58,31 +54,13 @@ func (device *Device) PopulatePools() {
 	device.pool.messageBuffers = NewWaitPool(PreallocatedBuffersPerPool, func() any {
 		return new([MaxMessageSize]byte)
 	})
-	device.pool.inboundElements = NewWaitPool(PreallocatedBuffersPerPool, func() any {
-		return new(QueueInboundElement)
-	})
 	device.pool.outboundElements = NewWaitPool(PreallocatedBuffersPerPool, func() any {
 		return new(QueueOutboundElement)
 	})
 }
 
-func (device *Device) GetInboundElementsContainer() *QueueInboundElementsContainer {
-	c := device.pool.inboundElementsContainer.Get().(*QueueInboundElementsContainer)
-	c.Mutex = sync.Mutex{}
-	return c
-}
-
-func (device *Device) PutInboundElementsContainer(c *QueueInboundElementsContainer) {
-	for i := range c.elems {
-		c.elems[i] = nil
-	}
-	c.elems = c.elems[:0]
-	device.pool.inboundElementsContainer.Put(c)
-}
-
 func (device *Device) GetOutboundElementsContainer() *QueueOutboundElementsContainer {
 	c := device.pool.outboundElementsContainer.Get().(*QueueOutboundElementsContainer)
-	c.Mutex = sync.Mutex{}
 	return c
 }
 
@@ -102,15 +80,6 @@ func (device *Device) PutMessageBuffer(msg *[MaxMessageSize]byte) {
 	device.pool.messageBuffers.Put(msg)
 }
 
-func (device *Device) GetInboundElement() *QueueInboundElement {
-	return device.pool.inboundElements.Get().(*QueueInboundElement)
-}
-
-func (device *Device) PutInboundElement(elem *QueueInboundElement) {
-	elem.clearPointers()
-	device.pool.inboundElements.Put(elem)
-}
-
 func (device *Device) GetOutboundElement() *QueueOutboundElement {
 	return device.pool.outboundElements.Get().(*QueueOutboundElement)
 }
diff --git a/device/queueconstants_android.go b/device/queueconstants_android.go
index 236dea1..41d1ba3 100644
--- a/device/queueconstants_android.go
+++ b/device/queueconstants_android.go
@@ -11,8 +11,6 @@ import "golang.zx2c4.com/wireguard/conn"
 
 const (
 	QueueStagedSize            = conn.IdealBatchSize
-	QueueOutboundSize          = 1024
-	QueueInboundSize           = 1024
 	QueueHandshakeSize         = 1024
 	MaxSegmentSize             = (1 << 16) - 1 // largest possible UDP datagram
 	PreallocatedBuffersPerPool = 4096
diff --git a/device/queueconstants_default.go b/device/queueconstants_default.go
index b061185..ff38ede 100644
--- a/device/queueconstants_default.go
+++ b/device/queueconstants_default.go
@@ -11,8 +11,6 @@ import "golang.zx2c4.com/wireguard/conn"
 
 const (
 	QueueStagedSize            = conn.IdealBatchSize
-	QueueOutboundSize          = 1024
-	QueueInboundSize           = 1024
 	QueueHandshakeSize         = 1024
 	MaxSegmentSize             = (1 << 16) - 1 // largest possible UDP datagram
 	PreallocatedBuffersPerPool = 0             // Disable and allow for infinite memory growth
diff --git a/device/queueconstants_ios.go b/device/queueconstants_ios.go
index 632e29d..6690432 100644
--- a/device/queueconstants_ios.go
+++ b/device/queueconstants_ios.go
@@ -12,8 +12,6 @@ package device
 // them further.
 var (
 	QueueStagedSize                   = 128
-	QueueOutboundSize                 = 1024
-	QueueInboundSize                  = 1024
 	QueueHandshakeSize                = 1024
 	PreallocatedBuffersPerPool uint32 = 1024
 )
diff --git a/device/queueconstants_windows.go b/device/queueconstants_windows.go
index 9a296d6..2869bd6 100644
--- a/device/queueconstants_windows.go
+++ b/device/queueconstants_windows.go
@@ -7,8 +7,6 @@ package device
 
 const (
 	QueueStagedSize            = 128
-	QueueOutboundSize          = 1024
-	QueueInboundSize           = 1024
 	QueueHandshakeSize         = 1024
 	MaxSegmentSize             = 2048 - 32 // largest possible UDP datagram
 	PreallocatedBuffersPerPool = 0         // Disable and allow for infinite memory growth
diff --git a/device/receive.go b/device/receive.go
index 6f9d90a..1b00d82 100644
--- a/device/receive.go
+++ b/device/receive.go
@@ -9,7 +9,6 @@ import (
 	"encoding/binary"
 	"errors"
 	"net"
-	"sync"
 	"time"
 
 	"golang.org/x/crypto/chacha20poly1305"
@@ -25,33 +24,9 @@ type QueueHandshakeElement struct {
 	buffer   *[MaxMessageSize]byte
 }
 
-type QueueInboundElement struct {
-	buffer   *[MaxMessageSize]byte
-	packet   []byte
-	counter  uint64
-	keypair  *Keypair
-	endpoint conn.Endpoint
-}
-
-type QueueInboundElementsContainer struct {
-	sync.Mutex
-	elems []*QueueInboundElement
-}
-
-// clearPointers clears elem fields that contain pointers.
-// This makes the garbage collector's life easier and
-// avoids accidentally keeping other objects around unnecessarily.
-// It also reduces the possible collateral damage from use-after-free bugs.
-func (elem *QueueInboundElement) clearPointers() {
-	elem.buffer = nil
-	elem.packet = nil
-	elem.keypair = nil
-	elem.endpoint = nil
-}
-
 /* Called when a new authenticated message has been received
  *
- * NOTE: Not thread safe, but called by sequential receiver!
+ * NOTE: Not thread safe, caller must hold peer.rxMu.
  */
 func (peer *Peer) keepKeyFreshReceiving() {
 	if peer.timers.sentLastMinuteHandshake.Load() {
@@ -73,8 +48,7 @@ func (device *Device) RoutineReceiveIncoming(maxBatchSize int, recv conn.Receive
 	recvName := recv.PrettyName()
 	defer func() {
 		device.log.Verbosef("Routine: receive incoming %s - stopped", recvName)
-		device.queue.decryption.wg.Done()
-		device.queue.handshake.wg.Done()
+		device.handshake.wg.Done()
 		device.net.stopping.Done()
 	}()
 
@@ -90,7 +64,7 @@ func (device *Device) RoutineReceiveIncoming(maxBatchSize int, recv conn.Receive
 		count       int
 		endpoints   = make([]conn.Endpoint, maxBatchSize)
 		deathSpiral int
-		elemsByPeer = make(map[*Peer]*QueueInboundElementsContainer, maxBatchSize)
+		tunBufs     = make([][]byte, 0, maxBatchSize)
 	)
 
 	for i := range bufsArrs {
@@ -124,6 +98,7 @@ func (device *Device) RoutineReceiveIncoming(maxBatchSize int, recv conn.Receive
 			return
 		}
 		deathSpiral = 0
+		tunBufs = tunBufs[:0]
 
 		// handle each packet in the batch
 		for i, size := range sizes[:count] {
@@ -165,24 +140,99 @@ func (device *Device) RoutineReceiveIncoming(maxBatchSize int, recv conn.Receive
 					continue
 				}
 
-				// create work element
+				// split message into fields
+
+				counter := packet[MessageTransportOffsetCounter:MessageTransportOffsetContent]
+				content := packet[MessageTransportOffsetContent:]
+
+				// decrypt
+
+				var nonce [chacha20poly1305.NonceSize]byte
+				copy(nonce[0x4:0xc], counter)
+
+				packet, err = keypair.receive.Open(
+					content[:0],
+					nonce[:],
+					content,
+					nil,
+				)
+				if err != nil {
+					continue
+				}
+
+				// Parse and verify packet.
+				counterVal := binary.LittleEndian.Uint64(counter)
+				if !keypair.replayFilter.ValidateCounter(counterVal, RejectAfterMessages) {
+					continue
+				}
 				peer := value.peer
-				elem := device.GetInboundElement()
-				elem.packet = packet
-				elem.buffer = bufsArrs[i]
-				elem.keypair = keypair
-				elem.endpoint = endpoints[i]
-				elem.counter = 0
-
-				elemsForPeer, ok := elemsByPeer[peer]
-				if !ok {
-					elemsForPeer = device.GetInboundElementsContainer()
-					elemsForPeer.Lock()
-					elemsByPeer[peer] = elemsForPeer
+				peer.rxMu.Lock()
+				if peer.isRunning.Load() {
+					if peer.ReceivedWithKeypair(keypair) {
+						peer.SetEndpointFromPacket(endpoints[i])
+						peer.timersHandshakeComplete()
+						peer.SendStagedPackets()
+					}
+
+					peer.rxBytes.Add(uint64(len(packet) + MinMessageSize))
+
+					if len(packet) == 0 {
+						peer.rxMu.Unlock()
+						device.log.Verbosef("%v - Receiving keepalive packet", peer)
+						continue
+					}
+
+					var allowed bool
+					switch packet[0] >> 4 {
+					case 4:
+						if len(packet) < ipv4.HeaderLen {
+							break
+						}
+						field := packet[IPv4offsetTotalLength : IPv4offsetTotalLength+2]
+						length := binary.BigEndian.Uint16(field)
+						if int(length) > len(packet) || int(length) < ipv4.HeaderLen {
+							break
+						}
+						packet = packet[:length]
+						src := packet[IPv4offsetSrc : IPv4offsetSrc+net.IPv4len]
+						if device.allowedips.Lookup(src) != peer {
+							device.log.Verbosef("IPv4 packet with disallowed source address from %v", peer)
+							break
+						}
+						allowed = true
+
+					case 6:
+						if len(packet) < ipv6.HeaderLen {
+							break
+						}
+						field := packet[IPv6offsetPayloadLength : IPv6offsetPayloadLength+2]
+						length := binary.BigEndian.Uint16(field)
+						length += ipv6.HeaderLen
+						if int(length) > len(packet) {
+							break
+						}
+						packet = packet[:length]
+						src := packet[IPv6offsetSrc : IPv6offsetSrc+net.IPv6len]
+						if device.allowedips.Lookup(src) != peer {
+							device.log.Verbosef("IPv6 packet with disallowed source address from %v", peer)
+							break
+						}
+						allowed = true
+
+					default:
+						device.log.Verbosef("Packet with invalid IP version from %v", peer)
+					}
+
+					if allowed {
+						peer.SetEndpointFromPacket(endpoints[i])
+						peer.keepKeyFreshReceiving()
+						peer.timersAnyAuthenticatedPacketTraversal()
+						peer.timersAnyAuthenticatedPacketReceived()
+						peer.timersDataReceived()
+						tunBufs = append(tunBufs, bufsArrs[i][:MessageTransportOffsetContent+len(packet)])
+					}
 				}
-				elemsForPeer.elems = append(elemsForPeer.elems, elem)
-				bufsArrs[i] = device.GetMessageBuffer()
-				bufs[i] = bufsArrs[i][:]
+				peer.rxMu.Unlock()
 				continue
 
 			// otherwise it is a fixed size & handshake related packet
@@ -208,7 +258,7 @@ func (device *Device) RoutineReceiveIncoming(maxBatchSize int, recv conn.Receive
 			}
 
 			select {
-			case device.queue.handshake.c <- QueueHandshakeElement{
+			case device.handshake.c <- QueueHandshakeElement{
 				msgType:  msgType,
 				buffer:   bufsArrs[i],
 				packet:   packet,
@@ -219,50 +269,12 @@ func (device *Device) RoutineReceiveIncoming(maxBatchSize int, recv conn.Receive
 			default:
 			}
 		}
-		for peer, elemsContainer := range elemsByPeer {
-			if peer.isRunning.Load() {
-				peer.queue.inbound.c <- elemsContainer
-				device.queue.decryption.c <- elemsContainer
-			} else {
-				for _, elem := range elemsContainer.elems {
-					device.PutMessageBuffer(elem.buffer)
-					device.PutInboundElement(elem)
-				}
-				device.PutInboundElementsContainer(elemsContainer)
-			}
-			delete(elemsByPeer, peer)
-		}
-	}
-}
-
-func (device *Device) RoutineDecryption(id int) {
-	var nonce [chacha20poly1305.NonceSize]byte
-
-	defer device.log.Verbosef("Routine: decryption worker %d - stopped", id)
-	device.log.Verbosef("Routine: decryption worker %d - started", id)
-
-	for elemsContainer := range device.queue.decryption.c {
-		for _, elem := range elemsContainer.elems {
-			// split message into fields
-			counter := elem.packet[MessageTransportOffsetCounter:MessageTransportOffsetContent]
-			content := elem.packet[MessageTransportOffsetContent:]
-
-			// decrypt and release to consumer
-			var err error
-			elem.counter = binary.LittleEndian.Uint64(counter)
-			// copy counter to nonce
-			binary.LittleEndian.PutUint64(nonce[0x4:0xc], elem.counter)
-			elem.packet, err = elem.keypair.receive.Open(
-				content[:0],
-				nonce[:],
-				content,
-				nil,
-			)
-			if err != nil {
-				elem.packet = nil
+		if len(tunBufs) > 0 {
+			_, err := device.tun.device.Write(tunBufs, MessageTransportOffsetContent)
+			if err != nil && !device.isClosed() {
+				device.log.Verbosef("Failed to write packets to TUN device: %v", err)
 			}
 		}
-		elemsContainer.Unlock()
 	}
 }
 
@@ -271,11 +283,10 @@ func (device *Device) RoutineDecryption(id int) {
 func (device *Device) RoutineHandshake(id int) {
 	defer func() {
 		device.log.Verbosef("Routine: handshake worker %d - stopped", id)
-		device.queue.encryption.wg.Done()
 	}()
 	device.log.Verbosef("Routine: handshake worker %d - started", id)
 
-	for elem := range device.queue.handshake.c {
+	for elem := range device.handshake.c {
 
 		// handle cookie fields and ratelimiting
 
@@ -425,112 +436,3 @@ func (device *Device) RoutineHandshake(id int) {
 		device.PutMessageBuffer(elem.buffer)
 	}
 }
-
-func (peer *Peer) RoutineSequentialReceiver(maxBatchSize int) {
-	device := peer.device
-	defer func() {
-		device.log.Verbosef("%v - Routine: sequential receiver - stopped", peer)
-		peer.stopping.Done()
-	}()
-	device.log.Verbosef("%v - Routine: sequential receiver - started", peer)
-
-	bufs := make([][]byte, 0, maxBatchSize)
-
-	for elemsContainer := range peer.queue.inbound.c {
-		if elemsContainer == nil {
-			return
-		}
-		elemsContainer.Lock()
-		validTailPacket := -1
-		dataPacketReceived := false
-		rxBytesLen := uint64(0)
-		for i, elem := range elemsContainer.elems {
-			if elem.packet == nil {
-				// decryption failed
-				continue
-			}
-
-			if !elem.keypair.replayFilter.ValidateCounter(elem.counter, RejectAfterMessages) {
-				continue
-			}
-
-			validTailPacket = i
-			if peer.ReceivedWithKeypair(elem.keypair) {
-				peer.SetEndpointFromPacket(elem.endpoint)
-				peer.timersHandshakeComplete()
-				peer.SendStagedPackets()
-			}
-			rxBytesLen += uint64(len(elem.packet) + MinMessageSize)
-
-			if len(elem.packet) == 0 {
-				device.log.Verbosef("%v - Receiving keepalive packet", peer)
-				continue
-			}
-			dataPacketReceived = true
-
-			switch elem.packet[0] >> 4 {
-			case 4:
-				if len(elem.packet) < ipv4.HeaderLen {
-					continue
-				}
-				field := elem.packet[IPv4offsetTotalLength : IPv4offsetTotalLength+2]
-				length := binary.BigEndian.Uint16(field)
-				if int(length) > len(elem.packet) || int(length) < ipv4.HeaderLen {
-					continue
-				}
-				elem.packet = elem.packet[:length]
-				src := elem.packet[IPv4offsetSrc : IPv4offsetSrc+net.IPv4len]
-				if device.allowedips.Lookup(src) != peer {
-					device.log.Verbosef("IPv4 packet with disallowed source address from %v", peer)
-					continue
-				}
-
-			case 6:
-				if len(elem.packet) < ipv6.HeaderLen {
-					continue
-				}
-				field := elem.packet[IPv6offsetPayloadLength : IPv6offsetPayloadLength+2]
-				length := uint32(binary.BigEndian.Uint16(field))
-				length += ipv6.HeaderLen
-				if int(length) > len(elem.packet) {
-					continue
-				}
-				elem.packet = elem.packet[:length]
-				src := elem.packet[IPv6offsetSrc : IPv6offsetSrc+net.IPv6len]
-				if device.allowedips.Lookup(src) != peer {
-					device.log.Verbosef("IPv6 packet with disallowed source address from %v", peer)
-					continue
-				}
-
-			default:
-				device.log.Verbosef("Packet with invalid IP version from %v", peer)
-				continue
-			}
-
-			bufs = append(bufs, elem.buffer[:MessageTransportOffsetContent+len(elem.packet)])
-		}
-
-		peer.rxBytes.Add(rxBytesLen)
-		if validTailPacket >= 0 {
-			peer.SetEndpointFromPacket(elemsContainer.elems[validTailPacket].endpoint)
-			peer.keepKeyFreshReceiving()
-			peer.timersAnyAuthenticatedPacketTraversal()
-			peer.timersAnyAuthenticatedPacketReceived()
-		}
-		if dataPacketReceived {
-			peer.timersDataReceived()
-		}
-		if len(bufs) > 0 {
-			_, err := device.tun.device.Write(bufs, MessageTransportOffsetContent)
-			if err != nil && !device.isClosed() {
-				device.log.Errorf("Failed to write packets to TUN device: %v", err)
-			}
-		}
-		for _, elem := range elemsContainer.elems {
-			device.PutMessageBuffer(elem.buffer)
-			device.PutInboundElement(elem)
-		}
-		bufs = bufs[:0]
-		device.PutInboundElementsContainer(elemsContainer)
-	}
-}
diff --git a/device/send.go b/device/send.go
index ff8f7da..76723f8 100644
--- a/device/send.go
+++ b/device/send.go
@@ -10,7 +10,6 @@ import (
 	"errors"
 	"net"
 	"os"
-	"sync"
 	"time"
 
 	"golang.org/x/crypto/chacha20poly1305"
@@ -20,40 +19,14 @@ import (
 	"golang.zx2c4.com/wireguard/tun"
 )
 
-/* Outbound flow
- *
- * 1. TUN queue
- * 2. Routing (sequential)
- * 3. Nonce assignment (sequential)
- * 4. Encryption (parallel)
- * 5. Transmission (sequential)
- *
- * The functions in this file occur (roughly) in the order in
- * which the packets are processed.
- *
- * Locking, Producers and Consumers
- *
- * The order of packets (per peer) must be maintained,
- * but encryption of packets happen out-of-order:
- *
- * The sequential consumers will attempt to take the lock,
- * workers release lock when they have completed work (encryption) on the packet.
- *
- * If the element is inserted into the "encryption queue",
- * the content is preceded by enough "junk" to contain the transport header
- * (to allow the construction of transport messages in-place)
- */
-
 type QueueOutboundElement struct {
-	buffer  *[MaxMessageSize]byte // slice holding the packet data
-	packet  []byte                // slice of "buffer" (always!)
-	nonce   uint64                // nonce for encryption
-	keypair *Keypair              // keypair for encryption
-	peer    *Peer                 // related peer
+	buffer *[MaxMessageSize]byte // slice holding the packet data
+	packet []byte                // slice of "buffer" (always!)
+	nonce  uint64                // nonce for encryption
+	peer   *Peer                 // related peer
 }
 
 type QueueOutboundElementsContainer struct {
-	sync.Mutex
 	elems []*QueueOutboundElement
 }
 
@@ -61,7 +34,7 @@ func (device *Device) NewOutboundElement() *QueueOutboundElement {
 	elem := device.GetOutboundElement()
 	elem.buffer = device.GetMessageBuffer()
 	elem.nonce = 0
-	// keypair and peer were cleared (if necessary) by clearPointers.
+	// peer was cleared (if necessary) by clearPointers.
 	return elem
 }
 
@@ -72,19 +45,18 @@ func (device *Device) NewOutboundElement() *QueueOutboundElement {
 func (elem *QueueOutboundElement) clearPointers() {
 	elem.buffer = nil
 	elem.packet = nil
-	elem.keypair = nil
 	elem.peer = nil
 }
 
 /* Queues a keepalive if no packets are queued for peer
  */
 func (peer *Peer) SendKeepalive() {
-	if len(peer.queue.staged) == 0 && peer.isRunning.Load() {
+	if len(peer.staged) == 0 && peer.isRunning.Load() {
 		elem := peer.device.NewOutboundElement()
 		elemsContainer := peer.device.GetOutboundElementsContainer()
 		elemsContainer.elems = append(elemsContainer.elems, elem)
 		select {
-		case peer.queue.staged <- elemsContainer:
+		case peer.staged <- elemsContainer:
 			peer.device.log.Verbosef("%v - Sending keepalive packet", peer)
 		default:
 			peer.device.PutMessageBuffer(elem.buffer)
@@ -207,7 +179,6 @@ func (device *Device) RoutineReadFromTUN() {
 	defer func() {
 		device.log.Verbosef("Routine: TUN reader - stopped")
 		device.state.stopping.Done()
-		device.queue.encryption.wg.Done()
 	}()
 
 	device.log.Verbosef("Routine: TUN reader - started")
@@ -215,24 +186,24 @@ func (device *Device) RoutineReadFromTUN() {
 	var (
 		batchSize   = device.BatchSize()
 		readErr     error
-		elems       = make([]*QueueOutboundElement, batchSize)
+		bufsArrs    = make([]*[MaxMessageSize]byte, batchSize)
 		bufs        = make([][]byte, batchSize)
+		bufsByPeer  = make(map[*Peer][][]byte, batchSize)
 		elemsByPeer = make(map[*Peer]*QueueOutboundElementsContainer, batchSize)
 		count       = 0
 		sizes       = make([]int, batchSize)
 		offset      = MessageTransportHeaderSize
 	)
 
-	for i := range elems {
-		elems[i] = device.NewOutboundElement()
-		bufs[i] = elems[i].buffer[:]
+	for i := range bufsArrs {
+		bufsArrs[i] = device.GetMessageBuffer()
+		bufs[i] = bufsArrs[i][:]
 	}
 
 	defer func() {
-		for _, elem := range elems {
-			if elem != nil {
-				device.PutMessageBuffer(elem.buffer)
-				device.PutOutboundElement(elem)
+		for i := range bufsArrs {
+			if bufsArrs[i] != nil {
+				device.PutMessageBuffer(bufsArrs[i])
 			}
 		}
 	}()
@@ -245,43 +216,81 @@ func (device *Device) RoutineReadFromTUN() {
 				continue
 			}
 
-			elem := elems[i]
-			elem.packet = bufs[i][offset : offset+sizes[i]]
+			packet := bufsArrs[i][offset : offset+sizes[i]]
 
 			// lookup peer
 			var peer *Peer
-			switch elem.packet[0] >> 4 {
+			switch packet[0] >> 4 {
 			case 4:
-				if len(elem.packet) < ipv4.HeaderLen {
+				if len(packet) < ipv4.HeaderLen {
 					continue
 				}
-				dst := elem.packet[IPv4offsetDst : IPv4offsetDst+net.IPv4len]
+				dst := packet[IPv4offsetDst : IPv4offsetDst+net.IPv4len]
 				peer = device.allowedips.Lookup(dst)
 
 			case 6:
-				if len(elem.packet) < ipv6.HeaderLen {
+				if len(packet) < ipv6.HeaderLen {
 					continue
 				}
-				dst := elem.packet[IPv6offsetDst : IPv6offsetDst+net.IPv6len]
+				dst := packet[IPv6offsetDst : IPv6offsetDst+net.IPv6len]
 				peer = device.allowedips.Lookup(dst)
 
 			default:
 				device.log.Verbosef("Received packet with unknown IP version")
 			}
 
-			if peer == nil {
+			if peer == nil || !peer.isRunning.Load() {
 				continue
 			}
+
+			// Fast path: peer has a valid keypair and no staged packets waiting
+			_, hasSlow := elemsByPeer[peer]
+			keypair := peer.keypairs.Current()
+			if !hasSlow && len(peer.staged) == 0 && keypair != nil && time.Since(keypair.created) < RejectAfterTime {
+				nonceVal := keypair.sendNonce.Add(1) - 1
+				if nonceVal < RejectAfterMessages {
+					header := bufsArrs[i][:MessageTransportHeaderSize]
+					binary.LittleEndian.PutUint32(header[0:4], MessageTransportType)
+					binary.LittleEndian.PutUint32(header[4:8], keypair.remoteIndex)
+					binary.LittleEndian.PutUint64(header[8:16], nonceVal)
+
+					var paddingZeros [PaddingMultiple]byte
+					paddingSize := calculatePaddingSize(len(packet), int(device.tun.mtu.Load()))
+					if len(packet)+paddingSize+chacha20poly1305.Overhead > MaxMessageSize-offset {
+						continue
+					}
+					packet = append(packet, paddingZeros[:paddingSize]...)
+
+					var nonce [chacha20poly1305.NonceSize]byte
+					binary.LittleEndian.PutUint64(nonce[4:], nonceVal)
+					encrypted := keypair.send.Seal(header, nonce[:], packet, nil)
+
+					bufsByPeer[peer] = append(bufsByPeer[peer], encrypted)
+					continue
+				}
+				keypair.sendNonce.Store(RejectAfterMessages)
+			}
+
+			// Slow path: no valid keypair yet -> stage packet and trigger handshake
+			elem := device.NewOutboundElement()
+			copy(elem.buffer[offset:offset+sizes[i]], packet)
+			elem.packet = elem.buffer[offset : offset+sizes[i]]
+
 			elemsForPeer, ok := elemsByPeer[peer]
 			if !ok {
 				elemsForPeer = device.GetOutboundElementsContainer()
 				elemsByPeer[peer] = elemsForPeer
 			}
 			elemsForPeer.elems = append(elemsForPeer.elems, elem)
-			elems[i] = device.NewOutboundElement()
-			bufs[i] = elems[i].buffer[:]
 		}
 
+		// Flush fast-path encrypted batches directly (zero pool allocations)
+		for peer, peerBufs := range bufsByPeer {
+			peer.sendEncryptedBuffers(peerBufs, true)
+		}
+		clear(bufsByPeer)
+
+		// Flush slow-path staged batches
 		for peer, elemsForPeer := range elemsByPeer {
 			if peer.isRunning.Load() {
 				peer.StagePackets(elemsForPeer)
@@ -318,12 +327,12 @@ func (device *Device) RoutineReadFromTUN() {
 func (peer *Peer) StagePackets(elems *QueueOutboundElementsContainer) {
 	for {
 		select {
-		case peer.queue.staged <- elems:
+		case peer.staged <- elems:
 			return
 		default:
 		}
 		select {
-		case tooOld := <-peer.queue.staged:
+		case tooOld := <-peer.staged:
 			for _, elem := range tooOld.elems {
 				peer.device.PutMessageBuffer(elem.buffer)
 				peer.device.PutOutboundElement(elem)
@@ -336,7 +345,7 @@ func (peer *Peer) StagePackets(elems *QueueOutboundElementsContainer) {
 
 func (peer *Peer) SendStagedPackets() {
 top:
-	if len(peer.queue.staged) == 0 || !peer.device.isUp() {
+	if len(peer.staged) == 0 || !peer.device.isUp() {
 		return
 	}
 
@@ -349,7 +358,7 @@ top:
 	for {
 		var elemsContainerOOO *QueueOutboundElementsContainer
 		select {
-		case elemsContainer := <-peer.queue.staged:
+		case elemsContainer := <-peer.staged:
 			i := 0
 			for _, elem := range elemsContainer.elems {
 				elem.peer = peer
@@ -361,14 +370,42 @@ top:
 					}
 					elemsContainerOOO.elems = append(elemsContainerOOO.elems, elem)
 					continue
-				} else {
-					elemsContainer.elems[i] = elem
-					i++
 				}
 
-				elem.keypair = keypair
+				paddingSize := calculatePaddingSize(len(elem.packet), int(peer.device.tun.mtu.Load()))
+				if len(elem.packet)+paddingSize+chacha20poly1305.Overhead > MaxMessageSize-MessageTransportHeaderSize {
+					peer.device.PutMessageBuffer(elem.buffer)
+					peer.device.PutOutboundElement(elem)
+					continue
+				}
+
+				elemsContainer.elems[i] = elem
+				i++
+
+				header := elem.buffer[:MessageTransportHeaderSize]
+
+				fieldType := header[0:4]
+				fieldReceiver := header[4:8]
+				fieldNonce := header[8:16]
+
+				binary.LittleEndian.PutUint32(fieldType, MessageTransportType)
+				binary.LittleEndian.PutUint32(fieldReceiver, keypair.remoteIndex)
+				binary.LittleEndian.PutUint64(fieldNonce, elem.nonce)
+
+				// pad content to multiple of 16
+				var paddingZeros [PaddingMultiple]byte
+				elem.packet = append(elem.packet, paddingZeros[:paddingSize]...)
+
+				// encrypt content
+				var nonce [chacha20poly1305.NonceSize]byte
+				binary.LittleEndian.PutUint64(nonce[4:], elem.nonce)
+				elem.packet = keypair.send.Seal(
+					header,
+					nonce[:],
+					elem.packet,
+					nil,
+				)
 			}
-			elemsContainer.Lock()
 			elemsContainer.elems = elemsContainer.elems[:i]
 
 			if elemsContainerOOO != nil {
@@ -380,17 +417,23 @@ top:
 				goto top
 			}
 
-			// add to parallel and sequential queue
+			// send buffers
 			if peer.isRunning.Load() {
-				peer.queue.outbound.c <- elemsContainer
-				peer.device.queue.encryption.c <- elemsContainer
-			} else {
+				bufs := make([][]byte, 0, len(elemsContainer.elems))
+				dataSent := false
 				for _, elem := range elemsContainer.elems {
-					peer.device.PutMessageBuffer(elem.buffer)
-					peer.device.PutOutboundElement(elem)
+					if len(elem.packet) != MessageKeepaliveSize {
+						dataSent = true
+					}
+					bufs = append(bufs, elem.packet)
 				}
-				peer.device.PutOutboundElementsContainer(elemsContainer)
+				peer.sendEncryptedBuffers(bufs, dataSent)
 			}
+			for _, elem := range elemsContainer.elems {
+				peer.device.PutMessageBuffer(elem.buffer)
+				peer.device.PutOutboundElement(elem)
+			}
+			peer.device.PutOutboundElementsContainer(elemsContainer)
 
 			if elemsContainerOOO != nil {
 				goto top
@@ -404,7 +447,7 @@ top:
 func (peer *Peer) FlushStagedPackets() {
 	for {
 		select {
-		case elemsContainer := <-peer.queue.staged:
+		case elemsContainer := <-peer.staged:
 			for _, elem := range elemsContainer.elems {
 				peer.device.PutMessageBuffer(elem.buffer)
 				peer.device.PutOutboundElement(elem)
@@ -431,112 +474,37 @@ func calculatePaddingSize(packetSize, mtu int) int {
 	return paddedSize - lastUnit
 }
 
-/* Encrypts the elements in the queue
- * and marks them for sequential consumption (by releasing the mutex)
- *
- * Obs. One instance per core
- */
-func (device *Device) RoutineEncryption(id int) {
-	var paddingZeros [PaddingMultiple]byte
-	var nonce [chacha20poly1305.NonceSize]byte
-
-	defer device.log.Verbosef("Routine: encryption worker %d - stopped", id)
-	device.log.Verbosef("Routine: encryption worker %d - started", id)
-
-	for elemsContainer := range device.queue.encryption.c {
-		for _, elem := range elemsContainer.elems {
-			// populate header fields
-			header := elem.buffer[:MessageTransportHeaderSize]
-
-			fieldType := header[0:4]
-			fieldReceiver := header[4:8]
-			fieldNonce := header[8:16]
-
-			binary.LittleEndian.PutUint32(fieldType, MessageTransportType)
-			binary.LittleEndian.PutUint32(fieldReceiver, elem.keypair.remoteIndex)
-			binary.LittleEndian.PutUint64(fieldNonce, elem.nonce)
-
-			// pad content to multiple of 16
-			paddingSize := calculatePaddingSize(len(elem.packet), int(device.tun.mtu.Load()))
-			elem.packet = append(elem.packet, paddingZeros[:paddingSize]...)
-
-			// encrypt content and release to consumer
-
-			binary.LittleEndian.PutUint64(nonce[4:], elem.nonce)
-			elem.packet = elem.keypair.send.Seal(
-				header,
-				nonce[:],
-				elem.packet,
-				nil,
-			)
-		}
-		elemsContainer.Unlock()
+func (peer *Peer) sendEncryptedBuffers(bufs [][]byte, dataSent bool) {
+	if len(bufs) == 0 || !peer.isRunning.Load() {
+		return
 	}
-}
 
-func (peer *Peer) RoutineSequentialSender(maxBatchSize int) {
 	device := peer.device
-	defer func() {
-		defer device.log.Verbosef("%v - Routine: sequential sender - stopped", peer)
-		peer.stopping.Done()
-	}()
-	device.log.Verbosef("%v - Routine: sequential sender - started", peer)
+	peer.txMu.Lock()
+	defer peer.txMu.Unlock()
 
-	bufs := make([][]byte, 0, maxBatchSize)
-
-	for elemsContainer := range peer.queue.outbound.c {
-		bufs = bufs[:0]
-		if elemsContainer == nil {
-			return
-		}
-		if !peer.isRunning.Load() {
-			// peer has been stopped; return re-usable elems to the shared pool.
-			// This is an optimization only. It is possible for the peer to be stopped
-			// immediately after this check, in which case, elem will get processed.
-			// The timers and SendBuffers code are resilient to a few stragglers.
-			// TODO: rework peer shutdown order to ensure
-			// that we never accidentally keep timers alive longer than necessary.
-			elemsContainer.Lock()
-			for _, elem := range elemsContainer.elems {
-				device.PutMessageBuffer(elem.buffer)
-				device.PutOutboundElement(elem)
-			}
-			device.PutOutboundElementsContainer(elemsContainer)
-			continue
-		}
-		dataSent := false
-		elemsContainer.Lock()
-		for _, elem := range elemsContainer.elems {
-			if len(elem.packet) != MessageKeepaliveSize {
-				dataSent = true
-			}
-			bufs = append(bufs, elem.packet)
-		}
+	if !peer.isRunning.Load() {
+		return
+	}
 
-		peer.timersAnyAuthenticatedPacketTraversal()
-		peer.timersAnyAuthenticatedPacketSent()
+	peer.timersAnyAuthenticatedPacketTraversal()
+	peer.timersAnyAuthenticatedPacketSent()
 
-		err := peer.SendBuffers(bufs)
-		if dataSent {
-			peer.timersDataSent()
-		}
-		for _, elem := range elemsContainer.elems {
-			device.PutMessageBuffer(elem.buffer)
-			device.PutOutboundElement(elem)
-		}
-		device.PutOutboundElementsContainer(elemsContainer)
-		if err != nil {
-			var errGSO conn.ErrUDPGSODisabled
-			if errors.As(err, &errGSO) {
-				device.log.Verbosef(err.Error())
-				err = errGSO.RetryErr
-			}
-		}
-		if err != nil {
-			device.log.Errorf("%v - Failed to send data packets: %v", peer, err)
-			continue
+	err := peer.SendBuffers(bufs)
+	if dataSent {
+		peer.timersDataSent()
+	}
+	if err != nil {
+		var errGSO conn.ErrUDPGSODisabled
+		if errors.As(err, &errGSO) {
+			device.log.Verbosef(err.Error())
+			err = errGSO.RetryErr
 		}
-
-		peer.keepKeyFreshSending()
 	}
+	if err != nil {
+		device.log.Errorf("%v - Failed to send data packets: %v", peer, err)
+		return
+	}
+
+	peer.keepKeyFreshSending()
 }
-- 
2.49.1

