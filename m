Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52DBD606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 26 Dec 2026 02:29:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=M0nV7nlb
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jx64P0fs1z3bt7;
	Sat, 26 Dec 2026 13:29:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798252165;
	cv=none; b=m0aY2t0QmFQ7l9urJNjhGncMglpwmodUUJriJG1jko3mokjFzt3n6n9K1gDYA66jkr7a9MXGTMiGosl+XPruSmZBjuwfYMd9DuLFNpocMQz8KguHXHH7TPZb7kCd907yvhGkqztxTPgLkp2T84tJpxpnMHfssFbqcTMSGup3hKqG0aE6UMNbPZun3dBVrZo3uAJcQ9gp75Zt88Xt+/NTxU3YhZ8YiK0y5XZhMsMU8UhcoEJph6xsSGo0vp0CuDxowwbqmIoHMqCchQ2sGOSZaq3+HMu7zkan0O4GLgQRqfrLNoWwM1kbzXU8Aq+dL+ckpkSj2IBVwn+TugzSjnjxBA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798252165; c=relaxed/relaxed;
	bh=3Rt3yAdSWHTWo6frn1C3Fggn8M5n0QLaQdqef6K6Yeo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=ClredPYvPHfR6xakV3rTpbXGOW/mYmLws7EBb5LWf3H+bcr/CNdb8rEjcdnImBm2HlA87ASG0LPPmpmsHn0WiWTjyyLZ3oUB9O7qakn0qKpjbYyRyc5E7x9SE2QNtqLsDv0smGMLqETq2DsJZygyq8/1vstg6tG0bPF/DWqgr5c5aYnpnEl0WI5Yu+m2LRMws5rDsEIilSng1czI9HOKWDCTJWkSOzOKsd8XRIG2jm7nlDPVERLush4YZS0vzqDi0ix2TpwiiVpsvzcyas2J3yxHpd0b636ohzkjYPBDZKc5Eg+7aLZW/zdo3lQO0hHjIGwcLjPn2LVQ5J7xWsW9ww==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=M0nV7nlb; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=M0nV7nlb;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jx64N1xy3z3bpM
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 26 Dec 2026 13:29:24 +1100 (AEDT)
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQ00HgS2349667;
	Sat, 26 Dec 2026 02:29:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=3Rt3yAdSWHTWo6frn
	1C3Fggn8M5n0QLaQdqef6K6Yeo=; b=M0nV7nlbkMiXbxowNWiCEKai1HroZbQRB
	pY7vCNk4zGeM0cM++pD6mLH86js3G8ZUPa9RLKpAw9BRTIhkYCB7NgVlMueMj84o
	vRx9lx45wrC80qV6rWSrgjQqZSVxE38LyirG3rZEBz00lmHq6ro1W8S7f/InYrMp
	a2duz3qMU6YcV52jhtJK+LCJG0RrFA/Mihx+IB50G2izfW90sBubtqsMJEtNUdjl
	qD1r6QL/DKZT768mUtfhHzj6bdSbHf2djJisLknh6EdCx5cCU7jP1V5D6X2CRbt0
	vJamwPO6FaD5kZUcw0/leHp5zCMIw3VfjKcCEHWFAHHH1SSFCBUiA==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmkuab0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 26 Dec 2026 02:29:14 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPNnM7t3359611;
	Sat, 26 Dec 2026 02:29:14 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jscrwbr33-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sat, 26 Dec 2026 02:29:14 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BQ2TCXu16056988
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sat, 26 Dec 2026 02:29:12 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 68E3E58056;
	Sat, 26 Dec 2026 02:29:12 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 08F5B58052;
	Sat, 26 Dec 2026 02:29:08 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.50.205])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sat, 26 Dec 2026 02:29:07 +0000 (GMT)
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
Subject: [PATCH v4 5/5] powerpc/pseries: Assign NUMA nodes when CPUs become present
Date: Sat, 26 Dec 2026 07:58:20 +0530
Message-ID: <20261226022815.250406-12-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261226022815.250406-7-srikar@linux.ibm.com>
References: <20261226022815.250406-7-srikar@linux.ibm.com>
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
X-Proofpoint-GUID: stgEt-E_RTQrOhJs71o9PsadnkQ4t0zm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDAwNyBTYWx0ZWRfX4lDwcqp3vbT8
 3u/YalOk5dchOKat0O8vBDVsgWpBlLVWhpMknPFPtVEpRBt6agJ20R6fWpVwRGUAWSB4lj70y5c
 D4Vol3dmXVtTSalcwk9Uuhl3Pze90yg=
X-Proofpoint-ORIG-GUID: 8rG0KZaEVPT27mETDRV7h_-0Nb2aRGcu
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2f267b cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=DrYFBpLpyepU0ZEhJSUA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDAwNyBTYWx0ZWRfX9FWJW543rCog
 LwF+6TbC0oD8g983iYGo5QbPviDAY21ZFJ9sFdL/fsyiWkN5oE3nDCyj3PCIK1V6whEXaXrmkaa
 +Od/eEvbdSLoQ+QZRJ0FJdu5M1CSRog7gYAppOEUN0T4ysl6jEN2TIHnuCJdFIgYpwse/bNTTtD
 9i9i1Mn4O1t6/4/gCK1J5rD9YHbWCHbJFyiZSt8I03ycEkobIkAVO/xwXsguvJe8PbQMgb0lSi5
 n3FCNQ47M0AtioWJ1nPemUbqp1/uDF0iLZDP2DtxlcInVmpBrQnPyxdzdS9BAQZC38NgEV0wEYg
 /3UgM6WXdD4a2Wr631nHIwnQMEQ9NXw7XeI1C1Nf2m3RDS5fJIo8vK/Awve2iKUKmCFjIwo8qhA
 anpLHA6RCt4D/iGfKQxN7PgdFRpmiHvPBbyU357o0MHZEVnsQaAR0hAQtVFjJ6RSJiz/gdK2llL
 KlmQl+VF7/0C9eCNslA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_07,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260007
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

Avoid accessing the interrupt-server property when it contains no
complete thread entries. Preserve the existing no-op behavior rather
than returning an error, since the processor-add error path does not
safely handle such failures.

Cc: "Nysal Jan K.A." <nysal@linux.ibm.com>
Fixes: d1099e2276df ("powerpc/pseries: Honour current SMT state when DLPAR onlining CPUs")
Reported-by: Samir Mulani <samir@linux.ibm.com>
Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
 arch/powerpc/mm/numa.c                       |  8 +------
 arch/powerpc/platforms/pseries/hotplug-cpu.c | 22 +++++++++++---------
 2 files changed, 13 insertions(+), 17 deletions(-)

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
index a0f41e34d75e..0887ee536c0e 100644
--- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
+++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
@@ -223,17 +223,23 @@ static int pseries_add_processor(struct device_node *np)
 		return 0;
 
 	nthreads = len / sizeof(u32);
+	if (!nthreads)
+		return 0;
 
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
@@ -257,8 +263,9 @@ static int pseries_add_processor(struct device_node *np)
 
 	for_each_cpu(cpu, cpu_mask) {
 		BUG_ON(cpu_present(cpu));
-		set_cpu_present(cpu, true);
 		set_hard_smp_processor_id(cpu, be32_to_cpu(*intserv++));
+		set_cpu_numa_node(cpu, assigned_node);
+		set_cpu_present(cpu, true);
 	}
 
 	/* Record the newly used CPU ids for the associate node. */
@@ -384,7 +391,7 @@ static int dlpar_offline_cpu(struct device_node *dn)
 static int dlpar_online_cpu(struct device_node *dn)
 {
 	int rc = 0;
-	unsigned int cpu, nid;
+	unsigned int cpu;
 	int len, nthreads, i;
 	const __be32 *intserv;
 	u32 thread;
@@ -394,10 +401,6 @@ static int dlpar_online_cpu(struct device_node *dn)
 		return -EINVAL;
 
 	nthreads = len / sizeof(u32);
-	if (!nthreads)
-		return -EINVAL;
-
-	nid = find_hwid_nid(be32_to_cpu(intserv[0]));
 
 	cpu_maps_update_begin();
 	for (i = 0; i < nthreads; i++) {
@@ -414,7 +417,6 @@ static int dlpar_online_cpu(struct device_node *dn)
 			}
 
 			cpu_maps_update_done();
-			set_cpu_numa_node(cpu, nid);
 			rc = device_online(get_cpu_device(cpu));
 			if (rc) {
 				dlpar_offline_cpu(dn);
-- 
2.52.0


