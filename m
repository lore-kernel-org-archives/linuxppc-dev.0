Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7690A606A32E
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 10:44:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JEkTJ+Ns
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnxdN1T8Hz2ySg;
	Mon, 14 Dec 2026 21:44:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797245080;
	cv=none; b=WsDx4eyPEM/KteyVsj5bhROhB+H4Z0T4CnySEBCWWvCioE7svRmucMsAf2p/5DnVH2w6PzbUov6dBKOqf9/IYam/3S8G2L4Er6DVn0MbjX5L2JcVcD2HZau1/dUNGahGMF68UqNuuSjRwo8y8TzThjz9B/OzOL73TTUlW0Dlpt1Yg60ZugZRDIbZFDhcidikfaumH8xp2qv3a/ZeBYCPhJMB2qrzRZWoO8naEImxIUmb/A45xWahnC4mVmNzeY4OMO+/S9CZG2UNagMb/N08u+F0ymbG929Hfw5G4l9f3/O3IKWXdWAw9DiMLESp3f1fJzByAlPTNgoRRPZR+bgYYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797245080; c=relaxed/relaxed;
	bh=z9+81U8G+5H5wlkU3L8fiYeq80gcqSziF6WFsGgQE7E=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=HavhnluR5UN0PE6eYSpD6szwRQzA2d/fXo2ftrNIM27NDUlTssBsX2BccpIF47pzB0HNzMYoyaFACy2eEmC5roq98HEW0PJZ9VxgxEoqXTJjviAqhyxrw7BdhOXK1yoXS1oNjQ9h0w1Cz14Z8vHPwh+trRF4Zyas+jybAe3IUvpxN7gnRmxQUl8q9KNYEzxNu09C+rL5qvQ4aWRYW8vfxVWg0LiGRVwQVbx5112DNfBlcaugiwYelC5xziNlpBpmIsWeGFdNThkhV/RUu+kaLEgEbOYKYXh0xgRthgsBZr1Q6WPl2+Dsm+wvN3A5rbjE+OmwryEc93hom234WkemQA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JEkTJ+Ns; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JEkTJ+Ns;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnxdM2gwRz2xqL
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 21:44:39 +1100 (AEDT)
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7V5l4906097;
	Mon, 14 Dec 2026 10:44:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=z9+81U8G+5H5wlkU3
	L8fiYeq80gcqSziF6WFsGgQE7E=; b=JEkTJ+NsKvVVv6ECSh9AqsQ5yq6G4DLmo
	c+AcCigvT0QPQbSFTVW0jKVjzakKSL56RzTEAMRHnSn7UUYGRR8YYN0yzmCtS4CF
	M/FIiDW852YNjBCzX88NWeDcr0WcECHyvrAwTb3k6qUMPu+7R1CNauS7K6CzEZDH
	D5Np55lNkbtEZeRwuC4Ec3GD+GGgZASkK005Qv8GtUA66rDXa/azua9R77Er1hUW
	GRUgCl7CVxP/Iqr27WIge9aAatP1Um66qxMlqKgOr/s4NueIjtRFIr01vQf/b8r1
	Hi2soJaVexLO5VHst+xXEjRp7UfSTkckUkTTrBiM1jXg7ZR44yJuw==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjb8bxk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 10:44:22 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7YJvH451763;
	Mon, 14 Dec 2026 10:44:22 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhgkpmpaw-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 10:44:22 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BEAhQle60424530
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 10:43:26 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7307D5804B;
	Mon, 14 Dec 2026 10:44:20 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 040A558055;
	Mon, 14 Dec 2026 10:44:10 +0000 (GMT)
Received: from li-7bb28a4c-2dab-11b2-a85c-887b5c60d769.ibm.com.com (unknown [9.39.28.127])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 10:44:09 +0000 (GMT)
From: Shrikanth Hegde <sshegde@linux.ibm.com>
To: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org,
        linux-kernel@vger.kernel.org, gregkh@linuxfoundation.org,
        rafael@kernel.org, dakr@kernel.org, johan@kernel.org,
        driver-core@lists.linux.dev, mingo@kernel.org, peterz@infradead.org,
        tglx@kernel.org, sudeep.holla@kernel.org
Cc: sshegde@linux.ibm.com, christophe.leroy@csgroup.eu, kprateek.nayak@amd.com,
        srikar@linux.ibm.com, tim.c.chen@linux.intel.com, yu.c.chen@intel.com,
        ritesh.list@gmail.com, jhladky@redhat.com, blum@kernel.org,
        mattst88@gmail.com, venkat88@linux.ibm.com, samir@linux.ibm.com
Subject: [PATCH v4 1/9] cacheinfo: Allow architectures to provide custom cache IDs
Date: Mon, 14 Dec 2026 16:13:45 +0530
Message-ID: <20261214104354.200832-2-sshegde@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214104354.200832-1-sshegde@linux.ibm.com>
References: <20261214104354.200832-1-sshegde@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: qJbn5Lcw8gWtsV3ssBF9BhZEmJSO1a0D
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b1fc887 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=77fLFVlFV3kl4jyPEUwA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfX9xvfpHzypDeC
 dN6ggu9JY72gKveq9VlU7+Tbb68/Q+v/byCbpaR0MwhCbJpKqjzW1m/2Bu5oCOQF3jJ6GEkBZCr
 yz5TFSswD5aRHrvTsDAjVm5J3ZX1MaoEezku/DgX4MFlOblo7pmpkazIuyjRKRInyHyASeSJy5g
 Vjz41cixwMa97f/CElCBQ7sNCqpwczM5YzORHX7zkhCAWZ6u5eqd366DL9Sze9jFKGw7oJFm9ut
 gJXTEu6AOYWiY9rio+7UUFirVGXlidj01mPMYg1sHhFZvEJhz5vZkeiHNVAS1u5JgZjDOHf+KSj
 iPAWlzT5keGoHX6u7lqbOkGT/s2SpKhQ+7fVfR0XJZvt9O9weCbHkrI5jGq1n+zb37CmuBFMCsn
 jB/WdzWx90lIAAtqvxbdImvQOlS91R1ALUvBCb2CRsO4Ci8GV2R57fhPItXDZLKxBeup+B9ystB
 VMPSKJ6FiQvcg2PCzvg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfX3jaDcCScm3sA
 6ynBUwQfgwpCUeP8ukBeDledmk+4YvxgPWurIm5/c0kDyOWv5GVYdXk1XLIgVVeAyrn7stEi5v7
 +/jQTsuccB4orNbhu/WjLBXbsnuRHWU=
X-Proofpoint-GUID: E_9_EWp7xm9dBIzMu3Lgq9mVozDvr-qr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140041
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On PowerPC, a firmware cache node does not always correspond to a single
hardware cache instance.

For example, a Power11 CPU device-tree node can describe eight threads
and refer to one L2 and L3 cache-node chain:

  CPU node (0-7)
    l2-cache = <L2 node>

  L2 node
    l2-cache = <L3 node>

At the same time, the ibm,thread-groups property divides those threads
into two groups, such as:

  0,2,4,6
  1,3,5,7

Each group represents a separate hardware cache instance, even though
both groups refer to the same firmware L2 and L3 cache nodes.

Generic cacheinfo currently derives the cache ID from the firmware cache
node. It would therefore assign the same ID to both groups and incorrectly
represent all eight threads as sharing one cache.

Allow an architecture to provide the cache ID for a CPU and cache level.
When the architecture supplies an ID, use it instead of deriving one from
the firmware cache node. Otherwise, retain the existing generic behavior.

Assisted-by: LLM
Signed-off-by: Shrikanth Hegde <sshegde@linux.ibm.com>
---
 drivers/base/cacheinfo.c  | 43 +++++++++++++++++++++++++++++++--------
 include/linux/cacheinfo.h |  1 +
 2 files changed, 35 insertions(+), 9 deletions(-)

diff --git a/drivers/base/cacheinfo.c b/drivers/base/cacheinfo.c
index eb8a907f6d50..10a9bbce899e 100644
--- a/drivers/base/cacheinfo.c
+++ b/drivers/base/cacheinfo.c
@@ -243,22 +243,46 @@ static bool match_cache_node(struct device_node *cpu,
 #define arch_compact_of_hwid(_x)	(_x)
 #endif
 
+/*
+ * Return an architecture-specific cache ID for @cpu and @level.
+ *
+ * Return 0 and store the ID in @id when the architecture provides the
+ * cache identity. Return an error to use the generic firmware-derived
+ * cache ID instead.
+ *
+ * The ID must uniquely identify a cache among caches of the same level
+ * and type.
+ */
+int __weak cacheinfo_get_arch_id(unsigned int cpu, unsigned int level,
+				 unsigned int *id)
+{
+	return -ENOENT;
+}
+
 static void cache_of_set_id(struct cacheinfo *this_leaf,
-			    struct device_node *cache_node)
+			    struct device_node *cache_node,
+			    unsigned int cpu)
 {
-	struct device_node *cpu;
+	struct device_node *cpu_node;
 	u32 min_id = ~0;
+	unsigned int arch_id;
+
+	if (!cacheinfo_get_arch_id(cpu, this_leaf->level, &arch_id)) {
+		this_leaf->id = arch_id;
+		this_leaf->attributes |= CACHE_ID;
+		return;
+	}
 
-	for_each_of_cpu_node(cpu) {
-		u64 id = of_get_cpu_hwid(cpu, 0);
+	for_each_of_cpu_node(cpu_node) {
+		u64 id = of_get_cpu_hwid(cpu_node, 0);
 
 		id = arch_compact_of_hwid(id);
 		if (FIELD_GET(GENMASK_ULL(63, 32), id)) {
-			of_node_put(cpu);
+			of_node_put(cpu_node);
 			return;
 		}
 
-		if (match_cache_node(cpu, cache_node))
+		if (match_cache_node(cpu_node, cache_node))
 			min_id = min(min_id, id);
 	}
 
@@ -269,7 +293,8 @@ static void cache_of_set_id(struct cacheinfo *this_leaf,
 }
 
 static void cache_of_set_props(struct cacheinfo *this_leaf,
-			       struct device_node *np)
+			       struct device_node *np,
+			       unsigned int cpu)
 {
 	/*
 	 * init_cache_level must setup the cache level correctly
@@ -283,7 +308,7 @@ static void cache_of_set_props(struct cacheinfo *this_leaf,
 	cache_get_line_size(this_leaf, np);
 	cache_nr_sets(this_leaf, np);
 	cache_associativity(this_leaf);
-	cache_of_set_id(this_leaf, np);
+	cache_of_set_id(this_leaf, np, cpu);
 }
 
 static int cache_setup_of_node(unsigned int cpu)
@@ -309,7 +334,7 @@ static int cache_setup_of_node(unsigned int cpu)
 			if (!np)
 				break;
 		}
-		cache_of_set_props(this_leaf, np);
+		cache_of_set_props(this_leaf, np, cpu);
 		this_leaf->fw_token = np;
 		index++;
 	}
diff --git a/include/linux/cacheinfo.h b/include/linux/cacheinfo.h
index 56fa646df0d1..d3557a1b464b 100644
--- a/include/linux/cacheinfo.h
+++ b/include/linux/cacheinfo.h
@@ -93,6 +93,7 @@ bool last_level_cache_is_shared(unsigned int cpu_x, unsigned int cpu_y);
 struct cacheinfo *get_cpu_cacheinfo_llc(unsigned int cpu);
 int fetch_cache_info(unsigned int cpu);
 int detect_cache_attributes(unsigned int cpu);
+int cacheinfo_get_arch_id(unsigned int cpu, unsigned int level, unsigned int *id);
 #ifndef CONFIG_ACPI_PPTT
 /*
  * acpi_get_cache_info() is only called on ACPI enabled
-- 
2.52.0


