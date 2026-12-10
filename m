Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C605B606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 05:52:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=r2DI6Vl2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlMKt1c3cz3byZ;
	Thu, 10 Dec 2026 16:52:18 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796881938;
	cv=none; b=DnJkSjb7WGDM/Cp1i2+nEn9zueWV7i4hU0pF0o9kvOijfMVM0qdMcnryVNTdBEUjoOZHj/eHXYm57rOVDkV62JJ2TVIfuAlEJ1Ua1B0myAN4L9me9iEIAH5QPuu3uqDOnczXCUYfob+is8r7S0jtYBm1ZZCN5Y5OEkOuEpqW0i0rHHsShZv8mgsXQUv01bOSByHXqn6C4gkzeqMBpWAJqtAxMLmo5Ww+eO1d+S0euMGrVaIzBtl90bVjIqcN3Tb4hu3pGD0kDaPgrTrXY7R+JS/xoB2XwcZbLVEJ21TSGvFy7JcalXZyFYVszk5qX5zs7Tl+w2MDXsIahMHjsUFuCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796881938; c=relaxed/relaxed;
	bh=TvN3rUm5QRqXv1MQ0NNveD0QkvjahvCYiRO0E8JMTSM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=S/fKS/kI9K+6uK5M8+8doBAhbICI0mr+eT9zducJI+230Ty/PGCB3xtPbFqVl3wcp4JuwZQye/sukU+1zML2nBMTo/j3watx65huLInd+GXLQrOgsK/mb/3Vsi5W6RuSKSIGFfaQpDJ7p5ep83UshDBpFn7VFtueGy2VWTbrQRkH+DYVSv1GLtjN48qB3VnvndiOhZERD3g9GVQ+k2xNKSwXrXFazESaN4yBqmQGQ21eIOeSEHqukoC2lMEsXTIySK+NgS99FOdrOazr5CnXdgjL8EqNmxuXZS3dnIIXCjP2MiIz8KEp19F6NddPP/J9NPdf90dZ4p4AqRer2d5ofA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=r2DI6Vl2; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=r2DI6Vl2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlMKs2b08z2xqL
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 16:52:17 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA5lgNL073367;
	Thu, 10 Dec 2026 05:52:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=TvN3rUm5QRqXv1MQ0
	NNveD0QkvjahvCYiRO0E8JMTSM=; b=r2DI6Vl2aJ9EmPUzqZksoDoRnoWQHtRlk
	PHErgVzCDLjo7ITu6jYNtkZKb/p36p5LcIhW+SJV02klETIEIjdHvS9j9+6QoSbk
	oc61fKVbto26DMOgv682/kFDjDYwB4GYkMJ/u8uZ8ofMteYEmAWYvSbVSuotCJ41
	wJaycDKs4VrGMmUaH151tm/XXy647n9TrpzZwGm3Igl3lRI5eSkmM5D7EsgtL2Vo
	BjyCyEeXgbfnBUPclT/IcpefoG/LVDrSK0apgTbai8iYNOGY2zoA0hIiOjue7Qpk
	W23pRoYzsy/zL2sfxlmYzWkqj5pZ3oaGSUgLCf1Y7a1/FcblL9rWQ==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43fthx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 05:52:09 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA1uuJ93210613;
	Thu, 10 Dec 2026 05:52:08 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jee288f83-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 05:52:08 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BA5q6VW11666162
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 05:52:06 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7C8DF58065;
	Thu, 10 Dec 2026 05:52:06 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7E9C95804B;
	Thu, 10 Dec 2026 05:52:02 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.87.157.173])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 05:52:02 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Ritesh Harjani <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Srikar Dronamraju <srikar@linux.ibm.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v2 7/7] powerpc/numa: Enable coregroup support for shared LPARs
Date: Thu, 10 Dec 2026 11:20:46 +0530
Message-ID: <20261210055039.876844-16-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210055039.876844-9-srikar@linux.ibm.com>
References: <20261210055039.876844-9-srikar@linux.ibm.com>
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
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfX4zCdUiCR9lMJ
 JTVhZJ6vK+18stoagMHHzVPPkn5j7ZXV7+jxZ31YddP3PFAt2vEdAInqrSWuuLZ3IrleOPP6Aca
 rwQmB+fiTyT5UQfKlC1vqJ9Koi0PKI0UTD54Z2TEoYr4nIkAS+QTQc9unHgnqMZiLLRhVGNbqgj
 GpIX+N87GM9+c5MCfxvyXQp8KOOEhpqV0mw5G5mcqSWjXrZ1waaRmdtyzyiHGIweexi7MsRbKYl
 NPIFU1a43A21HWHphP6BvAqTdkNIgUbyI8vdH5YrOAbFlsw/2iVBrupZuNPDT+pGQnTMvjOEjG5
 rzJz7gjmJIiN8GTkqbAirH5bnYjNfkIPLVWPgaAP7n6wMZy9eINvNUivkmJohhLranOI3PZEO+D
 WOLampaeDnYLVN5fvSSnxqV3gwqHEQ3VFtnOHYzD7R1ugYJqKAIz7hamPOcVRVl3Czq7p1/hS5Y
 oxHUIVrSHcoR+4TA6aQ==
X-Proofpoint-GUID: lZpKkmsKwLWwesRkhTbVOSzUoHzeahhZ
X-Proofpoint-ORIG-GUID: JL6Az0hJId5dVcaIMV-tKOlTWrDZRKup
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1a3e09 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=tUfRVj7VrWkZZO_ZVOMA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfX6Ziy3auc5DcD
 RGWTEkBnFKr7KVQQH6QoGtcm9pFHoXqhHx0iMlVwV5mgVMTmdtsWXcPBgwKUJMsLhT6nebwLtCy
 IdrW0pakyOj68Zsdt03sMaiQjXMh4IQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100021
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Coregroup support is currently disabled for shared LPARs even when the
associativity hierarchy contains the information required to identify
the coregroup level.

The associativity hierarchy differs between shared and dedicated LPARs.
For dedicated LPARs, the hierarchy must extend beyond
primary_domain_index + 1 to contain a coregroup level. Shared LPARs have
one fewer level, so a coregroup is available when the hierarchy extends
beyond primary_domain_index.

Here is lsprop output for ibm,associativity-reference-points on P10
system (or any other system that supports coregroup)
$ lsprop /proc/device-tree/rtas/ibm,associativity-reference-points
/proc/device-tree/rtas/ibm,associativity-reference-points
                 00000003 00000002

Here is lsprop output for ibm,associativity on dedicated LPAR.
$ lsprop /proc/device-tree/cpus/PowerPC\,POWER10@58/ibm\,associativity
/proc/device-tree/cpus/PowerPC,POWER10@58/ibm,associativity
                 00000005 00000000 00000000 00000003 00000007 0000003b

Do note, ibm,associativity property is not exposed on shared LPARs at
this time.

Remove the unconditional exclusion of shared processors from coregroup
support and use the appropriate hierarchy when detecting a coregroup
level. Read the coregroup ID from the associativity level immediately
following the primary NUMA domain. If no distinct coregroup ID is
available, fall back to the core ID.

The processor sharing mode is not known when NUMA properties are
initially parsed and is determined later in pSeries_setup_arch().
Therefore, initially process CPU associativity using the existing
dedicated-LPAR interpretation and reprocess it after shared processor
mode is known. During the second pass, only reevaluate coregroup
information and avoid repeating NUMA node and distance initialization.

This allows coregroup topology to be enabled on shared LPARs when the
required associativity information is available.

Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
Changes in v2:
- Updated changelog to give sample output of associativity properties
- Add __init tag to process_cpu_associativity
- Correct a check for nr_cpu_ids
- Moved declaration of tmp to function scope.

 arch/powerpc/include/asm/topology.h    |  2 ++
 arch/powerpc/kernel/smp.c              |  4 ---
 arch/powerpc/mm/numa.c                 | 38 ++++++++++++++------------
 arch/powerpc/platforms/pseries/setup.c |  6 ++++
 4 files changed, 28 insertions(+), 22 deletions(-)

diff --git a/arch/powerpc/include/asm/topology.h b/arch/powerpc/include/asm/topology.h
index 02c3c9ab3ea9..ef2a280ebcae 100644
--- a/arch/powerpc/include/asm/topology.h
+++ b/arch/powerpc/include/asm/topology.h
@@ -67,6 +67,7 @@ int of_drconf_to_nid_single(struct drmem_lmb *lmb);
 void update_numa_distance(struct device_node *node);
 
 extern void map_cpu_to_node(int cpu, int node);
+void __init process_cpu_associativity(bool first_pass);
 #ifdef CONFIG_HOTPLUG_CPU
 extern void unmap_cpu_from_node(unsigned long cpu);
 #endif /* CONFIG_HOTPLUG_CPU */
@@ -104,6 +105,7 @@ static inline void update_numa_distance(struct device_node *node) {}
 
 #ifdef CONFIG_SMP
 static inline void map_cpu_to_node(int cpu, int node) {}
+static inline void process_cpu_associativity(bool first_pass) {}
 #ifdef CONFIG_HOTPLUG_CPU
 static inline void unmap_cpu_from_node(unsigned long cpu) {}
 #endif /* CONFIG_HOTPLUG_CPU */
diff --git a/arch/powerpc/kernel/smp.c b/arch/powerpc/kernel/smp.c
index 58824f5f4c80..f96eff1d8648 100644
--- a/arch/powerpc/kernel/smp.c
+++ b/arch/powerpc/kernel/smp.c
@@ -1054,10 +1054,6 @@ struct cpumask *cpu_coregroup_mask(int cpu)
 
 static bool has_coregroup_support(void)
 {
-	/* Coregroup identification not available on shared systems */
-	if (is_shared_processor())
-		return 0;
-
 	return coregroup_enabled;
 }
 
diff --git a/arch/powerpc/mm/numa.c b/arch/powerpc/mm/numa.c
index 2993e9f96a2b..489f9cbc0b76 100644
--- a/arch/powerpc/mm/numa.c
+++ b/arch/powerpc/mm/numa.c
@@ -906,12 +906,15 @@ static int __init numa_setup_drmem_lmb(struct drmem_lmb *lmb,
 }
 
 /*
- * Coregroup info is present in associativity property just after
- * primary_domain_index. In dedicated LPARs, coregroup info is present only
- * if primary_domain_index is third from the last or earlier.
+ * Coregroup information follows the primary NUMA domain in the
+ * associativity hierarchy. Shared LPARs have one fewer associativity
+ * level than dedicated LPARs.
  */
 static inline bool has_coregroup_level(int index)
 {
+	if (is_shared_processor())
+		return index > primary_domain_index;
+
 	return index > primary_domain_index + 1;
 }
 
@@ -934,7 +937,7 @@ static int detect_and_enable_coregroup(const __be32 *associativity, int index)
 	return -1;
 }
 
-static void __init process_cpu_associativity(void)
+void __init process_cpu_associativity(bool first_pass)
 {
 	bool vphn = firmware_has_feature(FW_FEATURE_VPHN);
 	unsigned long i;
@@ -964,7 +967,7 @@ static void __init process_cpu_associativity(void)
 		}
 		if (associativity) {
 			index = detect_and_enable_coregroup(associativity, index);
-			if (numa_enabled) {
+			if (first_pass && numa_enabled) {
 				nid = associativity_to_nid(associativity);
 				initialize_form1_numa_distance(associativity);
 			}
@@ -973,7 +976,7 @@ static void __init process_cpu_associativity(void)
 			of_node_put(cpu_node);
 
 		/* node_set_online() is an UB if 'nid' is negative */
-		if (likely(nid >= 0))
+		if (first_pass && likely(nid >= 0))
 			node_set_online(nid);
 	}
 }
@@ -1008,7 +1011,7 @@ static int __init parse_numa_properties(void)
 	 * init, we need to know the node ids now. This is because
 	 * each node to be onlined must have NODE_DATA etc backing it.
 	 */
-	process_cpu_associativity();
+	process_cpu_associativity(true);
 
 	if (numa_enabled == 0) {
 		pr_warn("disabled by user\n");
@@ -1451,25 +1454,21 @@ device_initcall(topology_update_init);
 
 int cpu_to_coregroup_id(int cpu)
 {
-	int coregroup_id = cpu_to_core_id(cpu);
 	struct device_node *cpunode = NULL;
-	const __be32 *associativity;
-	int index;
+	__be32 tmp[VPHN_ASSOC_BUFSIZE] = {0};
+	const __be32 *associativity = tmp;
+	int index, coregroup_id;
 
-	if (cpu < 0 || cpu > nr_cpu_ids)
+	if (cpu < 0 || cpu >= nr_cpu_ids)
 		return -1;
 
+	coregroup_id = cpu_to_core_id(cpu);
 	if (!coregroup_enabled)
 		goto out;
 
 	if (firmware_has_feature(FW_FEATURE_VPHN)) {
-		__be32 tmp[VPHN_ASSOC_BUFSIZE] = {0};
-
 		if (vphn_get_associativity(cpu, tmp))
 			goto out;
-
-		associativity = tmp;
-
 	} else {
 		cpunode = of_get_cpu_node(cpu, NULL);
 		if (!cpunode)
@@ -1481,12 +1480,15 @@ int cpu_to_coregroup_id(int cpu)
 		goto out;
 
 	index = of_read_number(associativity, 1);
-	if (index > primary_domain_index + 1)
-		coregroup_id = of_read_number(&associativity[index - 1], 1);
+	if (has_coregroup_level(index))
+		coregroup_id = (int)of_read_number(&associativity[primary_domain_index + 1], 1);
 
 out:
 	if (cpunode)
 		of_node_put(cpunode);
 
+	if (coregroup_id == -1)
+		return cpu_to_core_id(cpu);
+
 	return coregroup_id;
 }
diff --git a/arch/powerpc/platforms/pseries/setup.c b/arch/powerpc/platforms/pseries/setup.c
index c181df4dec70..05d1d329bac7 100644
--- a/arch/powerpc/platforms/pseries/setup.c
+++ b/arch/powerpc/platforms/pseries/setup.c
@@ -874,6 +874,12 @@ static void __init pSeries_setup_arch(void)
 
 		if (lppaca_shared_proc()) {
 			static_branch_enable(&shared_processor);
+
+			/*
+			 * Reprocess CPU associativity now that the shared
+			 * LPAR hierarchy can be interpreted correctly.
+			 */
+			process_cpu_associativity(false);
 			pv_spinlocks_init();
 #ifdef CONFIG_PARAVIRT_TIME_ACCOUNTING
 			static_branch_inc(&paravirt_steal_enabled);
-- 
2.52.0


