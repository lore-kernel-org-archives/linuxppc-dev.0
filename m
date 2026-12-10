Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D41606A32F
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 13:43:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=NT7UIRKj
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlYnc1zCPz2yhY;
	Fri, 11 Dec 2026 00:43:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796910212;
	cv=none; b=E/9SH4x4fjkt3Mai4ZiWyR8BrIxPMM/k4HIpF3sb3l/BL7lMWA3vSytTr6NmT7wFZ40+pabDSyyPgglJ/ORIVdB208i/cRVajCmnJtcaFqYdbSiTjZxMBN2FHFkKp9Ctqu2/WP6ZUAjC+qn0S/j+kbImONazoB+QMajw9i/suO8uM9pEKpRzsBGM0vh6dUda1KQSXqZz/K1Bku9jC3k7dqrF3P5PEedZ11xEXS1MbQl/6aUWZmQjyzcRDXWwe4C2ra0H9AuOdRYCEAEnMQRglvB6w6y0JfCdwZVWDC7vqEn/oiINLSESzBr+cvpQqfuTpYMvqI8kfREOJQhTJqP7sA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796910212; c=relaxed/relaxed;
	bh=T90axLgE4fTsxjvQ+nakRNEM0px1dlwp1GHaM7/BZvc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=SLyYWBMUWF5DpTBEz4LtOfO4ofISaXyPJPpfhnt7U3rGBeYwdSE3YPuFSGE8M2rY7TYhwTcc7/8fBw6A2ytffmY5pKYyjw7JVXJZnLNV3oMgIlnO8ugKDXsmdvwM1WzB9cVMDE1Q4FwrXEbW8J0HAr+Erioejx1reJSov01Hojk8eh3VPqDwepI8bsDae0sgeQ35hkQFfaPdEEHKz3/DLr4k4mzh9abDToWg63pSXV8rJA7ZdMX06Fek/cw0w4bmb8i50isudR88CGAtJjHr29hJlWoh1awvLiMayQoO6Gap5Ki4Q9yvq5w5KDKzzOuedhixC9zgrHbdoTvd1evqnw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=NT7UIRKj; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=nysal@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=NT7UIRKj;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=nysal@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlYnb3LFpz2yXj
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 00:43:31 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BABq6c73495389;
	Thu, 10 Dec 2026 13:43:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=T90axLgE4fTsxjvQ+
	nakRNEM0px1dlwp1GHaM7/BZvc=; b=NT7UIRKjYrqVyijRZDlkYBg4HTa+eDHzC
	knC8TYthY2OwzbCQABi/cueM3v4BPNEywADZMMobmC2yCsz/KUsM0Xytt5E8hTC4
	mOUUJ3OJ4frIVRCOBqdSeUvXa1l/KiLdUOmOXV87ZvGHbKJkxgVCjlkeF+HMdQdV
	76EuGhBSTcR0Qd/WqGiyVEjxAJXCiqdppViJnksgEMhs17r10c4d1Y5DH+nU0fB9
	vaCASIJxIBLDIsZTgZTNOC+S7Iu/HzCuXQnbI+/1pdEKpOMbh3qkEayC7OOXWWdK
	+AaZjC+VHpsgk7XQrO39JH3Lye9328tgBq5skcvsySDfAdKlapZdw==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qnv98-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 13:43:09 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BABvsRA1803881;
	Thu, 10 Dec 2026 13:43:08 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jegf6se04-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 13:43:08 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BADh72c13304398
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 13:43:07 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D7ECB58059;
	Thu, 10 Dec 2026 13:43:06 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E45AE58062;
	Thu, 10 Dec 2026 13:42:57 +0000 (GMT)
Received: from li-398ad3cc-28e7-11b2-a85c-e030a5b10d54.ibm.com.com (unknown [9.43.84.74])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 13:42:57 +0000 (GMT)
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
        "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
        "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
        Kevin Brodsky <kevin.brodsky@arm.com>,
        Usama Arif <usama.arif@linux.dev>, linux-kernel@vger.kernel.org,
        llvm@lists.linux.dev
Subject: [PATCH v2 1/3] powerpc: Add support for 128-bit cmpxchg
Date: Thu, 10 Dec 2026 19:11:47 +0530
Message-ID: <20261210134202.1595683-2-nysal@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134202.1595683-1-nysal@linux.ibm.com>
References: <20261210134202.1595683-1-nysal@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: euTH20RSJp6W6Nzd1B8grvIOT5buagSD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MyBTYWx0ZWRfXxIk4P246sdZz
 KQ94cxHDxqeRaS1XhsFwzY2tLWt5VRdH3+DEeGayqN0TJ5yBFgmkUtzb3xhD0Sj5bykU9wWMasc
 Uta8LbDY5RmVso4iyItCLVJ00egRfemp+eaU1sseyaTF6F1JvRb3CiO7EHnV0bQcrWxvlulTK+o
 IdD9tXr4f7evi9vTZSuvLuYPJdQ95yH8HngeNbl1SRc+fbqTibhJSuqTAiFuYSpM3HXrXT+aAAS
 rAJ2zTIapbxPk9IURirUjskcsyuekeuf0HFoY5Jlo3W+vAbKaHMhr7ifX9rrUXyRAYYgy6vtCi7
 vqTkj0XMH6L+huP/Qt94kYBHxFaLDxSgvZ+yYV8DSl98d1I7JL07knGeLdXSRp9nxjBdMcjvu3c
 3ecXbFK1/mVCkvfTQVdgAFsb/pB0jagn5hAuAU9s+e4TAGzg19IieXqkpFOv/0hklCiS9FKF/fM
 sEOOkrxJ0WKkRSYxhMQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MyBTYWx0ZWRfX/qSTn0ZsonWD
 0cKhgCeIa+nX/rMKaGxD33FS3pqAx5dE8MTM4RrIZ+64xwkxx4rAKkzX39zZHibCI5KkrBh0qF3
 6lcxkLCgeP4i/Kz4Xvo1awF88cAluHo=
X-Proofpoint-GUID: l9Nt3lUZ5rUHwP2611jx3vX0A8V2VeHU
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b1aac6e cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=NEAV23lmAAAA:8 a=mDV3o1hIAAAA:8 a=VnNF1IyMAAAA:8
 a=dLrBD1H_gdV4_ObNnMQA:9 a=FBDQ_9kEivOruIPM:21
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1011 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100053
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement arch_cmpxchg128() and arch_cmpxchg128_local() for 64-bit
little-endian PowerPC (POWER8 and later) using the lqarx and stqcx.
instructions.

This enables HAVE_CMPXCHG_DOUBLE, which allows SLUB to use the lockless
__update_freelist_fast() path and provides kmalloc_nolock() required by
BPF task-local storage and arena allocations.

Select HAVE_ALIGNED_STRUCT_PAGE to ensure 16-byte alignment for struct
page as required by quadword load/store instructions.

The lqarx and stqcx. instructions require a consecutive even/odd
register pair, with the most significant 64 bits in the even register
and the least significant 64 bits in the odd register. Leverage GCC's
PTI mode variable attribute to allow the compiler to allocate suitable
register pairs. On little-endian, the halves are swapped to match the
memory layout.

Link: https://github.com/linuxppc/issues/issues/463
Link: https://gcc.gnu.org/bugzilla/show_bug.cgi?id=106895
Link: https://github.com/llvm/llvm-project/issues/246292
Signed-off-by: Nysal Jan K.A. <nysal@linux.ibm.com>
---
 arch/powerpc/Kconfig                   | 11 ++++
 arch/powerpc/include/asm/cmpxchg.h     | 78 ++++++++++++++++++++++++++
 arch/powerpc/platforms/Kconfig.cputype |  4 ++
 3 files changed, 93 insertions(+)

diff --git a/arch/powerpc/Kconfig b/arch/powerpc/Kconfig
index c3b6cd655606..fc6350c733d2 100644
--- a/arch/powerpc/Kconfig
+++ b/arch/powerpc/Kconfig
@@ -15,6 +15,12 @@ config CC_HAS_PCREL
 	# do pcrel yet.
 	def_bool PPC64 && CC_IS_GCC && $(cc-option, -mcpu=power10 -mpcrel)
 
+config CC_HAS_PTI_MODE_VAR_ATTR
+	def_bool $(success,echo 'void foo(void) { unsigned __int128 u128 __attribute__((__mode__(PTI))); }' | $(CC) $(CLANG_FLAGS) -x c - -c -o /dev/null)
+	# gcc: https://gcc.gnu.org/bugzilla/show_bug.cgi?id=106895 - first fixed in
+	# 17.0.0, backported in 16.2.0, 15.4.0, and 14.5.0
+	# clang: not supported - https://github.com/llvm/llvm-project/issues/246292
+
 config 32BIT
 	bool
 	default y if PPC32
@@ -214,6 +220,7 @@ config PPC
 	select GENERIC_PCI_IOMAP		if PCI
 	select GENERIC_SMP_IDLE_THREAD
 	select HAS_IOPORT			if PCI
+	select HAVE_ALIGNED_STRUCT_PAGE		if PPC_HAS_LQARX && CPU_LITTLE_ENDIAN && CC_HAS_PTI_MODE_VAR_ATTR
 	select HAVE_ARCH_AUDITSYSCALL
 	select HAVE_ARCH_HUGE_VMALLOC		if HAVE_ARCH_HUGE_VMAP
 	select HAVE_ARCH_HUGE_VMAP		if PPC_RADIX_MMU || PPC_8xx
@@ -234,6 +241,7 @@ config PPC
 	select HAVE_ARCH_SECCOMP_FILTER
 	select HAVE_ARCH_TRACEHOOK
 	select HAVE_ASM_MODVERSIONS
+	select HAVE_CMPXCHG_DOUBLE		if PPC_HAS_LQARX && CPU_LITTLE_ENDIAN && CC_HAS_PTI_MODE_VAR_ATTR
 	select HAVE_CONTEXT_TRACKING_USER
 	select HAVE_C_RECORDMCOUNT
 	select HAVE_DEBUG_KMEMLEAK
@@ -341,6 +349,9 @@ config PPC_BARRIER_NOSPEC
 config PPC_HAS_LBARX_LHARX
 	bool
 
+config PPC_HAS_LQARX
+	bool
+
 config EARLY_PRINTK
 	bool
 	default y
diff --git a/arch/powerpc/include/asm/cmpxchg.h b/arch/powerpc/include/asm/cmpxchg.h
index dbb50c06f0bf..f57478ccdfff 100644
--- a/arch/powerpc/include/asm/cmpxchg.h
+++ b/arch/powerpc/include/asm/cmpxchg.h
@@ -6,6 +6,7 @@
 #include <linux/compiler.h>
 #include <asm/synch.h>
 #include <linux/bug.h>
+#include <linux/types.h>
 
 #ifdef __BIG_ENDIAN
 #define BITOFF_CAL(size, off)	((sizeof(u32) - size - off) * BITS_PER_BYTE)
@@ -617,6 +618,83 @@ __cmpxchg_u64_acquire(u64 *p, unsigned long old, unsigned long new)
 }
 #endif
 
+#ifdef CONFIG_HAVE_CMPXCHG_DOUBLE
+
+union __u128_halves {
+	u128 full;
+	struct {
+		u64 low, high;
+	};
+};
+
+#define __CMPXCHG128(name, entry_mb, exit_mb)			\
+static __always_inline u128					\
+__cmpxchg_u128##name(volatile u128 *p, u128 old, u128 new)	\
+{								\
+	/*							\
+	 * lqarx/stqcx. require a consecutive even/odd register \
+	 * pair for the operand, where the most and least	\
+	 * significant 64-bits are in the even and odd		\
+	 * registers respectively (Big-endian register layout). \
+	 * PTI mode attribute gets us a register pair that	\
+	 * meets these conditions. The field names in the below	\
+	 * union refer to the register pair view, not memory	\
+	 * order.						\
+	 */							\
+	union {							\
+		u128 full __mode(PTI);				\
+		struct {					\
+			u64 high, low;				\
+		};						\
+	} tmp, ret;						\
+								\
+	__asm__ __volatile__ (					\
+	entry_mb						\
+"1:     lqarx   %[ret],0,%[ptr]\n"				\
+"       xor     %L[tmp],%L[ret],%[old]\n"			\
+"       xor     %[tmp],%[ret],%L[old]\n"			\
+"       or.     %[tmp],%[tmp],%L[tmp]\n"			\
+"       bne-    2f\n"						\
+"       mr      %L[tmp],%[new]\n"				\
+"       mr      %[tmp],%L[new]\n"				\
+"       stqcx.  %[tmp],0,%[ptr]\n"				\
+"       bne-    1b\n"						\
+	exit_mb							\
+"2:\n"								\
+	: [ret] "=&r" (ret.full),                               \
+	  [tmp] "=&r" (tmp.full), "+m" (*p)                     \
+	: [ptr] "r" (p),					\
+	  [old] "r" (old),					\
+	  [new] "r" (new)					\
+	: "cc", "memory");					\
+								\
+	union __u128_halves retval = {				\
+		.low  = ret.low,				\
+		.high = ret.high				\
+	};							\
+	return retval.full;					\
+}
+
+__CMPXCHG128(, PPC_ATOMIC_ENTRY_BARRIER, PPC_ATOMIC_EXIT_BARRIER)
+__CMPXCHG128(_local, ,)
+
+#undef __CMPXCHG128
+
+#define system_has_cmpxchg128() 1
+
+#define arch_cmpxchg128(ptr, o, n)				\
+({								\
+	BUILD_BUG_ON(sizeof(*(ptr)) != 16);			\
+	__cmpxchg_u128((ptr), (o), (n));			\
+})
+
+#define arch_cmpxchg128_local(ptr, o, n)			\
+({								\
+	BUILD_BUG_ON(sizeof(*(ptr)) != 16);			\
+	__cmpxchg_u128_local((ptr), (o), (n));			\
+})
+#endif
+
 static __always_inline unsigned long
 __cmpxchg(volatile void *ptr, unsigned long old, unsigned long new,
 	  unsigned int size)
diff --git a/arch/powerpc/platforms/Kconfig.cputype b/arch/powerpc/platforms/Kconfig.cputype
index f0adbf7ecb7f..f9b5e22dba36 100644
--- a/arch/powerpc/platforms/Kconfig.cputype
+++ b/arch/powerpc/platforms/Kconfig.cputype
@@ -129,6 +129,7 @@ config POWERPC64_CPU
 	select ARCH_HAS_FAST_MULTIPLIER if CPU_LITTLE_ENDIAN
 	select PPC_64S_HASH_MMU
 	select PPC_HAS_LBARX_LHARX if CPU_LITTLE_ENDIAN
+	select PPC_HAS_LQARX if CPU_LITTLE_ENDIAN
 
 config POWERPC_CPU
 	bool "Generic 32 bits powerpc"
@@ -163,12 +164,14 @@ config POWER8_CPU
 	select ARCH_HAS_FAST_MULTIPLIER
 	select PPC_64S_HASH_MMU
 	select PPC_HAS_LBARX_LHARX
+	select PPC_HAS_LQARX
 
 config POWER9_CPU
 	bool "POWER9"
 	depends on PPC_BOOK3S_64
 	select ARCH_HAS_FAST_MULTIPLIER
 	select PPC_HAS_LBARX_LHARX
+	select PPC_HAS_LQARX
 
 config POWER10_CPU
 	bool "POWER10"
@@ -176,6 +179,7 @@ config POWER10_CPU
 	select ARCH_HAS_FAST_MULTIPLIER
 	select PPC_HAVE_PREFIXED_SUPPORT
 	select PPC_HAVE_PCREL_SUPPORT
+	select PPC_HAS_LQARX
 
 config E5500_CPU
 	bool "Freescale e5500"
-- 
2.52.0


