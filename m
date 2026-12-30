Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F9D606A683
	for <linuxppc-dev@archiver.kernel.org>; Wed, 30 Dec 2026 09:03:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=dDR8W9FA
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzkcp2F9Lz3bfP;
	Wed, 30 Dec 2026 20:03:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.30.111
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798621386;
	cv=none; b=no5Bf2qMTAltw8+00XEHIoMTWKkhnE8jmafytvE0APyNxgLUStaJA2BVwzE+fynxSeZcgLIWvocqWCDr9NJ5RrjxAVhe1PtwuLK/cC40rYqv/SxSiK4spmP5mj6GgcDnRQ1txFjjKTf0XF6YyQ7+oFI/H3avFNJSxUOzG/HbuLNIfzG5wW7CBoh8t8ZCUfDnZXVMK8iKnRQj2SA1WVWu9m5ZCMGYbFyLx5S7eMUyPuXkBgn2gqiUe6UCEtWNL5KY15y/SetPdg+8+49xu5iTagwmwuBHD69P26NMWk4KjKqBRsweGcbvckgeQwl94mzdqvLNiQd8cjJ7KYeE6nol7g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798621386; c=relaxed/relaxed;
	bh=hIkMdYxHaFALV0gIN1m2FHvoa+YVwVxSgQCI2KKaGEQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=RDpLeb8uIqbMXo3Xo6d0B+GQSp+vH1xYEff+VkF9S7GwMe3VDVKYxx2ykHkXJUAEV4SjR4Qs9Ofz7usdnw8Qsweonry86Fz1Qhmnj+t+FtIbeXTtYUosnD073ttqCrKIG7RFBSQ+iN0WSfjoGZIP1BjHzaqEm1BqT1mEqIXgx701FnKs5dGDyPdYx+IbvHBfQnqlhGWDeh07R6zDP4nOEc+k5+7HU/+2dXSim4A6g3OAxDlhuyI5auepTegrIM2AQKrkHMfE4GjJ4bKLU1bvctS/eqYt/bWYUcB/qLPGbJ+LsvmSYmIo3BEBEp/wpHpDyENZ/l96mbLrJ3A45RN2UQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com; dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=dDR8W9FA; dkim-atps=neutral; spf=pass (client-ip=115.124.30.111; helo=out30-111.freemail.mail.aliyun.com; envelope-from=jiangtianfeng@linux.alibaba.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.alibaba.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=dDR8W9FA;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.alibaba.com (client-ip=115.124.30.111; helo=out30-111.freemail.mail.aliyun.com; envelope-from=jiangtianfeng@linux.alibaba.com; receiver=lists.ozlabs.org)
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzkcl0XsPz3bbx
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 30 Dec 2026 20:03:01 +1100 (AEDT)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798621377; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=hIkMdYxHaFALV0gIN1m2FHvoa+YVwVxSgQCI2KKaGEQ=;
	b=dDR8W9FAbsh6YaKhkI8a6k1mOzigwYO8eijRkuDk7SbaVOYvstcVfcg/dkEijb4rRLOx9U6z30WLYE2ex5vmndgEKjK5Lbh6JNlANN2LvZvYhk3lyGE7FtJRh92IqCf+quUcf/+riRAsVFssnj/Ci/z7DEzxm7PNokKD93kChSo=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R341e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065140142;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=37;SR=0;TI=SMTPD_---0XJ4xfMB_1798621372;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XJ4xfMB_1798621372 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 17:02:53 +0800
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
Subject: [PATCH v4 3/9] PCI: Serialize hotplug resets and add locked bus wait
Date: Wed, 30 Dec 2026 17:02:28 +0800
Message-ID: <b73ab9ba9cd7aac953ab50dd2ebb8f4b9397b369.1798619407.git.jiangtianfeng@linux.alibaba.com>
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
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hotplug slot destruction can clear the callback and free driver state
while a reset is probing or executing. Keep reset_lock in the
kobject-managed PCI slot, retain the module and callback under
pci_slot_mutex, and hold them until the callback completes.

Split secondary-bus waiting, power-up and link retraining into locked and
public variants so paths that already hold pci_bus_sem do not recursively
acquire it. Cover target-speed changes and retrain rollback, and return
-EAGAIN on hotplug lock contention where waiting could invert the lock
order.

Pass the lock context through hotplug reset callbacks and update all
in-tree implementations atomically.

Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/pci/hotplug/pci_hotplug_core.c |   9 +-
 drivers/pci/hotplug/pciehp.h           |   6 +-
 drivers/pci/hotplug/pciehp_ctrl.c      |   2 +-
 drivers/pci/hotplug/pciehp_hpc.c       |  19 ++-
 drivers/pci/hotplug/pciehp_pci.c       |  30 +++-
 drivers/pci/hotplug/pnv_php.c          |  12 +-
 drivers/pci/hotplug/s390_pci_hpc.c     |   3 +-
 drivers/pci/pci.c                      | 216 ++++++++++++++++++++-----
 drivers/pci/pci.h                      |   8 +
 drivers/pci/pcie/bwctrl.c              |  33 +++-
 drivers/pci/quirks.c                   |  30 +++-
 drivers/pci/slot.c                     |   6 +
 include/linux/pci.h                    |  10 ++
 include/linux/pci_hotplug.h            |   4 +-
 14 files changed, 312 insertions(+), 76 deletions(-)

diff --git a/drivers/pci/hotplug/pci_hotplug_core.c b/drivers/pci/hotplug/pci_hotplug_core.c
index fadcf98a8a66..a0c9ae194f10 100644
--- a/drivers/pci/hotplug/pci_hotplug_core.c
+++ b/drivers/pci/hotplug/pci_hotplug_core.c
@@ -405,8 +405,6 @@ int __pci_hp_initialize(struct hotplug_slot *slot, struct pci_bus *bus,
 	if (IS_ERR(pci_slot))
 		return PTR_ERR(pci_slot);
 
-	slot->pci_slot = pci_slot;
-	pci_slot->hotplug = slot;
 	return 0;
 }
 EXPORT_SYMBOL_GPL(__pci_hp_initialize);
@@ -480,10 +478,15 @@ EXPORT_SYMBOL_GPL(pci_hp_del);
  */
 void pci_hp_destroy(struct hotplug_slot *slot)
 {
-	struct pci_slot *pci_slot = slot->pci_slot;
+	struct pci_slot *pci_slot;
 
+	pci_slot = slot->pci_slot;
+	mutex_lock(&pci_slot->reset_lock);
+	mutex_lock(&pci_slot_mutex);
 	slot->pci_slot = NULL;
 	pci_slot->hotplug = NULL;
+	mutex_unlock(&pci_slot_mutex);
+	mutex_unlock(&pci_slot->reset_lock);
 	pci_destroy_slot(pci_slot);
 }
 EXPORT_SYMBOL_GPL(pci_hp_destroy);
diff --git a/drivers/pci/hotplug/pciehp.h b/drivers/pci/hotplug/pciehp.h
index debc79b0adfb..e8f9005d039e 100644
--- a/drivers/pci/hotplug/pciehp.h
+++ b/drivers/pci/hotplug/pciehp.h
@@ -185,14 +185,16 @@ void pciehp_get_latch_status(struct controller *ctrl, u8 *status);
 int pciehp_query_power_fault(struct controller *ctrl);
 int pciehp_card_present(struct controller *ctrl);
 int pciehp_card_present_or_link_active(struct controller *ctrl);
-int pciehp_check_link_status(struct controller *ctrl);
+int pciehp_check_link_status(struct controller *ctrl, bool clear_events);
 int pciehp_check_link_active(struct controller *ctrl);
 bool pciehp_device_replaced(struct controller *ctrl);
 void pciehp_release_ctrl(struct controller *ctrl);
 
+void pciehp_lock_rescan_remove(struct controller *ctrl);
 int pciehp_sysfs_enable_slot(struct hotplug_slot *hotplug_slot);
 int pciehp_sysfs_disable_slot(struct hotplug_slot *hotplug_slot);
-int pciehp_reset_slot(struct hotplug_slot *hotplug_slot, bool probe);
+int pciehp_reset_slot(struct hotplug_slot *hotplug_slot, bool probe,
+		      bool bus_locked);
 int pciehp_get_attention_status(struct hotplug_slot *hotplug_slot, u8 *status);
 int pciehp_set_raw_indicator_status(struct hotplug_slot *h_slot, u8 status);
 int pciehp_get_raw_indicator_status(struct hotplug_slot *h_slot, u8 *status);
diff --git a/drivers/pci/hotplug/pciehp_ctrl.c b/drivers/pci/hotplug/pciehp_ctrl.c
index 7805f697a02c..d5e4b7fec79d 100644
--- a/drivers/pci/hotplug/pciehp_ctrl.c
+++ b/drivers/pci/hotplug/pciehp_ctrl.c
@@ -75,7 +75,7 @@ static int board_added(struct controller *ctrl)
 			      INDICATOR_NOOP);
 
 	/* Check link training status */
-	retval = pciehp_check_link_status(ctrl);
+	retval = pciehp_check_link_status(ctrl, true);
 	if (retval)
 		goto err_exit;
 
diff --git a/drivers/pci/hotplug/pciehp_hpc.c b/drivers/pci/hotplug/pciehp_hpc.c
index 4c62140a3cb4..5fa1f53fd259 100644
--- a/drivers/pci/hotplug/pciehp_hpc.c
+++ b/drivers/pci/hotplug/pciehp_hpc.c
@@ -288,7 +288,7 @@ static void pcie_wait_for_presence(struct pci_dev *pdev)
 	} while (timeout > 0);
 }
 
-int pciehp_check_link_status(struct controller *ctrl)
+int pciehp_check_link_status(struct controller *ctrl, bool clear_events)
 {
 	struct pci_dev *pdev = ctrl_dev(ctrl);
 	bool found;
@@ -306,7 +306,7 @@ int pciehp_check_link_status(struct controller *ctrl)
 					PCI_DEVFN(0, 0));
 
 	/* ignore link or presence changes up to this point */
-	if (found)
+	if (found && clear_events)
 		atomic_and(~(PCI_EXP_SLTSTA_DLLSC | PCI_EXP_SLTSTA_PDC),
 			   &ctrl->pending_events);
 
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
@@ -945,11 +946,17 @@ int pciehp_reset_slot(struct hotplug_slot *hotplug_slot, bool probe)
 	if (probe)
 		return 0;
 
-	down_write_nested(&ctrl->reset_lock, ctrl->depth);
+	if (bus_locked && !down_write_trylock(&ctrl->reset_lock))
+		return -EAGAIN;
+	if (!bus_locked)
+		down_write_nested(&ctrl->reset_lock, ctrl->depth);
 
 	pci_hp_ignore_link_change(pdev);
 
-	rc = pci_bridge_secondary_bus_reset(ctrl->pcie->port);
+	if (bus_locked)
+		rc = pci_bridge_secondary_bus_reset_locked(ctrl->pcie->port);
+	else
+		rc = pci_bridge_secondary_bus_reset(ctrl->pcie->port);
 
 	pci_hp_unignore_link_change(pdev);
 
@@ -1121,4 +1128,4 @@ DECLARE_PCI_FIXUP_CLASS_EARLY(PCI_VENDOR_ID_QCOM, 0x0400,
 DECLARE_PCI_FIXUP_CLASS_EARLY(PCI_VENDOR_ID_QCOM, 0x0401,
 			      PCI_CLASS_BRIDGE_PCI, 8, quirk_cmd_compl);
 DECLARE_PCI_FIXUP_CLASS_EARLY(PCI_VENDOR_ID_HXT, 0x0401,
-			      PCI_CLASS_BRIDGE_PCI, 8, quirk_cmd_compl);
+			      PCI_CLASS_BRIDGE_PCI, 8, quirk_cmd_compl);
\ No newline at end of file
diff --git a/drivers/pci/hotplug/pciehp_pci.c b/drivers/pci/hotplug/pciehp_pci.c
index 65e50bee1a8c..5d72bc8eb0f1 100644
--- a/drivers/pci/hotplug/pciehp_pci.c
+++ b/drivers/pci/hotplug/pciehp_pci.c
@@ -21,6 +21,14 @@
 #include "../pci.h"
 #include "pciehp.h"
 
+void pciehp_lock_rescan_remove(struct controller *ctrl)
+{
+	/* Wait for the rescan lock without holding reset_lock. */
+	up_read(&ctrl->reset_lock);
+	pci_lock_rescan_remove();
+	down_read_nested(&ctrl->reset_lock, ctrl->depth);
+}
+
 /**
  * pciehp_configure_device() - enumerate PCI devices below a hotplug bridge
  * @ctrl: PCIe hotplug controller
@@ -33,11 +41,22 @@ int pciehp_configure_device(struct controller *ctrl)
 {
 	struct pci_dev *dev;
 	struct pci_dev *bridge = ctrl->pcie->port;
-	struct pci_bus *parent = bridge->subordinate;
+	struct pci_bus *parent;
 	int num, ret = 0;
 
-	pci_lock_rescan_remove();
+	pciehp_lock_rescan_remove(ctrl);
 
+	/* Preserve hotplug events that arrived during the lock handoff. */
+	ret = pciehp_check_link_status(ctrl, false);
+	if (ret)
+		goto out;
+	if (ctrl->power_fault_detected || pciehp_query_power_fault(ctrl)) {
+		ctrl_err(ctrl, "Slot(%s): Power fault\n", slot_name(ctrl));
+		ret = -EIO;
+		goto out;
+	}
+
+	parent = bridge->subordinate;
 	dev = pci_get_slot(parent, PCI_DEVFN(0, 0));
 	if (dev) {
 		/*
@@ -95,17 +114,18 @@ int pciehp_configure_device(struct controller *ctrl)
 void pciehp_unconfigure_device(struct controller *ctrl, bool presence)
 {
 	struct pci_dev *dev, *temp;
-	struct pci_bus *parent = ctrl->pcie->port->subordinate;
+	struct pci_bus *parent;
 	u16 command;
 
+	pciehp_lock_rescan_remove(ctrl);
+	parent = ctrl->pcie->port->subordinate;
+
 	ctrl_dbg(ctrl, "%s: domain:bus:dev = %04x:%02x:00\n",
 		 __func__, pci_domain_nr(parent), parent->number);
 
 	if (!presence)
 		pci_walk_bus(parent, pci_dev_set_disconnected, NULL);
 
-	pci_lock_rescan_remove();
-
 	/*
 	 * Stopping an SR-IOV PF device removes all the associated VFs,
 	 * which will update the bus->devices list and confuse the
diff --git a/drivers/pci/hotplug/pnv_php.c b/drivers/pci/hotplug/pnv_php.c
index 37299d59f906..e6622a058607 100644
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
@@ -631,13 +634,16 @@ static int pnv_php_reset_slot(struct hotplug_slot *slot, bool probe)
 	 * reset_slot() if we have a bridge device (for now...)
 	 */
 	if (probe)
-		return !bridge;
+		return bridge ? 0 : -ENOTTY;
 
 	/* mask our interrupt while resetting the bridge */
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
index 8cfa8003565c..e4843c43cb0f 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -1225,7 +1225,8 @@ void pci_resume_bus(struct pci_bus *bus)
 		pci_walk_bus(bus, pci_resume_one, NULL);
 }
 
-static int pci_dev_wait(struct pci_dev *dev, char *reset_type, int timeout)
+static int pci_dev_wait(struct pci_dev *dev, char *reset_type, int timeout,
+			bool bus_locked)
 {
 	int delay = 1;
 	bool retrain = false;
@@ -1292,7 +1293,12 @@ static int pci_dev_wait(struct pci_dev *dev, char *reset_type, int timeout)
 		if (delay > PCI_RESET_WAIT) {
 			if (retrain) {
 				retrain = false;
-				if (pcie_failed_link_retrain(bridge) == 0) {
+				if (bus_locked) {
+					if (pcie_failed_link_retrain_locked(bridge) == 0) {
+						delay = 1;
+						continue;
+					}
+				} else if (pcie_failed_link_retrain(bridge) == 0) {
 					delay = 1;
 					continue;
 				}
@@ -1315,9 +1321,15 @@ static int pci_dev_wait(struct pci_dev *dev, char *reset_type, int timeout)
 	return 0;
 }
 
+static int pci_dev_wait_locked(struct pci_dev *dev, char *reset_type, int timeout)
+{
+	return pci_dev_wait(dev, reset_type, timeout, true);
+}
+
 /**
- * pci_power_up - Put the given device into D0
+ * __pci_power_up - Put the given device into D0
  * @dev: PCI device to power up
+ * @bus_locked: Caller holds pci_bus_sem for reading
  *
  * On success, return 0 or 1, depending on whether or not it is necessary to
  * restore the device's BARs subsequently (1 is returned in that case).
@@ -1326,7 +1338,7 @@ static int pci_dev_wait(struct pci_dev *dev, char *reset_type, int timeout)
  * lacks a Power Management Capability, even if the platform was able to
  * put the device in D0 via non-PCI means.
  */
-int pci_power_up(struct pci_dev *dev)
+static int __pci_power_up(struct pci_dev *dev, bool bus_locked)
 {
 	bool need_restore;
 	pci_power_t state;
@@ -1386,8 +1398,14 @@ int pci_power_up(struct pci_dev *dev)
 	if (state == PCI_D3hot) {
 		pci_dev_d3_sleep(dev);
 		if (!(pmcsr & PCI_PM_CTRL_NO_SOFT_RESET)) {
-			ret = pci_dev_wait(dev, "power up D3hot->D0uninitialized",
-					   PCIE_RESET_READY_POLL_MS);
+			if (bus_locked)
+				ret = pci_dev_wait_locked(dev,
+					"power up D3hot->D0uninitialized",
+					PCIE_RESET_READY_POLL_MS);
+			else
+				ret = pci_dev_wait(dev,
+					"power up D3hot->D0uninitialized",
+					PCIE_RESET_READY_POLL_MS, false);
 			if (ret) {
 				dev->current_state = PCI_D3cold;
 				return -EIO;
@@ -1405,6 +1423,16 @@ int pci_power_up(struct pci_dev *dev)
 	return 0;
 }
 
+int pci_power_up(struct pci_dev *dev)
+{
+	return __pci_power_up(dev, false);
+}
+
+int pci_power_up_locked(struct pci_dev *dev)
+{
+	return __pci_power_up(dev, true);
+}
+
 /**
  * pci_set_full_power_state - Put a PCI device into D0 and update its state
  * @dev: PCI device to power up
@@ -1423,7 +1451,7 @@ static int pci_set_full_power_state(struct pci_dev *dev, bool locked)
 	u16 pmcsr;
 	int ret;
 
-	ret = pci_power_up(dev);
+	ret = __pci_power_up(dev, locked);
 	if (ret < 0) {
 		if (dev->current_state == PCI_D0)
 			return 0;
@@ -4467,7 +4495,7 @@ int pcie_flr(struct pci_dev *dev)
 	 */
 	msleep(100);
 
-	ret = pci_dev_wait(dev, "FLR", PCIE_RESET_READY_POLL_MS);
+	ret = pci_dev_wait(dev, "FLR", PCIE_RESET_READY_POLL_MS, false);
 done:
 	pci_dev_reset_iommu_done(dev);
 	return ret;
@@ -4545,7 +4573,7 @@ static int pci_af_flr(struct pci_dev *dev, bool probe)
 	 */
 	msleep(100);
 
-	ret = pci_dev_wait(dev, "AF_FLR", PCIE_RESET_READY_POLL_MS);
+	ret = pci_dev_wait(dev, "AF_FLR", PCIE_RESET_READY_POLL_MS, false);
 done:
 	pci_dev_reset_iommu_done(dev);
 	return ret;
@@ -4600,7 +4628,7 @@ static int pci_pm_reset(struct pci_dev *dev, bool probe)
 	pci_write_config_word(dev, dev->pm_cap + PCI_PM_CTRL, csr);
 	pci_dev_d3_sleep(dev);
 
-	ret = pci_dev_wait(dev, "PM D3hot->D0", PCIE_RESET_READY_POLL_MS);
+	ret = pci_dev_wait(dev, "PM D3hot->D0", PCIE_RESET_READY_POLL_MS, false);
 	pci_dev_reset_iommu_done(dev);
 	return ret;
 }
@@ -4705,11 +4733,12 @@ int pcie_retrain_link(struct pci_dev *pdev, bool use_lt)
  * @pdev: Bridge device
  * @active: waiting for active or inactive?
  * @delay: Delay to wait after link has become active (in ms)
+ * @bus_locked: Caller holds pci_bus_sem for reading
  *
  * Use this to wait till link becomes active or inactive.
  */
 static bool pcie_wait_for_link_delay(struct pci_dev *pdev, bool active,
-				     int delay)
+				     int delay, bool bus_locked)
 {
 	int rc;
 
@@ -4735,8 +4764,12 @@ static bool pcie_wait_for_link_delay(struct pci_dev *pdev, bool active,
 		msleep(20);
 	rc = pcie_wait_for_link_status(pdev, false, active);
 	if (active) {
-		if (rc)
-			rc = pcie_failed_link_retrain(pdev);
+		if (rc) {
+			if (bus_locked)
+				rc = pcie_failed_link_retrain_locked(pdev);
+			else
+				rc = pcie_failed_link_retrain(pdev);
+		}
 		if (rc)
 			return false;
 
@@ -4750,6 +4783,12 @@ static bool pcie_wait_for_link_delay(struct pci_dev *pdev, bool active,
 	return true;
 }
 
+static bool pcie_wait_for_link_delay_locked(struct pci_dev *pdev, bool active,
+					    int delay)
+{
+	return pcie_wait_for_link_delay(pdev, active, delay, true);
+}
+
 /**
  * pcie_wait_for_link - Wait until link is active or inactive
  * @pdev: Bridge device
@@ -4759,7 +4798,7 @@ static bool pcie_wait_for_link_delay(struct pci_dev *pdev, bool active,
  */
 bool pcie_wait_for_link(struct pci_dev *pdev, bool active)
 {
-	return pcie_wait_for_link_delay(pdev, active, 100);
+	return pcie_wait_for_link_delay(pdev, active, 100, false);
 }
 
 /*
@@ -4788,9 +4827,10 @@ static int pci_bus_max_d3cold_delay(const struct pci_bus *bus)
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
@@ -4803,7 +4843,9 @@ static int pci_bus_max_d3cold_delay(const struct pci_bus *bus)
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
@@ -4814,7 +4856,8 @@ int pci_bridge_wait_for_secondary_bus(struct pci_dev *dev, char *reset_type)
 	if (!pci_is_bridge(dev))
 		return 0;
 
-	down_read(&pci_bus_sem);
+	if (!bus_locked)
+		down_read(&pci_bus_sem);
 
 	/*
 	 * We only deal with devices that are present currently on the bus.
@@ -4823,20 +4866,23 @@ int pci_bridge_wait_for_secondary_bus(struct pci_dev *dev, char *reset_type)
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
@@ -4872,7 +4918,7 @@ int pci_bridge_wait_for_secondary_bus(struct pci_dev *dev, char *reset_type)
 		pci_dbg(dev, "waiting %d ms for downstream link\n", delay);
 		msleep(delay);
 
-		if (!pci_dev_wait(child, reset_type, PCI_RESET_WAIT - delay))
+		if (!pci_dev_wait(child, reset_type, PCI_RESET_WAIT - delay, bus_locked))
 			return 0;
 
 		/*
@@ -4888,19 +4934,36 @@ int pci_bridge_wait_for_secondary_bus(struct pci_dev *dev, char *reset_type)
 			return -ENOTTY;
 
 		return pci_dev_wait(child, reset_type,
-				    PCIE_RESET_READY_POLL_MS - PCI_RESET_WAIT);
+				    PCIE_RESET_READY_POLL_MS - PCI_RESET_WAIT, bus_locked);
 	}
 
 	pci_dbg(dev, "waiting %d ms for downstream link, after activation\n",
 		delay);
-	if (!pcie_wait_for_link_delay(dev, true, delay)) {
-		/* Did not train, no need to wait any further */
+	if (bus_locked) {
+		if (!pcie_wait_for_link_delay_locked(dev, true, delay)) {
+			/* Did not train, no need to wait any further */
+			pci_info(dev, "Data Link Layer Link Active not set in %d msec\n", delay);
+			return -ENOTTY;
+		}
+	} else if (!pcie_wait_for_link_delay(dev, true, delay, false)) {
 		pci_info(dev, "Data Link Layer Link Active not set in %d msec\n", delay);
 		return -ENOTTY;
 	}
 
 	return pci_dev_wait(child, reset_type,
-			    PCIE_RESET_READY_POLL_MS - delay);
+			    PCIE_RESET_READY_POLL_MS - delay, bus_locked);
+}
+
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
 }
 
 void pci_reset_secondary_bus(struct pci_dev *dev)
@@ -4957,6 +5020,19 @@ int pci_bridge_secondary_bus_reset(struct pci_dev *dev)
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
@@ -4975,18 +5051,61 @@ static int pci_parent_bus_reset(struct pci_dev *dev, bool probe)
 	return pci_bridge_secondary_bus_reset(dev->bus->self);
 }
 
-static int pci_reset_hotplug_slot(struct hotplug_slot *hotplug, bool probe)
+static struct hotplug_slot *pci_hotplug_reset_acquire(struct pci_slot *slot)
 {
-	int rc = -ENOTTY;
+	struct hotplug_slot *hotplug;
 
-	if (!hotplug || !try_module_get(hotplug->owner))
-		return rc;
+	mutex_lock(&pci_slot_mutex);
+	if (slot && !kobject_get_unless_zero(&slot->kobj))
+		slot = NULL;
+	mutex_unlock(&pci_slot_mutex);
+	if (!slot)
+		return NULL;
+
+	mutex_lock(&slot->reset_lock);
+	mutex_lock(&pci_slot_mutex);
+	hotplug = slot->hotplug;
+	if (hotplug && try_module_get(hotplug->owner)) {
+		mutex_unlock(&pci_slot_mutex);
+		return hotplug;
+	}
+
+	mutex_unlock(&slot->reset_lock);
+	kobject_put(&slot->kobj);
+	mutex_unlock(&pci_slot_mutex);
+	return NULL;
+}
 
-	if (hotplug->ops->reset_slot)
-		rc = hotplug->ops->reset_slot(hotplug, probe);
+static void pci_hotplug_reset_release(struct hotplug_slot *hotplug)
+{
+	struct pci_slot *slot = hotplug->pci_slot;
 
 	module_put(hotplug->owner);
+	mutex_unlock(&slot->reset_lock);
+	mutex_lock(&pci_slot_mutex);
+	kobject_put(&slot->kobj);
+	mutex_unlock(&pci_slot_mutex);
+}
+
+static int pci_reset_hotplug_slot_locked(struct hotplug_slot *hotplug,
+					 bool probe, bool bus_locked)
+{
+	if (!hotplug->ops->reset_slot)
+		return -ENOTTY;
+	return hotplug->ops->reset_slot(hotplug, probe, bus_locked);
+}
 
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
 
@@ -5005,7 +5124,7 @@ static int pci_dev_reset_slot_function(struct pci_dev *dev, bool probe)
 	    (dev->multifunction && !slot->per_func_slot)) {
 		rc = -ENOTTY;
 	} else {
-		rc = pci_reset_hotplug_slot(slot->hotplug, probe);
+		rc = pci_reset_hotplug_slot(slot, probe, false);
 	}
 	if (slot) {
 		mutex_lock(&pci_slot_mutex);
@@ -5632,21 +5751,32 @@ static void pci_slot_restore_locked(struct pci_slot *slot)
 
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
 
@@ -5735,7 +5865,7 @@ static int pci_try_reset_slot(struct pci_slot *slot)
 	if (pci_slot_trylock(slot)) {
 		pci_slot_save_and_disable_locked(slot);
 		might_sleep();
-		rc = pci_reset_hotplug_slot(slot->hotplug, PCI_RESET_DO_RESET);
+		rc = pci_reset_hotplug_slot(slot, PCI_RESET_DO_RESET, false);
 		pci_slot_restore_locked(slot);
 		pci_slot_unlock(slot);
 	} else
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 97060012eb7f..382c7c8bbecc 100644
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
@@ -275,6 +276,7 @@ struct pci_cap_saved_state *pci_find_saved_ext_cap(struct pci_dev *dev,
 void pci_update_current_state(struct pci_dev *dev, pci_power_t state);
 void pci_refresh_power_state(struct pci_dev *dev);
 int pci_power_up(struct pci_dev *dev);
+int pci_power_up_locked(struct pci_dev *dev);
 void pci_disable_enabled_device(struct pci_dev *dev);
 int pci_finish_runtime_suspend(struct pci_dev *dev);
 void pcie_clear_device_status(struct pci_dev *dev);
@@ -1106,6 +1108,7 @@ int pci_dev_specific_enable_acs(struct pci_dev *dev);
 int pci_dev_specific_disable_acs_redir(struct pci_dev *dev);
 void pci_disable_broken_acs_cap(struct pci_dev *pdev);
 int pcie_failed_link_retrain(struct pci_dev *dev);
+int pcie_failed_link_retrain_locked(struct pci_dev *dev);
 #else
 static inline int pci_dev_specific_acs_enabled(struct pci_dev *dev,
 					       u16 acs_flags)
@@ -1125,6 +1128,11 @@ static inline int pcie_failed_link_retrain(struct pci_dev *dev)
 {
 	return -ENOTTY;
 }
+
+static inline int pcie_failed_link_retrain_locked(struct pci_dev *dev)
+{
+	return -ENOTTY;
+}
 #endif
 
 /* PCI error reporting and recovery */
diff --git a/drivers/pci/pcie/bwctrl.c b/drivers/pci/pcie/bwctrl.c
index 3b1122461ffd..d1506c1062f4 100644
--- a/drivers/pci/pcie/bwctrl.c
+++ b/drivers/pci/pcie/bwctrl.c
@@ -57,13 +57,16 @@ static inline u16 pcie_supported_speeds2target_speed(u8 supported_speeds)
  * pcie_bwctrl_select_speed - Select Target Link Speed
  * @port:	PCIe Port
  * @speed_req:	Requested PCIe Link Speed
+ * @bus_locked:	Caller holds pci_bus_sem for reading
  *
  * Select Target Link Speed by take into account Supported Link Speeds of
  * both the Root Port and the Endpoint.
  *
  * Return: Target Link Speed (1=2.5GT/s, 2=5GT/s, 3=8GT/s, etc.)
  */
-static u16 pcie_bwctrl_select_speed(struct pci_dev *port, enum pci_bus_speed speed_req)
+static u16 pcie_bwctrl_select_speed(struct pci_dev *port,
+				    enum pci_bus_speed speed_req,
+				    bool bus_locked)
 {
 	struct pci_bus *bus = port->subordinate;
 	u8 desired_speeds, supported_speeds;
@@ -74,11 +77,13 @@ static u16 pcie_bwctrl_select_speed(struct pci_dev *port, enum pci_bus_speed spe
 
 	supported_speeds = port->supported_speeds;
 	if (bus) {
-		down_read(&pci_bus_sem);
+		if (!bus_locked)
+			down_read(&pci_bus_sem);
 		dev = list_first_entry_or_null(&bus->devices, struct pci_dev, bus_list);
 		if (dev)
 			supported_speeds &= dev->supported_speeds;
-		up_read(&pci_bus_sem);
+		if (!bus_locked)
+			up_read(&pci_bus_sem);
 	}
 	if (!supported_speeds)
 		supported_speeds = PCI_EXP_LNKCAP2_SLS_2_5GB;
@@ -99,10 +104,11 @@ static int pcie_bwctrl_change_speed(struct pci_dev *port, u16 target_speed, bool
 }
 
 /**
- * pcie_set_target_speed - Set downstream Link Speed for PCIe Port
+ * __pcie_set_target_speed - Set downstream Link Speed for PCIe Port
  * @port:	PCIe Port
  * @speed_req:	Requested PCIe Link Speed
  * @use_lt:	Wait for the LT or DLLLA bit to detect the end of link training
+ * @bus_locked:	Caller holds pci_bus_sem for reading
  *
  * Attempt to set PCIe Port Link Speed to @speed_req. @speed_req may be
  * adjusted downwards to the best speed supported by both the Port and PCIe
@@ -115,8 +121,9 @@ static int pcie_bwctrl_change_speed(struct pci_dev *port, u16 target_speed, bool
  * * -ETIMEDOUT	- changing Link Speed took too long
  * * -EAGAIN	- Link Speed was changed but @speed_req was not achieved
  */
-int pcie_set_target_speed(struct pci_dev *port, enum pci_bus_speed speed_req,
-			  bool use_lt)
+static int __pcie_set_target_speed(struct pci_dev *port,
+				   enum pci_bus_speed speed_req,
+				   bool use_lt, bool bus_locked)
 {
 	struct pci_bus *bus = port->subordinate;
 	u16 target_speed;
@@ -128,7 +135,7 @@ int pcie_set_target_speed(struct pci_dev *port, enum pci_bus_speed speed_req,
 	if (bus && bus->cur_bus_speed == speed_req)
 		return 0;
 
-	target_speed = pcie_bwctrl_select_speed(port, speed_req);
+	target_speed = pcie_bwctrl_select_speed(port, speed_req, bus_locked);
 
 	scoped_guard(rwsem_read, &pcie_bwctrl_setspeed_rwsem) {
 		struct pcie_bwctrl_data *data = port->link_bwctrl;
@@ -157,6 +164,18 @@ int pcie_set_target_speed(struct pci_dev *port, enum pci_bus_speed speed_req,
 	return ret;
 }
 
+int pcie_set_target_speed(struct pci_dev *port, enum pci_bus_speed speed_req,
+			  bool use_lt)
+{
+	return __pcie_set_target_speed(port, speed_req, use_lt, false);
+}
+
+int pcie_set_target_speed_locked(struct pci_dev *port,
+				 enum pci_bus_speed speed_req, bool use_lt)
+{
+	return __pcie_set_target_speed(port, speed_req, use_lt, true);
+}
+
 static void pcie_bwnotif_enable(struct pcie_device *srv)
 {
 	struct pci_dev *port = srv->port;
diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
index 4a02fc80755d..91107b2b0477 100644
--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -93,7 +93,7 @@ static bool pcie_lbms_seen(struct pci_dev *dev, u16 lnksta)
  * Return 0 if the link has been successfully retrained.  Return an error
  * if retraining was not needed or we attempted a retrain and it failed.
  */
-int pcie_failed_link_retrain(struct pci_dev *dev)
+static int __pcie_failed_link_retrain(struct pci_dev *dev, bool bus_locked)
 {
 	u16 lnksta, lnkctl2, oldlnkctl2;
 	enum pci_bus_speed speed_cap;
@@ -115,7 +115,11 @@ int pcie_failed_link_retrain(struct pci_dev *dev)
 		return ret;
 	} else if (pcie_lbms_seen(dev, lnksta)) {
 		pci_info(dev, "broken device, retraining non-functional downstream link at 2.5GT/s\n");
-		ret = pcie_set_target_speed(dev, PCIE_SPEED_2_5GT, false);
+		if (bus_locked)
+			ret = pcie_set_target_speed_locked(dev, PCIE_SPEED_2_5GT,
+							 false);
+		else
+			ret = pcie_set_target_speed(dev, PCIE_SPEED_2_5GT, false);
 		if (ret)
 			goto err;
 	}
@@ -123,7 +127,10 @@ int pcie_failed_link_retrain(struct pci_dev *dev)
 	pcie_capability_read_word(dev, PCI_EXP_LNKCTL2, &lnkctl2);
 	if ((lnkctl2 & PCI_EXP_LNKCTL2_TLS) == PCI_EXP_LNKCTL2_TLS_2_5GT) {
 		pci_info(dev, "removing 2.5GT/s downstream link speed restriction\n");
-		ret = pcie_set_target_speed(dev, speed_cap, false);
+		if (bus_locked)
+			ret = pcie_set_target_speed_locked(dev, speed_cap, false);
+		else
+			ret = pcie_set_target_speed(dev, speed_cap, false);
 		if (ret)
 			goto err;
 	}
@@ -131,10 +138,25 @@ int pcie_failed_link_retrain(struct pci_dev *dev)
 	return ret;
 err:
 	pci_info(dev, "retraining failed\n");
-	pcie_set_target_speed(dev, PCIE_LNKCTL2_TLS2SPEED(oldlnkctl2), true);
+	if (bus_locked)
+		pcie_set_target_speed_locked(dev,
+				PCIE_LNKCTL2_TLS2SPEED(oldlnkctl2), true);
+	else
+		pcie_set_target_speed(dev,
+				PCIE_LNKCTL2_TLS2SPEED(oldlnkctl2), true);
 	return ret;
 }
 
+int pcie_failed_link_retrain(struct pci_dev *dev)
+{
+	return __pcie_failed_link_retrain(dev, false);
+}
+
+int pcie_failed_link_retrain_locked(struct pci_dev *dev)
+{
+	return __pcie_failed_link_retrain(dev, true);
+}
+
 static ktime_t fixup_debug_start(struct pci_dev *dev,
 				 void (*fn)(struct pci_dev *dev))
 {
diff --git a/drivers/pci/slot.c b/drivers/pci/slot.c
index a07680a37eec..af22d7e4dbde 100644
--- a/drivers/pci/slot.c
+++ b/drivers/pci/slot.c
@@ -8,6 +8,7 @@
 #include <linux/kobject.h>
 #include <linux/slab.h>
 #include <linux/pci.h>
+#include <linux/pci_hotplug.h>
 #include <linux/err.h>
 #include "pci.h"
 
@@ -316,6 +317,7 @@ struct pci_slot *pci_create_slot(struct pci_bus *parent, int slot_nr,
 		goto err;
 	}
 
+	mutex_init(&slot->reset_lock);
 	slot->bus = pci_bus_get(parent);
 	slot->number = slot_nr;
 
@@ -350,6 +352,10 @@ struct pci_slot *pci_create_slot(struct pci_bus *parent, int slot_nr,
 		slot_nr, pci_slot_name(slot));
 
 out:
+	if (hotplug && !IS_ERR(slot)) {
+		hotplug->pci_slot = slot;
+		slot->hotplug = hotplug;
+	}
 	kfree(slot_name);
 	mutex_unlock(&pci_slot_mutex);
 	return slot;
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 307c7cb148da..afd4e1d965a8 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -89,6 +89,7 @@ struct pci_slot {
 	struct pci_bus		*bus;		/* Bus this slot is on */
 	struct list_head	list;		/* Node in list of slots */
 	struct hotplug_slot	*hotplug;	/* Hotplug info (move here) */
+	struct mutex		reset_lock;	/* Reset vs hotplug destruction */
 	u16			number;		/* Device nr, or PCI_SLOT_ALL_DEVICES */
 	unsigned int		per_func_slot:1; /* Allow per function slot */
 	struct kobject		kobj;
@@ -1932,6 +1933,8 @@ extern bool pcie_ports_dpc_native;
 
 int pcie_set_target_speed(struct pci_dev *port, enum pci_bus_speed speed_req,
 			  bool use_lt);
+int pcie_set_target_speed_locked(struct pci_dev *port,
+				 enum pci_bus_speed speed_req, bool use_lt);
 #else
 #define pcie_ports_disabled	true
 #define pcie_ports_native	false
@@ -1943,6 +1946,13 @@ static inline int pcie_set_target_speed(struct pci_dev *port,
 {
 	return -EOPNOTSUPP;
 }
+
+static inline int pcie_set_target_speed_locked(struct pci_dev *port,
+					       enum pci_bus_speed speed_req,
+					       bool use_lt)
+{
+	return -EOPNOTSUPP;
+}
 #endif
 
 #define PCIE_LINK_STATE_L0S		(BIT(0) | BIT(1)) /* Upstr/dwnstr L0s */
diff --git a/include/linux/pci_hotplug.h b/include/linux/pci_hotplug.h
index ddf79641917f..784e2a655fd1 100644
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
-- 
2.47.3


