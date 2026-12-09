Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EBA9606A334
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 09:32:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lef0ZGGd
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkrG92ZBRz2yjV;
	Wed, 09 Dec 2026 20:32:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796808737;
	cv=none; b=QCdrEqChpktziFpU1dMkW31PLf3xASp8ivPwQTsqm3FxOEWHiCPKXtrJRG61mbpRt92R2ukF3vo0pz8TF81ZbkQKop4BgiK1zScybs+Gz0Y6ugF+McxjuF5tn3bBMl+HWvybWwc6Y+g9GmiC7Bu+TBORYyAUx3FxTqvhDsoENfU0EmEHC0Qwpy//C/x8fKnFCmSNWbxBzsEWPVPqaY9OVApZ6I8XstHrFgWacCvPMWWp/GKdz5llCvqZ3/NQm7O+kBvvHdC5MirpMYgvKmsjHBTeKgN6d76YV0SfFM06/MWpMWJd/8wzmduqklF+LjTklXlHgR7WFga3oUUMH0qq5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796808737; c=relaxed/relaxed;
	bh=U1t4aRga4jz7C8ZcLSzuvCWtRKBSMqlho9IIPGfdfjo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=os016YjhxD3P6uLWbyOY+Fbaz/5MsOamJJMpA24OPtBLh8sCcnYZHwosNlKelfE1uoHk5B3gWILSTO2TTYI1vfb+qQfFcnmyEpkz86Ad3On15R4LOPfH6cExi4/B5t7ZVRuv5QUUeCL7/FNQt3vgDhMGbMWxkSYD5/YFzsiFFQsrUxMIAbWWBngIGzweu7Y+Ut0CdwvmW5gab5e/cp8bbOLER7kLL+Svp8d29niJG75YNG9KkSCiJAIRpa/6RDKjKYrYJUTQnLk1OnL0Sdz5fqQcyh72RbZMM+qrxPIsCWRu3L6L+AEporYNBwFp0ecEpY6BvgD9ihBmhLf/oCkvPg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lef0ZGGd; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lef0ZGGd;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkrG83PLPz2xsW
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 20:32:16 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B980E2Q3334494;
	Wed, 9 Dec 2026 09:30:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=U1t4aRga4jz7C8ZcL
	SzuvCWtRKBSMqlho9IIPGfdfjo=; b=lef0ZGGdD8SGCcnGB3914l16MwpilxIkI
	MI0AySLZjPJhxPZhmGFjxvwXn028tzKC+0NeuSUKL0EgCb5muC9vHR0xszzFi1cd
	Z5qSf3JNhOHUNG+CSHQjLWmg15qnrVapSu4Uftd5flIaiW0t/q5aPqy7ZTvX2sWq
	WUWFtmmuaTZn9vY6wmqHAWEsFpu+L8A3b0dXTNW0DFzNda4JzYc7NyP+gjjJaTGy
	CypfWtPNQaC7vcYCe9SaWRsccfU6fEmcGkAS21OoFZ8jYlwLZ/fQjXvi8/9fvAz7
	oSJMCSAeeWbBQo5pKsF4nzbHSWS/8uYTF7LqRe2/dqpi4jDBfFUYQ==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43axfc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 09:30:08 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97YlqG456040;
	Wed, 9 Dec 2026 09:30:07 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j68rbv-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 09:30:07 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B99U6dl12190368
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 09:30:06 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DADEB58054;
	Wed,  9 Dec 2026 09:30:05 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A4C965805D;
	Wed,  9 Dec 2026 09:30:00 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.34.27])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 09:30:00 +0000 (GMT)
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
Subject: [PATCH v2 5/5] powerpc/kexec: Avoid reversing /cpus nodes in update_cpus_node()
Date: Wed,  9 Dec 2026 14:58:41 +0530
Message-ID: <20261209092837.707973-12-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209092837.707973-7-srikar@linux.ibm.com>
References: <20261209092837.707973-7-srikar@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX3bxNI9whOTpz
 0l/VwOowsORtWmQe9+/MG77+Xjcv2NUeA7qzwQaPqfnca8MOMj0gHGptG3pK6l2Fj0LPufZMHuL
 Tb1eqFNnCt3MmYGgt7UxDz9YENbgzEYwmov4I1pSXVqhJYSQkwCW+wmW6cNoBsq1bNEzpsDA4Qf
 +OA+I8UCk2nDUUczzQwYf9AZy4J8HFZVLKFzHaKJr7BClxo2E8hQtczW1J7o9cO55e6SHpwqIWi
 AweNv3gDi7kvLHprRAqwv5UbLQVJekDWgCGbPDIIa+0C9tkHhbKBpgyfKT2bYLVyr4T+ITAcMxe
 IjKKpT2A+GfpLP+5HBZDYU9dD9doL9MV9aZieDsfDyg/8OMEbqiAQ0JG169BoyL3v947L55vdiz
 ibeQCuoNn7yB9Kj2NEHvPXszdpQuPbuKxf+cfab6URrQZw55dgFCrbkSLakloHaPc8BdiT5ZLAf
 msxwYL94cKc/pGP28bA==
X-Proofpoint-GUID: tTjl_2svmjAU2TQlYRsp-FBibaxDAwsd
X-Proofpoint-ORIG-GUID: qVFJxoRF8y2gBAm6cxObO9y7giAMEvE-
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b191fa0 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=_DqGnxohfowEggS0ydgA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX4m8phIU+sFH6
 LFmm+4LUf5LSM2tjnO2SW6O+CswuZEhNRMqtNDRdzgT6mkVl/jDmMeIcpFUYAAvAdbVNcq1N7BR
 pNDnLuw9H7Z/AdUVYhB7iqyG0/ue9D8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090034
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
index 15c662783ee9..ccd957ad8a18 100644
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


