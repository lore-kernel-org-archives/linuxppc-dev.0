Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B88606A32D
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 06:29:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Romh6Iz7
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrHmw2014z3bWn;
	Fri, 18 Dec 2026 17:29:20 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797575360;
	cv=none; b=K+YBbcPJ3q0uX95rz+13sKHTF9eMxZWdYLQcTRbl2lQlLcl5BNGmnLx9pV9P+4O6AHwqvLOBQyNFZUI2QBuPfw8wdHK6OYSlcRWYsn9CU+1YVaLbPTtwLwpSACkjJP/ESOXwbc9JX8D7+lq3JHfAcD60+iU4xAtwE7tOzSdzLJpQoQ5q+qqcbvCm7EomWMmmYGAM964v8VHT1ZaZ0JZfuLMTdfLBblpx3gaK+uWfgcfp15wCEN30oaH4sLgFEuuUl+ZC2jT1ROMk9IUtw6pPtzN4XWgr7nwvx1FuTbq04Poy35e2LH++/nWwW5VxbOBOJmERuXD9B47zeZ3lcL3Ksw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797575360; c=relaxed/relaxed;
	bh=e38bcV/w/AwZvuWKZhQPqB6wKJYw/FXOFyg6HgAq7Cc=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=NiWkLSoz+CQpZKkC7TUKazOO3YyEfUfwpgaTL38Tt3+yPPZL1+AqrrMFXWg1gii12S5mdl1eNCeQhceUbDME13LuKMoOCzfpALvFic+cI9GIBibinR5LByT8reuKvA58GEndr9SvCbm3gm84q55vi5/5/wzBI/S0rrlY5CTy0blWYOF+thpeHPd/WBKv4nYayhFU/nw5YlFoFFuMBBJVftOlbtgWa++3DnIRgULseqcOYIvXXGqwHeA+IodE7qLnBAhx9NS77f9ciyjGzaJZoMlNbiL02hCB0TpSt5AFsdfILILCcNmYOWUdDZm4g4yD3U9bsVjYZcUOlvjXojtxCQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Romh6Iz7; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Romh6Iz7;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrHmt6Ql0z2ySp
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 17:29:18 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI40KJK3178850;
	Fri, 18 Dec 2026 06:29:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=e38bcV/w/AwZvuWKZhQPqB6wKJYw/FXOFyg6HgAq7
	Cc=; b=Romh6Iz7Cs+ULLLhziqEEpGYcmhqtLR7sJ2vpL7PzibpGS0RP8NZmc4i1
	6jOj2mOHOrfVNo+xD11uTn5LMcd7iWpT57+d3G9E7gMd90hZPU9sFEe9t6HMoFZy
	0ihZDXpFZDTkyF/6vXR33Jhrihmx41b0fpQff7S6gR18N9COFE9rFBm9HNiPCATU
	UoabYHgANziagjOO4KSbtBTZpUTmTEaJLpk/IXfCeLhkuBFDcuLYw4aGXn9ubIWx
	31dsLj6aNkdx/M2e/c/Tv8hNDj2U+ocT9mZS0Ew1cIbrvKGf4KDj2MlDpvsrzAxK
	7lPdq1qtfwLtBVmbiUgX4VnKWPWIA==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygg6fxp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 06:29:07 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3nHPX3601452;
	Fri, 18 Dec 2026 06:29:07 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jmbh04b8g-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 06:29:07 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BI6T66U31916688
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 06:29:06 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0137E58062;
	Fri, 18 Dec 2026 06:29:06 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A0A5558063;
	Fri, 18 Dec 2026 06:28:51 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.0.180])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 18 Dec 2026 06:28:49 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Ritesh Harjani <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Srikar Dronamraju <srikar@linux.ibm.com>,
        Nysal Jan <nysal@linux.ibm.com>, Samir Mulani <samir@linux.ibm.com>,
        linux-kernel@vger.kernel.org
Subject: [PATCH] pseries/hotplug: Improve CPU lookup during DLPAR operations
Date: Fri, 18 Dec 2026 11:13:23 +0530
Message-ID: <20261218054322.698886-2-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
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
X-Proofpoint-ORIG-GUID: bThmL38ie-edMV_p_-qSaEGgSzzuRRJC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyMyBTYWx0ZWRfX3QpWHGpejhiR
 DWjE21h6DStamgEUCvAKP6Kq2ft2UNX34VxB1XCh+maUed5OOzw/sNOcleSYEvPzBFD51LQupvT
 jryQYVgBwjJE+I4sSMV9rbKZUaEF/gk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyMyBTYWx0ZWRfX83TTDR5aq+Qj
 TIroqi47+LNQ1BRirJW2mTjj5bM7dZVLTAgJepN8g6gKJ5bssz65VwoIP6FE+jc8f6UO0TZb9IC
 vQYK/xLpobTKW8wABaOUzDaz1CaEln8skBUUxBPNZ/8vzyqtpjGTGSgXTuf6V3N6unZ7b+REc1q
 YotnXeFo5JEB4HPzvkCDF1AMysDd+dHkabGFXbGeOvcm/8UimR+xNc5Pf8W980wh8C/94BLEd4M
 WTYB++1XcG06zu9oWgQ2VbHgYcqOLDfpxpC9654AvFVwV6Bmt8wyo1KnbnWaVpvMpLqkEwo8E4F
 cd/OdE3phlAnKPzc21/mLFc4WghtWHJ6M8ICtGUnflnr4RWiVoKz9eXv97FIueKHopp2iaOrbnw
 QTN/O/K3qn8IurL050FRvX7idX/msL5UjuNyDgnuEgE4sfX1TimWQbjE34Oevr/yFoSK5adkahN
 KkuExRw8RlcNGHRryIQ==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b24d2b4 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=UV5bhbTNUGdSYW-q-x0A:9
X-Proofpoint-GUID: TVDMYH5WiU2DW2fcOMyeO6uIJayMMf_b
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180023
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In pseries DLPAR CPU add and remove paths, finds the logical CPU
corresponding to each interrupt server by walking cpu_present_mask.
Currently, the lookup starts from the beginning of the mask for every
thread.

Avoid repeatedly searching from the beginning of cpu_present_mask.
Remember the previously matched CPU and use it as the starting point
for the next lookup. Use for_each_cpu_wrap() so that the entire
cpu_present_mask is still searched if necessary.

This reduces repeated traversal of cpu_present_mask while preserving
the existing lookup semantics.

Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
 arch/powerpc/platforms/pseries/hotplug-cpu.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/platforms/pseries/hotplug-cpu.c
index 640f52b799ab..c9a35c10f4ab 100644
--- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
+++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
@@ -300,6 +300,7 @@ static void pseries_remove_processor(struct device_node *np)
 	int len, nthreads, i;
 	const __be32 *intserv;
 	u32 thread;
+	int start_cpu = 0;
 
 	intserv = of_get_property(np, "ibm,ppc-interrupt-server#s", &len);
 	if (!intserv)
@@ -310,9 +311,11 @@ static void pseries_remove_processor(struct device_node *np)
 	cpu_maps_update_begin();
 	for (i = 0; i < nthreads; i++) {
 		thread = be32_to_cpu(intserv[i]);
-		for_each_present_cpu(cpu) {
+		for_each_cpu_wrap(cpu, cpu_present_mask, start_cpu) {
 			if (get_hard_smp_processor_id(cpu) != thread)
 				continue;
+
+			start_cpu = cpu + 1;
 			BUG_ON(cpu_online(cpu));
 			set_cpu_present(cpu, false);
 			set_hard_smp_processor_id(cpu, -1);
@@ -334,6 +337,7 @@ static int dlpar_offline_cpu(struct device_node *dn)
 	int len, nthreads, i;
 	const __be32 *intserv;
 	u32 thread;
+	int start_cpu = 0;
 
 	intserv = of_get_property(dn, "ibm,ppc-interrupt-server#s", &len);
 	if (!intserv)
@@ -344,10 +348,11 @@ static int dlpar_offline_cpu(struct device_node *dn)
 	cpu_maps_update_begin();
 	for (i = 0; i < nthreads; i++) {
 		thread = be32_to_cpu(intserv[i]);
-		for_each_present_cpu(cpu) {
+		for_each_cpu_wrap(cpu, cpu_present_mask, start_cpu) {
 			if (get_hard_smp_processor_id(cpu) != thread)
 				continue;
 
+			start_cpu = cpu + 1;
 			if (!cpu_online(cpu))
 				break;
 
@@ -390,6 +395,7 @@ static int dlpar_online_cpu(struct device_node *dn)
 	int len, nthreads, i;
 	const __be32 *intserv;
 	u32 thread;
+	int start_cpu = 0;
 
 	intserv = of_get_property(dn, "ibm,ppc-interrupt-server#s", &len);
 	if (!intserv)
@@ -400,10 +406,11 @@ static int dlpar_online_cpu(struct device_node *dn)
 	cpu_maps_update_begin();
 	for (i = 0; i < nthreads; i++) {
 		thread = be32_to_cpu(intserv[i]);
-		for_each_present_cpu(cpu) {
+		for_each_cpu_wrap(cpu, cpu_present_mask, start_cpu) {
 			if (get_hard_smp_processor_id(cpu) != thread)
 				continue;
 
+			start_cpu = cpu + 1;
 			if (!topology_is_primary_thread(cpu)) {
 				if (cpu_smt_control != CPU_SMT_ENABLED)
 					break;

base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.52.0


