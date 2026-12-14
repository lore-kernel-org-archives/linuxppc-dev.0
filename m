Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68DFB606A32C
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 08:36:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=HJ9qNM8c
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jntnL5RzTz3c47;
	Mon, 14 Dec 2026 19:36:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797237382;
	cv=none; b=CfUhW2/CKjKf4vuMHSUdbd27s7Au/XG9WZZ0WcT2guNxLQIQx6zetPP8YRB2hc6tD6t/ESHBuXgmEdXBILCMwytqUXcEIb3NlgOP34oEs7pAXC4r+KiZkib9CypjmTzT46nSH9NSW5LshTNlBwv7mQ2cULiPAAZwX7OdAPf9G9MGY/NkIMDytQyd7a8LlFcvCavnQL8rkqCpTlPQ7GSxzJzHAOz9F+HVox5kULroO1AUoTQhZXhJyikBTsy3W5JZiFtDxlOJn92Cy4VE+O4npXYvmeonwOLRDBl/00fvN+Rb42hvhg0lmYL9sAovjkU95cHcLZbXaonBRIThLy+VYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797237382; c=relaxed/relaxed;
	bh=NcNPeC3OMSmo16GKZf9TGzp14GyBqFhyQrVQ3LRosOQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=mQoc89XJsyYFoklL8Fw3J2tY/Vx9PZeKoXhPBSTXBTrgt3MLCMzdqp2cVDBQS0mQSUpn9H7AXLk1NDh+3JgA14lYETf4gkgpqxLipRiTpRg0IDMnKyNb0XHbR5r1QUwuAbaj3FvnoeG2NmvheN6GJ5gKJPFNqLueAkEYyz/IaURNbdrkgpl4WxudGyAsOCgEnJthrWmMWhQPU+SQP47FuJxd5V5KpAnLByTuUeSCOPeXpx3yrjh9fV9dZ0n3Qo+hOahBGPIjj6qPCgFKtkeWPgxTxY4NEl4/f23V9OzQxcR97mV9yrX+OwvHu7iW99PJtQek7gNW1vh8xZ9Aw2iC1g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=HJ9qNM8c; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sourabhjain@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=HJ9qNM8c;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sourabhjain@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jntnK5VCLz2yjg
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 19:36:21 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7USOJ1042524;
	Mon, 14 Dec 2026 08:36:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=NcNPeC3OMSmo16GKZ
	f9TGzp14GyBqFhyQrVQ3LRosOQ=; b=HJ9qNM8cOVsZciuCWdj0JNp5WV72b0jma
	xFM7GbRyxj1xxtfgsIi3Mv/1vpf8Ls2zLtw6TDVqnfzCYRFvgcYUv9P9ATtosVGi
	ZjLd2/Vt46xo8fwuxevHH4+hB5fmPYaerWaEsR34HOSLLrzMEH6QJtHSyLnQ8e3u
	W3FAhCc+0VN8jMJdd2+Oa+Wlbt1cd9IVmfqbcFIfZWJX94R/Amu1mm/7XFPBDaYq
	PWWIWi0ZF0KSDH86TgvS8Lf55EOgfbgkkO4D0nDw1Ooxo7XfY9jgsskFoX5ouPYq
	hqp7XIJ1oz/nPwVnPRNwgyteWbHqTx+2GL5SxEsgfktc6I3U98vuQ==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjpcqma-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 08:36:08 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7YIBL4031211;
	Mon, 14 Dec 2026 08:36:07 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhgyvc7rm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 08:36:07 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BE8a5fm3277336
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 08:36:06 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DF1CA58063;
	Mon, 14 Dec 2026 08:36:05 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 653B358056;
	Mon, 14 Dec 2026 08:35:57 +0000 (GMT)
Received: from li-4f5ba44c-27d4-11b2-a85c-a08f5b49eada.ibm.com.com (unknown [9.43.92.98])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 08:35:57 +0000 (GMT)
From: Sourabh Jain <sourabhjain@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
        ritesh.list@gmail.com
Cc: npiggin@gmail.com, chleroy@kernel.org, shivangu@linux.ibm.com,
        hbathini@linux.ibm.com, mahesh@linux.ibm.com, adityag@linux.ibm.com,
        venkat88@linux.ibm.com, stable@vger.kernel.org, haren@linux.ibm.com,
        kexec@lists.infradead.org, baoquan.he@linux.dev, pratyush@kernel.org,
        akpm@linux-foundation.org, Sourabh Jain <sourabhjain@linux.ibm.com>
Subject: [PATCH v4 1/4] powerpc/mmu: do MMU type discovery before crashkernel reservation
Date: Mon, 14 Dec 2026 14:05:40 +0530
Message-ID: <20261214083544.156366-2-sourabhjain@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214083544.156366-1-sourabhjain@linux.ibm.com>
References: <20261214083544.156366-1-sourabhjain@linux.ibm.com>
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
X-Proofpoint-GUID: GmYPY69uh7vSSMyV30GfQH3fXNEoAK4Q
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b1faa78 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=pGLkceISAAAA:8 a=VnNF1IyMAAAA:8
 a=bbawtwL6tTt_ul8dUhYA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzMyBTYWx0ZWRfX88FxqkZNbB0h
 FLIuj9E8CcVt3byGaKhqesQ9fJotuORteArCYOhSsiGIG2oib083wEiYRo+aqWNjb3+CWgwlrk7
 BZxFM6usqOKzCCWZHaTlSxDzz5bPRx0=
X-Proofpoint-ORIG-GUID: EZWl_yoN6CV-WJ84PEvKfeO72P5MJlne
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzMyBTYWx0ZWRfX6/ukDZspfU3N
 g2KWFCOjCkztnZ15jjWxCJGHL6OmQ8RUaY7PLTfnuY5OJYaksX99vOgFUz4qc+dqrpuVlCRKpYb
 s1wRfiqBK8yHuGB3hvhw9IUZGhsrKTMfEqjuFvQX1mxsTf0fKfO+zwZXqiV6ywZEObmK47tWmqT
 BlTXZtU0lhPkjJ8poRyrlJayz3o5SeiyBY9T36o6/2OgOGgEGDPwZkA2eIgAkJzxM+c//XeFshP
 JK7BcKizg7TMypcfhCUqOvJEPqH2PM3jxmgCvq1L7ZfTRTedYdaLmtQTankM1WDB97Q2+S5qxcv
 0dXJdqH/RjlnSH3AXWxosNWFF7RL5h4dU41AkTnT1hBY9UjVuJL56b5thXwlAiEXnIyZgeMWjx3
 tjcha5CbNelLtzASlbW4K+HqBz5nWKQ267odkUZwbgOA20hhO6NWsxV1+1M3rI5IEZfhyE1Rz0p
 jZFE/Jl3JjgWCgxhr1w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 priorityscore=1501 adultscore=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140033
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Crashkernel reservation on high memory depends on the MMU type. In
particular, arch_reserve_crashkernel() needs to know whether the radix
MMU is enabled when selecting the crashkernel reservation.

arch_reserve_crashkernel() is intentionally called early during boot.
The crashkernel memory needs to be reserved before other components
make memory reservations, as those reservations could interfere with
finding a suitable region for the crashkernel at the required offset.
Therefore, moving arch_reserve_crashkernel() to a later point is not a
suitable solution.

Instead, make the MMU type available before arch_reserve_crashkernel()
is called. The MMU type is determined from the FDT and kernel
configuration and is recorded in cur_cpu_spec->mmu_features.

early_radix_enabled() uses cur_cpu_spec->mmu_features to determine
whether the radix MMU is enabled. However, the MMU type discovery was
previously performed as part of mmu_early_init_devtree(), which runs
after arch_reserve_crashkernel(). Split the MMU type discovery from the
rest of mmu_early_init_devtree() and perform it before
arch_reserve_crashkernel().

This makes early_radix_enabled() usable from
arch_reserve_crashkernel(), which will be used by the following patch
to select the appropriate crashkernel reservation on high memory.

Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Signed-off-by: Sourabh Jain <sourabhjain@linux.ibm.com>
---
 arch/powerpc/include/asm/book3s/64/mmu.h |  1 +
 arch/powerpc/include/asm/mmu.h           |  1 +
 arch/powerpc/kernel/prom.c               | 29 +++++++++++++-----------
 arch/powerpc/mm/init_64.c                | 26 +++++++++++++--------
 4 files changed, 34 insertions(+), 23 deletions(-)

diff --git a/arch/powerpc/include/asm/book3s/64/mmu.h b/arch/powerpc/include/asm/book3s/64/mmu.h
index 48631365b48c..d820640f2739 100644
--- a/arch/powerpc/include/asm/book3s/64/mmu.h
+++ b/arch/powerpc/include/asm/book3s/64/mmu.h
@@ -208,6 +208,7 @@ extern int mmu_vmemmap_psize;
 
 /* MMU initialization */
 void mmu_early_init_devtree(void);
+void mmu_early_init_type(void);
 void hash__early_init_devtree(void);
 void radix__early_init_devtree(void);
 #ifdef CONFIG_PPC_PKEY
diff --git a/arch/powerpc/include/asm/mmu.h b/arch/powerpc/include/asm/mmu.h
index 4fd7f81a2930..dd9849e07980 100644
--- a/arch/powerpc/include/asm/mmu.h
+++ b/arch/powerpc/include/asm/mmu.h
@@ -385,6 +385,7 @@ extern void early_init_mmu_secondary(void);
 extern void setup_initial_memory_limit(phys_addr_t first_memblock_base,
 				       phys_addr_t first_memblock_size);
 static inline void mmu_early_init_devtree(void) { }
+static inline void mmu_early_init_type(void) { }
 
 static inline void pkey_early_init_devtree(void) {}
 
diff --git a/arch/powerpc/kernel/prom.c b/arch/powerpc/kernel/prom.c
index d218c8cc1f73..c4ef8739f619 100644
--- a/arch/powerpc/kernel/prom.c
+++ b/arch/powerpc/kernel/prom.c
@@ -852,6 +852,22 @@ void __init early_init_devtree(void *params)
 	if (PHYSICAL_START > MEMORY_START)
 		memblock_reserve(MEMORY_START, int_vector_size);
 	reserve_kdump_trampoline();
+
+	DBG("Scanning CPUs ...\n");
+
+	dt_cpu_ftrs_scan();
+
+	/* Retrieve CPU related informations from the flat tree
+	 * (altivec support, boot CPU ID, ...)
+	 */
+	of_scan_flat_dt(early_init_dt_scan_cpus, NULL);
+	if (boot_cpuid < 0) {
+		printk("Failed to identify boot CPU !\n");
+		BUG();
+	}
+
+	mmu_early_init_type();
+
 #if defined(CONFIG_FA_DUMP) || defined(CONFIG_PRESERVE_FA_DUMP)
 	/*
 	 * If we fail to reserve memory for firmware-assisted dump then
@@ -883,19 +899,6 @@ void __init early_init_devtree(void *params)
 	 * FIXME .. and the initrd too? */
 	move_device_tree();
 
-	DBG("Scanning CPUs ...\n");
-
-	dt_cpu_ftrs_scan();
-
-	/* Retrieve CPU related informations from the flat tree
-	 * (altivec support, boot CPU ID, ...)
-	 */
-	of_scan_flat_dt(early_init_dt_scan_cpus, NULL);
-	if (boot_cpuid < 0) {
-		printk("Failed to identify boot CPU !\n");
-		BUG();
-	}
-
 	save_fscr_to_task();
 
 #if defined(CONFIG_SMP) && defined(CONFIG_PPC64)
diff --git a/arch/powerpc/mm/init_64.c b/arch/powerpc/mm/init_64.c
index 0e777d7dc332..f0a148bbc7de 100644
--- a/arch/powerpc/mm/init_64.c
+++ b/arch/powerpc/mm/init_64.c
@@ -614,7 +614,8 @@ static void __init early_init_memory_block_size(void)
 	of_scan_flat_dt(probe_memory_block_size, &memory_block_size);
 }
 
-void __init mmu_early_init_devtree(void)
+
+void __init mmu_early_init_type(void)
 {
 	bool hvmode = !!(mfmsr() & MSR_HV);
 
@@ -626,6 +627,20 @@ void __init mmu_early_init_devtree(void)
 			pr_warn("WARNING: Ignoring cmdline option disable_radix\n");
 	}
 
+	/*
+	 * Check /chosen/ibm,architecture-vec-5 if running as a guest.
+	 * When running bare-metal, we can use radix if we like
+	 * even though the ibm,architecture-vec-5 property created by
+	 * skiboot doesn't have the necessary bits set.
+	 */
+	if (!hvmode)
+		early_check_vec5();
+}
+
+void __init mmu_early_init_devtree(void)
+{
+	bool hvmode = !!(mfmsr() & MSR_HV);
+
 	of_scan_flat_dt(dt_scan_mmu_pid_width, NULL);
 	if (hvmode && !mmu_lpid_bits) {
 		if (early_cpu_has_feature(CPU_FTR_ARCH_32))
@@ -640,15 +655,6 @@ void __init mmu_early_init_devtree(void)
 			mmu_pid_bits = 20; /* POWER9-10 */
 	}
 
-	/*
-	 * Check /chosen/ibm,architecture-vec-5 if running as a guest.
-	 * When running bare-metal, we can use radix if we like
-	 * even though the ibm,architecture-vec-5 property created by
-	 * skiboot doesn't have the necessary bits set.
-	 */
-	if (!hvmode)
-		early_check_vec5();
-
 	early_init_memory_block_size();
 
 	if (early_radix_enabled()) {
-- 
2.56.1


