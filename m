Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE7E6606A327
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 05:23:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=klC2sPNa
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqfM12vN1z30Wg;
	Thu, 17 Dec 2026 16:23:09 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1045"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797484989;
	cv=none; b=R9GsEG2sRVebvCIMgcyKh2dKSkpJi6IoHxJlaJWD/H7Xg7Sf5Eg3XNww5P1KL3X8HSYOqSigMQ5ss/rNiGCvER09f6fBIpKFNiS6TSaHZOITcU7aV5Xy/4OAWpbz568jecRSmGLPTEDCo40P1ase7fYXI3PtWhOCM3OyODuoYX8ZoDUaucMcZHTUwRotrtiNThpu76UrcxDbO/wLg8D366HEYtcrHe+PGpk/3v0bRF0WO9fZlHyxR1fy6oqLUHA/dugVpPEjYABcdU0r6JFRuZwr/BUM+m5bj7hqZYEXEfFHh/nei7FQqq5/Jx3vbe1tpSKTuV2n0ziv2Mn5rCf6UQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797484989; c=relaxed/relaxed;
	bh=EaDXE3wYhUK574sr2/ZL4QIJMUgluN7BMfCbb6eUh5M=;
	h=Date:Mime-Version:Message-ID:Subject:From:To:Cc:Content-Type; b=GJu04v282llVywRZUuxBuzIKoAsTMzycGgXAYD8ABBQ8yuQW1SRqJmpgmDDkp2xExJvPwMI6A0SHMUZw/wM8Qx0MXv8DF2aOK1/umiNlPYEWfbyQEeDWLfh/7teIYfs70/TtlV4if588VD22xlWy0k9yL3NTaTlgziE3ZS4YUab/TEBvCLoTur6997C6ba/hpPhBX+OLhsuvogZgv5KnpGPRRleOceGRpsFOOb48kv1tY6ULlAc/c0FFMAW6exQs6qpSUVorjSDGPRFnLK/B1NbZ9M8CKBeahcUD0VYunnNjArgerfvrKlPtjEM/BSZswsXnHSClm4i+Dot6TafZ5Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=klC2sPNa; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1045; helo=mail-pj1-x1045.google.com; envelope-from=3uhejaw0kdik4n6u1q24vbn0xt11tyr.p1zyv07a22p-qr8yv565.1cyno5.14t@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=klC2sPNa;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--rathodpriyank.bounces.google.com (client-ip=2607:f8b0:4864:20::1045; helo=mail-pj1-x1045.google.com; envelope-from=3uhejaw0kdik4n6u1q24vbn0xt11tyr.p1zyv07a22p-qr8yv565.1cyno5.14t@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1045.google.com (mail-pj1-x1045.google.com [IPv6:2607:f8b0:4864:20::1045])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqfM01Ztbz2yf0
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 16:23:07 +1100 (AEDT)
Received: by mail-pj1-x1045.google.com with SMTP id 98e67ed59e1d1-3b960b7c547so401709a91.0
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 21:23:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797484985; x=1798089785; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EaDXE3wYhUK574sr2/ZL4QIJMUgluN7BMfCbb6eUh5M=;
        b=klC2sPNaSg2EVJmSJ25igXbz2q2KgR5YyERPTPQR7T35Dwi60gAzCSsTY4BuMBKWl6
         3vqhxOPehz4QIrfuRzOEHZGEh3PKcK9iTA09vjY2OyFwh9zhcZzWVQQN/OcqUBF9WZW5
         4pKBbuEjhXKBQvhfgRSvCzYHNYGbErKpIXwrZ/NbfadSeeawOsUrGtWGGiMqkxEjB875
         Z58quFzHic9frot4UtLKZTu4DQarlYKfJ1uyETUVLIT9/8rR/y3YL6UB6nGlwj9LIp3j
         RGyTmxi3uE4DhSCjnej1jZDkCgUtoaN50q1fV5+A+C/C5f4iiYek078lXBemLLad6+UZ
         J1xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797484985; x=1798089785;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EaDXE3wYhUK574sr2/ZL4QIJMUgluN7BMfCbb6eUh5M=;
        b=DkmhQl1R9Gk/VssRT0j69SdBsU3Hmr3LLTLMSjnXSfqSeJGoEdq8yfrx+qerb5lbXl
         d+7tp+o3e/YV9Kwtm+S+yUW7kxagb37yQtce1asu3MzKrle5mPd053Gp5gkckfqIN/J4
         OZMMM8i4Ms/6Jp1lmFXu4q9KelT+vmfFbAdObD1F/PqNBMYbREYFGRoC8wrlkjtXAEw/
         U0dbudD69RCXZPEn/i1wjT0c2kfIdJxl4kyEEOb8yvD/cyf6EICiCtf1osMcj+LufLkL
         kA1I7Gtwo1vHSBp0Rx3G/+Z/iZZNQyEV4T6TVX4FdNy6Krm8d8xV3Ycrsu24PkFSUjn3
         ggxA==
X-Forwarded-Encrypted: i=1; AL+hErHpY42M8K36TIGHNWF7bd8Z4qfO2fdca3MmuyUS+yl4mmwoklAZhY2biO5kPxf/TMnuzoou7q9MwtqRxq4=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uENR6tr/2VgR01ad7QPOywqc7BFsJ0Zp4Tljjeg8qTBAEPKVC+a
	2iBog9OCBBu7nuWWO4mfEQVnVA+OEX++PtCAuI6iAofAEiKUFZbyHyaECTcBFyO8J1Ka/F5BqqA
	QvVRVFJJ63cCh3Rwzrod6gzbeiF44HcTYvg==
X-Received: from pjbga10.prod.google.com ([2002:a17:90b:38a:b0:3a5:f1d:43a6])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3143:b0:3ab:3437:554f with SMTP id 98e67ed59e1d1-3b9702386bamr590949a91.29.1797484984899;
 Wed, 16 Dec 2026 21:23:04 -0800 (PST)
Date: Thu, 17 Dec 2026 05:23:04 +0000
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
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217052303.3309095-2-rathodpriyank@google.com>
Subject: [PATCH] PCI/DPC: Don't act on all-ones register reads when handling
 DPC events
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: Lukas Wunner <lukas@wunner.de>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Keith Busch <kbusch@kernel.org>, 
	Mahesh J Salgaonkar <mahesh@linux.ibm.com>, "Oliver O'Halloran" <oohall@gmail.com>, 
	Smita Koralahalli <Smita.KoralahalliChannabasappa@amd.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If a DPC-capable port becomes inaccessible, e.g. because the switch it
belongs to was removed, config reads return ~0.  dpc_irq() filters out
an all-ones DPC Status, but other paths act on such values:

- dpc_process_error() decodes ~0 as a containment event with a reserved
  Trigger Reason Extension (DPC Trigger Reason is also only valid while
  DPC Trigger Status is Set; PCIe r7.0 sec 7.9.14.4).  Because it
  returns void, both dpc_handler() and edr_handle_event() still fall
  through to pcie_do_recovery() -> dpc_reset_link() on an inaccessible
  port.

- dpc_wait_rp_inactive() treats ~0 as DPC RP Busy and polls for 1000
  msec.  dpc_reset_link() does not abort on an inaccessible port:
  pcie_wait_for_link() does not abort on ~0, so
  pci_bridge_wait_for_secondary_bus() either treats ~0 as link active
  and stalls ~65.5s in pci_dev_wait() (blocking hot-remove teardown in
  free_irq() under pci_rescan_remove_lock) or returns 0 when the port is
  marked disconnected or has an empty subordinate bus, causing
  dpc_reset_link() to set PCI_DPC_RECOVERED and return
  PCI_ERS_RESULT_RECOVERED (suppressing pciehp link-down handling and
  allowing EDR to report EDR_OST_SUCCESS).

- dpc_process_rp_pio_error() logs and decodes a ~0 RP PIO Status as if
  every RP PIO error occurred and writes ~0 back to it.

- dpc_get_aer_uncorrect_severity() interprets ~0 Uncorrectable Error
  Status/Severity or Device Status as a fatal error and logs bogus AER
  error information.  An all-ones Uncorrectable Error Mask already
  results in no unmasked errors.

- dpc_is_surprise_removal() sees the Surprise Down bit set in a ~0
  Uncorrectable Error Status.

None of these registers can legitimately read ~0 because they contain
RsvdZ or RsvdP bits.  Ignore all-ones values in these paths, return an
error from dpc_process_error() when DPC Status reads ~0 or DPC Trigger
Status is Clear -- clearing PCI_DPC_RECOVERED and waking
dpc_completed_waitqueue so both dpc_handler() and edr_handle_event()
stay synchronized with pci_dpc_recovered() and skip recovery (with EDR
reporting EDR_OST_FAILED) -- and abort dpc_wait_rp_inactive() and
dpc_reset_link() with PCI_ERS_RESULT_DISCONNECT and PCI_DPC_RECOVERED
cleared if DPC Status reads ~0.

Fixes: abdbf4d635a9 ("PCI/DPC: Wait for Root Port busy to clear")
Fixes: f20c4ea49ec4 ("PCI/DPC: Add eDPC support")
Fixes: b09803b5e546 ("PCI/DPC: Use the generic pcie_do_fatal_recovery() path")
Fixes: 9f08a5d896ce ("PCI/DPC: Fix print AER status in DPC event handling")
Fixes: ac1c8e35a326 ("PCI/DPC: Add Error Disconnect Recover (EDR) support")
Fixes: a97396c6eb13 ("PCI: pciehp: Ignore Link Down/Up caused by DPC")
Fixes: 2ae8fbbe1cd4 ("PCI/DPC: Ignore Surprise Down error on hot removal")
Fixes: 641beba41043 ("PCI/DPC: Avoid access to non-existent AER capability")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---

I reproduced this on an arm64 system by making a Switch Downstream
Port's config space inaccessible just as dpc_handler() ran, using a
kernel whose DPC code matches pci/next.  Without this patch, DPC Status
0xffff is decoded as a reserved trigger, pcie_wait_for_link() waits 1s
and recovery is reported as successful.  With it, dpc_handler() returns
in ~20us without attempting recovery.  The RP PIO, RP Busy and EDR paths
were not exercised.

One limitation: an all-ones read can't tell a Port that's gone from one
that's only temporarily unreachable, e.g. behind an ancestor Port that's
itself in DPC.  In that case the child's DPC Trigger Status (RW1CS) stays
Set after the ancestor recovers.  Today dpc_reset_link() only releases
the child if the ancestor happens to recover within the ~1s poll, which
is an unserialized race between the two recoveries; otherwise it stalls
for up to ~65s.  Handling nested containment properly needs overlapping
recoveries to be serialized, which I'm treating as a separate change.

This complements "PCI/EDR: Don't take all-ones DPC Status for a DPC
trigger", which covers the EDR entry check:
https://lore.kernel.org/linux-pci/20261216040921.1060098-1-rathodpriyank@google.com/

 drivers/pci/pci.h      |  2 +-
 drivers/pci/pcie/dpc.c | 59 +++++++++++++++++++++++++++++++-----------
 drivers/pci/pcie/edr.c |  3 ++-
 3 files changed, 47 insertions(+), 17 deletions(-)

diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 063fd30c93f4..55091399bb03 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -964,7 +964,7 @@ struct rcec_ea {
 void pci_save_dpc_state(struct pci_dev *dev);
 void pci_restore_dpc_state(struct pci_dev *dev);
 void pci_dpc_init(struct pci_dev *pdev);
-void dpc_process_error(struct pci_dev *pdev);
+int dpc_process_error(struct pci_dev *pdev);
 pci_ers_result_t dpc_reset_link(struct pci_dev *pdev);
 bool pci_dpc_recovered(struct pci_dev *pdev);
 unsigned int dpc_tlp_log_len(struct pci_dev *dev);
diff --git a/drivers/pci/pcie/dpc.c b/drivers/pci/pcie/dpc.c
index e030811a43c7..bc94271f34e5 100644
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
@@ -137,8 +140,8 @@ static int dpc_wait_rp_inactive(struct pci_dev *pdev)
 
 pci_ers_result_t dpc_reset_link(struct pci_dev *pdev)
 {
-	pci_ers_result_t ret;
-	u16 cap;
+	pci_ers_result_t ret = PCI_ERS_RESULT_DISCONNECT;
+	u16 cap, status;
 
 	set_bit(PCI_DPC_RECOVERING, &pdev->priv_flags);
 
@@ -148,6 +151,10 @@ pci_ers_result_t dpc_reset_link(struct pci_dev *pdev)
 	 */
 	cap = pdev->dpc_cap;
 
+	pci_read_config_word(pdev, cap + PCI_EXP_DPC_STATUS, &status);
+	if (PCI_POSSIBLE_ERROR(status))
+		goto out;
+
 	/*
 	 * Wait until the Link is inactive, then clear DPC Trigger Status
 	 * to allow the Port to leave DPC.
@@ -155,23 +162,27 @@ pci_ers_result_t dpc_reset_link(struct pci_dev *pdev)
 	if (!pcie_wait_for_link(pdev, false))
 		pci_info(pdev, "Data Link Layer Link Active not cleared in 1000 msec\n");
 
-	if (pdev->dpc_rp_extensions && dpc_wait_rp_inactive(pdev)) {
-		clear_bit(PCI_DPC_RECOVERED, &pdev->priv_flags);
-		ret = PCI_ERS_RESULT_DISCONNECT;
+	if (pdev->dpc_rp_extensions && dpc_wait_rp_inactive(pdev))
+		goto out;
+
+	pci_read_config_word(pdev, cap + PCI_EXP_DPC_STATUS, &status);
+	if (PCI_POSSIBLE_ERROR(status))
 		goto out;
-	}
 
 	pci_write_config_word(pdev, cap + PCI_EXP_DPC_STATUS,
 			      PCI_EXP_DPC_STATUS_TRIGGER);
 
-	if (pci_bridge_wait_for_secondary_bus(pdev, "DPC")) {
-		clear_bit(PCI_DPC_RECOVERED, &pdev->priv_flags);
-		ret = PCI_ERS_RESULT_DISCONNECT;
-	} else {
+	if (pci_bridge_wait_for_secondary_bus(pdev, "DPC"))
+		goto out;
+
+	pci_read_config_word(pdev, cap + PCI_EXP_DPC_STATUS, &status);
+	if (!PCI_POSSIBLE_ERROR(status)) {
 		set_bit(PCI_DPC_RECOVERED, &pdev->priv_flags);
 		ret = PCI_ERS_RESULT_RECOVERED;
 	}
 out:
+	if (ret != PCI_ERS_RESULT_RECOVERED)
+		clear_bit(PCI_DPC_RECOVERED, &pdev->priv_flags);
 	clear_bit(PCI_DPC_RECOVERING, &pdev->priv_flags);
 	wake_up_all(&dpc_completed_waitqueue);
 	return ret;
@@ -185,6 +196,8 @@ static void dpc_process_rp_pio_error(struct pci_dev *pdev)
 	int i;
 
 	pci_read_config_dword(pdev, cap + PCI_EXP_DPC_RP_PIO_STATUS, &status);
+	if (PCI_POSSIBLE_ERROR(status))
+		return;
 	pci_read_config_dword(pdev, cap + PCI_EXP_DPC_RP_PIO_MASK, &mask);
 	pci_err(pdev, "rp_pio_status: %#010x, rp_pio_mask: %#010x\n",
 		status, mask);
@@ -237,12 +250,16 @@ static int dpc_get_aer_uncorrect_severity(struct pci_dev *dev,
 	 */
 	if (pos) {
 		pci_read_config_dword(dev, pos + PCI_ERR_UNCOR_STATUS, &status);
+		if (PCI_POSSIBLE_ERROR(status))
+			return 0;
 		pci_read_config_dword(dev, pos + PCI_ERR_UNCOR_MASK, &mask);
 		status &= ~mask;
 		if (!status)
 			return 0;
 
 		pci_read_config_dword(dev, pos + PCI_ERR_UNCOR_SEVER, &sev);
+		if (PCI_POSSIBLE_ERROR(sev))
+			return 0;
 		status &= sev;
 		if (status)
 			info->severity = AER_FATAL;
@@ -250,6 +267,8 @@ static int dpc_get_aer_uncorrect_severity(struct pci_dev *dev,
 			info->severity = AER_NONFATAL;
 	} else {
 		pcie_capability_read_word(dev, PCI_EXP_DEVSTA, &devsta);
+		if (PCI_POSSIBLE_ERROR(devsta))
+			return 0;
 		if (devsta & PCI_EXP_DEVSTA_FED)
 			info->severity = AER_FATAL;
 		else if (devsta & PCI_EXP_DEVSTA_NFED)
@@ -267,12 +286,18 @@ static int dpc_get_aer_uncorrect_severity(struct pci_dev *dev,
 	return 1;
 }
 
-void dpc_process_error(struct pci_dev *pdev)
+int dpc_process_error(struct pci_dev *pdev)
 {
 	u16 cap = pdev->dpc_cap, status, source, reason, ext_reason;
 	struct aer_err_info info = {};
 
 	pci_read_config_word(pdev, cap + PCI_EXP_DPC_STATUS, &status);
+	if (PCI_POSSIBLE_ERROR(status) ||
+	    !(status & PCI_EXP_DPC_STATUS_TRIGGER)) {
+		clear_bit(PCI_DPC_RECOVERED, &pdev->priv_flags);
+		wake_up_all(&dpc_completed_waitqueue);
+		return PCI_POSSIBLE_ERROR(status) ? -ENODEV : -ENOENT;
+	}
 
 	reason = status & PCI_EXP_DPC_STATUS_TRIGGER_RSN;
 
@@ -313,6 +338,8 @@ void dpc_process_error(struct pci_dev *pdev)
 			dpc_process_rp_pio_error(pdev);
 		break;
 	}
+
+	return 0;
 }
 
 static void pci_clear_surpdn_errors(struct pci_dev *pdev)
@@ -366,7 +393,7 @@ static bool dpc_is_surprise_removal(struct pci_dev *pdev)
 				 &status))
 		return false;
 
-	return status & PCI_ERR_UNC_SURPDN;
+	return !PCI_POSSIBLE_ERROR(status) && (status & PCI_ERR_UNC_SURPDN);
 }
 
 static irqreturn_t dpc_handler(int irq, void *context)
@@ -383,11 +410,13 @@ static irqreturn_t dpc_handler(int irq, void *context)
 	}
 
 	pci_dev_get(pdev);
-	dpc_process_error(pdev);
+	if (dpc_process_error(pdev))
+		goto out;
 
 	/* We configure DPC so it only triggers on ERR_FATAL */
 	pcie_do_recovery(pdev, pci_channel_io_frozen, dpc_reset_link);
 
+out:
 	pci_dev_put(pdev);
 	return IRQ_HANDLED;
 }
diff --git a/drivers/pci/pcie/edr.c b/drivers/pci/pcie/edr.c
index e86298dbbcff..d7adc46a6593 100644
--- a/drivers/pci/pcie/edr.c
+++ b/drivers/pci/pcie/edr.c
@@ -190,7 +190,8 @@ static void edr_handle_event(acpi_handle handle, u32 event, void *data)
 		goto send_ost;
 	}
 
-	dpc_process_error(edev);
+	if (dpc_process_error(edev))
+		goto send_ost;
 	pci_aer_raw_clear_status(edev);
 
 	/*

base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e

