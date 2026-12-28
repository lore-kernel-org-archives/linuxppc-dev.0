Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9753F606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 06:40:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JJnJrvE4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyRYV2NJRz30Vb;
	Mon, 28 Dec 2026 17:40:46 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798440046;
	cv=none; b=EZRuLKXOnL6b7s6I6G0rht+2CfbqNq7Jgj5byuR58E5XE1/KKJJb5LUR55o3xBLgbY1ZKxlq8DJBZYR2L69+CfASbq6QzNQezD+6+frqMKpo4dgVwUwdWKc4QaFZhTlva3xr5kRCXA/RQvvRrnPVtWyLHW/VIFTJ0QKc7eGfZ1ppMUbI+tv5pZ9BjFrplferkz0QLGr2SgscWcT6hwsC9+Mr7uXJGHJy/9DCk9wSEox1WXCZDK/KJE0RgkwPxGyPX5/mekZZF/FL9Pe0Xk7HjPXjNypvW+4RxeJDLcYAiP9D5mCjwOljImbB1bzF4AC4S0316Maq2IkjGKiMWcVxcA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798440046; c=relaxed/relaxed;
	bh=erpP0kvnEetNZ2OMAlh/ItbhmFfZnt/w6zRoEFUbobc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=ciNYU2Gg7ZOtyBlvnX07bVbPWkwpA+j8QlX+GtG5OqePKCVHIGTu6b73D0iMW/hI6cNTdmoIpphjzYltaSnJhAQis+I/kCDM4V9ZNYYXRr1ukrSLxVeqTtnab4+mxPMd7KFrjTm1y/eLFC9vndUb5pptMCxyn/MEGdLczZ8PyGacxCGHPfqjE6+LuEoBWx31OVwhbolL8LEVmj7ahKjCzSAS6kolvddRQMwsF+FivThcmohpI6Ffy4o9XT0wSU6RWvYDlG5V9upH2ebfPuiFACEr32tP3ML6gF8MRmQyEh7NBI/VSuSS7qZcE//aA3As/2Jqu6FIt4G1w2HNpOuTuA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JJnJrvE4; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JJnJrvE4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyRYT45sZz3090
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 17:40:45 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS40H4I2781215;
	Mon, 28 Dec 2026 06:40:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=erpP0kvnEetNZ2OMA
	lh/ItbhmFfZnt/w6zRoEFUbobc=; b=JJnJrvE4n3DDGMMbMcbyxm9ywLK1EzHlw
	Jeh7iIZNEa5uFAAKoRMYPnGQwCddusNE+hmw4uUfP4/dYIAsI0K+wS/izV5BeRaQ
	Qx9IFM953IhN34Qv6E335hqdnCGzcBXUp8DBxBQLDomhuhvZHLngaIX6GAwn0cAH
	VEOYyNvBGhuqPZ3yeSI4gzLh932Jw/ZqW3iisdeHPxiho7l3S89ZIiZJuJ46GHJt
	NidTw6LwQ1dwAVZnvKNtCOklSyG6k0ieLfgv6IoBqPHkkGSn7gUp7j3OiTpJYU88
	a4D+r2mt1cl0zshVoHaBu4uHrIpJnrIYsQrIzSDAy1ivzk1QkJXeQ==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt40dwnvu-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 06:40:34 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3nLYk2381276;
	Mon, 28 Dec 2026 06:40:34 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jtrwjkhvu-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 06:40:34 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BS6eX7R33227454
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 28 Dec 2026 06:40:33 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 01C4E5805A;
	Mon, 28 Dec 2026 06:40:33 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A86F858052;
	Mon, 28 Dec 2026 06:40:26 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.52.181])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 28 Dec 2026 06:40:26 +0000 (GMT)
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
Subject: [PATCH v5 5/6] powerpc/pseries: Avoid repeated VPHN lookups during DLPAR CPU online
Date: Mon, 28 Dec 2026 12:08:33 +0530
Message-ID: <20261228063829.755914-13-srikar@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyNCBTYWx0ZWRfX2g+elWqMWQ9S
 pwhD3HOyfZuTT+oq6Sqc9VDB2pNG4OYY/plVtfDvuRSddQdM+oxu6AuaOUJhUlSEOR60U9qeIEn
 nNbpszb+5iEUDUAOb9qMEIG6PAmkxps=
X-Proofpoint-ORIG-GUID: aX-WvWkkkz0jX3R3AB0zV8wP_H70v1l0
X-Proofpoint-GUID: YlF98jQ-Cr5l-MmutPVCU3yMmygyIFeu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyNCBTYWx0ZWRfXzKP50ZcKGpMJ
 HNJseme1ycUsJqKtfr/gbl9Y5sRihHRxXllbVPjIA5Q/5Vv3DeH0AXNfRYL0uL6RasRt7CvjBM4
 pgJS9x7C+q3Rh0KC+XBeTcGh1F8Ggm61MTRDycEm/UBLlpa//5dtuQ00OV7ZanoLVYgpyFAxIlc
 7LD3lXEKxAwRZsZIEjDUJYsuBMcqcxG7JwPI+A9pU/9zZKLrZXJeOwbXtO9okpzbjbwwwr2kwgG
 9KDjJqd8OnXt02jCWDKxxbLw+TWf2iF3aP99LNQgdTcppnTwCPzUgBoyFV+n2a06ZltA22xLdON
 mrA25zbR2njyHEvnwV+04K0YkI5LENhypu6lnG+vCcCwnOoP82vv8gCCFAvKL7ZFTev9yAM4DAW
 6h80+xoTisCsfG6axIY5eGMdMZ9vKoPDzKDlEU0FIvn8ODsbxySlGDik3rLxPbIg/c0lAP0IBuo
 Xs1eX8yFB7046tdA6YA==
X-Authority-Analysis: v=2.4 cv=bufZl0ai c=1 sm=1 tr=0 ts=6b320463 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=IbbN1oY41SOlxknM4XkA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 adultscore=0
 bulkscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280024
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dlpar_online_cpu() currently determines the NUMA node separately for
each thread that is brought online.

All threads belonging to the processor use the associativity of the
first hardware thread. Determine the NUMA node once using the first
interrupt-server ID and reuse it when assigning the NUMA node to each
thread.

This avoids repeated VPHN hypervisor calls and unnecessary
hardware-to-logical-to-hardware CPU ID translations.

Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
 arch/powerpc/include/asm/topology.h          | 4 ++--
 arch/powerpc/mm/numa.c                       | 6 +++---
 arch/powerpc/platforms/pseries/hotplug-cpu.c | 3 ++-
 3 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/arch/powerpc/include/asm/topology.h b/arch/powerpc/include/asm/topology.h
index bbe915f857e6..0f4b0a54ef51 100644
--- a/arch/powerpc/include/asm/topology.h
+++ b/arch/powerpc/include/asm/topology.h
@@ -122,9 +122,9 @@ static inline int cpu_to_coregroup_id(int cpu)
 #endif /* CONFIG_NUMA */
 
 #if defined(CONFIG_NUMA) && defined(CONFIG_PPC_SPLPAR)
-int find_cpu_nid(int cpu);
+int find_hwid_nid(unsigned int hwid);
 #else
-static inline int find_cpu_nid(int cpu) { return NUMA_NO_NODE; }
+static inline int find_hwid_nid(unsigned int hwid) { return NUMA_NO_NODE; }
 #endif /* CONFIG_NUMA && CONFIG_PPC_SPLPAR */
 
 #include <asm-generic/topology.h>
diff --git a/arch/powerpc/mm/numa.c b/arch/powerpc/mm/numa.c
index eedb430b6738..b169237336c3 100644
--- a/arch/powerpc/mm/numa.c
+++ b/arch/powerpc/mm/numa.c
@@ -1426,14 +1426,14 @@ u64 memory_hotplug_max(void)
 #ifdef CONFIG_PPC_SPLPAR
 static int topology_inited;
 
-int find_cpu_nid(int cpu)
+int find_hwid_nid(unsigned int hwid)
 {
-	int new_nid = vphn_get_nid(cpu, false);
+	int new_nid = vphn_get_nid(hwid, true);
 
 	if (new_nid < 0 || !node_possible(new_nid))
 		new_nid = first_online_node;
 
-	pr_debug("%s:%d cpu %d nid %d\n", __func__, __LINE__, cpu, new_nid);
+	pr_debug("%s:%d hwid %d nid %d\n", __func__, __LINE__, hwid, new_nid);
 	return new_nid;
 }
 
diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/platforms/pseries/hotplug-cpu.c
index e2c3cb4cc904..7760506795b7 100644
--- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
+++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
@@ -419,6 +419,8 @@ static int dlpar_online_cpu(struct device_node *dn)
 	if (!nthreads)
 		return -EINVAL;
 
+	nid = find_hwid_nid(be32_to_cpu(intserv[0]));
+
 	cpu_maps_update_begin();
 	for (i = 0; i < nthreads; i++) {
 		thread = be32_to_cpu(intserv[i]);
@@ -434,7 +436,6 @@ static int dlpar_online_cpu(struct device_node *dn)
 			}
 
 			cpu_maps_update_done();
-			nid = find_cpu_nid(cpu);
 			update_numa_cpu_lookup_table(cpu, nid);
 			set_cpu_numa_node(cpu, nid);
 			rc = device_online(get_cpu_device(cpu));
-- 
2.52.0


