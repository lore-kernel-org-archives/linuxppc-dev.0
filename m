Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BCC6606A32D
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 20:48:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mn69PCUw
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrfrd3y7vz3c7R;
	Sat, 19 Dec 2026 07:48:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1045"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797626929;
	cv=none; b=OxHXqXhScLF8DyEFtTor3WnP5Xlbl3DnLFXBim4BeISWryhg9MMzs2RPRbZFewdaBFZ/ubspLaTsAr0GX5xyaYdlcOufxZg2GDXUpYWR7r3k2MSwikcyUxvrepr/CLs4VdWnOWSPz/y+LoGIGU5t8IQqVgFFAgZcGWb1apIy4/+o+M99cCE2UGbsGujgEibeX+hZ9t9o8Sp2F/Ze4pqJFIMheKsbDlhUxPRomLWx5Vv00KysktX2ultT7h8soZhKH6iJ0ljvr2aHnYOnMXcWfLFNfmnbZ02CStkEsBNUrWyUcgQqa0ZPJRy+chNILtzhE86YT+IGnxQNaO1583h+9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797626929; c=relaxed/relaxed;
	bh=dFftSmE0WS8cNS2El2L7O9MfeapkQAQsXAOb+upMb+Q=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=Z35HpfB/MMUU8DmHDr+ZdefH1F6V43qGF6/LFb0oCBA5cjTbVgz7szcT+p7A4FTIwEjwVlNDjTCzU2J+ZlHDKhhwNF9J4rjdFxENi/H+3tyeqGWVLFCq0apjCYv8mdiF27jsyC5FInX6X5mvUz3hzK7TJIuwl9v1zqMyw/nueFSolE32gSQLhjiOGULWsUM4d57zNp8/hlPGAfCDlx/StZkceSTitiLVunzAUjrKq01XdfR5bESqMOKAV7Adx3znBn+0fALR2jbpEXeApuTTosTzE3V4pHn46mmQWrM2itWLLpA/MRfhlltrZrn+pmmKt6xgtWjY+BJADMN4qST27g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mn69PCUw; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1045; helo=mail-pj1-x1045.google.com; envelope-from=3kpwlaw0kdfki1k8f4gi9p1eb7ff7c5.3fdc9elogg3-45mc9jkj.fqc12j.fi7@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mn69PCUw;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--rathodpriyank.bounces.google.com (client-ip=2607:f8b0:4864:20::1045; helo=mail-pj1-x1045.google.com; envelope-from=3kpwlaw0kdfki1k8f4gi9p1eb7ff7c5.3fdc9elogg3-45mc9jkj.fqc12j.fi7@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1045.google.com (mail-pj1-x1045.google.com [IPv6:2607:f8b0:4864:20::1045])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrfrY3Y8xz3bwd
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 07:48:45 +1100 (AEDT)
Received: by mail-pj1-x1045.google.com with SMTP id 98e67ed59e1d1-3b959e3574aso1911697a91.0
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 12:48:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797626923; x=1798231723; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dFftSmE0WS8cNS2El2L7O9MfeapkQAQsXAOb+upMb+Q=;
        b=mn69PCUwqSxdygVECyPt25O71SRYJzblqOX8YzSso8SxeFFBhIeMxn9GGLISpZWxJF
         MvLWeL2CWlaMfhMhIHlAshL0ZtokC6ZaCzz4x5pHOJn7vA+NTNN6i3An3b+wBoA13Hsz
         ZsORFUz8BAmy7UAily4hHMv87x0bmmqJU89GQsWWqq+3lUGAaOs7g7S8hfssswh/RlfR
         VbzkY5jnCvAG56fyYfohC6zt8b5LxgsIbDphC//xqpbNTl4NCmUjOKo0F5w5k/rjr3SV
         RWkXgTJVEMhNc+K1ssbaLGzvz5yRA6dEHRO5yMJORUgpAYwLmLlX6BSjnGpvwwE/ZAmL
         Ofmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797626923; x=1798231723;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dFftSmE0WS8cNS2El2L7O9MfeapkQAQsXAOb+upMb+Q=;
        b=d355p5rQ9ykvLsDy4tUHnh9L1IT0MSTTiXUpysW3wRyo+vbcfjteBhKOVOTI3WM3Oa
         v2h/8U+KsVlP9Hqj7WhzpgnFXBDuDtgKyS06hajrztCz58Jk6wHgcgSDiYj+txtNQTfz
         8Ey4OiXaxoxm0VOGybQrb2GuGWwo4PJKGdLlVkXvWW6uec+pZdaPtfjJ7R0w5Q9EBFDA
         O4pNi618pJUBvETuqFkrmJvx4+1IFRKWJEtGsvEvxI1tG8aKTRgXILpFqNBpVkQ17AWA
         hNLgYkTT7A0zmKLcXectqHlTPShho3EwB5Q5YJEtL9N1Tmb/8g8P+HxCsJM3ql6QhzvA
         9VJg==
X-Forwarded-Encrypted: i=1; AL+hErF4H/MHmTTZpR+GqJEeNyaxf+UzOts8qaQo/xQHCdGXakWwKn4PY4tupj8YONkRBh9UN7DQpNuPO1+bNEc=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uE4aniEkFrO7SBo6FdD6GwyXmsV1PwNL7mphh5iRIvVgSLiyQhj
	3ow/CndM5LBAAgU0m+/zogBLsiI2FGtOifpindwOz6S2vPPdkP12aChduCY8gmk01xT0MF0RaEP
	HdqHkeIWBWw7dcs3b5RMvuxW5DjRa63QI4w==
X-Received: from pjbbr23.prod.google.com ([2002:a17:90b:f17:b0:3b4:f08d:1db6])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2604:b0:3b0:9e2c:9b5f with SMTP id 98e67ed59e1d1-3b96fad1272mr4786309a91.2.1797626922504;
 Fri, 18 Dec 2026 12:48:42 -0800 (PST)
Date: Fri, 18 Dec 2026 20:48:39 +0000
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
Message-ID: <20261218204840.2828292-2-rathodpriyank@google.com>
Subject: [PATCH v2 1/2] PCI/AER: Expose AER configuration registers through sysfs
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

Expose per-device AER configuration attributes under
/sys/bus/pci/devices/<dev>/aer/ for AER-capable PCIe devices:

- uncorrectable_mask, uncorrectable_severity, and correctable_mask
  (base-16 hex, preserving existing RsvdP bits, rejecting new RsvdP
  bits, and forcing Undefined bit 0 to 1b in Uncorrectable Error Mask
  per PCIe r7.0 Table 7-149)
- ecrc_gen_enable and ecrc_check_enable (non-VF, gated on capability
  bits)
- root_error_command bits [2:0] (Root Ports and RCECs only, requiring
  an active AER port driver binding, deferring writes while IRQ is
  disabled, reading PCI_ERR_ROOT_STATUS first and W1C-clearing only
  currently set stale latches for newly enabled classes per PCIe r7.0
  sec 6.2.4.1.2 & sec 7.8.4.10 Table 7-156 when enabling a class whose
  shared status bits are not already live so already-enabled classes,
  still-disabled sibling classes, and SFW bits [10:9] are preserved and
  aer_inject XOR emulation cannot toggle unset bits, preserving bits
  [31:3] including r7.0 RC ECS SFW bits, filtering aer_irq() status
  consumption and W1C acknowledgment against the enabled classes in
  [2:0] without disturbing disabled classes or SFW bits [10:9],
  invalidating stale (UNCOR_RCV == 0) or half-enabled wrong-class
  (FIRST_FATAL mismatch) ERR_SRC IDs and setting MULTI_UNCOR_RCV when
  both classes or lingering latches are active, filtering
  PCI_ERR_UNCOR_SEVER in is_error_source() /
  aer_get_device_error_info() while preserving masked bits in
  info->status when only one uncorrectable class is enabled or when
  draining a lingering single-class latch with UNCOR_RCV == 0, and
  preserving disabled error-class and SFW status bits in
  pci_aer_raw_clear_status(), aer_enable_rootport(),
  aer_disable_rootport(), aer_root_reset(), and pcie_do_recovery())

Restrict access to CAP_SYS_ADMIN (0600, or 0400 read-only when AER is
disabled, non-native, or on VFs), enforce kernel lockdown, and bail out
early on disconnected devices before runtime PM.  Use
pci_config_pm_runtime_get() for read-only sysfs attributes so D3hot
devices are not woken on reads, and a shared aer_pm_runtime_get_active()
helper for sysfs writes and pci_aer_mask_cor_error() so D3hot/D3cold
devices are resumed to D0 and pinned active when runtime PM is enabled,
writes still succeed during the enumeration window between
pci_device_add() (sysfs published, KOBJ_ADD emitted) and
pci_bus_add_device() (pm_runtime_enable()) where pci_pm_init() has
already powered the device to D0 and marked it RPM_ACTIVE while
last_status == RPM_INVALID (via RPM_TRANSPARENT fallback), and
runtime-suspended disabled devices or D3cold devices are rejected with
-EACCES after settling any in-flight transition via pm_runtime_barrier().

Split serialization into two regular spinlock_t locks (avoiding
raw_spinlock_t across PCI config ops that may take non-raw spinlocks on
CONFIG_PCI_LOCKLESS_CONFIG architectures): aer_info->lock (acquired with
spin_lock_irqsave() because pci_restore_state() ->
pci_restore_aer_state() can be invoked from timer softirqs) for AER
config RMWs and saved capability state updates (including
pci_save_aer_state(), pci_restore_aer_state(),
pci_store_saved_state(), pci_load_saved_state(),
pci_aer_unmask_internal_errors(), and pci_mask_replay_timer_timeout()
via pci_aer_mask_cor_error()), and cacheline-aligned aer_info->irq_lock
grouped with root_err_cmd, fast_cmd, aer_irq_bound, and aer_irq_enabled
for Root Port / RCEC aer_irq() status consumption,
pci_aer_raw_clear_status() Root Error Status clears,
__pci_restore_aer_state() Root Error Command restores,
root_error_command updates, and AER IRQ enable/disable/bind transitions.
Keep fast_cmd as a superset of hardware-enabled classes across enable,
restore, and update transitions, flush posted ECAM writes to
PCI_ERR_ROOT_COMMAND with a config readback and mb() before narrowing
fast_cmd, and re-read PCI_ERR_ROOT_STATUS under irq_lock in __aer_irq()
so aer_irq() returns IRQ_NONE locklessly without config reads when
disabled, skips irq_lock even when disabled-class status bits remain
latched, and never acknowledges stale pre-clear status.  In
aer_root_reset() and aer_enable_rootport(), clear enabled Root Error
Status bits and re-enable Root Error Command under a single
pci_cfg_access_lock, aer_info->lock, and aer_info->irq_lock critical
section (and atomically disable interrupts and clear enabled Root Error
Status in aer_disable_rootport()) so concurrent root_error_command
updates cannot leave stale latches for newly enabled classes.  Disable
firmware- or kexec-enabled Root Error Command bits via aer_disable_irq()
before devm_request_threaded_irq() in aer_probe() so pending
level-triggered INTx lines cannot storm before aer_enable_rootport(),
keep root_err_cmd and IRQ binding/enabled state authoritative for
PCI_ERR_ROOT_COMMAND[2:0] on native AER restores, and guard
__aer_enable_irq() against re-enabling interrupts after aer_remove().

Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 .../ABI/testing/sysfs-bus-pci-devices-aer     |   95 +
 drivers/pci/pci.c                             |   12 +-
 drivers/pci/pci.h                             |   33 +-
 drivers/pci/pcie/aer.c                        | 1572 ++++++++++++++++-
 drivers/pci/pcie/err.c                        |   56 +-
 drivers/pci/quirks.c                          |    5 +-
 6 files changed, 1663 insertions(+), 110 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-bus-pci-devices-aer b/Documentation/ABI/testing/sysfs-bus-pci-devices-aer
index 1d7d91a564c1..943a390013a1 100644
--- a/Documentation/ABI/testing/sysfs-bus-pci-devices-aer
+++ b/Documentation/ABI/testing/sysfs-bus-pci-devices-aer
@@ -178,3 +178,98 @@ Description:	Ratelimit burst for non-fatal uncorrectable error logs.
 
 		Writing 0, or any negative value, suppresses all logs
 		unless the interval attribute is also 0.
+
+PCIe AER configuration registers
+--------------------------------
+
+These attributes show up under AER-capable PCIe devices (with ECRC attributes
+further gated on non-VF ECRC capability bits and root_error_command restricted
+to Root Ports and Root Complex Event Collectors). They expose per-device AER
+configuration registers for CAP_SYS_ADMIN users.
+
+What:		/sys/bus/pci/devices/<dev>/aer/uncorrectable_mask
+Date:		December 2026
+KernelVersion:	7.5.0
+Contact:	linux-pci@vger.kernel.org
+Description:	Read or write the AER Uncorrectable Error Mask register
+		(offset 08h, PCIe r7.0 sec 7.8.4.3) in base-16 hexadecimal
+		format (with or without a 0x prefix, e.g. 0x04400000).
+		Exposed only for AER-capable PCIe devices with CAP_SYS_ADMIN
+		permissions (0600, or read-only 0400 when AER is disabled via
+		pci=noaer/pci=nomsi, firmware retains AER ownership, or on
+		SR-IOV Virtual Functions).  Writes respect kernel lockdown,
+		preserve existing RsvdP bits [3:1] and [11:6] (rejecting
+		attempts to set new RsvdP bits with -EINVAL), force bit 0
+		(Undefined) to 1b per PCIe r7.0 Table 7-149, and update the
+		saved AER capability state across resets and resumes.
+
+		When changing uncorrectable error policy, update
+		uncorrectable_severity before unmasking bits here (and mask
+		bits before escalating severity to Fatal) to avoid a transient
+		Fatal+Unmasked window triggering DPC.
+
+What:		/sys/bus/pci/devices/<dev>/aer/uncorrectable_severity
+Date:		December 2026
+KernelVersion:	7.5.0
+Contact:	linux-pci@vger.kernel.org
+Description:	Read or write the AER Uncorrectable Error Severity register
+		(offset 0Ch, PCIe r7.0 sec 7.8.4.4) in base-16 hexadecimal
+		format (0 = Non-Fatal, 1 = Fatal).  Same CAP_SYS_ADMIN
+		visibility (0600, or 0400 read-only), lockdown, RsvdP
+		preservation (bits [3:1], [11:6] and Undefined bit 0 preserved
+		as read), and saved-state persistence as uncorrectable_mask.
+
+What:		/sys/bus/pci/devices/<dev>/aer/correctable_mask
+Date:		December 2026
+KernelVersion:	7.5.0
+Contact:	linux-pci@vger.kernel.org
+Description:	Read or write the AER Correctable Error Mask register
+		(offset 14h, PCIe r7.0 sec 7.8.4.6) in base-16 hexadecimal
+		format.  Same CAP_SYS_ADMIN visibility (0600, or 0400
+		read-only), lockdown, RsvdP preservation (bits outside
+		[0, 6..8, 12..15] preserved, setting new RsvdP bits returns
+		-EINVAL), and saved-state persistence as uncorrectable_mask.
+
+What:		/sys/bus/pci/devices/<dev>/aer/ecrc_gen_enable
+Date:		December 2026
+KernelVersion:	7.5.0
+Contact:	linux-pci@vger.kernel.org
+Description:	Read or write ECRC Generation Enable (AER Capabilities and
+		Control register offset 18h bit 6, PCIe r7.0 sec 7.8.4.7)
+		as a boolean (0 or 1).  Exposed only on non-VF AER-capable
+		devices where ECRC Generation Capable (bit 5) is set (0600,
+		or 0400 read-only when AER is non-native or disabled).  Per-
+		device writes override boot-time pcie_ecrc policy and persist
+		in saved AER capability state.
+
+What:		/sys/bus/pci/devices/<dev>/aer/ecrc_check_enable
+Date:		December 2026
+KernelVersion:	7.5.0
+Contact:	linux-pci@vger.kernel.org
+Description:	Read or write ECRC Check Enable (AER Capabilities and
+		Control register offset 18h bit 8, PCIe r7.0 sec 7.8.4.7)
+		as a boolean (0 or 1).  Exposed only on non-VF AER-capable
+		devices where ECRC Check Capable (bit 7) is set (0600, or
+		0400 read-only when AER is non-native or disabled).  Per-
+		device writes override boot-time pcie_ecrc policy and persist
+		in saved AER capability state.
+
+What:		/sys/bus/pci/devices/<dev>/aer/root_error_command
+Date:		December 2026
+KernelVersion:	7.5.0
+Contact:	linux-pci@vger.kernel.org
+Description:	Read or write the OS interrupt enable bits [2:0]
+		(Correctable, Non-Fatal, and Fatal Error Reporting Enable)
+		of the Root Error Command register (offset 2Ch, PCIe r7.0
+		sec 7.8.4.9) in base-16 hexadecimal format (0x0..0x7).
+		Exposed only on Root Ports and Root Complex Event Collectors
+		(0600, or 0400 read-only when AER is non-native or disabled).
+		Writes require the AER port service driver to be bound (returns
+		-ENODEV otherwise), preserve bits [31:3] (including PCIe r7.0
+		RC ECS SFW handling bits), W1C-clear stale Root Error Status
+		latches (offset 30h, PCIe r7.0 sec 7.8.4.10) for newly enabled
+		classes before enabling them (when neither uncorrectable class
+		was previously enabled, so live sibling interrupts are never
+		disturbed), filter AER interrupt handling against the enabled
+		classes in [2:0], and reject values outside 0x0..0x7 with
+		-EINVAL.
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 0960ae1a7e47..b672032e3492 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -1924,7 +1924,12 @@ struct pci_saved_state *pci_store_saved_state(struct pci_dev *dev)
 	cap = state->cap;
 	hlist_for_each_entry(tmp, &dev->saved_cap_space, next) {
 		size_t len = sizeof(struct pci_cap_saved_data) + tmp->cap.size;
-		memcpy(cap, &tmp->cap, len);
+
+		if (tmp->cap.cap_extended &&
+		    tmp->cap.cap_nr == PCI_EXT_CAP_ID_ERR)
+			pci_aer_store_saved_state(dev, cap, &tmp->cap);
+		else
+			memcpy(cap, &tmp->cap, len);
 		cap = (struct pci_cap_saved_data *)((u8 *)cap + len);
 	}
 	/* Empty cap_save terminates list */
@@ -1959,7 +1964,10 @@ int pci_load_saved_state(struct pci_dev *dev,
 		if (!tmp || tmp->cap.size != cap->size)
 			return -EINVAL;
 
-		memcpy(tmp->cap.data, cap->data, tmp->cap.size);
+		if (cap->cap_extended && cap->cap_nr == PCI_EXT_CAP_ID_ERR)
+			pci_aer_load_saved_state(dev, &tmp->cap, cap);
+		else
+			memcpy(tmp->cap.data, cap->data, tmp->cap.size);
 		cap = (struct pci_cap_saved_data *)((u8 *)cap +
 		       sizeof(struct pci_cap_saved_data) + cap->size);
 	}
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 063fd30c93f4..cbbfe5efd4b9 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -8,6 +8,7 @@
 #include <linux/bitfield.h>
 #include <linux/pci.h>
 #include <linux/pci-p2pdma.h>
+#include <linux/string.h>
 #include <trace/events/pci.h>
 
 struct pcie_tlp_log;
@@ -894,6 +895,7 @@ static inline bool pci_dev_binding_disallowed(struct pci_dev *dev)
  * @id: Value from register PCI_ERR_ROOT_ERR_SRC
  * @severity: AER severity, 0-UNCOR Non-fatal, 1-UNCOR fatal, 2-COR
  * @root_ratelimit_print: Flag to log or not log the root's error. 0=NotLog/1=Log
+ * @filter_uncor_severity: Filter uncorrectable status bits by PCI_ERR_UNCOR_SEVER
  * @id_valid: Whether @id is a valid value.  Some Root Ports report an invalid
  *	Error Source ID, necessitating a search for the error-signaling device
  *	in the hierarchy below the Root Port.
@@ -919,7 +921,8 @@ struct aer_err_info {
 
 	unsigned int severity:2;
 	unsigned int root_ratelimit_print:1;
-	unsigned int __pad1:3;
+	unsigned int filter_uncor_severity:1;
+	unsigned int __pad1:2;
 	unsigned int id_valid:1;
 	unsigned int multi_error_valid:1;
 
@@ -1434,19 +1437,47 @@ void pci_aer_exit(struct pci_dev *dev);
 extern const struct attribute_group aer_stats_attr_group;
 extern const struct attribute_group aer_attr_group;
 void pci_aer_clear_fatal_status(struct pci_dev *dev);
+u32 pci_aer_root_err_cmd(struct pci_dev *dev);
 int pci_aer_clear_status(struct pci_dev *dev);
 int pci_aer_raw_clear_status(struct pci_dev *dev);
 void pci_save_aer_state(struct pci_dev *dev);
 void pci_restore_aer_state(struct pci_dev *dev);
+void pci_aer_store_saved_state(struct pci_dev *dev,
+			       struct pci_cap_saved_data *dst,
+			       const struct pci_cap_saved_data *src);
+void pci_aer_load_saved_state(struct pci_dev *dev,
+			      struct pci_cap_saved_data *dst,
+			      const struct pci_cap_saved_data *src);
+void pci_aer_mask_cor_error(struct pci_dev *dev, u32 bits);
 #else
 static inline void pci_no_aer(void) { }
 static inline void pci_aer_init(struct pci_dev *d) { }
 static inline void pci_aer_exit(struct pci_dev *d) { }
 static inline void pci_aer_clear_fatal_status(struct pci_dev *dev) { }
+static inline u32 pci_aer_root_err_cmd(struct pci_dev *dev)
+{
+	return PCI_ERR_ROOT_CMD_COR_EN | PCI_ERR_ROOT_CMD_NONFATAL_EN |
+	       PCI_ERR_ROOT_CMD_FATAL_EN;
+}
 static inline int pci_aer_clear_status(struct pci_dev *dev) { return -EINVAL; }
 static inline int pci_aer_raw_clear_status(struct pci_dev *dev) { return -EINVAL; }
 static inline void pci_save_aer_state(struct pci_dev *dev) { }
 static inline void pci_restore_aer_state(struct pci_dev *dev) { }
+static inline void pci_aer_store_saved_state(struct pci_dev *dev,
+					     struct pci_cap_saved_data *dst,
+					     const struct pci_cap_saved_data *src)
+{
+	memcpy(dst, src, sizeof(*src) + src->size);
+}
+
+static inline void pci_aer_load_saved_state(struct pci_dev *dev,
+					    struct pci_cap_saved_data *dst,
+					    const struct pci_cap_saved_data *src)
+{
+	memcpy(dst->data, src->data, dst->size);
+}
+
+static inline void pci_aer_mask_cor_error(struct pci_dev *dev, u32 bits) { }
 #endif
 
 #ifdef CONFIG_ACPI
diff --git a/drivers/pci/pcie/aer.c b/drivers/pci/pcie/aer.c
index 1973b6eba6b3..17adfba91f10 100644
--- a/drivers/pci/pcie/aer.c
+++ b/drivers/pci/pcie/aer.c
@@ -16,20 +16,27 @@
 #define dev_fmt pr_fmt
 
 #include <linux/bitops.h>
+#include <linux/build_bug.h>
+#include <linux/cache.h>
+#include <linux/capability.h>
 #include <linux/cper.h>
 #include <linux/dev_printk.h>
 #include <linux/pci.h>
 #include <linux/pci-acpi.h>
 #include <linux/sched.h>
+#include <linux/security.h>
 #include <linux/kernel.h>
 #include <linux/errno.h>
 #include <linux/pm.h>
+#include <linux/pm_runtime.h>
 #include <linux/init.h>
 #include <linux/interrupt.h>
 #include <linux/delay.h>
 #include <linux/kfifo.h>
+#include <linux/lockdep.h>
 #include <linux/ratelimit.h>
 #include <linux/slab.h>
+#include <linux/spinlock.h>
 #include <linux/vmcore_info.h>
 #include <acpi/apei.h>
 #include <acpi/ghes.h>
@@ -49,6 +56,8 @@
 struct aer_err_source {
 	u32 status;			/* PCI_ERR_ROOT_STATUS */
 	u32 id;				/* PCI_ERR_ROOT_ERR_SRC */
+	bool uncor_id_invalid;
+	bool filter_uncor_severity;
 };
 
 struct aer_rpc {
@@ -94,6 +103,97 @@ struct aer_info {
 	/* Ratelimits for errors */
 	struct ratelimit_state correctable_ratelimit;
 	struct ratelimit_state nonfatal_ratelimit;
+
+	/* Cached ECRC capability flags from PCI_ERR_CAP */
+	bool ecrc_gen_cap;
+	bool ecrc_chk_cap;
+
+	/* Cached AER saved capability buffer (initialized before device_add) */
+	struct pci_cap_saved_state *aer_save_state;
+
+	/*
+	 * Protects AER config RMWs and saved capability state.  Acquired with
+	 * spin_lock_irqsave() because pci_restore_state() ->
+	 * pci_restore_aer_state() can be invoked from timer softirqs, while
+	 * kept separate from irq_lock so shared INTx aer_irq() handlers do not
+	 * contend on multi-register AER config accesses.
+	 * Lock order: pci_cfg_access_lock -> lock -> irq_lock -> pci_ops /
+	 * pci_lock.
+	 */
+	spinlock_t lock;	/* Protects AER config RMWs and saved state */
+
+	/*
+	 * Regular spinlock_t (not raw_spinlock_t) because pci_ops on
+	 * CONFIG_PCI_LOCKLESS_CONFIG architectures may take non-raw spinlocks,
+	 * and aer_irq() is force-threaded on PREEMPT_RT (no IRQF_NO_THREAD).
+	 * Placed on its own cacheline together with the IRQ-hot fields below
+	 * to avoid false sharing with lock and ratelimit state.
+	 */
+	spinlock_t irq_lock ____cacheline_aligned_in_smp; /* aer_irq() lock */
+
+	/* Desired PCI_ERR_ROOT_COMMAND interrupt enable bits [2:0] and binding */
+	u32 root_err_cmd;
+	u32 fast_cmd;		/* Lockless aer_irq() enabled-class superset */
+	bool aer_irq_bound;
+	bool aer_irq_enabled;
+};
+
+/*
+ * PCIe r7.0, sec 7.8.4.3 (Table 7-149) and sec 7.8.4.4 (Table 7-150):
+ * Defined Uncorrectable Error bits are [4..5, 12..31].  Bit 0 is Undefined
+ * (system software must write 1b in Uncorrectable Error Mask and preserve
+ * or ignore on read).  Bits [3:1] and [11:6] are RsvdP.
+ */
+#define AER_UNCOR_VALID_MASK		(PCI_ERR_UNC_DLP |		\
+					 PCI_ERR_UNC_SURPDN |		\
+					 PCI_ERR_UNC_POISON_TLP |	\
+					 PCI_ERR_UNC_FCP |		\
+					 PCI_ERR_UNC_COMP_TIME |	\
+					 PCI_ERR_UNC_COMP_ABORT |	\
+					 PCI_ERR_UNC_UNX_COMP |		\
+					 PCI_ERR_UNC_RX_OVER |		\
+					 PCI_ERR_UNC_MALF_TLP |		\
+					 PCI_ERR_UNC_ECRC |		\
+					 PCI_ERR_UNC_UNSUP |		\
+					 PCI_ERR_UNC_ACSV |		\
+					 PCI_ERR_UNC_INTN |		\
+					 PCI_ERR_UNC_MCBTLP |		\
+					 PCI_ERR_UNC_ATOMEG |		\
+					 PCI_ERR_UNC_TLPPRE |		\
+					 PCI_ERR_UNC_POISON_BLK |	\
+					 PCI_ERR_UNC_DMWR_BLK |		\
+					 PCI_ERR_UNC_IDE_CHECK |	\
+					 PCI_ERR_UNC_MISR_IDE |		\
+					 PCI_ERR_UNC_PCRC_CHECK |	\
+					 PCI_ERR_UNC_XLAT_BLK)
+#define AER_UNCOR_RSVDP_MASK		(~(AER_UNCOR_VALID_MASK |	\
+					   PCI_ERR_UNC_UND))
+
+/*
+ * PCIe r7.0, sec 7.8.4.6 (Table 7-152):
+ * Defined Correctable Error bits are [0, 6..8, 12..15].  All other bits
+ * are RsvdP.
+ */
+#define AER_COR_VALID_MASK		(PCI_ERR_COR_RCVR |		\
+					 PCI_ERR_COR_BAD_TLP |		\
+					 PCI_ERR_COR_BAD_DLLP |		\
+					 PCI_ERR_COR_REP_ROLL |		\
+					 PCI_ERR_COR_REP_TIMER |	\
+					 PCI_ERR_COR_ADV_NFAT |		\
+					 PCI_ERR_COR_INTERNAL |		\
+					 PCI_ERR_COR_LOG_OVER)
+#define AER_COR_RSVDP_MASK		(~AER_COR_VALID_MASK)
+
+static_assert(AER_UNCOR_VALID_MASK == 0xfffff030U);
+static_assert(AER_UNCOR_RSVDP_MASK == 0x00000fceU);
+static_assert(AER_COR_VALID_MASK == 0x0000f1c1U);
+
+enum pci_aer_save_idx {
+	AER_SAVE_UNCOR_MASK = 0,
+	AER_SAVE_UNCOR_SEVER = 1,
+	AER_SAVE_COR_MASK = 2,
+	AER_SAVE_CAP = 3,
+	AER_SAVE_ROOT_COMMAND = 4,
 };
 
 #define AER_ANFE			(PCI_ERR_UNC_UNX_COMP |		\
@@ -140,6 +240,15 @@ struct aer_info {
 					PCI_ERR_ROOT_COR_RCV |		\
 					PCI_ERR_ROOT_MULTI_COR_RCV |	\
 					PCI_ERR_ROOT_MULTI_UNCOR_RCV)
+#define AER_ROOT_COR_STATUS_MASK	(PCI_ERR_ROOT_COR_RCV |		\
+					 PCI_ERR_ROOT_MULTI_COR_RCV)
+#define AER_ROOT_UNCOR_STATUS_MASK	(PCI_ERR_ROOT_UNCOR_RCV |	\
+					 PCI_ERR_ROOT_MULTI_UNCOR_RCV |	\
+					 PCI_ERR_ROOT_FIRST_FATAL |	\
+					 PCI_ERR_ROOT_NONFATAL_RCV |	\
+					 PCI_ERR_ROOT_FATAL_RCV)
+#define AER_ROOT_ERR_STATUS_MASK	(AER_ROOT_COR_STATUS_MASK |	\
+					 AER_ROOT_UNCOR_STATUS_MASK)
 
 static const u8 severity2devsta[] = {
 	[AER_NONFATAL]    = PCI_EXP_DEVSTA_NFED,
@@ -313,6 +422,166 @@ void pci_aer_clear_fatal_status(struct pci_dev *dev)
 		pci_write_config_dword(dev, aer + PCI_ERR_UNCOR_STATUS, status);
 }
 
+u32 pci_aer_root_err_cmd(struct pci_dev *dev)
+{
+	struct pci_dev *root;
+	unsigned long flags;
+	u32 cmd;
+
+	if (pci_is_pcie(dev) && pci_pcie_type(dev) == PCI_EXP_TYPE_RC_EC)
+		root = dev;
+	else if (pci_is_pcie(dev) && pci_pcie_type(dev) == PCI_EXP_TYPE_RC_END)
+		root = dev->rcec;
+	else
+		root = pcie_find_root_port(dev);
+
+	if (!root || !root->aer_info)
+		return ROOT_PORT_INTR_ON_MESG_MASK;
+
+	spin_lock_irqsave(&root->aer_info->irq_lock, flags);
+	cmd = root->aer_info->root_err_cmd & ROOT_PORT_INTR_ON_MESG_MASK;
+	spin_unlock_irqrestore(&root->aer_info->irq_lock, flags);
+
+	return cmd;
+}
+
+static bool aer_root_status_matches_cmd(u32 cmd, u32 raw_status)
+{
+	if ((cmd & PCI_ERR_ROOT_CMD_COR_EN) &&
+	    (raw_status & AER_ROOT_COR_STATUS_MASK))
+		return true;
+
+	if ((cmd & PCI_ERR_ROOT_CMD_NONFATAL_EN) &&
+	    (raw_status & PCI_ERR_ROOT_NONFATAL_RCV))
+		return true;
+
+	if ((cmd & PCI_ERR_ROOT_CMD_FATAL_EN) &&
+	    (raw_status & PCI_ERR_ROOT_FATAL_RCV))
+		return true;
+
+	if ((cmd & PCI_ERR_ROOT_CMD_NONFATAL_EN) &&
+	    (cmd & PCI_ERR_ROOT_CMD_FATAL_EN) &&
+	    (raw_status & (PCI_ERR_ROOT_UNCOR_RCV |
+			   PCI_ERR_ROOT_MULTI_UNCOR_RCV)))
+		return true;
+
+	return false;
+}
+
+/*
+ * Filter PCI_ERR_ROOT_STATUS against the enabled OS interrupt classes in
+ * PCI_ERR_ROOT_COMMAND[2:0] (PCIe r7.0, sec 6.2.4.1.2 & sec 7.8.4.10
+ * Table 7-156).  Returns the status bits to queue for aer_isr_one_error()
+ * (0 if no enabled class has a pending error), and stores the RW1CS bits
+ * to acknowledge in *@clear_status without disturbing disabled classes or
+ * SFW bits [10:9].
+ *
+ * Also sets *@uncor_id_invalid when ERR_SRC[31:16] does not belong to an
+ * enabled uncorrectable class (lingering UNCOR_RCV == 0 drain or half-enabled
+ * class whose FIRST_FATAL bit disagrees with the enabled class), and sets
+ * *@filter_uncor_severity when only one of Non-Fatal/Fatal is enabled or when
+ * draining a lingering single-class latch (UNCOR_RCV == 0) so source discovery
+ * and error info reading filter against PCI_ERR_UNCOR_SEVER without affecting
+ * default both-enabled interrupts.
+ */
+static u32 aer_filter_root_status(u32 cmd, u32 raw_status, u32 *clear_status,
+				  bool *uncor_id_invalid,
+				  bool *filter_uncor_severity)
+{
+	bool nf_en = !!(cmd & PCI_ERR_ROOT_CMD_NONFATAL_EN);
+	bool fatal_en = !!(cmd & PCI_ERR_ROOT_CMD_FATAL_EN);
+	bool nf_active = nf_en && (raw_status & PCI_ERR_ROOT_NONFATAL_RCV);
+	bool fatal_active = fatal_en && (raw_status & PCI_ERR_ROOT_FATAL_RCV);
+	bool uncor_legacy = nf_en && fatal_en &&
+			    (raw_status & (PCI_ERR_ROOT_UNCOR_RCV |
+					   PCI_ERR_ROOT_MULTI_UNCOR_RCV));
+	u32 queued = 0;
+	u32 clear = 0;
+
+	*uncor_id_invalid = false;
+	*filter_uncor_severity = false;
+
+	if ((cmd & PCI_ERR_ROOT_CMD_COR_EN) &&
+	    (raw_status & AER_ROOT_COR_STATUS_MASK)) {
+		u32 cor = raw_status & AER_ROOT_COR_STATUS_MASK;
+
+		clear |= cor;
+		queued |= cor;
+	}
+
+	if (nf_active || fatal_active || uncor_legacy) {
+		u32 shared = raw_status & (PCI_ERR_ROOT_UNCOR_RCV |
+					   PCI_ERR_ROOT_MULTI_UNCOR_RCV |
+					   PCI_ERR_ROOT_FIRST_FATAL);
+		bool id_invalid =
+			!(raw_status & PCI_ERR_ROOT_UNCOR_RCV) ||
+			((nf_en != fatal_en) &&
+			 ((nf_active && !fatal_active &&
+			   (raw_status & PCI_ERR_ROOT_FIRST_FATAL)) ||
+			  (!nf_active && fatal_active &&
+			   !(raw_status & PCI_ERR_ROOT_FIRST_FATAL))));
+
+		clear |= shared;
+		if (nf_active || uncor_legacy)
+			clear |= raw_status & PCI_ERR_ROOT_NONFATAL_RCV;
+		if (fatal_active || uncor_legacy)
+			clear |= raw_status & PCI_ERR_ROOT_FATAL_RCV;
+
+		queued |= PCI_ERR_ROOT_UNCOR_RCV;
+		if ((raw_status & PCI_ERR_ROOT_MULTI_UNCOR_RCV) ||
+		    id_invalid || (nf_active && fatal_active))
+			queued |= PCI_ERR_ROOT_MULTI_UNCOR_RCV;
+		if (nf_active)
+			queued |= PCI_ERR_ROOT_NONFATAL_RCV;
+		if (fatal_active)
+			queued |= PCI_ERR_ROOT_FATAL_RCV |
+				  (raw_status & PCI_ERR_ROOT_FIRST_FATAL);
+
+		*uncor_id_invalid = id_invalid;
+		*filter_uncor_severity =
+			(nf_en != fatal_en) ||
+			(!(raw_status & PCI_ERR_ROOT_UNCOR_RCV) &&
+			 (nf_active != fatal_active));
+	}
+
+	*clear_status = clear;
+	return queued;
+}
+
+static int aer_clear_root_status_for_cmd(struct pci_dev *dev, u32 cmd)
+{
+	int aer = dev->aer_cap;
+	u32 status, clear_status;
+	bool id_invalid, filter_sev;
+	int ret;
+
+	cmd &= ROOT_PORT_INTR_ON_MESG_MASK;
+	if (!aer || !cmd)
+		return 0;
+
+	/*
+	 * Read PCI_ERR_ROOT_STATUS first and only W1C currently set bits
+	 * belonging to enabled classes: this preserves disabled error-class
+	 * latches and PCIe r7.0 RC ECS SFW bits [10:9], avoids writing
+	 * 0xffffffff on disconnect, and avoids toggling unset bits under
+	 * aer_inject's XOR RW1CS emulation.
+	 */
+	ret = pci_read_config_dword(dev, aer + PCI_ERR_ROOT_STATUS, &status);
+	if (ret)
+		return pcibios_err_to_errno(ret);
+	if (PCI_POSSIBLE_ERROR(status))
+		return -ENODEV;
+
+	aer_filter_root_status(cmd, status, &clear_status, &id_invalid,
+			       &filter_sev);
+	if (!clear_status)
+		return 0;
+
+	ret = pci_write_config_dword(dev, aer + PCI_ERR_ROOT_STATUS,
+				     clear_status);
+	return ret ? pcibios_err_to_errno(ret) : 0;
+}
+
 /**
  * pci_aer_raw_clear_status - Clear AER error registers.
  * @dev: the PCI device
@@ -334,15 +603,28 @@ int pci_aer_raw_clear_status(struct pci_dev *dev)
 	port_type = pci_pcie_type(dev);
 	if (port_type == PCI_EXP_TYPE_ROOT_PORT ||
 	    port_type == PCI_EXP_TYPE_RC_EC) {
-		pci_read_config_dword(dev, aer + PCI_ERR_ROOT_STATUS, &status);
-		pci_write_config_dword(dev, aer + PCI_ERR_ROOT_STATUS, status);
+		struct aer_info *info = dev->aer_info;
+
+		if (info) {
+			unsigned long flags;
+
+			spin_lock_irqsave(&info->irq_lock, flags);
+			aer_clear_root_status_for_cmd(dev, info->root_err_cmd);
+			spin_unlock_irqrestore(&info->irq_lock, flags);
+		} else {
+			u32 cmd = ROOT_PORT_INTR_ON_MESG_MASK;
+
+			aer_clear_root_status_for_cmd(dev, cmd);
+		}
 	}
 
-	pci_read_config_dword(dev, aer + PCI_ERR_COR_STATUS, &status);
-	pci_write_config_dword(dev, aer + PCI_ERR_COR_STATUS, status);
+	if (!pci_read_config_dword(dev, aer + PCI_ERR_COR_STATUS, &status) &&
+	    !PCI_POSSIBLE_ERROR(status) && status)
+		pci_write_config_dword(dev, aer + PCI_ERR_COR_STATUS, status);
 
-	pci_read_config_dword(dev, aer + PCI_ERR_UNCOR_STATUS, &status);
-	pci_write_config_dword(dev, aer + PCI_ERR_UNCOR_STATUS, status);
+	if (!pci_read_config_dword(dev, aer + PCI_ERR_UNCOR_STATUS, &status) &&
+	    !PCI_POSSIBLE_ERROR(status) && status)
+		pci_write_config_dword(dev, aer + PCI_ERR_UNCOR_STATUS, status);
 
 	return 0;
 }
@@ -355,52 +637,198 @@ int pci_aer_clear_status(struct pci_dev *dev)
 	return pci_aer_raw_clear_status(dev);
 }
 
-void pci_save_aer_state(struct pci_dev *dev)
+static struct pci_cap_saved_state *pci_aer_get_save_state(struct pci_dev *dev)
+{
+	if (dev->aer_info && dev->aer_info->aer_save_state)
+		return dev->aer_info->aer_save_state;
+
+	return pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_ERR);
+}
+
+static void __pci_save_aer_state(struct pci_dev *dev,
+				 struct pci_cap_saved_state *save_state, int n)
 {
 	int aer = dev->aer_cap;
+	u32 *cap = &save_state->cap.data[0];
+
+	pci_read_config_dword(dev, aer + PCI_ERR_UNCOR_MASK,
+			      &cap[AER_SAVE_UNCOR_MASK]);
+	pci_read_config_dword(dev, aer + PCI_ERR_UNCOR_SEVER,
+			      &cap[AER_SAVE_UNCOR_SEVER]);
+	pci_read_config_dword(dev, aer + PCI_ERR_COR_MASK,
+			      &cap[AER_SAVE_COR_MASK]);
+	pci_read_config_dword(dev, aer + PCI_ERR_CAP, &cap[AER_SAVE_CAP]);
+	if (n == 5)
+		pci_read_config_dword(dev, aer + PCI_ERR_ROOT_COMMAND,
+				      &cap[AER_SAVE_ROOT_COMMAND]);
+}
+
+void pci_save_aer_state(struct pci_dev *dev)
+{
 	struct pci_cap_saved_state *save_state;
-	u32 *cap;
+	int n = pcie_cap_has_rtctl(dev) ? 5 : 4;
 
-	if (!aer)
+	if (!dev->aer_cap)
 		return;
 
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_ERR);
-	if (!save_state)
+	save_state = pci_aer_get_save_state(dev);
+	if (!save_state || save_state->cap.size < n * sizeof(u32))
 		return;
 
-	cap = &save_state->cap.data[0];
-	pci_read_config_dword(dev, aer + PCI_ERR_UNCOR_MASK, cap++);
-	pci_read_config_dword(dev, aer + PCI_ERR_UNCOR_SEVER, cap++);
-	pci_read_config_dword(dev, aer + PCI_ERR_COR_MASK, cap++);
-	pci_read_config_dword(dev, aer + PCI_ERR_CAP, cap++);
-	if (pcie_cap_has_rtctl(dev))
-		pci_read_config_dword(dev, aer + PCI_ERR_ROOT_COMMAND, cap++);
+	if (dev->aer_info) {
+		unsigned long flags;
+
+		spin_lock_irqsave(&dev->aer_info->lock, flags);
+		__pci_save_aer_state(dev, save_state, n);
+		spin_unlock_irqrestore(&dev->aer_info->lock, flags);
+	} else {
+		__pci_save_aer_state(dev, save_state, n);
+	}
 }
 
-void pci_restore_aer_state(struct pci_dev *dev)
+static void __pci_restore_aer_state(struct pci_dev *dev,
+				    struct pci_cap_saved_state *save_state,
+				    int n)
 {
 	int aer = dev->aer_cap;
+	u32 *cap = &save_state->cap.data[0];
+
+	pci_write_config_dword(dev, aer + PCI_ERR_UNCOR_MASK,
+			       cap[AER_SAVE_UNCOR_MASK]);
+	pci_write_config_dword(dev, aer + PCI_ERR_UNCOR_SEVER,
+			       cap[AER_SAVE_UNCOR_SEVER]);
+	pci_write_config_dword(dev, aer + PCI_ERR_COR_MASK,
+			       cap[AER_SAVE_COR_MASK]);
+	pci_write_config_dword(dev, aer + PCI_ERR_CAP, cap[AER_SAVE_CAP]);
+	if (n == 5) {
+		u32 cmd = cap[AER_SAVE_ROOT_COMMAND];
+
+		/*
+		 * Keep root_err_cmd and AER driver IRQ state authoritative for
+		 * OS interrupt enable bits [2:0] on native AER devices so
+		 * restoring a stale or loaded snapshot cannot re-enable HW
+		 * interrupts after aer_remove() or aer_disable_irq() or desync
+		 * from root_err_cmd, while preserving [31:3] (e.g. SFW bits).
+		 */
+		if (dev->aer_info) {
+			u32 prev_fast, readback, hw_cmd = 0;
+			bool native = pci_aer_available() &&
+				      pcie_aer_is_native(dev);
+
+			lockdep_assert_held(&dev->aer_info->lock);
+			spin_lock(&dev->aer_info->irq_lock);
+			if (native) {
+				prev_fast = dev->aer_info->fast_cmd;
+				cmd &= ~ROOT_PORT_INTR_ON_MESG_MASK;
+				if (dev->aer_info->aer_irq_bound &&
+				    dev->aer_info->aer_irq_enabled) {
+					hw_cmd = dev->aer_info->root_err_cmd &
+						 ROOT_PORT_INTR_ON_MESG_MASK;
+					cmd |= hw_cmd;
+				}
+				cap[AER_SAVE_ROOT_COMMAND] = cmd;
+				WRITE_ONCE(dev->aer_info->fast_cmd,
+					   prev_fast | hw_cmd);
+				/* Publish fast_cmd before writing HW cmd. */
+				wmb();
+			}
+			pci_write_config_dword(dev, aer + PCI_ERR_ROOT_COMMAND,
+					       cmd);
+			if (native) {
+				/*
+				 * Flush posted ECAM write before narrowing
+				 * fast_cmd.
+				 */
+				pci_read_config_dword(dev,
+						      aer + PCI_ERR_ROOT_COMMAND,
+						      &readback);
+				/* Order ECAM readback before fast_cmd store. */
+				mb();
+				WRITE_ONCE(dev->aer_info->fast_cmd, hw_cmd);
+			}
+			spin_unlock(&dev->aer_info->irq_lock);
+		} else {
+			pci_write_config_dword(dev, aer + PCI_ERR_ROOT_COMMAND,
+					       cmd);
+		}
+	}
+}
+
+void pci_restore_aer_state(struct pci_dev *dev)
+{
 	struct pci_cap_saved_state *save_state;
-	u32 *cap;
+	int n = pcie_cap_has_rtctl(dev) ? 5 : 4;
 
-	if (!aer)
+	if (!dev->aer_cap)
 		return;
 
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_ERR);
-	if (!save_state)
+	save_state = pci_aer_get_save_state(dev);
+	if (!save_state || save_state->cap.size < n * sizeof(u32))
 		return;
 
-	cap = &save_state->cap.data[0];
-	pci_write_config_dword(dev, aer + PCI_ERR_UNCOR_MASK, *cap++);
-	pci_write_config_dword(dev, aer + PCI_ERR_UNCOR_SEVER, *cap++);
-	pci_write_config_dword(dev, aer + PCI_ERR_COR_MASK, *cap++);
-	pci_write_config_dword(dev, aer + PCI_ERR_CAP, *cap++);
-	if (pcie_cap_has_rtctl(dev))
-		pci_write_config_dword(dev, aer + PCI_ERR_ROOT_COMMAND, *cap++);
+	if (dev->aer_info) {
+		unsigned long flags;
+
+		spin_lock_irqsave(&dev->aer_info->lock, flags);
+		__pci_restore_aer_state(dev, save_state, n);
+		spin_unlock_irqrestore(&dev->aer_info->lock, flags);
+	} else {
+		__pci_restore_aer_state(dev, save_state, n);
+	}
+}
+
+void pci_aer_store_saved_state(struct pci_dev *dev,
+			       struct pci_cap_saved_data *dst,
+			       const struct pci_cap_saved_data *src)
+{
+	size_t len = sizeof(*src) + src->size;
+
+	if (dev->aer_info) {
+		unsigned long flags;
+
+		spin_lock_irqsave(&dev->aer_info->lock, flags);
+		memcpy(dst, src, len);
+		spin_unlock_irqrestore(&dev->aer_info->lock, flags);
+	} else {
+		memcpy(dst, src, len);
+	}
+}
+
+void pci_aer_load_saved_state(struct pci_dev *dev,
+			      struct pci_cap_saved_data *dst,
+			      const struct pci_cap_saved_data *src)
+{
+	if (dev->aer_info) {
+		unsigned long flags;
+
+		spin_lock_irqsave(&dev->aer_info->lock, flags);
+		memcpy(dst->data, src->data, dst->size);
+		spin_unlock_irqrestore(&dev->aer_info->lock, flags);
+	} else {
+		memcpy(dst->data, src->data, dst->size);
+	}
+}
+
+static void pci_aer_update_saved_reg_locked(struct pci_dev *dev,
+					    enum pci_aer_save_idx idx, u32 val)
+{
+	struct pci_cap_saved_state *save_state;
+
+	lockdep_assert_held(&dev->aer_info->lock);
+
+	if (idx == AER_SAVE_ROOT_COMMAND && !pcie_cap_has_rtctl(dev))
+		return;
+
+	save_state = dev->aer_info->aer_save_state;
+	if (!save_state || save_state->cap.size < (idx + 1) * sizeof(u32))
+		return;
+
+	save_state->cap.data[idx] = val;
 }
 
 void pci_aer_init(struct pci_dev *dev)
 {
+	u32 capctl;
 	int n;
 
 	if (!pci_is_pcie(dev))
@@ -410,15 +838,24 @@ void pci_aer_init(struct pci_dev *dev)
 	if (!dev->aer_info)
 		return;
 
+	spin_lock_init(&dev->aer_info->lock);
+	spin_lock_init(&dev->aer_info->irq_lock);
 	ratelimit_state_init(&dev->aer_info->correctable_ratelimit,
 			     DEFAULT_RATELIMIT_INTERVAL, DEFAULT_RATELIMIT_BURST);
 	ratelimit_state_init(&dev->aer_info->nonfatal_ratelimit,
 			     DEFAULT_RATELIMIT_INTERVAL, DEFAULT_RATELIMIT_BURST);
+	dev->aer_info->root_err_cmd = ROOT_PORT_INTR_ON_MESG_MASK;
 
 	dev->aer_cap = pci_find_ext_capability(dev, PCI_EXT_CAP_ID_ERR);
 	if (!dev->aer_cap)
 		goto enable;
 
+	if (!pci_read_config_dword(dev, dev->aer_cap + PCI_ERR_CAP, &capctl) &&
+	    !PCI_POSSIBLE_ERROR(capctl)) {
+		dev->aer_info->ecrc_gen_cap = !!(capctl & PCI_ERR_CAP_ECRC_GENC);
+		dev->aer_info->ecrc_chk_cap = !!(capctl & PCI_ERR_CAP_ECRC_CHKC);
+	}
+
 	/*
 	 * We save/restore PCI_ERR_UNCOR_MASK, PCI_ERR_UNCOR_SEVER,
 	 * PCI_ERR_COR_MASK, and PCI_ERR_CAP.  Root and Root Complex Event
@@ -427,6 +864,8 @@ void pci_aer_init(struct pci_dev *dev)
 	 */
 	n = pcie_cap_has_rtctl(dev) ? 5 : 4;
 	pci_add_ext_cap_save_buffer(dev, PCI_EXT_CAP_ID_ERR, sizeof(u32) * n);
+	dev->aer_info->aer_save_state =
+		pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_ERR);
 
 	/*
 	 * Advisory Non-Fatal Errors are masked by default (PCIe r7.0, sec
@@ -781,11 +1220,567 @@ const struct attribute_group aer_stats_attr_group = {
 aer_ratelimit_attrs(correctable)
 aer_ratelimit_attrs(nonfatal)
 
+static int aer_config_read_dword(struct pci_dev *pdev, int reg, u32 *val)
+{
+	int ret;
+
+	if (!capable(CAP_SYS_ADMIN))
+		return -EPERM;
+
+	if (!pdev->aer_cap || !pdev->aer_info)
+		return -ENODEV;
+
+	if (pci_dev_is_disconnected(pdev))
+		return -ENODEV;
+
+	pci_config_pm_runtime_get(pdev);
+	pci_cfg_access_lock(pdev);
+
+	if (pci_dev_is_disconnected(pdev)) {
+		ret = -ENODEV;
+		goto unlock;
+	}
+
+	ret = pci_read_config_dword(pdev, pdev->aer_cap + reg, val);
+	if (ret)
+		ret = pcibios_err_to_errno(ret);
+	else if (PCI_POSSIBLE_ERROR(*val))
+		ret = -ENODEV;
+
+unlock:
+	pci_cfg_access_unlock(pdev);
+	pci_config_pm_runtime_put(pdev);
+
+	return ret;
+}
+
+/*
+ * PCIe r7.0, sec 6.2.4.1.2 & sec 7.8.4.10 (Table 7-156): Root Error Status
+ * latches RW1CS bits even while the corresponding Root Error Command enable
+ * bit is 0.  W1C-clear stale latches for newly enabled classes before enabling
+ * them so edge-triggered MSI/MSI-X interrupts are not silenced and ERR_SRC is
+ * not left stale, without disturbing any already-enabled class, still-disabled
+ * class, or SFW bits [10:9].
+ *
+ * Non-Fatal and Fatal errors share UNCOR_RCV, MULTI_UNCOR_RCV, and
+ * FIRST_FATAL, so only clear uncorrectable latches when neither uncorrectable
+ * class was previously enabled; if one sibling is already enabled, writing
+ * shared uncorrectable status bits would race with hardware latching a live
+ * sibling error and cause aer_irq() to drop the interrupt.  In that
+ * half-enabled case, enabling the sibling transitions (enable & status) from
+ * false to true per PCIe r7.0 sec 6.2.4.1.2 so aer_irq() drains any pending
+ * latch atomically.
+ */
+static int aer_clear_stale_root_status_locked(struct pci_dev *pdev,
+					      u32 old_cmd, u32 new_cmd)
+{
+	u32 uncor_mask = PCI_ERR_ROOT_CMD_NONFATAL_EN |
+			 PCI_ERR_ROOT_CMD_FATAL_EN;
+	u32 newly_enabled = (new_cmd & ~old_cmd) & ROOT_PORT_INTR_ON_MESG_MASK;
+	u32 clear_cmd = 0;
+
+	lockdep_assert_held(&pdev->aer_info->irq_lock);
+
+	if (newly_enabled & PCI_ERR_ROOT_CMD_COR_EN)
+		clear_cmd |= PCI_ERR_ROOT_CMD_COR_EN;
+
+	if ((newly_enabled & uncor_mask) && !(old_cmd & uncor_mask))
+		clear_cmd |= newly_enabled & uncor_mask;
+
+	return aer_clear_root_status_for_cmd(pdev, clear_cmd);
+}
+
+static int aer_config_rmw_reg_locked(struct pci_dev *pdev, int reg,
+				     enum pci_aer_save_idx save_idx,
+				     u32 user_val, u32 rsvdp_mask,
+				     u32 clear, u32 set, bool update_root_cmd)
+{
+	u32 val, readback, old_cmd = 0;
+	int ret;
+
+	lockdep_assert_held(&pdev->aer_info->lock);
+
+	ret = pci_read_config_dword(pdev, pdev->aer_cap + reg, &val);
+	if (ret)
+		return pcibios_err_to_errno(ret);
+	if (PCI_POSSIBLE_ERROR(val))
+		return -ENODEV;
+
+	/*
+	 * Reject any attempt to set an RsvdP bit that is not already set in
+	 * hardware, while allowing callers to either pass 0 for RsvdP bits or
+	 * echo back the hardware RsvdP value during read-modify-write.
+	 */
+	if ((user_val & rsvdp_mask) & ~(val & rsvdp_mask))
+		return -EINVAL;
+
+	if (update_root_cmd) {
+		ret = aer_clear_stale_root_status_locked(pdev, val, set);
+		if (ret)
+			return ret;
+
+		old_cmd = pdev->aer_info->root_err_cmd &
+			  ROOT_PORT_INTR_ON_MESG_MASK;
+		WRITE_ONCE(pdev->aer_info->fast_cmd,
+			   old_cmd | (set & ROOT_PORT_INTR_ON_MESG_MASK));
+		/* Publish fast_cmd superset before enabling HW interrupts. */
+		wmb();
+	}
+
+	val = (val & ~clear) | set;
+	ret = pci_write_config_dword(pdev, pdev->aer_cap + reg, val);
+	if (ret) {
+		ret = pcibios_err_to_errno(ret);
+		goto err_restore_fast_cmd;
+	}
+
+	/*
+	 * Flush posted ECAM write and verify the device did not disconnect
+	 * mid-update; commit the actual hardware value (capturing hardwired-0
+	 * optional bits) to saved AER state.
+	 */
+	ret = pci_read_config_dword(pdev, pdev->aer_cap + reg, &readback);
+	if (ret) {
+		ret = pcibios_err_to_errno(ret);
+		goto err_restore_fast_cmd;
+	}
+	if (PCI_POSSIBLE_ERROR(readback)) {
+		ret = -ENODEV;
+		goto err_restore_fast_cmd;
+	}
+
+	pci_aer_update_saved_reg_locked(pdev, save_idx, readback);
+	if (update_root_cmd) {
+		u32 committed = readback & ROOT_PORT_INTR_ON_MESG_MASK;
+
+		pdev->aer_info->root_err_cmd = committed;
+		/* Order ECAM readback before narrowing fast_cmd. */
+		mb();
+		WRITE_ONCE(pdev->aer_info->fast_cmd, committed);
+	}
+
+	return 0;
+
+err_restore_fast_cmd:
+	if (update_root_cmd) {
+		/* Order ECAM access before restoring fast_cmd. */
+		mb();
+		WRITE_ONCE(pdev->aer_info->fast_cmd, old_cmd);
+	}
+	return ret;
+}
+
+static int aer_root_cmd_rmw_locked(struct pci_dev *pdev, u32 clear, u32 set)
+{
+	int ret;
+
+	lockdep_assert_held(&pdev->aer_info->lock);
+
+	spin_lock(&pdev->aer_info->irq_lock);
+	if (!pdev->aer_info->aer_irq_bound) {
+		ret = -ENODEV;
+		goto unlock;
+	}
+	if (!pdev->aer_info->aer_irq_enabled) {
+		pdev->aer_info->root_err_cmd =
+			set & ROOT_PORT_INTR_ON_MESG_MASK;
+		ret = 0;
+		goto unlock;
+	}
+
+	ret = aer_config_rmw_reg_locked(pdev, PCI_ERR_ROOT_COMMAND,
+					AER_SAVE_ROOT_COMMAND,
+					0, 0, clear, set, true);
+unlock:
+	spin_unlock(&pdev->aer_info->irq_lock);
+	return ret;
+}
+
+/*
+ * Resume @pdev to D0 and pin it active for AER config writes.
+ *
+ * Fast path uses pm_runtime_resume_and_get().  If it returns -EACCES because
+ * runtime PM is disabled (e.g. during the enumeration window between
+ * pci_device_add(), which publishes sysfs and emits KOBJ_ADD, and
+ * pci_bus_add_device(), which calls pm_runtime_enable(), where pci_pm_init()
+ * has already powered @pdev to D0 and marked it RPM_ACTIVE while
+ * last_status == RPM_INVALID), retry with RPM_TRANSPARENT, settle any
+ * in-flight transition, handle a concurrent pm_runtime_enable(), and reject
+ * devices that remain runtime-suspended while runtime PM is disabled.
+ */
+static int aer_pm_runtime_get_active(struct pci_dev *pdev)
+{
+	struct device *dev = &pdev->dev;
+	int ret;
+
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret != -EACCES)
+		return ret;
+
+	ret = pm_runtime_get_active(dev, RPM_TRANSPARENT);
+	if (ret)
+		return ret;
+
+	pm_runtime_barrier(dev);
+	ret = pm_runtime_resume(dev);
+	if (ret >= 0)
+		return 0;
+	if (ret != -EACCES) {
+		pm_runtime_put(dev);
+		return ret;
+	}
+
+	if (pm_runtime_status_suspended(dev)) {
+		pm_runtime_put(dev);
+		return -EACCES;
+	}
+
+	return 0;
+}
+
+static int aer_config_rmw_dword(struct pci_dev *pdev, int reg,
+				enum pci_aer_save_idx save_idx,
+				u32 user_val, u32 rsvdp_mask,
+				u32 clear, u32 set, bool update_root_cmd)
+{
+	unsigned long flags;
+	int ret;
+
+	if (!capable(CAP_SYS_ADMIN))
+		return -EPERM;
+
+	ret = security_locked_down(LOCKDOWN_PCI_ACCESS);
+	if (ret)
+		return ret;
+
+	if (!pdev->aer_cap || !pdev->aer_info)
+		return -ENODEV;
+
+	if (!pci_aer_available() || !pcie_aer_is_native(pdev) ||
+	    pdev->is_virtfn)
+		return -EACCES;
+
+	if (pci_dev_is_disconnected(pdev))
+		return -ENODEV;
+
+	ret = aer_pm_runtime_get_active(pdev);
+	if (ret)
+		return ret;
+	pci_cfg_access_lock(pdev);
+
+	if (pci_dev_is_disconnected(pdev)) {
+		ret = -ENODEV;
+		goto unlock_cfg;
+	}
+	if (pdev->current_state == PCI_D3cold) {
+		ret = -EACCES;
+		goto unlock_cfg;
+	}
+
+	spin_lock_irqsave(&pdev->aer_info->lock, flags);
+	if (update_root_cmd)
+		ret = aer_root_cmd_rmw_locked(pdev, clear, set);
+	else
+		ret = aer_config_rmw_reg_locked(pdev, reg, save_idx,
+						user_val, rsvdp_mask,
+						clear, set, false);
+	spin_unlock_irqrestore(&pdev->aer_info->lock, flags);
+
+unlock_cfg:
+	pci_cfg_access_unlock(pdev);
+	pm_runtime_put(&pdev->dev);
+
+	return ret;
+}
+
+static ssize_t uncorrectable_mask_show(struct device *dev,
+				       struct device_attribute *attr,
+				       char *buf)
+{
+	struct pci_dev *pdev = to_pci_dev(dev);
+	u32 val;
+	int ret;
+
+	ret = aer_config_read_dword(pdev, PCI_ERR_UNCOR_MASK, &val);
+	if (ret)
+		return ret;
+
+	return sysfs_emit(buf, "0x%08x\n", val);
+}
+
+static ssize_t uncorrectable_mask_store(struct device *dev,
+					struct device_attribute *attr,
+					const char *buf, size_t count)
+{
+	struct pci_dev *pdev = to_pci_dev(dev);
+	u32 val;
+	int ret;
+
+	if (!capable(CAP_SYS_ADMIN))
+		return -EPERM;
+
+	ret = kstrtou32(buf, 16, &val);
+	if (ret)
+		return ret;
+
+	/*
+	 * PCIe r7.0, sec 7.8.4.3 (Table 7-149): Bit 0 (Undefined) must
+	 * always be written as 1b while preserving RsvdP bits.
+	 */
+	ret = aer_config_rmw_dword(pdev, PCI_ERR_UNCOR_MASK,
+				   AER_SAVE_UNCOR_MASK,
+				   val, AER_UNCOR_RSVDP_MASK,
+				   AER_UNCOR_VALID_MASK | PCI_ERR_UNC_UND,
+				   (val & AER_UNCOR_VALID_MASK) |
+				   PCI_ERR_UNC_UND, false);
+	if (ret)
+		return ret;
+
+	return count;
+}
+static DEVICE_ATTR_ADMIN_RW(uncorrectable_mask);
+
+static ssize_t uncorrectable_severity_show(struct device *dev,
+					   struct device_attribute *attr,
+					   char *buf)
+{
+	struct pci_dev *pdev = to_pci_dev(dev);
+	u32 val;
+	int ret;
+
+	ret = aer_config_read_dword(pdev, PCI_ERR_UNCOR_SEVER, &val);
+	if (ret)
+		return ret;
+
+	return sysfs_emit(buf, "0x%08x\n", val);
+}
+
+static ssize_t uncorrectable_severity_store(struct device *dev,
+					    struct device_attribute *attr,
+					    const char *buf, size_t count)
+{
+	struct pci_dev *pdev = to_pci_dev(dev);
+	u32 val;
+	int ret;
+
+	if (!capable(CAP_SYS_ADMIN))
+		return -EPERM;
+
+	ret = kstrtou32(buf, 16, &val);
+	if (ret)
+		return ret;
+
+	ret = aer_config_rmw_dword(pdev, PCI_ERR_UNCOR_SEVER,
+				   AER_SAVE_UNCOR_SEVER,
+				   val, AER_UNCOR_RSVDP_MASK,
+				   AER_UNCOR_VALID_MASK,
+				   val & AER_UNCOR_VALID_MASK, false);
+	if (ret)
+		return ret;
+
+	return count;
+}
+static DEVICE_ATTR_ADMIN_RW(uncorrectable_severity);
+
+static ssize_t correctable_mask_show(struct device *dev,
+				     struct device_attribute *attr,
+				     char *buf)
+{
+	struct pci_dev *pdev = to_pci_dev(dev);
+	u32 val;
+	int ret;
+
+	ret = aer_config_read_dword(pdev, PCI_ERR_COR_MASK, &val);
+	if (ret)
+		return ret;
+
+	return sysfs_emit(buf, "0x%08x\n", val);
+}
+
+static ssize_t correctable_mask_store(struct device *dev,
+				      struct device_attribute *attr,
+				      const char *buf, size_t count)
+{
+	struct pci_dev *pdev = to_pci_dev(dev);
+	u32 val;
+	int ret;
+
+	if (!capable(CAP_SYS_ADMIN))
+		return -EPERM;
+
+	ret = kstrtou32(buf, 16, &val);
+	if (ret)
+		return ret;
+
+	ret = aer_config_rmw_dword(pdev, PCI_ERR_COR_MASK,
+				   AER_SAVE_COR_MASK,
+				   val, AER_COR_RSVDP_MASK,
+				   AER_COR_VALID_MASK,
+				   val & AER_COR_VALID_MASK, false);
+	if (ret)
+		return ret;
+
+	return count;
+}
+static DEVICE_ATTR_ADMIN_RW(correctable_mask);
+
+static ssize_t ecrc_gen_enable_show(struct device *dev,
+				    struct device_attribute *attr,
+				    char *buf)
+{
+	struct pci_dev *pdev = to_pci_dev(dev);
+	u32 val;
+	int ret;
+
+	ret = aer_config_read_dword(pdev, PCI_ERR_CAP, &val);
+	if (ret)
+		return ret;
+
+	return sysfs_emit(buf, "%u\n", !!(val & PCI_ERR_CAP_ECRC_GENE));
+}
+
+static ssize_t ecrc_gen_enable_store(struct device *dev,
+				     struct device_attribute *attr,
+				     const char *buf, size_t count)
+{
+	struct pci_dev *pdev = to_pci_dev(dev);
+	bool enable;
+	int ret;
+
+	if (!capable(CAP_SYS_ADMIN))
+		return -EPERM;
+
+	ret = kstrtobool(buf, &enable);
+	if (ret)
+		return ret;
+
+	if (!pdev->aer_cap || !pdev->aer_info)
+		return -ENODEV;
+
+	if (!pdev->aer_info->ecrc_gen_cap)
+		return -EOPNOTSUPP;
+
+	ret = aer_config_rmw_dword(pdev, PCI_ERR_CAP, AER_SAVE_CAP,
+				   0, 0, PCI_ERR_CAP_ECRC_GENE,
+				   enable ? PCI_ERR_CAP_ECRC_GENE : 0, false);
+	if (ret)
+		return ret;
+
+	return count;
+}
+static DEVICE_ATTR_ADMIN_RW(ecrc_gen_enable);
+
+static ssize_t ecrc_check_enable_show(struct device *dev,
+				      struct device_attribute *attr,
+				      char *buf)
+{
+	struct pci_dev *pdev = to_pci_dev(dev);
+	u32 val;
+	int ret;
+
+	ret = aer_config_read_dword(pdev, PCI_ERR_CAP, &val);
+	if (ret)
+		return ret;
+
+	return sysfs_emit(buf, "%u\n", !!(val & PCI_ERR_CAP_ECRC_CHKE));
+}
+
+static ssize_t ecrc_check_enable_store(struct device *dev,
+				       struct device_attribute *attr,
+				       const char *buf, size_t count)
+{
+	struct pci_dev *pdev = to_pci_dev(dev);
+	bool enable;
+	int ret;
+
+	if (!capable(CAP_SYS_ADMIN))
+		return -EPERM;
+
+	ret = kstrtobool(buf, &enable);
+	if (ret)
+		return ret;
+
+	if (!pdev->aer_cap || !pdev->aer_info)
+		return -ENODEV;
+
+	if (!pdev->aer_info->ecrc_chk_cap)
+		return -EOPNOTSUPP;
+
+	ret = aer_config_rmw_dword(pdev, PCI_ERR_CAP, AER_SAVE_CAP,
+				   0, 0, PCI_ERR_CAP_ECRC_CHKE,
+				   enable ? PCI_ERR_CAP_ECRC_CHKE : 0, false);
+	if (ret)
+		return ret;
+
+	return count;
+}
+static DEVICE_ATTR_ADMIN_RW(ecrc_check_enable);
+
+static ssize_t root_error_command_show(struct device *dev,
+				       struct device_attribute *attr,
+				       char *buf)
+{
+	struct pci_dev *pdev = to_pci_dev(dev);
+	u32 val;
+	int ret;
+
+	if (!pcie_cap_has_rtctl(pdev))
+		return -EOPNOTSUPP;
+
+	ret = aer_config_read_dword(pdev, PCI_ERR_ROOT_COMMAND, &val);
+	if (ret)
+		return ret;
+
+	return sysfs_emit(buf, "0x%x\n", val & ROOT_PORT_INTR_ON_MESG_MASK);
+}
+
+static ssize_t root_error_command_store(struct device *dev,
+					struct device_attribute *attr,
+					const char *buf, size_t count)
+{
+	struct pci_dev *pdev = to_pci_dev(dev);
+	u32 val;
+	int ret;
+
+	if (!capable(CAP_SYS_ADMIN))
+		return -EPERM;
+
+	if (!pcie_cap_has_rtctl(pdev))
+		return -EOPNOTSUPP;
+
+	ret = kstrtou32(buf, 16, &val);
+	if (ret)
+		return ret;
+
+	if (val & ~ROOT_PORT_INTR_ON_MESG_MASK)
+		return -EINVAL;
+
+	/*
+	 * Preserve bits [31:3] including PCIe r7.0 RC ECS SFW handling bits
+	 * [5:3] and SFW Handling Source ID [31:16] (sec 7.8.4.9, Table 7-155).
+	 */
+	ret = aer_config_rmw_dword(pdev, PCI_ERR_ROOT_COMMAND,
+				   AER_SAVE_ROOT_COMMAND,
+				   0, 0, ROOT_PORT_INTR_ON_MESG_MASK,
+				   val, true);
+	if (ret)
+		return ret;
+
+	return count;
+}
+static DEVICE_ATTR_ADMIN_RW(root_error_command);
+
 static struct attribute *aer_attrs[] = {
 	&dev_attr_correctable_ratelimit_interval_ms.attr,
 	&dev_attr_correctable_ratelimit_burst.attr,
 	&dev_attr_nonfatal_ratelimit_interval_ms.attr,
 	&dev_attr_nonfatal_ratelimit_burst.attr,
+	&dev_attr_uncorrectable_mask.attr,
+	&dev_attr_uncorrectable_severity.attr,
+	&dev_attr_correctable_mask.attr,
+	&dev_attr_ecrc_gen_enable.attr,
+	&dev_attr_ecrc_check_enable.attr,
+	&dev_attr_root_error_command.attr,
 	NULL
 };
 
@@ -796,7 +1791,43 @@ static bool aer_group_visible(struct kobject *kobj)
 	return !!pdev->aer_info;
 }
 
-DEFINE_SIMPLE_SYSFS_GROUP_VISIBLE(aer);
+static umode_t aer_attr_visible(struct kobject *kobj,
+				struct attribute *a, int n)
+{
+	struct pci_dev *pdev = to_pci_dev(kobj_to_dev(kobj));
+
+	if (a == &dev_attr_correctable_ratelimit_interval_ms.attr ||
+	    a == &dev_attr_correctable_ratelimit_burst.attr ||
+	    a == &dev_attr_nonfatal_ratelimit_interval_ms.attr ||
+	    a == &dev_attr_nonfatal_ratelimit_burst.attr)
+		return a->mode;
+
+	if (!pdev->aer_cap || !pdev->aer_info)
+		return 0;
+
+	/*
+	 * PCIe r7.0, sec 7.8.4.7 (Table 7-153): ECRC Generation Enable and
+	 * ECRC Check Enable are VF RsvdP (governed by the associated PF).
+	 */
+	if (a == &dev_attr_ecrc_gen_enable.attr &&
+	    (!pdev->aer_info->ecrc_gen_cap || pdev->is_virtfn))
+		return 0;
+
+	if (a == &dev_attr_ecrc_check_enable.attr &&
+	    (!pdev->aer_info->ecrc_chk_cap || pdev->is_virtfn))
+		return 0;
+
+	if (a == &dev_attr_root_error_command.attr && !pcie_cap_has_rtctl(pdev))
+		return 0;
+
+	if (!pci_aer_available() || !pcie_aer_is_native(pdev) ||
+	    pdev->is_virtfn)
+		return a->mode & 0400;
+
+	return a->mode;
+}
+
+DEFINE_SYSFS_GROUP_VISIBLE(aer);
 
 const struct attribute_group aer_attr_group = {
 	.name = "aer",
@@ -1174,6 +2205,24 @@ static bool source_id_valid(struct pci_dev *root, u16 id)
 	       PCI_BUS_NUM(id) <= root->subordinate->busn_res.end;
 }
 
+static u32 aer_filter_uncor_severity(struct pci_dev *dev,
+				     const struct aer_err_info *info,
+				     u32 unmasked)
+{
+	u32 sever;
+
+	if (!info->filter_uncor_severity || !unmasked)
+		return unmasked;
+
+	if (pci_read_config_dword(dev, dev->aer_cap + PCI_ERR_UNCOR_SEVER,
+				  &sever) ||
+	    PCI_POSSIBLE_ERROR(sever))
+		return 0;
+
+	return info->severity == AER_FATAL ? (unmasked & sever) :
+					     (unmasked & ~sever);
+}
+
 /**
  * is_error_source - check whether the device is source of reported error
  * @dev: pointer to pci_dev to be checked
@@ -1220,12 +2269,18 @@ static bool is_error_source(struct pci_dev *dev, struct aer_err_info *e_info)
 	if (e_info->severity == AER_CORRECTABLE) {
 		pci_read_config_dword(dev, aer + PCI_ERR_COR_STATUS, &status);
 		pci_read_config_dword(dev, aer + PCI_ERR_COR_MASK, &mask);
+		if (PCI_POSSIBLE_ERROR(status) || PCI_POSSIBLE_ERROR(mask))
+			return false;
+		if (status & ~mask)
+			return true;
 	} else {
 		pci_read_config_dword(dev, aer + PCI_ERR_UNCOR_STATUS, &status);
 		pci_read_config_dword(dev, aer + PCI_ERR_UNCOR_MASK, &mask);
+		if (PCI_POSSIBLE_ERROR(status) || PCI_POSSIBLE_ERROR(mask))
+			return false;
+		if (aer_filter_uncor_severity(dev, e_info, status & ~mask))
+			return true;
 	}
-	if (status & ~mask)
-		return true;
 
 	return false;
 }
@@ -1286,6 +2341,40 @@ static bool find_source_device(struct pci_dev *parent,
 	return true;
 }
 
+static void __pci_aer_unmask_internal_errors(struct pci_dev *dev)
+{
+	int aer = dev->aer_cap;
+	u32 mask, readback;
+
+	if (dev->aer_info)
+		lockdep_assert_held(&dev->aer_info->lock);
+
+	if (!pci_read_config_dword(dev, aer + PCI_ERR_UNCOR_MASK, &mask) &&
+	    !PCI_POSSIBLE_ERROR(mask)) {
+		mask = (mask & ~PCI_ERR_UNC_INTN) | PCI_ERR_UNC_UND;
+		if (!pci_write_config_dword(dev, aer + PCI_ERR_UNCOR_MASK,
+					    mask) &&
+		    !pci_read_config_dword(dev, aer + PCI_ERR_UNCOR_MASK,
+					   &readback) &&
+		    !PCI_POSSIBLE_ERROR(readback) && dev->aer_info)
+			pci_aer_update_saved_reg_locked(dev,
+							AER_SAVE_UNCOR_MASK,
+							readback);
+	}
+
+	if (!pci_read_config_dword(dev, aer + PCI_ERR_COR_MASK, &mask) &&
+	    !PCI_POSSIBLE_ERROR(mask)) {
+		mask &= ~PCI_ERR_COR_INTERNAL;
+		if (!pci_write_config_dword(dev, aer + PCI_ERR_COR_MASK,
+					    mask) &&
+		    !pci_read_config_dword(dev, aer + PCI_ERR_COR_MASK,
+					   &readback) &&
+		    !PCI_POSSIBLE_ERROR(readback) && dev->aer_info)
+			pci_aer_update_saved_reg_locked(dev, AER_SAVE_COR_MASK,
+							readback);
+	}
+}
+
 /**
  * pci_aer_unmask_internal_errors - unmask internal errors
  * @dev: pointer to the pci_dev data structure
@@ -1297,17 +2386,78 @@ static bool find_source_device(struct pci_dev *parent,
  * checked in advance, e.g. with dev->aer_cap && pcie_aer_is_native(dev).
  */
 void pci_aer_unmask_internal_errors(struct pci_dev *dev)
+{
+	pci_cfg_access_lock(dev);
+	if (pci_dev_is_disconnected(dev))
+		goto unlock;
+
+	if (dev->aer_info) {
+		unsigned long flags;
+
+		spin_lock_irqsave(&dev->aer_info->lock, flags);
+		__pci_aer_unmask_internal_errors(dev);
+		spin_unlock_irqrestore(&dev->aer_info->lock, flags);
+	} else {
+		__pci_aer_unmask_internal_errors(dev);
+	}
+
+unlock:
+	pci_cfg_access_unlock(dev);
+}
+
+static void __pci_aer_mask_cor_error(struct pci_dev *dev, u32 bits)
 {
 	int aer = dev->aer_cap;
-	u32 mask;
+	u32 mask, readback;
+
+	if (dev->aer_info)
+		lockdep_assert_held(&dev->aer_info->lock);
 
-	pci_read_config_dword(dev, aer + PCI_ERR_UNCOR_MASK, &mask);
-	mask &= ~PCI_ERR_UNC_INTN;
-	pci_write_config_dword(dev, aer + PCI_ERR_UNCOR_MASK, mask);
+	if (pci_read_config_dword(dev, aer + PCI_ERR_COR_MASK, &mask) ||
+	    PCI_POSSIBLE_ERROR(mask))
+		return;
 
-	pci_read_config_dword(dev, aer + PCI_ERR_COR_MASK, &mask);
-	mask &= ~PCI_ERR_COR_INTERNAL;
-	pci_write_config_dword(dev, aer + PCI_ERR_COR_MASK, mask);
+	mask |= bits;
+	if (!pci_write_config_dword(dev, aer + PCI_ERR_COR_MASK, mask) &&
+	    !pci_read_config_dword(dev, aer + PCI_ERR_COR_MASK, &readback) &&
+	    !PCI_POSSIBLE_ERROR(readback) && dev->aer_info)
+		pci_aer_update_saved_reg_locked(dev, AER_SAVE_COR_MASK,
+						readback);
+}
+
+/**
+ * pci_aer_mask_cor_error - mask correctable AER error bits
+ * @dev: pointer to the pci_dev data structure
+ * @bits: PCI_ERR_COR_* mask bits to set in PCI_ERR_COR_MASK
+ *
+ * Set @bits in @dev's AER Correctable Error Mask register while serializing
+ * with AER sysfs writers and updating the saved AER capability state so the
+ * masked bits persist across reset and suspend/resume.
+ */
+void pci_aer_mask_cor_error(struct pci_dev *dev, u32 bits)
+{
+	if (!dev->aer_cap || pci_dev_is_disconnected(dev))
+		return;
+
+	if (aer_pm_runtime_get_active(dev))
+		return;
+	pci_cfg_access_lock(dev);
+	if (pci_dev_is_disconnected(dev) || dev->current_state == PCI_D3cold)
+		goto unlock;
+
+	if (dev->aer_info) {
+		unsigned long flags;
+
+		spin_lock_irqsave(&dev->aer_info->lock, flags);
+		__pci_aer_mask_cor_error(dev, bits);
+		spin_unlock_irqrestore(&dev->aer_info->lock, flags);
+	} else {
+		__pci_aer_mask_cor_error(dev, bits);
+	}
+
+unlock:
+	pci_cfg_access_unlock(dev);
+	pm_runtime_put(&dev->dev);
 }
 
 /*
@@ -1573,16 +2723,25 @@ int aer_get_device_error_info(struct aer_err_info *info, int i)
 		   type == PCI_EXP_TYPE_RC_EC ||
 		   type == PCI_EXP_TYPE_DOWNSTREAM ||
 		   info->severity == AER_NONFATAL) {
+		u32 unmasked;
 
 		/* Link is still healthy for IO reads */
 		pci_read_config_dword(dev, aer + PCI_ERR_UNCOR_STATUS,
 			&info->status);
 		pci_read_config_dword(dev, aer + PCI_ERR_UNCOR_MASK,
 			&info->mask);
-		if (!(info->status & ~info->mask))
+		if (PCI_POSSIBLE_ERROR(info->status) ||
+		    PCI_POSSIBLE_ERROR(info->mask))
+			return 0;
+		unmasked = aer_filter_uncor_severity(dev, info,
+						     info->status &
+						     ~info->mask);
+		if (!unmasked)
 			return 0;
+		if (info->filter_uncor_severity)
+			info->status = (info->status & info->mask) | unmasked;
 
-		aer_get_uncor_info(dev, info, info->status & ~info->mask);
+		aer_get_uncor_info(dev, info, unmasked);
 	}
 
 	return 1;
@@ -1615,7 +2774,8 @@ static void aer_isr_one_error_type(struct pci_dev *root,
 {
 	bool found;
 
-	info->id_valid = source_id_valid(root, info->id);
+	if (info->id_valid)
+		info->id_valid = source_id_valid(root, info->id);
 
 	found = find_source_device(root, info);
 
@@ -1661,6 +2821,7 @@ static void aer_isr_one_error(struct pci_dev *root,
 			.id = ERR_COR_ID(e_src->id),
 			.severity = AER_CORRECTABLE,
 			.level = KERN_WARNING,
+			.id_valid = 1,
 			.multi_error_valid = multi ? 1 : 0,
 		};
 
@@ -1674,7 +2835,9 @@ static void aer_isr_one_error(struct pci_dev *root,
 			.id = ERR_UNCOR_ID(e_src->id),
 			.severity = fatal ? AER_FATAL : AER_NONFATAL,
 			.level = KERN_ERR,
+			.id_valid = !e_src->uncor_id_invalid,
 			.multi_error_valid = multi ? 1 : 0,
+			.filter_uncor_severity = e_src->filter_uncor_severity,
 		};
 
 		aer_isr_one_error_type(root, &e_info);
@@ -1702,6 +2865,52 @@ static irqreturn_t aer_isr(int irq, void *context)
 	return IRQ_HANDLED;
 }
 
+static irqreturn_t __aer_irq(struct aer_rpc *rpc, u32 raw_status,
+			     bool have_status)
+{
+	struct pci_dev *rp = rpc->rpd;
+	int aer = rp->aer_cap;
+	struct aer_err_source e_src = {};
+	u32 cmd, clear_status;
+
+	if (rp->aer_info) {
+		lockdep_assert_held(&rp->aer_info->irq_lock);
+		if (!rp->aer_info->aer_irq_enabled)
+			return IRQ_NONE;
+		cmd = rp->aer_info->root_err_cmd & ROOT_PORT_INTR_ON_MESG_MASK;
+	} else {
+		if (pci_read_config_dword(rp, aer + PCI_ERR_ROOT_COMMAND,
+					  &cmd) ||
+		    PCI_POSSIBLE_ERROR(cmd))
+			return IRQ_NONE;
+		cmd &= ROOT_PORT_INTR_ON_MESG_MASK;
+	}
+
+	if (!cmd)
+		return IRQ_NONE;
+
+	if (!have_status) {
+		if (pci_read_config_dword(rp, aer + PCI_ERR_ROOT_STATUS,
+					  &raw_status) ||
+		    PCI_POSSIBLE_ERROR(raw_status))
+			return IRQ_NONE;
+	}
+
+	e_src.status = aer_filter_root_status(cmd, raw_status, &clear_status,
+					      &e_src.uncor_id_invalid,
+					      &e_src.filter_uncor_severity);
+	if (!e_src.status)
+		return IRQ_NONE;
+
+	pci_read_config_dword(rp, aer + PCI_ERR_ROOT_ERR_SRC, &e_src.id);
+	pci_write_config_dword(rp, aer + PCI_ERR_ROOT_STATUS, clear_status);
+
+	if (!kfifo_put(&rpc->aer_fifo, e_src))
+		return IRQ_HANDLED;
+
+	return IRQ_WAKE_THREAD;
+}
+
 /**
  * aer_irq - Root Port's ISR
  * @irq: IRQ assigned to Root Port
@@ -1714,42 +2923,205 @@ static irqreturn_t aer_irq(int irq, void *context)
 	struct pcie_device *pdev = (struct pcie_device *)context;
 	struct aer_rpc *rpc = get_service_data(pdev);
 	struct pci_dev *rp = rpc->rpd;
-	int aer = rp->aer_cap;
-	struct aer_err_source e_src = {};
+	struct aer_info *info = rp->aer_info;
+	u32 status, fast_cmd;
+	unsigned long flags;
+	irqreturn_t ret;
+
+	if (!info) {
+		if (pci_read_config_dword(rp, rp->aer_cap + PCI_ERR_ROOT_STATUS,
+					  &status) ||
+		    PCI_POSSIBLE_ERROR(status) ||
+		    !(status & AER_ROOT_ERR_STATUS_MASK))
+			return IRQ_NONE;
+
+		return __aer_irq(rpc, status, true);
+	}
 
-	pci_read_config_dword(rp, aer + PCI_ERR_ROOT_STATUS, &e_src.status);
-	if (!(e_src.status & AER_ERR_STATUS_MASK))
+	/*
+	 * Fast-path shared INTx interrupts without taking irq_lock or dirtying
+	 * rp->aer_info: fast_cmd is kept as a superset of HW-enabled classes
+	 * across enable/restore/update transitions, and __aer_irq() re-reads
+	 * PCI_ERR_ROOT_STATUS under irq_lock before acknowledging status bits.
+	 */
+	fast_cmd = READ_ONCE(info->fast_cmd);
+	if (!fast_cmd)
 		return IRQ_NONE;
 
-	pci_read_config_dword(rp, aer + PCI_ERR_ROOT_ERR_SRC, &e_src.id);
-	pci_write_config_dword(rp, aer + PCI_ERR_ROOT_STATUS, e_src.status);
+	if (pci_read_config_dword(rp, rp->aer_cap + PCI_ERR_ROOT_STATUS,
+				  &status) ||
+	    PCI_POSSIBLE_ERROR(status) ||
+	    !aer_root_status_matches_cmd(fast_cmd, status))
+		return IRQ_NONE;
 
-	if (!kfifo_put(&rpc->aer_fifo, e_src))
-		return IRQ_HANDLED;
+	spin_lock_irqsave(&info->irq_lock, flags);
+	ret = __aer_irq(rpc, 0, false);
+	spin_unlock_irqrestore(&info->irq_lock, flags);
 
-	return IRQ_WAKE_THREAD;
+	return ret;
 }
 
-static void aer_enable_irq(struct pci_dev *pdev)
+static void __aer_enable_irq(struct pci_dev *pdev)
 {
 	int aer = pdev->aer_cap;
-	u32 reg32;
+	u32 reg32, readback, prev_fast = 0, mask = ROOT_PORT_INTR_ON_MESG_MASK;
+
+	if (pdev->aer_info) {
+		lockdep_assert_held(&pdev->aer_info->lock);
+		lockdep_assert_held(&pdev->aer_info->irq_lock);
+		if (!pdev->aer_info->aer_irq_bound)
+			return;
+		mask = pdev->aer_info->root_err_cmd &
+		       ROOT_PORT_INTR_ON_MESG_MASK;
+		prev_fast = pdev->aer_info->fast_cmd;
+	}
 
 	/* Enable Root Port's interrupt in response to error messages */
-	pci_read_config_dword(pdev, aer + PCI_ERR_ROOT_COMMAND, &reg32);
-	reg32 |= ROOT_PORT_INTR_ON_MESG_MASK;
-	pci_write_config_dword(pdev, aer + PCI_ERR_ROOT_COMMAND, reg32);
+	if (pci_read_config_dword(pdev, aer + PCI_ERR_ROOT_COMMAND, &reg32) ||
+	    PCI_POSSIBLE_ERROR(reg32))
+		return;
+
+	if (pdev->aer_info) {
+		WRITE_ONCE(pdev->aer_info->fast_cmd, prev_fast | mask);
+		/* Publish fast_cmd before enabling HW interrupts. */
+		wmb();
+	}
+
+	reg32 = (reg32 & ~ROOT_PORT_INTR_ON_MESG_MASK) | mask;
+	if (pci_write_config_dword(pdev, aer + PCI_ERR_ROOT_COMMAND, reg32) ||
+	    pci_read_config_dword(pdev, aer + PCI_ERR_ROOT_COMMAND,
+				  &readback) ||
+	    PCI_POSSIBLE_ERROR(readback)) {
+		if (pdev->aer_info) {
+			/* Order ECAM access before restoring fast_cmd. */
+			mb();
+			WRITE_ONCE(pdev->aer_info->fast_cmd, prev_fast);
+		}
+		return;
+	}
+
+	if (pdev->aer_info) {
+		pci_aer_update_saved_reg_locked(pdev, AER_SAVE_ROOT_COMMAND,
+						readback);
+		pdev->aer_info->aer_irq_enabled = true;
+		/* Order ECAM readback before narrowing fast_cmd. */
+		mb();
+		WRITE_ONCE(pdev->aer_info->fast_cmd, mask);
+	}
 }
 
-static void aer_disable_irq(struct pci_dev *pdev)
+static void __aer_disable_irq(struct pci_dev *pdev)
 {
 	int aer = pdev->aer_cap;
-	u32 reg32;
+	u32 reg32, readback;
+
+	if (pdev->aer_info) {
+		lockdep_assert_held(&pdev->aer_info->lock);
+		lockdep_assert_held(&pdev->aer_info->irq_lock);
+		pdev->aer_info->aer_irq_enabled = false;
+	}
+
+	if (pci_dev_is_disconnected(pdev))
+		goto out;
 
 	/* Disable Root Port's interrupt in response to error messages */
-	pci_read_config_dword(pdev, aer + PCI_ERR_ROOT_COMMAND, &reg32);
+	if (pci_read_config_dword(pdev, aer + PCI_ERR_ROOT_COMMAND, &reg32) ||
+	    PCI_POSSIBLE_ERROR(reg32))
+		goto out;
+
 	reg32 &= ~ROOT_PORT_INTR_ON_MESG_MASK;
-	pci_write_config_dword(pdev, aer + PCI_ERR_ROOT_COMMAND, reg32);
+	if (!pci_write_config_dword(pdev, aer + PCI_ERR_ROOT_COMMAND, reg32) &&
+	    !pci_read_config_dword(pdev, aer + PCI_ERR_ROOT_COMMAND,
+				   &readback) &&
+	    !PCI_POSSIBLE_ERROR(readback) && pdev->aer_info)
+		pci_aer_update_saved_reg_locked(pdev, AER_SAVE_ROOT_COMMAND,
+						readback);
+
+out:
+	if (pdev->aer_info) {
+		/* Order ECAM readback before clearing fast_cmd. */
+		mb();
+		WRITE_ONCE(pdev->aer_info->fast_cmd, 0);
+	}
+}
+
+static void aer_disable_irq(struct pci_dev *pdev)
+{
+	unsigned long flags;
+
+	pci_cfg_access_lock(pdev);
+	if (pdev->aer_info) {
+		spin_lock_irqsave(&pdev->aer_info->lock, flags);
+		spin_lock(&pdev->aer_info->irq_lock);
+		__aer_disable_irq(pdev);
+		spin_unlock(&pdev->aer_info->irq_lock);
+		spin_unlock_irqrestore(&pdev->aer_info->lock, flags);
+	} else {
+		__aer_disable_irq(pdev);
+	}
+	pci_cfg_access_unlock(pdev);
+}
+
+static void __aer_clear_enabled_root_status(struct pci_dev *root)
+{
+	u32 cmd = ROOT_PORT_INTR_ON_MESG_MASK;
+
+	if (root->aer_info) {
+		lockdep_assert_held(&root->aer_info->lock);
+		lockdep_assert_held(&root->aer_info->irq_lock);
+		if (!root->aer_info->aer_irq_bound)
+			return;
+		cmd = root->aer_info->root_err_cmd;
+	}
+
+	aer_clear_root_status_for_cmd(root, cmd);
+}
+
+static void aer_clear_and_enable_irq(struct pci_dev *root)
+{
+	unsigned long flags;
+
+	pci_cfg_access_lock(root);
+	if (pci_dev_is_disconnected(root))
+		goto unlock;
+
+	if (root->aer_info) {
+		spin_lock_irqsave(&root->aer_info->lock, flags);
+		spin_lock(&root->aer_info->irq_lock);
+		__aer_clear_enabled_root_status(root);
+		__aer_enable_irq(root);
+		spin_unlock(&root->aer_info->irq_lock);
+		spin_unlock_irqrestore(&root->aer_info->lock, flags);
+	} else {
+		__aer_clear_enabled_root_status(root);
+		__aer_enable_irq(root);
+	}
+
+unlock:
+	pci_cfg_access_unlock(root);
+}
+
+static void aer_disable_and_clear_irq(struct pci_dev *pdev)
+{
+	struct aer_info *info = pdev->aer_info;
+	u32 cmd = ROOT_PORT_INTR_ON_MESG_MASK;
+	unsigned long flags;
+
+	pci_cfg_access_lock(pdev);
+	if (info) {
+		spin_lock_irqsave(&info->lock, flags);
+		spin_lock(&info->irq_lock);
+		__aer_disable_irq(pdev);
+		if (!pci_dev_is_disconnected(pdev))
+			aer_clear_root_status_for_cmd(pdev, info->root_err_cmd);
+		spin_unlock(&info->irq_lock);
+		spin_unlock_irqrestore(&info->lock, flags);
+	} else {
+		__aer_disable_irq(pdev);
+		if (!pci_dev_is_disconnected(pdev))
+			aer_clear_root_status_for_cmd(pdev, cmd);
+	}
+	pci_cfg_access_unlock(pdev);
 }
 
 static int clear_status_iter(struct pci_dev *dev, void *data)
@@ -1780,19 +3152,21 @@ static void aer_enable_rootport(struct aer_rpc *rpc)
 	u32 reg32;
 
 	/* Clear PCIe Capability's Device Status */
-	pcie_capability_read_word(pdev, PCI_EXP_DEVSTA, &reg16);
-	pcie_capability_write_word(pdev, PCI_EXP_DEVSTA, reg16);
+	if (!pcie_capability_read_word(pdev, PCI_EXP_DEVSTA, &reg16) &&
+	    !PCI_POSSIBLE_ERROR(reg16) && reg16)
+		pcie_capability_write_word(pdev, PCI_EXP_DEVSTA, reg16);
 
 	/* Disable system error generation in response to error messages */
 	pcie_capability_clear_word(pdev, PCI_EXP_RTCTL,
 				   SYSTEM_ERROR_INTR_ON_MESG_MASK);
 
-	/* Clear error status of this Root Port or RCEC */
-	pci_read_config_dword(pdev, aer + PCI_ERR_ROOT_STATUS, &reg32);
-	pci_write_config_dword(pdev, aer + PCI_ERR_ROOT_STATUS, reg32);
-
-	/* Clear error status of agents reporting to this Root Port or RCEC */
-	if (reg32 & AER_ERR_STATUS_MASK) {
+	/*
+	 * Clear error status of agents reporting to this Root Port or RCEC
+	 * if an enabled error class has a pending Root Error Status latch.
+	 */
+	if (!pci_read_config_dword(pdev, aer + PCI_ERR_ROOT_STATUS, &reg32) &&
+	    !PCI_POSSIBLE_ERROR(reg32) &&
+	    aer_root_status_matches_cmd(pci_aer_root_err_cmd(pdev), reg32)) {
 		if (pci_pcie_type(pdev) == PCI_EXP_TYPE_RC_EC)
 			pcie_walk_rcec(pdev, clear_status_iter, NULL);
 		else if (pdev->subordinate)
@@ -1800,12 +3174,14 @@ static void aer_enable_rootport(struct aer_rpc *rpc)
 				     NULL);
 	}
 
-	pci_read_config_dword(pdev, aer + PCI_ERR_COR_STATUS, &reg32);
-	pci_write_config_dword(pdev, aer + PCI_ERR_COR_STATUS, reg32);
-	pci_read_config_dword(pdev, aer + PCI_ERR_UNCOR_STATUS, &reg32);
-	pci_write_config_dword(pdev, aer + PCI_ERR_UNCOR_STATUS, reg32);
+	if (!pci_read_config_dword(pdev, aer + PCI_ERR_COR_STATUS, &reg32) &&
+	    !PCI_POSSIBLE_ERROR(reg32) && reg32)
+		pci_write_config_dword(pdev, aer + PCI_ERR_COR_STATUS, reg32);
+	if (!pci_read_config_dword(pdev, aer + PCI_ERR_UNCOR_STATUS, &reg32) &&
+	    !PCI_POSSIBLE_ERROR(reg32) && reg32)
+		pci_write_config_dword(pdev, aer + PCI_ERR_UNCOR_STATUS, reg32);
 
-	aer_enable_irq(pdev);
+	aer_clear_and_enable_irq(pdev);
 }
 
 /**
@@ -1816,15 +3192,7 @@ static void aer_enable_rootport(struct aer_rpc *rpc)
  */
 static void aer_disable_rootport(struct aer_rpc *rpc)
 {
-	struct pci_dev *pdev = rpc->rpd;
-	int aer = pdev->aer_cap;
-	u32 reg32;
-
-	aer_disable_irq(pdev);
-
-	/* Clear Root's error status reg */
-	pci_read_config_dword(pdev, aer + PCI_ERR_ROOT_STATUS, &reg32);
-	pci_write_config_dword(pdev, aer + PCI_ERR_ROOT_STATUS, reg32);
+	aer_disable_and_clear_irq(rpc->rpd);
 }
 
 /**
@@ -1836,7 +3204,16 @@ static void aer_disable_rootport(struct aer_rpc *rpc)
 static void aer_remove(struct pcie_device *dev)
 {
 	struct aer_rpc *rpc = get_service_data(dev);
-
+	struct pci_dev *port = rpc->rpd;
+	unsigned long flags;
+
+	if (port->aer_info) {
+		pci_cfg_access_lock(port);
+		spin_lock_irqsave(&port->aer_info->irq_lock, flags);
+		port->aer_info->aer_irq_bound = false;
+		spin_unlock_irqrestore(&port->aer_info->irq_lock, flags);
+		pci_cfg_access_unlock(port);
+	}
 	aer_disable_rootport(rpc);
 }
 
@@ -1849,6 +3226,7 @@ static void aer_remove(struct pcie_device *dev)
 static int aer_probe(struct pcie_device *dev)
 {
 	int status;
+	unsigned long flags;
 	struct aer_rpc *rpc;
 	struct device *device = &dev->device;
 	struct pci_dev *port = dev->port;
@@ -1871,6 +3249,14 @@ static int aer_probe(struct pcie_device *dev)
 	INIT_KFIFO(rpc->aer_fifo);
 	set_service_data(dev, rpc);
 
+	/*
+	 * Disable any firmware- or kexec-enabled AER Root Port interrupts
+	 * before requesting the IRQ: aer_irq() returns IRQ_NONE while
+	 * aer_irq_enabled is false, so an enabled pending level-triggered
+	 * INTx would otherwise storm until aer_enable_rootport() runs.
+	 */
+	aer_disable_irq(port);
+
 	status = devm_request_threaded_irq(device, dev->irq, aer_irq, aer_isr,
 					   IRQF_SHARED, "aerdrv", dev);
 	if (status) {
@@ -1878,6 +3264,14 @@ static int aer_probe(struct pcie_device *dev)
 		return status;
 	}
 
+	if (port->aer_info) {
+		pci_cfg_access_lock(port);
+		spin_lock_irqsave(&port->aer_info->irq_lock, flags);
+		port->aer_info->aer_irq_bound = true;
+		spin_unlock_irqrestore(&port->aer_info->irq_lock, flags);
+		pci_cfg_access_unlock(port);
+	}
+
 	cxl_rch_enable_rcec(port);
 	aer_enable_rootport(rpc);
 	pci_info(port, "enabled with IRQ %d\n", dev->irq);
@@ -1912,7 +3306,6 @@ static pci_ers_result_t aer_root_reset(struct pci_dev *dev)
 	struct pci_dev *root;
 	int aer;
 	struct pci_host_bridge *host = pci_find_host_bridge(dev->bus);
-	u32 reg32;
 	int rc;
 
 	/*
@@ -1947,13 +3340,8 @@ static pci_ers_result_t aer_root_reset(struct pci_dev *dev)
 			pci_is_root_bus(dev->bus) ? "Root" : "Downstream", rc);
 	}
 
-	if (host->native_aer && aer) {
-		/* Clear Root Error Status */
-		pci_read_config_dword(root, aer + PCI_ERR_ROOT_STATUS, &reg32);
-		pci_write_config_dword(root, aer + PCI_ERR_ROOT_STATUS, reg32);
-
-		aer_enable_irq(root);
-	}
+	if (host->native_aer && aer)
+		aer_clear_and_enable_irq(root);
 
 	return rc ? PCI_ERS_RESULT_DISCONNECT : PCI_ERS_RESULT_RECOVERED;
 }
diff --git a/drivers/pci/pcie/err.c b/drivers/pci/pcie/err.c
index a450146fb285..68a297637fed 100644
--- a/drivers/pci/pcie/err.c
+++ b/drivers/pci/pcie/err.c
@@ -211,6 +211,47 @@ static void pci_walk_bridge(struct pci_dev *bridge,
 		cb(bridge, userdata);
 }
 
+static void pcie_clear_recovery_status(struct pci_dev *dev,
+				       pci_channel_state_t state,
+				       bool clear_fatal_aer)
+{
+	u32 cmd = pci_aer_root_err_cmd(dev);
+	bool clear_nf = (state == pci_channel_io_normal) ||
+			(cmd & PCI_ERR_ROOT_CMD_NONFATAL_EN);
+	bool clear_fatal = (state == pci_channel_io_frozen) ||
+			   (cmd & PCI_ERR_ROOT_CMD_FATAL_EN);
+	u16 devsta = 0;
+
+	if (clear_nf && clear_fatal) {
+		devsta = PCI_EXP_DEVSTA_UNC_MASK;
+	} else {
+		if (clear_nf)
+			devsta |= PCI_EXP_DEVSTA_NFED;
+		if (clear_fatal)
+			devsta |= PCI_EXP_DEVSTA_FED;
+		if (dev->aer_cap) {
+			u32 sev;
+
+			if (!pci_read_config_dword(dev,
+						   dev->aer_cap +
+						   PCI_ERR_UNCOR_SEVER, &sev) &&
+			    !PCI_POSSIBLE_ERROR(sev) &&
+			    ((sev & PCI_ERR_UNC_UNSUP) ? clear_fatal : clear_nf))
+				devsta |= PCI_EXP_DEVSTA_URD;
+		} else if (clear_nf) {
+			devsta |= PCI_EXP_DEVSTA_URD;
+		}
+	}
+
+	if (devsta)
+		pcie_capability_write_word(dev, PCI_EXP_DEVSTA, devsta);
+
+	if (clear_nf)
+		pci_aer_clear_nonfatal_status(dev);
+	if (clear_fatal_aer && clear_fatal)
+		pci_aer_clear_fatal_status(dev);
+}
+
 pci_ers_result_t pcie_do_recovery(struct pci_dev *dev,
 		pci_channel_state_t state,
 		pci_ers_result_t (*reset_subordinates)(struct pci_dev *pdev))
@@ -277,11 +318,8 @@ pci_ers_result_t pcie_do_recovery(struct pci_dev *dev,
 	 * it is responsible for clearing this status.  In that case, the
 	 * signaling device may not even be visible to the OS.
 	 */
-	if (host->native_aer) {
-		pcie_capability_write_word(dev, PCI_EXP_DEVSTA,
-					   PCI_EXP_DEVSTA_UNC_MASK);
-		pci_aer_clear_nonfatal_status(dev);
-	}
+	if (host->native_aer)
+		pcie_clear_recovery_status(dev, state, false);
 
 	pci_walk_bridge(bridge, pci_pm_runtime_put, NULL);
 
@@ -289,12 +327,8 @@ pci_ers_result_t pcie_do_recovery(struct pci_dev *dev,
 	return status;
 
 failed:
-	if (host->native_aer) {
-		pcie_capability_write_word(dev, PCI_EXP_DEVSTA,
-					   PCI_EXP_DEVSTA_UNC_MASK);
-		pci_aer_clear_nonfatal_status(dev);
-		pci_aer_clear_fatal_status(dev);
-	}
+	if (host->native_aer)
+		pcie_clear_recovery_status(dev, state, true);
 
 	pci_walk_bridge(bridge, pci_pm_runtime_put, NULL);
 
diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
index d48c86b0ea34..43e86e92b807 100644
--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -6573,7 +6573,6 @@ DECLARE_PCI_FIXUP_FINAL(0x5555, 0x0004, pci_fixup_d3cold_delay_1sec);
 static void pci_mask_replay_timer_timeout(struct pci_dev *pdev)
 {
 	struct pci_dev *parent = pci_upstream_bridge(pdev);
-	u32 val;
 
 	if (!parent || !parent->aer_cap)
 		return;
@@ -6581,9 +6580,7 @@ static void pci_mask_replay_timer_timeout(struct pci_dev *pdev)
 	pci_info(parent, "mask Replay Timer Timeout Correctable Errors due to %s hardware defect",
 		 pci_name(pdev));
 
-	pci_read_config_dword(parent, parent->aer_cap + PCI_ERR_COR_MASK, &val);
-	val |= PCI_ERR_COR_REP_TIMER;
-	pci_write_config_dword(parent, parent->aer_cap + PCI_ERR_COR_MASK, val);
+	pci_aer_mask_cor_error(parent, PCI_ERR_COR_REP_TIMER);
 }
 DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_GLI, 0x9750, pci_mask_replay_timer_timeout);
 DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_GLI, 0x9755, pci_mask_replay_timer_timeout);

