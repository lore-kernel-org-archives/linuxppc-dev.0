Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D988606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 04:23:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tHgD/5mu
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnn9Q1Jydz3c3D;
	Mon, 14 Dec 2026 15:23:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797222202;
	cv=none; b=oiRVXGlN5HH8EqYQFYHvaiKu1+u+DUEBt76JEhBACaSFmnuweD7Tjybr0s/Glm5Mt+4kP2zaQAEA5OogAGpKfT6uRv6tQEfndCHoLPQ7GWwAlxPdr3OR0jIj1l+z8O7c0irBYokxIoAM3s5ATN985pUPWCb8Az3zE7KrJwJbFZhKRG2rwmaMrD1QNHLoENj1tHG5h0m0k5j1U/kwf4qgoY5QgPbU5/t+1oUjuFdmKG+yHEUTbGKkdh+hzVf8vF9yWx6wNEr3V7PjLj5W081nEV14tHKRNelPZfPM7yHJ6cPgCY0+h19gYSFyJ2/wSAJV1ElzpouNz6tZi8vMU1Kf2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797222202; c=relaxed/relaxed;
	bh=ivYQ4Yzx/MYZaSrF7uJjPZVrku3H+5h38BThA07iB0k=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=ZgbASbVsSnkpMYiRAq+9cfkNNcfBCaXFXMQGNkB1S+CroXEIziQttS/bkCU7TWxk2Uju47rRyrN2H75nEaCNw2FIDRKtwh6zAEKIloiac7HjN2kJwTF1Q1Vxv3x8JoT8f1D25+OvJOxwVaQGUxwndufVo4XUpn0oLUIiM4Cni85Gx0MYUl/XcTs3CLhttQwGBsF5IrsQ7Ekwhy5R517s5eN0islJau1k+UCSeK72thM6EV0k0peSWdTM2Hs5c4+MuMk0K7EgoOAhPm1kZcXwnjF5410soJv2tvuA4OfG0yn4DMRsHJXeBHCN4G401wLrrMMiGg+ZqUx3uTutIA6+NQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tHgD/5mu; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tHgD/5mu;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnn9P1ySBz3c1L
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 15:23:21 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE40gf4476124;
	Mon, 14 Dec 2026 04:23:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=ivYQ4Yzx/MYZaSrF7
	uJjPZVrku3H+5h38BThA07iB0k=; b=tHgD/5mucywN4gvcfZeifpiaZt7gK5Wvx
	XLxQkmDQSQVmnuMsRS01UW7+uanObP88K2+Ey3CY79ORDSvkHdtMSjruAe8A4Kwi
	PdDhhDvvp+WoW3KDU/j0/VzAjruqtYcIk9ZaRvMfGlsbOjWuhPMWVhwiCMc6W+mg
	zdNJ8Cv0v08UIhl6rE/WFzXrDtng9KBpO8MnWVckqujDIt+vX13hxsSIFGcxWRH7
	jAxlvImssspgpriY8tFm6L2GoQ9rS2w0mewszl5VaBdSBXYzD4VHeF7+YqDtet8M
	CeBHpnGsPWax3iGglTdwZaqhwt8+W76X+96F4NCDIiPrCDSZ4YZXQ==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygm76qv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 04:23:06 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3nWuB3389804;
	Mon, 14 Dec 2026 04:23:06 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhjtgb9vm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 04:23:06 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BE4N4bg17367614
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 04:23:04 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id ADFDD58059;
	Mon, 14 Dec 2026 04:23:04 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2439F5804B;
	Mon, 14 Dec 2026 04:23:00 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.123.7.94])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 04:22:59 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        Sourabh Jain <sourabhjain@linux.ibm.com>,
        Hari Bathini <hbathini@linux.ibm.com>
Cc: Srikar Dronamraju <srikar@linux.ibm.com>,
        Chris Down <chris@chrisdown.name>, Dave Young <ruirui.yang@linux.dev>,
        linux-kernel@vger.kernel.org, kexec@lists.infradead.org
Subject: [PATCH v3 5/5] powerpc/kexec: Avoid reversing /cpus nodes in update_cpus_node()
Date: Mon, 14 Dec 2026 09:51:57 +0530
Message-ID: <20261214042153.1520534-12-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214042153.1520534-7-srikar@linux.ibm.com>
References: <20261214042153.1520534-7-srikar@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b1f6f2b cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=_DqGnxohfowEggS0ydgA:9
X-Proofpoint-ORIG-GUID: WDUsUVTSjupnvXcL0l_a4r_sPeFu_gKU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAxNSBTYWx0ZWRfX1V/Tb4J+VNCu
 hQqXCq30KzkbFjIAje8VMGqVVUcZQa81v8d4a2k2gWpQ7Li+3TpnO5ZSq6KINEF5CCu3B+FE8y/
 HEDhBA6AN9XLAefQ3kgU2Qa7OFJumRI=
X-Proofpoint-GUID: w64HdQ5GzNMPhLFiWHGrcF25AcB3qLAl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAxNSBTYWx0ZWRfX1C2zvyBnihki
 W7Uqw0RsE83TF9w1PMD1GlNis9PHCuHV9mRtrCjJEUqVz6M11+HH+y57ivyx0+uwS0Z6bS/MQmH
 vW8X7jBi+8eFGm1/F2V3sd45mmHtgEpJvOFxkBZF6ycbZMuyId4PyHQBVDRXlqnGyX/4R8QD55Y
 7kC2ZAE1rA8LQHL58TFxlCJ8VJVAkGG6Z5s9hgxTga3yipkIzuK168uuTQR/MMfU6hfvvGgRTAQ
 bZwzYz1rGzvu/OQ1EcMrDldfhGmTcxoJ2VTNd0yAi82OJB9m5mBOsNt9vrENr+gqhZUsthtoRLo
 MtEbIsa7W/5pxVec5DEGN7K8HyJdb545IzaaTCENy9Qp6xviylNtKw3JlkMeq0LCggttqKy4SmZ
 Seb8Pzn5f3s8sF0Nc+QMae+eZkTm1/U4frfwDCq+kKed16b7Ks/eAiI6m1k8Jg/PU1mvEhakRiO
 E1GYx/4Yrv94LcY3Fvw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140015
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During kexec_file_load (kexec -s) on 64-bit PowerPC platforms (both
pseries and PowerNV), update_cpus_node() deletes all CPU subnodes under
/cpus in the FDT and re-adds them sequentially from the live device
tree. Because fdt_add_subnode() inserts each new subnode at the head of
the parent's child list, rebuilding /cpus this way reverses the order of
all CPU nodes in the FDT. Additionally, prior DLPAR CPU add/remove
operations prepend newly attached CPU nodes to the head of the live
device tree's /cpus child list, altering their relative order.

On both PowerVM (pseries) and OPAL (PowerNV), firmware populates /cpus
subnodes in ascending hardware CPU ID order at boot, and
smp_setup_cpu_maps() assigns logical CPU numbers by walking /cpus in
device-tree order. When the kexec/kdump kernel subsequently boots with
a reversed or reordered FDT, logical CPU numbering and NUMA node
assignments end up inverted or shifted. For example, on a 12-core
(96-CPU) system across 3 NUMA nodes:

At initial boot (and with this fix):
  # lscpu | grep NUMA
  NUMA node(s):                            3
  NUMA node0 CPU(s):                       0-55
  NUMA node2 CPU(s):                       56-63
  NUMA node3 CPU(s):                       64-95

With kexec -s before this fix:
  # lscpu | grep NUMA
  NUMA node(s):                            3
  NUMA node0 CPU(s):                       40-95
  NUMA node2 CPU(s):                       32-39
  NUMA node3 CPU(s):                       0-31

Move add_cpu_node_fdt() out of CONFIG_CRASH_HOTPLUG and reuse it in
update_cpus_node() so subnodes are consistently named using
kbasename(dn->full_name) and duplicate entries are skipped if already
present. Collect the live /cpus CPU device nodes in update_cpus_node()
retrying the count and collection walks if concurrent DLPAR operations
add CPU nodes in between. Sort the collected nodes in descending order
of their base hardware CPU ID ("ibm,ppc-interrupt-server#s" or "reg",
falling back to U32_MAX if neither property is present, with the node
name as a deterministic tie-breaker) and insert them into the FDT via
add_cpu_node_fdt() so that fdt_add_subnode() places them in ascending
order matching initial boot.

Fixes: 40c753993e3a ("powerpc/kexec_file: Use current CPU info while setting up FDT")
Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
 arch/powerpc/kexec/core_64.c | 185 +++++++++++++++++++++++------------
 1 file changed, 120 insertions(+), 65 deletions(-)

diff --git a/arch/powerpc/kexec/core_64.c b/arch/powerpc/kexec/core_64.c
index ad0bb2b966d7..9c4de8083c7f 100644
--- a/arch/powerpc/kexec/core_64.c
+++ b/arch/powerpc/kexec/core_64.c
@@ -18,6 +18,7 @@
 #include <linux/hardirq.h>
 #include <linux/of.h>
 #include <linux/libfdt.h>
+#include <linux/sort.h>
 
 #include <asm/page.h>
 #include <asm/current.h>
@@ -478,6 +479,85 @@ static int add_node_props(void *fdt, int node_offset, const struct device_node *
 	return ret;
 }
 
+/**
+ * add_cpu_node_fdt - Add the node of a CPU to the /cpus node of the FDT.
+ * @dn:		      Device node associated with the CPU core.
+ * @fdt:	      Flattened device tree to update.
+ *
+ * Returns 0 on success (or if already present), negative errno on error.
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
+static u32 cpu_node_id(const struct device_node *dn)
+{
+	u32 id;
+
+	/*
+	 * Each /cpus subnode represents a core whose interrupt servers
+	 * (or reg) start at the core's base hardware thread ID.
+	 */
+	if (!of_property_read_u32(dn, "ibm,ppc-interrupt-server#s", &id))
+		return id;
+
+	if (!of_property_read_u32(dn, "reg", &id))
+		return id;
+
+	return U32_MAX;
+}
+
+static int cpu_node_cmp(const void *a, const void *b)
+{
+	const struct device_node *dna = *(const struct device_node * const *)a;
+	const struct device_node *dnb = *(const struct device_node * const *)b;
+	u32 ida = cpu_node_id(dna);
+	u32 idb = cpu_node_id(dnb);
+
+	/* Sort descending so fdt_add_subnode() produces ascending FDT order */
+	if (ida < idb)
+		return 1;
+	if (ida > idb)
+		return -1;
+
+	return strcmp(kbasename(dnb->full_name), kbasename(dna->full_name));
+}
+
 /**
  * update_cpus_node - Update cpus node of flattened device tree using of_root
  *                    device node.
@@ -491,10 +571,9 @@ static int add_node_props(void *fdt, int node_offset, const struct device_node *
 int update_cpus_node(void *fdt)
 {
 	int prev_node_offset;
-	const char *device_type;
 	const struct fdt_property *prop;
-	struct device_node *cpus_node, *dn;
-	int cpus_offset, cpus_subnode_offset, ret = 0;
+	struct device_node *cpus_node, *dn, **cpu_nodes;
+	int cpus_offset, cpus_subnode_offset, nr_cpus, i, ret = 0;
 
 	cpus_offset = fdt_path_offset(fdt, "/cpus");
 	if (cpus_offset < 0 && cpus_offset != -FDT_ERR_NOTFOUND) {
@@ -532,81 +611,57 @@ int update_cpus_node(void *fdt)
 		return -EINVAL;
 	}
 
-	/* Add all /cpus sub-nodes of device_type == "cpu" to FDT */
+retry:
+	nr_cpus = 0;
 	for_each_child_of_node(cpus_node, dn) {
-		/* Ignore device nodes that do not have a device_type property
-		 * or device_type != "cpu".
-		 */
-		device_type = of_get_property(dn, "device_type", NULL);
-		if (!device_type || strcmp(device_type, "cpu"))
-			continue;
-
-		cpus_subnode_offset = fdt_add_subnode(fdt, cpus_offset, dn->full_name);
-		if (cpus_subnode_offset < 0) {
-			pr_err("Unable to add %s subnode: %s\n", dn->full_name,
-			       fdt_strerror(cpus_subnode_offset));
-			ret = cpus_subnode_offset;
-			goto out;
-		}
-
-		ret = add_node_props(fdt, cpus_subnode_offset, dn);
-		if (ret < 0)
-			goto out;
+		if (of_node_is_type(dn, "cpu"))
+			nr_cpus++;
 	}
-out:
-	of_node_put(cpus_node);
-	of_node_put(dn);
-	return ret;
-}
-#endif /* CONFIG_KEXEC_FILE || CONFIG_CRASH_DUMP */
-
-#ifdef CONFIG_CRASH_HOTPLUG
-/**
- * add_cpu_node_fdt - Add the node of a CPU to the /cpus node of the FDT.
- * @dn:		      Device node associated with the CPU core.
- * @fdt:	      Flattened device tree to update.
- *
- * Returns 0 on success (or if already present), negative errno on error.
- */
-static int add_cpu_node_fdt(struct device_node *dn, void *fdt)
-{
-	const char *name = kbasename(dn->full_name);
-	int cpus_offset, node_offset, ret;
 
-	cpus_offset = fdt_path_offset(fdt, "/cpus");
-	if (cpus_offset < 0) {
-		pr_err("Error reading /cpus node: %s\n", fdt_strerror(cpus_offset));
-		return cpus_offset;
+	cpu_nodes = kcalloc(nr_cpus, sizeof(*cpu_nodes), GFP_KERNEL);
+	if (!cpu_nodes) {
+		of_node_put(cpus_node);
+		return -ENOMEM;
 	}
 
-	/* Do nothing if node already exists in FDT */
-	node_offset = fdt_subnode_offset(fdt, cpus_offset, name);
-	if (node_offset >= 0)
-		return 0;
-
-	if (node_offset != -FDT_ERR_NOTFOUND) {
-		pr_err("Error finding %s subnode: %s\n", name,
-		       fdt_strerror(node_offset));
-		return node_offset;
-	}
+	i = 0;
+	for_each_child_of_node(cpus_node, dn) {
+		if (!of_node_is_type(dn, "cpu"))
+			continue;
 
-	node_offset = fdt_add_subnode(fdt, cpus_offset, name);
-	if (node_offset < 0) {
-		pr_err("Unable to add %s subnode: %s\n", name,
-		       fdt_strerror(node_offset));
-		return node_offset;
+		if (i >= nr_cpus) {
+			of_node_put(dn);
+			while (i > 0)
+				of_node_put(cpu_nodes[--i]);
+			kfree(cpu_nodes);
+			goto retry;
+		}
+		cpu_nodes[i++] = of_node_get(dn);
 	}
+	/* Update nr_cpus in case nodes were detached between the two walks */
+	nr_cpus = i;
 
-	ret = add_node_props(fdt, node_offset, dn);
-	if (ret < 0) {
-		pr_err("Unable to add properties to %s: %s\n", name,
-		       fdt_strerror(ret));
-		fdt_del_node(fdt, node_offset);
+	/*
+	 * Sort in descending hardware CPU ID order so fdt_add_subnode()
+	 * inserts them into the FDT in ascending order, even after DLPAR
+	 * add/remove operations have reordered of_root's child list.
+	 */
+	sort(cpu_nodes, nr_cpus, sizeof(*cpu_nodes), cpu_node_cmp, NULL);
+	for (i = 0; i < nr_cpus; i++) {
+		ret = add_cpu_node_fdt(cpu_nodes[i], fdt);
+		if (ret < 0)
+			break;
 	}
 
+	for (i = 0; i < nr_cpus; i++)
+		of_node_put(cpu_nodes[i]);
+	kfree(cpu_nodes);
+	of_node_put(cpus_node);
 	return ret;
 }
+#endif /* CONFIG_KEXEC_FILE || CONFIG_CRASH_DUMP */
 
+#ifdef CONFIG_CRASH_HOTPLUG
 /**
  * remove_cpu_node_fdt - Remove node of a CPU from the /cpus node of the FDT.
  * @dn:			 Device node associated with the CPU core.
-- 
2.52.0


