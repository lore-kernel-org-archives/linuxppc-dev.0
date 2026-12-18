Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB47606A334
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 03:36:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U+sBVgmv
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrCxZ5JFzz30NF;
	Fri, 18 Dec 2026 14:36:34 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::648"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797564994;
	cv=none; b=i7tNgOO9vyVHY4nHDFsJW+Yduiy+xhz/lwVFoldgjZcnOh1EkKCTjTGpo1bL3Q9StfREPz9mlzq91Rh4PemvozSYtoYwyMBqt+InW2Rth/u9WJQONJVVYlF5x6dmhO39bTVXqGxqxUxGWaJshKIUzX3XEFcEkOyOR6Fuh4SxsJWNWUruKKjEtfq894ia5VORk1ryyrvV6C0T7EXOJKttGGIvnj5RZRlAaERNmy8Y22JvPjy15n6aR5SAIlOlKm9Vg0oLmeTfOrubxzASMfC44jDwea3QK3epyK0viAx/RnuYdN4gfHS983jakrCZNbu1N43wlHNK1Bh0lo4t+6BOag==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797564994; c=relaxed/relaxed;
	bh=7r1s/ubybaeuFPIy2ppkcw160c0CGJNGxtWfngStHsU=;
	h=Date:Mime-Version:Message-ID:Subject:From:To:Cc:Content-Type; b=ht4KoZZ7Rkar8NpLyRHm9xmJjzrR13wkL9wkuEzDVztr12wdL8G4vBVgMmX9XITfh+fwWRJQvNas2oqWywFUmBETGt8XscQYa+n+4KsltJQ++NCISJRtPTL6sI2Qb8K9umUJzsW3bfERXMrFz5au54XekeyYfnVx1rLG6VlsPDK4V1yIa5/ZyhZGG1qfcpEyvmoskVLz3/rDzK5ygFKhwKE5S1cDNqETi+pT09HRBBxi2An4HxBuwXSfgZuzF6od5+TsB97GNp8Y65qg8dEUUuER9vgR6xV1H4XNKd9ag1ALdbY8ZvhRE4/lh9VyEFMukmGj3e75MNkyWJHni3yD0A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U+sBVgmv; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::648; helo=mail-pl1-x648.google.com; envelope-from=3paokaw0kdiqzi1pwlxzq6ivsowwotm.kwutqv25xxk-lm3tq010.w7tij0.wzo@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U+sBVgmv;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--rathodpriyank.bounces.google.com (client-ip=2607:f8b0:4864:20::648; helo=mail-pl1-x648.google.com; envelope-from=3paokaw0kdiqzi1pwlxzq6ivsowwotm.kwutqv25xxk-lm3tq010.w7tij0.wzo@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x648.google.com (mail-pl1-x648.google.com [IPv6:2607:f8b0:4864:20::648])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrCxY1vK1z2ySk
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 14:36:32 +1100 (AEDT)
Received: by mail-pl1-x648.google.com with SMTP id d9443c01a7336-2f0ac2d8225so13701615ad.3
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 19:36:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797564990; x=1798169790; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7r1s/ubybaeuFPIy2ppkcw160c0CGJNGxtWfngStHsU=;
        b=U+sBVgmvQ3FZakBfrEFu/q7ws07MAyIWJ19EyDYoVyT1Gs5Zg1O49AG77UIFp1OTcW
         VYKeJYbKqzbK8VX8WlZKqFuD49t3uHO52hRj1Vk2ajPEVg+vapXTQqhysmAi4Qdxt2lk
         Whys0oTRvV2HtfHCqOzJ+U+OMzUky9bswdMK9+88a0mGYjXt9uVPceMr+vT9/6tFuY3D
         +Cm2O4Xvg6HDBllB2oTOizI2TaHPZClbIOM4rPfozadDegl04p4/sTPEaQAo1PvWOk+9
         Kj/VxwbVpZ1XKbc3NyBZCsKF2943MzuvJ/HaF+OaaMpH1EPVjdtXs807D7wvzwZMeTCH
         ZZ8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564990; x=1798169790;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7r1s/ubybaeuFPIy2ppkcw160c0CGJNGxtWfngStHsU=;
        b=YIxofnsGHZncxO62VBCuTC5invGe/NO2UnBFRMw89VSYay+w73kwTTlpuFOQ0cYXId
         c2LoyuJdBX4GmqFEUgbmHMeqfM6p+GoeHR1KTxE5rPEtDezxAH0261OqxW9kB92z6GbT
         eda2tG2mC8BwYu4hxcUusDA0doHo98CNOPNljoNDXyVr1Xaxjn0zD/4LsrGTOwxPY68j
         jTNxV2bst+E0NPgTvQrltMP3zQ8czP7g2CDvVqQOHQCTn/S9k0/+DrKQ5cQSv1NbndSH
         /cNPfLzfcl/yEnF1CxaiqqL0GW7EDn4OoUI89tH8K4RJ6a0ivJ2GnaUvfXMbzALR6AaQ
         420Q==
X-Forwarded-Encrypted: i=1; AL+hErGOBgsS6v2aT6w5mtJ589N9el8gcPKAF2doydMi7KmD0dGqiogST2wdICHagGiZebhyCmdElqrnCaxrRIE=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEq6Z9n4/z58DRK2Jrrs45tOitwNlJj62TKGWSZyOjSf1X+9DTI
	IIThhQb0px74MVoVabEbr0dejqCLSwTYLSce7eYMl7bFL+fnnNDEkDYUGG4aYLsraVYcvC60kCS
	rfnpl0zDykrBoIKSbuA3DYjBDa31C+wGN5Q==
X-Received: from plbms5.prod.google.com ([2002:a17:903:ac5:b0:2ed:e740:3702])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:ea12:b0:2f4:9ef2:b431 with SMTP id d9443c01a7336-2f548b6a7e7mr37808865ad.9.1797564989563;
 Thu, 17 Dec 2026 19:36:29 -0800 (PST)
Date: Fri, 18 Dec 2026 03:36:25 +0000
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
Message-ID: <20261218033629.3472820-1-rathodpriyank@google.com>
Subject: [PATCH 0/4] PCI/ERR: Release pci_bus_sem across recovery callbacks
 and disconnect on failed reset
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Mahesh J Salgaonkar <mahesh@linux.ibm.com>, "Oliver O'Halloran" <oohall@gmail.com>, linux-pci@vger.kernel.org, 
	intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-21.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This 4-patch series fixes two PCIe error recovery problems hit on
multi-function SR-IOV devices and switches:

1. pcie_do_recovery() holds pci_bus_sem across driver pci_error_handlers
   callbacks, causing a circular locking deadlock if a PF driver calls
   pci_disable_sriov() from .error_detected() (pci_bus_sem ->
   pci_rescan_remove_lock -> pci_bus_sem).  Patch 1 snapshots the
   affected devices before releasing pci_bus_sem, validates
   dev->subordinate in all recursive bus walkers, converts the remaining
   slot_reset() callers off pci_disable_link_state_locked(), and drops
   that now-unused export.
2. When a subordinate bus reset fails, pci_bus_error_reset() collapses
   link-wait timeouts into -ENOTTY, aer_root_reset() maps all non-zero
   returns to PCI_ERS_RESULT_DISCONNECT, and pcie_do_recovery() leaves
   failed devices in pci_channel_io_frozen or pci_channel_io_normal so
   driver teardown and sysfs remove keep issuing MMIO/config accesses to
   dead hardware.  Patches 2-4 distinguish reset timeouts (-ETIMEDOUT)
   from unsupported resets (-ENOTTY -> PCI_ERS_RESULT_NONE), and mark
   snapshot devices and their SR-IOV VFs (including VFs on bridgeless
   virtual buses) disconnected before error-status clearing and
   perm_failure notifications.

Note on prerequisite:
This series builds on top of the standalone patch "PCI: Disconnect SR-IOV
VFs on virtual buses" (https://lore.kernel.org/linux-pci/20261217174338.1012986-1-rathodpriyank@google.com/).

Testing:
I verified these exact commits on QEMU q35 (x86_64, CONFIG_PROVE_LOCKING=y,
CONFIG_DEBUG_LIST=y, CONFIG_DEBUG_ATOMIC_SLEEP=y, CONFIG_PCI_IOV=y,
CONFIG_PCI_PF_STUB=y, CONFIG_PCIEAER=y, CONFIG_PCIEAER_INJECT=y,
CONFIG_PCIE_DPC=y, CONFIG_PCI_DOE=y, CONFIG_HOTPLUG_PCI_PCIE=y) with an
igb SR-IOV PF + two igbvf VFs on a bridgeless virtual bus (bus->self ==
NULL) and an e1000e NIC on a second Root Port:
- Patch 1 (drop pci_bus_sem across recovery callbacks): a PF driver
  calling pci_disable_sriov() from .error_detected() on fatal AER hits a
  lockdep circular-locking warning and deadlocks in pci_destroy_dev() ->
  down_write(&pci_bus_sem) without this patch, and completes recovery
  cleanly with 0 lockdep warnings after; fatal AER recovery on e1000e
  (e1000_io_slot_reset() -> e1000e_disable_aspm()) recovers cleanly with
  0 lockdep or atomic-sleep warnings.
- Patches 2-4 (-ETIMEDOUT, aer_root_reset() distinction, failed-reset
  disconnect):
  - With PCI_DEV_FLAGS_NO_BUS_RESET on the Root Port,
    pci_bus_error_reset() returns -ENOTTY and aer_root_reset() now
    returns PCI_ERS_RESULT_NONE (was DISCONNECT), leaving devices
    unmarked.
  - On simulated post-SBR link failure, pci_bus_error_reset() returns
    -ETIMEDOUT (was -ENOTTY), aer_root_reset() returns
    PCI_ERS_RESULT_DISCONNECT, the PF and both virtual-bus VFs are marked
    disconnected and receive perm_failure callbacks and DISCONNECT
    uevents while the Root Port stays normal, and subsequent sysfs remove
    issues 0 config reads/writes (was 4 PF + 6 VF reads, 3 PF + 6 VF
    writes).
  - Successful fatal recovery, non-fatal NO_AER_DRIVER failure, and fatal
    NO_AER_DRIVER failure after a successful reset all leave live devices
    unmarked.

Priyank Rathod (4):
  PCI/ERR: Don't hold pci_bus_sem across recovery callbacks
  PCI: Return -ETIMEDOUT from pci_bus_error_reset() on failed reset
  PCI/AER: Tell unsupported from failed resets in aer_root_reset()
  PCI/ERR: Mark devices disconnected if reset fails

 drivers/net/ethernet/intel/e1000e/netdev.c |   40 +-
 drivers/net/ethernet/intel/igc/igc_main.c  |    2 +-
 drivers/pci/bus.c                          |   77 +-
 drivers/pci/pci.c                          |   31 +-
 drivers/pci/pci.h                          |    3 +
 drivers/pci/pcie/aer.c                     |   34 +-
 drivers/pci/pcie/aspm.c                    |   39 +-
 drivers/pci/pcie/err.c                     | 1006 ++++++++++++++++++--
 drivers/pci/probe.c                        |    2 +-
 drivers/pci/remove.c                       |    2 +-
 include/linux/pci.h                        |    3 -
 11 files changed, 1090 insertions(+), 149 deletions(-)


base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e
prerequisite-patch-id: a38b0ec1ce413b00e14bb284fdda0c4a090d2d01

