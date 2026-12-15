Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E058606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 21:56:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Nt7o2keP
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jprRv6wTJz3dWC;
	Wed, 16 Dec 2026 08:54:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797371675;
	cv=none; b=cRlo4ixnuorKDLZxsQkohXhW3xx/h7xt8glGmX3MgXSSNjOXQLG00Ls264tfuZ4Jy8lc/9A7hrqzcOL0/vfYtBawkJHFNwXasULFZTMmcKsVNzZkQ+h58S118h/5l/cDhkSPDR9DJD5HII4wngYQgt7lTMG/zrE5Jow9AjfBWeKPTeK+EOILCfwcZN591PSRB+CbdbL3S5L6FcqyjHFPGG9XmmS7t2Tal4DpziP+oCJLt0dLydy/wskFwo5NdevlVkip8yZGmkg2Uc3/VmGFE6Sm6vkcgAt3jPUw2ATbD+6/9kX5Adeyt8OIV3jT/95cc3WYIq+0D38DYnQ4LkCyNg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797371675; c=relaxed/relaxed;
	bh=rGK4rsXgk72X0rCP/20R/fxL4OSQf1qNClHPqHmBvc8=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=UzirUdd54qGWUCjCBAj+Lt9FWXV28zjV/oCROfmaMqibdCxLOc3d/PbiMTG8w5TNH13prOur4bZYSd3RhJWWWMrpF5fteGFwmS+rle+k3wt33UqFOlrZtCqc2Dw/3rlo2+pWfY1fUMS8qmN+2Yn/w00XDLekYsLhucdV1sJoUgzXav+tOk/AU+pC+N8wo8k8mBuWjtP3ALAEq2R08ZXsO6yyfr2CZFd6CY59jUx2avgKcgT7znYcUi7mKuIC0z9G0piTRO53uO7CDzypOzzAGtK/HNrkwgd4nbNQM/I3duJ8n6Nd0rMcC7Bf+fn0bzfv24JilCXtfYARMQLUyDjSEw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Nt7o2keP; dkim-atps=neutral; spf=pass (client-ip=209.85.210.72; helo=mail-ot1-f72.google.com; envelope-from=3f7chawgkdgwnwkdvkmuqyyqvo.mywvsxehzzm-nofvscdc.yjvklc.ybq@flex--dmatlack.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Nt7o2keP;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--dmatlack.bounces.google.com (client-ip=209.85.210.72; helo=mail-ot1-f72.google.com; envelope-from=3f7chawgkdgwnwkdvkmuqyyqvo.mywvsxehzzm-nofvscdc.yjvklc.ybq@flex--dmatlack.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jprRt305Cz3dVH
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 08:54:34 +1100 (AEDT)
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8656e65e28fso1013018a34.2
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 13:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371672; x=1797976472; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rGK4rsXgk72X0rCP/20R/fxL4OSQf1qNClHPqHmBvc8=;
        b=Nt7o2kePWDncb71NLIO2wjxzcr1eXVlFc5ID8wBmJzgYs35oqgNnRMBOhocwhXSsFe
         TFs9bm4IBJztQkvrXMPKl3OOmoUky2Dan63A98ZilgwJtdD4yt3/YnNozVGDbTtW3l57
         bkV7Cyvq7Zd2ztfDucLdwHI23rY8Q5rm8pMwReq2vMPZhQWBEsYE7qO3xhkEvdXZxIr/
         AIEnwXqkMBHyaZTY4qOwl1wIBkDvvZa5MZZF3VHgrMhD6mZvX+kboO4GKN6/IZPbz/kg
         p72DOd1+LRuOEIFWfKa2wDWHDvoLriebXLerepeDd8teflv0LbYCstmSzF5D+na+18o/
         aOSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371672; x=1797976472;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rGK4rsXgk72X0rCP/20R/fxL4OSQf1qNClHPqHmBvc8=;
        b=q1/sPYx2EgEYvmWkHfflE/TlUww6NM8bVmoRx+dhnSAlWu1qCOIouXvWACLGeeEJAn
         afJSAkMQus/2st2ovEuGOIzNzvh3faac6/VB36tY8aEG2iP+Cc0VwU7Tm9CLvYtoCf9R
         baltz4L3+MlTdnSNpp//q2odzvLjRwj/PpZb7aV5LoFKjGl9+zA/St5ygBDc00uweQHX
         f8ZGJQchEQ5myG0kPskpP8mF5lJUR880qT7ADtA8BFADUsSiRTV7rg3xbQIfvCCOizFY
         R5v6ax2F9lLUEs+dzxhJO+gG1iJxX01uRr2BURXcbC/2nSwmUgucZnKBMiKlOYVTCyml
         SBTA==
X-Forwarded-Encrypted: i=1; AL+hErEPQjWwuv+gVH5is6eDC2/S5x6y9urrbd3jJlCAWmfXUSBXN60ik81U1pKlQ0pch4JxATWNVyJ5TPRD6KI=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFgjiBKzUgSDpej1L5Kos5+yHC49lpn3IqTEhVzgXjaUWO6mkV6
	QhNhhbunAj/PqmVshgW6ewa7t9BxWzfGFLUDH7fnwJpuTuDr56gZ8mZDZvdRlrG8dT5Wx8LdeMD
	1qb/tiBlX5c2+uQ==
X-Received: from iocqp1-n1.prod.google.com ([2002:a05:6602:a941:10b0:9c7:70d7:1521])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a4a:ee0a:0:b0:6f9:91c9:4e5e with SMTP id 006d021491bc7-71ff41f29b7mr74170eaf.47.1797371671598;
 Tue, 15 Dec 2026 13:54:31 -0800 (PST)
Date: Tue, 15 Dec 2026 21:54:06 +0000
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
Message-ID: <20261215215406.985352-21-dmatlack@google.com>
Subject: [PATCH v3 20/20] PCI: liveupdate: Add helpers to preserve struct pci_saved_state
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
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add pci_liveupdate_{preserve,unpreserve,retrieve,discard}_saved_state()
to carry a struct pci_saved_state across a Live Update in memory
preserved with Kexec HandOver (KHO).

pci_liveupdate_preserve_saved_state() copies the state into preserved
memory and returns its physical address, and
pci_liveupdate_unpreserve_saved_state() frees that memory if the device
ends up not being preserved. In the next kernel,
pci_liveupdate_retrieve_saved_state() rebuilds the state and frees the
memory; if it fails, it leaves the memory in place so that the caller
can try again. pci_liveupdate_discard_saved_state() frees the memory
without rebuilding the state.

Drivers that keep a device running across Live Update need to hand the
state they captured with pci_store_saved_state() to the next kernel,
since by the time the next kernel boots the device is no longer in that
state. VFIO, for example, captures it at first open and uses it to
restore the device when the last user closes it. Callers record only
the physical address in their own preserved state, so the layout of the
saved state stays private to the PCI core.

Define the layout as struct pci_saved_state_ser in
include/linux/kho/abi/pci.h: a bitmap with one bit per DWORD of
configuration space, followed by the saved DWORDs in ascending offset
order, mirroring struct pci_saved_state, so the format does not depend
on which registers a kernel saves. Move the definition of struct
pci_saved_state to drivers/pci/pci.h so that liveupdate.c can use it.

Drop saved values of capability registers that the next kernel does not
reserve, since pci_load_saved_state() would reject the whole state
because of them. This lets the PCI core stop saving a register without
breaking Live Update from older kernels. A register that the next kernel
reserves but the previous kernel did not save keeps its current saved
value in the next kernel.

Co-developed-by: Vipin Sharma <vipinsh@google.com>
Signed-off-by: Vipin Sharma <vipinsh@google.com>
Signed-off-by: David Matlack <dmatlack@google.com>
---
 Documentation/PCI/liveupdate.rst |   3 +
 drivers/pci/liveupdate.c         | 130 +++++++++++++++++++++++++++++++
 drivers/pci/pci.c                |  11 ---
 drivers/pci/pci.h                |  11 +++
 include/linux/kho/abi/pci.h      |  32 ++++++++
 include/linux/pci_liveupdate.h   |  28 +++++++
 6 files changed, 204 insertions(+), 11 deletions(-)

diff --git a/Documentation/PCI/liveupdate.rst b/Documentation/PCI/liveupdate.rst
index 96b1d7f5df3a..b6cd9621b3b3 100644
--- a/Documentation/PCI/liveupdate.rst
+++ b/Documentation/PCI/liveupdate.rst
@@ -25,6 +25,9 @@ Live Update ABI
 .. kernel-doc:: include/linux/kho/abi/pci.h
    :doc: PCI File-Lifecycle Bound (FLB) Live Update ABI
 
+.. kernel-doc:: include/linux/kho/abi/pci.h
+   :doc: PCI Saved State Live Update ABI
+
 .. kernel-doc:: include/linux/kho/abi/pci.h
    :internal:
 
diff --git a/drivers/pci/liveupdate.c b/drivers/pci/liveupdate.c
index 38b717d9da47..1387f780d479 100644
--- a/drivers/pci/liveupdate.c
+++ b/drivers/pci/liveupdate.c
@@ -1012,3 +1012,133 @@ void pci_liveupdate_unregister_flb(struct liveupdate_file_handler *fh)
 	liveupdate_unregister_flb(fh, &pci_liveupdate_flb);
 }
 EXPORT_SYMBOL_GPL(pci_liveupdate_unregister_flb);
+
+static_assert(PCI_SAVED_STATE_SER_DWORDS == PCI_CFG_SPACE_EXP_DWORDS);
+
+/**
+ * pci_liveupdate_preserve_saved_state() - Preserve a struct pci_saved_state
+ * @state: Saved state returned by pci_store_saved_state().
+ * @phys: Returns the physical address of the preserved state.
+ *
+ * Copy @state into memory preserved for the next kernel, laid out as struct
+ * pci_saved_state_ser. The caller records @phys in its own preserved state and
+ * passes it to pci_liveupdate_retrieve_saved_state() in the next kernel. If
+ * the device ends up not being preserved, the caller must unpreserve the state
+ * with pci_liveupdate_unpreserve_saved_state().
+ *
+ * Return: 0 on success, <0 on failure.
+ */
+int pci_liveupdate_preserve_saved_state(const struct pci_saved_state *state,
+					u64 *phys)
+{
+	struct pci_saved_state_ser *ser;
+	unsigned int nr_dwords;
+
+	if (!state)
+		return -EINVAL;
+
+	nr_dwords = bitmap_weight(state->dword_map, PCI_CFG_SPACE_EXP_DWORDS);
+
+	ser = kho_alloc_preserve(struct_size(ser, dword_val, nr_dwords));
+	if (IS_ERR(ser))
+		return PTR_ERR(ser);
+
+	bitmap_to_arr64(ser->dword_map, state->dword_map,
+			PCI_CFG_SPACE_EXP_DWORDS);
+	memcpy(ser->dword_val, state->dword_val, nr_dwords * sizeof(u32));
+
+	*phys = virt_to_phys(ser);
+	return 0;
+}
+EXPORT_SYMBOL_GPL(pci_liveupdate_preserve_saved_state);
+
+/**
+ * pci_liveupdate_unpreserve_saved_state() - Unpreserve a struct pci_saved_state
+ * @phys: Physical address returned by pci_liveupdate_preserve_saved_state().
+ *
+ * Unpreserve and free the state, e.g. because the device will not be
+ * preserved after all.
+ */
+void pci_liveupdate_unpreserve_saved_state(u64 phys)
+{
+	kho_unpreserve_free(phys_to_virt(phys));
+}
+EXPORT_SYMBOL_GPL(pci_liveupdate_unpreserve_saved_state);
+
+static bool pci_saved_state_dword_reserved(struct pci_dev *dev,
+					   unsigned int dword)
+{
+	return pci_saved_config_reserved(dev, dword * sizeof(u32));
+}
+
+/**
+ * pci_liveupdate_retrieve_saved_state() - Retrieve a struct pci_saved_state
+ * @dev: The PCI device the state was saved from.
+ * @phys: Physical address that the previous kernel's
+ *        pci_liveupdate_preserve_saved_state() returned.
+ *
+ * Rebuild the struct pci_saved_state that the previous kernel preserved, for
+ * use with pci_load_saved_state(), and free the preserved memory. If this
+ * fails, the preserved memory is left in place so that the caller can try
+ * again. A caller that gives up instead must free it with
+ * pci_liveupdate_discard_saved_state().
+ *
+ * The saved configuration space header is always kept. Saved values of
+ * capability registers that this kernel does not reserve for @dev are
+ * dropped.
+ *
+ * Return: The saved state, to be freed with kfree(), or an ERR_PTR() on
+ * failure.
+ */
+struct pci_saved_state *pci_liveupdate_retrieve_saved_state(struct pci_dev *dev,
+							    u64 phys)
+{
+	struct pci_saved_state_ser *ser = phys_to_virt(phys);
+	DECLARE_BITMAP(map, PCI_CFG_SPACE_EXP_DWORDS);
+	unsigned int dword, nr_dwords = 0, i = 0, j = 0;
+	struct pci_saved_state *state;
+
+	bitmap_from_arr64(map, ser->dword_map, PCI_CFG_SPACE_EXP_DWORDS);
+
+	for_each_set_bit(dword, map, PCI_CFG_SPACE_EXP_DWORDS) {
+		if (pci_saved_state_dword_reserved(dev, dword))
+			nr_dwords++;
+	}
+
+	state = kzalloc(struct_size(state, dword_val, nr_dwords), GFP_KERNEL);
+	if (!state)
+		return ERR_PTR(-ENOMEM);
+
+	for_each_set_bit(dword, map, PCI_CFG_SPACE_EXP_DWORDS) {
+		u32 val = ser->dword_val[i++];
+
+		if (!pci_saved_state_dword_reserved(dev, dword))
+			continue;
+
+		__set_bit(dword, state->dword_map);
+		state->dword_val[j++] = val;
+	}
+
+	if (i != j)
+		pci_info(dev, "Dropped %u saved DWORDs this kernel does not reserve\n",
+			 i - j);
+
+	kho_restore_free(ser);
+	return state;
+}
+EXPORT_SYMBOL_GPL(pci_liveupdate_retrieve_saved_state);
+
+/**
+ * pci_liveupdate_discard_saved_state() - Discard a struct pci_saved_state
+ * @phys: Physical address that the previous kernel's
+ *        pci_liveupdate_preserve_saved_state() returned.
+ *
+ * Free the preserved memory in the next kernel without rebuilding the state.
+ * For use when the state will not be retrieved, or retrieving it failed and
+ * the caller gives up, e.g. from a liveupdate_file_ops .finish() callback.
+ */
+void pci_liveupdate_discard_saved_state(u64 phys)
+{
+	kho_restore_free(phys_to_virt(phys));
+}
+EXPORT_SYMBOL_GPL(pci_liveupdate_discard_saved_state);
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index d42c232e4ab1..f48fe2ff4a19 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -2047,17 +2047,6 @@ void pci_restore_state(struct pci_dev *dev)
 }
 EXPORT_SYMBOL(pci_restore_state);
 
-/**
- * struct pci_saved_state - a device's saved configuration space
- * @dword_map: one bit per DWORD of configuration space, set if that DWORD
- *	       was saved
- * @dword_val: saved values, in ascending configuration space offset order
- */
-struct pci_saved_state {
-	unsigned long	dword_map[BITS_TO_LONGS(PCI_CFG_SPACE_EXP_DWORDS)];
-	u32		dword_val[];
-};
-
 /**
  * pci_store_saved_state - Allocate and return an opaque struct containing
  *			   the device saved state.
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 9d530f2c4645..f096507b9e8b 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -255,6 +255,17 @@ void pci_reserve_cap_state(struct pci_dev *dev);
 /* DWORDs of the largest configuration space a device can have */
 #define PCI_CFG_SPACE_EXP_DWORDS	(PCI_CFG_SPACE_EXP_SIZE / sizeof(u32))
 
+/**
+ * struct pci_saved_state - a device's saved configuration space
+ * @dword_map: one bit per DWORD of configuration space, set if that DWORD
+ *	       was saved
+ * @dword_val: saved values, in ascending configuration space offset order
+ */
+struct pci_saved_state {
+	unsigned long	dword_map[BITS_TO_LONGS(PCI_CFG_SPACE_EXP_DWORDS)];
+	u32		dword_val[];
+};
+
 void pci_saved_config_init(struct pci_dev *dev);
 void pci_saved_config_finalize(struct pci_dev *dev);
 void pci_saved_config_release(struct pci_dev *dev);
diff --git a/include/linux/kho/abi/pci.h b/include/linux/kho/abi/pci.h
index c2e3a5949f73..78053a6a6ac7 100644
--- a/include/linux/kho/abi/pci.h
+++ b/include/linux/kho/abi/pci.h
@@ -93,4 +93,36 @@ struct pci_ser {
 	u64 devices;
 } __packed;
 
+/**
+ * DOC: PCI Saved State Live Update ABI
+ *
+ * A driver that keeps a PCI device running across a Live Update can hand the
+ * state it captured with pci_store_saved_state() to the next kernel. The PCI
+ * core copies the state into memory preserved with KHO, laid out as struct
+ * pci_saved_state_ser, and returns the physical address of that memory, which
+ * the driver records in its own preserved state.
+ *
+ * Every saved value is identified only by the configuration space offset of
+ * the register it was read from. The layout therefore does not depend on which
+ * registers the kernel that saved them chose to save, and the next kernel can
+ * drop values for registers it does not reserve.
+ */
+
+/* Number of DWORDs in a PCI Express configuration space (4 KiB). */
+#define PCI_SAVED_STATE_SER_DWORDS 1024
+
+/**
+ * struct pci_saved_state_ser - Serialized struct pci_saved_state
+ *
+ * @dword_map: One bit per DWORD of configuration space. Bit N, i.e. bit
+ *             (N % 64) of @dword_map[N / 64], is set if the DWORD at
+ *             configuration space offset N * 4 was saved.
+ * @dword_val: The saved DWORDs, one per bit set in @dword_map, in ascending
+ *             configuration space offset order.
+ */
+struct pci_saved_state_ser {
+	u64 dword_map[PCI_SAVED_STATE_SER_DWORDS / 64];
+	u32 dword_val[];
+} __packed;
+
 #endif /* _LINUX_KHO_ABI_PCI_H */
diff --git a/include/linux/pci_liveupdate.h b/include/linux/pci_liveupdate.h
index bb79348769b7..76ff94a3050e 100644
--- a/include/linux/pci_liveupdate.h
+++ b/include/linux/pci_liveupdate.h
@@ -32,6 +32,7 @@ struct pci_liveupdate {
 };
 
 struct pci_dev;
+struct pci_saved_state;
 
 #ifdef CONFIG_PCI_LIVEUPDATE
 int pci_liveupdate_register_flb(struct liveupdate_file_handler *fh);
@@ -40,6 +41,12 @@ int pci_liveupdate_preserve(struct pci_dev *dev);
 void pci_liveupdate_unpreserve(struct pci_dev *dev);
 void pci_liveupdate_finish(struct pci_dev *dev);
 bool pci_liveupdate_is_incoming(struct pci_dev *dev);
+int pci_liveupdate_preserve_saved_state(const struct pci_saved_state *state,
+					u64 *phys);
+void pci_liveupdate_unpreserve_saved_state(u64 phys);
+struct pci_saved_state *pci_liveupdate_retrieve_saved_state(struct pci_dev *dev,
+							    u64 phys);
+void pci_liveupdate_discard_saved_state(u64 phys);
 #else
 static inline int pci_liveupdate_register_flb(struct liveupdate_file_handler *fh)
 {
@@ -67,6 +74,27 @@ static inline bool pci_liveupdate_is_incoming(struct pci_dev *dev)
 {
 	return false;
 }
+
+static inline int
+pci_liveupdate_preserve_saved_state(const struct pci_saved_state *state,
+				    u64 *phys)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline void pci_liveupdate_unpreserve_saved_state(u64 phys)
+{
+}
+
+static inline struct pci_saved_state *
+pci_liveupdate_retrieve_saved_state(struct pci_dev *dev, u64 phys)
+{
+	return ERR_PTR(-EOPNOTSUPP);
+}
+
+static inline void pci_liveupdate_discard_saved_state(u64 phys)
+{
+}
 #endif
 
 #endif /* LINUX_PCI_LIVEUPDATE_H */
-- 
2.98.0.rc1.299.g237ac43ce3-goog


