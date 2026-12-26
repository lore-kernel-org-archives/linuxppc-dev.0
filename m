Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5AA8606A320
	for <linuxppc-dev@archiver.kernel.org>; Sat, 26 Dec 2026 02:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Ivwf10mP
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jx64D2tvbz30Wg;
	Sat, 26 Dec 2026 13:29:16 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798252156;
	cv=none; b=EBEbUF5ksjsFQq7CqhIVccK0fdDHn8MZmgQG/mtQYoDmsnkSGDdnTRcG7yDzmz4b8lROJc7gc4Usd5iIY8rRc79icd/h2fDksg1FWqwHz6vmIacl59bvE654SIyu9y/H28b4HsySCOsNGj3VVi416h0kEdkAlC3i/e3WF2ZbczZ9aELdCniYBJVUxLcEzpZ06WNLfpw4auNERr+0E+xLK5UqI1QjwbjT67hmJDasWBoADP7peIXUc7gjVW8pdHjYYVomKFIpemji4grnESo8YKpEBaXAjqBmhy/NNKyoxyb4Gl/zQcPP3m2nqAbHmHEjsvWv0QlpMcNfO5OQPZwYrA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798252156; c=relaxed/relaxed;
	bh=LChoIgfQJQJwP2IOIfT/GKb4og9ZuzKgvfKxcR1mAUU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=gCdui90ZPDP7E8KQGaEXZwekIOM3u+62xLWqlGBJHJdQu4kl4RtmOPdfSbLRkxKOGFyuIm0HlxocD/VaZHFANqEOA9/yrv4W8bxw0izoyXVgJLOlK+EQa4BPjmZZ2HCW3vHWrQHtzdDXdJUFwZGhNnX1myltkE2so2ZTGpSq6TPKEUy8PxAfnTLidR+owJx55P9DO2fmaGy+h5+8OU2/s+ydfE0YLiGHSBRnmW0VUW6wStv3BvNlBpfx0j7YVDDCYBgD48fPzv5d8tA7EKCxw2NtD5g444gJEnS1KpMZBxoTCEHbyQFL+eo6hnLZlQTqHfNNC3/zYwwrKbeMj4CJFA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Ivwf10mP; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Ivwf10mP;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jx64C5Wpkz30WT
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 26 Dec 2026 13:29:15 +1100 (AEDT)
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQ00WDv730045;
	Sat, 26 Dec 2026 02:29:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=LChoIgfQJQJwP2IOI
	fT/GKb4og9ZuzKgvfKxcR1mAUU=; b=Ivwf10mP/5/ryKdbEvymg+DYIcCMvz5c1
	id6Q6ZjUPnWVCuouNscT6A2IFKlmolmcMW9jVQUgO95RyK/0fSjaVQEY+gX2Y+Wv
	7lMdd6MpSntHrX2KLzyINhamtsKrQvRSaSIbY2Oylh6CU5y24R+jheXz/4/LgSVJ
	/EHHkEmpKp3X3QrBcMjbqHvbbk071bu4aTpahjz7bTPm+hmcEddbaPyRmOdJFl4J
	uHjkSqUt9xdtToGd3i9j2Kx9ZTJTBlkFeR/esQMx9xRCXu3FU9nRN7oooU2q2nHV
	/97nWmiwhUz4Ql3Pni20/V+M5jNTHAtXj8a8PEc20GezYy0Yk1c7A==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpmkxbc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 26 Dec 2026 02:29:03 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPNnKuK1116430;
	Sat, 26 Dec 2026 02:29:02 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jrctgsa12-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sat, 26 Dec 2026 02:29:02 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BQ2T1ih27263704
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sat, 26 Dec 2026 02:29:01 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0E2D95805E;
	Sat, 26 Dec 2026 02:29:01 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A475958052;
	Sat, 26 Dec 2026 02:28:56 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.50.205])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sat, 26 Dec 2026 02:28:56 +0000 (GMT)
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
Subject: [PATCH v4 3/5] powerpc/numa: Support hardware IDs in VPHN lookups
Date: Sat, 26 Dec 2026 07:58:18 +0530
Message-ID: <20261226022815.250406-10-srikar@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDAwNyBTYWx0ZWRfX3flI7rKRfixC
 yeiKu6TE/+cFDgNK8X/Y+g47GtCQrlbGW6yMPRP0Zl3cVgtCVf9RNEgqwb4HB/1tAg/9vwxPI9K
 plWD4143Z5xsXPkhuMqQWL7QpZkP4Gaq6k2woyvOtYUpMdxSvNh1cA0VhVs2/6FUgZmm34AKLwK
 aNH8zQNncpPRGbW6baErgEjNH7Wm752d1WBuNiLe5sPOhzqAGET8lx7/4zg7OwqDV8ODBEPLElY
 yi9ukbmhyxpMCOnL1kFce85z1X1PxokCjH9vMeWWYjJbOJ7oKFgvrwykQjFjEE6xBSFGAWx0l+h
 sfLSAmxQLAg7CSJY4pHJANwNfqMyEWFXBXYUVhj0WXfhvERuIJqHBitxdYA0a7CMMAD25DZh+d2
 9YILvKE4ATxc+8LssGRalOnzuzOAx9HBsycWzgHADTc7Fud4DvOYnt/RUEAyp4UGgzxT9+yX8eD
 6qUTJErU8uJLfB6yOVw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDAwNyBTYWx0ZWRfX703kKdoN29Ui
 S38L4TJxA6qntOZbzmxwmcjmn1FYe/G7I0DOSK6UNgXScltXrfBFtNVHi/vX0Y5442FDohc/nC6
 jvGfkMZrkYz5jAlJ69TV8aV5kj9PnUU=
X-Proofpoint-GUID: B6d1vEmr0Eqb50PTYOTro33A5k2suRqP
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b2f2670 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=TgqsTEyopVsQgaWyogUA:9
X-Proofpoint-ORIG-GUID: eInpc2NWjUKfA_wc2g2ncdg6vrmVHMx5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_07,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612260007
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


