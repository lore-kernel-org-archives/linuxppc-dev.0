Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D70CD606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 21:55:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W8fKX18D
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jprRf1mLkz3cfY;
	Wed, 16 Dec 2026 08:54:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::347"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797371662;
	cv=none; b=QurcKpdQAh5kpb7K5xWoFjJpEAJmpYdZJiqxiCgSFclBv+jqZUPDP3KXJX8O9hJqO1d2cF2SYV/hswafQU5aoDhbgMznkjyTkd5RAqZ2FOE0VMcuYq1TOwMy1kV9Oxf2AKWN1iOZpDpuFD+/hQVkwS6/rhSyHr3fXFJocL8RPJH5veXZYfhhv8Yx46JMyqpVUB93jwruil9jwt4hccQugzEtY/KwIMx4ssUu7zQOPswDV+Ov9HZOyUx1DmIvJJTZsXttuLq/NcL0oBrjD2yBvkVPUtmwNz6Kp2cJ+58FOqNLw1JZtzVq/bQYo2RdpYb0sf7liayZ+bA7PJ38qEXy1g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797371662; c=relaxed/relaxed;
	bh=JSZJwTre9zhvr+H3v3DfAH1jc3Bte1uHm+4l5qZyB5s=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=aQouMK27st1RlKIXZlC2RQnOo++XSZqHc85uo6rW/n32I+Wp8VZHURz1bECsqlNiBUP9HOQu7gB++sj7o6Gmd8T9YXb6L//+HU/rWQbjEo3FY8gJ1sn1sm6B+6Ckd7mSpLWmgViME9euFtxjPzoTxGMJA2/FofSd1pqx4dIofuSjW7P0T844jljomRE1MLI/d6qfNSQahgtuliiSD/nV4RN9llToEMzvX4aRK2Nuh2drxz6PwiTXEeMt4opcabTT7AJBGz+v1+MXJzz2w0LSdgopY+axweV7RNLwZ0FUcqpsiEe6t4u7bYjhv6n1q7Re3z58eLB0iCxTZt/T2PwWvg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W8fKX18D; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::347; helo=mail-ot1-x347.google.com; envelope-from=3crchawgkdf8aj7qi79hdlldib.9ljifkrumm9-absifpqp.lwi78p.lod@flex--dmatlack.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W8fKX18D;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--dmatlack.bounces.google.com (client-ip=2607:f8b0:4864:20::347; helo=mail-ot1-x347.google.com; envelope-from=3crchawgkdf8aj7qi79hdlldib.9ljifkrumm9-absifpqp.lwi78p.lod@flex--dmatlack.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-ot1-x347.google.com (mail-ot1-x347.google.com [IPv6:2607:f8b0:4864:20::347])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jprRd0fRmz3cPm
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 08:54:20 +1100 (AEDT)
Received: by mail-ot1-x347.google.com with SMTP id 46e09a7af769-8656e65e28fso1012810a34.2
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 13:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371658; x=1797976458; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JSZJwTre9zhvr+H3v3DfAH1jc3Bte1uHm+4l5qZyB5s=;
        b=W8fKX18DNZ67WhHozPs/eGJrmLM7tiTL4ymQCjIi6jTrkUizUBlZe4PcRN8OnEy549
         t1MZl9Ck5ypc2ZaBwdf0gKNlz4XbQKodvnd5tcjw/yZFbNGWr2CKjvHhwFPYRlmwOC/I
         CL3qmQl+7J9TqCgwrU2Z/p2witdN9nYQrEbQbOtdpJRcrpRVtVoZOYS6saf3hpaxrCCl
         OziNcZrZWdAR2U5+OlgQmsy+rUcZi/nbBaAen7/gFBVgQ417xd73EXNH2ytIzS+z7m49
         lhxwzYreIeIoQi4AMQdouuV5IG1lyvEDbVGXX67ALPR4gWOzFZ0wyqFaBbfeOVnfTzpo
         L6ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371658; x=1797976458;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JSZJwTre9zhvr+H3v3DfAH1jc3Bte1uHm+4l5qZyB5s=;
        b=AEz05DANh/+a/73QNuq2tjMBh4asUEFJHav0111sjpEOaiyB7Vjih6J500/tBX3cSA
         htImvlVK4vc5mbwuk4qGhgqbXu3FbP1h5zSm1y6VWIt/c6dFiszwf5zX9EC6GZowYJxS
         3uzpw4+6jlNo4l9LK4vlrLsbLpAYs6NChiPug9QKsGRmAWtWa3HLUGU1U2wW3L4VeZz5
         +mVxw1R7yadWmeobEFo1s6SY4UtmvXJ6OClDCQGZkhF6GFJZs0lZxmeDFmbw8BPzW80m
         UKml9KX1bh2xaXiZc23cCtZfn8I4ddFAUdDExOVmoYvn3TmRKjrH9VOKDw4IRdO2Rtvd
         Obtg==
X-Forwarded-Encrypted: i=1; AL+hErFtezul9/5ikeiZUzZj0LVTBcDefBvA+F2wrfIb85JU3HHWIqWWFrOZ3EqgFWtgE0yYQrEd/0VFyQ/XQfU=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHAfIGyKKXCHTMp3Z/aqx/zAvInN2xAgURDWXnXDRtb7ypjNLoS
	qr5luAt4ghY1h+8ecC+O2i3UeOLWyCUvm5stBINGoljBU3BoMysuLIxpIDzNzXSG4SFBjBeFrOA
	Isxv8ZhLTVbzz4A==
X-Received: from ioty15.prod.google.com ([2002:a05:6602:172f:b0:9c7:7dbd:f35a])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:616:b0:71f:b7e2:526c with SMTP id 006d021491bc7-71ff347801dmr84612eaf.35.1797371658184;
 Tue, 15 Dec 2026 13:54:18 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:54 +0000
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
Message-ID: <20261215215406.985352-9-dmatlack@google.com>
Subject: [PATCH v3 08/20] PCI: Save PCI-X state in the saved config store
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

Save and restore the PCI-X Command register through the per-device saved
config store instead of a private pci_cap_saved_state buffer.

Reserve the register by its configuration space offset during device
setup, in pci_reserve_pcix_state(), so that the save and restore paths
no longer have to locate a buffer.

Make pci_save_pcix_state() void, so pci_save_state() no longer fails with
-ENOMEM when the PCI-X save buffer is missing. A failure to allocate the
store is reported once during device setup instead.

No other functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pci.c | 44 +++++++++++++++++---------------------------
 1 file changed, 17 insertions(+), 27 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 1b4028de81c1..c8884ce2d2f6 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -1945,40 +1945,37 @@ static void pcie_update_saved_devctl(struct pci_dev *dev, u16 clear, u16 set)
 	pci_saved_config_set_word(dev, pos, (devctl & ~clear) | set);
 }
 
-static int pci_save_pcix_state(struct pci_dev *dev)
+static void pci_save_pcix_state(struct pci_dev *dev)
 {
 	int pos;
-	struct pci_cap_saved_state *save_state;
 
 	pos = pci_find_capability(dev, PCI_CAP_ID_PCIX);
 	if (!pos)
-		return 0;
+		return;
 
-	save_state = pci_find_saved_cap(dev, PCI_CAP_ID_PCIX);
-	if (!save_state) {
-		pci_err(dev, "buffer not found in %s\n", __func__);
-		return -ENOMEM;
-	}
+	pci_saved_config_save_word(dev, pos + PCI_X_CMD);
+}
 
-	pci_read_config_word(dev, pos + PCI_X_CMD,
-			     (u16 *)save_state->cap.data);
+static void pci_reserve_pcix_state(struct pci_dev *dev)
+{
+	int pos;
 
-	return 0;
+	pos = pci_find_capability(dev, PCI_CAP_ID_PCIX);
+	if (!pos)
+		return;
+
+	pci_saved_config_reserve(dev, pos + PCI_X_CMD, sizeof(u16));
 }
 
 static void pci_restore_pcix_state(struct pci_dev *dev)
 {
-	int i = 0, pos;
-	struct pci_cap_saved_state *save_state;
-	u16 *cap;
+	int pos;
 
-	save_state = pci_find_saved_cap(dev, PCI_CAP_ID_PCIX);
 	pos = pci_find_capability(dev, PCI_CAP_ID_PCIX);
-	if (!save_state || !pos)
+	if (!pos)
 		return;
-	cap = (u16 *)&save_state->cap.data[0];
 
-	pci_write_config_word(dev, pos + PCI_X_CMD, cap[i++]);
+	pci_saved_config_restore_word(dev, pos + PCI_X_CMD);
 }
 
 /**
@@ -1998,11 +1995,7 @@ int pci_save_state(struct pci_dev *dev)
 	dev->state_saved = true;
 
 	pci_save_pcie_state(dev);
-
-	i = pci_save_pcix_state(dev);
-	if (i != 0)
-		return i;
-
+	pci_save_pcix_state(dev);
 	pci_save_dpc_state(dev);
 	pci_save_aer_state(dev);
 	pci_save_ptm_state(dev);
@@ -3789,10 +3782,7 @@ void pci_allocate_cap_save_buffers(struct pci_dev *dev)
 	int error;
 
 	pci_reserve_pcie_state(dev);
-
-	error = pci_add_cap_save_buffer(dev, PCI_CAP_ID_PCIX, sizeof(u16));
-	if (error)
-		pci_err(dev, "unable to preallocate PCI-X save buffer\n");
+	pci_reserve_pcix_state(dev);
 
 	error = pci_add_ext_cap_save_buffer(dev, PCI_EXT_CAP_ID_LTR,
 					    2 * sizeof(u16));
-- 
2.98.0.rc1.299.g237ac43ce3-goog


