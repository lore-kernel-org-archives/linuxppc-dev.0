Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E1E606A31A
	for <linuxppc-dev@archiver.kernel.org>; Fri, 25 Dec 2026 07:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=iee1QAY2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jwcv36LWxz2yQn;
	Fri, 25 Dec 2026 18:34:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798184079;
	cv=none; b=hc8smZ8zlIwGUXo2oVCQFLRjKBYjU70TUrPfnes9qU0U7kW22y1n6i+70ui9PPMkMSFQOWmeRYpEkVIWCkc5iEnjuF9brSXerVQqlM/tzk/tWVDJsGMkZukBoGGHS8yLm8b3ttU4kftXgFvkGQir5dgV1CaitmUwZzbFMbADwTwkpnS/oSe/EtRkMGnRAsOs6OyMmImX+lUlZMhMVd/AJ4anNp6skiDFs1KM2G2tiQvcsHGGzmt7Cuc6OMvFXpU8wdTHgssZx+XweK4lc1NlX8Rwdn3GCGu21y+LtlRhdMe4tb+p+NNAexOuVWHibZ5MBRuMGrIMfbghJDRbq+naHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798184079; c=relaxed/relaxed;
	bh=LChoIgfQJQJwP2IOIfT/GKb4og9ZuzKgvfKxcR1mAUU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=mLR159IO2B3y9FS8mjCWKAbEM3dNaJZye0PfTX4j9NPIUkXXTxwPFtnCzXUpQY2LpakCe8o7nuzQmSpg640axhqsRNQc+D2EaO3rYYlniACAc3oMqZdJsCtgzpl5cDf6DevXchhofHO0q+0p3XU2zAUoMj/iHpLgXWGtesllFcREVvR7Ha0HVZ7I2/PcX2Q06PIisHh8knskTchEJUHZF3oWtq6pX1c2tw278Q6Gp+qVV96d/NKc6srmxqhesNqQVotY3nTseEkJR9hyU6QGi3D94hc7kCKVy3QqS/NSyJwzLO4gy4z1Dyvo3gOFjWK2zmHb1u5bB5EVaKYYBc/h+w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=iee1QAY2; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=iee1QAY2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jwcv273rsz2yMn
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 25 Dec 2026 18:34:38 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP40fhn063909;
	Fri, 25 Dec 2026 07:34:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=LChoIgfQJQJwP2IOI
	fT/GKb4og9ZuzKgvfKxcR1mAUU=; b=iee1QAY2rDC7lArCu9LM+nfvMuO/XKzzt
	x890+6ZE6dMqF/Jpscf6RJxcJ4MqDGnVj/HMB8kyXgCbV5fUWvGZof5Ge4lLAVF4
	FdhFL4cTMXzutytc+gGVv6KjbD1OdFhIZqfbRQDepyUTQW+jc2FgajTO0AQpSofF
	K29aJZkHfPmvS3Mw4L5lc9xJMmpKlQAUXHCrJyujuW7OqeGM+DnyjWRhCOlFgU5F
	XLwF+dzOgwUMdEiA+tINFQyuMb3CL2hmCSUeR8EV7hRnX5fkicLtgqZK9JsE6Vq+
	zUKmiaTWduZu7V86dO3glJft0vsbfx0H9YXBis5B6RZDQS6lHoQig==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2uf65w9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 25 Dec 2026 07:34:21 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP44Hnr2115753;
	Fri, 25 Dec 2026 07:34:21 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jscrw95d6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 25 Dec 2026 07:34:21 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BP7YJU764160028
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 25 Dec 2026 07:34:20 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C38A158065;
	Fri, 25 Dec 2026 07:34:19 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1EBAC58056;
	Fri, 25 Dec 2026 07:34:15 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.87.153.152])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 25 Dec 2026 07:34:14 +0000 (GMT)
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
Subject: [PATCH v3 3/5] powerpc/numa: Support hardware IDs in VPHN lookups
Date: Fri, 25 Dec 2026 12:58:21 +0530
Message-ID: <20261225072818.125821-10-srikar@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAyOSBTYWx0ZWRfX6zxNRsfhhfuB
 hvJe5Vc5rOXQzONRtSABIy5uhn3JQXsw+ZteHHx23FGv9IRWT1flkCMX46N9rLiiCKIHQo03lfq
 9uKUobSJEEbfV8BI9lB4bUziXxQrT1/2+DVuLUNLBMeDev6FS4udrhal3FAiiUd6f9W5CWh5C1L
 CPtHbLwcPEhBPeCfIuUVL0hrT1r76I8qxAOjssrGsLzFPBxRqASTz+VUptpIhLLuhLyfsN0+ZAb
 HLB8naQAliWHfrseTH4iAzWzX5lqEYBZPc0SeeK1FTya4EEjY4oejMBsMbYa30uvE0eKSweVQS3
 PXmEDRONaR3zBTFRUdzRoXh/b+G3pyvSpEnVgobFo5TPhBGJw6TZkFo7wxmnDpjubV3HRKbEzOt
 dZm/CRNEKXwHFXWm9rcUx66Mn9gtbGSICdwZ68RIZfMKu+pbwHyKWZ3AQBquw74qLWhYTxOhoIG
 QOaxdThI8KiKmeZqJtQ==
X-Proofpoint-ORIG-GUID: IvqtwVgngYgVTMINKyJYMGLBCRMeq7ph
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b2e1c7e cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=TgqsTEyopVsQgaWyogUA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAyOSBTYWx0ZWRfX6LDg25RpPbOU
 GpL+FHFj0E4G7FlgalqXAnA/MHX1NNPJ1MjCHTbO+WDWgrZW+xcPvlTad1eachwaQqwgKUfeox/
 V/snqbgctAAQBB+rgwtFm7icPxF1NzY=
X-Proofpoint-GUID: djwirbXtu16odLxzOzeTe3a76sZik30C
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250029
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


