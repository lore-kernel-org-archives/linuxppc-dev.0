Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69244606A31A
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 14:32:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UwBhTNfc
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtLM35F03z3bWX;
	Tue, 22 Dec 2026 01:32:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797863551;
	cv=none; b=OSWudh0XL+Deow+zARkk7PqHZXKI0ofUPRYS9O/ENOLS7cG6+GCo0cXXvnXtw4lyfMY5Frz/teEJVelabrpAxgW1nxarcsSKoTOD8luCYPJEyRHgkXrxhyFKZlOm5DqrFOjF/xWdaYL8yqNZgUd/l0TaPGVadpxPeWBwNEv6Xj++nELoZNZpnBRY2ZNCILDVbFZWGmHDU02togr9wHdt8hVTrjkVlli5rSYXq2I7Df2Z+vQUaZotNfIefdcuZs+YtK6f1yvRVYbZe46Z2lv1MT7HBP1GuAF6eXz6HmOzVhdnKKwpXrHFAQa+zMCiLvdLZnvY3dN8Zaet7TbkkPraOA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797863551; c=relaxed/relaxed;
	bh=rC42ZjaFARc5Y93jdtJPcTojnEF7c0611Njg7wnj+7A=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=EmMirYjXpBoAkbxovLj18zb63lBTKtkCMw+83CrtEtId7Y7zHq7z9otM/T6r7gwZdns1TwlsU54WlhDKq0Fzt2nDdpi7K/b7ex+ZUO9lsvyCAdvVRZBSdg8+IwmsOcZGXFC2ntV1xESA5wsMnFURYm4H5U36poqgonD9T14HsqxFnVXg/IwkwXNpubbYxMP388tjCnXJP7rpQNvC8HGVsJYJjH5EI/LDcDkrHNcSX5mAoIlioR6KtJQ9Hf51Okc89FqOujBqhn6vW/bPur9bvUoCZIlg/RqbPVVrCPgelBT3x6jmAPgRZzOttyDAVbsSAAphSjjA0RhkYte0kcjJAQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UwBhTNfc; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UwBhTNfc;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtLM306l5z3bVW
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 01:32:30 +1100 (AEDT)
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUBAU4004771;
	Mon, 21 Dec 2026 14:32:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=rC42ZjaFARc5Y93jd
	tJPcTojnEF7c0611Njg7wnj+7A=; b=UwBhTNfc7RkUk+L4Mq++RQpp7buCmlFpE
	5nwSzwKCg4jvz5MQSzOcz+E7LnzvjGc34Mpi3lTSKF9pL704IC6DvfnOyk8lpFSk
	jrNQ4MoDeU/wDyeIMG56NK8Y9cBT58N1GFTu+dhfFxjGwSqJ4SvFkw0tIlpQ7+qe
	/TCxKi+weCU8/LPBOlyDeqFewEaWJasuTellAdlNB9HqPVGQKWNQz115TWxNz+y8
	Ux8Ud5AH2wRpWx9bBIjv9/ClzT/ZvkBjU6mP980/KiiYScZMX+2U6KHGFYuN1dp5
	BZWnAKENkgQMaYTxSt8s9KKQWxTibeQRcgrBrJjLIPSZLxTC/8umg==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpm15cb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:32:17 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBYJFj2602280;
	Mon, 21 Dec 2026 14:32:16 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mvd85t-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:32:16 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLEWFFd31654576
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 14:32:15 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0145B58066;
	Mon, 21 Dec 2026 14:32:15 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 820A158056;
	Mon, 21 Dec 2026 14:32:06 +0000 (GMT)
Received: from Narayanas-MacBook-Pro.ibm.com (unknown [9.39.20.4])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 14:32:06 +0000 (GMT)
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
Subject: [PATCH 03/15] vfio: selftests: Select IOMMU backends at runtime
Date: Mon, 21 Dec 2026 20:00:57 +0530
Message-ID: <20261221143109.90438-4-nnmlinux@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfXwT57CmaBxs/i
 vsYZ2xN9ydsQZxn6nYv9qiMre1wexJh67ioSSuBUDgvo83IVy29v1455S0x2Yj3Pfue78MkTcHV
 y+ffrS9g9dGjF+AlolbqoAaC12KAFSYNLPDiaKgVTFg4Khr6plmGjm0duZSY5907RT7Ldw7PcIA
 Pt38+iNLHF533SxfeQ4NBeInOMlCEXcAJ/9U5tchSEsOsr1Dku98QFM4f9lW/MCXlGA4n1nOy9i
 ShPDnvPmojpvaApIKYOU9b4gNo/BObVEE2KuGXlXZrq01Q1UMn6a0GfEE/m/Mzzt3Mn7CIhl0E7
 oYTPdwN5ANUqzLbyptPjzFdans4rbvhMESEOGqwsw8UHirVWlM0JxEKnX9ZumApnPeYYBD+ttRs
 2gkWWXv8IkKO4rb8dCZAErdpXPjx/pYAf8w5L4lDPnSyAjMfWrCz3sjaGf9rKuYpoTK2Rs/SG8J
 cCnJ1mJ9EzfN5R00zaw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX2qCFHYdydM4t
 eb5o5EBpIXgx9rj1CTPnQ1w7hGz6Fr+NpizWNpilUojNPmLl53sosESbnozeSbdWY0Ogu72C9gn
 oj63Gwbg6uxSkrwmlgQO6+gBT1z6hI4=
X-Proofpoint-GUID: dNHSrVE2PH6m922lEXj8B7XQW2yeOtdd
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b293871 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=SecUqockSjdlLQiHys4A:9
X-Proofpoint-ORIG-GUID: Wte3PRKgpbP9nUjflCPcwA9XMaXeRb1G
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1011 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210035
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tests using the default IOMMU mode currently assume iommufd is
available, preventing them from running on legacy VFIO-only
configurations.

Select the first supported backend at runtime and retain explicit
selection through VFIO_SELFTESTS_IOMMU_MODE.

Check the VFIO device cdev capability through /proc/devices rather
than relying on the presence of a registered VFIO device. Distinguish
unavailable interfaces from unexpected open failures.

Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
---
 Documentation/driver-api/vfio-selftests.rst   |  28 ++++
 .../vfio/lib/include/libvfio/iommu.h          |  18 ++-
 tools/testing/selftests/vfio/lib/iommu.c      | 146 +++++++++++++++++-
 .../selftests/vfio/vfio_pci_device_test.c     |   4 +-
 .../selftests/vfio/vfio_pci_driver_test.c     |   2 +-
 5 files changed, 191 insertions(+), 7 deletions(-)

diff --git a/Documentation/driver-api/vfio-selftests.rst b/Documentation/driver-api/vfio-selftests.rst
index 9d39a22519d6..a834cc7e7110 100644
--- a/Documentation/driver-api/vfio-selftests.rst
+++ b/Documentation/driver-api/vfio-selftests.rst
@@ -74,6 +74,34 @@ environment variable, which can be useful when running all tests:
 	make -C tools/testing/selftests TARGETS=vfio install
 	tools/testing/selftests/kselftest_install/run_kselftest.sh -c vfio
 
+Selecting an IOMMU Mode
+-----------------------
+
+Tests that are replicated across IOMMU modes (see `Writing Tests`_) run one
+variant per mode. Variants whose mode is not supported by the running kernel
+are reported as skipped.
+
+Tests that use a single IOMMU mode pick one with ``iommu_default_mode()``. By
+default this is the first supported mode out of ``iommufd``,
+``vfio_type1v2_iommu`` and ``vfio_type1_iommu``. A specific mode
+can be requested with the ``VFIO_SELFTESTS_IOMMU_MODE`` environment variable:
+
+.. code-block:: sh
+
+    VFIO_SELFTESTS_IOMMU_MODE=vfio_type1_iommu \
+        tools/testing/selftests/vfio/vfio_pci_device_test 0000:01:00.0
+
+The iommufd modes are only supported if ``/dev/iommu`` can be opened and the
+kernel provides the VFIO device cdev interface (``CONFIG_VFIO_DEVICE_CDEV``),
+which is visible as ``vfio-dev`` in ``/proc/devices`` whether or not a device
+is bound to vfio-pci. Platforms that only provide the group interface, such as
+PowerPC with the sPAPR TCE IOMMU, skip them. The same
+goes for the ``iommufd_compat_*`` modes if the IOMMU does not support iommufd.
+
+A requested mode is never substituted by another one. If it is not supported
+by the running kernel the test is skipped, and if it is not a known mode name
+the test fails.
+
 Cleanup
 -------
 
diff --git a/tools/testing/selftests/vfio/lib/include/libvfio/iommu.h b/tools/testing/selftests/vfio/lib/include/libvfio/iommu.h
index e9a3386a4719..57fbec3d08b8 100644
--- a/tools/testing/selftests/vfio/lib/include/libvfio/iommu.h
+++ b/tools/testing/selftests/vfio/lib/include/libvfio/iommu.h
@@ -15,8 +15,6 @@ struct iommu_mode {
 	unsigned long iommu_type;
 };
 
-extern const char *default_iommu_mode;
-
 struct dma_region {
 	struct list_head link;
 	void *vaddr;
@@ -32,6 +30,22 @@ struct iommu {
 	struct list_head dma_regions;
 };
 
+/*
+ * Return true if the running kernel supports @iommu_mode. Fails the test if
+ * @iommu_mode is not a known mode.
+ */
+bool iommu_mode_supported(const char *iommu_mode);
+
+/*
+ * Return the IOMMU mode to use for tests that are not replicated across all
+ * modes. Honors $VFIO_SELFTESTS_IOMMU_MODE and otherwise picks the first
+ * supported mode. Skips the test if no suitable mode is supported.
+ */
+const char *iommu_default_mode(void);
+
+/*
+ * Initialize an IOMMU of mode @iommu_mode (or iommu_default_mode() if NULL).
+ */
 struct iommu *iommu_init(const char *iommu_mode);
 void iommu_cleanup(struct iommu *iommu);
 
diff --git a/tools/testing/selftests/vfio/lib/iommu.c b/tools/testing/selftests/vfio/lib/iommu.c
index b6f3c5c84e01..a13e84e4bcbc 100644
--- a/tools/testing/selftests/vfio/lib/iommu.c
+++ b/tools/testing/selftests/vfio/lib/iommu.c
@@ -1,8 +1,10 @@
 // SPDX-License-Identifier: GPL-2.0-only
 #include <dirent.h>
+#include <errno.h>
 #include <fcntl.h>
 #include <libgen.h>
 #include <stdint.h>
+#include <stdio.h>
 #include <stdlib.h>
 #include <string.h>
 #include <unistd.h>
@@ -20,7 +22,15 @@
 #include "../../../kselftest.h"
 #include <libvfio.h>
 
-const char *default_iommu_mode = MODE_IOMMUFD;
+/*
+ * Backends considered by iommu_default_mode(), in order of preference. The
+ * first one the running kernel supports wins.
+ */
+static const char * const default_iommu_modes[] = {
+	MODE_IOMMUFD,
+	MODE_VFIO_TYPE1V2_IOMMU,
+	MODE_VFIO_TYPE1_IOMMU,
+};
 
 /* Reminder: Keep in sync with FIXTURE_VARIANT_ADD_ALL_IOMMU_MODES(). */
 static const struct iommu_mode iommu_modes[] = {
@@ -54,7 +64,7 @@ static const struct iommu_mode *lookup_iommu_mode(const char *iommu_mode)
 	int i;
 
 	if (!iommu_mode)
-		iommu_mode = default_iommu_mode;
+		iommu_mode = iommu_default_mode();
 
 	for (i = 0; i < ARRAY_SIZE(iommu_modes); i++) {
 		if (strcmp(iommu_mode, iommu_modes[i].name))
@@ -415,6 +425,138 @@ static u32 iommufd_ioas_alloc(int iommufd)
 	return args.out_ioas_id;
 }
 
+/*
+ * Open @path to probe for support. Only a missing node (ENOENT, ENODEV) means
+ * that the interface is not provided. Any other failure, e.g. EACCES or EMFILE,
+ * is a problem of the test environment and must not be mistaken for a lack of
+ * support.
+ */
+static int iommu_probe_open(const char *path)
+{
+	int fd = open(path, O_RDWR);
+
+	if (fd < 0 && (errno == ENOENT || errno == ENODEV))
+		return -1;
+
+	VFIO_ASSERT_GE(fd, 0, "open(%s) failed\n", path);
+	return fd;
+}
+
+static bool iommu_container_supported(const struct iommu_mode *mode)
+{
+	int fd, version, ret = 0;
+
+	fd = iommu_probe_open(mode->container_path);
+	if (fd < 0)
+		return false;
+
+	version = ioctl(fd, VFIO_GET_API_VERSION);
+	if (version == VFIO_API_VERSION)
+		ret = ioctl(fd, VFIO_CHECK_EXTENSION, mode->iommu_type);
+
+	close(fd);
+	return ret > 0;
+}
+
+/*
+ * Return true if the kernel registered the "vfio-dev" character device region,
+ * which it only does if it was built with the VFIO device cdev interface
+ * (CONFIG_VFIO_DEVICE_CDEV). Unlike the /dev/vfio/devices directory, which
+ * devtmpfs only creates while a cdev exists, this does not depend on whether
+ * a device is bound to vfio-pci.
+ */
+static bool vfio_cdev_supported(void)
+{
+	char *line = NULL;
+	size_t len = 0;
+	bool found = false;
+	FILE *f;
+
+	f = fopen("/proc/devices", "r");
+	VFIO_ASSERT_NOT_NULL(f, "fopen(/proc/devices) failed\n");
+
+	while (getline(&line, &len, f) >= 0) {
+		char *name = strchr(line, ' ');
+
+		if (name && !strncmp(name + 1, "vfio-dev", strlen("vfio-dev")) &&
+		    (name[1 + strlen("vfio-dev")] == '\n' ||
+		     name[1 + strlen("vfio-dev")] == '\0')) {
+			found = true;
+			break;
+		}
+	}
+
+	free(line);
+	fclose(f);
+	return found;
+}
+
+/*
+ * iommufd is only usable if the VFIO device cdev interface exists next to
+ * /dev/iommu. The kernel does not provide it where the group interface is the
+ * only one, e.g. with the sPAPR TCE IOMMU (VFIO_DEVICE_CDEV depends on
+ * !SPAPR_TCE_IOMMU), even though /dev/iommu can be opened there.
+ */
+static bool iommufd_supported(void)
+{
+	int fd = iommu_probe_open("/dev/iommu");
+
+	if (fd < 0)
+		return false;
+
+	close(fd);
+
+	return vfio_cdev_supported();
+}
+
+static bool __iommu_mode_supported(const struct iommu_mode *mode)
+{
+	if (mode->container_path)
+		return iommu_container_supported(mode);
+
+	return iommufd_supported();
+}
+
+/*
+ * Check whether the running kernel provides the interface backing @iommu_mode.
+ * An unknown mode name is a test configuration error and fails the test.
+ */
+bool iommu_mode_supported(const char *iommu_mode)
+{
+	return __iommu_mode_supported(lookup_iommu_mode(iommu_mode));
+}
+
+/*
+ * Return the IOMMU mode for tests that are not replicated across all modes.
+ *
+ * If $VFIO_SELFTESTS_IOMMU_MODE is set it is used as is, without falling back
+ * to another mode. Otherwise the first mode in default_iommu_modes[] that the
+ * host supports is used. Skip the test if the requested mode, or any mode when
+ * none was requested, is unsupported.
+ */
+const char *iommu_default_mode(void)
+{
+	const char *env = getenv("VFIO_SELFTESTS_IOMMU_MODE");
+	int i;
+
+	if (env) {
+		if (iommu_mode_supported(env))
+			return env;
+
+		fprintf(stderr, "IOMMU mode '%s' is not supported by this host, skipping test.\n",
+			env);
+		exit(KSFT_SKIP);
+	}
+
+	for (i = 0; i < ARRAY_SIZE(default_iommu_modes); i++) {
+		if (iommu_mode_supported(default_iommu_modes[i]))
+			return default_iommu_modes[i];
+	}
+
+	fprintf(stderr, "No supported IOMMU mode found, skipping test.\n");
+	exit(KSFT_SKIP);
+}
+
 struct iommu *iommu_init(const char *iommu_mode)
 {
 	const char *container_path;
diff --git a/tools/testing/selftests/vfio/vfio_pci_device_test.c b/tools/testing/selftests/vfio/vfio_pci_device_test.c
index 93c11fd5e081..ba67a443420a 100644
--- a/tools/testing/selftests/vfio/vfio_pci_device_test.c
+++ b/tools/testing/selftests/vfio/vfio_pci_device_test.c
@@ -29,7 +29,7 @@ FIXTURE(vfio_pci_device_test) {
 
 FIXTURE_SETUP(vfio_pci_device_test)
 {
-	self->iommu = iommu_init(default_iommu_mode);
+	self->iommu = iommu_init(iommu_default_mode());
 	self->device = vfio_pci_device_init(device_bdf, self->iommu);
 }
 
@@ -121,7 +121,7 @@ FIXTURE_VARIANT_ADD(vfio_pci_irq_test, msix) {
 
 FIXTURE_SETUP(vfio_pci_irq_test)
 {
-	self->iommu = iommu_init(default_iommu_mode);
+	self->iommu = iommu_init(iommu_default_mode());
 	self->device = vfio_pci_device_init(device_bdf, self->iommu);
 }
 
diff --git a/tools/testing/selftests/vfio/vfio_pci_driver_test.c b/tools/testing/selftests/vfio/vfio_pci_driver_test.c
index 9538a3a436a6..0202c1212b05 100644
--- a/tools/testing/selftests/vfio/vfio_pci_driver_test.c
+++ b/tools/testing/selftests/vfio/vfio_pci_driver_test.c
@@ -255,7 +255,7 @@ static bool device_has_selftests_driver(const char *bdf)
 	struct iommu *iommu;
 	bool has_driver;
 
-	iommu = iommu_init(default_iommu_mode);
+	iommu = iommu_init(iommu_default_mode());
 	device = vfio_pci_device_init(device_bdf, iommu);
 
 	has_driver = !!device->driver.ops;
-- 
2.54.0


