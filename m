Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1294D606A684
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 20:48:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NtZvV2OG
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrfrZ2Y9zz3bxf;
	Sat, 19 Dec 2026 07:48:46 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::645"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797626926;
	cv=none; b=cEyGn94XheaRUzTPX3v6+BqobQXSVPhXr/ce/RgqP30sWQEQqnoT5TFUaxNpXt1wY8+V1uZSio6VZEbPN2UH2CqvQ4l5cCYStsUZe4xa96MUq7871ER41ogop87mvv+kQWkOrLUO64LWv92q1CLxE/6fERiYmrG941km/IUXriRXVNRFyQTnEKSxNV+BxbgKr8a1RKPeesKasIxHGwRXFfKfF7U5ndeedbV1Urmust79E3vTbWXJ3yWuJg94/8lybbbfNlV9tiZAL2yaiMCvdJMyWKtWl2Z/Qg7ZBKjtGXm9l6F4beyUsAoMsDNCPqSRKX99cQbItdhaOuZSxygHKw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797626926; c=relaxed/relaxed;
	bh=W7xyZaNILBaK9qpHIKyK/XSqPwfwTKmQ5dDYFiwJJ04=;
	h=Date:Mime-Version:Message-ID:Subject:From:To:Cc:Content-Type; b=IaRKi5j+G9RUpbrAbmFpq7Mu9/7mj6HVw/sf49LXDTWctGdQ9YvuJ5PhrgRkoVmklMEebPWRE5RFiG+Ie7Gnsk2cmjJ+GFV9Ys5kC7MFfrszblYHc/vz2DPM0JhcSiw62t7UbJ6ULX6HaIBZ4ifdMi3Zx1alhNWllMiEzyt8oWir7K40QdfNUx+uZrBoE7HpnQS0PZlnyu8GRFUlo4mwN8tw7TMclMxfXxfiPE8I2ln+XH6MbWIYXLRY4HwAIy+Fi+dJg8UOASjMGKfNjD15e9C8j4DXUmwjSyuznAwgMCAloKzixZpA/Bc01GcRuBXRJUhzli5RG2UOUlsfo6VNiQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NtZvV2OG; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::645; helo=mail-pl1-x645.google.com; envelope-from=3kzwlaw0kdfgh0j7e3fh8o0da6ee6b4.2ecb8dknff2-34lb8iji.epb01i.eh6@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NtZvV2OG;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--rathodpriyank.bounces.google.com (client-ip=2607:f8b0:4864:20::645; helo=mail-pl1-x645.google.com; envelope-from=3kzwlaw0kdfgh0j7e3fh8o0da6ee6b4.2ecb8dknff2-34lb8iji.epb01i.eh6@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x645.google.com (mail-pl1-x645.google.com [IPv6:2607:f8b0:4864:20::645])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrfrX2lSdz3bsR
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 07:48:43 +1100 (AEDT)
Received: by mail-pl1-x645.google.com with SMTP id d9443c01a7336-2f0a5868265so23167895ad.1
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 12:48:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797626922; x=1798231722; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W7xyZaNILBaK9qpHIKyK/XSqPwfwTKmQ5dDYFiwJJ04=;
        b=NtZvV2OGdc8AxZjB4iZ5ndSBLXtckFucmc3cGuVEalffKm5x/IMy1HfEghijYySyin
         yRWRjVh+scqoqweC6wNA7hoU/0vUK4KbhrWlMg76hHLvrPRN0iIuqn4FIQ27lQ54mtk6
         M2sbKDS+V4LUNxtWQ6WfzZxf51zasLVidmgskW2w+/0V2IyGbQhz5y358vUo2UPpMmwM
         2PEVVo/3qHmtFQU2RXW7sQw/jPx2FoWyzz/Mwrner/VBEMcGwnAcjH1pl3HbxLa6D1U0
         WRpSuOgU1hufwPnAOLznRu4DnLiHOucUpXJjCXAnae9zi5K+Q34g2ppcdrJ9kQojCBV4
         jbZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797626922; x=1798231722;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W7xyZaNILBaK9qpHIKyK/XSqPwfwTKmQ5dDYFiwJJ04=;
        b=bXK1uvrl5wK7LhVVhaGkNq2I5MaD5mIvv4YviMx5RgwAu8RXxko+asq/AMXYlmAd9F
         0Ixlllfq9wGbny8IpuDeJra80z5EgZrHlIB1dAXA7PlJksLVDupIg78eOf3qxR8TUUvT
         x8wdUYVRh+2xhfRs6cfbfEyO0ujSr3CpB6rZf13Y3IQwBM6ESRF0x4T03eEEqmIwOUJp
         E3iJ5SCbag07UhuKGlOxFlEKK5kFCaNWNrAJCN34qW2Ag3OGlT0rBDe1B1BsaRZeeYlh
         sGcosDNtdMSS8gtYvfuy4U+9BIRlylCXJgO+ddckdi2MCToPT4STA1e832/Pi5gHKugB
         s95Q==
X-Forwarded-Encrypted: i=1; AL+hErE4qBd63iGKuBud3Bdf08KUt5Du9BVXjeMKU2heqFAvBWhKXleAkAIHicDccYy1clMjkcbfMWhk1tT678A=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFx05c2xG2ieqbPZxzwDHgrUn7+0OgF/6hnbcjpRIa/K3wio/I3
	NTBuuax76e456bCcXuQWHKAPgOUG1yH5nCemH/BHpwADIsyqr/Zz5xCjBe4d6KijvLF0JQDqZP/
	AaEIo0ULhq+4/aSpFiuMtv2rORVgVoVuYkw==
X-Received: from plkb8.prod.google.com ([2002:a17:903:fa8:b0:2f5:1b1:9b20])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:c412:b0:2ed:4b23:c417 with SMTP id d9443c01a7336-2f56b538429mr29772995ad.11.1797626921476;
 Fri, 18 Dec 2026 12:48:41 -0800 (PST)
Date: Fri, 18 Dec 2026 20:48:38 +0000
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
Message-ID: <20261218204840.2828292-1-rathodpriyank@google.com>
Subject: [PATCH v2 0/2] PCI/AER: Expose AER configuration registers through
 sysfs and add KUnit tests
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, "Oliver O'Halloran" <oohall@gmail.com>, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-21.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Expose per-device PCIe AER configuration registers under
/sys/bus/pci/devices/<dev>/aer/ (uncorrectable_mask,
uncorrectable_severity, correctable_mask, ecrc_gen_enable,
ecrc_check_enable, and root_error_command) along with a KUnit suite.

Modifying AER masks, severity, ECRC enables, or Root Error Command
directly from userspace via setpci races with aer_irq(),
pci_restore_aer_state(), and quirks such as pci_aer_mask_cor_error(),
loses settings across FLR or link resets because saved AER state is not
updated, bypasses kernel lockdown and RsvdP validation, and cannot safely
handle stale Root Error Status latches when enabling Root Error Command
classes.

- Patch 1 adds the CAP_SYS_ADMIN sysfs interface (0600 when native AER is
  active, 0400 read-only on VFs, pci=noaer, or non-native hosts) with
  Documentation/ABI/testing/sysfs-bus-pci-devices-aer, RsvdP and Table
  7-149 bit 0 enforcement, lockdown checks, PM-runtime safe reads/writes,
  saved-state persistence across resets, and class-filtered aer_irq() /
  Root Error Status handling.
- Patch 2 adds the pci_aer_sysfs KUnit suite covering visibility, masks,
  severity, ECRC, root_error_command lifecycle, aer_irq() filtering,
  negative paths, and PM-runtime enforcement.

Changes in v2:
- Patch 1: Add aer_pm_runtime_get_active() shared by
  aer_config_rmw_dword() and pci_aer_mask_cor_error().  Keep
  pm_runtime_resume_and_get() as the fast path; when it returns -EACCES
  with runtime PM disabled (such as the enumeration window between
  pci_device_add() publishing sysfs / emitting KOBJ_ADD and
  pci_bus_add_device() calling pm_runtime_enable(), where pci_pm_init()
  already powered the device to D0 and marked it RPM_ACTIVE with
  last_status == RPM_INVALID), retry with
  pm_runtime_get_active(..., RPM_TRANSPARENT), call pm_runtime_barrier()
  and pm_runtime_resume() to settle in-flight or concurrent enable
  transitions, and reject devices that remain RPM_SUSPENDED (or
  PCI_D3cold under pci_cfg_access_lock()) with -EACCES.
- Patch 2: Extend KUnit runtime-PM tests to cover pre-enable RPM_ACTIVE
  in D0 succeeding for both sysfs writes and pci_aer_mask_cor_error()
  with balanced usage_count, while pre-enable RPM_SUSPENDED, disabled
  RPM_SUSPENDED (D0/D3hot/D3cold), and disabled RPM_ACTIVE in PCI_D3cold
  all reject writes with -EACCES and zero config writes.

Testing:
- KUnit (pci_aer_sysfs, x86_64, CONFIG_PROVE_LOCKING=y,
  CONFIG_PROVE_RAW_LOCK_NESTING=y): 5/5 passed, 0 failed, 0 skipped, 0
  lockdep/WARN splats.
- Live QEMU q35 (x86_64, CONFIG_PCIEAER=y, CONFIG_PCIEAER_INJECT=y,
  CONFIG_HOTPLUG_PCI_PCIE=y, CONFIG_PROVE_LOCKING=y,
  CONFIG_PROVE_RAW_LOCK_NESTING=y):
  - Verified the real pre-pm_runtime_enable() enumeration window
    (pci_scan_single_device() / pci_device_add() before
    pci_bus_add_device(), disable_depth=1, RPM_ACTIVE,
    last_status=RPM_INVALID, D0): v1 failed sysfs uncorrectable_mask
    writes with -EACCES; v2 succeeds with balanced usage_count.
  - Verified disabled runtime PM with RPM_SUSPENDED (D0 and D3hot) and
    RPM_ACTIVE in PCI_D3cold all reject writes with -EACCES, while
    runtime-autosuspended reads stay suspended and writes wake cleanly
    (0 WARN/BUG/lockdep splats).
  - Baseline v1 matrix (615/615 checks across native AER, pci=noaer, and
    pcie_ports=compat boots, FLR saved-state persistence, RsvdP/DAC/
    CAP_SYS_ADMIN enforcement, and hot-remove with held fds).

Priyank Rathod (2):
  PCI/AER: Expose AER configuration registers through sysfs
  PCI/AER: Add KUnit tests for AER configuration sysfs

 .../ABI/testing/sysfs-bus-pci-devices-aer     |   95 +
 drivers/pci/pci.c                             |   12 +-
 drivers/pci/pci.h                             |   33 +-
 drivers/pci/pcie/Kconfig                      |   12 +
 drivers/pci/pcie/Makefile                     |    1 +
 drivers/pci/pcie/aer.c                        | 1698 ++++++++++++++-
 drivers/pci/pcie/aer_sysfs_test.c             | 1899 +++++++++++++++++
 drivers/pci/pcie/err.c                        |   67 +-
 drivers/pci/pcie/portdrv.h                    |   18 +
 drivers/pci/quirks.c                          |    5 +-
 10 files changed, 3730 insertions(+), 110 deletions(-)
 create mode 100644 drivers/pci/pcie/aer_sysfs_test.c


base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e

