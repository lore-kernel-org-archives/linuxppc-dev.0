Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 640A0606A32D
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 20:48:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iRGKVPlI
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrfrf55HRz3c8Q;
	Sat, 19 Dec 2026 07:48:50 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1046"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797626930;
	cv=none; b=RN6y4RftsN9dRuF2eyaB4xNRNjslqShfMfLft53sFYA/5UbqFvpfSFpPqfaLk4HzjZq0mJjK9kXOnncaJDjvEfD2fGJY+2v9HLcfzavlaUEULZn4ze56UoY3F/DgJm2eHTfJ4//ftqFVzUbhEjwkKWZqVm4NBGnOKbQf3hOUPmb0W6OG7xSqSARER/B/1NFJCNryxfujPr8R+jI6yQXapCSftyEYuYVn1583TEThlzT3VyZuiZg/pLjDxTqZw1IuHs7ZieTIobNSs/AsIQFyBuqO3sLNBIw74yR5ou7ehQ+wnmVYgqyVVbhb9ACgCci45xpMEmJDK0XEeEtJi7Ndag==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797626930; c=relaxed/relaxed;
	bh=OVKCBqLca8CcctBGsV+9Q4JT9qLkrxqtZiprFcTmbmY=;
	h=Date:Mime-Version:Message-ID:Subject:From:To:Cc:Content-Type; b=BuROHxNvLHVXF+b9P/MyKAvJvDmjiuGmx+xIYqbe1cPSsX8oCtIAXUP+okygVPwrtGngeI9V1sP38FKHiKU/efhdj7oA6QTcBo0uqGzhS3B2/o9XfQAco9qF05LwYbus//zdHi7fxrP1DnssXa4eAM4VZGsMGJ0Lo0HescAO4f/h2xeG2hBSmE2TjX/5wb03aHZzzacBdXgbe4rN13RIhfrZTWrwJzCq+wGJ/XnFcE81FHqCwgLVtLTy5tF5OgKsUXrL4ZBLoGouKYgLRv1xVeG97xp/mKKDjx9h56gXXOAGh8zWT7Us4tqaa/1ZqfIoBdnKojqYWVRmZMar/KkPKg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iRGKVPlI; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1046; helo=mail-pj1-x1046.google.com; envelope-from=3lzwlaw0kdfwl4nbi7jlcs4heaiiaf8.6igfchorjj6-78pfcmnm.itf45m.ila@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iRGKVPlI;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--rathodpriyank.bounces.google.com (client-ip=2607:f8b0:4864:20::1046; helo=mail-pj1-x1046.google.com; envelope-from=3lzwlaw0kdfwl4nbi7jlcs4heaiiaf8.6igfchorjj6-78pfcmnm.itf45m.ila@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1046.google.com (mail-pj1-x1046.google.com [IPv6:2607:f8b0:4864:20::1046])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrfrb6wy0z3bsR
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 07:48:47 +1100 (AEDT)
Received: by mail-pj1-x1046.google.com with SMTP id 98e67ed59e1d1-3b9abe6f07fso11111a91.2
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 12:48:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797626926; x=1798231726; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OVKCBqLca8CcctBGsV+9Q4JT9qLkrxqtZiprFcTmbmY=;
        b=iRGKVPlI6jrpn+88Ya0LBkFSSGcWuWoNIGOto48h6ox3gFqHk1p78wpvo/DUABAPFe
         8YxFI5CGEionx0aE2RuwNKxRbITnG7D1VubgUQgRwRAMqIo8eTlU2hTzQLOdd/1qNQAn
         ap4INE2QZ61zurk8u/4le12aEuxfqY+jORVxeuCPNeDVqEN8eyABCI7+PZ6++NNATTn1
         SjURcGsGwSeY3uv9eUPKDYB+X9Gt+OUMUSwBtRqN9HazOOU0bDSjkEPeufCt+5IBHylI
         lHMPEbLq0wlAiQGELLGs7GR9JvDd39LeobjfsAKLuF9NogOudqjZ9d8PCa1fz0R+BYhJ
         xlcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797626926; x=1798231726;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OVKCBqLca8CcctBGsV+9Q4JT9qLkrxqtZiprFcTmbmY=;
        b=SG9JLs80IfYLGcrLdsBnJSiiK0DTR0hdiAZa61tRtIUAAr4aZj7s5NbJLRcPvoUUe7
         vYqG7AfNoG6Z/Pv9MKm8sEBH+oxSVX0Mji54wonLwKRVhbngBWE9fh6RlFLuMEwJdEkc
         UzV/EpivPV4x/YX6OtNvam+5zv3IUGCdNoUzXego3eN42Pc1Usag5GhcfdY4IDRRqiG4
         EQKc0wPJQ7KXKt4XHf/HuuvgY/SaXCDA6CI6Cng3v2JHcvUMcLg/zDGTf2jaIHqLHdkw
         FsNR8AefjmwXhIVI/B2GNMEy5yE8l2XEzcUIstkaRbyaSuBIPB5W+17Kzai8AuUq0Kql
         kNgg==
X-Forwarded-Encrypted: i=1; AL+hErGy1JVFgFzA/IzZr0rA+IVVj+cuJ9LD7eufHnGUEl1BdLhULANGZHgUMNe2nY/+h0JKI21ker1V6x2/iqU=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHfPC+FtmbJWyYwOL87HX6iyKsutd6Lob9PGif5g5326emGbDmG
	9yaQeTBioAmrd56zuvy0eSg8nXWYLQrdqmZxDnjY1enmxXC2EOnL8E6iYDpJB8limGSthCRiKGK
	hNsM+z2fsPYVyUTjYaefMfxCY4tvnpsjfEQ==
X-Received: from pjnh20.prod.google.com ([2002:a17:90a:8314:b0:3b0:9fec:fbb4])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4f8f:b0:3b4:192c:a4d8 with SMTP id 98e67ed59e1d1-3b96ff8d486mr5661461a91.32.1797626925439;
 Fri, 18 Dec 2026 12:48:45 -0800 (PST)
Date: Fri, 18 Dec 2026 20:48:43 +0000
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
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261218204843.2828619-1-rathodpriyank@google.com>
Subject: [PATCH v2] PCI/DPC: Handle containment triggered before port enumeration
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: "Oliver O'Halloran" <oohall@gmail.com>, linux-kernel@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While DPC Trigger Status is Set, a Downstream Port holds its LTSSM in
the Disabled state (PCIe r7.0 sec 7.9.14.4).  DPC interrupts are only
generated when DPC is triggered while DPC Interrupt Enable is Set, and
dpc_enable() clears DPC Interrupt Status.  If a port is already in DPC
when Linux enumerates it, e.g. because firmware triggered DPC before
handing control to the OS or because a previous failed dpc_reset_link()
left the port in DPC before the port was removed and its parent bus
rescanned, nothing ever logs or clears DPC Trigger Status, leaving the
Link below the port disabled until reboot.

Handle pre-existing containment synchronously during device capability
initialization, before scanning behind the bridge or binding port
services:

- In pci_dpc_init(), when the OS owns DPC on a Root Port or Switch
  Downstream Port (host->native_dpc && !pcie_ports_disabled), disable
  DPC triggering and interrupts until dpc_probe() binds so containment
  cannot trigger without a handler installed.  If DPC Trigger Status is
  Set, log the containment event (or handle Surprise Down on hot-plug
  ports), wait until Data Link Layer Link Active and DPC RP Busy read
  0b (leaving the port in DPC on timeout per PCIe r7.0 sec 6.2.11),
  clear stale AER, Device Status, and any residual RP PIO Status (which
  may latch while RP Busy drains or during non-RP-PIO triggers), clear
  DPC Trigger Status, and wait for the Link to retrain and satisfy reset
  timing (PCIe r7.0 sec 6.6.1 and 7.9.14.4) unless the Link is disabled
  or slot power is off.
- For Surprise Down on a hot-plug port, avoid both stalling ~2 s in
  pcie_wait_for_link() + pcie_failed_link_retrain() on empty slots and
  missing present/reinserted cards (or racing pciehp_probe() ->
  pcie_init() slot power-off) when returning immediately: when
  PCI_EXP_SLTCTL_IBPD_DISABLE is Set, return immediately if out-of-band
  PCI_EXP_SLTSTA_PDS is already Set; otherwise wait 20 ms for the LTSSM
  to leave Disabled (where in-band presence reads 1b regardless of
  occupancy, PCIe r7.0 Table 4-61) into Detect and run a bounded 100 ms
  poll for PDS, Link Training, or DLLLA before calling
  pcie_wait_for_link().
- In pcie_failed_link_retrain(), bail out when pci_dpc_pending() is
  true so pci_device_add() does not attempt doomed link retraining or
  clear LBMS while DPC still holds the Link disabled before
  pci_dpc_init() runs (if training genuinely fails after DPC clears,
  pcie_wait_for_link() invokes pcie_failed_link_retrain()).
- In pci_aer_init(), defer clearing AER and Device Status when
  pci_dpc_pending() indicates that pci_dpc_init() will handle a
  pre-existing containment event, so AER error details and Surprise Down
  status are preserved for logging and surprise-removal detection and
  cleared afterward (including on wait timeout).
- Guard dpc_process_rp_pio_error() against a NULL pdev->subordinate
  (since pci_dpc_init() runs before the subordinate bus is allocated),
  and check both config read errors and PCI_POSSIBLE_ERROR() across
  dpc_wait_rp_inactive() and the new pre-existing containment helpers.

Releasing pre-existing containment during pci_dpc_init() rather than
asynchronously in dpc_probe() avoids waking a threaded IRQ handler under
forced IRQ threading, avoids racing with port runtime autosuspend or
pciehp enumeration, allows both hot-plug (including power-controlled)
and non-hot-plug ports to enumerate their downstream devices during the
subsequent bridge scan, and avoids re-running pcie_do_recovery() on
pcieport rebind after subordinate devices have already received
pci_channel_io_perm_failure.

Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
Changes in v2:
- dpc_wait_for_presence(): remove the dead t=0 LNKSTA read when
  PCI_EXP_SLTCTL_IBPD_DISABLE is Set.  Fast-path return true if
  out-of-band PCI_EXP_SLTSTA_PDS is already Set; otherwise fall through
  to the 20 ms Detect settle + bounded 100 ms poll for PDS, Link
  Training, or DLLLA.
- Add dpc_clear_rp_pio_status() and call it after dpc_wait_rp_inactive()
  on the non-Surprise-Down path when pdev->dpc_rp_extensions is set, so
  residual RP PIO Status bits latched while RP Busy drains (or during
  non-RP-PIO triggers) do not freeze future RP PIO Header Log / First
  Error Pointer capture.
- Avoid unnecessary capability rescans and only gate on
  pci_dpc_pending() where needed: cache non-zero pdev->dpc_cap in
  pci_dpc_pending(), check pci_dpc_pending() in pci_aer_init() at
  enable: after pci_add_ext_cap_save_buffer(), and check it in
  pcie_failed_link_retrain() only on the pcie_lbms_seen() branch.

Testing:
I verified this patch on both bare-metal hardware and QEMU q35:

1. Bare-metal x86_64 server with an isolated PCIe Root Port (supporting
   RP Extensions, Software Trigger, AER, and Data Link Layer Link Active
   Reporting) connected to a PCIe SATA AHCI endpoint (tested on v1;
   the v2 delta preserves the exact clearing sequence and adds
   post-drain RP PIO Status clearing and IBPD_DISABLE fallback polling):
   - Pre-existing DPC containment: after unbinding and removing the
     endpoint and unbinding the AER and DPC port service drivers, I
     latched DPC containment via DPC Software Trigger (DPC Trigger
     Status=1, DLLLA=0), armed DPC Trigger and Interrupt Enable, removed
     the Root Port via sysfs, and triggered a PCI bus rescan. Without
     this patch, the Root Port remains stuck in containment with the
     link down, disables its memory bridge window as unused, and fails
     to enumerate the downstream endpoint even after dpc_probe() binds.
     With this patch, pci_dpc_init() logs the pre-existing containment
     event, clears DPC Trigger Status, retrains the link (DLLLA=1),
     reassigns the memory bridge window, and allows the downstream
     endpoint to enumerate and bind ahci cleanly (0 warnings or MCEs).
   - Pre-armed DPC Control without trigger: verified via
     /sys/bus/pci_express/drivers_autoprobe=0 that pci_dpc_init() clears
     pre-armed DPC Trigger and Interrupt Enable bits before dpc_probe()
     binds.

2. QEMU q35 (exact v2 commit, CONFIG_PROVE_LOCKING=y,
   CONFIG_DEBUG_ATOMIC_SLEEP=y) with an occupied Root Port (e1000e) and
   an empty hot-plug Root Port using a pci_ops proxy emulating DPC with
   RP Extensions and RP PIO Log Size 4 (11/11 tests passed, 0 splats):
   - Pre-existing AER DLP and RP PIO + RP Busy drain (NULL subordinate),
     RP Busy / DLLLA timeouts leaving DPC Trigger Status Set while
     clearing AER/Device Status, and normal enumeration clearing stale
     Interrupt Status + pre-armed DPC Control.
   - IBPD_DISABLE=1 with PDS=1 fast-path (0 ms wait), IBPD_DISABLE=1
     with PDS=0 and delayed LT/DLLLA (35 ms) on an occupied slot
     (succeeds instead of false-bailing at t=0), and IBPD_DISABLE=1 with
     PDS=0 on an empty slot (bounded ~120 ms exit).
   - RP_PIO_STATUS re-latched during RP_BUSY drain on both RP PIO and
     non-RP-PIO triggers: cleared cleanly after dpc_wait_rp_inactive()
     before releasing DPC Trigger Status.

 drivers/pci/pci.h      |   2 +
 drivers/pci/pcie/aer.c |  11 +-
 drivers/pci/pcie/dpc.c | 284 +++++++++++++++++++++++++++++++++++++----
 drivers/pci/quirks.c   |   2 +
 4 files changed, 270 insertions(+), 29 deletions(-)

diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 063fd30c93f4..0d287b9807ff 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -964,6 +964,7 @@ struct rcec_ea {
 void pci_save_dpc_state(struct pci_dev *dev);
 void pci_restore_dpc_state(struct pci_dev *dev);
 void pci_dpc_init(struct pci_dev *pdev);
+bool pci_dpc_pending(struct pci_dev *pdev);
 void dpc_process_error(struct pci_dev *pdev);
 pci_ers_result_t dpc_reset_link(struct pci_dev *pdev);
 bool pci_dpc_recovered(struct pci_dev *pdev);
@@ -972,6 +973,7 @@ unsigned int dpc_tlp_log_len(struct pci_dev *dev);
 static inline void pci_save_dpc_state(struct pci_dev *dev) { }
 static inline void pci_restore_dpc_state(struct pci_dev *dev) { }
 static inline void pci_dpc_init(struct pci_dev *pdev) { }
+static inline bool pci_dpc_pending(struct pci_dev *pdev) { return false; }
 static inline bool pci_dpc_recovered(struct pci_dev *pdev) { return false; }
 #endif
 
diff --git a/drivers/pci/pcie/aer.c b/drivers/pci/pcie/aer.c
index 1973b6eba6b3..1b2863a461d5 100644
--- a/drivers/pci/pcie/aer.c
+++ b/drivers/pci/pcie/aer.c
@@ -438,10 +438,17 @@ void pci_aer_init(struct pci_dev *dev)
 					       dev->aer_cap + PCI_ERR_COR_MASK,
 					       PCI_ERR_COR_ADV_NFAT, 0);
 
-	pci_aer_clear_status(dev);
 enable:
-	if (pcie_aer_is_native(dev))
+	/*
+	 * If OS-owned DPC is already triggered on this port, preserve AER
+	 * and Device Status registers so pci_dpc_init() can inspect and
+	 * clear them when releasing containment.
+	 */
+	if (pcie_aer_is_native(dev) && !pci_dpc_pending(dev)) {
+		if (dev->aer_cap)
+			pci_aer_clear_status(dev);
 		pcie_clear_device_status(dev);
+	}
 
 	if (pci_aer_available())
 		pci_enable_pcie_error_reporting(dev);
diff --git a/drivers/pci/pcie/dpc.c b/drivers/pci/pcie/dpc.c
index e030811a43c7..505d371d9882 100644
--- a/drivers/pci/pcie/dpc.c
+++ b/drivers/pci/pcie/dpc.c
@@ -123,11 +123,14 @@ static int dpc_wait_rp_inactive(struct pci_dev *pdev)
 	u16 cap = pdev->dpc_cap, status;
 
 	pci_read_config_word(pdev, cap + PCI_EXP_DPC_STATUS, &status);
-	while (status & PCI_EXP_DPC_RP_BUSY &&
-					!time_after(jiffies, timeout)) {
+	while (!PCI_POSSIBLE_ERROR(status) &&
+	       (status & PCI_EXP_DPC_RP_BUSY) &&
+	       !time_after(jiffies, timeout)) {
 		msleep(10);
 		pci_read_config_word(pdev, cap + PCI_EXP_DPC_STATUS, &status);
 	}
+	if (PCI_POSSIBLE_ERROR(status))
+		return -ENODEV;
 	if (status & PCI_EXP_DPC_RP_BUSY) {
 		pci_warn(pdev, "root port still busy\n");
 		return -EBUSY;
@@ -210,7 +213,7 @@ static void dpc_process_rp_pio_error(struct pci_dev *pdev)
 	pcie_read_tlp_log(pdev, cap + PCI_EXP_DPC_RP_PIO_HEADER_LOG,
 			  cap + PCI_EXP_DPC_RP_PIO_TLPPREFIX_LOG,
 			  dpc_tlp_log_len(pdev),
-			  pdev->subordinate->flit_mode,
+			  pdev->subordinate && pdev->subordinate->flit_mode,
 			  &tlp_log);
 	pcie_print_tlp_log(pdev, &tlp_log, KERN_ERR, dev_fmt(""));
 
@@ -409,44 +412,271 @@ static irqreturn_t dpc_irq(int irq, void *context)
 	return IRQ_HANDLED;
 }
 
-void pci_dpc_init(struct pci_dev *pdev)
+static bool pci_dpc_is_native(struct pci_dev *pdev)
 {
-	u16 cap;
+	struct pci_host_bridge *host = pci_find_host_bridge(pdev->bus);
+	int type = pci_pcie_type(pdev);
 
-	pdev->dpc_cap = pci_find_ext_capability(pdev, PCI_EXT_CAP_ID_DPC);
-	if (!pdev->dpc_cap)
+	return (type == PCI_EXP_TYPE_ROOT_PORT ||
+		type == PCI_EXP_TYPE_DOWNSTREAM) &&
+	       host->native_dpc && !pcie_ports_disabled;
+}
+
+/**
+ * pci_dpc_pending - whether native DPC will handle a pre-existing trigger
+ * @pdev: PCI device
+ *
+ * Return: true if @pdev is a Downstream Port with OS-owned DPC whose DPC
+ * Trigger Status is Set.  Used during enumeration so pcie_failed_link_retrain()
+ * skips doomed retraining while DPC holds the Link disabled and pci_aer_init()
+ * preserves AER and Device Status registers until pci_dpc_init() logs and
+ * clears the containment event.
+ */
+bool pci_dpc_pending(struct pci_dev *pdev)
+{
+	u16 dpc = pdev->dpc_cap;
+	u16 status;
+
+	if (!pci_dpc_is_native(pdev))
+		return false;
+
+	if (!dpc) {
+		dpc = pci_find_ext_capability(pdev, PCI_EXT_CAP_ID_DPC);
+		if (!dpc)
+			return false;
+		pdev->dpc_cap = dpc;
+	}
+
+	if (pci_read_config_word(pdev, dpc + PCI_EXP_DPC_STATUS, &status) ||
+	    PCI_POSSIBLE_ERROR(status))
+		return false;
+
+	return status & PCI_EXP_DPC_STATUS_TRIGGER;
+}
+
+static bool dpc_wait_for_presence(struct pci_dev *pdev)
+{
+	unsigned long timeout;
+	u16 sltctl, sltsta, lnksta;
+
+	if (pcie_capability_read_word(pdev, PCI_EXP_SLTCTL, &sltctl) ||
+	    PCI_POSSIBLE_ERROR(sltctl))
+		return false;
+
+	/*
+	 * When In-Band PD Disable is Set, Presence Detect State reflects
+	 * out-of-band PRSNT# immediately (PCIe r7.0 sec 7.5.3.10, 7.5.3.11).
+	 * Return immediately if a card is already detected; otherwise fall
+	 * through to poll PDS, Link Training, and DLLLA in case PRSNT# is
+	 * unwired or still mating once the LTSSM leaves Disabled.
+	 */
+	if (sltctl & PCI_EXP_SLTCTL_IBPD_DISABLE) {
+		if (pcie_capability_read_word(pdev, PCI_EXP_SLTSTA, &sltsta) ||
+		    PCI_POSSIBLE_ERROR(sltsta))
+			return false;
+		if (sltsta & PCI_EXP_SLTSTA_PDS)
+			return true;
+	}
+
+	/*
+	 * While DPC holds the LTSSM in Disabled, in-band presence detect
+	 * reads 1b regardless of slot occupancy, then drops to 0b in Detect
+	 * until Receiver Detection moves an occupied slot into Polling
+	 * (PCIe r7.0 Table 4-61).  Give the Port time to enter Detect so an
+	 * empty slot clears PDS, then poll long enough for Detect.Quiet
+	 * (12 ms +50%) and Detect.Active (up to 12 ms +50%) to detect a
+	 * present or reinserted device (PCIe r7.0 sec 4.2.7.1, 6.6.1).
+	 */
+	msleep(20);
+	timeout = jiffies + msecs_to_jiffies(100);
+
+	for (;;) {
+		if (pcie_capability_read_word(pdev, PCI_EXP_SLTSTA, &sltsta) ||
+		    PCI_POSSIBLE_ERROR(sltsta) ||
+		    pcie_capability_read_word(pdev, PCI_EXP_LNKSTA, &lnksta) ||
+		    PCI_POSSIBLE_ERROR(lnksta))
+			return false;
+
+		if ((sltsta & PCI_EXP_SLTSTA_PDS) ||
+		    (lnksta & (PCI_EXP_LNKSTA_DLLLA | PCI_EXP_LNKSTA_LT)))
+			return true;
+
+		if (time_after(jiffies, timeout))
+			return false;
+
+		msleep(20);
+	}
+}
+
+static void dpc_clear_rp_pio_status(struct pci_dev *pdev)
+{
+	u16 cap = pdev->dpc_cap;
+	u32 status;
+
+	if (pci_read_config_dword(pdev, cap + PCI_EXP_DPC_RP_PIO_STATUS,
+				  &status) ||
+	    PCI_POSSIBLE_ERROR(status))
 		return;
 
-	pci_read_config_word(pdev, pdev->dpc_cap + PCI_EXP_DPC_CAP, &cap);
-	if (!(cap & PCI_EXP_DPC_CAP_RP_EXT))
+	if (status)
+		pci_write_config_dword(pdev, cap + PCI_EXP_DPC_RP_PIO_STATUS,
+				       status);
+}
+
+static void dpc_clear_pre_existing_containment(struct pci_dev *pdev)
+{
+	u16 cap = pdev->dpc_cap, status, ctl, lnkctl, sltctl;
+	bool surpdn;
+	u32 sltcap;
+
+	if (!pci_dpc_is_native(pdev))
+		return;
+
+	/*
+	 * Disable DPC triggering and interrupts until dpc_probe() binds so
+	 * containment cannot trigger while no DPC handler is installed.
+	 */
+	if (pci_read_config_word(pdev, cap + PCI_EXP_DPC_CTL, &ctl) ||
+	    PCI_POSSIBLE_ERROR(ctl))
+		return;
+	if (ctl & (PCI_EXP_DPC_CTL_EN_MASK | PCI_EXP_DPC_CTL_INT_EN)) {
+		ctl &= ~(PCI_EXP_DPC_CTL_EN_MASK | PCI_EXP_DPC_CTL_INT_EN);
+		pci_write_config_word(pdev, cap + PCI_EXP_DPC_CTL, ctl);
+	}
+
+	if (pci_read_config_word(pdev, cap + PCI_EXP_DPC_STATUS, &status) ||
+	    PCI_POSSIBLE_ERROR(status))
+		return;
+
+	if (!(status & PCI_EXP_DPC_STATUS_TRIGGER)) {
+		if (status & PCI_EXP_DPC_STATUS_INTERRUPT)
+			pci_write_config_word(pdev, cap + PCI_EXP_DPC_STATUS,
+					      PCI_EXP_DPC_STATUS_INTERRUPT);
+		return;
+	}
+
+	pci_info(pdev, "port already in DPC, status:%#06x\n", status);
+
+	surpdn = dpc_is_surprise_removal(pdev);
+	if (!surpdn)
+		dpc_process_error(pdev);
+
+	if (status & PCI_EXP_DPC_STATUS_INTERRUPT)
+		pci_write_config_word(pdev, cap + PCI_EXP_DPC_STATUS,
+				      PCI_EXP_DPC_STATUS_INTERRUPT);
+
+	/*
+	 * PCIe r7.0 sec 6.2.11 requires leaving the port in DPC until
+	 * Data Link Layer Link Active and DPC RP Busy read 0b.
+	 */
+	if (!pcie_wait_for_link(pdev, false)) {
+		pci_err(pdev, "Data Link Layer Link Active not cleared in 1000 msec\n");
+		goto err_clear_aer;
+	}
+
+	if (pdev->dpc_rp_extensions && dpc_wait_rp_inactive(pdev))
+		goto err_clear_aer;
+
+	if (surpdn) {
+		/*
+		 * Clear AER status unconditionally, matching
+		 * dpc_handle_surprise_removal(), because
+		 * dpc_is_surprise_removal() checks PCI_ERR_UNC_SURPDN
+		 * regardless of native AER ownership.
+		 */
+		pci_aer_raw_clear_status(pdev);
+		pci_clear_surpdn_errors(pdev);
+		if (pcie_aer_is_native(pdev))
+			pcie_clear_device_status(pdev);
+	} else {
+		if (pdev->dpc_rp_extensions)
+			dpc_clear_rp_pio_status(pdev);
+		if (pcie_aer_is_native(pdev)) {
+			pci_aer_clear_status(pdev);
+			pcie_clear_device_status(pdev);
+		}
+	}
+
+	pci_write_config_word(pdev, cap + PCI_EXP_DPC_STATUS,
+			      PCI_EXP_DPC_STATUS_TRIGGER);
+
+	/*
+	 * Wait for the Link to retrain and honor PCIe r7.0 sec 6.6.1 and
+	 * 7.9.14.4 reset timing before scanning the downstream bus, unless
+	 * the Link is disabled, slot power is off, or a hot-plug Surprise
+	 * Down left the slot empty.
+	 */
+	if (pcie_capability_read_word(pdev, PCI_EXP_LNKCTL, &lnkctl) ||
+	    PCI_POSSIBLE_ERROR(lnkctl) || (lnkctl & PCI_EXP_LNKCTL_LD))
+		return;
+
+	if (pcie_capability_read_dword(pdev, PCI_EXP_SLTCAP, &sltcap) ||
+	    PCI_POSSIBLE_ERROR(sltcap))
+		return;
+
+	if (sltcap & PCI_EXP_SLTCAP_PCP) {
+		if (pcie_capability_read_word(pdev, PCI_EXP_SLTCTL, &sltctl) ||
+		    PCI_POSSIBLE_ERROR(sltctl) ||
+		    (sltctl & PCI_EXP_SLTCTL_PCC))
+			return;
+	}
+
+	if (surpdn && !dpc_wait_for_presence(pdev))
+		return;
+
+	pcie_wait_for_link(pdev, true);
+	return;
+
+err_clear_aer:
+	if (pcie_aer_is_native(pdev)) {
+		pci_aer_clear_status(pdev);
+		pcie_clear_device_status(pdev);
+	}
+}
+
+static void dpc_init_rp_extensions(struct pci_dev *pdev)
+{
+	u16 cap, flags;
+
+	if (pci_read_config_word(pdev, pdev->dpc_cap + PCI_EXP_DPC_CAP, &cap) ||
+	    PCI_POSSIBLE_ERROR(cap) || !(cap & PCI_EXP_DPC_CAP_RP_EXT))
 		return;
 
 	pdev->dpc_rp_extensions = true;
 
 	/* Quirks may set dpc_rp_log_size if device or firmware is buggy */
-	if (!pdev->dpc_rp_log_size) {
-		u16 flags;
-		int ret;
+	if (pdev->dpc_rp_log_size)
+		return;
 
-		ret = pcie_capability_read_word(pdev, PCI_EXP_FLAGS, &flags);
-		if (ret)
-			return;
+	if (pcie_capability_read_word(pdev, PCI_EXP_FLAGS, &flags) ||
+	    PCI_POSSIBLE_ERROR(flags))
+		return;
 
-		pdev->dpc_rp_log_size =
-				FIELD_GET(PCI_EXP_DPC_RP_PIO_LOG_SIZE, cap);
-		if (FIELD_GET(PCI_EXP_FLAGS_FLIT, flags))
-			pdev->dpc_rp_log_size += FIELD_GET(PCI_EXP_DPC_RP_PIO_LOG_SIZE4,
-							   cap) << 4;
-
-		if (pdev->dpc_rp_log_size < PCIE_STD_NUM_TLP_HEADERLOG ||
-		    pdev->dpc_rp_log_size > PCIE_STD_MAX_TLP_HEADERLOG + 1) {
-			pci_err(pdev, "RP PIO log size %u is invalid\n",
-				pdev->dpc_rp_log_size);
-			pdev->dpc_rp_log_size = 0;
-		}
+	pdev->dpc_rp_log_size = FIELD_GET(PCI_EXP_DPC_RP_PIO_LOG_SIZE, cap);
+	if (FIELD_GET(PCI_EXP_FLAGS_FLIT, flags))
+		pdev->dpc_rp_log_size += FIELD_GET(PCI_EXP_DPC_RP_PIO_LOG_SIZE4,
+						   cap) << 4;
+
+	if (pdev->dpc_rp_log_size < PCIE_STD_NUM_TLP_HEADERLOG ||
+	    pdev->dpc_rp_log_size > PCIE_STD_MAX_TLP_HEADERLOG + 1) {
+		pci_err(pdev, "RP PIO log size %u is invalid\n",
+			pdev->dpc_rp_log_size);
+		pdev->dpc_rp_log_size = 0;
 	}
 }
 
+void pci_dpc_init(struct pci_dev *pdev)
+{
+	if (!pdev->dpc_cap)
+		pdev->dpc_cap = pci_find_ext_capability(pdev,
+							PCI_EXT_CAP_ID_DPC);
+	if (!pdev->dpc_cap)
+		return;
+
+	dpc_init_rp_extensions(pdev);
+	dpc_clear_pre_existing_containment(pdev);
+}
+
 static void dpc_enable(struct pcie_device *dev)
 {
 	struct pci_dev *pdev = dev->port;
diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
index d48c86b0ea34..c312acd920cf 100644
--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -114,6 +114,8 @@ int pcie_failed_link_retrain(struct pci_dev *dev)
 	} else if (PCIE_LNKCTL2_TLS2SPEED(oldlnkctl2) == PCIE_SPEED_2_5GT) {
 		return ret;
 	} else if (pcie_lbms_seen(dev, lnksta)) {
+		if (pci_dpc_pending(dev))
+			return ret;
 		pci_info(dev, "broken device, retraining non-functional downstream link at 2.5GT/s\n");
 		ret = pcie_set_target_speed(dev, PCIE_SPEED_2_5GT, false);
 		if (ret)

base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e

