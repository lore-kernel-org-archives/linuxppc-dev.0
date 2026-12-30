Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7718606A31F
	for <linuxppc-dev@archiver.kernel.org>; Wed, 30 Dec 2026 09:03:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=DCod+DIY
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzkd34Lqlz2ylm;
	Wed, 30 Dec 2026 20:03:19 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798621399;
	cv=none; b=HgA05hYi9imFXOsxITUp6XyoTHt8CFI9/QUBaCcKhmv0dWuRoFsFPLj4oocQM2zDHoJfVKLjrFt0I61rSgCGkpkYz++0G6l+BSz/ibibjGP1sPE3af4EXWMtfkfNki4lm7ea3A4C0nKzObFzlMndk+OtHSJL6z9jpY9dhy8KOOHM5c8ZwNvQdRiahZoiUtNRAfoQZQR6smscIkp6LIwMTaSBt5YH9rmAJsL0d/J2zo3n9awO7OkW8oJbFYmi+m2K32/krVLkj8ZHvFZEedpgcPYUj0G79n7wMEsX8Tx1kqkV1WE3XyVvp0qytLLCsYWEtIKJs12xC72axtt5L2D7nw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798621399; c=relaxed/relaxed;
	bh=L4mcS2Xj8Q0PfbOeH4IIr5fZRmXop4GxphvsbPPtfjU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=ia6uzudvG6ATqNwZ0D2Qzb47WBZXxvGZaN53y1p5c00ze3Z08xBRAlXEu1HbBJHD0+VetolqxjvDjvQliDRNowtBc1emvbla4GZT/vamloixlN8jmAT7NZ8ebDu2dXytguqYQBdIpvP+Xs8oggzamTDSTxYRnzmNo43BlBAV07fniVw7Wvqwk+jFuSuegXrdhhspJT4nbdSDE+TKFvdjHGuenF+gCoeIqmHg9g39+nq050+VC1lBeQdWZYLpH7ygcIwNwLVUfLuez/8EdaXOQYOtSSPUldNpg2fVoxWeHTJz5L8zUuwN/tchd78J74muz08Cb22MgtI+jqqDmChySQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com; dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=DCod+DIY; dkim-atps=neutral; spf=pass (client-ip=115.124.30.132; helo=out30-132.freemail.mail.aliyun.com; envelope-from=jiangtianfeng@linux.alibaba.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.alibaba.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=DCod+DIY;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.alibaba.com (client-ip=115.124.30.132; helo=out30-132.freemail.mail.aliyun.com; envelope-from=jiangtianfeng@linux.alibaba.com; receiver=lists.ozlabs.org)
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzkcz2PVVz2yQn
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 30 Dec 2026 20:03:15 +1100 (AEDT)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798621389; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=L4mcS2Xj8Q0PfbOeH4IIr5fZRmXop4GxphvsbPPtfjU=;
	b=DCod+DIYaPA8VgbViuu+6IEK/vYxWz3XxlFme078ypl08ut0tzlZhebWnHSUWxpwHk+WMPxNarVIrFV1HzyHyUacxtOEKTuXqlKf4zgGopBI01b5w5b0Fmq3OhZReb2piezZwH+zVSfYn3XrbmBqBm5K4oT8unXZbD4cxZATxuw=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033032031034;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=37;SR=0;TI=SMTPD_---0XJ4xfTv_1798621384;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XJ4xfTv_1798621384 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 17:03:05 +0800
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
Subject: [PATCH v4 9/9] PCI: KUnit: Test IOMMU-aware slot and bus resets
Date: Wed, 30 Dec 2026 17:02:34 +0800
Message-ID: <06ba2e16cedab3e191b757c8e8eb5d04ce80f591.1798619407.git.jiangtianfeng@linux.alibaba.com>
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

Add direct production-path coverage for reset scope and probe behavior,
IOMMU restore ordering, real shared groups and DMA aliases, SR-IOV and
virtual buses, placeholder slots, hotplug worker lifetime and multi-slot
reset and fallback behavior.

Exercise locked retraining and rollback with a queued writer, nested
reset completion across release/reprobe, and alias probing after a
sibling is blocked, including pre-attach deinit. Check recovery counters,
domain attachments, references, lock ownership and cleanup rather than
only return codes.

Guard lockdep-only assertions and retrain cases for their configurations,
and clean up real groups, allocations and static stubs on failure paths.

Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/iommu/iommu-priv.h         |   11 +
 drivers/iommu/iommu.c              |   85 ++
 drivers/pci/Kconfig                |   10 +
 drivers/pci/hotplug/pciehp_hpc.c   |    7 +-
 drivers/pci/pci.c                  |  122 +-
 drivers/pci/pci_kunit_group_test.c |  691 ++++++++++
 drivers/pci/pci_kunit_test.c       | 1941 ++++++++++++++++++++++++++++
 7 files changed, 2865 insertions(+), 2 deletions(-)
 create mode 100644 drivers/pci/pci_kunit_group_test.c
 create mode 100644 drivers/pci/pci_kunit_test.c

diff --git a/drivers/iommu/iommu-priv.h b/drivers/iommu/iommu-priv.h
index 81c5b5ce67ec..3ac03de05a2b 100644
--- a/drivers/iommu/iommu-priv.h
+++ b/drivers/iommu/iommu-priv.h
@@ -56,6 +56,17 @@ int iommu_replace_group_handle(struct iommu_group *group,
 			       struct iommu_domain *new_domain,
 			       struct iommu_attach_handle *handle);
 
+#ifdef CONFIG_PCI_KUNIT_TEST
+int pci_reset_test_setup_default_domain(struct iommu_group *group);
+unsigned int pci_reset_test_recovery_count(struct iommu_group *group);
+void pci_reset_test_group_cleanup(struct iommu_group *group);
+void pci_reset_test_release_device(struct device *dev);
+void pci_reset_test_clear_dev_iommu(struct device *dev);
+int pci_reset_test_attach_group_device(struct device *dev);
+void pci_reset_test_probe_error_deinit(struct device *dev, bool attach_release);
+extern struct mutex iommu_probe_device_lock;
+#endif
+
 #if IS_ENABLED(CONFIG_IOMMUFD_DRIVER_CORE) && IS_ENABLED(CONFIG_IRQ_MSI_IOMMU)
 int iommufd_sw_msi(struct iommu_domain *domain, struct msi_desc *desc,
 		   phys_addr_t msi_addr);
diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
index ed4ed0760005..9c8722a64e8c 100644
--- a/drivers/iommu/iommu.c
+++ b/drivers/iommu/iommu.c
@@ -35,6 +35,7 @@
 #include <linux/msi.h>
 #include <uapi/linux/iommufd.h>
 #include <linux/generic_pt/iommu.h>
+#include <kunit/static_stub.h>
 
 #include "dma-iommu.h"
 #include "iommu-priv.h"
@@ -4143,6 +4144,88 @@ int iommu_replace_group_handle(struct iommu_group *group,
 }
 EXPORT_SYMBOL_NS_GPL(iommu_replace_group_handle, "IOMMUFD_INTERNAL");
 
+#ifdef CONFIG_PCI_KUNIT_TEST
+int pci_reset_test_setup_default_domain(struct iommu_group *group)
+{
+	guard(mutex)(&group->mutex);
+	return iommu_setup_default_domain(group, IOMMU_DOMAIN_IDENTITY);
+}
+
+void pci_reset_test_group_cleanup(struct iommu_group *group)
+{
+	guard(mutex)(&group->mutex);
+	if (group->default_domain) {
+		iommu_domain_free(group->default_domain);
+		group->default_domain = NULL;
+	}
+	if (group->blocking_domain) {
+		iommu_domain_free(group->blocking_domain);
+		group->blocking_domain = NULL;
+	}
+	group->domain = NULL;
+}
+
+unsigned int pci_reset_test_recovery_count(struct iommu_group *group)
+{
+	guard(mutex)(&group->mutex);
+	return group->recovery_cnt;
+}
+
+void pci_reset_test_release_device(struct device *dev)
+{
+	iommu_release_device(dev);
+}
+
+void pci_reset_test_clear_dev_iommu(struct device *dev)
+{
+	struct iommu_group *group = dev->iommu_group;
+
+	if (group)
+		mutex_lock(&group->mutex);
+	if (dev->iommu)
+		dev->iommu->iommu_dev = NULL;
+	dev->iommu = NULL;
+	if (group)
+		mutex_unlock(&group->mutex);
+}
+
+int pci_reset_test_attach_group_device(struct device *dev)
+{
+	struct iommu_group *group = dev->iommu_group;
+	struct group_device *gdev;
+	int ret;
+
+	if (!group)
+		return -ENODEV;
+	mutex_lock(&group->mutex);
+	gdev = __dev_to_gdev(dev);
+	if (!gdev)
+		ret = -ENODEV;
+	else
+		ret = __iommu_group_attach_device(group, gdev, NULL);
+	mutex_unlock(&group->mutex);
+	return ret;
+}
+
+void pci_reset_test_probe_error_deinit(struct device *dev, bool attach_release)
+{
+	struct iommu_group *group = dev->iommu_group;
+	struct group_device *gdev;
+
+	lockdep_assert_held(&iommu_probe_device_lock);
+	mutex_lock(&group->mutex);
+	gdev = __dev_to_gdev(dev);
+	if (WARN_ON(!gdev)) {
+		mutex_unlock(&group->mutex);
+		return;
+	}
+	list_del(&gdev->list);
+	__iommu_group_free_device(group, gdev);
+	iommu_deinit_device(dev, group->domain, attach_release);
+	mutex_unlock(&group->mutex);
+	iommu_group_put(group);
+}
+#endif
 
 static struct iommu_group *pci_reset_group_lock(struct pci_dev *pdev);
 static bool pci_reset_group_alias_unsupported(struct pci_dev *pdev,
@@ -4212,6 +4295,7 @@ int pci_dev_reset_iommu_prepare(struct pci_dev *pdev)
 	void *entry;
 	int ret;
 
+	KUNIT_STATIC_STUB_REDIRECT(pci_dev_reset_iommu_prepare, pdev);
 
 	group = pci_reset_group_lock(pdev);
 	if (IS_ERR(group))
@@ -4450,6 +4534,7 @@ void pci_dev_reset_iommu_done(struct pci_dev *pdev)
 	unsigned long pasid;
 	void *entry;
 
+	KUNIT_STATIC_STUB_REDIRECT(pci_dev_reset_iommu_done, pdev);
 
 	group = pci_reset_group_lock(pdev);
 	if (IS_ERR(group) || !group) {
diff --git a/drivers/pci/Kconfig b/drivers/pci/Kconfig
index 0c7408509ba2..496687ee1364 100644
--- a/drivers/pci/Kconfig
+++ b/drivers/pci/Kconfig
@@ -271,6 +271,16 @@ config VGA_ARB_MAX_GPUS
 	  Reserves space in the kernel to maintain resource locking for
 	  multiple GPUS.  The overhead for each GPU is very small.
 
+config PCI_KUNIT_TEST
+	bool "PCI core KUnit tests" if !KUNIT_ALL_TESTS
+	depends on KUNIT=y && IOMMU_API && PCI_ATS
+	default KUNIT_ALL_TESTS
+	help
+	  Build unit tests for PCI core reset handling. The tests cover IOMMU
+	  preparation and cleanup for slot and bus resets, including error
+	  unwinding and subordinate buses. The tests run during boot when enabled.
+	  Say N unless developing the PCI core.
+
 source "drivers/pci/hotplug/Kconfig"
 source "drivers/pci/controller/Kconfig"
 source "drivers/pci/endpoint/Kconfig"
diff --git a/drivers/pci/hotplug/pciehp_hpc.c b/drivers/pci/hotplug/pciehp_hpc.c
index 5fa1f53fd259..75188270cb0f 100644
--- a/drivers/pci/hotplug/pciehp_hpc.c
+++ b/drivers/pci/hotplug/pciehp_hpc.c
@@ -24,6 +24,7 @@
 #include <linux/pm_runtime.h>
 #include <linux/interrupt.h>
 #include <linux/slab.h>
+#include <kunit/static_stub.h>
 
 #include "../pci.h"
 #include "pciehp.h"
@@ -294,6 +295,8 @@ int pciehp_check_link_status(struct controller *ctrl, bool clear_events)
 	bool found;
 	u16 lnk_status, linksta2;
 
+	KUNIT_STATIC_STUB_REDIRECT(pciehp_check_link_status, ctrl, clear_events);
+
 	if (!pcie_wait_for_link(pdev, true)) {
 		ctrl_info(ctrl, "Slot(%s): No link\n", slot_name(ctrl));
 		return -1;
@@ -476,6 +479,8 @@ int pciehp_query_power_fault(struct controller *ctrl)
 	struct pci_dev *pdev = ctrl_dev(ctrl);
 	u16 slot_status;
 
+	KUNIT_STATIC_STUB_REDIRECT(pciehp_query_power_fault, ctrl);
+
 	pcie_capability_read_word(pdev, PCI_EXP_SLTSTA, &slot_status);
 	return !!(slot_status & PCI_EXP_SLTSTA_PFD);
 }
@@ -1128,4 +1133,4 @@ DECLARE_PCI_FIXUP_CLASS_EARLY(PCI_VENDOR_ID_QCOM, 0x0400,
 DECLARE_PCI_FIXUP_CLASS_EARLY(PCI_VENDOR_ID_QCOM, 0x0401,
 			      PCI_CLASS_BRIDGE_PCI, 8, quirk_cmd_compl);
 DECLARE_PCI_FIXUP_CLASS_EARLY(PCI_VENDOR_ID_HXT, 0x0401,
-			      PCI_CLASS_BRIDGE_PCI, 8, quirk_cmd_compl);
\ No newline at end of file
+			      PCI_CLASS_BRIDGE_PCI, 8, quirk_cmd_compl);
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 9c3f02e71a52..f8d38cb1fb44 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -35,6 +35,7 @@
 #include <linux/aer.h>
 #include <linux/bitfield.h>
 #include <linux/suspend.h>
+#include <kunit/static_stub.h>
 #include "pci.h"
 
 DEFINE_MUTEX(pci_slot_mutex);
@@ -1672,12 +1673,16 @@ static int __pci_set_power_state(struct pci_dev *dev, pci_power_t state, bool lo
  */
 int pci_set_power_state(struct pci_dev *dev, pci_power_t state)
 {
+	KUNIT_STATIC_STUB_REDIRECT(pci_set_power_state, dev, state);
+
 	return __pci_set_power_state(dev, state, false);
 }
 EXPORT_SYMBOL(pci_set_power_state);
 
 int pci_set_power_state_locked(struct pci_dev *dev, pci_power_t state)
 {
+	KUNIT_STATIC_STUB_REDIRECT(pci_set_power_state_locked, dev, state);
+
 	lockdep_assert_held(&pci_bus_sem);
 
 	return __pci_set_power_state(dev, state, true);
@@ -1908,6 +1913,7 @@ static void pci_restore_config_space(struct pci_dev *pdev)
 
 static void pci_restore_state_early(struct pci_dev *dev, bool iommu_reset)
 {
+	KUNIT_STATIC_STUB_REDIRECT(pci_restore_state_early, dev, iommu_reset);
 
 	pci_restore_pcie_state(dev);
 	if (iommu_reset) {
@@ -1918,6 +1924,7 @@ static void pci_restore_state_early(struct pci_dev *dev, bool iommu_reset)
 
 static void pci_restore_state_late(struct pci_dev *dev, bool iommu_reset)
 {
+	KUNIT_STATIC_STUB_REDIRECT(pci_restore_state_late, dev, iommu_reset);
 
 	if (!iommu_reset)
 		pci_restore_pasid_state(dev);
@@ -1949,6 +1956,8 @@ static void pci_restore_state_late(struct pci_dev *dev, bool iommu_reset)
  */
 void pci_restore_state(struct pci_dev *dev)
 {
+	KUNIT_STATIC_STUB_REDIRECT(pci_restore_state, dev);
+
 	pci_restore_state_early(dev, false);
 	pci_restore_state_late(dev, false);
 	dev->state_saved = false;
@@ -4868,6 +4877,8 @@ static int __pci_bridge_wait_for_secondary_bus(struct pci_dev *dev,
 	struct pci_dev *child __free(pci_dev_put) = NULL;
 	int delay;
 
+	KUNIT_STATIC_STUB_REDIRECT(pci_bridge_wait_for_secondary_bus, dev,
+				   reset_type);
 
 	if (pci_dev_is_disconnected(dev))
 		return 0;
@@ -5030,6 +5041,7 @@ void __weak pcibios_reset_secondary_bus(struct pci_dev *dev)
  */
 int pci_bridge_secondary_bus_reset(struct pci_dev *dev)
 {
+	KUNIT_STATIC_STUB_REDIRECT(pci_bridge_secondary_bus_reset, dev);
 
 	if (!dev->block_cfg_access)
 		pci_warn_once(dev, "unlocked secondary bus reset via: %pS\n",
@@ -5042,6 +5054,7 @@ EXPORT_SYMBOL_GPL(pci_bridge_secondary_bus_reset);
 
 int pci_bridge_secondary_bus_reset_locked(struct pci_dev *dev)
 {
+	KUNIT_STATIC_STUB_REDIRECT(pci_bridge_secondary_bus_reset_locked, dev);
 
 	lockdep_assert_held(&pci_bus_sem);
 	if (!dev->block_cfg_access)
@@ -5304,6 +5317,8 @@ static void pci_dev_reset_prepare(struct pci_dev *dev)
 
 static void pci_dev_save_and_disable_config(struct pci_dev *dev, bool bus_locked)
 {
+	KUNIT_STATIC_STUB_REDIRECT(pci_dev_save_and_disable_config, dev,
+				   bus_locked);
 
 	device_lock_assert(&dev->dev);
 
@@ -5333,6 +5348,7 @@ static void pci_dev_save_and_disable_config(struct pci_dev *dev, bool bus_locked
 
 static void pci_dev_save_and_disable(struct pci_dev *dev)
 {
+	KUNIT_STATIC_STUB_REDIRECT(pci_dev_save_and_disable, dev);
 
 	pci_dev_reset_prepare(dev);
 	pci_dev_save_and_disable_config(dev, false);
@@ -5753,6 +5769,77 @@ static int pci_slot_trylock(struct pci_slot *slot)
 	return __pci_bus_trylock(slot->bus, slot);
 }
 
+/*
+ * Restore devices from top of the tree down while holding @dev mutex lock
+ * for the entire tree.  Parent bridges need to be restored before we can
+ * get to subordinate devices.
+ */
+#ifdef CONFIG_PCI_KUNIT_TEST
+static void pci_bus_restore_locked(struct pci_bus *bus, struct pci_dev *last,
+				   bool *do_iommu)
+{
+	struct pci_dev *dev;
+
+	list_for_each_entry(dev, &bus->devices, bus_list) {
+		pci_dev_restore(dev, *do_iommu);
+		if (dev == last)
+			*do_iommu = false;
+		if (dev->subordinate) {
+			pci_bridge_wait_for_secondary_bus_locked(dev, "bus reset");
+			pci_bus_restore_locked(dev->subordinate, last, do_iommu);
+		}
+	}
+}
+
+static void pci_bus_restore_done_locked(struct pci_bus *bus)
+{
+	struct pci_dev *dev;
+
+	list_for_each_entry(dev, &bus->devices, bus_list) {
+		pci_dev_reset_done(dev);
+		if (dev->subordinate)
+			pci_bus_restore_done_locked(dev->subordinate);
+	}
+}
+
+/*
+ * Restore devices from top of the tree down while holding @dev mutex lock
+ * for the entire tree.  Parent bridges need to be restored before we can
+ * get to subordinate devices.
+ */
+static void pci_slot_restore_locked(struct pci_slot *slot,
+				    struct pci_dev *last, bool *do_iommu)
+{
+	struct pci_dev *dev;
+
+	list_for_each_entry(dev, &slot->bus->devices, bus_list) {
+		if (!pci_dev_in_reset_slot(dev, slot))
+			continue;
+		pci_dev_restore(dev, *do_iommu);
+		if (dev == last)
+			*do_iommu = false;
+		if (dev->subordinate) {
+			pci_bridge_wait_for_secondary_bus_locked(dev, "slot reset");
+			pci_bus_restore_locked(dev->subordinate, last, do_iommu);
+		}
+	}
+}
+
+static void pci_slot_restore_done_locked(struct pci_slot *slot)
+{
+	struct pci_dev *dev;
+
+	list_for_each_entry(dev, &slot->bus->devices, bus_list) {
+		if (!pci_dev_in_reset_slot(dev, slot))
+			continue;
+		pci_dev_reset_done(dev);
+		if (dev->subordinate)
+			pci_bus_restore_done_locked(dev->subordinate);
+	}
+}
+
+#endif /* CONFIG_PCI_KUNIT_TEST */
+
 static bool pci_bus_reset_iommu_supported(struct pci_bus *bus,
 					  struct pci_slot *slot)
 {
@@ -5788,6 +5875,34 @@ static bool pci_bus_reset_iommu_supported(struct pci_bus *bus,
 	return true;
 }
 
+#ifdef CONFIG_PCI_KUNIT_TEST
+static int pci_bus_reset_iommu_prepare(struct pci_bus *bus,
+				       struct pci_slot *slot,
+				       struct pci_dev **last)
+{
+	struct pci_dev *dev;
+	int rc;
+
+	lockdep_assert_held(&pci_bus_sem);
+	list_for_each_entry(dev, &bus->devices, bus_list) {
+		if (!pci_dev_in_reset_slot(dev, slot))
+			continue;
+		rc = pci_dev_reset_iommu_prepare(dev);
+		if (rc)
+			return rc;
+		*last = dev;
+		if (dev->subordinate) {
+			rc = pci_bus_reset_iommu_prepare(dev->subordinate,
+							 NULL, last);
+			if (rc)
+				return rc;
+		}
+	}
+	return 0;
+}
+
+#endif /* CONFIG_PCI_KUNIT_TEST */
+
 static int pci_slot_reset(struct pci_slot *slot, bool probe)
 {
 	struct hotplug_slot *hotplug;
@@ -5933,6 +6048,7 @@ static bool pci_reset_scope_fill(struct pci_reset_scope *scope,
 static int pci_reset_scope_capture(struct pci_reset_scope *scope,
 				   struct pci_bus *bus, struct pci_slot *slot)
 {
+	KUNIT_STATIC_STUB_REDIRECT(pci_reset_scope_capture, scope, bus, slot);
 	unsigned int count = pci_reset_scope_count(bus, slot);
 
 	scope->root = bus;
@@ -7585,4 +7701,8 @@ static int __init pci_realloc_setup_params(void)
 
 	return 0;
 }
-pure_initcall(pci_realloc_setup_params);
\ No newline at end of file
+pure_initcall(pci_realloc_setup_params);
+
+#ifdef CONFIG_PCI_KUNIT_TEST
+#include "pci_kunit_test.c"
+#endif
diff --git a/drivers/pci/pci_kunit_group_test.c b/drivers/pci/pci_kunit_group_test.c
new file mode 100644
index 000000000000..23fc5a24eb12
--- /dev/null
+++ b/drivers/pci/pci_kunit_group_test.c
@@ -0,0 +1,691 @@
+// SPDX-License-Identifier: GPL-2.0
+#include "../iommu/iommu-priv.h"
+#include "../base/base.h"
+#include <linux/device/bus.h>
+
+struct reset_test_real_group {
+	struct pci_bus bus;
+	struct pci_dev dev[2];
+	struct pci_dev upstream;
+	struct pci_driver driver;
+	struct pci_error_handlers err_handler;
+	struct dev_iommu dev_iommu[2];
+	struct iommu_device iommu_dev;
+	struct iommu_ops iommu_ops;
+	struct iommu_domain_ops domain_ops;
+	struct iommu_domain default_domain;
+	struct iommu_domain blocking;
+	struct iommu_domain replacement[5];
+	struct iommu_attach_handle handles[5];
+	struct iommu_group *group;
+	bool initialized[2];
+	bool registered[2];
+	struct subsys_private *pci_bus_ref[2];
+	bool bus_initialized;
+	bool upstream_initialized;
+	unsigned int nr_callbacks;
+	unsigned int physical_resets;
+	unsigned int attach_calls;
+	struct iommu_domain *last_attach_old;
+	struct iommu_domain *last_attach_domain;
+	int callback_rc[5];
+	bool bus_type_registered;
+};
+
+static const struct bus_type reset_test_bus_type = {
+	.name = "reset-test",
+};
+
+static struct reset_test_real_group *reset_test_current_real_group(struct kunit *test)
+{
+	struct reset_test_fixture *fx = test->priv;
+
+	return fx->real_group;
+}
+
+static void reset_test_device_release(struct device *dev)
+{
+}
+
+static int reset_test_attach_dev(struct iommu_domain *domain,
+				 struct device *dev, struct iommu_domain *old)
+{
+	struct reset_test_real_group *rg =
+		reset_test_current_real_group(kunit_get_current_test());
+
+	rg->attach_calls++;
+	rg->last_attach_old = old;
+	rg->last_attach_domain = domain;
+	return 0;
+}
+
+static void reset_test_real_group_done(struct pci_dev *pdev)
+{
+	struct reset_test_real_group *rg =
+		reset_test_current_real_group(kunit_get_current_test());
+	unsigned int idx = rg->nr_callbacks;
+
+	if (idx >= ARRAY_SIZE(rg->callback_rc)) {
+		rg->nr_callbacks++;
+		return;
+	}
+	rg->callback_rc[idx] = iommu_replace_group_handle(
+		rg->group, &rg->replacement[idx], &rg->handles[idx]);
+	rg->nr_callbacks++;
+}
+
+static void reset_test_real_group_restore(struct pci_dev *pdev)
+{
+}
+
+static void reset_test_real_group_restore_early(struct pci_dev *pdev,
+						bool iommu_reset)
+{
+	KUNIT_EXPECT_TRUE(kunit_get_current_test(), iommu_reset);
+}
+
+static void reset_test_real_group_restore_late(struct pci_dev *pdev,
+					       bool iommu_reset)
+{
+	KUNIT_EXPECT_TRUE(kunit_get_current_test(), iommu_reset);
+}
+
+static void reset_test_real_group_save(struct pci_dev *pdev)
+{
+	device_lock_assert(&pdev->dev);
+}
+
+static void reset_test_real_group_save_config(struct pci_dev *pdev,
+					      bool bus_locked)
+{
+	if (bus_locked)
+		lockdep_assert_held(&pci_bus_sem);
+	reset_test_real_group_save(pdev);
+}
+
+static int reset_test_real_group_bus_reset(struct pci_dev *pdev)
+{
+	struct reset_test_real_group *rg =
+		reset_test_current_real_group(kunit_get_current_test());
+
+	rg->physical_resets++;
+	return 0;
+}
+
+static void reset_test_real_group_exit(struct kunit *test)
+{
+	struct reset_test_fixture *fx = test->priv;
+	struct reset_test_real_group *rg = fx->real_group;
+	struct iommu_domain *domain;
+	int i;
+
+	if (rg->group && rg->dev[0].dev.iommu_group) {
+		domain = iommu_get_domain_for_dev(&rg->dev[0].dev);
+		if (domain)
+			iommu_detach_group_handle(domain, rg->group);
+	}
+	for (i = 0; i < ARRAY_SIZE(rg->dev); i++) {
+		if (rg->pci_bus_ref[i]) {
+			rg->dev[i].dev.bus = &reset_test_bus_type;
+			subsys_put(rg->pci_bus_ref[i]);
+			rg->pci_bus_ref[i] = NULL;
+		}
+		/* The fixture owns dev_iommu and must not enter core deinit. */
+		pci_reset_test_clear_dev_iommu(&rg->dev[i].dev);
+		if (rg->dev[i].dev.iommu_group)
+			iommu_group_remove_device(&rg->dev[i].dev);
+		if (rg->registered[i])
+			device_del(&rg->dev[i].dev);
+		if (rg->initialized[i])
+			reset_test_put_device(test, &rg->dev[i].dev);
+	}
+	if (rg->group) {
+		pci_reset_test_group_cleanup(rg->group);
+		iommu_group_put(rg->group);
+	}
+	if (rg->upstream_initialized)
+		reset_test_put_device(test, &rg->upstream.dev);
+	if (rg->bus_initialized)
+		reset_test_put_device(test, &rg->bus.dev);
+
+	for (i = 0; i < ARRAY_SIZE(rg->dev); i++)
+		if (rg->initialized[i])
+			reset_test_device_release_wait(&rg->dev[i].dev);
+	if (rg->upstream_initialized)
+		reset_test_device_release_wait(&rg->upstream.dev);
+	if (rg->bus_initialized)
+		reset_test_device_release_wait(&rg->bus.dev);
+	if (rg->bus_type_registered)
+		bus_unregister(&reset_test_bus_type);
+	fx->real_group = NULL;
+}
+
+static int reset_test_real_group_init(struct kunit *test)
+{
+	struct reset_test_fixture *fx = test->priv;
+	struct reset_test_real_group *rg;
+	int i, ret;
+
+	rg = kunit_kzalloc(test, sizeof(*rg), GFP_KERNEL);
+	if (!rg)
+		return -ENOMEM;
+	fx->real_group = rg;
+	rg->group = iommu_group_alloc();
+	if (IS_ERR(rg->group)) {
+		ret = PTR_ERR(rg->group);
+		rg->group = NULL;
+		return ret;
+	}
+	ret = bus_register(&reset_test_bus_type);
+	if (ret)
+		goto err;
+	rg->bus_type_registered = true;
+	device_initialize(&rg->bus.dev);
+	rg->bus.dev.release = reset_test_device_release;
+	rg->bus_initialized = true;
+	device_initialize(&rg->upstream.dev);
+	rg->upstream.dev.release = reset_test_device_release;
+	rg->upstream_initialized = true;
+	rg->iommu_dev.ops = &rg->iommu_ops;
+	rg->iommu_ops.default_domain = &rg->default_domain;
+	rg->iommu_ops.blocked_domain = &rg->blocking;
+	rg->domain_ops.attach_dev = reset_test_attach_dev;
+	rg->default_domain.type = IOMMU_DOMAIN_IDENTITY;
+	rg->default_domain.ops = &rg->domain_ops;
+	rg->blocking.ops = &rg->domain_ops;
+	for (i = 0; i < ARRAY_SIZE(rg->replacement); i++)
+		rg->replacement[i].ops = &rg->domain_ops;
+	rg->err_handler.reset_done = reset_test_real_group_done;
+	rg->driver.err_handler = &rg->err_handler;
+	INIT_LIST_HEAD(&rg->bus.devices);
+	INIT_LIST_HEAD(&rg->bus.children);
+	rg->upstream.subordinate = &rg->bus;
+	rg->bus.self = &rg->upstream;
+	rg->bus.number = 1;
+
+	for (i = 0; i < ARRAY_SIZE(rg->dev); i++) {
+		struct pci_dev *pdev = &rg->dev[i];
+
+		pdev->devfn = i;
+		pdev->ats_cap = 1;
+		pdev->driver = &rg->driver;
+		rg->dev_iommu[i].iommu_dev = &rg->iommu_dev;
+		mutex_init(&rg->dev_iommu[i].lock);
+		pdev->dev.iommu = &rg->dev_iommu[i];
+		device_initialize(&pdev->dev);
+		rg->initialized[i] = true;
+		pdev->dev.release = reset_test_device_release;
+		ret = dev_set_name(&pdev->dev, "reset-iommu-%d", i);
+		if (ret)
+			goto err;
+		pdev->dev.bus = &reset_test_bus_type;
+		pdev->bus = &rg->bus;
+		/* Keep fake devices off the global PCI device list and PCI sysfs. */
+		ret = device_add(&pdev->dev);
+		if (ret)
+			goto err;
+		rg->registered[i] = true;
+		ret = iommu_group_add_device(rg->group, &pdev->dev);
+		if (ret)
+			goto err;
+		rg->pci_bus_ref[i] = bus_to_subsys(&pci_bus_type);
+		if (!rg->pci_bus_ref[i]) {
+			ret = -ENODEV;
+			goto err;
+		}
+		pdev->dev.bus = &pci_bus_type;
+		list_add_tail(&pdev->bus_list, &rg->bus.devices);
+	}
+	ret = pci_reset_test_setup_default_domain(rg->group);
+	if (ret)
+		goto err;
+	return 0;
+err:
+	reset_test_real_group_exit(test);
+	return ret;
+}
+
+static void reset_test_real_shared_group(struct kunit *test)
+{
+	static const int expected_rc[] = { -EBUSY, 0, 0, 0, 0 };
+	struct reset_test_real_group *rg;
+	struct pci_dev *last;
+	bool do_iommu = true;
+	int i, ret;
+
+	ret = reset_test_real_group_init(test);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	rg = reset_test_current_real_group(test);
+	KUNIT_EXPECT_EQ(test, pci_dev_reset_iommu_prepare(&rg->dev[0]), 0);
+	KUNIT_EXPECT_EQ(test, pci_dev_reset_iommu_prepare(&rg->dev[1]), 0);
+
+	pci_dev_reset_iommu_done(&rg->dev[0]);
+	pci_dev_reset_done(&rg->dev[0]);
+	pci_dev_reset_iommu_done(&rg->dev[1]);
+	pci_dev_reset_done(&rg->dev[1]);
+	pci_dev_reset_done(&rg->dev[0]);
+	KUNIT_EXPECT_EQ(test, rg->nr_callbacks, 3);
+
+	KUNIT_EXPECT_EQ(test, pci_dev_reset_iommu_prepare(&rg->dev[0]), 0);
+	KUNIT_EXPECT_EQ(test, pci_dev_reset_iommu_prepare(&rg->dev[1]), 0);
+	kunit_activate_static_stub(test, pci_restore_state,
+				   reset_test_real_group_restore);
+	kunit_activate_static_stub(test, pci_restore_state_early,
+				   reset_test_real_group_restore_early);
+	kunit_activate_static_stub(test, pci_restore_state_late,
+				   reset_test_real_group_restore_late);
+	device_lock(&rg->dev[0].dev);
+	device_lock(&rg->dev[1].dev);
+	down_read(&pci_bus_sem);
+	last = &rg->dev[1];
+	pci_bus_restore_locked(&rg->bus, last, &do_iommu);
+	pci_bus_restore_done_locked(&rg->bus);
+	kunit_deactivate_static_stub(test, pci_restore_state);
+	kunit_deactivate_static_stub(test, pci_restore_state_early);
+	kunit_deactivate_static_stub(test, pci_restore_state_late);
+	up_read(&pci_bus_sem);
+	device_unlock(&rg->dev[1].dev);
+	device_unlock(&rg->dev[0].dev);
+
+	KUNIT_EXPECT_EQ(test, rg->nr_callbacks, ARRAY_SIZE(expected_rc));
+	for (i = 0; i < ARRAY_SIZE(expected_rc); i++)
+		KUNIT_EXPECT_EQ(test, rg->callback_rc[i], expected_rc[i]);
+	reset_test_real_group_exit(test);
+}
+
+static void reset_test_real_dma_alias_rejected(struct kunit *test)
+{
+	struct reset_test_real_group *rg;
+	int rc;
+
+	KUNIT_ASSERT_EQ(test, reset_test_real_group_init(test), 0);
+	rg = reset_test_current_real_group(test);
+	kunit_activate_static_stub(test, pci_dev_save_and_disable,
+				   reset_test_real_group_save);
+	kunit_activate_static_stub(test, pci_dev_save_and_disable_config,
+				   reset_test_real_group_save_config);
+	kunit_activate_static_stub(test, pci_restore_state,
+				   reset_test_real_group_restore);
+	kunit_activate_static_stub(test, pci_restore_state_early,
+				   reset_test_real_group_restore_early);
+	kunit_activate_static_stub(test, pci_restore_state_late,
+				   reset_test_real_group_restore_late);
+	kunit_activate_static_stub(test, pci_bridge_secondary_bus_reset,
+				   reset_test_real_group_bus_reset);
+	kunit_activate_static_stub(test, pci_bridge_secondary_bus_reset_locked,
+				   reset_test_real_group_bus_reset);
+	rc = pci_try_reset_bus(&rg->bus);
+	KUNIT_EXPECT_EQ(test, rc, 0);
+	KUNIT_EXPECT_EQ(test, rg->physical_resets, 1);
+	rg->physical_resets = 0;
+
+	rg->dev[0].dma_alias_mask = kunit_kzalloc(
+		test, BITS_TO_LONGS(MAX_NR_DEVFNS) * sizeof(unsigned long),
+		GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, rg->dev[0].dma_alias_mask);
+	set_bit(1, rg->dev[0].dma_alias_mask);
+	rg->dev[0].ats_cap = 0;
+	KUNIT_EXPECT_FALSE(test,
+		pci_dev_reset_iommu_alias_unsupported(&rg->dev[0]));
+	KUNIT_EXPECT_EQ(test, pci_dev_reset_iommu_prepare(&rg->dev[0]), 0);
+	pci_dev_reset_iommu_done(&rg->dev[0]);
+	KUNIT_EXPECT_EQ(test, pci_reset_test_recovery_count(rg->group), 0);
+	rg->dev[0].ats_cap = 1;
+	rg->dev[1].ats_cap = 0;
+	KUNIT_EXPECT_TRUE(test,
+		pci_dev_reset_iommu_alias_unsupported(&rg->dev[0]));
+	rg->dev[1].ats_cap = 1;
+	KUNIT_EXPECT_TRUE(test,
+		pci_dev_reset_iommu_alias_unsupported(&rg->dev[0]));
+	KUNIT_EXPECT_EQ(test, pci_dev_reset_iommu_prepare(&rg->dev[0]),
+			-EOPNOTSUPP);
+	KUNIT_EXPECT_EQ(test, pci_reset_test_recovery_count(rg->group), 0);
+
+	rc = pci_try_reset_bus(&rg->bus);
+	KUNIT_EXPECT_EQ(test, rc, -EOPNOTSUPP);
+	KUNIT_EXPECT_EQ(test, rg->physical_resets, 0);
+	kunit_deactivate_static_stub(test, pci_dev_save_and_disable);
+	kunit_deactivate_static_stub(test, pci_dev_save_and_disable_config);
+	kunit_deactivate_static_stub(test, pci_restore_state);
+	kunit_deactivate_static_stub(test, pci_restore_state_early);
+	kunit_deactivate_static_stub(test, pci_restore_state_late);
+	kunit_deactivate_static_stub(test, pci_bridge_secondary_bus_reset);
+	kunit_deactivate_static_stub(test,
+				     pci_bridge_secondary_bus_reset_locked);
+	reset_test_real_group_exit(test);
+}
+
+static void reset_test_real_dma_alias_hotplug(struct kunit *test)
+{
+	struct reset_test_real_group *rg;
+	struct dev_iommu *probe_iommu;
+	int rc;
+
+	KUNIT_ASSERT_EQ(test, reset_test_real_group_init(test), 0);
+	rg = reset_test_current_real_group(test);
+	rg->dev[0].dma_alias_mask = kunit_kzalloc(
+		test, BITS_TO_LONGS(MAX_NR_DEVFNS) * sizeof(unsigned long),
+		GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, rg->dev[0].dma_alias_mask);
+	set_bit(1, rg->dev[0].dma_alias_mask);
+
+	pci_reset_test_clear_dev_iommu(&rg->dev[1].dev);
+	iommu_group_remove_device(&rg->dev[1].dev);
+	rg->dev[1].ats_cap = 0;
+	rc = pci_dev_reset_iommu_prepare(&rg->dev[0]);
+	KUNIT_EXPECT_EQ(test, rc, 0);
+	if (rc) {
+		reset_test_real_group_exit(test);
+		return;
+	}
+
+	probe_iommu = kzalloc_obj(*probe_iommu, GFP_KERNEL);
+	if (!probe_iommu) {
+		pci_dev_reset_iommu_done(&rg->dev[0]);
+		reset_test_real_group_exit(test);
+		KUNIT_FAIL(test, "failed to allocate hotplug dev_iommu\n");
+		return;
+	}
+	probe_iommu->iommu_dev = &rg->iommu_dev;
+	mutex_init(&probe_iommu->lock);
+	rg->dev[1].dev.iommu = probe_iommu;
+	rc = iommu_group_add_device(rg->group, &rg->dev[1].dev);
+	KUNIT_EXPECT_EQ(test, rc, 0);
+	if (rc) {
+		rg->dev[1].dev.iommu = NULL;
+		kfree(probe_iommu);
+		pci_dev_reset_iommu_done(&rg->dev[0]);
+		reset_test_real_group_exit(test);
+		return;
+	}
+
+	rg->attach_calls = 0;
+	rc = pci_reset_test_attach_group_device(&rg->dev[1].dev);
+	KUNIT_EXPECT_EQ(test, rc, -EBUSY);
+	KUNIT_EXPECT_EQ(test, rg->attach_calls, 0);
+	KUNIT_EXPECT_EQ(test, pci_reset_test_recovery_count(rg->group), 1);
+	rg->iommu_ops.release_domain = &rg->default_domain;
+	rg->iommu_dev.dev = &rg->dev[1].dev;
+	mutex_lock(&iommu_probe_device_lock);
+	pci_reset_test_probe_error_deinit(&rg->dev[1].dev, false);
+	mutex_unlock(&iommu_probe_device_lock);
+	KUNIT_EXPECT_NULL(test, rg->dev[1].dev.iommu);
+	KUNIT_EXPECT_NULL(test, rg->dev[1].dev.iommu_group);
+	KUNIT_EXPECT_EQ(test, rg->attach_calls, 0);
+	KUNIT_EXPECT_EQ(test, pci_reset_test_recovery_count(rg->group), 1);
+	pci_dev_reset_iommu_done(&rg->dev[0]);
+	KUNIT_EXPECT_EQ(test, rg->attach_calls, 1);
+	KUNIT_EXPECT_EQ(test, pci_reset_test_recovery_count(rg->group), 0);
+	reset_test_real_group_exit(test);
+}
+
+static void reset_test_real_release_during_reset(struct kunit *test)
+{
+	struct reset_test_real_group *rg;
+	int rc;
+
+	KUNIT_ASSERT_EQ(test, reset_test_real_group_init(test), 0);
+	rg = reset_test_current_real_group(test);
+	KUNIT_ASSERT_EQ(test, pci_dev_reset_iommu_prepare(&rg->dev[0]), 0);
+	KUNIT_ASSERT_EQ(test, pci_dev_reset_iommu_prepare(&rg->dev[0]), 0);
+	KUNIT_ASSERT_EQ(test, pci_dev_reset_iommu_prepare(&rg->dev[1]), 0);
+	KUNIT_EXPECT_EQ(test, pci_reset_test_recovery_count(rg->group), 2);
+
+	pci_reset_test_clear_dev_iommu(&rg->dev[0].dev);
+	iommu_group_remove_device(&rg->dev[0].dev);
+	KUNIT_EXPECT_EQ(test, pci_reset_test_recovery_count(rg->group), 1);
+	KUNIT_EXPECT_EQ(test, pci_dev_reset_iommu_prepare(&rg->dev[0]),
+			-EAGAIN);
+
+	rg->dev_iommu[0].iommu_dev = &rg->iommu_dev;
+	rg->dev[0].dev.iommu = &rg->dev_iommu[0];
+	rc = iommu_group_add_device(rg->group, &rg->dev[0].dev);
+	KUNIT_EXPECT_EQ(test, rc, 0);
+	if (rc) {
+		pci_dev_reset_iommu_done(&rg->dev[1]);
+		reset_test_real_group_exit(test);
+		return;
+	}
+	rg->attach_calls = 0;
+	pci_dev_reset_iommu_done(&rg->dev[0]);
+	KUNIT_EXPECT_EQ(test, rg->attach_calls, 0);
+	KUNIT_EXPECT_EQ(test, pci_reset_test_recovery_count(rg->group), 1);
+	rc = pci_dev_reset_iommu_prepare(&rg->dev[0]);
+	KUNIT_EXPECT_EQ(test, rc, -EAGAIN);
+	KUNIT_EXPECT_EQ(test, pci_reset_test_recovery_count(rg->group), 1);
+	pci_dev_reset_iommu_done(&rg->dev[0]);
+	KUNIT_EXPECT_EQ(test, rg->attach_calls, 0);
+	KUNIT_EXPECT_EQ(test, pci_reset_test_recovery_count(rg->group), 1);
+
+	rc = pci_dev_reset_iommu_prepare(&rg->dev[0]);
+	KUNIT_EXPECT_EQ(test, rc, 0);
+	if (!rc) {
+		KUNIT_EXPECT_EQ(test, pci_reset_test_recovery_count(rg->group), 2);
+		pci_dev_reset_iommu_done(&rg->dev[0]);
+		KUNIT_EXPECT_EQ(test, rg->attach_calls, 2);
+		KUNIT_EXPECT_EQ(test, pci_reset_test_recovery_count(rg->group), 1);
+	}
+
+	rc = iommu_replace_group_handle(rg->group, &rg->replacement[0],
+					&rg->handles[0]);
+	KUNIT_EXPECT_EQ(test, rc, -EBUSY);
+	pci_dev_reset_iommu_done(&rg->dev[1]);
+	KUNIT_EXPECT_EQ(test, pci_reset_test_recovery_count(rg->group), 0);
+
+	rc = iommu_replace_group_handle(rg->group, &rg->replacement[0],
+					&rg->handles[0]);
+	KUNIT_EXPECT_EQ(test, rc, 0);
+	if (!rc)
+		iommu_detach_group_handle(&rg->replacement[0], rg->group);
+	reset_test_real_group_exit(test);
+}
+
+static void reset_test_real_release_old_domain(struct kunit *test)
+{
+	struct reset_test_real_group *rg;
+	struct dev_iommu *dev_iommu;
+	int rc;
+
+	KUNIT_ASSERT_EQ(test, reset_test_real_group_init(test), 0);
+	rg = reset_test_current_real_group(test);
+	rg->iommu_dev.dev = &rg->dev[1].dev;
+	rg->iommu_ops.release_domain = &rg->replacement[1];
+	dev_iommu = kzalloc_obj(*dev_iommu, GFP_KERNEL);
+	if (!dev_iommu) {
+		reset_test_real_group_exit(test);
+		KUNIT_FAIL(test, "failed to allocate reset dev_iommu\n");
+		return;
+	}
+	dev_iommu->iommu_dev = &rg->iommu_dev;
+	mutex_init(&dev_iommu->lock);
+	rg->dev[0].dev.iommu = dev_iommu;
+	rc = pci_dev_reset_iommu_prepare(&rg->dev[0]);
+	if (rc) {
+		rg->dev[0].dev.iommu = &rg->dev_iommu[0];
+		kfree(dev_iommu);
+		reset_test_real_group_exit(test);
+		KUNIT_FAIL(test, "failed to prepare reset release\n");
+		return;
+	}
+
+	rg->attach_calls = 0;
+	rg->last_attach_old = NULL;
+	iommu_group_remove_device(&rg->dev[0].dev);
+	KUNIT_EXPECT_EQ(test, rg->attach_calls, 1);
+	KUNIT_EXPECT_PTR_EQ(test, rg->last_attach_old, &rg->blocking);
+	KUNIT_EXPECT_PTR_EQ(test, rg->last_attach_domain, &rg->replacement[1]);
+
+	dev_iommu = kzalloc_obj(*dev_iommu, GFP_KERNEL);
+	if (!dev_iommu) {
+		reset_test_real_group_exit(test);
+		KUNIT_FAIL(test, "failed to allocate normal dev_iommu\n");
+		return;
+	}
+	dev_iommu->iommu_dev = &rg->iommu_dev;
+	mutex_init(&dev_iommu->lock);
+	rg->dev[1].dev.iommu = dev_iommu;
+	rg->attach_calls = 0;
+	rg->last_attach_old = NULL;
+	iommu_group_remove_device(&rg->dev[1].dev);
+	KUNIT_EXPECT_EQ(test, rg->attach_calls, 1);
+	KUNIT_EXPECT_PTR_EQ(test, rg->last_attach_old, &rg->default_domain);
+	KUNIT_EXPECT_PTR_EQ(test, rg->last_attach_domain, &rg->replacement[1]);
+	reset_test_real_group_exit(test);
+}
+
+struct reset_test_nogroup_release_ctx {
+	struct device *dev;
+	struct completion started;
+	struct completion done;
+};
+
+static int reset_test_nogroup_release_worker(void *data)
+{
+	struct reset_test_nogroup_release_ctx *ctx = data;
+
+	complete(&ctx->started);
+	pci_reset_test_release_device(ctx->dev);
+	complete(&ctx->done);
+	return 0;
+}
+
+static void reset_test_nogroup_release_exclusion(struct kunit *test)
+{
+	struct reset_test_nogroup_release_ctx ctx = {};
+	struct dev_iommu *dev_iommu;
+	struct task_struct *worker;
+	int i;
+
+	ctx.dev = kzalloc_obj(*ctx.dev, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ctx.dev);
+	dev_iommu = kzalloc_obj(*dev_iommu, GFP_KERNEL);
+	if (!dev_iommu) {
+		kfree(ctx.dev);
+		KUNIT_FAIL(test, "failed to allocate no-group dev_iommu\n");
+		return;
+	}
+	ctx.dev->iommu = dev_iommu;
+	init_completion(&ctx.started);
+	init_completion(&ctx.done);
+	mutex_lock(&iommu_probe_device_lock);
+	worker = kthread_create(reset_test_nogroup_release_worker, &ctx,
+				"iommu-nogroup-release-test");
+	if (IS_ERR(worker)) {
+		mutex_unlock(&iommu_probe_device_lock);
+		dev_iommu_free(ctx.dev);
+		kfree(ctx.dev);
+		KUNIT_FAIL(test, "failed to create no-group release worker\n");
+		return;
+	}
+	get_task_struct(worker);
+	wake_up_process(worker);
+	wait_for_completion(&ctx.started);
+	for (i = 0; i < 100 && !completion_done(&ctx.done); i++)
+		fsleep(1000);
+	KUNIT_EXPECT_FALSE(test, completion_done(&ctx.done));
+	KUNIT_EXPECT_PTR_EQ(test, ctx.dev->iommu, dev_iommu);
+	mutex_unlock(&iommu_probe_device_lock);
+	wait_for_completion(&ctx.done);
+	kthread_stop_put(worker);
+	KUNIT_EXPECT_NULL(test, ctx.dev->iommu);
+	kfree(ctx.dev);
+}
+
+static unsigned int reset_test_pci_bus_kref(void)
+{
+	struct subsys_private *sp;
+	unsigned int refs;
+
+	sp = bus_to_subsys(&pci_bus_type);
+	if (!sp)
+		return 0;
+	refs = kref_read(&sp->subsys.kobj.kref);
+	subsys_put(sp);
+	return refs;
+}
+
+static void reset_test_real_group_bus_refcount(struct kunit *test)
+{
+	struct reset_test_real_group *rg;
+	unsigned int before, during, after;
+
+	before = reset_test_pci_bus_kref();
+	KUNIT_ASSERT_GT(test, before, 0);
+	KUNIT_ASSERT_EQ(test, reset_test_real_group_init(test), 0);
+	rg = reset_test_current_real_group(test);
+	during = reset_test_pci_bus_kref();
+	KUNIT_EXPECT_EQ(test, during, before + ARRAY_SIZE(rg->dev));
+	reset_test_real_group_exit(test);
+	after = reset_test_pci_bus_kref();
+	KUNIT_EXPECT_EQ(test, after, before);
+}
+
+static void reset_test_multislot_required_fallback(struct kunit *test)
+{
+	struct reset_test_fixture *fx = test->priv;
+	struct reset_test_real_group *rg;
+	struct pci_slot *slots;
+	struct hotplug_slot *hotplug;
+	int i, rc;
+
+	slots = kunit_kcalloc(test, 2, sizeof(*slots), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, slots);
+	hotplug = kunit_kcalloc(test, 2, sizeof(*hotplug), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, hotplug);
+	reset_test_activate_stubs(test);
+	rc = pci_try_reset_bridge(&fx->upstream);
+	KUNIT_EXPECT_EQ(test, rc, 0);
+	KUNIT_EXPECT_EQ(test, fx->hotplug_probes, 1);
+	KUNIT_EXPECT_EQ(test, fx->physical_resets, 1);
+	reset_test_deactivate_stubs(test);
+
+	KUNIT_ASSERT_EQ(test, reset_test_real_group_init(test), 0);
+	rg = reset_test_current_real_group(test);
+	INIT_LIST_HEAD(&rg->bus.slots);
+	for (i = 0; i < 2; i++) {
+		kobject_init(&slots[i].kobj, &reset_test_slot_ktype);
+		mutex_init(&slots[i].reset_lock);
+		slots[i].bus = &rg->bus;
+		hotplug[i].ops = &fx->hotplug_ops;
+		slots[i].hotplug = &hotplug[i];
+		hotplug[i].pci_slot = &slots[i];
+		list_add_tail(&slots[i].list, &rg->bus.slots);
+	}
+	kunit_activate_static_stub(test, pci_dev_save_and_disable,
+				   reset_test_real_group_save);
+	kunit_activate_static_stub(test, pci_dev_save_and_disable_config,
+				   reset_test_real_group_save_config);
+	kunit_activate_static_stub(test, pci_restore_state,
+				   reset_test_real_group_restore);
+	kunit_activate_static_stub(test, pci_restore_state_early,
+				   reset_test_real_group_restore_early);
+	kunit_activate_static_stub(test, pci_restore_state_late,
+				   reset_test_real_group_restore_late);
+	kunit_activate_static_stub(test, pci_bridge_secondary_bus_reset,
+				   reset_test_real_group_bus_reset);
+	kunit_activate_static_stub(test, pci_bridge_secondary_bus_reset_locked,
+				   reset_test_real_group_bus_reset);
+	rc = pci_try_reset_bridge(&rg->upstream);
+	KUNIT_EXPECT_EQ(test, rc, 0);
+	KUNIT_EXPECT_EQ(test, fx->physical_resets, 3);
+	KUNIT_EXPECT_EQ(test, rg->physical_resets, 0);
+	kunit_deactivate_static_stub(test, pci_dev_save_and_disable);
+	kunit_deactivate_static_stub(test, pci_dev_save_and_disable_config);
+	kunit_deactivate_static_stub(test, pci_restore_state);
+	kunit_deactivate_static_stub(test, pci_restore_state_early);
+	kunit_deactivate_static_stub(test, pci_restore_state_late);
+	kunit_deactivate_static_stub(test, pci_bridge_secondary_bus_reset);
+	kunit_deactivate_static_stub(test,
+				     pci_bridge_secondary_bus_reset_locked);
+	fx->probe_rc = -EIO;
+	rc = pci_try_reset_bridge(&rg->upstream);
+	KUNIT_EXPECT_EQ(test, rc, -EIO);
+	KUNIT_EXPECT_EQ(test, fx->physical_resets, 3);
+	KUNIT_EXPECT_EQ(test, rg->physical_resets, 0);
+	fx->probe_rc = 0;
+	for (i = 0; i < 2; i++)
+		reset_test_kobject_put(test, &slots[i].kobj);
+	for (i = 0; i < 2; i++)
+		reset_test_kobject_release_wait(&slots[i].kobj);
+	reset_test_real_group_exit(test);
+}
diff --git a/drivers/pci/pci_kunit_test.c b/drivers/pci/pci_kunit_test.c
new file mode 100644
index 000000000000..d479d8270246
--- /dev/null
+++ b/drivers/pci/pci_kunit_test.c
@@ -0,0 +1,1941 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <kunit/test.h>
+#include <kunit/static_stub.h>
+#include <linux/completion.h>
+#include <linux/kthread.h>
+#ifdef CONFIG_HOTPLUG_PCI_PCIE
+#include "hotplug/pciehp.h"
+#endif
+
+#define RESET_EVENT(op, id) (((op) << 8) | (id))
+
+struct reset_test_real_group;
+struct reset_test_abba_ctx;
+
+static void reset_test_real_group_exit(struct kunit *test);
+
+struct reset_test_fixture {
+	struct pci_bus bus[2];
+	struct pci_dev dev[6];
+	struct pci_dev upstream;
+	struct pci_slot slot[2];
+	struct hotplug_slot hotplug;
+	struct hotplug_slot_ops hotplug_ops;
+	struct pci_driver driver;
+	struct pci_error_handlers err_handler;
+	struct dev_iommu dev_iommu;
+	struct iommu_device iommu_dev;
+	struct reset_test_real_group *real_group;
+	struct reset_test_abba_ctx *abba;
+	u16 events[96];
+	unsigned int nr_events;
+	unsigned int physical_resets;
+	unsigned int hotplug_probes;
+	unsigned int power_state_calls;
+	unsigned int power_state_locked_calls;
+	unsigned int link_checks;
+	unsigned int power_fault_queries;
+	unsigned int config_writes;
+	unsigned int target_speed_writes;
+	u16 link_status;
+	u16 link_control2;
+	int last_config_where;
+	u32 last_config_value;
+	unsigned int recovery_remaining;
+	unsigned int callback_failures;
+	int physical_rc;
+	int probe_rc;
+	int fail_id;
+};
+
+static void reset_test_fixture_device_release(struct device *dev)
+{
+}
+
+static void reset_test_slot_release(struct kobject *kobj)
+{
+}
+
+static const struct kobj_type reset_test_slot_ktype = {
+	.release = reset_test_slot_release,
+};
+
+static int reset_test_write_lock_worker(void *data)
+{
+	struct completion *started = data;
+
+	complete(started);
+	down_write(&pci_bus_sem);
+	up_write(&pci_bus_sem);
+	return 0;
+}
+
+static bool reset_test_lock_state_available(void)
+{
+#ifdef CONFIG_LOCKDEP
+	return debug_locks;
+#else
+	return false;
+#endif
+}
+
+#ifdef CONFIG_LOCKDEP
+#define reset_test_lock_is_held(lock) \
+	(lockdep_is_held(lock) == LOCK_STATE_HELD)
+#else
+#define reset_test_lock_is_held(lock) ((void)(lock), false)
+#endif
+
+#define reset_test_expect_lock_held(test, lock, expected) do { \
+	if (reset_test_lock_state_available()) \
+		KUNIT_EXPECT_EQ(test, reset_test_lock_is_held(lock), expected); \
+} while (0)
+
+static void reset_test_record(char op, unsigned int id)
+{
+	struct reset_test_fixture *fx = kunit_get_current_test()->priv;
+
+	if (fx->nr_events < ARRAY_SIZE(fx->events))
+		fx->events[fx->nr_events++] = RESET_EVENT(op, id);
+}
+
+static void reset_test_require_iommu(struct reset_test_fixture *fx,
+				     struct pci_dev *pdev)
+{
+	fx->dev_iommu.iommu_dev = &fx->iommu_dev;
+	pdev->dev.iommu = &fx->dev_iommu;
+	pdev->ats_cap = 1;
+	if (pdev->is_virtfn && pdev->physfn)
+		pdev->physfn->ats_cap = 1;
+}
+
+static void reset_test_clear_iommu(struct reset_test_fixture *fx,
+				   struct pci_dev *pdev)
+{
+	pdev->ats_cap = 0;
+	pdev->dev.iommu = NULL;
+	if (pdev->is_virtfn && pdev->physfn)
+		pdev->physfn->ats_cap = 0;
+	fx->dev_iommu.iommu_dev = NULL;
+}
+
+static int reset_test_prepare(struct pci_dev *pdev)
+{
+	struct reset_test_fixture *fx = kunit_get_current_test()->priv;
+	unsigned int id = pdev->devfn;
+
+	reset_test_record('P', id);
+	return id == fx->fail_id ? -EIO : 0;
+}
+
+static void reset_test_done(struct pci_dev *pdev)
+{
+	struct reset_test_fixture *fx = kunit_get_current_test()->priv;
+
+	if (fx->recovery_remaining)
+		fx->recovery_remaining--;
+	reset_test_record('I', pdev->devfn);
+}
+
+static void reset_test_save(struct pci_dev *pdev)
+{
+	device_lock_assert(&pdev->dev);
+	reset_test_record('S', pdev->devfn);
+}
+
+static void reset_test_save_config(struct pci_dev *pdev, bool bus_locked)
+{
+	device_lock_assert(&pdev->dev);
+	if (bus_locked)
+		lockdep_assert_held(&pci_bus_sem);
+	reset_test_record('S', pdev->devfn);
+}
+
+static int reset_test_power_state(struct pci_dev *pdev, pci_power_t state)
+{
+	struct reset_test_fixture *fx = kunit_get_current_test()->priv;
+
+	fx->power_state_calls++;
+	return 0;
+}
+
+static int reset_test_power_state_locked(struct pci_dev *pdev, pci_power_t state)
+{
+	struct reset_test_fixture *fx = kunit_get_current_test()->priv;
+
+	lockdep_assert_held(&pci_bus_sem);
+	fx->power_state_locked_calls++;
+	return 0;
+}
+
+static void reset_test_restore_early(struct pci_dev *pdev, bool iommu_reset)
+{
+	KUNIT_EXPECT_TRUE(kunit_get_current_test(), iommu_reset);
+	reset_test_record('E', pdev->devfn);
+}
+
+static void reset_test_restore_late(struct pci_dev *pdev, bool iommu_reset)
+{
+	KUNIT_EXPECT_TRUE(kunit_get_current_test(), iommu_reset);
+	reset_test_record('L', pdev->devfn);
+}
+
+static void reset_test_restore(struct pci_dev *pdev)
+{
+	pdev->state_saved = false;
+	reset_test_record('R', pdev->devfn);
+}
+
+static int reset_test_hotplug_reset(struct hotplug_slot *slot, bool probe,
+				    bool bus_locked)
+{
+	struct reset_test_fixture *fx = kunit_get_current_test()->priv;
+
+	if (probe) {
+		fx->hotplug_probes++;
+		return fx->probe_rc;
+	}
+	fx->physical_resets++;
+	reset_test_record('H', 0);
+	return fx->physical_rc;
+}
+
+static int reset_test_physical_bus_reset(struct pci_dev *pdev)
+{
+	struct reset_test_fixture *fx = kunit_get_current_test()->priv;
+
+	fx->physical_resets++;
+	reset_test_record('B', pdev->devfn);
+	return fx->physical_rc;
+}
+
+static void reset_test_driver_prepare(struct pci_dev *pdev)
+{
+}
+
+static void reset_test_driver_done(struct pci_dev *pdev)
+{
+	struct reset_test_fixture *fx = kunit_get_current_test()->priv;
+
+	if (fx->recovery_remaining)
+		fx->callback_failures++;
+	reset_test_record('C', pdev->devfn);
+}
+
+static int reset_test_bridge_wait(struct pci_dev *dev, char *reset_type)
+{
+	return 0;
+}
+
+static void reset_test_kobject_release_wait(struct kobject *kobj)
+{
+#ifdef CONFIG_DEBUG_KOBJECT_RELEASE
+	if (!kref_read(&kobj->kref))
+		flush_delayed_work(&kobj->release);
+#else
+	(void)kobj;
+#endif
+}
+
+static void reset_test_kobject_put(struct kunit *test, struct kobject *kobj)
+{
+	kobject_put(kobj);
+	KUNIT_EXPECT_EQ(test, kref_read(&kobj->kref), 0);
+}
+
+static void reset_test_put_device(struct kunit *test, struct device *dev)
+{
+	reset_test_kobject_put(test, &dev->kobj);
+}
+
+static void reset_test_device_release_wait(struct device *dev)
+{
+	reset_test_kobject_release_wait(&dev->kobj);
+}
+
+static void reset_test_exit(struct kunit *test)
+{
+	struct reset_test_fixture *fx = test->priv;
+	int i;
+
+	if (!fx)
+		return;
+	if (fx->real_group)
+		reset_test_real_group_exit(test);
+
+	for (i = 0; i < ARRAY_SIZE(fx->dev); i++)
+		reset_test_put_device(test, &fx->dev[i].dev);
+	reset_test_put_device(test, &fx->upstream.dev);
+	reset_test_kobject_put(test, &fx->slot[1].kobj);
+	reset_test_kobject_put(test, &fx->slot[0].kobj);
+	reset_test_put_device(test, &fx->bus[1].dev);
+	reset_test_put_device(test, &fx->bus[0].dev);
+
+	for (i = 0; i < ARRAY_SIZE(fx->dev); i++)
+		reset_test_device_release_wait(&fx->dev[i].dev);
+	reset_test_device_release_wait(&fx->upstream.dev);
+	reset_test_kobject_release_wait(&fx->slot[1].kobj);
+	reset_test_kobject_release_wait(&fx->slot[0].kobj);
+	reset_test_device_release_wait(&fx->bus[1].dev);
+	reset_test_device_release_wait(&fx->bus[0].dev);
+}
+
+static int reset_test_init(struct kunit *test)
+{
+	struct reset_test_fixture *fx;
+	int i;
+
+	fx = kunit_kzalloc(test, sizeof(*fx), GFP_KERNEL);
+	if (!fx)
+		return -ENOMEM;
+	for (i = 0; i < ARRAY_SIZE(fx->bus); i++) {
+		device_initialize(&fx->bus[i].dev);
+		fx->bus[i].dev.release = reset_test_fixture_device_release;
+	}
+	INIT_LIST_HEAD(&fx->bus[0].devices);
+	INIT_LIST_HEAD(&fx->bus[1].devices);
+	INIT_LIST_HEAD(&fx->bus[0].children);
+	INIT_LIST_HEAD(&fx->bus[1].children);
+	INIT_LIST_HEAD(&fx->bus[0].slots);
+	kobject_init(&fx->slot[0].kobj, &reset_test_slot_ktype);
+	kobject_init(&fx->slot[1].kobj, &reset_test_slot_ktype);
+	mutex_init(&fx->slot[0].reset_lock);
+	mutex_init(&fx->slot[1].reset_lock);
+	list_add_tail(&fx->slot[0].list, &fx->bus[0].slots);
+	list_add_tail(&fx->slot[1].list, &fx->bus[0].slots);
+	fx->slot[0].bus = &fx->bus[0];
+	fx->slot[0].hotplug = &fx->hotplug;
+	fx->hotplug.pci_slot = &fx->slot[0];
+	fx->slot[1].bus = &fx->bus[0];
+	for (i = 0; i < ARRAY_SIZE(fx->dev); i++) {
+		struct pci_bus *bus = i < 4 ? &fx->bus[0] : &fx->bus[1];
+
+		fx->dev[i].devfn = i;
+		fx->dev[i].bus = bus;
+		fx->dev[i].driver = &fx->driver;
+		device_initialize(&fx->dev[i].dev);
+		fx->dev[i].dev.release = reset_test_fixture_device_release;
+		list_add_tail(&fx->dev[i].bus_list, &bus->devices);
+	}
+	device_initialize(&fx->upstream.dev);
+	fx->upstream.dev.release = reset_test_fixture_device_release;
+	fx->upstream.subordinate = &fx->bus[0];
+	fx->bus[0].self = &fx->upstream;
+	fx->hotplug_ops.reset_slot = reset_test_hotplug_reset;
+	fx->hotplug.ops = &fx->hotplug_ops;
+	fx->dev[0].slot = &fx->slot[0];
+	fx->dev[1].slot = &fx->slot[1];
+	fx->dev[2].slot = &fx->slot[0];
+	fx->dev[3].slot = &fx->slot[0];
+	fx->dev[2].subordinate = &fx->bus[1];
+	fx->bus[1].self = &fx->dev[2];
+	fx->err_handler.reset_prepare = reset_test_driver_prepare;
+	fx->err_handler.reset_done = reset_test_driver_done;
+	fx->driver.err_handler = &fx->err_handler;
+	fx->fail_id = -1;
+	test->priv = fx;
+	return 0;
+}
+
+static void reset_test_activate_stubs(struct kunit *test)
+{
+	kunit_activate_static_stub(test, pci_dev_save_and_disable,
+				   reset_test_save);
+	kunit_activate_static_stub(test, pci_dev_save_and_disable_config,
+				   reset_test_save_config);
+	kunit_activate_static_stub(test, pci_bridge_secondary_bus_reset,
+				   reset_test_physical_bus_reset);
+	kunit_activate_static_stub(test, pci_bridge_secondary_bus_reset_locked,
+				   reset_test_physical_bus_reset);
+	kunit_activate_static_stub(test, pci_dev_reset_iommu_prepare,
+				   reset_test_prepare);
+	kunit_activate_static_stub(test, pci_dev_reset_iommu_done,
+				   reset_test_done);
+	kunit_activate_static_stub(test, pci_restore_state,
+				   reset_test_restore);
+	kunit_activate_static_stub(test, pci_restore_state_early,
+				   reset_test_restore_early);
+	kunit_activate_static_stub(test, pci_restore_state_late,
+				   reset_test_restore_late);
+	kunit_activate_static_stub(test, pci_bridge_wait_for_secondary_bus,
+				   reset_test_bridge_wait);
+}
+
+static void reset_test_deactivate_stubs(struct kunit *test)
+{
+	kunit_deactivate_static_stub(test, pci_dev_save_and_disable);
+	kunit_deactivate_static_stub(test, pci_dev_save_and_disable_config);
+	kunit_deactivate_static_stub(test, pci_bridge_secondary_bus_reset);
+	kunit_deactivate_static_stub(test,
+				     pci_bridge_secondary_bus_reset_locked);
+	kunit_deactivate_static_stub(test, pci_dev_reset_iommu_prepare);
+	kunit_deactivate_static_stub(test, pci_dev_reset_iommu_done);
+	kunit_deactivate_static_stub(test, pci_restore_state);
+	kunit_deactivate_static_stub(test, pci_restore_state_early);
+	kunit_deactivate_static_stub(test, pci_restore_state_late);
+	kunit_deactivate_static_stub(test, pci_bridge_wait_for_secondary_bus);
+}
+
+static void reset_test_expect_events(struct kunit *test, const u16 *expected,
+				     unsigned int count)
+{
+	struct reset_test_fixture *fx = test->priv;
+	unsigned int i;
+
+	KUNIT_EXPECT_EQ(test, fx->nr_events, count);
+	for (i = 0; i < min(fx->nr_events, count); i++)
+		KUNIT_EXPECT_EQ(test, fx->events[i], expected[i]);
+}
+
+static bool reset_test_supported(struct reset_test_fixture *fx,
+				 struct pci_slot *slot)
+{
+	return pci_bus_reset_iommu_supported(&fx->bus[0], slot);
+}
+
+static int reset_test_call_prepare(struct reset_test_fixture *fx,
+				   struct pci_slot *slot, struct pci_dev **last)
+{
+	return pci_bus_reset_iommu_prepare(&fx->bus[0], slot, last);
+}
+
+static void reset_test_call_restore(struct reset_test_fixture *fx,
+				    struct pci_slot *slot, struct pci_dev *last)
+{
+	bool do_iommu = last;
+
+	pci_slot_restore_locked(slot, last, &do_iommu);
+	pci_slot_restore_done_locked(slot);
+}
+
+static void reset_test_call_restore_bus(struct reset_test_fixture *fx,
+					struct pci_dev *last)
+{
+	bool do_iommu = last;
+
+	pci_bus_restore_locked(&fx->bus[0], last, &do_iommu);
+	pci_bus_restore_done_locked(&fx->bus[0]);
+}
+
+static void reset_test_supported_scope(struct kunit *test)
+{
+	struct reset_test_fixture *fx = test->priv;
+
+	down_read(&pci_bus_sem);
+	KUNIT_EXPECT_TRUE(test, reset_test_supported(fx, &fx->slot[0]));
+	fx->dev[1].is_virtfn = 1;
+	fx->dev[1].physfn = &fx->dev[0];
+	KUNIT_EXPECT_TRUE(test, reset_test_supported(fx, &fx->slot[0]));
+	KUNIT_EXPECT_TRUE(test, pci_bus_reset_iommu_supported(&fx->bus[0], NULL));
+	fx->dev[1].is_virtfn = 0;
+	fx->dev[1].physfn = NULL;
+	fx->dev[0].is_virtfn = 1;
+	fx->dev[0].physfn = &fx->dev[1];
+	KUNIT_EXPECT_TRUE(test, reset_test_supported(fx, &fx->slot[0]));
+	reset_test_require_iommu(fx, &fx->dev[0]);
+	KUNIT_EXPECT_FALSE(test, reset_test_supported(fx, &fx->slot[0]));
+	reset_test_clear_iommu(fx, &fx->dev[0]);
+	fx->dev[0].is_virtfn = 0;
+	fx->dev[0].physfn = NULL;
+#if IS_ENABLED(CONFIG_PCI_IOV) && IS_ENABLED(CONFIG_PCI_ATS)
+	fx->bus[1].self = NULL;
+	fx->dev[2].subordinate = NULL;
+	list_add_tail(&fx->bus[1].node, &fx->bus[0].children);
+	fx->dev[4].is_virtfn = 1;
+	fx->dev[4].physfn = &fx->dev[1];
+	KUNIT_EXPECT_TRUE(test, reset_test_supported(fx, &fx->slot[0]));
+	KUNIT_EXPECT_TRUE(test, pci_bus_reset_iommu_supported(&fx->bus[0], NULL));
+	fx->dev[4].physfn = &fx->dev[0];
+	KUNIT_EXPECT_TRUE(test, reset_test_supported(fx, &fx->slot[0]));
+	reset_test_require_iommu(fx, &fx->dev[4]);
+	KUNIT_EXPECT_FALSE(test, reset_test_supported(fx, &fx->slot[0]));
+	reset_test_clear_iommu(fx, &fx->dev[4]);
+	fx->dev[4].is_virtfn = 0;
+	fx->dev[4].physfn = NULL;
+	list_del_init(&fx->bus[1].node);
+#endif
+	fx->dev[2].subordinate = &fx->bus[1];
+	fx->bus[1].self = &fx->dev[2];
+	list_add_tail(&fx->bus[1].node, &fx->bus[0].children);
+	KUNIT_EXPECT_TRUE(test, reset_test_supported(fx, &fx->slot[0]));
+	fx->dev[4].is_virtfn = 1;
+	fx->dev[4].physfn = &fx->dev[0];
+	reset_test_require_iommu(fx, &fx->dev[4]);
+	KUNIT_EXPECT_FALSE(test, reset_test_supported(fx, &fx->slot[0]));
+	KUNIT_EXPECT_FALSE(test, pci_bus_reset_iommu_supported(&fx->bus[0], NULL));
+	KUNIT_EXPECT_TRUE(test, reset_test_supported(fx, &fx->slot[1]));
+	reset_test_clear_iommu(fx, &fx->dev[4]);
+	fx->dev[4].is_virtfn = 0;
+	fx->dev[4].physfn = NULL;
+	up_read(&pci_bus_sem);
+}
+
+static void reset_test_ats_missing_physfn(struct kunit *test)
+{
+	struct reset_test_fixture *fx = test->priv;
+
+	fx->dev[0].is_virtfn = 1;
+	fx->dev[0].ats_cap = 1;
+	KUNIT_EXPECT_FALSE(test, pci_ats_supported(&fx->dev[0]));
+	fx->dev[0].is_virtfn = 0;
+	fx->dev[0].ats_cap = 0;
+}
+
+static void reset_test_zero_ref_slot_rejected(struct kunit *test)
+{
+	struct reset_test_fixture *fx = test->priv;
+	struct pci_slot *slot;
+	int rc;
+
+	slot = kunit_kzalloc(test, sizeof(*slot), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, slot);
+	kobject_init(&slot->kobj, &reset_test_slot_ktype);
+	slot->bus = &fx->bus[0];
+	slot->hotplug = &fx->hotplug;
+	kobject_put(&slot->kobj);
+	KUNIT_EXPECT_EQ(test, kref_read(&slot->kobj.kref), 0);
+
+	rc = pci_probe_reset_slot(slot);
+	KUNIT_EXPECT_EQ(test, rc, -ENOTTY);
+	KUNIT_EXPECT_EQ(test, fx->hotplug_probes, 0);
+	KUNIT_EXPECT_EQ(test, kref_read(&slot->kobj.kref), 0);
+#ifdef CONFIG_DEBUG_KOBJECT_RELEASE
+	flush_delayed_work(&slot->kobj.release);
+#endif
+}
+
+struct reset_test_acquire_wait_ctx {
+	struct pci_slot *slot;
+	struct completion started;
+	struct completion done;
+	struct hotplug_slot *hotplug;
+};
+
+static int reset_test_acquire_wait_worker(void *data)
+{
+	struct reset_test_acquire_wait_ctx *ctx = data;
+
+	complete(&ctx->started);
+	ctx->hotplug = pci_hotplug_reset_acquire(ctx->slot);
+	if (ctx->hotplug)
+		pci_hotplug_reset_release(ctx->hotplug);
+	complete(&ctx->done);
+	return 0;
+}
+
+static void reset_test_hotplug_acquire_slot_mutex(struct kunit *test)
+{
+	struct reset_test_fixture *fx = test->priv;
+	struct reset_test_acquire_wait_ctx ctx = { .slot = &fx->slot[0] };
+	struct task_struct *worker;
+	bool waiting = false;
+	int i, trylock_rc;
+
+	init_completion(&ctx.started);
+	init_completion(&ctx.done);
+	mutex_lock(&fx->slot[0].reset_lock);
+	worker = kthread_create(reset_test_acquire_wait_worker, &ctx,
+				"pci-reset-acquire-test");
+	if (IS_ERR(worker)) {
+		mutex_unlock(&fx->slot[0].reset_lock);
+		KUNIT_FAIL(test, "failed to create acquire worker\n");
+		return;
+	}
+	get_task_struct(worker);
+	wake_up_process(worker);
+	wait_for_completion(&ctx.started);
+	for (i = 0; i < 1000; i++) {
+		waiting = (READ_ONCE(worker->__state) & TASK_UNINTERRUPTIBLE) &&
+			  !completion_done(&ctx.done);
+		if (waiting)
+			break;
+		fsleep(1000);
+	}
+	KUNIT_EXPECT_TRUE(test, waiting);
+	trylock_rc = mutex_trylock(&pci_slot_mutex);
+	if (trylock_rc)
+		mutex_unlock(&pci_slot_mutex);
+	KUNIT_EXPECT_TRUE(test, trylock_rc);
+	mutex_unlock(&fx->slot[0].reset_lock);
+	wait_for_completion(&ctx.done);
+	kthread_stop_put(worker);
+	KUNIT_EXPECT_PTR_EQ(test, ctx.hotplug, &fx->hotplug);
+}
+
+static void reset_test_hotplug_acquire_publication(struct kunit *test)
+{
+	struct reset_test_fixture *fx = test->priv;
+	struct reset_test_acquire_wait_ctx ctx = { .slot = &fx->slot[0] };
+	struct task_struct *worker;
+	bool waiting = false, publication_wait = false;
+	int i;
+
+	init_completion(&ctx.started);
+	init_completion(&ctx.done);
+	mutex_lock(&pci_slot_mutex);
+	fx->slot[0].hotplug = NULL;
+	fx->hotplug.pci_slot = NULL;
+	mutex_unlock(&pci_slot_mutex);
+	mutex_lock(&fx->slot[0].reset_lock);
+	worker = kthread_create(reset_test_acquire_wait_worker, &ctx,
+				"pci-reset-publish-test");
+	if (IS_ERR(worker)) {
+		mutex_lock(&pci_slot_mutex);
+		fx->hotplug.pci_slot = &fx->slot[0];
+		fx->slot[0].hotplug = &fx->hotplug;
+		mutex_unlock(&pci_slot_mutex);
+		mutex_unlock(&fx->slot[0].reset_lock);
+		KUNIT_FAIL(test, "failed to create publication worker\n");
+		return;
+	}
+	get_task_struct(worker);
+	wake_up_process(worker);
+	wait_for_completion(&ctx.started);
+	for (i = 0; i < 1000; i++) {
+		waiting = (READ_ONCE(worker->__state) & TASK_UNINTERRUPTIBLE) &&
+			  !completion_done(&ctx.done);
+		if (waiting)
+			break;
+		fsleep(1000);
+	}
+	KUNIT_EXPECT_TRUE(test, waiting);
+	mutex_lock(&pci_slot_mutex);
+	mutex_unlock(&fx->slot[0].reset_lock);
+	for (i = 0; i < 1000; i++) {
+		publication_wait = mutex_get_owner(&fx->slot[0].reset_lock) ==
+				   (unsigned long)worker &&
+				   (READ_ONCE(worker->__state) & TASK_UNINTERRUPTIBLE) &&
+				   !completion_done(&ctx.done);
+		if (publication_wait)
+			break;
+		fsleep(1000);
+	}
+	KUNIT_EXPECT_TRUE(test, publication_wait);
+	fx->hotplug.pci_slot = &fx->slot[0];
+	fx->slot[0].hotplug = &fx->hotplug;
+	mutex_unlock(&pci_slot_mutex);
+	wait_for_completion(&ctx.done);
+	kthread_stop_put(worker);
+	KUNIT_EXPECT_PTR_EQ(test, ctx.hotplug, &fx->hotplug);
+}
+
+struct reset_test_hotplug_destroy_ctx {
+	struct completion started;
+	struct completion done;
+	struct completion released;
+	struct hotplug_slot *hotplug;
+};
+
+struct reset_test_race_slot {
+	struct pci_slot slot;
+	struct reset_test_hotplug_destroy_ctx *ctx;
+};
+
+static void reset_test_race_slot_release(struct kobject *kobj)
+{
+	struct reset_test_race_slot *race_slot =
+		container_of(kobj, struct reset_test_race_slot, slot.kobj);
+	struct reset_test_hotplug_destroy_ctx *ctx = race_slot->ctx;
+
+	kfree(race_slot);
+	complete(&ctx->released);
+}
+
+static const struct kobj_type reset_test_race_slot_ktype = {
+	.release = reset_test_race_slot_release,
+};
+
+static int reset_test_hotplug_destroy_worker(void *data)
+{
+	struct reset_test_hotplug_destroy_ctx *ctx = data;
+
+	complete(&ctx->started);
+	pci_hp_destroy(ctx->hotplug);
+	kfree(ctx->hotplug);
+	complete(&ctx->done);
+	return 0;
+}
+
+static bool reset_test_destroy_is_waiting(struct task_struct *worker,
+					  struct reset_test_hotplug_destroy_ctx *ctx)
+{
+	return mutex_get_owner(&pci_slot_mutex) != (unsigned long)worker &&
+	       (READ_ONCE(worker->__state) & TASK_UNINTERRUPTIBLE) &&
+	       !completion_done(&ctx->done);
+}
+
+static void reset_test_hotplug_reset_release_race(struct kunit *test)
+{
+	struct reset_test_fixture *fx = test->priv;
+	struct reset_test_hotplug_destroy_ctx ctx = {};
+	struct reset_test_race_slot *race_slot;
+	struct hotplug_slot *hotplug;
+	struct pci_slot *slot;
+	struct task_struct *worker;
+	int i, trylock_rc;
+
+	race_slot = kzalloc_obj(*race_slot, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, race_slot);
+	hotplug = kzalloc_obj(*hotplug, GFP_KERNEL);
+	if (!hotplug) {
+		kfree(race_slot);
+		KUNIT_FAIL(test, "failed to allocate hotplug slot\n");
+		return;
+	}
+	slot = &race_slot->slot;
+	race_slot->ctx = &ctx;
+	kobject_init(&slot->kobj, &reset_test_race_slot_ktype);
+	mutex_init(&slot->reset_lock);
+	slot->bus = &fx->bus[0];
+	slot->hotplug = hotplug;
+	hotplug->pci_slot = slot;
+	hotplug->ops = &fx->hotplug_ops;
+	ctx.hotplug = hotplug;
+	init_completion(&ctx.started);
+	init_completion(&ctx.done);
+	init_completion(&ctx.released);
+
+	hotplug = pci_hotplug_reset_acquire(slot);
+	if (!hotplug) {
+		KUNIT_FAIL(test, "failed to acquire hotplug reset lock\n");
+		goto out_put_slot;
+	}
+	KUNIT_EXPECT_EQ(test, kref_read(&slot->kobj.kref), 2);
+
+	worker = kthread_create(reset_test_hotplug_destroy_worker, &ctx,
+				"pci-reset-destroy-test");
+	if (IS_ERR(worker)) {
+		pci_hotplug_reset_release(hotplug);
+		KUNIT_FAIL(test, "failed to create hotplug destroy worker\n");
+		goto out_put_slot;
+	}
+	get_task_struct(worker);
+	wake_up_process(worker);
+	wait_for_completion(&ctx.started);
+	for (i = 0; i < 1000; i++) {
+		if (reset_test_destroy_is_waiting(worker, &ctx))
+			break;
+		fsleep(1000);
+	}
+	KUNIT_EXPECT_TRUE(test, reset_test_destroy_is_waiting(worker, &ctx));
+
+	trylock_rc = mutex_trylock(&pci_slot_mutex);
+	if (trylock_rc)
+		mutex_unlock(&pci_slot_mutex);
+	KUNIT_EXPECT_TRUE(test, trylock_rc);
+
+	pci_hotplug_reset_release(hotplug);
+	wait_for_completion(&ctx.done);
+	wait_for_completion(&ctx.released);
+	kthread_stop_put(worker);
+	return;
+
+out_put_slot:
+	kfree(ctx.hotplug);
+	kobject_put(&slot->kobj);
+	wait_for_completion(&ctx.released);
+}
+
+static int reset_test_config_read(struct pci_bus *bus, unsigned int devfn,
+				  int where, int size, u32 *value)
+{
+	*value = 0;
+	return 0;
+}
+
+static int reset_test_config_write(struct pci_bus *bus, unsigned int devfn,
+				   int where, int size, u32 value)
+{
+	struct reset_test_fixture *fx = kunit_get_current_test()->priv;
+
+	fx->config_writes++;
+	fx->last_config_where = where;
+	fx->last_config_value = value;
+	return 0;
+}
+
+#if defined(CONFIG_PCI_QUIRKS) && defined(CONFIG_PCIEPORTBUS)
+static int reset_test_link_config_read(struct pci_bus *bus, unsigned int devfn,
+				       int where, int size, u32 *value)
+{
+	struct reset_test_fixture *fx = kunit_get_current_test()->priv;
+
+	if (where == 0x40 + PCI_EXP_LNKSTA)
+		*value = fx->link_status;
+	else if (where == 0x40 + PCI_EXP_LNKCTL2)
+		*value = fx->link_control2;
+	else
+		*value = 0;
+	return 0;
+}
+
+static int reset_test_link_config_write(struct pci_bus *bus, unsigned int devfn,
+					int where, int size, u32 value)
+{
+	struct reset_test_fixture *fx = kunit_get_current_test()->priv;
+
+	reset_test_config_write(bus, devfn, where, size, value);
+	if (where != 0x40 + PCI_EXP_LNKCTL2)
+		return 0;
+
+	fx->target_speed_writes++;
+	fx->link_control2 = value;
+	if ((value & PCI_EXP_LNKCTL2_TLS) == PCI_EXP_LNKCTL2_TLS_2_5GT)
+		fx->link_status = PCI_EXP_LNKSTA_LBMS | PCI_EXP_LNKSTA_DLLLA |
+				  PCI_EXP_LNKSTA_CLS_2_5GB;
+	else
+		fx->link_status = PCI_EXP_LNKSTA_LBMS;
+	return 0;
+}
+
+struct reset_test_write_hold_ctx {
+	struct completion attempt;
+	struct completion attempted;
+	struct completion release;
+};
+
+static int reset_test_write_hold_worker(void *data)
+{
+	struct reset_test_write_hold_ctx *ctx = data;
+
+	complete(&ctx->attempt);
+	if (!wait_for_completion_timeout(&ctx->attempted, 10 * HZ))
+		return -ETIMEDOUT;
+	down_write(&pci_bus_sem);
+	if (!wait_for_completion_timeout(&ctx->release, 10 * HZ)) {
+		up_write(&pci_bus_sem);
+		return -ETIMEDOUT;
+	}
+	up_write(&pci_bus_sem);
+	return 0;
+}
+
+static void reset_test_pcie_retrain_locked(struct kunit *test)
+{
+	struct reset_test_fixture *fx = test->priv;
+	struct reset_test_write_hold_ctx ctx = {};
+	struct pci_dev *dev = &fx->upstream;
+	struct pci_ops ops = {
+		.read = reset_test_link_config_read,
+		.write = reset_test_link_config_write,
+	};
+	struct pci_ops *saved_ops = fx->bus[0].ops;
+	struct task_struct *worker;
+	bool waiting = false;
+	u16 lnksta, lnkctl2;
+	int i, rc;
+
+	dev->pcie_flags_reg = (PCI_EXP_TYPE_DOWNSTREAM << 4) | 2;
+	dev->pcie_cap = 0x40;
+	spin_lock_init(&dev->pcie_cap_lock);
+	dev->supported_speeds = PCI_EXP_LNKCAP2_SLS_2_5GB |
+				PCI_EXP_LNKCAP2_SLS_5_0GB |
+				PCI_EXP_LNKCAP2_SLS_8_0GB;
+	dev->link_active_reporting = 1;
+	dev->bus = &fx->bus[0];
+	fx->dev[0].supported_speeds = dev->supported_speeds;
+	fx->bus[0].cur_bus_speed = PCIE_SPEED_8_0GT;
+	fx->bus[0].ops = &ops;
+	fx->link_status = PCI_EXP_LNKSTA_LBMS | PCI_EXP_LNKSTA_CLS_8_0GB;
+	fx->link_control2 = PCI_EXP_LNKCTL2_TLS_8_0GT;
+	KUNIT_EXPECT_TRUE(test, pci_is_pcie(dev));
+	KUNIT_EXPECT_TRUE(test, pcie_downstream_port(dev));
+	KUNIT_EXPECT_TRUE(test, pcie_cap_has_lnkctl2(dev));
+	KUNIT_EXPECT_EQ(test, pcie_get_speed_cap(dev), PCIE_SPEED_8_0GT);
+	pcie_capability_read_word(dev, PCI_EXP_LNKSTA, &lnksta);
+	pcie_capability_read_word(dev, PCI_EXP_LNKCTL2, &lnkctl2);
+	KUNIT_EXPECT_EQ(test, lnksta, fx->link_status);
+	KUNIT_EXPECT_EQ(test, lnkctl2, fx->link_control2);
+	init_completion(&ctx.attempt);
+	init_completion(&ctx.attempted);
+	init_completion(&ctx.release);
+	worker = kthread_run(reset_test_write_hold_worker, &ctx,
+			     "pci-reset-retrain-writer");
+	if (IS_ERR(worker)) {
+		fx->bus[0].ops = saved_ops;
+		KUNIT_FAIL(test, "failed to create retrain writer\n");
+		return;
+	}
+	wait_for_completion(&ctx.attempt);
+	down_read(&pci_bus_sem);
+	complete(&ctx.attempted);
+	for (i = 0; i < 1000; i++) {
+		waiting = (READ_ONCE(worker->__state) & TASK_UNINTERRUPTIBLE) &&
+			  !completion_done(&ctx.release);
+		if (waiting)
+			break;
+		fsleep(1000);
+	}
+	KUNIT_EXPECT_TRUE(test, waiting);
+	rc = pcie_failed_link_retrain_locked(dev);
+	up_read(&pci_bus_sem);
+	complete(&ctx.release);
+	KUNIT_EXPECT_EQ(test, kthread_stop(worker), 0);
+	KUNIT_EXPECT_EQ(test, rc, -ETIMEDOUT);
+	KUNIT_EXPECT_EQ(test, fx->target_speed_writes, 3);
+	KUNIT_EXPECT_EQ(test, fx->link_control2 & PCI_EXP_LNKCTL2_TLS,
+			PCI_EXP_LNKCTL2_TLS_8_0GT);
+	fx->bus[0].ops = saved_ops;
+}
+#endif
+
+static void reset_test_scope_power_state_locking(struct kunit *test)
+{
+	struct reset_test_fixture *fx = test->priv;
+	struct pci_dev *devices[] = { &fx->dev[0] };
+	struct pci_reset_scope scope = {
+		.devices = devices,
+		.nr_devices = ARRAY_SIZE(devices),
+	};
+	struct pci_ops ops = {
+		.read = reset_test_config_read,
+		.write = reset_test_config_write,
+	};
+	struct pci_ops *saved_ops = fx->bus[0].ops;
+
+	fx->bus[0].ops = &ops;
+	fx->dev[0].current_state = PCI_D3hot;
+	kunit_activate_static_stub(test, pci_set_power_state,
+				   reset_test_power_state);
+	kunit_activate_static_stub(test, pci_set_power_state_locked,
+				   reset_test_power_state_locked);
+	device_lock(&fx->dev[0].dev);
+	down_read(&pci_bus_sem);
+	pci_reset_scope_save_and_disable(&scope);
+	up_read(&pci_bus_sem);
+	KUNIT_EXPECT_EQ(test, fx->power_state_calls, 0);
+	KUNIT_EXPECT_EQ(test, fx->power_state_locked_calls, 1);
+
+	pci_dev_save_and_disable(&fx->dev[0]);
+	device_unlock(&fx->dev[0].dev);
+	kunit_deactivate_static_stub(test, pci_set_power_state);
+	kunit_deactivate_static_stub(test, pci_set_power_state_locked);
+	fx->bus[0].ops = saved_ops;
+	fx->dev[0].current_state = PCI_D0;
+	fx->dev[0].state_saved = false;
+	KUNIT_EXPECT_EQ(test, fx->power_state_calls, 1);
+	KUNIT_EXPECT_EQ(test, fx->power_state_locked_calls, 1);
+}
+
+static void reset_test_restore_pasid_stage(struct kunit *test)
+{
+	struct reset_test_fixture *fx = test->priv;
+	struct pci_dev *pdev = &fx->dev[0];
+	struct pci_ops ops = {
+		.read = reset_test_config_read,
+		.write = reset_test_config_write,
+	};
+	struct pci_ops *saved_ops = fx->bus[0].ops;
+
+	pdev->pasid_enabled = 1;
+	pdev->pasid_cap = 0x100;
+	fx->bus[0].ops = &ops;
+	pci_restore_state_early(pdev, true);
+	KUNIT_EXPECT_EQ(test, fx->config_writes, 1);
+	KUNIT_EXPECT_EQ(test, fx->last_config_where,
+			0x100 + PCI_PASID_CTRL);
+	KUNIT_EXPECT_EQ(test, fx->last_config_value, PCI_PASID_CTRL_ENABLE);
+
+	fx->config_writes = 0;
+	pci_restore_state_late(pdev, true);
+	KUNIT_EXPECT_EQ(test, fx->config_writes, 0);
+	pci_restore_state_early(pdev, false);
+	KUNIT_EXPECT_EQ(test, fx->config_writes, 0);
+	pci_restore_state_late(pdev, false);
+	KUNIT_EXPECT_EQ(test, fx->config_writes, 1);
+	KUNIT_EXPECT_EQ(test, fx->last_config_where,
+			0x100 + PCI_PASID_CTRL);
+	fx->bus[0].ops = saved_ops;
+	pdev->pasid_enabled = 0;
+	pdev->pasid_cap = 0;
+}
+
+#if defined(CONFIG_HOTPLUG_PCI_PCIE)
+static int reset_test_pciehp_check_link_status(struct controller *ctrl,
+					       bool clear_events)
+{
+	struct reset_test_fixture *fx = kunit_get_current_test()->priv;
+
+	lockdep_assert_held(&ctrl->reset_lock);
+	lockdep_assert_held(&pci_rescan_remove_lock);
+	KUNIT_EXPECT_FALSE(kunit_get_current_test(), clear_events);
+	fx->link_checks++;
+	return 0;
+}
+
+static int reset_test_pciehp_query_power_fault(struct controller *ctrl)
+{
+	struct reset_test_fixture *fx = kunit_get_current_test()->priv;
+
+	lockdep_assert_held(&ctrl->reset_lock);
+	lockdep_assert_held(&pci_rescan_remove_lock);
+	fx->power_fault_queries++;
+	return 0;
+}
+
+struct reset_test_pciehp_fixture {
+	struct pci_bus parent;
+	struct pci_dev port;
+	struct pcie_device pcie;
+	struct controller ctrl;
+};
+
+static void reset_test_pciehp_configure_lock_handoff(struct kunit *test)
+{
+	struct reset_test_fixture *fx = test->priv;
+	struct reset_test_pciehp_fixture *fixture;
+	struct controller *ctrl;
+	int rc;
+
+	fixture = kunit_kzalloc(test, sizeof(*fixture), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, fixture);
+	ctrl = &fixture->ctrl;
+	fixture->pcie.port = &fx->upstream;
+	ctrl->pcie = &fixture->pcie;
+	init_rwsem(&ctrl->reset_lock);
+	kunit_activate_static_stub(test, pciehp_check_link_status,
+				   reset_test_pciehp_check_link_status);
+	kunit_activate_static_stub(test, pciehp_query_power_fault,
+				   reset_test_pciehp_query_power_fault);
+	down_read(&ctrl->reset_lock);
+	rc = pciehp_configure_device(ctrl);
+	lockdep_assert_held(&ctrl->reset_lock);
+	up_read(&ctrl->reset_lock);
+	kunit_deactivate_static_stub(test, pciehp_check_link_status);
+	kunit_deactivate_static_stub(test, pciehp_query_power_fault);
+	KUNIT_EXPECT_EQ(test, rc, -EEXIST);
+	KUNIT_EXPECT_EQ(test, fx->link_checks, 1);
+	KUNIT_EXPECT_EQ(test, fx->power_fault_queries, 1);
+	KUNIT_EXPECT_FALSE(test, mutex_is_locked(&pci_rescan_remove_lock));
+}
+
+static void reset_test_pciehp_unconfigure_lock_handoff(struct kunit *test)
+{
+	struct reset_test_pciehp_fixture *fixture;
+	struct controller *ctrl;
+
+	fixture = kunit_kzalloc(test, sizeof(*fixture), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, fixture);
+	ctrl = &fixture->ctrl;
+	fixture->port.subordinate = &fixture->parent;
+	fixture->pcie.port = &fixture->port;
+	ctrl->pcie = &fixture->pcie;
+	INIT_LIST_HEAD(&fixture->parent.devices);
+	INIT_LIST_HEAD(&fixture->parent.children);
+	init_rwsem(&ctrl->reset_lock);
+	down_read(&ctrl->reset_lock);
+	pciehp_unconfigure_device(ctrl, false);
+	lockdep_assert_held(&ctrl->reset_lock);
+	up_read(&ctrl->reset_lock);
+	KUNIT_EXPECT_FALSE(test, mutex_is_locked(&pci_rescan_remove_lock));
+}
+
+static void reset_test_pciehp_reset_trylock_contention(struct kunit *test)
+{
+	struct reset_test_fixture *fx = test->priv;
+	struct reset_test_pciehp_fixture *fixture;
+	struct controller *ctrl;
+	int rc;
+
+	fixture = kunit_kzalloc(test, sizeof(*fixture), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, fixture);
+	ctrl = &fixture->ctrl;
+	fixture->pcie.port = &fx->upstream;
+	ctrl->pcie = &fixture->pcie;
+	init_rwsem(&ctrl->reset_lock);
+	down_read(&ctrl->reset_lock);
+	rc = pciehp_reset_slot(&ctrl->hotplug_slot, false, true);
+	up_read(&ctrl->reset_lock);
+	KUNIT_EXPECT_EQ(test, rc, -EAGAIN);
+}
+
+struct reset_test_abba_ctx {
+	struct controller ctrl;
+	struct completion a_ready;
+	struct completion reset_started;
+	struct completion reset_done;
+	struct completion done;
+	struct task_struct *reset_task;
+	struct reset_test_fixture *fx;
+	bool waiting;
+	bool handoff_locked;
+	int rc;
+};
+
+static int reset_test_abba_reset_slot(struct hotplug_slot *slot, bool probe,
+				      bool bus_locked)
+{
+	struct reset_test_fixture *fx = kunit_get_current_test()->priv;
+	struct reset_test_abba_ctx *ctx = fx->abba;
+
+	if (probe)
+		return reset_test_hotplug_reset(slot, probe, bus_locked);
+	complete(&ctx->reset_started);
+	down_write_nested(&ctx->ctrl.reset_lock, 0);
+	up_write(&ctx->ctrl.reset_lock);
+	return reset_test_hotplug_reset(slot, probe, bus_locked);
+}
+
+static int reset_test_abba_lock_worker(void *data)
+{
+	struct reset_test_abba_ctx *ctx = data;
+	int i;
+
+	down_read(&ctx->ctrl.reset_lock);
+	complete(&ctx->a_ready);
+	if (wait_for_completion_timeout(&ctx->reset_started, HZ)) {
+		for (i = 0; i < 1000; i++) {
+			ctx->waiting = mutex_get_owner(&pci_rescan_remove_lock) ==
+				       (unsigned long)ctx->reset_task &&
+				       (READ_ONCE(ctx->reset_task->__state) &
+					TASK_UNINTERRUPTIBLE) &&
+				       !completion_done(&ctx->reset_done);
+			if (ctx->waiting)
+				break;
+			fsleep(1000);
+		}
+	}
+	pciehp_lock_rescan_remove(&ctx->ctrl);
+	ctx->handoff_locked = mutex_is_locked(&pci_rescan_remove_lock);
+	pci_unlock_rescan_remove();
+	up_read(&ctx->ctrl.reset_lock);
+	complete(&ctx->done);
+	return 0;
+}
+
+static void reset_test_pciehp_rescan_lock_order(struct kunit *test)
+{
+	struct reset_test_fixture *fx = test->priv;
+	struct reset_test_abba_ctx ctx = { .fx = fx, .reset_task = current };
+	struct task_struct *worker;
+
+	init_rwsem(&ctx.ctrl.reset_lock);
+	init_completion(&ctx.a_ready);
+	init_completion(&ctx.reset_started);
+	init_completion(&ctx.reset_done);
+	init_completion(&ctx.done);
+	fx->abba = &ctx;
+	fx->hotplug_ops.reset_slot = reset_test_abba_reset_slot;
+	list_del(&fx->slot[1].list);
+	reset_test_activate_stubs(test);
+
+	worker = kthread_create(reset_test_abba_lock_worker, &ctx,
+				"pci-reset-rescan-abba");
+	if (IS_ERR(worker)) {
+		list_add_tail(&fx->slot[1].list, &fx->bus[0].slots);
+		reset_test_deactivate_stubs(test);
+		fx->abba = NULL;
+		KUNIT_FAIL(test, "failed to create reset worker\n");
+		return;
+	}
+	get_task_struct(worker);
+	wake_up_process(worker);
+	wait_for_completion(&ctx.a_ready);
+	ctx.rc = pci_try_reset_bridge(&fx->upstream);
+	complete(&ctx.reset_done);
+	wait_for_completion(&ctx.done);
+	kthread_stop_put(worker);
+	list_add_tail(&fx->slot[1].list, &fx->bus[0].slots);
+	reset_test_deactivate_stubs(test);
+	fx->abba = NULL;
+	KUNIT_EXPECT_TRUE(test, ctx.waiting);
+	KUNIT_EXPECT_TRUE(test, ctx.handoff_locked);
+	KUNIT_EXPECT_EQ(test, ctx.rc, 0);
+}
+
+#endif /* CONFIG_HOTPLUG_PCI_PCIE */
+
+static void reset_test_locked_bus_wait(struct kunit *test)
+{
+	struct pci_bus *bus;
+	struct pci_dev *bridge;
+	struct completion started;
+	struct task_struct *worker;
+	bool contended;
+	int i, rc = 0;
+
+	bus = kunit_kzalloc(test, sizeof(*bus), GFP_KERNEL);
+	bridge = kunit_kzalloc(test, sizeof(*bridge), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, bus);
+	KUNIT_ASSERT_NOT_NULL(test, bridge);
+	INIT_LIST_HEAD(&bus->devices);
+	bridge->hdr_type = PCI_HEADER_TYPE_BRIDGE;
+	bridge->subordinate = bus;
+	init_completion(&started);
+
+	down_read(&pci_bus_sem);
+	worker = kthread_create(reset_test_write_lock_worker, &started,
+				"pci-reset-writer-test");
+	if (IS_ERR(worker)) {
+		up_read(&pci_bus_sem);
+		KUNIT_FAIL(test, "failed to create writer worker\n");
+		return;
+	}
+	get_task_struct(worker);
+	wake_up_process(worker);
+	wait_for_completion(&started);
+	for (i = 0; i < 1000 && !rwsem_is_contended(&pci_bus_sem); i++)
+		fsleep(1000);
+	contended = rwsem_is_contended(&pci_bus_sem);
+	if (contended)
+		rc = pci_bridge_wait_for_secondary_bus_locked(bridge, "lock test");
+	up_read(&pci_bus_sem);
+	kthread_stop_put(worker);
+
+	KUNIT_EXPECT_TRUE(test, contended);
+	if (contended)
+		KUNIT_EXPECT_EQ(test, rc, 0);
+}
+
+static void reset_test_reentrant_lock(struct kunit *test)
+{
+	if (!reset_test_lock_state_available())
+		kunit_info(test, "lock state assertions unavailable\n");
+
+	static const u16 expected[] = {
+		RESET_EVENT('S', 0), RESET_EVENT('S', 2),
+		RESET_EVENT('S', 4), RESET_EVENT('S', 5),
+		RESET_EVENT('S', 3),
+		RESET_EVENT('P', 0), RESET_EVENT('P', 2),
+		RESET_EVENT('P', 4), RESET_EVENT('P', 5),
+		RESET_EVENT('P', 3), RESET_EVENT('H', 0),
+		RESET_EVENT('E', 0), RESET_EVENT('I', 0), RESET_EVENT('L', 0),
+		RESET_EVENT('E', 2), RESET_EVENT('I', 2), RESET_EVENT('L', 2),
+		RESET_EVENT('E', 4), RESET_EVENT('I', 4), RESET_EVENT('L', 4),
+		RESET_EVENT('E', 5), RESET_EVENT('I', 5), RESET_EVENT('L', 5),
+		RESET_EVENT('E', 3), RESET_EVENT('I', 3), RESET_EVENT('L', 3),
+		RESET_EVENT('C', 0), RESET_EVENT('C', 2),
+		RESET_EVENT('C', 4), RESET_EVENT('C', 5),
+		RESET_EVENT('C', 3),
+	};
+	struct reset_test_fixture *fx = test->priv;
+	int rc;
+
+	reset_test_activate_stubs(test);
+	fx->recovery_remaining = 5;
+	pci_lock_rescan_remove();
+	reset_test_expect_lock_held(test, &pci_rescan_remove_lock, true);
+	rc = pci_reset_bus(&fx->dev[0]);
+	KUNIT_EXPECT_EQ(test, rc, 0);
+	KUNIT_EXPECT_EQ(test, fx->hotplug_probes, 2);
+	KUNIT_EXPECT_EQ(test, fx->physical_resets, 1);
+	KUNIT_EXPECT_EQ(test, fx->recovery_remaining, 0);
+	KUNIT_EXPECT_EQ(test, fx->callback_failures, 0);
+	reset_test_expect_lock_held(test, &pci_rescan_remove_lock, true);
+	reset_test_expect_events(test, expected, ARRAY_SIZE(expected));
+	pci_unlock_rescan_remove();
+	reset_test_deactivate_stubs(test);
+}
+
+static void reset_test_public_slot_prepare_failure(struct kunit *test)
+{
+	struct reset_test_fixture *fx = test->priv;
+	int rc;
+
+	if (!reset_test_lock_state_available())
+		kunit_info(test, "lock state assertions unavailable\n");
+
+	reset_test_activate_stubs(test);
+	fx->fail_id = 0;
+	rc = pci_reset_bus(&fx->dev[0]);
+	KUNIT_EXPECT_EQ(test, rc, -EIO);
+	KUNIT_EXPECT_EQ(test, fx->hotplug_probes, 2);
+	KUNIT_EXPECT_EQ(test, fx->physical_resets, 0);
+	KUNIT_EXPECT_EQ(test, fx->nr_events, 16);
+	if (fx->nr_events)
+		KUNIT_EXPECT_EQ(test, fx->events[fx->nr_events - 1],
+				RESET_EVENT('C', 3));
+	reset_test_expect_lock_held(test, &pci_bus_sem, false);
+
+	fx->nr_events = 0;
+	fx->physical_resets = 0;
+	fx->hotplug_probes = 0;
+	fx->fail_id = -1;
+	fx->physical_rc = -EIO;
+	fx->recovery_remaining = 5;
+	rc = pci_reset_bus(&fx->dev[0]);
+	KUNIT_EXPECT_EQ(test, rc, -EIO);
+	KUNIT_EXPECT_EQ(test, fx->hotplug_probes, 2);
+	KUNIT_EXPECT_EQ(test, fx->physical_resets, 1);
+	KUNIT_EXPECT_EQ(test, fx->recovery_remaining, 0);
+	KUNIT_EXPECT_EQ(test, fx->callback_failures, 0);
+	KUNIT_EXPECT_EQ(test, fx->nr_events, 31);
+	if (fx->nr_events)
+		KUNIT_EXPECT_EQ(test, fx->events[fx->nr_events - 1],
+				RESET_EVENT('C', 3));
+	reset_test_expect_lock_held(test, &pci_bus_sem, false);
+	reset_test_deactivate_stubs(test);
+}
+
+static void reset_test_public_bus_entry(struct kunit *test)
+{
+	if (!reset_test_lock_state_available())
+		kunit_info(test, "lock state assertions unavailable\n");
+
+	static const u16 expected[] = {
+		RESET_EVENT('S', 0), RESET_EVENT('S', 1),
+		RESET_EVENT('S', 2), RESET_EVENT('S', 4),
+		RESET_EVENT('S', 5), RESET_EVENT('S', 3),
+		RESET_EVENT('P', 0), RESET_EVENT('P', 1),
+		RESET_EVENT('P', 2), RESET_EVENT('P', 4),
+		RESET_EVENT('P', 5), RESET_EVENT('P', 3),
+		RESET_EVENT('B', 0),
+		RESET_EVENT('E', 0), RESET_EVENT('I', 0), RESET_EVENT('L', 0),
+		RESET_EVENT('E', 1), RESET_EVENT('I', 1), RESET_EVENT('L', 1),
+		RESET_EVENT('E', 2), RESET_EVENT('I', 2), RESET_EVENT('L', 2),
+		RESET_EVENT('E', 4), RESET_EVENT('I', 4), RESET_EVENT('L', 4),
+		RESET_EVENT('E', 5), RESET_EVENT('I', 5), RESET_EVENT('L', 5),
+		RESET_EVENT('E', 3), RESET_EVENT('I', 3), RESET_EVENT('L', 3),
+		RESET_EVENT('C', 0), RESET_EVENT('C', 1),
+		RESET_EVENT('C', 2), RESET_EVENT('C', 4),
+		RESET_EVENT('C', 5), RESET_EVENT('C', 3),
+	};
+	struct reset_test_fixture *fx = test->priv;
+	int rc;
+
+	reset_test_activate_stubs(test);
+	fx->dev[0].slot = NULL;
+	fx->recovery_remaining = 6;
+	rc = pci_reset_bus(&fx->dev[0]);
+	KUNIT_EXPECT_EQ(test, rc, 0);
+	KUNIT_EXPECT_EQ(test, fx->physical_resets, 1);
+	KUNIT_EXPECT_EQ(test, fx->recovery_remaining, 0);
+	KUNIT_EXPECT_EQ(test, fx->callback_failures, 0);
+	reset_test_expect_events(test, expected, ARRAY_SIZE(expected));
+	reset_test_expect_lock_held(test, &pci_bus_sem, false);
+
+	fx->nr_events = 0;
+	fx->physical_resets = 0;
+	fx->fail_id = 0;
+	rc = pci_reset_bus(&fx->dev[0]);
+	KUNIT_EXPECT_EQ(test, rc, -EIO);
+	KUNIT_EXPECT_EQ(test, fx->physical_resets, 0);
+	KUNIT_EXPECT_EQ(test, fx->nr_events, 19);
+	if (fx->nr_events)
+		KUNIT_EXPECT_EQ(test, fx->events[fx->nr_events - 1],
+				RESET_EVENT('C', 3));
+	reset_test_expect_lock_held(test, &pci_bus_sem, false);
+
+	fx->nr_events = 0;
+	fx->fail_id = -1;
+	fx->physical_rc = -EIO;
+	fx->recovery_remaining = 6;
+	fx->callback_failures = 0;
+	rc = pci_reset_bus(&fx->dev[0]);
+	KUNIT_EXPECT_EQ(test, rc, -EIO);
+	KUNIT_EXPECT_EQ(test, fx->physical_resets, 1);
+	KUNIT_EXPECT_EQ(test, fx->recovery_remaining, 0);
+	KUNIT_EXPECT_EQ(test, fx->callback_failures, 0);
+	reset_test_expect_events(test, expected, ARRAY_SIZE(expected));
+	reset_test_expect_lock_held(test, &pci_bus_sem, false);
+	reset_test_deactivate_stubs(test);
+}
+
+static void reset_test_public_probe_errors(struct kunit *test)
+{
+	struct reset_test_fixture *fx = test->priv;
+	int rc;
+
+	reset_test_activate_stubs(test);
+	fx->probe_rc = -EOPNOTSUPP;
+	rc = pci_reset_bus(&fx->dev[0]);
+	KUNIT_EXPECT_EQ(test, rc, -EOPNOTSUPP);
+	KUNIT_EXPECT_EQ(test, fx->hotplug_probes, 1);
+	KUNIT_EXPECT_EQ(test, fx->physical_resets, 0);
+	KUNIT_EXPECT_EQ(test, fx->nr_events, 0);
+	reset_test_expect_lock_held(test, &pci_bus_sem, false);
+
+	fx->probe_rc = -EIO;
+	rc = pci_reset_bus(&fx->dev[0]);
+	KUNIT_EXPECT_EQ(test, rc, -EIO);
+	KUNIT_EXPECT_EQ(test, fx->hotplug_probes, 2);
+	KUNIT_EXPECT_EQ(test, fx->physical_resets, 0);
+	KUNIT_EXPECT_EQ(test, fx->nr_events, 0);
+	reset_test_expect_lock_held(test, &pci_bus_sem, false);
+
+	fx->probe_rc = -ENOTTY;
+	rc = pci_reset_bus(&fx->dev[0]);
+	KUNIT_EXPECT_EQ(test, rc, 0);
+	KUNIT_EXPECT_EQ(test, fx->hotplug_probes, 3);
+	KUNIT_EXPECT_EQ(test, fx->physical_resets, 1);
+	reset_test_expect_lock_held(test, &pci_bus_sem, false);
+
+	fx->probe_rc = 0;
+	reset_test_deactivate_stubs(test);
+}
+
+static void reset_test_rescan_trylock_contention(struct kunit *test)
+{
+	struct reset_test_fixture *fx = test->priv;
+	int rc;
+
+	pci_lock_rescan_remove();
+	rc = pci_bus_error_reset(&fx->upstream);
+	KUNIT_EXPECT_EQ(test, rc, -EAGAIN);
+	rc = pci_try_reset_bridge(&fx->upstream);
+	KUNIT_EXPECT_EQ(test, rc, -EAGAIN);
+	pci_unlock_rescan_remove();
+	KUNIT_EXPECT_EQ(test, fx->physical_resets, 0);
+}
+
+static void reset_test_exit_null_priv(struct kunit *test)
+{
+	struct reset_test_fixture *fx = test->priv;
+
+	test->priv = NULL;
+	reset_test_exit(test);
+	test->priv = fx;
+}
+
+#if IS_ENABLED(CONFIG_PCI_IOV)
+static void reset_test_sriov_public_rejection(struct kunit *test)
+{
+	if (!reset_test_lock_state_available())
+		kunit_info(test, "lock state assertions unavailable\n");
+
+	static const u16 success[] = {
+		RESET_EVENT('S', 0), RESET_EVENT('S', 2),
+		RESET_EVENT('S', 4), RESET_EVENT('S', 5),
+		RESET_EVENT('S', 3),
+		RESET_EVENT('P', 0), RESET_EVENT('P', 2),
+		RESET_EVENT('P', 4), RESET_EVENT('P', 5),
+		RESET_EVENT('P', 3), RESET_EVENT('H', 0),
+		RESET_EVENT('E', 0), RESET_EVENT('I', 0), RESET_EVENT('L', 0),
+		RESET_EVENT('E', 2), RESET_EVENT('I', 2), RESET_EVENT('L', 2),
+		RESET_EVENT('E', 4), RESET_EVENT('I', 4), RESET_EVENT('L', 4),
+		RESET_EVENT('E', 5), RESET_EVENT('I', 5), RESET_EVENT('L', 5),
+		RESET_EVENT('E', 3), RESET_EVENT('I', 3), RESET_EVENT('L', 3),
+		RESET_EVENT('C', 0), RESET_EVENT('C', 2),
+		RESET_EVENT('C', 4), RESET_EVENT('C', 5),
+		RESET_EVENT('C', 3),
+	};
+	static const u16 virtual_success[] = {
+		RESET_EVENT('S', 0), RESET_EVENT('S', 2), RESET_EVENT('S', 3),
+		RESET_EVENT('P', 0), RESET_EVENT('P', 2), RESET_EVENT('P', 3),
+		RESET_EVENT('H', 0),
+		RESET_EVENT('E', 0), RESET_EVENT('I', 0), RESET_EVENT('L', 0),
+		RESET_EVENT('E', 2), RESET_EVENT('I', 2), RESET_EVENT('L', 2),
+		RESET_EVENT('E', 3), RESET_EVENT('I', 3), RESET_EVENT('L', 3),
+		RESET_EVENT('C', 0), RESET_EVENT('C', 2), RESET_EVENT('C', 3),
+	};
+	struct reset_test_fixture *fx = test->priv;
+	struct pci_sriov *sriov;
+	int rc;
+
+	sriov = kunit_kzalloc(test, sizeof(*sriov), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, sriov);
+	sriov->num_VFs = 1;
+	fx->dev[0].is_physfn = 1;
+	fx->dev[0].sriov = sriov;
+	reset_test_activate_stubs(test);
+	fx->fail_id = -1;
+	fx->physical_rc = 0;
+	rc = pci_reset_bus(&fx->dev[0]);
+	KUNIT_EXPECT_EQ(test, rc, 0);
+	KUNIT_EXPECT_EQ(test, fx->hotplug_probes, 2);
+	KUNIT_EXPECT_EQ(test, fx->physical_resets, 1);
+	reset_test_expect_events(test, success, ARRAY_SIZE(success));
+
+	fx->nr_events = 0;
+	fx->physical_resets = 0;
+	fx->hotplug_probes = 0;
+	reset_test_require_iommu(fx, &fx->dev[0]);
+	rc = pci_reset_bus(&fx->dev[0]);
+	KUNIT_EXPECT_EQ(test, rc, -EOPNOTSUPP);
+	KUNIT_EXPECT_EQ(test, fx->hotplug_probes, 1);
+	KUNIT_EXPECT_EQ(test, fx->physical_resets, 0);
+	KUNIT_EXPECT_EQ(test, fx->nr_events, 0);
+	reset_test_expect_lock_held(test, &pci_bus_sem, false);
+
+	reset_test_clear_iommu(fx, &fx->dev[0]);
+	fx->dev[2].subordinate = NULL;
+	fx->bus[1].self = NULL;
+	list_add_tail(&fx->bus[1].node, &fx->bus[0].children);
+	fx->dev[4].is_virtfn = 1;
+	fx->dev[4].physfn = &fx->dev[0];
+	fx->nr_events = 0;
+	fx->physical_resets = 0;
+	fx->hotplug_probes = 0;
+	fx->fail_id = -1;
+	fx->physical_rc = 0;
+	rc = pci_reset_bus(&fx->dev[0]);
+	KUNIT_EXPECT_EQ(test, rc, 0);
+	KUNIT_EXPECT_EQ(test, fx->hotplug_probes, 2);
+	KUNIT_EXPECT_EQ(test, fx->physical_resets, 1);
+	reset_test_expect_events(test, virtual_success, ARRAY_SIZE(virtual_success));
+
+	fx->nr_events = 0;
+	fx->physical_resets = 0;
+	fx->hotplug_probes = 0;
+	reset_test_require_iommu(fx, &fx->dev[4]);
+	rc = pci_reset_bus(&fx->dev[0]);
+	KUNIT_EXPECT_EQ(test, rc, -EOPNOTSUPP);
+	KUNIT_EXPECT_EQ(test, fx->hotplug_probes, 1);
+	KUNIT_EXPECT_EQ(test, fx->physical_resets, 0);
+	KUNIT_EXPECT_EQ(test, fx->nr_events, 0);
+	reset_test_clear_iommu(fx, &fx->dev[4]);
+	list_del_init(&fx->bus[1].node);
+	fx->dev[2].subordinate = &fx->bus[1];
+	fx->bus[1].self = &fx->dev[2];
+	fx->dev[4].is_virtfn = 0;
+	fx->dev[4].physfn = NULL;
+	reset_test_expect_lock_held(test, &pci_bus_sem, false);
+	reset_test_deactivate_stubs(test);
+}
+#endif
+
+static void reset_test_placeholder_scope(struct kunit *test)
+{
+	static const u16 expected[] = {
+		RESET_EVENT('S', 0), RESET_EVENT('S', 1),
+		RESET_EVENT('S', 2), RESET_EVENT('S', 4),
+		RESET_EVENT('S', 5), RESET_EVENT('S', 3),
+		RESET_EVENT('P', 0), RESET_EVENT('P', 1),
+		RESET_EVENT('P', 2), RESET_EVENT('P', 4),
+		RESET_EVENT('P', 5), RESET_EVENT('P', 3),
+		RESET_EVENT('H', 0),
+		RESET_EVENT('E', 0), RESET_EVENT('I', 0), RESET_EVENT('L', 0),
+		RESET_EVENT('E', 1), RESET_EVENT('I', 1), RESET_EVENT('L', 1),
+		RESET_EVENT('E', 2), RESET_EVENT('I', 2), RESET_EVENT('L', 2),
+		RESET_EVENT('E', 4), RESET_EVENT('I', 4), RESET_EVENT('L', 4),
+		RESET_EVENT('E', 5), RESET_EVENT('I', 5), RESET_EVENT('L', 5),
+		RESET_EVENT('E', 3), RESET_EVENT('I', 3), RESET_EVENT('L', 3),
+		RESET_EVENT('C', 0), RESET_EVENT('C', 1),
+		RESET_EVENT('C', 2), RESET_EVENT('C', 4),
+		RESET_EVENT('C', 5), RESET_EVENT('C', 3),
+	};
+	struct reset_test_fixture *fx = test->priv;
+	int i, rc;
+
+	reset_test_activate_stubs(test);
+	fx->slot[0].number = PCI_SLOT_PLACEHOLDER;
+	for (i = 0; i < ARRAY_SIZE(fx->dev); i++)
+		fx->dev[i].slot = NULL;
+	rc = pci_try_reset_slot(&fx->slot[0]);
+	KUNIT_EXPECT_EQ(test, rc, 0);
+	KUNIT_EXPECT_EQ(test, fx->hotplug_probes, 1);
+	KUNIT_EXPECT_EQ(test, fx->physical_resets, 1);
+	reset_test_expect_events(test, expected, ARRAY_SIZE(expected));
+	reset_test_deactivate_stubs(test);
+}
+
+static void reset_test_probe_error_priority(struct kunit *test)
+{
+	struct reset_test_fixture *fx = test->priv;
+	int rc;
+
+	reset_test_activate_stubs(test);
+	reset_test_require_iommu(fx, &fx->dev[0]);
+	fx->slot[0].hotplug = NULL;
+	rc = pci_try_reset_slot(&fx->slot[0]);
+	KUNIT_EXPECT_EQ(test, rc, -ENOTTY);
+	fx->bus[0].self = NULL;
+	rc = pci_try_reset_bus(&fx->bus[0]);
+	KUNIT_EXPECT_EQ(test, rc, -ENOTTY);
+	rc = pci_try_reset_bridge(&fx->upstream);
+	KUNIT_EXPECT_EQ(test, rc, -ENOTTY);
+	KUNIT_EXPECT_EQ(test, fx->physical_resets, 0);
+	reset_test_deactivate_stubs(test);
+}
+
+static void reset_test_restore_order(struct kunit *test)
+{
+	static const u16 with_iommu[] = {
+		RESET_EVENT('E', 0), RESET_EVENT('I', 0), RESET_EVENT('L', 0),
+		RESET_EVENT('C', 0),
+	};
+	static const u16 without_iommu[] = {
+		RESET_EVENT('R', 0), RESET_EVENT('C', 0),
+	};
+	struct reset_test_fixture *fx = test->priv;
+
+	reset_test_activate_stubs(test);
+	fx->dev[0].state_saved = true;
+	pci_dev_restore(&fx->dev[0], true);
+	KUNIT_EXPECT_FALSE(test, fx->dev[0].state_saved);
+	pci_dev_reset_done(&fx->dev[0]);
+	reset_test_expect_events(test, with_iommu, ARRAY_SIZE(with_iommu));
+	fx->nr_events = 0;
+	fx->dev[0].state_saved = true;
+	pci_dev_restore(&fx->dev[0], false);
+	KUNIT_EXPECT_FALSE(test, fx->dev[0].state_saved);
+	pci_dev_reset_done(&fx->dev[0]);
+	reset_test_expect_events(test, without_iommu, ARRAY_SIZE(without_iommu));
+	reset_test_deactivate_stubs(test);
+}
+
+static void reset_test_prepare_forward(struct kunit *test)
+{
+	static const u16 expected[] = {
+		RESET_EVENT('P', 0), RESET_EVENT('P', 2),
+		RESET_EVENT('P', 4), RESET_EVENT('P', 5),
+		RESET_EVENT('P', 3),
+	};
+	static const u16 restored[] = {
+		RESET_EVENT('E', 0), RESET_EVENT('I', 0), RESET_EVENT('L', 0),
+		RESET_EVENT('E', 2), RESET_EVENT('I', 2), RESET_EVENT('L', 2),
+		RESET_EVENT('E', 4), RESET_EVENT('I', 4), RESET_EVENT('L', 4),
+		RESET_EVENT('E', 5), RESET_EVENT('I', 5), RESET_EVENT('L', 5),
+		RESET_EVENT('E', 3), RESET_EVENT('I', 3), RESET_EVENT('L', 3),
+		RESET_EVENT('C', 0), RESET_EVENT('C', 2),
+		RESET_EVENT('C', 4), RESET_EVENT('C', 5),
+		RESET_EVENT('C', 3),
+	};
+	struct reset_test_fixture *fx = test->priv;
+	struct pci_dev *last = NULL;
+	int rc;
+
+	reset_test_activate_stubs(test);
+	down_read(&pci_bus_sem);
+	rc = reset_test_call_prepare(fx, &fx->slot[0], &last);
+	KUNIT_EXPECT_EQ(test, rc, 0);
+	reset_test_expect_events(test, expected, ARRAY_SIZE(expected));
+	KUNIT_EXPECT_PTR_EQ(test, last, &fx->dev[3]);
+	fx->nr_events = 0;
+	reset_test_call_restore(fx, &fx->slot[0], last);
+	reset_test_expect_events(test, restored, ARRAY_SIZE(restored));
+	up_read(&pci_bus_sem);
+	reset_test_deactivate_stubs(test);
+}
+
+static void reset_test_slot_prepare_failures(struct kunit *test)
+{
+	static const struct {
+		int fail_id;
+		u16 events[24];
+		unsigned int count;
+	} cases[] = {
+		{ 0, { RESET_EVENT('P', 0),
+		       RESET_EVENT('R', 0), RESET_EVENT('R', 2),
+		       RESET_EVENT('R', 4), RESET_EVENT('R', 5),
+		       RESET_EVENT('R', 3), RESET_EVENT('C', 0),
+		       RESET_EVENT('C', 2), RESET_EVENT('C', 4),
+		       RESET_EVENT('C', 5), RESET_EVENT('C', 3) }, 11 },
+		{ 4, { RESET_EVENT('P', 0), RESET_EVENT('P', 2),
+		       RESET_EVENT('P', 4),
+		       RESET_EVENT('E', 0), RESET_EVENT('I', 0), RESET_EVENT('L', 0),
+		       RESET_EVENT('E', 2), RESET_EVENT('I', 2), RESET_EVENT('L', 2),
+		       RESET_EVENT('R', 4), RESET_EVENT('R', 5),
+		       RESET_EVENT('R', 3), RESET_EVENT('C', 0),
+		       RESET_EVENT('C', 2), RESET_EVENT('C', 4),
+		       RESET_EVENT('C', 5), RESET_EVENT('C', 3) }, 17 },
+		{ 5, { RESET_EVENT('P', 0), RESET_EVENT('P', 2),
+		       RESET_EVENT('P', 4), RESET_EVENT('P', 5),
+		       RESET_EVENT('E', 0), RESET_EVENT('I', 0), RESET_EVENT('L', 0),
+		       RESET_EVENT('E', 2), RESET_EVENT('I', 2), RESET_EVENT('L', 2),
+		       RESET_EVENT('E', 4), RESET_EVENT('I', 4), RESET_EVENT('L', 4),
+		       RESET_EVENT('R', 5), RESET_EVENT('R', 3),
+		       RESET_EVENT('C', 0), RESET_EVENT('C', 2),
+		       RESET_EVENT('C', 4), RESET_EVENT('C', 5),
+		       RESET_EVENT('C', 3) }, 20 },
+		{ 3, { RESET_EVENT('P', 0), RESET_EVENT('P', 2),
+		       RESET_EVENT('P', 4), RESET_EVENT('P', 5),
+		       RESET_EVENT('P', 3),
+		       RESET_EVENT('E', 0), RESET_EVENT('I', 0), RESET_EVENT('L', 0),
+		       RESET_EVENT('E', 2), RESET_EVENT('I', 2), RESET_EVENT('L', 2),
+		       RESET_EVENT('E', 4), RESET_EVENT('I', 4), RESET_EVENT('L', 4),
+		       RESET_EVENT('E', 5), RESET_EVENT('I', 5), RESET_EVENT('L', 5),
+		       RESET_EVENT('R', 3), RESET_EVENT('C', 0),
+		       RESET_EVENT('C', 2), RESET_EVENT('C', 4),
+		       RESET_EVENT('C', 5), RESET_EVENT('C', 3) }, 23 },
+	};
+	struct reset_test_fixture *fx = test->priv;
+	struct pci_dev *last;
+	int i, rc;
+
+	reset_test_activate_stubs(test);
+	down_read(&pci_bus_sem);
+	for (i = 0; i < ARRAY_SIZE(cases); i++) {
+		fx->nr_events = 0;
+		fx->fail_id = cases[i].fail_id;
+		last = NULL;
+		rc = reset_test_call_prepare(fx, &fx->slot[0], &last);
+		KUNIT_EXPECT_EQ(test, rc, -EIO);
+		reset_test_call_restore(fx, &fx->slot[0], last);
+		reset_test_expect_events(test, cases[i].events, cases[i].count);
+	}
+	up_read(&pci_bus_sem);
+	reset_test_deactivate_stubs(test);
+}
+
+static void reset_test_bus_prepare_failure(struct kunit *test)
+{
+	static const u16 expected[] = {
+		RESET_EVENT('P', 0), RESET_EVENT('P', 1),
+		RESET_EVENT('P', 2),
+		RESET_EVENT('E', 0), RESET_EVENT('I', 0), RESET_EVENT('L', 0),
+		RESET_EVENT('E', 1), RESET_EVENT('I', 1), RESET_EVENT('L', 1),
+		RESET_EVENT('R', 2), RESET_EVENT('R', 4),
+		RESET_EVENT('R', 5), RESET_EVENT('R', 3),
+		RESET_EVENT('C', 0), RESET_EVENT('C', 1),
+		RESET_EVENT('C', 2), RESET_EVENT('C', 4),
+		RESET_EVENT('C', 5), RESET_EVENT('C', 3),
+	};
+	struct reset_test_fixture *fx = test->priv;
+	struct pci_dev *last = NULL;
+	int rc;
+
+	reset_test_activate_stubs(test);
+	down_read(&pci_bus_sem);
+	fx->fail_id = 2;
+	rc = reset_test_call_prepare(fx, NULL, &last);
+	KUNIT_EXPECT_EQ(test, rc, -EIO);
+	reset_test_call_restore_bus(fx, last);
+	reset_test_expect_events(test, expected, ARRAY_SIZE(expected));
+	up_read(&pci_bus_sem);
+	reset_test_deactivate_stubs(test);
+}
+
+static bool reset_test_event_present(struct reset_test_fixture *fx, u16 event)
+{
+	unsigned int i;
+
+	for (i = 0; i < fx->nr_events; i++) {
+		if (fx->events[i] == event)
+			return true;
+	}
+	return false;
+}
+
+static void reset_test_scope_growth_overflow(struct kunit *test)
+{
+	struct reset_test_fixture *fx = test->priv;
+	struct pci_reset_scope scope = {};
+	unsigned int count;
+
+	count = pci_reset_scope_count(&fx->bus[0], &fx->slot[0]);
+	scope.root = &fx->bus[0];
+	scope.capacity = count;
+	scope.devices = kcalloc(count, sizeof(*scope.devices), GFP_KERNEL);
+	scope.buses = kcalloc(count, sizeof(*scope.buses), GFP_KERNEL);
+	if (!scope.devices || !scope.buses) {
+		pci_reset_scope_free(&scope);
+		KUNIT_FAIL(test, "failed to allocate reset scope\n");
+		return;
+	}
+
+	fx->dev[1].slot = &fx->slot[0];
+	fx->dev[3].slot = &fx->slot[0];
+	fx->dev[3].subordinate = &fx->bus[1];
+	KUNIT_EXPECT_FALSE(test,
+			pci_reset_scope_fill(&scope, &fx->bus[0], &fx->slot[0]));
+
+	KUNIT_EXPECT_LE(test, scope.nr_devices, count);
+	KUNIT_EXPECT_LE(test, scope.nr_buses, count);
+	fx->dev[1].slot = &fx->slot[1];
+	fx->dev[3].slot = NULL;
+	fx->dev[3].subordinate = NULL;
+	pci_reset_scope_free(&scope);
+}
+
+static void reset_test_scope_restore_after_membership_change(struct kunit *test)
+{
+	struct reset_test_fixture *fx = test->priv;
+	struct pci_reset_scope scope = {};
+	struct pci_dev *last = NULL;
+	bool do_iommu = true;
+	int rc;
+
+	reset_test_activate_stubs(test);
+	down_read(&pci_bus_sem);
+	if (!pci_slot_trylock(&fx->slot[0])) {
+		up_read(&pci_bus_sem);
+		reset_test_deactivate_stubs(test);
+		KUNIT_FAIL(test, "failed to lock slot scope\n");
+		return;
+	}
+	rc = pci_reset_scope_capture(&scope, &fx->bus[0], &fx->slot[0]);
+	if (rc) {
+		pci_slot_unlock(&fx->slot[0]);
+		up_read(&pci_bus_sem);
+		pci_reset_scope_free(&scope);
+		reset_test_deactivate_stubs(test);
+		KUNIT_FAIL(test, "failed to capture slot scope\n");
+		return;
+	}
+
+	rc = pci_reset_scope_iommu_prepare(&scope, &last);
+	KUNIT_EXPECT_EQ(test, rc, 0);
+	KUNIT_EXPECT_TRUE(test,
+			reset_test_event_present(fx, RESET_EVENT('P', 0)));
+
+	fx->dev[0].slot = &fx->slot[1];
+	pci_reset_scope_restore(&scope, last, &do_iommu, "slot reset");
+	pci_reset_scope_done(&scope);
+
+	KUNIT_EXPECT_TRUE(test,
+			reset_test_event_present(fx, RESET_EVENT('E', 0)));
+	KUNIT_EXPECT_TRUE(test,
+			reset_test_event_present(fx, RESET_EVENT('I', 0)));
+	KUNIT_EXPECT_TRUE(test,
+			reset_test_event_present(fx, RESET_EVENT('L', 0)));
+	KUNIT_EXPECT_TRUE(test,
+			reset_test_event_present(fx, RESET_EVENT('C', 0)));
+	fx->dev[0].slot = &fx->slot[0];
+	pci_reset_scope_unlock(&scope);
+	pci_reset_scope_free(&scope);
+	up_read(&pci_bus_sem);
+	reset_test_deactivate_stubs(test);
+}
+
+struct reset_test_slot_change {
+	struct completion started;
+	struct completion done;
+	struct pci_dev *dev;
+	struct pci_slot *slot;
+};
+
+static int reset_test_slot_change_worker(void *data)
+{
+	struct reset_test_slot_change *ctx = data;
+
+	complete(&ctx->started);
+	down_read(&pci_bus_sem);
+	ctx->dev->slot = ctx->slot;
+	up_read(&pci_bus_sem);
+	complete(&ctx->done);
+	return 0;
+}
+
+static void reset_test_scope_lock_capture_atomicity(struct kunit *test)
+{
+	struct reset_test_fixture *fx = test->priv;
+	struct reset_test_slot_change ctx = {
+		.dev = &fx->dev[0],
+		.slot = &fx->slot[1],
+	};
+	struct pci_reset_scope scope = {};
+	struct task_struct *worker;
+	unsigned int i;
+	bool found = false;
+	int rc;
+
+	init_completion(&ctx.started);
+	init_completion(&ctx.done);
+	down_write(&pci_bus_sem);
+	if (!pci_slot_trylock(&fx->slot[0])) {
+		up_write(&pci_bus_sem);
+		KUNIT_FAIL(test, "failed to lock slot scope\n");
+		return;
+	}
+	worker = kthread_create(reset_test_slot_change_worker, &ctx,
+				"pci-reset-slot-change");
+	if (IS_ERR(worker)) {
+		pci_slot_unlock(&fx->slot[0]);
+		up_write(&pci_bus_sem);
+		KUNIT_FAIL(test, "failed to create slot change worker\n");
+		return;
+	}
+	get_task_struct(worker);
+	wake_up_process(worker);
+	wait_for_completion(&ctx.started);
+	fsleep(1000);
+	KUNIT_EXPECT_FALSE(test, try_wait_for_completion(&ctx.done));
+
+	rc = pci_reset_scope_capture(&scope, &fx->bus[0], &fx->slot[0]);
+	KUNIT_EXPECT_EQ(test, rc, 0);
+	for (i = 0; i < scope.nr_devices; i++) {
+		if (scope.devices[i] == &fx->dev[0])
+			found = true;
+	}
+	KUNIT_EXPECT_TRUE(test, found);
+
+	downgrade_write(&pci_bus_sem);
+	up_read(&pci_bus_sem);
+	wait_for_completion(&ctx.done);
+	KUNIT_EXPECT_FALSE(test,
+			pci_reset_scope_matches_top(&scope, &fx->bus[0], &fx->slot[0]));
+	pci_reset_scope_unlock(&scope);
+	pci_reset_scope_free(&scope);
+	kthread_stop_put(worker);
+
+	if (!pci_dev_trylock(&fx->dev[0]))
+		KUNIT_FAIL(test, "device lock leaked after scope cleanup\n");
+	pci_dev_unlock(&fx->dev[0]);
+	fx->dev[0].slot = &fx->slot[0];
+}
+
+static int reset_test_capture_nomem(struct pci_reset_scope *scope,
+				    struct pci_bus *bus, struct pci_slot *slot)
+{
+	return -ENOMEM;
+}
+
+static void reset_test_capture_failure_unlocks_all(struct kunit *test)
+{
+	struct reset_test_fixture *fx = test->priv;
+	int i, rc;
+
+	kunit_activate_static_stub(test, pci_reset_scope_capture,
+				   reset_test_capture_nomem);
+	rc = pci_try_reset_slot_locked(&fx->slot[0]);
+	kunit_deactivate_static_stub(test, pci_reset_scope_capture);
+
+	KUNIT_EXPECT_EQ(test, rc, -ENOMEM);
+	for (i = 0; i < ARRAY_SIZE(fx->dev); i++) {
+		KUNIT_EXPECT_TRUE(test, pci_dev_trylock(&fx->dev[i]));
+		pci_dev_unlock(&fx->dev[i]);
+	}
+	KUNIT_EXPECT_TRUE(test, pci_dev_trylock(&fx->upstream));
+	pci_dev_unlock(&fx->upstream);
+}
+
+#include "pci_kunit_group_test.c"
+
+static struct kunit_case reset_test_cases[] = {
+	KUNIT_CASE(reset_test_supported_scope),
+	KUNIT_CASE(reset_test_ats_missing_physfn),
+	KUNIT_CASE(reset_test_zero_ref_slot_rejected),
+	KUNIT_CASE_SLOW(reset_test_hotplug_reset_release_race),
+	KUNIT_CASE(reset_test_hotplug_acquire_slot_mutex),
+	KUNIT_CASE(reset_test_hotplug_acquire_publication),
+	KUNIT_CASE(reset_test_scope_power_state_locking),
+	KUNIT_CASE(reset_test_restore_pasid_stage),
+#if defined(CONFIG_PCI_QUIRKS) && defined(CONFIG_PCIEPORTBUS)
+	KUNIT_CASE(reset_test_pcie_retrain_locked),
+#endif
+#if defined(CONFIG_HOTPLUG_PCI_PCIE)
+	KUNIT_CASE(reset_test_pciehp_configure_lock_handoff),
+	KUNIT_CASE(reset_test_pciehp_unconfigure_lock_handoff),
+	KUNIT_CASE(reset_test_pciehp_reset_trylock_contention),
+	KUNIT_CASE(reset_test_pciehp_rescan_lock_order),
+#endif
+	KUNIT_CASE(reset_test_locked_bus_wait),
+	KUNIT_CASE(reset_test_reentrant_lock),
+	KUNIT_CASE(reset_test_public_slot_prepare_failure),
+	KUNIT_CASE(reset_test_public_bus_entry),
+	KUNIT_CASE(reset_test_public_probe_errors),
+	KUNIT_CASE(reset_test_rescan_trylock_contention),
+	KUNIT_CASE(reset_test_exit_null_priv),
+#if IS_ENABLED(CONFIG_PCI_IOV)
+	KUNIT_CASE(reset_test_sriov_public_rejection),
+#endif
+	KUNIT_CASE(reset_test_restore_order),
+	KUNIT_CASE(reset_test_scope_growth_overflow),
+	KUNIT_CASE(reset_test_scope_restore_after_membership_change),
+	KUNIT_CASE(reset_test_scope_lock_capture_atomicity),
+	KUNIT_CASE(reset_test_capture_failure_unlocks_all),
+	KUNIT_CASE(reset_test_prepare_forward),
+	KUNIT_CASE(reset_test_slot_prepare_failures),
+	KUNIT_CASE(reset_test_bus_prepare_failure),
+	KUNIT_CASE(reset_test_real_shared_group),
+	KUNIT_CASE(reset_test_real_dma_alias_rejected),
+	KUNIT_CASE(reset_test_real_dma_alias_hotplug),
+	KUNIT_CASE(reset_test_real_release_during_reset),
+	KUNIT_CASE(reset_test_real_release_old_domain),
+	KUNIT_CASE(reset_test_nogroup_release_exclusion),
+	KUNIT_CASE(reset_test_real_group_bus_refcount),
+	KUNIT_CASE(reset_test_placeholder_scope),
+	KUNIT_CASE(reset_test_probe_error_priority),
+	KUNIT_CASE(reset_test_multislot_required_fallback),
+	{}
+};
+
+static struct kunit_suite reset_test_suite = {
+	.name = "pci_reset_iommu_rework",
+	.init = reset_test_init,
+	.exit = reset_test_exit,
+	.test_cases = reset_test_cases,
+};
+
+kunit_test_suite(reset_test_suite);
-- 
2.47.3


