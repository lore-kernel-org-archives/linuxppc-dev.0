Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88948606A31A
	for <linuxppc-dev@archiver.kernel.org>; Fri, 25 Dec 2026 07:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OHl5I8RC
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jwctc5Bq8z2yQG;
	Fri, 25 Dec 2026 18:34:16 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798184056;
	cv=none; b=LV9hf5lCCyDZfvKbJRqGdsvx4o9JnKeYX1WUMjAnAcrL+Fv6y1HhhD9kJXjIInJfMDBRnSAAAgIhVq8/p3dlseRBx3qGZTtxN0o+WyNMxNiTT2ypYKtUBlpXbVMLyADGfhvsJ3WIhie99dPHaOdRxx+ZgD0AG55m6v7PPMJPzRPmfdvAOpIjFMI5EXZj3WFbxXnnA+WWcbkqqTuVeKbr+FZpVVa15DIR4z+CyWCPncn8tDCcwmnYp2naB99IfOWTTT26zJfTtbTNeSr9Ibk441UAMH4ht9pRhmk22t0CdxACcOzdHTxbk22nhtT1qTd/I2rfcmnM5r9aAVG9NTH/wg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798184056; c=relaxed/relaxed;
	bh=181GgIes+9MmlX0x4PEMwO+rYdmsgQq4/HHqn4xTY2w=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=bberspYlbUoofTZy3Ua6yuoBrvaFU4C9jEGCSdMdhE9oUJ3fJ/24MrMny8ZaO135ibRqEh5DeUW2fNHNpXw3dUxKIjpVS0XCzF1pTLxwSLUjDldqypQUMmLiduERYyAeqETgoSSASwDhvEJg1U7tlX3AGKPI4g+2f6Gk4doInNpDcpusPwPpkUTZ4CTXsLvFJMNCZpXnVX/ApP64tB6um08C2Dp2jBq/At8/mKWfWIiQZLCK8WTrYpVVRg8Ay2oukeaTMq4qehbznVE9tvxQHoQKZzMUZnGJBQ+eysBaTs0kekt9nUAvUFO3t4qYNAdPa9rVGBHrox949Omhi2vaPQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OHl5I8RC; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OHl5I8RC;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jwctc0BpNz2yMn
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 25 Dec 2026 18:34:15 +1100 (AEDT)
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP41q1T2596642;
	Fri, 25 Dec 2026 07:34:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=181GgIes+9MmlX0x4PEMwO+rYdmsgQq4/HHqn4xTY
	2w=; b=OHl5I8RCDeIRt2FBCJAXzPHSnvy0kmII2q6E+YHMiS7z0EBtaNPXFvadq
	QseX3iQMIjQsAc0qyPUFuWl3K/paN0h0AfqjiV4R3Zfsd0miXQCY+DHibVRf1xmS
	S/ewUgcjg905/FST0agif/i72Rw//HYRwZgpqoCcohtbLxA9MJ3MVDyIYWQ255EU
	6q/GznH67Hh3sEPCLTWB10cmH/J7YvKqWOaHrFC9jvOCVLM71Ta/4P/j6FeMRs/A
	iNHsncKFaODn4aHd8x/SSLadk1Z3AALOJW8PQh7edm9WpTCaeN1xg8VacCU7Smsh
	866v4fraiRID7vQJooGxj/ySCn3xg==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpmhe6q-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 25 Dec 2026 07:34:05 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP44KJZ3688793;
	Fri, 25 Dec 2026 07:34:04 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jr40vr611-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 25 Dec 2026 07:34:04 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BP7Y20T4981588
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 25 Dec 2026 07:34:02 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4E53058063;
	Fri, 25 Dec 2026 07:34:02 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B17DF5805E;
	Fri, 25 Dec 2026 07:33:57 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.87.153.152])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 25 Dec 2026 07:33:57 +0000 (GMT)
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
Subject: [PATCH v3 0/5] powerpc/pseries: Fix CPU NUMA mappings during DLPAR
Date: Fri, 25 Dec 2026 12:58:18 +0530
Message-ID: <20261225072818.125821-7-srikar@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAyOSBTYWx0ZWRfXy5+Pt4O39xkg
 Rwn8r05bR5bWbTQgYE0xTSoa2Wi8rHHmYtggy5YoSqLDdtjI8N2SsiuKHyH7CQaX6ND2N+yfwQD
 1RhphFW6EC3FZWKR1ei6wnoxXj9oREeDEHunlulUIQsCRXLL6aPEbAFu5SM6WB6d3HNJzXu3f02
 6UVYh20rwLBbwEOt1QPhbxhiiwnd8AKK2yryxXmT/WkbwlIHpXvl3IMOiF2tS+nClYw0x67e/3A
 N2pF2Qwc8NC2hQ+HUdelShIwVyYOxBlgxClQQ6WTKZ7kWtVit9ETKMIM8RXIiX+bk7bb5hJqQBW
 Z0idFiyc+/BeRFQAsElXBs09YqqQ8pik8HUdkuDJJYztxhLam5/4rJWYVyMv3FKmvxte/CJVsuJ
 zDBrrFZm/7vqGkxTQiRayOkHySH8gL3az8gD4ROf91JVWgTTdItHDovdp2fiebnjMvNvqC29eHS
 nnqduwp3fXbUjZ+7cKw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAyOSBTYWx0ZWRfX0fNvg2/Csaq0
 A6G1pEU02tk7KGHwjh8pvNL0dBN+v46wNnkI8fBs0gWy5CJJ3V8NPPM0aepMQpW7BcLydy0YycR
 4xB7zVcAsXnk4Pzu5c3LfmzaIrpSMmg=
X-Proofpoint-GUID: 6AtDEdAB0LETuHxWtMWr_FLU5YNgaJ2U
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b2e1c6d cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=unwRPewaJYTGr8R2K98A:9
X-Proofpoint-ORIG-GUID: wZ144tXNBj9J7AtV8xD8j2nD-f31K6pY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612250029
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
 arch/powerpc/platforms/pseries/hotplug-cpu.c | 14 ++++--
 3 files changed, 29 insertions(+), 38 deletions(-)


base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.52.0


