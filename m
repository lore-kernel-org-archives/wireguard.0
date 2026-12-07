Received: from lists.zx2c4.com (lists.zx2c4.com [165.227.139.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 443F5606A31D
	for <zx2c4-wireguard@archiver.kernel.org>; Mon,  7 Dec 2026 20:55:56 +0000 (UTC)
Received: 
	by lists.zx2c4.com (OpenSMTPD) with ESMTP id e7ce59ef;
	Mon, 7 Dec 2026 20:55:54 +0000 (UTC)
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
 by lists.zx2c4.com (OpenSMTPD) with ESMTPS id 76bf86d2
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
 for <wireguard@lists.zx2c4.com>; Mon, 7 Dec 2026 20:55:52 +0000 (UTC)
Received: by mail-oi2-f9.google.com with SMTP id
 5614622812f47-57ec8937737so1308548b6e.0
 for <wireguard@lists.zx2c4.com>; Mon, 07 Dec 2026 12:55:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796676951; x=1797281751;
 h=content-transfer-encoding:content-type:to:from:subject:message-id
 :in-reply-to:date:mime-version:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Pdsh7xmzVqoapROD7nDlNrFk6r6XhXk3HM5gAdBY0QY=;
 b=zp7vpQPe4ZBDWPV3RU6C14/XfGdTf1IEbgMiMju19fcmC1pRUnj9G6t4ruR4bsF6Pd
 0+v6CfmamVO8yg5OYghSQdNJu4r3YWRBmq/ZisEi6xQD8EJc17CA9zUJQbBrbd27iM5G
 WbrE9FMiq4Eap7dQWcstNKBsgc/TrBPRCp+gv9CIAonBvaE7gcM8FqMvtIOV9XRTbkS+
 4Fdr+rBb48fxDHg84XLJDrOFKO4DR7DSMwaIpprUW1M7TB38k0g0ic6XZRNpyWPB+Qc4
 tFXvdA4Dl1wDY5jhycK80U+/p4AAKEuZJewkWgXqwWfgVKCenjWE4VATFlyTLqT65Ojt
 K+YQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE8csuCPdAlD9Vvw/jdffxL6RHbzLV80raI5oTO4gogQELBPsabHOvJPB0i2/9T7Nzc1oQZ52W7CyE=@lists.zx2c4.com
X-Gm-Message-State: APuU4Z8w7+A+nZc8qN7RqeOzwWwbZTJ/m/bZekGoaenQRXVHaxYXqO/2
 0S+AE2lfRt9VIW1a+mHza7T1IsR8abiz/2kHS608YP9VdKYYFzwy5UlU6VYnAUSlteHJK04VRyh
 vu0zec8NZwEPtRVkFnJgPmEk7Z+En6keERxlff/3Owq2XVUpPRrKev0KODuM=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Received: by 2002:a05:6808:10d0:b0:4f3:36ff:e521 with SMTP id
 5614622812f47-57f20835236mr10254955b6e.58.1796676951143; Mon, 07 Dec 2026
 12:55:51 -0800 (PST)
Date: Mon, 07 Dec 2026 12:55:51 -0800
In-Reply-To: <6aa866b9.a211d2ce.1a5198.029c.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b171d57.9c46674e.1eb20d.0003.GAE@google.com>
Subject: Re: [syzbot] [wireguard?] BUG: workqueue lockup in
 wg_packet_encrypt_worker
From: syzbot <syzbot+ce2a09d03fdc079a46e9@syzkaller.appspotmail.com>
To: Jason@zx2c4.com, andrew+netdev@lunn.ch, andrew@lunn.ch, 
 davem@davemloft.net, edumazet@google.com, edumazet@kernel.org, 
 jason@zx2c4.com, kuba@kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org, pabeni@redhat.com, 
 syzkaller-bugs@googlegroups.com, wireguard@lists.zx2c4.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

syzbot has found a reproducer for the following issue on:

HEAD commit:    9c9253b2eda8 Merge branch 'for-next/core' into for-kernelci
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux=
.git for-kernelci
console output: https://syzkaller.appspot.com/x/log.txt?x=3D12cbd553580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=3D8a2c451d0965145=
f
dashboard link: https://syzkaller.appspot.com/bug?extid=3Dce2a09d03fdc079a4=
6e9
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
userspace arch: arm64
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=3D13808dd958000=
0
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=3D15504265580000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/e592b7e2107f/disk-=
9c9253b2.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/194ce61e5e54/vmlinux-=
9c9253b2.xz
kernel image: https://storage.googleapis.com/syzbot-assets/17c20f101264/Ima=
ge-9c9253b2.gz.xz

IMPORTANT: if you fix the issue, please add the following tag to the commit=
:
Reported-by: syzbot+ce2a09d03fdc079a46e9@syzkaller.appspotmail.com

bridge0: received packet on veth0_to_bridge with own address as source addr=
ess (addr:aa:aa:aa:aa:aa:0c, vlan:0)
BUG: workqueue lockup - pool cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 stuck f=
or 38s!
Showing busy workqueues and worker pools:
workqueue events: flags=3D0x100
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D9 refcnt=3D10
    in-flight: 5032:nsim_fib_event_work for 108s ,10:nsim_fib_event_work fo=
r 104s
    pending: drm_fb_helper_damage_work, 3*nsim_dev_hwstats_traffic_work, rh=
t_deferred_worker, psi_avgs_work, vmstat_shepherd
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D6 refcnt=3D7
    in-flight: 4308:reg_todo for 63s
    pending: 2*nsim_dev_hwstats_traffic_work, 3*psi_avgs_work
workqueue events_unbound: flags=3D0x2
  pwq 8: cpus=3D0-1 flags=3D0x6 nice=3D0 active=3D2 refcnt=3D3
    in-flight: 4927:cfg80211_wiphy_work for 102s cfg80211_wiphy_work
  pwq 8: cpus=3D0-1 flags=3D0x6 nice=3D0 active=3D23 refcnt=3D24
    in-flight: 5120:call_usermodehelper_exec_work for 5s ,5122:nsim_dev_tra=
p_report_work for 4s ,4912:cfg80211_wiphy_work for 103s cfg80211_wiphy_work=
 ,50:cfg80211_wiphy_work for 103s cfg80211_wiphy_work ,42:cfg80211_wiphy_wo=
rk for 97s cfg80211_wiphy_work ,5118:cfg80211_wiphy_work for 98s cfg80211_w=
iphy_work ,1393:cfg80211_wiphy_work for 91s cfg80211_wiphy_work ,5119:cfg80=
211_wiphy_work for 100s cfg80211_wiphy_work ,96:cfg80211_wiphy_work for 106=
s cfg80211_wiphy_work ,15:nsim_dev_trap_report_work for 2s
    pending: nsim_dev_trap_report_work, toggle_allocation_gate, nsim_dev_tr=
ap_report_work, cfg80211_wiphy_work, flush_memcg_stats_dwork, nsim_dev_trap=
_report_work
workqueue events_power_efficient: flags=3D0x82
  pwq 8: cpus=3D0-1 flags=3D0x6 nice=3D0 active=3D10 refcnt=3D11
    pending: 10*neigh_periodic_work
  pwq 8: cpus=3D0-1 flags=3D0x6 nice=3D0 active=3D5 refcnt=3D6
    pending: wg_ratelimiter_gc_entries, gc_worker, do_cache_clean, neigh_pe=
riodic_work, fb_flashcursor
workqueue events_dfl_long: flags=3D0x2
  pwq 8: cpus=3D0-1 flags=3D0x6 nice=3D0 active=3D6 refcnt=3D7
    pending: 6*defense_work_handler
workqueue mm_percpu_wq: flags=3D0x108
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D1 refcnt=3D2
    pending: vmstat_update
workqueue mld: flags=3D0x40108
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D1 refcnt=3D27
    pending: mld_ifc_work
    inactive: 7*mld_ifc_work, mld_dad_work, 3*mld_ifc_work, mld_dad_work, 4=
*mld_ifc_work, mld_dad_work, 4*mld_ifc_work, mld_dad_work, 2*mld_ifc_work, =
mld_dad_work
workqueue ipv6_addrconf: flags=3D0x6000a
  pwq 8: cpus=3D0-1 flags=3D0x6 nice=3D0 active=3D1 refcnt=3D426
    in-flight: 13:addrconf_dad_work for 104s
    inactive: 422*addrconf_dad_work
workqueue bat_events: flags=3D0x6000a
  pwq 8: cpus=3D0-1 flags=3D0x6 nice=3D0 active=3D1 refcnt=3D45 MAYDAY
    in-flight: 2868(RESCUER):batadv_tt_purge for 4s
    pending: mayday_cursor_func
    inactive: batadv_purge_orig, 3*batadv_iv_send_outstanding_bat_ogm_packe=
t, batadv_purge_orig, 2*batadv_iv_send_outstanding_bat_ogm_packet, batadv_d=
at_purge, batadv_bla_periodic_work, batadv_dat_purge, batadv_bla_periodic_w=
ork, batadv_dat_purge, batadv_bla_periodic_work, batadv_dat_purge, batadv_b=
la_periodic_work, batadv_dat_purge, batadv_bla_periodic_work, 2*batadv_iv_s=
end_outstanding_bat_ogm_packet, batadv_mcast_mla_update, 2*batadv_iv_send_o=
utstanding_bat_ogm_packet, 4*batadv_mcast_mla_update, batadv_tt_purge, bata=
dv_purge_orig, batadv_tt_purge, batadv_iv_send_outstanding_bat_ogm_packet, =
batadv_purge_orig, 2*batadv_iv_send_outstanding_bat_ogm_packet, batadv_purg=
e_orig, batadv_tt_purge, 3*batadv_iv_send_outstanding_bat_ogm_packet, batad=
v_tt_purge
workqueue wg-kex-wg0: flags=3D0x124
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D2 refcnt=3D3
    in-flight: 4887:wg_packet_handshake_receive_worker for 14s
    pending: wg_packet_handshake_receive_worker
workqueue wg-crypt-wg0: flags=3D0x128
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D3 refcnt=3D4
    pending: wg_packet_decrypt_worker, wg_packet_tx_worker, wg_packet_encry=
pt_worker
workqueue wg-kex-wg1: flags=3D0x124
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
workqueue wg-crypt-wg1: flags=3D0x128
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D3 refcnt=3D4
    pending: wg_packet_encrypt_worker, wg_packet_decrypt_worker, wg_packet_=
tx_worker
workqueue wg-kex-wg2: flags=3D0x124
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
workqueue wg-kex-wg2: flags=3D0x6
  pwq 8: cpus=3D0-1 flags=3D0x6 nice=3D0 active=3D2 refcnt=3D3
    pending: 2*wg_packet_handshake_send_worker
workqueue wg-crypt-wg2: flags=3D0x128
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D3 refcnt=3D4
    pending: wg_packet_tx_worker, wg_packet_encrypt_worker, wg_packet_decry=
pt_worker
workqueue wg-kex-wg0: flags=3D0x124
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
workqueue wg-crypt-wg0: flags=3D0x128
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D4 refcnt=3D5
    in-flight: 5053:wg_packet_tx_worker for 66s
    pending: wg_packet_decrypt_worker, wg_packet_tx_worker, wg_packet_encry=
pt_worker
workqueue wg-kex-wg1: flags=3D0x124
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
workqueue wg-crypt-wg1: flags=3D0x128
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D4 refcnt=3D5
    in-flight: 5035:wg_packet_encrypt_worker for 38s
    pending: wg_packet_decrypt_worker, wg_packet_tx_worker, wg_packet_encry=
pt_worker
workqueue wg-kex-wg2: flags=3D0x124
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
workqueue wg-crypt-wg2: flags=3D0x128
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D3 refcnt=3D4
    pending: wg_packet_tx_worker, wg_packet_encrypt_worker, wg_packet_decry=
pt_worker
workqueue wg-kex-wg0: flags=3D0x124
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D2 refcnt=3D3
    in-flight: 27:wg_packet_handshake_receive_worker for 10s
    pending: wg_packet_handshake_receive_worker
workqueue wg-crypt-wg0: flags=3D0x128
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D4 refcnt=3D5
    in-flight: 876:wg_packet_encrypt_worker for 62s
    pending: wg_packet_tx_worker, wg_packet_decrypt_worker, wg_packet_encry=
pt_worker
workqueue wg-kex-wg1: flags=3D0x124
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
workqueue wg-crypt-wg1: flags=3D0x128
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D3 refcnt=3D4
    pending: wg_packet_decrypt_worker, wg_packet_tx_worker, wg_packet_encry=
pt_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D1 refcnt=3D3
    in-flight: 4959(RESCUER):wg_packet_decrypt_worker for 0s
    pending: mayday_cursor_func
workqueue wg-kex-wg2: flags=3D0x124
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D2 refcnt=3D3
    in-flight: 4888:wg_packet_handshake_receive_worker for 35s
    pending: wg_packet_handshake_receive_worker
workqueue wg-crypt-wg2: flags=3D0x128
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D3 refcnt=3D4
    pending: wg_packet_decrypt_worker, wg_packet_tx_worker, wg_packet_encry=
pt_worker
workqueue wg-kex-wg0: flags=3D0x124
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D2 refcnt=3D3
    in-flight: 25:wg_packet_handshake_receive_worker for 27s
    pending: wg_packet_handshake_receive_worker
workqueue wg-kex-wg0: flags=3D0x6
  pwq 8: cpus=3D0-1 flags=3D0x6 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_send_worker
workqueue wg-crypt-wg0: flags=3D0x128
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D3 refcnt=3D4
    pending: wg_packet_tx_worker, wg_packet_decrypt_worker, wg_packet_encry=
pt_worker
workqueue wg-kex-wg1: flags=3D0x124
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
workqueue wg-kex-wg1: flags=3D0x6
  pwq 8: cpus=3D0-1 flags=3D0x6 nice=3D0 active=3D2 refcnt=3D3
    in-flight: 140:wg_packet_handshake_send_worker for 10s
    pending: wg_packet_handshake_send_worker
workqueue wg-crypt-wg1: flags=3D0x128
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D3 refcnt=3D4
    pending: wg_packet_decrypt_worker, wg_packet_tx_worker, wg_packet_encry=
pt_worker
workqueue wg-kex-wg2: flags=3D0x124
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D2 refcnt=3D3
    in-flight: 4469:wg_packet_handshake_receive_worker for 45s wg_packet_ha=
ndshake_receive_worker
workqueue wg-crypt-wg2: flags=3D0x128
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D2 refcnt=3D3
    pending: wg_packet_encrypt_worker, wg_packet_tx_worker
workqueue wg-kex-wg0: flags=3D0x124
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
workqueue wg-kex-wg0: flags=3D0x6
  pwq 8: cpus=3D0-1 flags=3D0x6 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_send_worker
workqueue wg-crypt-wg0: flags=3D0x128
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D3 refcnt=3D4
    pending: wg_packet_decrypt_worker, wg_packet_tx_worker, wg_packet_encry=
pt_worker
workqueue wg-kex-wg1: flags=3D0x124
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
workqueue wg-kex-wg1: flags=3D0x6
  pwq 8: cpus=3D0-1 flags=3D0x6 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_send_worker
workqueue wg-crypt-wg1: flags=3D0x128
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D3 refcnt=3D4
    pending: wg_packet_tx_worker, wg_packet_decrypt_worker, wg_packet_encry=
pt_worker
workqueue wg-kex-wg2: flags=3D0x124
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
  pwq 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 active=3D1 refcnt=3D2
    pending: wg_packet_handshake_receive_worker
workqueue wg-crypt-wg2: flags=3D0x128
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D3 refcnt=3D4
    pending: wg_packet_encrypt_worker, wg_packet_tx_worker, wg_packet_decry=
pt_worker
pool 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 hung=3D38s workers=3D11 idle=
: 12 4864 5025 5121 5104 4762
pool 6: cpus=3D1 node=3D0 flags=3D0x2 nice=3D0 hung=3D0s workers=3D7 manage=
r: 5124
pool 8: cpus=3D0-1 flags=3D0x6 nice=3D0 hung=3D2s workers=3D14 manager: 512=
3
Showing backtraces of busy workers in stalled worker pools:
pool 2:
task:kworker/0:2     state:R  running task     stack:0     pid:876   tgid:8=
76   ppid:2      task_flags:0x4208060 flags:0x00000010
Workqueue: wg-crypt-wg0 wg_packet_encrypt_worker
Call trace:
 __switch_to+0x2b4/0x6e4 arch/arm64/kernel/process.c:792 (T)
 context_switch kernel/sched/core.c:5615 [inline]
 __schedule+0x13a0/0x2bd4 kernel/sched/core.c:7437
 preempt_schedule_common+0xd4/0x190 kernel/sched/core.c:7616
 preempt_schedule+0x60/0x78 kernel/sched/core.c:7640
 __local_bh_enable_ip+0x16c/0x234 kernel/softirq.c:480
 __raw_spin_unlock_bh include/linux/spinlock_api_smp.h:237 [inline]
 _raw_spin_unlock_bh+0x3c/0x4c kernel/locking/spinlock.c:245
 spin_unlock_bh include/linux/spinlock.h:407 [inline]
 ptr_ring_consume_bh include/linux/ptr_ring.h:399 [inline]
 wg_packet_encrypt_worker+0x121c/0x12a0 drivers/net/wireguard/send.c:293
 process_one_work kernel/workqueue.c:3497 [inline]
 process_scheduled_works+0x928/0x125c kernel/workqueue.c:3580
 worker_thread+0x798/0xbd0 kernel/workqueue.c:3661
 kthread+0x304/0x3d4 kernel/kthread.c:436
 ret_from_fork+0x10/0x20 arch/arm64/kernel/entry.S:854
pool 2:
task:kworker/0:7     state:R  running task     stack:0     pid:5035  tgid:5=
035  ppid:2      task_flags:0x4208060 flags:0x20000010
Workqueue: wg-crypt-wg1 wg_packet_encrypt_worker
Call trace:
 __switch_to+0x2b4/0x6e4 arch/arm64/kernel/process.c:792 (T)
 context_switch kernel/sched/core.c:5615 [inline]
 __schedule+0x13a0/0x2bd4 kernel/sched/core.c:7437
 preempt_schedule_common+0xd4/0x190 kernel/sched/core.c:7616
 preempt_schedule+0x60/0x78 kernel/sched/core.c:7640
 __local_bh_enable_ip+0x16c/0x234 kernel/softirq.c:480
 local_bh_enable include/linux/bottom_half.h:33 [inline]
 put_cpu_fpsimd_context arch/arm64/kernel/fpsimd.c:251 [inline]
 kernel_neon_begin+0x29c/0x400 arch/arm64/kernel/fpsimd.c:1923
 class_ksimd_constructor arch/arm64/include/asm/simd.h:48 [inline]
 poly1305_blocks+0x110/0x204 lib/crypto/arm64/poly1305.h:30
 poly1305_update+0x164/0x398 lib/crypto/poly1305.c:59
 chacha20poly1305_crypt_sg_inplace+0x888/0xc30 lib/crypto/chacha20poly1305.=
c:307
 chacha20poly1305_encrypt_sg_inplace+0x54/0x70 lib/crypto/chacha20poly1305.=
c:343
 encrypt_packet drivers/net/wireguard/send.c:216 [inline]
 wg_packet_encrypt_worker+0x754/0x12a0 drivers/net/wireguard/send.c:297
 process_one_work kernel/workqueue.c:3497 [inline]
 process_scheduled_works+0x928/0x125c kernel/workqueue.c:3580
 worker_thread+0x798/0xbd0 kernel/workqueue.c:3661
 kthread+0x304/0x3d4 kernel/kthread.c:436
 ret_from_fork+0x10/0x20 arch/arm64/kernel/entry.S:854
pool 2:
task:kworker/0:8     state:R  running task     stack:0     pid:5053  tgid:5=
053  ppid:2      task_flags:0x4208060 flags:0x00000010
Workqueue: wg-crypt-wg0 wg_packet_tx_worker
Call trace:
 __switch_to+0x2b4/0x6e4 arch/arm64/kernel/process.c:792 (T)
 context_switch kernel/sched/core.c:5615 [inline]
 __schedule+0x13a0/0x2bd4 kernel/sched/core.c:7437
 preempt_schedule_common+0xd4/0x190 kernel/sched/core.c:7616
 preempt_schedule+0x60/0x78 kernel/sched/core.c:7640
 __local_bh_enable_ip+0x16c/0x234 kernel/softirq.c:480
 local_bh_enable include/linux/bottom_half.h:33 [inline]
 rcu_read_unlock_bh include/linux/rcupdate.h:923 [inline]
 keep_key_fresh drivers/net/wireguard/send.c:135 [inline]
 wg_packet_create_data_done drivers/net/wireguard/send.c:259 [inline]
 wg_packet_tx_worker+0x520/0x75c drivers/net/wireguard/send.c:276
 process_one_work kernel/workqueue.c:3497 [inline]
 process_scheduled_works+0x928/0x125c kernel/workqueue.c:3580
 worker_thread+0x798/0xbd0 kernel/workqueue.c:3661
 kthread+0x304/0x3d4 kernel/kthread.c:436
 ret_from_fork+0x10/0x20 arch/arm64/kernel/entry.S:854
pool 2:
task:kworker/0:6     state:R  running task     stack:0     pid:5032  tgid:5=
032  ppid:2      task_flags:0x4208060 flags:0x00000010
Workqueue: events nsim_fib_event_work
Call trace:
 __switch_to+0x2b4/0x6e4 arch/arm64/kernel/process.c:792 (T)
 context_switch kernel/sched/core.c:5615 [inline]
 __schedule+0x13a0/0x2bd4 kernel/sched/core.c:7437
 preempt_schedule_common+0xd4/0x190 kernel/sched/core.c:7616
 preempt_schedule+0x60/0x78 kernel/sched/core.c:7640
 irq_work_queue+0xa0/0xa4 kernel/irq_work.c:125
 __rhashtable_insert_fast include/linux/rhashtable.h:857 [inline]
 rhashtable_insert_fast include/linux/rhashtable.h:891 [inline]
 nsim_fib6_rt_add drivers/net/netdevsim/fib.c:686 [inline]
 nsim_fib6_rt_insert drivers/net/netdevsim/fib.c:759 [inline]
 nsim_fib6_event drivers/net/netdevsim/fib.c:856 [inline]
 nsim_fib_event+0x4f5c/0x60c4 drivers/net/netdevsim/fib.c:889
 nsim_fib_event_work+0x1d8/0x320 drivers/net/netdevsim/fib.c:1493
 process_one_work kernel/workqueue.c:3497 [inline]
 process_scheduled_works+0x928/0x125c kernel/workqueue.c:3580
 worker_thread+0x798/0xbd0 kernel/workqueue.c:3661
 kthread+0x304/0x3d4 kernel/kthread.c:436
 ret_from_fork+0x10/0x20 arch/arm64/kernel/entry.S:854
pool 2:
task:kworker/0:0     state:R  running task     stack:0     pid:10    tgid:1=
0    ppid:2      task_flags:0x4208060 flags:0x00000010
Workqueue: events nsim_fib_event_work
Call trace:
 __switch_to+0x2b4/0x6e4 arch/arm64/kernel/process.c:792 (T)
 context_switch kernel/sched/core.c:5615 [inline]
 __schedule+0x13a0/0x2bd4 kernel/sched/core.c:7437
 preempt_schedule_common+0xd4/0x190 kernel/sched/core.c:7616
 preempt_schedule+0x60/0x78 kernel/sched/core.c:7640
 __raw_spin_unlock_irqrestore include/linux/spinlock_api_smp.h:211 [inline]
 _raw_spin_unlock_irqrestore+0x94/0x98 kernel/locking/spinlock.c:221
 spin_unlock_irqrestore include/linux/spinlock.h:425 [inline]
 __slab_free+0x15c/0x1d0 mm/slub.c:-1
 ___cache_free+0x80/0x94 mm/slub.c:6709
 qlink_free mm/kasan/quarantine.c:163 [inline]
 qlist_free_all+0xb4/0x120 mm/kasan/quarantine.c:179
 kasan_quarantine_reduce+0x118/0x124 mm/kasan/quarantine.c:286
 __kasan_kmalloc+0x2c/0xb4 mm/kasan/common.c:420
 kasan_kmalloc include/linux/kasan.h:267 [inline]
 __kmalloc_cache_noprof+0x2f4/0x5fc mm/slub.c:5680
 _kmalloc_noprof include/linux/slab.h:991 [inline]
 _kzalloc_noprof include/linux/slab.h:1312 [inline]
 nsim_fib6_rt_nh_add+0x64/0x214 drivers/net/netdevsim/fib.c:500
 nsim_fib6_rt_create drivers/net/netdevsim/fib.c:562 [inline]
 nsim_fib6_rt_insert drivers/net/netdevsim/fib.c:752 [inline]
 nsim_fib6_event drivers/net/netdevsim/fib.c:856 [inline]
 nsim_fib_event+0xb08/0x60c4 drivers/net/netdevsim/fib.c:889
 nsim_fib_event_work+0x1d8/0x320 drivers/net/netdevsim/fib.c:1493
 process_one_work kernel/workqueue.c:3497 [inline]
 process_scheduled_works+0x928/0x125c kernel/workqueue.c:3580
 worker_thread+0x798/0xbd0 kernel/workqueue.c:3661
 kthread+0x304/0x3d4 kernel/kthread.c:436
 ret_from_fork+0x10/0x20 arch/arm64/kernel/entry.S:854
net_ratelimit: 89637 callbacks suppressed
bridge0: received packet on veth0_to_bridge with own address as source addr=
ess (addr:16:29:bc:c1:d7:23, vlan:0)
bridge0: received packet on bridge_slave_0 with own address as source addre=
ss (addr:aa:aa:aa:aa:aa:0c, vlan:0)
bridge0: received packet on veth0_to_bridge with own address as source addr=
ess (addr:aa:aa:aa:aa:aa:0c, vlan:0)
bridge0: received packet on bridge_slave_0 with own address as source addre=
ss (addr:aa:aa:aa:aa:aa:0c, vlan:0)
bridge0: received packet on veth0_to_bridge with own address as source addr=
ess (addr:aa:aa:aa:aa:aa:0c, vlan:0)
bridge0: received packet on veth0_to_bridge with own address as source addr=
ess (addr:16:29:bc:c1:d7:23, vlan:0)
bridge0: received packet on bridge_slave_0 with own address as source addre=
ss (addr:aa:aa:aa:aa:aa:0c, vlan:0)
bridge0: received packet on veth0_to_bridge with own address as source addr=
ess (addr:aa:aa:aa:aa:aa:0c, vlan:0)
