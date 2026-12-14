Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CCB3606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 08:36:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tUgTPG2V
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jntns2wbRz3c3K;
	Mon, 14 Dec 2026 19:36:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797237409;
	cv=none; b=YoZloc8pF2eX6oTllIKvl4XjNyWbDqavH36YDhDwjL010wqX6j7Zpn6Xd4ThMUjL8112lcO46ztODqCvvM+ndOeeekMtMPnw3qabMZM7YKr9Wi4u0NbUobZlcDdEEjUKG2oCi0IQLP6RQHt5SCncKFoy4lXC4XSXL6ZoK6bF3YltgZgtP7dq6c9sLudyvAEyLb1fw9NAqnwz1y2f0EAuXxMxkgQKxa/5vMwYeP6kevUn+4pbS6u7jtBDi7ZzXWLdBHGym++ZqaQu7Cx0GbqawHisS0lhQbiOCV2SWM4k8u9g88AwzZjBjr9Ewp5PX7NP8143drAAy41UwS511s+lQg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797237409; c=relaxed/relaxed;
	bh=9K55imGCFbGjOickld7b4LpW0oIuWVRhZ1KoKtsG2Zg=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=lG/wU2zvF93JefgqFRA4ZMJYPVJjKFkGj25pjlgGOe+YQHZKPJqlMez7aYMNr3uuyyHUiN73P5rhmsO6oLBVK/6cufpwwZBZ3EUJZNWZCbIfonm4kMreIYvzonePHDkgDijjQRGISNn2Z6VMRJDeuzpGxHSSyl5CMKFqZeFMZYrFffntWz3PceS2aljiTPPzFcdtyltAg6r7dXksv0uhMTrLAmaL9dEC7mdhYB7yxYHzbgYt/RzCaSmGLOfkgzydqbtW2s3XjuCx7t0usW4w+xiP3QthG3iRAU1NalMJKWGF8qvQQqBhXhHHiLX/b9s3wfj1YhlpmyVe2ihM1Icdgg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tUgTPG2V; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sourabhjain@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tUgTPG2V;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sourabhjain@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jntnr5LJnz30P3
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 19:36:48 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7UTXm900952;
	Mon, 14 Dec 2026 08:36:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=9K55imGCFbGjOickl
	d7b4LpW0oIuWVRhZ1KoKtsG2Zg=; b=tUgTPG2VCmmKXltA5Z0sAMLFsNnRPo8yv
	f/cg5wnbYiGEwfVHEPCB0Yztgun50lwITlEMc/2wGH88wEHv3EE1xt3LqNyKUOJO
	XumRhrfAwgV0NP8Pza7vAbL2/qou/HlDcsiyTphMW65Auwisdna/5oEOBpysTgdh
	I2zy5Pr9jRjtHGGoyN6OLFNbn9QAZcI1EbjKTLBe4dWoxUIIdSjL6WU+ehDJFQde
	0ODEbv8eqermAHvlE/iPiz94iJSAoW4xNnDWOfl5kfmFdW9oDcJ9CWAkjIqM/r61
	JjaDQEKdNHQOlQ+chEs0/HhMXIYXTV8/GJC9m7ijGo/D2kGD+NlTQ==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfw08ab-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 08:36:36 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7YHC9451745;
	Mon, 14 Dec 2026 08:36:35 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhgkpm9e5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 08:36:35 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BE8aX3j25625168
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 08:36:34 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D38E558062;
	Mon, 14 Dec 2026 08:36:33 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 34FBC58056;
	Mon, 14 Dec 2026 08:36:26 +0000 (GMT)
Received: from li-4f5ba44c-27d4-11b2-a85c-a08f5b49eada.ibm.com.com (unknown [9.43.92.98])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 08:36:25 +0000 (GMT)
From: Sourabh Jain <sourabhjain@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
        ritesh.list@gmail.com
Cc: npiggin@gmail.com, chleroy@kernel.org, shivangu@linux.ibm.com,
        hbathini@linux.ibm.com, mahesh@linux.ibm.com, adityag@linux.ibm.com,
        venkat88@linux.ibm.com, stable@vger.kernel.org, haren@linux.ibm.com,
        kexec@lists.infradead.org, baoquan.he@linux.dev, pratyush@kernel.org,
        akpm@linux-foundation.org, Sourabh Jain <sourabhjain@linux.ibm.com>
Subject: [PATCH v4 4/4] powerpc/kdump: add support for high crashkernel reservation
Date: Mon, 14 Dec 2026 14:05:43 +0530
Message-ID: <20261214083544.156366-5-sourabhjain@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b1faa95 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=xxU2pcodL4BFR_vyWlEA:9
 a=O8hF6Hzn-FEA:10
X-Proofpoint-ORIG-GUID: U9ENKm32QmVrucbXp1J8YiPYMLtSIpaz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzMyBTYWx0ZWRfX9B7t7FzmSz1C
 cVFzYYCgAHDR2Z9soILzP5t9/JxtlVoTyxhSmgFpFblQ+8wyeRVWxj5tw6ELiDZin0E8CBcg9C9
 GUCeUPoaloNq71pVRM7xqgCu3wbDt9w=
X-Proofpoint-GUID: X33tt7LCcCBbOTCMRZ9Qods0QUxZhbMp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzMyBTYWx0ZWRfX0RlOX8aUJOzz
 v5GhDoAtzPe9QePrs6wPo+UiRKZRYpm8HpvEifRdwNYrRt1wzm48fu7AI1LczetMhiO7llZ05Ed
 Uth2ZBWxJl0RqJDOzGwdlSIBvswp72WqeT+E0cNzCTDhRnCBRJyGF+HY9eD1l/VtDuTls+k3DOW
 v7QYDljOZhi0/uMs0qbBFmwIXvYfM2u8C4WoMw68PZ9sLNTW5gVGqZF5dhrmUsqyLRZIp/Jry/6
 KxrXMMRNL2EcgNBcD5/NsmosJpvMQCsONzmJ7l6WFnXEV0bx3P0C8yHwIrxG10fOrPTehoyLEkk
 HIK7vJ9oyLRJcDw68FX8z1Dudl0Da7shz7SFv8s4en+9jIanp+az6jtKyYF8YUv/oKj+4TR8/wo
 k3EIKcBOgCln2h5N+E587shmdm4qAHiAcS+MNqXWSYHgE2u+t5IKb+1gqa0cGUbCiXLgFRTE5gS
 jpvyGCODiWR+vtHNVGA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1011
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140033
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With this changes included crashkernel=xxM,high will be supported on
powerpc. This allow user to allocated crashkernel memory on higer memory
region and keeping the low memory allocation minimal.

The low memory reservation is by default set to 64 MB and it is reserved
below RTAS_INSTANTIATE_MAX (1G) to make sure rtas instantiation work
properly.

PowerPC uses the generic crashkernel parser and reservation functions,
which are capable of handling high crashkernel reservations. Therefore,
arch_reserve_crashkernel() is updated to call the generic crashkernel
parser and reservation functions with the appropriate options to parse
crashkernel=XXM,high and reserve crashkernel memory in higher memory
regions.

Note: High crashkernel is supported only on PPC 64-bit systems when
64-bit RTAS is instantiated and Radix MMU is enabled; otherwise, the
crashkernel reservation falls back to the default, even if the kernel
command includes crashkernel=XXM,high.

Signed-off-by: Sourabh Jain <sourabhjain@linux.ibm.com>
---
 arch/powerpc/include/asm/crash_reserve.h |  6 +++
 arch/powerpc/include/asm/kexec.h         |  1 +
 arch/powerpc/include/asm/rtas.h          |  8 ++++
 arch/powerpc/kexec/core.c                | 51 ++++++++++++++++++------
 4 files changed, 54 insertions(+), 12 deletions(-)

diff --git a/arch/powerpc/include/asm/crash_reserve.h b/arch/powerpc/include/asm/crash_reserve.h
index d1b570ddbf98..4f2096984736 100644
--- a/arch/powerpc/include/asm/crash_reserve.h
+++ b/arch/powerpc/include/asm/crash_reserve.h
@@ -2,6 +2,8 @@
 #ifndef _ASM_POWERPC_CRASH_RESERVE_H
 #define _ASM_POWERPC_CRASH_RESERVE_H
 
+#include <asm/rtas.h>
+
 /* crash kernel regions are Page size agliged */
 #define CRASH_ALIGN             PAGE_SIZE
 
@@ -12,5 +14,9 @@ static inline bool arch_add_crash_res_to_iomem(void)
 }
 #define arch_add_crash_res_to_iomem arch_add_crash_res_to_iomem
 #endif
+#define DEFAULT_CRASH_KERNEL_LOW_SIZE SZ_64M
+
+#define CRASH_ADDR_LOW_MAX	RTAS_INSTANTIATE_MAX
+#define CRASH_ADDR_HIGH_MAX	memblock_end_of_DRAM()
 
 #endif /* _ASM_POWERPC_CRASH_RESERVE_H */
diff --git a/arch/powerpc/include/asm/kexec.h b/arch/powerpc/include/asm/kexec.h
index e02710d6a2e1..9e676bd3bf03 100644
--- a/arch/powerpc/include/asm/kexec.h
+++ b/arch/powerpc/include/asm/kexec.h
@@ -118,6 +118,7 @@ int setup_new_fdt_ppc64(const struct kimage *image, void *fdt, struct crash_mem
 int __init overlaps_crashkernel(unsigned long start, unsigned long size);
 extern void arch_reserve_crashkernel(void);
 extern void kdump_cma_reserve(void);
+unsigned long long __init get_crash_base(unsigned long long crash_base);
 #else
 static inline void arch_reserve_crashkernel(void) {}
 static inline int overlaps_crashkernel(unsigned long start, unsigned long size) { return 0; }
diff --git a/arch/powerpc/include/asm/rtas.h b/arch/powerpc/include/asm/rtas.h
index aaa4c3bc1d61..86f211bdcd50 100644
--- a/arch/powerpc/include/asm/rtas.h
+++ b/arch/powerpc/include/asm/rtas.h
@@ -561,6 +561,14 @@ static inline int page_is_rtas_user_buf(unsigned long pfn)
 	return 0;
 }
 
+static inline bool is_rtas_64bit(void)
+{
+	if (rtas_64)
+		return true;
+
+	return false;
+}
+
 /* Not the best place to put pSeries_coalesce_init, will be fixed when we
  * move some of the rtas suspend-me stuff to pseries */
 void pSeries_coalesce_init(void);
diff --git a/arch/powerpc/kexec/core.c b/arch/powerpc/kexec/core.c
index dc44f11be353..11b94a204dde 100644
--- a/arch/powerpc/kexec/core.c
+++ b/arch/powerpc/kexec/core.c
@@ -15,6 +15,7 @@
 #include <linux/irq.h>
 #include <linux/ftrace.h>
 
+#include <asm/rtas.h>
 #include <asm/kdump.h>
 #include <asm/machdep.h>
 #include <asm/pgalloc.h>
@@ -64,7 +65,7 @@ void machine_kexec(struct kimage *image)
 
 static unsigned long long crashk_cma_size;
 
-static unsigned long long __init get_crash_base(unsigned long long crash_base)
+unsigned long long __init get_crash_base(unsigned long long crash_base)
 {
 
 #ifndef CONFIG_NONSTATIC_KERNEL
@@ -104,35 +105,61 @@ static unsigned long long __init get_crash_base(unsigned long long crash_base)
 #endif
 }
 
+static bool high_crashkernel_supported(void)
+{
+	if (!IS_ENABLED(CONFIG_PPC64))
+		return false;
+
+	if (!IS_ENABLED(CONFIG_PPC_PSERIES) &&
+	    !IS_ENABLED(CONFIG_PPC_POWERNV))
+		return false;
+
+	if (!early_radix_enabled())
+		return false;
+
+	return !IS_ENABLED(CONFIG_PPC_RTAS) || is_rtas_64bit();
+}
+
 void __init arch_reserve_crashkernel(void)
 {
-	unsigned long long crash_size, crash_base, crash_end;
+	unsigned long long crash_size, crash_base, crash_end, low_size = 0;
 	unsigned long long kernel_start, kernel_size;
 	unsigned long long total_mem_sz;
+	bool high = false;
 	int ret;
 
 	total_mem_sz = memory_limit ? memory_limit : memblock_phys_mem_size();
 
 	/* use common parsing */
 	ret = parse_crashkernel(boot_command_line, total_mem_sz, &crash_size,
-				&crash_base, NULL, &crashk_cma_size, NULL);
+				&crash_base, &low_size, &crashk_cma_size, &high);
 
 	if (ret)
 		return;
 
-	crash_base = get_crash_base(crash_base);
-	crash_end = crash_base + crash_size - 1;
+	if (high && !high_crashkernel_supported()) {
+		high = false;
+		low_size = 0;
+		pr_warn("High crashkernel unsupported, using standard reservation");
+	}
+
+	if (high) {
+		crash_base = 0;
+	} else {
+		crash_base = get_crash_base(crash_base);
+		crash_end = crash_base + crash_size - 1;
 
-	kernel_start = __pa(_stext);
-	kernel_size = _end - _stext;
+		kernel_start = __pa(_stext);
+		kernel_size = _end - _stext;
 
-	/* The crash region must not overlap the current kernel */
-	if ((kernel_start + kernel_size > crash_base) && (kernel_start <= crash_end)) {
-		pr_warn("Crash kernel can not overlap current kernel\n");
-		return;
+		/* The crash region must not overlap the current kernel */
+		if ((kernel_start + kernel_size > crash_base) && (kernel_start <= crash_end)) {
+			pr_warn("Crash kernel can not overlap current kernel\n");
+			return;
+		}
 	}
 
-	reserve_crashkernel_generic(crash_size, crash_base, 0, false);
+	reserve_crashkernel_generic(crash_size, crash_base, low_size, high);
 }
 
 void __init kdump_cma_reserve(void)
-- 
2.56.1


