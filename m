Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 295BD606A32E
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 21:43:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V0v6qJZ2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrh3z5d90z3bX3;
	Sat, 19 Dec 2026 08:43:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797630223;
	cv=none; b=kC2GR6SFo2VTTIeXTSlZ5YcGv+8suSsj+LOhLUmCHNYoGEXY5gCZqv1sBxepnafGqUFVNMv6qgHGvPF5fL6GQExVkdylsAI4IvBp8+HM3yIQ96flGgNQyL4Hukys5rlyvOpxeji/3nW7kVPJWZL4K4G2WpGYJOQ0nUoE/cKWBiT5rJGka3AZWeppI+WKAXPtLUlUedRjCv/CgPiluICtfpN6DTUEUPwC4O5W5QkTe4eT7LcGQqUyL3d8y8/tGGk1Uw7fs/M97jBpuQEGVbqI6GpiZTOJwSgTmXeyMhx8qkO5c1Exy8ZVGLzJFJB3bSMero2gf8qRmSltvjn2RrAg9w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797630223; c=relaxed/relaxed;
	bh=FiHOi2ReQZrGUcPZ6LoGPF2At/OCrC5HEuTjWrrWZLo=;
	h=Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To; b=VWIzHZ0OmfsLJ929lQb6PmOFtR12FHb875EKOErhUQ4pAdDrMibhFuCdhiyzediHN4xfTwNL64TxX2riZEhJXstG21KyO6l07RKAtcRuZnTisW1AoP86JAzaDCZUeBzlEFBsHIEjQNP/g4BYBc0Q+hqZSe09oDxD2wqhGYpU5YBx/CGllNNTQ7fuguyj31h0mRnL1/VihZy43kb7dDwxQQmyUZaYjvyhqgO4jWmIT4kx0uRWVCeEFTIsu1sCwdzyNHnkwqlyNU3LNuVew5smEWl6f2hOsilq0oupMUT2tlYYT5yWPFMEBvqBJzvdqvAlYOts/ebj80yLojlEr1B1sA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V0v6qJZ2; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=helgaas@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V0v6qJZ2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=helgaas@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrh3y3zmfz2yCQ
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 08:43:42 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2662A60112;
	Fri, 18 Dec 2026 21:43:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A261D1F000D9;
	Fri, 18 Dec 2026 21:43:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797630218;
	bh=FiHOi2ReQZrGUcPZ6LoGPF2At/OCrC5HEuTjWrrWZLo=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=V0v6qJZ2EB0fECiMkTH2eFA0Hk9gayewEfe2t/6zwjecIVec3wQmXlz6ENTjpdlE1
	 s8QYOnWfCziUEpYilIvxutS88SMaYSaqIAZzL45mPu0AGTzkZ/8OUY0HK1ZuNKfro9
	 00M59jovcM4WnlS388no5Mj1zXfUxhEHoXFCcnR2SRYTnnUrHUlsyWqf53fc8PZpCV
	 bn3jCAHvrBd7ATqF1vLMIcFF6Zu7bL074pHYPoIFebqqOlLBGsEOP0ytwM7HRglUp4
	 Sn2xAejlEbgtAweHZLe2oaMwIQ3hot13VmLy4T0j/5+6QbUfABGZiPWXKcZB7C4sfl
	 /Lbi6vP95m+wA==
Date: Fri, 18 Dec 2026 15:43:37 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Priyank Rathod <rathodpriyank@google.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org,
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>,
	Oliver O'Halloran <oohall@gmail.com>, linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] PCI/AER: Expose AER configuration registers
 through sysfs
Message-ID: <20261218214337.GA3072684@bhelgaas>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218204840.2828292-2-rathodpriyank@google.com>
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 08:48:39PM +0000, Priyank Rathod wrote:
> Expose per-device AER configuration attributes under
> /sys/bus/pci/devices/<dev>/aer/ for AER-capable PCIe devices:
> 
> - uncorrectable_mask, uncorrectable_severity, and correctable_mask
>   (base-16 hex, preserving existing RsvdP bits, rejecting new RsvdP
>   bits, and forcing Undefined bit 0 to 1b in Uncorrectable Error Mask
>   per PCIe r7.0 Table 7-149)
> - ecrc_gen_enable and ecrc_check_enable (non-VF, gated on capability
>   bits)
> - root_error_command bits [2:0] (Root Ports and RCECs only, requiring
>   an active AER port driver binding, deferring writes while IRQ is
>   disabled, reading PCI_ERR_ROOT_STATUS first and W1C-clearing only
>   currently set stale latches for newly enabled classes per PCIe r7.0
>   sec 6.2.4.1.2 & sec 7.8.4.10 Table 7-156 when enabling a class whose
>   shared status bits are not already live so already-enabled classes,
>   still-disabled sibling classes, and SFW bits [10:9] are preserved and
>   aer_inject XOR emulation cannot toggle unset bits, preserving bits
>   [31:3] including r7.0 RC ECS SFW bits, filtering aer_irq() status
>   consumption and W1C acknowledgment against the enabled classes in
>   [2:0] without disturbing disabled classes or SFW bits [10:9],
>   invalidating stale (UNCOR_RCV == 0) or half-enabled wrong-class
>   (FIRST_FATAL mismatch) ERR_SRC IDs and setting MULTI_UNCOR_RCV when
>   both classes or lingering latches are active, filtering
>   PCI_ERR_UNCOR_SEVER in is_error_source() /
>   aer_get_device_error_info() while preserving masked bits in
>   info->status when only one uncorrectable class is enabled or when
>   draining a lingering single-class latch with UNCOR_RCV == 0, and
>   preserving disabled error-class and SFW status bits in
>   pci_aer_raw_clear_status(), aer_enable_rootport(),
>   aer_disable_rootport(), aer_root_reset(), and pcie_do_recovery())
> 
> Restrict access to CAP_SYS_ADMIN (0600, or 0400 read-only when AER is
> disabled, non-native, or on VFs), enforce kernel lockdown, and bail out
> early on disconnected devices before runtime PM.  Use
> pci_config_pm_runtime_get() for read-only sysfs attributes so D3hot
> devices are not woken on reads, and a shared aer_pm_runtime_get_active()
> helper for sysfs writes and pci_aer_mask_cor_error() so D3hot/D3cold
> devices are resumed to D0 and pinned active when runtime PM is enabled,
> writes still succeed during the enumeration window between
> pci_device_add() (sysfs published, KOBJ_ADD emitted) and
> pci_bus_add_device() (pm_runtime_enable()) where pci_pm_init() has
> already powered the device to D0 and marked it RPM_ACTIVE while
> last_status == RPM_INVALID (via RPM_TRANSPARENT fallback), and
> runtime-suspended disabled devices or D3cold devices are rejected with
> -EACCES after settling any in-flight transition via pm_runtime_barrier().
> 
> Split serialization into two regular spinlock_t locks (avoiding
> raw_spinlock_t across PCI config ops that may take non-raw spinlocks on
> CONFIG_PCI_LOCKLESS_CONFIG architectures): aer_info->lock (acquired with
> spin_lock_irqsave() because pci_restore_state() ->
> pci_restore_aer_state() can be invoked from timer softirqs) for AER
> config RMWs and saved capability state updates (including
> pci_save_aer_state(), pci_restore_aer_state(),
> pci_store_saved_state(), pci_load_saved_state(),
> pci_aer_unmask_internal_errors(), and pci_mask_replay_timer_timeout()
> via pci_aer_mask_cor_error()), and cacheline-aligned aer_info->irq_lock
> grouped with root_err_cmd, fast_cmd, aer_irq_bound, and aer_irq_enabled
> for Root Port / RCEC aer_irq() status consumption,
> pci_aer_raw_clear_status() Root Error Status clears,
> __pci_restore_aer_state() Root Error Command restores,
> root_error_command updates, and AER IRQ enable/disable/bind transitions.
> Keep fast_cmd as a superset of hardware-enabled classes across enable,
> restore, and update transitions, flush posted ECAM writes to
> PCI_ERR_ROOT_COMMAND with a config readback and mb() before narrowing
> fast_cmd, and re-read PCI_ERR_ROOT_STATUS under irq_lock in __aer_irq()
> so aer_irq() returns IRQ_NONE locklessly without config reads when
> disabled, skips irq_lock even when disabled-class status bits remain
> latched, and never acknowledges stale pre-clear status.  In
> aer_root_reset() and aer_enable_rootport(), clear enabled Root Error
> Status bits and re-enable Root Error Command under a single
> pci_cfg_access_lock, aer_info->lock, and aer_info->irq_lock critical
> section (and atomically disable interrupts and clear enabled Root Error
> Status in aer_disable_rootport()) so concurrent root_error_command
> updates cannot leave stale latches for newly enabled classes.  Disable
> firmware- or kexec-enabled Root Error Command bits via aer_disable_irq()
> before devm_request_threaded_irq() in aer_probe() so pending
> level-triggered INTx lines cannot storm before aer_enable_rootport(),
> keep root_err_cmd and IRQ binding/enabled state authoritative for
> PCI_ERR_ROOT_COMMAND[2:0] on native AER restores, and guard
> __aer_enable_irq() against re-enabling interrupts after aer_remove().
> 
> Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
> ---
>  .../ABI/testing/sysfs-bus-pci-devices-aer     |   95 +
>  drivers/pci/pci.c                             |   12 +-
>  drivers/pci/pci.h                             |   33 +-
>  drivers/pci/pcie/aer.c                        | 1572 ++++++++++++++++-

This is a very large patch for something that merely claims to "Expose
AER configuration registers through sysfs".  Break it up into
digestible pieces if you can.  And you can slow down the cadence,
especially with the merge window coming up.  Once a week or so is
plenty for now.  Gemini/claude/etc does a really decent job of
distilling concise commit logs.

>  drivers/pci/pcie/err.c                        |   56 +-
>  drivers/pci/quirks.c                          |    5 +-
>  6 files changed, 1663 insertions(+), 110 deletions(-)

