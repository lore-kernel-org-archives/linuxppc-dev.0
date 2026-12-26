Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9826C606A31F
	for <linuxppc-dev@archiver.kernel.org>; Sat, 26 Dec 2026 01:43:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=EtRoYN5G
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jx5344MCBz30WF;
	Sat, 26 Dec 2026 12:43:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798249392;
	cv=none; b=AXjm8yD51lBsPu6e1UPPj8j3jL+XJ/80xfDCYvQH+sFV9RJjM5BGHyXBq75mcgzF7DCeh1S3pVtDr/9rAr9atMnstKWufJ/cr5UjgU3QmDoLJx2kUnwuoxBYmG0tZM42MXagm4DLlv3hGNxTnjZf44kgY5soGj0NNSKy7kUA66vwgE6Q8EJgL9UBTrvU+dOlAcj3Sp+xIfx8NLm5GBvm3MLTG1v5H2TzyMPzAa7nmWNu/EpMRwfLJjxwqgKs/jfx2wXvxUsrQ5oVDtH5YR7bA3wrmwVsMUQO0Jwsyd+H3GfiM38WFufrnyWZ7YHCe0ZPDVMUag9GTpPevT0qFepatg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798249392; c=relaxed/relaxed;
	bh=+AeEGauspHWAJDW7H1PIF/wpZ66MKXPJkgzSnO+/wT0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=lAnShLR9LxspnJt3snuET9rvJDkQHEkmOUyuOAIcWMyGLfoAbhxax4+Kbg9FGmvA1BNGPJFUmKBZRjzxFTSkK8PFv29xfo30TSyFZvZIbq7HD7KTWEvXjFX6J/2bU+j3PVZaAe+LiBNS3oWm7VtJ+ScCPaZfB8OGtZPCBLCTWW5r3y/zmKWVShDiW8LJd2x1P4Efe71vCvK8taf2iBFhiItcj2C33At4BOE54A187DRDo4UQnhnvGS/fUaCXj2GO0S9BktUn/4RX2/RggB5lVWRblMuIS/6mU2xgmfmhVZjUUEDFlq4zaQ03nLmcFmnY6Wxwq7ZG2rBt+X79jJmRnw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=EtRoYN5G; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=EtRoYN5G;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jx5335b4qz30Vn
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 26 Dec 2026 12:43:11 +1100 (AEDT)
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQ00QMn2349871;
	Sat, 26 Dec 2026 01:42:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=+AeEGauspHWAJDW7H
	1PIF/wpZ66MKXPJkgzSnO+/wT0=; b=EtRoYN5GSU8oi+H5CA8sIlT/L/JSd0zyW
	6Z6a0lxHIMEtARYy6FUz9rMh06Y6nUP1J51cFZYR+3PoRvYJBLiUPJeuevs0IeDE
	AUsEyQD/tj9957OhyOximCoZCHbFhSxSz31VvsrnwJEz6SMebIgD0hJvc6BLa4i7
	fvV8GC6hxGtvZl5MPTDIeGVctQxjPBl/Dw+P0G1qZnWFvPD5lpsIvGMNABekCSgR
	zD6y4Is+gW6iqgtX2eATpF/F3LtbUld04rO8e+6g8dvv9NHFgdVkEpqWEmsE4MJQ
	+20AWirK+5bLklnJZPpsgWMLUTYV8NwCgCNE/d8qLfkNf1Bn/g0Zg==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmku83p-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 26 Dec 2026 01:42:52 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPNnMaq1730189;
	Sat, 26 Dec 2026 01:42:51 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jsdsquf8r-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sat, 26 Dec 2026 01:42:51 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BQ1goOA32178752
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sat, 26 Dec 2026 01:42:51 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7D1BE5806E;
	Sat, 26 Dec 2026 01:42:50 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0B9A75806C;
	Sat, 26 Dec 2026 01:42:44 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.50.205])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Sat, 26 Dec 2026 01:42:43 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Hari Bathini <hbathini@linux.ibm.com>,
        Sourabh Jain <sourabhjain@linux.ibm.com>
Cc: Anushree Mathur <anushree.mathur@linux.ibm.com>,
        Shivang Upadhyay <shivangu@linux.ibm.com>,
        Jinjie Ruan <ruanjinjie@huawei.com>,
        Srikar Dronamraju <srikar@linux.ibm.com>, kexec@lists.infradead.org,
        Samir M <samir@linux.ibm.com>
Subject: [PATCH v5 5/5] powerpc/kexec: Avoid reversing /cpus nodes in update_cpus_node()
Date: Sat, 26 Dec 2026 07:11:04 +0530
Message-ID: <20261226014100.240260-12-srikar@linux.ibm.com>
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
X-Proofpoint-GUID: AcgWYHxeP-Sl4yx-Gjjx4jGvmr4Np1xP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDAwNSBTYWx0ZWRfX6VI0kXrFOKOC
 uF8DfsH3xih7IIwjvH9Eop86HhNxdfWgIoAAw38p/XssrpKHlULbtA/szgdFtwEndaCN/vKm0Jg
 AwR8tP35JnPrI4vDEpoS8uTxMvaFKDI=
X-Proofpoint-ORIG-GUID: dRC_ssbW8lHFRn9h3UG557a_esSNpzLC
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2f1b9c cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=Yc4H-riGG7dm2d1iAFYA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDAwNSBTYWx0ZWRfXzf3sdv0n2DFa
 8DoVtkMCdqHK5RVSjdlZuhsFa4eeiDL0HazzzyBfdKYLFKGD4Ni9MM24ou7/FHOHbQCs2jATZeb
 ocA9RldFhr6n2tOMylwZ5JIysfQPnc2R2LPh95RAJSZShXroFEk1klFFSax/KVdEGm+nWxau5hD
 eSOoivZ8XiG8RpZT6/oILW4OsvggLNafrn6tvPyYjJj32bKEK0ZByi780rt+z4LZUnEdu1j5sLA
 InGEcGY8gjIg2urhcpJlJmUPdCnL7itT8XDCwqqNit+rXJRfkw8ouwqTBNIH1fzQQMMho8MUy1Y
 3vq4Mc27eWlCi4rtIztLqNWGdPW/Vj4xXc/lNOMI+E8CdXyqE5RJ0Y1yMFJ23da4UFkb1i7KrvR
 VBVUTb1e27fg+V2zFg1NwCEgZ7WheNLlOIMt9XyXUkqIZBmNqwKsW6q2wfrKsNoXcl+1unuLtuL
 xPZUIE44BFx24C9MywA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_07,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260005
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
Tested-by: Samir M <samir@linux.ibm.com>
Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
 arch/powerpc/kexec/core_64.c | 224 ++++++++++++++++++++++-------------
 1 file changed, 140 insertions(+), 84 deletions(-)

diff --git a/arch/powerpc/kexec/core_64.c b/arch/powerpc/kexec/core_64.c
index 7c05e703e03d..3ca0df916517 100644
--- a/arch/powerpc/kexec/core_64.c
+++ b/arch/powerpc/kexec/core_64.c
@@ -18,6 +18,7 @@
 #include <linux/hardirq.h>
 #include <linux/of.h>
 #include <linux/libfdt.h>
+#include <linux/sort.h>
 
 #include <asm/page.h>
 #include <asm/current.h>
@@ -477,92 +478,8 @@ static int add_node_props(void *fdt, int node_offset, const struct device_node *
 	}
 	return ret;
 }
-#endif /* CONFIG_KEXEC_FILE || CONFIG_CRASH_HOTPLUG */
 
-#ifdef CONFIG_KEXEC_FILE
-/**
- * update_cpus_node - Update cpus node of flattened device tree using of_root
- *                    device node.
- * @fdt:              Flattened device tree of the kernel.
- *
- * Returns 0 on success, negative errno on error.
- *
- * Note: expecting no subnodes under /cpus/<node> with device_type == "cpu".
- * If this changes, update this function to include them.
- */
-int update_cpus_node(void *fdt)
-{
-	int prev_node_offset;
-	const char *device_type;
-	const struct fdt_property *prop;
-	struct device_node *cpus_node, *dn;
-	int cpus_offset, cpus_subnode_offset, ret = 0;
 
-	cpus_offset = fdt_path_offset(fdt, "/cpus");
-	if (cpus_offset < 0 && cpus_offset != -FDT_ERR_NOTFOUND) {
-		pr_err("Malformed device tree: error reading /cpus node: %s\n",
-		       fdt_strerror(cpus_offset));
-		return cpus_offset;
-	}
-
-	prev_node_offset = cpus_offset;
-	/* Delete sub-nodes of /cpus node with device_type == "cpu" */
-	for (cpus_subnode_offset = fdt_first_subnode(fdt, cpus_offset); cpus_subnode_offset >= 0;) {
-		/* Ignore nodes that do not have a device_type property or device_type != "cpu" */
-		prop = fdt_get_property(fdt, cpus_subnode_offset, "device_type", NULL);
-		if (!prop || strcmp(prop->data, "cpu")) {
-			prev_node_offset = cpus_subnode_offset;
-			goto next_node;
-		}
-
-		ret = fdt_del_node(fdt, cpus_subnode_offset);
-		if (ret < 0) {
-			pr_err("Failed to delete a cpus sub-node: %s\n", fdt_strerror(ret));
-			return ret;
-		}
-next_node:
-		if (prev_node_offset == cpus_offset)
-			cpus_subnode_offset = fdt_first_subnode(fdt, cpus_offset);
-		else
-			cpus_subnode_offset = fdt_next_subnode(fdt, prev_node_offset);
-	}
-
-	cpus_node = of_find_node_by_path("/cpus");
-	/* Fail here to avoid kexec/kdump kernel boot hung */
-	if (!cpus_node) {
-		pr_err("No /cpus node found\n");
-		return -EINVAL;
-	}
-
-	/* Add all /cpus sub-nodes of device_type == "cpu" to FDT */
-	for_each_child_of_node(cpus_node, dn) {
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
-	}
-out:
-	of_node_put(cpus_node);
-	of_node_put(dn);
-	return ret;
-}
-#endif /* CONFIG_KEXEC_FILE */
-
-#ifdef CONFIG_CRASH_HOTPLUG
 /**
  * add_cpu_node_fdt - Add the node of a CPU to the /cpus node of the FDT.
  * @dn:		      Device node associated with the CPU core.
@@ -609,7 +526,146 @@ static int add_cpu_node_fdt(struct device_node *dn, void *fdt)
 
 	return ret;
 }
+#endif /* CONFIG_KEXEC_FILE || CONFIG_CRASH_HOTPLUG */
 
+#ifdef CONFIG_KEXEC_FILE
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
+/**
+ * update_cpus_node - Update cpus node of flattened device tree using of_root
+ *                    device node.
+ * @fdt:              Flattened device tree of the kernel.
+ *
+ * Returns 0 on success, negative errno on error.
+ *
+ * Note: expecting no subnodes under /cpus/<node> with device_type == "cpu".
+ * If this changes, update this function to include them.
+ */
+int update_cpus_node(void *fdt)
+{
+	int prev_node_offset;
+	const struct fdt_property *prop;
+	struct device_node *cpus_node, *dn, **cpu_nodes;
+	int cpus_offset, cpus_subnode_offset, nr_cpus, i, ret = 0;
+
+	cpus_offset = fdt_path_offset(fdt, "/cpus");
+	if (cpus_offset < 0 && cpus_offset != -FDT_ERR_NOTFOUND) {
+		pr_err("Malformed device tree: error reading /cpus node: %s\n",
+		       fdt_strerror(cpus_offset));
+		return cpus_offset;
+	}
+
+	prev_node_offset = cpus_offset;
+	/* Delete sub-nodes of /cpus node with device_type == "cpu" */
+	for (cpus_subnode_offset = fdt_first_subnode(fdt, cpus_offset); cpus_subnode_offset >= 0;) {
+		/* Ignore nodes that do not have a device_type property or device_type != "cpu" */
+		prop = fdt_get_property(fdt, cpus_subnode_offset, "device_type", NULL);
+		if (!prop || strcmp(prop->data, "cpu")) {
+			prev_node_offset = cpus_subnode_offset;
+			goto next_node;
+		}
+
+		ret = fdt_del_node(fdt, cpus_subnode_offset);
+		if (ret < 0) {
+			pr_err("Failed to delete a cpus sub-node: %s\n", fdt_strerror(ret));
+			return ret;
+		}
+next_node:
+		if (prev_node_offset == cpus_offset)
+			cpus_subnode_offset = fdt_first_subnode(fdt, cpus_offset);
+		else
+			cpus_subnode_offset = fdt_next_subnode(fdt, prev_node_offset);
+	}
+
+	cpus_node = of_find_node_by_path("/cpus");
+	/* Fail here to avoid kexec/kdump kernel boot hung */
+	if (!cpus_node) {
+		pr_err("No /cpus node found\n");
+		return -EINVAL;
+	}
+
+retry:
+	nr_cpus = 0;
+	for_each_child_of_node(cpus_node, dn) {
+		if (of_node_is_type(dn, "cpu"))
+			nr_cpus++;
+	}
+
+	cpu_nodes = kcalloc(nr_cpus, sizeof(*cpu_nodes), GFP_KERNEL);
+	if (!cpu_nodes) {
+		of_node_put(cpus_node);
+		return -ENOMEM;
+	}
+
+	i = 0;
+	for_each_child_of_node(cpus_node, dn) {
+		if (!of_node_is_type(dn, "cpu"))
+			continue;
+
+		if (i >= nr_cpus) {
+			of_node_put(dn);
+			while (i > 0)
+				of_node_put(cpu_nodes[--i]);
+			kfree(cpu_nodes);
+			goto retry;
+		}
+		cpu_nodes[i++] = of_node_get(dn);
+	}
+	/* Update nr_cpus in case nodes were detached between the two walks */
+	nr_cpus = i;
+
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
+	}
+
+	for (i = 0; i < nr_cpus; i++)
+		of_node_put(cpu_nodes[i]);
+	kfree(cpu_nodes);
+	of_node_put(cpus_node);
+	return ret;
+}
+#endif /* CONFIG_KEXEC_FILE */
+
+#ifdef CONFIG_CRASH_HOTPLUG
 /**
  * remove_cpu_node_fdt - Remove node of a CPU from the /cpus node of the FDT.
  * @dn:			 Device node associated with the CPU core.
-- 
2.52.0


