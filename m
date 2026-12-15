Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97755606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 21:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gu8LAVZQ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jprRk2Dbcz3d9Y;
	Wed, 16 Dec 2026 08:54:26 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797371666;
	cv=none; b=j9v4mqAam4TMAstizz9ZnEktGyPNDlSnce6xaXcuxCWQkbFsUMt33RiGfUc+3HrPqJCc8+p6QlVLKM93IvN1gTgcAu0KLVCSybAZ4bHjfCUfezxUC1BP8hnmg7dXE3y8rQN6p+/fxC5LYhNZSHujXkKAotgOWlrMG5uIqWXKcvTJjQrxrRZYC3ZEGtvG61iv9cfIcWwRUcSgwC2Z9UB/GxkbnZpClDcKPfKWO/I11P1bgNNxbhTFGlOhonqupZChx0SlFqHVusmwI9wHc/40e9Dollzy3EPwW+aleFyB+a+NlcNzTK7b3m4YG/5FMTnTbEb5S1tRCDU2M9CNw04vQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797371666; c=relaxed/relaxed;
	bh=jHm5yScMt8qnlQ1N7dF9R1exHYDbO3WeX5sEEgjs62o=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=WpEPUIdZVCfxPqp3Ad+bBkr+GI+RfZo/LnqamSXyWkH0lS5YnCzLzyAj7Urf/8i2T7JcqZLHbgNrTaYX4L8oMnpLe5I5m5KLy/Les7+8gAMohcBGDVhr0GrjjE0Nd4j3jMayR7Fo/Q//6pg294RK6dwHwKitnQAVhnWTCPBodzsdxccMRsyxOsZs6MBs81/wc6giApsTLA19Efg1dM/TeMqEYm6YDxC066/d2YtdDOsP6HoJZOsALBGVy4SK3wOx8+UopRd9b8dm5pKP6GW7ho2tyty+TcxJ+nSWeh91qrrlyXVuHL1QjvtaA2N2BVhXePia+w5ShBbOlVOa0rQaMQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gu8LAVZQ; dkim-atps=neutral; spf=pass (client-ip=209.85.161.72; helo=mail-oo1-f72.google.com; envelope-from=3dbchawgkdgidmatlackgoogle.comlinuxppc-devlists.ozlabs.org@flex--dmatlack.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gu8LAVZQ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--dmatlack.bounces.google.com (client-ip=209.85.161.72; helo=mail-oo1-f72.google.com; envelope-from=3dbchawgkdgidmatlackgoogle.comlinuxppc-devlists.ozlabs.org@flex--dmatlack.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jprRj37YXz3cjQ
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 08:54:25 +1100 (AEDT)
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-6f4d828b9eeso1002778eaf.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 13:54:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371662; x=1797976462; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jHm5yScMt8qnlQ1N7dF9R1exHYDbO3WeX5sEEgjs62o=;
        b=gu8LAVZQNwT/7u95HZPimyI5ZACovajGQ1e4VofihjkmXdcujkrN3JO68Y9aYznsPR
         gWUWW7uj5mHeNYstq0CTiLMiIj1Bcz58fV5WnvN3wTThQkQAdSJtVQNicR9dscW+TtiE
         GcOV1Ba52LqdATiM88PF+GLMAj0HxH5yYpoXfK3rwvW6vuFKTE9P9KbuOmRcW43nKd6v
         LZxDHFEhclmB5OUZet6ZQt5pT273adzyqhRsKkwBIWE4WbHWR5Yl51e9LHI8JJLd/qRT
         RdEB6GgxuQW8xoPWvdCLlagD8eIPrcnxpy+nPYv98iPGaU5Ozom4xj0RSavjlXWu5I+W
         SVDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371662; x=1797976462;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jHm5yScMt8qnlQ1N7dF9R1exHYDbO3WeX5sEEgjs62o=;
        b=DNDVHGfdJJKmwwRtBnGCyGobAZkMKT1bmd+iV/CGGZHaZB2AI5fwaigFF7W3gapm3N
         tzXR2nXGGdGGn9lkkQH0qp5FOa2+9FH3h/vBEB4jnoJoL7EqVo0HqrjVr+SNbOKOPSiC
         955dJnWaWT45zTg0TjXmF+2s1px2/lUrTBL/rz0a7ziLsU38w/QEAaHQz2cCiXHFbPPX
         A/RfGyv+/qQY4bT9acnSD+jVOACGRnCVc8suxPg0msnUgp4vuvLebSTRy6i5OMaCgwEN
         X4/yCd3toXqblG8I7Wz2PklvtURGLJJQxnulDuQ9xDJ3o9sQtCnndVGLV1/bmneuaZNZ
         qtfQ==
X-Forwarded-Encrypted: i=1; AL+hErET56I4RlC0NI6kpGkPRVSZwp4AxIm6nqkEB92FfjcYqq9dZQn+FQD/1qElNZji8bMR1UY7QqaPXktQMn8=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGx/4dgIx+n/nA7x4siyGM0Us3DFh4V4ptM7Pe0fLbAX1xtfzxf
	gdm3cNYfZXgZ/eZV0T2DUyD0z/2s1kC8hdFBZh/z6utOBPBiPUOpNq1QW3VJLszcnE9ZwWy+loh
	w90LPqe+oYfbGcg==
X-Received: from iow1.prod.google.com ([2002:a05:6602:6881:b0:9c4:b80b:7605])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:3386:20b0:71d:a6cf:9da8 with SMTP id 006d021491bc7-71f6797d23amr398001eaf.36.1797371661710;
 Tue, 15 Dec 2026 13:54:21 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:57 +0000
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
Message-ID: <20261215215406.985352-12-dmatlack@google.com>
Subject: [PATCH v3 11/20] PCI/AER: Save AER state in the saved config store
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

Save and restore the AER mask, severity, capability and root command
registers through the per-device saved config store instead of a private
pci_cap_saved_state buffer.

Describe the registers in aer_saved_regs[] and drive the reservation, save,
and restore loops from it. Previously the three had to be kept in the same
order by hand, and pci_aer_init() encoded the register count as a bare 4 or
5.

Reserve the registers in pci_reserve_aer_state(), called from
pci_aer_init(). pci_aer_init() ignored allocation failure of the old
buffer; a failure to allocate the store is now reported once during
device setup.

No other functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pcie/aer.c | 71 +++++++++++++++++++++---------------------
 1 file changed, 36 insertions(+), 35 deletions(-)

diff --git a/drivers/pci/pcie/aer.c b/drivers/pci/pcie/aer.c
index 8708ca3257bb..3d088a3ca215 100644
--- a/drivers/pci/pcie/aer.c
+++ b/drivers/pci/pcie/aer.c
@@ -352,54 +352,62 @@ int pci_aer_clear_status(struct pci_dev *dev)
 	return pci_aer_raw_clear_status(dev);
 }
 
+/*
+ * AER registers saved and restored by the PCI core. PCI_ERR_ROOT_COMMAND is
+ * only implemented by Root Ports and Root Complex Event Collectors (PCIe
+ * r6.0, sec 7.8.4.9) and so must come last.
+ */
+static const u16 aer_saved_regs[] = {
+	PCI_ERR_UNCOR_MASK,
+	PCI_ERR_UNCOR_SEVER,
+	PCI_ERR_COR_MASK,
+	PCI_ERR_CAP,
+	PCI_ERR_ROOT_COMMAND,
+};
+
+static unsigned int aer_nr_saved_regs(struct pci_dev *dev)
+{
+	if (pcie_cap_has_rtctl(dev))
+		return ARRAY_SIZE(aer_saved_regs);
+
+	return ARRAY_SIZE(aer_saved_regs) - 1;
+}
+
 void pci_save_aer_state(struct pci_dev *dev)
 {
 	int aer = dev->aer_cap;
-	struct pci_cap_saved_state *save_state;
-	u32 *cap;
+	unsigned int i;
 
 	if (!aer)
 		return;
 
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_ERR);
-	if (!save_state)
-		return;
-
-	cap = &save_state->cap.data[0];
-	pci_read_config_dword(dev, aer + PCI_ERR_UNCOR_MASK, cap++);
-	pci_read_config_dword(dev, aer + PCI_ERR_UNCOR_SEVER, cap++);
-	pci_read_config_dword(dev, aer + PCI_ERR_COR_MASK, cap++);
-	pci_read_config_dword(dev, aer + PCI_ERR_CAP, cap++);
-	if (pcie_cap_has_rtctl(dev))
-		pci_read_config_dword(dev, aer + PCI_ERR_ROOT_COMMAND, cap++);
+	for (i = 0; i < aer_nr_saved_regs(dev); i++)
+		pci_saved_config_save_dword(dev, aer + aer_saved_regs[i]);
 }
 
 void pci_restore_aer_state(struct pci_dev *dev)
 {
 	int aer = dev->aer_cap;
-	struct pci_cap_saved_state *save_state;
-	u32 *cap;
+	unsigned int i;
 
 	if (!aer)
 		return;
 
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_ERR);
-	if (!save_state)
-		return;
+	for (i = 0; i < aer_nr_saved_regs(dev); i++)
+		pci_saved_config_restore_dword(dev, aer + aer_saved_regs[i]);
+}
 
-	cap = &save_state->cap.data[0];
-	pci_write_config_dword(dev, aer + PCI_ERR_UNCOR_MASK, *cap++);
-	pci_write_config_dword(dev, aer + PCI_ERR_UNCOR_SEVER, *cap++);
-	pci_write_config_dword(dev, aer + PCI_ERR_COR_MASK, *cap++);
-	pci_write_config_dword(dev, aer + PCI_ERR_CAP, *cap++);
-	if (pcie_cap_has_rtctl(dev))
-		pci_write_config_dword(dev, aer + PCI_ERR_ROOT_COMMAND, *cap++);
+static void pci_reserve_aer_state(struct pci_dev *dev)
+{
+	unsigned int i;
+
+	for (i = 0; i < aer_nr_saved_regs(dev); i++)
+		pci_saved_config_reserve(dev, dev->aer_cap + aer_saved_regs[i],
+					 sizeof(u32));
 }
 
 void pci_aer_init(struct pci_dev *dev)
 {
-	int n;
-
 	dev->aer_cap = pci_find_ext_capability(dev, PCI_EXT_CAP_ID_ERR);
 	if (!dev->aer_cap)
 		return;
@@ -415,14 +423,7 @@ void pci_aer_init(struct pci_dev *dev)
 	ratelimit_state_init(&dev->aer_info->nonfatal_ratelimit,
 			     DEFAULT_RATELIMIT_INTERVAL, DEFAULT_RATELIMIT_BURST);
 
-	/*
-	 * We save/restore PCI_ERR_UNCOR_MASK, PCI_ERR_UNCOR_SEVER,
-	 * PCI_ERR_COR_MASK, and PCI_ERR_CAP.  Root and Root Complex Event
-	 * Collectors also implement PCI_ERR_ROOT_COMMAND (PCIe r6.0, sec
-	 * 7.8.4.9).
-	 */
-	n = pcie_cap_has_rtctl(dev) ? 5 : 4;
-	pci_add_ext_cap_save_buffer(dev, PCI_EXT_CAP_ID_ERR, sizeof(u32) * n);
+	pci_reserve_aer_state(dev);
 
 	/*
 	 * Advisory Non-Fatal Errors are masked by default (PCIe r7.0, sec
-- 
2.98.0.rc1.299.g237ac43ce3-goog


