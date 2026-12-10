Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA9FE606A327
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 05:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TfSaEiLf
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlMKP3bQhz2xlq;
	Thu, 10 Dec 2026 16:51:53 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796881913;
	cv=none; b=nBUEiVc8uhEnpu+R2XhL+hkmPZmrYI6sLoOVaRt/+huSeB7bARs43nAJL96ozh9j5eqcsq0o9pDntPv3KGMjj9AHvBBMGCRHw6nHKzW5X+2VBYWzmR7F6Uyo70tiGeZaMcjQGEOrgy2DhMeuEFvsBlAltlbl2NaCc1ARIc6uUQWnwIgXzHl1RqbtuuY6e1+jgtU4iI8gSBiLVVm8tD0leR9JrTPXRqjmOwBSaX5MgtMMhY24N6a6Z5cs/ceDBhl5fx26AmUv/nNFx28Crllzj7eXpZDH2szPSnVAHRe6w91EBnKqXdhdVw67sy5TzSV50CXonLZWwUKabb5uQteNYw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796881913; c=relaxed/relaxed;
	bh=zw9tFxBlPSpbbEQZ10l0My5UfFOJ+QTtZVQ3CwywlTw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=MqLBvU39TIXJx+Ryw+Am/rEH5WJOOcu3OCe5wUMxqeokRgm/dD2kiDgKzNZmOUrbn8shZjFD7CkikMfMiC84hbfxelSBibP332VsdD6P1TKEo008iyQLYx1OQR8h+i4N/AOlClDyhBRkCz5qzM/L+wYWA5dcSTU0JKw7osRERBdjWVokeVSvqFf3LEPAo+nTqWv9hj7UnagMPydGXXQn+GLkXIASxb4DiFwZqxsU39TmMGY5rezApA5CoeYGeIke1FmBzpctxLTSSEvg7n0bNQ1nyO1xpkZKk6gn0l/Ej8Uarbx4In1cdJai7obIpF9ZruFFxjI0OenhsnvHqXISBQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TfSaEiLf; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TfSaEiLf;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlMKN5CGzz2xnW
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 16:51:52 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9KQKZ53495272;
	Thu, 10 Dec 2026 05:51:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=zw9tFxBlPSpbbEQZ1
	0l0My5UfFOJ+QTtZVQ3CwywlTw=; b=TfSaEiLf5mCtJqi/+2pK7baYoMMyU2n61
	uwIlY0AJ/LvUS4eFNfV5Ed8K7f9rjpjm0aA0Z0JDgs8wHA+7gO3p37kiN0YdljKP
	PpbjvyUthNVudjtuXSUIr1sU5EiFfhZjsoH0cd/hg12x1sFMbC7gTzNHIoDQ4RLN
	vvejrH9Z4vXpL1qkrt/Tu966i1n/2qB0dI7S4VCJQlYVvnebpi8wv0FaLN1Dv1RO
	sebawv6RixcugQDglgy+DleDPMuYirnoSfK45G1/QnmyfXi1yo+KyJduHShu44Ql
	p0QLaCcz0xU04gQC8QO/cFeXSwQXRaCzszBe7wnaon+5riq5JqNvg==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qm75m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 05:51:42 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA253Zc3210518;
	Thu, 10 Dec 2026 05:51:42 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jee288f6g-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 05:51:42 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BA5peln19726896
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 05:51:41 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 99D5C58065;
	Thu, 10 Dec 2026 05:51:40 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A3F4758059;
	Thu, 10 Dec 2026 05:51:36 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.87.157.173])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 05:51:36 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Ritesh Harjani <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Srikar Dronamraju <srikar@linux.ibm.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/7] powerpc/numa: Consolidate VPHN associativity lookup
Date: Thu, 10 Dec 2026 11:20:41 +0530
Message-ID: <20261210055039.876844-11-srikar@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: 6zGkRLAIcmG0n_sKGP1kia7wDPBfNabr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfXwHZxa2iRnumT
 O+HMILjFKPYdfrkpNddGpHo7O3gHM/ZW4DinIRtUctoW15N8aKv4mMgGP3k3YOF2izzT1engCyw
 iRUpJ61E6kO34fqBv3bP4nUFmhi2cyNt6/BKue/48k5Uq8Yp64x6yng+ak/qXSmyd+IBhrieKUn
 LaduU0uhqa7vLvo7iN3AD1ycpYXBQ3HUn+XGboB4VYQUraw8lZv05R+VJLNJHbKtPFHPjCPC9I9
 BZEo5dDN5r5g0wD8iOWzm0D9K/+1DVtCmv+BC8AdfWnSMMK2hXyNI2xKB5KurbFevf3GY22Nnkt
 CpGpVcfOgiXWgXcVPPM0z/zEGr40dC+wDXpsNd73dtKxozA6D6X/LMK6Vh9nltFAPJmmXtYZkNC
 7aAUWdS6mna3nr3efTNKwbQU2B4IWdqbj7xLFMaMs0AEgH5XGt7v1h8fhwQMBVXwUCWlRJrz3NZ
 4IBtlPuxcQ46cNF/VCQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfX7gN9yCAgdajV
 4UTD3hPbKIgtFKT5UzWSBu4YxWYL/689zEz0YfcU8BadgzXKvEmJfNBGYA92KJe9tun8chm/Pwp
 /ANBl+naYP9pCTB2WPoDG34ITE/W5uk=
X-Proofpoint-GUID: 9Xt8V1brxO_6KtZnwWIGTa8iptUYhk6H
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b1a3def cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=sCO7Bb6chNA4Hg9vjlUA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100021
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

There are two helpers for retrieving the associativity of a virtual
processor using VPHN. The helper used during NUMA initialization also
handles the case where the CPU is not yet mapped to a logical CPU,
while the helper used for topology updates operates on a logical CPU.

Consolidate them by extending the former helper to handle both cases.
If the argument corresponds to a possible CPU, translate it to its
hardware ID; otherwise, treat it as a hardware CPU ID directly.

Rename __vphn_get_associativity() to vphn_get_associativity() and use
it for both NUMA initialization and topology updates. Return the VPHN
hypercall return code instead of converting all failures to -1, and
remove the duplicate implementation.

Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
Changes in v2:
- Added back error messages on failure. (Shrikanth)
- Make vphn_get_associativity() more friendly to read.

 arch/powerpc/mm/numa.c | 86 ++++++++++++++----------------------------
 1 file changed, 29 insertions(+), 57 deletions(-)

diff --git a/arch/powerpc/mm/numa.c b/arch/powerpc/mm/numa.c
index 09f7e7b2b192..57b224dd1e38 100644
--- a/arch/powerpc/mm/numa.c
+++ b/arch/powerpc/mm/numa.c
@@ -641,7 +641,7 @@ int of_drconf_to_nid_single(struct drmem_lmb *lmb)
 
 #ifdef CONFIG_PPC_SPLPAR
 
-static int __vphn_get_associativity(long lcpu, __be32 *associativity)
+static long vphn_get_associativity(unsigned long lcpu, __be32 *associativity)
 {
 	long rc, hwid;
 
@@ -654,18 +654,34 @@ static int __vphn_get_associativity(long lcpu, __be32 *associativity)
 	 * fallback. cpu_to_phys_id is only valid between
 	 * smp_setup_cpu_maps() and smp_setup_pacas().
 	 */
-	if (firmware_has_feature(FW_FEATURE_VPHN)) {
-		if (cpu_to_phys_id)
-			hwid = cpu_to_phys_id[lcpu];
-		else
-			hwid = get_hard_smp_processor_id(lcpu);
+	if (!firmware_has_feature(FW_FEATURE_VPHN))
+		return -1;
 
-		rc = hcall_vphn(hwid, VPHN_FLAG_VCPU, associativity);
-		if (rc == H_SUCCESS)
-			return 0;
+	if (cpu_to_phys_id)
+		hwid = cpu_to_phys_id[lcpu];
+	else
+		hwid = get_hard_smp_processor_id(lcpu);
+
+	rc = hcall_vphn(hwid, VPHN_FLAG_VCPU, associativity);
+	if (rc == H_SUCCESS)
+		return 0;
+
+	switch (rc) {
+	case H_FUNCTION:
+		pr_err_ratelimited("VPHN unsupported.\n");
+		break;
+	case H_HARDWARE:
+		pr_err_ratelimited("hcall_vphn() experienced a hardware fault.\n");
+		break;
+	case H_PARAMETER:
+		pr_err_ratelimited("hcall_vphn() was passed an invalid parameter.\n");
+		break;
+	default:
+		pr_err_ratelimited("hcall_vphn() returned %ld.\n", rc);
+		break;
 	}
 
-	return -1;
+	return rc;
 }
 
 static int vphn_get_nid(long lcpu)
@@ -673,7 +689,7 @@ static int vphn_get_nid(long lcpu)
 	__be32 associativity[VPHN_ASSOC_BUFSIZE] = {0};
 
 
-	if (!__vphn_get_associativity(lcpu, associativity))
+	if (!vphn_get_associativity(lcpu, associativity))
 		return associativity_to_nid(associativity);
 
 	return NUMA_NO_NODE;
@@ -681,7 +697,7 @@ static int vphn_get_nid(long lcpu)
 }
 #else
 
-static int __vphn_get_associativity(long lcpu, __be32 *associativity)
+static long vphn_get_associativity(unsigned long lcpu, __be32 *associativity)
 {
 	return -1;
 }
@@ -951,7 +967,7 @@ static int __init parse_numa_properties(void)
 
 		memset(vphn_assoc, 0, VPHN_ASSOC_BUFSIZE * sizeof(__be32));
 
-		if (__vphn_get_associativity(i, vphn_assoc) == 0) {
+		if (vphn_get_associativity(i, vphn_assoc) == 0) {
 			nid = associativity_to_nid(vphn_assoc);
 			initialize_form1_numa_distance(vphn_assoc);
 			index = detect_and_enable_coregroup(vphn_assoc, index);
@@ -1384,43 +1400,6 @@ u64 memory_hotplug_max(void)
 #ifdef CONFIG_PPC_SPLPAR
 static int topology_inited;
 
-/*
- * Retrieve the new associativity information for a virtual processor's
- * home node.
- */
-static long vphn_get_associativity(unsigned long cpu,
-					__be32 *associativity)
-{
-	long rc;
-
-	rc = hcall_vphn(get_hard_smp_processor_id(cpu),
-				VPHN_FLAG_VCPU, associativity);
-
-	switch (rc) {
-	case H_SUCCESS:
-		pr_debug("VPHN hcall succeeded. Reset polling...\n");
-		goto out;
-
-	case H_FUNCTION:
-		pr_err_ratelimited("VPHN unsupported. Disabling polling...\n");
-		break;
-	case H_HARDWARE:
-		pr_err_ratelimited("hcall_vphn() experienced a hardware fault "
-			"preventing VPHN. Disabling polling...\n");
-		break;
-	case H_PARAMETER:
-		pr_err_ratelimited("hcall_vphn() was passed an invalid parameter. "
-			"Disabling polling...\n");
-		break;
-	default:
-		pr_err_ratelimited("hcall_vphn() returned %ld. Disabling polling...\n"
-			, rc);
-		break;
-	}
-out:
-	return rc;
-}
-
 void find_and_update_cpu_nid(int cpu)
 {
 	__be32 associativity[VPHN_ASSOC_BUFSIZE] = {0};
@@ -1449,13 +1428,6 @@ static int topology_update_init(void)
 	return 0;
 }
 device_initcall(topology_update_init);
-
-#else
-static long vphn_get_associativity(unsigned long cpu,
-					__be32 *associativity)
-{
-	return -1;
-}
 #endif /* CONFIG_PPC_SPLPAR */
 
 int cpu_to_coregroup_id(int cpu)
-- 
2.52.0


