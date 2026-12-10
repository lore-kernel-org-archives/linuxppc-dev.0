Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C91CB606A323
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 05:52:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dUL7DIZg
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlMKh0V2wz2xqv;
	Thu, 10 Dec 2026 16:52:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796881928;
	cv=none; b=XRKADUGO2PGjDlCnnxmPgYbgW7223JV7pqhyNj8MYTtfoOCwxDZ1J2jbuw+TyrgpJBqmJGVFyc3M5AivrjYvP/FqeKqKQEdltjK3nwvj5vShDuv9CBpLKQuMa3nGkWSdQluMgVoJitpjy12M0OcmqnMoS3M4d6xWWoSQlBAYmWmF97px0NSriaAp9ZtLm2TT0ZHCsCG5USAPWgmRZThydhoxnP/BqGwnyXmr2tsdETxCSiiiwYvJuQA3M2wYYvDmgSjLO/N2Jk/zwI6gUepu8jlndt9HJ8s1+PVAgvu5/9Ye4h9DL9XzlUu7jOBGJRkdxGtt8ZNe1Q8kVLmTFznMzg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796881928; c=relaxed/relaxed;
	bh=QwSgnT4Qc4CYwz124V1LGBd9ENNQOGnvDRc3RqOTc6o=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=a6VHqDg8gr12+IqRbq0uhNzF2Ib0ynECubHxIj1BEZCzRaj/4kW41BraHiJxzJw1svCRMaRvTMqfvn6wM5m++r/8TtTzAFehfVQGA8mNdXoI8Ob1PTAl/H+JqkYXdLTYJ9V/kbhdMvP18nH3rGHVejUO9IxRhEFJeGVv3cMTrNrgcpr0jo4A8iNJmDhk3onKjp7mlZbAWo/1fubxnWOVg7Sx//oLFN+k7mrx71acOYQ/rRvZHhnJGDeVb/YCYN7eVvjnOhI+UViFROXhZgkL6hjssNNmc2JUxFs6NEHVdllYnl5t8llocr9k2RlG4ILDNjauy5BUX0pkekU3i/M5sA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dUL7DIZg; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dUL7DIZg;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlMKg1tVcz2xqL
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 16:52:07 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9KM5IB2219741;
	Thu, 10 Dec 2026 05:51:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=QwSgnT4Qc4CYwz124
	V1LGBd9ENNQOGnvDRc3RqOTc6o=; b=dUL7DIZgWpv3yOh2NScOCOo+etAMt97h5
	i+kNfGzYL9rPZXJWDlkZpNYXfcq7Tt8RwIRgVEDIMMFnn8PtOzvPCMa9QU9MDO6z
	itogSm6PGpmnZQWp67l/iFglpxIL9dq12EvsiAttG3CPKdbPZrb/KsmD8H4sjRQf
	2O65xOddHa6yQJsgAJN14k+YkG2Pq03tcUlZefdgjVORIWnngz/YctMrPl4zL6/A
	vBo9KL6xFCL2DdrTEAXPxNkznaNrYs89yrZwvuyODa7BgHenObt9cwBZb+NrR6nf
	GkVy9GBsy4ss0qtrUfIsirxCaWgohnZfICTJr+Y239Ib+ymsYTnhg==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7vmp0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 05:51:57 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA22Q8q3523609;
	Thu, 10 Dec 2026 05:51:57 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxurm2c-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 05:51:57 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BA5pt4f7930778
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 05:51:55 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CB7EA58063;
	Thu, 10 Dec 2026 05:51:55 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D633358059;
	Thu, 10 Dec 2026 05:51:51 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.87.157.173])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 05:51:51 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Ritesh Harjani <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Srikar Dronamraju <srikar@linux.ibm.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v2 5/7] powerpc/numa: Consolidate associativity lookup in parse_numa_properties
Date: Thu, 10 Dec 2026 11:20:44 +0530
Message-ID: <20261210055039.876844-14-srikar@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfX4NBLbk12jirU
 VXGtGj3oiV3RdCohvP6fTkLyx2PAooDqeJWAmGN+JUG5cUiGHVjC6ZM3TZkLZbrCSVsb1OFshwU
 Ikhd6l/Q22zYniSWLnt7OQjOOZ4oF921dmTHK1JG94XW5yogYRoWM80g7LM5IWLmAEvL+Wf0vVJ
 f3WUnY8Ij0ULrDfF31nd72NCNMslXxohnz2/T05UNtsASDPX+PSj3Lf6zMgC2cEOJhGcbKPluP6
 PEoZiwETdCWOxPcaCbYfTLYB7BoZYvdwQPlk86nEaw4W50rgTCnG38mmXb+Ik7BeB945oSfsmi3
 27Rnv3Xl61BTZ8S3Q7qlYu9GgCMABGVK7aysJsu0f2rX357vMWj9c4rzfq4kp2Vop0/ajuzKKZf
 cI6M0y4eOSO20PpJyv0+7/1KJD4zypCJvTKxf1XcebVE85RLnp0oSkEoGAbKndwc4HYWf7TnXac
 vItum1pXwVcuSGsuxQw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfX6a39n+Gonz3e
 weS2vub0i7KxOPG3YKKTYV6+oX3lKYwWiP/VOPv9AdFwrEbiZxcQkV0SzZ0Khd/C+bH1rShn42q
 TbEbwsJK5waFmAJqT6//IlT3zlJ2a4s=
X-Proofpoint-GUID: lBHKTxG1DRNlsd8bIWanXKfy05uoPqzg
X-Proofpoint-ORIG-GUID: 79-8vurkUU3PQbC2UY-6tMy7DdWJBrSy
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b1a3dfd cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=TFWGrfLYwmklFl6lGiAA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100021
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Refactor the CPU associativity lookup logic to reduce code nesting and
improve readability. Previously, the code had separate paths for VPHN
and device tree lookups with duplicated processing logic.

Consolidate the lookup into a unified flow:
1. Try VPHN associativity if firmware supports it
2. Fall back to device tree associativity if VPHN fails or unavailable
3. Process the associativity information once, regardless of source

No functional change is intended. Both VPHN and device tree paths
continue to work as before, with the common associativity processing
performed in one place.

Reviewed-by: Shrikanth Hegde <sshegde@linux.ibm.com>
Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
Changes in v2:
- Rename variable 'cpu' to 'cpu_node' for clarity (Shrikanth)

 arch/powerpc/mm/numa.c | 43 +++++++++++++++++++++---------------------
 1 file changed, 21 insertions(+), 22 deletions(-)

diff --git a/arch/powerpc/mm/numa.c b/arch/powerpc/mm/numa.c
index 5719ccd242bc..ba2fef613aa8 100644
--- a/arch/powerpc/mm/numa.c
+++ b/arch/powerpc/mm/numa.c
@@ -936,6 +936,7 @@ static int detect_and_enable_coregroup(const __be32 *associativity, int index)
 
 static int __init parse_numa_properties(void)
 {
+	bool vphn = firmware_has_feature(FW_FEATURE_VPHN);
 	struct device_node *memory, *pci;
 	int default_nid = 0, index = 0;
 	const __be32 *associativity;
@@ -967,37 +968,35 @@ static int __init parse_numa_properties(void)
 	 */
 	for_each_present_cpu(i) {
 		__be32 vphn_assoc[VPHN_ASSOC_BUFSIZE];
+		struct device_node *cpu_node = NULL;
 		int nid = NUMA_NO_NODE;
 
-		memset(vphn_assoc, 0, VPHN_ASSOC_BUFSIZE * sizeof(__be32));
-
-		if (vphn_get_associativity(i, vphn_assoc) == 0) {
-			index = detect_and_enable_coregroup(vphn_assoc, index);
-			if (numa_enabled) {
-				nid = associativity_to_nid(vphn_assoc);
-				initialize_form1_numa_distance(vphn_assoc);
-			}
-		} else {
-			struct device_node *cpu;
-
+		associativity = NULL;
+		if (vphn) {
+			memset(vphn_assoc, 0, VPHN_ASSOC_BUFSIZE * sizeof(__be32));
+			if (vphn_get_associativity(i, vphn_assoc) == 0)
+				associativity = vphn_assoc;
+		}
+		if (!associativity) {
 			/*
 			 * Don't fall back to default_nid yet -- we will plug
 			 * cpus into nodes once the memory scan has discovered
 			 * the topology.
 			 */
-			cpu = of_get_cpu_node(i, NULL);
-			BUG_ON(!cpu);
-
-			associativity = of_get_associativity(cpu);
-			if (associativity) {
-				index = detect_and_enable_coregroup(associativity, index);
-				if (numa_enabled) {
-					nid = associativity_to_nid(associativity);
-					initialize_form1_numa_distance(associativity);
-				}
+			cpu_node = of_get_cpu_node(i, NULL);
+			BUG_ON(!cpu_node);
+
+			associativity = of_get_associativity(cpu_node);
+		}
+		if (associativity) {
+			index = detect_and_enable_coregroup(associativity, index);
+			if (numa_enabled) {
+				nid = associativity_to_nid(associativity);
+				initialize_form1_numa_distance(associativity);
 			}
-			of_node_put(cpu);
 		}
+		if (cpu_node)
+			of_node_put(cpu_node);
 
 		/* node_set_online() is an UB if 'nid' is negative */
 		if (likely(nid >= 0))
-- 
2.52.0


