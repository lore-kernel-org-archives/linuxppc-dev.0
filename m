Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D517F606A337
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 14:32:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=USVmkrrQ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtLMD4FkTz3bpW;
	Tue, 22 Dec 2026 01:32:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797863560;
	cv=none; b=frt5X9ZTukZGKFFDVgNrWnkrAytSWrDRUfBKQfT/L+Yxs4ov9sZpTD6op96H5xAFxeNxkgxeciVPhwu2Yp75NiWRtDjqJytG1q77IgI+s9XleAIPulywfxaBlQ6IsGxWGfPfVaVSkq/9qZo4EV/dVgOENiYBn0ZmGZYfC9My4a7sN1aWFQLg2InYdP59aWyoKClPvaLSJvUppZ70oyGqYlNnq4AK6g8sNZErDtVWqXM278ocqToUDtPdvhtJwa/9oyVxOnZEhreRAcE4qxSftwpz5Op1sDH2ttWxGK+QRLuJYrMB6nWRNKE/EgRYMioZUjB16rZ5F8PD1487rAUaRw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797863560; c=relaxed/relaxed;
	bh=ssWNRL5tD5LLLujeWQrz6j6Oxrj9RjYEi4+dgWj9wHQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=d9gaemipH1q/Uuctj+nNe5p2Uf+NZMEl8X41ppfMrQOipqj4bCs2is13L/K/E6fTS4zrhNAbXXfr6ru7WqDpaeMpR8aFZRd14yKjmZEwhf0ntfDtSYTyZVO1rcRc+DTfArqmKMul9b3S5O31mkiJZej77RKFFCsSi5zliuvJ3PgU9Py3uP0sI3smvSUktkUZRAbll8wZC6jtpUrcujLAxVbO/9xaI9G5muoXFU/HpGzDEWgVUq/OInfgtjATdXqvP5UWdurtTV432niFAelWA9fcUpk5QqJONuPcSn4CFfhdrW2VeE7I+zg5TSOkmID7jgrcVPl8H2BYn29PyhQm1g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=USVmkrrQ; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=USVmkrrQ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtLMC658Dz3bVW
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 01:32:39 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUFus1488745;
	Mon, 21 Dec 2026 14:32:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=ssWNRL5tD5LLLujeW
	Qrz6j6Oxrj9RjYEi4+dgWj9wHQ=; b=USVmkrrQtK52bSMv6xxkQbn1uIwN5fuPp
	l/uBh9VsXQzFqbF331/+k0UViMm7DKPJB/QGFBdG7BJEA8nl5c8sLQTQSXiBol8s
	OwGvv9WF+eX49EedvLFsR8QEsLGRV6ZiFbwTRp68U45FqvZMY7Mn+vZFIwGOahNi
	wCLMbk2HmbgweHJ1s1RsfIEWFYMsS08BoakGYEFoxAZ8x8fQUtLmEcdvZhY2X7GM
	ktS9/We1zdE5lIFE63OMkaFiw01KVc4liLdibhsU8hi6zpZPXSncqi6cKkgAkW1v
	e5koza9nO23gLq36lVjHpmjGpXkib02/r3ukzZk1PLVmWQAJKVaDQ==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2uepafu-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:32:27 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBYKuI2224412;
	Mon, 21 Dec 2026 14:32:26 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6ffvyuw-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:32:26 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLEWO4m65405384
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 14:32:24 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 343B35805E;
	Mon, 21 Dec 2026 14:32:24 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A17A458067;
	Mon, 21 Dec 2026 14:32:15 +0000 (GMT)
Received: from Narayanas-MacBook-Pro.ibm.com (unknown [9.39.20.4])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 14:32:15 +0000 (GMT)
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
Subject: [PATCH 04/15] vfio: selftests: Skip unsupported IOMMU configurations
Date: Mon, 21 Dec 2026 20:00:58 +0530
Message-ID: <20261221143109.90438-5-nnmlinux@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfXz1VpB42gHvwU
 VevLnH3AAPJ/230sjhrUPV+dEIeNzQsl1WeoxLtSpzTwRMENN/Cz7kPQg+0pfRVSUQJ5VCi2UzO
 huzSx3K0gxi3AylXIkFXyeRjqFVGnEM/ijmcIfaGs4oRdU3oLX/GB4yDqzpvtg5Xg/bp++fLKcJ
 5NQanRBcHAzXW14uTOPTfVLkM+XbjNLh1lxLHJSr9peWIS0HxqVp8yOVcyHdcMogPpM0ELPppS9
 3zBZNIU3NSgz+3j5+5eBRdGlkxRpOxowTbnEnD5zna7RmWMMcwliLfX48p7fdzxq1sjdG5x9UkX
 TtF746a7d7kmrzDw5h8ZtkAlRxCLzX/q+KYdTiW6CFo97Zhxydmq1kGJmvnnJ1AVI0V5Ub1CXnz
 0La5sc6c4xpwaoC0wtyA8w+hlgn9gewSgbDb4bfGBTxCJqqpPo488vIYmrACuLVR+WNxxHyBe7R
 lywyNTw/zvmI78mS2yA==
X-Proofpoint-ORIG-GUID: iF6H4ZcA_BFlbYtoopG0wCohl4LXpG1b
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b29387b cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=sn8bFJRQjn_RMMVskBcA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX5/yS/xue/VM3
 0g4SMcKehlDE3+tyRpN/1EQsjAnnI7yte1/JbPS/1gQXG5Tp7/uDEqb8/yDORg4VgoWpkPJf6CR
 f2SywWfjhtQw3y/zQeZ/Zkbrn72hg9A=
X-Proofpoint-GUID: wU8_9g9UN1rQBbBFlicIGdMyf0DptyP_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 clxscore=1011 priorityscore=1501 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210035
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Skip fixture variants when the requested IOMMU mode is unavailable
or incompatible with the test device.

Handle backend-specific VFIO_SET_IOMMU errors and verify that the
container is initialized before accepting EINVAL from a concurrent
initialization attempt. Treat unexpected errors as failures.

Also skip the SR-IOV test when iommufd is unavailable.

Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
---
 .../vfio/lib/include/libvfio/iommu.h          |  1 +
 tools/testing/selftests/vfio/lib/iommu.c      |  7 ++
 .../selftests/vfio/lib/vfio_pci_device.c      | 76 ++++++++++++++++++-
 .../selftests/vfio/vfio_pci_sriov_uapi_test.c |  3 +
 4 files changed, 83 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/vfio/lib/include/libvfio/iommu.h b/tools/testing/selftests/vfio/lib/include/libvfio/iommu.h
index 57fbec3d08b8..050f06979a7e 100644
--- a/tools/testing/selftests/vfio/lib/include/libvfio/iommu.h
+++ b/tools/testing/selftests/vfio/lib/include/libvfio/iommu.h
@@ -45,6 +45,7 @@ const char *iommu_default_mode(void);
 
 /*
  * Initialize an IOMMU of mode @iommu_mode (or iommu_default_mode() if NULL).
+ * Skips the test if the mode is not supported by the running kernel.
  */
 struct iommu *iommu_init(const char *iommu_mode);
 void iommu_cleanup(struct iommu *iommu);
diff --git a/tools/testing/selftests/vfio/lib/iommu.c b/tools/testing/selftests/vfio/lib/iommu.c
index a13e84e4bcbc..bfd6bac10116 100644
--- a/tools/testing/selftests/vfio/lib/iommu.c
+++ b/tools/testing/selftests/vfio/lib/iommu.c
@@ -569,6 +569,13 @@ struct iommu *iommu_init(const char *iommu_mode)
 
 	iommu->mode = lookup_iommu_mode(iommu_mode);
 
+	if (!__iommu_mode_supported(iommu->mode)) {
+		fprintf(stderr, "IOMMU mode '%s' is not supported by this host, skipping test.\n",
+			iommu->mode->name);
+		free(iommu);
+		exit(KSFT_SKIP);
+	}
+
 	container_path = iommu->mode->container_path;
 	if (container_path) {
 		iommu->container_fd = open(container_path, O_RDWR);
diff --git a/tools/testing/selftests/vfio/lib/vfio_pci_device.c b/tools/testing/selftests/vfio/lib/vfio_pci_device.c
index 4063a0e2b3df..ec5db91ae35b 100644
--- a/tools/testing/selftests/vfio/lib/vfio_pci_device.c
+++ b/tools/testing/selftests/vfio/lib/vfio_pci_device.c
@@ -324,24 +324,92 @@ static void vfio_pci_group_get_device_fd(struct vfio_pci_device *device,
 					 const char *bdf, const char *vf_token)
 {
 	__vfio_pci_group_get_device_fd(device, bdf, vf_token);
+
+	/*
+	 * With the iommufd compat container the device is attached to an iommufd
+	 * domain here. IOMMUs without iommufd support (e.g. the sPAPR TCE IOMMU)
+	 * refuse that with EOPNOTSUPP, which just means the mode is unusable.
+	 */
+	if (device->fd < 0 && errno == EOPNOTSUPP &&
+	    device->iommu->mode->container_path &&
+	    !strcmp(device->iommu->mode->container_path, "/dev/iommu")) {
+		fprintf(stderr, "VFIO_GROUP_GET_DEVICE_FD(%s) failed with %s: %s, skipping test.\n",
+			bdf, device->iommu->mode->name, strerror(errno));
+		exit(KSFT_SKIP);
+	}
+
 	VFIO_ASSERT_GE(device->fd, 0);
 }
 
+/*
+ * Return true if the container has an IOMMU driver. The container passes
+ * VFIO_IOMMU_GET_INFO, which has the ioctl number of
+ * VFIO_IOMMU_SPAPR_TCE_GET_INFO too, on to its driver, and fails it with
+ * EINVAL if there is none. Both structures start with argsz.
+ */
+static bool vfio_container_has_iommu(struct iommu *iommu)
+{
+	union {
+		struct vfio_iommu_type1_info type1;
+		struct vfio_iommu_spapr_tce_info spapr;
+		u8 buf[1024];
+	} info = {};
+
+	info.type1.argsz = sizeof(info);
+
+	return !ioctl(iommu->container_fd, VFIO_IOMMU_GET_INFO, &info);
+}
+
 void vfio_container_set_iommu(struct vfio_pci_device *device)
 {
 	struct iommu *iommu = device->iommu;
 	unsigned long iommu_type = iommu->mode->iommu_type;
-	int ret;
+	int ret, err;
 
 	ret = ioctl(iommu->container_fd, VFIO_CHECK_EXTENSION, iommu_type);
 	VFIO_ASSERT_GT(ret, 0, "VFIO IOMMU type %lu not supported\n", iommu_type);
 
 	/*
 	 * Allow multiple threads to race to set the IOMMU type on the
-	 * container. The first will succeed and the rest should fail
-	 * because the IOMMU type is already set.
+	 * container. The first will succeed and the rest fail with EINVAL
+	 * because the IOMMU type is already set (vfio_ioctl_set_iommu()).
+	 * An IOMMU driver returns EINVAL for a group that it cannot attach
+	 * as well, so accept EINVAL only if the container has an IOMMU driver
+	 * by now.
 	 */
-	(void)ioctl(iommu->container_fd, VFIO_SET_IOMMU, (void *)iommu_type);
+	ret = ioctl(iommu->container_fd, VFIO_SET_IOMMU, (void *)iommu_type);
+	err = ret ? errno : 0;
+	if (ret && !(err == EINVAL && vfio_container_has_iommu(iommu))) {
+		/*
+		 * The kernel tries every IOMMU driver and returns the error of
+		 * the last one that accepted the type but could not attach the
+		 * group:
+		 *
+		 *  - ENODEV: no driver accepted the type for this container.
+		 *  - EOPNOTSUPP: the driver cannot be used with the IOMMU of
+		 *    the group, e.g. Type1 on an sPAPR TCE IOMMU group, which
+		 *    cannot allocate the paging domain that Type1 needs.
+		 *  - EINVAL from sPAPR TCE v2: the group does not support
+		 *    dynamic DMA windows, which v2 requires
+		 *    (tce_iommu_attach_group()).
+		 *
+		 * These mean that the mode is not usable with this device:
+		 * skip the fixture variant. This only ends the test process of
+		 * the variant, and the harness does not run teardown for a
+		 * setup that has not completed, so the other variants still
+		 * run. Everything else, including EBUSY, is an unexpected
+		 * failure.
+		 */
+		if (err == ENODEV || err == EOPNOTSUPP ||
+		    (err == EINVAL && iommu_type == VFIO_SPAPR_TCE_v2_IOMMU)) {
+			fprintf(stderr, "VFIO_SET_IOMMU(%s) failed: %s, skipping test.\n",
+				iommu->mode->name, strerror(err));
+			exit(KSFT_SKIP);
+		}
+
+		VFIO_FAIL("VFIO_SET_IOMMU(%s) failed unexpectedly: %s\n",
+			  iommu->mode->name, strerror(err));
+	}
 }
 
 static void vfio_pci_container_setup(struct vfio_pci_device *device,
diff --git a/tools/testing/selftests/vfio/vfio_pci_sriov_uapi_test.c b/tools/testing/selftests/vfio/vfio_pci_sriov_uapi_test.c
index f3a018b8699d..99c2459fc4f1 100644
--- a/tools/testing/selftests/vfio/vfio_pci_sriov_uapi_test.c
+++ b/tools/testing/selftests/vfio/vfio_pci_sriov_uapi_test.c
@@ -163,6 +163,9 @@ TEST(failed_second_open_does_not_clobber_token)
 	struct iommu *iommu;
 	int ret;
 
+	if (!iommu_mode_supported(MODE_IOMMUFD))
+		SKIP(return, "iommufd not supported\n");
+
 	iommu = iommu_init(MODE_IOMMUFD);
 
 	/* Create and bind PF using UUID_1 */
-- 
2.54.0


