Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C984606A329
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 07:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MZRwdPrd
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdGBh0Lnxz2yFb;
	Mon, 30 Nov 2026 18:39:56 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796024395;
	cv=none; b=nbOomfkAtmTOoGl0o8Qg/2ieBK6Ah+ULX+uvbL82RhwUOTWv0+p7qKUdsV4+TEDVcxP+LVxPQ8sVpeciP00vtz1NnlGxzEu/dP5GD2hoijbI8F8RWsT2c/vuYTDPpWlC1iju4TVGh102dRmLO3TchlwX+GnKgfrFnUT0UHxTfp2MVm/mWVL1oFxizpFpA1CbX2wnB6EjQ2eY4NLXUaUlobcg8MDgpSfBg960efwK0245g7x0pG+4FQ5W4SVT3L+N426u6zwfHxg4nvkaNFKEei3isjTw5jJH2IYKg5djZbVpCZhhhz7tOlTDt5bHKojLyYCso2rin/Nlhu1509lXew==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796024395; c=relaxed/relaxed;
	bh=RFem4KEdJoxfqrkkQQnS+CZkug/0miEZlrjw35Sttog=;
	h=Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Message-Id:References:To; b=Lp+BKOJB+pi+0Pys1/y6k8+vT7vBoGDyf9X45fkCIHQXgEx+vizePXlGgd5gWgRzfLv7BA8a2koPWEYpMZL0t8ks79sRIwXWZ/QoUVVT46iS5VIBAaWVroWSSOsQ7rmYduA58Jt+/JXBeWQbdNwzELmqUm8CwhwGjlzdNXA47RkGtV4RRAefenreMVDMDfXNWtgM3GukIRJtbVpGCbrKIbEucJ1HGyXDYhxX7FkoKqXgsr/cMW0MblaODX4srgrPaACigBk8dulXcMNUyWLhgsPVlSnEwj5cCqIYDdMf+Go+SxCeMnU0tWsnXjPWjntHd+KUlCdzjqhhRkp3TSHP8g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MZRwdPrd; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=venkat88@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MZRwdPrd;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=venkat88@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdGBf6w82z2y1Y
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 18:39:54 +1100 (AEDT)
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5YuQp2323644;
	Mon, 30 Nov 2026 07:39:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=RFem4K
	EdJoxfqrkkQQnS+CZkug/0miEZlrjw35Sttog=; b=MZRwdPrdLb+NLcH/sjTuLr
	5/SCuzg8ZRYuK4NGHg6dLgF3AgczjONkexeZawHsnplAh8vEXYkGjY6IOu8C4bjq
	XzFSCy2a+tPTkVNGy/MlHNTvruywHN7Y+jBAq4uNj8GzWVFHAxpVPpvrwlmteJQa
	XqRP7ISzdbjoqEpOSomf3hnWRXsoHI3z2B6s/cBr4N4hh2iMBWiX2R0N6YxajWlc
	0Rwxl531yRX8zKg6kfDasT59kgS1PZGe6Jxfwm/QcRj8K4X7zSAnBYxiP+a7NRd+
	foSMXgLMFavaSFk+s3OzwyPjCCbliY6dSK+50ViWxolITpNaiOofSIMRljNpgyvQ
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pktxbpk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 07:39:27 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5JV5J3016767;
	Mon, 30 Nov 2026 07:39:27 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j89nvc4b0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 07:39:27 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6AU7dQXp26411528
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 30 Nov 2026 07:39:26 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 254B95805A;
	Mon, 30 Nov 2026 07:39:26 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 729E058054;
	Mon, 30 Nov 2026 07:39:23 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.61.252.130])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Mon, 30 Nov 2026 07:39:23 +0000 (GMT)
Content-Type: text/plain;
	charset=utf-8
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
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.600.51.1.1\))
Subject: Re: [PATCHv3 00/19] powerpc/mm, pseries, powernv: Enable clang
 context analysis
From: Venkat <venkat88@linux.ibm.com>
In-Reply-To: <cover.1795147055.git.ritesh.list@gmail.com>
Date: Mon, 30 Nov 2026 13:09:10 +0530
Cc: linuxppc-dev@lists.ozlabs.org, Madhavan Srinivasan <maddy@linux.ibm.com>,
        linux-kernel@vger.kernel.org, chleroy@kernel.org,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <F094A537-FEBD-4CAC-AB51-16FA07422A19@linux.ibm.com>
References: <cover.1795147055.git.ritesh.list@gmail.com>
To: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
X-Mailer: Apple Mail (2.3864.600.51.1.1)
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=KZZHIgYD c=1 sm=1 tr=0 ts=6b0d2830 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=pGLkceISAAAA:8 a=CSdmRbZznwUpNf599NMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMCBTYWx0ZWRfXwnFlUrKzOcfY
 Bc/FSFTjD4vNbEPr2JVy951CJPQxBxzFvOoNavxIOxXksl1XKTdb53OLuUuadQTp7VKFZj427/b
 cfJhwjnhDEneEnx7T6dFbhFRkj8KhOpE9dDINiG+KA47MiOiiEB5PJM1JMz7TvZC/2hVYyFe/kO
 Nn6E9OtCu8QqCisD5TjSY0lpIAjbaqhSCoxc7bjVHtDrQvBMjl27f2nXKTdPNQPaR17Bv9IjNiT
 5rWCc8NPO0UG9t0UiKQ9ucvU+Lvy2tSeGhdNtc75A37vdkOmgZUM1xq/c4KUjydD6m63H3EybO5
 qToxEjQFLvYC15jBLwiQaNNwPr3UpM9yCY41R7CZmM3YnAqLrwiMKntQKkoUlsuElKpK0wdQuUz
 vGnnDmT3xOdoP3iJ5dd8vaJ7lAdwx2CrK0ZxgHiHiEWj5ktgHeElA1uVlz8hh6J8mNdFGoRoVIm
 Ql3tMoalwCUu02fjl/A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMCBTYWx0ZWRfX+hLXdjVz17Br
 Ap/rRsCswZYXxdpOFuLrq1kJFkrumVwosQ4MfjUT01p1oJpSd0/XFgUlOi2EA5dyHwg5KsyiHG6
 dIgwohVx3QJOm8bEbd3XgwRvA6BbFQs=
X-Proofpoint-ORIG-GUID: DajiGL_QYe0g8p0eNd2Uv94TVp_8Dq22
X-Proofpoint-GUID: WX6feAaI1Tvx-MQ5z3owiE4NhgPzYjEf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 malwarescore=0 adultscore=0 spamscore=0
 suspectscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300030
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Ritesh,

I have tested this series on both pseries LPAR and Baremetal machine.

Toolchain: Clang 24.0.0git (39103f5c4c73), =
CONFIG_WARN_CONTEXT_ANALYSIS=3Dy.
The only extra flag was KCFLAGS=3D-Wno-unsequenced-volatile, to work =
around
an unrelated Clang 24 error on 'jiffies' in kernel/sched/topology.c.


Build (both machines): no -Wthread-safety warnings or errors.

On pseries LPAR:

  - Radix: powerpc/mm selftests 14/14 pass. papr_vpd selftest 8/8 pass.
  - CMM booted with cmm.simulate=3D1: sysfs and cmmthread present.=20
  - Hash (disable_radix, CONFIG_PPC_SUBPAGE_PROT=3Dy): powerpc/mm =
selftests
    14/14 pass plus stress-ng with no errors.

PowerNV bare metal (9006-22C POWER9, skiboot-v6.8, ppc64le, 64K pages):
  - Radix: powerpc/mm selftests pass, stress-ng mmap/vm/mprotect/fork/
    pthread (60s each) pass.
  - Hash (disable_radix, CONFIG_PPC_SUBPAGE_PROT=3Dy): powerpc/mm =
selftests
    14/14 pass. The same stress-ng workloads pass.
  - No BUG/WARNING/lockdep/stall messages in dmesg in any run.

If it makes sense, then please add below tag.

Tested-by: Venkat Rao Bagalkote <venkat88@linux.ibm.com>

Regards,
Venkat.

> On 20 Nov 2026, at 9:32=E2=80=AFAM, Ritesh Harjani (IBM) =
<ritesh.list@gmail.com> wrote:
>=20
> Enable Clang context analysis checking for most of powerpc/mm, pseries =
& powernv
> platforms.
>=20
> Lock acquire and release checking used to be done with Sparse. That =
support was
> removed [1] and replaced with Clang context analysis [2].
>=20
> Note that enabling this caught a real locking rcu bug in =
arch/powerpc/mm
> (Patch-1). Note, more invasive checkers to check what each lock =
protects
> is deferred for later enablement.
>=20
> The series was build tested with LLVM/Clang 23.x
>=20
> [1] 5b63d0ae94cc ("compiler-context-analysis: Remove Sparse support")
> [2] 3269701cb256 ("compiler-context-analysis: Add infrastructure for =
Context Analysis with Clang")
>=20
>=20
> v2 -> v3:
> =3D=3D=3D=3D=3D=3D=3D=3D=3D
> 1. Added patch-3 to remove -Wunused-but-set-variable on 4K with Hash =
(reported
>   by Sashiko).
>=20
> v1 -> v2:
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> 1. Dropped RFC tag, since this series is looking in shape to be =
included for
>   v7.5
> 2. Clubbed both RFC series {pseries|powernv} and mm into one.
> 2. Patch-3 changed the type of i from "unsigned long i" to "int i"
> 3. Fixed commit msg for patch-14 - as pointed by Sashiko
>=20
>=20
> Ritesh Harjani (IBM) (19):
>  powerpc/mm/book3s64: unlock RCU before returning from =
mm_iommu_is_devmem()
>  powerpc/mm/book3s64: Rework tlbie() to remove conditional locking
>  powerpc/64s/hash: Reference all arguments in the 4K =
pte_iterate_hashed_subpages()
>  powerpc/mm/book3s64: Rework native_flush_hash_range() to remove =
conditional locking
>  powerpc/mm/book3s64: Annotate the subpage-protection PTE lock
>  powerpc/mm: Rework nohash TLB broadcast locking
>  powerpc/mm: Enable context analysis
>  powerpc/pseries: Drop inline from hugepage invalidate
>  powerpc/pseries: Rework hugepage invalidate to remove conditional =
locking
>  powerpc/pseries: Rework hash flush to remove conditional locking
>  powerpc/pseries: Add context annotations for the DTL worker lock
>  powerpc/pseries: Annotate the VPD sequence lock context
>  powerpc/pseries: Annotate the RTAS indices sequence lock context
>  powerpc/pseries: Annotate the RTAS physical-attestation sequence lock =
context
>  powerpc/pseries: Annotate the DTL debugfs read lock context
>  powerpc/pseries: Disable context analysis for the CMM hotplug =
notifier
>  powerpc/pseries: Enable context analysis
>  powerpc/powernv: Rework OPAL console write to remove conditional =
locking
>  powerpc/powernv: Enable context analysis
>=20
> arch/powerpc/include/asm/book3s/64/hash-4k.h  |   4 +
> arch/powerpc/mm/Makefile                      |   2 +
> arch/powerpc/mm/book3s32/Makefile             |   2 +
> arch/powerpc/mm/book3s64/Makefile             |   2 +
> arch/powerpc/mm/book3s64/hash_native.c        | 122 +++++++++++-------
> arch/powerpc/mm/book3s64/iommu_api.c          |   6 +-
> arch/powerpc/mm/book3s64/subpage_prot.c       |   2 +
> arch/powerpc/mm/nohash/Makefile               |   2 +
> arch/powerpc/mm/nohash/mmu_context.c          |   1 +
> arch/powerpc/mm/nohash/tlb.c                  |   8 +-
> arch/powerpc/platforms/powernv/Makefile       |   2 +
> arch/powerpc/platforms/powernv/opal.c         |  30 +++--
> arch/powerpc/platforms/pseries/Makefile       |   3 +
> arch/powerpc/platforms/pseries/cmm.c          |   1 +
> arch/powerpc/platforms/pseries/dtl.c          |   8 ++
> arch/powerpc/platforms/pseries/lpar.c         |  59 +++++----
> arch/powerpc/platforms/pseries/papr-indices.c |   3 +
> .../platforms/pseries/papr-phy-attest.c       |   4 +
> arch/powerpc/platforms/pseries/papr-vpd.c     |   3 +
> 19 files changed, 183 insertions(+), 81 deletions(-)
>=20
> --
> 2.39.5
>=20


