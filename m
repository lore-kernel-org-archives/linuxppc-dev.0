Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F0D606A31F
	for <linuxppc-dev@archiver.kernel.org>; Sat, 26 Dec 2026 01:42:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=n1TC59ln
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jx52b3g3nz30VQ;
	Sat, 26 Dec 2026 12:42:47 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798249367;
	cv=none; b=EcBjByYqmbTvn2Hcwnu63/Q6SSQFBM+5iYUm3CVfwDjlJ3eTx5AlwgbPoQg187Ep4b32IeL7WlyCNmVERPl8bX4ZNdgGAhkDrrk7tmC/054s59oqU3B29b99mzfVrlTxYbyEhcLF7TNp2GPBoASGOBuKDevf8ToHn3j54pgUH7nu64uPL10HizgL/QvTREl3vjFCnFScWs3F1HkoKXjpnNi9im6W/ZSZB91vQSXeyItB/h2fT/MIQb+t4oC1SLR5IWe7yxWxdBCVXRY18Yu8ZcIcca8AgCug42ODBlqM/NcBqMT89/EC8Ah71VT6zu0eBJcPSh0r7f0S4yqhAJvOEA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798249367; c=relaxed/relaxed;
	bh=tXmCS3xk2i/tvUSARUX/ZuvSRVakyWDZsfeOENUo0pg=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=mdU1oNhsyD6fF4IcYsWUiC5SCx+ONkr1yOm1qkS7EM2GT1fCEiCeUAnf2hFW1JHZo4PVIkWeOs4C3EgAVneO8B/P0Q50jsCr0gYeC8INqvQQULXHHUg/qxljtejh56l0ZkVXfYZBV4I8OIdOCSupiJ8mLONcZq+QR9+jwreKRelvz8tYXjivjYWcCYhxqhOSBTsYvuRE9HgUAHmcz38lH5KMwNyBuvpiWeJsQlVZwhUf7KAMfcbidCM4+URareFgJFgJ7lqMm0yhrOnIzVXKWemnn1kEbGo8QfKppB7enrgDq3Pw0vaVLuV+5jS2obNskaUtyyg45DxoEKKom9RwqA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=n1TC59ln; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=n1TC59ln;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jx52Z2647z2yS4
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 26 Dec 2026 12:42:45 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQ0Pqw42428065;
	Sat, 26 Dec 2026 01:42:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=tXmCS3xk2i/tvUSARUX/ZuvSRVakyWDZsfeOENUo0
	pg=; b=n1TC59lnkdYOUghKwl9UEb7aQldEATnLfiVZkvCrFUu9Wqj78/AiQKwdL
	rrDD1ogteQnErIx1Z83Zlia/ZxUpaanuMT02dcW7uT2325VZbyjT6eqPjrd6OLWL
	ufONzVHXas/RkKna3z9b/FDxbDVuJt9nBUrw3XiEXqrI1xLDufXI5+cfBPe1z+rW
	+PRaKA+WyUw38BcpystmsVGyU40gDNzgfPr9Co2dWATs4iDk0nbWjQUG2OtESu1W
	nQ3/lKhTH2U7ngOeNX8oPzG2KAsXi9Qe7OcEC+U/iDb6kjdUKUUCEMpeP5ClIaYn
	/ILgEvu7mdMTocjtuV+9GyqDO6OjQ==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt30hg4jg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 26 Dec 2026 01:42:11 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPNnNcf2961204;
	Sat, 26 Dec 2026 01:42:11 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4js4r5n1q7-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sat, 26 Dec 2026 01:42:11 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BQ1g9e122086328
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sat, 26 Dec 2026 01:42:10 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A026D5806D;
	Sat, 26 Dec 2026 01:42:09 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A29DE58068;
	Sat, 26 Dec 2026 01:42:01 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.50.205])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Sat, 26 Dec 2026 01:42:01 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Andrew Morton <akpm@linux-foundation.org>,
        Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>,
        Pasha Tatashin <pasha.tatashin@soleen.com>,
        Pratyush Yadav <pratyush@kernel.org>,
        Sourabh Jain <sourabhjain@linux.ibm.com>,
        Hari Bathini <hbathini@linux.ibm.com>
Cc: Anushree Mathur <anushree.mathur@linux.ibm.com>,
        Shivang Upadhyay <shivangu@linux.ibm.com>,
        Jinjie Ruan <ruanjinjie@huawei.com>,
        Srikar Dronamraju <srikar@linux.ibm.com>, kexec@lists.infradead.org
Subject: [PATCH v5 0/5] powerpc/kexec: Preserve /cpus node ordering on kexec and CPU hotplug
Date: Sat, 26 Dec 2026 07:10:59 +0530
Message-ID: <20261226014100.240260-7-srikar@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDAwNSBTYWx0ZWRfX0SSggO2yYhE5
 K6fnHPr3yYgPxUJWtF7tGMgEyfsKfeXtNR7hGwNUgP6BGKwQ3Xl0LFgIKLgpS4gXkV1EyI2d3/6
 YPqPNO5ezGVF8aJb4aecsOU7Jmer9Tg=
X-Proofpoint-GUID: vRDWQ4-uUJyznRwqTopHdT6L8X7-u7jr
X-Proofpoint-ORIG-GUID: jZSmzYpLY2GfEJGVpdT2FgpZ_1DlOYgk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDAwNSBTYWx0ZWRfX6uYt638ddhX8
 zQAWPfbcK6I/KitdgiB2NJ6+F0CqGKxO/QgnKVI5StYg4s1PKamKwN8uHAbX6dOHD/s1sn+25LO
 SXH0MNooIYPR23d2z/iFK5nzwXtVJ7fqH6TkH38BJ6X2OHJbBeBIagkJcopIYPbklcBPvVWHL9x
 4DBWZjrIXrDaMmAZFKutCS4d7KEAXDMK0NkUOtOEFZL21d3EShrzHoH2dP1GNRX56KfwNazF/E7
 iCEhHS/DEffU+wLwRh6gM3nyHcmKxV9a+yCzIMLgyzS+ZFnXVXcKoXEbCDVt/ZsbQ6lgBeOKOxC
 /FAlPK6ZsF6RLc5yYIklB3e9pkhup7efefXul+q/Sq+lVM6NRmbuMyuXEjhrRNnjTQrGWulfiYH
 6sjmuv89/PomsfnHctuXgm7jDxrcrXDH1N66HwIEIzrCqV8elidcBpIcOi5jIJU+ZfjlV7BRE0B
 gAJN1WgTejlGFcP4JJw==
X-Authority-Analysis: v=2.4 cv=ScFi5fRu c=1 sm=1 tr=0 ts=6b2f1b74 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=0RpqKcIK2qVLkPEGsFkA:9 a=O8hF6Hzn-FEA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_07,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260005
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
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
1. Adding a generic crash_update_hotplug() helper and ppc_crash_update_fdt()
   hook in crash_core under crash_hotplug_lock() and kexec_trylock().
2. Implementing incremental per-CPU FDT node addition/removal helpers
   (add_cpu_node_fdt() / remove_cpu_node_fdt()) and
   ppc_crash_update_fdt() in arch/powerpc/kexec/core_64.c.
3. Invoking crash_update_hotplug() from pseries_add_processor() and
   pseries_remove_processor() on DLPAR CPU core add/remove events.
4. Removing the obsolete update_crash_fdt() path from crash.c and making
   logical CPU online/offline events a no-op for the crash FDT.
5. Updating update_cpus_node() (used during kexec_file_load FDT setup on
   both pseries and PowerNV) to sort the live /cpus CPU nodes by base
   hardware CPU ID in descending order before inserting them via
   add_cpu_node_fdt(), ensuring fdt_add_subnode() places them in
   ascending order matching initial boot.

Changes since v4:
- Use WRITE_ONCE() when setting kexec_in_progress in kernel_kexec()
  to match the lockless READ_ONCE() accesses in crash_update_hotplug()
  and address the potential data race under CONFIG_KCSAN_STRICT.
- Document that add_cpu_node_fdt() and remove_cpu_node_fdt() return
  negative libfdt error codes rather than Linux errno values.
- Clarify the best-effort nature of crash_update_hotplug(): bounded
  retries avoid indefinitely stalling hotplug operations, while
  skipping an update is safer than modifying the crash image without
  proper synchronization.
- Document that skipped DLPAR updates may leave the crash FDT stale,
  with full reconciliation deferred to a follow-up change.
- Add Tested-by tags from Samir M.

Changes since v3:
v3: https://lore.kernel.org/all/20261214042153.1520534-7-srikar@linux.ibm.com
- Documented caller preconditions and locking expectations on
  ppc_crash_update_fdt() in arch/powerpc/kexec/core_64.c.
- Guarded update_cpus_node() with CONFIG_KEXEC_FILE instead of
  CONFIG_KEXEC_FILE || CONFIG_CRASH_DUMP, and placed add_node_props()
  under CONFIG_KEXEC_FILE || CONFIG_CRASH_HOTPLUG.
- Rebased to powerpc/next to handle a recent merge.

Changes since v2:
v2: https://lore.kernel.org/all/20261209092837.707973-7-srikar@linux.ibm.com
- Replaced the FDT-specific crash_update_fdt() / arch_crash_update_fdt()
  hook with a generic callback runner crash_update_hotplug() in
  kernel/crash_core.c and ppc_crash_update_fdt() in arch/powerpc,
  releasing crash_hotplug_lock() between bounded kexec_trylock()
  retries to avoid lock-order inversions with CPU hotplug.
- Dropped the duplicate linux/crash_core.h include in
  arch/powerpc/platforms/pseries/hotplug-cpu.c to fix CONFIG_KEXEC_CORE=n
  builds.

Changes since v1:
v1: https://lore.kernel.org/all/20261208062522.536576-7-srikar@linux.ibm.com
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
  crash: Add crash_update_hotplug() helper for arch specific image
    updates
  powerpc/kexec: Implement ppc_crash_update_fdt() with per-CPU FDT
    helpers
  powerpc/pseries: Update crash FDT on DLPAR CPU add/remove
  powerpc/crash: Remove obsolete update_crash_fdt()
  powerpc/kexec: Avoid reversing /cpus nodes in update_cpus_node()

 arch/powerpc/include/asm/kexec.h             |  15 +-
 arch/powerpc/kexec/core_64.c                 | 254 +++++++++++++++++--
 arch/powerpc/kexec/crash.c                   |  75 +-----
 arch/powerpc/platforms/pseries/hotplug-cpu.c |   9 +
 include/linux/crash_core.h                   |   6 +
 include/linux/kexec.h                        |   1 +
 kernel/crash_core.c                          |  56 ++++
 kernel/kexec_core.c                          |   2 +-
 8 files changed, 326 insertions(+), 92 deletions(-)


base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.52.0


