Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E341606A32C
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 05:40:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rRHuwI+V
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrGj118FSz3bX3;
	Fri, 18 Dec 2026 16:40:53 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797572453;
	cv=none; b=QuEcHhCDU5zf+knql8lTAlWy/10DzKTMEVPmvybZ8NXOrsLPRYYtYunnn7KugWO5QxdyEqBYVrQkyGCDluFPbMvHXAY9IxsYBSurcrSccus0RNP2MEiTkNov4buY6EefrtMot7peBQMqeCeLjRok8v8XQZ5V9OGXwZzp4YZGxosRoy9JIQFH/KRS4eQtY+Uez6r/69RIkZuPD8QmVNWYnZDkH+ZQgiNXUnaoejpBVzhAWXORZyEIKZhNUX1kQuui4GYsJzt05tZz69VcmQqQUjoDFNwN+V7xWUyUBqoB9LTvH2rLUvHDYLVJ0MlfpSkm5fJ5HuJ9guLRMNdaBO1cmA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797572453; c=relaxed/relaxed;
	bh=FBIX1sEYDWaq1OtEDrrxJZpbethI71xd3UPnGsVAxLI=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=no6bqMIcLYnP0WMw0k3xM3h9SDkxN5NWIoZg9wv7v67IJS09uzMyj7Ycz002dWnBjnHp/82nzr3jo/5VOqmVgxn16dbzZJMao1ZStrPVEECqkIwJsq/pQbDg8yesklfrnfsn8zMG5xJ+MhO+HflLqA8bYln6Irn2KlM2T3hsAz8mEkZJaXlS2v/RiFOmkQ4IMjxf1qufeqRqUSIHsOddgVMqsBEiApOD/D+5QK9+5KKZwr9zt3GSmWedeLY4EEZ4E/7lDgzl0IdXFZWE8FdmgEm8YAp19N4o9mfssQDXoXDpNVORcZmq3sK0BvTMId+W1ixcmN18VL9QqW3QXHqWuQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rRHuwI+V; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rRHuwI+V;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrGj02m5sz3bWX
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 16:40:52 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI4OS78362976;
	Fri, 18 Dec 2026 05:40:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=FBIX1sEYDWaq1OtED
	rrxJZpbethI71xd3UPnGsVAxLI=; b=rRHuwI+VwKslIGK9b5KcmdDNv8d1MNIqF
	qfjqYbC3f8a2oQQQmMuSpgFn/IJ8BVS7LnK4JqBwMQzIdAcIZC6fBFK9d7Hz5tev
	L6S4QrTgGmU5xlpt/Jsseuj9qCNFh2GHj992jREtwrEkDToGctsdBgvMWzeesQSf
	Da1QjI+sOUUniA9VlAtrDrNdHwYhZVitdluJLNjdhJM4AI/Ytq3DBXIKWaMSN/Rb
	BI9Ow3W85etP7GYh0ol86pEUKM3JCIHsOoJswjL8S9jXRvpoZpRZlOLcTYlkMD+s
	X1ydNgTuV/yA1YQeZafPHodYSs8wvjzhobYduVUkBKcIq8TfEBGSQ==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygmx55y-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 05:40:42 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3nYQT3951235;
	Fri, 18 Dec 2026 05:40:42 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jmdg63trw-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 05:40:41 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BI5eeoR21299902
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 05:40:40 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B2E5B5805E;
	Fri, 18 Dec 2026 05:40:40 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CEC9058051;
	Fri, 18 Dec 2026 05:40:19 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.0.180])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 18 Dec 2026 05:40:17 +0000 (GMT)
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
Subject: [PATCH v2 2/2] powerpc/numa: Remove find_and_update_cpu_nid()
Date: Fri, 18 Dec 2026 11:08:46 +0530
Message-ID: <20261218053844.698175-6-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218053844.698175-4-srikar@linux.ibm.com>
References: <20261218053844.698175-4-srikar@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b24c75a cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=OeX_xRuqHdoMHQcFpzoA:9
X-Proofpoint-ORIG-GUID: 3uCFGwq_9VzKdv8mLJkJd16_Igg83hzd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyMSBTYWx0ZWRfX2ff+YfTSKzny
 LQxKRnXOE1FXUdeN49UEy/+tOk7/OUor+2QHhSvhOFygkmLNXYlMN31FDEjRJUfVz4mOHw7BkHL
 eBoVGrRcOP/64/lCLudiwRWPAstPVpc=
X-Proofpoint-GUID: 47nAUocz4wvD9a5yZn7CvpMApfnS2Syg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyMSBTYWx0ZWRfX6ZO/FHR/HHJv
 /iIwLbRpVM6uwIQyjX8A5yRAGo0dMuPuUfs+pPKm4ycoxMadouFx0aVRcYCGsl3bjLDxnDA9erM
 HlifSpB47Pxf2DpxFCb8J9XXCTASYn2QIYGNb0fhVBmPHVk9GLLiEIXfG9bLOTUGLx5aEpzs5J9
 2cEqqrXQHrphtBklPJQgxxp3abTd4unBS1pdGS1iry2SeqPBQo46X4k8Nhg5oLfnWsJUVOxUgWt
 m9X14/IaxJLvWos41HhwbfXLS0Hm5t5CLcz59w7yBUOlmgQtZN6TC5E0bURAWdJNT8E64x+mgEj
 Uf4l34a0jCuNUWU9fbk0I3CnwAEBz/0mQtM9aaHqubN1LRtZniJk/ImnAyk5RllyKrxMhuhS/TI
 d61vYrOfUHUTLZu0t/XPttLgZcLscV0TOuZlVv+ihq4Od4jYEXNgJhL+s5Yj7ii4OQuGY/22bxP
 X25yE98ZetKHxSu5s0w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180021
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Consequently, CPUs that remain offline during DLPAR add already have
their NUMA node assigned, and there is no need to determine the node
again when they are subsequently brought online.

Remove the now-unused find_and_update_cpu_nid() helper and its
declaration.

Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
 arch/powerpc/include/asm/topology.h          |  6 ------
 arch/powerpc/mm/numa.c                       | 22 --------------------
 arch/powerpc/platforms/pseries/hotplug-cpu.c |  1 -
 3 files changed, 29 deletions(-)

diff --git a/arch/powerpc/include/asm/topology.h b/arch/powerpc/include/asm/topology.h
index ef2a280ebcae..4623296956f4 100644
--- a/arch/powerpc/include/asm/topology.h
+++ b/arch/powerpc/include/asm/topology.h
@@ -121,12 +121,6 @@ static inline int cpu_to_coregroup_id(int cpu)
 
 #endif /* CONFIG_NUMA */
 
-#if defined(CONFIG_NUMA) && defined(CONFIG_PPC_SPLPAR)
-void find_and_update_cpu_nid(int cpu);
-#else
-static inline void find_and_update_cpu_nid(int cpu) {}
-#endif /* CONFIG_NUMA && CONFIG_PPC_SPLPAR */
-
 #include <asm-generic/topology.h>
 
 #ifdef CONFIG_SMP
diff --git a/arch/powerpc/mm/numa.c b/arch/powerpc/mm/numa.c
index 489f9cbc0b76..aa3693036380 100644
--- a/arch/powerpc/mm/numa.c
+++ b/arch/powerpc/mm/numa.c
@@ -1422,28 +1422,6 @@ u64 memory_hotplug_max(void)
 #ifdef CONFIG_PPC_SPLPAR
 static int topology_inited;
 
-void find_and_update_cpu_nid(int cpu)
-{
-	__be32 associativity[VPHN_ASSOC_BUFSIZE] = {0};
-	int new_nid;
-
-	/* Use associativity from first thread for all siblings */
-	if (vphn_get_associativity(cpu, associativity))
-		return;
-
-	/* Do not have previous associativity, so find it now. */
-	new_nid = associativity_to_nid(associativity);
-
-	if (new_nid < 0 || !node_possible(new_nid))
-		new_nid = first_online_node;
-	else
-		// Associate node <-> cpu, so cpu_up() calls
-		// try_online_node() on the right node.
-		set_cpu_numa_node(cpu, new_nid);
-
-	pr_debug("%s:%d cpu %d nid %d\n", __func__, __LINE__, cpu, new_nid);
-}
-
 static int topology_update_init(void)
 {
 	topology_inited = 1;
diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/platforms/pseries/hotplug-cpu.c
index b0c4b0f5ed61..640f52b799ab 100644
--- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
+++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
@@ -412,7 +412,6 @@ static int dlpar_online_cpu(struct device_node *dn)
 			}
 
 			cpu_maps_update_done();
-			find_and_update_cpu_nid(cpu);
 			rc = device_online(get_cpu_device(cpu));
 			if (rc) {
 				dlpar_offline_cpu(dn);
-- 
2.52.0


