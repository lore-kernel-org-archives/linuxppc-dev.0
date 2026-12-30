Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44C60606A31F
	for <linuxppc-dev@archiver.kernel.org>; Wed, 30 Dec 2026 09:15:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=X+kgL2S+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzktW40C0z3bZm;
	Wed, 30 Dec 2026 20:14:59 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798622099;
	cv=none; b=BDEvzUxg9p/kkem/jJnHbgBLXIWFeF7q+XSCJtzyUFxC1/ufN/cGhfifDn0RpSwqUT5CShx7amdq2Sai04Ny0c7zHQHvWBRcsm/2uhTVJPYOOB4nGHmX9N41uK34xcmpqJwMjAkDLO+Zwag33eAGLCSWiG/bhrapsIuiFdx91/Amc8L39btBkFtwtvenIn1if3DF7i+HO92XcsUBw0BSZWSCQJVCPZMb+xrAjdTy6DS3RTRIdHDCp0P8xRKkCig42R4h0NBRuztxN4g7ltpXa+jA6oeoE0tKSLy5MDZneWts7Vr/byqBufbK6BFltmMoR9poeV8zX7CBXBiPPORJ4w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798622099; c=relaxed/relaxed;
	bh=polYdJAZ6+DSgz5vUm7lEB8BL+NHGemREz6iVTkDSYk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=eAdgMkH3XAYiYO5G8XVzsW5UuqKfFkVow5cQm1tTy3xEHMLBxazjd+adDwYytC73jbPS13Zk/awfmW2HYn6y9uSSBFIJVdnc/PUBGhj/JL370tcZcHo+uM6B94av/UmjGpto04CF/E6UdnQ2ixLpQbG6cdrbYYE8a7PVh+df84iB84bT53nuHmLsUA5BpnR7zjg9mnSRkYpVTGCs4ZlFfof8NpDbDTtNBLhUt8ly44FSwAaT6WdCm3KQQyKxYOYYf/lh0mlOYVNrQ4uEwQ8k2fU55HckC58494+NNZyd8tOk0rGjHC1a6sRXav5V77MeDXvZcXuJo05AKp+YDwnlGA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=X+kgL2S+; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=shivani@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=X+kgL2S+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=shivani@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzktT5f1Zz2yST
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 30 Dec 2026 20:14:57 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU70EBB1892890;
	Wed, 30 Dec 2026 09:14:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=polYdJAZ6+DSgz5vU
	m7lEB8BL+NHGemREz6iVTkDSYk=; b=X+kgL2S+EeG3785EO/8qZEB2XGKzmxhFx
	hPtldsI/PRrwEAC/b8CKO5zW95nbbrmvHfy3tMPWBr8lme9pN2xkwY4GJNvd42h6
	6kjQpwBFOKnCOCr7z1CLxdSdGiz+gGVKhrdOZsYkgbpnM2Dyj7cPGJuI+ogOE6bw
	JWNacnjs7AgPKgEtu8bdGSlPJjK40ZMhUGSTByLWk0IUoFzysGqArjc/WtBJkd7o
	8MDAr9wFEElD9MAYXu954EVsKkOp36jKPrNENSbixYjGsIhC23R3R5NW5cLvrvCO
	Fur0GYsFV7BtGjKstVhouj/hTdppgH1JjHVDvIOU5MTk7SYIN6wFQ==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt533wbvb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 09:14:45 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6YPFb999794;
	Wed, 30 Dec 2026 09:14:44 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jtsdgtxcy-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 09:14:44 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BU9Eh7n21365352
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 30 Dec 2026 09:14:43 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7CEA75804B;
	Wed, 30 Dec 2026 09:14:43 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8CD4E58055;
	Wed, 30 Dec 2026 09:14:37 +0000 (GMT)
Received: from li-1f41034c-3387-11b2-a85c-e9b9dc24f310.ibm.com.com (unknown [9.124.216.230])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 30 Dec 2026 09:14:37 +0000 (GMT)
From: Shivani Nittor <shivani@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: devicetree@vger.kernel.org, mpe@ellerman.id.au, npiggin@gmail.com,
        maddy@linux.ibm.com, chleroy@kernel.org, ritesh.list@gmail.com,
        sshegde@linux.ibm.com, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, linux-kernel@vger.kernel.org,
        atrajeev@linux.ibm.com
Subject: [RFC PATCH v2 3/5] powerpc/perf: Register a DTS-based PMU with the perf subsystem and expose events
Date: Wed, 30 Dec 2026 14:44:11 +0530
Message-ID: <20261230091413.516195-4-shivani@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261230091413.516195-1-shivani@linux.ibm.com>
References: <20261230091413.516195-1-shivani@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzMyBTYWx0ZWRfX3bKuqTeOhxuf
 al7FSsoXNbU151yLdZJbZtWN5/UoF+9MxndWNHvjly1NgUq+wY4sL99uEUFy4Qwaer7/vKdDfOt
 e3kuuFt2Q6o17Ig6hrVzcaQeGSpGfhZuZRxRX+6gnHKdwkcaq1wg4bvSFaZBZBy6MuFp9aomWWO
 OPpIe+5szh3Wu2UNdymv1CY9+tbtK/Y0kRYeVOa34sh6p5YuaKpjs/OxavGuD52+kfRpT6OmTrT
 uEm76/b7AUFpE6QoDUrx/Wyqb4u5N/VkbjJNd2cTg8u2LbEvt8kezlaoSa/syK7UqYSAZiIrfej
 VfA6WFlirWs4lqG0EOh+iGinyrDJyfARu7OmxG0gosHW3TozBh1G1ebuSvdpgzgnVTYvGTCMYpz
 r5UvErzJ3VQHGYAdufsAtAuvuW1tXvcyyp8juMEfP8WpdSqK3uCRCOynMCq0D+ngwdN0PkLZ8QJ
 BMw8UnPegW9HLPZHQAw==
X-Authority-Analysis: v=2.4 cv=cLF1IVeN c=1 sm=1 tr=0 ts=6b34cb86 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=tTgUXogDy0ODyXJsHG0A:9
X-Proofpoint-GUID: W8wqzMNqyDclE-_7qBr5MkRgM3KG8OET
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzMyBTYWx0ZWRfX7lel9LMzqHZj
 A2miwrzwjplbwdiMCwGBsGJlJMu1ZML2raP8MBttgLGhi2xY/cEiImFTI9KEUAg8KoBzA9oQxoX
 Ni80nEbC1fLt3oloq9GTdtdLVCfCbTo=
X-Proofpoint-ORIG-GUID: oBJfjHc3NMWPrzae_rd2ooF9r7woL0TN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 malwarescore=0
 phishscore=0 clxscore=1011 priorityscore=1501 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300033
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Introduce a DTS-based PMU driver that discovers PMU configuration
from the device tree and registers a PowerPC PMU instance with the
perf subsystem.

Parse the PMU node to retrieve individual PMC nodes, control
register definitions, and event descriptions. Use this information
to configure the PMU dynamically instead of relying entirely on
hardcoded PMU definitions.

The driver implements the following functionality:

Device Tree Parsing:
- Discovers individual PMC nodes and determines the counter count.
- Parses control register definitions and corresponding SPR numbers.
- Retrieves the PMU name and nr_pmc property.

Dynamic Event Registration:
- Extracts event descriptions from the events node.
- Supports both 32-bit and 64-bit event codes.
- Creates sysfs event attributes dynamically for available
  device tree events.

PMU Registration:
- Initializes a power_pmu instance using device tree configuration.
- Registers the PMU with the perf subsystem.

Sysfs Interface:
- Exposes event and format attributes through the perf sysfs
  interface.
- Provides the nr_pmc debug attribute.

This provides the infrastructure for registering a
device-tree-described PMU and exposing its events through the
Linux perf interface.

Signed-off-by: Shivani Nittor <shivani@linux.ibm.com>
---
 arch/powerpc/perf/Makefile      |   3 +-
 arch/powerpc/perf/core-book3s.c |   4 +
 arch/powerpc/perf/dts_pmu.c     | 511 ++++++++++++++++++++++++++++++++
 arch/powerpc/perf/dts_pmu.h     |  17 ++
 arch/powerpc/perf/internal.h    |   1 +
 5 files changed, 535 insertions(+), 1 deletion(-)
 create mode 100644 arch/powerpc/perf/dts_pmu.c
 create mode 100644 arch/powerpc/perf/dts_pmu.h

diff --git a/arch/powerpc/perf/Makefile b/arch/powerpc/perf/Makefile
index bcc804c41338..a69a9f5dc5e5 100644
--- a/arch/powerpc/perf/Makefile
+++ b/arch/powerpc/perf/Makefile
@@ -7,7 +7,8 @@ obj-$(CONFIG_PPC_PERF_CTRS)	+= core-book3s.o
 obj64-$(CONFIG_PPC_PERF_CTRS)	+= ppc970-pmu.o power5-pmu.o \
 				   power5+-pmu.o power6-pmu.o power7-pmu.o \
 				   isa207-common.o power8-pmu.o power9-pmu.o \
-				   generic-compat-pmu.o power10-pmu.o bhrb.o power12-pmu.o
+				   generic-compat-pmu.o power10-pmu.o bhrb.o power12-pmu.o \
+				   dts_pmu.o
 obj32-$(CONFIG_PPC_PERF_CTRS)	+= mpc7450-pmu.o
 
 obj-$(CONFIG_PPC_POWERNV)	+= imc-pmu.o
diff --git a/arch/powerpc/perf/core-book3s.c b/arch/powerpc/perf/core-book3s.c
index 10ded865583c..3fb8dba51b6b 100644
--- a/arch/powerpc/perf/core-book3s.c
+++ b/arch/powerpc/perf/core-book3s.c
@@ -2596,6 +2596,10 @@ static int __init init_ppc64_pmu(void)
 		return 0;
 	}
 
+	/* Prefer the PMU described in the device tree, else use the built-ins */
+	if (!init_dts_pmu())
+		return 0;
+
 	/* run through all the pmu drivers one at a time */
 	if (!init_power5_pmu())
 		return 0;
diff --git a/arch/powerpc/perf/dts_pmu.c b/arch/powerpc/perf/dts_pmu.c
new file mode 100644
index 000000000000..7595baffbcae
--- /dev/null
+++ b/arch/powerpc/perf/dts_pmu.c
@@ -0,0 +1,511 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Device-tree described PMU driver for Power processors.
+ * Copyright 2026 Shivani Nittor, IBM Corporation.
+ */
+
+#define pr_fmt(fmt) "pmu_dts: " fmt
+
+#include <linux/bitmap.h>
+#include <linux/module.h>
+#include <linux/perf_event.h>
+#include <linux/init.h>
+#include <linux/kernel.h>
+#include <linux/device.h>
+#include <linux/of.h>
+#include <linux/slab.h>
+#include <linux/string.h>
+#include <linux/sysfs.h>
+#include <asm/cputable.h>
+#include <asm/perf_regs.h>
+#include <asm/reg.h>
+#include "dts_pmu.h"
+#include "internal.h"
+#include "isa207-common.h"
+
+extern u64 PERF_REG_EXTENDED_MASK;
+
+static u32 pmu_dts_nr_pmc;
+static char pmu_dts_name[32] = "cpu_dts";
+
+static u32 mmcr_regs_sprs[MAX_MMCR];
+static int mmcr_count;
+
+struct pmu_dts_event {
+	struct device_attribute attr;
+	char name[32];
+	char config[32];
+};
+
+static struct pmu_dts_event *dts_events[MAX_DTS_EVENTS];
+static struct attribute *pmu_dts_events_attrs[MAX_DTS_EVENTS + 1];
+static int dts_event_count;
+
+#ifndef C
+#define C(x)	PERF_COUNT_HW_CACHE_##x
+#endif
+
+static int dts_generic[PERF_COUNT_HW_MAX];
+static u64 dts_cache[C(MAX)][C(OP_MAX)][C(RESULT_MAX)];
+
+static const struct { const char *name; int id; } dts_hw_map[] = {
+	{ "cpu-cycles",              PERF_COUNT_HW_CPU_CYCLES },
+	{ "instructions",            PERF_COUNT_HW_INSTRUCTIONS },
+	{ "cache-references",        PERF_COUNT_HW_CACHE_REFERENCES },
+	{ "cache-misses",            PERF_COUNT_HW_CACHE_MISSES },
+	{ "branch-instructions",     PERF_COUNT_HW_BRANCH_INSTRUCTIONS },
+	{ "branch-misses",           PERF_COUNT_HW_BRANCH_MISSES },
+	{ "stalled-cycles-frontend", PERF_COUNT_HW_STALLED_CYCLES_FRONTEND },
+	{ "stalled-cycles-backend",  PERF_COUNT_HW_STALLED_CYCLES_BACKEND },
+};
+
+static const struct { const char *name; int cache, op, res; } dts_cache_map[] = {
+#define M(n, c, o, r) { n, C(c), C(OP_##o), C(RESULT_##r) }
+	M("L1-dcache-loads",        L1D,  READ,     ACCESS),
+	M("L1-dcache-load-misses",  L1D,  READ,     MISS),
+	M("L1-dcache-store-misses", L1D,  WRITE,    MISS),
+	M("L1-dcache-prefetches",   L1D,  PREFETCH, ACCESS),
+	M("L1-icache-loads",        L1I,  READ,     ACCESS),
+	M("L1-icache-load-misses",  L1I,  READ,     MISS),
+	M("L1-icache-prefetches",   L1I,  PREFETCH, ACCESS),
+	M("LLC-loads",              LL,   READ,     ACCESS),
+	M("LLC-load-misses",        LL,   READ,     MISS),
+	M("LLC-stores",             LL,   WRITE,    ACCESS),
+	M("LLC-store-misses",       LL,   WRITE,    MISS),
+	M("LLC-prefetches",         LL,   PREFETCH, ACCESS),
+	M("branch-loads",           BPU,  READ,     ACCESS),
+	M("branch-load-misses",     BPU,  READ,     MISS),
+	M("dTLB-load-misses",       DTLB, READ,     MISS),
+	M("iTLB-load-misses",       ITLB, READ,     MISS),
+#undef M
+};
+
+static void dts_map_event(const char *name, u64 code)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(dts_hw_map); i++)
+		if (!strcmp(name, dts_hw_map[i].name) && code <= INT_MAX)
+			dts_generic[dts_hw_map[i].id] = code;
+
+	for (i = 0; i < ARRAY_SIZE(dts_cache_map); i++)
+		if (!strcmp(name, dts_cache_map[i].name))
+			dts_cache[dts_cache_map[i].cache]
+				 [dts_cache_map[i].op]
+				 [dts_cache_map[i].res] = code;
+}
+
+static void pmu_dts_free_events(void)
+{
+	int i;
+
+	for (i = 0; i < dts_event_count; i++) {
+		kfree(dts_events[i]);
+		dts_events[i] = NULL;
+		pmu_dts_events_attrs[i] = NULL;
+	}
+	dts_event_count = 0;
+	pmu_dts_events_attrs[0] = NULL;
+}
+
+static ssize_t pmu_dts_event_show(struct device *dev,
+				  struct device_attribute *attr, char *buf)
+{
+	struct pmu_dts_event *evt =
+		container_of(attr, struct pmu_dts_event, attr);
+
+	return sysfs_emit(buf, "%s\n", evt->config);
+}
+
+PMU_FORMAT_ATTR(event, "config:0-59");
+PMU_FORMAT_ATTR(thresh_cmp, "config1:0-17");
+
+static struct attribute *pmu_dts_format_attrs[] = {
+	&format_attr_event.attr,
+	&format_attr_thresh_cmp.attr,
+	NULL,
+};
+
+static struct attribute_group pmu_dts_format_group = {
+	.name = "format",
+	.attrs = pmu_dts_format_attrs,
+};
+
+static ssize_t nr_pmc_show(struct device *dev,
+			   struct device_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%u\n", pmu_dts_nr_pmc);
+}
+
+static DEVICE_ATTR_RO(nr_pmc);
+
+static struct attribute *pmu_dts_dt_attrs[] = {
+	&dev_attr_nr_pmc.attr,
+	NULL,
+};
+
+static struct attribute_group pmu_dts_dt_group = {
+	.name = "dt",
+	.attrs = pmu_dts_dt_attrs,
+};
+
+static struct attribute_group pmu_dts_events_group = {
+	.name = "events",
+	.attrs = pmu_dts_events_attrs,
+};
+
+static const struct attribute_group *pmu_dts_attr_groups[] = {
+	&pmu_dts_events_group,
+	&pmu_dts_format_group,
+	&pmu_dts_dt_group,
+	NULL,
+};
+
+static struct power_pmu dts_pmu = {
+	.name                   = pmu_dts_name,
+	.n_counter              = MAX_PMU_COUNTERS,
+	.add_fields             = ISA207_ADD_FIELDS,
+	.test_adder             = ISA207_TEST_ADDER,
+	.group_constraint_mask  = CNST_CACHE_PMC4_MASK,
+	.group_constraint_val   = CNST_CACHE_PMC4_VAL,
+	.compute_mmcr           = isa207_compute_mmcr,
+	.get_constraint         = isa207_get_constraint,
+	.get_mem_data_src       = isa207_get_mem_data_src,
+	.get_mem_weight         = isa207_get_mem_weight,
+	.disable_pmc            = isa207_disable_pmc,
+	.flags                  = PPMU_HAS_SIER | PPMU_ARCH_207S |
+				  PPMU_ARCH_31 | PPMU_HAS_ATTR_CONFIG1 |
+				  PPMU_P10,
+	.attr_groups            = pmu_dts_attr_groups,
+	.capabilities           = PERF_PMU_CAP_EXTENDED_REGS,
+};
+
+static int parse_counters(struct device_node *pmu_np)
+{
+	struct device_node *ctrs_np, *pmc_np;
+	unsigned long seen = 0;
+	u32 count = 0;
+
+	ctrs_np = of_get_child_by_name(pmu_np, "counters");
+	if (!ctrs_np) {
+		pr_err("no counters node\n");
+		return -EINVAL;
+	}
+
+	for_each_child_of_node(ctrs_np, pmc_np) {
+		u32 id;
+
+		if (strncmp(pmc_np->name, "pmc", 3) ||
+		    kstrtou32(pmc_np->name + 3, 10, &id))
+			continue;
+
+		if (!id || id > MAX_PMU_COUNTERS) {
+			pr_warn("%s: pmc number out of range, ignored\n",
+				pmc_np->name);
+			continue;
+		}
+
+		if (seen & BIT(id)) {
+			pr_err("%s: duplicate pmc node\n", pmc_np->name);
+			of_node_put(pmc_np);
+			of_node_put(ctrs_np);
+			return -EINVAL;
+		}
+
+		seen |= BIT(id);
+		count++;
+	}
+	of_node_put(ctrs_np);
+
+	/* The counter index is pmc - 1, so pmc1..pmcN must all be present */
+	if (!count || seen != GENMASK(count, 1)) {
+		pr_err("counters must be pmc1..pmcN without gaps (found %u)\n",
+		       count);
+		return -EINVAL;
+	}
+
+	dts_pmu.n_counter = count;
+	return 0;
+}
+
+static int parse_ctrl_regs(struct device_node *pmu_np)
+{
+	struct device_node *ctrl_np, *reg_np;
+	DECLARE_BITMAP(seen, MAX_MMCR);
+	u32 id, sprn;
+
+	ctrl_np = of_get_child_by_name(pmu_np, "ctrl-regs");
+	if (!ctrl_np) {
+		pr_err("no ctrl-regs node\n");
+		return -EINVAL;
+	}
+
+	memset(mmcr_regs_sprs, 0, sizeof(mmcr_regs_sprs));
+	bitmap_zero(seen, MAX_MMCR);
+	mmcr_count = 0;
+
+	for_each_child_of_node(ctrl_np, reg_np) {
+		if (of_property_read_u32(reg_np, "reg", &id) ||
+		    of_property_read_u32(reg_np, "base-reg", &sprn))
+			continue;
+
+		if (id >= MAX_MMCR) {
+			pr_warn("%s: reg %u out of range, ignored\n",
+				reg_np->name, id);
+			continue;
+		}
+
+		if (!sprn) {
+			pr_warn("%s: invalid base-reg 0, ignored\n",
+				reg_np->name);
+			continue;
+		}
+
+		if (test_and_set_bit(id, seen))
+			pr_warn("%s: reg %u redefined, using the latest\n",
+				reg_np->name, id);
+		else
+			mmcr_count++;
+
+		mmcr_regs_sprs[id] = sprn;
+	}
+
+	of_node_put(ctrl_np);
+
+	if (!mmcr_count) {
+		pr_err("no control registers found\n");
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+static int parse_events(struct device_node *pmu_np)
+{
+	struct device_node *events_np, *child;
+
+	events_np = of_get_child_by_name(pmu_np, "events");
+	if (!events_np) {
+		pr_err("no events node found\n");
+		return -EINVAL;
+	}
+
+	dts_event_count = 0;
+	for_each_child_of_node(events_np, child) {
+		struct pmu_dts_event *evt;
+		u32 code32[2];
+		u64 code;
+		int cells, i;
+
+		if (!of_device_is_available(child))
+			continue;
+
+		cells = of_property_count_u32_elems(child, "event-code");
+		if (cells != 1 && cells != 2) {
+			pr_warn("invalid event-code for %s\n", child->name);
+			continue;
+		}
+
+		if (of_property_read_u32_array(child, "event-code",
+					       code32, cells))
+			continue;
+
+		code = (cells == 2) ? ((u64)code32[0] << 32) | code32[1]
+				    : code32[0];
+
+		if (code >> 60) {
+			pr_warn("%s: event-code 0x%llx exceeds config:0-59, skipped\n",
+				child->name, code);
+			continue;
+		}
+
+		if (dts_event_count >= MAX_DTS_EVENTS) {
+			pr_warn("too many events, ignoring the rest\n");
+			of_node_put(child);
+			break;
+		}
+
+		if (strlen(child->name) >=
+		    sizeof_field(struct pmu_dts_event, name)) {
+			pr_warn("%s: event name too long, skipped\n",
+				child->name);
+			continue;
+		}
+
+		for (i = 0; i < dts_event_count; i++)
+			if (!strcmp(dts_events[i]->name, child->name))
+				break;
+		if (i < dts_event_count) {
+			pr_warn("%s: duplicate event name, skipped\n",
+				child->name);
+			continue;
+		}
+
+		evt = kzalloc(sizeof(*evt), GFP_KERNEL);
+		if (!evt)
+			continue;
+
+		strscpy(evt->name, child->name, sizeof(evt->name));
+		snprintf(evt->config, sizeof(evt->config),
+			 "event=0x%llx", code);
+
+		sysfs_attr_init(&evt->attr.attr);
+		evt->attr.attr.name = evt->name;
+		evt->attr.attr.mode = 0444;
+		evt->attr.show = pmu_dts_event_show;
+
+		dts_events[dts_event_count] = evt;
+		pmu_dts_events_attrs[dts_event_count] = &evt->attr.attr;
+		dts_event_count++;
+		dts_map_event(evt->name, code);
+	}
+
+	pmu_dts_events_attrs[dts_event_count] = NULL;
+	of_node_put(events_np);
+
+	if (!dts_event_count) {
+		pr_err("no valid events\n");
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+static int pmu_dts_setup(struct device_node *np)
+{
+	const char *str;
+	int ret;
+
+	if (of_property_read_u32(np, "ibm,nr-pmc", &pmu_dts_nr_pmc)) {
+		pr_err("ibm,nr-pmc not found in %pOF\n", np);
+		return -EINVAL;
+	}
+
+	/*
+	 * register_power_pmu() always registers the PMU with perf as "cpu";
+	 * pmu-name is only used to identify this PMU in the kernel log.
+	 */
+	if (!of_property_read_string(np, "pmu-name", &str))
+		strscpy(pmu_dts_name, str, sizeof(pmu_dts_name));
+
+	ret = parse_counters(np);
+	if (ret)
+		return ret;
+
+	if (pmu_dts_nr_pmc != dts_pmu.n_counter) {
+		pr_warn("ibm,nr-pmc %u != number of pmcN nodes %u, using the latter\n",
+			pmu_dts_nr_pmc, dts_pmu.n_counter);
+		pmu_dts_nr_pmc = dts_pmu.n_counter;
+	}
+
+	ret = parse_ctrl_regs(np);
+	if (ret)
+		return ret;
+
+	return parse_events(np);
+}
+
+/* MMCRA IFM bits, the same on POWER9 and POWER10 */
+#define DTS_MMCRA_IFM1		0x0000000040000000UL
+#define DTS_MMCRA_IFM2		0x0000000080000000UL
+#define DTS_MMCRA_IFM3		0x00000000C0000000UL
+#define DTS_MMCRA_BHRB_MASK	0x00000000C0000000UL
+
+static u64 dts_bhrb_filter_map(u64 branch_sample_type)
+{
+	bool isa31 = cpu_has_feature(CPU_FTR_ARCH_31);
+
+	/* No branch filter requested */
+	if (branch_sample_type & PERF_SAMPLE_BRANCH_ANY)
+		return 0;
+
+	if (branch_sample_type & PERF_SAMPLE_BRANCH_ANY_RETURN)
+		return -1;
+
+	/* Indirect call filtering needs ISA 3.1 */
+	if (branch_sample_type & PERF_SAMPLE_BRANCH_IND_CALL)
+		return isa31 ? DTS_MMCRA_IFM2 : -1;
+
+	/* So does conditional branch filtering */
+	if (isa31 && (branch_sample_type & PERF_SAMPLE_BRANCH_COND))
+		return DTS_MMCRA_IFM3;
+
+	if (branch_sample_type & PERF_SAMPLE_BRANCH_CALL)
+		return -1;
+
+	if (branch_sample_type & PERF_SAMPLE_BRANCH_ANY_CALL)
+		return DTS_MMCRA_IFM1;
+
+	return -1;
+}
+
+static void dts_config_bhrb(u64 pmu_bhrb_filter)
+{
+	pmu_bhrb_filter &= DTS_MMCRA_BHRB_MASK;
+	mtspr(SPRN_MMCRA, mfspr(SPRN_MMCRA) | pmu_bhrb_filter);
+}
+
+/*
+ * Called from init_ppc64_pmu() before the built-in PMU drivers. A non-zero
+ * return leaves ppmu unset so that the caller falls back to them.
+ */
+int __init init_dts_pmu(void)
+{
+	struct device_node *np, *child;
+	int ret;
+
+	np = of_find_node_by_path("/pmus/pmu");
+	if (!np) {
+		pr_debug("no /pmus/pmu node\n");
+		return -ENODEV;
+	}
+
+	if (!of_device_is_compatible(np, "ibm,power-pmu") ||
+	    !cpu_has_feature(CPU_FTR_ARCH_300)) {
+		of_node_put(np);
+		return -ENODEV;
+	}
+
+	dts_pmu.bhrb_filter_map = dts_bhrb_filter_map;
+	dts_pmu.config_bhrb = dts_config_bhrb;
+	dts_pmu.bhrb_nr = 32;
+
+	/* POWER9: no ISA 3.1 registers and no config1 */
+	if (!cpu_has_feature(CPU_FTR_ARCH_31)) {
+		dts_pmu.flags &= ~(PPMU_ARCH_31 | PPMU_P10 |
+				   PPMU_HAS_ATTR_CONFIG1);
+		pmu_dts_format_attrs[1] = NULL;
+	}
+
+	if (!of_property_present(np, "ibm,nr-pmc")) {
+		for_each_child_of_node(np, child) {
+			if (of_property_present(child, "ibm,nr-pmc")) {
+				of_node_put(np);
+				np = child;
+				break;
+			}
+		}
+	}
+
+	ret = pmu_dts_setup(np);
+	of_node_put(np);
+	if (ret) {
+		pmu_dts_free_events();
+		return ret;
+	}
+
+	dts_pmu.n_generic      = ARRAY_SIZE(dts_generic);
+	dts_pmu.generic_events = dts_generic;
+	dts_pmu.cache_events   = &dts_cache;
+
+	ret = register_power_pmu(&dts_pmu);
+	if (ret) {
+		pmu_dts_free_events();
+		return ret;
+	}
+
+	PERF_REG_EXTENDED_MASK = cpu_has_feature(CPU_FTR_ARCH_31) ?
+		PERF_REG_PMU_MASK_31 : PERF_REG_PMU_MASK_300;
+
+	return 0;
+}
diff --git a/arch/powerpc/perf/dts_pmu.h b/arch/powerpc/perf/dts_pmu.h
new file mode 100644
index 000000000000..bb01e8187d91
--- /dev/null
+++ b/arch/powerpc/perf/dts_pmu.h
@@ -0,0 +1,17 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/*
+ * Performance counter support for POWER processors.
+ *
+ * Copyright 2026 Shivani Nittor, IBM Corporation.
+ */
+
+#ifndef _DTS_PMU_H
+#define _DTS_PMU_H
+
+#include <linux/types.h>
+
+#define MAX_MMCR		5
+#define MAX_DTS_EVENTS		64
+#define MAX_PMU_COUNTERS	6
+
+#endif /* _DTS_PMU_H */
diff --git a/arch/powerpc/perf/internal.h b/arch/powerpc/perf/internal.h
index 84d6ca209c49..5fbf0ddb57de 100644
--- a/arch/powerpc/perf/internal.h
+++ b/arch/powerpc/perf/internal.h
@@ -13,3 +13,4 @@ int __init init_power10_pmu(void);
 int __init init_power11_pmu(void);
 int __init init_power12_pmu(void);
 int __init init_generic_compat_pmu(void);
+int __init init_dts_pmu(void);
-- 
2.47.3


