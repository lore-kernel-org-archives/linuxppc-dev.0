Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D27606A68C
	for <linuxppc-dev@archiver.kernel.org>; Wed, 30 Dec 2026 09:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WyPhKR/d
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzktV5rq8z3bSy;
	Wed, 30 Dec 2026 20:14:58 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798622098;
	cv=none; b=npNoNwx7GzhYPtyVYwzXFejY33nQyMSKkqc1ayDEMqVyzm+5ynroartJUejFCHHwy8pmtvuLuMAC8PXEF+FSb6yJNl3dZvpGAZ0IL6XNa0HfwjghGusQqOdfH27FnIa557LjKXFewzszWi/oCsOMpa92P+dHC9/7ggbOl9Ucxwb3dWdkpRxwyECVCK72m50HswxQYLsHT/uB6JCWiEomgOQ+A4OAwHdRAnJdlgyr6527NtlVLy2mwPKo7zsbqEyALagDPNApRkbRT8nMpy1QOVeIkNrhnykb6eSZf5qn7GdSBbvx8KlYrDOiNTs1RD+KKHqzASSs6KH7GY0wLA1Djg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798622098; c=relaxed/relaxed;
	bh=bVQ5EtzDyMvlmjtHcIlNWEan/aC+/lq3IDhU3KUUdh0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=FHqZIz/InHbQNkvvCz/esN/LMVlxEjtvcfN9rz1ndCXytX6HgJJS9vcFAW8kU7dx4/oPJfn/vboG7KFokPyjjsmX9pKReGOfG1xn9rBHB+4EvV+bHXl54ktYTULQYYo6qjm+IKtho6WGP/dgNLD1WPb7AenLgSFwQ5dkVKwYWH25wOSDKl1H20uK8j4wf03qAebYfOvTZLCM6YZW2qi91WpX8r40UewsNtVBUC+gbTLiPTlIzGVgflbypxIwbP41nQTw2t1KIrYqZInsp5uJbFsrDWpIpivPqJE7zFVy91pNvpruOa9qg+UzMN9GWO0KPhS7FreNoLz/Qbu3Zuu5wg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WyPhKR/d; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=shivani@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WyPhKR/d;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=shivani@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzktT5fRyz2ySb
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 30 Dec 2026 20:14:57 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU70O381893088;
	Wed, 30 Dec 2026 09:14:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=bVQ5EtzDyMvlmjtHc
	IlNWEan/aC+/lq3IDhU3KUUdh0=; b=WyPhKR/d/uRiVtQZw5tqVcqX9ASVJVx/I
	pzAUo6t7faLjSMa0IEia/CNmPNIpMsPa3k/42UtPT+7b0Evq2nViGDq94+LV35T4
	gQp7d2GpdxLyrO2MFioW1mjY6+9f+gtXyEPAlLbpmGdFnhbid6Z0YFZ8Mwm+SluA
	crObw5grwaFtWCzHaGX4l97oj/XA8OlIp/E5sxZxL/2O73zN2Vh4Qwz2DOivu+Nb
	cclCKhsow+oD8N8gJgVganIOq1YaQDzsLgqkRtAVLavPeG65EMhXhoewCHRxhvaM
	k8cQk5rBonA32OtvV/jcWr4McFdniIhmP3cfZIaypmyKfuE+oVVSA==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt533wbv3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 09:14:38 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6YPln4049065;
	Wed, 30 Dec 2026 09:14:38 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jvh0ht9mu-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 09:14:38 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BU9EaIv29426248
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 30 Dec 2026 09:14:37 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CFE8658055;
	Wed, 30 Dec 2026 09:14:36 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BA18E5804B;
	Wed, 30 Dec 2026 09:14:30 +0000 (GMT)
Received: from li-1f41034c-3387-11b2-a85c-e9b9dc24f310.ibm.com.com (unknown [9.124.216.230])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 30 Dec 2026 09:14:30 +0000 (GMT)
From: Shivani Nittor <shivani@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: devicetree@vger.kernel.org, mpe@ellerman.id.au, npiggin@gmail.com,
        maddy@linux.ibm.com, chleroy@kernel.org, ritesh.list@gmail.com,
        sshegde@linux.ibm.com, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, linux-kernel@vger.kernel.org,
        atrajeev@linux.ibm.com
Subject: [RFC PATCH v2 2/5] dt-bindings: perf: Add Power10 PMU example
Date: Wed, 30 Dec 2026 14:44:10 +0530
Message-ID: <20261230091413.516195-3-shivani@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzMyBTYWx0ZWRfX0UcvQR8NXo2J
 hkBEmnBvvLw0VmzJl+ro3gmJAUXEAr/vkU5+703WSX+SNo6TD6sjC/akaEwd3ZVg8QYw5iWCyzk
 nVqm7I6Znsg7USvVFqSIM6cZnwrMbz5tJDkA198fclBgnzJfQcYw+q6FoMEQuHSuKsU2O5FDv2l
 0o6KraJSeqXsoGzTRnBEpdcPBfPwbn96QzfObPU4duK4TDJn6m8W3KtAna6KtYFmGb98RqHD7UW
 q7LHNJOG4raiCywVhlZy9u/pfWLeeUAdSUlWgJPB/8PzE+G0A7gVT7Wuz+cBCoZrtXBICxhbe+u
 sUcLjO76Z5uw30PTC3MC9i7joj6Omm4ebMneX0kLf2lhNLEFic2eGB5UvPlfyA3av/hH62+SW3P
 PFRQT1RrXk4XnGg+zYTHGipccWbD3ezLvxV3E3rqkCW0OfOT9EkA/4334GFM2uXvrTyFWtJmyR7
 /GFWa8GCfIVHy14A7tw==
X-Authority-Analysis: v=2.4 cv=cLF1IVeN c=1 sm=1 tr=0 ts=6b34cb7f cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=xhaQVd6Y2k1YA15u19UA:9
X-Proofpoint-GUID: ZVvHhm11X7Bb9hmN5Yv0lcSbTEuOcc63
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzMyBTYWx0ZWRfX+fOJcRdah+MK
 fWzzDFO6UxI492nd0tQxRqwvovi4oOUak5duj5mEtPvk16sRMMnT+5jZmTy4mMfYRYch28aJ5GI
 PPNZB6+l9k+supJBy+TJBqHLrhEzZxU=
X-Proofpoint-ORIG-GUID: K-dbCE2ByvcYPaPtLPpYfVCIbFf5KigI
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

Add a Device Tree example to the IBM Power PMU binding to
illustrate how PMU information can be described for a Power10
processor.

The example demonstrates the representation of programmable
counters, control register definitions, event code format fields
and PMU scheduling constraints in the device tree.

It includes the following:

- Defines a Power10 PMU with six performance monitor counters,
  including four programmable counters and two restricted counters.
- Describes the MMCR control register configuration and SPR
  mappings.
- Specifies event code fields and their mappings to MMCR
  registers, including per-counter field placement.
- Defines counter restrictions for PMCs 5 and 6.
- Describes sampling, threshold and NC constraints.
- Provides example event definitions for CPU cycles,
  instructions and memory loads.

This example serves as a reference for describing Power PMU
hardware characteristics and event configurations using the
DTS-based PMU infrastructure.

Signed-off-by: Shivani Nittor <shivani@linux.ibm.com>
---
 .../bindings/perf/ibm,power-pmu.yaml          | 182 ++++++++++++++++++
 1 file changed, 182 insertions(+)

diff --git a/Documentation/devicetree/bindings/perf/ibm,power-pmu.yaml b/Documentation/devicetree/bindings/perf/ibm,power-pmu.yaml
index 7159c1dc405f..d210e91015bd 100644
--- a/Documentation/devicetree/bindings/perf/ibm,power-pmu.yaml
+++ b/Documentation/devicetree/bindings/perf/ibm,power-pmu.yaml
@@ -668,3 +668,185 @@ $defs:
       - event-shift
       - constraint-mask
       - constraint-shift
+
+examples:
+  - |
+    pmus {
+        pmu {
+            compatible = "ibm,power-pmu";
+            pmu-name = "power10";
+            pmu-version = "ISA-3.1";
+            platform = "ibm,power10";
+            status = "okay";
+            ibm,nr-pmc = <6>;
+
+            counters {
+                pmc1 {
+                    width = <32>;
+                    base-addr = <787>;
+                };
+                pmc2 {
+                    width = <32>;
+                    base-addr = <788>;
+                };
+                pmc3 {
+                    width = <32>;
+                    base-addr = <789>;
+                };
+                pmc4 {
+                    width = <32>;
+                    base-addr = <790>;
+                };
+                pmc5 {
+                    width = <32>;
+                    base-addr = <791>;
+                };
+                pmc6 {
+                    width = <32>;
+                    base-addr = <792>;
+                };
+            };
+
+            ctrl-regs {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                ctrl-reg@1 {
+                    reg = <1>;
+                    base-reg = <798>;
+                    width = <64>;
+                    reg-name = "MMCR1";
+                };
+
+                ctrl-reg@4 {
+                    reg = <4>;
+                    base-reg = <786>;
+                    width = <64>;
+                    reg-name = "MMCRA";
+                };
+            };
+
+            event-code-format {
+                PMCx {
+                    bits = <16 19>;
+                    ibm,length = <4>;
+                    ibm,mmcr = <1>;
+                };
+                PMCxUNIT {
+                    bits = <12 15>;
+                    ibm,length = <4>;
+                    ibm,mmcr = <1>;
+                    ibm,target-field-base = <64>;
+                    ibm,target-field-shift = <4>;
+                };
+                PMCxCOMB {
+                    bits = <10 11>;
+                    ibm,length = <2>;
+                    ibm,mmcr = <1>;
+                    ibm,target-field-base = <40>;
+                    ibm,target-field-shift = <2>;
+                };
+                MARK {
+                    bits = <8 8>;
+                    ibm,length = <1>;
+                    ibm,mmcr = <4>;
+                    ibm,target-fields = <0 0>;
+                };
+                PMCxSEL {
+                    bits = <0 7>;
+                    ibm,length = <8>;
+                    ibm,mmcr = <1>;
+                    ibm,target-field-base = <32>;
+                    ibm,target-field-shift = <8>;
+                };
+            };
+
+            constraints {
+                pmc-constraints {
+                    max-counter = <6>;
+
+                    restricted-counter-5 {
+                        pmc = <5>;
+                        valid-events = <0x00000000 0x000500fa>;
+                    };
+                    restricted-counter-6 {
+                        pmc = <6>;
+                        valid-events = <0x00000000 0x000600f4>;
+                    };
+                };
+                sample {
+                    ibm,constraint-type = <1>;
+                    event-mask = <0x1f>;
+                    event-shift = <24>;
+                    constraint-mask = <0x00000000 0x001f0000>;
+                    constraint-shift = <16>;
+                };
+                threshold {
+                    supported;
+
+                    thresh-sel {
+                        ibm,constraint-type = <2>;
+                        event-mask = <0x7>;
+                        event-shift = <29>;
+                        constraint-mask = <0x00000007 0x00000000>;
+                        constraint-shift = <32>;
+                    };
+                    thresh-cmp {
+                        ibm,constraint-type = <2>;
+                        event-mask = <0x3ff>;
+                        event-shift = <40>;
+                        constraint-mask = <0x003ff800 0x00000000>;
+                        constraint-shift = <43>;
+                    };
+                    thresh-ctl {
+                        ibm,constraint-type = <2>;
+                        event-mask = <0xff>;
+                        event-shift = <32>;
+                        constraint-mask = <0x000007f8 0x00000000>;
+                        constraint-shift = <35>;
+                    };
+                };
+                nc {
+                    constraint-mask = <0x00000000 0x00008000>;
+                    shift = <12>;
+                    increment = <1>;
+                };
+                privilege {
+                    user {
+                        mode = "user";
+                    };
+                    kernel {
+                        mode = "kernel";
+                    };
+                    hv {
+                        mode = "hv";
+                    };
+                };
+            };
+
+            events {
+                cpu-cycles {
+                    event-code = <0x600f4>;
+                    event-category = "core";
+                    event-class = "primary";
+                    event-description = "Processor cycles";
+                    status = "okay";
+                };
+                instructions {
+                    event-code = <0x500fa>;
+                    event-category = "core";
+                    event-class = "primary";
+                    event-description = "Instructions completed";
+                    status = "okay";
+                };
+                mem-loads {
+                    event-code = <0x00000035 0x340401e0>;
+                    event-category = "memory";
+                    event-class = "primary";
+                    event-description = "Memory load operations";
+                    status = "okay";
+                };
+            };
+        };
+    };
+...
-- 
2.47.3


