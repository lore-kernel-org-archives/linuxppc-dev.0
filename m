Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B52606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 06:40:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VEMQEeGU
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyRYH4g51z2yrC;
	Mon, 28 Dec 2026 17:40:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798440035;
	cv=none; b=iRHAmkyaALdog22FaCGTWs7ztXDE+OviLQWBfjinOzKhhSHhPkeL+1Vytq169YXDP+pB4h0ruvaCJpe2TxV5XZYbDkuLRCNW+EVSYOSxw6UzikNeyJSpSWw76CGqRvr/0k6gXA0yzy2m8weRFl7/5w/XJCntNualrwAeFVV4X8AO8O2DAOyn7LdZaDUZBNdSgX2aXg6ivbtyo2p8wQXxPxY1gNxkH54TCvqnmdJ2gNlfhE7/vARW1VR3xFPGjr0KshclEuV93IZTir3rDwIGKfinJ9ZuDjIJgr/v37xv2aUHhgm8Jf4gAmvdnFufkD/zK2T5mYl3OlIu2apESOEXZg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798440035; c=relaxed/relaxed;
	bh=LChoIgfQJQJwP2IOIfT/GKb4og9ZuzKgvfKxcR1mAUU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=aay2I4PiWATN/z80KPdU1Zqv4XG/m1ySDjGj0HOznxIOgA22Nnq3w24/5GRZyEcXwMMau5Vmbk8MLKhnf6b+z5ZAJvRn6H/1kY7ESG1YnukMVuAAwJpooC+XVkP+DfpYnPM3Pdhbz3jmL5ixnrlphlMkCeiR7CQaNWjqW4oLa3e+QQn219uRNiWjCF6YwCLY4CRuXtrhWyK/2eh8IX1oehTiW5Gq6+j5vtlzQdafuzhcHcaiwAK5Mx3nX1t0ZLapZDASIzNze9KK5XffnC9OIMt41sKRfZ1b3B8heifXTJek76j9ug3XPFyyYMbGPw4t5yiOjXwO3ggoTRQYHUE/Ew==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VEMQEeGU; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VEMQEeGU;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyRYG5TNrz30Vb
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 17:40:34 +1100 (AEDT)
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS40KkL2460008;
	Mon, 28 Dec 2026 06:40:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=LChoIgfQJQJwP2IOI
	fT/GKb4og9ZuzKgvfKxcR1mAUU=; b=VEMQEeGUaYy07xN0ab1pF9FNAHPd2bTNf
	y28UdsRQqm2EFA+E61KsE7nwaT1ktutWKkZ2yas+1jHtC5/L6/TDDVWH8WGn/e4G
	Bs/fv9zwECOyfikkU6R1zGqjQ8rrmynXo3xJ5mvlcbktsaluuWqLbZUwKF2SddVL
	1sGeKkf3AaTC186DY0jEuff7uTIBDlScNmoCFvZyXQIGFrayIu5NBvdSkqz2Eg/8
	BXiQdN1yayipzPz69x0rp5Kk1tCCwjTHybv3xvOpHdm/GOnQBYNPImvPSGE+Nz3x
	DhWVdbPm4eP4n5AkrnQVxGw4fn0EBqgbHNMNQ9d07CpLosy4LTzAA==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt58qwms7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 06:40:26 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3nK5B3949603;
	Mon, 28 Dec 2026 06:40:25 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jtt4fucpb-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 06:40:25 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BS6eO7N28377610
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 28 Dec 2026 06:40:24 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 926A358056;
	Mon, 28 Dec 2026 06:40:23 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9071D58052;
	Mon, 28 Dec 2026 06:40:10 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.52.181])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 28 Dec 2026 06:40:10 +0000 (GMT)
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
Subject: [PATCH v5 4/6] powerpc/numa: Support hardware IDs in VPHN lookups
Date: Mon, 28 Dec 2026 12:08:32 +0530
Message-ID: <20261228063829.755914-12-srikar@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyNCBTYWx0ZWRfX+QKL37Pza2V7
 t4nHQFUhn0BkvmwGx2s96H5d+TI/04gfK+oV9sq8/JbLpE7L4rmb7d0HqlGBOFlhEFjByp60Iy2
 nK3j64kX8MigJF7bOfyMT9D33LrHuz2E/8Ywr5XoRbIOEi9QHXnG/Zr7yDo/Gr86A/FrtTh9Zxq
 icYLRmAcSsv1PN2uLNBNWVNc80WTWYaPfzqJwvuHfbJQDKp6U5B0iB5JudOqo+vV144Z02gKlu5
 dDEbbr3OpxM96enCm/DHzJAF20fvTY+124mivXbhxxOrX3Wz/yVHcH4H/YxOQmZYQVUAXSfCrk1
 d9QZ+yS3k3hslBPaYaCFPQnYqREmlK3uVPS3GHdaiWdnovvfQw6vIaE6om2V89gEAZotBS/51+n
 TxzrURWnAOXIxjonf6fep0MabR6b60RHjs0Z5I8q4RBBcQnNy2ssf23BfkmRFrJFL0hbpeFAKnI
 KmGSjIVLpiGILTP4ZFw==
X-Authority-Analysis: v=2.4 cv=IuSL47/g c=1 sm=1 tr=0 ts=6b32045a cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=TgqsTEyopVsQgaWyogUA:9
X-Proofpoint-GUID: Pd1XqJPbL91vk79DoTDVdvZCDQqXC8Qh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyNCBTYWx0ZWRfX0nUwLjbL69cM
 j3nF2znnqGTuxs6B259Ta6kc9JAlzm3yw0whTmtO/k38sGLypPjuZ1ZikrsuQF5RlxKEBVrEIfu
 4ZUNSYZI6FfrG6K8AZwDHTJltD537OQ=
X-Proofpoint-ORIG-GUID: hoJVaDq2-F0AZrHvJ3qQRPHjEiAEdNEY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0
 spamscore=0 impostorscore=0 bulkscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280024
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allow callers to supply a hardware thread ID directly when one is
already available. Preserve the existing logical CPU ID behavior
for current callers.

This enables DLPAR CPU addition to determine NUMA associations using
the hardware IDs supplied by the interrupt-server property, without
first resolving them to logical CPU IDs.

Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
 arch/powerpc/mm/numa.c | 30 +++++++++++++++++-------------
 1 file changed, 17 insertions(+), 13 deletions(-)

diff --git a/arch/powerpc/mm/numa.c b/arch/powerpc/mm/numa.c
index f328013557d6..eedb430b6738 100644
--- a/arch/powerpc/mm/numa.c
+++ b/arch/powerpc/mm/numa.c
@@ -641,7 +641,7 @@ int of_drconf_to_nid_single(struct drmem_lmb *lmb)
 
 #ifdef CONFIG_PPC_SPLPAR
 
-static long vphn_get_associativity(unsigned long lcpu, __be32 *associativity)
+static long vphn_get_associativity(unsigned long cpu_or_hwid, __be32 *associativity, bool is_hwid)
 {
 	long rc, hwid;
 
@@ -657,10 +657,14 @@ static long vphn_get_associativity(unsigned long lcpu, __be32 *associativity)
 	if (!firmware_has_feature(FW_FEATURE_VPHN))
 		return -1;
 
-	if (cpu_to_phys_id)
-		hwid = cpu_to_phys_id[lcpu];
-	else
-		hwid = get_hard_smp_processor_id(lcpu);
+	if (is_hwid) {
+		hwid = cpu_or_hwid;
+	} else {
+		if (cpu_to_phys_id)
+			hwid = cpu_to_phys_id[cpu_or_hwid];
+		else
+			hwid = get_hard_smp_processor_id(cpu_or_hwid);
+	}
 
 	rc = hcall_vphn(hwid, VPHN_FLAG_VCPU, associativity);
 	if (rc == H_SUCCESS)
@@ -684,12 +688,12 @@ static long vphn_get_associativity(unsigned long lcpu, __be32 *associativity)
 	return rc;
 }
 
-static int vphn_get_nid(long lcpu)
+static int vphn_get_nid(long cpu_or_hwid, bool is_hwid)
 {
 	__be32 associativity[VPHN_ASSOC_BUFSIZE] = {0};
 
 
-	if (!vphn_get_associativity(lcpu, associativity))
+	if (!vphn_get_associativity(cpu_or_hwid, associativity, is_hwid))
 		return associativity_to_nid(associativity);
 
 	return NUMA_NO_NODE;
@@ -697,12 +701,12 @@ static int vphn_get_nid(long lcpu)
 }
 #else
 
-static long vphn_get_associativity(unsigned long lcpu, __be32 *associativity)
+static long vphn_get_associativity(unsigned long cpu_or_hwid, __be32 *associativity, bool is_hwid)
 {
 	return -1;
 }
 
-static int vphn_get_nid(long unused)
+static int vphn_get_nid(long unused, bool is_hwid)
 {
 	return NUMA_NO_NODE;
 }
@@ -737,7 +741,7 @@ static int numa_setup_cpu(unsigned long lcpu)
 		return nid;
 	}
 
-	nid = vphn_get_nid(lcpu);
+	nid = vphn_get_nid(lcpu, false);
 	if (nid != NUMA_NO_NODE)
 		goto out_present;
 
@@ -951,7 +955,7 @@ void __init process_cpu_associativity(bool first_pass)
 
 		if (vphn) {
 			memset(vphn_assoc, 0, VPHN_ASSOC_BUFSIZE * sizeof(__be32));
-			if (vphn_get_associativity(i, vphn_assoc) == 0)
+			if (vphn_get_associativity(i, vphn_assoc, false) == 0)
 				associativity = vphn_assoc;
 		}
 		if (!associativity) {
@@ -1424,7 +1428,7 @@ static int topology_inited;
 
 int find_cpu_nid(int cpu)
 {
-	int new_nid = vphn_get_nid(cpu);
+	int new_nid = vphn_get_nid(cpu, false);
 
 	if (new_nid < 0 || !node_possible(new_nid))
 		new_nid = first_online_node;
@@ -1456,7 +1460,7 @@ int cpu_to_coregroup_id(int cpu)
 		goto out;
 
 	if (firmware_has_feature(FW_FEATURE_VPHN)) {
-		if (vphn_get_associativity(cpu, tmp))
+		if (vphn_get_associativity(cpu, tmp, false))
 			goto out;
 	} else {
 		cpunode = of_get_cpu_node(cpu, NULL);
-- 
2.52.0


