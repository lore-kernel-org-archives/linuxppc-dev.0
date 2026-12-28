Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9329606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 06:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=O1hA7C36
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyRY14MCnz2xS2;
	Mon, 28 Dec 2026 17:40:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798440021;
	cv=none; b=dk3Wn+fHnf0UugQXE+O/C6HX4fdv/7AkI16FWh3iHenLIyCPUMGgmEcbADoWKkFJ1s6CL8VVmKG/EMwK/vvPrSEVemjZCMOawHxJACZyxf3epZQ8Jv03MGXTq2fUpJU3le3rBbFVXw9Pga6Ad0dGYUs+lwf10YTU2bzLQlX48I06YuJbPK7Vn2wKcNfxPxOWX4gFc7IIU71NA2eE93WRUlxIX0YgsuNmEwxnHlfZrc759hwWHxjxqbT0L3rOooQk5sul2QRFe8k/Hq69TvodokA1XQksgyIoYcDs4wbl5/YNhbKOEXDs8dCDKTdBL+EBMn4wTTrOnMDQvAtqjd9kzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798440021; c=relaxed/relaxed;
	bh=PfejwIX13vq+bA2HSwWM7Q3+V0RaWvoPirvUpV7+sm0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=lzCPiSUNe8yPRvGpOXfzMmOJYFY6gtb7ayjyxpkyPH4G6VEjWqP96NSs1teMnXYu4Ohq55ftlpCt6Cdwcj7BKI3ofZoEbuc9Jv/iFwC/visCaGQiGHJa1u+DfK+1PJX2WwGwSBOiw15k0U0jA5RM/SozSVg20LzheasB0EdSlWlFiUfuqiYpQQkuyB4WihTvpnjLXioaZf7WQtbaMSQ3BoFWZEwKxRJb+Zc17S1nP5UxPRThm5tYor3k8ox+CY/+NeEZaDin05Q6scRIAs2/DXpdYGn4cmQltkM0F03CBNphYtsmNF8327ekyzYJfOLOkKWjJhtP6PGP+Ntg7AMjdQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=O1hA7C36; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=O1hA7C36;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyRY066lYz2yjs
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 17:40:20 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS40UOZ2781614;
	Mon, 28 Dec 2026 06:40:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=PfejwIX13vq+bA2HS
	wWM7Q3+V0RaWvoPirvUpV7+sm0=; b=O1hA7C366OnIh+suvidiCb0h3S9o90b2x
	Sy+yV3v7c15MR2XWxlfw06DCyRy1AnEwdBcHOwn64J8nLGW25MjJy5vWLysqi+hO
	j0QmiBMOtAUDb4VeH8cfAWQifmcRlQryHrkEeXfrcp1Om4quLt61IJgfmOaHaYUF
	JlVGOIj9xV4Zj77L6Ricr7sS8wqRze3qiD4NjSILSXO4vC9s/j5qZMjNXW2aFQv2
	cnMrzXLiLqJv0Pw8cnPUv1Sr0mNENoOuVTAO20IMMUSAtAh3Q0ngycddsAsl3xTy
	h2SImBMTvBflpqJ30xb8/PLKcI6Oxb1y25SVdBk8y+nMrlw+fuI5Q==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt40dwnuq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 06:40:09 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3nkRD1976392;
	Mon, 28 Dec 2026 06:40:08 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jtsdgkg8r-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 06:40:08 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BS6e7lP4588212
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 28 Dec 2026 06:40:07 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8F71E58052;
	Mon, 28 Dec 2026 06:40:07 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 107DA5805A;
	Mon, 28 Dec 2026 06:39:51 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.52.181])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 28 Dec 2026 06:39:49 +0000 (GMT)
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
Subject: [PATCH v5 3/6] powerpc/numa: Separate NUMA node lookup from assignment
Date: Mon, 28 Dec 2026 12:08:31 +0530
Message-ID: <20261228063829.755914-11-srikar@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyNCBTYWx0ZWRfX4yRQ2RdQF8sv
 9peZ49j2FFCT0jraWxTBjoIsMusK4Cb+clfmhCCcUp35HFDX8pPNkFQwKsNcTlHkE8q4FnEZQjo
 iOa84xdHphN981XIocWhc9cs9bYNYV0=
X-Proofpoint-ORIG-GUID: nLH4JGRu64N4sN2Qo3aBVP-6tuEhwzZT
X-Proofpoint-GUID: SifzmXe_wUAGG_0rwghKXTBx9UquW4uy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyNCBTYWx0ZWRfXzzYCapWWVtFI
 HV61vrrFU/8BWpm7G1/xVhPOakulHctxGhKbd5JAibtk4hj6KxE/1ZSgw/6Vr8plamaTs+uWPvS
 m9GAWalgZRgZuTNryJvRmyIvciYh4oaflw7e93pKdGO+DXLoOxS7hg3XFI9Myb/b6xKOSZEVUQx
 SzfrvMOAx8qRah5O5h9vailzc0DsOBpfc3EE9IqfrkUgikCz53nL3bGAuIl1YhdS0ItGmpTZKqW
 r/NyycS4Z9NDl6Eu3YQxf59dhEeCIGvTcH2RySYI/4Ge/SPMYvPBvmA3Smgax2Q6Sl4zJIOFGW3
 o6AvY1ApuSJdlb/R59jOBuaqxr1wtkmgYmAtIQvhvFyQNOBNxbh/32u8F0REt25iqphUuxZ/+aZ
 GFQb6YegPJK72BsAsNvhnIzH8q9vZoLHhf3Llp/LmlCCDMs8MewgWh3JGpHF8moQ5E8yL3BExpa
 cjERxdNj5jlaJ5kp7bA==
X-Authority-Analysis: v=2.4 cv=bufZl0ai c=1 sm=1 tr=0 ts=6b320449 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=szQnE0k_SxV8Vz7b57IA:9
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

Update both the NUMA CPU lookup table and the per-CPU NUMA node mapping
before bringing the CPU online. This ensures that subsequent CPU
initialization uses the same NUMA association.

Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
 arch/powerpc/include/asm/topology.h          | 4 ++--
 arch/powerpc/mm/numa.c                       | 7 ++-----
 arch/powerpc/platforms/pseries/hotplug-cpu.c | 6 ++++--
 3 files changed, 8 insertions(+), 9 deletions(-)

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
index e917e7c418eb..e2c3cb4cc904 100644
--- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
+++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
@@ -401,7 +401,7 @@ static int dlpar_offline_cpu(struct device_node *dn)
 static int dlpar_online_cpu(struct device_node *dn)
 {
 	int rc = 0;
-	unsigned int cpu;
+	unsigned int cpu, nid;
 	int len, nthreads, i;
 	const __be32 *intserv;
 	u32 thread;
@@ -434,7 +434,9 @@ static int dlpar_online_cpu(struct device_node *dn)
 			}
 
 			cpu_maps_update_done();
-			find_and_update_cpu_nid(cpu);
+			nid = find_cpu_nid(cpu);
+			update_numa_cpu_lookup_table(cpu, nid);
+			set_cpu_numa_node(cpu, nid);
 			rc = device_online(get_cpu_device(cpu));
 			if (rc) {
 				dlpar_offline_cpu(dn);
-- 
2.52.0


