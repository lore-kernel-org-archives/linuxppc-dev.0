Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF13A606A334
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 14:33:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Y/KLW0DI
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtLNb392Xz3bZs;
	Tue, 22 Dec 2026 01:33:51 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797863631;
	cv=none; b=Ra08dguuBuYwZM+0z5VtQiESFJnDaUIA05eA5cLgvZM5cHaqT9VRD44lxZDxi4qzLH64JQnIWCS2e57WdqfQeAmbLkG0NbO+0lDidqv0LpgS3EYcvtP6em1LXZrPAN+LqE+ERBb4kBWaPe+1kBLJSLRzSu5QK/O5GthCNO6wmuTJBG2TEHv8f4/txS5gvWwGIkwQRfrofMIR5JWT5eQf50P0vZHoOLnVqyTLk+RWz2fZC+lFQTW3KGYxpMdx4rcWwpliN86tIV0/vbgzS5vtox13Bec3RI7OMLFG5tprGvLgoAKwq3dr9ph/jkqgWe8/o7ESLjdYrvDCsjHTdpzMpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797863631; c=relaxed/relaxed;
	bh=piw/pXN9sl9zkhdUVBJlPpJR6s32/MJlbsw5HfdkziU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=NA82GvIr7CQCXqbojw3okWmUiyUYRnRWJnqNElmoC9iV9NVlZgfLBUwIf5H7JzzWyvg0dyqNlKDjviTyHwTXaJs+BGpWhEnP5BpcTfAeaYwQxNrITCmfYSnOIFGLzbf3XP7LarfVN8FMWoPBl4hYEqGo4akSaUoJg/3rouU0zuOic21VEUu4vCcMHeZlCnD7RTrdXT+8LqoFa/7xV82ggsX5fyJc22TQxN5/1xllZu6lWBzKNQAz5Ul/5Ort6I2Eueop8If53AmQsCD9aj6HXHM99gK62JfOPUr+6C7WyeKV3SBHTnDgHNEJjX0gLhPs1zuhxHwzdZX88l5TbRM1kw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Y/KLW0DI; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Y/KLW0DI;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtLNZ4RHLz3bWX
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 01:33:50 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUHYD1488840;
	Mon, 21 Dec 2026 14:33:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=piw/pXN9sl9zkhdUV
	BJlPpJR6s32/MJlbsw5HfdkziU=; b=Y/KLW0DIqvlT2jhSNJ/tPrqbgcYjS9Rzf
	Q0JcJzqCgNvtTdM2fZKlXkdZ3H/dEqfZRllyYbnbVH4VKbP3MHtqaa3Kn/HatOzU
	/Mw8gt5O21UkAzAXD0bnTHfkBl1M83ZyvUs7D5R16qeAbG0jfbp7wQC+1fpCXno3
	2hLLWyVV4VTZCNgPE4Ho8V5kboQMg9TNGsZbJLOG9D+8jkH0S308qBmkxRaxjVwr
	D2OMF9MJKzDXYpVLREvRsCoaaxNF29rcMNmZwTzWeJ0HPjrOPzz1X+ZFnWxG7jUJ
	PPdAH6fxULlwqUAhlpkoX+CrJuA5QmmVj8zpw5ojO0eFnNTj1DtHg==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2uepant-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:33:39 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBYHTO2224395;
	Mon, 21 Dec 2026 14:33:38 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6ffw036-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:33:38 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLEXbFZ21365490
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 14:33:37 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 763C05805A;
	Mon, 21 Dec 2026 14:33:37 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F178C58052;
	Mon, 21 Dec 2026 14:33:28 +0000 (GMT)
Received: from Narayanas-MacBook-Pro.ibm.com (unknown [9.39.20.4])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 14:33:28 +0000 (GMT)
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
Subject: [PATCH 12/15] vfio: selftests: Handle limited IOVA space
Date: Mon, 21 Dec 2026 20:01:06 +0530
Message-ID: <20261221143109.90438-13-nnmlinux@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX+HWzDAMLeXGG
 zfWHefbGF8dBZhxfFwU4rb3RbjILtW8NmJVRrKWMCSxf15fCg9REgfgNMmFGqQJPwPtfSYFznCr
 tTOx/1Ui2lkcmq7g1SV8VmI/qozEFXyxR/uKycTaw+gg3psaIFntucKzTwf2sD0OzDjkXORHINQ
 DsLBDY2cYOB2wkIj45Kons8jGwMw3D8Xj7NLl2F8dlvFWwhpoFi55cBjkj5RyqcmQPkuUswsZeA
 hzq7z2aDRCO4RIudKsCEzlkGNt4cCWmelwX7eoDtlxbM0Uf+IkbVirxL0/4wbjJMAYOKaWVSxhu
 Gb079Ua8VoDO5IGhWXfiQuEk4muZg/i5MpEblR5hLRAGRU4ibcVbHWUTRkVdrRcAbHhmrPb8OvC
 tukZ0pK+IL+YvV2N4EhzGOP91kKW+achgTHjdZVZFnyVNdgpr53WausneFXGtc/PM3Gdnb51LV2
 9qzto5O/GkdQUnm/Yxg==
X-Proofpoint-ORIG-GUID: 0ZyXAdkG6b-jhMkVvCXYeqJH9Dd46I7L
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b2938c3 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=uVBEVuNriHI9sqBnhD4A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX+p2Vb1Yb2TNU
 RExKWohsjfX2MPt7tHs24Saalula8Da3jog+OVwEiJ4QxZcPfR+myuMWEC9xRWoxkbrPds39tlz
 xxWqIh7AXh0iD0gJ/8z9zL6xx91mY0s=
X-Proofpoint-GUID: 1bcrTbCBSrm8cb7r6t6GOrz8khi1YxHn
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

The IOVA allocator terminates the test when an allocation cannot fit,
preventing tests from skipping on IOMMUs with small DMA windows.

Add a fallible allocation helper that distinguishes invalid sizes
from insufficient IOVA space. Check the actual allocation requirements
of the affected fixtures and skip when they cannot be satisfied.

Add hardware-independent allocator tests.

Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
---
 tools/testing/selftests/vfio/Makefile         |  1 +
 .../vfio/lib/include/libvfio/iommu.h          |  7 ++
 .../vfio/lib/include/libvfio/iova_allocator.h |  1 +
 tools/testing/selftests/vfio/lib/iommu.c      | 15 ++++
 .../selftests/vfio/lib/iova_allocator.c       | 28 +++++--
 .../vfio/vfio_dma_mapping_mmio_test.c         |  7 ++
 .../selftests/vfio/vfio_dma_mapping_test.c    |  4 +
 .../selftests/vfio/vfio_iova_allocator_test.c | 79 +++++++++++++++++++
 .../selftests/vfio/vfio_pci_driver_test.c     | 15 ++++
 9 files changed, 150 insertions(+), 7 deletions(-)
 create mode 100644 tools/testing/selftests/vfio/vfio_iova_allocator_test.c

diff --git a/tools/testing/selftests/vfio/Makefile b/tools/testing/selftests/vfio/Makefile
index 2eee87de1051..bc93aa60f2a4 100644
--- a/tools/testing/selftests/vfio/Makefile
+++ b/tools/testing/selftests/vfio/Makefile
@@ -48,6 +48,7 @@ CFLAGS = $(KHDR_INCLUDES)
 TEST_GEN_PROGS += vfio_dma_mapping_test
 TEST_GEN_PROGS += vfio_dma_mapping_mmio_test
 TEST_GEN_PROGS += vfio_iommufd_setup_test
+TEST_GEN_PROGS += vfio_iova_allocator_test
 TEST_GEN_PROGS += vfio_pci_device_test
 TEST_GEN_PROGS += vfio_pci_device_init_perf_test
 TEST_GEN_PROGS += vfio_pci_driver_test
diff --git a/tools/testing/selftests/vfio/lib/include/libvfio/iommu.h b/tools/testing/selftests/vfio/lib/include/libvfio/iommu.h
index 3ac8528f25e3..61f0ce6b6f72 100644
--- a/tools/testing/selftests/vfio/lib/include/libvfio/iommu.h
+++ b/tools/testing/selftests/vfio/lib/include/libvfio/iommu.h
@@ -81,6 +81,13 @@ int vfio_iommu_map(struct iommu *iommu, struct dma_region *region);
 int vfio_iommu_unmap(struct iommu *iommu, struct dma_region *region,
 		     u64 *unmapped);
 
+/*
+ * Return true if one of the IOVA ranges of @iommu can hold @size bytes. Tests
+ * that allocate large IOVA regions can use this to skip on IOMMUs with a small
+ * IOVA space, e.g. the sPAPR default window.
+ */
+bool iommu_iova_range_fits(struct iommu *iommu, u64 size);
+
 /*
  * Return true if @region is on the list of regions that @iommu tracks. A region
  * is tracked from a successful map until it is unmapped and, for the sPAPR TCE
diff --git a/tools/testing/selftests/vfio/lib/include/libvfio/iova_allocator.h b/tools/testing/selftests/vfio/lib/include/libvfio/iova_allocator.h
index c7c0796a757f..ff9fab560a6d 100644
--- a/tools/testing/selftests/vfio/lib/include/libvfio/iova_allocator.h
+++ b/tools/testing/selftests/vfio/lib/include/libvfio/iova_allocator.h
@@ -17,6 +17,7 @@ struct iova_allocator {
 
 struct iova_allocator *iova_allocator_init(struct iommu *iommu);
 void iova_allocator_cleanup(struct iova_allocator *allocator);
+int __iova_allocator_alloc(struct iova_allocator *allocator, size_t size, iova_t *out_iova);
 iova_t iova_allocator_alloc(struct iova_allocator *allocator, size_t size);
 
 #endif /* SELFTESTS_VFIO_LIB_INCLUDE_LIBVFIO_IOVA_ALLOCATOR_H */
diff --git a/tools/testing/selftests/vfio/lib/iommu.c b/tools/testing/selftests/vfio/lib/iommu.c
index 1f6183fcb693..bd0d03fa594e 100644
--- a/tools/testing/selftests/vfio/lib/iommu.c
+++ b/tools/testing/selftests/vfio/lib/iommu.c
@@ -481,6 +481,21 @@ struct iommu_iova_range *iommu_iova_ranges(struct iommu *iommu, u32 *nranges)
 	return ranges;
 }
 
+bool iommu_iova_range_fits(struct iommu *iommu, u64 size)
+{
+	struct iova_allocator *allocator = iova_allocator_init(iommu);
+	int ret;
+
+	/* Ask a fresh allocator, so that the size and alignment rules match. */
+	ret = __iova_allocator_alloc(allocator, size, NULL);
+	iova_allocator_cleanup(allocator);
+
+	VFIO_ASSERT_TRUE(!ret || ret == -ENOSPC,
+			 "Invalid IOVA size 0x%llx\n", (unsigned long long)size);
+
+	return !ret;
+}
+
 static u32 iommufd_ioas_alloc(int iommufd)
 {
 	struct iommu_ioas_alloc args = {
diff --git a/tools/testing/selftests/vfio/lib/iova_allocator.c b/tools/testing/selftests/vfio/lib/iova_allocator.c
index a8e5815a1b16..526956487bdf 100644
--- a/tools/testing/selftests/vfio/lib/iova_allocator.c
+++ b/tools/testing/selftests/vfio/lib/iova_allocator.c
@@ -49,20 +49,19 @@ void iova_allocator_cleanup(struct iova_allocator *allocator)
 	free(allocator);
 }
 
-iova_t iova_allocator_alloc(struct iova_allocator *allocator, size_t size)
+int __iova_allocator_alloc(struct iova_allocator *allocator, size_t size, iova_t *out_iova)
 {
-	VFIO_ASSERT_GT(size, 0, "Invalid size arg, zero\n");
+	if (!size || size > rounddown_pow_of_two(SIZE_MAX))
+		return -EINVAL;
 
-	VFIO_ASSERT_LE(size, rounddown_pow_of_two(SIZE_MAX),
-		       "Invalid size arg, too large (%zu)\n", size);
 	size = roundup_pow_of_two(size);
 
 	for (;;) {
 		struct iommu_iova_range *range;
 		iova_t iova, last;
 
-		VFIO_ASSERT_LT(allocator->range_idx, allocator->nranges,
-			       "IOVA allocator out of space\n");
+		if (allocator->range_idx >= allocator->nranges)
+			return -ENOSPC;
 
 		range = &allocator->ranges[allocator->range_idx];
 		iova = range->start + allocator->range_offset;
@@ -87,10 +86,25 @@ iova_t iova_allocator_alloc(struct iova_allocator *allocator, size_t size)
 			allocator->range_offset = last - range->start + 1;
 		}
 
-		return iova;
+		if (out_iova)
+			*out_iova = iova;
+
+		return 0;
 
 next_range:
 		allocator->range_idx++;
 		allocator->range_offset = 0;
 	}
 }
+
+iova_t iova_allocator_alloc(struct iova_allocator *allocator, size_t size)
+{
+	iova_t iova;
+	int ret;
+
+	ret = __iova_allocator_alloc(allocator, size, &iova);
+	VFIO_ASSERT_NE(ret, -EINVAL, "Invalid size arg (%zu)\n", size);
+	VFIO_ASSERT_EQ(ret, 0, "IOVA allocator out of space\n");
+
+	return iova;
+}
diff --git a/tools/testing/selftests/vfio/vfio_dma_mapping_mmio_test.c b/tools/testing/selftests/vfio/vfio_dma_mapping_mmio_test.c
index d7f25ef77671..0de7b6b300c3 100644
--- a/tools/testing/selftests/vfio/vfio_dma_mapping_mmio_test.c
+++ b/tools/testing/selftests/vfio/vfio_dma_mapping_mmio_test.c
@@ -105,6 +105,10 @@ static void do_mmio_map_test(struct iommu *iommu,
 
 TEST_F(vfio_dma_mapping_mmio_test, map_full_bar)
 {
+	if (!iommu_iova_range_fits(self->iommu, self->bar->info.size))
+		SKIP(return, "IOVA space too small for BAR (size=0x%llx)",
+		     self->bar->info.size);
+
 	do_mmio_map_test(self->iommu, self->iova_allocator,
 			 self->bar->vaddr, self->bar->info.size);
 }
@@ -125,6 +129,9 @@ TEST_F(vfio_dma_mapping_mmio_test, map_bar_misaligned)
 	size_t size = min_t(size_t, self->bar->info.size, SZ_1G);
 	void *vaddr;
 
+	if (!iommu_iova_range_fits(self->iommu, size))
+		SKIP(return, "IOVA space too small for BAR (size=0x%zx)", size);
+
 	vaddr = mmap_reserve(size, SZ_1G, getpagesize());
 	vaddr = mmap(vaddr, size, PROT_READ | PROT_WRITE, MAP_SHARED | MAP_FIXED,
 		     self->device->fd, self->bar->info.offset);
diff --git a/tools/testing/selftests/vfio/vfio_dma_mapping_test.c b/tools/testing/selftests/vfio/vfio_dma_mapping_test.c
index 23887123bf6c..2a86ce7762e9 100644
--- a/tools/testing/selftests/vfio/vfio_dma_mapping_test.c
+++ b/tools/testing/selftests/vfio/vfio_dma_mapping_test.c
@@ -141,6 +141,10 @@ TEST_F(vfio_dma_mapping_test, dma_map_unmap)
 	u64 unmapped;
 	int rc;
 
+	if (!iommu_iova_range_fits(self->iommu, size))
+		SKIP(return, "IOVA space too small for 0x%llx bytes\n",
+		     (unsigned long long)size);
+
 	region.vaddr = mmap(NULL, size, PROT_READ | PROT_WRITE, flags, -1, 0);
 
 	/* Skip the test if there aren't enough HugeTLB pages available. */
diff --git a/tools/testing/selftests/vfio/vfio_iova_allocator_test.c b/tools/testing/selftests/vfio/vfio_iova_allocator_test.c
new file mode 100644
index 000000000000..ca340579ff07
--- /dev/null
+++ b/tools/testing/selftests/vfio/vfio_iova_allocator_test.c
@@ -0,0 +1,79 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Tests for the IOVA allocator that need no device or IOMMU.
+ */
+#include <errno.h>
+
+#include <linux/sizes.h>
+
+#include <libvfio.h>
+
+#include "../kselftest_harness.h"
+
+#define GIB	(1ULL << 30)
+
+static struct iova_allocator make_allocator(struct iommu_iova_range *range,
+					    iova_t start, iova_t last)
+{
+	*range = (struct iommu_iova_range){
+		.start = start,
+		.last = last,
+	};
+
+	return (struct iova_allocator){
+		.ranges = range,
+		.nranges = 1,
+	};
+}
+
+/*
+ * A range that cannot hold one 4 GiB aligned block can still hold the three
+ * 1 GiB allocations of vfio_pci_driver_test.
+ */
+TEST(allocations_fit_where_aligned_block_does_not)
+{
+	struct iommu_iova_range range;
+	struct iova_allocator allocator = make_allocator(&range, GIB, 5 * GIB - 1);
+	struct iova_allocator copy = allocator;
+	iova_t iova;
+
+	ASSERT_EQ(-ENOSPC, __iova_allocator_alloc(&copy, 4 * GIB, NULL));
+
+	/* Allocating from a copy does not move the original. */
+	copy = allocator;
+	ASSERT_EQ(0, __iova_allocator_alloc(&copy, GIB, &iova));
+	ASSERT_EQ(GIB, iova);
+	ASSERT_EQ(0, __iova_allocator_alloc(&copy, GIB, &iova));
+	ASSERT_EQ(2 * GIB, iova);
+	ASSERT_EQ(0, __iova_allocator_alloc(&copy, GIB, &iova));
+	ASSERT_EQ(3 * GIB, iova);
+	ASSERT_EQ(0, allocator.range_idx);
+	ASSERT_EQ(0, allocator.range_offset);
+
+	/* The same sequence on the original gets the same addresses. */
+	ASSERT_EQ(GIB, iova_allocator_alloc(&allocator, GIB));
+	ASSERT_EQ(2 * GIB, iova_allocator_alloc(&allocator, GIB));
+	ASSERT_EQ(3 * GIB, iova_allocator_alloc(&allocator, GIB));
+}
+
+TEST(out_of_space_is_not_invalid_argument)
+{
+	struct iommu_iova_range range;
+	struct iova_allocator allocator = make_allocator(&range, GIB, 2 * GIB - 1);
+	struct iova_allocator copy = allocator;
+
+	/* Invalid sizes are rejected without looking at the ranges. */
+	ASSERT_EQ(-EINVAL, __iova_allocator_alloc(&allocator, 0, NULL));
+	ASSERT_EQ(-EINVAL, __iova_allocator_alloc(&allocator, SIZE_MAX, NULL));
+	ASSERT_EQ(0, allocator.range_idx);
+
+	/*
+	 * A request that does not fit gives up the range, which is why callers
+	 * that only want to know whether something fits ask a copy.
+	 */
+	ASSERT_EQ(-ENOSPC, __iova_allocator_alloc(&copy, 2 * GIB, NULL));
+	ASSERT_EQ(-ENOSPC, __iova_allocator_alloc(&copy, SZ_4K, NULL));
+	ASSERT_EQ(0, __iova_allocator_alloc(&allocator, GIB, NULL));
+}
+
+TEST_HARNESS_MAIN
diff --git a/tools/testing/selftests/vfio/vfio_pci_driver_test.c b/tools/testing/selftests/vfio/vfio_pci_driver_test.c
index 0202c1212b05..c1f0fda3e8fa 100644
--- a/tools/testing/selftests/vfio/vfio_pci_driver_test.c
+++ b/tools/testing/selftests/vfio/vfio_pci_driver_test.c
@@ -86,6 +86,21 @@ FIXTURE_SETUP(vfio_pci_driver_test)
 
 	driver = &self->device->driver;
 
+	/*
+	 * Check that the allocator has enough space for the allocations made
+	 * below, in the same order and with the same sizes: the 1G memcpy
+	 * region, the driver's region and a 1G unmapped IOVA. Do that on a
+	 * copy so that the allocator itself is left as it is. The harness does
+	 * not run the teardown if the setup skips the test.
+	 */
+	struct iova_allocator test_alloc = *self->iova_allocator;
+
+	if (__iova_allocator_alloc(&test_alloc, SZ_1G, NULL) ||
+	    (driver->region.size &&
+	     __iova_allocator_alloc(&test_alloc, driver->region.size, NULL)) ||
+	    __iova_allocator_alloc(&test_alloc, SZ_1G, NULL))
+		SKIP(return, "IOVA space too small\n");
+
 	region_setup(self->iommu, self->iova_allocator, &self->memcpy_region, SZ_1G);
 	region_setup(self->iommu, self->iova_allocator, &driver->region,
 		     driver->region.size);
-- 
2.54.0


