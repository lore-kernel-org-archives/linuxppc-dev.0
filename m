Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1D6C606A6A0
	for <linuxppc-dev@archiver.kernel.org>; Wed, 30 Dec 2026 09:15:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=AnEYkNwy
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzktb3kMlz303B;
	Wed, 30 Dec 2026 20:15:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798622103;
	cv=none; b=b+E832r7J6UaDNIJZL3Mui1U7NyNdJA61emz4EWRe93wxRjf5oDBeDlIqGfpXLKeekTOF5Z3XudUNc7sX5WiqIzIqY/eYIms+i02g0GFdrcr7vJVuYrWMqeu1ER7Oo7JJtgTuJScwfbT+/B1+PC6TL0WtPp78CC3cHcv87SjC07wT4ydyejM6YQd9RPVhTyIZvJ+IwKxIaZY0p6obMSI0apSXRqdhCrND5pcDuUF/rCMizFETFwhC4/vfRngn0CXphruVGV7NpkGdaESh0BI71fFnqnoL280mrGHEQvUuPSVWwjdxrweIhJUEetxo4Z4+nvOFf+/RMUtUkL2wXBFPw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798622103; c=relaxed/relaxed;
	bh=ToJmp7ojumkm+vGj3IaoTi/qsPb89/GMcyZfYI5d8+o=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=hiaN530+9tfuWF1VRSwkNpEcOXMwi3OcreLlAPTXsaVkXb4GoKKZJb8ne1ovH1GnA3DpbWTsdTXANM00r7LLbO+om4GtarDLyCVsW9roBginnQKEov5l4VU8vS9qhrZhKIMSeB9Z+ISeQDKijF5hpHgM/4mSJ+3ou8AcgOaXbzJb38sjS6qqqL1na7lmwCw36TciTVCqc5i6g2FGHMR2ATlSmFoE4gb8EuAYQ75xXnK/VJun9yQZGsVIW3vgxA+ZFUxsJWyGvCQsErskdo+5keltx45zGfmMEWRpk1vr8tBQ3hWpRz8UlIf453Dz1Ox3IIXudGBOQbcfCaxJRCbyKg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=AnEYkNwy; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=shivani@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=AnEYkNwy;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=shivani@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzktY4B7Wz2yST
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 30 Dec 2026 20:15:01 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU70j4m1741996;
	Wed, 30 Dec 2026 09:14:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=ToJmp7ojumkm+vGj3
	IaoTi/qsPb89/GMcyZfYI5d8+o=; b=AnEYkNwyxh++eWdkF3ynkRUDHnlRavItY
	NL447licVXurcfr99gggzm0XxmEbazRWZYWG5QLli1tqaJVV9eduKkeygf3ppCK3
	lsJXG6zkoz61wcUTLC1IC5JfQ0uS+ralz45oM+bbD2u0ZzdxjeUr2L6HVObrBipc
	gZN+yNMqu/xV6DeSKCDKTFvrBMX/097YZsNEgH25FtENWZPIwWq17HDLpuxkBqjL
	qB59SoJmmmzvayma3MF0wcjajkge+j2hnwGYgc2ap9l62VOJVqmDPfwgzcCRi3cK
	aEQMO//XQ7kdwxti7/oZiowVIB9zNputD9AK/uwXuNzIUTS2avgNA==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt5a4dbpm-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 09:14:52 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6YPCF3937089;
	Wed, 30 Dec 2026 09:14:51 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jvfv0jhrc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 09:14:51 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BU9EoMU27329114
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 30 Dec 2026 09:14:50 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6887258063;
	Wed, 30 Dec 2026 09:14:50 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 44DED5804B;
	Wed, 30 Dec 2026 09:14:44 +0000 (GMT)
Received: from li-1f41034c-3387-11b2-a85c-e9b9dc24f310.ibm.com.com (unknown [9.124.216.230])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 30 Dec 2026 09:14:43 +0000 (GMT)
From: Shivani Nittor <shivani@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: devicetree@vger.kernel.org, mpe@ellerman.id.au, npiggin@gmail.com,
        maddy@linux.ibm.com, chleroy@kernel.org, ritesh.list@gmail.com,
        sshegde@linux.ibm.com, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, linux-kernel@vger.kernel.org,
        atrajeev@linux.ibm.com
Subject: [RFC PATCH v2 4/5] powerpc/perf: Add DTS-based MMCR computation
Date: Wed, 30 Dec 2026 14:44:12 +0530
Message-ID: <20261230091413.516195-5-shivani@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzMyBTYWx0ZWRfX5+Th+h9fTm/J
 fTDBJoHmddFlF+VdPDb9kBTtKM45kHhlvYcMu6wluIm6wcvSRG+uTbsCMzPVTnWWws8UoTygQ8X
 MduTAfTo7oi4JpGIxuw23dfDVCKzTHi/KiTlHYTSurzGCYRee9u3nNXwK4umuRGXG3t/AH3SC7Q
 v5l8DdWhkYEwYGK/ItsRHKoADwefOxWVleqJ4bkC31knSqhPmFxL7qiOdmOuXn3eo19+zRlrZK2
 598L1wAaq7qYKXg/i+3Kd/4k/FG3dDxWJbLJMKNUL/jdZzY9Kw3+Q93h873XEb4XqwT1xJTFijK
 jKNnjVZ2SxHuh+Tlcl6R7K+AKhOpMvcf4ycluPhIk3OKPYM/H+ixTdJEZaCni5xkVVOfSkZXE9V
 ShD7V8ACrRfy5io2GJ4Xh+kFrhr0qv1BnkgoHN4lgMUw8/Zl7Kh04huOXN8yX5k5SMZj1NRSV8V
 Vf79speXJzkRbpWpBTA==
X-Proofpoint-GUID: VcYmmXjZvMUPtPkQiDydrftQScixmXwF
X-Authority-Analysis: v=2.4 cv=epNKXYpX c=1 sm=1 tr=0 ts=6b34cb8d cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=7W9pcT6h_Ln0WjzzY1QA:9
X-Proofpoint-ORIG-GUID: -xngsYuJesZ_s5zD1I4i1ffROjraibVn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzMyBTYWx0ZWRfX1LHta0ca9g0l
 r5kbMr8GmJuPkR+QZLLaTkfDyFAPA6VOriNoxZeFOfeQvEWj+/uSeVajOtXrRB+ogXu1WbKi9ti
 C249yTxZSGHXykUu6d4Cq6SCVFsDQkk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 bulkscore=0
 impostorscore=0 clxscore=1011 adultscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300033
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for computing MMCR register values dynamically from
event descriptions and field mappings provided in the device tree.

Parse the event-code-format node to build mappings between event code
fields and MMCR programming fields. Each field mapping describes
the source bit range in the event code, the target MMCR register,
and the position at which the extracted value should be programmed.

Add isa207_compute_mmcr_dts() to isa207-common.c to generate MMCR
register values from event codes using the parsed field mappings.

The implementation provides the following functionality:

Event Code Format Parsing:
- Parses event code fields, target MMCR registers and programming
  field positions.
- Supports per-PMC and fixed field positioning.
- Identifies PMC fields separately from other event code fields.

Dynamic MMCR Computation:
- Extracts PMC assignments and field values from event codes.
- Assigns free programmable counters to events without an
  explicitly specified PMC.
- Computes MMCR register values using the parsed field mappings.
- Handles per-PMC field shifts when programming MMCR registers.
- Extracts threshold comparison values from config1 for ISA 3.1
  PMUs.
- Configures PMC enable and freeze control bits in MMCR0.
- Disables BHRB by default on ISA 3.1 systems.

DTS PMU Integration:
- Adds dts_compute_mmcr() as the compute_mmcr callback for
  the DTS-based PMU.
- Enables ISA207 helper callbacks for memory data source,
  memory weight and PMC disabling.
- Configures the DTS PMU with the required Power10 PMU flags
  and extended register capabilities.
- Exposes the thresh_cmp format attribute through the PMU sysfs
  interface.

This allows MMCR programming information to be described in
the device tree and used to compute register values dynamically,
reducing dependence on hardcoded event programming definitions.

Signed-off-by: Shivani Nittor <shivani@linux.ibm.com>
---
 arch/powerpc/perf/dts_pmu.c       | 153 +++++++++++++++++++++++++++++-
 arch/powerpc/perf/dts_pmu.h       |  18 ++++
 arch/powerpc/perf/isa207-common.c | 127 +++++++++++++++++++++++++
 arch/powerpc/perf/isa207-common.h |   2 +
 4 files changed, 299 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/perf/dts_pmu.c b/arch/powerpc/perf/dts_pmu.c
index 7595baffbcae..4389325ad057 100644
--- a/arch/powerpc/perf/dts_pmu.c
+++ b/arch/powerpc/perf/dts_pmu.c
@@ -28,6 +28,9 @@ extern u64 PERF_REG_EXTENDED_MASK;
 static u32 pmu_dts_nr_pmc;
 static char pmu_dts_name[32] = "cpu_dts";
 
+struct dts_field_map dts_field_maps[MAX_FIELDS];
+int dts_field_count;
+
 static u32 mmcr_regs_sprs[MAX_MMCR];
 static int mmcr_count;
 
@@ -161,6 +164,19 @@ static const struct attribute_group *pmu_dts_attr_groups[] = {
 	NULL,
 };
 
+static int dts_compute_mmcr(u64 event[], int n_ev, unsigned int hwc[],
+			    struct mmcr_regs *mmcr,
+			    struct perf_event *pevents[], u32 flags)
+{
+	int ret;
+
+	ret = isa207_compute_mmcr_dts(event, n_ev, hwc, mmcr, pevents, flags);
+	if (!ret)
+		mmcr->mmcr0 |= MMCR0_C56RUN;
+
+	return ret;
+}
+
 static struct power_pmu dts_pmu = {
 	.name                   = pmu_dts_name,
 	.n_counter              = MAX_PMU_COUNTERS,
@@ -168,7 +184,7 @@ static struct power_pmu dts_pmu = {
 	.test_adder             = ISA207_TEST_ADDER,
 	.group_constraint_mask  = CNST_CACHE_PMC4_MASK,
 	.group_constraint_val   = CNST_CACHE_PMC4_VAL,
-	.compute_mmcr           = isa207_compute_mmcr,
+	.compute_mmcr           = dts_compute_mmcr,
 	.get_constraint         = isa207_get_constraint,
 	.get_mem_data_src       = isa207_get_mem_data_src,
 	.get_mem_weight         = isa207_get_mem_weight,
@@ -280,6 +296,137 @@ static int parse_ctrl_regs(struct device_node *pmu_np)
 	return 0;
 }
 
+static int parse_event_code_format(struct device_node *pmu_np)
+{
+	struct device_node *fmt_np, *field_np;
+	bool seen_pmc = false;
+	int nr_prog = 0;
+
+	fmt_np = of_get_child_by_name(pmu_np, "event-code-format");
+	if (!fmt_np) {
+		pr_err("no event-code-format node\n");
+		return -EINVAL;
+	}
+
+	dts_field_count = 0;
+	for_each_child_of_node(fmt_np, field_np) {
+		struct dts_field_map *f;
+		bool has_base, has_pgm;
+		u32 bits[2], pgm[2];
+		int width;
+
+		if (dts_field_count >= MAX_FIELDS) {
+			pr_warn("too many event-code-format fields, ignoring the rest\n");
+			of_node_put(field_np);
+			break;
+		}
+
+		f = &dts_field_maps[dts_field_count];
+		memset(f, 0, sizeof(*f));
+		strscpy(f->name, field_np->name, sizeof(f->name));
+		f->is_pmc = !strcmp(field_np->name, "PMCx");
+
+		if (of_property_read_u32_array(field_np, "bits", bits, 2) ||
+		    of_property_read_u32(field_np, "ibm,mmcr", &f->mmcr)) {
+			pr_warn("%s: missing bits/ibm,mmcr, skipped\n", f->name);
+			continue;
+		}
+
+		if (bits[0] > bits[1] || bits[1] > 63 || f->mmcr >= MAX_MMCR) {
+			pr_warn("%s: invalid bits/ibm,mmcr, skipped\n", f->name);
+			continue;
+		}
+
+		f->bits_start = bits[0];
+		f->bits_end = bits[1];
+		width = bits[1] - bits[0] + 1;
+
+		/*
+		 * The PMC number is taken from the built-in EVENT_PMC_SHIFT/
+		 * EVENT_PMC_MASK layout, so the PMCx field is only checked
+		 * against it.
+		 */
+		if (f->is_pmc) {
+			if (f->bits_start != EVENT_PMC_SHIFT ||
+			    width != hweight64((u64)EVENT_PMC_MASK))
+				pr_warn("PMCx bits differ from the built-in layout, which is used\n");
+			seen_pmc = true;
+			dts_field_count++;
+			continue;
+		}
+
+		/* MMCR0 is built from the counters in use, never from a field */
+		if (!f->mmcr) {
+			pr_warn("%s: fields cannot target MMCR0, skipped\n",
+				f->name);
+			continue;
+		}
+
+		if (!mmcr_regs_sprs[f->mmcr])
+			pr_warn("%s: MMCR%u is not described in ctrl-regs\n",
+				f->name, f->mmcr);
+
+		has_base = !of_property_read_u32(field_np, "ibm,target-field-base",
+						 &f->target_field_base);
+		has_pgm = !of_property_read_u32_array(field_np, "ibm,target-fields",
+						      pgm, 2);
+
+		if (f->mmcr != 4 && has_base) {
+			s64 lo, hi;
+
+			/* per-PMC field: shift = base - pmc * shift */
+			if (of_property_read_u32(field_np, "ibm,target-field-shift",
+						 &f->target_field_shift)) {
+				pr_warn("%s: missing ibm,target-field-shift, skipped\n",
+					f->name);
+				continue;
+			}
+
+			/* Only PMC1 to PMC4 are programmed through the event code */
+			hi = (s64)f->target_field_base - f->target_field_shift;
+			lo = (s64)f->target_field_base -
+			     4 * (s64)f->target_field_shift;
+			if (lo < 0 || hi + width > 64) {
+				pr_warn("%s: target position out of range, skipped\n",
+					f->name);
+				continue;
+			}
+
+			f->use_target_field_shift = true;
+		} else if (has_pgm) {
+			if (has_base)
+				pr_warn("%s: ibm,target-field-base ignored for MMCR%u\n",
+					f->name, f->mmcr);
+
+			if (pgm[0] > 63 || pgm[0] + width > 64) {
+				pr_warn("%s: target position out of range, skipped\n",
+					f->name);
+				continue;
+			}
+
+			f->pgm_start = pgm[0];
+		} else if (has_base) {
+			pr_warn("%s: no target position, skipped\n", f->name);
+			continue;
+		}
+
+		nr_prog++;
+		dts_field_count++;
+	}
+
+	of_node_put(fmt_np);
+
+	if (!nr_prog) {
+		pr_err("no valid event-code-format fields\n");
+		return -EINVAL;
+	}
+
+	if (!seen_pmc)
+		pr_warn("no PMCx field, using the built-in PMC layout\n");
+
+	return 0;
+}
+
 static int parse_events(struct device_node *pmu_np)
 {
 	struct device_node *events_np, *child;
@@ -402,6 +549,10 @@ static int pmu_dts_setup(struct device_node *np)
 	if (ret)
 		return ret;
 
+	ret = parse_event_code_format(np);
+	if (ret)
+		return ret;
+
 	return parse_events(np);
 }
 
diff --git a/arch/powerpc/perf/dts_pmu.h b/arch/powerpc/perf/dts_pmu.h
index bb01e8187d91..2d9e72403fcb 100644
--- a/arch/powerpc/perf/dts_pmu.h
+++ b/arch/powerpc/perf/dts_pmu.h
@@ -10,8 +10,26 @@
 
 #include <linux/types.h>
 
+#define MAX_FIELDS		17
 #define MAX_MMCR		5
 #define MAX_DTS_EVENTS		64
 #define MAX_PMU_COUNTERS	6
 
+struct dts_field_map {
+	u32 bits_start;
+	u32 bits_end;
+	u32 target_field_base;
+	u32 target_field_shift;
+	u32 pgm_start;
+	u32 mmcr;
+	bool use_target_field_shift;
+	char name[32];
+	bool is_pmc;
+};
+
+extern struct dts_field_map dts_field_maps[MAX_FIELDS];
+extern int dts_field_count;
+
+extern struct dts_pmu_constraints dts_constraints;
+
 #endif /* _DTS_PMU_H */
diff --git a/arch/powerpc/perf/isa207-common.c b/arch/powerpc/perf/isa207-common.c
index 2b3547fdba4a..04a0792f2473 100644
--- a/arch/powerpc/perf/isa207-common.c
+++ b/arch/powerpc/perf/isa207-common.c
@@ -7,6 +7,7 @@
  * Copyright 2016 Madhavan Srinivasan, IBM Corporation.
  */
 #include "isa207-common.h"
+#include "dts_pmu.h"
 
 PMU_FORMAT_ATTR(event,		"config:0-49");
 PMU_FORMAT_ATTR(pmcxsel,	"config:0-7");
@@ -742,6 +743,132 @@ int isa207_compute_mmcr(u64 event[], int n_ev,
 	return 0;
 }
 
+static u64 extract_bits(u64 val, int start, int end)
+{
+	int width = end - start + 1;
+
+	/* a shift by 64 is undefined, so handle the full-width case */
+	return (val >> start) & (width >= 64 ? ~0ULL : (1ULL << width) - 1);
+}
+
+int isa207_compute_mmcr_dts(u64 event[], int n_ev, unsigned int hwc[],
+			    struct mmcr_regs *mmcr, struct perf_event *pevents[],
+			    u32 flags)
+{
+	u64 mmcr_val[MAX_MMCR] = {0};
+	u32 pmc;
+	int i, ev;
+	u32 pmc_inuse = 0;
+	u32 pmc_arr[MAX_HWEVENTS] = {0};
+
+	/* Disable BHRB unless explicitly requested (MMCRA BHRBRD bit) */
+	if (cpu_has_feature(CPU_FTR_ARCH_31))
+		mmcr_val[4] |= MMCRA_BHRB_DISABLE;
+
+	/* PMCs requested explicitly by the events */
+	for (ev = 0; ev < n_ev; ev++) {
+		pmc = (event[ev] >> EVENT_PMC_SHIFT) & EVENT_PMC_MASK;
+		pmc_arr[ev] = pmc;
+		if (pmc)
+			pmc_inuse |= 1 << pmc;
+	}
+
+	/* Give each PMC-less event a free PMC1..4 */
+	for (ev = 0; ev < n_ev; ev++) {
+		if (pmc_arr[ev])
+			continue;
+
+		for (pmc = 1; pmc <= 4; ++pmc) {
+			if (!(pmc_inuse & (1 << pmc)))
+				break;
+		}
+
+		if (pmc > 4)
+			return -1;
+
+		pmc_inuse |= 1 << pmc;
+		pmc_arr[ev] = pmc;
+	}
+
+	for (ev = 0; ev < n_ev; ev++) {
+		pmc = pmc_arr[ev];
+		hwc[ev] = pmc - 1;
+
+		for (i = 0; i < dts_field_count; i++) {
+			struct dts_field_map *f = &dts_field_maps[i];
+			u64 val;
+			s64 shift;
+
+			val = extract_bits(event[ev], f->bits_start,
+					   f->bits_end);
+			if (f->is_pmc)
+				continue;
+
+			if (pmc == 5 || pmc == 6)
+				continue;
+
+			if (f->use_target_field_shift)
+				shift = (s64)f->target_field_base -
+					(s64)pmc * f->target_field_shift;
+			else
+				shift = f->pgm_start;
+
+			/* positions are validated at parse time; stay safe */
+			if (shift < 0 || shift > 63)
+				continue;
+
+			mmcr_val[f->mmcr] |= (val << shift);
+		}
+
+		/* ISA 3.1 takes the threshold compare value from config1 */
+		if (cpu_has_feature(CPU_FTR_ARCH_31) &&
+		    (flags & PPMU_HAS_ATTR_CONFIG1) &&
+		    pmc <= 4 && pevents && pevents[ev]) {
+			u64 cmp = (pevents[ev]->attr.config1 >>
+				   p10_EVENT_THR_CMP_SHIFT) &
+				  p10_EVENT_THR_CMP_MASK;
+
+			mmcr_val[4] |= thresh_cmp_val(cmp);
+		}
+
+		if (cpu_has_feature(CPU_FTR_ARCH_31) &&
+		    ((pevents && pevents[ev] && has_branch_stack(pevents[ev])) ||
+		     (event[ev] & EVENT_WANTS_BHRB)))
+			mmcr_val[4] &= ~MMCRA_BHRB_DISABLE;
+	}
+
+	mmcr->mmcr0 = 0;
+
+	/* pmc_inuse is 1-based */
+	if (pmc_inuse & 2)
+		mmcr->mmcr0 = MMCR0_PMC1CE;
+
+	if (pmc_inuse & 0x7c)
+		mmcr->mmcr0 |= MMCR0_PMCjCE;
+
+	/* If we're not using PMC 5 or 6, freeze them */
+	if (!(pmc_inuse & 0x60))
+		mmcr->mmcr0 |= MMCR0_FC56;
+
+	/*
+	 * Set MMCR0 PMCCEXT on p10, which restricts access to the
+	 * group B registers when MMCR0 PMCC=0b00.
+	 */
+	if (cpu_has_feature(CPU_FTR_ARCH_31))
+		mmcr->mmcr0 |= MMCR0_PMCCEXT;
+
+	/*
+	 * Many places in core-book3s use cpuhw->mmcr for enabling events.
+	 * Till we move away completely to DTS, maintain values in cpu->mmcr.
+	 */
+	mmcr->mmcr1 = mmcr_val[1];
+	mmcr->mmcra = mmcr_val[4];
+	mmcr->mmcr2 = mmcr_val[2];
+	mmcr->mmcr3 = mmcr_val[3];
+
+	return 0;
+}
+
 void isa207_disable_pmc(unsigned int pmc, struct mmcr_regs *mmcr)
 {
 	if (pmc <= 3)
diff --git a/arch/powerpc/perf/isa207-common.h b/arch/powerpc/perf/isa207-common.h
index f594fa6580d1..2f84ae99e2d1 100644
--- a/arch/powerpc/perf/isa207-common.h
+++ b/arch/powerpc/perf/isa207-common.h
@@ -281,6 +281,8 @@ int isa207_get_constraint(u64 event, unsigned long *maskp, unsigned long *valp,
 int isa207_compute_mmcr(u64 event[], int n_ev,
 				unsigned int hwc[], struct mmcr_regs *mmcr,
 				struct perf_event *pevents[], u32 flags);
+int isa207_compute_mmcr_dts(u64 event[], int n_ev, unsigned int hwc[], struct mmcr_regs *mmcr,
+				struct perf_event *pevents[], u32 flags);
 void isa207_disable_pmc(unsigned int pmc, struct mmcr_regs *mmcr);
 int isa207_get_alternatives(u64 event, u64 alt[], int size, unsigned int flags,
 					const unsigned int ev_alt[][MAX_ALT]);
-- 
2.47.3


