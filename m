Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 462F4606A6B3
	for <linuxppc-dev@archiver.kernel.org>; Wed, 23 Dec 2026 07:44:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=r9cprQfB
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvPBr4FXbz3bfF;
	Wed, 23 Dec 2026 18:44:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.30.130
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798011844;
	cv=none; b=SW+GKfUwNk9oWbJ67f+tcw7LZt0Cop4gYa7KJCm7iqUK1tqXVlkS+XHhBlAu5tWhfsdal4VG9X8mgtKvEa2em990E9KF2Z9YmGIncVp1hnaU85wE9T8H6c3oGYx6fv7AR4cyxfZbEPFWNso/F52KMas9TJIrBVxb7gz+cSMK0+7XWySJG58T434PlCKy0JyebKYUgdb5eG7UjL8cePzLT0fI0jO0Ia4GQVGyk/TG3ZmFZQqB7C4z9qAiBHhqh1NV4YpTLEyxrpw+/MKy9wjZNc91pNe7HBbl2rq60FY0GLQf22zuiWLcWyTGPvxletIZuvvLFvjGIBBYhkXCJSlZAg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798011844; c=relaxed/relaxed;
	bh=mqKOXwcYcf/ctw0I6DgghDoGFHbVP3yvMNnrTlSvSDk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=fp7cmVYfw4sBfkGti7ii1oYsZSTn5dDGIRyiWQvX/RHcYoVYu3h5Q275SPcKHzyT5CdQvUONIapsFjK5klmkVm9KHHVoAq1mPBrT291epbOtY7xM/9ewTTs252KfNix9P6whvP+FGlZQPMoyVGsguLG8TPckCVGlKQYRlC0LsBp6gMz9T3KKmfhLFT3yky/iCuAyJyZbrwyuCGN5V66G+m03oRRBaEW6u4bjowaCu2yYWcU3uMZrUKFBX3OUNEHmSoFvv3YlXrONp87gSIeheNs4c0Z1XEyzlmPRdrMKzGL7m2lBApNahIrfWA1Ol2/cGav/tkyoEqjy4h4uo9J1/w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com; dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=r9cprQfB; dkim-atps=neutral; spf=pass (client-ip=115.124.30.130; helo=out30-130.freemail.mail.aliyun.com; envelope-from=jiangtianfeng@linux.alibaba.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.alibaba.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=r9cprQfB;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.alibaba.com (client-ip=115.124.30.130; helo=out30-130.freemail.mail.aliyun.com; envelope-from=jiangtianfeng@linux.alibaba.com; receiver=lists.ozlabs.org)
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvPBn6BtGz2y1Y
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 18:44:01 +1100 (AEDT)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798011836; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=mqKOXwcYcf/ctw0I6DgghDoGFHbVP3yvMNnrTlSvSDk=;
	b=r9cprQfB0hs8H5FKzpRdT5VHdMTwYPx12Rz8m8c2+LV+cITfHBtH2x7ro6WNO+YcKK4Ru/8/E7G1m35ElO6H1yS4NcvA7LGFv+z997FF0XC2EZb5gLiav2k7Yw9PXx31J+E2vXe9d+cJx5zym+RpGnP88M8KBNtnfwpeU0nt40I=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R601e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068066194;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=37;SR=0;TI=SMTPD_---0XIEc0jA_1798011832;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIEc0jA_1798011832 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 15:43:53 +0800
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
Subject: [PATCH v3 2/9] PCI: Retain slot and bus references during resets
Date: Wed, 23 Dec 2026 15:43:28 +0800
Message-ID: <20261223074336.1022834-3-jiangtianfeng@linux.alibaba.com>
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

Slot and subordinate bus objects can be destroyed while reset probing or
execution is outside the topology locks. Hold slot kobjects across the
probe/reset calls, snapshot bridge slot lists, and retain the subordinate
bus through slot and bus fallback paths.

When restoring a bus with multiple slots, use a single whole-bus reset
instead of partially resetting individual slots. This keeps the recovery
scope uniform while the referenced snapshots cover probe and fallback.

Add device-based probing helpers so VFIO and the public reset entry can
use the same referenced slot rather than reading dev->slot twice.

Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/pci/pci.c   | 167 +++++++++++++++++++++++++++++++++++++++-----
 drivers/pci/pci.h   |   1 +
 include/linux/pci.h |   3 +
 3 files changed, 152 insertions(+), 19 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 7c6f2aba8144..4771a863a550 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -5643,11 +5643,68 @@ static int pci_slot_reset(struct pci_slot *slot, bool probe)
  */
 int pci_probe_reset_slot(struct pci_slot *slot)
 {
-	return pci_slot_reset(slot, PCI_RESET_PROBE);
+	int rc;
+
+	mutex_lock(&pci_slot_mutex);
+	if (slot)
+		kobject_get(&slot->kobj);
+	mutex_unlock(&pci_slot_mutex);
+	rc = pci_slot_reset(slot, PCI_RESET_PROBE);
+	if (slot) {
+		mutex_lock(&pci_slot_mutex);
+		kobject_put(&slot->kobj);
+		mutex_unlock(&pci_slot_mutex);
+	}
+	return rc;
 }
 EXPORT_SYMBOL_GPL(pci_probe_reset_slot);
 
-/**
+
+int pci_probe_reset_dev(struct pci_dev *pdev)
+{
+	struct pci_slot *slot;
+	int rc;
+
+	mutex_lock(&pci_slot_mutex);
+	slot = pdev->slot;
+	if (slot)
+		kobject_get(&slot->kobj);
+	mutex_unlock(&pci_slot_mutex);
+	rc = pci_probe_reset_slot(slot);
+	if (slot) {
+		mutex_lock(&pci_slot_mutex);
+		kobject_put(&slot->kobj);
+		mutex_unlock(&pci_slot_mutex);
+	}
+	return rc;
+}
+EXPORT_SYMBOL_GPL(pci_probe_reset_dev);
+
+
+int pci_probe_reset_dev_slot(struct pci_dev *pdev, struct pci_slot **slotp)
+{
+	struct pci_slot *slot;
+	int rc;
+
+	*slotp = NULL;
+	mutex_lock(&pci_slot_mutex);
+	slot = pdev->slot;
+	if (slot)
+		kobject_get(&slot->kobj);
+	mutex_unlock(&pci_slot_mutex);
+	rc = pci_probe_reset_slot(slot);
+	if (rc) {
+		if (slot) {
+			mutex_lock(&pci_slot_mutex);
+			kobject_put(&slot->kobj);
+			mutex_unlock(&pci_slot_mutex);
+		}
+		return rc;
+	}
+	*slotp = slot;
+	return 0;
+}
+EXPORT_SYMBOL_GPL(pci_probe_reset_dev_slot);/**
  * pci_try_reset_slot - Try to reset a PCI slot
  * @slot: PCI slot to reset
  *
@@ -5682,6 +5739,26 @@ static int pci_try_reset_slot(struct pci_slot *slot)
 	return rc;
 }
 
+static int pci_slot_reset_ref(struct pci_slot *slot, bool probe, bool try_reset)
+{
+	int rc;
+
+	mutex_lock(&pci_slot_mutex);
+	if (slot)
+		kobject_get(&slot->kobj);
+	mutex_unlock(&pci_slot_mutex);
+	if (try_reset)
+		rc = pci_try_reset_slot(slot);
+	else
+		rc = pci_slot_reset(slot, probe);
+	if (slot) {
+		mutex_lock(&pci_slot_mutex);
+		kobject_put(&slot->kobj);
+		mutex_unlock(&pci_slot_mutex);
+	}
+	return rc;
+}
+
 static int pci_bus_reset(struct pci_bus *bus, bool probe)
 {
 	int ret;
@@ -5743,39 +5820,73 @@ static int pci_try_reset_bus(struct pci_bus *bus)
  */
 static int pci_reset_bridge(struct pci_dev *bridge, bool restore)
 {
-	struct pci_bus *bus = bridge->subordinate;
+	struct pci_bus *bus;
+	struct pci_slot **slots = NULL;
 	struct pci_slot *slot;
+	unsigned int nr_slots = 0, i;
 	int ret = 0;
 
+	bus = pci_bus_get(bridge->subordinate);
 	if (!bus)
 		return -ENOTTY;
 
 	mutex_lock(&pci_slot_mutex);
-	if (list_empty(&bus->slots))
-		goto bus_reset;
-
 	list_for_each_entry(slot, &bus->slots, list)
-		if (pci_probe_reset_slot(slot))
-			goto bus_reset;
-
+		nr_slots++;
+	if (!nr_slots || (restore && nr_slots > 1)) {
+		mutex_unlock(&pci_slot_mutex);
+		goto bus_reset;
+	}
+	slots = kcalloc(nr_slots, sizeof(*slots), GFP_KERNEL);
+	if (!slots) {
+		mutex_unlock(&pci_slot_mutex);
+		ret = -ENOMEM;
+		goto out_bus;
+	}
+	i = 0;
 	list_for_each_entry(slot, &bus->slots, list) {
+		slots[i++] = slot;
+		kobject_get(&slot->kobj);
+	}
+	mutex_unlock(&pci_slot_mutex);
+
+	for (i = 0; i < nr_slots; i++) {
+		ret = pci_slot_reset_ref(slots[i], PCI_RESET_PROBE, false);
+		if (ret)
+			goto out_fallback;
+	}
+	for (i = 0; i < nr_slots; i++) {
 		if (restore)
-			ret = pci_try_reset_slot(slot);
+			ret = pci_slot_reset_ref(slots[i], PCI_RESET_DO_RESET,
+						 true);
 		else
-			ret = pci_slot_reset(slot, PCI_RESET_DO_RESET);
-
+			ret = pci_slot_reset_ref(slots[i], PCI_RESET_DO_RESET,
+						 false);
 		if (ret)
 			break;
 	}
 
+	mutex_lock(&pci_slot_mutex);
+	for (i = 0; i < nr_slots; i++)
+		kobject_put(&slots[i]->kobj);
 	mutex_unlock(&pci_slot_mutex);
-	return ret;
-bus_reset:
-	mutex_unlock(&pci_slot_mutex);
+	kfree(slots);
+	goto out_bus;
 
+out_fallback:
+	mutex_lock(&pci_slot_mutex);
+	for (i = 0; i < nr_slots; i++)
+		kobject_put(&slots[i]->kobj);
+	mutex_unlock(&pci_slot_mutex);
+	kfree(slots);
+bus_reset:
 	if (restore)
-		return pci_try_reset_bus(bus);
-	return pci_bus_reset(bridge->subordinate, PCI_RESET_DO_RESET);
+		ret = pci_try_reset_bus(bus);
+	else
+		ret = pci_bus_reset(bus, PCI_RESET_DO_RESET);
+out_bus:
+	pci_bus_put(bus);
+	return ret;
 }
 
 /**
@@ -5788,6 +5899,12 @@ int pci_bus_error_reset(struct pci_dev *bridge)
 }
 EXPORT_SYMBOL_GPL(pci_bus_error_reset);
 
+
+int pci_bus_error_reset_locked(struct pci_dev *bridge)
+{
+	return pci_reset_bridge(bridge, PCI_RESET_NO_RESTORE);
+}
+EXPORT_SYMBOL_GPL(pci_bus_error_reset_locked);
 int pci_try_reset_bridge(struct pci_dev *bridge)
 {
 	return pci_reset_bridge(bridge, PCI_RESET_RESTORE);
@@ -5813,8 +5930,20 @@ EXPORT_SYMBOL_GPL(pci_probe_reset_bus);
  */
 int pci_reset_bus(struct pci_dev *pdev)
 {
-	return (!pci_probe_reset_slot(pdev->slot)) ?
-	    pci_try_reset_slot(pdev->slot) : pci_try_reset_bus(pdev->bus);
+	struct pci_slot *slot;
+	int rc;
+
+	rc = pci_probe_reset_dev_slot(pdev, &slot);
+	if (!rc)
+		rc = pci_slot_reset_ref(slot, PCI_RESET_DO_RESET, true);
+	else
+		rc = pci_try_reset_bus(pdev->bus);
+	if (slot) {
+		mutex_lock(&pci_slot_mutex);
+		kobject_put(&slot->kobj);
+		mutex_unlock(&pci_slot_mutex);
+	}
+	return rc;
 }
 EXPORT_SYMBOL_GPL(pci_reset_bus);
 
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 77efa4c5c960..97060012eb7f 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -244,6 +244,7 @@ bool pci_reset_supported(struct pci_dev *dev);
 void pci_init_reset_methods(struct pci_dev *dev);
 int pci_bridge_secondary_bus_reset(struct pci_dev *dev);
 int pci_bus_error_reset(struct pci_dev *dev);
+int pci_bus_error_reset_locked(struct pci_dev *dev);
 int pci_try_reset_bridge(struct pci_dev *bridge);
 
 struct pci_cap_saved_data {
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 4c1b1e557a60..59b399d67a05 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -1491,7 +1491,10 @@ int __pci_reset_function_locked(struct pci_dev *dev);
 int pci_reset_function(struct pci_dev *dev);
 int pci_reset_function_locked(struct pci_dev *dev);
 int pci_try_reset_function(struct pci_dev *dev);
+extern struct mutex pci_slot_mutex;
 int pci_probe_reset_slot(struct pci_slot *slot);
+int pci_probe_reset_dev(struct pci_dev *pdev);
+int pci_probe_reset_dev_slot(struct pci_dev *pdev, struct pci_slot **slotp);
 int pci_probe_reset_bus(struct pci_bus *bus);
 int pci_reset_bus(struct pci_dev *dev);
 void pci_reset_secondary_bus(struct pci_dev *dev);
-- 
2.47.3


