Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D7BE606A31A
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 22:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=nSPpTgV3
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtY405Rybz2yl0;
	Tue, 22 Dec 2026 09:35:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=35.155.198.111
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797878723;
	cv=none; b=R6LNHIJ9/oZeXG86ki6BeFKkk3OSgxGmGjFjWvssJRcSMLC03DtpZjLW+xbMymiG0bxzfjbRJex9AAitYyF8wUYl+0fHhHeKPUUsgdJZ9LY6AUKQDW63LAfGvHQSatSiull/BqK78w08Q5kLyLyosPn9QyVGc+h9xav0IPJBPX52P2nGQCe4fm3pgvn7f2QpWrTj5XnoGo88FBqruSe5l3eLvpHnIig9eOFqV88yECf3rdAyiwtFsxIdAq249xxDpKRuwIa/K7MqR7mI15grpSHkMuXuO5UeDm6SXwo6RrhsJf3EamJ6IF16vCCRW5IwsHeWfJlq5y31Bb/Y+bpjkg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797878723; c=relaxed/relaxed;
	bh=K6yzvZsaTr9N7YmXvOANOF8q7R7i40DMWWvxej2NYTs=;
	h=From:To:CC:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=U2PNcQrE992/MGWmFYuMAqXz59pYUQ0h23yeJ53QM25O/GZscrp6aNNkHdgCRBwcrCoAvX2vu2LD8wYyLY9K4IzaEpaXA6RB6tNmm5Oa/Rot0o6wSgi2DMjHvEfg/gm0ODOTXfQKXtnUlsarJv0161yMwRLOkob5jukCHHjkJbQfQE3YOSo52GNyIqemXR/QLoGx4Gb06LBV3BoKA/FBPX6qsbCGEbBb+Au6Mwajx3ezVda05YJorf87wPjvkH6POFy9Dsc52YCHXm0/13FDT/wCulpVDsKbUezU6III9l5298pRwwI40ll2XpAWSen4Sj6K6nSZQ1OdKcuPrHfM2Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de; dkim=pass (2048-bit key; unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=nSPpTgV3; dkim-atps=neutral; spf=pass (client-ip=35.155.198.111; helo=pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com; envelope-from=prvs=808d0bda4=epetron@amazon.de; receiver=lists.ozlabs.org) smtp.mailfrom=amazon.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=nSPpTgV3;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=amazon.de (client-ip=35.155.198.111; helo=pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com; envelope-from=prvs=808d0bda4=epetron@amazon.de; receiver=lists.ozlabs.org)
Received: from pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.155.198.111])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtRyp5Hwhz2xLm
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 05:45:22 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797878722; x=1829414722;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=K6yzvZsaTr9N7YmXvOANOF8q7R7i40DMWWvxej2NYTs=;
  b=nSPpTgV3SSUY+3JeGC5xaKJPnIAe+mowggSZI9UvQqLKKImx4kfkUQ6O
   2igrTdSN4kK73VnZVrK2fjTiagMyDXiJNROSFNtiJpkoL1ZYcX312P8pl
   KJf+DhdvmplFiLXavwcjAjmnyx5Y0P6AVCV3A+6e0+kv61uDmx4el6w4b
   iYdgVbSObuIY8NoTZQW+VNq6wVumQl6pB/R6hhW8pWaw7h/BZ64u/zWgr
   oGxOk6Gnxf2lD3h5wzFyzgF+3M+7z92YmSga+QMjOWbqI0CqpquUp2Q1q
   yMDQc2AgoZ1bQ12oKWLZ82Q3EWxkIe65X6rDg4xNI/kYPaRH3TU1GcaBw
   w==;
X-CSE-ConnectionGUID: CNlSssJjSiKzbOMvzNIXQw==
X-CSE-MsgGUID: ZAXAaz9WS16m1kob2/2oAQ==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37539111"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 18:45:18 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:10494]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.249:2525] with esmtp (Farcaster)
 id 681036bd-0a91-4c8a-b85c-e6b46d5098c3; Mon, 21 Dec 2026 18:45:17 +0000 (UTC)
X-Farcaster-Flow-ID: 681036bd-0a91-4c8a-b85c-e6b46d5098c3
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 18:45:17 +0000
Received: from dev-dsk-epetron-n-1c-c320696c.eu-west-1.amazon.com
 (172.19.87.150) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Mon, 21 Dec 2026
 18:45:12 +0000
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
Subject: [PATCH 1/3] sched/isolation: Stop guessing which CPUs maxcpus= brings up
Date: Mon, 21 Dec 2026 18:33:52 +0000
Message-ID: <20261221183356.3433664-2-epetron@amazon.de>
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
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

housekeeping_setup() has to leave at least one housekeeping CPU online
after boot. It assumes that the lowest present housekeeping CPU below
maxcpus= comes up. The SMT-aware parallel bringup starts the primary
threads first, so a secondary thread below maxcpus= can stay down.
When no housekeeping CPU is left online, tick_sched_do_timer() warns
that the timekeeping duty was dropped.

Only the boot CPU is certain to be online, so rely on it alone when
maxcpus= leaves present CPUs down. Under such a limit, nohz_full= and
isolcpus=nohz or managed_irq can no longer take the boot CPU out of
the housekeeping set. Otherwise accept any present housekeeping CPU.

Fixes: 257bf89d8412 ("sched/isolation: Fix boot crash when maxcpus < first housekeeping CPU")
Fixes: 185bccc79797 ("sched/isolation: Force housekeeping if isolcpus and nohz_full don't leave any")
Signed-off-by: Evangelos Petrongonas <epetron@amazon.de>
---
Tested on an x86_64 KVM guest with 4 CPUs (2 cores of 2 threads). The
kernel has CONFIG_SUSPEND and CONFIG_HIBERNATION off, because with
CONFIG_PM_SLEEP_SMP tick_nohz_init() takes the boot CPU out of
nohz_full= on x86 and the problem does not show.

  maxcpus=2 nohz_full=0,2
    before: CPUs 0 and 2 online, nohz_full=0,2 and
      WARNING: kernel/time/tick-sched.c:246 at tick_nohz_handler+0x14f/0x160
    after:  CPUs 0 and 2 online, nohz_full=2, no warning

  maxcpus=2 isolcpus=nohz,0,2
    same as above

An AI coding assistant helped with the development and testing of this
patch, under my supervision.

 kernel/sched/isolation.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/kernel/sched/isolation.c b/kernel/sched/isolation.c
index 428156c4b312..ac99fdc33181 100644
--- a/kernel/sched/isolation.c
+++ b/kernel/sched/isolation.c
@@ -236,11 +236,20 @@ static void __init housekeeping_setup_type(enum hk_type type,
 	RCU_INIT_POINTER(housekeeping.cpumasks[type], mask);
 }
 
+static const struct cpumask * __init housekeeping_boot_mask(unsigned int boot_cpu)
+{
+	/* Which CPUs maxcpus= brings up depends on the bringup path */
+	if (setup_max_cpus < num_present_cpus())
+		return cpumask_of(boot_cpu);
+	return cpu_present_mask;
+}
+
 static int __init housekeeping_setup(char *str, unsigned long flags)
 {
 	cpumask_var_t non_housekeeping_mask, housekeeping_staging;
 	unsigned int first_cpu;
 	int boot_cpu = smp_processor_id();
+	const struct cpumask *boot_mask = housekeeping_boot_mask(boot_cpu);
 	int err = 0;
 
 	if ((flags & HK_FLAG_KERNEL_NOISE) && !(housekeeping.flags & HK_FLAG_KERNEL_NOISE)) {
@@ -261,12 +270,12 @@ static int __init housekeeping_setup(char *str, unsigned long flags)
 	cpumask_andnot(housekeeping_staging,
 		       cpu_possible_mask, non_housekeeping_mask);
 
-	first_cpu = cpumask_first_and(cpu_present_mask, housekeeping_staging);
-	if (first_cpu >= nr_cpu_ids || first_cpu >= setup_max_cpus) {
+	first_cpu = cpumask_first_and(boot_mask, housekeeping_staging);
+	if (first_cpu >= nr_cpu_ids) {
 		__cpumask_set_cpu(boot_cpu, housekeeping_staging);
 		__cpumask_clear_cpu(boot_cpu, non_housekeeping_mask);
 		if (!housekeeping.flags) {
-			pr_warn("Housekeeping: must include one present CPU, using boot CPU:%d\n",
+			pr_warn("Housekeeping: must include one present CPU brought up at boot, using boot CPU:%d\n",
 				boot_cpu);
 		}
 	} else if ((flags & HK_FLAG_DOMAIN) &&
@@ -320,9 +329,9 @@ static int __init housekeeping_setup(char *str, unsigned long flags)
 		 */
 		iter_flags = flags & (HK_FLAG_KERNEL_NOISE | HK_FLAG_DOMAIN);
 		first_cpu = (type == HK_TYPE_MAX || !iter_flags) ? 0 :
-			    cpumask_first_and_and(cpu_present_mask,
+			    cpumask_first_and_and(boot_mask,
 						  housekeeping_staging, housekeeping_cpumask(type));
-		if (first_cpu >= min(nr_cpu_ids, setup_max_cpus)) {
+		if (first_cpu >= nr_cpu_ids) {
 			pr_warn("Housekeeping: must include one present CPU "
 				"neither in nohz_full= nor in isolcpus=domain, "
 				"ignoring setting %s\n", str);
-- 
2.50.1


