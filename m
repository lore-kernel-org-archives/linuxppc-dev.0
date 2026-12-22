Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04B67606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 23:05:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=YWR+Zlwd
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jv9gw2BGcz3c2G;
	Wed, 23 Dec 2026 10:05:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::62e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797980700;
	cv=none; b=P1Uhp1Ig4ZIdD6i5kYFa9RbzvWpLkIpyVG+4ADI1+g1r4LFUWqLwUMKT1UDVzHX4Fi8nmEBK9cS9J4+z/wb0uhT5+h59ULVRbebsIo/bxkPSDLBCjQ64Xxqyo6sEmM+TvLZ4A7pyqJ0DHh7YBNN4uEfIl65pAExnKg8k0ZSac9XXTPuUvf7ebDnGsqWbq3unP5v1w1wn0/sN8uUZmxZnCOskCgX2qRkdFsPnXzIyG7W28C9JXqFKuzmWa1f0pVXYYpZVYvWGHYR4n+0PUJegUVkObi7SSGNlWGbuB2yyhq+qTB0Wc4eHoJ+WApM4sUPn3waNQ5UZJIN8pyg4RxaK3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797980700; c=relaxed/relaxed;
	bh=FeQIp03d+tPu8xRCPYxlX/Mo3UMlLNSYA3qT0X+fGBM=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type; b=hs9m1GAHplNi48BKiIXQVMoue4Ue0xgD+6x3I2qn94CiZcW9JOXm4AruET5C3YXwMnqat8HilDPyzRrZozmdsnoHNdMq/r+Ho/V556gBkHVfQ0jvXC0rhQphK4x6oCUu8O50YoBxFMsDEYjzrBUsp7bO4hTvnt1s+Yewf7XZupjU27jfnVeUUF0tQUY0ZaTErBPiNuMSllZEOMBMeXDlAXPSUjg6TStooikyqy+16TEqe1Ub3cMqPYSok+nYcuD8c7Y8lT4A7v0WxK4pOcP8gucPAjKKQfYw3CPxSqDyheOYbYDt90XUTnPqdSfblTDXX6XJ8oo9gJI3pMTovXAV5g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au; dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=YWR+Zlwd; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::62e; helo=mail-pl1-x62e.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org) smtp.mailfrom=tle.id.au
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=YWR+Zlwd;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=tle.id.au (client-ip=2607:f8b0:4864:20::62e; helo=mail-pl1-x62e.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org)
Received: from mail-pl1-x62e.google.com (mail-pl1-x62e.google.com [IPv6:2607:f8b0:4864:20::62e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jv9gv2V07z30RN
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 10:04:58 +1100 (AEDT)
Received: by mail-pl1-x62e.google.com with SMTP id d9443c01a7336-2f743644693so8355495ad.3
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 15:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797980696; x=1798585496; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FeQIp03d+tPu8xRCPYxlX/Mo3UMlLNSYA3qT0X+fGBM=;
        b=YWR+Zlwd7/8OS+wZVNWrLol342eFaEelIH6OxT0jOZzVYl+8RRzMnDJZ0n8wB+Flho
         iMfS4fcLJXUYTcZtR7+4umkCmOl8dQVnFjgCNjqqoN1cGy+MgDmJhOD33QLOYm9jtBvL
         7TWn7j6S6u6k5uvrHAeNNzaWlw2kWPmYxxAITec31Oq7Ud9H7+44RzNOV81lAdT2l0Mk
         +iZZoeKdRm9CNv3IuJLrCxpLwyNOd6aOAlUrAJbG2xF7LHQivVwRtYT5HEJsTbw/XEjK
         GfaqGM4nn8JjAEIvZn7agR8bnBC9LcAdELadvWKwlDj38skzWaXT8Cy/OEwJNqYisCnS
         MQQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980696; x=1798585496;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FeQIp03d+tPu8xRCPYxlX/Mo3UMlLNSYA3qT0X+fGBM=;
        b=XWfd689oZupFI9LpS38m4gFyQrTt02wJUWLPIvex6QhOBekfF0MEwvWIPWsUILMhRY
         LduFxTqyWEz3IA2XHzVlqXK29oWD9Dy/lT4MQJNG8DEQdQAC393JljRmdrTgJKdjPgle
         ezHa2uDGtmEr0f+Heffgo1XCUD52IrGeFokDYgbm14npSQQSeDyOMCEw3LnbZxg4JbZW
         tcGQMSui3v3G6LB2UNbIJO2QE7AZHIKHRVE4JHwyiGRApOoLVls07YLclgqg0JF/FOc+
         j/rPgC9bVppgqoTnDnUADi4ojrb38pZqmz7hUpN2wRUFhM1Spb10e1WsivVPmhCE4QLC
         Z5hw==
X-Gm-Message-State: AB4q+uHi7CMRQXpk37V98yMHxPfuEI+ieHBXc9pOihGc8lTRFRsItYvY
	2xEoz/QvCzqR1ahexAjEMUrAGMyH20qDV7uehw5MtUrjKADwFQIGi3JWl984F3G8Y2HPIzd8oZD
	lFtKAYAJE2g==
X-Gm-Gg: AZFdTZdLuNj4RyWy0+g3oZQNqgn2QSUX7q/6oKJGGVCJh8rRXNp6AT7txo/Va2uw1/G
	6s1WO7OAefUQoKA24tChKqJGHVnoHxxniukFKC/XJYaoornS/CqUKUoWWj99cb0wZxoDNLchvOC
	ZZZXDcTSEZKqdR7e0N4cZs5n9VUE/xpPPTjtIbTuHC+nHopssyOagCvCTLfJvcizZTZvT4vwFbN
	4OLIzziaZvEBwau1jbc5JZXFSZQKgWichPw8SkewaPf3yEMTK0+GWWvVXNaoXG+/KAJx9U+l2W6
	21t8UwDtXKcbj0ewiNJy7DW5p3Qdso3IC5COtCect/fZbuKzOcmS9QFAMgCUFMTvDvI38pMs/xw
	v6GDtFW4gUR4QJ1v0n2w5sZWBpcLzCSpufpd1cPDE/JwI5updUvIAhCbIUBhmHhPRU0UH9sAG+W
	U2pijO6PIc4iV5nA/PpVUjOCMlKAVKU9n2Np97nODsFP608osmPWBw6r7Sgk51rZPEeePoazP3z
	1GZEymwfHHzVu985gfqeyalI8fhVrwPTtpkhUFl3b19gzcyzb2AAM82MwD/pI57QVYMBTcAyQn8
	n+B+M9KXTYGYFPTDgZj6U5GmVKUqXyZNizRxa0S45OdVyQjOwLiyt3EZKN6XvPWMjX0XcjH94ty
	Wiq0YKTfhVAFkkcw0KsjA+byKnX6L56faoiHCKffalAQBo+Bz9FZuFbC4yF+UJJyr3qhP8edj0A
	rHAQzr1Y9aCveRGCo=
X-Received: by 2002:a17:902:fda3:b0:2e9:5ed2:c3a3 with SMTP id d9443c01a7336-2f772334770mr31112435ad.37.1797980696373;
        Tue, 22 Dec 2026 15:04:56 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-a4e5-8a22-4475-4a35.sta.dodo.net.au. [2403:4800:34cf:9200:a4e5:8a22:4475:4a35])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm79063215ad.19.2026.12.22.15.04.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 15:04:56 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Laurent Dufour <ldufour@linux.ibm.com>,
	Nathan Lynch <nathanl@linux.ibm.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 0/6] powerpc/swsusp: Resume from hibernation in a radix pseries guest
Date: Wed, 23 Dec 2026 10:04:39 +1100
Message-ID: <20261222230445.35663-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Resume from hibernation (swsusp) does not work on 64-bit powerpc under
radix. The low-level code dates from the PowerMac G5 and was not
written for radix, for a guest, or for firmware that owns the timebase.

This series fixes what is in the generic 64-bit resume path and in the
pseries code. With it, a radix pseries guest using XICS hibernates,
powers off, boots and resumes.

It goes on top of two patches posted on their own:

  powerpc/swsusp: Load restore_pblist through the right register
  https://lore.kernel.org/linuxppc-dev/20261218063301.42146-1-8@tle.id.au/

  powerpc/pseries: Unregister the DTL before the VPA on CPU offline
  https://lore.kernel.org/linuxppc-dev/20261219015821.56939-1-8@tle.id.au/

The first is the regression from v6.1 that stops every resume at the
copy loop. The second is needed by patch 5.

  1/6  tlbia and the SLB flush are for hash; a radix guest under TCG
       traps on the tlbie
  2/6  set PID for the task that resumes
  3/6  restart the hard lockup watchdog's clock
  4/6  copy the image back in real mode, so that pages the linear
       mapping lacks (KFENCE) don't fault
  5/6  stop the hypervisor writing the boot CPU's dispatch trace log
       into the image's memory
  6/6  do not write the timebase in an LPAR, and make up for the jump

A guest stops at the mttbl until patch 6, so no kernel in the middle of
the series resumes. That is the reason for the order: patches 4 and 5
deal with what damages the memory of a guest that gets past that point,
and patches 2 and 3 with failures that only show there. The numbers in
the changelogs were measured with the one patch left out, on earlier
versions of this series, before it was put in this order. The table
below is from the series as posted.

The series relies on something the existing code already relied on,
and now relies on in more places: that the kernel which loads the
image is the kernel in the image, booted the same way, so that what is
allocated early in boot is at the same address in both. That covers
where the kernel itself is loaded (the test configuration is
RELOCATABLE), the paca (SPRG is not restored), the process table and
the page tables used when translation is turned back on (patch 4), and
the boot CPU's lppaca, which stays registered with the hypervisor
(patch 5). check_image_kernel() makes sure the version and build are
the same; nothing checks where things are. I would like to know
whether that is acceptable, or whether powerpc should carry something
to compare in the image, as arm64, riscv and x86 do with
ARCH_HIBERNATION_HEADER.

Testing

QEMU 11.1.3 pseries guests only, ic-mode=xics, 4 CPUs, 4GB, with NVMe,
e1000e and xHCI plus a USB disk, under KVM HV on a POWER9 (Raptor
Blackbird) and under TCG with -cpu POWER9. Not tested on PowerVM. The
kernel is powerpc/next at 18aa406c518c with Fedora 45's configuration,
CONFIG_HIBERNATION, and so without STRICT_KERNEL_RWX. Userspace is a
busybox initramfs, so the image is small: about 120MB. One cycle is:
boot, swapon, hibernate in shutdown mode, boot again with resume=,
resume, then check that all CPUs are online, that a counter left
running in memory goes on counting, and that all three devices work.

With the whole series, little-endian:

  KVM, VIRT_CPU_ACCOUNTING_NATIVE=y, KFENCE off   6 of 6 cycles clean
  KVM, KFENCE on                                  6 of 6
  TCG, KFENCE on                                  2 of 2
  TCG, VIRT_CPU_ACCOUNTING_NATIVE=y, KFENCE off   2 of 2

and big-endian under KVM, one cycle each for ELFv2 and ELFv1, both
clean; that kernel is a smaller pseries configuration without KFENCE.
Clean means resumed, the checks above passed, and no panic, oops,
warning, lockup, stall or KFENCE report during the resume.

When the devices are thawed to write the image, every run logs
"xhci_hcd: xHC error in resume, USBSTS 0x401, Reinit". The controller
is set up again and the USB disk works. It was there in my first runs
too, on 18 December, and I have not looked into it.

Every commit builds without warnings with that configuration. The whole
series also builds without warnings with PPC_RADIX_MMU=n, with
PPC_64S_HASH_MMU=n (which needs POWER9_CPU, and KVM and the platforms
that select hash switched off), and big-endian with both ABIs, and
arch/powerpc/kernel/ builds with HIBERNATION enabled on
corenet64_smp_defconfig, g5_defconfig and pmac32_defconfig (for the
last, only the files the series touches were built).

What this series does not do

 - A guest using XIVE resumes, but its device interrupts are dead
   afterwards (nvme: "I/O tag 25 QID 0 timeout, completion polled").
   That was seen with an earlier version and not tried again with this
   one.
   The queues and routes the hypervisor has are those of the kernel
   that loaded the image. That needs resume support in the XIVE code.

 - PowerNV needs more than this: OPAL's memory must be kept out of the
   image, the offline CPUs cannot be left where they are across the
   copy, and XIVE and the PHBs have to be set up again. I have that
   working in QEMU powernv9 and partly on a Raptor Blackbird, but not
   reliably on the real machine, and will write about it separately.

 - Taking the image with KFENCE enabled still produces false KFENCE
   reports from copy_data_pages(), because kernel_page_present() is a
   stub on powerpc. The image is correct.

 - Hash is not tested at all, in a guest or on bare metal. Patch 1
   leaves what hash executes on bare metal unchanged and takes the
   tlbie loop away from a hash guest; under hash patch 4 only adds the
   srr_regs_clobbered() call.

 - HIBERNATION still excludes STRICT_KERNEL_RWX on ppc64.

Trung Lê (6):
  powerpc/swsusp: Don't run hash MMU flushes on resume under radix
  powerpc/swsusp: Restore PID on resume under radix
  powerpc/swsusp: Touch the hard lockup watchdog on resume
  powerpc/swsusp: Copy the image back in real mode under radix
  powerpc/pseries: Unregister the boot CPU's DTL across hibernation
  powerpc/swsusp: Don't restore the timebase in an LPAR

 arch/powerpc/include/asm/time.h       |  2 +
 arch/powerpc/kernel/swsusp_64.c       | 32 ++++++++++-
 arch/powerpc/kernel/swsusp_asm64.S    | 81 +++++++++++++++++++++++++--
 arch/powerpc/kernel/time.c            | 23 +++++++-
 arch/powerpc/platforms/pseries/lpar.c | 52 +++++++++++++++++
 5 files changed, 182 insertions(+), 8 deletions(-)


base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
prerequisite-patch-id: 174c8071bc0b89445b71dfd45e42618e90e512a0
prerequisite-patch-id: 46fb33067bdafd044163890007a2393ea0c15b40
-- 
2.56.1


