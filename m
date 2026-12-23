Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B79606A337
	for <linuxppc-dev@archiver.kernel.org>; Wed, 23 Dec 2026 07:44:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=UkYfJQlm
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvPC163mGz2yDc;
	Wed, 23 Dec 2026 18:44:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.30.99
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798011853;
	cv=none; b=O2nbLR2RWZVXpVdC6BJNdIacAWlYVE1GzuW9GM5Jf8rSpQHtLGdKlwVuuHhoxG/ag1GfZXeFgFjtuQcMgsAOJrV3yaDHGnm9XUiHmcXMYo+j4uPijKrMq/GdVfRvfPHipWVn5KQSQqhl8KkNyyckG8WD3sePEDSpgy83HpxDlu711HviZyxl78Df/lE0fzvNk7QWCJrV00oiSTa4RKbwKxXnSqi7Qi+5jVYi4aDNvTWHMb89tycIsK02nVGOxz9OyjDE4VmTxdT6ykFP77tn3Ah27m9hv82KVShs1KKYMGy7iBcDofPgo081lLLjUCJyKooabI3ADCn16UgVFYIRYg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798011853; c=relaxed/relaxed;
	bh=3TD2sXKrpXM0Jkw1qZd9yVDVy0vI7y0rFqWTgmdeILs=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=jNPzK0XfQTTJ4fkeXqkqTID2XYl6l54mgNzim3+FqCpHUu+06dwqEmed2necXFQmm8QsZmXlWKGlOufORoI7C+SMVqSYlvo4J6pIeFz28vhshHOFWIU39rlsQ1gsDKlmPsyuV9frFFTE3ws4iuwngnIBME1zpWV2+yJEYXT45jGO7Qqwd8KVB0zs6KYpfRf4dASq5uLrh8umCZImA3q1scibbe2y/bMduQSlAK8sswOnzLR8pD6qgx6hwMb98IT2G9HZCpIittBhq7WWltfqf+MhLUmMsnqGgxnjlIMlwyo9VM02bRSxjnDzZZoziHiw0yjqGu3ur67/zoADC/wIGg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com; dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=UkYfJQlm; dkim-atps=neutral; spf=pass (client-ip=115.124.30.99; helo=out30-99.freemail.mail.aliyun.com; envelope-from=jiangtianfeng@linux.alibaba.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.alibaba.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=UkYfJQlm;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.alibaba.com (client-ip=115.124.30.99; helo=out30-99.freemail.mail.aliyun.com; envelope-from=jiangtianfeng@linux.alibaba.com; receiver=lists.ozlabs.org)
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvPC01mBkz2y2f
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 18:44:11 +1100 (AEDT)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798011847; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=3TD2sXKrpXM0Jkw1qZd9yVDVy0vI7y0rFqWTgmdeILs=;
	b=UkYfJQlm9zrKxOC7jeUfXsKAN63JxN3nUQ67OmglDGbUMTHoBt9phlJLRxEUYp6DSel1gKj/SCHLsyWr+gGw3ujBDzlHXDE3A5WQovbxLvORR5Ge6m29iXSNWaL3G7OWWsfoAnB1Bjyhk7aruatelmqi9nALauVzwJd3XBKS//Q=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R191e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037045043;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=37;SR=0;TI=SMTPD_---0XIEc0ne_1798011843;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIEc0ne_1798011843 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 15:44:04 +0800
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
Subject: [PATCH v3 7/9] PCI: Block IOMMU activity during slot and bus resets
Date: Wed, 23 Dec 2026 15:43:33 +0800
Message-ID: <20261223074336.1022834-8-jiangtianfeng@linux.alibaba.com>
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

Slot and bus resets can affect several functions and all devices behind
a bridge. Capture a referenced reset scope, lock and recheck the
topology, and prepare IOMMU blocking in forward order before the
physical reset.

Restore each device with IOMMU done followed by config restoration, then
invoke driver reset_done only after the entire scope is recovered. Keep
non-ATS and non-IOMMU SR-IOV paths working, handle placeholder slots as
the full bus, and reject unsafe DMA-alias topologies.

Share the same applicability checks between probing and execution while
preserving the native -ENOTTY priority and ordinary function reset
semantics.

Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/pci/pci.c | 492 ++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 433 insertions(+), 59 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index a1119444239d..a32623b2f78a 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -1883,6 +1883,7 @@ static void pci_restore_config_space(struct pci_dev *pdev)
  */
 void pci_restore_state(struct pci_dev *dev)
 {
+
 	pci_restore_pcie_state(dev);
 	pci_restore_pasid_state(dev);
 	pci_restore_pri_state(dev);
@@ -4811,6 +4812,7 @@ static int __pci_bridge_wait_for_secondary_bus(struct pci_dev *dev,
 	struct pci_dev *child __free(pci_dev_put) = NULL;
 	int delay;
 
+
 	if (pci_dev_is_disconnected(dev))
 		return 0;
 
@@ -4967,6 +4969,7 @@ void __weak pcibios_reset_secondary_bus(struct pci_dev *dev)
  */
 int pci_bridge_secondary_bus_reset(struct pci_dev *dev)
 {
+
 	if (!dev->block_cfg_access)
 		pci_warn_once(dev, "unlocked secondary bus reset via: %pS\n",
 			      __builtin_return_address(0));
@@ -5208,7 +5211,7 @@ void pci_dev_unlock(struct pci_dev *dev)
 }
 EXPORT_SYMBOL_GPL(pci_dev_unlock);
 
-static void pci_dev_save_and_disable(struct pci_dev *dev)
+static void pci_dev_reset_prepare(struct pci_dev *dev)
 {
 	const struct pci_error_handlers *err_handler =
 			dev->driver ? dev->driver->err_handler : NULL;
@@ -5223,6 +5226,12 @@ static void pci_dev_save_and_disable(struct pci_dev *dev)
 		err_handler->reset_prepare(dev);
 	else if (dev->driver)
 		pci_warn(dev, "resetting");
+}
+
+static void pci_dev_save_and_disable_config(struct pci_dev *dev)
+{
+
+	device_lock_assert(&dev->dev);
 
 	/*
 	 * Wake-up device prior to save.  PM registers default to D0 after
@@ -5245,12 +5254,24 @@ static void pci_dev_save_and_disable(struct pci_dev *dev)
 	pci_write_config_word(dev, PCI_COMMAND, PCI_COMMAND_INTX_DISABLE);
 }
 
-static void pci_dev_restore(struct pci_dev *dev)
+static void pci_dev_save_and_disable(struct pci_dev *dev)
 {
-	const struct pci_error_handlers *err_handler =
-			dev->driver ? dev->driver->err_handler : NULL;
 
+	pci_dev_reset_prepare(dev);
+	pci_dev_save_and_disable_config(dev);
+}
+
+static void pci_dev_restore(struct pci_dev *dev, bool do_iommu)
+{
+	if (do_iommu)
+		pci_dev_reset_iommu_done(dev);
 	pci_restore_state(dev);
+}
+
+static void pci_dev_reset_done(struct pci_dev *dev)
+{
+	const struct pci_error_handlers *err_handler =
+			dev->driver ? dev->driver->err_handler : NULL;
 
 	/*
 	 * dev->driver->err_handler->reset_done() is protected against
@@ -5402,7 +5423,8 @@ int pci_reset_function(struct pci_dev *dev)
 
 	rc = __pci_reset_function_locked(dev);
 
-	pci_dev_restore(dev);
+	pci_dev_restore(dev, false);
+	pci_dev_reset_done(dev);
 	pci_dev_unlock(dev);
 
 	if (bridge)
@@ -5444,7 +5466,8 @@ int pci_reset_function_locked(struct pci_dev *dev)
 
 	rc = __pci_reset_function_locked(dev);
 
-	pci_dev_restore(dev);
+	pci_dev_restore(dev, false);
+	pci_dev_reset_done(dev);
 
 	return rc;
 }
@@ -5468,7 +5491,8 @@ int pci_try_reset_function(struct pci_dev *dev)
 
 	pci_dev_save_and_disable(dev);
 	rc = __pci_reset_function_locked(dev);
-	pci_dev_restore(dev);
+	pci_dev_restore(dev, false);
+	pci_dev_reset_done(dev);
 	pci_dev_unlock(dev);
 
 	return rc;
@@ -5497,21 +5521,33 @@ static void pci_bus_lock(struct pci_bus *bus);
 static void pci_bus_unlock(struct pci_bus *bus);
 static int pci_bus_trylock(struct pci_bus *bus);
 
+static bool pci_dev_in_reset_slot(const struct pci_dev *dev,
+				  const struct pci_slot *slot)
+{
+	if (!slot || slot->number == PCI_SLOT_PLACEHOLDER)
+		return true;
+	return dev->slot && dev->slot == slot;
+}
+
 /* Lock devices from the top of the tree down */
 static void __pci_bus_lock(struct pci_bus *bus, struct pci_slot *slot)
 {
 	struct pci_dev *dev, *bridge = bus->self;
 
-	if (bridge)
+	if (bridge) {
 		pci_dev_lock(bridge);
+		pci_dev_get(bridge);
+	}
 
 	list_for_each_entry(dev, &bus->devices, bus_list) {
-		if (slot && (!dev->slot || dev->slot != slot))
+		if (!pci_dev_in_reset_slot(dev, slot))
 			continue;
 		if (dev->subordinate)
 			pci_bus_lock(dev->subordinate);
-		else
+		else {
 			pci_dev_lock(dev);
+			pci_dev_get(dev);
+		}
 	}
 }
 
@@ -5521,16 +5557,20 @@ static void __pci_bus_unlock(struct pci_bus *bus, struct pci_slot *slot)
 	struct pci_dev *dev, *bridge = bus->self;
 
 	list_for_each_entry(dev, &bus->devices, bus_list) {
-		if (slot && (!dev->slot || dev->slot != slot))
+		if (!pci_dev_in_reset_slot(dev, slot))
 			continue;
 		if (dev->subordinate)
 			pci_bus_unlock(dev->subordinate);
-		else
+		else {
 			pci_dev_unlock(dev);
+			pci_dev_put(dev);
+		}
 	}
 
-	if (bridge)
+	if (bridge) {
 		pci_dev_unlock(bridge);
+		pci_dev_put(bridge);
+	}
 }
 
 /* Return 1 on successful lock, 0 on contention */
@@ -5540,30 +5580,38 @@ static int __pci_bus_trylock(struct pci_bus *bus, struct pci_slot *slot)
 
 	if (bridge && !pci_dev_trylock(bridge))
 		return 0;
+	if (bridge)
+		pci_dev_get(bridge);
 
 	list_for_each_entry(dev, &bus->devices, bus_list) {
-		if (slot && (!dev->slot || dev->slot != slot))
+		if (!pci_dev_in_reset_slot(dev, slot))
 			continue;
 		if (dev->subordinate) {
 			if (!pci_bus_trylock(dev->subordinate))
 				goto unlock;
 		} else if (!pci_dev_trylock(dev))
 			goto unlock;
+		else
+			pci_dev_get(dev);
 	}
 	return 1;
 
 unlock:
 	list_for_each_entry_continue_reverse(dev, &bus->devices, bus_list) {
-		if (slot && (!dev->slot || dev->slot != slot))
+		if (!pci_dev_in_reset_slot(dev, slot))
 			continue;
 		if (dev->subordinate)
 			pci_bus_unlock(dev->subordinate);
-		else
+		else {
 			pci_dev_unlock(dev);
+			pci_dev_put(dev);
+		}
 	}
 
-	if (bridge)
+	if (bridge) {
 		pci_dev_unlock(bridge);
+		pci_dev_put(bridge);
+	}
 	return 0;
 }
 
@@ -5594,7 +5642,7 @@ static bool pci_slot_resettable(struct pci_slot *slot)
 		return false;
 
 	list_for_each_entry(dev, &slot->bus->devices, bus_list) {
-		if (!dev->slot || dev->slot != slot)
+		if (!pci_dev_in_reset_slot(dev, slot))
 			continue;
 		if (dev->dev_flags & PCI_DEV_FLAGS_NO_BUS_RESET ||
 		    (dev->subordinate && !pci_bus_resettable(dev->subordinate)))
@@ -5631,7 +5679,7 @@ static void pci_bus_save_and_disable_locked(struct pci_bus *bus)
 	struct pci_dev *dev;
 
 	list_for_each_entry(dev, &bus->devices, bus_list) {
-		pci_dev_save_and_disable(dev);
+		pci_dev_save_and_disable_config(dev);
 		if (dev->subordinate)
 			pci_bus_save_and_disable_locked(dev->subordinate);
 	}
@@ -5642,19 +5690,23 @@ static void pci_bus_save_and_disable_locked(struct pci_bus *bus)
  * for the entire tree.  Parent bridges need to be restored before we can
  * get to subordinate devices.
  */
-static void pci_bus_restore_locked(struct pci_bus *bus)
+static void pci_bus_restore_locked(struct pci_bus *bus, struct pci_dev *last,
+				   bool *do_iommu)
 {
 	struct pci_dev *dev;
 
 	list_for_each_entry(dev, &bus->devices, bus_list) {
-		pci_dev_restore(dev);
+		pci_dev_restore(dev, *do_iommu);
+		if (dev == last)
+			*do_iommu = false;
 		if (dev->subordinate) {
-			pci_bridge_wait_for_secondary_bus(dev, "bus reset");
-			pci_bus_restore_locked(dev->subordinate);
+			pci_bridge_wait_for_secondary_bus_locked(dev, "bus reset");
+			pci_bus_restore_locked(dev->subordinate, last, do_iommu);
 		}
 	}
 }
 
+
 /*
  * Save and disable devices from the top of the tree down while holding
  * the @dev mutex lock for the entire tree.
@@ -5664,9 +5716,9 @@ static void pci_slot_save_and_disable_locked(struct pci_slot *slot)
 	struct pci_dev *dev;
 
 	list_for_each_entry(dev, &slot->bus->devices, bus_list) {
-		if (!dev->slot || dev->slot != slot)
+		if (!pci_dev_in_reset_slot(dev, slot))
 			continue;
-		pci_dev_save_and_disable(dev);
+		pci_dev_save_and_disable_config(dev);
 		if (dev->subordinate)
 			pci_bus_save_and_disable_locked(dev->subordinate);
 	}
@@ -5677,21 +5729,85 @@ static void pci_slot_save_and_disable_locked(struct pci_slot *slot)
  * for the entire tree.  Parent bridges need to be restored before we can
  * get to subordinate devices.
  */
-static void pci_slot_restore_locked(struct pci_slot *slot)
+static void pci_slot_restore_locked(struct pci_slot *slot,
+				    struct pci_dev *last, bool *do_iommu)
 {
 	struct pci_dev *dev;
 
 	list_for_each_entry(dev, &slot->bus->devices, bus_list) {
-		if (!dev->slot || dev->slot != slot)
+		if (!pci_dev_in_reset_slot(dev, slot))
 			continue;
-		pci_dev_restore(dev);
+		pci_dev_restore(dev, *do_iommu);
+		if (dev == last)
+			*do_iommu = false;
 		if (dev->subordinate) {
-			pci_bridge_wait_for_secondary_bus(dev, "slot reset");
-			pci_bus_restore_locked(dev->subordinate);
+			pci_bridge_wait_for_secondary_bus_locked(dev, "slot reset");
+			pci_bus_restore_locked(dev->subordinate, last, do_iommu);
 		}
 	}
 }
 
+
+static bool pci_bus_reset_iommu_supported(struct pci_bus *bus,
+					  struct pci_slot *slot)
+{
+	struct pci_bus *child;
+	struct pci_dev *dev;
+
+	lockdep_assert_held(&pci_bus_sem);
+	list_for_each_entry(child, &bus->children, node) {
+		if (child->self)
+			continue;
+		list_for_each_entry(dev, &child->devices, bus_list) {
+			if (!pci_dev_in_reset_slot(pci_physfn(dev), slot))
+				continue;
+			pci_dev_get(dev);
+			if (pci_dev_reset_iommu_required(dev)) {
+				pci_dev_put(dev);
+				return false;
+			}
+			pci_dev_put(dev);
+		}
+	}
+	list_for_each_entry(dev, &bus->devices, bus_list) {
+		if (!pci_dev_in_reset_slot(dev, slot))
+			continue;
+		if (pci_dev_reset_iommu_required(dev) &&
+		    (dev->is_virtfn || pci_num_vf(dev) ||
+		     pci_dev_reset_iommu_alias_unsupported(dev)))
+			return false;
+		if (dev->subordinate &&
+		    !pci_bus_reset_iommu_supported(dev->subordinate, NULL))
+			return false;
+	}
+	return true;
+}
+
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
 static int pci_slot_reset(struct pci_slot *slot, bool probe)
 {
 	struct hotplug_slot *hotplug;
@@ -5738,6 +5854,12 @@ int pci_probe_reset_slot(struct pci_slot *slot)
 		kobject_get(&slot->kobj);
 	mutex_unlock(&pci_slot_mutex);
 	rc = pci_slot_reset(slot, PCI_RESET_PROBE);
+	if (!rc) {
+		down_read(&pci_bus_sem);
+		if (!pci_bus_reset_iommu_supported(slot->bus, slot))
+			rc = -EOPNOTSUPP;
+		up_read(&pci_bus_sem);
+	}
 	if (slot) {
 		mutex_lock(&pci_slot_mutex);
 		kobject_put(&slot->kobj);
@@ -5747,7 +5869,6 @@ int pci_probe_reset_slot(struct pci_slot *slot)
 }
 EXPORT_SYMBOL_GPL(pci_probe_reset_slot);
 
-
 int pci_probe_reset_dev(struct pci_dev *pdev)
 {
 	struct pci_slot *slot;
@@ -5768,7 +5889,6 @@ int pci_probe_reset_dev(struct pci_dev *pdev)
 }
 EXPORT_SYMBOL_GPL(pci_probe_reset_dev);
 
-
 int pci_probe_reset_dev_slot(struct pci_dev *pdev, struct pci_slot **slotp)
 {
 	struct pci_slot *slot;
@@ -5792,7 +5912,212 @@ int pci_probe_reset_dev_slot(struct pci_dev *pdev, struct pci_slot **slotp)
 	*slotp = slot;
 	return 0;
 }
-EXPORT_SYMBOL_GPL(pci_probe_reset_dev_slot);/**
+EXPORT_SYMBOL_GPL(pci_probe_reset_dev_slot);
+
+struct pci_reset_scope {
+	struct pci_dev **devices;
+	struct pci_bus **buses;
+	struct pci_bus *root;
+	unsigned int nr_devices;
+	unsigned int nr_buses;
+};
+
+static unsigned int pci_reset_scope_count(struct pci_bus *bus,
+					  struct pci_slot *slot)
+{
+	struct pci_dev *dev;
+	unsigned int count = 1;
+
+	list_for_each_entry(dev, &bus->devices, bus_list) {
+		if (pci_dev_in_reset_slot(dev, slot))
+			count++;
+		if (pci_dev_in_reset_slot(dev, slot) && dev->subordinate)
+			count += pci_reset_scope_count(dev->subordinate, NULL);
+	}
+	return count;
+}
+
+static void pci_reset_scope_fill(struct pci_reset_scope *scope,
+				 struct pci_bus *bus, struct pci_slot *slot)
+{
+	struct pci_dev *dev;
+
+	scope->buses[scope->nr_buses++] = pci_bus_get(bus);
+	list_for_each_entry(dev, &bus->devices, bus_list) {
+		if (pci_dev_in_reset_slot(dev, slot))
+			scope->devices[scope->nr_devices++] = dev;
+		if (pci_dev_in_reset_slot(dev, slot) && dev->subordinate)
+			pci_reset_scope_fill(scope, dev->subordinate, NULL);
+	}
+}
+
+static int pci_reset_scope_capture(struct pci_reset_scope *scope,
+				   struct pci_bus *bus, struct pci_slot *slot)
+{
+	unsigned int count = pci_reset_scope_count(bus, slot);
+
+	scope->root = bus;
+	scope->devices = kcalloc(count, sizeof(*scope->devices), GFP_KERNEL);
+	scope->buses = kcalloc(count, sizeof(*scope->buses), GFP_KERNEL);
+	if (!scope->devices || !scope->buses)
+		return -ENOMEM;
+	pci_reset_scope_fill(scope, bus, slot);
+	return 0;
+}
+
+static bool pci_reset_scope_matches(const struct pci_reset_scope *scope,
+				    const struct pci_bus *bus,
+				    const struct pci_slot *slot,
+				    unsigned int *bus_idx, unsigned int *dev_idx)
+{
+	const struct pci_dev *dev;
+
+	if (*bus_idx >= scope->nr_buses ||
+	    scope->buses[(*bus_idx)++] != bus)
+		return false;
+	list_for_each_entry(dev, &bus->devices, bus_list) {
+		if (pci_dev_in_reset_slot(dev, slot)) {
+			if (*dev_idx >= scope->nr_devices ||
+			    scope->devices[(*dev_idx)++] != dev)
+				return false;
+		}
+		if (pci_dev_in_reset_slot(dev, slot) && dev->subordinate &&
+		    !pci_reset_scope_matches(scope, dev->subordinate, NULL,
+					     bus_idx, dev_idx))
+			return false;
+	}
+	return true;
+}
+
+static bool pci_reset_scope_matches_top(const struct pci_reset_scope *scope,
+					const struct pci_bus *bus,
+					const struct pci_slot *slot)
+{
+	unsigned int bus_idx = 0, dev_idx = 0;
+
+	return pci_reset_scope_matches(scope, bus, slot, &bus_idx, &dev_idx) &&
+	       bus_idx == scope->nr_buses && dev_idx == scope->nr_devices;
+}
+
+static void pci_reset_scope_driver_prepare(const struct pci_reset_scope *scope)
+{
+	unsigned int i;
+
+	for (i = 0; i < scope->nr_devices; i++)
+		pci_dev_reset_prepare(scope->devices[i]);
+}
+
+static void pci_reset_scope_done(const struct pci_reset_scope *scope)
+{
+	unsigned int i;
+
+	for (i = 0; i < scope->nr_devices; i++)
+		pci_dev_reset_done(scope->devices[i]);
+}
+
+static void pci_reset_scope_unlock(const struct pci_reset_scope *scope)
+{
+	unsigned int i = scope->nr_devices;
+
+	while (i--) {
+		pci_dev_unlock(scope->devices[i]);
+		pci_dev_put(scope->devices[i]);
+	}
+	if (scope->root->self) {
+		pci_dev_unlock(scope->root->self);
+		pci_dev_put(scope->root->self);
+	}
+}
+
+static void pci_reset_scope_free(struct pci_reset_scope *scope)
+{
+	unsigned int i;
+
+	for (i = 0; i < scope->nr_buses; i++)
+		pci_bus_put(scope->buses[i]);
+	kfree(scope->devices);
+	kfree(scope->buses);
+	memset(scope, 0, sizeof(*scope));
+}
+
+static int pci_try_reset_slot_locked(struct pci_slot *slot)
+{
+	struct pci_reset_scope scope = {};
+	struct hotplug_slot *hotplug;
+	struct pci_dev *last = NULL;
+	bool do_iommu;
+	int rc;
+
+	rc = pci_slot_reset(slot, PCI_RESET_PROBE);
+	if (rc)
+		return rc;
+
+	down_read(&pci_bus_sem);
+	if (!pci_slot_trylock(slot)) {
+		up_read(&pci_bus_sem);
+		return -EAGAIN;
+	}
+	if (!pci_bus_reset_iommu_supported(slot->bus, slot)) {
+		pci_slot_unlock(slot);
+		up_read(&pci_bus_sem);
+		return -EOPNOTSUPP;
+	}
+	rc = pci_reset_scope_capture(&scope, slot->bus, slot);
+	if (rc) {
+		pci_slot_unlock(slot);
+		up_read(&pci_bus_sem);
+		pci_reset_scope_free(&scope);
+		return rc;
+	}
+	up_read(&pci_bus_sem);
+
+	pci_reset_scope_driver_prepare(&scope);
+
+	hotplug = pci_hotplug_reset_acquire(slot);
+	if (!hotplug) {
+		rc = -ENOTTY;
+		goto out_recheck;
+	}
+	rc = -EAGAIN;
+	if (!down_read_trylock(&pci_bus_sem))
+		goto out_release;
+	if (!pci_bus_reset_iommu_supported(slot->bus, slot)) {
+		up_read(&pci_bus_sem);
+		rc = -EOPNOTSUPP;
+		goto out_release;
+	}
+	if (!pci_reset_scope_matches_top(&scope, slot->bus, slot)) {
+		up_read(&pci_bus_sem);
+		rc = -EAGAIN;
+		goto out_release;
+	}
+
+	pci_slot_save_and_disable_locked(slot);
+	rc = pci_bus_reset_iommu_prepare(slot->bus, slot, &last);
+	do_iommu = last;
+	if (!rc) {
+		might_sleep();
+		rc = pci_reset_hotplug_slot_locked(hotplug, PCI_RESET_DO_RESET,
+						   true);
+	}
+	pci_slot_restore_locked(slot, last, &do_iommu);
+	up_read(&pci_bus_sem);
+	pci_hotplug_reset_release(hotplug);
+	pci_reset_scope_done(&scope);
+	pci_reset_scope_unlock(&scope);
+	pci_reset_scope_free(&scope);
+	return rc;
+
+out_release:
+	pci_hotplug_reset_release(hotplug);
+out_recheck:
+	pci_reset_scope_done(&scope);
+	pci_reset_scope_unlock(&scope);
+	pci_reset_scope_free(&scope);
+	return rc;
+}
+
+/**
  * pci_try_reset_slot - Try to reset a PCI slot
  * @slot: PCI slot to reset
  *
@@ -5809,22 +6134,7 @@ EXPORT_SYMBOL_GPL(pci_probe_reset_dev_slot);/**
  */
 static int pci_try_reset_slot(struct pci_slot *slot)
 {
-	int rc;
-
-	rc = pci_slot_reset(slot, PCI_RESET_PROBE);
-	if (rc)
-		return rc;
-
-	if (pci_slot_trylock(slot)) {
-		pci_slot_save_and_disable_locked(slot);
-		might_sleep();
-		rc = pci_reset_hotplug_slot(slot, PCI_RESET_DO_RESET, false);
-		pci_slot_restore_locked(slot);
-		pci_slot_unlock(slot);
-	} else
-		rc = -EAGAIN;
-
-	return rc;
+	return pci_try_reset_slot_locked(slot);
 }
 
 static int pci_slot_reset_ref(struct pci_slot *slot, bool probe, bool try_reset)
@@ -5851,11 +6161,18 @@ static int pci_bus_reset(struct pci_bus *bus, bool probe)
 {
 	int ret;
 
-	if (!bus->self || !pci_bus_resettable(bus))
+	if (probe)
+		down_read(&pci_bus_sem);
+	if (!bus->self || !pci_bus_resettable(bus)) {
+		if (probe)
+			up_read(&pci_bus_sem);
 		return -ENOTTY;
+	}
 
-	if (probe)
+	if (probe) {
+		up_read(&pci_bus_sem);
 		return 0;
+	}
 
 	pci_bus_lock(bus);
 
@@ -5876,21 +6193,68 @@ static int pci_bus_reset(struct pci_bus *bus, bool probe)
  */
 static int pci_try_reset_bus(struct pci_bus *bus)
 {
+	struct pci_reset_scope scope = {};
+	struct pci_dev *last = NULL;
+	bool do_iommu;
 	int rc;
 
 	rc = pci_bus_reset(bus, PCI_RESET_PROBE);
 	if (rc)
 		return rc;
 
-	if (pci_bus_trylock(bus)) {
-		pci_bus_save_and_disable_locked(bus);
-		might_sleep();
-		rc = pci_bridge_secondary_bus_reset(bus->self);
-		pci_bus_restore_locked(bus);
+	down_read(&pci_bus_sem);
+	if (!pci_bus_trylock(bus)) {
+		up_read(&pci_bus_sem);
+		return -EAGAIN;
+	}
+	if (!pci_bus_reset_iommu_supported(bus, NULL)) {
 		pci_bus_unlock(bus);
-	} else
+		up_read(&pci_bus_sem);
+		return -EOPNOTSUPP;
+	}
+	rc = pci_reset_scope_capture(&scope, bus, NULL);
+	if (rc) {
+		pci_bus_unlock(bus);
+		up_read(&pci_bus_sem);
+		pci_reset_scope_free(&scope);
+		return rc;
+	}
+	up_read(&pci_bus_sem);
+
+	pci_reset_scope_driver_prepare(&scope);
+
+	rc = -EAGAIN;
+	if (!down_read_trylock(&pci_bus_sem))
+		goto out_recheck;
+	if (!pci_bus_reset_iommu_supported(bus, NULL)) {
+		up_read(&pci_bus_sem);
+		rc = -EOPNOTSUPP;
+		goto out_recheck;
+	}
+	if (!pci_reset_scope_matches_top(&scope, bus, NULL)) {
+		up_read(&pci_bus_sem);
 		rc = -EAGAIN;
+		goto out_recheck;
+	}
+
+	pci_bus_save_and_disable_locked(bus);
+	rc = pci_bus_reset_iommu_prepare(bus, NULL, &last);
+	do_iommu = last;
+	if (!rc) {
+		might_sleep();
+		rc = pci_bridge_secondary_bus_reset_locked(bus->self);
+	}
+	pci_bus_restore_locked(bus, last, &do_iommu);
+	up_read(&pci_bus_sem);
+	pci_reset_scope_done(&scope);
+	pci_reset_scope_unlock(&scope);
+	pci_reset_scope_free(&scope);
+	return rc;
 
+out_recheck:
+	pci_reset_scope_done(&scope);
+	pci_reset_scope_unlock(&scope);
+	pci_reset_scope_free(&scope);
 	return rc;
 }
 
@@ -5995,12 +6359,12 @@ int pci_bus_error_reset(struct pci_dev *bridge)
 }
 EXPORT_SYMBOL_GPL(pci_bus_error_reset);
 
-
 int pci_bus_error_reset_locked(struct pci_dev *bridge)
 {
 	return pci_reset_bridge(bridge, PCI_RESET_NO_RESTORE);
 }
 EXPORT_SYMBOL_GPL(pci_bus_error_reset_locked);
+
 int pci_try_reset_bridge(struct pci_dev *bridge)
 {
 	int rc;
@@ -6019,7 +6383,17 @@ int pci_try_reset_bridge(struct pci_dev *bridge)
  */
 int pci_probe_reset_bus(struct pci_bus *bus)
 {
-	return pci_bus_reset(bus, PCI_RESET_PROBE);
+	int rc;
+
+	rc = pci_bus_reset(bus, PCI_RESET_PROBE);
+	if (rc)
+		return rc;
+
+	down_read(&pci_bus_sem);
+	if (!pci_bus_reset_iommu_supported(bus, NULL))
+		rc = -EOPNOTSUPP;
+	up_read(&pci_bus_sem);
+	return rc;
 }
 EXPORT_SYMBOL_GPL(pci_probe_reset_bus);
 
-- 
2.47.3


