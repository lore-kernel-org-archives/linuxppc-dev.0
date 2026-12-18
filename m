Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21385606A32E
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 16:19:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=deSUVnNe
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrXsM6G0Jz2yqx;
	Sat, 19 Dec 2026 03:19:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1048"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797610743;
	cv=none; b=BSW1c30o19saGlcqK5wAMEt/QASWehFcLOSeZeEmp+2ABn+zNID6T9lYUgccJGQgUpoa3OwuoqkOK6RpbPXVFvL1YokDCbIvZtpWnHDsbEwocLULE77+Ybxvuj8Tuvt9meCb5F1dk6RZI7vK3nf/5ik5vkUkUnblmLz7YiRnyzaZTW3BWpC7103shQhh6f8OKkVMnrqpOG8Px9hOyNTI9hYYBbhZlt3F1+vwe51nYqu+VMfCa5ymBK8ZoSTaZYxgi6mZkC5s3NkeeY4Gf6CaniKqlvNON4iNyetjkv6XPf3EUv0ciA+4QxczwVgogVNDL9XyAEOX0aKarbchEg9kCw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797610743; c=relaxed/relaxed;
	bh=NNf595GsgSKfz42NCwlQNUiXdb/IKHWxTZFg+6lSb9Y=;
	h=Date:Mime-Version:Message-ID:Subject:From:To:Cc:Content-Type; b=k4mSBg5MrAjyo8oUjDZLn4wxbLIExqLuO2VG+d2A17BbGOBEffOTW6OGdoBpaSxCPc4XaRHaMomtur5ADRX8JK4Dw4VXVfDLj3WYS2l4waK8PED9K/MVLKTehABKf3dF9jQURA1lLSG2F2YNhW6q0UJOEiuphCFryWdq2CPtfucdyYZmlPgBS0UgBpM/Abyf6TXNYPxqsbQ8Qp/mn4JSpkw/FB48BIaf/meHDWvt/m87FCHlhVr4Q9DrlZz3NN9agQPJZOxSYBG6o9jmBTiIsu1hUinR7JfBEM/IhPBH4LxRFSoSkPcFeIIH+U+Afvd9TaUm+Ww8O///hOEpuS2jhQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=deSUVnNe; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1048; helo=mail-pj1-x1048.google.com; envelope-from=39fwlaw0kdkmudwkrgsulbdqnjrrjoh.frpolqxassf-ghyolvwv.rcodev.ruj@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=deSUVnNe;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--rathodpriyank.bounces.google.com (client-ip=2607:f8b0:4864:20::1048; helo=mail-pj1-x1048.google.com; envelope-from=39fwlaw0kdkmudwkrgsulbdqnjrrjoh.frpolqxassf-ghyolvwv.rcodev.ruj@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1048.google.com (mail-pj1-x1048.google.com [IPv6:2607:f8b0:4864:20::1048])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrXsM1M9Zz2yb9
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 03:19:03 +1100 (AEDT)
Received: by mail-pj1-x1048.google.com with SMTP id 98e67ed59e1d1-3b574438300so2738991a91.3
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 08:19:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797610741; x=1798215541; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NNf595GsgSKfz42NCwlQNUiXdb/IKHWxTZFg+6lSb9Y=;
        b=deSUVnNePkzDip8AtYfr+tJKk5oy6YYRBTrZuqTfTgS8/2si6UsqAKAps6PstDX8bY
         rtIlOWoalGUv04fIX40ifnOeIeLc1THnJOTdtDI6x61d+PPWtmGC0HZOV6ac1gl03lkz
         xgUw+gZydIabol4Sknsg3HAmHjCnLJCwUaPGNmHWDJgQ5ThJTlMHuFW976tHgr30NXvg
         mKng7/385AuV89JclBDK66NYfpkUFUl6Pbu1kuUD+5UD/jYNvETVR54FOPCmGswgVeo7
         Ch/C1b5RsZ932N6VP23ERsufIXxu0zzNxT/1+iZNFtyVRCIJD3UPnIHi9Ha8YrncvX+2
         xZ+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610741; x=1798215541;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NNf595GsgSKfz42NCwlQNUiXdb/IKHWxTZFg+6lSb9Y=;
        b=JZYoBlnLb4aGPdmmM28VCwtJwriW1m5PNtjwmz2Bq0pORHZt1YD40sLuwCYUgtffHU
         O5nIUUV2E9VJFu9uSdJfRc2BdqmUVQjWLaixj4ifPws1hpMZH233VkIZbaw4dY04IjGM
         /UUtFYhfsWGuAjVU4Q2HNGx2dBZtE3sAigqQfNW6P1Au1BtvsLNpJzCYKkt6Xblf64/M
         6y9vZWEcJFUaNq31pQoPS2UVw5g12njdiQg1mr3Vl/ekEXn9b71B8v+r67Z7vKan6tJ2
         6uZ4hkOjVTOWT+uN0+mtQvpM7l1alfRphoE8TKPJvQdf3oYzW7l72eDZpwq4uz7SEM+x
         kUWw==
X-Forwarded-Encrypted: i=1; AL+hErFlCeUqIrMWf/EEDeWc/qH0THQK6jxSzeY+Uvm9ks+no4kXaWcA6Ej/TiKFpQw3d0NS+qj8vU9Kj+DO/MQ=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEeD1J9A3vongD3Pem32jo84vQyFh2XG/oSQ5SU1bAmzOiNr2kF
	duY2mJD+CLjWT98+/ocGhQuN1+MFVGQpKytWLkBYoP5gU0CB8Zy39ehkIa9A1F3GZ0xJYVBeuLG
	l+A361dNc9PS7NW2At9HvcWknk0xJk1LGtw==
X-Received: from pjps5.prod.google.com ([2002:a17:90a:a105:b0:3b4:3183:3616])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:524d:b0:3b0:ab34:afc8 with SMTP id 98e67ed59e1d1-3b98f67339cmr2199560a91.20.1797610740548;
 Fri, 18 Dec 2026 08:19:00 -0800 (PST)
Date: Fri, 18 Dec 2026 16:18:49 +0000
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
Message-ID: <20261218161849.1123932-1-rathodpriyank@google.com>
Subject: [PATCH] PCI/ERR: Don't report recovery of devices disconnected before resume
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: "Oliver O'Halloran" <oohall@gmail.com>, Sinan Kaya <okaya@kernel.org>, Keith Busch <kbusch@kernel.org>, 
	linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If a device is disconnected (error_state pci_channel_io_perm_failure) or
removed from the bus after error_detected() was broadcast, e.g. because
of a concurrent surprise or safe removal, report_resume() either cannot
move it back to pci_channel_io_normal or never sees it at all.  In the
former case, report_resume() silently skips ->resume() while still
emitting a PCI_ERS_RESULT_RECOVERED uevent and leaving the driver in the
frozen state it entered in error_detected(); in both cases,
pcie_do_recovery() still logs and returns success, causing
edr_handle_event() to report EDR_OST_SUCCESS to firmware even though the
hierarchy was disconnected or removed.

- Track the number of devices visited in report_error_detected().
- In pci_walk_bridge(), only fall back to invoking the callback on bridge
  itself when !pci_is_bridge(bridge) (RCEC or RCiEP).  Otherwise a
  concurrent safe removal that clears bridge->subordinate causes
  pci_walk_bridge() to invoke report_resume() on the removed bridge,
  incrementing the resumed count and emitting a spurious RECOVERED uevent.
- In report_resume(), skip devices already marked PCI_DEV_REMOVED.  When
  pci_dev_set_io_state() fails because the device is disconnected, deliver
  error_detected(pci_channel_io_perm_failure) to the driver, emit a
  PCI_ERS_RESULT_DISCONNECT uevent, and count resumed versus disconnected
  devices.
- Treat recovery as failed if bridge itself is disconnected or marked
  PCI_DEV_REMOVED (even if report_resume() raced ahead of surprise removal
  and visited a child first), or if no devices were resumed even though
  devices were visited in error_detected() or disconnected before resume
  or the error source is a subordinate device (dev != bridge).  Empty
  active ports keep their existing behavior.  When recovery fails, log and
  return PCI_ERS_RESULT_DISCONNECT so edr_handle_event() reports
  EDR_OST_FAILED to firmware.
- On fatal recovery (state == pci_channel_io_frozen), if recovery failed
  after report_resume() and host->native_aer is set, also call
  pci_aer_clear_fatal_status(dev) so sticky fatal error bits on an active
  error-reporting Port are not left latched for subsequent AER
  interrupts.  Restricting this to pci_channel_io_frozen avoids clearing
  a concurrently latched fatal error during non-fatal recovery.
- If bridge remains active and surviving siblings were resumed while
  others disconnected, keep returning PCI_ERS_RESULT_RECOVERED (logging
  the disconnected count) so edr_handle_event() still clears
  PCI_EXP_DEVSTA on the active Port and reports EDR_OST_SUCCESS rather
  than telling firmware recovery failed while surviving downstream devices
  are running live I/O.  The remaining devices have already been resumed
  at this point, so the failed: path, which notifies all devices of a
  permanent failure, is not taken.

Fixes: a6bd101b8f84 ("PCI: Unify device inaccessible")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
Notes:
I verified this patch on both bare-metal hardware and QEMU q35:

1. Bare-metal x86_64 server with an isolated PCIe Root Port (supporting
   DPC Software Trigger, RP Extensions, and native AER) connected to an
   NVMe SSD bound to the nvme driver, capturing kernel uevents via
   udevadm monitor and recovery traces via ftrace function_graph. After
   triggering DPC containment via DPC Software Trigger:
   - Control (normal recovery): succeeds unchanged on both base and
     patched kernels (nvme resets and resumes,
     ERROR_EVENT=SUCCESSFUL_RECOVERY is emitted, and I/O continues).
   - Pure userspace removal of the NVMe endpoint via sysfs during
     dpc_reset_link() (after report_error_detected() visited the
     endpoint, leaving 0 devices for report_resume()): without this
     patch, pcie_do_recovery() falsely logs "device recovery successful"
     and returns PCI_ERS_RESULT_RECOVERED; with this patch, it clears
     fatal AER status on the Root Port, logs "device recovery failed",
     and returns PCI_ERS_RESULT_DISCONNECT.
   - Marking the NVMe endpoint disconnected (pci_channel_io_perm_failure)
     right after dpc_reset_link() returns and before report_resume()
     runs (via a kretprobe test module): without this patch,
     report_resume() skips ->resume() without notifying nvme of
     permanent failure, still emits ERROR_EVENT=SUCCESSFUL_RECOVERY
     (DEVICE_ONLINE=1), skips pci_aer_clear_fatal_status(), and returns
     PCI_ERS_RESULT_RECOVERED; with this patch, report_resume() invokes
     nvme's error_detected(pci_channel_io_perm_failure), emits
     ERROR_EVENT=FAILED_RECOVERY (DEVICE_ONLINE=0), clears fatal AER
     status on the Root Port, logs "device recovery failed", and returns
     PCI_ERS_RESULT_DISCONNECT (0 warnings or MCEs).

2. QEMU q35 (exact commit, pcie_ports=native, CONFIG_PROVE_LOCKING=y,
   CONFIG_DEBUG_ATOMIC_SLEEP=y) with fatal AER (MALF_TLP) injection:
   - Single endpoint disconnected before report_resume(), bridge
     safe-removed (bridge->subordinate == NULL, PCI_DEV_REMOVED set),
     endpoint marked PCI_DEV_REMOVED, partial 1-of-2 sibling disconnect
     ("device recovery successful (1 disconnected)"), and normal fatal
     AER recovery on stock e1000e all passed with 0 lockdep or
     atomic-sleep warnings.

Note on overlap: this patch touches drivers/pci/pcie/err.c alongside my
separate 4-patch PCI/ERR recovery series ("PCI/ERR: Release pci_bus_sem
around error recovery callbacks", etc.); I am happy to rebase it on top
of that series if preferred.

 drivers/pci/pcie/err.c | 87 +++++++++++++++++++++++++++++++++++-------
 1 file changed, 73 insertions(+), 14 deletions(-)

diff --git a/drivers/pci/pcie/err.c b/drivers/pci/pcie/err.c
index a450146fb285..3b5897bcb3f8 100644
--- a/drivers/pci/pcie/err.c
+++ b/drivers/pci/pcie/err.c
@@ -50,9 +50,14 @@ static pci_ers_result_t merge_result(enum pci_ers_result orig,
 	return orig;
 }
 
+struct pci_ers_detect_data {
+	pci_ers_result_t status;
+	unsigned int visited;
+};
+
 static int report_error_detected(struct pci_dev *dev,
 				 pci_channel_state_t state,
-				 enum pci_ers_result *result)
+				 struct pci_ers_detect_data *detect)
 {
 	struct pci_driver *pdrv;
 	pci_ers_result_t vote;
@@ -85,7 +90,8 @@ static int report_error_detected(struct pci_dev *dev,
 		vote = err_handler->error_detected(dev, state);
 	}
 	pci_uevent_ers(dev, vote);
-	*result = merge_result(*result, vote);
+	detect->status = merge_result(detect->status, vote);
+	detect->visited++;
 	device_unlock(&dev->dev);
 	return 0;
 }
@@ -169,21 +175,45 @@ static int report_slot_reset(struct pci_dev *dev, void *data)
 	return 0;
 }
 
+struct pci_ers_resume_data {
+	unsigned int resumed;
+	unsigned int disconnected;
+};
+
 static int report_resume(struct pci_dev *dev, void *data)
 {
+	struct pci_ers_resume_data *resume = data;
 	struct pci_driver *pdrv;
 	const struct pci_error_handlers *err_handler;
 
 	device_lock(&dev->dev);
 	pdrv = dev->driver;
-	if (!pci_dev_set_io_state(dev, pci_channel_io_normal) ||
-	    !pdrv || !pdrv->err_handler || !pdrv->err_handler->resume)
+	if (test_bit(PCI_DEV_REMOVED, &dev->priv_flags))
+		goto unlock;
+	if (!pci_dev_set_io_state(dev, pci_channel_io_normal)) {
+		/*
+		 * The device has been disconnected, e.g. by a concurrent
+		 * surprise removal.  It will not get ->resume(), so tell
+		 * its driver instead of leaving it in the frozen state.
+		 */
+		if (pdrv && pdrv->err_handler &&
+		    pdrv->err_handler->error_detected)
+			pdrv->err_handler->error_detected(dev,
+						pci_channel_io_perm_failure);
+		pci_uevent_ers(dev, PCI_ERS_RESULT_DISCONNECT);
+		resume->disconnected++;
+		goto unlock;
+	}
+
+	resume->resumed++;
+	if (!pdrv || !pdrv->err_handler || !pdrv->err_handler->resume)
 		goto out;
 
 	err_handler = pdrv->err_handler;
 	err_handler->resume(dev);
 out:
 	pci_uevent_ers(dev, PCI_ERS_RESULT_RECOVERED);
+unlock:
 	device_unlock(&dev->dev);
 	return 0;
 }
@@ -198,17 +228,19 @@ static int report_resume(struct pci_dev *dev, void *data)
  * any bridged devices on buses under this bus.  Call the provided callback
  * on each device found.
  *
- * If the device provided has no subordinate bus, e.g., an RCEC or RCiEP,
- * call the callback on the device itself.
+ * If the device provided is not a bridge, e.g., an RCEC or RCiEP, call
+ * the callback on the device itself.
  */
 static void pci_walk_bridge(struct pci_dev *bridge,
 			    int (*cb)(struct pci_dev *, void *),
 			    void *userdata)
 {
-	if (bridge->subordinate)
-		pci_walk_bus(bridge->subordinate, cb, userdata);
-	else
+	if (pci_is_bridge(bridge)) {
+		if (bridge->subordinate)
+			pci_walk_bus(bridge->subordinate, cb, userdata);
+	} else {
 		cb(bridge, userdata);
+	}
 }
 
 pci_ers_result_t pcie_do_recovery(struct pci_dev *dev,
@@ -217,8 +249,13 @@ pci_ers_result_t pcie_do_recovery(struct pci_dev *dev,
 {
 	int type = pci_pcie_type(dev);
 	struct pci_dev *bridge;
-	pci_ers_result_t status = PCI_ERS_RESULT_CAN_RECOVER;
+	pci_ers_result_t status;
 	struct pci_host_bridge *host = pci_find_host_bridge(dev->bus);
+	struct pci_ers_detect_data detect = {
+		.status = PCI_ERS_RESULT_CAN_RECOVER,
+	};
+	struct pci_ers_resume_data resume = {};
+	bool failed;
 
 	/*
 	 * If the error was detected by a Root Port, Downstream Port, RCEC,
@@ -241,9 +278,10 @@ pci_ers_result_t pcie_do_recovery(struct pci_dev *dev,
 
 	pci_dbg(bridge, "broadcast error_detected message\n");
 	if (state == pci_channel_io_frozen)
-		pci_walk_bridge(bridge, report_frozen_detected, &status);
+		pci_walk_bridge(bridge, report_frozen_detected, &detect);
 	else
-		pci_walk_bridge(bridge, report_normal_detected, &status);
+		pci_walk_bridge(bridge, report_normal_detected, &detect);
+	status = detect.status;
 
 	if (status == PCI_ERS_RESULT_CAN_RECOVER) {
 		status = PCI_ERS_RESULT_RECOVERED;
@@ -269,7 +307,17 @@ pci_ers_result_t pcie_do_recovery(struct pci_dev *dev,
 		goto failed;
 
 	pci_dbg(bridge, "broadcast resume message\n");
-	pci_walk_bridge(bridge, report_resume, &status);
+	pci_walk_bridge(bridge, report_resume, &resume);
+
+	/*
+	 * Recovery failed if the bridge itself is disconnected or removed, or
+	 * if no devices were resumed even though devices were present when
+	 * recovery started (or were disconnected before resume).
+	 */
+	failed = pci_dev_is_disconnected(bridge) ||
+		 test_bit(PCI_DEV_REMOVED, &bridge->priv_flags) ||
+		 (!resume.resumed &&
+		  (resume.disconnected || detect.visited || dev != bridge));
 
 	/*
 	 * If we have native control of AER, clear error status in the device
@@ -281,11 +329,22 @@ pci_ers_result_t pcie_do_recovery(struct pci_dev *dev,
 		pcie_capability_write_word(dev, PCI_EXP_DEVSTA,
 					   PCI_EXP_DEVSTA_UNC_MASK);
 		pci_aer_clear_nonfatal_status(dev);
+		if (failed && state == pci_channel_io_frozen)
+			pci_aer_clear_fatal_status(dev);
 	}
 
 	pci_walk_bridge(bridge, pci_pm_runtime_put, NULL);
 
-	pci_info(bridge, "device recovery successful\n");
+	if (failed) {
+		pci_info(bridge, "device recovery failed\n");
+		return PCI_ERS_RESULT_DISCONNECT;
+	}
+
+	if (resume.disconnected)
+		pci_info(bridge, "device recovery successful (%u disconnected)\n",
+			 resume.disconnected);
+	else
+		pci_info(bridge, "device recovery successful\n");
 	return status;
 
 failed:

base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e

