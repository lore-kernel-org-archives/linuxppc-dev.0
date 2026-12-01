Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAC06606A322
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 19:03:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=j8/5K3e/
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf9JX0l4zz3fGT;
	Wed, 02 Dec 2026 06:03:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796151788;
	cv=none; b=inS9aOdkObIp1UGtzhUd7C0lP2k8xd2mU85vYMhHProZ5toKobWGsZSQIW2lQNyTSDeDlzrigsk9HKUDY3q1T5t+6VFb0csS4r6utH6BJAL5cjYX1arQe0unwROfYLVkrM7WrHvXpfoIngLNWWQvns1DBo+SY70izSZhuw8b7LirFkM2VF+PwvKohQeRwaFAzl/QPvdO4wHDwUqSzt56Buof2bUHM7vTFWf0huRLzlWLsFRBIawnbUcran/3d3JeAavbmr6eIAhM/AZhzCTQ/xcYDUfWx8NGJ1ban0UEb2EeTwoxRqZJHNSzCuek866bToDTnlE+JcWFKEZUJ4FdtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796151788; c=relaxed/relaxed;
	bh=yy+7eXoOyc+jtDlet7146vjaVVDLPux1gfhfRPZGfNk=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=RKruiOYLNxvgO/mKvV52E2OWGNVaHG3XXyZLQxP5A7tSdwBjS24UYebRoENWVrcr0vddM9Ry2p9VdzXvGI1ahU/E0KmKFipb/dRYSBRD2N4GLak75m1axHs/8AcRC05zBiVU6y5oK/OtEH2GDTx9hbT2kXbI0zsnjnRWBSPD9VI7Z6Lai04a7Ed0GHgcStZIRUT0AelApYivy/dRWQUFTox6nEoln3YnewYIFavgszzuH9MCwTi52i3yK+L0PrzLu1oc7ihLU0gVA00ksUu0LVdXlG4+Y+arQ2cXJE7HW9/OUlR0CnKRpuDEaUaZ+NyqznuKwDD2gVTAlX3Bkb7r3A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=j8/5K3e/; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=mmc@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=j8/5K3e/;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=mmc@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf9JW2mZCz3fD0
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 06:03:07 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F5kUw2132191;
	Tue, 1 Dec 2026 19:02:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=yy+7eXoOyc+jtDlet
	7146vjaVVDLPux1gfhfRPZGfNk=; b=j8/5K3e/ES5K5KGdz9qpB0lPIMA2tkqYt
	VscuiyHWA2fqZeTUmjxTQJzxOCkMQaAgNarwLYAkrvzsrofG9HFUndgieUjKluSu
	vWjsHNEnqNVP+L5xO8gqv1+T7JLtjhfFt1RZKkLiZo2aAmhTAfHqJJ41F+JBVTwR
	7fftibgjMbbcj5MC5nGZgw8LzGQfQYXDPSX11qZ0CMZPzrwgLQo35yvL10c2OWBG
	hEMFSp8TrV16UfZOF9FHOhOMAxNyXxAyv9PDeHJN3PghX2Q7Ch0Jids7aaIl/8Fb
	SSGr3cRLLudQnwNcx09Tw0wuq5CCl89Iu3ivpJ6s1nGifHrweU+5Q==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp5xbm7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 19:02:48 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1Itm191772781;
	Tue, 1 Dec 2026 19:02:48 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j9v5w1vvj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 19:02:48 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B1J2jLX51642870
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 1 Dec 2026 19:02:45 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4F66E58063;
	Tue,  1 Dec 2026 19:02:45 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0AA025804B;
	Tue,  1 Dec 2026 19:02:42 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.67.162.22])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  1 Dec 2026 19:02:41 +0000 (GMT)
From: Mingming Cao <mmc@linux.ibm.com>
To: netdev@vger.kernel.org
Cc: Mingming Cao <mmc@linux.ibm.com>, maddy@linux.ibm.com, mpe@ellerman.id.au,
        npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com,
        sshegde@linux.ibm.com, nnac123@linux.ibm.com, andrew+netdev@lunn.ch,
        davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com, linuxppc-dev@lists.ozlabs.org, horms@kernel.org,
        davemarq@linux.ibm.com, haren@linux.ibm.com, ricklind@linux.ibm.com,
        bjking1@linux.ibm.com, shaik.abdulla1@ibm.com, willemb@google.com
Subject: [PATCH net-next v9 03/13] powerpc/pseries: Add hcall numbers for multi-queue virtual ethernet
Date: Tue,  1 Dec 2026 11:02:06 -0800
Message-Id: <20261201190216.62407-4-mmc@linux.ibm.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261201190216.62407-1-mmc@linux.ibm.com>
References: <20261201190216.62407-1-mmc@linux.ibm.com>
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
X-Proofpoint-GUID: U735rL5GJDZxInJ50lk15VU7VwLOJu4J
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3NCBTYWx0ZWRfX8/+SWEw/mTbu
 ValE6IINVY7ES1ZsZkf7nDRGBhUdkE2qW2PS9IXuJpoZTfVInkZ4qTGufbCRPdR/Ge29tSJ3Gfs
 F88mAPpgY3Y7YXQULTB5roqro+LdMk0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3NCBTYWx0ZWRfX8YYkCsMJHxIf
 HEcOfqZO5MqPf1npUzsodCJLo772H2i0ZwzmHW6PYv64085KgBl3ErJGHVeZ9Qy9UH4HNELClle
 qbTBWCkAO3esaYKSxTrb3Tk6KZzaxGGXL3CXfRRxf7ZBCKfoyGqN9KkM4NLoqId2y5yQJaswIWj
 Iow74aeGL915QrHHV+PjMJhQnYvE0qSk6eMfsEHpEnf7zevaqjg5KrfZrYFpWXkCdNSujMT/eng
 J04UrvU7yBkp1MXFaDuO8lHKGJFyMxf/F0vwQKbeYYwioZIHM0dl/HzkaqSA2JwubLH2PWoKibo
 ZAFJsIFkZ0Y3kHnY4vgCiT4O7JcBfEnyZeppEUI55a/QCE0jfExGBNkSuBNQmKuiDpCll3mgPZh
 QAVQqf28PsBJNZJVUgvAwgp4rTA/eG3UCXF9HsT6hvYHWBxagFWMsIu0TbFcooiT7zUscK50P9N
 nb2JDS2peWfCoyQR8Mg==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b0f19d9 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=CjqnaSOi_WrCgJnYA0kA:9
X-Proofpoint-ORIG-GUID: AWkP6vwaD_hULBXssUvBwzcLOCsmkd74
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010074
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Power11 firmware can give a virtual ethernet adapter several RX
queues. Add the PAPR 11.20.00 hcall numbers to register a queue, add
buffers to it and free it: H_REG_LOGICAL_LAN_QUEUE (0x49C),
H_ADD_LOGICAL_LAN_BUFFERS_QUEUE (0x4A0) and H_FREE_LOGICAL_LAN_QUEUE
(0x4A8). ibmveth uses the first two later in this series; it frees
every queue with one H_FREE_LOGICAL_LAN, so the third only completes
the set.

Raise MAX_HCALL_OPCODE so hvCall_inst counts them. KVM's
enabled_hcalls bitmap keeps its size, and KVM implements none of
them, so KVM_CAP_PPC_ENABLE_HCALL still rejects them. The
tools/perf powerpc-hcalls names will follow separately.

Signed-off-by: Mingming Cao <mmc@linux.ibm.com>
---
 arch/powerpc/include/asm/hvcall.h | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/include/asm/hvcall.h b/arch/powerpc/include/asm/hvcall.h
index dff90a7d7f70..3b3cc9ed20be 100644
--- a/arch/powerpc/include/asm/hvcall.h
+++ b/arch/powerpc/include/asm/hvcall.h
@@ -362,7 +362,10 @@
 #define H_GUEST_DELETE		0x488
 #define H_PKS_WRAP_OBJECT	0x490
 #define H_PKS_UNWRAP_OBJECT	0x494
-#define MAX_HCALL_OPCODE	H_PKS_UNWRAP_OBJECT
+#define H_REG_LOGICAL_LAN_QUEUE	0x49C
+#define H_ADD_LOGICAL_LAN_BUFFERS_QUEUE	0x4A0
+#define H_FREE_LOGICAL_LAN_QUEUE	0x4A8
+#define MAX_HCALL_OPCODE	H_FREE_LOGICAL_LAN_QUEUE
 
 /* Scope args for H_SCM_UNBIND_ALL */
 #define H_UNBIND_SCOPE_ALL (0x1)
-- 
2.50.1 (Apple Git-155)


