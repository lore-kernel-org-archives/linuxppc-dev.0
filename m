Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C84606A32D
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 09:30:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qW0EsDog
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkrCx4P8pz2yjV;
	Wed, 09 Dec 2026 20:30:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796808621;
	cv=none; b=cTEOZ8msEj5wkkNaPADiGHhrFNwy4iVmM7+xdBuCWRn8WYoxZSnIatsLhdlnIKmStoVnLcHAU2U3MAoLmcStSGpW6W0UY4QJv487OloFNlmFhjPtXEjfrnqw1+JxlKUrqNvpQaGd/3BpAAVzCxLfrwi5dZTp9IDgNu45Bqzh8XeUMCvNITdr+ghRwQYM3uDsce1ISdUwe3l9OCLeEFkm956Ba/xdIfTk27ukT5smTq5DOSSLokMJxsMvpbaZJO4kWPLdvGtVTrH4hWxHyrF/iYUhF6gopRJNc9CNOOAlbbf6grIkPq6/S148CDZmdmq3O2b+zkJ+alPGqI9z2wXwgg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796808621; c=relaxed/relaxed;
	bh=dizFi4aax5AJa0RI3lH97hIy4WJqrduXTuXomkNapjM=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=XZqUdRPu19cQqtT0H04oftiiXnKPEJLSM/bx0TJv5WgCkPE1HxV8tvWEXx2MJpfcQsYvRLyZy8O8pxXE/5AZnTYA3VXDGm5UtlrGitVsl0a7C6omFOma0EmNNX5WFQPCuUaGRKs2v17P+NjY4A99naD85qvDrduAZieNMpWn7zSm9Zmn9ftKR+E/xhzS9LPEG0YtRkExkFlmSwbtPtmelSS10Aof52MHOVTm6cg+zgSG31iiMzClP3Rr45PKmDe6uh/faX/AtFd4MUtg+3n1l+9otKfeiH3taRcrirgGICtBkGou/0sZdv9bgITzoTRaSKTCE2vt70K6Rix1nTa0GA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qW0EsDog; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qW0EsDog;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkrCw6Cxyz2y7W
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 20:30:20 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B980ld81905409;
	Wed, 9 Dec 2026 09:29:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=dizFi4aax5AJa0RI3lH97hIy4WJqrduXTuXomkNap
	jM=; b=qW0EsDogym+x2BKAGmncGkkp8dbz6u9glA454rlOc54N7f+S01G/k+ali
	gqfMLDIOs+U2o7Xs015nKYxu9jt3QTN7qVtF3zyaL88PgBAV/5Uq6XL3LbPFG2/J
	58TUMYWc4yY4U7PzVjgZz91l548jMYRgTd2v9+GtA1dGI1EPkeWxEfrUVDh/KchU
	Xi8ZqXqV/XKzK140XJCwsuOV7hGXVdi5qHYWHE6+GWZESIP08gLQfHZlsqTzGczM
	h0NyuA16hZA/KITF3a0JIUPecd/syY2WXlizLphsZrNr1W7CaINB7DBAWilad1u1
	rItEvOzdqaeqby1LYksNxJ+XRMPlg==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7qru1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 09:29:33 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97YieA1084981;
	Wed, 9 Dec 2026 09:29:33 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jeftjma1y-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 09:29:33 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B99Scdt27656814
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 09:28:38 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 786F158068;
	Wed,  9 Dec 2026 09:29:31 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0E2F85805C;
	Wed,  9 Dec 2026 09:29:24 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.34.27])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 09:29:23 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>,
        Pasha Tatashin <pasha.tatashin@soleen.com>,
        Pratyush Yadav <pratyush@kernel.org>,
        Dave Young <ruirui.yang@linux.dev>,
        Hari Bathini <hbathini@linux.ibm.com>,
        Sourabh Jain <sourabhjain@linux.ibm.com>
Cc: Srikar Dronamraju <srikar@linux.ibm.com>,
        Chris Down <chris@chrisdown.name>, linux-kernel@vger.kernel.org,
        kexec@lists.infradead.org
Subject: [PATCH v2 0/5] powerpc/kexec: Preserve /cpus node ordering on kexec and CPU hotplug
Date: Wed,  9 Dec 2026 14:58:36 +0530
Message-ID: <20261209092837.707973-7-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX5eP+oIZMvvEY
 cM0v0rpBItELxIuAHgXOj7gdJrGpKw1V1igMLjK+iXEYKp6nVv9Hddaw5HXAXUUHs/oa3J+S6vV
 /mzyPmynTBuljnoC5b5SH0XOCSt5gf9Hy38ZLU0oFzGCrjs+6BFytTMYrBSp+LCclGEGBuvRjIj
 GGPuUgvcP2+iUdRN6I/pDzow/1cAnA6PO778rHUldMNT1LsQwooK2/fyjAGDR7hv8P1SGLNtxmE
 DSmU/qDQyEJF02CJMV0dEO2CTXkooeiu0VkgStGzWM/B5F8n3nCmNeaL1u7t1J13KAF2s0q/xfH
 J/GNKwFF50Ps0D0hQ27Ts2RXl0a+iPHm83iZ9heFffH9TwM1HgckyXehe49ttEwAF0TeDn/M9cG
 0U8yblRvTnKKt9NnLjggi5iHmp9NZ8RsMXbhJBCUY6ou1CoPzdsm99N+AjFXl1h2LUCFeR5+F/T
 lzqedgE931G+lfflHHQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfXxkhcjpG820cb
 sCEb0RY/waYYgLzeQJUPDG/H3HAxlTHuUUYqIvomVY8U787NwxllINmeeIj6e6p1Akd8Wy0vrIn
 6vTgE4g6UOBg2wP9RgmzW81cGHc9tpk=
X-Proofpoint-GUID: 6KF8HDitV45PTcFZ-Er70yNoLFvNuNA6
X-Proofpoint-ORIG-GUID: PFXPqycuTMhcgVk0ewxOcB0VRGbXCiVW
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b191f7e cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=TjuPn-KrJM2HqDsiq60A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1011 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090032
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 64-bit PowerPC platforms (both pseries and PowerNV), building and
updating the kexec/kdump Flattened Device Tree (FDT) currently ends up
reversing the order of CPU subnodes under /cpus. During kexec_file_load
(kexec -s), update_cpus_node() deletes every CPU subnode under /cpus and
re-adds them sequentially from the live device tree. Because
fdt_add_subnode() inserts each new subnode at the head of the parent's
child list, rebuilding /cpus this way reverses the order of all CPU nodes
in the FDT. Furthermore, DLPAR CPU add/remove operations prepend newly
attached CPU nodes to the head of the live /cpus child list.

On both PowerVM (pseries) and OPAL (PowerNV), firmware populates /cpus
subnodes in ascending hardware CPU ID order at boot, and
smp_setup_cpu_maps() assigns logical CPU numbers by walking /cpus in
device-tree order. When the kexec or kdump kernel subsequently boots from
a reversed or reordered FDT, logical CPU numbering and NUMA node
mappings end up inverted or shifted.

For example, on a 12-core (96-CPU) system across 3 NUMA nodes:

At initial boot (and with this series):
  # lscpu | grep NUMA
  NUMA node(s):                            3
  NUMA node0 CPU(s):                       0-55
  NUMA node2 CPU(s):                       56-63
  NUMA node3 CPU(s):                       64-95

With kexec -s before this series:
  # lscpu | grep NUMA
  NUMA node(s):                            3
  NUMA node0 CPU(s):                       40-95
  NUMA node2 CPU(s):                       32-39
  NUMA node3 CPU(s):                       0-31

Additionally, update_crash_fdt() in crash.c was previously triggered from
arch_crash_handle_hotplug_event() on KEXEC_CRASH_HP_ADD_CPU /
KEXEC_CRASH_HP_REMOVE_CPU notifications. Those generic notifications
fire on logical CPU online/offline transitions, which do not alter the
/cpus entries in the device tree. FDT /cpus nodes only change when CPU
cores are added to or removed from the partition via DLPAR
(pseries_add_processor() and pseries_remove_processor()).

This series fixes both issues by:
1. Adding a generic crash_update_fdt() helper and arch_crash_update_fdt()
   hook in crash_core under crash_hotplug_lock() and kexec_trylock().
2. Implementing incremental per-CPU FDT node addition/removal helpers
   (add_cpu_node_fdt() / remove_cpu_node_fdt()) and
   arch_crash_update_fdt() in arch/powerpc/kexec/core_64.c.
3. Invoking crash_update_fdt() from pseries_add_processor() and
   pseries_remove_processor() on DLPAR CPU core add/remove events.
4. Removing the obsolete update_crash_fdt() path from crash.c and making
   logical CPU online/offline events a no-op for the crash FDT.
5. Updating update_cpus_node() (used during kexec_file_load FDT setup on
   both pseries and PowerNV) to sort the live /cpus CPU nodes by base
   hardware CPU ID in descending order before inserting them via
   add_cpu_node_fdt(), ensuring fdt_add_subnode() places them in
   ascending order matching initial boot.

Changes since v1:
- Retried kexec_trylock() in crash_update_fdt() while !kexec_in_progress
  so concurrent kexec_load, kexec_file_load, or memory size queries do
  not drop FDT updates, simplified the hotplug check to
  !image->hotplug_support, and added kernel-doc comments on
  crash_update_fdt() and arch_crash_update_fdt().
- Added a static inline crash_update_fdt() stub to the !CONFIG_KEXEC_CORE
  section of include/linux/kexec.h and placed the declaration/stub
  outside #ifdef CONFIG_CRASH_DUMP in include/linux/crash_core.h.
- Validated FDT segment bounds (sizeof(struct fdt_header) and
  fdt_totalsize()) in get_fdt_index(), checked specifically for
  -FDT_ERR_NOTFOUND in add_cpu_node_fdt() and remove_cpu_node_fdt(),
  and wrapped the in-place FDT update in arch_crash_update_fdt() with
  xchg(&kexec_crash_image, NULL) / xchg(&kexec_crash_image, image) to
  protect lockless panic-path readers.
- Included <linux/kexec.h> before <linux/crash_core.h> (alongside
  <asm/kexec.h>) in hotplug-cpu.c, and moved crash_update_fdt(&arg)
  before cpu_maps_update_done() in pseries_remove_processor().
- Dropped the unused <linux/libfdt.h> include and added an inline
  comment explaining why CPU hotplug actions are skipped in
  arch_crash_handle_hotplug_event().
- Minimized unrelated line rewraps and declaration diffs in
  update_cpus_node(), and documented reusing add_cpu_node_fdt().


Srikar Dronamraju (5):
  crash: Add crash_update_fdt() helper for architecture FDT updates
  powerpc/kexec: Implement arch_crash_update_fdt() with per-CPU FDT
    helpers
  powerpc/pseries: Update crash FDT on DLPAR CPU add/remove
  powerpc/crash: Remove obsolete update_crash_fdt()
  powerpc/kexec: Avoid reversing /cpus nodes in update_cpus_node()

 arch/powerpc/include/asm/kexec.h             |  13 +
 arch/powerpc/kexec/core_64.c                 | 237 +++++++++++++++++--
 arch/powerpc/kexec/crash.c                   |  77 +-----
 arch/powerpc/platforms/pseries/hotplug-cpu.c |  10 +
 include/linux/crash_core.h                   |  29 +++
 include/linux/kexec.h                        |   1 +
 kernel/crash_core.c                          |  41 ++++
 7 files changed, 320 insertions(+), 88 deletions(-)

-- 
2.52.0


