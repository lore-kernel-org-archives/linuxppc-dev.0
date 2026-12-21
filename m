Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C69606A338
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 14:34:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ipFtKbxG
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtLPB0gnSz3c13;
	Tue, 22 Dec 2026 01:34:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797863662;
	cv=none; b=CTRQ4Jo5Y5H9raUzZ1xd7rpt4HlFlw0tkAylWZH6b4naoe7qXE8a7sG8OucdP6FUdiErk4LF5tv6FVzAV5P8Aosav6F16MQvfmcPSN0thF+A0RFQfDaDdGOh/SCMruKrMZ9ehwAY/FilMhv+PP11k5nQwY/H9gm0XPfYJVGHhzXjDc96dAN7QUraa9dmIRXCHe3nDlYeW3+tWu8dLTQdUOWjo234HhwWJi7vCM+NW2PrZDAFa8zyCkmGKxkICLW+APCQhUXk8n9Mao03GJZbBKoyMTeTmpbzAmnFPYk5TSOzt1fTESz3a1yYSX0kc8E24OnL7g2uaOTGW7tCJGq8Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797863662; c=relaxed/relaxed;
	bh=YXvNu/hCaRoGAY6re9DpBdrgU0CPCUcH1qf+2axAe7E=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=ZT9cHdVDJRg4hP+S/HKdvYEkgIlPIEWQN31klrdpofvRAQAnITZ0CnM9n07sGIaD8e/4wDUsE/Nf5Z3Iy4VevyZQoSgTsBDcB3ct41aR/rang02aP03yDAgq2JfhJQWaC8M5biFSUWuje3BU5oETB0cp66+7HsBUpIh3ekWD9mp5jqlgsDZDOCv/9kHPKo7w4HZ60WiXHdi8oQSBRc1GN5DHSqpacLPyBr+Ztf5sLvu34XOdRE1/cQtgHDZYqeLp2Ujg0UO3LVwn9/xr0iIpBIQlmk3ozJnddollbS6XasmXKSRNZrFqxc/wgaQOaLCK/95xBbwRIxRPfpzSrAAdDQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ipFtKbxG; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ipFtKbxG;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtLP92Xhjz3bmc
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 01:34:21 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUGSC174184;
	Mon, 21 Dec 2026 14:34:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=YXvNu/hCaRoGAY6re
	9DpBdrgU0CPCUcH1qf+2axAe7E=; b=ipFtKbxGtHoOGAPITiueQXAbp+KfNZWx+
	SqnvzQf6TJ9GfT+SzEIkt3OcmycCnhoUahj1z0vAV3H/eMPECO2WJJ00h0yHjKBo
	PgPzbSnaColno0z3ng46AejsV0VW7eWyCT+X/ZWtl2nXxuogX0XtryfMcBnjzsCP
	jRSrJvWd+kotaKphr1N/vfNk4Z9i2sL0hUW1R79NdKLroMssrZ8QCByz25kRymkH
	WAnpNtQF37q2R+WijCjDt1VGIamx4ueeuAz0d6nWKtDtxnTCurPYSRnrrTwCnN3g
	sXXdyTW45yEN59RKX7p3POjnOiaZDUn4LK74Pm8x57AMQjJOc/pjA==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfpar8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:34:07 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBYEon3326929;
	Mon, 21 Dec 2026 14:34:06 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6xycwb6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:34:06 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLEY5WX31719948
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 14:34:05 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5021958064;
	Mon, 21 Dec 2026 14:34:05 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D224258052;
	Mon, 21 Dec 2026 14:33:56 +0000 (GMT)
Received: from Narayanas-MacBook-Pro.ibm.com (unknown [9.39.20.4])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 14:33:56 +0000 (GMT)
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
Subject: [PATCH 15/15] vfio: selftests: Test sPAPR DMA window failures
Date: Mon, 21 Dec 2026 20:01:09 +0530
Message-ID: <20261221143109.90438-16-nnmlinux@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: Nvw0nD8oRBGvjnqAr7au_ypyO6g2HhpP
X-Proofpoint-GUID: 1SwBG7NwhzJ4P7A6sdvtD-KIMjUQ4VZT
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b2938df cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=KStT5h2BCY5t2cmy8UYA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX1Lnr9nBIRsXV
 VUIA46X2ap7q+U/7w3/iN5kw2RdlSGUToYh9g2NB+COB83Qdg1NX2P/WYbyhSzHiD55OrbwGz3N
 egaxhctS0pbSyt6iny1gl0FDbVAMqsU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX54y+pGPkSiOW
 hkMpiuK/6bbVwrlFPza9ma+3P5zU+V5O6ejKXrslb6S8YiJVUPwj5+sKxq7QZZffPzimWRihDmc
 yaON43Ems7fzkasptVfuQ6XzFi8wbX8HXpboDCisvhUgDZCYCucGpGU1l+v3vb7c1yosssXYbiL
 kRn5n2L5jru69T42OcpJnzPQOxCqqjc8BKhhh3K28X+b2lnozC8fm6jhJnZN/DY03Vg+Ej3E+ri
 Ed9oqTdpnrkayxi4hblItND0BTI9ryCdH/uO++Kjixxd/kX1Z/7AFqOTFPru3yuiK7JH6xN6ECE
 fe5IJFUFLJN2gu+bzIEZZqpxSy+LFIsCutOT8J4TY+xbTcyD7MWrkOIcsjievNYEdNMx2cz+UdK
 nz6okPDThzj37AsdVfeoc43BmbQoYgC5C/QdZWeBI6cxTP6tDFBB1GzAxBYCEhotsn+QlGVi/pj
 XG2qeudr2NU8cQIM8PQ==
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

Exercise failed dynamic DMA window creation and removal.

  remove_failure_keeps_ownership
                   the kernel refuses to remove a window at an
                   address outside of all windows
  failed_create_keeps_active_window
                   a window size that is not a power of two is
                   refused

Verify that the unsuccessful operations preserve window ownership and
the active window, and that the platform default window is untouched.

Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
---
 .../selftests/vfio/vfio_spapr_ddw_test.c      | 139 ++++++++++++++++++
 1 file changed, 139 insertions(+)

diff --git a/tools/testing/selftests/vfio/vfio_spapr_ddw_test.c b/tools/testing/selftests/vfio/vfio_spapr_ddw_test.c
index 316f37e4c4e0..afdb051ae2b7 100644
--- a/tools/testing/selftests/vfio/vfio_spapr_ddw_test.c
+++ b/tools/testing/selftests/vfio/vfio_spapr_ddw_test.c
@@ -1164,6 +1164,145 @@ TEST_F(vfio_spapr_ddw_test, map_tracked_region_rejected)
 	ASSERT_EQ(0, munmap(vaddr, SZ_64K));
 }
 
+/*
+ * Pick an address that no window of the container contains, for a removal
+ * that the kernel must refuse. The kernel removes the window that contains the
+ * address, whichever it is, so the address must not lie in the default window
+ * either, which the platform may allow to be removed. Address 0 is left out as
+ * well: with a pending default window the kernel takes it for a request for
+ * that window and returns success. Returns false if there is no such address.
+ */
+static bool ddw_outside_address(const struct iommu_spapr *spapr, u64 *addr)
+{
+	const struct iommu_spapr_window *ddw = &spapr->ddw;
+	u64 cand[2];
+	int i;
+
+	/*
+	 * Just above the window, and one window size below its start, unless
+	 * that wraps around.
+	 */
+	if (check_add_overflow(ddw->start, ddw->size, &cand[0]))
+		cand[0] = 0;
+	cand[1] = ddw->start >= ddw->size ? ddw->start - ddw->size : 0;
+
+	for (i = 0; i < ARRAY_SIZE(cand); i++) {
+		if (!cand[i] ||
+		    iommu_spapr_iova_inside_window(&spapr->default_window, cand[i], 1) ||
+		    iommu_spapr_iova_inside_window(ddw, cand[i], 1))
+			continue;
+
+		*addr = cand[i];
+		return true;
+	}
+
+	return false;
+}
+
+TEST_F(vfio_spapr_ddw_test, remove_failure_keeps_ownership)
+{
+	struct iommu_spapr *spapr = self->spapr;
+	struct iommu_spapr_window saved, current;
+	u32 page_shift;
+	u64 bogus;
+	int ret;
+
+	SKIP_IF_NO_DDW(self);
+
+	page_shift = ddw_page_shift(spapr);
+	ASSERT_EQ(0, iommu_spapr_ddw_create(self->iommu, page_shift,
+					    ddw_size(page_shift),
+					    spapr->levels ?: 1));
+	saved = spapr->ddw;
+
+	if (!ddw_outside_address(spapr, &bogus)) {
+		ASSERT_EQ(0, iommu_spapr_ddw_remove(self->iommu));
+		SKIP(return, "No address outside of both windows\n");
+	}
+
+	/*
+	 * Make the library ask the kernel to remove a window that does not
+	 * exist, which fails, by pointing it at the wrong address. Put the
+	 * address back before anything is asserted, so that a failing
+	 * assertion leaves the teardown with the real window. If the kernel
+	 * did remove something, the library has dropped its own bookkeeping
+	 * and there is nothing to put back.
+	 */
+	spapr->ddw.start = bogus;
+	ret = iommu_spapr_ddw_remove(self->iommu);
+	if (ret)
+		spapr->ddw.start = saved.start;
+
+	ASSERT_EQ(-EINVAL, ret);
+
+	/* The window is still live, so it stays owned and active. */
+	ASSERT_TRUE(spapr->ddw.valid);
+	ASSERT_TRUE(spapr->ddw.owned);
+	ASSERT_EQ(saved.start, spapr->ddw.start);
+	ASSERT_EQ(saved.size, spapr->ddw.size);
+	ASSERT_EQ(saved.page_shift, spapr->ddw.page_shift);
+	ASSERT_EQ(spapr->active, &spapr->ddw);
+	ASSERT_TRUE(spapr->default_window.valid);
+	ASSERT_FALSE(spapr->default_window.owned);
+
+	/* The kernel still reports the platform default window unchanged. */
+	ASSERT_EQ(0, vfio_iommu_spapr_tce_get_default(self->iommu, &current));
+	ASSERT_EQ(spapr->default_window.start, current.start);
+	ASSERT_EQ(spapr->default_window.size, current.size);
+
+	/* The removal works with the right address, and only once. */
+	ASSERT_EQ(0, iommu_spapr_ddw_remove(self->iommu));
+	ASSERT_FALSE(spapr->ddw.valid);
+	ASSERT_EQ(spapr->active, &spapr->default_window);
+	ASSERT_EQ(-EINVAL, vfio_iommu_spapr_tce_remove_window(self->iommu, saved.start));
+}
+
+TEST_F(vfio_spapr_ddw_test, failed_create_keeps_active_window)
+{
+	struct iommu_spapr *spapr = self->spapr;
+	struct iommu_spapr_window current;
+	struct iommu_iova_range *ranges;
+	u32 page_shift, nranges;
+	u64 size;
+
+	SKIP_IF_NO_DDW(self);
+
+	page_shift = ddw_page_shift(spapr);
+	size = ddw_size(page_shift);
+
+	/*
+	 * A window size that is not a power of two. The library passes it on,
+	 * and the PowerNV and pseries window code of the kernel both reject it
+	 * with -EINVAL. The request stays small, unlike an unsupported size.
+	 */
+	ASSERT_EQ(-EINVAL, iommu_spapr_ddw_create(self->iommu, page_shift,
+						  size + (1ULL << page_shift),
+						  spapr->levels ?: 1));
+
+	ASSERT_FALSE(spapr->ddw.valid);
+	ASSERT_FALSE(spapr->ddw.owned);
+	ASSERT_EQ(spapr->active, &spapr->default_window);
+
+	/* The kernel still reports the platform default window unchanged. */
+	ASSERT_EQ(0, vfio_iommu_spapr_tce_get_default(self->iommu, &current));
+	ASSERT_EQ(spapr->default_window.start, current.start);
+	ASSERT_EQ(spapr->default_window.size, current.size);
+
+	/* IOVA allocation still comes from the default window. */
+	ranges = iommu_iova_ranges(self->iommu, &nranges);
+	ASSERT_NE(NULL, ranges);
+	ASSERT_EQ(1, nranges);
+	ASSERT_EQ(ranges[0].start, spapr->default_window.start);
+	ASSERT_EQ(ranges[0].last,
+		  spapr->default_window.start + spapr->default_window.size - 1);
+	free(ranges);
+
+	/* The platform is unharmed: a valid request still works. */
+	ASSERT_EQ(0, iommu_spapr_ddw_create(self->iommu, page_shift, size,
+					    spapr->levels ?: 1));
+	ASSERT_EQ(0, iommu_spapr_ddw_remove(self->iommu));
+}
+
 static bool is_bdf_str(const char *str)
 {
 	unsigned int s, b, d, f;
-- 
2.54.0


