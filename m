Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB8C9606A323
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 05:52:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mHuQa+lD
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlMKZ13lgz30Wd;
	Thu, 10 Dec 2026 16:52:02 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796881922;
	cv=none; b=dqPd4ODf5MXnpSyEqrQqfYYRbWCfy2KWWhbyvvlZ8UzuZaS8SR3itDNKyoHwiU6h86k6NHuQU4BlANh24YaytTtn4h2Mqt4UcznYFEzQMgmlrVHkpfJA7jHgn+7qFXDt6dhboBHs2URXMh2EKJIPGVXIKjuSMBVIH9Sr8+15Q1Ps5sbIvRuE1fq+nTBTYoKbubUDCvgb0YNhs/q/FGpbKsvQ9567xpKlO0XrbPLO96hrQT2TozEVKSvHqKOxAfkGql59JEv0Y9MwNhGj3+F2VAFgmc+4DVgglpRFmMGOrIBUI4c/rN2cSpXAY8NbQHR7qSjY24rBUEwOrFXUuU73Vg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796881922; c=relaxed/relaxed;
	bh=jDML71HqmlU9bjjobVU0xb5hf4qc8p0WW58l4PvZMuY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=LV2WkDk59rDlNSUprpEkprLqum1N2iz62EdE75uUnc6UXmrDra/uJ3BTLzHPliT/8z/Dt3DgwE1eVndCpPZ7MfyR0Vrx9y+PzKZDlDYjYoB1BvJpQc7KfduqQKxPfVBSB4Iws6TTE+yV7B6FUoO757SJj9P12rJzJkONB4g/Y3YyLoap7J3+vxedqsn8+fLcghZc44uOaxtqulnbQGNYdpu5Xz2ieXDSbMJKq8Tdx/lDaSRkXceMu7UjD5Je5tTfjKy1MAKI5bW1Bsjw7uQeQHPAB350Wf6ZS2N7fA3i/hZIHi05Wyw5LjOfQaMf5GO1TMtU667y8LSFJJuR47mXpA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mHuQa+lD; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mHuQa+lD;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlMKY1H96z2yYY
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 16:52:01 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FdbmB073185;
	Thu, 10 Dec 2026 05:51:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=jDML71HqmlU9bjjob
	VU0xb5hf4qc8p0WW58l4PvZMuY=; b=mHuQa+lDBz6uL5Shi20j6IzL4z2zsvKpk
	SueLFEuSWJKCAKx6/+uGOKqAKHt3Zu1jEb115f0hu/2GzQw3dwHsUj5oHHFpTkBs
	N2adOh6RrjG3ltpBO3fdnYIA1M7sYNjh9TjNTuKFsqEMN5y4IEgejSMHI9Swmq6C
	qy4OldbjBq3MpkbuW2N3hLjIAm8oJo4iCd5aZvwx77rKM3ntmcLGZ0ICrI/1GnUX
	3GTSPWvg5/P4F124ZtFyx2hSUuHjyXSRP3mk44+p44vpdrmTPq3oFHeSyt9DkV+z
	t250dKUemcrTPha/f1LgaOlHKEz5pjmIglNe1ByfUZMuuOniG0MoA==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43ftha-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 05:51:52 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA1qQFi655957;
	Thu, 10 Dec 2026 05:51:52 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jes84nut2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 05:51:52 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BA5po1F30671438
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 05:51:51 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B992058055;
	Thu, 10 Dec 2026 05:51:50 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C249A58059;
	Thu, 10 Dec 2026 05:51:46 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.87.157.173])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 05:51:46 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Ritesh Harjani <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Srikar Dronamraju <srikar@linux.ibm.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v2 4/7] powerpc/numa: Allow coregroup detection when NUMA is disabled
Date: Thu, 10 Dec 2026 11:20:43 +0530
Message-ID: <20261210055039.876844-13-srikar@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfX9/kH0vjc9tvw
 eyv9G6PchrxuV2rmDuyQi1j+Rx4KntiE+i9pVZVmE3Ijh5g1cYefJRPRcdsbuHNvfydc1FoPLY3
 hMyK7l+EHFdYvPNWxsSJR9wYhh0wP40t68Hg5OxWNKbdymkAvt3674/ckrkTeUEUIN/ZwwqDKkb
 L7ePrn0v2orL++GuoMoIOP9XapMn7K7p+3noWxy12MHBH5kHVHyQsTU0gs11ACf73VBFKHqVIFF
 Cp9ZOrksYKkgJ/9hqgp6pHv3JqzFco6msMM+jxfbzxmcZIF/hQQlnfx+zUg9+KCxBiXAA6ubPRc
 hBKlh8vVvXEAJuU1CvKBTQhSi/MDGWaZVMSj4J22fa7SrRySgNyuaMNMNowJfLFYx0zk3w1l9Su
 RKGgNXR1Ud0Th9RRkz/RDnJ0PFsU5FeGBzC5gf8KDYTQU6W2kA4/aLEfAzbq87AptYMtLHzNO8U
 lmYd6KqXLrcsfKtBwHA==
X-Proofpoint-GUID: zQ0GyXUWxMxZ56EYx0DEkBa5CyWyT09h
X-Proofpoint-ORIG-GUID: etujW5PF1T6uERTUUdz5EyY9RRiZV7d9
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1a3df9 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=IvZuTqvBkBpNCktF3a0A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfX2FWYoA3hczSY
 p5fGJC02D5lgXvd4rZl7DG2kadS61SoMCPN20sR+NtAhkY2JyQq146K9Yb59ufXJm/STGAuv2/k
 7OMAHaBA+Wj+7eqSEG3nMyye7+ZvsGc=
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

parse_numa_properties() currently returns immediately when NUMA is
disabled, which also prevents CPU associativity from being parsed for
coregroup information.

Move the numa_enabled check after CPU associativity processing so that
coregroup topology can still be detected. Keep node onlining conditional
on NUMA being enabled and return before processing memory and PCI NUMA
information when NUMA is disabled.

This allows coregroup topology to be initialized independently of NUMA
node topology.

Reviewed-by: Shrikanth Hegde <sshegde@linux.ibm.com>
Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
Changes in v2:
- Dont initialize numa distance in !numa_enabled case
- Remove redudant check for numa_enabled (Shrikanth)

 arch/powerpc/mm/numa.c | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/arch/powerpc/mm/numa.c b/arch/powerpc/mm/numa.c
index c9befb32d23f..5719ccd242bc 100644
--- a/arch/powerpc/mm/numa.c
+++ b/arch/powerpc/mm/numa.c
@@ -941,11 +941,6 @@ static int __init parse_numa_properties(void)
 	const __be32 *associativity;
 	unsigned long i;
 
-	if (numa_enabled == 0) {
-		pr_warn("disabled by user\n");
-		return -1;
-	}
-
 	primary_domain_index = find_primary_domain_index();
 
 	if (primary_domain_index < 0) {
@@ -962,7 +957,7 @@ static int __init parse_numa_properties(void)
 	/*
 	 * If it is FORM2 initialize the distance table here.
 	 */
-	if (affinity_form == FORM2_AFFINITY)
+	if (numa_enabled && affinity_form == FORM2_AFFINITY)
 		initialize_form2_numa_distance_lookup_table();
 
 	/*
@@ -977,9 +972,11 @@ static int __init parse_numa_properties(void)
 		memset(vphn_assoc, 0, VPHN_ASSOC_BUFSIZE * sizeof(__be32));
 
 		if (vphn_get_associativity(i, vphn_assoc) == 0) {
-			nid = associativity_to_nid(vphn_assoc);
-			initialize_form1_numa_distance(vphn_assoc);
 			index = detect_and_enable_coregroup(vphn_assoc, index);
+			if (numa_enabled) {
+				nid = associativity_to_nid(vphn_assoc);
+				initialize_form1_numa_distance(vphn_assoc);
+			}
 		} else {
 			struct device_node *cpu;
 
@@ -993,9 +990,11 @@ static int __init parse_numa_properties(void)
 
 			associativity = of_get_associativity(cpu);
 			if (associativity) {
-				nid = associativity_to_nid(associativity);
 				index = detect_and_enable_coregroup(associativity, index);
-				initialize_form1_numa_distance(associativity);
+				if (numa_enabled) {
+					nid = associativity_to_nid(associativity);
+					initialize_form1_numa_distance(associativity);
+				}
 			}
 			of_node_put(cpu);
 		}
@@ -1005,6 +1004,11 @@ static int __init parse_numa_properties(void)
 			node_set_online(nid);
 	}
 
+	if (numa_enabled == 0) {
+		pr_warn("disabled by user\n");
+		return -1;
+	}
+
 	get_n_mem_cells(&n_mem_addr_cells, &n_mem_size_cells);
 
 	for_each_node_by_type(memory, "memory") {
-- 
2.52.0


