Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B619606A33F
	for <linuxppc-dev@archiver.kernel.org>; Wed, 23 Dec 2026 07:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=GjGH2cnB
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvPBq2xLKz2yDc;
	Wed, 23 Dec 2026 18:44:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.30.133
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798011843;
	cv=none; b=PsVOOaseMQ0ztgflt59lYrBTIWQoBKkyaaO/fEtay31eC/zuaeRtTosv9S+fWcwIo/a/9izIXJ1KLzaomaPT+hrotj7mMze+G8XVkUf6m5qo8CD72JGSzsH/GLGsr54yAnen46zQ2jZwAcxkaxyaWmTdDNT/3v5fjiSjp77ldcv5T5SJzx7PX0qNJHALEGsgw/I48jDcf+mpSy+iO+AtN+571Gj/XyaY1UA0IPeVpFKL7qfTmy5zx0420bYL4T7PO6KBunpP6/Dj3ZBq7Cpt83GyE59ZmriKXuG0kHSgSwcOtrWHG1DTw+Aa+qWuBQ55AYDOrEW4Cog1h1oB/q1bcw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798011843; c=relaxed/relaxed;
	bh=8O1KDgyBvG3VO1yL/D7hyF3+pN5hgABou9+5YDIbq2w=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=HFC0V8SaqL0DKshsG59X2iKCFOpLVRM99CKDpA4WN58/8zOs/OHXif/ivwlxcbNfB3ujJ1rfNK9yfzRW+dMY9nfMlB2L3+hQSTZIGxOmn4/F9DR7UO5yTs/BBGsD/PM1zUj3e2tucz/HXdGAvzo+55I3z4SSaNFN91U/MEGq50FGG69U0XAs55qgyB88+llFGHnX+nJWTsAi4IcYM20lPjCaJDhVnZrsSAAOBJnolctyLU1SKnZgCyzpK151vpWsHcctb0cbhRy5IBFuLHeTTOoWWu+B7DxAgJnpCaospE5h6kUP3SoNZKsQrY0liG7LdYcLY/FmwH+zlJOl6N3GlA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com; dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=GjGH2cnB; dkim-atps=neutral; spf=pass (client-ip=115.124.30.133; helo=out30-133.freemail.mail.aliyun.com; envelope-from=jiangtianfeng@linux.alibaba.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.alibaba.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=GjGH2cnB;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.alibaba.com (client-ip=115.124.30.133; helo=out30-133.freemail.mail.aliyun.com; envelope-from=jiangtianfeng@linux.alibaba.com; receiver=lists.ozlabs.org)
Received: from out30-133.freemail.mail.aliyun.com (out30-133.freemail.mail.aliyun.com [115.124.30.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvPBm5Sy6z2y0B
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 18:43:58 +1100 (AEDT)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798011833; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=8O1KDgyBvG3VO1yL/D7hyF3+pN5hgABou9+5YDIbq2w=;
	b=GjGH2cnBED3geScbfskinJNzgh6EBvckUZX7D8vNN7Nc+hWLaO2v5d7XDLY5IL9QSFReaHqv2Fkh0uY064RTQ444mDpGIHnBc4JX+VJnKoUxYEwQ5AwyTvIx7Q+vXOtArU1tVmvYnhQ9QQ595Kxqn+8gze5+MCfAqA0cKlfOAOo=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R191e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038246;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=37;SR=0;TI=SMTPD_---0XIEc0hq_1798011828;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIEc0hq_1798011828 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 15:43:51 +0800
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
Subject: [PATCH v3 1/9] IOMMU: Add safe group handling for PCI resets
Date: Wed, 23 Dec 2026 15:43:27 +0800
Message-ID: <20261223074336.1022834-2-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223074336.1022834-1-jiangtianfeng@linux.alibaba.com>
References: <20261223074336.1022834-1-jiangtianfeng@linux.alibaba.com>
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PCI reset preparation and restoration can race with group removal and
handle replacement. Serialize group lookup with iommu_probe_device_lock
and hold a group reference and the group mutex through each operation.

Add predicates for devices requiring reset handling and for DMA-alias
topologies that cannot be reset safely. This lets the PCI reset rework
block and restore IOMMU activity without losing the group midway.

Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/iommu/iommu.c | 140 +++++++++++++++++++++++++++++++++++++-----
 include/linux/iommu.h |  12 ++++
 2 files changed, 138 insertions(+), 14 deletions(-)

diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
index ad84d450eb92..1c3cb3691864 100644
--- a/drivers/iommu/iommu.c
+++ b/drivers/iommu/iommu.c
@@ -757,6 +757,7 @@ static void __iommu_group_remove_device(struct device *dev)
 	struct iommu_group *group = dev->iommu_group;
 	struct group_device *device;
 
+	guard(mutex)(&iommu_probe_device_lock);
 	mutex_lock(&group->mutex);
 	for_each_group_device(group, device) {
 		if (device->dev != dev)
@@ -4124,6 +4125,9 @@ int iommu_replace_group_handle(struct iommu_group *group,
 }
 EXPORT_SYMBOL_NS_GPL(iommu_replace_group_handle, "IOMMUFD_INTERNAL");
 
+
+static struct iommu_group *pci_reset_group_lock(struct pci_dev *pdev);
+
 /**
  * pci_dev_reset_iommu_prepare() - Block IOMMU to prepare for a PCI device reset
  * @pdev: PCI device that is going to enter a reset routine
@@ -4150,27 +4154,42 @@ EXPORT_SYMBOL_NS_GPL(iommu_replace_group_handle, "IOMMUFD_INTERNAL");
  */
 int pci_dev_reset_iommu_prepare(struct pci_dev *pdev)
 {
-	struct iommu_group *group = pdev->dev.iommu_group;
+	struct iommu_group *group = NULL;
 	struct group_device *gdev;
 	unsigned long pasid;
 	void *entry;
 	int ret;
 
-	if (!pci_ats_supported(pdev) || !dev_has_iommu(&pdev->dev))
-		return 0;
 
-	guard(mutex)(&group->mutex);
+	if (!pci_dev_reset_iommu_required(pdev))
+		return 0;
+	group = pci_reset_group_lock(pdev);
+	if (IS_ERR(group))
+		return PTR_ERR(group);
+	if (!group)
+		return 0;
 
 	gdev = __dev_to_gdev(&pdev->dev);
-	if (WARN_ON(!gdev))
+	if (WARN_ON(!gdev)) {
+		mutex_unlock(&group->mutex);
+		iommu_group_put(group);
+		mutex_unlock(&iommu_probe_device_lock);
 		return -ENODEV;
+	}
 
-	if (gdev->reset_depth++)
+	if (gdev->reset_depth++) {
+		mutex_unlock(&group->mutex);
+		iommu_group_put(group);
+		mutex_unlock(&iommu_probe_device_lock);
 		return 0;
+	}
 
 	ret = __iommu_group_alloc_blocking_domain(group);
 	if (ret) {
 		gdev->reset_depth--;
+		mutex_unlock(&group->mutex);
+		iommu_group_put(group);
+		mutex_unlock(&iommu_probe_device_lock);
 		return ret;
 	}
 
@@ -4185,6 +4204,9 @@ int pci_dev_reset_iommu_prepare(struct pci_dev *pdev)
 					    old_domain);
 		if (ret) {
 			gdev->reset_depth--;
+			mutex_unlock(&group->mutex);
+			iommu_group_put(group);
+			mutex_unlock(&iommu_probe_device_lock);
 			return ret;
 		}
 	}
@@ -4212,6 +4234,9 @@ int pci_dev_reset_iommu_prepare(struct pci_dev *pdev)
 	}
 
 	group->recovery_cnt++;
+	mutex_unlock(&group->mutex);
+	iommu_group_put(group);
+	mutex_unlock(&iommu_probe_device_lock);
 	return ret;
 }
 EXPORT_SYMBOL_GPL(pci_dev_reset_iommu_prepare);
@@ -4251,6 +4276,70 @@ static bool group_device_dma_alias_is_blocked(struct iommu_group *group,
 	return false;
 }
 
+static struct iommu_group *pci_reset_group_lock(struct pci_dev *pdev)
+{
+	struct iommu_group *group;
+
+	mutex_lock(&iommu_probe_device_lock);
+	if (!pci_ats_supported(pdev) || !dev_has_iommu(&pdev->dev)) {
+		mutex_unlock(&iommu_probe_device_lock);
+		return NULL;
+	}
+	group = pdev->dev.iommu_group;
+	if (!group) {
+		mutex_unlock(&iommu_probe_device_lock);
+		return ERR_PTR(-ENODEV);
+	}
+	iommu_group_ref_get(group);
+	mutex_lock(&group->mutex);
+	return group;
+}
+
+bool pci_dev_reset_iommu_required(struct pci_dev *pdev)
+{
+	guard(mutex)(&iommu_probe_device_lock);
+	return pci_ats_supported(pdev) && dev_has_iommu(&pdev->dev);
+}
+EXPORT_SYMBOL_GPL(pci_dev_reset_iommu_required);
+
+bool pci_dev_reset_iommu_alias_unsupported(struct pci_dev *pdev)
+{
+	struct iommu_group *group = NULL;
+	struct group_device *gdev, *sibling;
+
+	group = pci_reset_group_lock(pdev);
+	if (IS_ERR(group))
+		return true;
+	if (!group)
+		return false;
+	gdev = __dev_to_gdev(&pdev->dev);
+	if (WARN_ON(!gdev)) {
+		mutex_unlock(&group->mutex);
+		iommu_group_put(group);
+		mutex_unlock(&iommu_probe_device_lock);
+		return true;
+	}
+
+	for_each_group_device(group, sibling) {
+		if (sibling == gdev || !dev_is_pci(sibling->dev) ||
+		    !pci_ats_supported(to_pci_dev(sibling->dev)) ||
+		    !dev_has_iommu(sibling->dev))
+			continue;
+		if (pci_for_each_dma_alias(pdev, group_device_cmp_dma_alias,
+					   to_pci_dev(sibling->dev))) {
+			mutex_unlock(&group->mutex);
+			iommu_group_put(group);
+			mutex_unlock(&iommu_probe_device_lock);
+			return true;
+		}
+	}
+	mutex_unlock(&group->mutex);
+	iommu_group_put(group);
+	mutex_unlock(&iommu_probe_device_lock);
+	return false;
+}
+EXPORT_SYMBOL_GPL(pci_dev_reset_iommu_alias_unsupported);
+
 /**
  * pci_dev_reset_iommu_done() - Restore IOMMU after a PCI device reset is done
  * @pdev: PCI device that has finished a reset routine
@@ -4267,28 +4356,48 @@ static bool group_device_dma_alias_is_blocked(struct iommu_group *group,
  */
 void pci_dev_reset_iommu_done(struct pci_dev *pdev)
 {
-	struct iommu_group *group = pdev->dev.iommu_group;
+	struct iommu_group *group = NULL;
 	struct group_device *gdev;
 	unsigned long pasid;
 	void *entry;
 
-	if (!pci_ats_supported(pdev) || !dev_has_iommu(&pdev->dev))
-		return;
 
-	guard(mutex)(&group->mutex);
+	if (!pci_dev_reset_iommu_required(pdev))
+		return;
+	group = pci_reset_group_lock(pdev);
+	if (IS_ERR(group))
+		return;
+	if (!group)
+		return;
 
 	gdev = __dev_to_gdev(&pdev->dev);
-	if (WARN_ON(!gdev))
+	if (WARN_ON(!gdev)) {
+		mutex_unlock(&group->mutex);
+		iommu_group_put(group);
+		mutex_unlock(&iommu_probe_device_lock);
 		return;
+	}
 
 	/* Unbalanced done() calls would underflow the counter */
-	if (WARN_ON(gdev->reset_depth == 0))
+	if (WARN_ON(gdev->reset_depth == 0)) {
+		mutex_unlock(&group->mutex);
+		iommu_group_put(group);
+		mutex_unlock(&iommu_probe_device_lock);
 		return;
-	if (--gdev->reset_depth)
+	}
+	if (--gdev->reset_depth) {
+		mutex_unlock(&group->mutex);
+		iommu_group_put(group);
+		mutex_unlock(&iommu_probe_device_lock);
 		return;
+	}
 
-	if (WARN_ON(!group->blocking_domain))
+	if (WARN_ON(!group->blocking_domain)) {
+		mutex_unlock(&group->mutex);
+		iommu_group_put(group);
+		mutex_unlock(&iommu_probe_device_lock);
 		return;
+	}
 
 	if (group_device_dma_alias_is_blocked(group, gdev)) {
 		/*
@@ -4341,6 +4450,9 @@ void pci_dev_reset_iommu_done(struct pci_dev *pdev)
 
 	if (!WARN_ON(group->recovery_cnt == 0))
 		group->recovery_cnt--;
+	mutex_unlock(&group->mutex);
+	iommu_group_put(group);
+	mutex_unlock(&iommu_probe_device_lock);
 }
 EXPORT_SYMBOL_GPL(pci_dev_reset_iommu_done);
 
diff --git a/include/linux/iommu.h b/include/linux/iommu.h
index ef5043752a36..7682cd7e6d9f 100644
--- a/include/linux/iommu.h
+++ b/include/linux/iommu.h
@@ -1225,6 +1225,8 @@ void iommu_free_global_pasid(ioasid_t pasid);
 /* PCI device reset functions */
 int pci_dev_reset_iommu_prepare(struct pci_dev *pdev);
 void pci_dev_reset_iommu_done(struct pci_dev *pdev);
+bool pci_dev_reset_iommu_required(struct pci_dev *pdev);
+bool pci_dev_reset_iommu_alias_unsupported(struct pci_dev *pdev);
 #else /* CONFIG_IOMMU_API */
 
 struct iommu_ops {};
@@ -1557,6 +1559,16 @@ static inline int pci_dev_reset_iommu_prepare(struct pci_dev *pdev)
 static inline void pci_dev_reset_iommu_done(struct pci_dev *pdev)
 {
 }
+
+static inline bool pci_dev_reset_iommu_required(struct pci_dev *pdev)
+{
+	return false;
+}
+
+static inline bool pci_dev_reset_iommu_alias_unsupported(struct pci_dev *pdev)
+{
+	return false;
+}
 #endif /* CONFIG_IOMMU_API */
 
 #ifdef CONFIG_IRQ_MSI_IOMMU
-- 
2.47.3


