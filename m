Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83965606A336
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 12:45:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jKMSKL7q
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrS7S1KzGz3brm;
	Fri, 18 Dec 2026 23:45:56 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797597956;
	cv=none; b=fYagEjRPBGBdS3tafXAOk1KtIzHZSQfi51gEUwj+Q3nspvbu8wBthZBlR3jP/7GGG9s0ZfUr/Le9SYEC8gS+Rbltu4QyOLUrCt2iXoahpInD1XxKpN9gB5Jlcc8GJDs6jM9FSu5hwNwrghXR+dm1NpjwDnZYmaq6szMEU4JeWfyZ8DXhqKW17rx2GXh1WCEj/kTpiwCnpVVbpVkMxUteL3nwScK7IqBZp4khQ6hjFxw9MjSYaVfdRaRnPBH7h8O+AckFXKBQYpWMZ/KGXbfqUX8kWNMqCmajCEWSlr/DrweUhfurFOvLZWw+g7JTr2ehlwQ19axmLBlXbkOFOQBz0A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797597956; c=relaxed/relaxed;
	bh=awa2CKwGgD+zfFuWMM8T/LUzUs0Sx8IrqxYm05I43Eg=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=D2L07Ahncjp5D1JP8ZBfv+HTTJpHTHPSk+mp0Ha73ZEWNRSyxW5HgkeFbbyESAFwdD3PAPDqkHEXhoQ3x3Jof908xEOEB7Xk1O6VGkPsXSklVDSAB1z/VebfFDq7Dsb/60YX+4bZRikrxTphpkHEKIzR9zPUiNJUEQsIkyHV0UiMjukGqqdPbxJ8E1RqsdDPtM1Yf996EHac92SHOct1FpinySj7XV1GPxk33mudardcY6+8WG3UhA7oOxCRDkQft7lfNOBxdgcm9dxmnZxTxF1NHQ4YyiZ3cM/6NfPhcFnq3xhkaHm8H6gKGpAM57O+o+E+f4dQ/f8c35RcoQU/1A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jKMSKL7q; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=samir@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jKMSKL7q;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=samir@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrS7R3NTXz3brH
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 23:45:55 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIC0I031232421;
	Fri, 18 Dec 2026 12:45:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=awa2CK
	wGgD+zfFuWMM8T/LUzUs0Sx8IrqxYm05I43Eg=; b=jKMSKL7qnnecgDC81WN8rX
	wnQKZ2npv31y5oQ0BTc+AllJda7qsJ9wE5QLlX059jn+OrxBJ5n1h0muH5aNiN0G
	PWbt+ddXGyIgv4SxH0IxMpqPSMCeURb+FUT0Tv3C6pTnWL7hR1GOieIXAl7K39MR
	WV4oOWxJcWTomEOS51GboUlmxtKFbuKUNA4+U5jUdhHkPyPYpp2sCyxKByt4/Mzl
	/5dEaj6LkKXfnIpi7aAyn9Y5Lh5grukCrl/PUwjNplLptNUBA5aXkvYGjuRmaBWB
	6WKcEPbiSrZLeQFXLO8JSTB1SK188y91ibhN+mj22JSpowi+mVdWuuapdGrgSKSA
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfwrqp7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 12:45:20 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBnTuB2881219;
	Fri, 18 Dec 2026 12:45:19 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jmdxqvyqu-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 12:45:19 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BICjHIn15925770
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 12:45:18 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9C17558060;
	Fri, 18 Dec 2026 12:45:17 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DBD7658056;
	Fri, 18 Dec 2026 12:45:11 +0000 (GMT)
Received: from [9.123.5.193] (unknown [9.123.5.193])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 18 Dec 2026 12:45:11 +0000 (GMT)
Message-ID: <2d9d28a1-96d6-4d00-8fbd-31d995848b5e@linux.ibm.com>
Date: Fri, 18 Dec 2026 18:15:10 +0530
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
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/5] powerpc/kexec: Preserve /cpus node ordering on
 kexec and CPU hotplug
To: Srikar Dronamraju <srikar@linux.ibm.com>,
        linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        Baoquan He
 <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>,
        Pasha Tatashin <pasha.tatashin@soleen.com>,
        Pratyush Yadav <pratyush@kernel.org>,
        Dave Young <ruirui.yang@linux.dev>,
        Hari Bathini <hbathini@linux.ibm.com>,
        Sourabh Jain <sourabhjain@linux.ibm.com>
Cc: Anushree Mathur <anushree.mathur@linux.ibm.com>,
        Shivang Upadhyay <shivangu@linux.ibm.com>,
        Jinjie Ruan <ruanjinjie@huawei.com>, linux-kernel@vger.kernel.org,
        kexec@lists.infradead.org
References: <20261218044203.685330-7-srikar@linux.ibm.com>
Content-Language: en-US
From: samir <samir@linux.ibm.com>
In-Reply-To: <20261218044203.685330-7-srikar@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b252ae1 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=NEAV23lmAAAA:8 a=060d9TOY1SXMByKx1JsA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: bBGO-rraTpsnZLf8Ds6yNigHzV66Euse
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfX2FILJS8HCqua
 /xZNWcovG5DWEbU5BWRyy3OUn3Lul633XG3ExovBtJ9n4VeIxG5rqf2116M1AdEqJgot4Pys5BE
 ZWY2w2WEr6cP4VtYPtFZSW5/ld79BJw=
X-Proofpoint-GUID: bVH496Q3xh1irBm0dVW-YZp665Fkns55
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfXw+7nmUfJ0mYl
 AMuBgxpgtp11poSXgbNiqeWzg5mHXwcujGEwmJbbXEcyZIzQ/4G//2JsRtWR5kdHvmk83uGUI+d
 CYMjfx+CLTZaKXLytSRY56r9+eDiJ73kCTpjSbDKxX3IgiyGzUfhdPBjNTacSQdPuLTkeZfLCt5
 TzMl5zP9VX+qsBNU5vKvoOaYZH9tlravvRl4N7vmsT4lMyahk6Y8pTJ2RznyypCf4J2kDKPxjOs
 y2zOmfgJSypgtPTFSH94aCUI967jLmPtQEK+vsLegHnhgvvR4ud5nMuhsr3d5SOaNW6+XFcxwzp
 h/mGuhkcbTOJ7s8JRp/ifJxE8fktq+R6zhLYxgZ5YC1cNMcuszfuK7EQDrWy+iGbROrHCKYrX++
 SQJFwZcPrduhz1225rRBhTyZdCqEHwe+qHtVcHeHaaSs+tWPtvgHVNJkv7s1dz1q9EDOd2+/8y+
 impQ9uU8qqdk9C5MOSw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1011
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180049
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Srikar,

On 18/12/26 10:12 am, Srikar Dronamraju wrote:
> On 64-bit PowerPC platforms (both pseries and PowerNV), building and
> updating the kexec/kdump Flattened Device Tree (FDT) currently ends up
> reversing the order of CPU subnodes under /cpus. During kexec_file_load
> (kexec -s), update_cpus_node() deletes every CPU subnode under /cpus and
> re-adds them sequentially from the live device tree. Because
> fdt_add_subnode() inserts each new subnode at the head of the parent's
> child list, rebuilding /cpus this way reverses the order of all CPU nodes
> in the FDT. Furthermore, DLPAR CPU add/remove operations prepend newly
> attached CPU nodes to the head of the live /cpus child list.
>
> On both PowerVM (pseries) and OPAL (PowerNV), firmware populates /cpus
> subnodes in ascending hardware CPU ID order at boot, and
> smp_setup_cpu_maps() assigns logical CPU numbers by walking /cpus in
> device-tree order. When the kexec or kdump kernel subsequently boots from
> a reversed or reordered FDT, logical CPU numbering and NUMA node
> mappings end up inverted or shifted.
>
> For example, on a 12-core (96-CPU) system across 3 NUMA nodes:
>
> At initial boot (and with this series):
>    # lscpu | grep NUMA
>    NUMA node(s):                            3
>    NUMA node0 CPU(s):                       0-55
>    NUMA node2 CPU(s):                       56-63
>    NUMA node3 CPU(s):                       64-95
>
> With kexec -s before this series:
>    # lscpu | grep NUMA
>    NUMA node(s):                            3
>    NUMA node0 CPU(s):                       40-95
>    NUMA node2 CPU(s):                       32-39
>    NUMA node3 CPU(s):                       0-31
>
> Additionally, update_crash_fdt() in crash.c was previously triggered from
> arch_crash_handle_hotplug_event() on KEXEC_CRASH_HP_ADD_CPU /
> KEXEC_CRASH_HP_REMOVE_CPU notifications. Those generic notifications
> fire on logical CPU online/offline transitions, which do not alter the
> /cpus entries in the device tree. FDT /cpus nodes only change when CPU
> cores are added to or removed from the partition via DLPAR
> (pseries_add_processor() and pseries_remove_processor()).
>
> This series fixes both issues by:
> 1. Adding a generic crash_update_hotplug() helper and ppc_crash_update_fdt()
>     hook in crash_core under crash_hotplug_lock() and kexec_trylock().
> 2. Implementing incremental per-CPU FDT node addition/removal helpers
>     (add_cpu_node_fdt() / remove_cpu_node_fdt()) and
>     ppc_crash_update_fdt() in arch/powerpc/kexec/core_64.c.
> 3. Invoking crash_update_hotplug() from pseries_add_processor() and
>     pseries_remove_processor() on DLPAR CPU core add/remove events.
> 4. Removing the obsolete update_crash_fdt() path from crash.c and making
>     logical CPU online/offline events a no-op for the crash FDT.
> 5. Updating update_cpus_node() (used during kexec_file_load FDT setup on
>     both pseries and PowerNV) to sort the live /cpus CPU nodes by base
>     hardware CPU ID in descending order before inserting them via
>     add_cpu_node_fdt(), ensuring fdt_add_subnode() places them in
>     ascending order matching initial boot.
>
> Changes since v3:
> v3: https://lore.kernel.org/all/20261214042153.1520534-7-srikar@linux.ibm.com
> - Documented caller preconditions and locking expectations on
>    ppc_crash_update_fdt() in arch/powerpc/kexec/core_64.c.
> - Guarded update_cpus_node() with CONFIG_KEXEC_FILE instead of
>    CONFIG_KEXEC_FILE || CONFIG_CRASH_DUMP, and placed add_node_props()
>    under CONFIG_KEXEC_FILE || CONFIG_CRASH_HOTPLUG.
> - Rebased to powerpc/next to handle a recent merge.
>
> Changes since v2:
> v2: https://lore.kernel.org/all/20261209092837.707973-7-srikar@linux.ibm.com
> - Replaced the FDT-specific crash_update_fdt() / arch_crash_update_fdt()
>    hook with a generic callback runner crash_update_hotplug() in
>    kernel/crash_core.c and ppc_crash_update_fdt() in arch/powerpc,
>    releasing crash_hotplug_lock() between bounded kexec_trylock()
>    retries to avoid lock-order inversions with CPU hotplug.
> - Dropped the duplicate linux/crash_core.h include in
>    arch/powerpc/platforms/pseries/hotplug-cpu.c to fix CONFIG_KEXEC_CORE=n
>    builds.
>
> Changes since v1:
> v1: https://lore.kernel.org/all/20261208062522.536576-7-srikar@linux.ibm.com
> - Retried kexec_trylock() in crash_update_fdt() while !kexec_in_progress
>    so concurrent kexec_load, kexec_file_load, or memory size queries do
>    not drop FDT updates, simplified the hotplug check to
>    !image->hotplug_support, and added kernel-doc comments on
>    crash_update_fdt() and arch_crash_update_fdt().
> - Added a static inline crash_update_fdt() stub to the !CONFIG_KEXEC_CORE
>    section of include/linux/kexec.h and placed the declaration/stub
>    outside #ifdef CONFIG_CRASH_DUMP in include/linux/crash_core.h.
> - Validated FDT segment bounds (sizeof(struct fdt_header) and
>    fdt_totalsize()) in get_fdt_index(), checked specifically for
>    -FDT_ERR_NOTFOUND in add_cpu_node_fdt() and remove_cpu_node_fdt(),
>    and wrapped the in-place FDT update in arch_crash_update_fdt() with
>    xchg(&kexec_crash_image, NULL) / xchg(&kexec_crash_image, image) to
>    protect lockless panic-path readers.
> - Included <linux/kexec.h> before <linux/crash_core.h> (alongside
>    <asm/kexec.h>) in hotplug-cpu.c, and moved crash_update_fdt(&arg)
>    before cpu_maps_update_done() in pseries_remove_processor().
> - Dropped the unused <linux/libfdt.h> include and added an inline
>    comment explaining why CPU hotplug actions are skipped in
>    arch_crash_handle_hotplug_event().
> - Minimized unrelated line rewraps and declaration diffs in
>    update_cpus_node(), and documented reusing add_cpu_node_fdt().
>
> Srikar Dronamraju (5):
>    crash: Add crash_update_hotplug() helper for arch specific image
>      updates
>    powerpc/kexec: Implement ppc_crash_update_fdt() with per-CPU FDT
>      helpers
>    powerpc/pseries: Update crash FDT on DLPAR CPU add/remove
>    powerpc/crash: Remove obsolete update_crash_fdt()
>    powerpc/kexec: Avoid reversing /cpus nodes in update_cpus_node()
>
>   arch/powerpc/include/asm/kexec.h             |  15 +-
>   arch/powerpc/kexec/core_64.c                 | 252 +++++++++++++++++--
>   arch/powerpc/kexec/crash.c                   |  75 +-----
>   arch/powerpc/platforms/pseries/hotplug-cpu.c |   9 +
>   include/linux/crash_core.h                   |   6 +
>   include/linux/kexec.h                        |   1 +
>   kernel/crash_core.c                          |  48 ++++
>   7 files changed, 315 insertions(+), 91 deletions(-)
>
>
> base-commit: 315f9a1cfc2b526fd48209ca7d1bea4cdc8e2398

I verified the patch with the configuration and tests below. No issues 
are observed.

*Repository:* https://github.com/linuxppc/linux.git (powerpc-next)


Test configuration

  * Architecture: ppc64le
  * Cores: 10
  * Processor mode: Dedicated
  * Kernel: 7.4.0-rc4+

Tests performed

  * DLPAR operations combined with SMT on/off.
  * kexec boot of the installed kernel, both before and after DLPAR
    operations.
  * Manually triggered kdump, both before and after DLPAR operations.

No call traces or other warnings in dmesg during testing. All tests passed.

Regards,
Samir



