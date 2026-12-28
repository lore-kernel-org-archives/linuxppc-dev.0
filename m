Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47EF3606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 06:40:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jKPnmuob
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyRYb04Ltz3bYx;
	Mon, 28 Dec 2026 17:40:51 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798440050;
	cv=none; b=k9SPC6IUOnIvPGpir4mzPWLbH7We41k86yfmCRct1aMUQbqqXcEzESkpSzxd21F6Q8WIyWShTVojvUVO1GxDDn9C1H417RbwXpPg9tN0QWcAgr1Lr1xrIcTBNQwTV9mkEOL9nwyjGP1NSU4xCuWnEZLwdM2u1ocZlLY69ypbAdI8StW99h8s9RJhjqOEfDmK96mVrSrWS5lcjIUt2qQKIHgyCiUShq+pjnmwkPo8mz4n8M7CPUr2aa6x1+/Q9SGMQS50vGvHYEE/RGbL3Z/xq/NFskI36ft+5Bj4AKDDX+1XzNOUHhCEujm0OwjJaluDuliv/ff/9ueppxK8MJY96g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798440050; c=relaxed/relaxed;
	bh=qQiClVUSdMq0mv3BEKqgnavT6Sf5Um6r/B45dA3OZP0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=k7M2jqENM8PfwrZhtWubJMYftvHAtEjHXhSVsS2mXDbQgS9uoZHR883L3Rg1osViU2Vs816UgyA9NgLMrhSbAB1Il5XRZze0Thw2aoYxxTXdtf1UOk4d2FZEivq9fTLLk9SdBMUzFjHtUZ+GWSttYhQBmAdGf426YBRChDEx9aTUgNGYomGav9R124bRoQ4Wav6/B7mluIhvkcUZbaFQLFQspf85vyhaOmE6pQXXVYNo6FdFf7lJ+Df6F9MjsgX3cQ+u8DHKRmMV98EPmfjgK/Oz8/mosu8cVfNFBXi2Vv6GHGL2Hu02a19JRMnryCuCd/nPkm1a9ia3D4FwDFwskQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jKPnmuob; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jKPnmuob;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyRYZ0bZxz3090
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 17:40:49 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS40Uvx001122;
	Mon, 28 Dec 2026 06:40:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=qQiClVUSdMq0mv3BE
	KqgnavT6Sf5Um6r/B45dA3OZP0=; b=jKPnmuobSgUytuvHt7XmaOmCi+fASGcTk
	VeJNpL+DSzEAC+TugkcwF40RijZAevf+Yyt6+C60SDWiHeU9iKalPbPmjnWlYb35
	gM+vl2bwM0vxaHpkMuBDn5Mk05zntbKwAekzyELLJU+g+0QEOsWCx6P2/UkEHOYs
	F14DE+MbuiAnU8oeYH8zkwSbHcrk6x199QtMAg+MgsWGn4tQSZ/MlDc/C0MsrLIO
	PQql+LhV+XfSzP5gVR3FsTycWHXmbvCkdEwkX2T9td4oahEgYARvbTyXeWtC3iLU
	k43w3BbMSC9a0rTKV/5Bmo1LOe81iFJNypaR0YnfVM9jwsBfwQZRQ==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt533np08-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 06:40:41 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3nGaX831990;
	Mon, 28 Dec 2026 06:40:40 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jttkykarx-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 06:40:40 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BS6eddH7406226
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 28 Dec 2026 06:40:39 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AE81C5805E;
	Mon, 28 Dec 2026 06:40:39 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 887E858063;
	Mon, 28 Dec 2026 06:40:34 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.52.181])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 28 Dec 2026 06:40:34 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Srikar Dronamraju <srikar@linux.ibm.com>, Nysal Jan <nysal@linux.ibm.com>,
        Haren Myneni <haren@linux.ibm.com>, Samir Mulani <samir@linux.ibm.com>
Subject: [PATCH v5 6/6] powerpc/pseries: Assign NUMA nodes when CPUs become present
Date: Mon, 28 Dec 2026 12:08:34 +0530
Message-ID: <20261228063829.755914-14-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228063829.755914-8-srikar@linux.ibm.com>
References: <20261228063829.755914-8-srikar@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyNCBTYWx0ZWRfXyLqW+S+rUF0A
 bcGRG2A/dG7tK362GJ1PbM+LkDnNK25/4eRLpXRAjzlt2fHcEUWrem65M4pMIvbHVQIYZnUyLPd
 XHfr5MG/bzKTkpGPCum0tT53teH3tk0ZUjEBrrgy7/RGaPw2MyDKvXPx2p3lK8WiZdAdTr2hs21
 lQsAnaDPk6QtcXiA35XQZfYuJwbg0CSc3M+i8A58oDIIB9xj60lZ44mYRYcSLD4+3Wf/y2/dEI/
 FSDnvrDQZtv1uq2lHAzQHh1fQSkIetyzGz2yCXOfk/5G5WAynKocYia/IvuiEaBkFQd0ihusKt5
 xUI0lkZd5btB9qSPgZlyJaWAFpjNGUGk+X4ifGVK3U9gXnmb6Am8LXJ20DRQXo1uNRyu8rRqNE4
 ggS8bd7fhvGDatQC3Pf8Z826Q3MuqVRgnjWlnHiISsJqjV0BkZtzCU3yYIW4bDBRwdq4uFC2/DE
 Z4n/Ng8UJPaZSF3CHbQ==
X-Authority-Analysis: v=2.4 cv=cLF1IVeN c=1 sm=1 tr=0 ts=6b320469 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=CZEnhCCY8NAJVUiSj7AA:9
X-Proofpoint-GUID: aPkEnMWhtsWUt1Lr6uW2L6kUR5rFkhyH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyNCBTYWx0ZWRfX1AHGv6k5qkbV
 /+lO9wDeKMLEXwQimJx5wKxomht9HDNpTj0SEanhJVS3C9dD7Wb+ZnXAbS0HDUo9YNSBYr5WUHx
 c7+z1aUbHePty0MB3WmC4LiO5FDTO2k=
X-Proofpoint-ORIG-GUID: r6cUWwIl9Ut9sMjT1cxkpVJVbtW4XguD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 malwarescore=0
 phishscore=0 clxscore=1015 priorityscore=1501 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280024
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When CPUs are added through DLPAR while the system is running in a
lower SMT mode, only the threads permitted by the current SMT mode
are brought online. The remaining threads become present but stay
offline.

Since NUMA node assignment currently happens during CPU online,
these offline threads do not receive a CPU-to-node mapping. Raising
the SMT mode later fails to online them.

Determine the processor's NUMA node using VPHN and the first hardware
thread ID from its interrupt-server property, falling back to the
device-tree association when necessary.

Assign the resulting NUMA node to every newly present CPU before
applying the SMT restrictions. Use assigned_node to preserve the
existing CPU-ID allocation behavior when logical CPU IDs are reused
from another node.

The NUMA association determined during processor addition is used
for all threads, including those that remain offline. There is no
need to query VPHN again when individual threads are subsequently
brought online. If the kernel needs to track later changes to the
NUMA association, these can be handled through the existing topology
update mechanisms.

Initialize both the per-CPU NUMA node mapping and the NUMA CPU lookup
table when CPUs become present. This ensures that subsequent CPU
initialization uses the same NUMA association, including for threads
that remain offline under the current SMT mode.

Cc: "Nysal Jan K.A." <nysal@linux.ibm.com>
Fixes: d1099e2276df ("powerpc/pseries: Honour current SMT state when DLPAR onlining CPUs")
Reported-by: Samir Mulani <samir@linux.ibm.com>
Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
 arch/powerpc/mm/numa.c                       |  8 +-------
 arch/powerpc/platforms/pseries/hotplug-cpu.c | 20 +++++++++++---------
 2 files changed, 12 insertions(+), 16 deletions(-)

diff --git a/arch/powerpc/mm/numa.c b/arch/powerpc/mm/numa.c
index b169237336c3..0af49790a6b8 100644
--- a/arch/powerpc/mm/numa.c
+++ b/arch/powerpc/mm/numa.c
@@ -1428,13 +1428,7 @@ static int topology_inited;
 
 int find_hwid_nid(unsigned int hwid)
 {
-	int new_nid = vphn_get_nid(hwid, true);
-
-	if (new_nid < 0 || !node_possible(new_nid))
-		new_nid = first_online_node;
-
-	pr_debug("%s:%d hwid %d nid %d\n", __func__, __LINE__, hwid, new_nid);
-	return new_nid;
+	return vphn_get_nid(hwid, true);
 }
 
 static int topology_update_init(void)
diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/platforms/pseries/hotplug-cpu.c
index 7760506795b7..b467203ff0ed 100644
--- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
+++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
@@ -232,13 +232,17 @@ static int pseries_add_processor(struct device_node *np)
 	if (!alloc_cpumask_var(&cpu_mask, GFP_KERNEL))
 		return -ENOMEM;
 
+	node = find_hwid_nid(be32_to_cpu(intserv[0]));
+
 	/*
 	 * Fetch from the DT nodes read by dlpar_configure_connector() the NUMA
 	 * node id the added CPU belongs to.
 	 */
-	node = of_node_to_nid(np);
-	if (node < 0 || !node_possible(node))
-		node = first_online_node;
+	if (node < 0 || !node_possible(node)) {
+		node = of_node_to_nid(np);
+		if (node < 0 || !node_possible(node))
+			node = first_online_node;
+	}
 
 	BUG_ON(node == NUMA_NO_NODE);
 	assigned_node = node;
@@ -262,8 +266,10 @@ static int pseries_add_processor(struct device_node *np)
 
 	for_each_cpu(cpu, cpu_mask) {
 		BUG_ON(cpu_present(cpu));
-		set_cpu_present(cpu, true);
 		set_hard_smp_processor_id(cpu, be32_to_cpu(*intserv++));
+		update_numa_cpu_lookup_table(cpu, assigned_node);
+		set_cpu_numa_node(cpu, assigned_node);
+		set_cpu_present(cpu, true);
 	}
 
 	/* Record the newly used CPU ids for the associate node. */
@@ -401,7 +407,7 @@ static int dlpar_offline_cpu(struct device_node *dn)
 static int dlpar_online_cpu(struct device_node *dn)
 {
 	int rc = 0;
-	unsigned int cpu, nid;
+	unsigned int cpu;
 	int len, nthreads, i;
 	const __be32 *intserv;
 	u32 thread;
@@ -419,8 +425,6 @@ static int dlpar_online_cpu(struct device_node *dn)
 	if (!nthreads)
 		return -EINVAL;
 
-	nid = find_hwid_nid(be32_to_cpu(intserv[0]));
-
 	cpu_maps_update_begin();
 	for (i = 0; i < nthreads; i++) {
 		thread = be32_to_cpu(intserv[i]);
@@ -436,8 +440,6 @@ static int dlpar_online_cpu(struct device_node *dn)
 			}
 
 			cpu_maps_update_done();
-			update_numa_cpu_lookup_table(cpu, nid);
-			set_cpu_numa_node(cpu, nid);
 			rc = device_online(get_cpu_device(cpu));
 			if (rc) {
 				dlpar_offline_cpu(dn);
-- 
2.52.0


