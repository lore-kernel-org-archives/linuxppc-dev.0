Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73375606A31F
	for <linuxppc-dev@archiver.kernel.org>; Tue, 29 Dec 2026 21:20:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=M64VXCfG
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzR2f01nGz2yDm;
	Wed, 30 Dec 2026 08:20:58 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=185.70.43.102
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798556742;
	cv=none; b=H2MbMAh+JlP4kQ8KOOZsUvMA0LPWupvvuTuQx5W39ZkRflPHiT2bXY1JuAYOM6X94oOM6pyx8r/Yy5En0Y/cVjfox7yW5Q5b45VuVlNDv8GbotjEe45ly17VHv0PRsdZISLCnb/zinWt6xertrnOQf5Wy8VN7xiVWC5WNlUBDtVm2HKKADfUR6XObLYV/VaLPDoMHMfljRh9dxohU5IW9U7MfkQB2xdjp2OocrLmccv82yMEUDT783n8rgLW/NifoiKpRzZkM4P8auQU5nSslcgYmCsCDm5px3JALVXeRXeM9yjGR8F9nr4D2IZjOCp3XuXIQmu6ZEDzj/CBTAFztw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798556742; c=relaxed/relaxed;
	bh=i/b7PKx5qQ6xyOL3xb5S4eRHNMOJo+03+vAFFEn1Rlg=;
	h=Date:To:From:Cc:Subject:Message-ID:MIME-Version:Content-Type; b=gAAMW0bOxZbPQ1g6+ewGg2AB1QnA9ubcrp1q/QTJ1P61RDaNg/ojFgmWjcWkCNq2gbQcu2DhUEYPf7RCuWsPQV6+qD8aju7xYFJ8g6rn4lURVj0cRKYxrqeEE4R4AT+++e5bbDR1nWeJqL1O5fQd1n1xMIqPVdjemJnGUbWPOIVVsiLeujH7CRxv9EcwKXh8A9Ey7WFzTJSLatNMzD1+r5NpxpaJtozqSD86rw2qcI28Vx/dO+O9qg6SUjAVLCin+uxWgDl23yRyFfk+34NSpaMCgKQE+IIzR7na480BYQNuBxy6dHEtochOxcoyPN+yBvyDSkwssRHSLiDZMQH1Hw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com; dkim=pass (2048-bit key; secure) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=M64VXCfG; dkim-atps=neutral; spf=pass (client-ip=185.70.43.102; helo=mail-43102.protonmail.ch; envelope-from=maximilian.immanuel.brandtner@protonmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=protonmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=M64VXCfG;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=protonmail.com (client-ip=185.70.43.102; helo=mail-43102.protonmail.ch; envelope-from=maximilian.immanuel.brandtner@protonmail.com; receiver=lists.ozlabs.org)
Received: from mail-43102.protonmail.ch (mail-43102.protonmail.ch [185.70.43.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bit raw public key) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzGjc0Npzz30B0
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 30 Dec 2026 02:05:39 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798556732; x=1798815932;
	bh=i/b7PKx5qQ6xyOL3xb5S4eRHNMOJo+03+vAFFEn1Rlg=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=M64VXCfGfXkfBlQO4488zlwvo89CXfIRPG1ZPLyWzOx/UkDWp8r8XQ8EyKXRC9NiV
	 RmVE2gG9eG0iyA8y5WO7MZE0UnCQE/V6IhntgO0/KXgMmjO9VMkOp0bd26HwFaJ/uV
	 LXbYA+pmr6SE/6zBVnPbb5kBSKgNZvwY7ODS/V/xd4dpVTm30Bd8EUJaqNYcd+ty0/
	 2vwRcFY0AeJ/o984ywzzpyoSqKcMVcQ9uhJ5xin3cRedC6VTeeJhTNljxbNaFXcqB4
	 rVcdHzRH6aa6BwSXTUL2e9AI35h8IUFUAPTMWzHBTxxms05QuHMxulX4NOqXTm943q
	 o79YpacdmIAgw==
Date: Tue, 29 Dec 2026 15:05:24 +0000
To: npiggin@gmail.com
From: Max Brandtner <maximilian.immanuel.brandtner@protonmail.com>
Cc: linuxppc-dev@lists.ozlabs.org, Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>
Subject: Re: [PATCH] powerpc: unrecoverable system reset crash fix
Message-ID: <20261229150514.96209-1-maximilian.immanuel.brandtner@protonmail.com>
Feedback-ID: 42508046:user:proton
X-Pm-Message-ID: 6285ce9b709d31dc756a55c40304ae0dee8df363
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

for what it's worth I've hit this in a test in practice.

Reproducer:

qemu-args (QEMU 11.1.4, TCG on an x86_64 host; guest Alpine 3.25
ppc64le, kernel 7.3.9-0-lts):

  qemu-system-ppc64 -machine pseries -accel tcg,thread=3Dmulti -m 2048M \
    -smp 4 -display none -monitor none -serial stdio -no-reboot \
    -kernel vmlinuz -initrd initramfs \
    -append 'console=3Dhvc0 root=3D/dev/vda rootfstype=3Dext4 modules=3Dext=
4,virtio_blk net.ifnames=3D0 quiet' \
    -netdev user,id=3Dnet -device virtio-net-pci,netdev=3Dnet \
    -drive file=3Ddisk.qcow2,if=3Dnone,id=3Ddisk,format=3Dqcow2 \
    -device virtio-blk-pci,drive=3Ddisk \
    -fsdev local,id=3Dfs0,path=3D/srv/share,security_model=3Dnone,readonly=
=3Don \
    -device virtio-9p-pci,fsdev=3Dfs0,mount_tag=3Dfs0

dump:

watchdog: CPU 0 detected hard LOCKUP on other CPUs 3
watchdog: CPU 0 TB:150714765680, last SMP heartbeat TB:142646263231 (15758m=
s ago)
watchdog: CPU 3 Hard LOCKUP
watchdog: CPU 3 TB:155496006298, last heartbeat TB:142646259320 (25097ms ag=
o)
Oops: Unrecoverable System Reset, sig: 6 [#1]
LE PAGE_SIZE=3D64K MMU=3DRadix  SMP NR_CPUS=3D2048 NUMA pSeries
Modules linked in: hid_generic virtio_net net_failover failover usbhid hid =
sr_mod cdrom virtio_pci virtio_pci_legacy_dev virtio_pci_modern_dev xhci_pc=
i xhci_hcd usbcore usb_common nls_base ibmvscsi squashfs loop virtio_blk vi=
rtio virtio_ring ext4 crc16 mbcache jbd2
CPU: 3 UID: 0 PID: 2676 Comm: openrc Not tainted 7.3.9-0-lts #1-Alpine PREE=
MPTLAZY=20
Hardware name: IBM pSeries (emulated by qemu) Power11 (architected) 0x82120=
0 0xf000007 of:SLOF,git-47457c pSeries
NIP:  c000000000004900 LR: c0000000006ab7fc CTR: 000000000000002b
REGS: c00000007ff2fd60 TRAP: 0100   Not tainted  (7.3.9-0-lts)
MSR:  8000000000001031 <SF,ME,IR,DR,LE>  CR: 24802802  XER: 00000000
CFAR: c0000000006a45a4 IRQMASK: 3=20
[GPRs trimmed]
NIP [c000000000004900] exc_virt_0x4900_decrementer+0x0/0x80
LR [c0000000006ab7fc] prep_new_page+0x4c/0x150
Call Trace:
[c00000000a76f2e0] [0000000000007625] 0x7625 (unreliable)
[c00000000a76f320] [c0000000006b0f68] get_page_from_freelist+0xb18/0x2070
[c00000000a76f4c0] [c0000000006b2820] __alloc_frozen_pages_noprof+0x1c0/0x1=
a90
[c00000000a76f6d0] [c000000000707288] alloc_pages_mpol+0x118/0x270
[c00000000a76f720] [c00000000070743c] alloc_pages_noprof+0x5c/0x110
[c00000000a76f740] [c00000000014e228] pmd_fragment_alloc+0xe8/0x260
[c00000000a76f790] [c000000000665a54] __pmd_alloc+0x34/0x110
[c00000000a76f7d0] [c00000000066a9a8] copy_page_range+0x1fa8/0x28d0
[c00000000a76f9e0] [c000000000678490] dup_mmap+0x880/0x1470
[c00000000a76fbd0] [c00000000022074c] copy_process+0x328c/0x5950
[c00000000a76fcc0] [c000000000222fe4] kernel_clone+0xe4/0x6e0
[c00000000a76fd50] [c000000000223a48] sys_fork+0x48/0x90
[c00000000a76fe00] [c000000000034aa8] system_call_exception+0x178/0x500
[c00000000a76fe50] [c00000000000c6d4] system_call_common+0xf4/0x258
---[ end trace 0000000000000000 ]---
[...]
kernel BUG at kernel/entry/common.c:204!
Oops: Exception in kernel mode, sig: 5 [#2]
LE PAGE_SIZE=3D64K MMU=3DRadix  SMP NR_CPUS=3D2048 NUMA pSeries
Modules linked in: hid_generic virtio_net net_failover failover usbhid hid =
sr_mod cdrom virtio_pci virtio_pci_legacy_dev virtio_pci_modern_dev xhci_pc=
i xhci_hcd usbcore usb_common nls_base ibmvscsi squashfs loop virtio_blk vi=
rtio virtio_ring ext4 crc16 mbcache jbd2
CPU: 3 UID: 0 PID: 2676 Comm: openrc Tainted: G      D             7.3.9-0-=
lts #1-Alpine PREEMPTLAZY=20
Tainted: [D]=3DDIE
Hardware name: IBM pSeries (emulated by qemu) Power11 (architected) 0x82120=
0 0xf000007 of:SLOF,git-47457c pSeries
NIP:  c00000000134454c LR: c000000001344538 CTR: 0000000000000000
REGS: c00000007ff2f9b0 TRAP: 0700   Tainted: G      D              (7.3.9-0=
-lts)
MSR:  8000000002021033 <SF,VEC,ME,IR,DR,RI,LE>  CR: 44802220  XER: 00000000
CFAR: c000000001345a88 IRQMASK: 3=20
[GPRs trimmed]
NIP [c00000000134454c] irqentry_nmi_exit+0x2c/0x90
LR [c000000001344538] irqentry_nmi_exit+0x18/0x90
Call Trace:
[c00000007ff2fc50] [0000000000000001] 0x1 (unreliable)
[c00000007ff2fc70] [c00000000003005c] system_reset_exception+0x36c/0x480
[c00000007ff2fd30] [c000000000008160] start_text+0x160/0x230
---- interrupt: 100 at exc_virt_0x4900_decrementer+0x0/0x80
[...]
---[ end trace 0000000000000000 ]---
note: openrc[2676] exited with irqs disabled
WARNING: kernel/context_tracking.c:107 at ct_kernel_exit.isra.0+0x120/0x130=
, CPU#3: swapper/3/0


