Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD11606A31A
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 10:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=cSIIt2/R
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtF8Y4Tx2z3bSK;
	Mon, 21 Dec 2026 21:38:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797849485;
	cv=none; b=dctlq4lI4dfbqvxq8eJeWeTvDwfWlfDXLUNuXzfRdNlCh6Xah0rXnqRN0anzEFiVQjFHMmLaQ5sdXuk188C8BHloa70OnPjXwDZFgVJbPWX4o4ECUb1qQlkYsKWz2Dz+tJvxsvnJX27sBjNf7ghnMX66h+YWfq0TUKhnai2NuuHbeaB06xdyELIniuwu0k0eeifOTqbJd5nJcUfy+SXHjsxbkQxZ8oG6/IyO3Aa6MyI8zxar13kF9Lw/xairmZfMx2566vBiTmDKAyLkW9YfkYGQpbjLYSmK4IixVY78MOtyzKAjQYIU7f/EnmAeQekpT/Vl3laGsobdXxEQjf/pzA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797849485; c=relaxed/relaxed;
	bh=mJoimK+c/jCMp9I97WXFUKkZkHCA5bNlAvJf5IwbhZE=;
	h=Message-ID:Date:MIME-Version:To:Cc:From:Subject:Content-Type; b=D3h1zJPx5Y+z+pI9mtxjgjAq4BrZG/uISxMio3Z83i0o3MQGRq3dyhrbx7W1w2NSufZrBUVG2nfdDmrqPvRf/oCLXM0iyFPgLwQ43UF6tYPiI3OkXlYrNr0eV5F+IFuYMa/IqiamCm6b0YcCFzK0gZ32eNTMw3khtC4XRmhbSrKcWVC+eNzYX3AXGrYmY6KknBCGjZIZGi9uSQbbFX9V1zwUzcuDaStwZmnlyy/UxWr4skfmXPLkBfbbCTTiLTnuOf6q/HzKvPUwGrOl0p1+5f1PFhtgLCoS3y/xCSZq/eb8OEF13ZdFXRvS195PWTPZL7cer8W6OMbrqZEiCzm4nA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=cSIIt2/R; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=cSIIt2/R;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtF8X4CZHz3bSF
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 21:38:04 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL80DEO924279;
	Mon, 21 Dec 2026 10:37:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pp1; bh=mJoimK+c/jCMp9I97WXFUKkZkHCA
	5bNlAvJf5IwbhZE=; b=cSIIt2/RcmpJyx3T9p6Yd0cHRnOem7fteqRcPTPLXf2d
	6+bgZgK17yTCwfpx2P3Ifq7Z5ACS7XuArO/pyJSIo/wltNYwU16rE6tb3DGqxPQb
	PoUhMjuxmEMeEZrdRs8Jg7rD8j9dcZUyDBFB+tx9rUI/UCo3sOABG6fxYoMDqkvV
	+PTGUSyGzDo3de51UD+aogOJozP2aYd05bY5DEl1XhPB0FniRVwfJwnPIMLtyZTe
	+Qzd8AGxiWi5XwJ6fOrAM/GDgOY2pbkGxUURWSyLaHDtXx+q8HidhlPBA0IT4eBf
	knbO/ccHaukTNzRnsPAyDdjQDk0VmDEpvIIXtB8V4w==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkusr4b9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 10:37:25 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7oTvb2975493;
	Mon, 21 Dec 2026 10:37:24 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp48pvfmr-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 10:37:24 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com [10.39.53.232])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLAbMuK34472394
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 10:37:22 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8F6E65813F;
	Mon, 21 Dec 2026 10:37:22 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2A2CF5813B;
	Mon, 21 Dec 2026 10:37:06 +0000 (GMT)
Received: from [9.43.86.226] (unknown [9.43.86.226])
	by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 10:37:05 +0000 (GMT)
Message-ID: <37c1b28b-db60-4621-948e-405169f4ad37@linux.ibm.com>
Date: Mon, 21 Dec 2026 16:07:04 +0530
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
Content-Language: en-US
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: blum@kernel.org, bwiedemann@suse.de, christophe.leroy@csgroup.eu,
        enelsonmoore@gmail.com, fourier.thomas@gmail.com, gautam@linux.ibm.com,
        haoxiang_li2024@163.com, hj351016@gmail.com, hppiscas@163.com,
        julianbraha@gmail.com, jyoti@linux.ibm.com, kmehltretter@gmail.com,
        linux-kernel@vger.kernel.org, linux@roeck-us.net,
        linuxppc-dev@lists.ozlabs.org, manuelebnerli@mailbox.org,
        mattst88@gmail.com, mkchauras@gmail.com, mpe@ellerman.id.au,
        msuchanek@suse.de, naveen@kernel.org, nnmlinux@linux.ibm.com,
        npiggin@gmail.com, passynkovsteven@gmail.com, pbonzini@redhat.com,
        peng.fan@nxp.com, pepe.schlehofer@gmail.com, rdunlap@infradead.org,
        renzo@cs.unibo.it, ritesh.list@gmail.com, rosenp@gmail.com,
        rppt@kernel.org, shivangu@linux.ibm.com, srikar@linux.ibm.com,
        thorsten.blum@linux.dev, vkoul@kernel.org,
        Shrikanth Hegde <sshegde@linux.ibm.com>
From: Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [GIT PULL] Please pull powerpc/linux.git powerpc-7.5-1 tag
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX0hs1f77jQn1d
 aFk8QYlJpvVCHpzWfuoK1dBxigOC9B34gcZibohjRY/q5InqZNLt7rdvox08ISwrVHGZc49pzIM
 Kkeggu6Y4Qt3fbDuZsoHR+p4E+Xwl1ZTqT5k9kgiyb+aV2UgIRt83tpkTOnj1xbZTzWkLLoBOMo
 UlmtwtgGf+Ws6Dafdt5a2AU8ElrRO9x9R9/qtJzm6e+irTG3mw+9kqDDTg0S2w0OOts+hDG/+Sb
 o4nQM0nxFkd3+bXJ2MdaR9YdwjQmDLvXsDfY5vaaq1AeXH84zgWCbMpjtsAkqzzjnVR4RBNAkOW
 VGmpSHODUpIbWg+/WNb9kc3lxC2PvHo7rj/PYlMSYAtU4Hn8mvIDgk9zSruXY2GdJJhfW4LTtRr
 tlH9l0LpLhqVybAxWpAXkVeD5A3n7e+11Iv6EPsU6dfEWX6szh6gBe8ErWYwPCpPvNtPsw0eRv6
 DW7WTjJnwgTyqnO2hQA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX9TzNpbo7c04c
 KN4gWLAwpX3knBk5/3EEDjzv99LRQgD20chW7qCXDfkb4stp2kbPoJOmAQvHYx33CSuxrRsnvf3
 jceHfqTuSllOsnAI70z9bKHxf6jIuhM=
X-Authority-Analysis: v=2.4 cv=U6oHnuru c=1 sm=1 tr=0 ts=6b290166 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=qNABUOcEAAAA:8 a=pznsxrQjo77XS5XDKbwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=Ytm653ucTKQjCvbzLygB:22
X-Proofpoint-ORIG-GUID: n4AdDgwUAo0aoRJ1YrZHAYNCiWsOktQo
X-Proofpoint-GUID: Txf7gt0UELNZPrt500_QLcgOZUsRJtht
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1011 phishscore=0 adultscore=0
 malwarescore=0 spamscore=0 suspectscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210027
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

Hi Linus,

Please pull powerpc updates for 7.5:

There is one conflict in arch/powerpc/kernel/rtas_flash.c with the fs tree.

More info
  https://lore.kernel.org/linux-next/axa6PEdeL1kMoX9p@sirena.org.uk/

Thanks

Notable out of area changes:
    5dd2db6514d2 # 
Documentation/ABI/testing/sysfs-bus-event_source-devices-hv_24x7
    a7c161e1b165 # drivers/dma/Kconfig
    827a3abe32e1 # drivers/macintosh/ans-lcd.c
    c51088c7e925 # drivers/macintosh/macio_asic.c
    23b936e21db9 # drivers/macintosh/macio_sysfs.c
    dbb2cea4c4bf # drivers/macintosh/smu.c
    da6c6d524fa9 # drivers/macintosh/windfarm_ad7417_sensor.c
    8d4c4e53d164 # drivers/macintosh/windfarm_lm75_sensor.c
    4decfdd32aa2 # drivers/macintosh/windfarm_lm87_sensor.c
    3ac0f994691b # drivers/macintosh/windfarm_smu_controls.c
    a7c161e1b165 # drivers/net/ethernet/ibm/emac/mal.h

The following changes since commit b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f:

   Linux 7.4-rc4 (2026-11-22 14:57:40 -0800)

are available in the git repository at:

https://git.kernel.org/pub/scm/linux/kernel/git/powerpc/linux.git 
tags/powerpc-7.5-1

for you to fetch changes up to 18aa406c518c80e1665c73b7295b7c7a4e296a17:

   KVM: PPC: Book3S PR: Fix off-by-one in SLB index bounds checks 
(2026-12-16 17:23:37 +0530)

- ------------------------------------------------------------------
powerpc updates for 7.5

  - powerpc/pseries: Enable context analysis

  - powerpc: Restore all registers after a traced syscall again

  - powerpc: Remove unused thread info flags

  - powerpc/numa: Enable coregroup support for shared LPARs

  - powerpc/mm: Drop PAGE_KERNEL_EXEC

  - powerpc/64: Leave lockdep hardirq context around replayed interrupts

  - powerpc/watchdog: Disable preemption in arch_touch_nmi_watchdog()

  - powerpc/eeh: Fix NULL pointer dereference during EEH event handling

  - powerpc/mpc7450 perf pmu enhancements and fixes

  - powerpc/embedded6xx: mvme5100 platform fixes

  - macintosh/macio: Fix sysfs output in compatible_show()

  - macintosh/windfarm: Zero-initialize cached fan value

  - KVM: PPC: Book3S PR: Fix off-by-one in SLB index bounds checks

  - misc fixes and cleanups

Thanks to:
Amit Machhiwal, Andrew Lunn, Anushree Mathur, Athira Rajeev, Bernhard M.
Wiedemann, Christophe Leroy (CS GROUP), Ethan Nelson-Moore, Frank Li, FUJITA
Tomonori, Gaurav Batra, Gautam Menghani, Haoxiang Li, Hyunjung Ko, 
Jinjie Ruan,
Josef Schlehofer, Julian Braha, Jyoti Gupta, Karl Mehltretter, Link Mauve,
Manuel Ebner, Matt Turner, Michal Suchanek, Michal Suchánek, Mike Rapoport
(Microsoft), Mukesh Kumar Chaurasiya (IBM), Narayana Murty N, Paolo Bonzini,
Peng Fan, Pengpeng Hou, Randy Dunlap, Renzo Davoli, Ritesh Harjani 
(IBM), Rosen
Penev, Sebastian Andrzej Siewior, Shivang Upadhyay, Shrikanth Hegde, Sourabh
Jain, Srikar Dronamraju, Steven Passynkov, Tanushree Shah, Thomas Fourier,
Thorsten Blum, Venkat Rao Bagalkote, Yuwei Chen

- ------------------------------------------------------------------
Bernhard M. Wiedemann (1):
       powerpc: Restore all registers after a traced syscall again

Ethan Nelson-Moore (1):
       powerpc: remove unused audit_32.h header

Gautam Menghani (1):
       powerpc/trace: Print hcall names instead of opcode

Haoxiang Li (2):
       KVM: PPC: Fix a memory leak in kvmppc_e500_init()
       powerpc/pseries/iommu: Add check for iommu_pseries_alloc_group()

Hyunjung Ko (1):
       powerpc/papr_scm: initialise metadata_size before reading it

Josef Schlehofer (1):
       powerpc: dts: turris1x.dts: Describe switch PHYs on the MDIO bus

Julian Braha (2):
       powerpc/powernv: cleanup dead opal-tracepoints.c
       powerpc: remove dead 440SP code

Jyoti Gupta (2):
       powerpc/mpic: Fix memory leak of mpic on error paths
       powerpc: Fix missing of_node_put() calls

Karl Mehltretter (3):
       Documentation/ABI: hv_24x7: Fix the catalog_len attribute name
       powerpc/mpic: Point the comment at the surviving binding
       KVM: PPC: Fix guest state buffer kernel-doc names and parameters

Manuel Ebner (1):
       powerpc: fix kernel-doc warning

Matt Turner (8):
       powerpc/perf: mpc7450: Event 0x30d does not use the threshold
       powerpc/perf: mpc7450: Event 0x634 counts L2 prefetches, not L1I
       powerpc/perf: mpc7450: Remove the snoop retry alternatives
       powerpc/perf: mpc7450: Fill in the L1 data cache events
       powerpc/perf: mpc7450: Add the PMC6 L3 events to the alternatives 
table
       powerpc/perf: mpc7450: Export the event format in sysfs
       powerpc/perf: Use SIAR for kernel sample addresses on 32-bit
       powerpc/perf: mpc7450: Export event names in sysfs

Michal Suchanek (1):
       powerpc: Remove unused thread info flags

Mukesh Kumar Chaurasiya (IBM) (1):
       powerpc/bug: Add ARCH_WARN_ASM and refactor _EMIT_BUG_ENTRY for 
Rust support

Narayana Murty N (1):
       powerpc/eeh: Fix NULL pointer dereference during EEH event handling

Paolo Bonzini (1):
       KVM: PPC: remove unnecessary #ifdef

Peng Fan (1):
       KVM: PPC: use assign_bit() where applicable

Pengpeng Hou (3):
       powerpc/82xx: km82xx: use IS_ENABLED(CONFIG_I2C_CPM)
       powerpc/booke: use IS_ENABLED(CONFIG_BOOKE_WDT) for WatchdogException
       powerpc/85xx: mpc85xx_rdb: use IS_ENABLED() for UCC_GETH and 
SERIAL_QE

Randy Dunlap (5):
       powerpc/ps3: platform.h: fix enum ps3_spu_resource_type kernel-doc
       powerpc/ps3: htab.c: fix enum ps3_lpar_vas_id kernel-doc
       powerpc/ps3: mm.c: clean up kernel-doc issues
       powerpc/ps3: os-area.c: fix some kernel-doc warnings
       macintosh: ans-lcd: add missing MODULE_DESCRIPTION()

Renzo Davoli (2):
       powerpc/syscall: Remove TIF_SYSCALL_RET
       powerpc/syscall: Return the preset value of skipped syscalls

Ritesh Harjani (IBM) (27):
       powerpc/mm/book3s64: unlock RCU before returning from 
mm_iommu_is_devmem()
       powerpc/mm/book3s64: Rework tlbie() to remove conditional locking
       powerpc/64s/hash: Reference all arguments in the 4K 
pte_iterate_hashed_subpages()
       powerpc/mm/book3s64: Rework native_flush_hash_range() to remove 
conditional locking
       powerpc/mm/book3s64: Annotate the subpage-protection PTE lock
       powerpc/mm: Rework nohash TLB broadcast locking
       powerpc/mm: Enable context analysis
       powerpc/pseries: Drop inline from hugepage invalidate
       powerpc/pseries: Rework hugepage invalidate to remove conditional 
locking
       powerpc/pseries: Rework hash flush to remove conditional locking
       powerpc/pseries: Add context annotations for the DTL worker lock
       powerpc/pseries: Annotate the VPD sequence lock context
       powerpc/pseries: Annotate the RTAS indices sequence lock context
       powerpc/pseries: Annotate the RTAS physical-attestation sequence 
lock context
       powerpc/pseries: Annotate the DTL debugfs read lock context
       powerpc/pseries: Disable context analysis for the CMM hotplug 
notifier
       powerpc/pseries: Enable context analysis
       powerpc/powernv: Rework OPAL console write to remove conditional 
locking
       powerpc/powernv: Enable context analysis
       powerpc/execmem: Don't leave kprobes insn pages W+X when 
CONFIG_MODULES=n
       powerpc/execmem: Allocate kprobes insn pages from the modules 
area on book3s/32 and 8xx
       powerpc/ptdump: Show the exec flag of kernel mappings on e500
       powerpc/mm: Drop PAGE_KERNEL_EXEC
       powerpc/64: Leave lockdep hardirq context around replayed interrupts
       powerpc/watchdog: Disable preemption in arch_touch_nmi_watchdog()
       powerpc/kvm-hv-pmu: Don't allocate gsm/gsb GFP_KERNEL allocations 
under spinlock
       powerpc/kvm-hv-pmu: Free hostwide stats buffers if 
perf_pmu_register() fails

Rosen Penev (1):
       macintosh: macio_asic: fix macio_add_one_device() kernel-doc

Shivang Upadhyay (1):
       powerpc/crash: update fdt on cpu hotplug remove

Srikar Dronamraju (7):
       powerpc/numa: Remove redundant coregroup enablement
       powerpc/numa: Consolidate VPHN associativity lookup
       powerpc/numa: Factor out coregroup availability check
       powerpc/numa: Allow coregroup detection when NUMA is disabled
       powerpc/numa: Consolidate associativity lookup in 
parse_numa_properties
       powerpc/numa: Extract CPU associativity processing into separate 
function
       powerpc/numa: Enable coregroup support for shared LPARs

Steven Passynkov (1):
       KVM: PPC: Book3S PR: Fix off-by-one in SLB index bounds checks

Thomas Fourier (1):
       powerpc/pasemi: Remove pasemi_dma_alloc_buf() and 
pasemi_dma_free_buf()

Thorsten Blum (22):
       powerpc/kexec: Annotate umem_info members with __counted_by_ptr()
       powerpc/kexec_file: Simplify add_usable_mem()
       powerpc/64s/hash: Remove redundant 0x prefixes in htab_initialize()
       powerpc/rtas_flash: Use scnprintf() in rtas_flash_read_num()
       powerpc: dts: mvme5100: Drop #interrupt-cells from ISA node
       powerpc/embedded6xx: Validate bus-range length in 
mvme5100_add_bridge()
       powerpc/embedded6xx: Fix logged function name in 
mvme5100_add_bridge()
       powerpc/embedded6xx: Use __func__ in mvme5100_pic_init()
       powerpc/embedded6xx: Mark pci_membase as __initdata
       powerpc/embedded6xx: Drop redundant initializations
       powerpc/ps3: Fix failure paths in ps3_create_spu()
       powerpc/wii: Remove redundant 0x prefixes
       powerpc/mpc52xx: Remove redundant 0x prefix in mpc52xx_pci_setup()
       powerpc/sysdev/tsi108: Remove redundant 0x prefix in 
tsi108_setup_pci()
       powerpc/ps3: Remove dead printf() calls from the bootwrapper
       macintosh/smu: Fix BCD encoding of the RTC month
       macintosh/windfarm: Fix fan ID bounds check in smu_set_fan()
       macintosh/windfarm: Return -ENOMEM on AD7417 allocation failure
       macintosh/windfarm: Return -ENOMEM on LM87 allocation failure
       macintosh/windfarm: Return -ENOMEM on LM75 allocation failure
       macintosh/macio: Fix sysfs output in compatible_show()
       macintosh/windfarm: Zero-initialize cached fan value

Yuwei Chen (1):
       powerpc: fix device node leak in proc_ppc64_create()


  Documentation/ABI/testing/sysfs-bus-event_source-devices-hv_24x7 |   2 +-
  arch/powerpc/boot/cuboot-katmai.c |   2 +-
  arch/powerpc/boot/dts/mvme5100.dts  |   1 -
  arch/powerpc/boot/dts/turris1x.dts  |  26 ++
  arch/powerpc/boot/ps3.c |  21 --
  arch/powerpc/include/asm/async_tx.h |   2 +-
  arch/powerpc/include/asm/book3s/64/hash-4k.h  |   4 +
  arch/powerpc/include/asm/bug.h  |  46 ++--
  arch/powerpc/include/asm/dcr-regs.h |  10 +-
  arch/powerpc/include/asm/guest-state-buffer.h |  17 +-
  arch/powerpc/include/asm/hcall_trace_symbols.h  | 207 ++++++++++++++++
  arch/powerpc/include/asm/hvcserver.h  |   2 +-
  arch/powerpc/include/asm/pasemi_dma.h |   5 -
  arch/powerpc/include/asm/pgtable.h  |   3 -
  arch/powerpc/include/asm/syscall.h  |   6 -
  arch/powerpc/include/asm/thread_info.h  |  26 +-
  arch/powerpc/include/asm/topology.h |   2 +
  arch/powerpc/include/asm/trace.h  |   9 +-
  arch/powerpc/kernel/audit_32.h  |   7 -
  arch/powerpc/kernel/cpu_specs_44x.h |  12 -
  arch/powerpc/kernel/eeh_driver.c  |   3 +-
  arch/powerpc/kernel/exceptions-64e.S  |   2 +-
  arch/powerpc/kernel/head_44x.S  |   2 +-
  arch/powerpc/kernel/head_85xx.S |   2 +-
  arch/powerpc/kernel/interrupt.c |   3 +-
  arch/powerpc/kernel/irq_64.c  |  19 +-
  arch/powerpc/kernel/proc_powerpc.c  |   5 +-
  arch/powerpc/kernel/rtas_flash.c  |   5 +-
  arch/powerpc/kernel/smp.c |   4 -
  arch/powerpc/kernel/syscall.c |  13 +-
  arch/powerpc/kernel/traps.c |   2 +-
  arch/powerpc/kernel/watchdog.c  |   6 +-
  arch/powerpc/kexec/crash.c  |   2 -
  arch/powerpc/kexec/file_load_64.c |  53 ++---
  arch/powerpc/kvm/book3s_64_mmu.c  |   6 +-
  arch/powerpc/kvm/booke.c  |   2 +-
  arch/powerpc/kvm/e500.c |   5 +-
  arch/powerpc/kvm/powerpc.c  |   5 +-
  arch/powerpc/kvm/trace_hv.h | 139 +----------
  arch/powerpc/mm/Makefile  |   2 +
  arch/powerpc/mm/book3s32/Makefile |   2 +
  arch/powerpc/mm/book3s64/Makefile |   2 +
  arch/powerpc/mm/book3s64/hash_native.c  | 122 ++++++----
  arch/powerpc/mm/book3s64/hash_utils.c |   4 +-
  arch/powerpc/mm/book3s64/iommu_api.c  |   6 +-
  arch/powerpc/mm/book3s64/subpage_prot.c |   2 +
  arch/powerpc/mm/mem.c |  15 +-
  arch/powerpc/mm/nohash/Makefile |   2 +
  arch/powerpc/mm/nohash/mmu_context.c  |   1 +
  arch/powerpc/mm/nohash/tlb.c  |   8 +-
  arch/powerpc/mm/numa.c  | 226 +++++++++---------
  arch/powerpc/mm/ptdump/shared.c |   6 +-
  arch/powerpc/perf/core-book3s.c |  21 +-
  arch/powerpc/perf/kvm-hv-pmu.c  |  69 +++---
  arch/powerpc/perf/mpc7450-events-list.h | 250 ++++++++++++++++++++
  arch/powerpc/perf/mpc7450-pmu.c | 118 +++++++--
  arch/powerpc/platforms/44x/Kconfig  |   3 -
  arch/powerpc/platforms/44x/iss4xx.c |   2 +
  arch/powerpc/platforms/44x/warp.c |   1 +
  arch/powerpc/platforms/52xx/mpc52xx_pci.c |   2 +-
  arch/powerpc/platforms/82xx/km82xx.c  |   2 +-
  arch/powerpc/platforms/85xx/mpc85xx_8259.c  |   1 +
  arch/powerpc/platforms/85xx/mpc85xx_rdb.c |   2 +-
  arch/powerpc/platforms/86xx/pic.c |   1 +
  arch/powerpc/platforms/embedded6xx/flipper-pic.c  |   2 +-
  arch/powerpc/platforms/embedded6xx/hlwd-pic.c |   2 +-
  arch/powerpc/platforms/embedded6xx/mvme5100.c |  19 +-
  arch/powerpc/platforms/embedded6xx/wii.c  |   6 +-
  arch/powerpc/platforms/pasemi/dma_lib.c |  31 ---
  arch/powerpc/platforms/pasemi/setup.c |   1 +
  arch/powerpc/platforms/powermac/pci.c |   3 +-
  arch/powerpc/platforms/powernv/Makefile |   2 +
  arch/powerpc/platforms/powernv/opal-tracepoints.c |  87 -------
  arch/powerpc/platforms/powernv/opal.c |  30 ++-
  arch/powerpc/platforms/ps3/htab.c |   4 +-
  arch/powerpc/platforms/ps3/mm.c |  10 +-
  arch/powerpc/platforms/ps3/os-area.c  |   5 +-
  arch/powerpc/platforms/ps3/platform.h |   7 +-
  arch/powerpc/platforms/ps3/spu.c  |   4 +-
  arch/powerpc/platforms/pseries/Makefile |   3 +
  arch/powerpc/platforms/pseries/cmm.c  |   1 +
  arch/powerpc/platforms/pseries/dtl.c  |   8 +
  arch/powerpc/platforms/pseries/hotplug-cpu.c  |   4 +-
  arch/powerpc/platforms/pseries/iommu.c  |  12 +
  arch/powerpc/platforms/pseries/lpar.c |  59 +++--
  arch/powerpc/platforms/pseries/papr-indices.c |   3 +
  arch/powerpc/platforms/pseries/papr-phy-attest.c  |   4 +
  arch/powerpc/platforms/pseries/papr-vpd.c |   3 +
  arch/powerpc/platforms/pseries/papr_scm.c |   2 +-
  arch/powerpc/platforms/pseries/setup.c  |   6 +
  arch/powerpc/sysdev/mpic.c  |  13 +-
  arch/powerpc/sysdev/tsi108_pci.c  |   2 +-
  drivers/dma/Kconfig |   2 +-
  drivers/dma/ppc4xx/adma.c |   9 -
  drivers/dma/ppc4xx/adma.h |   2 +-
  drivers/dma/ppc4xx/dma.h  |   9 -
  drivers/macintosh/ans-lcd.c |   1 +
  drivers/macintosh/macio_asic.c  |   6 +-
  drivers/macintosh/macio_sysfs.c |  20 +-
  drivers/macintosh/smu.c |   4 +-
  drivers/macintosh/windfarm_ad7417_sensor.c  |   2 +-
  drivers/macintosh/windfarm_lm75_sensor.c  |   2 +-
  drivers/macintosh/windfarm_lm87_sensor.c  |   2 +-
  drivers/macintosh/windfarm_smu_controls.c |   4 +-
  drivers/net/ethernet/ibm/emac/mal.h |   2 +-
  105 files changed, 1174 insertions(+), 782 deletions(-)
  create mode 100644 arch/powerpc/include/asm/hcall_trace_symbols.h
  delete mode 100644 arch/powerpc/kernel/audit_32.h
  create mode 100644 arch/powerpc/perf/mpc7450-events-list.h
  delete mode 100644 arch/powerpc/platforms/powernv/opal-tracepoints.c
-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEqX2DNAOgU8sBX3pRpnEsdPSHZJQFAmspALYACgkQpnEsdPSH
ZJRrvRAAsj3l+ShfXSU1RQ8FFHLjQ3o1Y7KOvuycKCGMiLkp6rd+p8tqxKTGm8XU
MxX6s3goxs3soVf7kCEzYL1UTKdFlMPqqWUE/kN7DFJgp6bIwURciW2dKX7CRnel
CFKdiDLjGCaitsR1mcWO/Sw592r5dqeMrd13HLvTUgYhXj8zkR29yt6Zw8k+RHJH
syxExB0xVllSlM/3aqS7wUSmxANKLObON0sTmpUtUuulgR39ISDtGfAvdMK8ZBFX
OGT8KCmFgT7wdB5oB5VnxrU01hgI206rYdb1OYYibjo47vqC4la2neolMZIedaaM
/yziTr9WmRdsPHMoPZVh30BvY8jb1WNK1gctmo2lgz3g45b4DsYatce3HLGcLNu4
PhKhVe4jM/Usm/INEfTU0WPHm81gI/LAq2T1+O+/ZfKMQfHzpVSLQS0Ml+wEhX1G
a0pKPGwbHycN78yo7HQbtl0HVfj+UFQmh0plf/TmaJqX+OUIbgGYyNJzj1GSQ14Y
cowCltRyEai0dXAYu0rXNElsrvQE5erS2fbfnsgbNdZp4pK7kLhIchrHMgbIYi4i
3nq/uapKtN0Cl5y66xPAgHJbv8RBbZ0Th45L9xakuezDGx+SoD1J6zu0SS4Ah8X9
8/2ZqHk1VYZ7DFrKtNby5kigcRFg31KPEjA6XlN2HHY2btBs2cE=
=tazb
-----END PGP SIGNATURE-----

