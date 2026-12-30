Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED000606A31F
	for <linuxppc-dev@archiver.kernel.org>; Wed, 30 Dec 2026 09:03:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=A6WLT3v7
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzkcq5Qrqz3bbx;
	Wed, 30 Dec 2026 20:03:07 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798621387;
	cv=none; b=En5Cq9dEf0tN2PwtwLvxG6lTMoz81WLwniODcOSbgPxppBOdiQn6kaU+d8BUDK3fXDqk3i3KZl2ATADQZ0lDZUeIiI4onbwrTYoVarxeEqVp9uQ5MPlR0aOfLwlMyEZM799GSDZaf4CgUYoPktcUPtmGXa9YbVh6iGMJ5yXP7JIYi0cLMSAOTPWnvOY0olokR/PQzF6lJWXhlYDU9w4MVcLTxJNZVD1WwobM8/A5epB/7+jsxOUrheNzrTjGZp7TVItQUME3HO1u5eiWQqHOskc+Whf7E/uuN+lt2tnc97A45k8r3f+7sJ7YVvXtomUbjhWzKvc+4ZqcqAnzsOg0TA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798621387; c=relaxed/relaxed;
	bh=8YSCMHD1r/kUBaYPlT7ZYlfOfYPNtRiPurfol6Aj5Bc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Chyj9yjCb+YgmgNY4qGV+00zj06skFcIluj4zKTl+p5BcrBIM9X1RnAafabUuDJNRMtvjG1SZldIUpJsK7Mh2lbkN25v6gO1DLZCApahVs4sg+SOcJpOVQIH9tfgaVnyaajXLzLyh9W0NgvLi8aHPvQ73GPBfDG+YmO//F932GF1MGIzwxPenycNlcDkMDuboavT4CcJXsN9xTgvystZQcCoJckw6z6obnN/yer3i4AWy62bbmIqJBlg/85NW5Q+y4CztDMxiiCkETgS87T4HswI4R/59So4SKcieVYO5V9oY/x9y7Rze3IV7Y5XenK/fJPIhjfimXPOaR1o8wryGw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com; dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=A6WLT3v7; dkim-atps=neutral; spf=pass (client-ip=115.124.30.132; helo=out30-132.freemail.mail.aliyun.com; envelope-from=jiangtianfeng@linux.alibaba.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.alibaba.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=A6WLT3v7;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.alibaba.com (client-ip=115.124.30.132; helo=out30-132.freemail.mail.aliyun.com; envelope-from=jiangtianfeng@linux.alibaba.com; receiver=lists.ozlabs.org)
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzkcp3cdTz3bgh
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 30 Dec 2026 20:03:05 +1100 (AEDT)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798621381; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=8YSCMHD1r/kUBaYPlT7ZYlfOfYPNtRiPurfol6Aj5Bc=;
	b=A6WLT3v7QfEhL4RLmzdcvOMfq0J/PKhcQTg9aUcR+KhAw83Nku2khRea5mn4Tp/ypgapBwgLCpdQlV4w0+ATtsISCfyYmJGbZvyVM+hw8rEiVTutG7FAcsR2VODLZaYUu95nF+VhdJI5Yucj1HEwBhlS89/oF+bek7wH5N81t90=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R151e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068157011;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=37;SR=0;TI=SMTPD_---0XJ4xfQE_1798621378;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XJ4xfQE_1798621378 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 17:02:59 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: linux-pci@vger.kernel.org
Cc: Sourabh Jain <sourabhjain@linux.ibm.com>,
	"Oliver O'Halloran" <oohall@gmail.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Niklas Schnelle <schnelle@linux.ibm.com>,
	Gerd Bayer <gbayer@linux.ibm.com>,
	Alex Williamson <alex@shazbot.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Alex Deucher <alexander.deucher@amd.com>,
	Suraj Kandpal <suraj.kandpal@intel.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Shuai Xue <xueshuai@linux.alibaba.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Simon Song <xinmengs@nvidia.com>,
	Manish Honap <mhonap@nvidia.com>,
	Matt Evans <mattev@meta.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	iommu@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-s390@vger.kernel.org,
	kvm@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v4 6/9] PCI: Serialize public bridge resets with rescan/remove
Date: Wed, 30 Dec 2026 17:02:31 +0800
Message-ID: <3b548e1d561a7c382b8c1ef67c25f275a6693bfe.1798619407.git.jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798619407.git.jiangtianfeng@linux.alibaba.com>
References: <cover.1798619407.git.jiangtianfeng@linux.alibaba.com>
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
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A bridge's subordinate pointer and bus slots are protected by the
rescan/remove topology lock. Require that lock in pci_reset_bridge()
and use mutex_trylock() in the public error-reset, try-reset and SR-IOV
paths so contention returns -EAGAIN instead of forming a wait cycle.

Host-common uses the public fail-fast wrapper. PowerNV propagates
-EAGAIN in locked and unlocked contexts instead of continuing with a
physical fallback after transient serialization or reference failures.

Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 arch/powerpc/platforms/powernv/eeh-powernv.c |  2 ++
 drivers/pci/controller/pci-host-common.c     |  4 +---
 drivers/pci/iov.c                            | 10 ++++++++--
 drivers/pci/pci.c                            | 19 +++++++++++++++++--
 4 files changed, 28 insertions(+), 7 deletions(-)

diff --git a/arch/powerpc/platforms/powernv/eeh-powernv.c b/arch/powerpc/platforms/powernv/eeh-powernv.c
index 4f71dc097e6e..058f589d38ff 100644
--- a/arch/powerpc/platforms/powernv/eeh-powernv.c
+++ b/arch/powerpc/platforms/powernv/eeh-powernv.c
@@ -1116,6 +1116,8 @@ static int pnv_eeh_reset(struct eeh_pe *pe, int option, bool rescan_locked)
 			rc = pci_bus_error_reset_locked(bus->self);
 		else
 			rc = pci_bus_error_reset(bus->self);
+		if (rc == -EAGAIN)
+			return rc;
 		if (!rc)
 			return 0;
 	}
diff --git a/drivers/pci/controller/pci-host-common.c b/drivers/pci/controller/pci-host-common.c
index 7885dbe0e2f7..e2c42fcce15c 100644
--- a/drivers/pci/controller/pci-host-common.c
+++ b/drivers/pci/controller/pci-host-common.c
@@ -329,9 +329,7 @@ static pci_ers_result_t pci_host_reset_root_port(struct pci_dev *dev)
 {
 	int ret;
 
-	pci_lock_rescan_remove();
-	ret = pci_bus_error_reset_locked(dev);
-	pci_unlock_rescan_remove();
+	ret = pci_bus_error_reset(dev);
 	if (ret) {
 		pci_err(dev, "Failed to reset Root Port: %d\n", ret);
 		return PCI_ERS_RESULT_DISCONNECT;
diff --git a/drivers/pci/iov.c b/drivers/pci/iov.c
index 9185934a900f..fc3562044a2d 100644
--- a/drivers/pci/iov.c
+++ b/drivers/pci/iov.c
@@ -470,7 +470,10 @@ static ssize_t sriov_numvfs_store(struct device *dev,
 
 	if (num_vfs == 0) {
 		/* disable VFs */
-		pci_lock_rescan_remove();
+		if (!mutex_trylock(&pci_rescan_remove_lock)) {
+			ret = -EAGAIN;
+			goto exit;
+		}
 		ret = pdev->driver->sriov_configure(pdev, 0);
 		pci_unlock_rescan_remove();
 		goto exit;
@@ -484,7 +487,10 @@ static ssize_t sriov_numvfs_store(struct device *dev,
 		goto exit;
 	}
 
-	pci_lock_rescan_remove();
+	if (!mutex_trylock(&pci_rescan_remove_lock)) {
+		ret = -EAGAIN;
+		goto exit;
+	}
 	ret = pdev->driver->sriov_configure(pdev, num_vfs);
 	pci_unlock_rescan_remove();
 	if (ret < 0)
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index e4843c43cb0f..96e554c7442c 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -5952,6 +5952,8 @@ static int pci_try_reset_bus(struct pci_bus *bus)
  * This function will first try to reset the slots on this bus if the method is
  * available. If slot reset is not available, this will fall back to a
  * secondary bus reset.
+ *
+ * Context: The caller must hold pci_rescan_remove_lock.
  */
 static int pci_reset_bridge(struct pci_dev *bridge, bool restore)
 {
@@ -5961,6 +5963,7 @@ static int pci_reset_bridge(struct pci_dev *bridge, bool restore)
 	unsigned int nr_slots = 0, i;
 	int ret = 0;
 
+	lockdep_assert_held(&pci_rescan_remove_lock);
 	bus = pci_bus_get(bridge->subordinate);
 	if (!bus)
 		return -ENOTTY;
@@ -6039,7 +6042,13 @@ static int pci_reset_bridge(struct pci_dev *bridge, bool restore)
  */
 int pci_bus_error_reset(struct pci_dev *bridge)
 {
-	return pci_reset_bridge(bridge, PCI_RESET_NO_RESTORE);
+	int rc;
+
+	if (!mutex_trylock(&pci_rescan_remove_lock))
+		return -EAGAIN;
+	rc = pci_reset_bridge(bridge, PCI_RESET_NO_RESTORE);
+	pci_unlock_rescan_remove();
+	return rc;
 }
 EXPORT_SYMBOL_GPL(pci_bus_error_reset);
 
@@ -6051,7 +6060,13 @@ int pci_bus_error_reset_locked(struct pci_dev *bridge)
 EXPORT_SYMBOL_GPL(pci_bus_error_reset_locked);
 int pci_try_reset_bridge(struct pci_dev *bridge)
 {
-	return pci_reset_bridge(bridge, PCI_RESET_RESTORE);
+	int rc;
+
+	if (!mutex_trylock(&pci_rescan_remove_lock))
+		return -EAGAIN;
+	rc = pci_reset_bridge(bridge, PCI_RESET_RESTORE);
+	pci_unlock_rescan_remove();
+	return rc;
 }
 
 /**
-- 
2.47.3


