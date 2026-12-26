Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFE40606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 26 Dec 2026 01:43:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hCHjOCPF
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jx52x3ghmz30TY;
	Sat, 26 Dec 2026 12:43:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798249385;
	cv=none; b=RelMDfT6ZN9smYF83/B7X9dXvQvRVHyujP/nIrE5dvP+7B3X6M1TDo+f4tHWZ06rWwwUHNhi8sLEFQHOG9MDlHRu2UogxRVO2IXa3wr2Sz90OWpOQl4uDJc0PdmetS8X18uK+J+hR5XdjCxm9nKPJt9B7eYCaKwQDBbVG3dWWKmo42WxIQ4CJN5kNcxGj03WBBdNS8MrV7vG3bfg/xNeO/7rWvmsieWmUYkn/IjatXqgFaEV9xi4rLL/5Yev8etM76a5gXvd8CiWnqmUnCftWOOjRIy11F4eV75z9GPpaLD0xx0yTK6svfmFYzurqsJN2FplDLJn6MlboTdltTNX1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798249385; c=relaxed/relaxed;
	bh=nvxxAG57o2bhHfh7A7KMj0SfJvJr9Cbi4jqgo+Q0cj8=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=KJ4MHD1T7Dwbupqs5zHeLiX75IJQfi1k91Jny2xOpjILeUHlZxhrgW58k7gbl7NofbWrGB/x7NYVYxTJmtBLUDRmGaQH5uIu/VyunzxnDle5WG0mafYnx23h51wcKcFcftSjW7DBCVSk1Qd5q4Bd5JgHMTyjAULD8HwQaX7FVW/Rbu8FRRJW9AIm6D4LLwTQ4iDCfL1bQyLLfNmuLJo7IIULPw5l9S7W30qVDo3e/aXgR1ZMCSqcsqJnKGqLLDX2biW8Rc9vgVzTxlxz/glMtVMQb2+hhifG7Pd1Rbh0NY0jk6+aONRgn8vZD+il6sHaYg227Hyv5T5FdRotwJ1gNw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hCHjOCPF; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hCHjOCPF;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jx52w41xKz30MY
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 26 Dec 2026 12:43:04 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQ0O8eW2424898;
	Sat, 26 Dec 2026 01:42:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=nvxxAG57o2bhHfh7A
	7KMj0SfJvJr9Cbi4jqgo+Q0cj8=; b=hCHjOCPFc/UIzlrW3nRVKEzlVnlFgHyOp
	wMPv451hgn2tyKDhktdJ4fVYI2BWZ5wDCu1D1jSmLTHZbKuehTlGEdHneBg/DONh
	+whgzNC8VMzAS9O9Srlg0Ez87+au5RnNATWFH2lxR3ayJ+95IH5aGi6XkdLXCr0e
	hYTs9vKejzYW08v9sj4SrKYSmYr7sXFQg1iUwUlC4lq/Q6WRYrXW9JbMXQ4KfzJP
	teY2IkHwGjAHwETfb/v084mGmJWyGbtbHh1I26UzoGz6G4FuqK23ZTfex1e3dKNx
	1Wjg5ajgsX0i53V8lpwXLLyDmCDem2VoRBf/Pn1iNDvPA7y6bbb7Q==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt30hg4rf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 26 Dec 2026 01:42:44 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPNnRI32961255;
	Sat, 26 Dec 2026 01:42:44 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4js4r5n1vv-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sat, 26 Dec 2026 01:42:44 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BQ1ggbk61473268
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sat, 26 Dec 2026 01:42:42 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BEEA75806C;
	Sat, 26 Dec 2026 01:42:42 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 501B258068;
	Sat, 26 Dec 2026 01:42:36 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.50.205])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Sat, 26 Dec 2026 01:42:35 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Anushree Mathur <anushree.mathur@linux.ibm.com>,
        Sourabh Jain <sourabhjain@linux.ibm.com>,
        Shivang Upadhyay <shivangu@linux.ibm.com>,
        Jinjie Ruan <ruanjinjie@huawei.com>,
        Srikar Dronamraju <srikar@linux.ibm.com>,
        Hari Bathini <hbathini@linux.ibm.com>, kexec@lists.infradead.org,
        Samir M <samir@linux.ibm.com>
Subject: [PATCH v5 4/5] powerpc/crash: Remove obsolete update_crash_fdt()
Date: Sat, 26 Dec 2026 07:11:03 +0530
Message-ID: <20261226014100.240260-11-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261226014100.240260-7-srikar@linux.ibm.com>
References: <20261226014100.240260-7-srikar@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDAwNSBTYWx0ZWRfX4+gffmsyjsEN
 3MChnaya2JCaJ2Orf71mrbAn8X6w+yiSCJxkBYKIvYxhEqvtrcTevppMtHcADIm99vjwD1T+Etm
 XnFQvTUjHvrqJOVSFW0uo3JYC1rIUhQ=
X-Proofpoint-GUID: 5dGVZfePhqX5BX4D9K-ZchdSSe48DMKF
X-Proofpoint-ORIG-GUID: AP83R5At0I5HtyGV6-yFuVPBjXvDeOJX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDAwNSBTYWx0ZWRfX3k6GhFv5FpQh
 HEV3nWBNyIBySW+EOz2Ovu3FiiVlQLmdbPzOy9rNGl3PUxwKh0wbD9IlYnu291xbn2/olAJxQ5I
 Q4auxKTXduOxSHnwczSay/yj7p8r/5wWIrD/5W6dY0PsiHznOdTHw7tQYtUKOPsc/vK8zWHDVCw
 pj+WCsvgU5m+QryOPFNvzjwlJVSyAm59qN3t7MBR+WmvMj1WuhxJzgB79rH+fQQ8BqdpqBEvJAm
 tjWssKhVOIiCDg3CANQFJ9VFoLgYS9S7d+u/TJhFbHThsr3IyzSfRlfen7HdKYYrLFNxKzTFB3y
 orLdDAZU7BVvkUXLD3+8A6WA5XC90BQpjL3qkIXcf83mhvkJkpB1Bpw0PLgLNmp2XozHXmf1DX2
 Z4nvVgX1iaxqRkmdYZEIENdIO0TVcN6/aDrJes9u/6DM8ZDHlic0WmjdRdukYDN3bMmnaaB0oWI
 jcvRYQmJXmfpB2gfuwg==
X-Authority-Analysis: v=2.4 cv=ScFi5fRu c=1 sm=1 tr=0 ts=6b2f1b95 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=rjIRVGEUq2qB7TOfrIAA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_07,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260005
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Now that crash FDT CPU node additions and removals are handled directly
during DLPAR CPU hotplug via crash_update_hotplug(), remove the obsolete
update_crash_fdt() and get_fdt_index() helpers from crash.c and skip
CPU hotplug events in arch_crash_handle_hotplug_event().

Tested-by: Samir M <samir@linux.ibm.com>
Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
 arch/powerpc/include/asm/kexec.h |  2 +-
 arch/powerpc/kexec/core_64.c     |  6 ++-
 arch/powerpc/kexec/crash.c       | 75 ++++----------------------------
 3 files changed, 13 insertions(+), 70 deletions(-)

diff --git a/arch/powerpc/include/asm/kexec.h b/arch/powerpc/include/asm/kexec.h
index afa3bd064ddf..b9f24b529445 100644
--- a/arch/powerpc/include/asm/kexec.h
+++ b/arch/powerpc/include/asm/kexec.h
@@ -218,7 +218,7 @@ static inline void crash_send_ipi(void (*crash_ipi_callback)(struct pt_regs *))
 static inline void ppc_crash_update_fdt(struct kimage *image, void *arg) { }
 #endif /* CONFIG_CRASH_DUMP */
 
-#if defined(CONFIG_KEXEC_FILE) || defined(CONFIG_CRASH_DUMP)
+#ifdef CONFIG_KEXEC_FILE
 int update_cpus_node(void *fdt);
 #endif
 
diff --git a/arch/powerpc/kexec/core_64.c b/arch/powerpc/kexec/core_64.c
index 0a237e908003..7c05e703e03d 100644
--- a/arch/powerpc/kexec/core_64.c
+++ b/arch/powerpc/kexec/core_64.c
@@ -450,7 +450,7 @@ static int __init export_htab_values(void)
 late_initcall(export_htab_values);
 #endif /* CONFIG_PPC_64S_HASH_MMU */
 
-#if defined(CONFIG_KEXEC_FILE) || defined(CONFIG_CRASH_DUMP)
+#if defined(CONFIG_KEXEC_FILE) || defined(CONFIG_CRASH_HOTPLUG)
 /**
  * add_node_props - Reads node properties from device node structure and add
  *                  them to fdt.
@@ -477,7 +477,9 @@ static int add_node_props(void *fdt, int node_offset, const struct device_node *
 	}
 	return ret;
 }
+#endif /* CONFIG_KEXEC_FILE || CONFIG_CRASH_HOTPLUG */
 
+#ifdef CONFIG_KEXEC_FILE
 /**
  * update_cpus_node - Update cpus node of flattened device tree using of_root
  *                    device node.
@@ -558,7 +560,7 @@ int update_cpus_node(void *fdt)
 	of_node_put(dn);
 	return ret;
 }
-#endif /* CONFIG_KEXEC_FILE || CONFIG_CRASH_DUMP */
+#endif /* CONFIG_KEXEC_FILE */
 
 #ifdef CONFIG_CRASH_HOTPLUG
 /**
diff --git a/arch/powerpc/kexec/crash.c b/arch/powerpc/kexec/crash.c
index 0ef10e39ae49..605cd5e095d9 100644
--- a/arch/powerpc/kexec/crash.c
+++ b/arch/powerpc/kexec/crash.c
@@ -16,7 +16,6 @@
 #include <linux/delay.h>
 #include <linux/irq.h>
 #include <linux/types.h>
-#include <linux/libfdt.h>
 #include <linux/memory.h>
 
 #include <asm/processor.h>
@@ -555,63 +554,6 @@ static void update_crash_elfcorehdr(struct kimage *image, struct memory_notify *
 	kvfree(elfbuf);
 }
 
-/**
- * get_fdt_index - Loop through the kexec segment array and find
- *		   the index of the FDT segment.
- * @image: a pointer to kexec_crash_image
- *
- * Returns the index of FDT segment in the kexec segment array
- * if found; otherwise -1.
- */
-static int get_fdt_index(struct kimage *image)
-{
-	void *ptr;
-	unsigned long mem;
-	int i, fdt_index = -1;
-
-	/* Find the FDT segment index in kexec segment array. */
-	for (i = 0; i < image->nr_segments; i++) {
-		mem = image->segment[i].mem;
-		ptr = __va(mem);
-
-		if (ptr && fdt_magic(ptr) == FDT_MAGIC) {
-			fdt_index = i;
-			break;
-		}
-	}
-
-	return fdt_index;
-}
-
-/**
- * update_crash_fdt - updates the cpus node of the crash FDT.
- *
- * @image: a pointer to kexec_crash_image
- */
-static void update_crash_fdt(struct kimage *image)
-{
-	void *fdt;
-	int fdt_index;
-
-	fdt_index = get_fdt_index(image);
-	if (fdt_index < 0) {
-		pr_err("Unable to locate FDT segment.\n");
-		return;
-	}
-
-	fdt = __va((void *)image->segment[fdt_index].mem);
-
-	/* Temporarily invalidate the crash image while it is replaced */
-	xchg(&kexec_crash_image, NULL);
-
-	/* update FDT to reflect changes in CPU resources */
-	if (update_cpus_node(fdt))
-		pr_err("Failed to update crash FDT");
-
-	/* The crash image is now valid once again */
-	xchg(&kexec_crash_image, image);
-}
-
 int arch_crash_hotplug_support(struct kimage *image, unsigned long kexec_flags)
 {
 #ifdef CONFIG_KEXEC_FILE
@@ -622,16 +564,12 @@ int arch_crash_hotplug_support(struct kimage *image, unsigned long kexec_flags)
 }
 
 /**
- * arch_crash_handle_hotplug_event - Handle crash CPU/Memory hotplug events to update the
+ * arch_crash_handle_hotplug_event - Handle crash Memory hotplug events to update the
  *				     necessary kexec segments based on the hotplug event.
  * @image: a pointer to kexec_crash_image
- * @arg: struct memory_notify handler for memory hotplug case and NULL for CPU hotplug case.
+ * @arg: struct memory_notify handler for memory hotplug.
  *
- * Update the kdump image based on the type of hotplug event, represented by image->hp_action.
- * CPU add: Update the FDT segment to include the newly added CPU.
- * CPU remove: No action is needed, with the assumption that it's okay to have offline CPUs
- *	       part of the FDT.
- * Memory add/remove: No action is taken as this is not yet supported.
+ * Update the kdump image.
  */
 void arch_crash_handle_hotplug_event(struct kimage *image, void *arg)
 {
@@ -640,8 +578,11 @@ void arch_crash_handle_hotplug_event(struct kimage *image, void *arg)
 	switch (image->hp_action) {
 	case KEXEC_CRASH_HP_REMOVE_CPU:
 	case KEXEC_CRASH_HP_ADD_CPU:
-		update_crash_fdt(image);
-		break;
+		/*
+		 * /cpus device-tree nodes only change via DLPAR, which is
+		 * handled directly by crash_update_hotplug().
+		 */
+		return;
 
 	case KEXEC_CRASH_HP_REMOVE_MEMORY:
 	case KEXEC_CRASH_HP_ADD_MEMORY:
-- 
2.52.0


