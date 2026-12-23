Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A2F5606A6AF
	for <linuxppc-dev@archiver.kernel.org>; Wed, 23 Dec 2026 07:44:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=G6Mv8x4r
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvPBt0j22z2y1Y;
	Wed, 23 Dec 2026 18:44:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.30.97
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798011846;
	cv=none; b=j7nwipOpINktTKKY6Y/ZxMZmJx/4zAKNvx6QeFKxExnVm0iydkOBWNFANcRoefEvqU2ZXoHV5IqUH/6SgWfpHrNXeW/V/nvwgDymrZtRu3TwUiuog2oxlz68jsnk5rblQ44eyW5J4BADsEjhMpgS4vNeHfEiswdt+JIeIqndoLr5FqxoIWAwX1hPdxhS72Kz7uHlPUossLjKMFG+4DSLzcrf6GkgL3NvgfnV4bEEpwVqZ3KouVuii7SyzeCwbXMJyW3MLvsJLWA0aLhf979/I1Qwm5nz38uH2iU55JYSHgrakmxFO9ydXzOXxOTTek7kHes+ypJcKg6205L0TgZdug==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798011846; c=relaxed/relaxed;
	bh=HYGJCFDpLdkynaMeLUYayItEBOJtvmUWJMu2eE6j5Dc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=FkoDY/QVFKrdehdigLZKa5Q6+6UJgJyFtNuhCp/VQeVHYRfpONCu88v3yDZPS4Pzol8Q+GAFLzF4uCD9yJkReKbMoSvKv2P5IzvAnsiIC6LT98PaVp4j+PpDchtHjPfHCTrkWoC6f85Utx9tIZrCrFf/NnGZUGXeludF5WqhDd1OlzOCKFHvsOhGgwOAKAmBcx/ORTRXCgzs+ubs0mygncb8H1y2fyQTDBInOisKPpWQGnn1PNJn0rMyuLr/dylP4Tt3cvtmUrvCjVwByjOpEQlljKtKOrfaWMlG/n8kpmvZLwRAuWtMZpdA2fSpjA1lXE1dmOU7WnA363MbAECatw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com; dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=G6Mv8x4r; dkim-atps=neutral; spf=pass (client-ip=115.124.30.97; helo=out30-97.freemail.mail.aliyun.com; envelope-from=jiangtianfeng@linux.alibaba.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.alibaba.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=G6Mv8x4r;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.alibaba.com (client-ip=115.124.30.97; helo=out30-97.freemail.mail.aliyun.com; envelope-from=jiangtianfeng@linux.alibaba.com; receiver=lists.ozlabs.org)
Received: from out30-97.freemail.mail.aliyun.com (out30-97.freemail.mail.aliyun.com [115.124.30.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvPBr2Kq7z3bb6
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 18:44:03 +1100 (AEDT)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798011838; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=HYGJCFDpLdkynaMeLUYayItEBOJtvmUWJMu2eE6j5Dc=;
	b=G6Mv8x4rYc6aYKi5WBvRSeEztOEwzfO3baB+1ZrlhS0Ss+Cb2iXvbkzBckp8h5fVzC9w0+8N+bzZeo7cGn0WP6LmQOFYfzT+5xw+3YhyHLZKa/cZZlAYuVXJyBgGY8DooM6JwW9DjzAyFoVaJvNfL6qvQds+jUxDfpV/QPa5K/c=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065140142;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=37;SR=0;TI=SMTPD_---0XIEc0kH_1798011834;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIEc0kH_1798011834 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 15:43:56 +0800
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
Subject: [PATCH v3 3/9] PCI: Serialize hotplug resets and add locked bus wait
Date: Wed, 23 Dec 2026 15:43:29 +0800
Message-ID: <20261223074336.1022834-4-jiangtianfeng@linux.alibaba.com>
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

Hotplug slot destruction can clear the callback and free driver state
while a reset is probing or executing. Add a per-slot reset_lock, retain
the module and callback under pci_slot_mutex, and hold them until the
callback completes.

Split secondary-bus waiting into locked and public variants so reset
paths that already hold pci_bus_sem do not recursively acquire it. Pass
the lock context through hotplug reset callbacks and update all in-tree
implementations atomically.

Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/pci/hotplug/pci_hotplug_core.c |   8 +-
 drivers/pci/hotplug/pciehp.h           |   3 +-
 drivers/pci/hotplug/pciehp_hpc.c       |   8 +-
 drivers/pci/hotplug/pnv_php.c          |  10 +-
 drivers/pci/hotplug/s390_pci_hpc.c     |   3 +-
 drivers/pci/pci.c                      | 146 ++++++++++++++++++++-----
 drivers/pci/pci.h                      |   1 +
 include/linux/pci_hotplug.h            |   5 +-
 8 files changed, 147 insertions(+), 37 deletions(-)

diff --git a/drivers/pci/hotplug/pci_hotplug_core.c b/drivers/pci/hotplug/pci_hotplug_core.c
index fadcf98a8a66..5d92b4387bde 100644
--- a/drivers/pci/hotplug/pci_hotplug_core.c
+++ b/drivers/pci/hotplug/pci_hotplug_core.c
@@ -393,6 +393,7 @@ int __pci_hp_initialize(struct hotplug_slot *slot, struct pci_bus *bus,
 	if (slot->ops == NULL)
 		return -EINVAL;
 
+	mutex_init(&slot->reset_lock);
 	slot->owner = owner;
 	slot->mod_name = mod_name;
 
@@ -480,10 +481,15 @@ EXPORT_SYMBOL_GPL(pci_hp_del);
  */
 void pci_hp_destroy(struct hotplug_slot *slot)
 {
-	struct pci_slot *pci_slot = slot->pci_slot;
+	struct pci_slot *pci_slot;
 
+	mutex_lock(&pci_slot_mutex);
+	mutex_lock(&slot->reset_lock);
+	pci_slot = slot->pci_slot;
 	slot->pci_slot = NULL;
 	pci_slot->hotplug = NULL;
+	mutex_unlock(&slot->reset_lock);
+	mutex_unlock(&pci_slot_mutex);
 	pci_destroy_slot(pci_slot);
 }
 EXPORT_SYMBOL_GPL(pci_hp_destroy);
diff --git a/drivers/pci/hotplug/pciehp.h b/drivers/pci/hotplug/pciehp.h
index debc79b0adfb..7e0392bf650a 100644
--- a/drivers/pci/hotplug/pciehp.h
+++ b/drivers/pci/hotplug/pciehp.h
@@ -192,7 +192,8 @@ void pciehp_release_ctrl(struct controller *ctrl);
 
 int pciehp_sysfs_enable_slot(struct hotplug_slot *hotplug_slot);
 int pciehp_sysfs_disable_slot(struct hotplug_slot *hotplug_slot);
-int pciehp_reset_slot(struct hotplug_slot *hotplug_slot, bool probe);
+int pciehp_reset_slot(struct hotplug_slot *hotplug_slot, bool probe,
+		      bool bus_locked);
 int pciehp_get_attention_status(struct hotplug_slot *hotplug_slot, u8 *status);
 int pciehp_set_raw_indicator_status(struct hotplug_slot *h_slot, u8 status);
 int pciehp_get_raw_indicator_status(struct hotplug_slot *h_slot, u8 *status);
diff --git a/drivers/pci/hotplug/pciehp_hpc.c b/drivers/pci/hotplug/pciehp_hpc.c
index 4c62140a3cb4..eff219373884 100644
--- a/drivers/pci/hotplug/pciehp_hpc.c
+++ b/drivers/pci/hotplug/pciehp_hpc.c
@@ -936,7 +936,8 @@ int pciehp_slot_reset(struct pcie_device *dev)
  * momentarily, if we see that they could interfere. Also, clear any spurious
  * events after.
  */
-int pciehp_reset_slot(struct hotplug_slot *hotplug_slot, bool probe)
+int pciehp_reset_slot(struct hotplug_slot *hotplug_slot, bool probe,
+		      bool bus_locked)
 {
 	struct controller *ctrl = to_ctrl(hotplug_slot);
 	struct pci_dev *pdev = ctrl_dev(ctrl);
@@ -949,7 +950,10 @@ int pciehp_reset_slot(struct hotplug_slot *hotplug_slot, bool probe)
 
 	pci_hp_ignore_link_change(pdev);
 
-	rc = pci_bridge_secondary_bus_reset(ctrl->pcie->port);
+	if (bus_locked)
+		rc = pci_bridge_secondary_bus_reset_locked(ctrl->pcie->port);
+	else
+		rc = pci_bridge_secondary_bus_reset(ctrl->pcie->port);
 
 	pci_hp_unignore_link_change(pdev);
 
diff --git a/drivers/pci/hotplug/pnv_php.c b/drivers/pci/hotplug/pnv_php.c
index 37299d59f906..11eddacc612b 100644
--- a/drivers/pci/hotplug/pnv_php.c
+++ b/drivers/pci/hotplug/pnv_php.c
@@ -15,6 +15,8 @@
 #include <linux/pci_hotplug.h>
 #include <linux/of_fdt.h>
 
+#include "../pci.h"
+
 #include <asm/opal.h>
 #include <asm/pnv-pci.h>
 #include <asm/ppc-pci.h>
@@ -619,7 +621,8 @@ static int pnv_php_enable(struct pnv_php_slot *php_slot, bool rescan)
 	return 0;
 }
 
-static int pnv_php_reset_slot(struct hotplug_slot *slot, bool probe)
+static int pnv_php_reset_slot(struct hotplug_slot *slot, bool probe,
+			      bool bus_locked)
 {
 	struct pnv_php_slot *php_slot = to_pnv_php_slot(slot);
 	struct pci_dev *bridge = php_slot->pdev;
@@ -637,7 +640,10 @@ static int pnv_php_reset_slot(struct hotplug_slot *slot, bool probe)
 	if (php_slot->irq > 0)
 		disable_irq(php_slot->irq);
 
-	pci_bridge_secondary_bus_reset(bridge);
+	if (bus_locked)
+		pci_bridge_secondary_bus_reset_locked(bridge);
+	else
+		pci_bridge_secondary_bus_reset(bridge);
 
 	/* clear any state changes that happened due to the reset */
 	pcie_capability_read_word(php_slot->pdev, PCI_EXP_SLTSTA, &sts);
diff --git a/drivers/pci/hotplug/s390_pci_hpc.c b/drivers/pci/hotplug/s390_pci_hpc.c
index a55967082ef6..a41e6e7a307f 100644
--- a/drivers/pci/hotplug/s390_pci_hpc.c
+++ b/drivers/pci/hotplug/s390_pci_hpc.c
@@ -70,7 +70,8 @@ static int disable_slot(struct hotplug_slot *hotplug_slot)
 	return rc;
 }
 
-static int reset_slot(struct hotplug_slot *hotplug_slot, bool probe)
+static int reset_slot(struct hotplug_slot *hotplug_slot, bool probe,
+		      bool bus_locked)
 {
 	struct zpci_dev *zdev = container_of(hotplug_slot, struct zpci_dev,
 					     hotplug_slot);
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 4771a863a550..ce385c9b0478 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -4788,9 +4788,10 @@ static int pci_bus_max_d3cold_delay(const struct pci_bus *bus)
 }
 
 /**
- * pci_bridge_wait_for_secondary_bus - Wait for secondary bus to be accessible
+ * __pci_bridge_wait_for_secondary_bus - Wait for secondary bus to be accessible
  * @dev: PCI bridge
  * @reset_type: reset type in human-readable form
+ * @bus_locked: caller holds pci_bus_sem for reading
  *
  * Handle necessary delays before access to the devices on the secondary
  * side of the bridge are permitted after D3cold to D0 transition
@@ -4803,7 +4804,9 @@ static int pci_bus_max_d3cold_delay(const struct pci_bus *bus)
  * Return 0 on success or -ENOTTY if the first device on the secondary bus
  * failed to become accessible.
  */
-int pci_bridge_wait_for_secondary_bus(struct pci_dev *dev, char *reset_type)
+static int __pci_bridge_wait_for_secondary_bus(struct pci_dev *dev,
+					       char *reset_type,
+					       bool bus_locked)
 {
 	struct pci_dev *child __free(pci_dev_put) = NULL;
 	int delay;
@@ -4814,7 +4817,8 @@ int pci_bridge_wait_for_secondary_bus(struct pci_dev *dev, char *reset_type)
 	if (!pci_is_bridge(dev))
 		return 0;
 
-	down_read(&pci_bus_sem);
+	if (!bus_locked)
+		down_read(&pci_bus_sem);
 
 	/*
 	 * We only deal with devices that are present currently on the bus.
@@ -4823,20 +4827,23 @@ int pci_bridge_wait_for_secondary_bus(struct pci_dev *dev, char *reset_type)
 	 * to configure the devices before OS is notified.
 	 */
 	if (!dev->subordinate || list_empty(&dev->subordinate->devices)) {
-		up_read(&pci_bus_sem);
+		if (!bus_locked)
+			up_read(&pci_bus_sem);
 		return 0;
 	}
 
 	/* Take d3cold_delay requirements into account */
 	delay = pci_bus_max_d3cold_delay(dev->subordinate);
 	if (!delay) {
-		up_read(&pci_bus_sem);
+		if (!bus_locked)
+			up_read(&pci_bus_sem);
 		return 0;
 	}
 
 	child = pci_dev_get(list_first_entry(&dev->subordinate->devices,
 					     struct pci_dev, bus_list));
-	up_read(&pci_bus_sem);
+	if (!bus_locked)
+		up_read(&pci_bus_sem);
 
 	/*
 	 * Conventional PCI and PCI-X we need to wait Tpvrh + Trhfa before
@@ -4903,6 +4910,18 @@ int pci_bridge_wait_for_secondary_bus(struct pci_dev *dev, char *reset_type)
 			    PCIE_RESET_READY_POLL_MS - delay);
 }
 
+int pci_bridge_wait_for_secondary_bus(struct pci_dev *dev, char *reset_type)
+{
+	return __pci_bridge_wait_for_secondary_bus(dev, reset_type, false);
+}
+
+static int pci_bridge_wait_for_secondary_bus_locked(struct pci_dev *dev,
+						    char *reset_type)
+{
+	lockdep_assert_held(&pci_bus_sem);
+	return __pci_bridge_wait_for_secondary_bus(dev, reset_type, true);
+}
+
 void pci_reset_secondary_bus(struct pci_dev *dev)
 {
 	u16 ctrl;
@@ -4957,6 +4976,19 @@ int pci_bridge_secondary_bus_reset(struct pci_dev *dev)
 }
 EXPORT_SYMBOL_GPL(pci_bridge_secondary_bus_reset);
 
+int pci_bridge_secondary_bus_reset_locked(struct pci_dev *dev)
+{
+
+	lockdep_assert_held(&pci_bus_sem);
+	if (!dev->block_cfg_access)
+		pci_warn_once(dev, "unlocked secondary bus reset via: %pS\n",
+			      __builtin_return_address(0));
+	pcibios_reset_secondary_bus(dev);
+
+	return pci_bridge_wait_for_secondary_bus_locked(dev, "bus reset");
+}
+EXPORT_SYMBOL_GPL(pci_bridge_secondary_bus_reset_locked);
+
 static int pci_parent_bus_reset(struct pci_dev *dev, bool probe)
 {
 	struct pci_dev *pdev;
@@ -4975,29 +5007,74 @@ static int pci_parent_bus_reset(struct pci_dev *dev, bool probe)
 	return pci_bridge_secondary_bus_reset(dev->bus->self);
 }
 
-static int pci_reset_hotplug_slot(struct hotplug_slot *hotplug, bool probe)
+static struct hotplug_slot *pci_hotplug_reset_acquire(struct pci_slot *slot)
 {
-	int rc = -ENOTTY;
+	struct hotplug_slot *hotplug;
 
-	if (!hotplug || !try_module_get(hotplug->owner))
-		return rc;
-
-	if (hotplug->ops->reset_slot)
-		rc = hotplug->ops->reset_slot(hotplug, probe);
+	mutex_lock(&pci_slot_mutex);
+	hotplug = slot ? slot->hotplug : NULL;
+	if (hotplug) {
+		mutex_lock(&hotplug->reset_lock);
+		if (!try_module_get(hotplug->owner)) {
+			mutex_unlock(&hotplug->reset_lock);
+			hotplug = NULL;
+		}
+	}
+	mutex_unlock(&pci_slot_mutex);
+	return hotplug;
+}
 
+static void pci_hotplug_reset_release(struct hotplug_slot *hotplug)
+{
 	module_put(hotplug->owner);
+	mutex_unlock(&hotplug->reset_lock);
+}
 
+static int pci_reset_hotplug_slot_locked(struct hotplug_slot *hotplug,
+					 bool probe, bool bus_locked)
+{
+	if (!hotplug->ops->reset_slot)
+		return -ENOTTY;
+	return hotplug->ops->reset_slot(hotplug, probe, bus_locked);
+}
+
+static int pci_reset_hotplug_slot(struct pci_slot *slot, bool probe,
+				  bool bus_locked)
+{
+	struct hotplug_slot *hotplug;
+	int rc;
+
+	hotplug = pci_hotplug_reset_acquire(slot);
+	if (!hotplug)
+		return -ENOTTY;
+	rc = pci_reset_hotplug_slot_locked(hotplug, probe, bus_locked);
+	pci_hotplug_reset_release(hotplug);
 	return rc;
 }
 
 static int pci_dev_reset_slot_function(struct pci_dev *dev, bool probe)
 {
-	if (dev->subordinate || !dev->slot ||
-	    dev->dev_flags & PCI_DEV_FLAGS_NO_BUS_RESET ||
-	    (dev->multifunction && !dev->slot->per_func_slot))
-		return -ENOTTY;
+	struct pci_slot *slot;
+	int rc;
 
-	return pci_reset_hotplug_slot(dev->slot->hotplug, probe);
+	mutex_lock(&pci_slot_mutex);
+	slot = dev->slot;
+	if (slot)
+		kobject_get(&slot->kobj);
+	mutex_unlock(&pci_slot_mutex);
+	if (dev->subordinate || !slot ||
+	    dev->dev_flags & PCI_DEV_FLAGS_NO_BUS_RESET ||
+	    (dev->multifunction && !slot->per_func_slot)) {
+		rc = -ENOTTY;
+	} else {
+		rc = pci_reset_hotplug_slot(slot, probe, false);
+	}
+	if (slot) {
+		mutex_lock(&pci_slot_mutex);
+		kobject_put(&slot->kobj);
+		mutex_unlock(&pci_slot_mutex);
+	}
+	return rc;
 }
 
 static u16 cxl_port_dvsec(struct pci_dev *dev)
@@ -5617,21 +5694,32 @@ static void pci_slot_restore_locked(struct pci_slot *slot)
 
 static int pci_slot_reset(struct pci_slot *slot, bool probe)
 {
+	struct hotplug_slot *hotplug;
 	int rc;
 
-	if (!slot || !pci_slot_resettable(slot))
-		return -ENOTTY;
-
-	if (!probe)
+	if (!probe) {
+		if (!slot || !pci_slot_resettable(slot))
+			return -ENOTTY;
 		pci_slot_lock(slot);
-
-	might_sleep();
-
-	rc = pci_reset_hotplug_slot(slot->hotplug, probe);
-
-	if (!probe)
+		might_sleep();
+		rc = pci_reset_hotplug_slot(slot, false, false);
 		pci_slot_unlock(slot);
+		return rc;
+	}
 
+	hotplug = pci_hotplug_reset_acquire(slot);
+	if (!hotplug)
+		return -ENOTTY;
+	down_read(&pci_bus_sem);
+	if (!pci_slot_resettable(slot)) {
+		rc = -ENOTTY;
+		goto out;
+	}
+	might_sleep();
+	rc = pci_reset_hotplug_slot_locked(hotplug, true, false);
+out:
+	up_read(&pci_bus_sem);
+	pci_hotplug_reset_release(hotplug);
 	return rc;
 }
 
@@ -5730,7 +5818,7 @@ static int pci_try_reset_slot(struct pci_slot *slot)
 	if (pci_slot_trylock(slot)) {
 		pci_slot_save_and_disable_locked(slot);
 		might_sleep();
-		rc = pci_reset_hotplug_slot(slot->hotplug, PCI_RESET_DO_RESET);
+		rc = pci_reset_hotplug_slot(slot, PCI_RESET_DO_RESET, false);
 		pci_slot_restore_locked(slot);
 		pci_slot_unlock(slot);
 	} else
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 97060012eb7f..cfb110832baf 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -243,6 +243,7 @@ int pci_mmap_fits(struct pci_dev *pdev, int resno, struct vm_area_struct *vmai,
 bool pci_reset_supported(struct pci_dev *dev);
 void pci_init_reset_methods(struct pci_dev *dev);
 int pci_bridge_secondary_bus_reset(struct pci_dev *dev);
+int pci_bridge_secondary_bus_reset_locked(struct pci_dev *dev);
 int pci_bus_error_reset(struct pci_dev *dev);
 int pci_bus_error_reset_locked(struct pci_dev *dev);
 int pci_try_reset_bridge(struct pci_dev *bridge);
diff --git a/include/linux/pci_hotplug.h b/include/linux/pci_hotplug.h
index ddf79641917f..ab2301815e42 100644
--- a/include/linux/pci_hotplug.h
+++ b/include/linux/pci_hotplug.h
@@ -29,6 +29,7 @@
  * @reset_slot: Optional interface to allow override of a bus reset for the
  *	slot for cases where a secondary bus reset can result in spurious
  *	hotplug events or where a slot can be reset independent of the bus.
+ *	If @bus_locked is true, the caller holds pci_bus_sem for reading.
  *
  * The table of function pointers that is passed to the hotplug pci core by a
  * hotplug pci driver.  These functions are called by the hotplug pci core when
@@ -44,7 +45,8 @@ struct hotplug_slot_ops {
 	int (*get_attention_status)	(struct hotplug_slot *slot, u8 *value);
 	int (*get_latch_status)		(struct hotplug_slot *slot, u8 *value);
 	int (*get_adapter_status)	(struct hotplug_slot *slot, u8 *value);
-	int (*reset_slot)		(struct hotplug_slot *slot, bool probe);
+	int (*reset_slot)(struct hotplug_slot *slot, bool probe,
+			  bool bus_locked);
 };
 
 /**
@@ -56,6 +58,7 @@ struct hotplug_slot_ops {
  */
 struct hotplug_slot {
 	const struct hotplug_slot_ops	*ops;
+	struct mutex reset_lock;
 
 	/* Variables below this are for use only by the hotplug pci core. */
 	struct pci_slot			*pci_slot;
-- 
2.47.3


