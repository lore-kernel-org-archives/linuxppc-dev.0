Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 582EC606A31A
	for <linuxppc-dev@archiver.kernel.org>; Fri, 25 Dec 2026 07:34:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JEsra4Sk
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jwcv81tFdz3bnD;
	Fri, 25 Dec 2026 18:34:44 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798184084;
	cv=none; b=d5BGp/wFfDxe/pVoSJBNtv1lssDZHYc3dHOkw5gKPtGrzPYti15PsikeKOGBePxnWycI1ZNgRFDDrd+tSprejvWjQFWFGF6pUDyr6dGzdW10ATTms2CzBcgE1kav9XxKjH+l+rUh8C9R18GfvEzInBAzGaXqc8phsT4q4MHu/WWjBMOzSuzwQyX6T9HuBEwZicvMQoSfaZ5xdUXO3l6xMaBc5Yvi2gl19SnnvkU6CtD22q4YB4pAYHa2CDRFS6e7pCWH6I2Oe+JMLDYm5WKkVVGmhZGpr1bira2iwYUMf+PHE+wSe12YRHNwuC+wagW3SN/3JOSsMJe6Brcih4GBYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798184084; c=relaxed/relaxed;
	bh=KnWdM8aw8LG6su1LKogLgWepUGMaxR+Au8lpQ0EbBTo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=DJGokZhjNnULPmlJAh7gw2SqG8zv6k3u2xj0bM61vRcAdK6ltNXkAYIVAWOrGOZPhWxt1KO4LMNMlRBEUECkn05+BT3jt3jhgIA1c2vhwCJDoATxQmNDOMekQDFUgaYulc0qN/iE3JFTWdu6UdgHInSjEV9Ty6zuarBN0K1lEY5gDtqxJE4QlCvsJw9wywxk1QOkFHumzNa8AhGIByriDZFGIAYFupp1SSAzQ2JLZ33bVV14eYaBgP0gwmuVmzVDI3vt6CSUYDqEeGcZdGFZNICy+smVOm0hjzKQxvg2YHlQKS5GPrWVqPlpYU3Y3KELYnkb5v0KNvR4FNV2zx1pRA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JEsra4Sk; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JEsra4Sk;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jwcv73JRqz2ySS
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 25 Dec 2026 18:34:43 +1100 (AEDT)
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP4pSgG125238;
	Fri, 25 Dec 2026 07:34:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=KnWdM8aw8LG6su1LK
	ogLgWepUGMaxR+Au8lpQ0EbBTo=; b=JEsra4SkLpZ4vobUAe3i9/9VQJfKQUPun
	SpPRdb5TBy3N4kI2aTxK/NYS2OXOPwkIeCa2NU5PhvURQ8kOfO7aN/QjTaVxr/bp
	R2otgYG/SMS7dMlkHHk7nazvkaWJWXy6m1c4yztTWbzrW8hXPdCW2O0xCMBwGm+M
	pWd/8gOu5vHbIeHsVoiYJUX/i/yu9WD+uWrc3vyyEIXLAOuxUNk+suVOpkxa5r48
	8QiiGBKtb1Jkp2twa23qlwlLe4GGC/6jx6tRbM4flfCeQWyezPYuLXSfLY53MXu1
	bNU2Kj4/kkOLmVTpC2BtxzE10xddzMs4s/twcW55qwIcInwW1UuXQ==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmkruja-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 25 Dec 2026 07:34:27 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP44dUP1722223;
	Fri, 25 Dec 2026 07:34:27 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4js4r5jjc6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 25 Dec 2026 07:34:27 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BP7YPKW15073962
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 25 Dec 2026 07:34:25 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B361058056;
	Fri, 25 Dec 2026 07:34:25 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 215FB58065;
	Fri, 25 Dec 2026 07:34:21 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.87.153.152])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 25 Dec 2026 07:34:20 +0000 (GMT)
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
Subject: [PATCH v3 4/5] powerpc/pseries: Avoid repeated VPHN lookups during DLPAR CPU online
Date: Fri, 25 Dec 2026 12:58:22 +0530
Message-ID: <20261225072818.125821-11-srikar@linux.ibm.com>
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
X-Proofpoint-GUID: d0USOyv0smbEgnv6eaUAWpy0o7-CPTBV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAyOSBTYWx0ZWRfXxfiCrxxWihDR
 ih9rc8+KtOwar3gmDZsp687B8zQbbsSJqnsAO3OESKJp5lAIE79BhE9fzm57PbESCH0SX8QYxow
 fA2Fevw773xC2PUq141smas/5Ne5Jm0=
X-Proofpoint-ORIG-GUID: ljaGQhcEHAK3ktmFFp0lYhnmpTym4Qe1
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2e1c83 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=IbbN1oY41SOlxknM4XkA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAyOSBTYWx0ZWRfX8PLD2of0MofZ
 /4FKmfLNiyluf73zlljvcEwobto0njXdah6gERlRmEGtn13sSe2hTl/GL6XMo/kYlWyd8y7Xvbq
 8JLv17mtkfx7lnzywx2EpYhRW+ErPOo5itRVs6j4q0Sd8iGoBvIDHuKLGVctlvwXryhro4CEe5l
 6QFJfcJ1H4VTbjuJ9KkXw0d37dYlgzUGr3LsNhUBajttTkCu7LscF/K7wOpG/PfvDAM/YIRw3f+
 H5tFZoSrfy7HTUvgzIi7fot6kgjAhQp8pzvKaTe0GBt04tDMHhwwHJayTh0w+JFPDwKd0jhKxse
 P95gjmofnV/ZJuOFnEin1WzlEMXB9hhZtuMkVFNYqE7rIg0c36Zs/scRj1mWUVLwNvnojx+q1+x
 tOQb0y02kvAlbTEERpg+aLXa5jy18zK/05ENDunggm3nJ00Y9WRBItBgzdiRWCS7ab68x8j7/uF
 QQdQ0Em8b/hTZtTRVNA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250029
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
 arch/powerpc/platforms/pseries/hotplug-cpu.c | 2 +-
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/powerpc/include/asm/topology.h b/arch/powerpc/include/asm/topology.h
index bbe915f857e6..80b7e7c3aa26 100644
--- a/arch/powerpc/include/asm/topology.h
+++ b/arch/powerpc/include/asm/topology.h
@@ -122,9 +122,9 @@ static inline int cpu_to_coregroup_id(int cpu)
 #endif /* CONFIG_NUMA */
 
 #if defined(CONFIG_NUMA) && defined(CONFIG_PPC_SPLPAR)
-int find_cpu_nid(int cpu);
+int find_hwid_nid(int cpu);
 #else
-static inline int find_cpu_nid(int cpu) { return NUMA_NO_NODE; }
+static inline int find_hwid_nid(int cpu) { return NUMA_NO_NODE; }
 #endif /* CONFIG_NUMA && CONFIG_PPC_SPLPAR */
 
 #include <asm-generic/topology.h>
diff --git a/arch/powerpc/mm/numa.c b/arch/powerpc/mm/numa.c
index eedb430b6738..4e9010bc92f1 100644
--- a/arch/powerpc/mm/numa.c
+++ b/arch/powerpc/mm/numa.c
@@ -1426,14 +1426,14 @@ u64 memory_hotplug_max(void)
 #ifdef CONFIG_PPC_SPLPAR
 static int topology_inited;
 
-int find_cpu_nid(int cpu)
+int find_hwid_nid(int hwid)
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
index 5d84b85f98cd..fb12b0782e49 100644
--- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
+++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
@@ -394,6 +394,7 @@ static int dlpar_online_cpu(struct device_node *dn)
 		return -EINVAL;
 
 	nthreads = len / sizeof(u32);
+	nid = find_hwid_nid(be32_to_cpu(intserv[0]));
 
 	cpu_maps_update_begin();
 	for (i = 0; i < nthreads; i++) {
@@ -410,7 +411,6 @@ static int dlpar_online_cpu(struct device_node *dn)
 			}
 
 			cpu_maps_update_done();
-			nid = find_cpu_nid(cpu);
 			set_cpu_numa_node(cpu, nid);
 			rc = device_online(get_cpu_device(cpu));
 			if (rc) {
-- 
2.52.0


