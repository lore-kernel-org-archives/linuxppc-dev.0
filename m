Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31159606A31A
	for <linuxppc-dev@archiver.kernel.org>; Fri, 25 Dec 2026 07:34:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fGsIV3ht
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jwcv73W2vz2ySY;
	Fri, 25 Dec 2026 18:34:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798184083;
	cv=none; b=FmuVBxfWn6fYJGzd1YIagzL2eFLY2/yvRJih70brKrs/H818vvStrsvRhsoqM4GNDUeBHmQDmenJ63H2YEymxqftEt/ASulL3PgZSJ7FHAXTgJKN2zQK0t12hr6oPOM+29fWfGTABVMhWzlgAAxdPNyd+3qWxVGTHvxRhYyzN1IvtKvO8iTTwYxEsbIDCSlEBhfXwn8K+QGlNxIJ9OTKypxY5hckMoYZ7P3DgOHtLEtLEVN9QSV9G6xYnSly4bk6mNdQSk9uqnmZA4sokVFUUDNi+NCehLTZrZyiOaNoLdj2oa0iaXX6UROsSSPrxwPwd4oEbiPOfcpreuNuJAYw0w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798184083; c=relaxed/relaxed;
	bh=NHyMvR4iVRNSPsOF0GFnQZZJP8jXB9jG6VVFGOnAoag=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=QGWH9TP1O3ABuSRL6wgmgDzi8RcAxE4GYT3uC39pMwHuxkq60spDOM7fJTiIwnAMzvmXcvgekFqeywAZbHcCD/oHl+9FnE0VGO3yodnoQ2EYX8+Vp/z+tcbg1DZXBAMJpdTtVaooQfwtli+o9cmkQZoPJ/fi5euVZdL8zj/pm1Pr2aa6/MghWD19KQEG1VB04eQhaF8VewOiJHi0+lNDLU+xtrGrgqAGHIiu+6AJBwAhbYxdrosl0LH2zKXX9vDu5erLo9IBZBvb0iFBpX5NvPiSp6Fao+blSX4r+L2HdHJVB8wEwTkRrogXpLy/Q1cVcC6fvbEANpkMYrDlQihddw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fGsIV3ht; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fGsIV3ht;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jwcv65RKdz2yMn
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 25 Dec 2026 18:34:42 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP40fdC000933;
	Fri, 25 Dec 2026 07:34:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=NHyMvR4iVRNSPsOF0
	GFnQZZJP8jXB9jG6VVFGOnAoag=; b=fGsIV3hte1eDBpnmuogiuzjJLNrime1PD
	h2/WxDbTLBoGeX066OtqcR1CLdPoLgENVKngjYQEvJBnXU9VOph6EWEZHrup2qgK
	/9Z1FTTKSvd4NP8NOjF45mHWvxXr8lwa4xevCJlZAI5z5TCCx98NYdLAYZ+wavpP
	bLtCoHEiBRHM/hesfsAErmoBLbeacNfkW/mUswtA9labEkzas5SQIqQvqPAhJXlT
	aNO9zSG/wmimpLdu90L7NisCn7l2RJuaU42xQ9QtCEI6QCbnJPGpNJMEMBfgxPee
	OkBvHfMbMHdcMNViZdyy9cG+IAKPa83eLwKIxBhtWtCbDsoYXxJeg==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jqeefwp4p-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 25 Dec 2026 07:34:34 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP44MLO4064315;
	Fri, 25 Dec 2026 07:34:33 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jrctgpqe3-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 25 Dec 2026 07:34:33 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BP7Xa3h24642278
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 25 Dec 2026 07:33:37 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8C1CC5805E;
	Fri, 25 Dec 2026 07:34:31 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EE4BB58056;
	Fri, 25 Dec 2026 07:34:26 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.87.153.152])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 25 Dec 2026 07:34:26 +0000 (GMT)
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
Subject: [PATCH v3 5/5] powerpc/pseries: Assign NUMA nodes when CPUs become present
Date: Fri, 25 Dec 2026 12:58:23 +0530
Message-ID: <20261225072818.125821-12-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261225072818.125821-7-srikar@linux.ibm.com>
References: <20261225072818.125821-7-srikar@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=d9NgWhjE c=1 sm=1 tr=0 ts=6b2e1c8a cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=DrYFBpLpyepU0ZEhJSUA:9
X-Proofpoint-ORIG-GUID: y3Cqhtl0--DxWSE92XfVnvC8VhxQ0jiw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAyOSBTYWx0ZWRfX6i995H/VZ1zq
 6Ls2bGfl87qmF18Y4Eaol8mfIEUncvSaIzQ1DA2Wq/czPdJjd5bQ87bIBn4dd1bbrPu4SJg6AC7
 sbj5CFn//wNv33uLs+QqkZdu17i11QwzBLSVhGNrXsjuFhVatwoA0nbyNVT4Gqvb3oce0kOKaBL
 V0C6LXtCsXisit2ignq4ibafJ8m7HhJCKVusPg93JDPUA1tmRjsAMnmVClUiF8oTbJQ7uUFqWI3
 YnxQqe8+JK/CYZXAc+k8mRZGW50rmERWQDiczSf7Uy+EpugctESKi1lsnl5ku5LRKUNHWezGg4N
 ZRmgVLeW+NL1FlTWwT1t7mQ45hQXU9u0k7tPraqCqmov76i9DV097e1q/CYU7SVMYv3kpwE/lhm
 jb5dnsqHO+KcEwbpvGvdf/4dXergPPa8kbWHfyDTxmU6Itnu3wyZQc0mgLvRLyPy6Ig17/TrLJh
 QJiXDkUHgwubxdWolnw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAyOSBTYWx0ZWRfXwyQ1mGHeSEtv
 5a2EMuTTPxf9zWHkwe0juyswX6Amt2+Bp1BUOH6rQGzMyR9JMKhkxensckWmVJ2dFzooZFtsxss
 8p2urCuWZGpLqQ4a3iIUg2YHuyz4qhI=
X-Proofpoint-GUID: 1tfW51NRk07PRou2HblqDoann_Voy487
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250029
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

Cc: "Nysal Jan K.A." <nysal@linux.ibm.com>
Fixes: d1099e2276df ("powerpc/pseries: Honour current SMT state when DLPAR onlining CPUs")
Reported-by: Samir Mulani <samir@linux.ibm.com>
Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
 arch/powerpc/mm/numa.c                       |  8 +-------
 arch/powerpc/platforms/pseries/hotplug-cpu.c | 17 ++++++++++-------
 2 files changed, 11 insertions(+), 14 deletions(-)

diff --git a/arch/powerpc/mm/numa.c b/arch/powerpc/mm/numa.c
index 4e9010bc92f1..b69ad3cdd091 100644
--- a/arch/powerpc/mm/numa.c
+++ b/arch/powerpc/mm/numa.c
@@ -1428,13 +1428,7 @@ static int topology_inited;
 
 int find_hwid_nid(int hwid)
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
index fb12b0782e49..dac2332eec71 100644
--- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
+++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
@@ -227,13 +227,17 @@ static int pseries_add_processor(struct device_node *np)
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
@@ -257,8 +261,9 @@ static int pseries_add_processor(struct device_node *np)
 
 	for_each_cpu(cpu, cpu_mask) {
 		BUG_ON(cpu_present(cpu));
-		set_cpu_present(cpu, true);
 		set_hard_smp_processor_id(cpu, be32_to_cpu(*intserv++));
+		set_cpu_numa_node(cpu, assigned_node);
+		set_cpu_present(cpu, true);
 	}
 
 	/* Record the newly used CPU ids for the associate node. */
@@ -384,7 +389,7 @@ static int dlpar_offline_cpu(struct device_node *dn)
 static int dlpar_online_cpu(struct device_node *dn)
 {
 	int rc = 0;
-	unsigned int cpu, nid;
+	unsigned int cpu;
 	int len, nthreads, i;
 	const __be32 *intserv;
 	u32 thread;
@@ -394,7 +399,6 @@ static int dlpar_online_cpu(struct device_node *dn)
 		return -EINVAL;
 
 	nthreads = len / sizeof(u32);
-	nid = find_hwid_nid(be32_to_cpu(intserv[0]));
 
 	cpu_maps_update_begin();
 	for (i = 0; i < nthreads; i++) {
@@ -411,7 +415,6 @@ static int dlpar_online_cpu(struct device_node *dn)
 			}
 
 			cpu_maps_update_done();
-			set_cpu_numa_node(cpu, nid);
 			rc = device_online(get_cpu_device(cpu));
 			if (rc) {
 				dlpar_offline_cpu(dn);
-- 
2.52.0


