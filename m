Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56553606A324
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 19:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Y3/uKVXL
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpnhM4F1Zz3c4P;
	Wed, 16 Dec 2026 06:50:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797364211;
	cv=none; b=Cia5nj27MtnOth1Y2nJzHk+YMRY9cec0IZ0Gdwnw20ZOfQ8hkPdJTP0S7E4VKMWIqZTSn75cDKzlu13XDpXS7+20vi20qAKEeFdjs3zUKWv5VDp98cwPEKQEN9oKLUICWJZv2mzTORnFt9PVH03HABbvl9LjcCXNlR1WE4+cNXc7HkgQPrdH7TtTrNcRtB0D1m2tsKmHUMVLkWbVli62DO8m4v5eJyqWMAAujb2rqftIbEXtRYE0mlgmlenHhKdzw8255rM67CA/G/ri5r+oLMg46UW0GE/BYcnLzAKpdHxdprPPU4VqrY+DXDDNdMyQDyTHLTJJsNIkPk8hxYFgmw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797364211; c=relaxed/relaxed;
	bh=vE0WpVZE/WBnfx/9WD2hu8SmNA55yUqLe9gxGKypkys=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=G0LgB4nbukdwRdZzSD/uzKXzFN/vEcorNnFS2Tz3FNTqTYNJtsD6YVEek3kGL4SagHI4oxBsNWrDgcydPcBhnuRSW+bCvofa6caRvNRmsGQq/WA+ReZ+jiKP8IPSaK38ygmWB0VqHjhCmP8tvZHJ5G9iIeTpT+GdRpy17UtBwR2IKLE9M9eYNy3ENwTt4ZZ37LGZ+P7i/SGtgTH9qqJyUKk4mRhBGJWLVzdNv1VUC5CuPplTEScKTwf1TnIXNzlIz10VqVFJZqnAsY2N/iSetQykZ5G/RP3uLoEy6MdaNViDfUiHRWsJFhHwAVq78+kc9YeNDuWzP1ysRcZEMYR8xg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Y3/uKVXL; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=amachhiw@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Y3/uKVXL;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=amachhiw@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpnhL3Zk2z3c2h
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 06:50:10 +1100 (AEDT)
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFH0bQL3677706;
	Tue, 15 Dec 2026 19:49:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=vE0WpVZE/WBnfx/9WD2hu8SmNA55yUqLe9gxGKypk
	ys=; b=Y3/uKVXLuIA6SrikYn2A7rlPvY1B9ZaP8pfyHI6hRbe7auVIpcSpF+jgp
	E5kEMl/JBAjltR+1cYLcFhOZBy4w+JkdtErEOjiKXHTl52ugbgKpvAMsTd0lxu8L
	Lq6rgIjc+ZNuSCdMxROaEurPIP9KOfrEhYrsWGoFvrwTCjk1xa3/yMp1W7/jBcMW
	Q0DJKwsNks9A6UplL5FKdYsY5X1XD1aPYOP9uv/d21fFPbP+rRWfCR4Jfl+1y0G7
	mvZ3auT5JALkXNRBdsE90/JrR5tn7l9ckH71yPi5wMrUd6hpQi75xZVVa4Hvdk0B
	LxJ4eG39u4W5ABiTBAtIES7Jp3gSg==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyemhtf4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 19:49:51 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFJk01L3889772;
	Tue, 15 Dec 2026 19:49:50 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3h36ft-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 19:49:50 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFJnn4I14877276
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 19:49:49 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 257685803F;
	Tue, 15 Dec 2026 19:49:49 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7BB1C5805A;
	Tue, 15 Dec 2026 19:49:45 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.29.62])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 19:49:45 +0000 (GMT)
From: Amit Machhiwal <amachhiw@linux.ibm.com>
To: Anna-Maria Behnsen <anna-maria@linutronix.de>,
        Frederic Weisbecker <frederic@kernel.org>,
        Thomas Gleixner <tglx@kernel.org>
Cc: Amit Machhiwal <amachhiw@linux.ibm.com>, linux-kernel@vger.kernel.org,
        linuxppc-dev@lists.ozlabs.org,
        Harsh Prateek Bora <harshpb@linux.ibm.com>,
        Anushree Mathur <anushree.mathur@linux.ibm.com>,
        Gautam Menghani <gautam@linux.ibm.com>, stable@vger.kernel.org
Subject: [PATCH] timers/migration: Size the hierarchy for uneven NUMA CPU distribution
Date: Wed, 16 Dec 2026 01:19:38 +0530
Message-ID: <20261215194938.27061-1-amachhiw@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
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
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NyBTYWx0ZWRfX9LUsdE4RaaA8
 864DGhOvB3W2rFFkBdGlCTh3ZIFDRkzjjVedMx0wkpBi1bNHYaE5ueljQAadYxGBqmPs/5ycPuh
 OSjXT7DteTHw3XL2VWFavs9y/lMqezc=
X-Proofpoint-GUID: d2wduEJCZo50h2B2F9BGRjBLTHMSKNmk
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b2199df cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=7FGrlDcDUbapXiNsixcA:9
X-Proofpoint-ORIG-GUID: d2wduEJCZo50h2B2F9BGRjBLTHMSKNmk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NyBTYWx0ZWRfX21kDiUk2Vyu5
 /P61dp3iFgt2tnuSDtETKm0bqh1uMJ0wJz87y2oBOr1Y5G4kRcaylgPrB3kWV93fd4yWPzYMiz8
 D/hlK0rvEYcoxfDr8/8XJ1qi7VWhTLiL9Fe0mXXFQ6qmrDjIKaW/diEtwuq15SMApIcdeM764ZH
 3D7tyPG11OZ7C960/tr98uSQXeNzrser6TfxhVxsdKMti6iWSmj56AffDBidrmJnCqDQSvUbcu3
 W3RYIuDK3Lsl0H0mtDcxTL+SRE2qBEtv92KIh8ww1eBAhC4bQzZodZ9qY0LdwRmExSnJzwWuIup
 zLZGb7R7ugfrBNepJCWq+PHfN37KfXu0MGdadNi/tkoqDzoS++QdWAjQsd4Tq9ha81Io1QimdxV
 NqlXRPEs5IAD6oF7hZoagoujVEmAX5ZrDQ9/zWxdNtBeHX4S4vwHZUfBGuxVjZKAD8vqynDpkFJ
 kpmNWP5EeyIyP6J91ww==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1011 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150077
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tmigr_init() computes the number of hierarchy levels once, at early
boot, from the number of possible CPUs and possible nodes.  It assumes
that CPUs are spread evenly across nodes: the node-local levels (cpulvl)
are sized for DIV_ROUND_UP(ncpus, nnodes) CPUs per node, and the levels
that connect the nodes (nodelvl) are sized from nnodes alone.

Groups below tmigr_crossnode_level are never shared between NUMA nodes,
so each node rounds up on its own and may leave a partially filled group
behind at every node-local level.  When nodes have different sizes, the
number of groups at the last node-local level can exceed what a single
crossnode group (TMIGR_CHILDREN_PER_GROUP children) can take, although
nnodes alone suggests that one level above is enough.

This was seen on a ppc64le KVM guest with 512 possible CPUs, 64 CPUs
online at boot and 8 NUMA nodes of very different sizes, when the guest
is grown to 512 CPUs with CPU hot-add.  The same topology fails the same
way on x86_64 (QEMU Q35, ACPI CPU hot-add), so this is not specific to
the architecture or the hotplug driver:

  node:  0  1  2  3    4    5   6    7
  CPUs:  8  8  8  8  169  101  99  111

  cpus_per_node = 64 -> cpulvl = 2, nodelvl = 1, 3 levels, crossnode = 2

but the topology needs 66 groups at level 0, 13 at level 1, 2 at level 2
and one root at level 3, which does not exist.  The single crossnode
group at level 2 takes 8 level-1 groups: one each for nodes 0-3, three
for node 4 and one for node 5.  CPU 265 is the 65th CPU of node 5, needs
a 9th level-1 group, and the setup runs out of levels in
tmigr_setup_groups():

  WARNING: kernel/time/timer_migration.c:1850 at tmigr_setup_groups+0x6d0/0x820
  Workqueue: pseries hotplug workqueue pseries_hp_work_fn
   tmigr_setup_groups+0x1a0/0x820
   tmigr_add_cpu+0xec/0x4f0
   tmigr_cpu_prepare+0x8c/0xd0
   cpuhp_invoke_callback+0x1e0/0xa00
   ...
   dlpar_online_cpu+0x210/0x290
   dlpar_cpu_add+0x218/0x660
  pseries-hotplug-cpu: Failed to online cpu PowerPC,POWER11, rc: -22,
  drc index: 10000109

The WARN_ON_ONCE(i >= tmigr_hierarchy_levels) fires and the function
returns -EINVAL from the CPUHP_TMIGR_PREPARE callback.  The CPU hotplug
operation fails, and so does every following CPU (265 to 511 here), so
the guest stays at 265 CPUs instead of the requested 512.  Kernels
without this check (added by commit 6c181b5667ee ("timers/migration:
Convert "while" loops to use "for"")) do not fail the CPU hotplug
operation: the hierarchy ends up with a second parentless top level
group.  Depending on the version this is reported by the single root
assertion added by commit 868c9037df62 ("timers/migration: Fix
off-by-one root mis-connection") and by a follow-up WARN in
__walk_groups(), as observed with a RHEL 10.2 guest, or not at all.

Fix this by sizing the crossnode levels from a bound on the number of
groups at the last node-local level instead of from nnodes.  Per-node
CPU counts are not available at this point, because CPUs that are
possible but not yet present have no meaningful node, so the bound can
only use ncpus and nnodes: ncpus divided by the number of CPUs a group
at that level can hold, rounded up, plus one partially filled group for
every node but one.

For the topology above this gives 4 levels (cpulvl = 2, nodelvl = 2).
For evenly distributed systems the tree built at runtime is unchanged,
because tmigr_setup_groups() stops at the first level with a single
group.  At most one level is added, which costs one more entry in
hier->level_list[] and in the temporary stack array.

The bound is conservative and not tight: it may allocate one level more
than strictly needed for some layouts.

Tested on KVM guests with the topology above, 64 CPUs at boot and
hot-add to 512 CPUs:

  ppc64le (v7.4-rc7)
    without this patch: "Timer migration: 3 hierarchy levels", WARN at
                        CPU 265 as above, nproc stops at 265
    with this patch:    "Timer migration: 4 hierarchy levels; 8 children
                        per group; 2 crossnode level", all 512 CPUs come
                        online, no warning in the kernel log

  x86_64, QEMU Q35 (v7.4-rc7)
    without this patch: 3 hierarchy levels, same WARN at line 1850 from
                        online_store(), nproc stops at 288 (nodes 0-7
                        have 8/8/8/8/128/64/64/0 CPUs online)
    with this patch:    4 hierarchy levels, all 512 CPUs come online,
                        no warning in the kernel log

Fixes: 7ee988770326 ("timers: Implement the hierarchical pull model")
Cc: stable@vger.kernel.org
Reported-by: Anushree Mathur <anushree.mathur@linux.ibm.com>
Signed-off-by: Amit Machhiwal <amachhiw@linux.ibm.com>
---
 kernel/time/timer_migration.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/kernel/time/timer_migration.c b/kernel/time/timer_migration.c
index f920e73fff51..d3903a7ecd1b 100644
--- a/kernel/time/timer_migration.c
+++ b/kernel/time/timer_migration.c
@@ -2109,7 +2109,7 @@ static int tmigr_cpu_prepare(unsigned int cpu)
 
 static int __init tmigr_init(void)
 {
-	unsigned int cpulvl, nodelvl, cpus_per_node;
+	unsigned int cpulvl, nodelvl, cpus_per_node, ngroups;
 	unsigned int nnodes = num_possible_nodes();
 	unsigned int ncpus = num_possible_cpus();
 	int ret = -ENOMEM;
@@ -2141,8 +2141,20 @@ static int __init tmigr_init(void)
 	cpulvl = DIV_ROUND_UP(order_base_2(cpus_per_node),
 			      ilog2(TMIGR_CHILDREN_PER_GROUP));
 
-	/* Calculate the extra levels to connect all nodes */
-	nodelvl = DIV_ROUND_UP(order_base_2(nnodes),
+	/*
+	 * Groups below the crossnode level are never shared between NUMA
+	 * nodes, so every node may leave one partially filled group behind at
+	 * the last node-local level. When the CPUs are not spread evenly, a
+	 * node can also need more groups than a single crossnode group can
+	 * take as children. Bound the number of groups at the last node-local
+	 * level and calculate the extra levels needed to connect them.
+	 */
+	ngroups = DIV_ROUND_UP(ncpus, 1U << (ilog2(TMIGR_CHILDREN_PER_GROUP) * cpulvl));
+	if (cpulvl)
+		ngroups += nnodes - 1;
+
+	/* Calculate the extra levels to connect all groups */
+	nodelvl = DIV_ROUND_UP(order_base_2(ngroups),
 			       ilog2(TMIGR_CHILDREN_PER_GROUP));
 
 	tmigr_hierarchy_levels = cpulvl + nodelvl;

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.54.0 (Apple Git-157)


