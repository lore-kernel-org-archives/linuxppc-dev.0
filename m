Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 701E3606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 26 Dec 2026 02:29:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gz66e1HB
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jx6451Gb0z30VQ;
	Sat, 26 Dec 2026 13:29:09 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798252149;
	cv=none; b=aNaf72u8oFQQDPrpayuQ0MULbCfeQOEaUY/Nnqym375PChfCcEgFzR7unBPRXX7fzbCm3s8zPDy9QhMtwAbHIbnhfRN3rMmjki1BSVd6910JW1y4DzTTb3IE6HHsiE7RcC8yL3vQRsWAA8+eB4SN2Tb2tH0dh0CiO7cx+ogFJNClY8kc0a2qOOaDm7V3TgR68Zj4Ot9CxGaItyiHzt5OvZHpQheushBBhqJEZRSeQ14tHL/KdKPQDOaW7MI1u35fmuMerZUdCRms0K9jMRpKFBULDgsJGj+D547q7CBFWxuGeZ5yhcmsuI0p8fWhKO/uR76PLQNIq1agK2PwmZKh3g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798252149; c=relaxed/relaxed;
	bh=JKqcHQJgk6icb767z0npxKceYDbYKI2VxoDMK4WqADc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=dXminED8YNqjxQ37WStRA28/+MaijvDc7DnEnGKsknScoZwMd1RCNlKg80V7uhSMsmgnrLsudOd5LauLvjD9FnpyIqx6s4PVK9DWhUVijMhX2993orXCuo7EIk0wXqqmIRqkiPkj/GaauG0emWPl1UsSA/SZwetvkln/b9V2Yy5uRL4NB7HWffNiaRU4MnPIf4we4A1ftk7E/31Y3Brog8VSfG1bZwPYKVOSxy7v1Xgxw6A8IlPKnOOy/+pOTVP7x7/cwtLxL9Cnfzx4dp9eVLF3s9gQu5AW1pV1k4TNMgp8YFQCNBs0ewszUBv9LJl3rHjqCnf2QnPRbt/A9zcVfw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gz66e1HB; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gz66e1HB;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jx64432WPz30Vn
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 26 Dec 2026 13:29:08 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQ0Np2R2424179;
	Sat, 26 Dec 2026 02:28:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=JKqcHQJgk6icb767z
	0npxKceYDbYKI2VxoDMK4WqADc=; b=gz66e1HBUAPXhMfQdpqmsTK3dNvaDmGuV
	OuZMJA4ysJyRCqCK/K+9ia5DK79a4B3+sktARFtVjZUpDQqJ62iwJiEyW0fqHnX8
	+/SLzF5024hwhFzpu0KxMrwPJZ1kc6fCYUeRLvDwpBY1k/Ke/kaCKss7KaHbgCb/
	bvK7fKLDYRV3vw3T9OLlsMtkQit851RwS895LolPfBBYTevfRNUAsWQXM4xQ1XyA
	w4sCjJem3tmZDHRqu689jA5WG1RJbF2s6+4kc4cDsNEYVSjKH5geQ2CmRYsZZ1RZ
	kwgiTCL9vz7jVXvBLl92GjNEmCWRj/Zxfowc+fhlla8mWDM6dVCuQ==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt30hg70a-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 26 Dec 2026 02:28:58 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPNnG1Y734196;
	Sat, 26 Dec 2026 02:28:57 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jsy4v8tth-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sat, 26 Dec 2026 02:28:57 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BQ2StmF55116172
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sat, 26 Dec 2026 02:28:56 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9063058056;
	Sat, 26 Dec 2026 02:28:55 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2FEFE58052;
	Sat, 26 Dec 2026 02:28:51 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.50.205])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sat, 26 Dec 2026 02:28:50 +0000 (GMT)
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
Subject: [PATCH v4 2/5] powerpc/numa: Separate NUMA node lookup from assignment
Date: Sat, 26 Dec 2026 07:58:17 +0530
Message-ID: <20261226022815.250406-9-srikar@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDAwNyBTYWx0ZWRfXzdEp7iz23/V7
 1rhYmtAY08XteDzGe0Ab2MBQQy5gSEESLK6kWvQcwiSnhKuxWsje3QwM+Ed9dz/ZWAUvUwf34yR
 97MTxwRV5x8Pdu//pm9wwY40+OnODSw=
X-Proofpoint-GUID: semre8tRrCT4BMgdnLuHUBVo9BZGiQFT
X-Proofpoint-ORIG-GUID: UhKWodjG8eZ99J-zhZh58leLYiFdWcwP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDAwNyBTYWx0ZWRfX7cwNirST+wuZ
 FHi1pPzcfhTFbDP+NF4cElVeqJbdIvfma5ILLB3oHAM45X9rYvAI+nRZiXgbQy77VA4F5EligRo
 i5Fi+m78PSIPk+IHMaHl+Ixxmhc2OC6irF5O/dZxrgywDtBPeow1p58+q2VJvP5emxUOGKwoZX+
 k/L96RiCW/KBkF3itr4u/9rbtrCkCk5GYBnpYLtpxKCsf0gBkus4GF+ltvvNdpXFcEDUXeQFgFO
 9Sd0ybycsal2lqQ666pn9pi4ePwHSv5qQp+PAKjXGYufNwim4FsNxgB98IGfntAzX2b7a8xLpym
 1FRRTIBpkvSU8KMRO50ZXsRVcVS3Xoh8n36gHhJONtku0V33AG+UNo0/UUrafdB/vYsx9AnHyZN
 t9qj8ZDX6fxzFsN2MsNF+Ogn6/66jPYXplqXBiE2b9PxWPV/r45+XoBbJji0ekOnvuCNnbsmGZI
 7xKk7+f5dZMxRbGwbXA==
X-Authority-Analysis: v=2.4 cv=ScFi5fRu c=1 sm=1 tr=0 ts=6b2f266a cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=2ZGVvGO4feCUYI7pJisA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_07,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260007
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


