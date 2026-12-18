Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F8A9606A32C
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 03:52:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AuPHwspP
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrDJ34jHmz30NF;
	Fri, 18 Dec 2026 14:52:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1045"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797565955;
	cv=none; b=SHZm92sIPFKU2I7R2nyZFHDN229ozAgN/rjbmUT5rVKitxOo4R1wHNk3T9MO3LlEfqguagF5eYf58NPoAJ/weCTMt7sl+gCyALm1yXtNUwLIxJBGfKryiRz3GWlIXWI+kg6Wo/EeicSH4wU6wUx+PPZoYLLfxN6pwZwT2xB6tcA0UY+V0MdSvGg1eAFy6QutXfqZu45cSoMiPpredHJKsPoQtIDsGiA6VIGlWDJZzmgm9BqVl8IpNZaFACPo+9i3wf9KPAl2p6/oLXfQWLSOiQFjHtEYTe5gx8xCvBV2LdqrNSRapQsU5GOP7MaCaHXWPlW02zcZZMV8YOfSX8IenA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797565955; c=relaxed/relaxed;
	bh=2EI0JwQEDRpGo5XyJ23pw1qESW6k94IXHE2k7Q2BLf8=;
	h=Date:Mime-Version:Message-ID:Subject:From:To:Cc:Content-Type; b=T1CLncWxOvJTUkP+0AHKf4AbRc+JX7Ro2yel97FMs3ebIBfGfBsUilVIAXG9zne/9eQBrU/kJj2Tf9RvpyNLq1xlVqbxjeY3lICN9RLjpMlDtHz7jWK5eHdmoxLkfogQQkxRxtRMx4mSW9leMigmeiL7ZLPjxrBi+IG6856FP9AAvYvAoHGgAee8Ke5rfDqVL0VNuJMymhYn64OQv0qWGrf4DIkBWIKqwGj36JAX+NWQ2xF6O+UbFq/PLdLscErLlE0y1EV/oYAQKbGT0UzLvXRT8YVmoxFun0Az/scXpqR59wJrjojHvJwkfsqPjzhzMahFna+MkpppRMhEuqi/0Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AuPHwspP; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1045; helo=mail-pj1-x1045.google.com; envelope-from=3_60kaw0kde47q9x4t57yeq30w44w1u.s421y3ad55s-tub1y898.4f1qr8.47w@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AuPHwspP;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--rathodpriyank.bounces.google.com (client-ip=2607:f8b0:4864:20::1045; helo=mail-pj1-x1045.google.com; envelope-from=3_60kaw0kde47q9x4t57yeq30w44w1u.s421y3ad55s-tub1y898.4f1qr8.47w@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1045.google.com (mail-pj1-x1045.google.com [IPv6:2607:f8b0:4864:20::1045])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrDJ23yYBz2ykX
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 14:52:33 +1100 (AEDT)
Received: by mail-pj1-x1045.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so1989970a91.1
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 19:52:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797565951; x=1798170751; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2EI0JwQEDRpGo5XyJ23pw1qESW6k94IXHE2k7Q2BLf8=;
        b=AuPHwspPMyFbL+AjZ0PkhRr2dmKa2GQHNB5T9wP6yHFW9NpzH/QKNpXrFE0bybax6Z
         lOixF1Wq+CqxdNO+aYY3dWHV5/7nC7Om+xSveXwq1aCIvx2hSEBH8wWCZPA7kr4/zLL1
         Kf4umpjP/aeBtKT2ubNhAU/I7mf7gtFENZl9K3KPdjSb11wd+ZD0MbyQKjf1SHgqpEt8
         HQu4Eb3JiCPU0sk4dsW5JINdjBQJ8nm6Cge4JT2H93Lev7SMj49Y0ZB/XxuSsFO7cL6a
         TUXhfy4IfJxwDhrBPdf1kv/5Ku1Vmay1XK0byDwkREBPW++afLwD8M8m2vF2cAM8At/S
         OXgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797565951; x=1798170751;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2EI0JwQEDRpGo5XyJ23pw1qESW6k94IXHE2k7Q2BLf8=;
        b=zO2zSqWgow7WRWxDh62hKumQxOCGvkNEyhLxyjvG80oR5N9knVUQ7tvEXxBiY2TNAJ
         jgx6BcJ4oXiDdqC/7YcJyAvs9Ti2XGzUV5xo4n5culJm2fJnhlDJgfJHZhA1g77GkOgN
         3K+euta2qAdAni0JHzfOUHsKCboLYsjokhwUdusLH3qWkpIRNBUhJt8MWNFeUKrcmFlL
         N2BZr3iM4ZeDiOWxFf+wXD42M5YUf0uSSLzsfMxr3wA5aijVzlus95KqWur07QFAQAyX
         9lW34PP2Zh4Wzr1aQOMrL2LtOYH9wGVBHvPRmrGM4zNm9HFO/Qq+64j3Wph3yVYroZSo
         l+JQ==
X-Forwarded-Encrypted: i=1; AL+hErH/cN40Cdp7l0O9OzRCTuFnGjHFqgNnjPqmGPUph5TdSWCz3uM+SYqN7iqRBJSe+Jq6ufupUJAtWfpsx7Q=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEndpd2RwrU6Z1IP0jlnPKqP8+3mwIQvSiUF7H/N/Hj4gHsoC2m
	BSD3qKCClMsRlfaO71VQERLgsMi+X9aO377jUl6rxQq1oSjFHUZd0193MZoOVnoYfAOc/N9dCji
	nSfJMNhN44A9zNS7KOUDIXdcnRgDpl8Bumw==
X-Received: from pjpb10.prod.google.com ([2002:a17:90a:990a:b0:3b9:6a55:1b1b])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1b05:b0:3b9:582d:f5a7 with SMTP id 98e67ed59e1d1-3b98f673658mr767615a91.17.1797565951261;
 Thu, 17 Dec 2026 19:52:31 -0800 (PST)
Date: Fri, 18 Dec 2026 03:52:28 +0000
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
Message-ID: <20261218035230.3496134-1-rathodpriyank@google.com>
Subject: [PATCH 0/2] PCI/AER: Expose AER configuration registers through sysfs
 and add KUnit tests
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, 
	Mahesh J Salgaonkar <mahesh@linux.ibm.com>, "Oliver O'Halloran" <oohall@gmail.com>, linux-pci@vger.kernel.org, 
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

Testing:
- KUnit (pci_aer_sysfs, x86_64, CONFIG_PROVE_LOCKING=y,
  CONFIG_PROVE_RAW_LOCK_NESTING=y): 5/5 passed, 0 failed, 0 skipped, 0
  lockdep/WARN splats.
- Live QEMU q35 (x86_64, CONFIG_PCIEAER=y, CONFIG_PCIEAER_INJECT=y,
  CONFIG_HOTPLUG_PCI_PCIE=y, CONFIG_PROVE_LOCKING=y,
  CONFIG_PROVE_RAW_LOCK_NESTING=y) with four AER/ECRC-capable
  pcie-root-ports, igb (PF + SR-IOV VF), e1000e, and non-AER devices:
  verified 615/615 checks across native AER, pci=noaer, and
  pcie_ports=compat boots (attribute visibility/modes, read/write/restore
  parity against raw config space and setpci, saved-state persistence
  across igb FLR reset, RsvdP/malformed/overflow rejection, CAP_SYS_ADMIN
  and DAC enforcement, and e1000e hot-remove with held fds returning
  -ENODEV + rescan) with 0 WARN/BUG/lockdep splats.

Priyank Rathod (2):
  PCI/AER: Expose AER configuration registers through sysfs
  PCI/AER: Add KUnit tests for AER configuration sysfs

 .../ABI/testing/sysfs-bus-pci-devices-aer     |   95 +
 drivers/pci/pci.c                             |   12 +-
 drivers/pci/pci.h                             |   33 +-
 drivers/pci/pcie/Kconfig                      |   12 +
 drivers/pci/pcie/Makefile                     |    1 +
 drivers/pci/pcie/aer.c                        | 1652 ++++++++++++++-
 drivers/pci/pcie/aer_sysfs_test.c             | 1841 +++++++++++++++++
 drivers/pci/pcie/err.c                        |   67 +-
 drivers/pci/pcie/portdrv.h                    |   18 +
 drivers/pci/quirks.c                          |    5 +-
 10 files changed, 3626 insertions(+), 110 deletions(-)
 create mode 100644 drivers/pci/pcie/aer_sysfs_test.c


base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e

