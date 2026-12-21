Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E0C3606A687
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 14:33:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=D+hNbGwr
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtLMt5FdDz3c6b;
	Tue, 22 Dec 2026 01:33:14 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797863594;
	cv=none; b=FNd0qkC+pPlSNQLec411bCHUpCZMXfOzzCrDTGPJvdFDzxX+AKiSw4Nw7hDTLg3xcvNCK3ufPGh9jhpleURcjXQiKFLXd/OAqhizZwIOaGdIs0nMHFjpVnPVR9cllr9S6hgPv3D2yOSd+ZuFD+HQC7QLFHSPS5LYGrbo2CcRil9qjcZFNE6JGVnsxrGlGXEVdsv/EvAYJ7g3lXBf2aLM6jEgjSZ+c4RUSCcrGf4O788YoZQjKGJHkC3SfmQ1bH4TMvEkQ5tu9kt8UFYoTMydkc6KZfg+sK6OVvqa5SEK8Cf+zpduv5TDQfcfm67hfb1qG0nlemLqkT8aMyKNQ9cpLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797863594; c=relaxed/relaxed;
	bh=DRyoq3VX5ZNO5KdsneGiMZTaVeDK4SsmUPsd0v4trU4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=V5AstyWbArvBh6cji8c5p6ra2ugGhLDAuK9cvsMWbRLYVKuxXqzhk3zd5TX+IU7/UncAlUKn3iP2JXv099Qzmc6AqmPUxz4l93qNA7IelbyzD9l1Qs5OpeS3NDFVqL+IPl8DT6q1CAM6Hp/xI4czFF9sLhD1U98zjcNH5KBKwZW11wV3pApywzIfA5fgRGq3xAnPf7zZa5FtI76ta98i8L7Iu97bVPGTA0dcnNarutIN9GRUqQC3WGWyybS8wbcHS4ACWCRYT+KOfnioyC5dEdW7jCrplOS5gW9y/Pa602hIJYKP8KpDoBoRh/DweL8h9Esyf/EWZ/jRblr1z3qHjQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=D+hNbGwr; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=D+hNbGwr;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtLMs6GKqz3c4h
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 01:33:13 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUKdW174235;
	Mon, 21 Dec 2026 14:33:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=DRyoq3VX5ZNO5Kdsn
	eGiMZTaVeDK4SsmUPsd0v4trU4=; b=D+hNbGwrYUhdgzXtD686p5UTLaE+uWySE
	rSSuLzNWPaaOz9eRha+OAy/I5wjVjxH9U+MMNZ6lLvyakehl7BEcGXFs5ybixI5n
	bAQnomUY/gHkLPh8ctxP2+r7xHamdl0sS0RaWj7NlD1uZdUyWhduoWMQmIwFyoKd
	Yd5kISqDkqC4Cg04fNyQE5vh03/Mec74gcd8UpL/xo/Jss4xduxKQpc8A46yMVTi
	2JmGckKMrs0SFaa5btCxM+cZ8I8XZ1ZTTxCYHvr1MlTVh1KGxPy1kgBM5VYiHJBS
	QTaM4A6c1LuuJIjU4PLrw4ZZcIyKvgdY91uHEye9uUycREhI1XogA==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfpak3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:33:02 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBYGSj639046;
	Mon, 21 Dec 2026 14:33:02 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp58jw69u-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:33:02 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLEX1nw17367768
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 14:33:01 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DF3BD58052;
	Mon, 21 Dec 2026 14:33:00 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5BF005805A;
	Mon, 21 Dec 2026 14:32:52 +0000 (GMT)
Received: from Narayanas-MacBook-Pro.ibm.com (unknown [9.39.20.4])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 14:32:52 +0000 (GMT)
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
Subject: [PATCH 08/15] vfio: selftests: Test sPAPR DMA window lifecycle
Date: Mon, 21 Dec 2026 20:01:02 +0530
Message-ID: <20261221143109.90438-9-nnmlinux@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: _Ir6ydic7QQOQIMIisQoP7h2Psuv6eR6
X-Proofpoint-GUID: _Qj2DgtWQKkmnKg5eqVP-8kilgAjSauH
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b29389f cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=iTZwAUFbxoGC0InmproA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX1LNZJnOkphw/
 MvNi7mbw+6ocWWMDlUPx3AgBVWc8Du09ynBpXaA4nr/pw0NJ8gIQrQQPOoPT4fEqfzliPcejJlo
 EA3RQYoywnDpBgmpqs4bzc2w5QWrodI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX1mBLc0lidNFf
 K7+LDIwA2Ekq1UNpIOz8CNlk2rCB9CK7IPUBHi8suhGSSQ1eBfHoXtNF5uszAN1BrcCEkQbE+C9
 fGm+LSjeiRl2TINxh4w5G42bZ5881hqIlh1DgGyttT9kwIAihEnaPG4Clnf2lm5uPrZBzwZQjWw
 S4dMDlzstoCjbCXWZuRbOp4Wa6I0+o4z0BzTTCIRea2HbfshtnXi/0WbYQz1CJJBUram5vCEjKY
 EASAcLuk97tl/jctuCDRAkg+GCUT9ieVUf4LGLf3dd3rAdyGSQ2sKESSK286CVAsCVe/JSaheHx
 7O5KfWHxdhGbGbQ+LcewiAgWb/26BEXnSrUY2QyoFSooAZKTDBCIh2QKmWtuVXpQxgXU3hfl/aK
 WvLsg2FxtgkQowy8Y1nuTJqDsU2guw1dI5qT2BTbC2K742K17GHn3Y7AAbblC74fUy8sL2j9V2X
 kh98MQ6DmTQqIVUmJLw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210035
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Exercise default window discovery, dynamic window creation and
removal, invalid parameters and repeated window operations.

Verify window ownership and active-window state while preserving the
platform default window. Skip when DDW, or a second window, is not
available.

  default_window         discovery and protection of the default
  create_window          window properties and IOVA ranges
  remove_window          removal and bookkeeping
  invalid_page_size, invalid_window_size
                         unsupported page and window sizes
  repeated_create_remove

Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
---
 .../selftests/vfio/vfio_spapr_ddw_test.c      | 344 +++++++++++++++++-
 1 file changed, 341 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/vfio/vfio_spapr_ddw_test.c b/tools/testing/selftests/vfio/vfio_spapr_ddw_test.c
index f114922420ec..ac0a3927be22 100644
--- a/tools/testing/selftests/vfio/vfio_spapr_ddw_test.c
+++ b/tools/testing/selftests/vfio/vfio_spapr_ddw_test.c
@@ -1,12 +1,311 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /*
- * Tests for the sPAPR TCE v2 IOMMU. The iova_bounds test needs neither a
- * device nor PowerPC.
+ * Tests for the dynamic DMA window (DDW) interface of the sPAPR TCE v2 IOMMU:
+ * window discovery, creation and removal. The tests do not depend on each
+ * other: every test that needs a dynamic window creates one and removes it
+ * again before returning. The platform's default window is never removed.
+ *
+ * The tests need a PCI device in an IOMMU group of a PowerPC host that
+ * provides the sPAPR TCE v2 IOMMU. They are skipped everywhere else, and the
+ * tests that need DDW are skipped if the platform does not support it. The
+ * iova_bounds test needs neither a device nor PowerPC.
  */
+#include <errno.h>
+#include <string.h>
+
 #include <libvfio.h>
 
 #include "../kselftest_harness.h"
 
+static const char *device_bdf;
+
+FIXTURE(vfio_spapr_ddw_test) {
+	struct iommu *iommu;
+	struct vfio_pci_device *device;
+	struct iommu_spapr *spapr;
+};
+
+FIXTURE_VARIANT(vfio_spapr_ddw_test) {
+	const char *iommu_mode;
+};
+
+FIXTURE_VARIANT_ADD(vfio_spapr_ddw_test, vfio_spapr_tce_v2_iommu) {
+	.iommu_mode = MODE_VFIO_SPAPR_TCE_V2_IOMMU,
+};
+
+FIXTURE_SETUP(vfio_spapr_ddw_test)
+{
+	if (!device_bdf)
+		SKIP(return, "No BDF provided\n");
+
+	self->iommu = iommu_init(variant->iommu_mode);
+	self->device = vfio_pci_device_init(device_bdf, self->iommu);
+	self->spapr = &self->iommu->spapr;
+}
+
+FIXTURE_TEARDOWN(vfio_spapr_ddw_test)
+{
+	/*
+	 * Tests remove their windows themselves. Remove one that a failed test
+	 * left behind so that it does not outlive the test, then check that the
+	 * library state went back to the default window.
+	 */
+	if (self->spapr && self->spapr->ddw.valid)
+		EXPECT_EQ(0, iommu_spapr_ddw_remove(self->iommu));
+
+	if (self->spapr) {
+		EXPECT_FALSE(self->spapr->ddw.valid);
+		EXPECT_EQ(self->spapr->active, &self->spapr->default_window);
+	}
+
+	vfio_pci_device_cleanup(self->device);
+	iommu_cleanup(self->iommu);
+}
+
+/*
+ * Skip the calling test if the platform does not support dynamic windows, or
+ * has no window left besides the default one, which is never removed to make
+ * room for another one.
+ */
+static const char *ddw_unavailable(const struct iommu_spapr *spapr)
+{
+	if (!spapr->ddw_supported)
+		return "Dynamic DMA windows not supported";
+
+	if (spapr->max_windows <= 1)
+		return "No additional dynamic DMA window available";
+
+	return NULL;
+}
+
+#define SKIP_IF_NO_DDW(_self)						\
+	do {								\
+		const char *_why = ddw_unavailable((_self)->spapr);	\
+									\
+		if (_why)						\
+			SKIP(return, "%s\n", _why);			\
+	} while (0)
+
+/* Pick a page shift for a new window, preferring the smallest supported. */
+static u32 ddw_page_shift(const struct iommu_spapr *spapr)
+{
+	if (!spapr->pgsizes)
+		return SPAPR_DEFAULT_WINDOW_PAGE_SHIFT;
+
+	return __builtin_ctzll(spapr->pgsizes);
+}
+
+/* Start with a small window: platforms may limit the amount of TCE memory. */
+static u64 ddw_size(u32 page_shift)
+{
+	if (page_shift >= 64)
+		return 0;
+
+	return 1ULL << min_t(u32, max_t(u32, page_shift + 8, 28), 62);
+}
+
+TEST_F(vfio_spapr_ddw_test, default_window)
+{
+	struct iommu_spapr_window window;
+	struct iommu_iova_range *ranges;
+	u32 nranges;
+
+	/* The default window is discovered during setup. */
+	ASSERT_TRUE(self->spapr->initialized);
+	ASSERT_TRUE(self->spapr->default_window.valid);
+	ASSERT_FALSE(self->spapr->default_window.owned);
+	ASSERT_GT(self->spapr->default_window.size, 0);
+	ASSERT_EQ(self->spapr->active, &self->spapr->default_window);
+
+	/* Querying it again reports the same window. */
+	ASSERT_EQ(0, vfio_iommu_spapr_tce_get_default(self->iommu, &window));
+	ASSERT_EQ(window.start, self->spapr->default_window.start);
+	ASSERT_EQ(window.size, self->spapr->default_window.size);
+
+	if (self->spapr->ddw_supported) {
+		ASSERT_NE(0, self->spapr->pgsizes);
+		ASSERT_GE((s32)self->spapr->max_windows, 1);
+	}
+
+	/* The default window is the only source of IOVAs. */
+	ranges = iommu_iova_ranges(self->iommu, &nranges);
+	ASSERT_NE(NULL, ranges);
+	ASSERT_EQ(1, nranges);
+	ASSERT_EQ(ranges[0].start, window.start);
+	ASSERT_EQ(ranges[0].last, window.start + window.size - 1);
+	free(ranges);
+
+	/* Selftest cleanup never owns, so never removes, the default window. */
+	ASSERT_EQ(-ENOENT, iommu_spapr_ddw_remove(self->iommu));
+	ASSERT_TRUE(self->spapr->default_window.valid);
+	ASSERT_EQ(self->spapr->active, &self->spapr->default_window);
+}
+
+TEST_F(vfio_spapr_ddw_test, create_window)
+{
+	struct iommu_spapr *spapr = self->spapr;
+	struct iommu_iova_range *ranges;
+	u32 page_shift, nranges;
+	u64 size;
+
+	SKIP_IF_NO_DDW(self);
+
+	page_shift = ddw_page_shift(spapr);
+	size = ddw_size(page_shift);
+
+	ASSERT_EQ(0, iommu_spapr_ddw_create(self->iommu, page_shift, size,
+					    spapr->levels ?: 1));
+
+	ASSERT_TRUE(spapr->ddw.valid);
+	ASSERT_TRUE(spapr->ddw.owned);
+	ASSERT_EQ(spapr->ddw.size, size);
+	ASSERT_EQ(spapr->ddw.page_shift, page_shift);
+	ASSERT_EQ(spapr->active, &spapr->ddw);
+	ASSERT_EQ(0, spapr->ddw.start & ((1ULL << page_shift) - 1));
+
+	/* The default window is untouched and does not overlap. */
+	ASSERT_TRUE(spapr->default_window.valid);
+	ASSERT_FALSE(spapr->default_window.owned);
+	ASSERT_FALSE(iommu_spapr_iova_inside_window(&spapr->default_window,
+						    spapr->ddw.start, 1));
+
+	/* IOVA allocation now comes from the new window. */
+	ranges = iommu_iova_ranges(self->iommu, &nranges);
+	ASSERT_NE(NULL, ranges);
+	ASSERT_EQ(1, nranges);
+	ASSERT_EQ(ranges[0].start, spapr->ddw.start);
+	ASSERT_EQ(ranges[0].last, spapr->ddw.start + size - 1);
+	free(ranges);
+
+	/* Only one selftest-owned window at a time; nothing changes on failure. */
+	ASSERT_EQ(-EEXIST, iommu_spapr_ddw_create(self->iommu, page_shift, size,
+						  spapr->levels ?: 1));
+	ASSERT_EQ(spapr->active, &spapr->ddw);
+
+	ASSERT_EQ(0, iommu_spapr_ddw_remove(self->iommu));
+}
+
+TEST_F(vfio_spapr_ddw_test, remove_window)
+{
+	struct iommu_spapr *spapr = self->spapr;
+	u64 start;
+	u32 page_shift;
+
+	SKIP_IF_NO_DDW(self);
+
+	page_shift = ddw_page_shift(spapr);
+
+	ASSERT_EQ(0, iommu_spapr_ddw_create(self->iommu, page_shift,
+					    ddw_size(page_shift),
+					    spapr->levels ?: 1));
+	start = spapr->ddw.start;
+
+	ASSERT_EQ(0, iommu_spapr_ddw_remove(self->iommu));
+
+	/* All bookkeeping is gone and the default window is active again. */
+	ASSERT_FALSE(spapr->ddw.valid);
+	ASSERT_FALSE(spapr->ddw.owned);
+	ASSERT_EQ(0, spapr->ddw.size);
+	ASSERT_EQ(spapr->active, &spapr->default_window);
+
+	/* The kernel agrees: the window is gone, a second removal fails. */
+	ASSERT_EQ(-EINVAL, vfio_iommu_spapr_tce_remove_window(self->iommu, start));
+
+	/* And so does the library, which has nothing left to remove. */
+	ASSERT_EQ(-ENOENT, iommu_spapr_ddw_remove(self->iommu));
+}
+
+TEST_F(vfio_spapr_ddw_test, invalid_page_size)
+{
+	struct iommu_spapr *spapr = self->spapr;
+	struct iommu_spapr_window window = {};
+	u32 page_shift;
+	u32 bad;
+
+	SKIP_IF_NO_DDW(self);
+
+	page_shift = ddw_page_shift(spapr);
+
+	/* Find a power-of-two page size that the platform does not support. */
+	for (bad = 12; bad < 40; bad++) {
+		if (!(spapr->pgsizes & (1ULL << bad)))
+			break;
+	}
+	ASSERT_LT(bad, 40);
+
+	/* The library rejects it without involving the kernel. */
+	ASSERT_EQ(-EINVAL, iommu_spapr_ddw_create(self->iommu, bad,
+						  ddw_size(bad),
+						  spapr->levels ?: 1));
+	ASSERT_FALSE(spapr->ddw.valid);
+	ASSERT_EQ(spapr->active, &spapr->default_window);
+
+	/* The kernel rejects it as well and creates nothing. */
+	ASSERT_EQ(-EINVAL, vfio_iommu_spapr_tce_create_window(self->iommu, bad,
+							      ddw_size(page_shift),
+							      spapr->levels ?: 1,
+							      &window));
+	ASSERT_FALSE(window.valid);
+
+	/* A page size that is not a valid shift at all. */
+	ASSERT_EQ(-EINVAL, iommu_spapr_ddw_create(self->iommu, 64,
+						  ddw_size(page_shift),
+						  spapr->levels ?: 1));
+	ASSERT_EQ(-EINVAL, iommu_spapr_ddw_create(self->iommu, 0,
+						  ddw_size(page_shift),
+						  spapr->levels ?: 1));
+
+	/* No window was installed and a valid request still works. */
+	ASSERT_FALSE(spapr->ddw.valid);
+	ASSERT_EQ(0, iommu_spapr_ddw_create(self->iommu, page_shift,
+					    ddw_size(page_shift),
+					    spapr->levels ?: 1));
+	ASSERT_EQ(0, iommu_spapr_ddw_remove(self->iommu));
+}
+
+TEST_F(vfio_spapr_ddw_test, invalid_window_size)
+{
+	struct iommu_spapr *spapr = self->spapr;
+	struct iommu_spapr_window window = {};
+	u32 page_shift;
+	u64 size;
+
+	SKIP_IF_NO_DDW(self);
+
+	page_shift = ddw_page_shift(spapr);
+	size = ddw_size(page_shift);
+
+	/* Empty, smaller than a page and not a power of two. */
+	ASSERT_EQ(-EINVAL, iommu_spapr_ddw_create(self->iommu, page_shift, 0,
+						  spapr->levels ?: 1));
+	ASSERT_EQ(-EINVAL, iommu_spapr_ddw_create(self->iommu, page_shift,
+						  1ULL << (page_shift - 1),
+						  spapr->levels ?: 1));
+	ASSERT_FALSE(spapr->ddw.valid);
+	ASSERT_EQ(spapr->active, &spapr->default_window);
+
+	/* Both supported platforms require a power-of-two window size. */
+	ASSERT_EQ(-EINVAL, vfio_iommu_spapr_tce_create_window(self->iommu, page_shift,
+							      size + (1ULL << page_shift),
+							      spapr->levels ?: 1,
+							      &window));
+	ASSERT_FALSE(window.valid);
+
+	/*
+	 * An unsupported number of TCE table levels. Depending on the platform
+	 * the kernel may account the table size before rejecting it, so only
+	 * require that the request fails.
+	 */
+	ASSERT_NE(0, vfio_iommu_spapr_tce_create_window(self->iommu, page_shift,
+							size, 1000, &window));
+	ASSERT_FALSE(window.valid);
+
+	/* Everything failed cleanly, so a valid request works. */
+	ASSERT_EQ(0, iommu_spapr_ddw_create(self->iommu, page_shift, size,
+					    spapr->levels ?: 1));
+	ASSERT_EQ(0, iommu_spapr_ddw_remove(self->iommu));
+}
+
 TEST(iova_bounds)
 {
 	struct iommu_spapr_window window = {
@@ -78,4 +377,43 @@ TEST(iova_bounds)
 	ASSERT_FALSE(iommu_spapr_iova_inside_window(&window, 0x110000, 0x10000));
 }
 
-TEST_HARNESS_MAIN
+TEST_F(vfio_spapr_ddw_test, repeated_create_remove)
+{
+	struct iommu_spapr *spapr = self->spapr;
+	u32 page_shift;
+	u64 size;
+	int i;
+
+	SKIP_IF_NO_DDW(self);
+
+	page_shift = ddw_page_shift(spapr);
+	size = ddw_size(page_shift);
+
+	for (i = 0; i < 16; i++) {
+		ASSERT_EQ(0, iommu_spapr_ddw_create(self->iommu, page_shift,
+						    size, spapr->levels ?: 1));
+		ASSERT_TRUE(spapr->ddw.owned);
+		ASSERT_EQ(spapr->active, &spapr->ddw);
+
+		ASSERT_EQ(0, iommu_spapr_ddw_remove(self->iommu));
+		ASSERT_FALSE(spapr->ddw.valid);
+		ASSERT_EQ(spapr->active, &spapr->default_window);
+	}
+}
+
+static bool is_bdf_str(const char *str)
+{
+	unsigned int s, b, d, f;
+	int length, count;
+
+	count = sscanf(str, "%4x:%2x:%2x.%2x%n", &s, &b, &d, &f, &length);
+	return count == 4 && length == (int)strlen(str);
+}
+
+int main(int argc, char *argv[])
+{
+	if (getenv("VFIO_SELFTESTS_BDF") || (argc > 1 && is_bdf_str(argv[argc - 1])))
+		device_bdf = vfio_selftests_get_bdf(&argc, argv);
+
+	return test_harness_run(argc, argv);
+}
-- 
2.54.0


