Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9AC2606A682
	for <linuxppc-dev@archiver.kernel.org>; Wed, 30 Dec 2026 09:04:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ykIktxbn
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzkd60BSgz2yQn;
	Wed, 30 Dec 2026 20:03:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.30.101
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798621401;
	cv=none; b=T7zu9Z+vVnbjehLNPJY3oGh3cf/hQYo/QGQsCmNBZGiVBA5Y/8Yyc/NRADI1HG26os8ml636uYOJKWKgYm1NLZEkawnPzBTMOCNBUQVyg25+IWUfa586Id7xFLJjm6J073CGzNTfi36kLceCUxSOhtIyFJJwJ8tI5zb8SdFgez06m3YwDYIn2ecT7ufBUjPfQslO0fz6OX9t9LuJSxaqV0plxCgI3aUSjZaEkU9/OJxWte4VTRYBsIzoNJUwOO11w5SA0vGtIJ4/5TAlZ6rSDPzBawObPGnUHshDBG0Rk4ti8GxTFwStMeEHzH18GDdOxa0u+wUj6RPhsE/HmfuVxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798621401; c=relaxed/relaxed;
	bh=iuQeXXWRTxvYVMLlsOAToTmK0dcP4ZxFh3qxLtV+E1U=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=kpRFz6iyCoIYF6+SbxIiLBo366CW9PtEkjxqu1P4oVmWBDCQqfBiQyxmmKJ33eNQ/fJeP6L8tzHCAQYDqt4G154HKmq2zks8bTudUl+j6HW077wnK39pL32xLPJ1nJyLQf9VLuNVYOfRclKQvm4dTs5H5VxjgFn4UA+cDC7CJr/UQpgNDPOe7YsUQ2JBFOdWBvyUX/5HvajkJdRIVl5ry1tlMHppOtUJuxU4iRb6pG3IgnmFHZkJ6qQlABw+OeDtW9UadJHfCe5cRJuVcSdy70DJzUlOi7PqMH1r1jRqCZtOgbIVq6hQu6zN6i+qDeAJ0cbdruojBjG2EquePALtHA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com; dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ykIktxbn; dkim-atps=neutral; spf=pass (client-ip=115.124.30.101; helo=out30-101.freemail.mail.aliyun.com; envelope-from=jiangtianfeng@linux.alibaba.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.alibaba.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ykIktxbn;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.alibaba.com (client-ip=115.124.30.101; helo=out30-101.freemail.mail.aliyun.com; envelope-from=jiangtianfeng@linux.alibaba.com; receiver=lists.ozlabs.org)
Received: from out30-101.freemail.mail.aliyun.com (out30-101.freemail.mail.aliyun.com [115.124.30.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzkd25fS6z2yST
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 30 Dec 2026 20:03:18 +1100 (AEDT)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798621384; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=iuQeXXWRTxvYVMLlsOAToTmK0dcP4ZxFh3qxLtV+E1U=;
	b=ykIktxbnTjqre19CWL+I7qS07Lh7U6NVlA8FN7tJK4UXQQhqfopKWx1g6Jwip4mQ2r2Ai23JQGbAGsMvbbo3vau2c+PKWEss0VIXX2Q7jvBcFEOaP0jcC0z45sJF7h3dk6NkNHZNH275Np9ZeDsfFed1KngqqctM6Jsn+raThHw=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R911e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033032031034;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=37;SR=0;TI=SMTPD_---0XJ4xfQz_1798621380;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XJ4xfQz_1798621380 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 17:03:01 +0800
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
Subject: [PATCH v4 7/9] PCI: Block IOMMU activity during slot and bus resets
Date: Wed, 30 Dec 2026 17:02:32 +0800
Message-ID: <48f43e0f9b477af26d49a2c78b596e4bdc3c2e1c.1798619407.git.jiangtianfeng@linux.alibaba.com>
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

Slot and bus resets can affect several functions and all devices behind
a bridge. Capture a referenced reset scope, lock and recheck the
topology, and prepare IOMMU blocking in forward order before the
physical reset.

Restore PCI config, ACS and PASID state before IOMMU RID/PASID
restoration and ATS re-enable, then invoke driver reset_done only after
the entire scope is recovered. Keep non-ATS and non-IOMMU SR-IOV paths
working, handle placeholder slots as the full bus, and reject unsafe
DMA-alias topologies.

Reset each slot when all slot probes succeed and fall back to a bus reset
only for -ENOTTY. Preserve ordinary function reset semantics and do not
hide probe, serialization or backend failures with a fallback reset.

Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/pci/pci.c | 587 ++++++++++++++++++++++++++++++++++++----------
 1 file changed, 469 insertions(+), 118 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 96e554c7442c..4483d404fc68 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -1905,14 +1905,21 @@ static void pci_restore_config_space(struct pci_dev *pdev)
 	}
 }
 
-/**
- * pci_restore_state - Restore the saved state of a PCI device
- * @dev: PCI device that we're dealing with
- */
-void pci_restore_state(struct pci_dev *dev)
+static void pci_restore_state_early(struct pci_dev *dev, bool iommu_reset)
 {
+
 	pci_restore_pcie_state(dev);
-	pci_restore_pasid_state(dev);
+	if (iommu_reset) {
+		pci_enable_acs(dev);
+		pci_restore_pasid_state(dev);
+	}
+}
+
+static void pci_restore_state_late(struct pci_dev *dev, bool iommu_reset)
+{
+
+	if (!iommu_reset)
+		pci_restore_pasid_state(dev);
 	pci_restore_pri_state(dev);
 	pci_restore_ats_state(dev);
 	pci_restore_vc_state(dev);
@@ -1930,9 +1937,19 @@ void pci_restore_state(struct pci_dev *dev)
 	pci_restore_msi_state(dev);
 
 	/* Restore ACS and IOV configuration state */
-	pci_enable_acs(dev);
+	if (!iommu_reset)
+		pci_enable_acs(dev);
 	pci_restore_iov_state(dev);
+}
 
+/**
+ * pci_restore_state - Restore the saved state of a PCI device
+ * @dev: PCI device that we're dealing with
+ */
+void pci_restore_state(struct pci_dev *dev)
+{
+	pci_restore_state_early(dev, false);
+	pci_restore_state_late(dev, false);
 	dev->state_saved = false;
 }
 EXPORT_SYMBOL(pci_restore_state);
@@ -4850,6 +4867,7 @@ static int __pci_bridge_wait_for_secondary_bus(struct pci_dev *dev,
 	struct pci_dev *child __free(pci_dev_put) = NULL;
 	int delay;
 
+
 	if (pci_dev_is_disconnected(dev))
 		return 0;
 
@@ -5011,6 +5029,7 @@ void __weak pcibios_reset_secondary_bus(struct pci_dev *dev)
  */
 int pci_bridge_secondary_bus_reset(struct pci_dev *dev)
 {
+
 	if (!dev->block_cfg_access)
 		pci_warn_once(dev, "unlocked secondary bus reset via: %pS\n",
 			      __builtin_return_address(0));
@@ -5265,7 +5284,7 @@ void pci_dev_unlock(struct pci_dev *dev)
 }
 EXPORT_SYMBOL_GPL(pci_dev_unlock);
 
-static void pci_dev_save_and_disable(struct pci_dev *dev)
+static void pci_dev_reset_prepare(struct pci_dev *dev)
 {
 	const struct pci_error_handlers *err_handler =
 			dev->driver ? dev->driver->err_handler : NULL;
@@ -5280,13 +5299,22 @@ static void pci_dev_save_and_disable(struct pci_dev *dev)
 		err_handler->reset_prepare(dev);
 	else if (dev->driver)
 		pci_warn(dev, "resetting");
+}
+
+static void pci_dev_save_and_disable_config(struct pci_dev *dev, bool bus_locked)
+{
+
+	device_lock_assert(&dev->dev);
 
 	/*
 	 * Wake-up device prior to save.  PM registers default to D0 after
 	 * reset and a simple register restore doesn't reliably return
 	 * to a non-D0 state anyway.
 	 */
-	pci_set_power_state(dev, PCI_D0);
+	if (bus_locked)
+		pci_set_power_state_locked(dev, PCI_D0);
+	else
+		pci_set_power_state(dev, PCI_D0);
 
 	if (!pci_dev_config_accessible(dev, "save state"))
 		return;
@@ -5302,13 +5330,31 @@ static void pci_dev_save_and_disable(struct pci_dev *dev)
 	pci_write_config_word(dev, PCI_COMMAND, PCI_COMMAND_INTX_DISABLE);
 }
 
-static void pci_dev_restore(struct pci_dev *dev)
+static void pci_dev_save_and_disable(struct pci_dev *dev)
+{
+
+	pci_dev_reset_prepare(dev);
+	pci_dev_save_and_disable_config(dev, false);
+}
+
+static void pci_dev_restore(struct pci_dev *dev, bool do_iommu)
+{
+	if (!do_iommu) {
+		pci_restore_state(dev);
+		return;
+	}
+
+	pci_restore_state_early(dev, true);
+	pci_dev_reset_iommu_done(dev);
+	pci_restore_state_late(dev, true);
+	dev->state_saved = false;
+}
+
+static void pci_dev_reset_done(struct pci_dev *dev)
 {
 	const struct pci_error_handlers *err_handler =
 			dev->driver ? dev->driver->err_handler : NULL;
 
-	pci_restore_state(dev);
-
 	/*
 	 * dev->driver->err_handler->reset_done() is protected against
 	 * races with ->remove() by the device lock, which must be held by
@@ -5459,7 +5505,8 @@ int pci_reset_function(struct pci_dev *dev)
 
 	rc = __pci_reset_function_locked(dev);
 
-	pci_dev_restore(dev);
+	pci_dev_restore(dev, false);
+	pci_dev_reset_done(dev);
 	pci_dev_unlock(dev);
 
 	if (bridge)
@@ -5501,7 +5548,8 @@ int pci_reset_function_locked(struct pci_dev *dev)
 
 	rc = __pci_reset_function_locked(dev);
 
-	pci_dev_restore(dev);
+	pci_dev_restore(dev, false);
+	pci_dev_reset_done(dev);
 
 	return rc;
 }
@@ -5525,7 +5573,8 @@ int pci_try_reset_function(struct pci_dev *dev)
 
 	pci_dev_save_and_disable(dev);
 	rc = __pci_reset_function_locked(dev);
-	pci_dev_restore(dev);
+	pci_dev_restore(dev, false);
+	pci_dev_reset_done(dev);
 	pci_dev_unlock(dev);
 
 	return rc;
@@ -5554,21 +5603,33 @@ static void pci_bus_lock(struct pci_bus *bus);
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
 
@@ -5578,16 +5639,20 @@ static void __pci_bus_unlock(struct pci_bus *bus, struct pci_slot *slot)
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
@@ -5597,30 +5662,38 @@ static int __pci_bus_trylock(struct pci_bus *bus, struct pci_slot *slot)
 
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
 
@@ -5651,7 +5724,7 @@ static bool pci_slot_resettable(struct pci_slot *slot)
 		return false;
 
 	list_for_each_entry(dev, &slot->bus->devices, bus_list) {
-		if (!dev->slot || dev->slot != slot)
+		if (!pci_dev_in_reset_slot(dev, slot))
 			continue;
 		if (dev->dev_flags & PCI_DEV_FLAGS_NO_BUS_RESET ||
 		    (dev->subordinate && !pci_bus_resettable(dev->subordinate)))
@@ -5679,74 +5752,39 @@ static int pci_slot_trylock(struct pci_slot *slot)
 	return __pci_bus_trylock(slot->bus, slot);
 }
 
-/*
- * Save and disable devices from the top of the tree down while holding
- * the @dev mutex lock for the entire tree.
- */
-static void pci_bus_save_and_disable_locked(struct pci_bus *bus)
-{
-	struct pci_dev *dev;
-
-	list_for_each_entry(dev, &bus->devices, bus_list) {
-		pci_dev_save_and_disable(dev);
-		if (dev->subordinate)
-			pci_bus_save_and_disable_locked(dev->subordinate);
-	}
-}
-
-/*
- * Restore devices from top of the tree down while holding @dev mutex lock
- * for the entire tree.  Parent bridges need to be restored before we can
- * get to subordinate devices.
- */
-static void pci_bus_restore_locked(struct pci_bus *bus)
-{
-	struct pci_dev *dev;
-
-	list_for_each_entry(dev, &bus->devices, bus_list) {
-		pci_dev_restore(dev);
-		if (dev->subordinate) {
-			pci_bridge_wait_for_secondary_bus(dev, "bus reset");
-			pci_bus_restore_locked(dev->subordinate);
-		}
-	}
-}
-
-/*
- * Save and disable devices from the top of the tree down while holding
- * the @dev mutex lock for the entire tree.
- */
-static void pci_slot_save_and_disable_locked(struct pci_slot *slot)
+static bool pci_bus_reset_iommu_supported(struct pci_bus *bus,
+					  struct pci_slot *slot)
 {
+	struct pci_bus *child;
 	struct pci_dev *dev;
 
-	list_for_each_entry(dev, &slot->bus->devices, bus_list) {
-		if (!dev->slot || dev->slot != slot)
+	lockdep_assert_held(&pci_bus_sem);
+	list_for_each_entry(child, &bus->children, node) {
+		if (child->self)
 			continue;
-		pci_dev_save_and_disable(dev);
-		if (dev->subordinate)
-			pci_bus_save_and_disable_locked(dev->subordinate);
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
 	}
-}
-
-/*
- * Restore devices from top of the tree down while holding @dev mutex lock
- * for the entire tree.  Parent bridges need to be restored before we can
- * get to subordinate devices.
- */
-static void pci_slot_restore_locked(struct pci_slot *slot)
-{
-	struct pci_dev *dev;
-
-	list_for_each_entry(dev, &slot->bus->devices, bus_list) {
-		if (!dev->slot || dev->slot != slot)
+	list_for_each_entry(dev, &bus->devices, bus_list) {
+		if (!pci_dev_in_reset_slot(dev, slot))
 			continue;
-		pci_dev_restore(dev);
-		if (dev->subordinate) {
-			pci_bridge_wait_for_secondary_bus(dev, "slot reset");
-			pci_bus_restore_locked(dev->subordinate);
-		}
+		if (pci_dev_reset_iommu_required(dev) &&
+		    (dev->is_virtfn || pci_num_vf(dev) ||
+		     pci_dev_reset_iommu_alias_unsupported(dev)))
+			return false;
+		if (dev->subordinate &&
+		    !pci_bus_reset_iommu_supported(dev->subordinate, NULL))
+			return false;
 	}
+	return true;
 }
 
 static int pci_slot_reset(struct pci_slot *slot, bool probe)
@@ -5795,6 +5833,12 @@ int pci_probe_reset_slot(struct pci_slot *slot)
 		slot = NULL;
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
@@ -5804,7 +5848,6 @@ int pci_probe_reset_slot(struct pci_slot *slot)
 }
 EXPORT_SYMBOL_GPL(pci_probe_reset_slot);
 
-
 int pci_probe_reset_dev(struct pci_dev *pdev)
 {
 	struct pci_slot *slot;
@@ -5839,7 +5882,263 @@ int pci_probe_reset_dev_slot(struct pci_dev *pdev, struct pci_slot **slotp)
 	*slotp = slot;
 	return pci_probe_reset_slot(slot);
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
+	unsigned int capacity;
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
+static bool pci_reset_scope_fill(struct pci_reset_scope *scope,
+				 struct pci_bus *bus, struct pci_slot *slot)
+{
+	struct pci_dev *dev;
+
+	if (scope->nr_buses >= scope->capacity)
+		return false;
+	scope->buses[scope->nr_buses++] = pci_bus_get(bus);
+	list_for_each_entry(dev, &bus->devices, bus_list) {
+		if (pci_dev_in_reset_slot(dev, slot)) {
+			if (scope->nr_devices >= scope->capacity)
+				return false;
+			scope->devices[scope->nr_devices++] = dev;
+		}
+		if (pci_dev_in_reset_slot(dev, slot) && dev->subordinate &&
+		    !pci_reset_scope_fill(scope, dev->subordinate, NULL))
+			return false;
+	}
+	return true;
+}
+
+static int pci_reset_scope_capture(struct pci_reset_scope *scope,
+				   struct pci_bus *bus, struct pci_slot *slot)
+{
+	unsigned int count = pci_reset_scope_count(bus, slot);
+
+	scope->root = bus;
+	scope->capacity = count;
+	scope->devices = kcalloc(count, sizeof(*scope->devices), GFP_KERNEL);
+	scope->buses = kcalloc(count, sizeof(*scope->buses), GFP_KERNEL);
+	if (!scope->devices || !scope->buses)
+		return -ENOMEM;
+	if (!pci_reset_scope_fill(scope, bus, slot))
+		return -EAGAIN;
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
+static void pci_reset_scope_save_and_disable(const struct pci_reset_scope *scope)
+{
+	unsigned int i;
+
+	for (i = 0; i < scope->nr_devices; i++)
+		pci_dev_save_and_disable_config(scope->devices[i], true);
+}
+
+static int pci_reset_scope_iommu_prepare(const struct pci_reset_scope *scope,
+					 struct pci_dev **last)
+{
+	unsigned int i;
+	int rc;
+
+	for (i = 0; i < scope->nr_devices; i++) {
+		rc = pci_dev_reset_iommu_prepare(scope->devices[i]);
+		if (rc)
+			return rc;
+		*last = scope->devices[i];
+	}
+	return 0;
+}
+
+static void pci_reset_scope_restore(const struct pci_reset_scope *scope,
+				    struct pci_dev *last, bool *do_iommu,
+				    char *reset_type)
+{
+	unsigned int i;
+
+	for (i = 0; i < scope->nr_devices; i++) {
+		pci_dev_restore(scope->devices[i], *do_iommu);
+		if (scope->devices[i] == last)
+			*do_iommu = false;
+		if (scope->devices[i]->subordinate)
+			pci_bridge_wait_for_secondary_bus_locked(
+				scope->devices[i], reset_type);
+	}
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
+	/* Lock/ref acquisition and scope capture need one stable membership set. */
+	down_write(&pci_bus_sem);
+	if (!pci_slot_trylock(slot)) {
+		up_write(&pci_bus_sem);
+		return -EAGAIN;
+	}
+	if (!pci_bus_reset_iommu_supported(slot->bus, slot)) {
+		pci_slot_unlock(slot);
+		up_write(&pci_bus_sem);
+		return -EOPNOTSUPP;
+	}
+	rc = pci_reset_scope_capture(&scope, slot->bus, slot);
+	if (rc) {
+		pci_slot_unlock(slot);
+		up_write(&pci_bus_sem);
+		pci_reset_scope_free(&scope);
+		return rc;
+	}
+	downgrade_write(&pci_bus_sem);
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
+	pci_reset_scope_save_and_disable(&scope);
+	rc = pci_reset_scope_iommu_prepare(&scope, &last);
+	do_iommu = last;
+	if (!rc) {
+		might_sleep();
+		rc = pci_reset_hotplug_slot_locked(hotplug, PCI_RESET_DO_RESET,
+						   true);
+	}
+	pci_reset_scope_restore(&scope, last, &do_iommu, "slot reset");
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
@@ -5856,22 +6155,7 @@ EXPORT_SYMBOL_GPL(pci_probe_reset_dev_slot);/**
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
@@ -5898,11 +6182,18 @@ static int pci_bus_reset(struct pci_bus *bus, bool probe)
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
 
@@ -5923,21 +6214,69 @@ static int pci_bus_reset(struct pci_bus *bus, bool probe)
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
+	down_write(&pci_bus_sem);
+	if (!pci_bus_trylock(bus)) {
+		up_write(&pci_bus_sem);
+		return -EAGAIN;
+	}
+	if (!pci_bus_reset_iommu_supported(bus, NULL)) {
 		pci_bus_unlock(bus);
-	} else
+		up_write(&pci_bus_sem);
+		return -EOPNOTSUPP;
+	}
+	rc = pci_reset_scope_capture(&scope, bus, NULL);
+	if (rc) {
+		pci_bus_unlock(bus);
+		up_write(&pci_bus_sem);
+		pci_reset_scope_free(&scope);
+		return rc;
+	}
+	downgrade_write(&pci_bus_sem);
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
+	pci_reset_scope_save_and_disable(&scope);
+	rc = pci_reset_scope_iommu_prepare(&scope, &last);
+	do_iommu = last;
+	if (!rc) {
+		might_sleep();
+		rc = pci_bridge_secondary_bus_reset_locked(bus->self);
+	}
+	pci_reset_scope_restore(&scope, last, &do_iommu, "bus reset");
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
 
@@ -5971,7 +6310,7 @@ static int pci_reset_bridge(struct pci_dev *bridge, bool restore)
 	mutex_lock(&pci_slot_mutex);
 	list_for_each_entry(slot, &bus->slots, list)
 		nr_slots++;
-	if (!nr_slots || (restore && nr_slots > 1)) {
+	if (!nr_slots) {
 		mutex_unlock(&pci_slot_mutex);
 		goto bus_reset;
 	}
@@ -6026,6 +6365,8 @@ static int pci_reset_bridge(struct pci_dev *bridge, bool restore)
 		kobject_put(&slots[i]->kobj);
 	mutex_unlock(&pci_slot_mutex);
 	kfree(slots);
+	if (ret != -ENOTTY)
+		goto out_bus;
 bus_reset:
 	if (restore)
 		ret = pci_try_reset_bus(bus);
@@ -6052,12 +6393,12 @@ int pci_bus_error_reset(struct pci_dev *bridge)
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
@@ -6077,7 +6418,17 @@ int pci_try_reset_bridge(struct pci_dev *bridge)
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
 
@@ -6095,7 +6446,7 @@ int pci_reset_bus(struct pci_dev *pdev)
 	rc = pci_probe_reset_dev_slot(pdev, &slot);
 	if (!rc)
 		rc = pci_slot_reset_ref(slot, PCI_RESET_DO_RESET, true);
-	else
+	else if (rc == -ENOTTY)
 		rc = pci_try_reset_bus(pdev->bus);
 	if (slot) {
 		mutex_lock(&pci_slot_mutex);
@@ -7233,4 +7584,4 @@ static int __init pci_realloc_setup_params(void)
 
 	return 0;
 }
-pure_initcall(pci_realloc_setup_params);
+pure_initcall(pci_realloc_setup_params);
\ No newline at end of file
-- 
2.47.3


