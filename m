Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22C37606A338
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 06:27:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=F4mgtuRk
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jk8Bv1KzZz2yDm;
	Tue, 08 Dec 2026 17:27:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796711223;
	cv=none; b=B0FHldCw7JRS0h7pnnaGR9jcXyQzNxZO0NB6JZdxXVi7Z1IS9jOrlRup3CaRxvmhKn8b9G864AxyygmWGQG7/q0fp1PokvoYHziQAhgcNxTXO8LNUY8DVq+AJRdo0blJcCp3a7mit/i1jO9/9mT/pxVGq0Hjcyp7/7UjmxYpcie7ZLKmnpSRMdHqaARuxyhkhL6UU0i5MVeNsAsw3XbqcGqY08LCGFXcOX0T5nl6Nn792zptQfzGkIOPpIy5OJszzQS6LjoVrbFmYyAYd34A+uzRMugUvZ587N0RHAECJDKnC3IBLkky2Vd/9//XtSPDGmY3bv/2KO9ptluYhuBGEA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796711223; c=relaxed/relaxed;
	bh=vGmlpqb9K+I1eKePT3Eh8t8Xv/Hrw6e8aTa4gfbyPwA=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=e9l7xrYuApAmllzcO3iGr/4UG/HouZb3zRCY1QGA6+Rn7YDPA5azAqa12/3P38Dd6Wdd7SyTCEPrLmcYj4mCYj2XsOPUN08hZKIvu5PFV3mlZa7j7OmW3AOAbnW6KBQDBIgKd2YRyWQBbSTTd2xfoRgaokF0FGWTXtDanyNivDQZgh6UBnCsXvJWYvCGO7iqy04XXp6dp4r3m+Bei0Qsa12yqyFbe0tw6Dxqdr3ya8xAChASVgQgM7ttV5hNwLw9C8yg8hNpyKSZK5ji3Yyv+IIVtLCASGRjc0e5lPZkZNnNVNtBAauXBWz+4iKuIys3G+9G/RK0DvmQmhoI4TVj+Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=F4mgtuRk; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=F4mgtuRk;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jk8Bs5s3fz2xqv
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 17:27:01 +1100 (AEDT)
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B80KTMG3602251;
	Tue, 8 Dec 2026 06:26:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=vGmlpqb9K+I1eKePT3Eh8t8Xv/Hrw6e8aTa4gfbyP
	wA=; b=F4mgtuRkEm3utHUiUuiOWZ8Gc1lbu5QhQKBVtsrxvvKTqO/l+8pZL4Fn/
	7SvyiH/djeg9s+GUoXEFX6HlQJ/OnScGBT8lTPWPkaRpx6jgGRxo2gDFJBZBj7gy
	Aou5FNDi72YZBRCZo+EmTba9pt0pk033pepU9aAdAYACacE/XBcFROXFb3dESbPj
	2sZLyxYgmOOnHM73nMsxLIpIX9SMSBdTI8miqcfPQ9LptEL7t2H/wS8e7U7XO2dO
	h109c/zHEPnNkzgCtGqEIJDqpdEgEXlv/9eSdzhSYpsrt1kh7f3uTbvCxi0ikst+
	h9Aisyl9GWefVD/4U8x8QQ+TivHnQ==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78u94b6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 06:26:41 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B835eXu3029639;
	Tue, 8 Dec 2026 06:26:41 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxs0c8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 06:26:41 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B86QdHW62915038
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 06:26:39 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3D0B25805A;
	Tue,  8 Dec 2026 06:26:39 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 50C8C58051;
	Tue,  8 Dec 2026 06:26:33 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.76.189])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 06:26:32 +0000 (GMT)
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
        Sourabh Jain <sourabhjain@linux.ibm.com>,
        Hari Bathini <hbathini@linux.ibm.com>
Cc: Srikar Dronamraju <srikar@linux.ibm.com>, linux-kernel@vger.kernel.org,
        kexec@lists.infradead.org
Subject: [PATCH 0/5] powerpc/kexec: Preserve /cpus node ordering on kexec and CPU hotplug
Date: Tue,  8 Dec 2026 11:55:22 +0530
Message-ID: <20261208062522.536576-7-srikar@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMiBTYWx0ZWRfXxxai+YeJ7e57
 77UTyJpMHhd756xnHdKFAATLjHzjJpMZ2wYYr0apMJkvakf80+YPIXEl/wPQaL3mghUxVLRnC9p
 Saii9fax3ZIPQ3mjpT/eE7EPhNRxE6W4LzqjJAdEmfMml3E1tyeKOU/V9NARTE2EQYrfnGbAy0W
 GaeNGsX/VdZjMjrPWlVc/wc0WRDc2W5qx7LlHj3rKjVKHG46DklUFDjLQeCOhA9DOTkdll2iSqs
 5CLUX6h2tF6BJZQXfv8Jphb005Bcu6NQsaLff2nIJrrkNqgXVMYr8h+fNvEQPnRwFyHK3A0dgHT
 Grgm9YrqdWXpm0mJMAb6Hfs03C8n0NbKb1j+ukgvnrfUUe3/VeVpyo2TwJQTXmuI/imzZQBaY+D
 4F7PQ428XErI83GCWvUdcgVenbMOTnfRgEpXhvHbrqc2UNDPC2SiOXvUF++Ai4HnKIp3IzUBKy5
 +NKpCYdZfJiio+c3tWA==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b17a322 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=F5icp2LO_04ohhDrBRUA:9
X-Proofpoint-GUID: tY3hRj-tLPkz0Z4AF3w7DSNWQw3BOsV7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMiBTYWx0ZWRfX9R+vUMYxJvZ8
 WJ4FJizqBRqE/xhquPTr/kG/GLaoA0/kKMJY+epIFIMo2HW5IpeSHXUrNYsogvyD1QMYQfLz8hT
 0AjRzrPnO2O9N/Q7Aa3chFcrmcXh88I=
X-Proofpoint-ORIG-GUID: 4LPpVmKDGMGBXqOnyaYGX5rV4k4v_myN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1011
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080022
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

Srikar Dronamraju (5):
  crash: Add crash_update_fdt() helper for architecture FDT updates
  powerpc/kexec: Implement arch_crash_update_fdt() with per-CPU FDT
    helpers
  powerpc/pseries: Update crash FDT on DLPAR CPU add/remove
  powerpc/crash: Remove obsolete update_crash_fdt()
  powerpc/kexec: Avoid reversing /cpus nodes in update_cpus_node()

 arch/powerpc/include/asm/kexec.h             |  13 ++
 arch/powerpc/kexec/core_64.c                 | 215 +++++++++++++++++--
 arch/powerpc/kexec/crash.c                   |  77 +------
 arch/powerpc/platforms/pseries/hotplug-cpu.c |   9 +
 include/linux/crash_core.h                   |  29 +++
 kernel/crash_core.c                          |  37 ++++
 6 files changed, 292 insertions(+), 88 deletions(-)

-- 
2.52.0


