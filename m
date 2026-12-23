Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D000A606A334
	for <linuxppc-dev@archiver.kernel.org>; Wed, 23 Dec 2026 07:45:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=rMtq4xvG
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvPCB3jZQz30VL;
	Wed, 23 Dec 2026 18:44:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.30.111
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798011862;
	cv=none; b=H0FVA0VU7EeLCdC/oFnPHrK7AaSP9/il+LoLT/uKg6E2rw/TVLK642+CJvmVRcyDc5cpCbhNpwgmZVAp9rxaEsO79DC93U9ojXUU8lKzLhKU6HJUIZ/ciLZ+On7fBWfxV0OYUGUdHMuLxZJj3wirY7mWYQPnxHvHnpwh0j6HVEZ2LVxnvu5Hv9kJR4FyleHqydzCe5r0bKmSyQOSuCTIgNPMKqsOGLTpo13RbNNeHhTI+31+4In2VI0W59I6U+PsFTwlWszNabE0bZTxT2UiLJZNmLKwWM31eT1q5s3cQnHkCXNzy9dCLYyhUkUb722KVHPPRDUiQvIFTkieEQXdFA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798011862; c=relaxed/relaxed;
	bh=98oG5uZTK0LbSjdkGie/mloG5oqEokb03C4MyjdfKFM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Vy8QgMohxl762rU63HBJbBTwu7jyIT4WVLOK0V/W1/AZWpZ/33FHzDHi2wSFzbRt1YkYFSqp0rfyyk2v7tYsHJ8yKFAesjAOFHFCr/cB8kuykJW+ve5pUt12+NLCjU2iK6kEJE3wA8cHUZ551Aldh7G76cLml38weDw4nsdi4ACWgoG8uQkqyHs7wi1WzKD19jqbfOn5ro4OcjH7eGpotxBkhyU1MPThWz0b4u6WDw3dRd5KPe7bJ7R1eQ6ObQhU5mty1zsu4nnLd52wtTBoq3HuDKacC9JAzCzWlJFp94DBpr0PRVTNeGMCF0S/brR72H035TXZIAwcKnbNCk4tSA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com; dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=rMtq4xvG; dkim-atps=neutral; spf=pass (client-ip=115.124.30.111; helo=out30-111.freemail.mail.aliyun.com; envelope-from=jiangtianfeng@linux.alibaba.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.alibaba.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=rMtq4xvG;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.alibaba.com (client-ip=115.124.30.111; helo=out30-111.freemail.mail.aliyun.com; envelope-from=jiangtianfeng@linux.alibaba.com; receiver=lists.ozlabs.org)
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvPC759fWz2y2f
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 18:44:19 +1100 (AEDT)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798011852; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=98oG5uZTK0LbSjdkGie/mloG5oqEokb03C4MyjdfKFM=;
	b=rMtq4xvGIan1WkdU3zOIqgZZr6wMYMgmtBIFakaTn4Q3WceMf8LgPQf83BIwYP/oLn5WTbvy0SRvZ58CDSCxgYTODVF6uGFf2/72z5UJEIB6ORnUb15+1zMK9/K7P2JDjWdEoN1iAiHLg/aEqqkkVOdB3304a+zMDmRIfnUjhzE=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038246;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=37;SR=0;TI=SMTPD_---0XIEc0pY_1798011847;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIEc0pY_1798011847 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 15:44:09 +0800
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
Subject: [PATCH v3 9/9] PCI: KUnit: Test IOMMU-aware slot and bus resets
Date: Wed, 23 Dec 2026 15:43:35 +0800
Message-ID: <20261223074336.1022834-10-jiangtianfeng@linux.alibaba.com>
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

Add direct production-path coverage for reset scope and probe behavior,
IOMMU restore ordering, real shared groups and DMA aliases, SR-IOV and
virtual buses, placeholder slots, hotplug worker lifetime, and multislot
fallback.

Include a queued-writer test for the locked secondary-bus wait so it
cannot regress into recursive pci_bus_sem acquisition. The real-group
fixtures exercise actual recovery counters and group-handle replacement
rather than only modeling their results.

Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/iommu/iommu-priv.h         |   5 +
 drivers/iommu/iommu.c              |  24 +
 drivers/pci/Kconfig                |  10 +
 drivers/pci/pci.c                  |  38 ++
 drivers/pci/pci_kunit_group_test.c | 323 +++++++++++
 drivers/pci/pci_kunit_test.c       | 847 +++++++++++++++++++++++++++++
 6 files changed, 1247 insertions(+)
 create mode 100644 drivers/pci/pci_kunit_group_test.c
 create mode 100644 drivers/pci/pci_kunit_test.c

diff --git a/drivers/iommu/iommu-priv.h b/drivers/iommu/iommu-priv.h
index 81c5b5ce67ec..739171266ecc 100644
--- a/drivers/iommu/iommu-priv.h
+++ b/drivers/iommu/iommu-priv.h
@@ -56,6 +56,11 @@ int iommu_replace_group_handle(struct iommu_group *group,
 			       struct iommu_domain *new_domain,
 			       struct iommu_attach_handle *handle);
 
+#ifdef CONFIG_PCI_KUNIT_TEST
+int pci_reset_test_setup_default_domain(struct iommu_group *group);
+void pci_reset_test_group_cleanup(struct iommu_group *group);
+#endif
+
 #if IS_ENABLED(CONFIG_IOMMUFD_DRIVER_CORE) && IS_ENABLED(CONFIG_IRQ_MSI_IOMMU)
 int iommufd_sw_msi(struct iommu_domain *domain, struct msi_desc *desc,
 		   phys_addr_t msi_addr);
diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
index 1c3cb3691864..a77c6112dee9 100644
--- a/drivers/iommu/iommu.c
+++ b/drivers/iommu/iommu.c
@@ -35,6 +35,7 @@
 #include <linux/msi.h>
 #include <uapi/linux/iommufd.h>
 #include <linux/generic_pt/iommu.h>
+#include <kunit/static_stub.h>
 
 #include "dma-iommu.h"
 #include "iommu-priv.h"
@@ -4125,6 +4126,27 @@ int iommu_replace_group_handle(struct iommu_group *group,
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
+#endif
 
 static struct iommu_group *pci_reset_group_lock(struct pci_dev *pdev);
 
@@ -4160,6 +4182,7 @@ int pci_dev_reset_iommu_prepare(struct pci_dev *pdev)
 	void *entry;
 	int ret;
 
+	KUNIT_STATIC_STUB_REDIRECT(pci_dev_reset_iommu_prepare, pdev);
 
 	if (!pci_dev_reset_iommu_required(pdev))
 		return 0;
@@ -4361,6 +4384,7 @@ void pci_dev_reset_iommu_done(struct pci_dev *pdev)
 	unsigned long pasid;
 	void *entry;
 
+	KUNIT_STATIC_STUB_REDIRECT(pci_dev_reset_iommu_done, pdev);
 
 	if (!pci_dev_reset_iommu_required(pdev))
 		return;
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
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 5738e76d7035..b0b9b4eb63f7 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -35,6 +35,7 @@
 #include <linux/aer.h>
 #include <linux/bitfield.h>
 #include <linux/suspend.h>
+#include <kunit/static_stub.h>
 #include "pci.h"
 
 DEFINE_MUTEX(pci_slot_mutex);
@@ -1884,6 +1885,7 @@ static void pci_restore_config_space(struct pci_dev *pdev)
  */
 void pci_restore_state(struct pci_dev *dev)
 {
+	KUNIT_STATIC_STUB_REDIRECT(pci_restore_state, dev);
 
 	pci_restore_pcie_state(dev);
 	pci_restore_pasid_state(dev);
@@ -4813,6 +4815,8 @@ static int __pci_bridge_wait_for_secondary_bus(struct pci_dev *dev,
 	struct pci_dev *child __free(pci_dev_put) = NULL;
 	int delay;
 
+	KUNIT_STATIC_STUB_REDIRECT(pci_bridge_wait_for_secondary_bus, dev,
+				   reset_type);
 
 	if (pci_dev_is_disconnected(dev))
 		return 0;
@@ -4970,6 +4974,7 @@ void __weak pcibios_reset_secondary_bus(struct pci_dev *dev)
  */
 int pci_bridge_secondary_bus_reset(struct pci_dev *dev)
 {
+	KUNIT_STATIC_STUB_REDIRECT(pci_bridge_secondary_bus_reset, dev);
 
 	if (!dev->block_cfg_access)
 		pci_warn_once(dev, "unlocked secondary bus reset via: %pS\n",
@@ -4982,6 +4987,7 @@ EXPORT_SYMBOL_GPL(pci_bridge_secondary_bus_reset);
 
 int pci_bridge_secondary_bus_reset_locked(struct pci_dev *dev)
 {
+	KUNIT_STATIC_STUB_REDIRECT(pci_bridge_secondary_bus_reset_locked, dev);
 
 	lockdep_assert_held(&pci_bus_sem);
 	if (!dev->block_cfg_access)
@@ -5231,6 +5237,7 @@ static void pci_dev_reset_prepare(struct pci_dev *dev)
 
 static void pci_dev_save_and_disable_config(struct pci_dev *dev)
 {
+	KUNIT_STATIC_STUB_REDIRECT(pci_dev_save_and_disable_config, dev);
 
 	device_lock_assert(&dev->dev);
 
@@ -5257,6 +5264,7 @@ static void pci_dev_save_and_disable_config(struct pci_dev *dev)
 
 static void pci_dev_save_and_disable(struct pci_dev *dev)
 {
+	KUNIT_STATIC_STUB_REDIRECT(pci_dev_save_and_disable, dev);
 
 	pci_dev_reset_prepare(dev);
 	pci_dev_save_and_disable_config(dev);
@@ -5707,6 +5715,18 @@ static void pci_bus_restore_locked(struct pci_bus *bus, struct pci_dev *last,
 	}
 }
 
+#ifdef CONFIG_PCI_KUNIT_TEST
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
+#endif /* CONFIG_PCI_KUNIT_TEST */
 
 /*
  * Save and disable devices from the top of the tree down while holding
@@ -5748,6 +5768,20 @@ static void pci_slot_restore_locked(struct pci_slot *slot,
 	}
 }
 
+#ifdef CONFIG_PCI_KUNIT_TEST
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
+#endif /* CONFIG_PCI_KUNIT_TEST */
 
 static bool pci_bus_reset_iommu_supported(struct pci_bus *bus,
 					  struct pci_slot *slot)
@@ -7551,3 +7585,7 @@ static int __init pci_realloc_setup_params(void)
 	return 0;
 }
 pure_initcall(pci_realloc_setup_params);
+
+#ifdef CONFIG_PCI_KUNIT_TEST
+#include "pci_kunit_test.c"
+#endif
diff --git a/drivers/pci/pci_kunit_group_test.c b/drivers/pci/pci_kunit_group_test.c
new file mode 100644
index 000000000000..a1232ad1811a
--- /dev/null
+++ b/drivers/pci/pci_kunit_group_test.c
@@ -0,0 +1,323 @@
+// SPDX-License-Identifier: GPL-2.0
+#include "../iommu/iommu-priv.h"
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
+	bool bus_initialized;
+	bool upstream_initialized;
+	unsigned int nr_callbacks;
+	unsigned int physical_resets;
+	int callback_rc[5];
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
+static void reset_test_real_group_save(struct pci_dev *pdev)
+{
+	device_lock_assert(&pdev->dev);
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
+		/* The fixture owns dev_iommu and must not enter core deinit. */
+		rg->dev_iommu[i].iommu_dev = NULL;
+		rg->dev[i].dev.iommu = NULL;
+		if (rg->dev[i].dev.iommu_group)
+			iommu_group_remove_device(&rg->dev[i].dev);
+		if (rg->registered[i])
+			device_del(&rg->dev[i].dev);
+		if (rg->initialized[i])
+			put_device(&rg->dev[i].dev);
+	}
+	if (rg->group) {
+		pci_reset_test_group_cleanup(rg->group);
+		iommu_group_put(rg->group);
+	}
+	if (rg->upstream_initialized)
+		put_device(&rg->upstream.dev);
+	if (rg->bus_initialized)
+		put_device(&rg->bus.dev);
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
+		ret = device_add(&pdev->dev);
+		if (ret)
+			goto err;
+		rg->registered[i] = true;
+		pdev->dev.bus = &pci_bus_type;
+		pdev->bus = &rg->bus;
+		ret = iommu_group_add_device(rg->group, &pdev->dev);
+		if (ret)
+			goto err;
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
+	device_lock(&rg->dev[0].dev);
+	device_lock(&rg->dev[1].dev);
+	down_read(&pci_bus_sem);
+	kunit_activate_static_stub(test, pci_restore_state,
+				   reset_test_real_group_restore);
+	last = &rg->dev[1];
+	pci_bus_restore_locked(&rg->bus, last, &do_iommu);
+	pci_bus_restore_done_locked(&rg->bus);
+	kunit_deactivate_static_stub(test, pci_restore_state);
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
+				   reset_test_real_group_save);
+	kunit_activate_static_stub(test, pci_restore_state,
+				   reset_test_real_group_restore);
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
+	rg->dev[0].ats_cap = 1;
+	rg->dev[1].ats_cap = 0;
+	KUNIT_EXPECT_FALSE(test,
+		pci_dev_reset_iommu_alias_unsupported(&rg->dev[0]));
+	rg->dev[1].ats_cap = 1;
+	KUNIT_EXPECT_TRUE(test,
+		pci_dev_reset_iommu_alias_unsupported(&rg->dev[0]));
+
+	rc = pci_try_reset_bus(&rg->bus);
+	KUNIT_EXPECT_EQ(test, rc, -EOPNOTSUPP);
+	KUNIT_EXPECT_EQ(test, rg->physical_resets, 0);
+	kunit_deactivate_static_stub(test, pci_dev_save_and_disable);
+	kunit_deactivate_static_stub(test, pci_dev_save_and_disable_config);
+	kunit_deactivate_static_stub(test, pci_restore_state);
+	kunit_deactivate_static_stub(test, pci_bridge_secondary_bus_reset);
+	kunit_deactivate_static_stub(test,
+				     pci_bridge_secondary_bus_reset_locked);
+	reset_test_real_group_exit(test);
+}
+
+static void reset_test_multislot_required_fallback(struct kunit *test)
+{
+	struct reset_test_fixture *fx = test->priv;
+	struct reset_test_real_group *rg;
+	struct pci_slot slots[2] = {};
+	int i, rc;
+
+	reset_test_activate_stubs(test);
+	fx->slot[1].hotplug = &fx->hotplug;
+	rc = pci_try_reset_bridge(&fx->upstream);
+	KUNIT_EXPECT_EQ(test, rc, 0);
+	KUNIT_EXPECT_EQ(test, fx->hotplug_probes, 0);
+	KUNIT_EXPECT_EQ(test, fx->physical_resets, 1);
+	reset_test_deactivate_stubs(test);
+
+	KUNIT_ASSERT_EQ(test, reset_test_real_group_init(test), 0);
+	rg = reset_test_current_real_group(test);
+	INIT_LIST_HEAD(&rg->bus.slots);
+	for (i = 0; i < ARRAY_SIZE(slots); i++) {
+		kobject_init(&slots[i].kobj, &reset_test_slot_ktype);
+		slots[i].bus = &rg->bus;
+		list_add_tail(&slots[i].list, &rg->bus.slots);
+	}
+	kunit_activate_static_stub(test, pci_dev_save_and_disable,
+				   reset_test_real_group_save);
+	kunit_activate_static_stub(test, pci_dev_save_and_disable_config,
+				   reset_test_real_group_save);
+	kunit_activate_static_stub(test, pci_restore_state,
+				   reset_test_real_group_restore);
+	kunit_activate_static_stub(test, pci_bridge_secondary_bus_reset,
+				   reset_test_real_group_bus_reset);
+	kunit_activate_static_stub(test, pci_bridge_secondary_bus_reset_locked,
+				   reset_test_real_group_bus_reset);
+	rc = pci_try_reset_bridge(&rg->upstream);
+	KUNIT_EXPECT_EQ(test, rc, 0);
+	KUNIT_EXPECT_EQ(test, rg->physical_resets, 1);
+	kunit_deactivate_static_stub(test, pci_dev_save_and_disable);
+	kunit_deactivate_static_stub(test, pci_dev_save_and_disable_config);
+	kunit_deactivate_static_stub(test, pci_restore_state);
+	kunit_deactivate_static_stub(test, pci_bridge_secondary_bus_reset);
+	kunit_deactivate_static_stub(test,
+				     pci_bridge_secondary_bus_reset_locked);
+	for (i = 0; i < ARRAY_SIZE(slots); i++)
+		kobject_put(&slots[i].kobj);
+	reset_test_real_group_exit(test);
+}
diff --git a/drivers/pci/pci_kunit_test.c b/drivers/pci/pci_kunit_test.c
new file mode 100644
index 000000000000..ac7d78354fac
--- /dev/null
+++ b/drivers/pci/pci_kunit_test.c
@@ -0,0 +1,847 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <kunit/test.h>
+#include <kunit/static_stub.h>
+#include <linux/completion.h>
+#include <linux/kthread.h>
+
+#define RESET_EVENT(op, id) (((op) << 8) | (id))
+
+struct reset_test_real_group;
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
+	u16 events[96];
+	unsigned int nr_events;
+	unsigned int physical_resets;
+	unsigned int hotplug_probes;
+	unsigned int recovery_remaining;
+	unsigned int callback_failures;
+	int physical_rc;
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
+static void reset_test_restore(struct pci_dev *pdev)
+{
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
+		return 0;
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
+static void reset_test_exit(struct kunit *test)
+{
+	struct reset_test_fixture *fx = test->priv;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(fx->dev); i++)
+		put_device(&fx->dev[i].dev);
+	put_device(&fx->upstream.dev);
+	kobject_put(&fx->slot[1].kobj);
+	kobject_put(&fx->slot[0].kobj);
+	put_device(&fx->bus[1].dev);
+	put_device(&fx->bus[0].dev);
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
+	list_add_tail(&fx->slot[0].list, &fx->bus[0].slots);
+	list_add_tail(&fx->slot[1].list, &fx->bus[0].slots);
+	fx->slot[0].bus = &fx->bus[0];
+	fx->slot[0].hotplug = &fx->hotplug;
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
+	mutex_init(&fx->hotplug.reset_lock);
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
+				   reset_test_save);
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
+	static const u16 expected[] = {
+		RESET_EVENT('S', 0), RESET_EVENT('S', 2),
+		RESET_EVENT('S', 4), RESET_EVENT('S', 5),
+		RESET_EVENT('S', 3),
+		RESET_EVENT('P', 0), RESET_EVENT('P', 2),
+		RESET_EVENT('P', 4), RESET_EVENT('P', 5),
+		RESET_EVENT('P', 3), RESET_EVENT('H', 0),
+		RESET_EVENT('I', 0), RESET_EVENT('R', 0),
+		RESET_EVENT('I', 2), RESET_EVENT('R', 2),
+		RESET_EVENT('I', 4), RESET_EVENT('R', 4),
+		RESET_EVENT('I', 5), RESET_EVENT('R', 5),
+		RESET_EVENT('I', 3), RESET_EVENT('R', 3),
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
+	KUNIT_EXPECT_TRUE(test, lockdep_is_held(&pci_rescan_remove_lock) == LOCK_STATE_HELD);
+	rc = pci_reset_bus(&fx->dev[0]);
+	KUNIT_EXPECT_EQ(test, rc, 0);
+	KUNIT_EXPECT_EQ(test, fx->hotplug_probes, 2);
+	KUNIT_EXPECT_EQ(test, fx->physical_resets, 1);
+	KUNIT_EXPECT_EQ(test, fx->recovery_remaining, 0);
+	KUNIT_EXPECT_EQ(test, fx->callback_failures, 0);
+	KUNIT_EXPECT_TRUE(test, lockdep_is_held(&pci_rescan_remove_lock) == LOCK_STATE_HELD);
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
+	KUNIT_EXPECT_FALSE(test, lockdep_is_held(&pci_bus_sem) == LOCK_STATE_HELD);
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
+	KUNIT_EXPECT_EQ(test, fx->nr_events, 26);
+	if (fx->nr_events)
+		KUNIT_EXPECT_EQ(test, fx->events[fx->nr_events - 1],
+				RESET_EVENT('C', 3));
+	KUNIT_EXPECT_FALSE(test, lockdep_is_held(&pci_bus_sem) == LOCK_STATE_HELD);
+	reset_test_deactivate_stubs(test);
+}
+
+static void reset_test_public_bus_entry(struct kunit *test)
+{
+	static const u16 expected[] = {
+		RESET_EVENT('S', 0), RESET_EVENT('S', 1),
+		RESET_EVENT('S', 2), RESET_EVENT('S', 4),
+		RESET_EVENT('S', 5), RESET_EVENT('S', 3),
+		RESET_EVENT('P', 0), RESET_EVENT('P', 1),
+		RESET_EVENT('P', 2), RESET_EVENT('P', 4),
+		RESET_EVENT('P', 5), RESET_EVENT('P', 3),
+		RESET_EVENT('B', 0),
+		RESET_EVENT('I', 0), RESET_EVENT('R', 0),
+		RESET_EVENT('I', 1), RESET_EVENT('R', 1),
+		RESET_EVENT('I', 2), RESET_EVENT('R', 2),
+		RESET_EVENT('I', 4), RESET_EVENT('R', 4),
+		RESET_EVENT('I', 5), RESET_EVENT('R', 5),
+		RESET_EVENT('I', 3), RESET_EVENT('R', 3),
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
+	KUNIT_EXPECT_FALSE(test, lockdep_is_held(&pci_bus_sem) == LOCK_STATE_HELD);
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
+	KUNIT_EXPECT_FALSE(test, lockdep_is_held(&pci_bus_sem) == LOCK_STATE_HELD);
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
+	KUNIT_EXPECT_FALSE(test, lockdep_is_held(&pci_bus_sem) == LOCK_STATE_HELD);
+	reset_test_deactivate_stubs(test);
+}
+
+#if IS_ENABLED(CONFIG_PCI_IOV)
+static void reset_test_sriov_public_rejection(struct kunit *test)
+{
+	static const u16 success[] = {
+		RESET_EVENT('S', 0), RESET_EVENT('S', 2),
+		RESET_EVENT('S', 4), RESET_EVENT('S', 5),
+		RESET_EVENT('S', 3),
+		RESET_EVENT('P', 0), RESET_EVENT('P', 2),
+		RESET_EVENT('P', 4), RESET_EVENT('P', 5),
+		RESET_EVENT('P', 3), RESET_EVENT('H', 0),
+		RESET_EVENT('I', 0), RESET_EVENT('R', 0),
+		RESET_EVENT('I', 2), RESET_EVENT('R', 2),
+		RESET_EVENT('I', 4), RESET_EVENT('R', 4),
+		RESET_EVENT('I', 5), RESET_EVENT('R', 5),
+		RESET_EVENT('I', 3), RESET_EVENT('R', 3),
+		RESET_EVENT('C', 0), RESET_EVENT('C', 2),
+		RESET_EVENT('C', 4), RESET_EVENT('C', 5),
+		RESET_EVENT('C', 3),
+	};
+	static const u16 virtual_success[] = {
+		RESET_EVENT('S', 0), RESET_EVENT('S', 2), RESET_EVENT('S', 3),
+		RESET_EVENT('P', 0), RESET_EVENT('P', 2), RESET_EVENT('P', 3),
+		RESET_EVENT('H', 0),
+		RESET_EVENT('I', 0), RESET_EVENT('R', 0),
+		RESET_EVENT('I', 2), RESET_EVENT('R', 2),
+		RESET_EVENT('I', 3), RESET_EVENT('R', 3),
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
+	KUNIT_EXPECT_FALSE(test, lockdep_is_held(&pci_bus_sem) == LOCK_STATE_HELD);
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
+	KUNIT_EXPECT_FALSE(test, lockdep_is_held(&pci_bus_sem) == LOCK_STATE_HELD);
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
+		RESET_EVENT('I', 0), RESET_EVENT('R', 0),
+		RESET_EVENT('I', 1), RESET_EVENT('R', 1),
+		RESET_EVENT('I', 2), RESET_EVENT('R', 2),
+		RESET_EVENT('I', 4), RESET_EVENT('R', 4),
+		RESET_EVENT('I', 5), RESET_EVENT('R', 5),
+		RESET_EVENT('I', 3), RESET_EVENT('R', 3),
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
+		RESET_EVENT('I', 0), RESET_EVENT('R', 0), RESET_EVENT('C', 0),
+	};
+	static const u16 without_iommu[] = {
+		RESET_EVENT('R', 0), RESET_EVENT('C', 0),
+	};
+	struct reset_test_fixture *fx = test->priv;
+
+	reset_test_activate_stubs(test);
+	pci_dev_restore(&fx->dev[0], true);
+	pci_dev_reset_done(&fx->dev[0]);
+	reset_test_expect_events(test, with_iommu, ARRAY_SIZE(with_iommu));
+	fx->nr_events = 0;
+	pci_dev_restore(&fx->dev[0], false);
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
+		RESET_EVENT('I', 0), RESET_EVENT('R', 0),
+		RESET_EVENT('I', 2), RESET_EVENT('R', 2),
+		RESET_EVENT('I', 4), RESET_EVENT('R', 4),
+		RESET_EVENT('I', 5), RESET_EVENT('R', 5),
+		RESET_EVENT('I', 3), RESET_EVENT('R', 3),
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
+		       RESET_EVENT('I', 0), RESET_EVENT('R', 0),
+		       RESET_EVENT('I', 2), RESET_EVENT('R', 2),
+		       RESET_EVENT('R', 4), RESET_EVENT('R', 5),
+		       RESET_EVENT('R', 3), RESET_EVENT('C', 0),
+		       RESET_EVENT('C', 2), RESET_EVENT('C', 4),
+		       RESET_EVENT('C', 5), RESET_EVENT('C', 3) }, 15 },
+		{ 5, { RESET_EVENT('P', 0), RESET_EVENT('P', 2),
+		       RESET_EVENT('P', 4), RESET_EVENT('P', 5),
+		       RESET_EVENT('I', 0), RESET_EVENT('R', 0),
+		       RESET_EVENT('I', 2), RESET_EVENT('R', 2),
+		       RESET_EVENT('I', 4), RESET_EVENT('R', 4),
+		       RESET_EVENT('R', 5), RESET_EVENT('R', 3),
+		       RESET_EVENT('C', 0), RESET_EVENT('C', 2),
+		       RESET_EVENT('C', 4), RESET_EVENT('C', 5),
+		       RESET_EVENT('C', 3) }, 17 },
+		{ 3, { RESET_EVENT('P', 0), RESET_EVENT('P', 2),
+		       RESET_EVENT('P', 4), RESET_EVENT('P', 5),
+		       RESET_EVENT('P', 3),
+		       RESET_EVENT('I', 0), RESET_EVENT('R', 0),
+		       RESET_EVENT('I', 2), RESET_EVENT('R', 2),
+		       RESET_EVENT('I', 4), RESET_EVENT('R', 4),
+		       RESET_EVENT('I', 5), RESET_EVENT('R', 5),
+		       RESET_EVENT('R', 3), RESET_EVENT('C', 0),
+		       RESET_EVENT('C', 2), RESET_EVENT('C', 4),
+		       RESET_EVENT('C', 5), RESET_EVENT('C', 3) }, 19 },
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
+		RESET_EVENT('I', 0), RESET_EVENT('R', 0),
+		RESET_EVENT('I', 1), RESET_EVENT('R', 1),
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
+#include "pci_kunit_group_test.c"
+
+static struct kunit_case reset_test_cases[] = {
+	KUNIT_CASE(reset_test_supported_scope),
+	KUNIT_CASE(reset_test_locked_bus_wait),
+	KUNIT_CASE(reset_test_reentrant_lock),
+	KUNIT_CASE(reset_test_public_slot_prepare_failure),
+	KUNIT_CASE(reset_test_public_bus_entry),
+#if IS_ENABLED(CONFIG_PCI_IOV)
+	KUNIT_CASE(reset_test_sriov_public_rejection),
+#endif
+	KUNIT_CASE(reset_test_restore_order),
+	KUNIT_CASE(reset_test_prepare_forward),
+	KUNIT_CASE(reset_test_slot_prepare_failures),
+	KUNIT_CASE(reset_test_bus_prepare_failure),
+	KUNIT_CASE(reset_test_real_shared_group),
+	KUNIT_CASE(reset_test_real_dma_alias_rejected),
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


