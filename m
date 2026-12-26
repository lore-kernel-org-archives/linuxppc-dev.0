Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A522E606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 26 Dec 2026 01:42:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gUKwfJZ8
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jx52b2T6tz30MY;
	Sat, 26 Dec 2026 12:42:47 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798249367;
	cv=none; b=LpxBwlw6G3jyXATogEaJkDoWwfXn9bRE1lSXcei3F0/AC8Yhx4eH8mRMmsSHQzi9aqu7mthciKcz4TObvH+OOdzZoWEBzEbrxdDgEIkcmryR0/qd9Mnoc3+jUxHKAiAIYf6exTGmwLVL+Hk7N5bXzpdeI2QHf/5crM9WPGB1ZslZe5kqavvBKTKfZ+qIkwX1/PInCn05Be4XUL+s91wwDT8f+LF4cQVUZ6ETorwPEn5pTM1ud5hVyl0260bgaOF/zI379TlyLIC4xVPCq9ZCzR8+pR+MYWdribuuqV5rnMnc5R7RSly8sou7ChPG+9L3fn1Vs/jm5gT3zxSupKyVbA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798249367; c=relaxed/relaxed;
	bh=C+RS/0khWa/CItfPEo1smzUjesJq2qTph0ocIIoOf9w=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=KyI4jXOwC0gEkFtSUT1EiM7BPBvXjnm0KrjePjbKbOw2Vjg4Yjip1fj6lgM3wkkufXKm+0FX4zxqtDGfOYxZ1QckIwHhjBONVgt7HeIDizbq3AoVhTHGhgSJ5jjXXgYFPXxv0rycpJ+qx5sxm0j4PW/JcLC7venq1AfskiQn6496aK1eN31XeJrhQU3Uu7x4bRQJJsVcJgy8LpnWqE5V2LYrUpxyiZh7WKVcPqCBQLRGXHVopCBrrhDuy5p9bs9VPbtNrjLHf/nUrmtN/lAazNFmPKBMFnfIVNEY5k5bCpgtgo6hciVhnLHUtdDvfS4CC/EBxQRjKjMa6dlfMUPEJw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gUKwfJZ8; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gUKwfJZ8;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jx52Z28khz2yfR
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 26 Dec 2026 12:42:45 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQ0Njpx2424168;
	Sat, 26 Dec 2026 01:42:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=C+RS/0khWa/CItfPE
	o1smzUjesJq2qTph0ocIIoOf9w=; b=gUKwfJZ81EzUttR2pgPP7MPde5g8vgnqR
	0yATHENoiZJobVFC51kCHfA/IDYcaqYECZa6r+48xksKUtJSbEQDaurIj2oUcqYd
	IxbkTy3odzJGpLqpfcoPIwT+/5nmMhXVOnhOUlg+yLJTUUa8ullAXHv5HlxRJ7Lj
	PrUT2CVa7MIWrtblcjHpm70of6aLY3mSWWhmlk+pJcdp7LUclJgxqCFWZwVb2YPg
	2sroKNdCHAn9mmb9pOVQwIEHrBK9tDs98E2KGaFslkddTEa3F7dNp6kpO4hTReGo
	RoBmsIxpvzNEG3fukeJOyKrnc2osxEnKH+7uxArU09mAMiYR/6Ltg==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt30hg4ns-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 26 Dec 2026 01:42:29 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPNnP2s734275;
	Sat, 26 Dec 2026 01:42:29 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jsy4v8qx3-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sat, 26 Dec 2026 01:42:29 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BQ1gRhi26739386
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sat, 26 Dec 2026 01:42:27 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4C2355806A;
	Sat, 26 Dec 2026 01:42:27 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CE68F5806F;
	Sat, 26 Dec 2026 01:42:20 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.50.205])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Sat, 26 Dec 2026 01:42:20 +0000 (GMT)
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
Subject: [PATCH v5 2/5] powerpc/kexec: Implement ppc_crash_update_fdt() with per-CPU FDT helpers
Date: Sat, 26 Dec 2026 07:11:01 +0530
Message-ID: <20261226014100.240260-9-srikar@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDAwNSBTYWx0ZWRfXxz0uGiOIxQ8T
 FG4cMAcSvwT3a5rHFyIoZxnL84YQyI7xDuGVSrc35UC6m31MkEOsBDMCJNwK4jAUPVKmpYe/u4r
 ceITstsyfWtunc/bXr8Db8QXUzbb3Tk=
X-Proofpoint-GUID: RbQbmE-h6LlH4dHX3Y3Mu2vNEmpqTaCT
X-Proofpoint-ORIG-GUID: NRPDqsdiAyeIpH70gOqlH1hoS2mqMPmW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDAwNSBTYWx0ZWRfXz/slcwAQpxGW
 Z3YPrW0Os4m/ms4wfAYlBOYR4MapCZZwNCf/QO7Na/HR0mUIiTBPvR4nCUKN3HW1eOcmdiZtuVO
 4XDoHo0785iQKvxLWCKAgNFpnU2RvMEHePW5HdKLkjbiARRmxqQRdqnb/UG5EkprJb9guh2EKzO
 EgLUAMdzFK3fO2oSNYTzlYz3BwHtpWg4Njtl8my2JUXNa/OxBlwfspoIAatUZmELNy5wiVYwYOs
 xm3kxKUtCyq/Di3DR2xX+QEnj/KDH2rSFFOSpFNSEm8FE/nF3uuvPE1PBXufKosTvThBnTkvByw
 Lt7FhhVRmshyq0jPJFxK9cQcyLYT1NRID24WKb6BkYQ84RXqSnRvfdhF3DgVxrB9VdTtFd3cQAC
 HvZaLu3TKxdCLRbYUoAIwmIZxRezIRt9FnfzWny+wdphzHI8O+bVGYm7ijWAFqd52J31QTq2GTq
 PyOutcdxZTSjLAlK6qw==
X-Authority-Analysis: v=2.4 cv=ScFi5fRu c=1 sm=1 tr=0 ts=6b2f1b86 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=gov48X60ihak4Hp-WoEA:9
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement add_cpu_node_fdt(), remove_cpu_node_fdt(), and
ppc_crash_update_fdt() in arch/powerpc/kexec/core_64.c to update a
single CPU node in the crash kernel's FDT during DLPAR CPU add/remove
events without rebuilding or reversing the existing /cpus subtree.

Validate the FDT segment size against both struct fdt_header and
fdt_totalsize() before modifying the FDT in place, check specifically
for -FDT_ERR_NOTFOUND when probing existing subnodes, and temporarily
invalidate kexec_crash_image via xchg() around the update to protect
lockless panic-path readers.

Tested-by: Samir M <samir@linux.ibm.com>
Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
 arch/powerpc/include/asm/kexec.h |  13 +++
 arch/powerpc/kexec/core_64.c     | 150 +++++++++++++++++++++++++++++++
 2 files changed, 163 insertions(+)

diff --git a/arch/powerpc/include/asm/kexec.h b/arch/powerpc/include/asm/kexec.h
index e02710d6a2e1..afa3bd064ddf 100644
--- a/arch/powerpc/include/asm/kexec.h
+++ b/arch/powerpc/include/asm/kexec.h
@@ -50,6 +50,15 @@
 #define KEXEC_STATE_REAL_MODE 2
 
 #ifndef __ASSEMBLER__
+#include <linux/types.h>
+
+struct kimage;
+struct device_node;
+struct ppc_crash_fdt_arg {
+	struct device_node *dn;
+	bool add;
+};
+
 #include <asm/reg.h>
 
 typedef void (*crash_shutdown_t)(void);
@@ -151,6 +160,9 @@ unsigned int arch_crash_get_elfcorehdr_size(void);
 int machine_kexec_post_load(struct kimage *image);
 #define machine_kexec_post_load machine_kexec_post_load
 
+void ppc_crash_update_fdt(struct kimage *image, void *arg);
+#else /* CONFIG_CRASH_HOTPLUG */
+static inline void ppc_crash_update_fdt(struct kimage *image, void *arg) { }
 #endif /* CONFIG_CRASH_HOTPLUG */
 
 extern int crashing_cpu;
@@ -203,6 +215,7 @@ static inline void crash_send_ipi(void (*crash_ipi_callback)(struct pt_regs *))
 {
 }
 
+static inline void ppc_crash_update_fdt(struct kimage *image, void *arg) { }
 #endif /* CONFIG_CRASH_DUMP */
 
 #if defined(CONFIG_KEXEC_FILE) || defined(CONFIG_CRASH_DUMP)
diff --git a/arch/powerpc/kexec/core_64.c b/arch/powerpc/kexec/core_64.c
index 58c13a59b93b..0a237e908003 100644
--- a/arch/powerpc/kexec/core_64.c
+++ b/arch/powerpc/kexec/core_64.c
@@ -559,3 +559,153 @@ int update_cpus_node(void *fdt)
 	return ret;
 }
 #endif /* CONFIG_KEXEC_FILE || CONFIG_CRASH_DUMP */
+
+#ifdef CONFIG_CRASH_HOTPLUG
+/**
+ * add_cpu_node_fdt - Add the node of a CPU to the /cpus node of the FDT.
+ * @dn:		      Device node associated with the CPU core.
+ * @fdt:	      Flattened device tree to update.
+ *
+ * Returns 0 on success (or if already present), negative FDT_ERR_* error
+ * code on error.
+ */
+static int add_cpu_node_fdt(struct device_node *dn, void *fdt)
+{
+	const char *name = kbasename(dn->full_name);
+	int cpus_offset, node_offset, ret;
+
+	cpus_offset = fdt_path_offset(fdt, "/cpus");
+	if (cpus_offset < 0) {
+		pr_err("Error reading /cpus node: %s\n", fdt_strerror(cpus_offset));
+		return cpus_offset;
+	}
+
+	/* Do nothing if node already exists in FDT */
+	node_offset = fdt_subnode_offset(fdt, cpus_offset, name);
+	if (node_offset >= 0)
+		return 0;
+
+	if (node_offset != -FDT_ERR_NOTFOUND) {
+		pr_err("Error finding %s subnode: %s\n", name,
+		       fdt_strerror(node_offset));
+		return node_offset;
+	}
+
+	node_offset = fdt_add_subnode(fdt, cpus_offset, name);
+	if (node_offset < 0) {
+		pr_err("Unable to add %s subnode: %s\n", name,
+		       fdt_strerror(node_offset));
+		return node_offset;
+	}
+
+	ret = add_node_props(fdt, node_offset, dn);
+	if (ret < 0) {
+		pr_err("Unable to add properties to %s: %s\n", name,
+		       fdt_strerror(ret));
+		fdt_del_node(fdt, node_offset);
+	}
+
+	return ret;
+}
+
+/**
+ * remove_cpu_node_fdt - Remove node of a CPU from the /cpus node of the FDT.
+ * @dn:			 Device node associated with the CPU core.
+ * @fdt:		 Flattened device tree to update.
+ *
+ * Returns 0 on success (or if already absent), negative FDT_ERR_* error
+ * code on error.
+ */
+static int remove_cpu_node_fdt(struct device_node *dn, void *fdt)
+{
+	const char *name = kbasename(dn->full_name);
+	int cpus_offset, node_offset, ret;
+
+	cpus_offset = fdt_path_offset(fdt, "/cpus");
+	if (cpus_offset < 0) {
+		pr_err("Error reading /cpus node: %s\n", fdt_strerror(cpus_offset));
+		return cpus_offset;
+	}
+
+	node_offset = fdt_subnode_offset(fdt, cpus_offset, name);
+	if (node_offset < 0) {
+		if (node_offset == -FDT_ERR_NOTFOUND)
+			return 0;
+
+		pr_err("Error finding %s subnode: %s\n", name,
+		       fdt_strerror(node_offset));
+		return node_offset;
+	}
+
+	ret = fdt_del_node(fdt, node_offset);
+	if (ret < 0)
+		pr_err("Failed to delete %s subnode: %s\n", name,
+		       fdt_strerror(ret));
+
+	return ret;
+}
+
+/**
+ * get_fdt_index - Loop through the kexec segment array and find
+ *		   the index of the FDT segment.
+ * @image:	   kimage structure of the loaded crash kernel.
+ *
+ * Returns FDT segment index on success, -1 if not found.
+ */
+static int get_fdt_index(struct kimage *image)
+{
+	void *fdt;
+	int i;
+
+	for (i = 0; i < image->nr_segments; i++) {
+		if (image->segment[i].memsz < sizeof(struct fdt_header))
+			continue;
+
+		fdt = __va((void *)image->segment[i].mem);
+		if (fdt_check_header(fdt) == 0 &&
+		    fdt_totalsize(fdt) <= image->segment[i].memsz)
+			return i;
+	}
+
+	return -1;
+}
+
+/**
+ * ppc_crash_update_fdt - Update the FDT of the loaded crash kernel image on
+ *			   DLPAR CPU add or remove.
+ * @image:		   kimage structure of the loaded crash kernel.
+ * @arg:		   Pointer to struct ppc_crash_fdt_arg.
+ *
+ * Must be invoked as a callback via crash_update_hotplug(), which acquires
+ * crash_hotplug_lock() and kexec_trylock(), unprotects crashkernel memory,
+ * and verifies that @image matches kexec_crash_image with hotplug_support.
+ */
+void ppc_crash_update_fdt(struct kimage *image, void *arg)
+{
+	struct ppc_crash_fdt_arg *fdt_arg = arg;
+	int fdt_index;
+	void *fdt;
+
+	if (!fdt_arg || !fdt_arg->dn)
+		return;
+
+	fdt_index = get_fdt_index(image);
+	if (fdt_index < 0) {
+		pr_err("Unable to locate FDT segment in crash image\n");
+		return;
+	}
+
+	fdt = __va((void *)image->segment[fdt_index].mem);
+
+	/* Temporarily invalidate the crash image while FDT is updated */
+	xchg(&kexec_crash_image, NULL);
+
+	if (fdt_arg->add)
+		add_cpu_node_fdt(fdt_arg->dn, fdt);
+	else
+		remove_cpu_node_fdt(fdt_arg->dn, fdt);
+
+	/* The crash image is now valid once again */
+	xchg(&kexec_crash_image, image);
+}
+#endif /* CONFIG_CRASH_HOTPLUG */
-- 
2.52.0


