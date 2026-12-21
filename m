Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C19C606A33B
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 14:34:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZzsoaqVg
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtLNq6PM9z3c6n;
	Tue, 22 Dec 2026 01:34:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797863643;
	cv=none; b=P7/3/1FJxk4iq2FP/Ns/esVDFG2zLgx3+TJyaDBlFvLAj6h1kta4+qvl2Cx9dBX1QuTO58aGq9bHEsSQX2I/z7tsmEx4VcP+SPiR8hlGy5e/1mlN+TkRen5DAutz3mvEjV2nZkwiuYUV00lWgr9nZA15ltscz0lJWs4IweT8ZujCbeQb/260TlEFRmGZAfUm8dh6R4MfSFUkdSQWr7HxY/f/JvFg7xh0wTRS5vjru9I/5ouUE7gsnnVbi8JtaApb/jISHaIrEqgmZPgJ6G63dwPYQDt8kfpnSyhgqVaq17hzDroq5avlx/gaNPpIGfVXmtS4oSq61/f6mc2PHOACYg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797863643; c=relaxed/relaxed;
	bh=NKgxE+q74eFa5PGExTU58Ft2BjVm5R4acIEofY0+T/E=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=ltZ6WZB+DcI00SKoREDItl28d/L4wKR5MoKXwB1MnDNp7I57J2O7dhqRYrRO/JLU7aQ080zvaZH51PRGNOwyDVFocg0RYRQme8PryrWYa7eSktn1ygENNOrIAgmc6AfE2xt6Tl7eJhAfCu4ENyBr/pRqvlCd0gnhfYRKsutQX5dqSmVZ0KVnTh77GITuDm4PCXCqsyyXxAJOapkql5IfD9kXqoznzZLSowXNPkaWflJFmUHJEsGhjcwINepU3EqQZp5zs7ym+Eu8xhw7i+PVQlqYhshBsErYzHvnbzy/VugL8Sb9ZFuol9qvCnkZ2/5unz7Ogb74awHpOhslqIfOIg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZzsoaqVg; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZzsoaqVg;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtLNq10Yzz3bmc
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 01:34:02 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUKRY174240;
	Mon, 21 Dec 2026 14:33:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=NKgxE+q74eFa5PGEx
	TU58Ft2BjVm5R4acIEofY0+T/E=; b=ZzsoaqVgpOzDpY6YRYPOqkLVn1U8vathh
	tT7rK7Gegjq/VHKk98u9vDk8sKFrvbsKtNcb8l3ScilmCdKeHt+b4H+03YQUNJhT
	gTdrf9My3Nw/DVngLazY0JBBT9GTK3EOzZ8+9jVtYn6QF47x2NVs1L1c9aUGq8kg
	p8xqccef3h956tl3HpGIjXpKqHWxlWcdPfhLqSvXuVm1fPnUSyc9HZKKwxOCmXie
	uHCwY7EO0vLjFcUFHxaxeZpB6Ljo2WvENFL/DBzSlYmib6WyPDqZUCFtgO5IwZCu
	BaRfe4bmZlf1+29S8LzOV2bV4TKWl8hs1GFJuh6fxybMPVn0CHs+w==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfpapx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:33:48 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBYGql2602264;
	Mon, 21 Dec 2026 14:33:48 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mvd8er-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:33:48 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLEXkVH14811860
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 14:33:46 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BD90E58064;
	Mon, 21 Dec 2026 14:33:46 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2B17E58063;
	Mon, 21 Dec 2026 14:33:38 +0000 (GMT)
Received: from Narayanas-MacBook-Pro.ibm.com (unknown [9.39.20.4])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 14:33:37 +0000 (GMT)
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
Subject: [PATCH 13/15] vfio: selftests: Test sPAPR DMA mappings
Date: Mon, 21 Dec 2026 20:01:07 +0530
Message-ID: <20261221143109.90438-14-nnmlinux@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: 38LLnKi6cZmA0h_Zibi51PgrQdHDPnYP
X-Proofpoint-GUID: KbB0cp-fV4E7IXLZUEssYQCEyPP7fOU3
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b2938cd cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=0Jc_tNMurs01xINVnbYA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfXwq5dQEA5g1AX
 6S7s0g8TfErCa+cS0NTzIKpNriGJx5u/gSNf+pOMhsc/yq5muhV9opPTh9ejfJEK5+/uwVsdKZw
 k4kkNwPTb8bLWmMq9rXr09I2I29t7lg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX55Zzn/YmQRWS
 4pcARq28utNUqkcCaCMm8YcJsObR3acFMjDXF1X+1UNNqaVg8wrUQmOT/eWfBpEp8DKK4OJzRNg
 iix7SWfWe6RzT4kdcXgWH3jRopYHQ45anWnNUMejo8vZdCQV3UgDDQo5VuEAZBDsQLU7oUa5YSM
 r3eXSffg5AHkUsw6FqKe4fr6o4U4zLe1hn56uedsejB1HXxx0OFpo4oDvCkSjFS1JfRXdm3/ac1
 dKPNJMrlKMLDWAC/DHrNVxq0TRoF64UKvVTYHwmS5QSVJ7Y9eKZ6MkPKEiQH//YOixrHyARJR/l
 GvEW6qsI6PMkqkPV9GyjAt31mMFtycKQqXSdphLZmnFc3mstl7P7kneIk2WvfglgYFKYv+gzWgW
 8c5+hIsuSDvNDZupEQ5GqLPFefv331XIbE0q0lpjjQbUyYdWBuvlqUQIcTpLRn0eRlT+8L+axLG
 lWH1ajQd/npL88JjX4g==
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

Run the library mapping helpers in the default window and in a
dynamic window: map and unmap, unmap all, repeated mapping, and
mapping hugetlb memory into a window with a large TCE page size.

Add the sPAPR mode to the variants of the generic tests, which do not
create windows.

Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
---
 .../vfio/lib/include/libvfio/iommu.h          |   1 +
 .../selftests/vfio/vfio_spapr_ddw_test.c      | 238 +++++++++++++++++-
 2 files changed, 235 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/vfio/lib/include/libvfio/iommu.h b/tools/testing/selftests/vfio/lib/include/libvfio/iommu.h
index 61f0ce6b6f72..dc0791b622f8 100644
--- a/tools/testing/selftests/vfio/lib/include/libvfio/iommu.h
+++ b/tools/testing/selftests/vfio/lib/include/libvfio/iommu.h
@@ -142,6 +142,7 @@ struct iommu_iova_range *iommu_iova_ranges(struct iommu *iommu, u32 *nranges);
 #define FIXTURE_VARIANT_ADD_ALL_IOMMU_MODES(...) \
 FIXTURE_VARIANT_ADD_IOMMU_MODE(vfio_type1_iommu, ##__VA_ARGS__); \
 FIXTURE_VARIANT_ADD_IOMMU_MODE(vfio_type1v2_iommu, ##__VA_ARGS__); \
+FIXTURE_VARIANT_ADD_IOMMU_MODE(vfio_spapr_tce_v2_iommu, ##__VA_ARGS__); \
 FIXTURE_VARIANT_ADD_IOMMU_MODE(iommufd_compat_type1, ##__VA_ARGS__); \
 FIXTURE_VARIANT_ADD_IOMMU_MODE(iommufd_compat_type1v2, ##__VA_ARGS__); \
 FIXTURE_VARIANT_ADD_IOMMU_MODE(iommufd, ##__VA_ARGS__)
diff --git a/tools/testing/selftests/vfio/vfio_spapr_ddw_test.c b/tools/testing/selftests/vfio/vfio_spapr_ddw_test.c
index d8c4c4f81a34..8a4ea68fa8e1 100644
--- a/tools/testing/selftests/vfio/vfio_spapr_ddw_test.c
+++ b/tools/testing/selftests/vfio/vfio_spapr_ddw_test.c
@@ -1,9 +1,9 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /*
- * Tests for the dynamic DMA window (DDW) interface of the sPAPR TCE v2 IOMMU:
- * window discovery, creation and removal, and mapping into the windows with raw
- * ioctls. The tests do not depend on each other: every test that needs a
- * dynamic window creates one and removes it again before returning. The
+ * Tests for the sPAPR TCE v2 IOMMU: discovery, creation and removal of dynamic
+ * DMA windows (DDW), and mapping into them with raw ioctls and with the
+ * library's helpers. The tests do not depend on each other: every test that
+ * needs a dynamic window creates one and removes it again before returning. The
  * platform's default window is never removed.
  *
  * The tests need a PCI device in an IOMMU group of a PowerPC host that
@@ -605,6 +605,236 @@ TEST_F(vfio_spapr_ddw_test, cleanup_order)
 	ASSERT_EQ(0, munmap(vaddr, map_size));
 }
 
+static void *mmap_anon(size_t size)
+{
+	void *vaddr = mmap(NULL, size, PROT_READ | PROT_WRITE,
+			   MAP_ANONYMOUS | MAP_PRIVATE, -1, 0);
+
+	VFIO_ASSERT_NE(vaddr, MAP_FAILED);
+	return vaddr;
+}
+
+/*
+ * Map and unmap with the library helpers, which register the memory with the
+ * IOMMU as the sPAPR TCE v2 IOMMU requires. The variants run the same test in
+ * the platform's default window and in a window created by the selftest.
+ */
+FIXTURE(vfio_spapr_dma_map_test) {
+	struct iommu *iommu;
+	struct vfio_pci_device *device;
+	struct iova_allocator *iova_allocator;
+};
+
+FIXTURE_VARIANT(vfio_spapr_dma_map_test) {
+	const char *iommu_mode;
+	bool dynamic_window;
+};
+
+FIXTURE_VARIANT_ADD(vfio_spapr_dma_map_test, default_window) {
+	.iommu_mode = MODE_VFIO_SPAPR_TCE_V2_IOMMU,
+	.dynamic_window = false,
+};
+
+FIXTURE_VARIANT_ADD(vfio_spapr_dma_map_test, dynamic_window) {
+	.iommu_mode = MODE_VFIO_SPAPR_TCE_V2_IOMMU,
+	.dynamic_window = true,
+};
+
+FIXTURE_SETUP(vfio_spapr_dma_map_test)
+{
+	struct iommu_spapr *spapr;
+	u32 page_shift;
+
+	if (!device_bdf)
+		SKIP(return, "No BDF provided\n");
+
+	self->iommu = iommu_init(variant->iommu_mode);
+	self->device = vfio_pci_device_init(device_bdf, self->iommu);
+	spapr = &self->iommu->spapr;
+
+	if (variant->dynamic_window) {
+		if (!spapr->ddw_supported)
+			SKIP(return, "Dynamic DMA windows not supported\n");
+		if (spapr->max_windows <= 1)
+			SKIP(return, "No additional dynamic DMA window available\n");
+
+		page_shift = ddw_page_shift(spapr);
+		if (!ddw_anon_mappable(page_shift))
+			SKIP(return, "No base pages for TCE page size 2^%u\n", page_shift);
+		ASSERT_EQ(0, iommu_spapr_ddw_create(self->iommu, page_shift,
+						    ddw_size(page_shift),
+						    spapr->levels ?: 1));
+	}
+
+	self->iova_allocator = iova_allocator_init(self->iommu);
+}
+
+FIXTURE_TEARDOWN(vfio_spapr_dma_map_test)
+{
+	struct iommu_spapr *spapr = self->iommu ? &self->iommu->spapr : NULL;
+
+	if (self->iova_allocator)
+		iova_allocator_cleanup(self->iova_allocator);
+
+	if (spapr && spapr->ddw.valid)
+		EXPECT_EQ(0, iommu_spapr_ddw_remove(self->iommu));
+
+	vfio_pci_device_cleanup(self->device);
+	iommu_cleanup(self->iommu);
+}
+
+TEST_F(vfio_spapr_dma_map_test, map_unmap)
+{
+	struct iommu_spapr *spapr = &self->iommu->spapr;
+	const u32 shift = variant->dynamic_window ?
+			  ddw_page_shift(spapr) : SPAPR_DEFAULT_WINDOW_PAGE_SHIFT;
+	const u64 map_size = ddw_map_size(shift);
+	struct dma_region region = {};
+	u64 unmapped;
+	void *vaddr;
+
+	vaddr = mmap_anon(map_size);
+
+	region.vaddr = vaddr;
+	region.size = map_size;
+	region.iova = iova_allocator_alloc(self->iova_allocator, map_size);
+
+	/* The IOVA came from the window that the variant selected. */
+	ASSERT_TRUE(iommu_spapr_iova_inside_window(spapr->active, region.iova,
+						   region.size));
+
+	/* Registers the memory, then maps it. */
+	ASSERT_EQ(0, __iommu_map(self->iommu, &region));
+	ASSERT_TRUE(region.registered);
+	ASSERT_EQ(region.iova, to_iova(self->device, vaddr));
+
+	/* Unmaps, then unregisters the memory. */
+	ASSERT_EQ(0, __iommu_unmap(self->iommu, &region, &unmapped));
+	ASSERT_EQ(unmapped, region.size);
+	ASSERT_FALSE(region.registered);
+	ASSERT_NE(0, __to_iova(self->device, vaddr, NULL));
+
+	/* Nothing is left registered. */
+	ASSERT_EQ(0, vfio_iommu_spapr_register_memory(self->iommu, vaddr, map_size));
+	ASSERT_EQ(0, vfio_iommu_spapr_unregister_memory(self->iommu, vaddr, map_size));
+
+	ASSERT_EQ(0, munmap(vaddr, map_size));
+}
+
+TEST_F(vfio_spapr_dma_map_test, map_unmap_all)
+{
+	struct iommu_spapr *spapr = &self->iommu->spapr;
+	const u32 shift = variant->dynamic_window ?
+			  ddw_page_shift(spapr) : SPAPR_DEFAULT_WINDOW_PAGE_SHIFT;
+	const u64 map_size = ddw_map_size(shift);
+	struct dma_region regions[3] = {};
+	u64 unmapped;
+	void *vaddr;
+	int i;
+
+	vaddr = mmap_anon(ARRAY_SIZE(regions) * map_size);
+
+	for (i = 0; i < ARRAY_SIZE(regions); i++) {
+		regions[i].vaddr = vaddr + i * map_size;
+		regions[i].size = map_size;
+		regions[i].iova = iova_allocator_alloc(self->iova_allocator, map_size);
+		ASSERT_EQ(0, __iommu_map(self->iommu, &regions[i]));
+	}
+
+	ASSERT_EQ(0, __iommu_unmap_all(self->iommu, &unmapped));
+	ASSERT_EQ(unmapped, ARRAY_SIZE(regions) * map_size);
+	ASSERT_TRUE(list_empty(&self->iommu->dma_regions));
+
+	for (i = 0; i < ARRAY_SIZE(regions); i++)
+		ASSERT_FALSE(regions[i].registered);
+
+	ASSERT_EQ(0, munmap(vaddr, ARRAY_SIZE(regions) * map_size));
+}
+
+TEST_F(vfio_spapr_dma_map_test, repeated_map_unmap)
+{
+	struct iommu_spapr *spapr = &self->iommu->spapr;
+	const u32 shift = variant->dynamic_window ?
+			  ddw_page_shift(spapr) : SPAPR_DEFAULT_WINDOW_PAGE_SHIFT;
+	const u64 map_size = ddw_map_size(shift);
+	struct dma_region region = {};
+	void *vaddr;
+	int i;
+
+	vaddr = mmap_anon(map_size);
+
+	region.vaddr = vaddr;
+	region.size = map_size;
+	region.iova = iova_allocator_alloc(self->iova_allocator, map_size);
+
+	for (i = 0; i < 32; i++) {
+		ASSERT_EQ(0, __iommu_map(self->iommu, &region));
+		ASSERT_EQ(region.iova, to_iova(self->device, vaddr));
+		ASSERT_EQ(0, __iommu_unmap(self->iommu, &region, NULL));
+		ASSERT_FALSE(region.registered);
+	}
+
+	ASSERT_EQ(0, munmap(vaddr, map_size));
+}
+
+/*
+ * A window with a large TCE page size needs memory that is backed by pages at
+ * least as large (the kernel refuses to map smaller backing pages). Map
+ * hugetlb memory into such a window. The generic hugepage tests stay in the
+ * default window, which has a fixed small page size.
+ */
+TEST_F(vfio_spapr_ddw_test, map_hugepage_in_window)
+{
+	static const struct {
+		u32 shift;
+		int flag;
+	} sizes[] = {
+		{ 30, MAP_HUGE_1GB },
+		{ 24, MAP_HUGE_16MB },
+		{ 21, MAP_HUGE_2MB },
+	};
+	struct iommu_spapr *spapr = self->spapr;
+	struct dma_region region = {};
+	u64 unmapped, size;
+	void *vaddr = MAP_FAILED;
+	u32 page_shift = 0;
+	int i;
+
+	SKIP_IF_NO_DDW(self);
+
+	for (i = 0; i < ARRAY_SIZE(sizes); i++) {
+		if (!(spapr->pgsizes & (1ULL << sizes[i].shift)))
+			continue;
+
+		page_shift = sizes[i].shift;
+		vaddr = mmap(NULL, 1ULL << page_shift, PROT_READ | PROT_WRITE,
+			     MAP_ANONYMOUS | MAP_PRIVATE | MAP_HUGETLB |
+			     sizes[i].flag, -1, 0);
+		if (vaddr != MAP_FAILED)
+			break;
+	}
+
+	if (vaddr == MAP_FAILED)
+		SKIP(return, "No hugetlb size usable as TCE page size available\n");
+
+	size = 1ULL << max_t(u32, page_shift + 2, 28);
+	ASSERT_EQ(0, iommu_spapr_ddw_create(self->iommu, page_shift, size,
+					    spapr->levels ?: 1));
+
+	region.vaddr = vaddr;
+	region.size = 1ULL << page_shift;
+	region.iova = spapr->ddw.start;
+
+	ASSERT_EQ(0, __iommu_map(self->iommu, &region));
+	ASSERT_EQ(region.iova, to_iova(self->device, vaddr));
+	ASSERT_EQ(0, __iommu_unmap(self->iommu, &region, &unmapped));
+	ASSERT_EQ(unmapped, region.size);
+	ASSERT_FALSE(region.registered);
+
+	ASSERT_EQ(0, iommu_spapr_ddw_remove(self->iommu));
+	ASSERT_EQ(0, munmap(vaddr, 1ULL << page_shift));
+}
+
 static bool is_bdf_str(const char *str)
 {
 	unsigned int s, b, d, f;
-- 
2.54.0


