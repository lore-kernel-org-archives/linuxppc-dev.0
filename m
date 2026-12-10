Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2DA8606A331
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 13:43:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=smP0AAOY
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlYnL296Gz2yhY;
	Fri, 11 Dec 2026 00:43:18 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796910198;
	cv=none; b=oEVTlxLzeoQlp+RliiAe+Gd3XCI/9W06gex/mboAvKbpZyulScTMMIFx9YFAO3B18OhhQIj/bWC0EG4L7yut6OjoR0RCrDNfRmqcwXxB1+C3G8g6escPe4/3bpaO95aqaHNG49T+Ruyxb3Ezg4ulPe5CxfmCKXPtvkI8z0hVXe3LE4MMpukX2LR2XmY53NyjpcGGm2zNUou+swdw+0TnD5752jzDBwvmCQ34CuUb7NqVHmKD4dIykIZRguv2QJJPzkgfVD6e34gI31f8rg7IdBPDESvD4l853H4WZAru6gAeUgUoWBu//Aleukhz8nTGxrrjWFbM2x3kc6P6+kK8cw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796910198; c=relaxed/relaxed;
	bh=n8smhFIkfup0TY2eNlRLYppUbk55N+1eH0qu8bCEWrc=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=JgsVi/NR2fci8M5+U+qf9w1ZlKxvC47mod3G3rBz04WKp6u5yoUFgArZYhbbjuOkKEwpWbw7PLkg5o8DnDPZZihoYy26XuL93ZuMolzpJnKVV2joa7d/Bdmxe93yaGWO+N607McqWyqUEeP9EZHZrmslkvMv+Ykx3M9A96W/0JAK6Zjl2FtX76Tho1UKsBBuY6IcxPwQVWz7IVBEZx9LLkIGCzxz+XY2l6FQsBmSXyvfWTClv5cU9s8PY0z2aSpobm6rCX6Exi3qnjcMZpCnQ10pso+mLKu/SCexLUa/JpJPPJ14NWZlntl5P6Lp7EoKGwnmdQVC1G8cT7N6uwFLOQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=smP0AAOY; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=nysal@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=smP0AAOY;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=nysal@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlYnK0jgGz2yXj
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 00:43:16 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAD5qHB3495102;
	Thu, 10 Dec 2026 13:42:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=n8smhFIkfup0TY2eNlRLYppUbk55N+1eH0qu8bCEW
	rc=; b=smP0AAOY5V8afaynFqyVK9t0j0tvf+MSHInP5tN/eLX1NGeuIjgYMvQbp
	xHAT5epOxxUZi1qkbj55MMA8iHX/B7mFZEJRqO4xiXi+vcMzGkRJrXT3082CWr1f
	u6vCUOJ2Ix3sPPsPdd15Hflc/I/6rmywNkrepFkV3PwSSoSGZkqqcVBascK0hHH+
	O28J9YfZNTf6FiJCCwkJfChbllNdHva7rWeaORpRMtDDTIS0uPnS2erVaYBbEgg+
	Tv/jG7f8EJR/BVC3zJmlaAEGIL39SjHWSJCNdAVqfzvhfepRWYhhZCGXCpVcHXyC
	4dSoHC1euZj/pJAnMsTnsPJP8ktEQ==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qnv89-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 13:42:46 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA9cJhG146039;
	Thu, 10 Dec 2026 13:42:46 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfsmj0rmf-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 13:42:46 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BADgiNw27722346
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 13:42:45 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9559558065;
	Thu, 10 Dec 2026 13:42:44 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id ADD4458059;
	Thu, 10 Dec 2026 13:42:35 +0000 (GMT)
Received: from li-398ad3cc-28e7-11b2-a85c-e030a5b10d54.ibm.com.com (unknown [9.43.84.74])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 13:42:35 +0000 (GMT)
From: "Nysal Jan K.A." <nysal@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: Jeevitha Palanisamy <jeevitha@linux.ibm.com>,
        David Laight <david.laight.linux@gmail.com>,
        Samir Mulani <samir@linux.ibm.com>, linux-mm@kvack.org,
        "Nysal Jan K.A." <nysal@linux.ibm.com>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Nathan Chancellor <nathan@kernel.org>,
        Nick Desaulniers <ndesaulniers@google.com>,
        Bill Wendling <morbo@google.com>,
        Justin Stitt <justinstitt@google.com>,
        Andrew Morton <akpm@linux-foundation.org>,
        "David Hildenbrand (Arm)" <david@kernel.org>,
        Ryan Roberts <ryan.roberts@arm.com>, Yeoreum Yun <yeoreum.yun@arm.com>,
        Kevin Brodsky <kevin.brodsky@arm.com>,
        "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
        Usama Arif <usama.arif@linux.dev>, linux-kernel@vger.kernel.org,
        llvm@lists.linux.dev
Subject: [PATCH v2 0/3] powerpc: Implement cmpxchg128()
Date: Thu, 10 Dec 2026 19:11:46 +0530
Message-ID: <20261210134202.1595683-1-nysal@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: 9ySta_fUGONObV12Ehv31hFZdqfVvM2E
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MyBTYWx0ZWRfX0GKqoDFd6N+G
 U8+nSKExfN4qAj69SmlKS84LplCFsneH+lLSutUo48blxnLCfz63OLrF7CtkVzJnE+Yfj7Qx1Qa
 qTI98T3QLDFeMjb0nV2bjf+YIQV4lBlo8zI+NpA0JU0EwOdh2BmR8wUfEsQXMPxKbcNx+APKQnF
 OmbhZQF/e2k6cC9oP5odTfE4jCByasbvLfryCo/E1Md4KqyoxxhLcuq6d2FTdjLNMvGoeOH75Q+
 /SlbUvWEpF7wfI7r2fX9AeMapIGYZHOv+xr5erena0fcqdzWzq7bHlL42GQcOkHCSRVupXCrRnf
 LTntUm4tZy1pRu8JiKw1pIJ7korUTojaJSQCYvIb2cJ4jqGCzHIYp5UNEhPFlAawALt9pSkx+3u
 ldrDBCN2syGPCwaA9ut4Jz5/n9tpDdRAY0KtvtZ9FzuQzXGW32MkEypsO0EpCVumjDevXHW+pcR
 5cC7YBmPpKkiLiP9+kw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MyBTYWx0ZWRfX/pjghoKtcsxf
 A5o4HafnC318Swb9ydNX4tLQ7apihQJ+O02LrqQEiP+/5zpMgkatAK6YzBbt7yLzmorvCgcAfm+
 6NHTyi/WfnLGQtV2WLC5jffoQyRHLbE=
X-Proofpoint-GUID: yU1R30wmncUjgwmVbnom4Rw8VJM6AbVn
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b1aac57 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=NEAV23lmAAAA:8
 a=mDV3o1hIAAAA:8 a=So1Eduup0IF1CtLnSYcA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1011 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100053
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds arch_cmpxchg128() and arch_cmpxchg128_local() for
little-endian POWER8 and later, using lqarx/stqcx. This enables
HAVE_CMPXCHG_DOUBLE and HAVE_ALIGNED_STRUCT_PAGE, which gives us:

* SLUB's lockless __update_freelist_fast() path (avoiding slab_lock()).
* kmalloc_nolock(), without which BPF task-local storage creation fails
  with -ENOMEM, and the selftests task_local_data_race and
  struct_ops_assoc (timer subtests) fail. BPF Arena kfuncs were changed
  to be callable from any context. kmalloc_nolock() replaced kvcalloc()
  in the arena allocation paths because kvcalloc() may sleep and take
  ordinary allocator locks, while kmalloc_nolock() can run in NMI or
  non-sleepable contexts.

The lqarx and stqcx. instructions require the 128-bit operand to reside in
a consecutive even/odd register pair. In the Power ISA, the operand uses
big-endian register layout where the most significant and least
significant 64 bits are in the even and odd registers respectively.
Until now this could not be expressed in inline asm without hard
register constraints or local register variables [1].

GCC now supports this through the PTI mode attribute [2,3] for PowerPC
and it will be available in the upcoming GCC 17.0.0 release and has been
backported to 16.2.0, 15.4.0, and 14.5.0. For older GCC releases and Clang
there is a fallback implementation with local register variables. A feature
request to add similar support in Clang has been opened [4].

Additionally, this series enables PPC_HAS_LBARX_LHARX for Power10, which
was previously omitted in the Kconfig.

Changes in v2:
- Leave the exchange from Big-endian to Little-endian in C for better
  code generation
- Switch to using volatile registers in the fallback case to avoid the
  save/restore sequence for non-volatile registers
- Add a comment in Kconfig about compiler versions supporting PTI mode
- Move usage of PTI mode variable into an anonymous union to work
  around an issue with BPF self test failures. GCC uses an internal type
  for PTI mode, which gets included in BTF and breaks BPF program builds
  with Clang.
- Select PPC_HAS_LQARX for Little-endian POWERPC64_CPU as TARGET_CPU
  defaults to power8 in this case
- Add link to Clang feature request for PTI mode

v1: https://lore.kernel.org/linuxppc-dev/20261125174035.1412724-1-nysal@linux.ibm.com

[1] https://github.com/linuxppc/issues/issues/463
[2] https://gcc.gnu.org/bugzilla/show_bug.cgi?id=106895
[3] https://gcc.gnu.org/pipermail/gcc-patches/2026-April/712831.html
[4] https://github.com/llvm/llvm-project/issues/246292

Nysal Jan K.A. (3):
  powerpc: Add support for 128-bit cmpxchg
  powerpc: Implement 128-bit cmpxchg fallback
  powerpc: Enable lbarx/lharx for Power10

 arch/powerpc/Kconfig                   |  11 +++
 arch/powerpc/include/asm/cmpxchg.h     | 117 +++++++++++++++++++++++++
 arch/powerpc/platforms/Kconfig.cputype |   5 ++
 3 files changed, 133 insertions(+)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.52.0


