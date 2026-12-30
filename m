Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6495A606A687
	for <linuxppc-dev@archiver.kernel.org>; Wed, 30 Dec 2026 09:15:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YJVxJ4VY
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzktn0Y8hz30Tm;
	Wed, 30 Dec 2026 20:15:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798622113;
	cv=none; b=D7BqcRw4n9ojpJeHKjY9dEVQL2ZgxLF/Bo5ckbPk76Q8kBhvmKeZpmHiYoH3f8QaPC2TB++/63bumDY91yv36iY0vg5yROE7ZqZg3wCXYvYzTlvjQdA7oV5JKRfK26N4P8sGokaYY5lVWj7ntWW6QWaki++0oI4bTquX+p2djUzxOsItB0zo1FzwgHWO73otGgqBTLc3ky9I0YdB2ozNw/lJnMtt5LGJPedRuc4VBt6F6xuIlWhcjFn4M+asO3xyZDMvG7K3/Y6xnmSh2prgKpUL2F9NRwMjMSFPC2YKaGMrYh3zbnf/RazpLTGJmO3bsgXMOhSu9IytyWCIuQrAYg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798622113; c=relaxed/relaxed;
	bh=lM6XVx4CzBmkOTIDDd9/T9nUEzESp2d5wVhVajRQ0s4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Q1N5owOb7pRasBverRolvzoE2v76ii9zXLUaj+WQmSwT+EMCU9xzgmJsUtJ1a8JJ/lKD0IjjKjY6Wm4KsugYiW3PQzm/HaoP0+YWlo1aMHvZ+K1SFr/9oylp5bzT80P8Mjg1LmEt4w2trdrg4BgUiKJJZaXmVEaCukC8sLi35xvojxEfSoypFEodCfik1+mr/0qKWfZip9yAlZ/koQLSsEXFKlq6pkh7cwBiNQTjqBXns/97JZRflWLrZK8rPtlrp4Jnwi4W0JurPlsXDtuPp+BKV9p66Du6YzcPOT1Mfc2jzXnL6RGjrIn078Kr7JEPVlaOQ91PmqquTjalq9Ghqw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YJVxJ4VY; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=shivani@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YJVxJ4VY;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=shivani@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzktk6rmcz2yST
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 30 Dec 2026 20:15:10 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU70T8v1791356;
	Wed, 30 Dec 2026 09:15:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=lM6XVx4CzBmkOTIDD
	d9/T9nUEzESp2d5wVhVajRQ0s4=; b=YJVxJ4VYTx8jIlMhQTLVzFSZa44ksqupn
	J3CEwq0W2TJ7NeIz3weaFGVI3xEGG97ss1e7AHtnKmErp3i1iQDPU60vUi6a9wu+
	tXOeZRE64HuhYt8S2Q4tT09lBA+ikIAH+JUXpDkuCBxTd7iIK6wUiLHq+9BXwdJc
	hXoWyu24nCMLdsNkoK1lxEyoHbAONnEbQD+7iezEIuSzEav4MxONVvkkHn1oO+nw
	EWJowwC5XjFahYV3681yIRbjM1QObFPDilAv3WvEKIhCrBBGXhGr7Q41Mz5B4R3W
	zbzEoxq8SwbnsWS9s8Lj2M4FNQSGlAVzILO9f59oz0j4P0m7ueBIA==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt30hwd31-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 09:15:00 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6YgCV2970585;
	Wed, 30 Dec 2026 09:14:59 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jvpquhbhx-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 09:14:59 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BU9EvYx61735210
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 30 Dec 2026 09:14:57 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A9D1E58065;
	Wed, 30 Dec 2026 09:14:57 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3CC6358055;
	Wed, 30 Dec 2026 09:14:51 +0000 (GMT)
Received: from li-1f41034c-3387-11b2-a85c-e9b9dc24f310.ibm.com.com (unknown [9.124.216.230])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 30 Dec 2026 09:14:50 +0000 (GMT)
From: Shivani Nittor <shivani@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: devicetree@vger.kernel.org, mpe@ellerman.id.au, npiggin@gmail.com,
        maddy@linux.ibm.com, chleroy@kernel.org, ritesh.list@gmail.com,
        sshegde@linux.ibm.com, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, linux-kernel@vger.kernel.org,
        atrajeev@linux.ibm.com
Subject: [RFC PATCH v2 5/5] powerpc/perf: Add DTS-based event constraints
Date: Wed, 30 Dec 2026 14:44:13 +0530
Message-ID: <20261230091413.516195-6-shivani@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzMyBTYWx0ZWRfX5pLO1rY5UHmA
 XD7wOsYgBAp5RLtZwPR7qKi+wYBGKj9MdYAJ2+qfPUQ5Gu4ltxrm32i0tV0+SQvWB601/fYOCNJ
 uuDzCu6QUxDwOa9+X9EjZKCE4Bu+E7k=
X-Proofpoint-GUID: ghmMd2OIP2juFYpwJg3e1gvnNdgc02sX
X-Proofpoint-ORIG-GUID: CnOKX9HLeuLq8-2dFQBUR1v5rkiEvuoc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzMyBTYWx0ZWRfX/muNeYRyjiH2
 5CaKKCNFBDIcuntBjVOAdEBnVpclZyo8/btjE8DF9S/RMRhL95oIbP3VFhX+Cw9tczTLwQ3q4FW
 2K4TTdqCfvSDIBiEIf3aN2KmaQN5ZhwLtuivrgnFSuLjRd3VD0V7epPRnU9n5IVuJzyp+Y2RGyY
 spmNU+xr6GG98wBZuZHZ+TF8qng8vprhOOgg6BA2avZV6IdoTVpMxxcDRl11oy9jIalLrsz+yO+
 TWND3bHSW6Xw24Q2aEz1Td1snX5FVXmZpi59Ds36x4Q4KNmquAI5Wmb15eI90g632AZxhkZnt8Q
 aZ7J4OcjTMKnVnYA8NJLC5xN+R0xRdHtMKhNX0TmDQub4xiPXOx7mNUGl9K4QV3+/Cxs5Qu9W1O
 uMykhFr2kyDjW8dgPHhTmT/LoWvm4Nc0ZF2y+Z/Yw8YxmZk0RZC9zKOPyoKn90gcck1Dabx8E9D
 ntLJQRkHPtt+B1Il1Lw==
X-Authority-Analysis: v=2.4 cv=ScFi5fRu c=1 sm=1 tr=0 ts=6b34cb94 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=45g663ckDkqHUureom4A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 suspectscore=0 malwarescore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300033
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for describing PMU event constraints in the device tree
and applying them dynamically during event scheduling.

Parse constraint definitions from the device tree and use them to
build scheduling constraints at runtime. Implement
isa207_get_constraint_dts() to validate event configurations and
derive constraint masks and values from the device tree descriptions.

The implementation supports PMC restrictions, sampling, threshold,
cache, EBB, BHRB, L1 qualifier, radix scope, NC and privilege
constraints. It also handles event alternatives, conditional
constraint application and MMCR2 privilege filtering.

This allows PMU event scheduling restrictions and programming
requirements to be described in the device tree rather than relying
entirely on hardcoded event constraints.

Signed-off-by: Shivani Nittor <shivani@linux.ibm.com>
---
 arch/powerpc/perf/dts_pmu.c       | 338 +++++++++++++++++++++++++++++-
 arch/powerpc/perf/dts_pmu.h       |  74 +++++++
 arch/powerpc/perf/isa207-common.c | 196 +++++++++++++++++
 arch/powerpc/perf/isa207-common.h |   2 +
 4 files changed, 609 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/perf/dts_pmu.c b/arch/powerpc/perf/dts_pmu.c
index 4389325ad057..dea84abe8a08 100644
--- a/arch/powerpc/perf/dts_pmu.c
+++ b/arch/powerpc/perf/dts_pmu.c
@@ -28,12 +28,17 @@ extern u64 PERF_REG_EXTENDED_MASK;
 static u32 pmu_dts_nr_pmc;
 static char pmu_dts_name[32] = "cpu_dts";
 
+struct dts_pmu_constraints dts_constraints;
 struct dts_field_map dts_field_maps[MAX_FIELDS];
 int dts_field_count;
+struct dts_constraint_map *constraint_maps;
+int constraint_map_count;
 
 static u32 mmcr_regs_sprs[MAX_MMCR];
 static int mmcr_count;
 
+static struct dts_constraint_map dts_constraint_maps[MAX_CONSTRAINT_MAPS];
+
 struct pmu_dts_event {
 	struct device_attribute attr;
 	char name[32];
@@ -177,6 +182,79 @@ static int dts_compute_mmcr(u64 event[], int n_ev, unsigned int hwc[],
 	return ret;
 }
 
+/*
+ * Reject events the PMU cannot honour instead of silently counting
+ * something else: config1 bits beyond thresh_cmp, and exclude_* modes that
+ * the device tree does not list as supported.
+ */
+static int dts_check_attr_config(struct perf_event *ev)
+{
+	const struct dts_privilege_constraints *priv = &dts_constraints.privilege;
+	u64 thr_cmp = 0;
+
+	/* config1 is only used from ISA 3.1 */
+	if (cpu_has_feature(CPU_FTR_ARCH_31))
+		thr_cmp = (u64)p10_EVENT_THR_CMP_MASK << p10_EVENT_THR_CMP_SHIFT;
+
+	if (ev->attr.config1 & ~thr_cmp)
+		return -EINVAL;
+
+	if ((ev->attr.exclude_user && !priv->user) ||
+	    (ev->attr.exclude_kernel && !priv->kernel) ||
+	    (ev->attr.exclude_hv && !priv->hv))
+		return -EINVAL;
+
+	/* Sample value 0x10 is reserved on P10/P11 */
+	if (cpu_has_feature(CPU_FTR_ARCH_31)) {
+		u64 val = (ev->attr.config >> EVENT_SAMPLE_SHIFT) &
+			  EVENT_SAMPLE_MASK;
+
+		if (val == 0x10)
+			return -EINVAL;
+	}
+
+	if (cpu_has_feature(CPU_FTR_ARCH_300))
+		return isa3XX_check_attr_config(ev);
+
+	return 0;
+}
+
+/*
+ * The alternatives table and the PMC4 cache group constraint are not
+ * described by the device tree; they are the fixed ISA 2.07+ encodings
+ * shared with the other Power PMUs. The group constraint mask/value are
+ * replaced by the cache-pmc4 constraint from the device tree when present,
+ * so that both agree on the PMC4 bit.
+ */
+static const unsigned int dts_event_alternatives[][MAX_ALT] = {
+	{ 0x00002, 0x500fa },	/* instructions-alt -> instructions */
+	{ 0x0001e, 0x600f4 },	/* cpu-cycles-alt -> cpu-cycles */
+};
+
+static int dts_get_alternatives(u64 event, unsigned int flags, u64 alt[])
+{
+	unsigned long mask, val;
+	int i, j, n;
+
+	n = isa207_get_alternatives(event, alt,
+				    ARRAY_SIZE(dts_event_alternatives),
+				    flags, dts_event_alternatives);
+
+	/*
+	 * power_check_constraints() ignores a get_constraint() failure for an
+	 * alternative, so drop the ones the device tree constraints reject
+	 * (for example PMC5/6 events that are not listed as valid-events).
+	 * alt[0] is the event itself and is always kept.
+	 */
+	for (i = j = 1; i < n; i++) {
+		if (isa207_get_constraint_dts(alt[i], &mask, &val, 0) < 0)
+			continue;
+		alt[j++] = alt[i];
+	}
+
+	return n ? j : 0;
+}
+
 static struct power_pmu dts_pmu = {
 	.name                   = pmu_dts_name,
 	.n_counter              = MAX_PMU_COUNTERS,
@@ -185,7 +263,9 @@ static struct power_pmu dts_pmu = {
 	.group_constraint_mask  = CNST_CACHE_PMC4_MASK,
 	.group_constraint_val   = CNST_CACHE_PMC4_VAL,
 	.compute_mmcr           = dts_compute_mmcr,
-	.get_constraint         = isa207_get_constraint,
+	.get_constraint         = isa207_get_constraint_dts,
+	.get_alternatives       = dts_get_alternatives,
+	.check_attr_config      = dts_check_attr_config,
 	.get_mem_data_src       = isa207_get_mem_data_src,
 	.get_mem_weight         = isa207_get_mem_weight,
 	.disable_pmc            = isa207_disable_pmc,
@@ -427,6 +507,251 @@ static int parse_event_code_format(struct device_node *pmu_np)
 	return 0;
 }
 
+#define DTS_MAX_PMC	6	/* highest PMC with MMCR2 freeze controls */
+static bool bad_constraint;
+
+static void parse_constraint_field(struct device_node *np,
+				   struct dts_constraint_field *field)
+{
+	u32 val32[2];
+
+	if (!np)
+		return;
+
+	memset(field, 0, sizeof(*field));
+
+	if (!of_property_read_u32_array(np, "event-mask", val32, 2))
+		field->event_mask = ((u64)val32[0] << 32) | val32[1];
+	else if (!of_property_read_u32(np, "event-mask", &val32[0]))
+		field->event_mask = val32[0];
+
+	of_property_read_u32(np, "event-shift", &field->event_shift);
+
+	if (!of_property_read_u32_array(np, "constraint-mask", val32, 2))
+		field->constraint_mask = ((u64)val32[0] << 32) | val32[1];
+	else if (!of_property_read_u32(np, "constraint-mask", &val32[0]))
+		field->constraint_mask = val32[0];
+
+	of_property_read_u32(np, "constraint-shift", &field->constraint_shift);
+	of_property_read_u32(np, "ibm,constraint-type", &field->constraint_type);
+
+	/* Shifts must be valid and the field must fit inside its mask */
+	if (field->event_shift > 63 || field->constraint_shift > 63 ||
+	    ((field->event_mask << field->constraint_shift) >>
+	     field->constraint_shift) != field->event_mask ||
+	    ((field->event_mask << field->constraint_shift) &
+	     ~field->constraint_mask)) {
+		pr_err("%pOFn: invalid constraint field\n", np);
+		bad_constraint = true;
+	}
+}
+
+static void parse_constraint_child(struct device_node *parent,
+				   const char *name,
+				   struct dts_constraint_field *field)
+{
+	struct device_node *np = of_get_child_by_name(parent, name);
+
+	parse_constraint_field(np, field);
+	of_node_put(np);
+}
+
+static void add_constraint_map(const struct dts_constraint_field *field)
+{
+	if (constraint_map_count >= MAX_CONSTRAINT_MAPS) {
+		pr_warn("too many constraint fields\n");
+		return;
+	}
+
+	constraint_maps[constraint_map_count++].field = *field;
+}
+
+static void parse_privilege_mode(struct device_node *parent, const char *name,
+				 bool *supported)
+{
+	struct device_node *np = of_get_child_by_name(parent, name);
+	const char *mode;
+
+	if (!np)
+		return;
+
+	if (of_property_read_string(np, "mode", &mode) || strcmp(mode, name)) {
+		pr_warn("privilege/%s: missing or wrong 'mode', ignored\n",
+			name);
+		of_node_put(np);
+		return;
+	}
+
+	*supported = true;
+	of_node_put(np);
+}
+
+static int parse_constraints(struct device_node *pmu_np)
+{
+	struct device_node *np, *child, *entry;
+	int i = 0;
+
+	constraint_maps = dts_constraint_maps;
+	constraint_map_count = 0;
+	bad_constraint = false;
+
+	dts_constraints.max_counter = min_t(u32, dts_pmu.n_counter,
+					    DTS_MAX_PMC);
+
+	dts_constraints.privilege.user = true;
+	dts_constraints.privilege.kernel = true;
+	dts_constraints.privilege.hv = true;
+
+	/*
+	 * The NC (number of counters) field is an adder field and dts_pmu
+	 * fixes .add_fields/.test_adder to the ISA 2.07 layout, so use that
+	 * layout by default, as isa207_get_constraint() does.
+	 */
+	dts_constraints.nc.mask = CNST_NC_MASK;
+	dts_constraints.nc.shift = CNST_NC_SHIFT;
+	dts_constraints.nc.increment = 1;
+
+	np = of_get_child_by_name(pmu_np, "constraints");
+	if (!np) {
+		pr_err("no constraints node\n");
+		return -EINVAL;
+	}
+
+	child = of_get_child_by_name(np, "pmc-constraints");
+	if (child) {
+		if (of_property_read_u32(child, "max-counter",
+					 &dts_constraints.max_counter))
+			pr_warn("no max-counter, using %u\n",
+				dts_constraints.max_counter);
+
+		if (dts_constraints.max_counter >
+		    min_t(u32, dts_pmu.n_counter, DTS_MAX_PMC)) {
+			dts_constraints.max_counter =
+				min_t(u32, dts_pmu.n_counter, DTS_MAX_PMC);
+			pr_warn("max-counter too large, using %u\n",
+				dts_constraints.max_counter);
+		}
+
+		for_each_child_of_node(child, entry) {
+			if (i >= MAX_RESTRICTED) {
+				of_node_put(entry);
+				break;
+			}
+
+			if (of_property_read_u32(entry, "pmc",
+					&dts_constraints.restricted[i].pmc) ||
+			    of_property_read_u64(entry, "valid-events",
+					&dts_constraints.restricted[i].event))
+				continue;
+			i++;
+		}
+
+		dts_constraints.num_restricted = i;
+		of_node_put(child);
+	}
+
+	parse_constraint_child(np, "sample", &dts_constraints.sample);
+
+	child = of_get_child_by_name(np, "threshold");
+	if (child) {
+		dts_constraints.threshold.supported =
+			of_property_read_bool(child, "supported");
+
+		parse_constraint_child(child, "thresh-sel",
+				       &dts_constraints.threshold.thresh_sel);
+		parse_constraint_child(child, "thresh-cmp",
+				       &dts_constraints.threshold.thresh_cmp);
+		parse_constraint_child(child, "thresh-ctl",
+				       &dts_constraints.threshold.thresh_ctl);
+		of_node_put(child);
+	}
+
+	child = of_get_child_by_name(np, "cache");
+	if (child) {
+		of_property_read_u32(child, "cache-selector-mask",
+				     &dts_constraints.cache_selector_mask);
+
+		dts_constraints.require_cache_selector_zero =
+			of_property_read_bool(child,
+					      "require-cache-selector-zero");
+
+		parse_constraint_child(child, "cache-group",
+				       &dts_constraints.cache_group);
+		parse_constraint_child(child, "cache-pmc4",
+				       &dts_constraints.cache_pmc4);
+		parse_constraint_child(child, "l2l3-group",
+				       &dts_constraints.l2l3_group);
+		of_node_put(child);
+	}
+
+	child = of_get_child_by_name(np, "ebb");
+	if (child) {
+		parse_constraint_field(child, &dts_constraints.ebb);
+		dts_constraints.require_pmc_for_ebb =
+			of_property_read_bool(child, "require-pmc");
+		of_node_put(child);
+	}
+
+	child = of_get_child_by_name(np, "bhrb");
+	if (child) {
+		parse_constraint_field(child, &dts_constraints.bhrb);
+		dts_constraints.bhrb_requires_ebb =
+			of_property_read_bool(child, "requires-ebb");
+		of_node_put(child);
+	}
+
+	parse_constraint_child(np, "l1-qualifier",
+			       &dts_constraints.l1_qualifier);
+	parse_constraint_child(np, "radix-scope",
+			       &dts_constraints.radix_scope);
+
+	child = of_get_child_by_name(np, "nc");
+	if (child) {
+		u64 nc_mask = 0;
+		u32 nc_shift = 0, nc_inc = 0;
+
+		/* Only the built-in NC layout matches add_fields/test_adder */
+		if (of_property_read_u64(child, "constraint-mask", &nc_mask) ||
+		    of_property_read_u32(child, "shift", &nc_shift) ||
+		    of_property_read_u32(child, "increment", &nc_inc) ||
+		    nc_mask != CNST_NC_MASK || nc_shift != CNST_NC_SHIFT ||
+		    nc_inc != 1)
+			pr_warn("nc node invalid or not the ISA 2.07 layout, using mask 0x%x shift %u increment 1\n",
+				CNST_NC_MASK, CNST_NC_SHIFT);
+		of_node_put(child);
+	}
+
+	child = of_get_child_by_name(np, "privilege");
+	if (child) {
+		dts_constraints.privilege.user = false;
+		dts_constraints.privilege.kernel = false;
+		dts_constraints.privilege.hv = false;
+
+		parse_privilege_mode(child, "user",
+				     &dts_constraints.privilege.user);
+		parse_privilege_mode(child, "kernel",
+				     &dts_constraints.privilege.kernel);
+		parse_privilege_mode(child, "hv",
+				     &dts_constraints.privilege.hv);
+		of_node_put(child);
+	}
+
+	/*
+	 * Fields applied by the generic loop in isa207_get_constraint_dts(),
+	 * gated by their "ibm,constraint-type". cache-group, cache-pmc4,
+	 * l2l3-group, ebb and bhrb are handled explicitly there (PMC5/6 only
+	 * take ebb and bhrb) and must not be added here.
+	 */
+	add_constraint_map(&dts_constraints.sample);
+	add_constraint_map(&dts_constraints.threshold.thresh_sel);
+	add_constraint_map(&dts_constraints.threshold.thresh_ctl);
+	add_constraint_map(&dts_constraints.l1_qualifier);
+	add_constraint_map(&dts_constraints.radix_scope);
+
+	of_node_put(np);
+	return bad_constraint ? -EINVAL : 0;
+}
+
 static int parse_events(struct device_node *pmu_np)
 {
 	struct device_node *events_np, *child;
@@ -553,6 +878,17 @@ static int pmu_dts_setup(struct device_node *np)
 	if (ret)
 		return ret;
 
+	ret = parse_constraints(np);
+	if (ret)
+		return ret;
+
+	if (dts_constraints.cache_pmc4.constraint_mask) {
+		dts_pmu.group_constraint_mask =
+			dts_constraints.cache_pmc4.constraint_mask;
+		dts_pmu.group_constraint_val =
+			dts_constraints.cache_pmc4.constraint_mask;
+	}
+
 	return parse_events(np);
 }
 
diff --git a/arch/powerpc/perf/dts_pmu.h b/arch/powerpc/perf/dts_pmu.h
index 2d9e72403fcb..ccc6fa6fc3ec 100644
--- a/arch/powerpc/perf/dts_pmu.h
+++ b/arch/powerpc/perf/dts_pmu.h
@@ -14,6 +14,15 @@
 #define MAX_MMCR		5
 #define MAX_DTS_EVENTS		64
 #define MAX_PMU_COUNTERS	6
+#define MAX_CONSTRAINT_MAPS	16
+#define MAX_RESTRICTED		8
+
+#define DTS_CNST_ALWAYS		0
+#define DTS_CNST_MARKED		1
+#define DTS_CNST_THRESHOLD	2
+#define DTS_CNST_L1		3
+#define DTS_CNST_BHRB		4
+#define DTS_CNST_RADIX		6
 
 struct dts_field_map {
 	u32 bits_start;
@@ -27,9 +36,74 @@ struct dts_field_map {
 	bool is_pmc;
 };
 
+struct dts_constraint_field {
+	u64 event_mask;
+	u32 event_shift;
+	u64 constraint_mask;
+	u32 constraint_shift;
+	u32 constraint_type;
+};
+
+struct dts_constraint_map {
+	struct dts_constraint_field field;
+};
+
+struct restricted_counter {
+	u32 pmc;
+	u64 event;
+};
+
+struct dts_threshold_constraints {
+	bool supported;
+	struct dts_constraint_field thresh_sel;
+	struct dts_constraint_field thresh_cmp;
+	struct dts_constraint_field thresh_ctl;
+};
+
+struct dts_nc_constraints {
+	u64 mask;
+	u32 shift;
+	u32 increment;
+};
+
+struct dts_privilege_constraints {
+	bool user;
+	bool kernel;
+	bool hv;
+};
+
+struct dts_pmu_constraints {
+	u32 max_counter;
+
+	struct restricted_counter restricted[MAX_RESTRICTED];
+	int num_restricted;
+
+	bool require_cache_selector_zero;
+	u32 cache_selector_mask;
+
+	bool require_pmc_for_ebb;
+	bool bhrb_requires_ebb;
+
+	struct dts_constraint_field sample;
+	struct dts_constraint_field ebb;
+	struct dts_constraint_field bhrb;
+	struct dts_constraint_field l1_qualifier;
+	struct dts_constraint_field radix_scope;
+	struct dts_constraint_field cache_group;
+	struct dts_constraint_field cache_pmc4;
+	struct dts_constraint_field l2l3_group;
+
+	struct dts_threshold_constraints threshold;
+	struct dts_nc_constraints nc;
+	struct dts_privilege_constraints privilege;
+};
+
 extern struct dts_field_map dts_field_maps[MAX_FIELDS];
 extern int dts_field_count;
 
+extern struct dts_constraint_map *constraint_maps;
+extern int constraint_map_count;
+
 extern struct dts_pmu_constraints dts_constraints;
 
 #endif /* _DTS_PMU_H */
diff --git a/arch/powerpc/perf/isa207-common.c b/arch/powerpc/perf/isa207-common.c
index 04a0792f2473..63a1b419a553 100644
--- a/arch/powerpc/perf/isa207-common.c
+++ b/arch/powerpc/perf/isa207-common.c
@@ -751,6 +751,181 @@ static u64 extract_bits(u64 val, int start, int end)
 	return (val >> start) & (width >= 64 ? ~0ULL : (1ULL << width) - 1);
 }
 
+static void apply_constraint(u64 event, struct dts_constraint_field *field,
+			     unsigned long *mask, unsigned long *value)
+{
+	u64 extracted;
+
+	extracted = (event >> field->event_shift) & field->event_mask;
+	*mask |= field->constraint_mask;
+	*value |= (extracted << field->constraint_shift);
+}
+
+static bool constraint_enabled(const struct dts_constraint_field *f, u64 event)
+{
+	unsigned int unit = (event >> EVENT_UNIT_SHIFT) & EVENT_UNIT_MASK;
+	unsigned int pmc = (event >> EVENT_PMC_SHIFT) & EVENT_PMC_MASK;
+
+	switch (f->constraint_type) {
+	case DTS_CNST_ALWAYS:
+		return true;
+	case DTS_CNST_MARKED:
+		return is_event_marked(event);
+	case DTS_CNST_THRESHOLD:
+		return event_is_threshold(event);
+	case DTS_CNST_L1:
+		/* Cache-unit events and PMC5/6 have no L1 qualifier */
+		if ((unit >= 6 && unit <= 9) || pmc >= 5)
+			return false;
+
+		return cpu_has_feature(CPU_FTR_ARCH_300) ||
+		       (event & EVENT_IS_L1);
+	case DTS_CNST_BHRB:
+		return event & EVENT_WANTS_BHRB;
+	case DTS_CNST_RADIX:
+		return cpu_has_feature(CPU_FTR_ARCH_31) && pmc < 5;
+	default:
+		pr_warn_once("dts_pmu: unknown ibm,constraint-type %u\n",
+			     f->constraint_type);
+		return false;
+	}
+}
+
+int isa207_get_constraint_dts(u64 event, unsigned long *maskp,
+			      unsigned long *valp, u64 event_config1)
+{
+	unsigned int pmc, unit, cache, ebb;
+	unsigned long mask = 0;
+	unsigned long value = 0;
+	u64 base_event;
+	int i, valid = 0;
+
+	if (!is_event_valid(event))
+		return -1;
+
+	pmc = (event >> EVENT_PMC_SHIFT) & EVENT_PMC_MASK;
+	unit = (event >> EVENT_UNIT_SHIFT) & EVENT_UNIT_MASK;
+	cache = (event >> EVENT_CACHE_SEL_SHIFT) & EVENT_CACHE_SEL_MASK;
+	ebb = (event >> EVENT_EBB_SHIFT) & EVENT_EBB_MASK;
+	base_event = event & ~EVENT_LINUX_MASK;
+
+	if (pmc > dts_constraints.max_counter)
+		return -1;
+
+	if (pmc >= 5) {
+		for (i = 0; i < dts_constraints.num_restricted; i++) {
+			if (dts_constraints.restricted[i].pmc == pmc &&
+			    dts_constraints.restricted[i].event == base_event) {
+				valid = 1;
+				break;
+			}
+		}
+
+		if (!valid)
+			return -1;
+	}
+
+	if (dts_constraints.require_pmc_for_ebb && !pmc && ebb)
+		return -1;
+
+	if ((event & EVENT_WANTS_BHRB) &&
+	    dts_constraints.bhrb_requires_ebb && !ebb)
+		return -1;
+
+	if (pmc) {
+		mask |= CNST_PMC_MASK(pmc);
+		value |= CNST_PMC_VAL(pmc);
+
+		/* PMC5/6 only take the EBB and BHRB constraints */
+		if (pmc >= 5)
+			goto ebb_bhrb;
+	}
+
+	if (pmc <= 4) {
+		mask |= dts_constraints.nc.mask;
+		value |= ((unsigned long)dts_constraints.nc.increment <<
+			  dts_constraints.nc.shift);
+	}
+
+	if (unit >= 6 && unit <= 9) {
+		if (cpu_has_feature(CPU_FTR_ARCH_31)) {
+			if (unit == 6)
+				apply_constraint(event,
+						 &dts_constraints.l2l3_group,
+						 &mask, &value);
+		} else {
+			/*
+			 * As in isa207_get_constraint(): the cache selector
+			 * is only rejected for cache-unit events on CPUs
+			 * before ISA 3.0. Elsewhere those bits are the L1
+			 * qualifier.
+			 */
+			if (!cpu_has_feature(CPU_FTR_ARCH_300) &&
+			    dts_constraints.require_cache_selector_zero &&
+			    (cache & dts_constraints.cache_selector_mask))
+				return -1;
+
+			apply_constraint(event, &dts_constraints.cache_group,
+					 &mask, &value);
+
+			/*
+			 * As in isa207_get_constraint(): every cache-unit
+			 * event takes the PMC4 mask bit, only PMC4 events
+			 * set the value bit.
+			 */
+			mask |= dts_constraints.cache_pmc4.constraint_mask;
+			if (pmc == 4)
+				value |= dts_constraints.cache_pmc4.constraint_mask;
+		}
+	}
+
+	if (event_is_threshold(event)) {
+		struct dts_constraint_field *cmp =
+			&dts_constraints.threshold.thresh_cmp;
+
+		if (!dts_constraints.threshold.supported)
+			return -1;
+
+		if (cpu_has_feature(CPU_FTR_ARCH_31)) {
+			/* ISA 3.1 takes the compare value from config1 */
+			u64 cmp_cfg = (event_config1 >> p10_EVENT_THR_CMP_SHIFT) &
+				      p10_EVENT_THR_CMP_MASK;
+
+			if (!is_thresh_cmp_valid(cmp_cfg))
+				return -1;
+
+			mask |= cmp->constraint_mask;
+			value |= ((u64)p10_thresh_cmp_val(cmp_cfg) <<
+				  cmp->constraint_shift) & cmp->constraint_mask;
+		} else {
+			if (!is_thresh_cmp_valid(event))
+				return -1;
+
+			apply_constraint(event, cmp, &mask, &value);
+		}
+	}
+
+	for (i = 0; i < constraint_map_count; i++) {
+		if (!constraint_enabled(&constraint_maps[i].field, event))
+			continue;
+
+		apply_constraint(event, &constraint_maps[i].field,
+				 &mask, &value);
+	}
+
+ebb_bhrb:
+	if (constraint_enabled(&dts_constraints.ebb, event))
+		apply_constraint(event, &dts_constraints.ebb, &mask, &value);
+
+	if (constraint_enabled(&dts_constraints.bhrb, event))
+		apply_constraint(event, &dts_constraints.bhrb, &mask, &value);
+
+	*maskp = mask;
+	*valp = value;
+
+	return 0;
+}
+
 int isa207_compute_mmcr_dts(u64 event[], int n_ev, unsigned int hwc[],
 			    struct mmcr_regs *mmcr, struct perf_event *pevents[],
 			    u32 flags)
@@ -835,6 +1010,27 @@ int isa207_compute_mmcr_dts(u64 event[], int n_ev, unsigned int hwc[],
 		    ((pevents && pevents[ev] && has_branch_stack(pevents[ev])) ||
 		     (event[ev] & EVENT_WANTS_BHRB)))
 			mmcr_val[4] &= ~MMCRA_BHRB_DISABLE;
+
+		if (pmc <= 6 && pevents && pevents[ev]) {
+			const struct dts_privilege_constraints *priv =
+				&dts_constraints.privilege;
+
+			if (priv->user && pevents[ev]->attr.exclude_user)
+				mmcr_val[2] |= MMCR2_FCP(pmc);
+
+			if (priv->hv && pevents[ev]->attr.exclude_hv)
+				mmcr_val[2] |= MMCR2_FCH(pmc);
+
+			if (priv->kernel && pevents[ev]->attr.exclude_kernel) {
+				if (cpu_has_feature(CPU_FTR_HVMODE))
+					mmcr_val[2] |= MMCR2_FCH(pmc);
+				else
+					mmcr_val[2] |= MMCR2_FCS(pmc);
+			}
+
+			if (pevents[ev]->attr.exclude_idle)
+				mmcr_val[2] |= MMCR2_FCWAIT(pmc);
+		}
 	}
 
 	mmcr->mmcr0 = 0;
diff --git a/arch/powerpc/perf/isa207-common.h b/arch/powerpc/perf/isa207-common.h
index 2f84ae99e2d1..b9d31ae2461c 100644
--- a/arch/powerpc/perf/isa207-common.h
+++ b/arch/powerpc/perf/isa207-common.h
@@ -278,6 +278,8 @@
 #define REM				P(REMOTE, REMOTE)
 
 int isa207_get_constraint(u64 event, unsigned long *maskp, unsigned long *valp, u64 event_config1);
+int isa207_get_constraint_dts(u64 event, unsigned long *maskp,
+				unsigned long *valp, u64 event_config1);
 int isa207_compute_mmcr(u64 event[], int n_ev,
 				unsigned int hwc[], struct mmcr_regs *mmcr,
 				struct perf_event *pevents[], u32 flags);
-- 
2.47.3


