Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B5FB606A32D
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 20:49:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZEcwZd5Y
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrfrk0tNnz3c6q;
	Sat, 19 Dec 2026 07:48:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::545"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797626934;
	cv=none; b=Rirn96nGBwZrNb5mbMfPdaItxfp9AGXrAhmu1Wt3vxYUeYqFWsies/ttgXzr03HbeYzzwAZUf2fONNauTRx2m6kl2FoCBRgCXalXYgjCAqODfC/Sevi81+hybSOSoEGK63PJFw5REHrWRKjAFMacdYveAu5ngVag+iD+gZdFZVV5Rzn0OazAWizGmmkrOhp/VhCOauztxoowe1qjAATCraBF465RGSehsdfra7X+QxZb/H4xSOrGIwS2Gqas7o8J3BuoBlJJhu4RaUK8bex5PKQd9RguGaAheUJD6oCLO650wNlGGiLCI+uWIgoLZZttks0i3Lc2ZbGGuPZcySLU4g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797626934; c=relaxed/relaxed;
	bh=MpRyUE4qHoSffNrdjwRcwTl0bJT1yv4D+3CZ9Pg1ePo=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=fxSPNQ3oABnbKeKkurYySFty/JL4sp529WqPosvMQNp0NrQy7NusJgDAdqz5gUHMPGXrR/q2GlID+Dnl5VLXp+MJUfzt1u2urn8EKMqSu7czB6C0TsvlnxQM4mxg8Co+cEwUiVYVcCoYsfEKDDSJpJcpo/I3yJcfRavfekcgDIeN6yKXVfOsu36KrP4W1o5Uay24TuzmYc2GmE8/FBXUHJTfBBE3ZxHs6nTd2oE24wLZgIFhyPEv6qApEvZxO/+gAZ+FG8JJowQ3os25KMLS33pt1QPquIMBpKvnFWCNZcJZjHTcRltpSEfUtzHeQuH7hEjVoiVVApaZb9cB20ATUw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZEcwZd5Y; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::545; helo=mail-pg1-x545.google.com; envelope-from=3k5wlaw0kdfoj2l9g5hjaq2fc8gg8d6.4gedafmphh4-56ndaklk.grd23k.gj8@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZEcwZd5Y;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--rathodpriyank.bounces.google.com (client-ip=2607:f8b0:4864:20::545; helo=mail-pg1-x545.google.com; envelope-from=3k5wlaw0kdfoj2l9g5hjaq2fc8gg8d6.4gedafmphh4-56ndaklk.grd23k.gj8@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x545.google.com (mail-pg1-x545.google.com [IPv6:2607:f8b0:4864:20::545])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrfrg2fv8z3c9y
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 07:48:50 +1100 (AEDT)
Received: by mail-pg1-x545.google.com with SMTP id 41be03b00d2f7-ce13c91257dso1625492a12.1
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 12:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797626924; x=1798231724; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MpRyUE4qHoSffNrdjwRcwTl0bJT1yv4D+3CZ9Pg1ePo=;
        b=ZEcwZd5Yx/AjYPS4udGjE00lrvZJqIIbDcXvbsVnYWYf5c2hBDz36nYvGWVcDDOpnj
         cLl1BQC6X8isrZfFEbdbtc4wO6wpplewnSlyrUFH0NXTdyV4ZXSa725WU+cevx1VqWDJ
         oPUxE3azEzsr7DKmEv646icFniqGzlJrGTet+M9cvv6bl5FNEIF16AHDaLhroGmiXJnr
         z48a70Alb8I5HS3FgpLxjL0z9bPX6mVqcojpm69naJsRWnEKeYL4Bbh+GySbWIoY5Gha
         W8BD4QFir7BZCuohkxDh3V/eoljG+9ZnwHOpk1QvgRNOn7J5MkOovqbLugfZ5h6ujDsJ
         F7kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797626924; x=1798231724;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MpRyUE4qHoSffNrdjwRcwTl0bJT1yv4D+3CZ9Pg1ePo=;
        b=bsdWIg5cxcW9sM6ENf8tvWNRAwEqGEPe5DLJcf4uTpbK03njAzCIe3Eg9uFheK+pxH
         uXx+Z2QRNK8hODs9G4NhUwvT4YAzAZ0e/BY4cnivBn80KPduV5harpySgNma66zhen9w
         tYZ3kwKh/ci7n8dqkEEW0AKWxd7iwpKSArLvllHfNt/mbpvYYrj19CE8QLhxFMPcT11x
         fo9SIdO2OGkLNyWncQUXPxGPXrDTn58NXy5i2sniVJwpUjnp67KRSYfxG8Jdw5hnOuO+
         2CCtQfa/CAD/0wX0L8dV5wBDD6rY8GnE1ebaLw7MBNbZblI4/e592o4cGiWZqfkNHLHk
         hd2A==
X-Forwarded-Encrypted: i=1; AL+hErGYGDKAT7fAAtbLOGzKFzGpsfLFPuOUvzd9r/xx8FlW57mTkFzzQfjlbmfvszunSSSyliyS4U+4AHr+VVU=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uH6G7zZp9nUK1qfyjLvZ0scudNcbiNJSI31JMSbMPzfyfFsswTg
	des0ouyh3lDh6ZvXUYcQbEZij2RCKqb16RHzhW5/W9+qtrp6+Gz05CfTbIMzgWkyvL8+3r39a65
	53nZrm3XRx3GVy7A9wNrgCIG5hKMyUYDqcA==
X-Received: from pjbce6.prod.google.com ([2002:a17:90a:ff06:b0:3b0:994b:db90])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3908:b0:3b9:461b:5f6f with SMTP id 98e67ed59e1d1-3b96ffd55f5mr5679372a91.45.1797626923397;
 Fri, 18 Dec 2026 12:48:43 -0800 (PST)
Date: Fri, 18 Dec 2026 20:48:40 +0000
In-Reply-To: <20261218204840.2828292-1-rathodpriyank@google.com>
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
Mime-Version: 1.0
References: <20261218204840.2828292-1-rathodpriyank@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261218204840.2828292-3-rathodpriyank@google.com>
Subject: [PATCH v2 2/2] PCI/AER: Add KUnit tests for AER configuration sysfs
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, "Oliver O'Halloran" <oohall@gmail.com>, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a built-in KUnit test suite (CONFIG_PCIE_AER_SYSFS_KUNIT_TEST)
exercising the PCIe AER configuration sysfs attributes against a mock
PCI config-space fixture with a CONFIG_PCI_LOCKLESS_CONFIG-aware lock
in pci_ops (non-raw spinlock_t on lockless architectures to exercise
CONFIG_PROVE_RAW_LOCK_NESTING, raw_spinlock_t on architectures where
drivers/pci/access.c holds raw pci_lock) and RW1CS/XOR Root Error
Status, Uncorrectable Error Status, and PCIe Device Status emulation:

- Attribute visibility across native Root Ports, non-native hosts,
  Endpoints with/without ECRC capabilities, SR-IOV VFs, and devices
  without an AER extended capability.
- Base-16 parsing (including leading-zero hex strings), RsvdP
  preservation and rejection, Table 7-149 bit 0 enforcement in
  uncorrectable_mask, pci_aer_mask_cor_error() quirk serialization and
  persistence, and saved-state round-trips (managed via KUnit cleanup
  actions so snapshots are never leaked on early assertion aborts).
- ECRC Generation/Check enable toggles and root_error_command lifecycle
  (pre-bind rejection, deferred updates while IRQ is disabled, failed
  enable-IRQ all-ones handling, stale Root Error Status W1C clearing on
  0->1 transitions including preserving still-disabled sibling
  uncorrectable classes on 0x0->0x2/0x4 and 0x1->0x3 transitions,
  aer_inject-style XOR emulation verifying read-before-clear skips
  unset bits, leaving half-enabled transitions untouched, SFW bit
  preservation, and unbind handling).
- aer_irq() status filtering, lockless fast-path read counts (0 reads
  when disabled or root_error_command == 0, 1 read on ignored disabled
  latches or SFW-only status, 3 reads on steady-state interrupts:
  lockless ROOT_STATUS pre-read, locked ROOT_STATUS re-read, and
  ROOT_ERR_SRC), and W1C acknowledgment against root_error_command
  across 0x0/0x1/0x2/0x4/0x6/0x7, lingering sibling latches on 0x2->0x6
  transitions (including concurrent fresh NONFATAL with
  MULTI_UNCOR_RCV=0), uncor_id_invalid handling, PCI_ERR_UNCOR_SEVER
  filtering (preserving masked bits in info->status and leaving default
  0x7 interrupts unfiltered), SFW bits [10:9] preservation, surprise
  unplug all-ones reads (heap-allocating struct pcie_device in
  pci_aer_test_irq() to avoid large stack frames), atomic
  aer_clear_and_enable_irq() and aer_disable_and_clear_irq() (including
  deferred root_error_command updates, XOR RW1CS safety, and all-ones
  reads), filtered pci_aer_raw_clear_status(), and disabled error-class
  / SFW preservation in pcie_do_recovery() across Root Ports,
  downstream Endpoints, RCECs, and RCiEPs.
- Negative paths (invalid strings, out-of-range bits, surprise unplug
  0xFFFFFFFF reads, firmware-first and VF read-only enforcement,
  unsupported capabilities), runtime PM enforcement via
  aer_pm_runtime_get_active() (pre-enable RPM_ACTIVE with
  last_status == RPM_INVALID succeeding for both AER sysfs writes and
  pci_aer_mask_cor_error() with balanced usage_count, pre-enable
  RPM_SUSPENDED rejecting with -EACCES and 0 writes, post-enable
  pm_runtime_disable() while active succeeding, disabled RPM_ACTIVE in
  PCI_D3cold rejecting with -EACCES, disabled RPM_SUSPENDED across
  D0/D3hot/D3cold rejecting with -EACCES and balanced usage_count,
  read-only D3hot sysfs access with runtime PM enabled in RPM_SUSPENDED
  verifying no wakeup occurs, and early -ENODEV on disconnected
  suspended devices without waking RPM_SUSPENDED).

Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/pcie/Kconfig          |   12 +
 drivers/pci/pcie/Makefile         |    1 +
 drivers/pci/pcie/aer.c            |  126 ++
 drivers/pci/pcie/aer_sysfs_test.c | 1899 +++++++++++++++++++++++++++++
 drivers/pci/pcie/err.c            |   11 +
 drivers/pci/pcie/portdrv.h        |   18 +
 6 files changed, 2067 insertions(+)
 create mode 100644 drivers/pci/pcie/aer_sysfs_test.c

diff --git a/drivers/pci/pcie/Kconfig b/drivers/pci/pcie/Kconfig
index 4d097c53f140..fec0e3782df3 100644
--- a/drivers/pci/pcie/Kconfig
+++ b/drivers/pci/pcie/Kconfig
@@ -140,3 +140,15 @@ config PCIE_PTM
 config PCIE_EDR
 	def_bool y
 	depends on PCIE_DPC && ACPI
+
+config PCIE_AER_SYSFS_KUNIT_TEST
+	bool "KUnit tests for PCIe AER configuration sysfs" if !KUNIT_ALL_TESTS
+	depends on PCIEAER && PCI_MSI && SYSFS && KUNIT=y
+	default KUNIT_ALL_TESTS
+	help
+	  This builds KUnit tests for the PCIe AER configuration sysfs
+	  attributes.  Tests cover visibility gating, RsvdP preservation,
+	  Undefined bit 0 handling, AER IRQ enable/disable lifecycle, and
+	  saved AER capability state synchronization.
+
+	  If unsure, say N.
diff --git a/drivers/pci/pcie/Makefile b/drivers/pci/pcie/Makefile
index b0b43a18c304..fd1179d16190 100644
--- a/drivers/pci/pcie/Makefile
+++ b/drivers/pci/pcie/Makefile
@@ -14,3 +14,4 @@ obj-$(CONFIG_PCIE_PME)		+= pme.o
 obj-$(CONFIG_PCIE_DPC)		+= dpc.o
 obj-$(CONFIG_PCIE_PTM)		+= ptm.o
 obj-$(CONFIG_PCIE_EDR)		+= edr.o
+obj-$(CONFIG_PCIE_AER_SYSFS_KUNIT_TEST) += aer_sysfs_test.o
diff --git a/drivers/pci/pcie/aer.c b/drivers/pci/pcie/aer.c
index 17adfba91f10..2124cfbb363c 100644
--- a/drivers/pci/pcie/aer.c
+++ b/drivers/pci/pcie/aer.c
@@ -3124,6 +3124,132 @@ static void aer_disable_and_clear_irq(struct pci_dev *pdev)
 	pci_cfg_access_unlock(pdev);
 }
 
+#if IS_ENABLED(CONFIG_PCIE_AER_SYSFS_KUNIT_TEST)
+void pci_aer_test_set_irq_bound(struct pci_dev *pdev, bool bound)
+{
+	unsigned long flags;
+
+	if (!pdev->aer_info)
+		return;
+
+	pci_cfg_access_lock(pdev);
+	spin_lock_irqsave(&pdev->aer_info->irq_lock, flags);
+	pdev->aer_info->aer_irq_bound = bound;
+	spin_unlock_irqrestore(&pdev->aer_info->irq_lock, flags);
+	pci_cfg_access_unlock(pdev);
+}
+
+void pci_aer_test_enable_irq(struct pci_dev *pdev)
+{
+	unsigned long flags;
+
+	pci_cfg_access_lock(pdev);
+	if (pci_dev_is_disconnected(pdev))
+		goto unlock;
+
+	if (pdev->aer_info) {
+		spin_lock_irqsave(&pdev->aer_info->lock, flags);
+		spin_lock(&pdev->aer_info->irq_lock);
+		__aer_enable_irq(pdev);
+		spin_unlock(&pdev->aer_info->irq_lock);
+		spin_unlock_irqrestore(&pdev->aer_info->lock, flags);
+	} else {
+		__aer_enable_irq(pdev);
+	}
+
+unlock:
+	pci_cfg_access_unlock(pdev);
+}
+
+void pci_aer_test_disable_irq(struct pci_dev *pdev)
+{
+	aer_disable_irq(pdev);
+}
+
+void pci_aer_test_disable_and_clear_irq(struct pci_dev *pdev)
+{
+	aer_disable_and_clear_irq(pdev);
+}
+
+irqreturn_t pci_aer_test_irq(struct pci_dev *pdev, u32 *queued_status,
+			     u32 *queued_id, bool *uncor_id_invalid,
+			     bool *filter_uncor_severity)
+{
+	struct pcie_device *pcie_dev;
+	struct aer_rpc *rpc;
+	struct aer_err_source e_src = {};
+	irqreturn_t ret;
+
+	*queued_status = 0;
+	*queued_id = 0;
+	if (uncor_id_invalid)
+		*uncor_id_invalid = false;
+	if (filter_uncor_severity)
+		*filter_uncor_severity = false;
+
+	pcie_dev = kzalloc_obj(*pcie_dev);
+	if (!pcie_dev)
+		return IRQ_NONE;
+
+	rpc = kzalloc_obj(*rpc);
+	if (!rpc) {
+		kfree(pcie_dev);
+		return IRQ_NONE;
+	}
+
+	rpc->rpd = pdev;
+	INIT_KFIFO(rpc->aer_fifo);
+	set_service_data(pcie_dev, rpc);
+
+	ret = aer_irq(0, pcie_dev);
+	if (kfifo_get(&rpc->aer_fifo, &e_src)) {
+		*queued_status = e_src.status;
+		*queued_id = e_src.id;
+		if (uncor_id_invalid)
+			*uncor_id_invalid = e_src.uncor_id_invalid;
+		if (filter_uncor_severity)
+			*filter_uncor_severity = e_src.filter_uncor_severity;
+	}
+
+	kfree(rpc);
+	kfree(pcie_dev);
+	return ret;
+}
+
+bool pci_aer_test_match_device(struct pci_dev *dev, u16 err_src_id,
+			       int severity, bool id_valid,
+			       bool multi_error, bool filter_severity,
+			       u32 *out_status)
+{
+	struct aer_err_info e_info = {
+		.id = err_src_id,
+		.severity = severity,
+		.id_valid = id_valid,
+		.multi_error_valid = multi_error,
+		.filter_uncor_severity = filter_severity,
+	};
+
+	if (out_status)
+		*out_status = 0;
+
+	if (!is_error_source(dev, &e_info))
+		return false;
+
+	e_info.dev[0] = dev;
+	e_info.error_dev_num = 1;
+	if (!aer_get_device_error_info(&e_info, 0))
+		return false;
+
+	if (out_status)
+		*out_status = e_info.status;
+	return true;
+}
+
+void pci_aer_test_clear_and_enable_irq(struct pci_dev *pdev)
+{
+	aer_clear_and_enable_irq(pdev);
+}
+#endif
 static int clear_status_iter(struct pci_dev *dev, void *data)
 {
 	u16 devctl;
diff --git a/drivers/pci/pcie/aer_sysfs_test.c b/drivers/pci/pcie/aer_sysfs_test.c
new file mode 100644
index 000000000000..d31e0c14659e
--- /dev/null
+++ b/drivers/pci/pcie/aer_sysfs_test.c
@@ -0,0 +1,1899 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * KUnit tests for PCIe AER configuration sysfs attributes.
+ */
+
+#include <kunit/test.h>
+
+#include <linux/bits.h>
+#include <linux/container_of.h>
+#include <linux/device.h>
+#include <linux/gfp.h>
+#include <linux/irqreturn.h>
+#include <linux/list.h>
+#include <linux/module.h>
+#include <linux/pci.h>
+#include <linux/pci_regs.h>
+#include <linux/pm_runtime.h>
+#include <linux/security.h>
+#include <linux/slab.h>
+#include <linux/spinlock.h>
+#include <linux/string.h>
+#include <linux/sysfs.h>
+
+#include "../pci.h"
+#include "portdrv.h"
+
+#define TEST_EXP_CAP		0x40
+#define TEST_AER_CAP		0x100
+#define TEST_CFG_SIZE		4096
+
+struct mock_pci_cfg {
+#ifdef CONFIG_PCI_LOCKLESS_CONFIG
+	spinlock_t lock;	/* Exercises non-raw pci_ops lock nesting */
+#else
+	raw_spinlock_t lock;	/* Called under raw pci_lock */
+#endif
+	u8 regs[TEST_CFG_SIZE];
+	bool all_ones;
+	bool rw1cs_xor;
+	unsigned int read_count;
+	unsigned int write_count;
+};
+
+#ifdef CONFIG_PCI_LOCKLESS_CONFIG
+#define mock_pci_lock_init(cfg)			spin_lock_init(&(cfg)->lock)
+#define mock_pci_lock_irqsave(cfg, flags)	spin_lock_irqsave(&(cfg)->lock, flags)
+#define mock_pci_unlock_irqrestore(cfg, flags)	spin_unlock_irqrestore(&(cfg)->lock, flags)
+#else
+#define mock_pci_lock_init(cfg)			raw_spin_lock_init(&(cfg)->lock)
+#define mock_pci_lock_irqsave(cfg, flags)	raw_spin_lock_irqsave(&(cfg)->lock, flags)
+#define mock_pci_unlock_irqrestore(cfg, flags)	raw_spin_unlock_irqrestore(&(cfg)->lock, flags)
+#endif
+
+static u32 mock_cfg_get_u32(const struct mock_pci_cfg *cfg, int where)
+{
+	return (u32)cfg->regs[where] |
+	       ((u32)cfg->regs[where + 1] << 8) |
+	       ((u32)cfg->regs[where + 2] << 16) |
+	       ((u32)cfg->regs[where + 3] << 24);
+}
+
+static void mock_cfg_set_u32(struct mock_pci_cfg *cfg, int where, u32 val)
+{
+	cfg->regs[where] = val & 0xff;
+	cfg->regs[where + 1] = (val >> 8) & 0xff;
+	cfg->regs[where + 2] = (val >> 16) & 0xff;
+	cfg->regs[where + 3] = (val >> 24) & 0xff;
+}
+
+static u16 mock_cfg_get_u16(const struct mock_pci_cfg *cfg, int where)
+{
+	return (u16)cfg->regs[where] | ((u16)cfg->regs[where + 1] << 8);
+}
+
+static void mock_cfg_set_u16(struct mock_pci_cfg *cfg, int where, u16 val)
+{
+	cfg->regs[where] = val & 0xff;
+	cfg->regs[where + 1] = (val >> 8) & 0xff;
+}
+
+static int mock_pci_read(struct pci_bus *bus, unsigned int devfn,
+			 int where, int size, u32 *val)
+{
+	struct mock_pci_cfg *cfg = bus->sysdata;
+	unsigned long flags;
+	u32 v = 0;
+	int i;
+
+	if (where < 0 || where + size > TEST_CFG_SIZE)
+		return PCIBIOS_BAD_REGISTER_NUMBER;
+
+	mock_pci_lock_irqsave(cfg, flags);
+	cfg->read_count++;
+	if (cfg->all_ones) {
+		if (size == 1)
+			*val = 0xff;
+		else if (size == 2)
+			*val = 0xffff;
+		else
+			*val = 0xffffffff;
+		mock_pci_unlock_irqrestore(cfg, flags);
+		return PCIBIOS_SUCCESSFUL;
+	}
+
+	for (i = 0; i < size; i++)
+		v |= (u32)cfg->regs[where + i] << (i * 8);
+
+	*val = v;
+	mock_pci_unlock_irqrestore(cfg, flags);
+	return PCIBIOS_SUCCESSFUL;
+}
+
+static int mock_pci_write(struct pci_bus *bus, unsigned int devfn,
+			  int where, int size, u32 val)
+{
+	struct mock_pci_cfg *cfg = bus->sysdata;
+	unsigned long flags;
+	int i;
+
+	if (where < 0 || where + size > TEST_CFG_SIZE)
+		return PCIBIOS_BAD_REGISTER_NUMBER;
+
+	mock_pci_lock_irqsave(cfg, flags);
+	cfg->write_count++;
+
+	/* Emulate RW1CS bits [6:0] and [10:9] of PCI_ERR_ROOT_STATUS */
+	if (where == TEST_AER_CAP + PCI_ERR_ROOT_STATUS && size == 4) {
+		u32 cur = mock_cfg_get_u32(cfg, where);
+
+		if (cfg->rw1cs_xor)
+			cur ^= val & 0x0000067fU;
+		else
+			cur &= ~(val & 0x0000067fU);
+		mock_cfg_set_u32(cfg, where, cur);
+		mock_pci_unlock_irqrestore(cfg, flags);
+		return PCIBIOS_SUCCESSFUL;
+	}
+
+	/* Emulate RW1CS bits of PCI_ERR_UNCOR_STATUS */
+	if (where == TEST_AER_CAP + PCI_ERR_UNCOR_STATUS && size == 4) {
+		u32 cur = mock_cfg_get_u32(cfg, where);
+
+		cur &= ~val;
+		mock_cfg_set_u32(cfg, where, cur);
+		mock_pci_unlock_irqrestore(cfg, flags);
+		return PCIBIOS_SUCCESSFUL;
+	}
+
+	/* Emulate RW1C error bits [3:0] of PCI_EXP_DEVSTA */
+	if (where == TEST_EXP_CAP + PCI_EXP_DEVSTA && size == 2) {
+		u16 cur = mock_cfg_get_u16(cfg, where);
+		u16 rw1c = PCI_EXP_DEVSTA_CED | PCI_EXP_DEVSTA_NFED |
+			   PCI_EXP_DEVSTA_FED | PCI_EXP_DEVSTA_URD;
+
+		cur &= ~(val & rw1c);
+		mock_cfg_set_u16(cfg, where, cur);
+		mock_pci_unlock_irqrestore(cfg, flags);
+		return PCIBIOS_SUCCESSFUL;
+	}
+
+	for (i = 0; i < size; i++)
+		cfg->regs[where + i] = (val >> (i * 8)) & 0xff;
+
+	mock_pci_unlock_irqrestore(cfg, flags);
+	return PCIBIOS_SUCCESSFUL;
+}
+
+static struct pci_ops mock_pci_ops = {
+	.read	= mock_pci_read,
+	.write	= mock_pci_write,
+};
+
+struct mock_pci_fixture {
+	struct pci_host_bridge *host;
+	struct pci_bus *bus;
+	struct pci_dev *pdev;
+	struct mock_pci_cfg *cfg;
+	bool pm_enabled;
+};
+
+static void destroy_mock_dev_action(void *data)
+{
+	struct mock_pci_fixture *f = data;
+	struct pci_cap_saved_state *tmp;
+	struct hlist_node *n;
+
+	if (f->pm_enabled)
+		pm_runtime_disable(&f->pdev->dev);
+	pci_aer_exit(f->pdev);
+	hlist_for_each_entry_safe(tmp, n, &f->pdev->saved_cap_space, next) {
+		hlist_del(&tmp->next);
+		kfree(tmp);
+	}
+}
+
+static struct mock_pci_fixture *create_mock_dev_raw(struct kunit *test,
+						    int pcie_type,
+						    unsigned int devfn,
+						    bool has_aer,
+						    bool native_aer,
+						    bool is_vf,
+						    bool enable_pm)
+{
+	struct mock_pci_fixture *f;
+	u16 pcie_flags;
+
+	f = kunit_kzalloc(test, sizeof(*f), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, f);
+
+	f->host = kunit_kzalloc(test, sizeof(*f->host), GFP_KERNEL);
+	f->bus = kunit_kzalloc(test, sizeof(*f->bus), GFP_KERNEL);
+	f->pdev = kunit_kzalloc(test, sizeof(*f->pdev), GFP_KERNEL);
+	f->cfg = kunit_kzalloc(test, sizeof(*f->cfg), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, f->host);
+	KUNIT_ASSERT_NOT_NULL(test, f->bus);
+	KUNIT_ASSERT_NOT_NULL(test, f->pdev);
+	KUNIT_ASSERT_NOT_NULL(test, f->cfg);
+
+	mock_pci_lock_init(f->cfg);
+	device_initialize(&f->host->dev);
+	device_initialize(&f->bus->dev);
+	device_initialize(&f->pdev->dev);
+	pm_runtime_set_active(&f->pdev->dev);
+	if (enable_pm) {
+		pm_runtime_enable(&f->pdev->dev);
+		f->pm_enabled = true;
+	}
+
+	f->host->native_aer = native_aer;
+	f->host->bus = f->bus;
+	f->bus->bridge = &f->host->dev;
+	f->bus->ops = &mock_pci_ops;
+	f->bus->sysdata = f->cfg;
+
+	f->pdev->bus = f->bus;
+	f->pdev->devfn = devfn;
+	f->pdev->cfg_size = TEST_CFG_SIZE;
+	f->pdev->pcie_cap = TEST_EXP_CAP;
+	f->pdev->is_virtfn = is_vf;
+	f->pdev->current_state = PCI_D0;
+	f->pdev->error_state = pci_channel_io_normal;
+	INIT_HLIST_HEAD(&f->pdev->saved_cap_space);
+
+	KUNIT_ASSERT_EQ(test,
+			kunit_add_action_or_reset(test, destroy_mock_dev_action,
+						  f),
+			0);
+
+	pcie_flags = (pcie_type << 4) | 2; /* PCIe Cap v2 */
+	f->pdev->pcie_flags_reg = pcie_flags;
+
+	/* Standard PCIe Capability at TEST_EXP_CAP */
+	f->cfg->regs[PCI_CAPABILITY_LIST] = TEST_EXP_CAP;
+	mock_cfg_set_u16(f->cfg, PCI_STATUS, PCI_STATUS_CAP_LIST);
+	f->cfg->regs[TEST_EXP_CAP] = PCI_CAP_ID_EXP;
+	mock_cfg_set_u16(f->cfg, TEST_EXP_CAP + PCI_EXP_FLAGS, pcie_flags);
+
+	if (has_aer) {
+		mock_cfg_set_u32(f->cfg, TEST_AER_CAP,
+				 PCI_EXT_CAP_ID_ERR | (3U << 16));
+		/* Spec defaults: UIEM (bit 22) & PTBM (bit 26) masked */
+		mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_UNCOR_MASK,
+				 PCI_ERR_UNC_INTN | PCI_ERR_UNC_POISON_BLK);
+		mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_UNCOR_SEVER,
+				 PCI_ERR_UNC_DLP | PCI_ERR_UNC_SURPDN |
+				 PCI_ERR_UNC_MALF_TLP | PCI_ERR_UNC_INTN);
+		mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_COR_MASK,
+				 PCI_ERR_COR_ADV_NFAT | PCI_ERR_COR_INTERNAL |
+				 PCI_ERR_COR_LOG_OVER);
+		mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_CAP,
+				 PCI_ERR_CAP_ECRC_GENC | PCI_ERR_CAP_ECRC_CHKC);
+		mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_COMMAND,
+				 0x0);
+	}
+
+	return f;
+}
+
+static struct mock_pci_fixture *create_mock_dev(struct kunit *test,
+						int pcie_type,
+						unsigned int devfn,
+						bool has_aer,
+						bool native_aer,
+						bool is_vf)
+{
+	return create_mock_dev_raw(test, pcie_type, devfn, has_aer, native_aer,
+				   is_vf, true);
+}
+
+static void free_sysfs_buf_action(void *buf)
+{
+	free_page((unsigned long)buf);
+}
+
+static char *alloc_sysfs_buf(struct kunit *test)
+{
+	char *buf = (char *)get_zeroed_page(GFP_KERNEL);
+
+	KUNIT_ASSERT_NOT_NULL(test, buf);
+	KUNIT_ASSERT_EQ(test,
+			kunit_add_action_or_reset(test, free_sysfs_buf_action,
+						  buf),
+			0);
+	return buf;
+}
+
+struct saved_state_slot {
+	struct pci_saved_state *state;
+};
+
+static void free_saved_state_slot_action(void *data)
+{
+	struct saved_state_slot *slot = data;
+
+	kfree(slot->state);
+}
+
+static struct saved_state_slot *store_saved_state_managed(struct kunit *test,
+							  struct pci_dev *pdev)
+{
+	struct saved_state_slot *slot;
+
+	slot = kunit_kzalloc(test, sizeof(*slot), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, slot);
+
+	slot->state = pci_store_saved_state(pdev);
+	KUNIT_ASSERT_NOT_NULL(test, slot->state);
+	KUNIT_ASSERT_EQ(test,
+			kunit_add_action_or_reset(test,
+						  free_saved_state_slot_action,
+						  slot),
+			0);
+	return slot;
+}
+
+static struct device_attribute *find_group_attr(const struct attribute_group *g,
+						const char *name, int *idx_out)
+{
+	struct attribute *a;
+	int i;
+
+	for (i = 0; (a = g->attrs[i]) != NULL; i++) {
+		if (!strcmp(a->name, name)) {
+			if (idx_out)
+				*idx_out = i;
+			return container_of(a, struct device_attribute, attr);
+		}
+	}
+
+	return NULL;
+}
+
+static umode_t check_group_attr_visible(const struct attribute_group *g,
+					struct pci_dev *pdev,
+					const char *name)
+{
+	struct device_attribute *da;
+	umode_t first;
+	int idx = 0;
+
+	first = g->is_visible(&pdev->dev.kobj, g->attrs[0], 0);
+	if (first == SYSFS_GROUP_INVISIBLE)
+		return 0;
+
+	da = find_group_attr(g, name, &idx);
+	if (!da)
+		return 0;
+
+	return g->is_visible(&pdev->dev.kobj, &da->attr, idx);
+}
+
+static void aer_sysfs_skip_if_locked_down(struct kunit *test)
+{
+	if (security_locked_down(LOCKDOWN_PCI_ACCESS))
+		kunit_skip(test, "PCI config writes blocked by kernel lockdown");
+}
+
+static void aer_sysfs_expect_show(struct kunit *test, struct pci_dev *pdev,
+				  struct device_attribute *da, char *buf,
+				  const char *expected)
+{
+	ssize_t ret;
+
+	buf[0] = '\0';
+	ret = da->show(&pdev->dev, da, buf);
+	KUNIT_ASSERT_GT(test, ret, 0);
+	KUNIT_EXPECT_STREQ(test, buf, expected);
+}
+
+static void aer_sysfs_visibility_test(struct kunit *test)
+{
+	struct mock_pci_fixture *f;
+
+	/* 1. Native AER-capable Root Port with ECRC Gen + Check Cap */
+	f = create_mock_dev(test, PCI_EXP_TYPE_ROOT_PORT, PCI_DEVFN(0, 0),
+			    true, true, false);
+	pci_aer_init(f->pdev);
+	KUNIT_EXPECT_EQ(test, check_group_attr_visible(&aer_attr_group, f->pdev,
+						       "uncorrectable_mask"),
+			0600);
+	KUNIT_EXPECT_EQ(test, check_group_attr_visible(&aer_attr_group, f->pdev,
+						       "uncorrectable_severity"),
+			0600);
+	KUNIT_EXPECT_EQ(test, check_group_attr_visible(&aer_attr_group, f->pdev,
+						       "correctable_mask"),
+			0600);
+	KUNIT_EXPECT_EQ(test, check_group_attr_visible(&aer_attr_group, f->pdev,
+						       "ecrc_gen_enable"),
+			0600);
+	KUNIT_EXPECT_EQ(test, check_group_attr_visible(&aer_attr_group, f->pdev,
+						       "ecrc_check_enable"),
+			0600);
+	KUNIT_EXPECT_EQ(test, check_group_attr_visible(&aer_attr_group, f->pdev,
+						       "root_error_command"),
+			0600);
+
+	/* 2. Native Endpoint without ECRC Gen Cap: hides root_error_command & ecrc_gen */
+	f = create_mock_dev(test, PCI_EXP_TYPE_ENDPOINT, PCI_DEVFN(0, 0),
+			    true, true, false);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_CAP,
+			 PCI_ERR_CAP_ECRC_CHKC);
+	pci_aer_init(f->pdev);
+	KUNIT_EXPECT_EQ(test, check_group_attr_visible(&aer_attr_group, f->pdev,
+						       "ecrc_gen_enable"),
+			0);
+	KUNIT_EXPECT_EQ(test, check_group_attr_visible(&aer_attr_group, f->pdev,
+						       "ecrc_check_enable"),
+			0600);
+	KUNIT_EXPECT_EQ(test, check_group_attr_visible(&aer_attr_group, f->pdev,
+						       "root_error_command"),
+			0);
+
+	/* 3. Native RCEC exposes root_error_command */
+	f = create_mock_dev(test, PCI_EXP_TYPE_RC_EC, PCI_DEVFN(0, 0),
+			    true, true, false);
+	pci_aer_init(f->pdev);
+	KUNIT_EXPECT_EQ(test, check_group_attr_visible(&aer_attr_group, f->pdev,
+						       "root_error_command"),
+			0600);
+
+	/* 4. Firmware-First RP exposes AER config attrs read-only (0400) */
+	f = create_mock_dev(test, PCI_EXP_TYPE_ROOT_PORT, PCI_DEVFN(0, 0),
+			    true, false, false);
+	pci_aer_init(f->pdev);
+	KUNIT_EXPECT_EQ(test, check_group_attr_visible(&aer_attr_group, f->pdev,
+						       "uncorrectable_mask"),
+			0400);
+	KUNIT_EXPECT_EQ(test, check_group_attr_visible(&aer_attr_group, f->pdev,
+						       "root_error_command"),
+			0400);
+
+	/* 5. SR-IOV VF exposes masks RO (0400) and hides VF RsvdP ECRC attrs */
+	f = create_mock_dev(test, PCI_EXP_TYPE_ENDPOINT, PCI_DEVFN(0, 1),
+			    true, true, true);
+	pci_aer_init(f->pdev);
+	KUNIT_EXPECT_EQ(test, check_group_attr_visible(&aer_attr_group, f->pdev,
+						       "uncorrectable_mask"),
+			0400);
+	KUNIT_EXPECT_EQ(test, check_group_attr_visible(&aer_attr_group, f->pdev,
+						       "ecrc_gen_enable"),
+			0);
+	KUNIT_EXPECT_EQ(test, check_group_attr_visible(&aer_attr_group, f->pdev,
+						       "ecrc_check_enable"),
+			0);
+	KUNIT_EXPECT_EQ(test, check_group_attr_visible(&aer_attr_group, f->pdev,
+						       "root_error_command"),
+			0);
+
+	/* 6. Baseline-only PCIe EP (aer_cap == 0, aer_info != NULL): all config hidden */
+	f = create_mock_dev(test, PCI_EXP_TYPE_ENDPOINT, PCI_DEVFN(0, 0),
+			    false, true, false);
+	pci_aer_init(f->pdev);
+	KUNIT_EXPECT_EQ(test, check_group_attr_visible(&aer_attr_group, f->pdev,
+						       "correctable_ratelimit_burst"),
+			0644);
+	KUNIT_EXPECT_EQ(test, check_group_attr_visible(&aer_attr_group, f->pdev,
+						       "uncorrectable_mask"),
+			0);
+	KUNIT_EXPECT_EQ(test, check_group_attr_visible(&aer_attr_group, f->pdev,
+						       "correctable_mask"),
+			0);
+}
+
+static void aer_sysfs_masks_and_severity_test(struct kunit *test)
+{
+	struct mock_pci_fixture *f;
+	struct device_attribute *da_um, *da_us, *da_cm;
+	struct saved_state_slot *saved;
+	char *buf = alloc_sysfs_buf(test);
+	ssize_t ret;
+
+	aer_sysfs_skip_if_locked_down(test);
+
+	f = create_mock_dev(test, PCI_EXP_TYPE_ROOT_PORT, PCI_DEVFN(0, 0),
+			    true, true, false);
+	/* Pre-seed an RsvdP bit (bit 6 = 0x40) in UNCOR_MASK & UNCOR_SEVER */
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_UNCOR_MASK,
+			 PCI_ERR_UNC_INTN | 0x00000040);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_UNCOR_SEVER,
+			 PCI_ERR_UNC_DLP | 0x00000041);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_COR_MASK,
+			 PCI_ERR_COR_ADV_NFAT | 0x00010000);
+	pci_aer_init(f->pdev);
+	pci_save_aer_state(f->pdev);
+
+	da_um = find_group_attr(&aer_attr_group, "uncorrectable_mask", NULL);
+	da_us = find_group_attr(&aer_attr_group, "uncorrectable_severity", NULL);
+	da_cm = find_group_attr(&aer_attr_group, "correctable_mask", NULL);
+	KUNIT_ASSERT_NOT_NULL(test, da_um);
+	KUNIT_ASSERT_NOT_NULL(test, da_us);
+	KUNIT_ASSERT_NOT_NULL(test, da_cm);
+
+	/*
+	 * Bare leading-zero hex "00100000\n" MUST parse as base-16 0x00100000
+	 * (NOT octal 0x00008000).  Bit 0 forced to 1b (Table 7-149) and
+	 * pre-existing RsvdP bit 6 (0x40) preserved.
+	 */
+	ret = da_um->store(&f->pdev->dev, da_um, "00100000\n", 9);
+	KUNIT_EXPECT_EQ(test, ret, 9);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_UNCOR_MASK),
+			PCI_ERR_UNC_UNSUP | 0x00000040 | PCI_ERR_UNC_UND);
+
+	/* Identity RMW (echoing read-back value with HW RsvdP bit 6) succeeds */
+	buf[0] = '\0';
+	ret = da_um->show(&f->pdev->dev, da_um, buf);
+	KUNIT_ASSERT_GT(test, ret, 0);
+	KUNIT_EXPECT_STREQ(test, buf, "0x00100041\n");
+	KUNIT_EXPECT_EQ(test, da_um->store(&f->pdev->dev, da_um, buf, ret), ret);
+
+	/* Setting a NEW RsvdP bit (bit 7 = 0x80) not set in HW -> -EINVAL */
+	KUNIT_EXPECT_EQ(test, da_um->store(&f->pdev->dev, da_um, "0x00100080\n", 11),
+			-EINVAL);
+
+	/* Write uncorrectable_severity with r7.0 IDE Check bit (bit 28) */
+	ret = da_us->store(&f->pdev->dev, da_us, "0x10462030\n", 11);
+	KUNIT_EXPECT_EQ(test, ret, 11);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_UNCOR_SEVER),
+			0x10462030U | 0x00000041U);
+
+	/* Write correctable_mask -> preserves pre-existing RsvdP bit 16 */
+	ret = da_cm->store(&f->pdev->dev, da_cm, "0x0000e000\n", 11);
+	KUNIT_EXPECT_EQ(test, ret, 11);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_COR_MASK),
+			0x0000e000U | 0x00010000U);
+
+	/* Setting a new RsvdP bit (bit 17) in correctable_mask -> -EINVAL */
+	KUNIT_EXPECT_EQ(test, da_cm->store(&f->pdev->dev, da_cm, "0x0002e000\n", 11),
+			-EINVAL);
+
+	/* Verify pci_aer_mask_cor_error() quirk helper updates HW + saved state */
+	pci_aer_mask_cor_error(f->pdev, PCI_ERR_COR_REP_TIMER);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_COR_MASK),
+			0x0000e000U | 0x00010000U | PCI_ERR_COR_REP_TIMER);
+
+	/* Simulate hardware reset wiping registers; pci_restore_aer_state must restore */
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_UNCOR_MASK, 0);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_UNCOR_SEVER, 0);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_COR_MASK, 0);
+	pci_restore_aer_state(f->pdev);
+
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_UNCOR_MASK),
+			PCI_ERR_UNC_UNSUP | 0x00000040 | PCI_ERR_UNC_UND);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_UNCOR_SEVER),
+			0x10462030U | 0x00000041U);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_COR_MASK),
+			0x0000e000U | 0x00010000U | PCI_ERR_COR_REP_TIMER);
+
+	/* Verify locked pci_store/load_saved_state() AER snapshot round-trip */
+	f->pdev->state_saved = true;
+	saved = store_saved_state_managed(test, f->pdev);
+	KUNIT_EXPECT_EQ(test, da_um->store(&f->pdev->dev, da_um, "0x0\n", 4), 4);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_UNCOR_MASK),
+			0x00000040 | PCI_ERR_UNC_UND);
+	KUNIT_ASSERT_EQ(test,
+			pci_load_and_free_saved_state(f->pdev, &saved->state),
+			0);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_UNCOR_MASK, 0);
+	pci_restore_aer_state(f->pdev);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_UNCOR_MASK),
+			PCI_ERR_UNC_UNSUP | 0x00000040 | PCI_ERR_UNC_UND);
+}
+
+static void aer_sysfs_ecrc_and_root_cmd_test(struct kunit *test)
+{
+	struct mock_pci_fixture *f, *ff;
+	struct device_attribute *da_gen, *da_chk, *da_rc;
+	struct saved_state_slot *saved_prebind, *saved_enabled;
+	unsigned int writes_before;
+	char *buf = alloc_sysfs_buf(test);
+	const u32 all_root_sts = PCI_ERR_ROOT_COR_RCV |
+				 PCI_ERR_ROOT_MULTI_COR_RCV |
+				 PCI_ERR_ROOT_UNCOR_RCV |
+				 PCI_ERR_ROOT_MULTI_UNCOR_RCV |
+				 PCI_ERR_ROOT_FIRST_FATAL |
+				 PCI_ERR_ROOT_NONFATAL_RCV |
+				 PCI_ERR_ROOT_FATAL_RCV |
+				 BIT(9) | BIT(10);
+
+	aer_sysfs_skip_if_locked_down(test);
+
+	f = create_mock_dev(test, PCI_EXP_TYPE_ROOT_PORT, PCI_DEVFN(0, 0),
+			    true, true, false);
+	/* Pre-seed Multiple Header Recording Enable (bit 10) in PCI_ERR_CAP */
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_CAP,
+			 PCI_ERR_CAP_ECRC_GENC | PCI_ERR_CAP_ECRC_CHKC |
+			 BIT(10));
+	/* Pre-seed r7.0 RC ECS SFW bits [5:3] + SFW Source ID [31:16] in ROOT_COMMAND */
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_COMMAND,
+			 0x12340038U);
+	pci_aer_init(f->pdev);
+	/*
+	 * Isolate from boot-time pcie_ecrc policy (e.g. pci=ecrc=on) which
+	 * pci_aer_init() applies via pcie_set_ecrc_checking().
+	 */
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_CAP,
+			 PCI_ERR_CAP_ECRC_GENC | PCI_ERR_CAP_ECRC_CHKC |
+			 BIT(10));
+	pci_save_aer_state(f->pdev);
+
+	da_gen = find_group_attr(&aer_attr_group, "ecrc_gen_enable", NULL);
+	da_chk = find_group_attr(&aer_attr_group, "ecrc_check_enable", NULL);
+	da_rc = find_group_attr(&aer_attr_group, "root_error_command", NULL);
+	KUNIT_ASSERT_NOT_NULL(test, da_gen);
+	KUNIT_ASSERT_NOT_NULL(test, da_chk);
+	KUNIT_ASSERT_NOT_NULL(test, da_rc);
+
+	aer_sysfs_expect_show(test, f->pdev, da_gen, buf, "0\n");
+	aer_sysfs_expect_show(test, f->pdev, da_chk, buf, "0\n");
+
+	/* Toggle ECRC Gen & Check on, then off, preserving bit 10 (MHRE) */
+	KUNIT_EXPECT_EQ(test, da_gen->store(&f->pdev->dev, da_gen, "1\n", 2), 2);
+	KUNIT_EXPECT_EQ(test, da_chk->store(&f->pdev->dev, da_chk, "1\n", 2), 2);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg, TEST_AER_CAP + PCI_ERR_CAP),
+			PCI_ERR_CAP_ECRC_GENC | PCI_ERR_CAP_ECRC_GENE |
+			PCI_ERR_CAP_ECRC_CHKC | PCI_ERR_CAP_ECRC_CHKE |
+			BIT(10));
+
+	aer_sysfs_expect_show(test, f->pdev, da_gen, buf, "1\n");
+	aer_sysfs_expect_show(test, f->pdev, da_chk, buf, "1\n");
+
+	KUNIT_EXPECT_EQ(test, da_gen->store(&f->pdev->dev, da_gen, "0\n", 2), 2);
+	KUNIT_EXPECT_EQ(test, da_chk->store(&f->pdev->dev, da_chk, "0\n", 2), 2);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg, TEST_AER_CAP + PCI_ERR_CAP),
+			PCI_ERR_CAP_ECRC_GENC | PCI_ERR_CAP_ECRC_CHKC |
+			BIT(10));
+	aer_sysfs_expect_show(test, f->pdev, da_gen, buf, "0\n");
+	aer_sysfs_expect_show(test, f->pdev, da_chk, buf, "0\n");
+
+	/* Restore saved state after disabling ECRC keeps GENE/CHKE cleared */
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_CAP,
+			 PCI_ERR_CAP_ECRC_GENC | PCI_ERR_CAP_ECRC_GENE |
+			 PCI_ERR_CAP_ECRC_CHKC | PCI_ERR_CAP_ECRC_CHKE);
+	pci_restore_aer_state(f->pdev);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg, TEST_AER_CAP + PCI_ERR_CAP),
+			PCI_ERR_CAP_ECRC_GENC | PCI_ERR_CAP_ECRC_CHKC |
+			BIT(10));
+
+	/* Re-enable ECRC to verify enabled state restore below */
+	KUNIT_EXPECT_EQ(test, da_gen->store(&f->pdev->dev, da_gen, "1\n", 2), 2);
+	KUNIT_EXPECT_EQ(test, da_chk->store(&f->pdev->dev, da_chk, "1\n", 2), 2);
+
+	/* Snapshot pre-bind saved state (ROOT_COMMAND[2:0] == 0, [31:3] set) */
+	f->pdev->state_saved = true;
+	saved_prebind = store_saved_state_managed(test, f->pdev);
+
+	/* Writing root_error_command BEFORE AER service is bound -> -ENODEV */
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x5\n", 4),
+			-ENODEV);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_COMMAND),
+			0x12340038U);
+
+	/* Bind AER service + enable IRQ -> writes succeed and preserve [31:3] */
+	pci_aer_test_set_irq_bound(f->pdev, true);
+	pci_aer_test_enable_irq(f->pdev);
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x5\n", 4), 4);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_COMMAND),
+			0x1234003dU);
+	aer_sysfs_expect_show(test, f->pdev, da_rc, buf, "0x5\n");
+
+	/*
+	 * Re-enabling classes in root_error_command W1C-clears stale
+	 * PCI_ERR_ROOT_STATUS latches for newly enabled classes while
+	 * preserving already-enabled classes and SFW bits [10:9].
+	 */
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x0\n", 4), 4);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_STATUS,
+			 all_root_sts);
+	/* 0x0 -> 0x1 (COR_EN): clears COR_RCV | MULTI_COR_RCV only */
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x1\n", 4), 4);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_STATUS),
+			all_root_sts & ~(PCI_ERR_ROOT_COR_RCV |
+					 PCI_ERR_ROOT_MULTI_COR_RCV));
+
+	/*
+	 * Under aer_inject-style XOR RW1CS emulation, enabling classes when
+	 * PCI_ERR_ROOT_STATUS is 0 must not write PCI_ERR_ROOT_STATUS at all,
+	 * and enabling with a subset of bits set must only W1C those set bits
+	 * without toggling unset bits to 1.
+	 */
+	f->cfg->rw1cs_xor = true;
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x0\n", 4), 4);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_STATUS, 0);
+	writes_before = f->cfg->write_count;
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x7\n", 4), 4);
+	KUNIT_EXPECT_EQ(test, f->cfg->write_count, writes_before + 1);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_STATUS),
+			0U);
+
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x0\n", 4), 4);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_STATUS,
+			 PCI_ERR_ROOT_COR_RCV);
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x1\n", 4), 4);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_STATUS),
+			0U);
+	f->cfg->rw1cs_xor = false;
+
+	/*
+	 * 0x1 -> 0x3 (NONFATAL_EN from both-uncor-off): clears NONFATAL +
+	 * shared uncor bits while preserving COR, still-disabled FATAL_RCV,
+	 * and SFW bits [10:9].
+	 */
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_STATUS,
+			 all_root_sts);
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x3\n", 4), 4);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_STATUS),
+			PCI_ERR_ROOT_COR_RCV | PCI_ERR_ROOT_MULTI_COR_RCV |
+			PCI_ERR_ROOT_FATAL_RCV | BIT(9) | BIT(10));
+
+	/*
+	 * 0x0 -> 0x2 (NONFATAL_EN only): preserves COR, FATAL_RCV, and SFW;
+	 * when only FATAL is latched (NONFATAL_RCV == 0), performs 0 status
+	 * writes and leaves UNCOR_RCV | FATAL_RCV | FIRST_FATAL intact.
+	 */
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x0\n", 4), 4);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_STATUS,
+			 all_root_sts);
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x2\n", 4), 4);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_STATUS),
+			PCI_ERR_ROOT_COR_RCV | PCI_ERR_ROOT_MULTI_COR_RCV |
+			PCI_ERR_ROOT_FATAL_RCV | BIT(9) | BIT(10));
+
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x0\n", 4), 4);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_STATUS,
+			 PCI_ERR_ROOT_UNCOR_RCV | PCI_ERR_ROOT_FATAL_RCV |
+			 PCI_ERR_ROOT_FIRST_FATAL);
+	writes_before = f->cfg->write_count;
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x2\n", 4), 4);
+	KUNIT_EXPECT_EQ(test, f->cfg->write_count, writes_before + 1);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_STATUS),
+			PCI_ERR_ROOT_UNCOR_RCV | PCI_ERR_ROOT_FATAL_RCV |
+			PCI_ERR_ROOT_FIRST_FATAL);
+
+	/*
+	 * 0x0 -> 0x4 (FATAL_EN only): preserves COR, NONFATAL_RCV, and SFW;
+	 * when only NONFATAL is latched (FATAL_RCV == 0), performs 0 status
+	 * writes and leaves UNCOR_RCV | NONFATAL_RCV intact.
+	 */
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x0\n", 4), 4);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_STATUS,
+			 all_root_sts);
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x4\n", 4), 4);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_STATUS),
+			PCI_ERR_ROOT_COR_RCV | PCI_ERR_ROOT_MULTI_COR_RCV |
+			PCI_ERR_ROOT_NONFATAL_RCV | BIT(9) | BIT(10));
+
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x0\n", 4), 4);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_STATUS,
+			 PCI_ERR_ROOT_UNCOR_RCV | PCI_ERR_ROOT_NONFATAL_RCV);
+	writes_before = f->cfg->write_count;
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x4\n", 4), 4);
+	KUNIT_EXPECT_EQ(test, f->cfg->write_count, writes_before + 1);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_STATUS),
+			PCI_ERR_ROOT_UNCOR_RCV | PCI_ERR_ROOT_NONFATAL_RCV);
+
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x3\n", 4), 4);
+
+	/*
+	 * 0x3 -> 0x7 (FATAL_EN while NONFATAL_EN active): never W1C shared
+	 * uncorrectable status bits (avoids racing with live sibling aer_irq),
+	 * regardless of whether NONFATAL_RCV is 0 or 1.  Only ROOT_COMMAND is
+	 * written.
+	 */
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_STATUS,
+			 all_root_sts & ~PCI_ERR_ROOT_NONFATAL_RCV);
+	writes_before = f->cfg->write_count;
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x7\n", 4), 4);
+	KUNIT_EXPECT_EQ(test, f->cfg->write_count, writes_before + 1);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_STATUS),
+			all_root_sts & ~PCI_ERR_ROOT_NONFATAL_RCV);
+
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x3\n", 4), 4);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_STATUS,
+			 all_root_sts);
+	writes_before = f->cfg->write_count;
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x7\n", 4), 4);
+	KUNIT_EXPECT_EQ(test, f->cfg->write_count, writes_before + 1);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_STATUS),
+			all_root_sts);
+
+	/*
+	 * 0x5 -> 0x7 (NONFATAL_EN while FATAL_EN active): never W1C shared
+	 * uncorrectable status bits; only ROOT_COMMAND is written.
+	 */
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x5\n", 4), 4);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_STATUS,
+			 all_root_sts & ~PCI_ERR_ROOT_FATAL_RCV);
+	writes_before = f->cfg->write_count;
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x7\n", 4), 4);
+	KUNIT_EXPECT_EQ(test, f->cfg->write_count, writes_before + 1);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_STATUS),
+			all_root_sts & ~PCI_ERR_ROOT_FATAL_RCV);
+
+	/*
+	 * 0x4 -> 0x7 (COR_EN + NONFATAL_EN while FATAL_EN active): W1C-clears
+	 * COR_RCV | MULTI_COR_RCV only while preserving all uncor & SFW bits.
+	 */
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x4\n", 4), 4);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_STATUS,
+			 all_root_sts);
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x7\n", 4), 4);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_STATUS),
+			all_root_sts & ~(PCI_ERR_ROOT_COR_RCV |
+					 PCI_ERR_ROOT_MULTI_COR_RCV));
+
+	/*
+	 * While IRQ is temporarily disabled (mid-reset/suspend), store defers
+	 * the HW write until aer_enable_irq() re-arms the Root Port.
+	 */
+	pci_aer_test_disable_irq(f->pdev);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_COMMAND),
+			0x12340038U);
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x3\n", 4), 4);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_COMMAND),
+			0x12340038U);
+
+	/* Failed aer_enable_irq() on all-ones must not latch IRQ enabled */
+	f->cfg->all_ones = true;
+	pci_aer_test_enable_irq(f->pdev);
+	f->cfg->all_ones = false;
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x6\n", 4), 4);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_COMMAND),
+			0x12340038U);
+
+	pci_aer_test_enable_irq(f->pdev);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_COMMAND),
+			0x1234003eU);
+
+	/* Restore saved state after simulated reset preserves ECRC & root_cmd */
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_CAP, 0);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_COMMAND, 0);
+	pci_restore_aer_state(f->pdev);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg, TEST_AER_CAP + PCI_ERR_CAP),
+			PCI_ERR_CAP_ECRC_GENC | PCI_ERR_CAP_ECRC_GENE |
+			PCI_ERR_CAP_ECRC_CHKC | PCI_ERR_CAP_ECRC_CHKE |
+			BIT(10));
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_COMMAND),
+			0x1234003eU);
+
+	/* Snapshot enabled state (ROOT_COMMAND == 0x1234003eU) */
+	saved_enabled = store_saved_state_managed(test, f->pdev);
+
+	/*
+	 * Loading a pre-bind snapshot (ROOT_COMMAND[2:0] == 0) while IRQ is
+	 * bound & enabled preserves active root_err_cmd (0x6) and [31:3].
+	 */
+	KUNIT_ASSERT_EQ(test,
+			pci_load_and_free_saved_state(f->pdev,
+						      &saved_prebind->state),
+			0);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_COMMAND, 0);
+	pci_restore_aer_state(f->pdev);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_COMMAND),
+			0x1234003eU);
+
+	/*
+	 * Restoring an enabled snapshot while IRQ is disabled keeps [2:0] == 0
+	 * while still restoring [31:3].
+	 */
+	pci_aer_test_disable_irq(f->pdev);
+	KUNIT_ASSERT_EQ(test,
+			pci_load_saved_state(f->pdev, saved_enabled->state), 0);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_COMMAND, 0);
+	pci_restore_aer_state(f->pdev);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_COMMAND),
+			0x12340038U);
+
+	/*
+	 * Unbinding AER service prevents both aer_enable_irq() and restoring
+	 * an enabled snapshot from re-enabling HW interrupts, and rejects
+	 * subsequent root_error_command stores.
+	 */
+	pci_aer_test_set_irq_bound(f->pdev, false);
+	pci_aer_test_enable_irq(f->pdev);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_COMMAND),
+			0x12340038U);
+	KUNIT_ASSERT_EQ(test,
+			pci_load_and_free_saved_state(f->pdev,
+						      &saved_enabled->state),
+			0);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_COMMAND, 0);
+	pci_restore_aer_state(f->pdev);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_COMMAND),
+			0x12340038U);
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x7\n", 4),
+			-ENODEV);
+
+	/* Firmware-First Root Port restores PCI_ERR_ROOT_COMMAND verbatim */
+	ff = create_mock_dev(test, PCI_EXP_TYPE_ROOT_PORT, PCI_DEVFN(0, 0),
+			     true, false, false);
+	mock_cfg_set_u32(ff->cfg, TEST_AER_CAP + PCI_ERR_ROOT_COMMAND,
+			 0x1234003fU);
+	pci_aer_init(ff->pdev);
+	pci_save_aer_state(ff->pdev);
+	mock_cfg_set_u32(ff->cfg, TEST_AER_CAP + PCI_ERR_ROOT_COMMAND, 0);
+	pci_restore_aer_state(ff->pdev);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(ff->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_COMMAND),
+			0x1234003fU);
+}
+
+static int aer_test_pm_usage_count(struct device *dev)
+{
+#ifdef CONFIG_PM
+	return atomic_read(&dev->power.usage_count);
+#else
+	return 0;
+#endif
+}
+
+static void aer_sysfs_negative_paths_test(struct kunit *test)
+{
+	struct mock_pci_fixture *f;
+	struct device_attribute *da_um, *da_gen, *da_rc;
+	char *buf = alloc_sysfs_buf(test);
+	unsigned int writes_before;
+
+	aer_sysfs_skip_if_locked_down(test);
+
+	da_um = find_group_attr(&aer_attr_group, "uncorrectable_mask", NULL);
+	da_gen = find_group_attr(&aer_attr_group, "ecrc_gen_enable", NULL);
+	da_rc = find_group_attr(&aer_attr_group, "root_error_command", NULL);
+	KUNIT_ASSERT_NOT_NULL(test, da_um);
+	KUNIT_ASSERT_NOT_NULL(test, da_gen);
+	KUNIT_ASSERT_NOT_NULL(test, da_rc);
+
+	/* 1. RsvdP / out-of-range / malformed strings -> -EINVAL */
+	f = create_mock_dev(test, PCI_EXP_TYPE_ROOT_PORT, PCI_DEVFN(0, 0),
+			    true, true, false);
+	pci_aer_init(f->pdev);
+	pci_aer_test_set_irq_bound(f->pdev, true);
+	pci_aer_test_enable_irq(f->pdev);
+	writes_before = f->cfg->write_count;
+	KUNIT_EXPECT_EQ(test, da_um->store(&f->pdev->dev, da_um, "0x00000002\n", 11),
+			-EINVAL);
+	KUNIT_EXPECT_EQ(test, da_um->store(&f->pdev->dev, da_um, "0x00000800\n", 11),
+			-EINVAL);
+	KUNIT_EXPECT_EQ(test, da_um->store(&f->pdev->dev, da_um, "notanumber\n", 11),
+			-EINVAL);
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x8\n", 4),
+			-EINVAL);
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x100\n", 6),
+			-EINVAL);
+	KUNIT_EXPECT_EQ(test, f->cfg->write_count, writes_before);
+
+	/* 2. Surprise unplug (0xFFFFFFFF all-ones) -> -ENODEV, 0 writes */
+	f->cfg->all_ones = true;
+	KUNIT_EXPECT_EQ(test, da_um->show(&f->pdev->dev, da_um, buf), -ENODEV);
+	KUNIT_EXPECT_EQ(test, da_um->store(&f->pdev->dev, da_um, "0x0\n", 4),
+			-ENODEV);
+	KUNIT_EXPECT_EQ(test, f->cfg->write_count, writes_before);
+
+	/* 3. Firmware-First host -> -EACCES on store, 0 writes */
+	f = create_mock_dev(test, PCI_EXP_TYPE_ROOT_PORT, PCI_DEVFN(0, 0),
+			    true, false, false);
+	pci_aer_init(f->pdev);
+	writes_before = f->cfg->write_count;
+	KUNIT_EXPECT_EQ(test, da_um->store(&f->pdev->dev, da_um, "0x0\n", 4),
+			-EACCES);
+	KUNIT_EXPECT_EQ(test, f->cfg->write_count, writes_before);
+
+	/* 4. SR-IOV VF -> -EACCES on store, 0 writes */
+	f = create_mock_dev(test, PCI_EXP_TYPE_ENDPOINT, PCI_DEVFN(0, 1),
+			    true, true, true);
+	pci_aer_init(f->pdev);
+	writes_before = f->cfg->write_count;
+	KUNIT_EXPECT_EQ(test, da_um->store(&f->pdev->dev, da_um, "0x0\n", 4),
+			-EACCES);
+	KUNIT_EXPECT_EQ(test, f->cfg->write_count, writes_before);
+
+	/* 5. Endpoint without ECRC Gen Cap -> -EOPNOTSUPP */
+	f = create_mock_dev(test, PCI_EXP_TYPE_ENDPOINT, PCI_DEVFN(0, 0),
+			    true, true, false);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_CAP, 0);
+	pci_aer_init(f->pdev);
+	KUNIT_EXPECT_EQ(test, da_gen->store(&f->pdev->dev, da_gen, "1\n", 2),
+			-EOPNOTSUPP);
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x7\n", 4),
+			-EOPNOTSUPP);
+
+	/*
+	 * 6. Runtime PM state enforcement via aer_pm_runtime_get_active():
+	 *    - Pre-pm_runtime_enable() while RPM_ACTIVE in D0 (disable_depth > 0,
+	 *      last_status == RPM_INVALID -- exact pci_device_add() ->
+	 *      pci_bus_add_device() enumeration window) succeeds for both AER
+	 *      sysfs writes and pci_aer_mask_cor_error(), keeping usage_count
+	 *      balanced.
+	 *    - Pre-pm_runtime_enable() while RPM_SUSPENDED rejects sysfs writes
+	 *      with -EACCES (0 writes) and skips pci_aer_mask_cor_error().
+	 *    - Post-enable pm_runtime_disable() while RPM_ACTIVE in D0 succeeds.
+	 *    - Disabled runtime PM while RPM_ACTIVE in PCI_D3cold rejects with
+	 *      -EACCES (0 writes).
+	 *    - Disabled runtime PM while RPM_SUSPENDED (D0/D3hot/D3cold)
+	 *      rejects with -EACCES (0 writes, usage_count balanced).
+	 */
+	if (IS_ENABLED(CONFIG_PM)) {
+		struct mock_pci_fixture *pre_pm;
+		int usage_before;
+
+		pre_pm = create_mock_dev_raw(test, PCI_EXP_TYPE_ENDPOINT,
+					     PCI_DEVFN(0, 2), true, true,
+					     false, false);
+		pci_aer_init(pre_pm->pdev);
+		usage_before = aer_test_pm_usage_count(&pre_pm->pdev->dev);
+		writes_before = pre_pm->cfg->write_count;
+		KUNIT_EXPECT_EQ(test,
+				da_um->store(&pre_pm->pdev->dev, da_um,
+					     "0x4000\n", 7),
+				7);
+		KUNIT_EXPECT_EQ(test, pre_pm->cfg->write_count,
+				writes_before + 1);
+		KUNIT_EXPECT_EQ(test,
+				mock_cfg_get_u32(pre_pm->cfg,
+						 TEST_AER_CAP + PCI_ERR_UNCOR_MASK),
+				0x4001U);
+		KUNIT_EXPECT_EQ(test,
+				aer_test_pm_usage_count(&pre_pm->pdev->dev),
+				usage_before);
+
+		/* Early fixup quirk still succeeds pre-PM while RPM_ACTIVE */
+		writes_before = pre_pm->cfg->write_count;
+		pci_aer_mask_cor_error(pre_pm->pdev, PCI_ERR_COR_REP_TIMER);
+		KUNIT_EXPECT_EQ(test, pre_pm->cfg->write_count,
+				writes_before + 1);
+		KUNIT_EXPECT_NE(test,
+				mock_cfg_get_u32(pre_pm->cfg,
+						 TEST_AER_CAP + PCI_ERR_COR_MASK) &
+				PCI_ERR_COR_REP_TIMER,
+				0U);
+		KUNIT_EXPECT_EQ(test,
+				aer_test_pm_usage_count(&pre_pm->pdev->dev),
+				usage_before);
+
+		/* Pre-enable RPM_SUSPENDED -> -EACCES, 0 writes */
+		pm_runtime_set_suspended(&pre_pm->pdev->dev);
+		writes_before = pre_pm->cfg->write_count;
+		KUNIT_EXPECT_EQ(test,
+				da_um->store(&pre_pm->pdev->dev, da_um,
+					     "0x0\n", 4),
+				-EACCES);
+		pci_aer_mask_cor_error(pre_pm->pdev, PCI_ERR_COR_BAD_TLP);
+		KUNIT_EXPECT_EQ(test, pre_pm->cfg->write_count, writes_before);
+		KUNIT_EXPECT_EQ(test,
+				aer_test_pm_usage_count(&pre_pm->pdev->dev),
+				usage_before);
+
+		/* Post-enable pm_runtime_disable() while active in D0 */
+		pm_runtime_disable(&f->pdev->dev);
+		usage_before = aer_test_pm_usage_count(&f->pdev->dev);
+		writes_before = f->cfg->write_count;
+		KUNIT_EXPECT_EQ(test,
+				da_um->store(&f->pdev->dev, da_um, "0x0\n", 4),
+				4);
+		KUNIT_EXPECT_EQ(test, f->cfg->write_count, writes_before + 1);
+		KUNIT_EXPECT_EQ(test,
+				aer_test_pm_usage_count(&f->pdev->dev),
+				usage_before);
+
+		/* Disabled runtime PM while RPM_ACTIVE in PCI_D3cold -> -EACCES */
+		f->pdev->current_state = PCI_D3cold;
+		writes_before = f->cfg->write_count;
+		KUNIT_EXPECT_EQ(test,
+				da_um->store(&f->pdev->dev, da_um, "0x0\n", 4),
+				-EACCES);
+		pci_aer_mask_cor_error(f->pdev, PCI_ERR_COR_BAD_TLP);
+		KUNIT_EXPECT_EQ(test, f->cfg->write_count, writes_before);
+		KUNIT_EXPECT_EQ(test,
+				aer_test_pm_usage_count(&f->pdev->dev),
+				usage_before);
+		f->pdev->current_state = PCI_D0;
+
+		/* Disabled runtime PM while RPM_SUSPENDED -> -EACCES, 0 writes */
+		pm_runtime_set_suspended(&f->pdev->dev);
+		writes_before = f->cfg->write_count;
+		KUNIT_EXPECT_EQ(test,
+				da_um->store(&f->pdev->dev, da_um, "0x0\n", 4),
+				-EACCES);
+		f->pdev->current_state = PCI_D3hot;
+		KUNIT_EXPECT_EQ(test,
+				da_um->store(&f->pdev->dev, da_um, "0x0\n", 4),
+				-EACCES);
+		f->pdev->current_state = PCI_D3cold;
+		KUNIT_EXPECT_EQ(test,
+				da_um->store(&f->pdev->dev, da_um, "0x0\n", 4),
+				-EACCES);
+		pci_aer_mask_cor_error(f->pdev, PCI_ERR_COR_BAD_TLP);
+		KUNIT_EXPECT_EQ(test, f->cfg->write_count, writes_before);
+		KUNIT_EXPECT_EQ(test,
+				aer_test_pm_usage_count(&f->pdev->dev),
+				usage_before);
+		f->pdev->current_state = PCI_D3hot;
+		/*
+		 * Enable runtime PM while RPM_SUSPENDED so any unintended
+		 * wakeup during D3hot read-only sysfs access or disconnected
+		 * access would actually transition out of RPM_SUSPENDED.
+		 */
+		pm_runtime_enable(&f->pdev->dev);
+		KUNIT_EXPECT_GT(test, da_um->show(&f->pdev->dev, da_um, buf), 0);
+		KUNIT_EXPECT_TRUE(test, pm_runtime_status_suspended(&f->pdev->dev));
+		/* Disconnected while suspended -> -ENODEV before runtime PM */
+		f->pdev->error_state = pci_channel_io_perm_failure;
+		KUNIT_EXPECT_EQ(test,
+				da_um->store(&f->pdev->dev, da_um, "0x0\n", 4),
+				-ENODEV);
+		KUNIT_EXPECT_EQ(test,
+				da_um->show(&f->pdev->dev, da_um, buf),
+				-ENODEV);
+		KUNIT_EXPECT_TRUE(test, pm_runtime_status_suspended(&f->pdev->dev));
+		KUNIT_EXPECT_EQ(test, f->cfg->write_count, writes_before);
+
+		f->pdev->error_state = pci_channel_io_normal;
+		f->pdev->current_state = PCI_D0;
+		pm_runtime_disable(&f->pdev->dev);
+		pm_runtime_set_active(&f->pdev->dev);
+		pm_runtime_enable(&f->pdev->dev);
+	}
+}
+
+static void aer_sysfs_irq_filtering_test(struct kunit *test)
+{
+	struct mock_pci_fixture *f, *ep;
+	struct device_attribute *da_rc;
+	const u32 all_root_sts = PCI_ERR_ROOT_COR_RCV |
+				 PCI_ERR_ROOT_MULTI_COR_RCV |
+				 PCI_ERR_ROOT_UNCOR_RCV |
+				 PCI_ERR_ROOT_MULTI_UNCOR_RCV |
+				 PCI_ERR_ROOT_FIRST_FATAL |
+				 PCI_ERR_ROOT_NONFATAL_RCV |
+				 PCI_ERR_ROOT_FATAL_RCV |
+				 BIT(9) | BIT(10);
+	const u32 err_src_id = 0x02000100U;
+	unsigned int reads_before, writes_before;
+	u32 queued_sts, queued_id, match_sts;
+	bool id_invalid, filter_sev;
+
+	aer_sysfs_skip_if_locked_down(test);
+
+	da_rc = find_group_attr(&aer_attr_group, "root_error_command", NULL);
+	KUNIT_ASSERT_NOT_NULL(test, da_rc);
+
+	f = create_mock_dev(test, PCI_EXP_TYPE_ROOT_PORT, PCI_DEVFN(0, 0),
+			    true, true, false);
+	pci_aer_init(f->pdev);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_ERR_SRC,
+			 err_src_id);
+
+	/* 1. IRQ disabled -> IRQ_NONE, 0 reads, status untouched */
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_STATUS,
+			 all_root_sts);
+	reads_before = f->cfg->read_count;
+	writes_before = f->cfg->write_count;
+	KUNIT_EXPECT_EQ(test,
+			pci_aer_test_irq(f->pdev, &queued_sts, &queued_id,
+					 &id_invalid, &filter_sev),
+			IRQ_NONE);
+	KUNIT_EXPECT_EQ(test, queued_sts, 0U);
+	KUNIT_EXPECT_EQ(test, f->cfg->read_count, reads_before);
+	KUNIT_EXPECT_EQ(test, f->cfg->write_count, writes_before);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_STATUS),
+			all_root_sts);
+
+	/* Bind & enable IRQ */
+	pci_aer_test_set_irq_bound(f->pdev, true);
+	pci_aer_test_enable_irq(f->pdev);
+
+	/* 2. root_error_command = 0x0 -> IRQ_NONE, 0 reads even on shared IRQ */
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x0\n", 4), 4);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_STATUS,
+			 all_root_sts);
+	reads_before = f->cfg->read_count;
+	writes_before = f->cfg->write_count;
+	KUNIT_EXPECT_EQ(test,
+			pci_aer_test_irq(f->pdev, &queued_sts, &queued_id,
+					 &id_invalid, &filter_sev),
+			IRQ_NONE);
+	KUNIT_EXPECT_EQ(test, queued_sts, 0U);
+	KUNIT_EXPECT_EQ(test, f->cfg->read_count, reads_before);
+	KUNIT_EXPECT_EQ(test, f->cfg->write_count, writes_before);
+
+	/* 3. root_error_command = 0x1 (COR only): lockless 1-read ignore */
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x1\n", 4), 4);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_STATUS,
+			 PCI_ERR_ROOT_UNCOR_RCV | PCI_ERR_ROOT_FATAL_RCV |
+			 PCI_ERR_ROOT_FIRST_FATAL | BIT(9));
+	reads_before = f->cfg->read_count;
+	writes_before = f->cfg->write_count;
+	KUNIT_EXPECT_EQ(test,
+			pci_aer_test_irq(f->pdev, &queued_sts, &queued_id,
+					 &id_invalid, &filter_sev),
+			IRQ_NONE);
+	KUNIT_EXPECT_EQ(test, queued_sts, 0U);
+	KUNIT_EXPECT_EQ(test, f->cfg->read_count, reads_before + 1);
+	KUNIT_EXPECT_EQ(test, f->cfg->write_count, writes_before);
+
+	/* 0x1 with COR + FATAL + SFW: consume & W1C COR only */
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_STATUS,
+			 all_root_sts);
+	KUNIT_EXPECT_EQ(test,
+			pci_aer_test_irq(f->pdev, &queued_sts, &queued_id,
+					 &id_invalid, &filter_sev),
+			IRQ_WAKE_THREAD);
+	KUNIT_EXPECT_EQ(test, queued_sts,
+			PCI_ERR_ROOT_COR_RCV | PCI_ERR_ROOT_MULTI_COR_RCV);
+	KUNIT_EXPECT_EQ(test, queued_id, err_src_id);
+	KUNIT_EXPECT_FALSE(test, id_invalid);
+	KUNIT_EXPECT_FALSE(test, filter_sev);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_STATUS),
+			all_root_sts & ~(PCI_ERR_ROOT_COR_RCV |
+					 PCI_ERR_ROOT_MULTI_COR_RCV));
+
+	/* 4. root_error_command = 0x2 (NONFATAL only): ignore FATAL-only */
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x2\n", 4), 4);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_STATUS,
+			 PCI_ERR_ROOT_UNCOR_RCV | PCI_ERR_ROOT_FATAL_RCV |
+			 PCI_ERR_ROOT_FIRST_FATAL);
+	writes_before = f->cfg->write_count;
+	KUNIT_EXPECT_EQ(test,
+			pci_aer_test_irq(f->pdev, &queued_sts, &queued_id,
+					 &id_invalid, &filter_sev),
+			IRQ_NONE);
+	KUNIT_EXPECT_EQ(test, queued_sts, 0U);
+	KUNIT_EXPECT_EQ(test, f->cfg->write_count, writes_before);
+
+	/* 0x2 with clean NONFATAL only: ERR_SRC is valid, severity filtered */
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_STATUS,
+			 PCI_ERR_ROOT_UNCOR_RCV | PCI_ERR_ROOT_NONFATAL_RCV);
+	KUNIT_EXPECT_EQ(test,
+			pci_aer_test_irq(f->pdev, &queued_sts, &queued_id,
+					 &id_invalid, &filter_sev),
+			IRQ_WAKE_THREAD);
+	KUNIT_EXPECT_EQ(test, queued_sts,
+			PCI_ERR_ROOT_UNCOR_RCV | PCI_ERR_ROOT_NONFATAL_RCV);
+	KUNIT_EXPECT_FALSE(test, id_invalid);
+	KUNIT_EXPECT_TRUE(test, filter_sev);
+
+	/*
+	 * 0x2 with both NONFATAL and FATAL latched (FIRST_FATAL=1): queue
+	 * NONFATAL only, invalidate ERR_SRC (belongs to disabled Fatal),
+	 * enable severity filtering, and preserve FATAL_RCV + COR + SFW bits.
+	 */
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_STATUS,
+			 all_root_sts);
+	KUNIT_EXPECT_EQ(test,
+			pci_aer_test_irq(f->pdev, &queued_sts, &queued_id,
+					 &id_invalid, &filter_sev),
+			IRQ_WAKE_THREAD);
+	KUNIT_EXPECT_EQ(test, queued_sts,
+			PCI_ERR_ROOT_UNCOR_RCV | PCI_ERR_ROOT_MULTI_UNCOR_RCV |
+			PCI_ERR_ROOT_NONFATAL_RCV);
+	KUNIT_EXPECT_TRUE(test, id_invalid);
+	KUNIT_EXPECT_TRUE(test, filter_sev);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_STATUS),
+			PCI_ERR_ROOT_COR_RCV | PCI_ERR_ROOT_MULTI_COR_RCV |
+			PCI_ERR_ROOT_FATAL_RCV | BIT(9) | BIT(10));
+
+	/*
+	 * Enabling FATAL (0x2 -> 0x6) drains lingering FATAL_RCV even though
+	 * UNCOR_RCV was already cleared: marks uncor_id_invalid, sets
+	 * MULTI_UNCOR_RCV so source scanning walks the hierarchy cleanly, and
+	 * keeps severity filtering active because only Fatal is being drained.
+	 */
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x6\n", 4), 4);
+	KUNIT_EXPECT_EQ(test,
+			pci_aer_test_irq(f->pdev, &queued_sts, &queued_id,
+					 &id_invalid, &filter_sev),
+			IRQ_WAKE_THREAD);
+	KUNIT_EXPECT_EQ(test, queued_sts,
+			PCI_ERR_ROOT_UNCOR_RCV | PCI_ERR_ROOT_MULTI_UNCOR_RCV |
+			PCI_ERR_ROOT_FATAL_RCV);
+	KUNIT_EXPECT_TRUE(test, id_invalid);
+	KUNIT_EXPECT_TRUE(test, filter_sev);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_STATUS),
+			PCI_ERR_ROOT_COR_RCV | PCI_ERR_ROOT_MULTI_COR_RCV |
+			BIT(9) | BIT(10));
+
+	/*
+	 * 0x2 -> 0x6 with lingering FATAL_RCV=1 plus a fresh NONFATAL arriving
+	 * (UNCOR_RCV=1, NONFATAL_RCV=1, MULTI_UNCOR_RCV=0, FIRST_FATAL=0):
+	 * nf_active && fatal_active must force MULTI_UNCOR_RCV so Fatal source
+	 * is never dropped behind the fresh Non-Fatal source ID.
+	 */
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_STATUS,
+			 PCI_ERR_ROOT_UNCOR_RCV | PCI_ERR_ROOT_NONFATAL_RCV |
+			 PCI_ERR_ROOT_FATAL_RCV);
+	KUNIT_EXPECT_EQ(test,
+			pci_aer_test_irq(f->pdev, &queued_sts, &queued_id,
+					 &id_invalid, &filter_sev),
+			IRQ_WAKE_THREAD);
+	KUNIT_EXPECT_EQ(test, queued_sts,
+			PCI_ERR_ROOT_UNCOR_RCV | PCI_ERR_ROOT_MULTI_UNCOR_RCV |
+			PCI_ERR_ROOT_NONFATAL_RCV | PCI_ERR_ROOT_FATAL_RCV);
+	KUNIT_EXPECT_FALSE(test, id_invalid);
+	KUNIT_EXPECT_FALSE(test, filter_sev);
+
+	/* 5. root_error_command = 0x4 (FATAL only): ignore NONFATAL-only */
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x4\n", 4), 4);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_STATUS,
+			 PCI_ERR_ROOT_UNCOR_RCV | PCI_ERR_ROOT_NONFATAL_RCV);
+	writes_before = f->cfg->write_count;
+	KUNIT_EXPECT_EQ(test,
+			pci_aer_test_irq(f->pdev, &queued_sts, &queued_id,
+					 &id_invalid, &filter_sev),
+			IRQ_NONE);
+	KUNIT_EXPECT_EQ(test, queued_sts, 0U);
+	KUNIT_EXPECT_EQ(test, f->cfg->write_count, writes_before);
+
+	/* 0x4 with FIRST_FATAL=0 (ERR_SRC belongs to disabled Non-Fatal) */
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_STATUS,
+			 PCI_ERR_ROOT_UNCOR_RCV | PCI_ERR_ROOT_MULTI_UNCOR_RCV |
+			 PCI_ERR_ROOT_NONFATAL_RCV | PCI_ERR_ROOT_FATAL_RCV);
+	KUNIT_EXPECT_EQ(test,
+			pci_aer_test_irq(f->pdev, &queued_sts, &queued_id,
+					 &id_invalid, &filter_sev),
+			IRQ_WAKE_THREAD);
+	KUNIT_EXPECT_EQ(test, queued_sts,
+			PCI_ERR_ROOT_UNCOR_RCV | PCI_ERR_ROOT_MULTI_UNCOR_RCV |
+			PCI_ERR_ROOT_FATAL_RCV);
+	KUNIT_EXPECT_TRUE(test, id_invalid);
+	KUNIT_EXPECT_TRUE(test, filter_sev);
+
+	/* 0x4 with FIRST_FATAL=1: ERR_SRC is valid, NONFATAL_RCV preserved */
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_STATUS,
+			 all_root_sts);
+	KUNIT_EXPECT_EQ(test,
+			pci_aer_test_irq(f->pdev, &queued_sts, &queued_id,
+					 &id_invalid, &filter_sev),
+			IRQ_WAKE_THREAD);
+	KUNIT_EXPECT_EQ(test, queued_sts,
+			PCI_ERR_ROOT_UNCOR_RCV | PCI_ERR_ROOT_MULTI_UNCOR_RCV |
+			PCI_ERR_ROOT_FIRST_FATAL | PCI_ERR_ROOT_FATAL_RCV);
+	KUNIT_EXPECT_FALSE(test, id_invalid);
+	KUNIT_EXPECT_TRUE(test, filter_sev);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_STATUS),
+			PCI_ERR_ROOT_COR_RCV | PCI_ERR_ROOT_MULTI_COR_RCV |
+			PCI_ERR_ROOT_NONFATAL_RCV | BIT(9) | BIT(10));
+
+	/* 6. root_error_command = 0x7: SFW-only ignored, single status read */
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x7\n", 4), 4);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_STATUS,
+			 BIT(9) | BIT(10));
+	reads_before = f->cfg->read_count;
+	writes_before = f->cfg->write_count;
+	KUNIT_EXPECT_EQ(test,
+			pci_aer_test_irq(f->pdev, &queued_sts, &queued_id,
+					 &id_invalid, &filter_sev),
+			IRQ_NONE);
+	KUNIT_EXPECT_EQ(test, f->cfg->read_count, reads_before + 1);
+	KUNIT_EXPECT_EQ(test, f->cfg->write_count, writes_before);
+
+	/*
+	 * Default 0x7 normal single-class uncorrectable interrupts must NOT
+	 * enable filter_uncor_severity (preserving default/aer_inject behavior)
+	 * and re-read PCI_ERR_ROOT_STATUS under irq_lock (3 reads total:
+	 * lockless ROOT_STATUS pre-read + locked ROOT_STATUS re-read +
+	 * ROOT_ERR_SRC).
+	 */
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_STATUS,
+			 PCI_ERR_ROOT_UNCOR_RCV | PCI_ERR_ROOT_NONFATAL_RCV);
+	reads_before = f->cfg->read_count;
+	KUNIT_EXPECT_EQ(test,
+			pci_aer_test_irq(f->pdev, &queued_sts, &queued_id,
+					 &id_invalid, &filter_sev),
+			IRQ_WAKE_THREAD);
+	KUNIT_EXPECT_EQ(test, f->cfg->read_count, reads_before + 3);
+	KUNIT_EXPECT_FALSE(test, id_invalid);
+	KUNIT_EXPECT_FALSE(test, filter_sev);
+
+	/*
+	 * Default 0x7 with UNCOR_RCV | FATAL_RCV and FIRST_FATAL=0 must keep
+	 * ERR_SRC valid (no forced MULTI_UNCOR_RCV fallback) and unfiltered.
+	 */
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_STATUS,
+			 PCI_ERR_ROOT_UNCOR_RCV | PCI_ERR_ROOT_FATAL_RCV);
+	KUNIT_EXPECT_EQ(test,
+			pci_aer_test_irq(f->pdev, &queued_sts, &queued_id,
+					 &id_invalid, &filter_sev),
+			IRQ_WAKE_THREAD);
+	KUNIT_EXPECT_EQ(test, queued_sts,
+			PCI_ERR_ROOT_UNCOR_RCV | PCI_ERR_ROOT_FATAL_RCV);
+	KUNIT_EXPECT_FALSE(test, id_invalid);
+	KUNIT_EXPECT_FALSE(test, filter_sev);
+
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_STATUS,
+			 PCI_ERR_ROOT_UNCOR_RCV | PCI_ERR_ROOT_FATAL_RCV |
+			 PCI_ERR_ROOT_FIRST_FATAL);
+	KUNIT_EXPECT_EQ(test,
+			pci_aer_test_irq(f->pdev, &queued_sts, &queued_id,
+					 &id_invalid, &filter_sev),
+			IRQ_WAKE_THREAD);
+	KUNIT_EXPECT_FALSE(test, id_invalid);
+	KUNIT_EXPECT_FALSE(test, filter_sev);
+
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_STATUS,
+			 all_root_sts);
+	reads_before = f->cfg->read_count;
+	KUNIT_EXPECT_EQ(test,
+			pci_aer_test_irq(f->pdev, &queued_sts, &queued_id,
+					 &id_invalid, &filter_sev),
+			IRQ_WAKE_THREAD);
+	KUNIT_EXPECT_EQ(test, f->cfg->read_count, reads_before + 3);
+	KUNIT_EXPECT_EQ(test, queued_sts, all_root_sts & ~(BIT(9) | BIT(10)));
+	KUNIT_EXPECT_FALSE(test, id_invalid);
+	KUNIT_EXPECT_FALSE(test, filter_sev);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_STATUS),
+			BIT(9) | BIT(10));
+
+	/* 7. Surprise unplug (all-ones) -> IRQ_NONE, 0 writes */
+	f->cfg->all_ones = true;
+	writes_before = f->cfg->write_count;
+	KUNIT_EXPECT_EQ(test,
+			pci_aer_test_irq(f->pdev, &queued_sts, &queued_id,
+					 &id_invalid, &filter_sev),
+			IRQ_NONE);
+	KUNIT_EXPECT_EQ(test, queued_sts, 0U);
+	KUNIT_EXPECT_EQ(test, f->cfg->write_count, writes_before);
+	f->cfg->all_ones = false;
+
+	/*
+	 * 8. Source discovery & severity filtering (is_error_source() and
+	 *    aer_get_device_error_info()):
+	 *    - Stale ERR_SRC ID with id_valid=false must not match a clean EP.
+	 *    - Half-enabled filter_severity=true skips disabled-severity bits
+	 *      and masks info->status to the enabled severity only.
+	 */
+	ep = create_mock_dev(test, PCI_EXP_TYPE_ENDPOINT, PCI_DEVFN(1, 0),
+			     true, true, false);
+	pci_aer_init(ep->pdev);
+	mock_cfg_set_u16(ep->cfg, TEST_EXP_CAP + PCI_EXP_DEVCTL,
+			 PCI_EXP_AER_FLAGS);
+	mock_cfg_set_u32(ep->cfg, TEST_AER_CAP + PCI_ERR_UNCOR_MASK, 0);
+	mock_cfg_set_u32(ep->cfg, TEST_AER_CAP + PCI_ERR_UNCOR_SEVER,
+			 PCI_ERR_UNC_DLP);
+	mock_cfg_set_u32(ep->cfg, TEST_AER_CAP + PCI_ERR_UNCOR_STATUS, 0);
+
+	/* Clean EP matching stale ERR_SRC ID with id_valid=false -> ignored */
+	KUNIT_EXPECT_FALSE(test,
+			   pci_aer_test_match_device(ep->pdev,
+						     pci_dev_id(ep->pdev),
+						     AER_FATAL, false, true,
+						     false, &match_sts));
+
+	/* EP with disabled Fatal only under AER_NONFATAL + filter -> ignored */
+	mock_cfg_set_u32(ep->cfg, TEST_AER_CAP + PCI_ERR_UNCOR_STATUS,
+			 PCI_ERR_UNC_DLP);
+	KUNIT_EXPECT_FALSE(test,
+			   pci_aer_test_match_device(ep->pdev, 0, AER_NONFATAL,
+						     false, true, true,
+						     &match_sts));
+
+	/* EP with disabled Non-Fatal only under AER_FATAL + filter -> ignored */
+	mock_cfg_set_u32(ep->cfg, TEST_AER_CAP + PCI_ERR_UNCOR_STATUS,
+			 PCI_ERR_UNC_UNSUP);
+	KUNIT_EXPECT_FALSE(test,
+			   pci_aer_test_match_device(ep->pdev, 0, AER_FATAL,
+						     false, true, true,
+						     &match_sts));
+
+	/*
+	 * EP with DLP (Fatal), UNSUP (Non-Fatal), and masked MALF_TLP:
+	 * filter keeps UNSUP plus the masked bit in info->status for logging
+	 * while excluding disabled-severity DLP.
+	 */
+	mock_cfg_set_u32(ep->cfg, TEST_AER_CAP + PCI_ERR_UNCOR_MASK,
+			 PCI_ERR_UNC_MALF_TLP);
+	mock_cfg_set_u32(ep->cfg, TEST_AER_CAP + PCI_ERR_UNCOR_STATUS,
+			 PCI_ERR_UNC_DLP | PCI_ERR_UNC_UNSUP |
+			 PCI_ERR_UNC_MALF_TLP);
+	KUNIT_EXPECT_TRUE(test,
+			  pci_aer_test_match_device(ep->pdev, 0, AER_NONFATAL,
+						    false, true, true,
+						    &match_sts));
+	KUNIT_EXPECT_EQ(test, match_sts,
+			PCI_ERR_UNC_UNSUP | PCI_ERR_UNC_MALF_TLP);
+	mock_cfg_set_u32(ep->cfg, TEST_AER_CAP + PCI_ERR_UNCOR_MASK, 0);
+	mock_cfg_set_u32(ep->cfg, TEST_AER_CAP + PCI_ERR_UNCOR_STATUS,
+			 PCI_ERR_UNC_DLP | PCI_ERR_UNC_UNSUP);
+
+	/* Without severity filtering (both classes enabled): all bits kept */
+	KUNIT_EXPECT_TRUE(test,
+			  pci_aer_test_match_device(ep->pdev, 0, AER_NONFATAL,
+						    false, true, false,
+						    &match_sts));
+	KUNIT_EXPECT_EQ(test, match_sts, PCI_ERR_UNC_DLP | PCI_ERR_UNC_UNSUP);
+
+	/* Root Port with both DLP (Fatal) & UNSUP (Non-Fatal) under AER_FATAL */
+	mock_cfg_set_u16(f->cfg, TEST_EXP_CAP + PCI_EXP_DEVCTL,
+			 PCI_EXP_AER_FLAGS);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_UNCOR_MASK, 0);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_UNCOR_SEVER,
+			 PCI_ERR_UNC_DLP);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_UNCOR_STATUS,
+			 PCI_ERR_UNC_DLP | PCI_ERR_UNC_UNSUP);
+	KUNIT_EXPECT_TRUE(test,
+			  pci_aer_test_match_device(f->pdev, 0, AER_FATAL,
+						    false, true, true,
+						    &match_sts));
+	KUNIT_EXPECT_EQ(test, match_sts, PCI_ERR_UNC_DLP);
+
+	/*
+	 * 9. Recovery status clearing (aer_root_reset() and
+	 *    pcie_do_recovery()): atomically clear enabled Root Error Status
+	 *    bits and re-enable Root Error Command while preserving disabled
+	 *    error-class latches and SFW bits [10:9].
+	 */
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x4\n", 4), 4);
+	pci_aer_test_disable_irq(f->pdev);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_STATUS,
+			 all_root_sts);
+	pci_aer_test_clear_and_enable_irq(f->pdev);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_STATUS),
+			PCI_ERR_ROOT_COR_RCV | PCI_ERR_ROOT_MULTI_COR_RCV |
+			PCI_ERR_ROOT_NONFATAL_RCV | BIT(9) | BIT(10));
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_COMMAND) &
+			0x7U,
+			0x4U);
+
+	/*
+	 * Deferred root_error_command update (0x4 -> 0x5) while IRQ is
+	 * disabled: atomic clear-and-enable clears BOTH COR and FATAL latches
+	 * before arming 0x5 in PCI_ERR_ROOT_COMMAND.
+	 */
+	pci_aer_test_disable_irq(f->pdev);
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x5\n", 4), 4);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_STATUS,
+			 all_root_sts);
+	pci_aer_test_clear_and_enable_irq(f->pdev);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_STATUS),
+			PCI_ERR_ROOT_NONFATAL_RCV | BIT(9) | BIT(10));
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_COMMAND) &
+			0x7U,
+			0x5U);
+
+	/* XOR RW1CS mode with only disabled/SFW bits set: 0 ROOT_STATUS writes */
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x4\n", 4), 4);
+	pci_aer_test_disable_irq(f->pdev);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_STATUS,
+			 PCI_ERR_ROOT_COR_RCV | PCI_ERR_ROOT_MULTI_COR_RCV |
+			 PCI_ERR_ROOT_NONFATAL_RCV | BIT(9) | BIT(10));
+	f->cfg->rw1cs_xor = true;
+	writes_before = f->cfg->write_count;
+	pci_aer_test_clear_and_enable_irq(f->pdev);
+	/* Only PCI_ERR_ROOT_COMMAND is written */
+	KUNIT_EXPECT_EQ(test, f->cfg->write_count, writes_before + 1);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_STATUS),
+			PCI_ERR_ROOT_COR_RCV | PCI_ERR_ROOT_MULTI_COR_RCV |
+			PCI_ERR_ROOT_NONFATAL_RCV | BIT(9) | BIT(10));
+	f->cfg->rw1cs_xor = false;
+
+	/* Non-Fatal-only (0x2) preserves COR, FATAL_RCV, and SFW [10:9] */
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x2\n", 4), 4);
+	pci_aer_test_disable_irq(f->pdev);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_STATUS,
+			 all_root_sts);
+	pci_aer_test_clear_and_enable_irq(f->pdev);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_STATUS),
+			PCI_ERR_ROOT_COR_RCV | PCI_ERR_ROOT_MULTI_COR_RCV |
+			PCI_ERR_ROOT_FATAL_RCV | BIT(9) | BIT(10));
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_COMMAND) &
+			0x7U,
+			0x2U);
+
+	/* Default 0x7 clears [6:0] while still preserving SFW bits [10:9] */
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x7\n", 4), 4);
+	pci_aer_test_disable_irq(f->pdev);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_STATUS,
+			 all_root_sts);
+	pci_aer_test_clear_and_enable_irq(f->pdev);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_STATUS),
+			BIT(9) | BIT(10));
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_COMMAND) &
+			0x7U,
+			0x7U);
+
+	/*
+	 * pci_aer_raw_clear_status() filters PCI_ERR_ROOT_STATUS against
+	 * root_err_cmd (preserving disabled error classes & SFW [10:9]), skips
+	 * writes when no enabled status bits are set (XOR RW1CS safe), and
+	 * skips writes on all-ones surprise unplug reads.
+	 */
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x2\n", 4), 4);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_COR_STATUS, 0);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_UNCOR_STATUS, 0);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_STATUS,
+			 all_root_sts);
+	KUNIT_EXPECT_EQ(test, pci_aer_raw_clear_status(f->pdev), 0);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_STATUS),
+			PCI_ERR_ROOT_COR_RCV | PCI_ERR_ROOT_MULTI_COR_RCV |
+			PCI_ERR_ROOT_FATAL_RCV | BIT(9) | BIT(10));
+
+	f->cfg->rw1cs_xor = true;
+	writes_before = f->cfg->write_count;
+	KUNIT_EXPECT_EQ(test, pci_aer_raw_clear_status(f->pdev), 0);
+	KUNIT_EXPECT_EQ(test, f->cfg->write_count, writes_before);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_STATUS),
+			PCI_ERR_ROOT_COR_RCV | PCI_ERR_ROOT_MULTI_COR_RCV |
+			PCI_ERR_ROOT_FATAL_RCV | BIT(9) | BIT(10));
+	f->cfg->rw1cs_xor = false;
+
+	f->cfg->all_ones = true;
+	writes_before = f->cfg->write_count;
+	KUNIT_EXPECT_EQ(test, pci_aer_raw_clear_status(f->pdev), 0);
+	KUNIT_EXPECT_EQ(test, f->cfg->write_count, writes_before);
+	f->cfg->all_ones = false;
+
+	/*
+	 * aer_disable_rootport() (via aer_disable_and_clear_irq()) atomically
+	 * disables Root Error Command [2:0] and filters PCI_ERR_ROOT_STATUS
+	 * against root_err_cmd, preserving disabled error classes & SFW [10:9]
+	 * and skipping writes in XOR RW1CS or surprise-unplug all-ones modes.
+	 */
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x4\n", 4), 4);
+	mock_cfg_set_u32(f->cfg, TEST_AER_CAP + PCI_ERR_ROOT_STATUS,
+			 all_root_sts);
+	pci_aer_test_disable_and_clear_irq(f->pdev);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_COMMAND) &
+			0x7U,
+			0U);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_STATUS),
+			PCI_ERR_ROOT_COR_RCV | PCI_ERR_ROOT_MULTI_COR_RCV |
+			PCI_ERR_ROOT_NONFATAL_RCV | BIT(9) | BIT(10));
+
+	f->cfg->rw1cs_xor = true;
+	writes_before = f->cfg->write_count;
+	pci_aer_test_disable_and_clear_irq(f->pdev);
+	/* Only PCI_ERR_ROOT_COMMAND is written */
+	KUNIT_EXPECT_EQ(test, f->cfg->write_count, writes_before + 1);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(f->cfg,
+					 TEST_AER_CAP + PCI_ERR_ROOT_STATUS),
+			PCI_ERR_ROOT_COR_RCV | PCI_ERR_ROOT_MULTI_COR_RCV |
+			PCI_ERR_ROOT_NONFATAL_RCV | BIT(9) | BIT(10));
+	f->cfg->rw1cs_xor = false;
+
+	f->cfg->all_ones = true;
+	writes_before = f->cfg->write_count;
+	pci_aer_test_disable_and_clear_irq(f->pdev);
+	KUNIT_EXPECT_EQ(test, f->cfg->write_count, writes_before);
+	f->cfg->all_ones = false;
+
+	pci_aer_test_clear_and_enable_irq(f->pdev);
+
+	/* Attach ep below f->pdev so pci_aer_root_err_cmd(ep) finds RP */
+	ep->bus->parent = f->bus;
+	ep->bus->self = f->pdev;
+
+	/* Fatal-only (0x4): Fatal recovery preserves NFED, Non-Fatal URD, UNSUP */
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x4\n", 4), 4);
+	KUNIT_EXPECT_EQ(test, pci_aer_root_err_cmd(f->pdev), 0x4U);
+	KUNIT_EXPECT_EQ(test, pci_aer_root_err_cmd(ep->pdev), 0x4U);
+	mock_cfg_set_u16(ep->cfg, TEST_EXP_CAP + PCI_EXP_DEVSTA,
+			 PCI_EXP_DEVSTA_CED | PCI_EXP_DEVSTA_NFED |
+			 PCI_EXP_DEVSTA_FED | PCI_EXP_DEVSTA_URD);
+	mock_cfg_set_u32(ep->cfg, TEST_AER_CAP + PCI_ERR_UNCOR_SEVER,
+			 PCI_ERR_UNC_DLP);
+	mock_cfg_set_u32(ep->cfg, TEST_AER_CAP + PCI_ERR_UNCOR_STATUS,
+			 PCI_ERR_UNC_DLP | PCI_ERR_UNC_UNSUP);
+	pci_aer_test_clear_recovery_status(ep->pdev, true, true);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u16(ep->cfg,
+					 TEST_EXP_CAP + PCI_EXP_DEVSTA),
+			(u16)(PCI_EXP_DEVSTA_CED | PCI_EXP_DEVSTA_NFED |
+			      PCI_EXP_DEVSTA_URD));
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(ep->cfg,
+					 TEST_AER_CAP + PCI_ERR_UNCOR_STATUS),
+			PCI_ERR_UNC_UNSUP);
+
+	/* Fatal-only (0x4) with UR configured as Fatal: clears FED | URD */
+	mock_cfg_set_u16(ep->cfg, TEST_EXP_CAP + PCI_EXP_DEVSTA,
+			 PCI_EXP_DEVSTA_CED | PCI_EXP_DEVSTA_NFED |
+			 PCI_EXP_DEVSTA_FED | PCI_EXP_DEVSTA_URD);
+	mock_cfg_set_u32(ep->cfg, TEST_AER_CAP + PCI_ERR_UNCOR_SEVER,
+			 PCI_ERR_UNC_DLP | PCI_ERR_UNC_UNSUP);
+	mock_cfg_set_u32(ep->cfg, TEST_AER_CAP + PCI_ERR_UNCOR_STATUS,
+			 PCI_ERR_UNC_DLP | PCI_ERR_UNC_UNSUP);
+	pci_aer_test_clear_recovery_status(ep->pdev, true, true);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u16(ep->cfg,
+					 TEST_EXP_CAP + PCI_EXP_DEVSTA),
+			(u16)(PCI_EXP_DEVSTA_CED | PCI_EXP_DEVSTA_NFED));
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(ep->cfg,
+					 TEST_AER_CAP + PCI_ERR_UNCOR_STATUS),
+			0U);
+
+	/* Non-Fatal-only (0x2): NF failed recovery preserves FED and Fatal DLP */
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x2\n", 4), 4);
+	mock_cfg_set_u16(ep->cfg, TEST_EXP_CAP + PCI_EXP_DEVSTA,
+			 PCI_EXP_DEVSTA_CED | PCI_EXP_DEVSTA_NFED |
+			 PCI_EXP_DEVSTA_FED | PCI_EXP_DEVSTA_URD);
+	mock_cfg_set_u32(ep->cfg, TEST_AER_CAP + PCI_ERR_UNCOR_SEVER,
+			 PCI_ERR_UNC_DLP);
+	mock_cfg_set_u32(ep->cfg, TEST_AER_CAP + PCI_ERR_UNCOR_STATUS,
+			 PCI_ERR_UNC_DLP | PCI_ERR_UNC_UNSUP);
+	pci_aer_test_clear_recovery_status(ep->pdev, false, true);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u16(ep->cfg,
+					 TEST_EXP_CAP + PCI_EXP_DEVSTA),
+			(u16)(PCI_EXP_DEVSTA_CED | PCI_EXP_DEVSTA_FED));
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(ep->cfg,
+					 TEST_AER_CAP + PCI_ERR_UNCOR_STATUS),
+			PCI_ERR_UNC_DLP);
+
+	/* Default 0x7 clears NFED | FED | URD and both AER severities */
+	KUNIT_EXPECT_EQ(test, da_rc->store(&f->pdev->dev, da_rc, "0x7\n", 4), 4);
+	mock_cfg_set_u16(ep->cfg, TEST_EXP_CAP + PCI_EXP_DEVSTA,
+			 PCI_EXP_DEVSTA_CED | PCI_EXP_DEVSTA_NFED |
+			 PCI_EXP_DEVSTA_FED | PCI_EXP_DEVSTA_URD);
+	mock_cfg_set_u32(ep->cfg, TEST_AER_CAP + PCI_ERR_UNCOR_STATUS,
+			 PCI_ERR_UNC_DLP | PCI_ERR_UNC_UNSUP);
+	pci_aer_test_clear_recovery_status(ep->pdev, true, true);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u16(ep->cfg,
+					 TEST_EXP_CAP + PCI_EXP_DEVSTA),
+			(u16)PCI_EXP_DEVSTA_CED);
+	KUNIT_EXPECT_EQ(test,
+			mock_cfg_get_u32(ep->cfg,
+					 TEST_AER_CAP + PCI_ERR_UNCOR_STATUS),
+			0U);
+	ep->bus->self = NULL;
+	ep->bus->parent = NULL;
+
+	/* Verify pci_aer_root_err_cmd() on RCEC and associated RCiEP */
+	{
+		struct mock_pci_fixture *rcec, *rciep;
+
+		rcec = create_mock_dev(test, PCI_EXP_TYPE_RC_EC,
+				       PCI_DEVFN(2, 0), true, true, false);
+		rciep = create_mock_dev(test, PCI_EXP_TYPE_RC_END,
+					PCI_DEVFN(2, 1), true, true, false);
+		pci_aer_init(rcec->pdev);
+		pci_aer_init(rciep->pdev);
+		rciep->pdev->rcec = rcec->pdev;
+		pci_aer_test_set_irq_bound(rcec->pdev, true);
+		pci_aer_test_enable_irq(rcec->pdev);
+		KUNIT_EXPECT_EQ(test,
+				da_rc->store(&rcec->pdev->dev, da_rc,
+					     "0x2\n", 4),
+				4);
+		KUNIT_EXPECT_EQ(test, pci_aer_root_err_cmd(rcec->pdev), 0x2U);
+		KUNIT_EXPECT_EQ(test, pci_aer_root_err_cmd(rciep->pdev), 0x2U);
+		rciep->pdev->rcec = NULL;
+	}
+}
+
+static struct kunit_case aer_sysfs_test_cases[] = {
+	KUNIT_CASE(aer_sysfs_visibility_test),
+	KUNIT_CASE(aer_sysfs_masks_and_severity_test),
+	KUNIT_CASE(aer_sysfs_ecrc_and_root_cmd_test),
+	KUNIT_CASE(aer_sysfs_negative_paths_test),
+	KUNIT_CASE(aer_sysfs_irq_filtering_test),
+	{}
+};
+
+static int aer_sysfs_test_init(struct kunit *test)
+{
+	if (!pci_aer_available())
+		kunit_skip(test, "PCIe AER is unavailable");
+
+	return 0;
+}
+
+static struct kunit_suite aer_sysfs_test_suite = {
+	.name = "pci_aer_sysfs",
+	.init = aer_sysfs_test_init,
+	.test_cases = aer_sysfs_test_cases,
+};
+
+kunit_test_suite(aer_sysfs_test_suite);
+
+MODULE_DESCRIPTION("KUnit tests for PCIe AER configuration sysfs");
+MODULE_LICENSE("GPL");
diff --git a/drivers/pci/pcie/err.c b/drivers/pci/pcie/err.c
index 68a297637fed..7dcc519ff01c 100644
--- a/drivers/pci/pcie/err.c
+++ b/drivers/pci/pcie/err.c
@@ -252,6 +252,17 @@ static void pcie_clear_recovery_status(struct pci_dev *dev,
 		pci_aer_clear_fatal_status(dev);
 }
 
+#if IS_ENABLED(CONFIG_PCIE_AER_SYSFS_KUNIT_TEST)
+void pci_aer_test_clear_recovery_status(struct pci_dev *dev, bool frozen,
+					bool clear_fatal_aer)
+{
+	pcie_clear_recovery_status(dev,
+				   frozen ? pci_channel_io_frozen :
+					    pci_channel_io_normal,
+				   clear_fatal_aer);
+}
+#endif
+
 pci_ers_result_t pcie_do_recovery(struct pci_dev *dev,
 		pci_channel_state_t state,
 		pci_ers_result_t (*reset_subordinates)(struct pci_dev *pdev))
diff --git a/drivers/pci/pcie/portdrv.h b/drivers/pci/pcie/portdrv.h
index e1b6a8af6f71..35c7fd23d8d9 100644
--- a/drivers/pci/pcie/portdrv.h
+++ b/drivers/pci/pcie/portdrv.h
@@ -10,6 +10,7 @@
 #define _PORTDRV_H_
 
 #include <linux/compiler.h>
+#include <linux/irqreturn.h>
 
 /* Service Type */
 #define PCIE_PORT_SERVICE_PME_SHIFT	0	/* Power Management Event */
@@ -133,4 +134,21 @@ static inline bool is_aer_internal_error(struct aer_err_info *info) { return fal
 static inline void cxl_rch_handle_error(struct pci_dev *dev, struct aer_err_info *info) { }
 static inline void cxl_rch_enable_rcec(struct pci_dev *rcec) { }
 #endif /* CONFIG_CXL_RAS */
+
+#if IS_ENABLED(CONFIG_PCIE_AER_SYSFS_KUNIT_TEST)
+void pci_aer_test_set_irq_bound(struct pci_dev *pdev, bool bound);
+void pci_aer_test_enable_irq(struct pci_dev *pdev);
+void pci_aer_test_disable_irq(struct pci_dev *pdev);
+void pci_aer_test_disable_and_clear_irq(struct pci_dev *pdev);
+irqreturn_t pci_aer_test_irq(struct pci_dev *pdev, u32 *queued_status,
+			     u32 *queued_id, bool *uncor_id_invalid,
+			     bool *filter_uncor_severity);
+bool pci_aer_test_match_device(struct pci_dev *dev, u16 err_src_id,
+			       int severity, bool id_valid,
+			       bool multi_error, bool filter_severity,
+			       u32 *out_status);
+void pci_aer_test_clear_and_enable_irq(struct pci_dev *pdev);
+void pci_aer_test_clear_recovery_status(struct pci_dev *dev, bool frozen,
+					bool clear_fatal_aer);
+#endif
 #endif /* _PORTDRV_H_ */

