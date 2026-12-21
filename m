Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 909F5606A31A
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 14:33:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TdAc0HvD
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtLNK2CWGz3c7b;
	Tue, 22 Dec 2026 01:33:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797863617;
	cv=none; b=SXON14BCYIKazMMKjQ4SgaDml18sk63KwHpgfzpvb9OeaUSi9XrkxRF8o73BBTfleNgdYLficZjHNvT8Zaz2cJMaycrgXA8trKqTBqwZk9EM9Wj+tDCN/BWh0ryu31i3Mq108XRUOb6bPgozInXfKcq3/bWFaFTluiNRVpUZ5e8RiFrRhGj7RRzo0RgghjuIXdPcXkyjBH3z4vCEMQhHX6CIr/Zi2Bsrrv8fOWYF5zpiCbuiku/M/+LmmHPrnGloOMA0LUUbJ5WT+Ia5h7AmIAbPjMkXkeoHzIcZzSJpeoYMpwcNddPhr+yNAq7HlOSQBjFL8R7Betv8Wt4EpidThA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797863617; c=relaxed/relaxed;
	bh=80lOxT/DuaoL3fnWKu51UpFxNFvSJoYvxenx158j7Q8=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=OKjkLOV46Lg0A2hZKV+9+3QCyK/UQhNRg70BKEbn0E6mIwv4hSCiEaoqLPvZXUL8QO5uP3YQYLPX33I/KqbabZYQunXBnl0P+YhZW94StfJEclu6t4lGSrbUGV2AKruvjx7TN0KWnxBglqaLzXkU2SvEShlF/t4xM3fUEE+PgKdAVLK9Txa8YvKkPvfnxCWoAUmHeRqyvrqVb/Fg5iv6q7ApnWgEpjizRH3RD8r80BCJTgJT8zCmnM8ymdoJOSr/5Y68O6gl07/tG2GvjpuS4mKl74Y4DdT1Dc67xvcxFx39PQZONmeX6Ia9w87PD//S3e20b5m3tc9obqzGgOQzZw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TdAc0HvD; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TdAc0HvD;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtLNJ36Mxz3c7S
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 01:33:36 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUJqZ174214;
	Mon, 21 Dec 2026 14:33:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=80lOxT/DuaoL3fnWK
	u51UpFxNFvSJoYvxenx158j7Q8=; b=TdAc0HvDQ5jRDfEhakiP24y3p9/YUY5z6
	bdJO13mA0zPOcMRu9yArgvFjc/ErT3zHbT2fV2fgCvczbHXiJ4yq3mzj4QAqWxcJ
	BIrsTWm8/3wxbT86Pfug6TArXK4Z8FVgAVFnjpqw8yyXzLyMSBDxU5TU8rbAG9Vp
	IKSaRkhr+L+tFU8s7vx7iiyR5ofsdJ9aONjeJsxKLpYyrtEpwaZf7NFz0PGM9JJA
	TiZElcvPgtESnzCgU7S7VOZxA3yv9uRSXTtw8ZdhNATW9ukwZaxBzTj/BUpwx20/
	EoeF168qHWsGleCPxERAaBoXtmIaJ11OZhrc+B5n4FV8sScGKm6YQ==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfpamw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:33:21 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBYHET264879;
	Mon, 21 Dec 2026 14:33:20 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp5rgw3vx-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:33:20 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLEXJZf26804976
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 14:33:19 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 315E75805E;
	Mon, 21 Dec 2026 14:33:19 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AD62258052;
	Mon, 21 Dec 2026 14:33:10 +0000 (GMT)
Received: from Narayanas-MacBook-Pro.ibm.com (unknown [9.39.20.4])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 14:33:10 +0000 (GMT)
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
Subject: [PATCH 10/15] vfio: selftests: Support sPAPR DMA memory registration
Date: Mon, 21 Dec 2026 20:01:04 +0530
Message-ID: <20261221143109.90438-11-nnmlinux@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: -TOQvjBfSjiXyLAvklY3FgzFud07KpBC
X-Proofpoint-GUID: mn04G8Uk9yXb8AxKTrUC1LlkTwW3nYig
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b2938b2 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=IlgKQ0ne6QIFjxEIP1cA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX1vAxrHA9Bwte
 tEexinjj0dBKyUAX5sUapwysP389APcNBQGX4mT8bY0mg2rhliJvQ32kMBF8kVpWf03M+n0hp+F
 uQJcd05O+ghLmB9K1jWU+IUJmGaouio=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX1PJGIFcFoW5Q
 6njolfZPPp9AG0EWQH+Sx6D1jDboVq1oon/nw6XArXqplLCrJ+yg7XOdLfE0Nl0mfA0tW2MhWAe
 OJ4sNiFtnoZV+6EN3OVReEKAAo3jH41ghx5zSZcvGeWXfVKYxcXrTgiMwO8vEU+gB/rai3ts9Td
 PZC3OjQG5o9WvssJ54OPiggAd0VkkDSuonqqrOEVUOPFqZD2wxVxGOw0472jAag7Nd8lTvi+e4y
 v52HVRDWybr+TBjfrgwqjkoiIrZbnRX47xOo199+li3OGyz2IZJt0vlRqjNuM6yCR6DMhQH2IYY
 Sr7g4OJu3ZrxMj55stYAYwSofnbOS7ZA7nnc1oWG4yAPZ16pshW3urfGUWQWldrF2fnJZiV8Vii
 daGFIcPUcenEeyr0BFpbQxyBplpdWhhWRW4ZCyRO9jofuWYw5M5y1f1wjgxA/bZNEgTM1j2sp1H
 Xq10jqAaxsWr865svxg==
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

Register memory before DMA mapping and unregister it after unmapping,
as required by the sPAPR TCE v2 IOMMU.

Track mapping and registration state separately so failed cleanup
can be retried. Preserve mapping errors, account for unmapped bytes
before an error, and exclude unmapped regions from address translation.

Reject duplicate mapping of tracked regions and untracked sPAPR
unmaps that overlap tracked mappings. Normalize positive VFIO ioctl
error returns to -EINVAL.

Enable sPAPR TCE v2 as the preferred default where supported.

Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
---
 Documentation/driver-api/vfio-selftests.rst   |   4 +-
 .../vfio/lib/include/libvfio/iommu.h          |  36 +++++
 .../vfio/lib/include/libvfio/iommu_spapr.h    |  43 ++++++
 tools/testing/selftests/vfio/lib/iommu.c      |  81 ++++++++++--
 .../testing/selftests/vfio/lib/iommu_spapr.c  | 124 ++++++++++++++++++
 5 files changed, 275 insertions(+), 13 deletions(-)

diff --git a/Documentation/driver-api/vfio-selftests.rst b/Documentation/driver-api/vfio-selftests.rst
index a834cc7e7110..d3d025debf8f 100644
--- a/Documentation/driver-api/vfio-selftests.rst
+++ b/Documentation/driver-api/vfio-selftests.rst
@@ -82,8 +82,8 @@ variant per mode. Variants whose mode is not supported by the running kernel
 are reported as skipped.
 
 Tests that use a single IOMMU mode pick one with ``iommu_default_mode()``. By
-default this is the first supported mode out of ``iommufd``,
-``vfio_type1v2_iommu`` and ``vfio_type1_iommu``. A specific mode
+default this is the first supported mode out of ``vfio_spapr_tce_v2_iommu``,
+``iommufd``, ``vfio_type1v2_iommu`` and ``vfio_type1_iommu``. A specific mode
 can be requested with the ``VFIO_SELFTESTS_IOMMU_MODE`` environment variable:
 
 .. code-block:: sh
diff --git a/tools/testing/selftests/vfio/lib/include/libvfio/iommu.h b/tools/testing/selftests/vfio/lib/include/libvfio/iommu.h
index bab63fe85397..3ac8528f25e3 100644
--- a/tools/testing/selftests/vfio/lib/include/libvfio/iommu.h
+++ b/tools/testing/selftests/vfio/lib/include/libvfio/iommu.h
@@ -22,6 +22,20 @@ struct dma_region {
 	void *vaddr;
 	iova_t iova;
 	u64 size;
+
+	/*
+	 * Set while the region is DMA mapped into the IOMMU.
+	 */
+	bool mapped;
+
+	/*
+	 * Set while the memory of this region is registered with the IOMMU,
+	 * which the sPAPR TCE v2 IOMMU requires before the memory can be
+	 * mapped. Managed by __iommu_map() and __iommu_unmap(). A region that
+	 * is no longer mapped but is still registered, because unregistering
+	 * failed, can be passed to __iommu_unmap() again to retry.
+	 */
+	bool registered;
 };
 
 struct iommu {
@@ -58,6 +72,28 @@ const char *iommu_default_mode(void);
 struct iommu *iommu_init(const char *iommu_mode);
 void iommu_cleanup(struct iommu *iommu);
 
+/*
+ * Map and unmap with the VFIO_IOMMU_MAP_DMA/UNMAP_DMA ioctls of the legacy
+ * container. Returns 0 or -errno. These do not track @region. Shared by the
+ * Type1 and sPAPR TCE v2 backends, which use the same ioctl layout.
+ */
+int vfio_iommu_map(struct iommu *iommu, struct dma_region *region);
+int vfio_iommu_unmap(struct iommu *iommu, struct dma_region *region,
+		     u64 *unmapped);
+
+/*
+ * Return true if @region is on the list of regions that @iommu tracks. A region
+ * is tracked from a successful map until it is unmapped and, for the sPAPR TCE
+ * v2 IOMMU, unregistered. Only the address of @region is looked at.
+ */
+bool iommu_region_tracked(const struct iommu *iommu,
+			  const struct dma_region *region);
+
+/*
+ * Map @region. Returns -EEXIST, and leaves @region and the tracking state as
+ * they are, if @region is already tracked. @iommu keeps a pointer to @region
+ * while it is tracked, so @region must stay valid until it is unmapped.
+ */
 int __iommu_map(struct iommu *iommu, struct dma_region *region);
 
 static inline void iommu_map(struct iommu *iommu, struct dma_region *region)
diff --git a/tools/testing/selftests/vfio/lib/include/libvfio/iommu_spapr.h b/tools/testing/selftests/vfio/lib/include/libvfio/iommu_spapr.h
index ab704d44f779..5866c211d079 100644
--- a/tools/testing/selftests/vfio/lib/include/libvfio/iommu_spapr.h
+++ b/tools/testing/selftests/vfio/lib/include/libvfio/iommu_spapr.h
@@ -146,6 +146,33 @@ u32 iommu_spapr_ddw_max_page_shift(const struct iommu *iommu);
 struct iommu_iova_range *iommu_spapr_iova_ranges(struct iommu *iommu,
 						 u32 *nranges);
 
+/*
+ * Map @region into the active window. The memory of @region is registered
+ * first, as required by the sPAPR TCE v2 IOMMU, and left unregistered again
+ * if mapping fails. Returns 0 or -errno; the errno of the failing step is
+ * returned.
+ */
+int iommu_spapr_map(struct iommu *iommu, struct dma_region *region);
+
+/*
+ * Unmap @region and unregister its memory. Once the unmap succeeded the region
+ * is not tracked as mapped any more, even if unregistering fails; the error of
+ * unregistering is returned and region->registered stays set so that calling
+ * this function again retries it.
+ *
+ * A region that is not tracked is an independent request, which is passed to
+ * the kernel as is and does not touch memory registration. It must not overlap
+ * a tracked mapping, which is refused with -EBUSY.
+ */
+int iommu_spapr_unmap(struct iommu *iommu, struct dma_region *region,
+		      u64 *unmapped);
+
+/*
+ * Unmap and unregister every tracked region. Stops at the first error, which
+ * is returned together with the number of bytes unmapped so far.
+ */
+int iommu_spapr_unmap_all(struct iommu *iommu, u64 *unmapped);
+
 #else /* !__powerpc64__ */
 
 static inline int
@@ -207,6 +234,22 @@ iommu_spapr_iova_ranges(struct iommu *iommu, u32 *nranges)
 	return NULL;
 }
 
+static inline int iommu_spapr_map(struct iommu *iommu, struct dma_region *region)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline int iommu_spapr_unmap(struct iommu *iommu,
+				    struct dma_region *region, u64 *unmapped)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline int iommu_spapr_unmap_all(struct iommu *iommu, u64 *unmapped)
+{
+	return -EOPNOTSUPP;
+}
+
 #endif /* __powerpc64__ */
 
 #endif /* SELFTESTS_VFIO_LIB_INCLUDE_LIBVFIO_IOMMU_SPAPR_H */
diff --git a/tools/testing/selftests/vfio/lib/iommu.c b/tools/testing/selftests/vfio/lib/iommu.c
index 5665be7db1e6..1f6183fcb693 100644
--- a/tools/testing/selftests/vfio/lib/iommu.c
+++ b/tools/testing/selftests/vfio/lib/iommu.c
@@ -24,9 +24,11 @@
 
 /*
  * Backends considered by iommu_default_mode(), in order of preference. The
- * first one the running kernel supports wins.
+ * first one the running kernel supports wins. The sPAPR TCE driver only exists
+ * in PowerPC kernels, so it is only ever selected there.
  */
 static const char * const default_iommu_modes[] = {
+	MODE_VFIO_SPAPR_TCE_V2_IOMMU,
 	MODE_IOMMUFD,
 	MODE_VFIO_TYPE1V2_IOMMU,
 	MODE_VFIO_TYPE1_IOMMU,
@@ -86,6 +88,9 @@ int __iommu_hva2iova(struct iommu *iommu, void *vaddr, iova_t *iova)
 	struct dma_region *region;
 
 	list_for_each_entry(region, &iommu->dma_regions, link) {
+		if (!region->mapped)
+			continue;
+
 		if (vaddr < region->vaddr)
 			continue;
 
@@ -112,7 +117,22 @@ iova_t iommu_hva2iova(struct iommu *iommu, void *vaddr)
 	return iova;
 }
 
-static int vfio_iommu_map(struct iommu *iommu, struct dma_region *region)
+/*
+ * Convert the result of VFIO_IOMMU_MAP_DMA/UNMAP_DMA to 0 or -errno.
+ *
+ * The sPAPR TCE driver returns the result of its parameter checks as is, and
+ * those are boolean expressions: a rejected IOVA or vaddr makes the ioctl
+ * return 1 and leaves errno alone. Do not report that as success.
+ */
+static int vfio_iommu_ioctl_ret(int ret)
+{
+	if (ret < 0)
+		return -errno;
+
+	return ret ? -EINVAL : 0;
+}
+
+int vfio_iommu_map(struct iommu *iommu, struct dma_region *region)
 {
 	struct vfio_iommu_type1_dma_map args = {
 		.argsz = sizeof(args),
@@ -122,10 +142,7 @@ static int vfio_iommu_map(struct iommu *iommu, struct dma_region *region)
 		.size = region->size,
 	};
 
-	if (ioctl(iommu->container_fd, VFIO_IOMMU_MAP_DMA, &args))
-		return -errno;
-
-	return 0;
+	return vfio_iommu_ioctl_ret(ioctl(iommu->container_fd, VFIO_IOMMU_MAP_DMA, &args));
 }
 
 static int iommufd_map(struct iommu *iommu, struct dma_region *region)
@@ -147,10 +164,40 @@ static int iommufd_map(struct iommu *iommu, struct dma_region *region)
 	return 0;
 }
 
+bool iommu_region_tracked(const struct iommu *iommu,
+			  const struct dma_region *region)
+{
+	const struct dma_region *curr;
+
+	/* Only compares addresses: @region need not be initialized. */
+	list_for_each_entry(curr, &iommu->dma_regions, link) {
+		if (curr == region)
+			return true;
+	}
+
+	return false;
+}
+
 int __iommu_map(struct iommu *iommu, struct dma_region *region)
 {
 	int ret;
 
+	/*
+	 * A tracked region is mapped, or the sPAPR TCE v2 IOMMU still holds its
+	 * registration after a failed cleanup. Initializing it again below
+	 * would corrupt the list and lose that state.
+	 */
+	if (iommu_region_tracked(iommu, region))
+		return -EEXIST;
+
+	/* The sPAPR backend has its own region state, see iommu_spapr_map(). */
+	if (iommu_is_spapr(iommu))
+		return iommu_spapr_map(iommu, region);
+
+	/* A region that fails to map must still be safe to pass to unmap. */
+	INIT_LIST_HEAD(&region->link);
+	region->mapped = false;
+
 	if (iommu->iommufd)
 		ret = iommufd_map(iommu, region);
 	else
@@ -159,6 +206,7 @@ int __iommu_map(struct iommu *iommu, struct dma_region *region)
 	if (ret)
 		return ret;
 
+	region->mapped = true;
 	list_add(&region->link, &iommu->dma_regions);
 
 	return 0;
@@ -172,9 +220,11 @@ static int __vfio_iommu_unmap(int fd, u64 iova, u64 size, u32 flags, u64 *unmapp
 		.size = size,
 		.flags = flags,
 	};
+	int ret;
 
-	if (ioctl(fd, VFIO_IOMMU_UNMAP_DMA, &args))
-		return -errno;
+	ret = vfio_iommu_ioctl_ret(ioctl(fd, VFIO_IOMMU_UNMAP_DMA, &args));
+	if (ret)
+		return ret;
 
 	if (unmapped)
 		*unmapped = args.size;
@@ -182,8 +232,8 @@ static int __vfio_iommu_unmap(int fd, u64 iova, u64 size, u32 flags, u64 *unmapp
 	return 0;
 }
 
-static int vfio_iommu_unmap(struct iommu *iommu, struct dma_region *region,
-			    u64 *unmapped)
+int vfio_iommu_unmap(struct iommu *iommu, struct dma_region *region,
+		     u64 *unmapped)
 {
 	return __vfio_iommu_unmap(iommu->container_fd, region->iova,
 				  region->size, 0, unmapped);
@@ -218,6 +268,9 @@ int __iommu_unmap(struct iommu *iommu, struct dma_region *region, u64 *unmapped)
 {
 	int ret;
 
+	if (iommu_is_spapr(iommu))
+		return iommu_spapr_unmap(iommu, region, unmapped);
+
 	if (iommu->iommufd)
 		ret = iommufd_unmap(iommu, region, unmapped);
 	else
@@ -226,6 +279,7 @@ int __iommu_unmap(struct iommu *iommu, struct dma_region *region, u64 *unmapped)
 	if (ret)
 		return ret;
 
+	region->mapped = false;
 	list_del_init(&region->link);
 
 	return 0;
@@ -236,6 +290,9 @@ int __iommu_unmap_all(struct iommu *iommu, u64 *unmapped)
 	int ret;
 	struct dma_region *curr, *next;
 
+	if (iommu_is_spapr(iommu))
+		return iommu_spapr_unmap_all(iommu, unmapped);
+
 	if (iommu->iommufd)
 		ret = __iommufd_unmap(iommu->iommufd, 0, UINT64_MAX,
 				      iommu->ioas_id, unmapped);
@@ -246,8 +303,10 @@ int __iommu_unmap_all(struct iommu *iommu, u64 *unmapped)
 	if (ret)
 		return ret;
 
-	list_for_each_entry_safe(curr, next, &iommu->dma_regions, link)
+	list_for_each_entry_safe(curr, next, &iommu->dma_regions, link) {
+		curr->mapped = false;
 		list_del_init(&curr->link);
+	}
 
 	return 0;
 }
diff --git a/tools/testing/selftests/vfio/lib/iommu_spapr.c b/tools/testing/selftests/vfio/lib/iommu_spapr.c
index 63a105b6c614..ea89bbcf3ada 100644
--- a/tools/testing/selftests/vfio/lib/iommu_spapr.c
+++ b/tools/testing/selftests/vfio/lib/iommu_spapr.c
@@ -268,3 +268,127 @@ struct iommu_iova_range *iommu_spapr_iova_ranges(struct iommu *iommu,
 	*nranges = 1;
 	return ranges;
 }
+
+/*
+ * Return true if [@iova, @last] overlaps a region that is mapped. The ranges of
+ * tracked regions do not wrap around, which iommu_spapr_map() checked.
+ */
+static bool spapr_range_overlaps_mapping(const struct iommu *iommu, u64 iova,
+					 u64 last)
+{
+	const struct dma_region *curr;
+
+	list_for_each_entry(curr, &iommu->dma_regions, link) {
+		if (!curr->mapped)
+			continue;
+
+		if (iova <= curr->iova + curr->size - 1 && curr->iova <= last)
+			return true;
+	}
+
+	return false;
+}
+
+int iommu_spapr_map(struct iommu *iommu, struct dma_region *region)
+{
+	int ret;
+
+	/* __iommu_map() has rejected a tracked region, so this one is new. */
+	INIT_LIST_HEAD(&region->link);
+	region->mapped = false;
+	region->registered = false;
+
+	ret = vfio_iommu_spapr_register_memory(iommu, region->vaddr, region->size);
+	if (ret)
+		return ret;
+
+	region->registered = true;
+
+	/* vfio_iommu_map() returns the errno of the ioctl, which is kept in ret. */
+	ret = vfio_iommu_map(iommu, region);
+	if (!ret) {
+		region->mapped = true;
+		list_add(&region->link, &iommu->dma_regions);
+		return 0;
+	}
+
+	if (!vfio_iommu_spapr_unregister_memory(iommu, region->vaddr, region->size))
+		region->registered = false;
+	else
+		list_add(&region->link, &iommu->dma_regions);
+
+	return ret;
+}
+
+int iommu_spapr_unmap(struct iommu *iommu, struct dma_region *region,
+		      u64 *unmapped)
+{
+	u64 last;
+	int ret;
+
+	if (unmapped)
+		*unmapped = 0;
+
+	if (!region->size)
+		return -EINVAL;
+
+	if (check_add_overflow(region->iova, region->size - 1, &last))
+		return -EOVERFLOW;
+
+	/*
+	 * A region that is not tracked is an independent unmap request, e.g.
+	 * for a range that was never mapped. Let the kernel judge it like the
+	 * other backends do, and do not touch memory registration, which this
+	 * request has not made. Unmapping part of a tracked mapping this way
+	 * would leave the region marked as mapped, so it is refused: unmap
+	 * the region that was mapped instead.
+	 */
+	if (!iommu_region_tracked(iommu, region)) {
+		if (spapr_range_overlaps_mapping(iommu, region->iova, last))
+			return -EBUSY;
+
+		return vfio_iommu_unmap(iommu, region, unmapped);
+	}
+
+	/* If the region is currently mapped, unmap it first. */
+	if (region->mapped) {
+		ret = vfio_iommu_unmap(iommu, region, unmapped);
+		if (ret)
+			return ret;
+
+		region->mapped = false;
+	}
+
+	if (!region->registered) {
+		list_del_init(&region->link);
+		return 0;
+	}
+
+	ret = vfio_iommu_spapr_unregister_memory(iommu, region->vaddr, region->size);
+	if (ret)
+		return ret;
+
+	region->registered = false;
+	list_del_init(&region->link);
+	return 0;
+}
+
+int iommu_spapr_unmap_all(struct iommu *iommu, u64 *unmapped)
+{
+	struct dma_region *curr, *next;
+	u64 total = 0, region_unmapped = 0;
+	int ret = 0;
+
+	list_for_each_entry_safe(curr, next, &iommu->dma_regions, link) {
+		region_unmapped = 0;
+		ret = iommu_spapr_unmap(iommu, curr, &region_unmapped);
+		total += region_unmapped;
+		if (ret)
+			break;
+	}
+
+	if (unmapped)
+		*unmapped = total;
+
+	return ret;
+}
-- 
2.54.0


