Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CCF2606A31A
	for <linuxppc-dev@archiver.kernel.org>; Fri, 25 Dec 2026 07:34:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rUYguOuL
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jwctm2HKFz2yQG;
	Fri, 25 Dec 2026 18:34:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798184064;
	cv=none; b=n5AffF1Cxv3mdenxh3chq52ZSZVrbQ78hIWJnrg6ZgioxvJWMwON1cF+OfTuu3WU0LFSlPxPtYuuli6h566B+phcBwOl54tJVxIgBRBO8zv2Fe795ZVLHyyTdUByXOChZOvuzojGlt1XB/PkkDJG4VRm4ROyGxVP3/Dy6UiC2BUeJib1UISdyG+NR3jTdbxrmlT1XJGaufYDXqCZJbq9DX3Ep3de88BUw84CVv5XlF6DVYB2zUD+RF5/STpPoSK6aS8HawGk0W6NEdbpqE/ciaxE2uKhFzJBq+3E9rmmANXURGRYpUiDDbe75kkXeQZCDvU8vyGQVjYqS+D74DMZKA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798184064; c=relaxed/relaxed;
	bh=JKqcHQJgk6icb767z0npxKceYDbYKI2VxoDMK4WqADc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=WeoL6cZD6Qc+aLSKN7K/yPbBk6ljZB2RpT5gqo2aAJM0C8aFKvxPP+TbSvSNfxDllG+xIAOYShnNiFoaRjvNW4hwC4bKcRMaJ0ltDgjaKkD1Q9aqEyKpco0a0F9Rh2Ja/H3/AzcPO+zYEW77D2fQ4gswZFwBafh4yw7y2ER2G5Gp1HchO79NVTuMV3m+Yi6KS4z0MJopdnwVQ/ONGKBiDJ10thh6Qo/L6Qscjk7iS63ycsgppGpCoI+azms1D6v2TTw6163ulW8yOwxmZKGRSElUN9m7cu5hD2fA91t5KNEkpqPnMARvxi9wpRdhaNDT+wVuOPpahWKporpmM+S1WA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rUYguOuL; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rUYguOuL;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jwctl4tTLz2yMn
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 25 Dec 2026 18:34:23 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP40eTf153086;
	Fri, 25 Dec 2026 07:34:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=JKqcHQJgk6icb767z
	0npxKceYDbYKI2VxoDMK4WqADc=; b=rUYguOuL/F0PLndZatAu8TwbtWiLjHScd
	2xWQ7Ute2n0vbHzr8rpCL5fR4wAVwggrJ2oHhRQGpDXUGusx6cMWR6kEM3iCDkqH
	R42yzJOJZ3EN43MlQEWCy7ThUSR/Pa+clZOkcO5c4jr6lcQasmCsx3uCuMb1ksSY
	/DrqTIvEw3H5QTBXbOR9q342tTwTRzpl4PojwxKnqJ/a83awiMgPp9lpK7q1X/B/
	cwM9uN6pbExLjNTfscsKJWVwmvlkk3QqHSlcD7K150Br5Uv4If7B7Jxz2liDUC8c
	/L58kWcuzcogjrAxat+hFd1/mdupTjKPq1lwWD7wqbdWSFrolJ99A==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp5hdss-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 25 Dec 2026 07:34:15 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP72W4L781767;
	Fri, 25 Dec 2026 07:34:14 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jskrh02fw-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 25 Dec 2026 07:34:14 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BP7YEvf29622860
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 25 Dec 2026 07:34:14 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 028B058056;
	Fri, 25 Dec 2026 07:34:14 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6487F5805E;
	Fri, 25 Dec 2026 07:34:09 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.87.153.152])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 25 Dec 2026 07:34:08 +0000 (GMT)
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
Subject: [PATCH v3 2/5] powerpc/numa: Separate NUMA node lookup from assignment
Date: Fri, 25 Dec 2026 12:58:20 +0530
Message-ID: <20261225072818.125821-9-srikar@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAyOSBTYWx0ZWRfXzccGPV4/taTl
 1OANMJe2rFvzt1Qz6nBKxU0JMqhG77N3UavNf64GARMAqsBUxTG7CGyCz2giyOHN+YSRxchq91e
 HiuyWF7SFzflfDZfOHKMC0cRi2U13dI=
X-Proofpoint-GUID: rTfIxjj_AcY7P8-P9G1efYjG2R0ZN6qi
X-Proofpoint-ORIG-GUID: 6hHRMgVBWKvDG1kwkKbNOa3BxfHwZ7Lf
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b2e1c77 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=2ZGVvGO4feCUYI7pJisA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAyOSBTYWx0ZWRfX0ihfivITlQGt
 6Pd1/09j0jcUNhejhraPeTTn0pF5PawK2D3z4PVuqHH+xBc8b9IIvCGStzNdcwbumkuCW9vYOqg
 eB3vs7uzPjlm7KvmQHK/uuhYsVyvNByWRpQqTbY0tJ4nE/w9JV2BfqA7gGi/M3gBgknT8jis/kh
 bL9l0WGYRncsJAWAT9c9WAr/yBOleluUVCIwTyAxkPT1XqvpKyB1k4Sd+zZ4Yz5DcvixUEHKCoQ
 o7uMvTvCqDllOB0wC7O+ms7pQE9js++h6ChY1mfNtsU5OB5oddiupKUavHki6eKbOfSIlDIT0Yh
 igWSpR9oA+u4BEvV9eTcwz7U9y+CSk1i/WiQEu95bFXbEr5PEGfeks0BI3jBVs5RFQ7J8HYbDpV
 WHgdPt+ddDe3VykekCTYjGMqwOd0cqJ3UDNci2pUNZD3cYHAqQPX8gx/OZ60emJI8J5HAGyFAVs
 cb+9aB1NREvjj0Vz7AQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250029
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

find_and_update_cpu_nid() currently determines the NUMA node of a CPU
and updates its CPU-to-node mapping.

Separate these operations by renaming the helper to find_cpu_nid()
and making it return the determined NUMA node. Update the caller in
dlpar_online_cpu() to assign the returned node explicitly.

This allows subsequent changes to determine a processor's NUMA node
once and reuse it when initializing multiple CPU threads.

When VPHN does not return a valid NUMA node, use first_online_node
as the fallback. This ensures that the CPU has a valid NUMA mapping
before it is brought online.

Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
 arch/powerpc/include/asm/topology.h          | 4 ++--
 arch/powerpc/mm/numa.c                       | 7 ++-----
 arch/powerpc/platforms/pseries/hotplug-cpu.c | 5 +++--
 3 files changed, 7 insertions(+), 9 deletions(-)

diff --git a/arch/powerpc/include/asm/topology.h b/arch/powerpc/include/asm/topology.h
index ef2a280ebcae..bbe915f857e6 100644
--- a/arch/powerpc/include/asm/topology.h
+++ b/arch/powerpc/include/asm/topology.h
@@ -122,9 +122,9 @@ static inline int cpu_to_coregroup_id(int cpu)
 #endif /* CONFIG_NUMA */
 
 #if defined(CONFIG_NUMA) && defined(CONFIG_PPC_SPLPAR)
-void find_and_update_cpu_nid(int cpu);
+int find_cpu_nid(int cpu);
 #else
-static inline void find_and_update_cpu_nid(int cpu) {}
+static inline int find_cpu_nid(int cpu) { return NUMA_NO_NODE; }
 #endif /* CONFIG_NUMA && CONFIG_PPC_SPLPAR */
 
 #include <asm-generic/topology.h>
diff --git a/arch/powerpc/mm/numa.c b/arch/powerpc/mm/numa.c
index 81345107f386..f328013557d6 100644
--- a/arch/powerpc/mm/numa.c
+++ b/arch/powerpc/mm/numa.c
@@ -1422,18 +1422,15 @@ u64 memory_hotplug_max(void)
 #ifdef CONFIG_PPC_SPLPAR
 static int topology_inited;
 
-void find_and_update_cpu_nid(int cpu)
+int find_cpu_nid(int cpu)
 {
 	int new_nid = vphn_get_nid(cpu);
 
 	if (new_nid < 0 || !node_possible(new_nid))
 		new_nid = first_online_node;
-	else
-		// Associate node <-> cpu, so cpu_up() calls
-		// try_online_node() on the right node.
-		set_cpu_numa_node(cpu, new_nid);
 
 	pr_debug("%s:%d cpu %d nid %d\n", __func__, __LINE__, cpu, new_nid);
+	return new_nid;
 }
 
 static int topology_update_init(void)
diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/platforms/pseries/hotplug-cpu.c
index c4f7348aa035..5d84b85f98cd 100644
--- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
+++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
@@ -384,7 +384,7 @@ static int dlpar_offline_cpu(struct device_node *dn)
 static int dlpar_online_cpu(struct device_node *dn)
 {
 	int rc = 0;
-	unsigned int cpu;
+	unsigned int cpu, nid;
 	int len, nthreads, i;
 	const __be32 *intserv;
 	u32 thread;
@@ -410,7 +410,8 @@ static int dlpar_online_cpu(struct device_node *dn)
 			}
 
 			cpu_maps_update_done();
-			find_and_update_cpu_nid(cpu);
+			nid = find_cpu_nid(cpu);
+			set_cpu_numa_node(cpu, nid);
 			rc = device_online(get_cpu_device(cpu));
 			if (rc) {
 				dlpar_offline_cpu(dn);
-- 
2.52.0


