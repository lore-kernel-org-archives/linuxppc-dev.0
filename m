Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D04BC606A31F
	for <linuxppc-dev@archiver.kernel.org>; Sat, 26 Dec 2026 02:29:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VDg12z5d
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jx64H0h2wz3bpW;
	Sat, 26 Dec 2026 13:29:19 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798252159;
	cv=none; b=SN0Xg23K2rIAoHnyXr0WsIIR69vlHedCKJAvjgRwvIDqgsk603b6mbsyEA1Cc2Un2/n7gBOU3iPh5iIkOkRHTPC6Cxrn4pN1ObuHdBAR0JXvXM3IdzZOng36nrCMaJTdgWvtCGIEkvaBkGW+eVxpIxUNB9p+jt4nP2WIM6vloEg9brvOtA8tl/zFrr/miaGB4Wu84MgFE7gJJ4koFbMurDzNsSBL6PSNoOC3cABMeIRmIZoEY78vjynGZaEWn5tRXnfte5WZq1vWlfyp8RhzaUcsWFpzKUsGO/Y3woViK2BnJ22rE+J+PfAD3ozX6Hm6sjvreixfgKvGTckVrJJZbw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798252159; c=relaxed/relaxed;
	bh=tNXsatj/9YIusWxhip9DVu68P1GioXleXbSU1W+CT3I=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Eqx5Mr16nTHOZqDcimpTLrdfPCyj0YVo6lLngGZqjfPZiRzWHEenj1MSWuNieU7u1b2ACud+equhn5xZCNVu3dbsjae/YCcx+1akW5HkUHKvbfE+o7JlZAHgwlYYk8xdwVRjcgjImSGU1e/m6n89/szLTCvCWusWMzNC6V1Yc0KFH5amf+6b/tJdOjlC9f83HqNhgMEWxZzpZ+86xIH8blwYqR88ggm7LwvBP0cM+5T7cs66yxoEU6tBrF+2nbij0YeVbPjyTqDdGX5jYnUbQRyOO8CVMtXR0F3PboZbmG82ny8B65XaZv9gyNPUU48+9povnS3qTcdZxV5yfDE3AA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VDg12z5d; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VDg12z5d;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jx64G2RnCz3bpM
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 26 Dec 2026 13:29:18 +1100 (AEDT)
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQ00KLb2349689;
	Sat, 26 Dec 2026 02:29:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=tNXsatj/9YIusWxhi
	p9DVu68P1GioXleXbSU1W+CT3I=; b=VDg12z5dIY8LKdYpZX9+z8IJNqRf+3DC+
	6dM2jTYBnW75CEW3IcZ/fgYJlIGHUtuZzx1EW9dQ/9eZ8gS2wVkrrSz0RZoxiRDq
	bVKe/tJikAD9QR1p8GvkJdlM5UWh31iVuBeVQe7fY9JC6gGJ+QyG+QBuWUt1XfCR
	WuGzR9Wbos50FH5VI2ufQLuVZ/D9MRs19Q6LNgZwgTC5vV6yb0fbsF75N4AChRUs
	y/k5uhPHIDVeOKA+sX2dYC3BPdCltZYKQcRbpQO0wImbwhDkO5gHQN5ER+bGzvSH
	v9YUFTqNg5tHiUykQYf34bZeUboYxWbkV1KQiSeOC3/05vcoKTbMQ==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmkuaat-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 26 Dec 2026 02:29:08 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPNnH8R734227;
	Sat, 26 Dec 2026 02:29:07 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jsy4v8tu1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sat, 26 Dec 2026 02:29:07 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BQ2T6CP21562048
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sat, 26 Dec 2026 02:29:06 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C642258056;
	Sat, 26 Dec 2026 02:29:06 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6534B58052;
	Sat, 26 Dec 2026 02:29:02 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.50.205])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sat, 26 Dec 2026 02:29:01 +0000 (GMT)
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
Subject: [PATCH v4 4/5] powerpc/pseries: Avoid repeated VPHN lookups during DLPAR CPU online
Date: Sat, 26 Dec 2026 07:58:19 +0530
Message-ID: <20261226022815.250406-11-srikar@linux.ibm.com>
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
X-Proofpoint-GUID: vw9jLJNJYUo-sX-zfeJzWxHbwvCPkW-z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDAwNyBTYWx0ZWRfX9dgyJaTZNS5W
 Vlym+i2kl0r42Y5MXBfmBS18pIXmuuhEPBg+NUn05D5/Q/g1qHY9y+MIBEI6VzKyM7TVA/jxl3F
 yl+Gt3Ons+vC5A74MrlNsiOG1b/5tbU=
X-Proofpoint-ORIG-GUID: g0yuXnfz8o5ekGYPfVeGjk962I1fQh2K
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2f2674 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=IbbN1oY41SOlxknM4XkA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDAwNyBTYWx0ZWRfX9F3sub1RR3MD
 vD+OZhGri0l1PpMqWuq7CmWg/tVqhUrRf+jxmtMnMSiCZXSUgvlLfjIYR05Jl3B/pKB5OFfo4LM
 cVLErLvwURRgn4nXYpfMpKkhmf9a1KDQx+8BIvx7OLwuacZ1rONXe41CCfDaBMJ5yGQtGFO2VQp
 zZKD+62XgFzaiLlvg3jC8U/rKsvGM2lc5S149YFAeWIH1ZXmXyfnNEdQBHdabYrisiFeAwb4bNW
 zbueD2IVqsTF8yV3fnxPKgM/MfbTwbat3Tww58k53N4vt5/ZCeZ8DfWJNtM2xl0iG44hiEW+hDx
 HJczL4ZcPVsIUcfxUAlgherrMO9FxoURuPRL9vYkjvW9Ym2RMeYDaa8lFsasALDmHMWGa0TtMAP
 hDDEVe1POcARg1lEzjApwTQcYuCDFiqXaAQfYPW46AQmXuxPLrtjJL98epsWqX/kknrs4AnXd+4
 ZC3x9DOIg567Mf7UvNQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_07,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260007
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
 arch/powerpc/platforms/pseries/hotplug-cpu.c | 5 ++++-
 3 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/arch/powerpc/include/asm/topology.h b/arch/powerpc/include/asm/topology.h
index bbe915f857e6..8052d8cdd914 100644
--- a/arch/powerpc/include/asm/topology.h
+++ b/arch/powerpc/include/asm/topology.h
@@ -122,9 +122,9 @@ static inline int cpu_to_coregroup_id(int cpu)
 #endif /* CONFIG_NUMA */
 
 #if defined(CONFIG_NUMA) && defined(CONFIG_PPC_SPLPAR)
-int find_cpu_nid(int cpu);
+int find_hwid_nid(int hwid);
 #else
-static inline int find_cpu_nid(int cpu) { return NUMA_NO_NODE; }
+static inline int find_hwid_nid(int hwid) { return NUMA_NO_NODE; }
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
index 5d84b85f98cd..a0f41e34d75e 100644
--- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
+++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
@@ -394,6 +394,10 @@ static int dlpar_online_cpu(struct device_node *dn)
 		return -EINVAL;
 
 	nthreads = len / sizeof(u32);
+	if (!nthreads)
+		return -EINVAL;
+
+	nid = find_hwid_nid(be32_to_cpu(intserv[0]));
 
 	cpu_maps_update_begin();
 	for (i = 0; i < nthreads; i++) {
@@ -410,7 +414,6 @@ static int dlpar_online_cpu(struct device_node *dn)
 			}
 
 			cpu_maps_update_done();
-			nid = find_cpu_nid(cpu);
 			set_cpu_numa_node(cpu, nid);
 			rc = device_online(get_cpu_device(cpu));
 			if (rc) {
-- 
2.52.0


