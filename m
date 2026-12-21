Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E49C606A31A
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 22:35:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=eJHzyM45
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtY4H2ZFvz3bSn;
	Tue, 22 Dec 2026 09:35:27 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=34.218.115.239
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797878780;
	cv=none; b=E/3CVyMCv/1j9MZy9YpBVNxO4IfhBzXtFlbsORBjU8DSPb72SNv7ECwVRe5R+rfHO0PO7G7YVJxbdEn8CBFRyG6WcIcAYa5pQaxVVPUVT7dGs0gdNFi6p4FBm3h5gRRSk9oHy4dYOzP8H0mrRPKFSBK+126Zy9P5CZd8VwqMxmLbBshw9iqpehftTL2z1MK2FjKND6o/tCJ/gS5SS7B50GQOxYMsHRdRwJ31lmGYhnWoS8AF5bcBPJOMl4sj3HYyR1LOKJYYpZoVp7Ona1ElbOxaICJTcCK5mw7dh3/ReTfoSqoWT8CpCRRoDpQIGr96jc9WUGWy6odeZoNJIDZxmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797878780; c=relaxed/relaxed;
	bh=UgNnw20ycZY9swDYdLkdxV9D3V0/UwQc6disCHHKDHM=;
	h=From:To:CC:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=ZLNmcyMDsPXtUQySjMnXKQ7XjjX20ms1J4qDfDpNQOB7ovB0JiaJmsIz8wOAPiZfT/EJybcbd3fnRwp6x5T/FvcJO70jis2um2wO1mzOuFV3KHCa1fvt/ZZkgcyPy6wh5etr7Av2H/HY/JFGCt9owxr/EEwuvWgGi0+VtxVUhF1namYb8puMEQ1CtOcC9fGerNDJXp9UOkwno1h1BoZo1jUp5FJ+OQjZijC4+6FFnX1PQHKvQrPeDYS15dnAb7zES89Fg9inHuGgcbWg0cpz3E9/UEW+1fJIjHEMA2ZCkupUxkikY3TXDy8ck24AifoMuXTL12mxv5XkUwsHiF+vYQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de; dkim=pass (2048-bit key; unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=eJHzyM45; dkim-atps=neutral; spf=pass (client-ip=34.218.115.239; helo=pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com; envelope-from=prvs=808d0bda4=epetron@amazon.de; receiver=lists.ozlabs.org) smtp.mailfrom=amazon.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=eJHzyM45;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=amazon.de (client-ip=34.218.115.239; helo=pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com; envelope-from=prvs=808d0bda4=epetron@amazon.de; receiver=lists.ozlabs.org)
Received: from pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com [34.218.115.239])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtRzv5qSnz3bSn
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 05:46:19 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797878780; x=1829414780;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=UgNnw20ycZY9swDYdLkdxV9D3V0/UwQc6disCHHKDHM=;
  b=eJHzyM45R4d9RvHNPR3qqD5gxMLLc8s8Ikw4kXWz1B6eR3IYEpZOqx7S
   L+yf6TU/csk6ZNxT2rSCyYOqWYyAYAYHg4kB6hMgUg6GSYE2JZQN0FcgI
   9XMKSZRqs1mvho00zCZ21Ar5j/pMe8z/Iz5lZIzMxpXKJQ1Tb9h9OAjgD
   30TYU31+7hcPimorKxbGTs5Ldt5sRBDa8f9y29a7spX3Iec2os8nmwa8n
   xsM3cmiLhPIXvHrK53Th+2FC3wP7Cq1w5bXvRKNM6shxf+K3TTd/jrA0M
   rxu4ZAlM1hAtiSXkUaGw5n2+U/0EdlrSdwvt56KwCGIhNW7zqYxt6salz
   w==;
X-CSE-ConnectionGUID: IMdMrrVPQeaoXglJUjBvUg==
X-CSE-MsgGUID: PZ8bFg14TcG6ZVGnWg4pcw==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37435481"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 18:46:15 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:10533]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.62.218:2525] with esmtp (Farcaster)
 id abd08af3-9c52-4d73-b602-0ac4a1e379fc; Mon, 21 Dec 2026 18:46:15 +0000 (UTC)
X-Farcaster-Flow-ID: abd08af3-9c52-4d73-b602-0ac4a1e379fc
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 18:46:14 +0000
Received: from dev-dsk-epetron-n-1c-c320696c.eu-west-1.amazon.com
 (172.19.87.150) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Mon, 21 Dec 2026
 18:46:10 +0000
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
	<nh-open-source@amazon.com>, <stable+noautosel@kernel.org>
Subject: [PATCH 3/3] cpu/hotplug: Count the boot CPU once against maxcpus=
Date: Mon, 21 Dec 2026 18:33:54 +0000
Message-ID: <20261221183356.3433664-4-epetron@amazon.de>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261221183356.3433664-1-epetron@amazon.de>
References: <20261221183356.3433664-1-epetron@amazon.de>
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
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

maxcpus=N limits the kernel to N online CPUs at boot, the boot CPU
included. cpuhp_bringup_mask() counts each present CPU it visits, so
the boot CPU is counted only when the walk reaches it. When it is not
among the first N present CPUs, N + 1 CPUs come up.

The SMT-aware parallel path also subtracts num_online_cpus() after the
primary threads, which counts the boot CPU even when it is a secondary
thread. The remaining count can then underflow, and every secondary
thread comes up. The secondary walk can also count the boot CPU again,
and one CPU too few comes up.

On powerpc a kexec can start the next kernel on a CPU outside the
first N. On x86 the next kernel can boot on a secondary thread, for
example when /sys/kernel/reboot/cpu selects one.

Count the boot CPU once, in bringup_nonboot_cpus(), and skip online
CPUs in cpuhp_bringup_mask(). In the SMT-aware path, subtract only the
CPUs that came up.

Fixes: 18415f33e2ac ("cpu/hotplug: Allow "parallel" bringup up to CPUHP_BP_KICK_AP_STATE")
Fixes: 06c6796e0304 ("cpu/hotplug: Fix off by one in cpuhp_bringup_mask()")
Cc: <stable+noautosel@kernel.org> # needs patches 1 and 2 of this series
Signed-off-by: Evangelos Petrongonas <epetron@amazon.de>
---
This patch needs patches 1 and 2, see the cover letter. With it,
Will's "cpu/hotplug: Avoid trying to bring up CPUs that are already
online" from his arm64 parallel bringup series is no longer needed:
https://lore.kernel.org/all/20261009100738.31288-3-will@kernel.org/

Tested in QEMU. CPUs online after boot, before -> after:

x86_64 KVM guest, 8 CPUs (4 cores of 2 threads), kexec from CPU 1
(/sys/kernel/reboot/cpu set to 1). The next kernel boots on that
secondary thread and sees 7 CPUs.

  maxcpus=1    5 -> 1
  maxcpus=2    6 -> 2
  maxcpus=3    7 -> 3
  maxcpus=5    4 -> 5

pseries guest, 4 CPUs, kexec from CPU 0. The next kernel boots on
logical CPU 3.

  maxcpus=1    2 -> 1
  maxcpus=2    3 -> 2

An AI coding assistant helped with the development and testing of this
patch, under my supervision.

 kernel/cpu.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/kernel/cpu.c b/kernel/cpu.c
index 376d297a6292..a36c28b49d07 100644
--- a/kernel/cpu.c
+++ b/kernel/cpu.c
@@ -1766,7 +1766,8 @@ static void __init cpuhp_bringup_mask(const struct cpumask *mask, unsigned int n
 {
 	unsigned int cpu;
 
-	for_each_cpu(cpu, mask) {
+	/* Skip the boot CPU, the only CPU in @mask that can be online */
+	for_each_cpu_andnot(cpu, mask, cpu_online_mask) {
 		struct cpuhp_cpu_state *st = per_cpu_ptr(&cpuhp_state, cpu);
 
 		if (cpu_up(cpu, target) && can_rollback_cpu(st)) {
@@ -1831,6 +1832,7 @@ bool __weak arch_cpuhp_init_parallel_bringup(void)
 static bool __init cpuhp_bringup_cpus_parallel(unsigned int ncpus)
 {
 	const struct cpumask *mask = cpu_present_mask;
+	unsigned int online = num_online_cpus();
 
 	if (__cpuhp_parallel_bringup)
 		__cpuhp_parallel_bringup = arch_cpuhp_init_parallel_bringup();
@@ -1849,8 +1851,8 @@ static bool __init cpuhp_bringup_cpus_parallel(unsigned int ncpus)
 		cpumask_and(&tmp_mask, mask, pmask);
 		cpuhp_bringup_mask(&tmp_mask, ncpus, CPUHP_BP_KICK_AP);
 		cpuhp_bringup_mask(&tmp_mask, ncpus, CPUHP_ONLINE);
-		/* Account for the online CPUs */
-		ncpus -= num_online_cpus();
+		/* Account for the CPUs that came up */
+		ncpus -= num_online_cpus() - online;
 		if (!ncpus)
 			return true;
 		/* Create the mask for secondary CPUs */
@@ -1869,8 +1871,10 @@ static inline bool cpuhp_bringup_cpus_parallel(unsigned int ncpus) { return fals
 
 void __init bringup_nonboot_cpus(unsigned int max_cpus)
 {
-	if (!max_cpus)
+	/* The boot CPU is the only online CPU and counts against max_cpus */
+	if (max_cpus <= 1)
 		return;
+	max_cpus--;
 
 	/* Try parallel bringup optimization if enabled */
 	if (cpuhp_bringup_cpus_parallel(max_cpus))
-- 
2.50.1


