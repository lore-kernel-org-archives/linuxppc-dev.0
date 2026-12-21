Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B45C8606A31A
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 14:32:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TIE2luxy
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtLLs6XN8z3bTj;
	Tue, 22 Dec 2026 01:32:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797863541;
	cv=none; b=Zfw3x682+WJtUUa1HYRiIO3eL6Fsgp/xUHmx15XSE9VDSe3g8M67sDzOtHbO7U+1Qz/kI+zSfZ6ZIDWCcxKM67BXJUw40NB6GfTo0NFsp4jhZrIS5sThwHtnB78KpbkGOE5zy81hy63j7rWwmwVkBLKYyXQtKWLpwkFdPE1XwlwVU43UZXKK3BfBFIRVnjcIjbF4jXYjvlGcSw6dAkNwvSacWOCOxMLLj/rzzW2atHbjlRVosU9P9Hc/xFeXZ3FPH2W/3+2QLBEsNfE5fFLJQxxsHMNnSPEPdPNtR8jv/SokKo+hEtnm6BaQwnfEVFU4BuAzmvq5nvDHEkrODuw2bg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797863541; c=relaxed/relaxed;
	bh=LNCLEk2uelDgbSqdUNth7c4FNXzhCOJ8DiUzu+SLVww=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=jIWQs983LuiFj9HEXIdYoAC1c3j4n41j6QDuHqKAYg1ZCRI6y6CyAeDQ43HfzoEG+aJtpcP90YHZyfIjBVZUErHGeBnmCA0tC4vVJEd+o5m+GC0e9hOVim+bSKG0l3Sf1F9lCcYCNZQKFSUZ2SxNP2BHWQXaMEnxaKeINsR/mintQej7mapFumTqzOPWwKkyMogTJDrTgkkRvfN9m6XgaZ9j1LYEwtZsCenpdtqlr0Z36S2E6SRR4R7kjcd66gUV3GBo8kCn196wC25i+TIDrDro72Qp+XA4xsRi2lAxQYvYVdXvKZrvXsuL6oNOsKy1Zuxpm7UJDmZd9Vhnx0agiQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TIE2luxy; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TIE2luxy;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtLLs0xdPz3c6n
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 01:32:20 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUJee1488891;
	Mon, 21 Dec 2026 14:32:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=LNCLEk2uelDgbSqdU
	Nth7c4FNXzhCOJ8DiUzu+SLVww=; b=TIE2luxy3qlC6/IxzsDxP7mmqggBQM/nE
	+PVFArOM0jdcLYqCVa7nyhsOBEMfKfX079RtPudNYw0tY03NI6Wm+kOIfaOUWNRB
	YKjNDTXRsMj/GMX5E02usq6T0CQReVUtl+VL6b5V3iEZotWRbIqDxaCJaGjfpv/B
	4zb+TFdoiX1RyBclpngCASauK0TyQlPWYGaoitUdy9BZSNxvGQ2suiZAXSupvxOC
	MO0wBcBGtS/tkz3CwvLP/JuosiJ0HaanVUiOFBqJHGYlXZYGes6WZeV1gyfDSpDZ
	g298evtyOL1BI28qcS2MVoTzhMknVKIgXf02zv9eHKFG/n+5xfShw==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2uepaee-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:32:09 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBYDT73214301;
	Mon, 21 Dec 2026 14:32:08 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp48pw9t8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:32:08 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLEW6gB66060720
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 14:32:06 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D769A58063;
	Mon, 21 Dec 2026 14:32:05 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 63D105805E;
	Mon, 21 Dec 2026 14:31:57 +0000 (GMT)
Received: from Narayanas-MacBook-Pro.ibm.com (unknown [9.39.20.4])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 14:31:57 +0000 (GMT)
From: Narayana Murty N <nnmlinux@linux.ibm.com>
To: David Matlack <dmatlack@google.com>, Alex Williamson <alex@shazbot.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Nathan Chancellor <nathan@kernel.org>,
        Nick Desaulniers <ndesaulniers@google.com>,
        Bill Wendling <morbo@google.com>,
        Justin Stitt <justinstitt@google.com>,
        Vipin Sharma <vipinsh@google.com>,
        Raghavendra Rao Ananta <rananta@google.com>,
        Alex Mastro <amastro@fb.com>, Sean Christopherson <seanjc@google.com>,
        Jason Gunthorpe <jgg@ziepe.ca>, Rubin Du <rubind@nvidia.com>,
        Josh Hilke <jrhilke@google.com>,
        Shivaprasad G Bhat <sbhat@linux.ibm.com>,
        Harsh Prateek Bora <harshpb@linux.ibm.com>, kvm@vger.kernel.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-kselftest@vger.kernel.org, llvm@lists.linux.dev,
        linuxppc-dev@lists.ozlabs.org
Subject: [PATCH 02/15] vfio: selftests: Enable builds on 64-bit PowerPC
Date: Mon, 21 Dec 2026 20:00:56 +0530
Message-ID: <20261221143109.90438-3-nnmlinux@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221143109.90438-1-nnmlinux@linux.ibm.com>
References: <20261221143109.90438-1-nnmlinux@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX6LhXoAHUH3F8
 545xxYWdUWliKlqp16nFkmkcDRge7PQttkU//kaxozAKh4Se0Uzy0QtATImrx4fenFxk2N0Q2EL
 s8vhpaOAAkCGO0DEqxnrUnYEQSIHRmkjFS/YQkLYgtlCJLqoxjbCgVJSC3zNuJgdfRA55oKC8y0
 KDgydHU29zlnYizWkEJ29VbA8WzCkAUPpKVZkZsJyVZl/vILAjmy6PLAnydsuJ71imbMrkxnbuF
 CkaGolPfWkM8jg6De3OFysLML3rj9SK01LM/3b4HA+w8zf1e5AZpu/hqkrYd65MPqhN0vZYuwe4
 ty8ylilvMklURCgTeHIGRo5ucWCJ6BKlB20+q8RRduAFjhxYZxztwEYPBDrNdWkE0TJZdRN6tJg
 xSXCFyTQCKWkwnfDjavNvlC4Ygq39UH9z09+RMCSxPfe5/gKEtXpY0I2sIk681227hyK7+a4qUK
 wtEnNKSBasYikkWdsRQ==
X-Proofpoint-ORIG-GUID: GpYvoJ0hTeLoFauyl8ZGEPTaqpBEkY4P
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b293869 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=Vu1wAlFlbJJbBKdc7eAA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX57g/Cs4vrlfJ
 FrbK0pe3rP1fpm5chJwZLJ3/UZJddV70PxNB2rBEz5++rVo7j2XonCVYVQfdeB7vmsPgL9KIG/C
 Jyd/VfQhGdSxpJyvn4rHpI/+mpRhRnM=
X-Proofpoint-GUID: -2TLaO3tR8GGoxkIFDRMPxFPu4E6NLgZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 clxscore=1011 priorityscore=1501 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210035
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add 64-bit PowerPC to the architectures supported by the VFIO
selftests.

Since ARCH=powerpc also covers 32-bit targets, probe the effective
compiler for __powerpc64__. Account for GCC and LLVM target selection
and report compiler invocation failures instead of silently skipping
the build.

Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
---
 tools/testing/selftests/vfio/Makefile | 41 ++++++++++++++++++++++++++-
 1 file changed, 40 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/vfio/Makefile b/tools/testing/selftests/vfio/Makefile
index 2c32c48db509..0dbaed5eaa91 100644
--- a/tools/testing/selftests/vfio/Makefile
+++ b/tools/testing/selftests/vfio/Makefile
@@ -1,6 +1,45 @@
 ARCH ?= $(shell uname -m)
 
-ifeq (,$(filter $(ARCH),aarch64 arm64 x86 x86_64))
+VFIO_ARCH_SUPPORTED := $(filter $(ARCH),aarch64 arm64 x86 x86_64)
+
+# The top-level selftests Makefile normalizes ppc64/ppc64le to ARCH=powerpc,
+# which also covers 32-bit PowerPC. Only build for 64-bit targets, so ask the
+# compiler that lib.mk is going to select what it targets. lib.mk has not been
+# included yet, so mirror its logic: it assigns CC unconditionally, which only
+# a command line CC (or an override) can beat, and otherwise uses clang with
+# the target of CROSS_COMPILE or ARCH for LLVM=, and $(CROSS_COMPILE)gcc if not.
+# lib.mk appends --target= to CLANG_FLAGS, so the generated target comes last.
+# The flags are those of the compile rules below: a command line CFLAGS
+# replaces the CFLAGS assignments of this Makefile and lib.mk.
+ifneq (,$(filter $(ARCH),powerpc ppc64 ppc64le))
+ifneq (,$(filter command% %override,$(origin CC)))
+VFIO_PPC_CC := $(CC)
+else ifneq ($(LLVM),)
+ifeq ($(CROSS_COMPILE)$(filter powerpc,$(ARCH)),)
+$(error Specify CROSS_COMPILE or ARCH=powerpc to select the clang target)
+endif
+VFIO_PPC_CC := $(if $(filter %/,$(LLVM)),$(LLVM))clang$(if $(filter -%,$(LLVM)),$(LLVM)) \
+	       $(CLANG_FLAGS) \
+	       $(if $(CROSS_COMPILE),--target=$(notdir $(CROSS_COMPILE:%-=%)),--target=powerpc64le-linux-gnu)
+else
+VFIO_PPC_CC := $(CROSS_COMPILE)gcc
+endif
+ifneq (,$(filter command% %override,$(origin CFLAGS)))
+VFIO_PPC_CFLAGS := $(CFLAGS)
+else
+VFIO_PPC_CFLAGS := $(USERCFLAGS) $(EXTRA_CFLAGS)
+endif
+VFIO_PPC_PROBE := $(shell echo __powerpc64__ | $(VFIO_PPC_CC) $(VFIO_PPC_CFLAGS) $(CPPFLAGS) $(TARGET_ARCH) -x c -E -P - 2>/dev/null && echo ok)
+# A compiler that cannot be run is an error, not a 32-bit target.
+ifeq (,$(filter ok,$(VFIO_PPC_PROBE)))
+$(error Cannot run '$(VFIO_PPC_CC)' to detect the PowerPC word size)
+endif
+ifneq (,$(filter 1,$(VFIO_PPC_PROBE)))
+VFIO_ARCH_SUPPORTED := $(ARCH)
+endif
+endif
+
+ifeq (,$(VFIO_ARCH_SUPPORTED))
 # Do nothing on unsupported architectures
 include ../lib.mk
 else
-- 
2.54.0


