Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E6F606A33B
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 14:32:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CYl4Hyhr
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtLMM0zcTz3c2W;
	Tue, 22 Dec 2026 01:32:47 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797863567;
	cv=none; b=GMDFMoobkbAhbBuKr+q71gzsboMRBF8jMXX0gJFGMK/FBQbdFyWhUq32Wy6XZJGVMHaraW1LZUDwG1oo4kPtQXhqkNoYxzW6Xpj4I/6DV5mbUbKqHkgqwV5ilWKTQ1Xlc9x9KgB3UCp2SvQo8ZNemnErVqsTnTrOfd+L3Uuvjf8mbMqrRuYpXkkzMnxA9PDuL9zJ0QgbxLYWpq/HPwSkucAvvFhCRZy57o1/4A2+6TkrGpyzNFY6MLXMU6xSidG7dII80pzcF6atNERZSi0JMVQhaLXH4ypjNfM72+RONcMFTBDYQ6CnpFvaxuTH/jWFgL0Qjd78JdRmaHmysj+yfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797863567; c=relaxed/relaxed;
	bh=Gks26Lm/XuavfaZbq8d8sv7OjGFnTgME7q+m9nN/eeI=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=HugIMzfbYnCLbEjMqUx+S73zDu5a8zuKvMdfBoMEaTOMp69GOSWJQiSTm9L7HeBNfx9x6nWOG7ChRu2r+dSuS0jZRDhypTgr4dlvf91KuQKh0Ne6QLj6MEt8ZSOZ0xR63P/uEW7IzEqlEgVyEOrJsJsjzsel+Vs08ZYmXhqsEgjiqHXphd4jwKq7EaezOWHM/8WCXErCpISWl96TnbmszvzD+I9WQdrVfcbd58zoTBdB13BjVbXGZMxxJ++iCuBJnOtKKo5dMTZExDXbVs7OHicECHBNWzQK8cdDqektxMnq/jSCN2DZTKcqoBzUP1uO04kg2oIp5IIQHX2uyJxmFw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CYl4Hyhr; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CYl4Hyhr;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtLML21Pyz3c2Z
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 01:32:46 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBULCn174243;
	Mon, 21 Dec 2026 14:32:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=Gks26Lm/XuavfaZbq
	8d8sv7OjGFnTgME7q+m9nN/eeI=; b=CYl4HyhrbmYoY6HB7rg0usASauJk+qsMl
	1e5UZ7PsIy03HRMKmF+npbkd02mUfm4o5aDBJdnH/JaAjordBQQCKJIui+J+KJlU
	M69sTPO56vk1Qwe265p7wk2TozQpe3kTt5u6E5SXbhbgpUnbeI3DbMo9vjgm0y3L
	1PEB69Dr2bgNQn3yIwbFBB6HbJzRiovi8yyXCTPcRofiMd+Vmi4jOah2Rv5/qioX
	M4UyS86bUzNFbhteH6+yW1ixUZ6kNpsVt6CHhGumHJiSh4Lf8Mheo1gHshJpnCG5
	Hq0jQg+Yp1g62I9YB2kTnAaTmbMVxt3yiVa20DMjukIt8vOILdmQA==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfpagq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:32:35 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBYDws3214306;
	Mon, 21 Dec 2026 14:32:34 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp48pw9vk-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:32:34 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLEWXii30868042
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 14:32:33 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 53DB658063;
	Mon, 21 Dec 2026 14:32:33 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D35845805E;
	Mon, 21 Dec 2026 14:32:24 +0000 (GMT)
Received: from Narayanas-MacBook-Pro.ibm.com (unknown [9.39.20.4])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 14:32:24 +0000 (GMT)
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
Subject: [PATCH 05/15] vfio: selftests: Add sPAPR TCE v2 IOMMU support
Date: Mon, 21 Dec 2026 20:00:59 +0530
Message-ID: <20261221143109.90438-6-nnmlinux@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: xm4Z98VWPqPLk-fPf0UGZLB2nTANUnVy
X-Proofpoint-GUID: mtXa3B9qAws8HqKCbyMr8ZjfxxpgWjFy
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b293883 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=QCGfEXOeKLB-YOmnERAA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfXzrYZ5fL0+0Xq
 Agcc2E1j6oLAIqE/zg+4l4FsZcfaBDHgn7qjB4gWOGWJT1Z4Gc1VhyLnfWrYCdvCFIFxcOz6T2K
 EwguKK926EnXQk2VhGJ1aevf+/bTcSU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX/uh324WsnwlD
 4rZXJPJZV7sshiPipDQlqRM6vxTM7vgOo37voj7JjgPQwd0hc3XeInUG3MeBg8LubE3+a4kww6J
 JtO9eDB1bO6iSq1Qx9usOM8DuaFqwFlx9u/VyN9TFfbIFQjXRqbvy9YM6GJVKmpe29cGCaCTCR/
 3rquY+F/eTj6NQVkV0hfzBcV4QeZREbElxpGEvm/LjzKIFX2YWl1pHQnIfIVgLn8TE6jnRH1J3H
 9j0lDXoa5DBgOdXhHeC5LbclqAqlpe418bR+rSkRjXTimyQEQiRRMHAisCXWIvR6xurB4n/d+X/
 mFlcM73TkuHm9WgAbuK21ZeJJHB+eN7KmFBkWxZzZ2v2B6W3OhAXITw0dE4SGquahr2edcM4vpd
 0n+DR7T8Nhr1q9rAjEHCQ5Xz4eDY9bjlVlD5BcyxhbwEt8QWGt7LS6MDVjVUUvsQ0sL7azt/o07
 lZGakEDnyPi5PjicAeg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1011
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210035
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the sPAPR TCE v2 mode of the legacy VFIO container and discover
its default DMA window and dynamic window capabilities. Skip devices
without a usable default window.

Keep sPAPR-specific initialization in iommu_spapr.c, with inline
stubs for other architectures.

Defer default mode selection and generic mapping test variants
until memory registration support is available.

Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
---
 .../vfio/lib/include/libvfio/iommu.h          |   9 ++
 .../vfio/lib/include/libvfio/iommu_spapr.h    | 109 +++++++++++++++++
 tools/testing/selftests/vfio/lib/iommu.c      |   7 ++
 .../testing/selftests/vfio/lib/iommu_spapr.c  | 110 ++++++++++++++++++
 tools/testing/selftests/vfio/lib/libvfio.mk   |   4 +
 .../selftests/vfio/lib/vfio_pci_device.c      |   2 +
 6 files changed, 241 insertions(+)
 create mode 100644 tools/testing/selftests/vfio/lib/include/libvfio/iommu_spapr.h
 create mode 100644 tools/testing/selftests/vfio/lib/iommu_spapr.c

diff --git a/tools/testing/selftests/vfio/lib/include/libvfio/iommu.h b/tools/testing/selftests/vfio/lib/include/libvfio/iommu.h
index 050f06979a7e..bab63fe85397 100644
--- a/tools/testing/selftests/vfio/lib/include/libvfio/iommu.h
+++ b/tools/testing/selftests/vfio/lib/include/libvfio/iommu.h
@@ -4,8 +4,10 @@
 
 #include <linux/list.h>
 #include <linux/types.h>
+#include <linux/vfio.h>
 
 #include <libvfio/assert.h>
+#include <libvfio/iommu_spapr.h>
 
 typedef u64 iova_t;
 
@@ -28,8 +30,14 @@ struct iommu {
 	int iommufd;
 	u32 ioas_id;
 	struct list_head dma_regions;
+	struct iommu_spapr spapr;
 };
 
+static inline bool iommu_is_spapr(const struct iommu *iommu)
+{
+	return iommu->mode->iommu_type == VFIO_SPAPR_TCE_v2_IOMMU;
+}
+
 /*
  * Return true if the running kernel supports @iommu_mode. Fails the test if
  * @iommu_mode is not a known mode.
@@ -80,6 +88,7 @@ struct iommu_iova_range *iommu_iova_ranges(struct iommu *iommu, u32 *nranges);
 #define MODE_VFIO_TYPE1V2_IOMMU "vfio_type1v2_iommu"
 #define MODE_IOMMUFD_COMPAT_TYPE1 "iommufd_compat_type1"
 #define MODE_IOMMUFD_COMPAT_TYPE1V2 "iommufd_compat_type1v2"
+#define MODE_VFIO_SPAPR_TCE_V2_IOMMU "vfio_spapr_tce_v2_iommu"
 #define MODE_IOMMUFD "iommufd"
 
 /*
diff --git a/tools/testing/selftests/vfio/lib/include/libvfio/iommu_spapr.h b/tools/testing/selftests/vfio/lib/include/libvfio/iommu_spapr.h
new file mode 100644
index 000000000000..24c269bcb3fd
--- /dev/null
+++ b/tools/testing/selftests/vfio/lib/include/libvfio/iommu_spapr.h
@@ -0,0 +1,109 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef SELFTESTS_VFIO_LIB_INCLUDE_LIBVFIO_IOMMU_SPAPR_H
+#define SELFTESTS_VFIO_LIB_INCLUDE_LIBVFIO_IOMMU_SPAPR_H
+
+#include <errno.h>
+#include <stdbool.h>
+#include <stddef.h>
+
+#include <linux/overflow.h>
+#include <linux/types.h>
+
+struct iommu;
+struct iommu_iova_range;
+struct dma_region;
+
+/* Page size of the default window, which the kernel creates with 4K pages. */
+#define SPAPR_DEFAULT_WINDOW_PAGE_SHIFT	12
+
+/*
+ * A DMA window of the sPAPR TCE v2 IOMMU.
+ *
+ * @owned is true for a window created by the selftest, which is the only kind
+ * of window the selftest may remove. The platform's default window is never
+ * owned by the selftest.
+ */
+struct iommu_spapr_window {
+	u64 start;
+	u64 size;
+	u32 page_shift;
+	bool valid;
+	bool owned;
+};
+
+/*
+ * sPAPR TCE v2 state of a struct iommu.
+ *
+ * @default_window is the window provided by the platform. @ddw is the dynamic
+ * window created by the selftest, if any. @active is the window used for IOVA
+ * allocation: NULL until the IOMMU is initialized, then either &@default_window
+ * or &@ddw.
+ */
+struct iommu_spapr {
+	bool initialized;
+	bool ddw_supported;
+	u64 pgsizes;
+	u32 max_windows;
+	u32 levels;
+	struct iommu_spapr_window default_window;
+	struct iommu_spapr_window ddw;
+	struct iommu_spapr_window *active;
+};
+
+static inline bool
+iommu_spapr_window_last(const struct iommu_spapr_window *window, u64 *last)
+{
+	/* A window of one byte has no range with start < last. */
+	if (!window->valid || window->size < 2)
+		return false;
+
+	return !check_add_overflow(window->start, window->size - 1, last);
+}
+
+#ifdef __powerpc64__
+
+/*
+ * Query the platform's default DMA window and the DDW capabilities with
+ * VFIO_IOMMU_SPAPR_TCE_GET_INFO. Returns 0 or -errno.
+ */
+int vfio_iommu_spapr_tce_get_default(struct iommu *iommu,
+				     struct iommu_spapr_window *window);
+
+/*
+ * Initialize the sPAPR state of @iommu once the IOMMU type has been set on the
+ * container. Does nothing for other IOMMU modes. Never creates a window.
+ */
+void iommu_spapr_init(struct iommu *iommu);
+
+/* Return IOVA ranges of the active window. Free with free(). */
+struct iommu_iova_range *iommu_spapr_iova_ranges(struct iommu *iommu,
+						 u32 *nranges);
+
+#else /* !__powerpc64__ */
+
+static inline int
+vfio_iommu_spapr_tce_get_default(struct iommu *iommu,
+				 struct iommu_spapr_window *window)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline int vfio_iommu_spapr_unregister_memory(struct iommu *iommu,
+						     void *vaddr, u64 size)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline void iommu_spapr_init(struct iommu *iommu)
+{
+}
+
+static inline struct iommu_iova_range *
+iommu_spapr_iova_ranges(struct iommu *iommu, u32 *nranges)
+{
+	return NULL;
+}
+
+#endif /* __powerpc64__ */
+
+#endif /* SELFTESTS_VFIO_LIB_INCLUDE_LIBVFIO_IOMMU_SPAPR_H */
diff --git a/tools/testing/selftests/vfio/lib/iommu.c b/tools/testing/selftests/vfio/lib/iommu.c
index bfd6bac10116..5665be7db1e6 100644
--- a/tools/testing/selftests/vfio/lib/iommu.c
+++ b/tools/testing/selftests/vfio/lib/iommu.c
@@ -44,6 +44,11 @@ static const struct iommu_mode iommu_modes[] = {
 		.container_path = "/dev/vfio/vfio",
 		.iommu_type = VFIO_TYPE1v2_IOMMU,
 	},
+	{
+		.name = MODE_VFIO_SPAPR_TCE_V2_IOMMU,
+		.container_path = "/dev/vfio/vfio",
+		.iommu_type = VFIO_SPAPR_TCE_v2_IOMMU,
+	},
 	{
 		.name = MODE_IOMMUFD_COMPAT_TYPE1,
 		.container_path = "/dev/iommu",
@@ -395,6 +400,8 @@ struct iommu_iova_range *iommu_iova_ranges(struct iommu *iommu, u32 *nranges)
 
 	if (iommu->iommufd)
 		ranges = iommufd_iova_ranges(iommu, nranges);
+	else if (iommu_is_spapr(iommu))
+		ranges = iommu_spapr_iova_ranges(iommu, nranges);
 	else
 		ranges = vfio_iommu_iova_ranges(iommu, nranges);
 
diff --git a/tools/testing/selftests/vfio/lib/iommu_spapr.c b/tools/testing/selftests/vfio/lib/iommu_spapr.c
new file mode 100644
index 000000000000..67b5d1f58f43
--- /dev/null
+++ b/tools/testing/selftests/vfio/lib/iommu_spapr.c
@@ -0,0 +1,110 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <pthread.h>
+#include <stdlib.h>
+#include <string.h>
+
+#include <sys/ioctl.h>
+
+#include <linux/overflow.h>
+#include <linux/types.h>
+#include <linux/vfio.h>
+
+#include <libvfio.h>
+
+int vfio_iommu_spapr_tce_get_default(struct iommu *iommu,
+				     struct iommu_spapr_window *window)
+{
+	struct vfio_iommu_spapr_tce_info info = {
+		.argsz = sizeof(info),
+	};
+	struct iommu_spapr *spapr = &iommu->spapr;
+
+	if (ioctl(iommu->container_fd, VFIO_IOMMU_SPAPR_TCE_GET_INFO, &info))
+		return -errno;
+
+	*window = (struct iommu_spapr_window){
+		.start = info.dma32_window_start,
+		.size = info.dma32_window_size,
+		.page_shift = SPAPR_DEFAULT_WINDOW_PAGE_SHIFT,
+		.valid = info.dma32_window_size > 0,
+		.owned = false,
+	};
+
+	spapr->ddw_supported = false;
+	spapr->pgsizes = 0;
+	spapr->max_windows = 0;
+	spapr->levels = 0;
+
+	if (info.flags & VFIO_IOMMU_SPAPR_INFO_DDW) {
+		spapr->pgsizes = info.ddw.pgsizes;
+		spapr->max_windows = info.ddw.max_dynamic_windows_supported;
+		spapr->levels = info.ddw.levels;
+
+		/*
+		 * max_dynamic_windows_supported is the number of DMA windows
+		 * the container can have, which includes the default window:
+		 *
+		 *  - PowerNV always reports IOMMU_TABLE_GROUP_MAX_TABLES (2).
+		 *  - pseries reports (u32)-1 if DDW does not apply to the
+		 *    device, 1 if the hypervisor has no window left besides the
+		 *    default one, and 2 otherwise.
+		 *
+		 * So any value > 0 as an s32 together with page sizes means
+		 * that DDW is supported, but a value of 1 leaves no room for
+		 * an additional window.
+		 */
+		spapr->ddw_supported = (s32)spapr->max_windows > 0 &&
+				       spapr->pgsizes != 0;
+	}
+
+	return 0;
+}
+
+void iommu_spapr_init(struct iommu *iommu)
+{
+	static pthread_mutex_t lock = PTHREAD_MUTEX_INITIALIZER;
+	struct iommu_spapr *spapr = &iommu->spapr;
+	int ret;
+
+	if (!iommu_is_spapr(iommu))
+		return;
+
+	/* Several threads may set up devices that share one IOMMU. */
+	pthread_mutex_lock(&lock);
+
+	if (!spapr->initialized) {
+		ret = vfio_iommu_spapr_tce_get_default(iommu, &spapr->default_window);
+		VFIO_ASSERT_EQ(ret, 0, "VFIO_IOMMU_SPAPR_TCE_GET_INFO failed\n");
+		if (!spapr->default_window.valid) {
+			fprintf(stderr,
+				"Platform reports an empty default DMA window, skipping test.\n");
+			pthread_mutex_unlock(&lock);
+			exit(KSFT_SKIP);
+		}
+
+		spapr->active = &spapr->default_window;
+		spapr->initialized = true;
+	}
+
+	pthread_mutex_unlock(&lock);
+}
+
+struct iommu_iova_range *iommu_spapr_iova_ranges(struct iommu *iommu,
+						 u32 *nranges)
+{
+	const struct iommu_spapr_window *window = iommu->spapr.active;
+	struct iommu_iova_range *ranges;
+	u64 last;
+
+	VFIO_ASSERT_NOT_NULL(window, "sPAPR IOMMU is not initialized\n");
+	VFIO_ASSERT_TRUE(iommu_spapr_window_last(window, &last), "Active window is invalid\n");
+
+	ranges = calloc_assert(1, sizeof(*ranges));
+	ranges[0] = (struct iommu_iova_range){
+		.start = window->start,
+		.last = last,
+	};
+
+	*nranges = 1;
+	return ranges;
+}
diff --git a/tools/testing/selftests/vfio/lib/libvfio.mk b/tools/testing/selftests/vfio/lib/libvfio.mk
index eff95828719e..ba840fb606e6 100644
--- a/tools/testing/selftests/vfio/lib/libvfio.mk
+++ b/tools/testing/selftests/vfio/lib/libvfio.mk
@@ -10,6 +10,10 @@ LIBVFIO_C += sysfs.c
 LIBVFIO_C += vfio_pci_device.c
 LIBVFIO_C += vfio_pci_driver.c
 
+ifneq (,$(filter powerpc ppc64 ppc64le,$(ARCH)))
+LIBVFIO_C += iommu_spapr.c
+endif
+
 ifeq ($(ARCH:x86_64=x86),x86)
 LIBVFIO_C += drivers/ioat/ioat.c
 LIBVFIO_C += drivers/dsa/dsa.c
diff --git a/tools/testing/selftests/vfio/lib/vfio_pci_device.c b/tools/testing/selftests/vfio/lib/vfio_pci_device.c
index ec5db91ae35b..2bbca944609b 100644
--- a/tools/testing/selftests/vfio/lib/vfio_pci_device.c
+++ b/tools/testing/selftests/vfio/lib/vfio_pci_device.c
@@ -410,6 +410,8 @@ void vfio_container_set_iommu(struct vfio_pci_device *device)
 		VFIO_FAIL("VFIO_SET_IOMMU(%s) failed unexpectedly: %s\n",
 			  iommu->mode->name, strerror(err));
 	}
+
+	iommu_spapr_init(iommu);
 }
 
 static void vfio_pci_container_setup(struct vfio_pci_device *device,
-- 
2.54.0


