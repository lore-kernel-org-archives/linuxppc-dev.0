Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D8A606A336
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 14:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qykSpyUa
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtLMY5Bdkz3c40;
	Tue, 22 Dec 2026 01:32:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797863577;
	cv=none; b=dDvEQjoYAX0SDzEymbkafpeGtKqvj4hHvcpxKiIR+iU8BZrXFGqrxhcmAfX9DE0/u85o3qFM/WhjYvycKf6yx68YXtZqKEwzkhjld0Mh6mFbU11nXn1h3wBR75pZaaXIwBuH4B+Y2xv+OQn0x0evSfde/UQZrf4OmNC4fjlJ9NwfFQiUsTXqPKWpxGPfcaLf6jDiHey5AX6OYYmXe9sjtX3hIBxTxJKWBimw+Kcz+uMyXMX5GWVmqioSMkK59dXcl4IJU0fkaNoHkwiW/l2VT9WSnF3N7pkYan/lbxFLr4p86qY3wxzOHS6/T/lFN8pgwN3gAR3xn5/pyrSymnxBtg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797863577; c=relaxed/relaxed;
	bh=lDp+IjtpTJaOVMqYkEiPDTSkXq5c4ANuZRIpAIStQMM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=alh4A41Hijt7GmvjZSqSqNeyjRd1o0uIc36iHgQcdjGf6LKOwMDhLJOxaZ0ooqWgRjnelmZakAyLuuWAmJcxpwdImbKJC8XscQ0dumi862Uq6l52thTEORhWqczE4/EQmHdXfEJSNixNgymI9T3Ba/ijd06zCyJknYdvCfB/e/tSCM2AnhfW3uEefDkWk/zCcoMDDh2kLvE9VOL6uhox+5T6Gayl/yu+zRgOfEE6bjsdkqJfppWr3BCGGL/ag/qZ6JXoyaftuM2BHNZ4wV/hihK9g9y28YqIOTy6/pTArZLoG17OXOizQ+8PQ9Z0BqPOywgMT13NFBo0mPhbZ+5UvA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qykSpyUa; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qykSpyUa;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtLMX6WC7z3c2Z
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 01:32:56 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUKf6174234;
	Mon, 21 Dec 2026 14:32:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=lDp+IjtpTJaOVMqYk
	EiPDTSkXq5c4ANuZRIpAIStQMM=; b=qykSpyUaIEL7OigmRLG3Mcfkl6T5SfUfK
	g0QpaZPZglZaJIf/ISPvPWjsjcvD2jM+KamQLjAyVLTvzC4ok68Q+Mza7lRuenLO
	cqVd8Y+ZgZdRf3V9cbvDhCh7W1HCQ7a1ux+N4mafh6ddSXwaoNIk0JRVwY5xyIq6
	pY4rQdaM7yWxsyj+V5f/yZKQy355Ukpcy7wZCkj4rxPFIC72rYQRRETwI+THX9K5
	BtOuHIu1XaN3EfdcIH+PU1vpySDTwO+QMaA6s+JSVeDG+MFQC7wRw36vMN8B38+S
	Kx8UwRDcmc96UE02oypszmMH32Hqf3JVf5cizI2h9cbYwmL3jNh9Q==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfpahe-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:32:44 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBYKuQ2224412;
	Mon, 21 Dec 2026 14:32:43 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6ffvywt-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:32:43 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLEWg2p21234386
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 14:32:42 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 86DC05805E;
	Mon, 21 Dec 2026 14:32:42 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0159458066;
	Mon, 21 Dec 2026 14:32:34 +0000 (GMT)
Received: from Narayanas-MacBook-Pro.ibm.com (unknown [9.39.20.4])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 14:32:33 +0000 (GMT)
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
Subject: [PATCH 06/15] vfio: selftests: Add sPAPR DMA window helpers
Date: Mon, 21 Dec 2026 20:01:00 +0530
Message-ID: <20261221143109.90438-7-nnmlinux@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: wpl9toTEAc8DIC5sVZ45YvulFIU0aZzN
X-Proofpoint-GUID: 5CQSN-NyThdXNe8nzBhsOQ0U4aC1g9qD
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b29388c cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=MYe-h8hYD2FMed7q9wkA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX/8TjOUEzZwVF
 Py1qLnvw5t8BGzsLi7mSRlFV39KTKx1gVt9pYqkOiIDTqcwxPts6/HrPIGZKvJ/oI10FvEdLGX5
 oo9QivkiazPRWLbfo2mYoj909NBiCJQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX19IfhDtOZBNe
 PDjetwgOqoBRvVNlk90Sob8fLV7zgw8tbLFXPEcu61F/YOs6kyjl2RypdEG7PiJDyHG0LreY24r
 n7lOGeO8DX8UaOf1NoXR1k8DgUBw54/kw7jkyA3CJWSMx5weAhKW/ohf7d+ulX44Qdyu+msqbPb
 23j0IZMjh862BXLXXFFtEceybGyMRELHa2EcoNGUMY5W88K0OZA6h42qUJfyj7HAHu+kvV+3GGl
 jPhCOD0Euc89E7kUEHCCdrv6dNSwEdcIU68Fwoznyoh6/JUT6VomR5F0hVkG9bC+lDVT/T6uluz
 WRLbnI43Q/2hoFJudNBI3NDkiWOLv11XJ4vv+/4stQrDIP4ajmnV2H84inoQXlS2AmTtfi5/Z8x
 kTRmk0jcGj4JHZVxSXzvicgB4hbq+7x4PcXH+3Z3hsYmuOdYJjG4/nYN5nbXUKQzvWsyZaiId+r
 XfNadrdW6hqSGOLbwfA==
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

Add wrappers for VFIO_IOMMU_SPAPR_TCE_CREATE/REMOVE and for
registering memory, and helpers to create and remove a dynamic window
that make it the active one.

The selftest only owns, and can only remove, the window it created. A
failed create or remove leaves the active window unchanged, and the
platform default window is never removed. Report that DDW is
unavailable if the platform has no window left besides the default.

Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
---
 .../vfio/lib/include/libvfio/iommu_spapr.h    | 103 +++++++++++
 .../testing/selftests/vfio/lib/iommu_spapr.c  | 160 ++++++++++++++++++
 2 files changed, 263 insertions(+)

diff --git a/tools/testing/selftests/vfio/lib/include/libvfio/iommu_spapr.h b/tools/testing/selftests/vfio/lib/include/libvfio/iommu_spapr.h
index 24c269bcb3fd..ab704d44f779 100644
--- a/tools/testing/selftests/vfio/lib/include/libvfio/iommu_spapr.h
+++ b/tools/testing/selftests/vfio/lib/include/libvfio/iommu_spapr.h
@@ -60,6 +60,25 @@ iommu_spapr_window_last(const struct iommu_spapr_window *window, u64 *last)
 	return !check_add_overflow(window->start, window->size - 1, last);
 }
 
+/*
+ * Return true if [@iova, @iova + @size) is a non-empty range that lies fully
+ * inside @window. Safe against arithmetic overflow.
+ */
+static inline bool
+iommu_spapr_iova_inside_window(const struct iommu_spapr_window *window,
+			       u64 iova, u64 size)
+{
+	u64 window_end, last;
+
+	if (!size || !iommu_spapr_window_last(window, &window_end))
+		return false;
+
+	if (check_add_overflow(iova, size - 1, &last))
+		return false;
+
+	return iova >= window->start && last <= window_end;
+}
+
 #ifdef __powerpc64__
 
 /*
@@ -69,12 +88,60 @@ iommu_spapr_window_last(const struct iommu_spapr_window *window, u64 *last)
 int vfio_iommu_spapr_tce_get_default(struct iommu *iommu,
 				     struct iommu_spapr_window *window);
 
+/*
+ * Create a window of @size bytes with 1 << @page_shift sized pages and @levels
+ * TCE table levels with VFIO_IOMMU_SPAPR_TCE_CREATE. On success the window is
+ * returned in @window. On failure nothing is stored in @window. Returns 0 or
+ * -errno.
+ */
+int vfio_iommu_spapr_tce_create_window(struct iommu *iommu, u32 page_shift,
+				       u64 size, u32 levels,
+				       struct iommu_spapr_window *window);
+
+/*
+ * Remove the window starting at @start_addr with VFIO_IOMMU_SPAPR_TCE_REMOVE.
+ * Returns 0 or -errno.
+ */
+int vfio_iommu_spapr_tce_remove_window(struct iommu *iommu, u64 start_addr);
+
+/*
+ * Register/unregister the memory range [vaddr, vaddr + size) with
+ * VFIO_IOMMU_SPAPR_REGISTER_MEMORY/UNREGISTER_MEMORY. Memory must be registered
+ * before it can be mapped. Returns 0 or -errno.
+ */
+int vfio_iommu_spapr_register_memory(struct iommu *iommu, void *vaddr,
+				     u64 size);
+int vfio_iommu_spapr_unregister_memory(struct iommu *iommu, void *vaddr,
+				       u64 size);
+
 /*
  * Initialize the sPAPR state of @iommu once the IOMMU type has been set on the
  * container. Does nothing for other IOMMU modes. Never creates a window.
  */
 void iommu_spapr_init(struct iommu *iommu);
 
+/*
+ * Create a dynamic window and make it the active window. The selftest owns the
+ * new window. Only one selftest-owned window may exist at a time. On failure
+ * the active window is unchanged. Returns 0 or -errno.
+ */
+int iommu_spapr_ddw_create(struct iommu *iommu, u32 page_shift, u64 size,
+			   u32 levels);
+
+/*
+ * Remove the window created by iommu_spapr_ddw_create() and make the default
+ * window active again. If the kernel fails to remove the window, the window
+ * stays owned and active so that removal can be retried. Never removes the
+ * default window. Returns 0 or -errno.
+ */
+int iommu_spapr_ddw_remove(struct iommu *iommu);
+
+/*
+ * Return the largest page shift supported by the platform for dynamic windows,
+ * or 0 if none is supported.
+ */
+u32 iommu_spapr_ddw_max_page_shift(const struct iommu *iommu);
+
 /* Return IOVA ranges of the active window. Free with free(). */
 struct iommu_iova_range *iommu_spapr_iova_ranges(struct iommu *iommu,
 						 u32 *nranges);
@@ -88,6 +155,26 @@ vfio_iommu_spapr_tce_get_default(struct iommu *iommu,
 	return -EOPNOTSUPP;
 }
 
+static inline int
+vfio_iommu_spapr_tce_create_window(struct iommu *iommu, u32 page_shift,
+				   u64 size, u32 levels,
+				   struct iommu_spapr_window *window)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline int vfio_iommu_spapr_tce_remove_window(struct iommu *iommu,
+						     u64 start_addr)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline int vfio_iommu_spapr_register_memory(struct iommu *iommu,
+						   void *vaddr, u64 size)
+{
+	return -EOPNOTSUPP;
+}
+
 static inline int vfio_iommu_spapr_unregister_memory(struct iommu *iommu,
 						     void *vaddr, u64 size)
 {
@@ -98,6 +185,22 @@ static inline void iommu_spapr_init(struct iommu *iommu)
 {
 }
 
+static inline int iommu_spapr_ddw_create(struct iommu *iommu, u32 page_shift,
+					 u64 size, u32 levels)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline int iommu_spapr_ddw_remove(struct iommu *iommu)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline u32 iommu_spapr_ddw_max_page_shift(const struct iommu *iommu)
+{
+	return 0;
+}
+
 static inline struct iommu_iova_range *
 iommu_spapr_iova_ranges(struct iommu *iommu, u32 *nranges)
 {
diff --git a/tools/testing/selftests/vfio/lib/iommu_spapr.c b/tools/testing/selftests/vfio/lib/iommu_spapr.c
index 67b5d1f58f43..63a105b6c614 100644
--- a/tools/testing/selftests/vfio/lib/iommu_spapr.c
+++ b/tools/testing/selftests/vfio/lib/iommu_spapr.c
@@ -60,6 +60,75 @@ int vfio_iommu_spapr_tce_get_default(struct iommu *iommu,
 	return 0;
 }
 
+int vfio_iommu_spapr_tce_create_window(struct iommu *iommu, u32 page_shift,
+				       u64 size, u32 levels,
+				       struct iommu_spapr_window *window)
+{
+	struct vfio_iommu_spapr_tce_create args = {
+		.argsz = sizeof(args),
+		.page_shift = page_shift,
+		.window_size = size,
+		.levels = levels,
+	};
+
+	if (ioctl(iommu->container_fd, VFIO_IOMMU_SPAPR_TCE_CREATE, &args))
+		return -errno;
+
+	*window = (struct iommu_spapr_window){
+		.start = args.start_addr,
+		.size = size,
+		.page_shift = page_shift,
+		.valid = true,
+		.owned = true,
+	};
+
+	return 0;
+}
+
+int vfio_iommu_spapr_tce_remove_window(struct iommu *iommu, u64 start_addr)
+{
+	struct vfio_iommu_spapr_tce_remove args = {
+		.argsz = sizeof(args),
+		.start_addr = start_addr,
+	};
+
+	if (ioctl(iommu->container_fd, VFIO_IOMMU_SPAPR_TCE_REMOVE, &args))
+		return -errno;
+
+	return 0;
+}
+
+static int __vfio_iommu_spapr_register(struct iommu *iommu, unsigned long cmd,
+				       void *vaddr, u64 size)
+{
+	struct vfio_iommu_spapr_register_memory args = {
+		.argsz = sizeof(args),
+		.vaddr = (u64)vaddr,
+		.size = size,
+	};
+
+	if (ioctl(iommu->container_fd, cmd, &args))
+		return -errno;
+
+	return 0;
+}
+
+int vfio_iommu_spapr_register_memory(struct iommu *iommu, void *vaddr,
+				     u64 size)
+{
+	return __vfio_iommu_spapr_register(iommu,
+					   VFIO_IOMMU_SPAPR_REGISTER_MEMORY,
+					   vaddr, size);
+}
+
+int vfio_iommu_spapr_unregister_memory(struct iommu *iommu, void *vaddr,
+				       u64 size)
+{
+	return __vfio_iommu_spapr_register(iommu,
+					   VFIO_IOMMU_SPAPR_UNREGISTER_MEMORY,
+					   vaddr, size);
+}
+
 void iommu_spapr_init(struct iommu *iommu)
 {
 	static pthread_mutex_t lock = PTHREAD_MUTEX_INITIALIZER;
@@ -89,6 +158,97 @@ void iommu_spapr_init(struct iommu *iommu)
 	pthread_mutex_unlock(&lock);
 }
 
+u32 iommu_spapr_ddw_max_page_shift(const struct iommu *iommu)
+{
+	const struct iommu_spapr *spapr = &iommu->spapr;
+
+	if (!spapr->ddw_supported || !spapr->pgsizes)
+		return 0;
+
+	return 63 - __builtin_clzll(spapr->pgsizes);
+}
+
+int iommu_spapr_ddw_create(struct iommu *iommu, u32 page_shift, u64 size,
+			   u32 levels)
+{
+	struct iommu_spapr *spapr = &iommu->spapr;
+	struct iommu_spapr_window window;
+	u64 default_last, last;
+	int ret;
+
+	VFIO_ASSERT_TRUE(spapr->initialized, "sPAPR IOMMU is not initialized\n");
+
+	if (!spapr->ddw_supported)
+		return -EOPNOTSUPP;
+
+	/*
+	 * If the platform only supports 1 window in total, the default window
+	 * already occupies it, leaving no additional dynamic window available.
+	 * The default window is never removed to make room.
+	 */
+	if (spapr->max_windows <= 1)
+		return -ENOSPC;
+
+	/* Only one selftest-owned window at a time. */
+	if (spapr->ddw.valid)
+		return -EEXIST;
+
+	if (page_shift >= 64 || !(spapr->pgsizes & (1ULL << page_shift)))
+		return -EINVAL;
+
+	if (!size || size < (1ULL << page_shift))
+		return -EINVAL;
+
+	ret = vfio_iommu_spapr_tce_create_window(iommu, page_shift, size, levels,
+						 &window);
+	if (ret)
+		return ret;
+
+	/*
+	 * The kernel now owns a window on our behalf. Record it right away so
+	 * that it can be removed, whatever the checks below conclude.
+	 */
+	spapr->ddw = window;
+
+	if (!iommu_spapr_window_last(&window, &last) ||
+	    !iommu_spapr_window_last(&spapr->default_window, &default_last))
+		goto bad_window;
+
+	/* The new window must not overlap the platform's default window. */
+	if (window.start <= default_last && spapr->default_window.start <= last)
+		goto bad_window;
+
+	spapr->active = &spapr->ddw;
+	return 0;
+
+bad_window:
+	/* Hand the unusable window back; it is never made active. */
+	ret = vfio_iommu_spapr_tce_remove_window(iommu, window.start);
+	if (!ret)
+		spapr->ddw = (struct iommu_spapr_window){};
+
+	return ret ?: -EOVERFLOW;
+}
+
+int iommu_spapr_ddw_remove(struct iommu *iommu)
+{
+	struct iommu_spapr *spapr = &iommu->spapr;
+	int ret;
+
+	/* Only windows created by the selftest may be removed. */
+	if (!spapr->ddw.valid || !spapr->ddw.owned)
+		return -ENOENT;
+
+	ret = vfio_iommu_spapr_tce_remove_window(iommu, spapr->ddw.start);
+	if (ret)
+		return ret;
+
+	spapr->ddw = (struct iommu_spapr_window){};
+	spapr->active = &spapr->default_window;
+
+	return 0;
+}
+
 struct iommu_iova_range *iommu_spapr_iova_ranges(struct iommu *iommu,
 						 u32 *nranges)
 {
-- 
2.54.0


