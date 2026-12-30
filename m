Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3102606A335
	for <linuxppc-dev@archiver.kernel.org>; Wed, 30 Dec 2026 09:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=P3s1ll/K
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzkd41r3Zz3bld;
	Wed, 30 Dec 2026 20:03:20 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.30.99
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798621400;
	cv=none; b=nEXX3k3s7LkqEd79SV81zjfyERioWKsa5SyMITZXAfwpvNlJSyiXYafKM6ajJpiQQL65JJalrxbtjqd67DP4WfpV+lCLNRynDyWHKtAzECy8bjYxJpyrxhHgY6zIrFcm+K0gNK4ykUbBatE2uIxEUWHXLM+3TJt7o396j+JAOOouZ/kNwp+FqiW84sTd2d31agiyI74FCHcK6T9gZPun83mihLppttRq8O5RrdsyR5nQPAh3nlIjdHm+Xd2UYClb3WgSdaSghcVugdV+BCwghEk1SokyT6mJwfnJ0tUkfkPg/YqSTeKDbkLgzsLiSwQk3zGU8R33w/8YQNj2874LqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798621400; c=relaxed/relaxed;
	bh=CFCzRtJAUihvueXPBV9g3evjzMKP2Fa0HIAxs9n8mnE=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=X1ZoVXV2sTCIaV5k65iP/6GvE/30MShAJiJnmtzs5fBJPjyR6JPyHE/2EagMriMhAUQxYEBYrcfXbXg0bHGuRGzj27Wg39Ngapp18GpWPMukXheW0HXsGQXDDgdF3Nh52yu5jHihNyv5eTf0g7mOl+bFAJiNy+Q/U0lOJu8pkhbE8IbuNSasqGHFUJ7Wou84J3HM1oqEdkoaSyuVOP4BJvjK5bdsmKKCN0AzFdFTtBPtYoCBDaLg/v0a23jZWb3g1xLEALzmE6MRrdLFSpXkxtFwlAYoNW5RQ3eMyEZhDmZh2HwVxGd9pvdkFbQUSkQMHYb38tQnu9Ne25bWUjefGA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com; dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=P3s1ll/K; dkim-atps=neutral; spf=pass (client-ip=115.124.30.99; helo=out30-99.freemail.mail.aliyun.com; envelope-from=jiangtianfeng@linux.alibaba.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.alibaba.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=P3s1ll/K;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.alibaba.com (client-ip=115.124.30.99; helo=out30-99.freemail.mail.aliyun.com; envelope-from=jiangtianfeng@linux.alibaba.com; receiver=lists.ozlabs.org)
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzkd06Nc9z2yR1
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 30 Dec 2026 20:03:16 +1100 (AEDT)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798621385; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=CFCzRtJAUihvueXPBV9g3evjzMKP2Fa0HIAxs9n8mnE=;
	b=P3s1ll/KZbdcvprF4OueCIj6vmqwvVmbiKg/oFspTjZqYcMHllmSHsWYVb1tQ99LGsZS+Rz60xdC6UL0bYK/AGX5/vnQ+iQD1vQ8PmUuN90HCpQVIjjRtect2CzgVAGxd/GLAfCwwPn9h5aq/nB2zTqlBBcOPwNyvtqeGFkmHm8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R391e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037045043;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=37;SR=0;TI=SMTPD_---0XJ4xfS5_1798621382;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XJ4xfS5_1798621382 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 17:03:03 +0800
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
Subject: [PATCH v4 8/9] VFIO: PCI: Retain reset slot references
Date: Wed, 30 Dec 2026 17:02:33 +0800
Message-ID: <d4f9b4c7e92141b359eb3622e90f438e1a70081c.1798619407.git.jiangtianfeng@linux.alibaba.com>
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

Use a stable PCI slot identity for device-set membership throughout the
VFIO device lifetime rather than choosing slot or bus membership from a
transient reset probe result. Retain the slot kobject returned by
pci_probe_reset_dev_slot().

Keep using device-based helpers for reset probing and fail closed when
the devices affected by a slot or bus reset are not all in the device
set. Release the retained reference after the device set is torn down,
while holding pci_slot_mutex.

Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/pci/pci.c                |  1 +
 drivers/vfio/pci/vfio_pci_core.c | 55 ++++++++++++++++++++++++--------
 include/linux/vfio_pci_core.h    |  1 +
 3 files changed, 43 insertions(+), 14 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 4483d404fc68..9c3f02e71a52 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -38,6 +38,7 @@
 #include "pci.h"
 
 DEFINE_MUTEX(pci_slot_mutex);
+EXPORT_SYMBOL_GPL(pci_slot_mutex);
 
 const char *pci_power_names[] = {
 	"error", "D0", "D1", "D2", "D3hot", "D3cold", "unknown",
diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
index 677d44d0b892..2417fa4e4203 100644
--- a/drivers/vfio/pci/vfio_pci_core.c
+++ b/drivers/vfio/pci/vfio_pci_core.c
@@ -961,6 +961,7 @@ struct vfio_pci_walk_info {
 	int (*fn)(struct pci_dev *pdev, void *data);
 	void *data;
 	struct pci_dev *pdev;
+	struct pci_slot *slot_obj;
 	bool slot;
 	int ret;
 };
@@ -969,7 +970,8 @@ static int vfio_pci_walk_wrapper(struct pci_dev *pdev, void *data)
 {
 	struct vfio_pci_walk_info *walk = data;
 
-	if (!walk->slot || vfio_pci_dev_below_slot(pdev, walk->pdev->slot))
+	if (!walk->slot ||
+	    (walk->slot_obj && vfio_pci_dev_below_slot(pdev, walk->slot_obj)))
 		walk->ret = walk->fn(pdev, walk->data);
 
 	return walk->ret;
@@ -984,7 +986,17 @@ static int vfio_pci_for_each_slot_or_bus(struct pci_dev *pdev,
 		.fn = fn, .data = data, .pdev = pdev, .slot = slot, .ret = 0,
 	};
 
-	pci_walk_bus(pdev->bus, vfio_pci_walk_wrapper, &walk);
+	mutex_lock(&pci_slot_mutex);
+	walk.slot_obj = pdev->slot;
+	if (walk.slot_obj && !kobject_get_unless_zero(&walk.slot_obj->kobj))
+		walk.slot_obj = NULL;
+	if (slot && !walk.slot_obj)
+		walk.ret = -ENOTTY;
+	else
+		pci_walk_bus(pdev->bus, vfio_pci_walk_wrapper, &walk);
+	if (walk.slot_obj)
+		kobject_put(&walk.slot_obj->kobj);
+	mutex_unlock(&pci_slot_mutex);
 
 	return walk.ret;
 }
@@ -1351,7 +1363,7 @@ static int vfio_pci_ioctl_get_pci_hot_reset_info(
 	hdr.flags = 0;
 
 	/* Can we do a slot or bus reset or neither? */
-	if (!pci_probe_reset_slot(vdev->pdev->slot))
+	if (!pci_probe_reset_dev(vdev->pdev))
 		slot = true;
 	else if (pci_probe_reset_bus(vdev->pdev->bus))
 		return -ENODEV;
@@ -1503,7 +1515,7 @@ static int vfio_pci_ioctl_pci_hot_reset(struct vfio_pci_core_device *vdev,
 		return -EINVAL;
 
 	/* Can we do a slot or bus reset or neither? */
-	if (!pci_probe_reset_slot(vdev->pdev->slot))
+	if (!pci_probe_reset_dev(vdev->pdev))
 		slot = true;
 	else if (pci_probe_reset_bus(vdev->pdev->bus))
 		return -ENODEV;
@@ -2331,6 +2343,12 @@ void vfio_pci_core_release_dev(struct vfio_device *core_vdev)
 	struct vfio_pci_core_device *vdev =
 		container_of(core_vdev, struct vfio_pci_core_device, vdev);
 
+	if (vdev->slot_kobj) {
+		mutex_lock(&pci_slot_mutex);
+		kobject_put(vdev->slot_kobj);
+		vdev->slot_kobj = NULL;
+		mutex_unlock(&pci_slot_mutex);
+	}
 	vfio_pci_free_excluded_ranges(vdev);
 	mutex_destroy(&vdev->igate);
 	mutex_destroy(&vdev->ioeventfds_lock);
@@ -2343,6 +2361,7 @@ int vfio_pci_core_register_device(struct vfio_pci_core_device *vdev)
 {
 	struct pci_dev *pdev = vdev->pdev;
 	struct device *dev = &pdev->dev;
+	struct pci_slot *reset_slot = NULL;
 	int ret;
 
 	/* Drivers must set a name.  Required for sequestering SR-IOV VFs */
@@ -2380,18 +2399,26 @@ int vfio_pci_core_register_device(struct vfio_pci_core_device *vdev)
 
 	if (pci_is_root_bus(pdev->bus) || pdev->is_virtfn) {
 		ret = vfio_assign_device_set(&vdev->vdev, vdev);
-	} else if (!pci_probe_reset_slot(pdev->slot)) {
-		ret = vfio_assign_device_set(&vdev->vdev, pdev->slot);
 	} else {
-		/*
-		 * If there is no slot reset support for this device, the whole
-		 * bus needs to be grouped together to support bus-wide resets.
-		 */
-		ret = vfio_assign_device_set(&vdev->vdev, pdev->bus);
+		/* Device-set membership must not change with transient reset support. */
+		pci_probe_reset_dev_slot(pdev, &reset_slot);
+		if (reset_slot) {
+			ret = vfio_assign_device_set(&vdev->vdev, reset_slot);
+			vdev->slot_kobj = &reset_slot->kobj;
+		} else {
+			ret = vfio_assign_device_set(&vdev->vdev, pdev->bus);
+		}
 	}
 
-	if (ret)
+	if (ret) {
+		if (reset_slot) {
+			mutex_lock(&pci_slot_mutex);
+			kobject_put(&reset_slot->kobj);
+			mutex_unlock(&pci_slot_mutex);
+			vdev->slot_kobj = NULL;
+		}
 		return ret;
+	}
 	ret = vfio_pci_vf_init(vdev);
 	if (ret)
 		return ret;
@@ -2586,12 +2613,12 @@ vfio_pci_dev_set_resettable(struct vfio_device_set *dev_set)
 				vdev.dev_set_list)->pdev;
 
 	/* pci_reset_bus() is supported */
-	if (pci_probe_reset_slot(pdev->slot) && pci_probe_reset_bus(pdev->bus))
+	if (pci_probe_reset_dev(pdev) && pci_probe_reset_bus(pdev->bus))
 		return NULL;
 
 	if (vfio_pci_for_each_slot_or_bus(pdev, vfio_pci_is_device_in_set,
 					  dev_set,
-					  !pci_probe_reset_slot(pdev->slot)))
+					  !pci_probe_reset_dev(pdev)))
 		return NULL;
 	return pdev;
 }
diff --git a/include/linux/vfio_pci_core.h b/include/linux/vfio_pci_core.h
index e1c5dfb8b193..4737e04cc032 100644
--- a/include/linux/vfio_pci_core.h
+++ b/include/linux/vfio_pci_core.h
@@ -110,6 +110,7 @@ static inline int vfio_pci_core_get_dmabuf_phys(
 struct vfio_pci_core_device {
 	struct vfio_device	vdev;
 	struct pci_dev		*pdev;
+	struct kobject		*slot_kobj;
 	const struct vfio_pci_device_ops *pci_ops;
 	void __iomem		*barmap[PCI_STD_NUM_BARS];
 	bool			bar_mmap_supported[PCI_STD_NUM_BARS];
-- 
2.47.3


