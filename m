Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 000EC606A31F
	for <linuxppc-dev@archiver.kernel.org>; Sat, 26 Dec 2026 02:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=p/YkqjIL
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jx63q59VLz30VV;
	Sat, 26 Dec 2026 13:28:55 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798252135;
	cv=none; b=dDcBuiX3Zw/X7sCW22MgEJno83uQLo7g9yl8ij6YqScf0IMQxrsZ4Te3pG/NXsv7vBiZpPSkKyzfA/Ffl+f9G8Tx7EKdbc4+PZauRfLCVa3BUcqJUrst9jlhQmGDrsAJqvr7jkHvn0VgsjXtT2s2Mla9nu6szJ95SHVV71P6oavd3nXJLD1kfk4LY0Mc3ne6iyd/vzPLd9//OHSXfqOmf7obKZnLQHRF3B6xEubvnoUa2dFqdbuVRnh9+rSdV0RIW/HRowXoANvwUEKS2B8MUTAK/PLSDL6XekddAQCA1b47onHOg6AV0VAiqY+EspeY2VpJaoS/BWK0rd0DU7n2sQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798252135; c=relaxed/relaxed;
	bh=WtYzllHt3myxyymrDhJcP77XQBDJrUEKS7j5Ghyoz6s=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=C+z2FtbhzaZBvli/gSRVF3n2DHUQSNO5dr7v8y9uU6jVqFji7fyMc4AkEWo3lhF68EU20qY/gpkiA7MhujEDsq9+aAM2D+n2Wr/XTZ6WZMXLra4wsrF2Jw3nIj2KDSmnEwmlt/lwZzdZ3xeJSTnHibU+W7V4ZxfkuoyWUKZhEi2aSkKccOXeA+jUZh5FpVtTO7KX9CTNVNctuCObfud4sTWp2cCIBTwBtYKoz5mtEZr+J7MUzF4e6OwnHlUuzwTrYhOC1DOxldEQsXltR1/uDF5yCF29co3SXpIqzyAlfpTN2x9e4JG3SS8pB3YO0sPoTaXAk/yI2njj0m1RSw2uUQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=p/YkqjIL; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=p/YkqjIL;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jx63p5Np5z30VQ
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 26 Dec 2026 13:28:54 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQ00cpX2318210;
	Sat, 26 Dec 2026 02:28:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=WtYzllHt3myxyymrDhJcP77XQBDJrUEKS7j5Ghyoz
	6s=; b=p/YkqjILCZLhYVMx3b5DnumeRnL2c4nsTBa7zcGuPZ+OGKrVXOL6OVA2Z
	X5EcIy9OHeu3yOO0pdTHmkYT6Pi5Bm430B9RYgfA58l8Fa7a5/FBMAPEzbLYgrgJ
	R6MiD1cmD5w56Sbg5u5lRa+jaytjLRrr/LBrpa0x3b+pKQND7jKWwutKoYHVUAjv
	UdCbdCDD9TqomX1DDIaA4k8mxXLqGzlzW7cTetPVK9SuEzfddTWUyfcDYCcRIWKh
	z7yx+VdcFIjuLHj+uK3UTqvNFuUjZtFQDHlvO9+zLPHAFFLwcXiAPi+DxY4sdH2T
	z5wesV4H7mDFkVpoYgd+MXC8GCyRg==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jqeeg06ra-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 26 Dec 2026 02:28:45 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPNo2dc1730813;
	Sat, 26 Dec 2026 02:28:45 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jsdsquj1e-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sat, 26 Dec 2026 02:28:45 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BQ2Si2t23790126
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sat, 26 Dec 2026 02:28:44 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3884558052;
	Sat, 26 Dec 2026 02:28:44 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2C84258056;
	Sat, 26 Dec 2026 02:28:39 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.50.205])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sat, 26 Dec 2026 02:28:38 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Srikar Dronamraju <srikar@linux.ibm.com>, Nysal Jan <nysal@linux.ibm.com>,
        Haren Myneni <haren@linux.ibm.com>, Samir Mulani <samir@linux.ibm.com>
Subject: [PATCH v4 0/5] powerpc/pseries: Fix CPU NUMA mappings during DLPAR
Date: Sat, 26 Dec 2026 07:58:15 +0530
Message-ID: <20261226022815.250406-7-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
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
X-Authority-Analysis: v=2.4 cv=d9NgWhjE c=1 sm=1 tr=0 ts=6b2f265e cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=QLDAUNwiwVqcbF3jM6sA:9
X-Proofpoint-ORIG-GUID: Tn5C48DZXbygoCXCjGJYMqSVllmhRWkb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDAwNyBTYWx0ZWRfX8+1aJ7opyJdj
 HsWVe05bJJbSbaQPNn8CpNchcaYPObnEaLQ8DfDQRNPncqF6gTfX+gTeN8GoNRnGJgDSCETTIdz
 hmttat47F0Jhzfkio/9Ca0YDAwaeM2ndqAGvNwi1wOiKKD5YkyhbylW2+4y89xJqN/WmZelpcvM
 VZDMjuvl3vNSQCxg/xrUml39i3395hZiUAiQ64vAxO1ISQNmGJTwgAPbQpuSjc4htu8RecycaMK
 GPBKDsSdZ+4qNhNmWn99MxkIi+RqhmaQXvTd78/Zpn4/6S7wZLbKKnugaXvCowmwILz4Y7eWXKg
 rknaBqgZIKPfTkkzgcZbAtMELh5mJ7yqjEmsvp0A6s2bkdPY4FskGGqOMVYD+88rgjvsgw9+N8D
 0LqMCR0RZ97anFWUUDFhPX1hJjPKJPP+8vjcshnBoSa1w5X2ILfkxfvkYmDMfybFDEA2b7QACfr
 rz8EM7IGen236fu0AiQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDAwNyBTYWx0ZWRfX5TXAbPdS1DnM
 /xhMeuSuIsiykPJ66gsJIKpPLGB6/Zynl9zCVFLLQU5NsfQyYZnvf0erUA9QBb8ieHc2hDNVVvf
 AHVJefXkUOWFtK3opQME4jsm4QKCXJg=
X-Proofpoint-GUID: 4zJRemdM-vxdKeD9el1AFolaQC_9ECuo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_07,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260007
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When CPUs are added through DLPAR while the system is running in a
lower SMT mode, only the threads allowed by the current SMT mode are
brought online. The remaining threads are made present but kept
offline.

Currently, the CPU-to-node mapping is established when a CPU is
brought online. Consequently, the offline threads do not get their
NUMA node assigned. Increasing the SMT mode later fails to online
these threads because their CPU-to-node mapping is missing.

Fix this by establishing CPU-to-node mappings when CPUs are made
present, before applying the current SMT restrictions.

On pseries, VPHN provides the NUMA association for the processor.
Use the hardware thread ID from the interrupt-server property to
determine the NUMA node during processor addition. This avoids
relying solely on device-tree NUMA information and allows the node
association to be established for all threads, including those that
remain offline.

Refactor the existing NUMA lookup helpers to separate node
determination from assignment and allow lookups using hardware
thread IDs. This also avoids repeated VPHN queries when onlining
threads belonging to the same processor.

The series consists of:

  1. Reuse vphn_get_nid() in the existing NUMA lookup helper.
  2. Separate NUMA node determination from assignment.
  3. Allow VPHN lookups using hardware thread IDs.
  4. Avoid repeated VPHN lookups during DLPAR CPU online.
  5. Establish CPU-to-node mappings during processor addition.

The existing DLPAR CPU online path already updates cpu_to_node()
before calling device_online(), without explicitly updating CPU/node
sysfs links. This series preserves that behavior and does not change
the handling of those links.

Changes since v3:
- Avoid accessing the first interrupt-server ID when the property
  contains no complete entries.
- Preserve the existing no-op behavior for nodes without usable
  interrupt-server information.

Changes since v2:
- Preserve VPHN-based NUMA node determination instead of removing
  find_and_update_cpu_nid() outright.
- Refactor the NUMA lookup helpers to support hardware thread IDs.
- Determine the NUMA node once per processor rather than separately
  for each thread during DLPAR CPU online.
- Assign CPU-to-node mappings when CPUs are made present.
- Use assigned_node to handle logical CPU IDs allocated from another
  node.
- Do not reset CPU-to-node mappings to NUMA_NO_NODE during removal.
- Drop the unrelated CPU lookup optimization from the series.

v3: https://lore.kernel.org/all/20261225072818.125821-7-srikar@linux.ibm.com
v2: https://lkml.kernel.org/r/20261218053844.698175-4-srikar@linux.ibm.com
v1: https://lkml.kernel.org/r/20261012155549.557256-2-srikar@linux.ibm.com

Srikar Dronamraju (5):
  powerpc/numa: Use vphn_get_nid() in find_and_update_cpu_nid()
  powerpc/numa: Separate NUMA node lookup from assignment
  powerpc/numa: Support hardware IDs in VPHN lookups
  powerpc/pseries: Avoid repeated VPHN lookups during DLPAR CPU online
  powerpc/pseries: Assign NUMA nodes when CPUs become present

 arch/powerpc/include/asm/topology.h          |  4 +-
 arch/powerpc/mm/numa.c                       | 49 +++++++-------------
 arch/powerpc/platforms/pseries/hotplug-cpu.c | 16 +++++--
 3 files changed, 31 insertions(+), 38 deletions(-)


base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.52.0


