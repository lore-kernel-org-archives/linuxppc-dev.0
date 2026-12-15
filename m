Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD728606A32E
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 21:54:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q0TKm6im
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jprRb3py1z3cQL;
	Wed, 16 Dec 2026 08:54:19 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::c45"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797371659;
	cv=none; b=CAraW1pL9pXHiKIt2D6D14nwNMP48f/Krf+rawDn6Ulo3CjmPYVXNHis9xC5RmMoTL8OTrzhPM3xu6g/nUmqPgQpD0xuhItPJjl4bodXQCsiLyuomWcWHxqNUQOzZsPF01zkgMDhSFahwamTqROu+ea5O+ttwWK/6lEpf2JKKlDEHN9rZq2rUGXEZeqaPDmiuMADilRfRs4Ebq23nRpD7JCiRQXVTcMMhSqCYK94l6dXF4fDEFO3uJd1qCb6mP7J7XFP7uXAdGoZwpYe9BUfo39KEg1DSqwEaUHc7GrGfZi9ZZEWkdHVTctesv4epmrWX/yIfwk9MLMUeH78JiCt1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797371659; c=relaxed/relaxed;
	bh=+WA7Da8OGjZ8k06wFbLiOit9X7IuFtng2O8MWoG82pg=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=K5DPXnCRHDgDsvGKu0DMUNVPqBG41dKkiX/aH5kvZMVvwBIQb1ZEirX4GsozMFEHDZrbn0VkMmbRbGwXw3hWnpQobqJuTGn3wg2FqngRfAIOg8rFxTAJxVQXbYQKOTyaXTYP0DtIoKmHBEtzIsO4WbGOGMIzM/L63X8P3Yridwu6tcRSY0xVvKsvPNmYKbjzDtewmCw3YwKZPvpiqLSwFpu876UgAuzkSHHkkId01ukvXExivkxDHqCqxtcC59RjD7ZtY+6VGr1Z/u53Zu9meDD1FYLKsxMdrb49XF+jNrprHVEG9+IBmUOM3fHRYtkNbrw2uvNpzjiTRJndHurf5Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q0TKm6im; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::c45; helo=mail-oo1-xc45.google.com; envelope-from=3b7chawgkdfw7g4nf46eaiiaf8.6igfchorjj6-78pfcmnm.itf45m.ila@flex--dmatlack.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q0TKm6im;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--dmatlack.bounces.google.com (client-ip=2607:f8b0:4864:20::c45; helo=mail-oo1-xc45.google.com; envelope-from=3b7chawgkdfw7g4nf46eaiiaf8.6igfchorjj6-78pfcmnm.itf45m.ila@flex--dmatlack.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-oo1-xc45.google.com (mail-oo1-xc45.google.com [IPv6:2607:f8b0:4864:20::c45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jprRZ22rdz3cPm
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 08:54:18 +1100 (AEDT)
Received: by mail-oo1-xc45.google.com with SMTP id 006d021491bc7-71f0c240aeeso249201eaf.2
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 13:54:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371656; x=1797976456; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+WA7Da8OGjZ8k06wFbLiOit9X7IuFtng2O8MWoG82pg=;
        b=Q0TKm6imvVO3uwpAGyrcItT1HG3+2mm/NMEBfSgoRgn2NwCGYm7ayeUD+lPsoKX8pc
         V/kh3MEAnzQ7P3JFsv/Z+9ChISCbVFZK0//EXgvzBe+agtsP+9SHV74Z75vYd8guNKeM
         yO0cmv+1qeE7ep6QyOADgCDElS7baOUxiloPSN6zm1X32FiLvSapTA8C3HbziDclsbst
         m4K51kUJyx+Xm/UvDjvMfePZiN1OtuxZHJI3+hjcyzl7ysD3IXZHZbj0mq368gd6iXe1
         Eju8Z4LgIiyZee1SWpB2KGPP3NkObH3Pfg8pZtp8pcKydaQ4s14ugptcS2QzsbmrRITn
         xX9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371656; x=1797976456;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+WA7Da8OGjZ8k06wFbLiOit9X7IuFtng2O8MWoG82pg=;
        b=hXI1xgNmlRVVIUQrjBxl4tb7S09CI9WgTJF82ysdlAlnIHYGBYAs3xAh0U5KcKM7Is
         wUx/a9ZG5X0WwO7GlFloc/mRnBYUnVOPoyMgWeX9z2/rfw/H/cDnLl5gx8OsWThPN1lD
         uYz4T5rtYgkdR1RRA+RocDFoIGlaICU+QXlujh/s3XV6sLK2pGOlR9s2HgE3tTa0DASI
         qf6xq5f8V77gJpgs3iN9hQijYkQtc3D0A/lh3AXeobotpEdO1lAkEs27IuLuZam6KljR
         EvCbLsQFGFA7GHwf27vbJHXkIdPi87omRiIr7ITlgF1GiVaekD+gJJ2DKtuAJQ3DhCbf
         BN+g==
X-Forwarded-Encrypted: i=1; AL+hErHkgInCaGGvIoLuGoWEZa7GJJnhkrlh3sVyJCfJSTbPCXZHdCq3jcPGMoWV7A3BtE/f8w2Au3DJqh7aOSU=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uG3UDNTFi3IOZQ3nMi1C6XG3qTzEsa89BYp2rw3dJ2eu7uHVSJa
	sFNe3rzSq0bS6mpl0j7cb9jxWEBJuay4U9gXD+1Ed80iAhG4UyhIL6HjVZWj9w0QonTWNNF8zaI
	rhcWfScbHqlZCQg==
X-Received: from ilb12-n2.prod.google.com ([2002:a05:6e02:530c:20b0:520:6d86:da98])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1990:b0:71b:78f0:73b6 with SMTP id 006d021491bc7-71ff43dc8d4mr85166eaf.48.1797371655990;
 Tue, 15 Dec 2026 13:54:15 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:52 +0000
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
Message-ID: <20261215215406.985352-7-dmatlack@google.com>
Subject: [PATCH v3 06/20] PCI: Lay out struct pci_saved_state by configuration
 space offset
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

Store a device's saved state as a bitmap of the configuration space DWORDs
that were saved plus their values, instead of a copy of the configuration
space header followed by a list of pci_cap_saved_data records.

The old layout is defined by the kernel that saved the state, which ties
the blob to that kernel, so VFIO cannot carry a device's saved state
across a Live Update. In the new layout, a value's position follows from
the offset of its register in the device's configuration space.

The saved config store already describes the header and every reserved
register the same way, so pci_store_saved_state() copies whatever
pci_saved_config_reserved() reports as saved, and pci_load_saved_state()
writes each value back with pci_saved_config_set_dword(). In
pci_load_saved_state(), keep refusing state that the device has nowhere
to put, the equivalent of the old check that the capability existed and
its record was the expected size, since state saved from a different
device or kernel may name an offset that this device did not reserve.

No capability uses the store yet, and the patches that follow move them
into it one at a time, so keep appending the records of the capabilities
that still have their own buffer after the saved DWORDs. The blob
therefore continues to describe all of a device's saved state at every
step; a later patch drops the records once there are none left.

The bitmap adds 128 bytes to the blob. For example, once every
capability has moved into the store, the blob for an endpoint with PCIe,
AER, LTR and L1SS state grows from 146 to 236 bytes.

struct pci_saved_state is opaque to everything outside drivers/pci, so no
caller needs to change.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pci.c | 76 ++++++++++++++++++++++++++++++++++++++++-------
 drivers/pci/pci.h |  3 ++
 2 files changed, 68 insertions(+), 11 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 2b685df92a89..83a0e412b173 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -2071,11 +2071,37 @@ void pci_restore_state(struct pci_dev *dev)
 }
 EXPORT_SYMBOL(pci_restore_state);
 
+/**
+ * struct pci_saved_state - a device's saved configuration space
+ * @dword_map: one bit per DWORD of configuration space, set if that DWORD
+ *	       was saved
+ * @dword_val: saved values, in ascending configuration space offset order
+ *
+ * Capabilities that have not moved to the saved config store yet keep their
+ * own buffer, and their records trail @dword_val until the last of those
+ * buffers goes away. Both areas vary in length and only one of them can be a
+ * flexible array member, so the records are reached with
+ * pci_saved_state_records() rather than declared here.
+ */
 struct pci_saved_state {
-	u32 config_space[16];
-	struct pci_cap_saved_data cap[];
+	unsigned long	dword_map[BITS_TO_LONGS(PCI_CFG_SPACE_EXP_DWORDS)];
+	u32		dword_val[];
+	/* struct pci_cap_saved_data cap[] follows dword_val */
 };
 
+/*
+ * The records that follow the saved DWORDs, one per capability that still has
+ * its own save buffer, terminated by an empty record.
+ */
+static struct pci_cap_saved_data *
+pci_saved_state_records(struct pci_saved_state *state)
+{
+	unsigned int nr_dwords = bitmap_weight(state->dword_map,
+					       PCI_CFG_SPACE_EXP_DWORDS);
+
+	return (struct pci_cap_saved_data *)&state->dword_val[nr_dwords];
+}
+
 /**
  * pci_store_saved_state - Allocate and return an opaque struct containing
  *			   the device saved state.
@@ -2085,16 +2111,27 @@ struct pci_saved_state {
  */
 struct pci_saved_state *pci_store_saved_state(struct pci_dev *dev)
 {
-	struct pci_saved_state *state;
+	DECLARE_BITMAP(map, PCI_CFG_SPACE_EXP_DWORDS);
 	struct pci_cap_saved_state *tmp;
 	struct pci_cap_saved_data *cap;
+	struct pci_saved_state *state;
+	unsigned int dword, i = 0;
 	size_t size;
 
 	if (!dev->state_saved)
 		return NULL;
 
-	size = sizeof(*state) + sizeof(struct pci_cap_saved_data);
+	bitmap_zero(map, PCI_CFG_SPACE_EXP_DWORDS);
+	for (dword = 0; dword < PCI_CFG_SPACE_EXP_DWORDS; dword++) {
+		if (pci_saved_config_reserved(dev, dword * sizeof(u32)))
+			__set_bit(dword, map);
+	}
 
+	size = struct_size(state, dword_val,
+			   bitmap_weight(map, PCI_CFG_SPACE_EXP_DWORDS));
+
+	/* Room for the buffers that are left, and for the terminator */
+	size += sizeof(struct pci_cap_saved_data);
 	hlist_for_each_entry(tmp, &dev->saved_cap_space, next)
 		size += sizeof(struct pci_cap_saved_data) + tmp->cap.size;
 
@@ -2102,16 +2139,22 @@ struct pci_saved_state *pci_store_saved_state(struct pci_dev *dev)
 	if (!state)
 		return NULL;
 
-	memcpy(state->config_space, dev->saved_config.header,
-	       sizeof(state->config_space));
+	bitmap_copy(state->dword_map, map, PCI_CFG_SPACE_EXP_DWORDS);
+
+	for_each_set_bit(dword, map, PCI_CFG_SPACE_EXP_DWORDS) {
+		unsigned int off = dword * sizeof(u32);
+
+		state->dword_val[i++] = pci_saved_config_get_dword(dev, off);
+	}
 
-	cap = state->cap;
+	cap = pci_saved_state_records(state);
 	hlist_for_each_entry(tmp, &dev->saved_cap_space, next) {
 		size_t len = sizeof(struct pci_cap_saved_data) + tmp->cap.size;
+
 		memcpy(cap, &tmp->cap, len);
 		cap = (struct pci_cap_saved_data *)((u8 *)cap + len);
 	}
-	/* Empty cap_save terminates list */
+	/* Empty record terminates the list */
 
 	return state;
 }
@@ -2126,16 +2169,27 @@ int pci_load_saved_state(struct pci_dev *dev,
 			 struct pci_saved_state *state)
 {
 	struct pci_cap_saved_data *cap;
+	unsigned int dword, i = 0;
 
 	dev->state_saved = false;
 
 	if (!state)
 		return 0;
 
-	memcpy(dev->saved_config.header, state->config_space,
-	       sizeof(state->config_space));
+	for_each_set_bit(dword, state->dword_map, PCI_CFG_SPACE_EXP_DWORDS) {
+		unsigned int off = dword * sizeof(u32);
+
+		/*
+		 * Refuse state that the device has nowhere to put, e.g.
+		 * because it was saved from a different device.
+		 */
+		if (!pci_saved_config_reserved(dev, off))
+			return -EINVAL;
+
+		pci_saved_config_set_dword(dev, off, state->dword_val[i++]);
+	}
 
-	cap = state->cap;
+	cap = pci_saved_state_records(state);
 	while (cap->size) {
 		struct pci_cap_saved_state *tmp;
 
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index b59464296827..000ac60b8dfe 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -270,6 +270,9 @@ struct pci_cap_saved_state *pci_find_saved_ext_cap(struct pci_dev *dev,
 /* DWORDs of the configuration space header, i.e. pci_saved_config.header[] */
 #define PCI_STD_HEADER_DWORDS	(PCI_STD_HEADER_SIZEOF / sizeof(u32))
 
+/* DWORDs of the largest configuration space a device can have */
+#define PCI_CFG_SPACE_EXP_DWORDS	(PCI_CFG_SPACE_EXP_SIZE / sizeof(u32))
+
 void pci_saved_config_init(struct pci_dev *dev);
 void pci_saved_config_finalize(struct pci_dev *dev);
 void pci_saved_config_release(struct pci_dev *dev);
-- 
2.98.0.rc1.299.g237ac43ce3-goog


