Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77403606A697
	for <linuxppc-dev@archiver.kernel.org>; Wed, 30 Dec 2026 09:14:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=b4k7ECte
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzktG3RZ4z30VF;
	Wed, 30 Dec 2026 20:14:46 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798622086;
	cv=none; b=JLDouKtidU7BTw6Kq15xwyeXxdulN1ivCLTW4aa1Ja4sA22EwEIm0Frc3pb7GBIVVsL69mqXUlIjecUcshLdPXAJUva3GRMOBBGXKDPqO9naZvbwiz1S0rjd4njnpDryiUF6HI/AmVMIGWhLucB+URfYRs7QB3gxLluT08cKI8LBT5LiLXvnf3hNLvQ9GTf2IskRgyvrimkjR9hdSQs9EW5EnlXJeagIhTAv/YNG1phBkNzYcAIjbfEU76lKT0rm7bDU5Kz4LmLEVXbNYNoRsImqFruW33T0etiGD4bsplDbfvTh97r1/ZXeWk4s50btqUjrJD4VQIWlXtDGJl3Kwg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798622086; c=relaxed/relaxed;
	bh=eJz6scQePRg64/WmVZR7/6GAYO4U57mskM5NKVQUJKc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=kWF/gnG2iA6UWKtnqEbA4wMAnSWQ38YDYhjANd7TxfyIWjIGWY3tPQhzFf5JCrxlB0bpDJ86f+TsOx4RcwWcoiKNyemYYSPjMt1bagnynCEGsuzEQ+F5yRffe7Acj7X4Ch9G13TSFqDhzsGOSweW3CFjCvj7ENGVPREU+X+NDpTpnjd2/2mverWQBK/HFTMihzHVjZfauBE1atNaRPdXnlQC4aqz0k2Uhid/Yb1pZfzvfw/8/WJZnSU36PSMujBoN+k0RDXtu3hSKFkCQPbQqsEjLQk8SXMmx6a9u3V/mnbjJP3j0Bwv9OopND/X2IwwD4TzejwrgWMk9UVEuPwlaA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=b4k7ECte; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=shivani@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=b4k7ECte;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=shivani@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzktD1jkTz2ySH
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 30 Dec 2026 20:14:43 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU70Juu467841;
	Wed, 30 Dec 2026 09:14:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=eJz6scQePRg64/WmV
	ZR7/6GAYO4U57mskM5NKVQUJKc=; b=b4k7ECteBAwUsfmnnj//z/HJMBdNOMgMe
	FkKOv3WHN1H7MQ7XF+mgmS+4CYh1O7/7a30B94H5QjZvbaWjAqRF/Q6qkFUFIV8O
	RgrRfxK/IFgndF4eztE+WKCPuksBt3aPLUt2j+XvlKue1LqqKYzQb5PfYRbg4VUC
	Bbfsz4fBDJ+Gd9hR4AQY3XKaZAHU7Ca6X2RdNwvsaZaR/tBM02/UdC4fW3CRNnYx
	4rTPHETkX6lULgva9SVoRlxTF21JJ3bmOjn4pQx5Yj/o5+A10K7mXNsXOCPjGfPu
	HeDFs5RAfqpEdRe0HW09GsDiHsQrIZ93pLoDlk4Unp1nt9TSDPF/g==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt40e56xg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 09:14:31 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6YL1I1414400;
	Wed, 30 Dec 2026 09:14:31 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jvg5cjf3q-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 09:14:31 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BU9EUPW66453924
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 30 Dec 2026 09:14:30 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0055658055;
	Wed, 30 Dec 2026 09:14:30 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 78C865804B;
	Wed, 30 Dec 2026 09:14:23 +0000 (GMT)
Received: from li-1f41034c-3387-11b2-a85c-e9b9dc24f310.ibm.com.com (unknown [9.124.216.230])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 30 Dec 2026 09:14:23 +0000 (GMT)
From: Shivani Nittor <shivani@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: devicetree@vger.kernel.org, mpe@ellerman.id.au, npiggin@gmail.com,
        maddy@linux.ibm.com, chleroy@kernel.org, ritesh.list@gmail.com,
        sshegde@linux.ibm.com, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, linux-kernel@vger.kernel.org,
        atrajeev@linux.ibm.com
Subject: [RFC PATCH v2 1/5] dt-bindings: perf: Describe IBM Power PMU
Date: Wed, 30 Dec 2026 14:44:09 +0530
Message-ID: <20261230091413.516195-2-shivani@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzMyBTYWx0ZWRfXyg2pFJ/lHMjJ
 RhOCywMVOVv1rXCHUB1BQO4D9h0kzWj+V5313zdaOGHG3NdOVyO/BMoQo12wkhUqFNB3HQgGrYK
 t0ivzN9uQq08pPCTKnKrqyuo9+pyE10=
X-Proofpoint-ORIG-GUID: 0YAJofV0BOBnf_TUEvxa9m2VTaOUnXTe
X-Proofpoint-GUID: mcxqIjKWmgLCa5nMTb76XxDctnuDd8qz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzMyBTYWx0ZWRfXyXHm4+j11+47
 ft0GSFw3uXRx2o9f/LuHaEIXuveNJBCkKLb7dIFOGed/q7GRo7qYoheWuv2S3HTOW8J2fZ0WcZJ
 g4SDBLbDmUYzmkF+0x5+yNxCJ2PGgsq+Y24cQOOGQsZfr07yTBymQcfR53K917C4Y3eYjypn6t2
 QCU6KeRYU+Uw/ObRAnaRp1VcNcxXKopTCc1SLpQsvwKpjj7PfXgqER7qytNN1+p/QuFcTwxlbgE
 bPjiZ0+wTe/vBm2zfIjJoMuho2Y7Qe2X9a5GZY78bGhetNwWkRJTF8PDwkk7krSpiRVHXJwKL7Q
 b4xvkQhZdsK7y0vttCkpu1j2jrL18tkpjAVw/zgsJBxBktijmBumoU7oEoCA5w8wm1UyUKJXhv+
 zjs5MZAaNQiAZMYDy+SfnBg9ii+fPQ1hbifYLJVMuql9lAPep96P8POYauDXegZxL5m2BKcTgHE
 596XxSRl4rm0SGn17kA==
X-Authority-Analysis: v=2.4 cv=bufZl0ai c=1 sm=1 tr=0 ts=6b34cb78 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=gEfo2CItAAAA:8 a=VnNF1IyMAAAA:8
 a=Ihx9RmX77oIcgwCz-WoA:9 a=tmPd1IrJO8E16Nnk:21 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1011 suspectscore=0 lowpriorityscore=0 adultscore=0
 bulkscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300033
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a Device Tree binding to describe the Performance Monitoring
Unit (PMU) of IBM Power processors.

The binding defines the PMU properties required by the DTS-based
PowerPC perf driver to discover PMU capabilities, event encodings,
control register mappings and event scheduling constraints from
the device tree.

The binding describes the following:

- PMU identification properties, including compatible, pmu-name,
  pmu-version and ibm,nr-pmc.

- Programmable counter configuration, including counter count,
  width and base address.

- Control register definitions and their corresponding SPR
  numbers.

- Event code format fields and their mappings to MMCR registers,
  including per-counter field placement.

- PMU event descriptions with support for 32-bit and 64-bit
  event codes.

- Event scheduling constraints covering counter restrictions,
  sampling, threshold, cache, privilege and other PMU-specific
  capabilities.

This binding provides a standardized representation of Power
PMU hardware characteristics and enables the driver to obtain
PMU descriptions from the device tree rather than relying
entirely on hard-coded architecture-specific tables.

Signed-off-by: Shivani Nittor <shivani@linux.ibm.com>
---
 .../bindings/perf/ibm,power-pmu.yaml          | 670 ++++++++++++++++++
 1 file changed, 670 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/perf/ibm,power-pmu.yaml

diff --git a/Documentation/devicetree/bindings/perf/ibm,power-pmu.yaml b/Documentation/devicetree/bindings/perf/ibm,power-pmu.yaml
new file mode 100644
index 000000000000..7159c1dc405f
--- /dev/null
+++ b/Documentation/devicetree/bindings/perf/ibm,power-pmu.yaml
@@ -0,0 +1,670 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/perf/ibm,power-pmu.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: IBM Power CPU Performance Monitoring Unit
+
+maintainers:
+  - Madhavan Srinivasan <maddy@linux.ibm.com>
+
+description: |
+  Describes the CPU Performance Monitoring Unit (PMU) of an IBM Power
+  processor as data, so that the powerpc perf driver (pmu_dts) can build its
+  event list, event-encoding rules and scheduling constraints from the device
+  tree instead of from hard-coded tables.
+
+  The PMU node is the "pmu" child of a "pmus" container, so its path is
+  /pmus/pmu. The driver looks it up by this exact path, which is why the node
+  has no unit address and no "reg" property. The container is a pure grouping
+  node and is not covered by this schema.
+
+  Terminology used below:
+    - "event code" is the raw 64-bit value a user passes as config to perf.
+    - "control register" is one of the MMCR registers programmed from the
+      event code. The index of a control register (the "reg" of its
+      ctrl-reg@N node) is the index used by the driver for its per-register
+      values: 0 = MMCR0, 1 = MMCR1, 2 = MMCR2, 3 = MMCR3, 4 = MMCRA.
+    - "constraint" is a (mask, value) pair that the perf core uses to decide
+      whether a group of events can be scheduled on the counters together.
+
+  event-code-format describes how fields of the event code are copied into
+  control registers. A field is placed in one of two ways:
+    - at a fixed position, with ibm,target-fields = <first last>, or
+    - at a per-counter position, with ibm,target-field-base and
+      ibm,target-field-shift. The destination bit offset for counter N (1-based)
+      is ibm,target-field-base - N * ibm,target-field-shift.
+  Fields are programmed for counters 1 to 4 only. Counters 5 and 6 are
+  restricted to a single event each in constraints/pmc-constraints and are
+  not programmed through event-code-format.
+
+  Some properties specific to this binding carry the "ibm," vendor prefix.
+  Property names use hyphens.
+
+properties:
+  $nodename:
+    const: pmu
+
+  compatible:
+    const: ibm,power-pmu
+
+  status:
+    enum: [okay, disabled]
+
+  pmu-name:
+    $ref: /schemas/types.yaml#/definitions/string
+    description:
+      Name of the PMU model, for example "power10". The driver keeps at most
+      31 characters of it to identify the PMU in the kernel log. perf always
+      registers the PMU as "cpu".
+
+  pmu-version:
+    $ref: /schemas/types.yaml#/definitions/string
+    description:
+      Version of the Power ISA implemented by the PMU, for example "ISA-3.1".
+      Informational, not used by the driver.
+
+  platform:
+    $ref: /schemas/types.yaml#/definitions/string
+    description:
+      Platform the description was written for, for example "ibm,power10".
+      Informational, not used by the driver.
+
+  ibm,nr-pmc:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    minimum: 1
+    maximum: 6
+    description:
+      Number of performance monitor counters (PMCs) of the PMU. It must be
+      equal to the number of pmcN nodes in counters. The driver warns and
+      uses the number of pmcN nodes when the two differ.
+
+  counters:
+    type: object
+    description:
+      Description of the counters, one pmcN child per counter. The nodes must
+      be numbered pmc1 to pmcN without gaps, because the counter index used
+      by the driver is N - 1. A node that is not named pmcN is ignored, and
+      two nodes with the same number make the driver reject the PMU.
+    patternProperties:
+      '^pmc[1-6]$':
+        type: object
+        description:
+          One counter.
+        properties:
+          width:
+            $ref: /schemas/types.yaml#/definitions/uint32
+            minimum: 1
+            maximum: 64
+            description:
+              Width of the counter in bits. Informational, not used by the
+              driver.
+          base-addr:
+            $ref: /schemas/types.yaml#/definitions/uint32
+            description:
+              Special purpose register number of the counter, for example 787
+              for pmc1 (SPRN_PMC1). Informational, not used by the driver.
+        additionalProperties: false
+    required:
+      - pmc1
+    additionalProperties: false
+
+  ctrl-regs:
+    type: object
+    description:
+      Control registers that are programmed from the event code, one
+      ctrl-reg@N child per register.
+    properties:
+      '#address-cells':
+        const: 1
+      '#size-cells':
+        const: 0
+    patternProperties:
+      '^ctrl-reg@[0-4]$':
+        type: object
+        description:
+          One control register.
+        properties:
+          reg:
+            maxItems: 1
+            description:
+              Index of the register in the per-register values of the driver,
+              0 to 4 (see the description of this binding). It must match the
+              unit address.
+          base-reg:
+            $ref: /schemas/types.yaml#/definitions/uint32
+            description:
+              Special purpose register number of the control register, for
+              example 798 for MMCR1. The driver reads this property and stores
+              it per register index. A ctrl-reg node without it is skipped,
+              and PMU setup fails if no control register ends up described.
+          width:
+            $ref: /schemas/types.yaml#/definitions/uint32
+            enum: [32, 64]
+            description:
+              Width of the register in bits.
+          reg-name:
+            $ref: /schemas/types.yaml#/definitions/string
+            description:
+              Architectural name of the register, for example "MMCR1".
+          ibm,target-field-shift:
+            $ref: /schemas/types.yaml#/definitions/uint32
+            description:
+              Informational, not used by the driver. The shift of a field is
+              given by the event-code-format child that targets this register.
+        required:
+          - reg
+          - base-reg
+          - width
+          - reg-name
+        additionalProperties: false
+    required:
+      - '#address-cells'
+      - '#size-cells'
+    additionalProperties: false
+
+  event-code-format:
+    type: object
+    description:
+      Fields of the event code and how each is copied into a control
+      register. The driver reads at most 17 fields, and the field named
+      "PMCx" is mandatory because it identifies the counter selected by the
+      event. Fields other than PMCx must target a control register other than
+      MMCR0, because MMCR0 is built from the counters in use.
+    properties:
+      PMCx:
+        type: object
+        description:
+          The counter select field. It is not written to a control register,
+          so it has no target properties. The driver takes the counter number
+          from the built-in layout, bits 16 to 19 of the event code, and warns
+          if this node describes something else.
+        properties:
+          bits:
+            $ref: '#/$defs/event-bits'
+          ibm,length:
+            $ref: '#/$defs/event-length'
+          ibm,mmcr:
+            $ref: '#/$defs/ctrl-reg-index'
+        required:
+          - bits
+          - ibm,length
+          - ibm,mmcr
+        additionalProperties: false
+    patternProperties:
+      '^(?!PMCx$)[A-Za-z0-9_]+$':
+        $ref: '#/$defs/event-field'
+    required:
+      - PMCx
+    additionalProperties: false
+
+  constraints:
+    type: object
+    description:
+      Rules used to validate an event and to compute the scheduling
+      constraint of an event. Constraint fields whose "ibm,constraint-type"
+      is other than 0 are applied only to events that qualify (see the
+      description of ibm,constraint-type).
+    properties:
+      pmc-constraints:
+        type: object
+        description:
+          Limits on the counters.
+        properties:
+          max-counter:
+            $ref: /schemas/types.yaml#/definitions/uint32
+            minimum: 1
+            maximum: 6
+            description:
+              Highest counter number an event may select.
+        patternProperties:
+          '^restricted-counter-[0-9]+$':
+            type: object
+            description:
+              A counter that can count only one event. An event that selects
+              a counter greater than 4 is rejected unless it is listed here.
+              The driver reads at most 8 of these nodes.
+            properties:
+              pmc:
+                $ref: /schemas/types.yaml#/definitions/uint32
+                minimum: 1
+                maximum: 6
+                description:
+                  Counter number the restriction applies to.
+              valid-events:
+                $ref: /schemas/types.yaml#/definitions/uint64
+                description:
+                  The only event code accepted on the counter.
+            required:
+              - pmc
+              - valid-events
+            additionalProperties: false
+        required:
+          - max-counter
+        additionalProperties: false
+
+      sample:
+        $ref: '#/$defs/constraint-field'
+        description:
+          Constraint of the random sampling mode field of the event code.
+
+      threshold:
+        type: object
+        description:
+          Constraints of the threshold fields of the event code.
+        properties:
+          supported:
+            type: boolean
+            description:
+              The PMU supports threshold events.
+          thresh-sel:
+            $ref: '#/$defs/constraint-field'
+          thresh-cmp:
+            $ref: '#/$defs/constraint-field'
+            description:
+              Constraint of the threshold compare field. The driver applies
+              it explicitly to threshold events and ignores "ibm,constraint-type". On
+              PMUs that implement ISA 3.1 the compare value is taken from
+              config1 of the perf event instead of the event code, and an
+              invalid value rejects the event.
+          thresh-ctl:
+            $ref: '#/$defs/constraint-field'
+        additionalProperties: false
+
+      cache:
+        type: object
+        description:
+          Constraints of events from the cache units.
+        properties:
+          supported-units:
+            $ref: /schemas/types.yaml#/definitions/uint32-array
+            minItems: 1
+            maxItems: 16
+            description:
+              Unit numbers of the cache units. Informational, not used by
+              the driver.
+          cache-selector-mask:
+            $ref: /schemas/types.yaml#/definitions/uint32
+            description:
+              Bits of the cache select field that must be zero when
+              require-cache-selector-zero is present.
+          require-cache-selector-zero:
+            type: boolean
+            description:
+              Reject events whose cache select field has a bit set that is
+              also set in cache-selector-mask.
+          cache-group:
+            $ref: '#/$defs/constraint-field'
+            description:
+              Constraint of the cache group. Used for events from the cache
+              units on PMUs that do not implement ISA 3.1.
+          cache-pmc4:
+            $ref: '#/$defs/constraint-mask-only'
+            description:
+              Constraint that restricts the cache group when counter 4 is
+              used.
+          l2l3-group:
+            $ref: '#/$defs/constraint-field'
+            description:
+              Constraint of the L2/L3 group. Used for events from unit 6 on
+              PMUs that implement ISA 3.1.
+        additionalProperties: false
+
+      grouping:
+        type: object
+        description:
+          Constraint that applies to a whole group of events. Currently not
+          used by the driver.
+        properties:
+          group-constraint-mask:
+            $ref: /schemas/types.yaml#/definitions/uint32
+          group-constraint-value:
+            $ref: /schemas/types.yaml#/definitions/uint32
+        additionalProperties: false
+
+      ebb:
+        type: object
+        description:
+          Constraint of the event based branch (EBB) bit of the event code.
+        allOf:
+          - $ref: '#/$defs/constraint-field-base'
+        properties:
+          require-pmc:
+            type: boolean
+            description:
+              An event with the EBB bit set must select a counter.
+        unevaluatedProperties: false
+
+      bhrb:
+        type: object
+        description:
+          Constraint of the branch history rolling buffer (BHRB) field of the
+          event code.
+        allOf:
+          - $ref: '#/$defs/constraint-field-base'
+        properties:
+          requires-ebb:
+            type: boolean
+            description:
+              An event that uses the BHRB must also have the EBB bit set.
+        unevaluatedProperties: false
+
+      l1-qualifier:
+        $ref: '#/$defs/constraint-field'
+        description:
+          Constraint of the L1 reload qualifier bits of the event code.
+
+      radix-scope:
+        $ref: '#/$defs/constraint-field'
+        description:
+          Constraint of the radix scope qualifier bit of the event code.
+
+      nc:
+        type: object
+        description:
+          Constraint that counts the events scheduled on counters 1 to 4. The
+          perf core adds up this field with add_fields and test_adder, which
+          the driver fixes to the ISA 2.07 layout, so the only values that work
+          are constraint-mask 0x8000, shift 12 and increment 1. The driver
+          warns and uses those values when the node is missing or differs.
+        properties:
+          constraint-mask:
+            $ref: /schemas/types.yaml#/definitions/uint64
+            description:
+              Constraint mask, 0x8000 for the ISA 2.07 layout.
+          shift:
+            $ref: /schemas/types.yaml#/definitions/uint32
+            maximum: 63
+            description:
+              Bit position of the counter in the constraint value, 12 for the
+              ISA 2.07 layout.
+          increment:
+            $ref: /schemas/types.yaml#/definitions/uint32
+            description:
+              Amount added at the bit position for every event, 1 for the
+              ISA 2.07 layout.
+        required:
+          - constraint-mask
+          - shift
+          - increment
+        additionalProperties: false
+
+      privilege:
+        type: object
+        description:
+          Privilege levels for which the PMU can freeze counting. A
+          perf event that sets exclude_user, exclude_kernel or exclude_hv is
+          honoured only for the levels listed here. When this node is absent,
+          all three levels are supported. When it is present, only the
+          children that exist and are valid are supported.
+        properties:
+          user:
+            $ref: '#/$defs/privilege-mode'
+            properties:
+              mode:
+                const: user
+            unevaluatedProperties: false
+          kernel:
+            $ref: '#/$defs/privilege-mode'
+            properties:
+              mode:
+                const: kernel
+            unevaluatedProperties: false
+          hv:
+            $ref: '#/$defs/privilege-mode'
+            properties:
+              mode:
+                const: hv
+            unevaluatedProperties: false
+        additionalProperties: false
+
+      alternatives:
+        type: object
+        description:
+          Whether events have alternative encodings. Currently not used by
+          the driver.
+        properties:
+          supported:
+            type: boolean
+        additionalProperties: false
+
+    required:
+      - pmc-constraints
+    additionalProperties: false
+
+  events:
+    type: object
+    description:
+      Named events. Every available child becomes a file in the "events"
+      directory of the PMU in sysfs, containing "event=<code>". The driver
+      reads at most 64 events.
+    patternProperties:
+      '^[A-Za-z0-9][A-Za-z0-9_.-]{0,30}$':
+        type: object
+        description:
+          One event. The node name is the name of the event and has at most
+          31 characters.
+        properties:
+          event-code:
+            $ref: /schemas/types.yaml#/definitions/uint32-array
+            minItems: 1
+            maxItems: 2
+            description:
+              Event code. One cell gives a 32-bit code. Two cells give a
+              64-bit code as <high low>. The code must fit in bits 0 to 59,
+              the width of config:0-59, or the event is skipped.
+          event-category:
+            $ref: /schemas/types.yaml#/definitions/string
+            enum: [core, branch, cache, tlb, memory]
+            description:
+              Kind of resource the event measures. Informational, not used
+              by the driver.
+          event-class:
+            $ref: /schemas/types.yaml#/definitions/string
+            enum: [primary, alternative]
+            description:
+              Whether this is the primary encoding of the event or an
+              alternate encoding of an event that has one. Informational,
+              not used by the driver.
+          status:
+            enum: [okay, disabled]
+            description:
+              An event whose status is not "okay" is not exposed.
+          event-description:
+            $ref: /schemas/types.yaml#/definitions/string
+            description:
+              Human readable description of the event. Informational, not
+              used by the driver.
+        required:
+          - event-code
+        additionalProperties: false
+    additionalProperties: false
+
+required:
+  - compatible
+  - pmu-name
+  - ibm,nr-pmc
+  - counters
+  - ctrl-regs
+  - event-code-format
+  - constraints
+  - events
+
+additionalProperties: false
+
+$defs:
+  ctrl-reg-index:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    maximum: 4
+    description:
+      Index of the control register that receives the field, equal to the
+      "reg" of a ctrl-reg@N node. 0 = MMCR0, 1 = MMCR1, 2 = MMCR2, 3 = MMCR3,
+      4 = MMCRA.
+
+  event-bits:
+    $ref: /schemas/types.yaml#/definitions/uint32-array
+    minItems: 2
+    maxItems: 2
+    items:
+      maximum: 63
+    description:
+      Inclusive bit range of the field in the event code, as <first last>
+      with first not greater than last. This is the property that defines the
+      position and width of the field. If it disagrees with ibm,length, bits is
+      the one that is used.
+
+  event-length:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    minimum: 1
+    maximum: 64
+    description:
+      Width of the field in bits, which must equal last - first + 1 of bits.
+      It repeats information that is already in bits. The driver takes the
+      width of the field from bits and does not read this property, so bits
+      wins if the two disagree.
+
+  event-field:
+    type: object
+    description:
+      One field of the event code.
+    properties:
+      bits:
+        $ref: '#/$defs/event-bits'
+      ibm,length:
+        $ref: '#/$defs/event-length'
+      ibm,mmcr:
+        $ref: '#/$defs/ctrl-reg-index'
+        minimum: 1
+      ibm,target-fields:
+        $ref: /schemas/types.yaml#/definitions/uint32-array
+        minItems: 2
+        maxItems: 2
+        items:
+          maximum: 63
+        description:
+          Inclusive bit range <first last> of the field in the control
+          register, at a fixed position. Only the first cell, the position of
+          the lowest bit, is used by the driver. The width of the field comes
+          from bits, so the second cell is not used and must not be relied on
+          to change the width. Without this property and without
+          ibm,target-field-base the field is placed at bit 0. Mutually exclusive
+          with ibm,target-field-base.
+      ibm,target-field-base:
+        $ref: /schemas/types.yaml#/definitions/uint32
+        maximum: 64
+        description:
+          Base of the destination bit offset of a per-counter field. The
+          offset for counter N is ibm,target-field-base - N * ibm,target-field-shift.
+          Not used when ibm,mmcr is 4, which always uses ibm,target-fields.
+      ibm,target-field-shift:
+        $ref: /schemas/types.yaml#/definitions/uint32
+        minimum: 1
+        description:
+          Distance in bits between the fields of adjacent counters.
+    required:
+      - bits
+      - ibm,length
+      - ibm,mmcr
+    dependencies:
+      ibm,target-field-base: ["ibm,target-field-shift"]
+      ibm,target-field-shift: ["ibm,target-field-base"]
+    allOf:
+      - not:
+          required: ["ibm,target-fields", "ibm,target-field-base"]
+      - if:
+          properties:
+            ibm,mmcr:
+              const: 4
+          required: ["ibm,mmcr"]
+        then:
+          properties:
+            ibm,target-field-base: false
+            ibm,target-field-shift: false
+    additionalProperties: false
+
+  privilege-mode:
+    type: object
+    description:
+      One privilege level. The node is ignored, and the level is not
+      supported, unless "mode" is present and equal to the node name.
+    properties:
+      mode:
+        $ref: /schemas/types.yaml#/definitions/string
+        enum: [user, kernel, hv]
+        description:
+          Privilege level, equal to the name of the node.
+      constraint-mask:
+        $ref: /schemas/types.yaml#/definitions/uint64
+        description:
+          Unused, not read by the driver.
+    required:
+      - mode
+
+  constraint-mask-only:
+    type: object
+    properties:
+      constraint-mask:
+        $ref: /schemas/types.yaml#/definitions/uint64
+        description:
+          Bits of the 64-bit constraint that are used.
+      constraint-shift:
+        $ref: /schemas/types.yaml#/definitions/uint32
+        maximum: 63
+        description:
+          Informational for this node.
+    required:
+      - constraint-mask
+      - constraint-shift
+    additionalProperties: false
+
+  constraint-field:
+    allOf:
+      - $ref: '#/$defs/constraint-field-base'
+    unevaluatedProperties: false
+
+  constraint-field-base:
+    type: object
+    description:
+      A constraint computed from a field of the event code. The constraint
+      mask is added to the mask of the event, and the field, shifted to
+      constraint-shift, is added to its value.
+    properties:
+      ibm,constraint-type:
+        $ref: /schemas/types.yaml#/definitions/uint32
+        enum: [0, 1, 2, 3, 4, 6]
+        default: 0
+        description: |
+          Events to which the constraint applies.
+            0 = all events
+            1 = marked events
+            2 = threshold events
+            3 = events with an L1 qualifier
+            4 = events that use the BHRB
+            6 = PMUs that implement ISA 3.1 (radix scope)
+          5 is reserved and never applies. The constraints that are applied
+          explicitly by the driver (thresh-cmp, cache-group, cache-pmc4,
+          l2l3-group and nc) ignore this property.
+      event-mask:
+        $ref: /schemas/types.yaml#/definitions/uint32
+        description:
+          Mask of the field, applied after event-shift.
+      event-shift:
+        $ref: /schemas/types.yaml#/definitions/uint32
+        maximum: 63
+        description:
+          Bit position of the field in the event code.
+      constraint-mask:
+        $ref: /schemas/types.yaml#/definitions/uint64
+        description:
+          Bits of the constraint that the field uses.
+      constraint-shift:
+        $ref: /schemas/types.yaml#/definitions/uint32
+        maximum: 63
+        description:
+          Bit position of the field in the constraint value.
+    required:
+      - event-mask
+      - event-shift
+      - constraint-mask
+      - constraint-shift
-- 
2.47.3


