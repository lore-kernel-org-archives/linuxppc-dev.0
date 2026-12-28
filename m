Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F2EA606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 06:39:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FVB7LPow
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyRXJ544bz2ygm;
	Mon, 28 Dec 2026 17:39:44 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798439984;
	cv=none; b=SAtHX59A5SJSb+kbXSwv6ytIoOzKog+5Q2WBIFHDPh2Kh1ZkTn0CRC5wdN2FUTZL/uwtf8noGcYZ6pSycMSksSe2u49cHXfiscm7IHeXaz7xum26Y09iH4Z+1SBvc8zZSRYd7d2sNHY0dGcHRY3LQ4TIZBhzmiyZhqIz6/8ClGeTPsP65Tw53a4negc0rk/8FutpTS6Mi9A22dFrNvdVEFS2vwlsoUGsbYUIeJgkqRaBv4jEfuLLcU0KA8aSF8qy3Z5AkvL81/kgs2MWMkuCCTy+XDrRb0jQbNPzWedi18ijGUvSuxoUydsD/ogrKg1ESFWmzr9OIji1KMbLbCOl2w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798439984; c=relaxed/relaxed;
	bh=QcMirsyDLtYVLklPZICfhjzEdSohhpwaTJaOzvtVCUo=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=ZpxtQJkIqsVfJIMSdoDkdp503bsjUfbU/QX1hBl/adHnm8GGQHx1o1De+gS90YZMEJX4/weUtG8fJLODgODB0avtzl9HJjSq+M52axJPjaXhPIh4A/t1DL8hDrEkIrFU8KFKdxAo+oRLlMn7NdcpEYx4gSi12md61QY4pbcem7Cdu8kpS0Vi9+y8I28q1lgZ9YmF+lA7P0RXodwLb0Iie261ActlNCI/8nUKZgF72pyb0CXXq+Np9IEGSw0TXuA5PkombcODTph0A/EI7hFADvnvcJz4c/5xbjCRZFFMKpknf9rZL9SrdVGG8Og0hzFuy43fDvk06z/6/dogl6jOSw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FVB7LPow; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FVB7LPow;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyRXH41Dxz2xg9
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 17:39:42 +1100 (AEDT)
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS40OHg2460055;
	Mon, 28 Dec 2026 06:39:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=QcMirsyDLtYVLklPZICfhjzEdSohhpwaTJaOzvtVC
	Uo=; b=FVB7LPow+o9QF4hA6XwrAMFg17Tn8wKTtgdkIYnmBjCRkYuJrL1Lyws6L
	PRtl4pvSrxdAI4YQzqIOifhE/h6XAwepakG3OowOuiL6NsGA0n2iKeeDh7IOSFRP
	LJySKwRCTBPR/z5W1d4arU0rxCw29wlWujTb8OSHxi48LslXCir5n6VNBy/PtBOQ
	rduHtjFgWe2aQAwvuxVMl8hJiglOwOky6cmV0+gU1qHKZ+Q38aoO2FMS/PeibGYg
	labzj3jQg4tcN22eXgJIEkE0zIU+mivPat9f9rFiJPnVmJr+/tMyld7h0XhBpGgV
	kZ0At7kOD0X1WNR4OMW8JEnRcprZQ==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt58qwmpa-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 06:39:25 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3nNl03949644;
	Mon, 28 Dec 2026 06:39:25 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jtt4fuckf-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 06:39:25 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BS6dObq27984400
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 28 Dec 2026 06:39:24 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 515B658056;
	Mon, 28 Dec 2026 06:39:24 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 81AA658052;
	Mon, 28 Dec 2026 06:39:16 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.52.181])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 28 Dec 2026 06:39:15 +0000 (GMT)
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
Subject: [PATCH v5 0/6] powerpc/pseries: Fix CPU NUMA mappings during DLPAR
Date: Mon, 28 Dec 2026 12:08:28 +0530
Message-ID: <20261228063829.755914-8-srikar@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyNCBTYWx0ZWRfX4bZ+95LsFqfJ
 cVxhgtb8wCg4A52g9of3s3iFkOud0+NAusa7IyVOv9jUiue9nl6bmu2oywFYXlMWIWMh10xhs4L
 pazWHD/DPCUhQaEDjmkrupu8XnVrqHnke0KTY4aBOXvFhuhrz3sJ+Fk4b8YBNaeS/u47bAUWrwH
 bMapvkHkkHjZd+UDUXzi2Zw3+nHL8N07//fC3dXRkklsffv871SmPipXrbuzfqG9SuOEDcrPZC8
 O9ydKa9jcKUGanSeadac7Zol4tbDlh3hUq1ih5FkzVpyBjanBlBjqO4pjr696fdKfnA5sGIgFPe
 Smr9hR4wMvVH5evp4+MRrn2e50qs2AhXJJxcizB8Bc+VMNucwLp/QAxbVqT27t95bq7zj72e30h
 pkf1vIriQBTEPYYXoYjmyk5d+hV4r+ofiUvmXKHdUg+YINfXKu85lgTrdKAF5WjppfXBbawl1HF
 fInhEjJA4Cs29xkJkIQ==
X-Authority-Analysis: v=2.4 cv=IuSL47/g c=1 sm=1 tr=0 ts=6b32041e cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=QLDAUNwiwVqcbF3jM6sA:9
X-Proofpoint-GUID: dFH3jO689O3RXA3u5AINEx_9kCBruNw_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyNCBTYWx0ZWRfX9Nm/3wXGu4Hr
 BoMreBS4jDM1sJkiLqGjcPxwOFCoq4XSCoTBA7k6xGHurSdrILly6xdImxilRVpVIyf53GvhjNZ
 IrW80qJafLryZ+zs0d/l1nkqI0sNzQY=
X-Proofpoint-ORIG-GUID: K1swkajsr9o5VZIiViM0ouEWYffqmRXm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0
 spamscore=0 impostorscore=0 bulkscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280024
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

  1. Validate interrupt-server properties.
  2. Reuse vphn_get_nid() in the existing NUMA lookup helper.
  3. Separate NUMA node determination from assignment.
  4. Allow VPHN lookups using hardware thread IDs.
  5. Avoid repeated VPHN lookups during DLPAR CPU online.
  6. Establish CPU-to-node mappings during processor addition.

The existing DLPAR CPU online path already updates cpu_to_node()
before calling device_online(), without explicitly updating CPU/node
sysfs links. This series moves NUMA mapping initialization to
processor-add time, including for threads that remain offline, but
does not modify the existing CPU/node sysfs-link handling.

Changes since v4:
- Validate CPU nodes and reject empty interrupt-server properties,
  preserving the existing error behavior in the processor-add path.
- Initialize the NUMA CPU lookup table when CPUs become present.

Changes since v3:
- Validate interrupt-server properties before accessing their first
  entry, preserving existing return-value behavior.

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

v4: https://lore.kernel.org/all/20261226022815.250406-7-srikar@linux.ibm.com
v3: https://lore.kernel.org/all/20261225072818.125821-7-srikar@linux.ibm.com
v2: https://lore.kernel.org/all/20261218053844.698175-4-srikar@linux.ibm.com
v1: https://lore.kernel.org/all/20261012155549.557256-2-srikar@linux.ibm.com

Srikar Dronamraju (6):
  powerpc/pseries: Validate CPU nodes during DLPAR operations
  powerpc/numa: Use vphn_get_nid() in find_and_update_cpu_nid()
  powerpc/numa: Separate NUMA node lookup from assignment
  powerpc/numa: Support hardware IDs in VPHN lookups
  powerpc/pseries: Avoid repeated VPHN lookups during DLPAR CPU online
  powerpc/pseries: Assign NUMA nodes when CPUs become present

 arch/powerpc/include/asm/topology.h          |  4 +-
 arch/powerpc/mm/numa.c                       | 49 +++++++-------------
 arch/powerpc/platforms/pseries/hotplug-cpu.c | 39 ++++++++++++++--
 3 files changed, 54 insertions(+), 38 deletions(-)


base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.52.0


