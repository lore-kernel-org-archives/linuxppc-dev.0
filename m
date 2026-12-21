Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F061E606A334
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 14:33:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LKf38AMP
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtLN350Ypz3c72;
	Tue, 22 Dec 2026 01:33:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797863603;
	cv=none; b=maK5X4OD/7AXLNWfwH17XWiBv9nZz3F5fj5rFIVU8LSV6dFviyRByqIVjhNnEyRhDWLT1DBOF3LI3yVz6ao22w8KWtYADv0Ze5YgFozA2/uELIdlTnUowYn76v+2EksKjmLHoqud9/EoLuPT+PmUb2YG5OjNOj1pd44hdeA2xiRecZHTv7VVD6fl/2PmhMzmKOp14ovkpX8i4NVWA+DhP7lS6ALucZtzI/DjiqxzZ3WKJipvCYdk5AFnUYGEWVcojNFx1+tieqY+n0ruPQozDjv9SmTefc7slMmFduRzX7/7BO1ubKLsTrJic6wcv/dNVX9W1XyfBwUZqp8E69z7yg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797863603; c=relaxed/relaxed;
	bh=mxZvt1l5yM031ewjoFEM0eI1fbniYtPN6gjfgsxkiJg=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=YdDE+uWmf4qvUpSbPEefAh/gZD+4Ym59qunwl9YYmLME2OYZw5AVznmJr1jC3omlPAOJ+vKkHTwND36K0UA0h/jAIYCI/TBOFMLKxOddVyWXG2jqxBjnuWznUk8GRkibPi4aGyBY/zW9gO1dHOiU56oNJkDvtHGbuiR+6cP1Ntj7iSDsW9MzTXAj6LfcwgeNwqAac1FDVdkO5/yl+6px6YhO5Dny7qBmfBZVIdK9Vx5VQvKBrZY3tcITtD2E+TYBZW62W41/6DfI0I5sCzTLCORxqbltqL9WQs1+pEvy+kvnIztIIQdOO+FNARuljdwn79bzaG6QYsJpbmC7RGETOw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LKf38AMP; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LKf38AMP;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtLN26KTtz3c75
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 01:33:22 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUJ2O1488861;
	Mon, 21 Dec 2026 14:33:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=mxZvt1l5yM031ewjo
	FEM0eI1fbniYtPN6gjfgsxkiJg=; b=LKf38AMPDVbqLvymdNJwRQerhDLQuNBDc
	+qDKRTuh6i1lG3qCiVn7rss0fAc1eWKGbkRRUXzH+MkrHtZN/JEaFTfFxLeczDwv
	uprf/yjW9lIBorGwJfwfx5xcBOdsGzQP0eIfdtsPIiWhsTxl5Vl8/pay3xHp04nI
	iFrQ8ujdv1LyAGiJN9Bsh+8xbcIU+mvYFB1hB1/0CYJGd+WdVbB/gfO6/tHwtjrz
	83XNcnlYBoB8gMm3hREdT/WUHN+bPLbgkBwEu+xHXz2ia/aBzBxQ2kcfgUzS1JZp
	ct/dEBbsZMVyp9ifnlTvFNpihlKHDQhZsusHkd4uJlUPvd5ocPViQ==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2uepaks-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:33:12 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBYGSn639046;
	Mon, 21 Dec 2026 14:33:11 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp58jw6b1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:33:11 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLEXAGL3605090
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 14:33:10 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0B59058052;
	Mon, 21 Dec 2026 14:33:10 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8A72A5805A;
	Mon, 21 Dec 2026 14:33:01 +0000 (GMT)
Received: from Narayanas-MacBook-Pro.ibm.com (unknown [9.39.20.4])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 14:33:01 +0000 (GMT)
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
Subject: [PATCH 09/15] vfio: selftests: Test DMA mappings in sPAPR windows
Date: Mon, 21 Dec 2026 20:01:03 +0530
Message-ID: <20261221143109.90438-10-nnmlinux@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX/UY/3fI6nvxb
 WN3muZ7sNJUMlRha4Jh/fQRnLXJfv8moh8a1bJ3RAnzLB3ea4NvFlkOoWHu9kL1jm+YbH9NrTDi
 5RCrur7dDZ/+x5dKaOxjFoqGGS8C5hUi+q1sPZxrvu+uKKt6F+VuQM0dLaJnIEbnC1D+h1rvS0I
 P/FChtTUWE8AzAkjX+RAPzKbS+/SrFDIYR6/K8MDF3twSaLC04EemVQTPWIsyO91iRtmCXvRiNU
 EmF4H5e1oGqwxKZgWDi3Wjdk6p1y/J0SrlrP27rDYeAeDNNbfXo0mfadS7hXjG1ZzBGHcF88kFO
 mashGFM3ZUwV6tjjDBr5w6CCbXOSDX0rkvqGf6pWWQEqchJthThF3npu05cRnDjgT23mav/kbsO
 u8GHq530tA4ETqozzE2r0Uxr0yK/CzxXZ0y95I2InatEbboNUpFT0fyHAXzBpm/i5pxHxEeBR2o
 B+Ybgi0zyKdjDpfrMrA==
X-Proofpoint-ORIG-GUID: LGx5OdPXVG-szk6Hhd1AxKTZLrmoFLBP
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b2938a8 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=8zEYbpxYt_pGhCyutqoA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX2RnBTGwqMDKr
 BS2Vi1FCnLU2ebEYUroFmwUmQKhnPlUQ9isaBTfG29CtdEcdzPo6Oggb1HnZxyLESZHko/gHjkR
 Ve8El9SqPelrazaGgVVzcpx4uuyRC4E=
X-Proofpoint-GUID: D092Qv5cMHugHzgDeHnBpuKScjkZvW2T
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210035
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Exercise dynamic window mappings using raw VFIO ioctls, independently
of the library mapping helpers.

Test IOVA boundaries, memory registration requirements and mapping
cleanup when a window is removed.

Skip anonymous mappings when the window requires a TCE page size
larger than the host base page size.

Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
---
 .../selftests/vfio/vfio_spapr_ddw_test.c      | 210 +++++++++++++++++-
 1 file changed, 207 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/vfio/vfio_spapr_ddw_test.c b/tools/testing/selftests/vfio/vfio_spapr_ddw_test.c
index ac0a3927be22..d8c4c4f81a34 100644
--- a/tools/testing/selftests/vfio/vfio_spapr_ddw_test.c
+++ b/tools/testing/selftests/vfio/vfio_spapr_ddw_test.c
@@ -1,9 +1,10 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /*
  * Tests for the dynamic DMA window (DDW) interface of the sPAPR TCE v2 IOMMU:
- * window discovery, creation and removal. The tests do not depend on each
- * other: every test that needs a dynamic window creates one and removes it
- * again before returning. The platform's default window is never removed.
+ * window discovery, creation and removal, and mapping into the windows with raw
+ * ioctls. The tests do not depend on each other: every test that needs a
+ * dynamic window creates one and removes it again before returning. The
+ * platform's default window is never removed.
  *
  * The tests need a PCI device in an IOMMU group of a PowerPC host that
  * provides the sPAPR TCE v2 IOMMU. They are skipped everywhere else, and the
@@ -12,6 +13,15 @@
  */
 #include <errno.h>
 #include <string.h>
+#include <unistd.h>
+
+#include <sys/ioctl.h>
+#include <sys/mman.h>
+
+#include <linux/mman.h>
+#include <linux/overflow.h>
+#include <linux/sizes.h>
+#include <linux/vfio.h>
 
 #include <libvfio.h>
 
@@ -86,6 +96,48 @@ static const char *ddw_unavailable(const struct iommu_spapr *spapr)
 			SKIP(return, "%s\n", _why);			\
 	} while (0)
 
+/*
+ * Map and unmap with the raw VFIO ioctls. These tests are about the kernel's
+ * window handling, so they use the ioctls instead of the library's mapping
+ * helpers.
+ *
+ * The sPAPR TCE driver returns the result of its parameter checks as is, which
+ * can be 1 for a rejected IOVA or vaddr, with errno left alone.
+ */
+static int raw_ioctl(struct iommu *iommu, unsigned long cmd, void *args)
+{
+	int ret = ioctl(iommu->container_fd, cmd, args);
+
+	if (ret < 0)
+		return -errno;
+
+	return ret ? -EINVAL : 0;
+}
+
+static int raw_map(struct iommu *iommu, void *vaddr, u64 iova, u64 size)
+{
+	struct vfio_iommu_type1_dma_map args = {
+		.argsz = sizeof(args),
+		.flags = VFIO_DMA_MAP_FLAG_READ | VFIO_DMA_MAP_FLAG_WRITE,
+		.vaddr = (u64)vaddr,
+		.iova = iova,
+		.size = size,
+	};
+
+	return raw_ioctl(iommu, VFIO_IOMMU_MAP_DMA, &args);
+}
+
+static int raw_unmap(struct iommu *iommu, u64 iova, u64 size)
+{
+	struct vfio_iommu_type1_dma_unmap args = {
+		.argsz = sizeof(args),
+		.iova = iova,
+		.size = size,
+	};
+
+	return raw_ioctl(iommu, VFIO_IOMMU_UNMAP_DMA, &args);
+}
+
 /* Pick a page shift for a new window, preferring the smallest supported. */
 static u32 ddw_page_shift(const struct iommu_spapr *spapr)
 {
@@ -104,6 +156,22 @@ static u64 ddw_size(u32 page_shift)
 	return 1ULL << min_t(u32, max_t(u32, page_shift + 8, 28), 62);
 }
 
+/*
+ * The kernel only maps memory that is backed by pages at least as large as the
+ * TCE page size. Anonymous memory is backed by base pages, so it can only be
+ * mapped into windows with a TCE page size up to the base page size.
+ */
+static bool ddw_anon_mappable(u32 page_shift)
+{
+	return (1UL << page_shift) <= (unsigned long)getpagesize();
+}
+
+/* The mapping size: aligned to the TCE and the base page size. */
+static u64 ddw_map_size(u32 page_shift)
+{
+	return max_t(u64, max_t(u64, SZ_64K, getpagesize()), 1ULL << page_shift);
+}
+
 TEST_F(vfio_spapr_ddw_test, default_window)
 {
 	struct iommu_spapr_window window;
@@ -377,6 +445,61 @@ TEST(iova_bounds)
 	ASSERT_FALSE(iommu_spapr_iova_inside_window(&window, 0x110000, 0x10000));
 }
 
+TEST_F(vfio_spapr_ddw_test, iova_bounds_ioctl)
+{
+	struct iommu_spapr *spapr = self->spapr;
+	u32 page_shift;
+	u64 size, map_size, iova;
+	void *vaddr;
+
+	SKIP_IF_NO_DDW(self);
+
+	page_shift = ddw_page_shift(spapr);
+	if (!ddw_anon_mappable(page_shift))
+		SKIP(return, "No base pages for TCE page size 2^%u\n", page_shift);
+	size = ddw_size(page_shift);
+	map_size = ddw_map_size(page_shift);
+
+	ASSERT_EQ(0, iommu_spapr_ddw_create(self->iommu, page_shift, size,
+					    spapr->levels ?: 1));
+
+	vaddr = mmap(NULL, map_size, PROT_READ | PROT_WRITE,
+		     MAP_ANONYMOUS | MAP_PRIVATE, -1, 0);
+	ASSERT_NE(MAP_FAILED, vaddr);
+	ASSERT_EQ(0, vfio_iommu_spapr_register_memory(self->iommu, vaddr, map_size));
+
+	/*
+	 * Outside of the new window. The container picks the window from the
+	 * start IOVA of a request, so such a request is only refused if its
+	 * start is not inside the default window either. Leave out an address
+	 * that the platform put there, and one whose calculation would wrap
+	 * around.
+	 */
+	if (spapr->ddw.start >= map_size) {
+		iova = spapr->ddw.start - map_size;
+		if (!iommu_spapr_iova_inside_window(&spapr->default_window,
+						    iova, 1))
+			ASSERT_EQ(-ENXIO, raw_map(self->iommu, vaddr, iova, map_size));
+	}
+
+	if (!check_add_overflow(spapr->ddw.start, size, &iova) &&
+	    !iommu_spapr_iova_inside_window(&spapr->default_window, iova, 1))
+		ASSERT_EQ(-ENXIO, raw_map(self->iommu, vaddr, iova, map_size));
+
+	/* At the window start and ending at its last valid address. */
+	iova = spapr->ddw.start;
+	ASSERT_EQ(0, raw_map(self->iommu, vaddr, iova, map_size));
+	ASSERT_EQ(0, raw_unmap(self->iommu, iova, map_size));
+
+	iova = spapr->ddw.start + size - map_size;
+	ASSERT_EQ(0, raw_map(self->iommu, vaddr, iova, map_size));
+	ASSERT_EQ(0, raw_unmap(self->iommu, iova, map_size));
+
+	ASSERT_EQ(0, vfio_iommu_spapr_unregister_memory(self->iommu, vaddr, map_size));
+	ASSERT_EQ(0, munmap(vaddr, map_size));
+	ASSERT_EQ(0, iommu_spapr_ddw_remove(self->iommu));
+}
+
 TEST_F(vfio_spapr_ddw_test, repeated_create_remove)
 {
 	struct iommu_spapr *spapr = self->spapr;
@@ -401,6 +524,87 @@ TEST_F(vfio_spapr_ddw_test, repeated_create_remove)
 	}
 }
 
+TEST_F(vfio_spapr_ddw_test, map_in_window)
+{
+	struct iommu_spapr *spapr = self->spapr;
+	u32 page_shift;
+	u64 size, map_size, iova;
+	void *vaddr;
+
+	SKIP_IF_NO_DDW(self);
+
+	page_shift = ddw_page_shift(spapr);
+	if (!ddw_anon_mappable(page_shift))
+		SKIP(return, "No base pages for TCE page size 2^%u\n", page_shift);
+	size = ddw_size(page_shift);
+	map_size = ddw_map_size(page_shift);
+
+	ASSERT_EQ(0, iommu_spapr_ddw_create(self->iommu, page_shift, size,
+					    spapr->levels ?: 1));
+
+	vaddr = mmap(NULL, map_size, PROT_READ | PROT_WRITE,
+		     MAP_ANONYMOUS | MAP_PRIVATE, -1, 0);
+	ASSERT_NE(MAP_FAILED, vaddr);
+
+	iova = spapr->ddw.start;
+
+	/*
+	 * Memory must be registered before it can be mapped. A v2 container is
+	 * only enabled by the first memory registration, so with nothing
+	 * registered yet the kernel refuses MAP_DMA with -EPERM. Once other
+	 * memory is registered, it is -EINVAL for memory that is not.
+	 */
+	ASSERT_EQ(-EPERM, raw_map(self->iommu, vaddr, iova, map_size));
+
+	ASSERT_EQ(0, vfio_iommu_spapr_register_memory(self->iommu, vaddr, map_size));
+	ASSERT_EQ(0, raw_map(self->iommu, vaddr, iova, map_size));
+	ASSERT_EQ(0, raw_unmap(self->iommu, iova, map_size));
+
+	ASSERT_EQ(0, vfio_iommu_spapr_unregister_memory(self->iommu, vaddr, map_size));
+	ASSERT_EQ(0, munmap(vaddr, map_size));
+
+	ASSERT_EQ(0, iommu_spapr_ddw_remove(self->iommu));
+	ASSERT_EQ(spapr->active, &spapr->default_window);
+}
+
+TEST_F(vfio_spapr_ddw_test, cleanup_order)
+{
+	struct iommu_spapr *spapr = self->spapr;
+	u32 page_shift;
+	u64 size, map_size;
+	void *vaddr;
+
+	SKIP_IF_NO_DDW(self);
+
+	page_shift = ddw_page_shift(spapr);
+	if (!ddw_anon_mappable(page_shift))
+		SKIP(return, "No base pages for TCE page size 2^%u\n", page_shift);
+	size = ddw_size(page_shift);
+	map_size = ddw_map_size(page_shift);
+
+	ASSERT_EQ(0, iommu_spapr_ddw_create(self->iommu, page_shift, size,
+					    spapr->levels ?: 1));
+
+	vaddr = mmap(NULL, map_size, PROT_READ | PROT_WRITE,
+		     MAP_ANONYMOUS | MAP_PRIVATE, -1, 0);
+	ASSERT_NE(MAP_FAILED, vaddr);
+	ASSERT_EQ(0, vfio_iommu_spapr_register_memory(self->iommu, vaddr, map_size));
+	ASSERT_EQ(0, raw_map(self->iommu, vaddr, spapr->ddw.start, map_size));
+
+	/*
+	 * Removing the window clears the mappings in it, so the memory can be
+	 * unregistered afterwards. Unregistering it while it is still mapped is
+	 * not tested: tce_iommu_unregister_pages() ignores the -EBUSY of its
+	 * second mm_iommu_put() and the ioctl succeeds.
+	 */
+	ASSERT_EQ(0, iommu_spapr_ddw_remove(self->iommu));
+	ASSERT_FALSE(spapr->ddw.valid);
+	ASSERT_EQ(spapr->active, &spapr->default_window);
+
+	ASSERT_EQ(0, vfio_iommu_spapr_unregister_memory(self->iommu, vaddr, map_size));
+	ASSERT_EQ(0, munmap(vaddr, map_size));
+}
+
 static bool is_bdf_str(const char *str)
 {
 	unsigned int s, b, d, f;
-- 
2.54.0


