Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FD99606A31A
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 22:35:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=EFJy6tPN
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtY433dGcz30Wd;
	Tue, 22 Dec 2026 09:35:15 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=52.13.214.179
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797878751;
	cv=none; b=LV3/nRbZyMs/C96N6aR6VHw5Wb3wr7IiLMaThmMLNTuSjlH6n6Bb5HdNkHJ97GhaZgb9AkRlPgcaBI2e3YBO4ZYUjMgjLv00hg7CgUhzLdiG4/UBjz84gEHufSct/MiWtoyycBjFLG9NEv6u9Rq7PrvEMfzVAfccyEr8CHsj0ZISc2oW9FNe2UBzyR0g8mWpzHMfsvF7A8vcaHk7yhtbWgAHvYSRhGyFoTzIRKcqTWrujNWEf63/yDOzk8E0w6OD4xvesMJO9UdSS9tDjEE0ngCmdSfdQBORMd1RhY4Cyi5gySlgMW7KdLkou+NoOjYHmDolgkF9dW4GuunoCZoowA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797878751; c=relaxed/relaxed;
	bh=ntIgygCyMjTzLxrnrwemTmFRBEVKbZVsRq3zBu9ELKw=;
	h=From:To:CC:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=kAtNMuDjqp7bZYxd6hYP73JiWbrPMadC7aWsw5wYzBPUCEJ4oA38wQErQMFeX+sqObvDWbed8dLD8zjxI3RB1Ug2eQzKJkSLbk2gEp8a+ZGTAp+TBgS7+k8hzCO3mAgd2Q+IXJK2uGpdcOSO31ps6t1H9KYGN0PhARL0PWmvJYWqW26JGv8JKV7N4PU3YG08MOnarPJjFU0ZGQVs0s2ACxPHafCeMcxnJK8NQED3yzW1tdGDWTX5kVO2ZxdwZ115X0CRdbuUlu4Rb+bHU2VvYfOPqqeQE2W+Hy/SIbK2CW3zAlSc46m/CxcEmUTHRv4pn/ugT6EALBfzSz316PPqBw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de; dkim=pass (2048-bit key; unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=EFJy6tPN; dkim-atps=neutral; spf=pass (client-ip=52.13.214.179; helo=pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com; envelope-from=prvs=808d0bda4=epetron@amazon.de; receiver=lists.ozlabs.org) smtp.mailfrom=amazon.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=EFJy6tPN;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=amazon.de (client-ip=52.13.214.179; helo=pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com; envelope-from=prvs=808d0bda4=epetron@amazon.de; receiver=lists.ozlabs.org)
Received: from pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.13.214.179])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtRzL5cWWz3bSn
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 05:45:50 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797878751; x=1829414751;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=ntIgygCyMjTzLxrnrwemTmFRBEVKbZVsRq3zBu9ELKw=;
  b=EFJy6tPNmCuFn2FKG4xVrvt5bNRXZK8WB0CdW8CrjqYswvDTxvexSUtl
   cmSpQVRmI16juNfY6gVsxZCSfP7KBAsgDcynLN3xZfmgI9Wmtl4pOb0Pe
   17FCFAj50GXbd0UHAikuvuEU+8BRq/iNjdCC/mBCSUJIzIFkCqZZgesYJ
   dI256DMpQf1qw3ZGF0DX1i/I9tQ5G9r49kZT6cwYzUmHMuurXGI8k0uyt
   0lTWtu7as+lGSybq0G+TjfJBXmIklYVCp7r6zmdLkDLDmyqD/8K0tPdDq
   eR4isoEVm0PrWZbDyEoA5cOUK9lDOFu5OoqNf3YQCIQcaHZrxnNppENpk
   A==;
X-CSE-ConnectionGUID: 6HNNKOGmSTSoe24KS3ikKA==
X-CSE-MsgGUID: LnfNPT8hS+WF1/CONuxr2A==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37581202"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 18:45:46 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:12600]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.11.172:2525] with esmtp (Farcaster)
 id 5e3eb45d-f45f-4d4c-9afb-1dd77f9cc5e6; Mon, 21 Dec 2026 18:45:46 +0000 (UTC)
X-Farcaster-Flow-ID: 5e3eb45d-f45f-4d4c-9afb-1dd77f9cc5e6
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 18:45:45 +0000
Received: from dev-dsk-epetron-n-1c-c320696c.eu-west-1.amazon.com
 (172.19.87.150) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Mon, 21 Dec 2026
 18:45:41 +0000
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
Subject: [PATCH 2/3] powerpc/powernv: Stop deriving the started CPUs from maxcpus=
Date: Mon, 21 Dec 2026 18:33:53 +0000
Message-ID: <20261221183356.3433664-3-epetron@amazon.de>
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
X-ClientProxiedBy: EX19D031UWC002.ant.amazon.com (10.13.139.212) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

subcore_init() unsplits the POWER8 cores at boot, which needs every
thread of a core. It assumes that maxcpus=N started CPUs 0 to N - 1:
it runs only when N is a multiple of threads_per_core, and
cpu_update_split_mode() waits for every present CPU below N.

The boot CPU can be outside the first N, for example after a kexec,
and its core is then started only in part. When the boot CPU is
thread 0 of that core, wait_for_sync_step() waits for siblings that
were never started. Once the boot CPU is counted against N, CPU N - 1
also stays down and cpu_update_split_mode() waits for it. Either way
the boot hangs.

Use cpu_start in the paca, which is set when a CPU is started and
never cleared on powernv. Unsplit and create subcores_per_core only
when each core was started in full or not at all, and wait only for
started CPUs.

Fixes: e2186023f2d8 ("powerpc/powernv: Add support for POWER8 split core on powernv")
Signed-off-by: Evangelos Petrongonas <epetron@amazon.de>
---
Tested in QEMU powernv8 with 2 cores of 8 threads and maxcpus=8.
"No patch" is v7.4-rc6 plus the commit that patch 1 applies on top of.

  kexec from CPU 0, next kernel boots on CPU 8, thread 0 of its core
    no patch:            9 CPUs come up, hangs in subcore_init()
    patches 1 and 3:     8 CPUs come up, hangs in subcore_init()
    patches 1 and 2:     CPUs 0-8 online, no subcores_per_core
    patches 1, 2 and 3:  CPUs 0-6,8 online, no subcores_per_core

  kexec from CPU 1, next kernel boots on CPU 9
    no patch:            CPUs 0-7,9 online, subcores_per_core=1
    patches 1 and 3:     8 CPUs come up, hangs in subcore_init()
    patches 1, 2 and 3:  CPUs 0-6,9 online, no subcores_per_core

  kexec from CPU 8, next kernel boots on CPU 0
    no patch:            CPUs 0-7 online, subcores_per_core=1
    patches 1, 2 and 3:  CPUs 0-7 online, subcores_per_core=1

Cold boots ran with no patch and with patches 1, 2 and 3. They give the
results of the first case when skiboot starts Linux on the second core,
and those of the last case when it starts it on the first core. 4 cores
of 2 threads with maxcpus=2 give the same pattern. Without maxcpus=,
patches 1, 2 and 3 bring up all 16 CPUs and subcores_per_core is 1.

An AI coding assistant helped with the development and testing of this
patch, under my supervision.

 arch/powerpc/platforms/powernv/subcore.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/arch/powerpc/platforms/powernv/subcore.c b/arch/powerpc/platforms/powernv/subcore.c
index f7668ef1ac1f..0210a1fe297a 100644
--- a/arch/powerpc/platforms/powernv/subcore.c
+++ b/arch/powerpc/platforms/powernv/subcore.c
@@ -315,8 +315,8 @@ static int cpu_update_split_mode(void *data)
 	if (this_cpu_ptr(&split_state)->master) {
 		/* Wait for all cpus to finish before we touch subcores_per_core */
 		for_each_present_cpu(cpu) {
-			if (cpu >= setup_max_cpus)
-				break;
+			if (!paca_ptrs[cpu]->cpu_start)
+				continue;
 
 			while(per_cpu(split_state, cpu).step < SYNC_STEP_FINISHED)
 				barrier();
@@ -420,7 +420,7 @@ static int subcore_init(void)
 {
 	struct device *dev_root;
 	unsigned pvr_ver;
-	int rc = 0;
+	int cpu, rc = 0;
 
 	pvr_ver = PVR_VER(mfspr(SPRN_PVR));
 
@@ -431,11 +431,15 @@ static int subcore_init(void)
 		return 0;
 
 	/*
-	 * We need all threads in a core to be present to split/unsplit so
-         * continue only if max_cpus are aligned to threads_per_core.
+	 * We need all threads in a core to be started to split/unsplit so
+	 * continue only if each core was started in full or not at all.
+	 * cpu_start is set when a CPU is started and never cleared.
 	 */
-	if (setup_max_cpus % threads_per_core)
-		return 0;
+	for_each_present_cpu(cpu) {
+		if (paca_ptrs[cpu]->cpu_start !=
+		    paca_ptrs[cpu_first_thread_sibling(cpu)]->cpu_start)
+			return 0;
+	}
 
 	BUG_ON(!alloc_cpumask_var(&cpu_offline_mask, GFP_KERNEL));
 
-- 
2.50.1


