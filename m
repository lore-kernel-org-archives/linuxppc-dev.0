Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED27B606A31A
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 22:34:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=GmQy6RdT
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtY3j1rQFz2yl0;
	Tue, 22 Dec 2026 09:34:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=52.34.181.151
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797878693;
	cv=none; b=hJo0osVD/ORfBQ5HaY9dCe0PbXitLWRZwgagr7zVhGwvll4iLsrtjtlb5/KqnLcTm3itZllxoQTUc47CHHMfanxyFTiHb+L5HwzjKTODvcIgbmB13bppvPIA3qV3n+afbgTMuTogGcngUteMPMNdc+osHws4jlvb0+bfe3m0M7OA6X2rPspOBv0Mvv5wUnI+/EsjfrCBhA23JkdqIzDD8wD7uRLcZ2V4lnRgZ/HVQc92YWNIfdH9Bkokwb4h1Mkd9I8QfiIRcSVaOas5I3fbBnsgoCr6e17ZfRnwFDhKUH4yYAmYME3yxCwXbBerYRDpi/VIKH6cGW5C24aPL9jhzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797878693; c=relaxed/relaxed;
	bh=Tic/f1xUer3fhd78RsDfMGc7xh+jNKIzXGFV7luM2l4=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:Content-Type; b=B6WOK75Wr9Wkv9AOV6XxWkxk4tThOfciLXD/1gyXnPlNMDbr2R4zy3HFcp5XTAdJ2zInueAbRHnVyGCACldkHH7Tfqzn6TC5H2XXNZo/2w5x23k6wMlephYdxBOco2fYyssrrFPvcgjnM/GA5lv0ulDb8HZVc3fKA4gY7k8BIjhqBf3yQlmMGBPOW+xJ13xutYNUmZfTBzJ3uHklS2L9Ja06eJpjIXELyx/hcCbhe4icuCtwZuWaeHQBPuRLGoNQOylijTKyCCUEtI3B5r3CNGEficSquqtqgjkYh8gS/9e/g5ylPNUbkXhjjFwEUYSHKWRjHNgUlKLzKrZtvdc8Ag==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de; dkim=pass (2048-bit key; unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=GmQy6RdT; dkim-atps=neutral; spf=pass (client-ip=52.34.181.151; helo=pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com; envelope-from=prvs=808d0bda4=epetron@amazon.de; receiver=lists.ozlabs.org) smtp.mailfrom=amazon.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=GmQy6RdT;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=amazon.de (client-ip=52.34.181.151; helo=pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com; envelope-from=prvs=808d0bda4=epetron@amazon.de; receiver=lists.ozlabs.org)
Received: from pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.34.181.151])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtRyC482Wz2yl0
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 05:44:50 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797878691; x=1829414691;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=Tic/f1xUer3fhd78RsDfMGc7xh+jNKIzXGFV7luM2l4=;
  b=GmQy6RdTdr7DANgu87AP+RHlbKt5WYPCLls+Q56c0VCC6y/fd7FDoyg4
   mn36JKZdL2LDlBosBeJMJ/0phrSOp2JSyvWsYBJKYKnD/CRiueRdz9fAU
   XuKZStnKKXvWohhp113Qa2VGtiknza+4HFsuJDyf1PzKKEQyfmd9hDGR8
   xhpMI8t3RjtN3CKjwtqePRn9FcdY6LZKuKCcvh+NXjJiiSQ4OPfeqgXK5
   aLfarqGT5ChjtDIIqm4vhqzfQPzuG1JbO77+CwJboepdBjazdpwTQZwlK
   TcIsJJovi4lHuVPiXnnKuraVRwLY6pcCp3u24GX5ILo4jqdDZd0c30+xe
   w==;
X-CSE-ConnectionGUID: F+wA8l4GSoep4dZOafpWbA==
X-CSE-MsgGUID: HJ52VWavTm+EJZYNV7eqrg==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37613135"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 18:44:45 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:9181]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.62.218:2525] with esmtp (Farcaster)
 id 5e94bf28-8bfc-4e1f-a7dd-b7d91e6d0d61; Mon, 21 Dec 2026 18:44:44 +0000 (UTC)
X-Farcaster-Flow-ID: 5e94bf28-8bfc-4e1f-a7dd-b7d91e6d0d61
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 18:44:44 +0000
Received: from dev-dsk-epetron-n-1c-c320696c.eu-west-1.amazon.com
 (172.19.87.150) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Mon, 21 Dec 2026
 18:44:39 +0000
From: Evangelos Petrongonas <epetron@amazon.de>
To: Madhavan Srinivasan <maddy@linux.ibm.com>, Thomas Gleixner
	<tglx@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar
	<mingo@redhat.com>, Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot
	<vincent.guittot@linaro.org>
CC: Evangelos Petrongonas <epetron@amazon.de>, Michael Ellerman
	<mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy
 (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)"
	<ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, "Valentin
 Schneider" <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>,
	Phil Auld <pauld@redhat.com>, Oleg Nesterov <oleg@redhat.com>, "Frederic
 Weisbecker" <frederic@kernel.org>, Gabriele Monaco <gmonaco@redhat.com>,
	Waiman Long <longman@redhat.com>, Will Deacon <will@kernel.org>, Aaron Tomlin
	<atomlin@atomlin.com>, Tejun Heo <tj@kernel.org>, Michael Neuling
	<mikey@neuling.org>, Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	"Srivatsa S. Bhat" <srivatsa@csail.mit.edu>, Mahesh Salgaonkar
	<mahesh@linux.ibm.com>, David Woodhouse <dwmw@amazon.co.uk>,
	<linuxppc-dev@lists.ozlabs.org>, <linux-kernel@vger.kernel.org>,
	<nh-open-source@amazon.com>
Subject: [PATCH 0/3] maxcpus=: Count the boot CPU once
Date: Mon, 21 Dec 2026 18:33:51 +0000
Message-ID: <20261221183356.3433664-1-epetron@amazon.de>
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
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I have been experimenting with keeping the logical CPU numbering stable
across a kexec on arm64, whichever core the kexec is started from.
While doing that I found that we miscount the boot CPU against
maxcpus=, so the wrong number of CPUs comes up. Mainline kernels on
powerpc and x86 hit this today, for example after a kexec.

We count the boot CPU only when the bringup walk over the present CPUs
reaches it. On powerpc a kexec can start the next kernel on a CPU
outside the first N, and maxcpus=N then brings up N + 1 CPUs. On x86
the next kernel boots on a secondary SMT thread when
/sys/kernel/reboot/cpu points at one, and the SMT-aware parallel
bringup then brings up too many or too few CPUs.

Patch 1 is for housekeeping_setup(), which assumes that the lowest
present housekeeping CPU below maxcpus= comes up. That is already
wrong on x86 with SMT, where the primary threads come up first. With
patch 3 it is also wrong when the boot CPU is outside the first N.
Patch 1 relies on the boot CPU alone when maxcpus= leaves CPUs down.

Patch 3 is the fix. It counts the boot CPU once, before the walk, and
makes the walk skip CPUs that are already online. On its own it can
leave no housekeeping CPU online, and the tick code warns. (My pseries
guest usually oopses as well for "maxcpus=2 nohz_full=0,3", under
start_dl_timer(), with or without the series. I have not analysed it.)

Unfortunately, while validating patch 3, I found another bug on
powerpc, hence patch 2. On POWER8, subcore_init() assumes that
maxcpus=N started CPUs 0 to N - 1, so the unsplit of the cores can wait
for CPUs that were never started. In QEMU, mainline hangs there only
when the boot CPU is thread 0 of a core outside the first N. Patch 3
keeps CPU N - 1 down, which exposes the bug for any boot CPU outside
the first N. Patch 2 waits only for started CPUs, and skips the unsplit
for a core that was started only in part.

I am not familiar with the powerpc architecture, so please excuse me
if I am doing something very wrong there.

Patch 1 applies on top of Waiman Long's "sched/isolation: Forbid the
boot CPU from being domain isolated" [1] from cgroup/for-7.5. Patch 3
also makes Will Deacon's "cpu/hotplug: Avoid trying to bring up CPUs
that are already online" [2] unnecessary: it skips the online boot
CPU as well, but counts it once before the walk instead of in it.

As it needs an unusual setup on x86 (SMT, maxcpus= and a kernel that
boots on a secondary SMT thread), and on powerpc no one has complained
yet, I do not believe these fixes need to go to stable.

[1] https://lore.kernel.org/all/20261124042802.532633-3-longman@redhat.com/
[2] https://lore.kernel.org/all/20261009100738.31288-3-will@kernel.org/

Kind Regards,
Evangelos

Evangelos Petrongonas (3):
  sched/isolation: Stop guessing which CPUs maxcpus= brings up
  powerpc/powernv: Stop deriving the started CPUs from maxcpus=
  cpu/hotplug: Count the boot CPU once against maxcpus=

 arch/powerpc/platforms/powernv/subcore.c | 18 +++++++++++-------
 kernel/cpu.c                             | 12 ++++++++----
 kernel/sched/isolation.c                 | 19 ++++++++++++++-----
 3 files changed, 33 insertions(+), 16 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
prerequisite-patch-id: ce59af872b1e9dfce75a29254b77da75d937d966
-- 
2.50.1


