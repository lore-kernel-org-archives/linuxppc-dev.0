Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E9B5606A333
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 14:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IgkOiWVl
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtLP00NCyz3btt;
	Tue, 22 Dec 2026 01:34:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797863652;
	cv=none; b=gldte24l4RBJPRA5bpWsMUKUi4rZG/3s85JRpcSbk+zuta/BVHvMSiLyq7ClsUzHTIEy+2VTZam1dC6iL2OLb2iMKRMnhF1Ho8ZJXV77DDdmdLrSh5PwUIxEFzIWVUltPPlADxr6NRhcJ4/JZfV9dbSbsQyrwSzfjHcM5jgZUHZSDrVkVmTt6Tr/Judzg09kKbQMtsLTVZnjWgRo6r6UHB1ebDT9Y1oJ5FXYLvgIMwEE+7MhDdEftW0sOsYYAr1hFqfiQrRXWpEOEi4via0nRyj5QYFYfbZkPvFpHALmCGzwF0/AbGCSeBVtGiYVHNGDgrpfj9lrrSQi+UAqjx1WrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797863652; c=relaxed/relaxed;
	bh=IaP7eX2aC/7HSZQmQkr1MESGIFlqjdQDgxXuHmbgGdc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=fiQFfbNlCkmtzoefxGv5ygR/NyH1A4XlYagWJCsgYjhK07quz1QZ+1ohm9dH2+lMH/1iy2WO0a+479miWG8U3PsN5y4PoAwn8tP1HRmHPW/HZRA6NqRWREuiuuWieP/j74PR3Cf0qH5NwOxbRj4f+cQIdkgUshIg24kLoYqEPVobV20641rd+43/0qNVEW0NQ5LG/V72L+hSurYKkp8W1abyPnWPeKuoVM1WUcfkVUe90mSbzHsSck8qKNnAj1iZjRdtdherkpI11ktl38gkGL+xkLAMdgF3Gu77Sy2K9/eLboDpYnR1laYfjhRtTIXJWqTBzD3PnGRzJoObNr0qCg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IgkOiWVl; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IgkOiWVl;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtLNy5NgDz3bmc
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 01:34:10 +1100 (AEDT)
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUKY81444502;
	Mon, 21 Dec 2026 14:33:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=IaP7eX2aC/7HSZQmQ
	kr1MESGIFlqjdQDgxXuHmbgGdc=; b=IgkOiWVlWFuDcKUVRb3d2YWXfTmsZo0+w
	d9hTPkM+ncz4ywtA0aShYvf+t6pCsDT3765wBsqE3DeheNXSid4/RGXhBhTP91dV
	CIWsw1Owd9/9x/+ffNX+VliPgPOfFhUexhxCpL/JCJRRStcqsDFNjen7dA2K9OUr
	aaqjx/6NYxb8eeF6xOXppxTgUcWJmKQSECXNHqO1oBbUJnHW15rwQGx6NQ0pqLUg
	pSWPI6gW1lvQ3Y2a5UPgfDfgOPsmlVG8Jk57wAxDcqdhcnMTlK9huJz4pxu92I+i
	7Qe0oKg76ZUaZ3KTTjfr+7tl2ApnefhOHmCgz6YCcLspwLrZpGQfw==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmk91m8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:33:58 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBYCPe638977;
	Mon, 21 Dec 2026 14:33:57 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp58jw6f6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:33:57 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLEXucG29360870
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 14:33:57 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 32BB65805A;
	Mon, 21 Dec 2026 14:33:56 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 685EC58052;
	Mon, 21 Dec 2026 14:33:47 +0000 (GMT)
Received: from Narayanas-MacBook-Pro.ibm.com (unknown [9.39.20.4])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 14:33:47 +0000 (GMT)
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
Subject: [PATCH 14/15] vfio: selftests: Test sPAPR DMA mapping failures
Date: Mon, 21 Dec 2026 20:01:08 +0530
Message-ID: <20261221143109.90438-15-nnmlinux@linux.ibm.com>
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
X-Proofpoint-GUID: 77GEcpj8Ffc5ZTx-aA2-7sOHDibLp9S2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX838XyHrvrHrD
 t1q4r+aPWTclufc15KlQHc8ISVLDk7GdK/t/RmgTtOFal5LgKIzbGMNbr/Z0vdksNvSSfDHwmQw
 /9yQfCkkmI8lBMNBJVqwARQwYLnNHZY=
X-Proofpoint-ORIG-GUID: 8duPBr3uEAnHThkRaC-HZf27p_byt-FZ
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2938d6 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=iisbAW5BoJ_vHKqk4ocA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX2Z2qqbdy9PAv
 I4AJqLhtYM3uxECR1pfOhw9VkvxIxPuQDPcaa9O9twFDWPA9zCtMnwcmKlGn3WEjfJdhcUEUqSC
 5i+aI3wd6LjEcvl6AdBv13EFWQtT0GkvquoAE6+z1B5vQCBx+zMnRcMRgwvT0KBU6RDVCsq3hr8
 YETF7iN9Nw3CjvuXCdetD2LFL+70fwqw7qAMVIMbqiiw+pSQW61P0nmUtD5NxCC1yuJzg+tQL/a
 piIHl5JWW6j4D70Ong+VmWJob8E7+mpXPpQ5ONvWh4F5KwMfL9GXm4CJtJgY/xg2f1Nt/B7ntSF
 xbb8YpWPFg3QHmy8+AkZEpXuDuyjup40fuKYm0IiKYyNZTz0BsvwnCx1sAbWY07T8LV+RsqZm1s
 ecnIEzfJd3VkMsvgPfxhO/cWjx1ro+xDTw/9oa8MEbYzfr00+SpgPAteNZyrYYDMgWu5E/OLkUE
 pxl44aApBgpNMx2vjrw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210035
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Exercise invalid DMA ranges, mapping errors, duplicate mappings
and failed memory unregistration.

Verify errno preservation, registration tracking, unmap-all
accounting and successful cleanup retry after an unregistration
failure.

The tests provoke unregistration failure by unregistering the memory
behind the library's back. Failure of both MAP_DMA and its rollback
UNREGISTER_MEMORY is not covered.

Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
---
 .../selftests/vfio/vfio_spapr_ddw_test.c      | 337 +++++++++++++++++-
 1 file changed, 333 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/vfio/vfio_spapr_ddw_test.c b/tools/testing/selftests/vfio/vfio_spapr_ddw_test.c
index 8a4ea68fa8e1..316f37e4c4e0 100644
--- a/tools/testing/selftests/vfio/vfio_spapr_ddw_test.c
+++ b/tools/testing/selftests/vfio/vfio_spapr_ddw_test.c
@@ -1,10 +1,10 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /*
  * Tests for the sPAPR TCE v2 IOMMU: discovery, creation and removal of dynamic
- * DMA windows (DDW), and mapping into them with raw ioctls and with the
- * library's helpers. The tests do not depend on each other: every test that
- * needs a dynamic window creates one and removes it again before returning. The
- * platform's default window is never removed.
+ * DMA windows (DDW), mapping into them with raw ioctls and with the library's
+ * helpers, and the error paths of those helpers. The tests do not depend on
+ * each other: every test that needs a dynamic window creates one and removes
+ * it again before returning. The platform's default window is never removed.
  *
  * The tests need a PCI device in an IOMMU group of a PowerPC host that
  * provides the sPAPR TCE v2 IOMMU. They are skipped everywhere else, and the
@@ -835,6 +835,335 @@ TEST_F(vfio_spapr_ddw_test, map_hugepage_in_window)
 	ASSERT_EQ(0, munmap(vaddr, 1ULL << page_shift));
 }
 
+/*
+ * The tests below cover the error paths of the library's map and unmap
+ * helpers. They run in the default window, so they do not need DDW support.
+ */
+
+/* Fail if memory is still registered: registering it again would be -EBUSY. */
+static int memory_not_registered(struct iommu *iommu, void *vaddr, u64 size)
+{
+	int ret = vfio_iommu_spapr_register_memory(iommu, vaddr, size);
+
+	if (ret)
+		return ret;
+
+	return vfio_iommu_spapr_unregister_memory(iommu, vaddr, size);
+}
+
+#define ASSERT_NOT_REGISTERED(_iommu, _vaddr, _size) \
+	ASSERT_EQ(0, memory_not_registered(_iommu, _vaddr, _size))
+
+TEST_F(vfio_spapr_ddw_test, map_overflow)
+{
+	struct iommu_spapr_window *window = &self->spapr->default_window;
+	struct dma_region region = {};
+	void *vaddr = mmap_anon(SZ_128K);
+
+	region.vaddr = vaddr;
+	region.size = SZ_128K;
+
+	/* The end address wraps around to 0. Userspace must reject the range. */
+	region.iova = ~0ULL & ~(u64)(SZ_64K - 1);
+	ASSERT_EQ(-EOVERFLOW, __iommu_map(self->iommu, &region));
+	ASSERT_EQ(-EOVERFLOW, __iommu_unmap(self->iommu, &region, NULL));
+
+	/* An unaligned range whose last address wraps around to exactly 0. */
+	region.iova = ~0ULL - SZ_128K + 2;
+	ASSERT_EQ(-EOVERFLOW, __iommu_map(self->iommu, &region));
+
+	/* A zero-length range is invalid, and not "inside" any window. */
+	region.iova = window->start;
+	region.size = 0;
+	ASSERT_EQ(-EINVAL, __iommu_map(self->iommu, &region));
+	ASSERT_EQ(-EINVAL, __iommu_unmap(self->iommu, &region, NULL));
+
+	/* A range larger than the window, and one past its end. */
+	region.size = window->size + SZ_64K;
+	ASSERT_EQ(-ENXIO, __iommu_map(self->iommu, &region));
+	region.size = SZ_128K;
+	region.iova = window->start + window->size;
+	ASSERT_EQ(-ENXIO, __iommu_map(self->iommu, &region));
+
+	/* Nothing was tracked or left registered by the failed attempts. */
+	ASSERT_TRUE(list_empty(&self->iommu->dma_regions));
+	ASSERT_FALSE(region.registered);
+	ASSERT_NOT_REGISTERED(self->iommu, vaddr, SZ_128K);
+
+	ASSERT_EQ(0, munmap(vaddr, SZ_128K));
+}
+
+TEST_F(vfio_spapr_ddw_test, map_error_preserved)
+{
+	struct iommu_spapr_window *window = &self->spapr->default_window;
+	struct dma_region region = {};
+	void *vaddr = mmap_anon(SZ_64K);
+
+	region.vaddr = vaddr;
+	region.size = SZ_64K;
+
+	/*
+	 * Inside the window, but not aligned to the 4K IOMMU page size: userspace
+	 * accepts it, registration succeeds and VFIO_IOMMU_MAP_DMA fails. The
+	 * errno of the map must survive the cleanup (unregistration) that
+	 * follows, which itself succeeds.
+	 */
+	region.iova = window->start + 1;
+	ASSERT_EQ(-EINVAL, __iommu_map(self->iommu, &region));
+
+	ASSERT_FALSE(region.registered);
+	ASSERT_TRUE(list_empty(&self->iommu->dma_regions));
+	ASSERT_NOT_REGISTERED(self->iommu, vaddr, SZ_64K);
+
+	ASSERT_EQ(0, munmap(vaddr, SZ_64K));
+}
+
+/*
+ * A failing REGISTER_MEMORY, MAP_DMA, UNMAP_DMA or UNREGISTER_MEMORY of the
+ * library cannot be injected, and the library does not leave a window between
+ * its registration and mapping for the test to change kernel state in. The
+ * combination "MAP_DMA fails, then UNREGISTER_MEMORY fails" is therefore not
+ * covered. What can be tested is the failure of UNREGISTER_MEMORY after a
+ * successful UNMAP_DMA, which the tests below provoke by unregistering the
+ * memory behind the library's back. That the library then retries successfully
+ * is shown by restoring the kernel's registration, not by clearing library
+ * state.
+ */
+TEST_F(vfio_spapr_ddw_test, unregister_failure_keeps_state)
+{
+	struct iommu_spapr_window *window = &self->spapr->default_window;
+	struct dma_region region = {};
+	void *vaddr = mmap_anon(SZ_64K);
+	u64 unmapped = ~0ULL;
+
+	region.vaddr = vaddr;
+	region.size = SZ_64K;
+	region.iova = window->start;
+
+	ASSERT_EQ(0, __iommu_map(self->iommu, &region));
+	ASSERT_TRUE(region.mapped);
+	ASSERT_TRUE(region.registered);
+	ASSERT_FALSE(list_empty(&self->iommu->dma_regions));
+
+	/*
+	 * Make the cleanup after a successful unmap fail without any error
+	 * injection: undo the kernel state behind the library's back so that
+	 * the library's own unregistration finds nothing to unregister.
+	 */
+	ASSERT_EQ(0, raw_unmap(self->iommu, region.iova, region.size));
+	ASSERT_EQ(0, vfio_iommu_spapr_unregister_memory(self->iommu, vaddr, SZ_64K));
+
+	/*
+	 * Invariant: the return value is the error of the failed unregistration
+	 * and the bytes of the successful unmap are reported all the same.
+	 */
+	ASSERT_EQ(-ENOENT, __iommu_unmap(self->iommu, &region, &unmapped));
+	ASSERT_EQ(SZ_64K, unmapped);
+
+	/*
+	 * Invariant: no longer mapped, and so not translated, but still
+	 * registered and tracked so that the cleanup can be retried.
+	 */
+	ASSERT_FALSE(region.mapped);
+	ASSERT_TRUE(region.registered);
+	ASSERT_FALSE(list_empty(&self->iommu->dma_regions));
+	ASSERT_NE(0, __iommu_hva2iova(self->iommu, vaddr, NULL));
+
+	/* A retry fails the same way and does not unmap, or count, again. */
+	unmapped = ~0ULL;
+	ASSERT_EQ(-ENOENT, __iommu_unmap(self->iommu, &region, &unmapped));
+	ASSERT_EQ(0, unmapped);
+	ASSERT_FALSE(region.mapped);
+	ASSERT_TRUE(region.registered);
+
+	/* Mapping a region that is still tracked would lose its registration. */
+	ASSERT_EQ(-EEXIST, __iommu_map(self->iommu, &region));
+	ASSERT_TRUE(region.registered);
+
+	/* Give the library the registration to remove, then the retry works. */
+	ASSERT_EQ(0, vfio_iommu_spapr_register_memory(self->iommu, vaddr, SZ_64K));
+	unmapped = ~0ULL;
+	ASSERT_EQ(0, __iommu_unmap(self->iommu, &region, &unmapped));
+	ASSERT_EQ(0, unmapped);
+	ASSERT_FALSE(region.registered);
+	ASSERT_TRUE(list_empty(&self->iommu->dma_regions));
+	ASSERT_NOT_REGISTERED(self->iommu, vaddr, SZ_64K);
+
+	ASSERT_EQ(0, munmap(vaddr, SZ_64K));
+}
+
+TEST_F(vfio_spapr_ddw_test, unmap_all_accounting_on_unregister_failure)
+{
+	struct iommu_spapr_window *window = &self->spapr->default_window;
+	struct dma_region regions[2] = {};
+	void *vaddr = mmap_anon(2 * SZ_64K);
+	u64 unmapped = ~0ULL;
+
+	regions[0].vaddr = vaddr;
+	regions[0].size = SZ_64K;
+	regions[0].iova = window->start;
+	ASSERT_EQ(0, __iommu_map(self->iommu, &regions[0]));
+
+	regions[1].vaddr = vaddr + SZ_64K;
+	regions[1].size = SZ_64K;
+	regions[1].iova = window->start + SZ_64K;
+	ASSERT_EQ(0, __iommu_map(self->iommu, &regions[1]));
+
+	/*
+	 * Make the unregistration of regions[0] fail by undoing it behind the
+	 * library's back. Regions are added at the head of the list, so
+	 * unmap_all visits regions[1] first and stops at regions[0].
+	 */
+	ASSERT_EQ(0, raw_unmap(self->iommu, regions[0].iova, regions[0].size));
+	ASSERT_EQ(0, vfio_iommu_spapr_unregister_memory(self->iommu, vaddr, SZ_64K));
+
+	/*
+	 * Invariant: the error of the failed unregistration is returned, and the
+	 * bytes of both regions are counted, including those of the region
+	 * whose unregistration failed after its unmap succeeded.
+	 */
+	ASSERT_EQ(-ENOENT, __iommu_unmap_all(self->iommu, &unmapped));
+	ASSERT_EQ(2 * SZ_64K, unmapped);
+
+	/* The region that was cleaned up completely is gone... */
+	ASSERT_FALSE(regions[1].mapped);
+	ASSERT_FALSE(regions[1].registered);
+	ASSERT_TRUE(list_empty(&regions[1].link));
+
+	/* ...the other one is unmapped and untranslated, but pending cleanup. */
+	ASSERT_FALSE(regions[0].mapped);
+	ASSERT_TRUE(regions[0].registered);
+	ASSERT_TRUE(list_is_singular(&self->iommu->dma_regions));
+	ASSERT_EQ(&regions[0].link, self->iommu->dma_regions.next);
+	ASSERT_NE(0, __iommu_hva2iova(self->iommu, vaddr, NULL));
+	ASSERT_NE(0, __iommu_hva2iova(self->iommu, vaddr + SZ_64K, NULL));
+
+	/* A retry fails again but does not count the unmapped bytes twice. */
+	unmapped = ~0ULL;
+	ASSERT_EQ(-ENOENT, __iommu_unmap_all(self->iommu, &unmapped));
+	ASSERT_EQ(0, unmapped);
+	ASSERT_TRUE(regions[0].registered);
+	ASSERT_TRUE(list_is_singular(&self->iommu->dma_regions));
+
+	/* Restore the registration the library expects, and the retry works. */
+	ASSERT_EQ(0, vfio_iommu_spapr_register_memory(self->iommu, vaddr, SZ_64K));
+	unmapped = ~0ULL;
+	ASSERT_EQ(0, __iommu_unmap_all(self->iommu, &unmapped));
+	ASSERT_EQ(0, unmapped);
+	ASSERT_FALSE(regions[0].registered);
+	ASSERT_TRUE(list_empty(&self->iommu->dma_regions));
+
+	ASSERT_NOT_REGISTERED(self->iommu, vaddr, 2 * SZ_64K);
+	ASSERT_EQ(0, munmap(vaddr, 2 * SZ_64K));
+}
+
+/* An independent unmap request, for memory the library did not register. */
+TEST_F(vfio_spapr_ddw_test, unmap_untracked_range)
+{
+	struct iommu_spapr_window *window = &self->spapr->default_window;
+	struct dma_region region = {};
+	void *vaddr = mmap_anon(SZ_64K);
+	u64 unmapped = 0;
+
+	region.vaddr = vaddr;
+	region.size = SZ_64K;
+	region.iova = window->start;
+
+	/*
+	 * Memory that is registered by someone else is not unregistered by an
+	 * unmap of a region that the library does not track. The kernel
+	 * accepts the unmap of a range that is not mapped.
+	 */
+	ASSERT_EQ(0, vfio_iommu_spapr_register_memory(self->iommu, vaddr, SZ_64K));
+	ASSERT_EQ(0, __iommu_unmap(self->iommu, &region, &unmapped));
+	ASSERT_EQ(SZ_64K, unmapped);
+	ASSERT_EQ(-EBUSY, vfio_iommu_spapr_register_memory(self->iommu, vaddr, SZ_64K));
+	ASSERT_EQ(0, vfio_iommu_spapr_unregister_memory(self->iommu, vaddr, SZ_64K));
+
+	/* The kernel's verdict reaches the caller, here for an unaligned size. */
+	region.size = 1;
+	ASSERT_EQ(-EINVAL, __iommu_unmap(self->iommu, &region, &unmapped));
+	ASSERT_EQ(0, unmapped);
+	ASSERT_TRUE(list_empty(&self->iommu->dma_regions));
+
+	ASSERT_EQ(0, munmap(vaddr, SZ_64K));
+}
+
+/*
+ * An independently constructed region that overlaps a tracked mapping would
+ * unmap in the kernel what the tracked region still reports as mapped. It is
+ * refused, and the tracked mapping and its registration are not disturbed.
+ */
+TEST_F(vfio_spapr_ddw_test, unmap_overlapping_untracked_range)
+{
+	struct iommu_spapr_window *window = &self->spapr->default_window;
+	struct dma_region tracked = {}, other = {};
+	void *vaddr = mmap_anon(2 * SZ_64K);
+	u64 unmapped = ~0ULL;
+
+	tracked.vaddr = vaddr;
+	tracked.size = 2 * SZ_64K;
+	tracked.iova = window->start;
+	ASSERT_EQ(0, __iommu_map(self->iommu, &tracked));
+
+	/* The second half of the tracked mapping, then the whole of it. */
+	other.vaddr = vaddr + SZ_64K;
+	other.size = SZ_64K;
+	other.iova = window->start + SZ_64K;
+	ASSERT_EQ(-EBUSY, __iommu_unmap(self->iommu, &other, &unmapped));
+	ASSERT_EQ(0, unmapped);
+
+	other = tracked;
+	other.link = (struct list_head){};
+	ASSERT_EQ(-EBUSY, __iommu_unmap(self->iommu, &other, &unmapped));
+	ASSERT_EQ(0, unmapped);
+
+	ASSERT_TRUE(tracked.mapped);
+	ASSERT_TRUE(tracked.registered);
+	ASSERT_TRUE(list_is_singular(&self->iommu->dma_regions));
+	ASSERT_EQ(tracked.iova, to_iova(self->device, vaddr));
+	ASSERT_EQ(tracked.iova + SZ_64K, to_iova(self->device, vaddr + SZ_64K));
+
+	/* A range next to it is not an overlap. */
+	other.vaddr = vaddr;
+	other.size = SZ_64K;
+	other.iova = window->start + 2 * SZ_64K;
+	ASSERT_EQ(0, __iommu_unmap(self->iommu, &other, NULL));
+
+	ASSERT_EQ(0, __iommu_unmap(self->iommu, &tracked, &unmapped));
+	ASSERT_EQ(2 * SZ_64K, unmapped);
+	ASSERT_TRUE(list_empty(&self->iommu->dma_regions));
+	ASSERT_NOT_REGISTERED(self->iommu, vaddr, 2 * SZ_64K);
+
+	ASSERT_EQ(0, munmap(vaddr, 2 * SZ_64K));
+}
+
+TEST_F(vfio_spapr_ddw_test, map_tracked_region_rejected)
+{
+	struct iommu_spapr_window *window = &self->spapr->default_window;
+	struct dma_region region = {};
+	void *vaddr = mmap_anon(SZ_64K);
+
+	region.vaddr = vaddr;
+	region.size = SZ_64K;
+	region.iova = window->start;
+
+	ASSERT_EQ(0, __iommu_map(self->iommu, &region));
+
+	/* The mapping and its registration are not disturbed. */
+	ASSERT_EQ(-EEXIST, __iommu_map(self->iommu, &region));
+	ASSERT_TRUE(region.mapped);
+	ASSERT_TRUE(region.registered);
+	ASSERT_TRUE(list_is_singular(&self->iommu->dma_regions));
+	ASSERT_EQ(region.iova, to_iova(self->device, vaddr));
+
+	ASSERT_EQ(0, __iommu_unmap(self->iommu, &region, NULL));
+	ASSERT_TRUE(list_empty(&self->iommu->dma_regions));
+	ASSERT_NOT_REGISTERED(self->iommu, vaddr, SZ_64K);
+
+	ASSERT_EQ(0, munmap(vaddr, SZ_64K));
+}
+
 static bool is_bdf_str(const char *str)
 {
 	unsigned int s, b, d, f;
-- 
2.54.0


