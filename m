Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFC08606A31F
	for <linuxppc-dev@archiver.kernel.org>; Wed, 30 Dec 2026 10:50:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WS1Pjz9r
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzn07524Mz2ySb;
	Wed, 30 Dec 2026 21:49:59 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798627799;
	cv=none; b=daUgrIA1CLdq5dKyqx7YwJXU76gZxzf6ij95uwXbssuUgpAeaK6mwtSf++2XIJ+celz1jIQlnC8JoXaGzS85p82gCvmTHZmMEjNAkMGQ4j0FKPiJEkAAHV73Pike6QJAwVESXTmJgdoeYvAQQIbPLSKW0adhTcJjpfTcYqo2IlLuB45Q4VeYw95+R1vMF5g42vivqnkdd9Z9Ugr7GrSaiinN5UL0zpH9mH3k7hJC8VhOFJJ5NXAFmP2aU1auSrW3QAAbbxUDNXy0q/9uSxCeZV9mZ4MyaObJxyDYVAoZhn+ko0stDd++H8FcQ0OhMmzJfPMx6h9JjXjTGtCg4hl/Xw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798627799; c=relaxed/relaxed;
	bh=KAKxZDsRopbeyjcy9VZXchfE/5gZTGwoWkktevKkvMM=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=V6anC0jlZYr9SVq2DH5exiU+mVEfJD3mUNFLWPazWR2CQQ2u5SH7qmHaIGDhuFuY73xeQT2jWT9/ZKP9MqL7D6H1gui9wrIzXTWPb528bR+rb4+WFuXVCufH3X3PolVy8pKsZ4TVOU49WWUpZH+dWW4oegC20Y/yHcO1OGD6JeUkLxjaZND+NfUQcTH0wSXwEz0o1cUDQE9j+4ke0+Rcp+5/UaPuX8sRbNEgNbXYL6Ecz1zGBZEBe9FC/4uCB9PB41aLC1clxFhT9SgDXpcH3M0GgLxAynoZzLfrKjqGbxBW3vdXVCzLnbMnrkks8FEQuCFi5/FcpClir16xsTP/mg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WS1Pjz9r; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sourabhjain@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WS1Pjz9r;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sourabhjain@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzn061grTz2ySJ
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 30 Dec 2026 21:49:57 +1100 (AEDT)
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUA0QXC2142514;
	Wed, 30 Dec 2026 10:49:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=KAKxZDsRopbeyjcy9VZXchfE/5gZTGwoWkktevKkv
	MM=; b=WS1Pjz9r/SL7g6N7DPfLsc2leEcSiOvlp2Tbf2X9+Qdmf9NExf1mJjtiI
	4xnvzs5a6tq8QXI/LBLG27qI00LrHudTRAyTc3jl3Pl9M6f5EpRvHxzgjSulZUBe
	0Py5gyWozhyv9D/oBpDS9utwSzPyrLsCG2pORVRbZKm/gE1COyHW9VMQByoK0yF8
	fxkOYdaZ1AxjRdyBiHmYGS7mESJZxts48S0O72DWkMudehsso5p2WQT5+Dz6DBra
	q6bcZSijzWLZEXVqH2aNrBGO/9bF/cSNvIm8MpbxlUCzNWGR0fIuNYx/OIJ3r6oj
	h+yZcn0iUH4oB8eUGZGbFaTBlAqIw==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt57uwca2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 10:49:43 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU9nUWa1206015;
	Wed, 30 Dec 2026 10:49:42 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jtsdgu5yr-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 10:49:42 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BUAnf8Y15794892
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 30 Dec 2026 10:49:41 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 85F315805D;
	Wed, 30 Dec 2026 10:49:41 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1CE3958057;
	Wed, 30 Dec 2026 10:49:36 +0000 (GMT)
Received: from li-4f5ba44c-27d4-11b2-a85c-a08f5b49eada.ibm.com.domain.name (unknown [9.43.51.179])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 30 Dec 2026 10:49:35 +0000 (GMT)
From: Sourabh Jain <sourabhjain@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
        ritesh.list@gmail.com, sshegde@linux.ibm.com
Cc: npiggin@gmail.com, chleroy@kernel.org, shivangu@linux.ibm.com,
        hbathini@linux.ibm.com, adityag@linux.ibm.com, venkat88@linux.ibm.com,
        stable@vger.kernel.org, tasmiya@linux.ibm.com,
        kexec@lists.infradead.org, Sourabh Jain <sourabhjain@linux.ibm.com>
Subject: [PATCH 0/1] powerpc: Fix usable-memory parsing for skipped LMBs
Date: Wed, 30 Dec 2026 16:19:21 +0530
Message-ID: <20261230104923.929019-1-sourabhjain@linux.ibm.com>
X-Mailer: git-send-email 2.98.0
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
X-Proofpoint-ORIG-GUID: QARLO-3fV30l9PC5xuZXJ-0fWKQ76hCF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzOSBTYWx0ZWRfXxpX0fUBKKPiX
 zylvDPLKOlWjHGMULKobH2CiAowXVIxS1VWqWrlrABOn1FhYlI6noUVs3CwiiFL7Y3fuvLI+LS8
 26mwTqc1Ar5i2EeuaH9Wf/UBBDo0wYw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzOSBTYWx0ZWRfX1vtQqHNuPf76
 5LceJpzbFu7leUSSf8rjULNXxByXPN0NU7/XPpGmn4fg8VRIqXnIM64E/HUKZqCXCtjy9UMLxAK
 m8oFQ0hmiRSJ+CxACFpGj3H2z9dt6qYh/Z/DtptPmVketgtwSjHnMgkRybDSJmjf7ZBVthIdT53
 jkA8PWwMJrX6lKBaSovvwiTRdnG6TTJngYEFXbKWPxaPI9cfhlQzG7vO7rtMRuwZdRL4bGj71tF
 gaUikx9uYefbaAaEXYyr3j75TWIyH777I7fjlrWqWGL6Lr3LaBQzX508FyfeeNrbtjMd220QrKn
 KpQuiZ4JrMpvj9loQUQlLwLbNwiPvgfcUFNbgqQHs0eb31vbM0XtKZaXK3+qlBAKo6FPiYzEd1B
 d+G8kdlMreEVqtEJa4VBdFJ0ehk1wBKwyOYb7l+reBAe6AIefrGpwE+QiRVtKJLgJeWk4NzR7Hr
 H8Xa488HY9LXXTKcKtA==
X-Authority-Analysis: v=2.4 cv=bvTZl0ai c=1 sm=1 tr=0 ts=6b34e1c7 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=Qexa0CHsUAPuBl6EGLEA:9
X-Proofpoint-GUID: 2jRnL-jrB8i-fpM7URLdh5sh3jEOpUs0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_02,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 impostorscore=0
 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300039
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In a kexec/kdump kernel, the device tree property
linux,drconf-usable-memory specifies which memory regions the second
kernel is allowed to use. It maintains a 1:1 positional mapping with
the Logical Memory Blocks (LMBs) represented in ibm,dynamic-memory or
ibm,dynamic-memory-v2: for every LMB, there is a corresponding entry
consisting of a counter 'p' followed by 'p' (base, size) pairs (where
p = 0 if the LMB has no usable memory).

Both early_init_drmem_lmb() and numa_setup_drmem_lmb() iterate over
the LMBs sequentially while advancing a shared 'usm' cursor through
linux,drconf-usable-memory. Currently, both functions check the LMB
flags (DRCONF_MEM_RESERVED or !DRCONF_MEM_ASSIGNED) and return early
before reading the counter 'p' or advancing 'usm'.

When an unassigned or reserved LMB is skipped (such as a gap in
hotpluggable memory slots), 'usm' stays pointing at the skipped LMB's
entry. Every subsequent LMB then reads the (base, size) ranges
belonging to an earlier LMB instead of its own, pairing the earlier
LMB's address range with the current LMB's properties:

1. In early_init_drmem_lmb(), a later hotplugged LMB applies its own
   MEMBLOCK_HOTPLUG flag to an earlier memory range, splitting
   contiguous kdump memory into separate regions and causing
   radix_init_pgtable() to panic during boot.
2. In numa_setup_drmem_lmb(), a later LMB on a different NUMA node
   assigns an earlier memory range to its own NUMA node via
   memblock_set_node().

This patch updates both functions to read the range count before
checking the LMB flags, and to advance 'usm' past any (base, size)
pairs when an LMB is skipped.

Steps to Reproduce
==================

Note:
- Compile the kernel with CONFIG_PPC_EARLY_DEBUG=y (and
  CONFIG_PPC_EARLY_DEBUG_LPAR=y for pseries) to see the early console
  panic output during the kdump boot failure; otherwise the kdump kernel
  will appear to hang silently after the first kernel panics.
- Pass `memblock=debug` on the kernel command line for both the first
  and second (kdump) kernels to dump the MEMBLOCK configuration logs.

1. Kdump early boot panic (early_init_drmem_lmb)
================================================
a) Boot a KVM pseries guest with `crashkernel=512M memblock=debug` and
   a hotplug DIMM:

   qemu-system-ppc64 -machine pseries -m 10G,maxmem=12G,slots=8 \
       -smp 24 -object memory-backend-ram,id=dimm1,size=512M \
       -device pc-dimm,id=dimm1,memdev=dimm1 \
       -drive file=<disk.qcow2>,if=virtio -nographic --enable-kvm

b) Trigger a kdump crash (`echo c > /proc/sysrq-trigger`) with
   `memblock=debug` passed to the kdump kernel.

c) Without the fix, the first memblock region is wrongly marked with
   MEMBLOCK_HOTPLUG (flags: 0x1), splitting 0x0-0x3fffffff into two
   regions and panicking in radix_init_pgtable().

2. NUMA node misassignment in kdump (numa_setup_drmem_lmb)
==========================================================
a) Boot a 2-node KVM pseries guest with `crashkernel=512M memblock=debug`
   and a 512M hotplug DIMM on node 1 placed after an unassigned LMB gap:

   qemu-system-ppc64 -machine pseries -m 4G,maxmem=5G,slots=2 \
       -smp 24 \
       -object memory-backend-ram,id=ram0,size=2G \
       -object memory-backend-ram,id=ram1,size=2G \
       -numa node,nodeid=0,cpus=0-11,memdev=ram0 \
       -numa node,nodeid=1,cpus=12-23,memdev=ram1 \
       -object memory-backend-ram,id=dimm1,size=512M \
       -device pc-dimm,id=dimm1,memdev=dimm1,node=1,addr=0x110000000 \
       -drive file=<disk.qcow2>,if=virtio -nographic --enable-kvm

b) Trigger a kdump crash (`echo c > /proc/sysrq-trigger`) with
   `memblock=debug` passed to the kdump kernel.

First kernel MEMBLOCK configuration (0x0-0x7fffffff is on node 0):

MEMBLOCK configuration:
 memory size = 0x0000000120000000 reserved size = 0x0000000039ec2bd0
 memory.cnt  = 0x3
 memory[0x0] [0x0000000000000000-0x000000007fffffff], 0x0000000080000000 bytes on node 0 flags: 0x0
 memory[0x1] [0x0000000080000000-0x00000000ffffffff], 0x0000000080000000 bytes on node 1 flags: 0x0
 memory[0x2] [0x0000000110000000-0x000000012fffffff], 0x0000000020000000 bytes on node 1 flags: 0x1

Kdump kernel MEMBLOCK configuration without the fix (the last two LMBs
from dimm1 on node 1 read the entries of the first two LMBs and
wrongly assign 0x0-0x1fffffff to node 1):

MEMBLOCK configuration:
 memory size = 0x0000000040000000 reserved size = 0x000000002a223441
 memory.cnt  = 0x2
 memory[0x0] [0x0000000000000000-0x000000001fffffff], 0x0000000020000000 bytes on node 1 flags: 0x0
 memory[0x1] [0x0000000020000000-0x000000003fffffff], 0x0000000020000000 bytes on node 0 flags: 0x0

With this patch applied, 0x0-0x3fffffff in the kdump kernel is
properly assigned to node 0.

Sourabh Jain (1):
  powerpc: Fix usable-memory parsing for skipped LMBs

 arch/powerpc/kernel/prom.c | 32 +++++++++++++++++---------------
 arch/powerpc/mm/numa.c     | 33 +++++++++++++++++++++------------
 2 files changed, 38 insertions(+), 27 deletions(-)

-- 
2.98.0


