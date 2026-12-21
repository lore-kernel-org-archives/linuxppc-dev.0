Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D379D606A681
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 14:33:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UJpm6D8A
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtLNQ47GYz3c8H;
	Tue, 22 Dec 2026 01:33:42 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797863622;
	cv=none; b=dF0NT6jvaTzc+yM5W8Hh32Z0iACCInqwDqLMjUpE3jUKnmcbc5woC7ejf6kmrHeGzA1wUAEHaKbfM6d0U/svjLR11GemL+ZZx6uCMXs25g/deXAMTkt9cA/PmvxtmUHdg5l0XNn+4N85UAZFyoTfLhniZ2/Ksdhx6+LTRrMp6MHUrTsSSvfKwFY3OShY9NmpB9ZAEzATzMallmpKWxGmD6sTKT0T95W9X3xYFWF6JLQFB02bqExEj/Ip1Q6eHzX6unRVW8IjdiJVh9LZm83rY23SrIbpH6Zjtbo4GTnBsilIV7rQu0s+dAu5INNgNZuip8HnXqBGECWLSjuXIphgNA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797863622; c=relaxed/relaxed;
	bh=B7IwOu+oy+qO7LQIuWiv7NP4+c1WlBgZ/8XDpCT4ENM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=a9qttMSF/KSXMdV84VOdzTLzn48Yi2aYLRj6t95IQeqouQB0/6hCyIOEAQnMBVCTJDIKaDmLbJbDQJOcjKXrl7qqoUcop1SstBbcZ3/TIl+gH1zJwYAyiRR7QQJ5cvwDy7YtGEQLIPlnRa5u0ylXkvz5ScHrxHZOQW1zA8zq+yFzDeUJIeZXSRE1JIThpj2VZEiq38qWAhxhGSS7SsqnRvHJ65zrvXAkrD9Nkrg5tjj4iymvMxVGWvPSzRkpKd5lQxYlgrZ13cIP0WfDkzqsZvRFGDEZ+4po/FNhhi3aRHQN3+D5GBMKn0hjLu77EvvQWqLslAL8PhoShm9ZYXMpyA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UJpm6D8A; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UJpm6D8A;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtLNP6h4hz3c7S
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 01:33:41 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUKTZ1561457;
	Mon, 21 Dec 2026 14:33:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=B7IwOu+oy+qO7LQIu
	Wiv7NP4+c1WlBgZ/8XDpCT4ENM=; b=UJpm6D8Ax61EeXNp+si+ALgMXHTTSE3xQ
	R3NbIQVIbhQLLlmCKryc42vc/KG41V3kBQcTsLsmJO3sWAsCKNINYAo1+vuh96VG
	+hFOIf/G3TayUWsfQz0JjMWdAXFxXWq9TpSm5p/OFXL4HeWMAEM62Uww1tGvA1Av
	CnMz7HSC4Tkl0xT3ByH7i82KtFdRZcH1Igq0F9wP+tzoChCNVHUnHQDxkraiR/us
	/J6FoV6Un8jcFHF1u7nMixBn3AQgon6sRlYzsk0mHuNYv+pAUTUJ3gT5xchSF3XX
	Omp/7Cwt8GnDAuAm4Du4fA0gXf3wTswL5jpZAhHY709KbQU1oGuPg==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp51581-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:33:31 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBYDxD3214306;
	Mon, 21 Dec 2026 14:33:30 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp48pwa19-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:33:30 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLEWXUq20120240
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 14:32:34 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5184E58052;
	Mon, 21 Dec 2026 14:33:28 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D00335805E;
	Mon, 21 Dec 2026 14:33:19 +0000 (GMT)
Received: from Narayanas-MacBook-Pro.ibm.com (unknown [9.39.20.4])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 14:33:19 +0000 (GMT)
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
Subject: [PATCH 11/15] vfio: selftests: Validate sPAPR DMA mapping ranges
Date: Mon, 21 Dec 2026 20:01:05 +0530
Message-ID: <20261221143109.90438-12-nnmlinux@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX/WxKK3w2/T5S
 2sF8BtgvMmJFC2bBUTMbprrGbDAXi/zzEnyP5tYoKs4+2gmY03MUfcS72Uuv8ajiB0FS5M7ZLCa
 dDTb0g6YYNo7lkiuPoqWgEzmGuf2C74=
X-Proofpoint-GUID: L6nZK10LoR2RJejFPPIh3SUrt5CNvQH_
X-Proofpoint-ORIG-GUID: pT3hJeDRe8frRTKSYtegLEpkR3yCvSa1
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b2938bb cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=DJ_IEryd1dyMAdeESsYA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX/NfbPLdYHQl1
 RhSPy0ZfNTla6uGrLXpTJQn7riLRD+EOhFiVtz5DX/16LOxZ0MhHZ/VOWGO8WAg5AsGN7Jp+mVi
 W4YiXwKK84xWND9lNII0YidhgtW5KzaqapeV6DMZZpDlEC2vIR22EyuCKWIS2hRVcJ93eJHXtFD
 hhf3ksY3qGGl01GIQo2ra7eK6EBh2I56ZD1ZzbO+xAK5ejk1cec6s7EqmbBSq/t6WQvXng8g0/5
 1d691b/IIIzZZmBAIYYKMlWBZ6KHb7S+4DRJgeF5cxPpW/PNJyyyryH0ZhY1/iarNwWvWbJazsH
 IVD7a4ZHX0qXQL28XC07ejruO8sgDMn8pwC6CZ5gpKBPxM8GJehsF98JU9fSn87dmDLeeXO0Ela
 WsPLQ/9cBMIfSb/oLtoWorr/G/Fv3X/4rdds5nha3ZxeeK5w+LvARtVKWYix11pch74RNJbUW+1
 f4nmA06NVdkC7XZOZEg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210035
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Validate DMA ranges against the active sPAPR window before registering
memory.

Reject empty ranges with -EINVAL, wrapping ranges with -EOVERFLOW
and out-of-window ranges with -ENXIO.

This preserves the generic overflow test expectation without
architecture-specific error handling.

Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
---
 .../vfio/lib/include/libvfio/iommu_spapr.h    |  6 +++--
 .../testing/selftests/vfio/lib/iommu_spapr.c  | 23 +++++++++++++++++++
 .../selftests/vfio/vfio_dma_mapping_test.c    |  5 ++++
 3 files changed, 32 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/vfio/lib/include/libvfio/iommu_spapr.h b/tools/testing/selftests/vfio/lib/include/libvfio/iommu_spapr.h
index 5866c211d079..3170c392cdc8 100644
--- a/tools/testing/selftests/vfio/lib/include/libvfio/iommu_spapr.h
+++ b/tools/testing/selftests/vfio/lib/include/libvfio/iommu_spapr.h
@@ -149,8 +149,10 @@ struct iommu_iova_range *iommu_spapr_iova_ranges(struct iommu *iommu,
 /*
  * Map @region into the active window. The memory of @region is registered
  * first, as required by the sPAPR TCE v2 IOMMU, and left unregistered again
- * if mapping fails. Returns 0 or -errno; the errno of the failing step is
- * returned.
+ * if mapping fails. A region that does not lie inside the active window is
+ * rejected before anything is registered: -EOVERFLOW if the range wraps around
+ * the address space, -ENXIO if it is outside the window and -EINVAL if it is
+ * empty. Returns 0 or -errno; the errno of the failing step is returned.
  */
 int iommu_spapr_map(struct iommu *iommu, struct dma_region *region);
 
diff --git a/tools/testing/selftests/vfio/lib/iommu_spapr.c b/tools/testing/selftests/vfio/lib/iommu_spapr.c
index ea89bbcf3ada..668ba2ca6f71 100644
--- a/tools/testing/selftests/vfio/lib/iommu_spapr.c
+++ b/tools/testing/selftests/vfio/lib/iommu_spapr.c
@@ -289,10 +289,33 @@ static bool spapr_range_overlaps_mapping(const struct iommu *iommu, u64 iova,
 	return false;
 }
 
+/* Check @region against the active window, see iommu_spapr_map(). */
+static int spapr_region_check(const struct iommu *iommu,
+			      const struct dma_region *region)
+{
+	u64 last;
+
+	if (!region->size)
+		return -EINVAL;
+
+	if (check_add_overflow(region->iova, region->size - 1, &last))
+		return -EOVERFLOW;
+
+	if (!iommu_spapr_iova_inside_window(iommu->spapr.active, region->iova,
+					    region->size))
+		return -ENXIO;
+
+	return 0;
+}
+
 int iommu_spapr_map(struct iommu *iommu, struct dma_region *region)
 {
 	int ret;
 
+	ret = spapr_region_check(iommu, region);
+	if (ret)
+		return ret;
+
 	/* __iommu_map() has rejected a tracked region, so this one is new. */
 	INIT_LIST_HEAD(&region->link);
 	region->mapped = false;
diff --git a/tools/testing/selftests/vfio/vfio_dma_mapping_test.c b/tools/testing/selftests/vfio/vfio_dma_mapping_test.c
index 7d0de8c79de1..23887123bf6c 100644
--- a/tools/testing/selftests/vfio/vfio_dma_mapping_test.c
+++ b/tools/testing/selftests/vfio/vfio_dma_mapping_test.c
@@ -290,6 +290,11 @@ TEST_F(vfio_dma_map_limit_test, overflow)
 	struct dma_region *region = &self->region;
 	int rc;
 
+	/*
+	 * A range that wraps around the IOVA space is rejected with -EOVERFLOW
+	 * by every IOMMU mode. The sPAPR TCE v2 kernel driver cannot tell it
+	 * apart from an unmapped range, so the library validates it first.
+	 */
 	region->iova = ~(iova_t)0 & ~(region->size - 1);
 	region->size = self->mmap_size;
 
-- 
2.54.0


