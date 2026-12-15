Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC5B8606A32D
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 21:54:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Yyf6F52X
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jprRb2jR3z3cNB;
	Wed, 16 Dec 2026 08:54:19 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::246"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797371659;
	cv=none; b=EIn7ZGpQca1DlhVzcBYi8rGWihFRovwIHEYoPorKleBVebCedRPTFcvlUp00HWUHVn7cYRCw1clOWHZ2SQ214yQs6tqHgqDzFjI/cw70OGwy1FPxqx98pN3ZcCv6x8PeitybSzm8XFDDMwzc61cUGRJy75131JooGlaoQXRdb3m4iAWU9cFFDAUM3nZZ9/q90nsNQhh1MfIQqmeLz9kysCyGjR6+tyCxr6DhgSKeiGz1qPaKurj1r0wr+FDP+LFn1jJfrrxZpVpfOqneg93G5n1IoK46ai3gOJjVuaF/w88yQz2bDrUOR7Yd5QEMDfDyAkdWQTRgSriox6XkWsgnsA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797371659; c=relaxed/relaxed;
	bh=lH7sBEhqukvQbkH3vyaRtfKbhAO/+/twS1jW69TTNyE=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=lM6f1eC3h/Xo1V6PPdvqeIPTuNwexmXbH6xY5CBweLUpLnQGCDAn9cPu7jMidxikUEryEm9v65KLVip2WC4cDZUP+p7bEgqgiuDKMDfrm+WuUgYeXTFYdMIs/zu3QM8yg7h5HyK3r9jicmdfcR6+9Omd+NGw6AqHVN7n9n7PVBUEgAAWYONhFiEz4py6t6fh+JvZpfkY6oydaMmOlzVlM2+9nIZr1+ty6NMM2iKT4wS0uFVBT5Fm2C/N8AcXe+Kx+WFYkKNvkZS0IaQEG3KyNPrbm2PxXwhvCQV10ll1F4sOLSwyKIM8HQibj768JLDeCDh6IjRPmLqwQ++FrSoXYQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Yyf6F52X; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::246; helo=mail-oi1-x246.google.com; envelope-from=3brchawgkdfs6f3me35d9hh9e7.5hfebgnqii5-67oeblml.hse34l.hk9@flex--dmatlack.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Yyf6F52X;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--dmatlack.bounces.google.com (client-ip=2607:f8b0:4864:20::246; helo=mail-oi1-x246.google.com; envelope-from=3brchawgkdfs6f3me35d9hh9e7.5hfebgnqii5-67oeblml.hse34l.hk9@flex--dmatlack.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-oi1-x246.google.com (mail-oi1-x246.google.com [IPv6:2607:f8b0:4864:20::246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jprRY3CZwz3cNp
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 08:54:17 +1100 (AEDT)
Received: by mail-oi1-x246.google.com with SMTP id 5614622812f47-57f046962e9so779695b6e.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 13:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371655; x=1797976455; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lH7sBEhqukvQbkH3vyaRtfKbhAO/+/twS1jW69TTNyE=;
        b=Yyf6F52XpnYtfALygXck9krPGuxChNDW8cCrhOcIk5vgZDIZXXSbOIMKbGmJg3wnrr
         3G03PPOJ7zEMaZO0yRoh24a38L2UHnDkkzENu2lY9psDHu0Ak+wncfAY7wVS38aPRpY/
         R/L/0D3Px6EOKLvnadZ6/ascW6r3kznvcywPLwHR5QJATUh7z8rMxdmU24UhjIItc6al
         0AVp+rBcmKBEuUe8bprHBvTn2d/PmjAxSPBZETnxeSmx2mvcrIduyOIE82X13kl3r437
         MABg5BoS9v9uau5MW6xum17Hd8yfDdqCyQnaabKQmu7odJnIc0QzoAsQTWSQOJvTtssK
         /SSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371655; x=1797976455;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lH7sBEhqukvQbkH3vyaRtfKbhAO/+/twS1jW69TTNyE=;
        b=YsgU2Wxk0yVFi95bjL4PlCRFZKqT9vtb/LrwgZeFPLP+13Ry/8/wSkrpjlYAbp4eEs
         xF5fVm1HgHGefpbeWGDqVoYo1/bThrLQGJIfV7dP75FZ5C4wzmTukKdIRpSaDwVyQ07u
         rrluZI6ahniS/EGHqgfbUdIK73p7A3Tunj3KDgopCBP0b81sTHPZuOmkUJQsffz6Njri
         5ZkVAaTjjNqnhGAltJjMZ5eF4Oda2TFhzVLHdQd3nOy9PM7U+Wx7Hfm0sAvcDsVMMibK
         yEnoE+brjJX9Qv2WP2sBo59bDy8dDvznzrcw6Z1OZ29KKmTFSjxsbR9sTWJsdFhLqrMZ
         oxog==
X-Forwarded-Encrypted: i=1; AL+hErEVs4OVBh8XSTikOTW28Lk7Vp1yTR9GkMMRVy9CkjE0PQQXPgjvlCF0TPRPRkdtOut9gSjpe3un96F6EBk=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEpKWsCKR3UYKXzdD0svmpHrC0Rg+CBSX2NXh+xBBbzC4gWEluO
	xwcRhlCT0ZuWVu9S1C/8V/L+n1PMCUIipZ93UnbiAKXtlLAAO2flmZCPcQzQnAF+6PEOxwfHt93
	DtH8KKRRw8ILy7A==
X-Received: from iobfj5.prod.google.com ([2002:a05:6602:645:b0:9eb:59fa:ac28])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a4a:da45:0:b0:71b:16dd:fc29 with SMTP id 006d021491bc7-71f6b7527e5mr347806eaf.68.1797371654879;
 Tue, 15 Dec 2026 13:54:14 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:51 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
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
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-6-dmatlack@google.com>
Subject: [PATCH v3 05/20] PCI: Add an offset-indexed saved config store for
 capability registers
From: David Matlack <dmatlack@google.com>
To: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	linux-scsi@vger.kernel.org, liveupdate@lists.linux.dev
Cc: Alexander Graf <graf@amazon.com>, Alex Deucher <alexander.deucher@amd.com>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	"=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>, David Airlie <airlied@gmail.com>, 
	David Matlack <dmatlack@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, Jason Gunthorpe <jgg@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Josh Hilke <jrhilke@google.com>, Kenneth Feng <kenneth.feng@amd.com>, 
	Lukas Wunner <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	"Oliver O'Halloran" <oohall@gmail.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Samiullah Khawaja <skhawaja@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Simona Vetter <simona@ffwll.ch>, 
	Sourabh Jain <sourabhjain@linux.ibm.com>, Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Extend struct pci_saved_config so that it can hold capability registers
as well as the configuration space header, indexed by the offset of each
register in configuration space. Registers beyond the header are
reserved during device setup, and their values are allocated in one
piece once every capability has been initialized.

Today each capability that has state to preserve across a reset owns a
separate save buffer, allocated by pci_add_cap_save_buffer() and found
by capability ID. The layout of each buffer is private to the code that
saves and restores that capability: a dense array of whichever registers
that code happens to save, in whichever order it saves them.

That has a few consequences:

  - Each capability allocates its own buffer, at ten call sites (plus
    one hand-built by a quirk) that can each fail independently. Four
    of them (AER, DPC, PTM, TPH) ignore the failure, and the save paths for
    those capabilities return quietly when the buffer is missing, so
    nothing in the PCI core reports which capability was left unsaved.

  - The layout is defined by the kernel rather than by the device, so it
    changes whenever the core starts or stops saving a register.

  - Nothing ties a saved value back to the register it came from, so
    the buffers cannot be handed to a different kernel, e.g. across a
    Live Update.

Reserve registers by configuration space offset during device setup
instead. Reserving a register sets a bit in a per-device bitmap with one
bit per DWORD of configuration space, so a register's position in the
store follows from its offset, and whether it is saved is recorded in
the bitmap. The bits for the header are always set, so the bitmap
describes everything that is saved for the device. The header itself
stays embedded in struct pci_dev and is looked up without the bitmap, so
it is saved and restored even if nothing else can be.

Size the bitmap from pci_dev.cfg_size and allocate it at the start of
pci_init_capabilities(): 8 bytes for a device with 256 bytes of
configuration space, 128 bytes for one with 4096. cfg_size is final by
then. pci_setup_device() sets it and runs the early fixups, and
pci_device_add() runs the header fixups, before calling
pci_init_capabilities(). Allocate the values for the reserved DWORDs at
the end of pci_init_capabilities(), once their number is known. struct
pci_dev grows by 24 bytes on x86_64 (2480 to 2504), not counting the
bitmap and the values, which are allocated separately.

Either allocation can fail. Report it once, with pci_err(), and leave the
store unavailable: reservations then fail with -ENOMEM, nothing beyond
the header is saved, and the header is still saved and restored. Add
pci_saved_config_available() so that callers of the accessors for saved
capability values, which WARN if the store is missing, can check for
that once.

Save registers a DWORD at a time, since configuration space reads have
no side effects, but restore them at their own width: neighbouring
registers within a DWORD may be RW1C or may not tolerate being written,
e.g. PCI_EXP_DEVCTL and PCI_EXP_DEVSTA share a DWORD. Access saved
values with READ_ONCE() and WRITE_ONCE(), so that a reader never sees a
partially updated DWORD, but add no locking: callers serialize updates
to a given register as they did before.

Refuse a reservation that runs past cfg_size with a one-time pci_warn(),
since the offset came from the device, and remember that the device's
saved state is incomplete. WARN on other misuse, such as reserving a
register before pci_saved_config_init() or accessing one that was never
reserved, which indicates a kernel bug.

No capability uses this yet. Subsequent patches convert them one at a
time, after which the per-capability buffers are removed.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pci.h          |  16 ++
 drivers/pci/probe.c        |   7 +
 drivers/pci/saved-config.c | 381 +++++++++++++++++++++++++++++++++++--
 include/linux/pci.h        |  23 ++-
 4 files changed, 408 insertions(+), 19 deletions(-)

diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index f703a00a3e41..b59464296827 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -267,6 +267,22 @@ struct pci_cap_saved_state *pci_find_saved_cap(struct pci_dev *dev, char cap);
 struct pci_cap_saved_state *pci_find_saved_ext_cap(struct pci_dev *dev,
 						   u16 cap);
 
+/* DWORDs of the configuration space header, i.e. pci_saved_config.header[] */
+#define PCI_STD_HEADER_DWORDS	(PCI_STD_HEADER_SIZEOF / sizeof(u32))
+
+void pci_saved_config_init(struct pci_dev *dev);
+void pci_saved_config_finalize(struct pci_dev *dev);
+void pci_saved_config_release(struct pci_dev *dev);
+bool pci_saved_config_available(struct pci_dev *dev);
+int pci_saved_config_reserve(struct pci_dev *dev, unsigned int off,
+			     unsigned int len);
+bool pci_saved_config_reserved(struct pci_dev *dev, unsigned int off);
+void pci_saved_config_save_word(struct pci_dev *dev, unsigned int off);
+void pci_saved_config_save_dword(struct pci_dev *dev, unsigned int off);
+void pci_saved_config_restore_word(struct pci_dev *dev, unsigned int off);
+void pci_saved_config_restore_dword(struct pci_dev *dev, unsigned int off);
+u16 pci_saved_config_get_word(struct pci_dev *dev, unsigned int off);
+void pci_saved_config_set_word(struct pci_dev *dev, unsigned int off, u16 val);
 void pci_saved_config_set_dword(struct pci_dev *dev, unsigned int off, u32 val);
 
 #define PCI_PM_D2_DELAY         200	/* usec; see PCIe r4.0, sec 5.9.1 */
diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index 2e84fc3d5df9..39e2e0ef75cc 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -2484,6 +2484,7 @@ static void pci_release_capabilities(struct pci_dev *dev)
 	pci_rcec_exit(dev);
 	pci_iov_release(dev);
 	pci_free_cap_save_buffers(dev);
+	pci_saved_config_release(dev);
 }
 
 /**
@@ -2665,6 +2666,9 @@ static void pci_imm_ready_init(struct pci_dev *dev)
 
 static void pci_init_capabilities(struct pci_dev *dev)
 {
+	/* Before any capability reserves saved registers */
+	pci_saved_config_init(dev);
+
 	pci_ea_init(dev);		/* Enhanced Allocation */
 	pci_msi_init(dev);		/* Disable MSI */
 	pci_msix_init(dev);		/* Disable MSI-X */
@@ -2693,6 +2697,9 @@ static void pci_init_capabilities(struct pci_dev *dev)
 
 	pcie_report_downtraining(dev);
 	pci_init_reset_methods(dev);
+
+	/* No capability may reserve saved registers after this */
+	pci_saved_config_finalize(dev);
 }
 
 /*
diff --git a/drivers/pci/saved-config.c b/drivers/pci/saved-config.c
index 26ffba2c7980..0ee6f22f3d00 100644
--- a/drivers/pci/saved-config.c
+++ b/drivers/pci/saved-config.c
@@ -2,20 +2,255 @@
 /*
  * Saved configuration space.
  *
- * pci_save_state() saves a device's configuration space header, and
- * pci_restore_state() writes it back. Code that needs to read or change the
- * saved values in between uses the accessors below, so that it does not
- * depend on how the PCI core stores them.
+ * The configuration space registers that the PCI core saves and restores
+ * across resets and power transitions are kept in struct pci_saved_config,
+ * indexed by the offset of each register in the device's configuration
+ * space. The layout of the saved state is therefore described by the device
+ * rather than by the kernel, and does not change when the PCI core starts or
+ * stops saving a given register.
+ *
+ * The configuration space header is always saved, in an array embedded in
+ * struct pci_dev so that saving it cannot fail. Any other register is saved
+ * only if it was reserved during device setup. All reservations must be made
+ * before the store is finalized, which lets their values be held in a single
+ * allocation.
+ *
+ * Registers are saved a DWORD at a time, since configuration space reads
+ * have no side effects. Restoring is done at the width of the register being
+ * restored, because neighbouring registers within the same DWORD may not
+ * tolerate being written.
+ *
+ * Saved values are read and written with READ_ONCE() and WRITE_ONCE(), but
+ * the store has no lock: callers serialize updates to a given register as
+ * they did before.
  */
 
+#include <linux/bitmap.h>
 #include <linux/pci.h>
+#include <linux/slab.h>
 
 #include "pci.h"
 
-static bool pci_saved_config_valid_off(unsigned int off)
+/* Number of bits in pci_saved_config.dword_map, one per DWORD */
+static unsigned int pci_saved_config_nbits(struct pci_dev *dev)
+{
+	return DIV_ROUND_UP(dev->cfg_size, sizeof(u32));
+}
+
+/* Bit offset of the register at @off within its containing DWORD */
+static unsigned int pci_saved_config_shift(unsigned int off)
+{
+	return 8 * (off & (sizeof(u32) - 1));
+}
+
+/**
+ * pci_saved_config_available - test whether the store for registers beyond
+ *				the header was allocated
+ * @dev: the PCI device
+ *
+ * Room for the registers that are reserved beyond the configuration space
+ * header is allocated during device setup. If that allocation failed, only
+ * the header is saved.
+ *
+ * Return: true if the store has been allocated, false otherwise.
+ */
+bool pci_saved_config_available(struct pci_dev *dev)
+{
+	struct pci_saved_config *cfg = &dev->saved_config;
+
+	return cfg->dword_map && cfg->dword_val;
+}
+
+/**
+ * pci_saved_config_reserved - test whether a register is saved
+ * @dev: the PCI device
+ * @off: offset of the register in configuration space
+ *
+ * Return: true if the DWORD containing @off is saved, i.e. it is part of the
+ * configuration space header, or it was reserved and the store is available.
+ * False otherwise.
+ */
+bool pci_saved_config_reserved(struct pci_dev *dev, unsigned int off)
+{
+	struct pci_saved_config *cfg = &dev->saved_config;
+	unsigned int dword = off / sizeof(u32);
+
+	if (dword < PCI_STD_HEADER_DWORDS)
+		return true;
+
+	if (!pci_saved_config_available(dev) ||
+	    dword >= pci_saved_config_nbits(dev))
+		return false;
+
+	return test_bit(dword, cfg->dword_map);
+}
+
+/*
+ * Return a pointer to the saved DWORD that contains the register at off, or
+ * NULL if that DWORD is not saved. Header DWORDs are in cfg->header and are
+ * found without the bitmap, so that the header is saved and restored even if
+ * the store could not be allocated. Other DWORDs are packed into
+ * cfg->dword_val in bitmap order.
+ */
+static u32 *pci_saved_config_ptr(struct pci_dev *dev, unsigned int off)
+{
+	struct pci_saved_config *cfg = &dev->saved_config;
+	unsigned int dword = off / sizeof(u32);
+
+	if (dword < PCI_STD_HEADER_DWORDS)
+		return &cfg->header[dword];
+
+	if (!pci_saved_config_reserved(dev, off))
+		return NULL;
+
+	return &cfg->dword_val[bitmap_weight(cfg->dword_map, dword) -
+			       PCI_STD_HEADER_DWORDS];
+}
+
+/*
+ * Like pci_saved_config_ptr(), for callers that expect the register at @off
+ * to be saved.
+ *
+ * Reaching a register that was never reserved is a kernel bug, unless a
+ * reservation was refused because the device described a register beyond the
+ * end of its configuration space; that was reported when it happened.
+ *
+ * If the store is not available, WARN only if @need_store is set. Saving and
+ * restoring are best effort, and run on every device, so they quietly skip
+ * registers then. Callers that read or change a saved value check
+ * pci_saved_config_available() first.
+ */
+static u32 *pci_saved_config_lookup(struct pci_dev *dev, unsigned int off,
+				    bool need_store)
+{
+	struct pci_saved_config *cfg = &dev->saved_config;
+	u32 *ptr = pci_saved_config_ptr(dev, off);
+
+	if (ptr)
+		return ptr;
+
+	if (!pci_saved_config_available(dev))
+		WARN_ONCE(need_store,
+			  "%s: no saved config store for offset %#x\n",
+			  pci_name(dev), off);
+	else
+		WARN_ONCE(!cfg->incomplete,
+			  "%s: config space offset %#x was not reserved\n",
+			  pci_name(dev), off);
+
+	return NULL;
+}
+
+/**
+ * pci_saved_config_reserve - reserve room to save a register
+ * @dev: the PCI device
+ * @off: offset of the register in configuration space
+ * @len: size of the register in bytes
+ *
+ * Reserve room to save the register at @off, which may then be saved with
+ * pci_saved_config_save_word() and friends. Must be called during device
+ * setup, after pci_saved_config_init() and before the store is finalized.
+ * The configuration space header is always saved, and cannot be reserved.
+ *
+ * Return: 0 on success, -ENOMEM if the store could not be allocated, or
+ * another negative errno if the register cannot be saved.
+ */
+int pci_saved_config_reserve(struct pci_dev *dev, unsigned int off,
+			     unsigned int len)
+{
+	struct pci_saved_config *cfg = &dev->saved_config;
+	unsigned int first, last;
+
+	if (WARN_ON_ONCE(!cfg->initialized))
+		return -EINVAL;
+
+	if (WARN_ON(cfg->finalized))
+		return -EBUSY;
+
+	if (WARN_ON(!len || off < PCI_STD_HEADER_SIZEOF))
+		return -EINVAL;
+
+	/* pci_saved_config_init() reported the failure */
+	if (!cfg->dword_map)
+		return -ENOMEM;
+
+	/*
+	 * Capability sizes and table offsets can come from the device, so a
+	 * malformed or unresponsive device can describe a range that runs past
+	 * the end of its configuration space. That is not a kernel bug, so
+	 * warn about it once per device rather than WARN.
+	 */
+	if (off + len > dev->cfg_size) {
+		if (!cfg->incomplete)
+			pci_warn(dev, "not saving %u bytes at config space offset %#x, beyond config space size %#x\n",
+				 len, off, dev->cfg_size);
+		cfg->incomplete = true;
+		return -EINVAL;
+	}
+
+	first = off / sizeof(u32);
+	last = (off + len - 1) / sizeof(u32);
+
+	bitmap_set(cfg->dword_map, first, last - first + 1);
+
+	return 0;
+}
+
+/**
+ * pci_saved_config_save_dword - save a 32-bit register
+ * @dev: the PCI device
+ * @off: offset of the register in configuration space
+ */
+void pci_saved_config_save_dword(struct pci_dev *dev, unsigned int off)
 {
-	return !WARN_ON_ONCE(off >= PCI_STD_HEADER_SIZEOF ||
-			     !IS_ALIGNED(off, sizeof(u32)));
+	u32 *ptr = pci_saved_config_lookup(dev, off, false);
+	u32 val;
+
+	if (!ptr)
+		return;
+
+	pci_read_config_dword(dev, ALIGN_DOWN(off, sizeof(u32)), &val);
+	WRITE_ONCE(*ptr, val);
+}
+
+/**
+ * pci_saved_config_save_word - save a 16-bit register
+ * @dev: the PCI device
+ * @off: offset of the register in configuration space
+ */
+void pci_saved_config_save_word(struct pci_dev *dev, unsigned int off)
+{
+	pci_saved_config_save_dword(dev, ALIGN_DOWN(off, sizeof(u32)));
+}
+
+/**
+ * pci_saved_config_restore_dword - restore a 32-bit register
+ * @dev: the PCI device
+ * @off: offset of the register in configuration space
+ */
+void pci_saved_config_restore_dword(struct pci_dev *dev, unsigned int off)
+{
+	u32 *ptr = pci_saved_config_lookup(dev, off, false);
+
+	if (ptr)
+		pci_write_config_dword(dev, off, READ_ONCE(*ptr));
+}
+
+/**
+ * pci_saved_config_restore_word - restore a 16-bit register
+ * @dev: the PCI device
+ * @off: offset of the register in configuration space
+ */
+void pci_saved_config_restore_word(struct pci_dev *dev, unsigned int off)
+{
+	u32 *ptr = pci_saved_config_lookup(dev, off, false);
+	u32 val;
+
+	if (!ptr)
+		return;
+
+	val = READ_ONCE(*ptr);
+	pci_write_config_word(dev, off, val >> pci_saved_config_shift(off));
 }
 
 /**
@@ -23,34 +258,146 @@ static bool pci_saved_config_valid_off(unsigned int off)
  * @dev: the PCI device
  * @off: offset of the register in configuration space
  *
- * Only the configuration space header can be read with this, i.e. @off must
- * be a DWORD-aligned offset below PCI_STD_HEADER_SIZEOF.
+ * The configuration space header can always be read. Any other register must
+ * have been reserved, and the store must be available.
  *
- * Return: the value of the register saved by pci_save_state(), or 0 if @off
- * is not valid.
+ * Return: the saved value of the register, or 0 if it is not saved.
  */
 u32 pci_saved_config_get_dword(struct pci_dev *dev, unsigned int off)
 {
-	if (!pci_saved_config_valid_off(off))
+	u32 *ptr;
+
+	if (WARN_ON_ONCE(!IS_ALIGNED(off, sizeof(u32))))
 		return 0;
 
-	return dev->saved_config.header[off / sizeof(u32)];
+	ptr = pci_saved_config_lookup(dev, off, true);
+
+	return ptr ? READ_ONCE(*ptr) : 0;
 }
 EXPORT_SYMBOL_GPL(pci_saved_config_get_dword);
 
+/**
+ * pci_saved_config_get_word - get the saved value of a 16-bit register
+ * @dev: the PCI device
+ * @off: offset of the register in configuration space
+ *
+ * Return: the saved value of the register, or 0 if it is not saved.
+ */
+u16 pci_saved_config_get_word(struct pci_dev *dev, unsigned int off)
+{
+	u32 dword;
+
+	dword = pci_saved_config_get_dword(dev, ALIGN_DOWN(off, sizeof(u32)));
+
+	return dword >> pci_saved_config_shift(off);
+}
+
 /**
  * pci_saved_config_set_dword - change the saved value of a 32-bit register
  * @dev: the PCI device
  * @off: offset of the register in configuration space
  * @val: value to save
  *
- * Only the configuration space header can be changed with this, i.e. @off
- * must be a DWORD-aligned offset below PCI_STD_HEADER_SIZEOF.
+ * The configuration space header can always be changed. Any other register
+ * must have been reserved, and the store must be available.
  */
 void pci_saved_config_set_dword(struct pci_dev *dev, unsigned int off, u32 val)
 {
-	if (!pci_saved_config_valid_off(off))
+	u32 *ptr;
+
+	if (WARN_ON_ONCE(!IS_ALIGNED(off, sizeof(u32))))
 		return;
 
-	dev->saved_config.header[off / sizeof(u32)] = val;
+	ptr = pci_saved_config_lookup(dev, off, true);
+	if (ptr)
+		WRITE_ONCE(*ptr, val);
+}
+
+/**
+ * pci_saved_config_set_word - change the saved value of a 16-bit register
+ * @dev: the PCI device
+ * @off: offset of the register in configuration space
+ * @val: value to save
+ */
+void pci_saved_config_set_word(struct pci_dev *dev, unsigned int off, u16 val)
+{
+	unsigned int shift = pci_saved_config_shift(off);
+	u32 *ptr = pci_saved_config_lookup(dev, off, true);
+	u32 dword;
+
+	if (!ptr)
+		return;
+
+	dword = READ_ONCE(*ptr) & ~((u32)U16_MAX << shift);
+
+	/* A single store, so a concurrent reader never sees a partial update */
+	WRITE_ONCE(*ptr, dword | ((u32)val << shift));
+}
+
+/**
+ * pci_saved_config_init - prepare to reserve saved registers
+ * @dev: the PCI device
+ *
+ * Called during device setup, before any capability reserves registers. The
+ * size of the device's configuration space is final by then.
+ */
+void pci_saved_config_init(struct pci_dev *dev)
+{
+	struct pci_saved_config *cfg = &dev->saved_config;
+
+	cfg->initialized = true;
+
+	cfg->dword_map = bitmap_zalloc(pci_saved_config_nbits(dev), GFP_KERNEL);
+	if (!cfg->dword_map) {
+		pci_err(dev, "unable to allocate saved config bitmap\n");
+		return;
+	}
+
+	/* The header is always saved */
+	bitmap_set(cfg->dword_map, 0, PCI_STD_HEADER_DWORDS);
+}
+
+/**
+ * pci_saved_config_finalize - allocate room for a device's saved registers
+ * @dev: the PCI device
+ *
+ * Called once every capability that reserves registers has been initialized.
+ * No register may be reserved after this.
+ */
+void pci_saved_config_finalize(struct pci_dev *dev)
+{
+	struct pci_saved_config *cfg = &dev->saved_config;
+
+	cfg->finalized = true;
+
+	if (!cfg->dword_map)
+		return;
+
+	cfg->nr_dwords = bitmap_weight(cfg->dword_map,
+				       pci_saved_config_nbits(dev)) -
+			 PCI_STD_HEADER_DWORDS;
+
+	/*
+	 * Allocate even if nothing was reserved: the allocation then returns
+	 * ZERO_SIZE_PTR, which is enough to mark the store available.
+	 */
+	cfg->dword_val = kzalloc_objs(*cfg->dword_val, cfg->nr_dwords,
+				      GFP_KERNEL);
+	if (!cfg->dword_val)
+		pci_err(dev, "unable to allocate %u saved config registers\n",
+			cfg->nr_dwords);
+}
+
+/**
+ * pci_saved_config_release - free a device's saved registers
+ * @dev: the PCI device
+ */
+void pci_saved_config_release(struct pci_dev *dev)
+{
+	struct pci_saved_config *cfg = &dev->saved_config;
+
+	kfree(cfg->dword_val);
+	cfg->dword_val = NULL;
+	bitmap_free(cfg->dword_map);
+	cfg->dword_map = NULL;
 }
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 1385ac94845c..6140f52f19d9 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -336,14 +336,33 @@ struct pci_vpd {
 
 /**
  * struct pci_saved_config - a device's saved configuration space
- * @header: the configuration space header
+ * @header: the configuration space header, which is always saved
+ * @nr_dwords: number of DWORDs reserved beyond the header, i.e. entries in
+ *	       @dword_val
+ * @initialized: set once pci_saved_config_init() has run, whether or not
+ *		 @dword_map could be allocated
+ * @finalized: set once pci_saved_config_finalize() has run, after which
+ *	       nothing may be reserved
+ * @incomplete: set if the device described a register beyond the end of its
+ *		configuration space, so a reservation was refused
+ * @dword_map: one bit per DWORD of configuration space, up to
+ *	       pci_dev.cfg_size, set if that DWORD is saved. The bits for the
+ *	       header are always set.
+ * @dword_val: saved values of the reserved DWORDs beyond the header, in
+ *	       ascending configuration space offset order
  *
  * Private to the PCI core, defined here only so that it can be embedded in
  * struct pci_dev. The header is embedded so that saving it cannot fail. Use
- * pci_saved_config_get_dword() to read a saved value.
+ * the pci_saved_config_*() accessors.
  */
 struct pci_saved_config {
 	u32		header[PCI_STD_HEADER_SIZEOF / sizeof(u32)];
+	u16		nr_dwords;
+	bool		initialized;
+	bool		finalized;
+	bool		incomplete;
+	unsigned long	*dword_map;
+	u32		*dword_val;
 };
 
 struct irq_affinity;
-- 
2.98.0.rc1.299.g237ac43ce3-goog


