Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC09C606A693
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 21:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lmYEXeeP
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jprRY2pyvz30Tm;
	Wed, 16 Dec 2026 08:54:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::c48"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797371657;
	cv=none; b=ABFyvQracT3YXXRUMdgBO6z5aTe6VH37AnXikIFmCkU2P+sfJrneL0nqOzzSnJYKLGqy9oK3hZWbtXbh3jy+TAPbHIY9189fNs8hKN6VEyYqCgzQiSVHymk94Drn4xWAdgntdwx2f9LQ25+alOhA9O5jRqOEyoddrHRncvA9k1bnRj0Nlnc/uwl/YfmE9Dgs6gZPnIarQfXzLcSLBz7ybX5gEVaaFt1ySQSe6r2K98Q9x5Wut/PshPxoSRtq4tHeAtNfHnYEaWMj3vp8IWQ0BJmFSL9t4CvefYfGDsPpAr7zrnIyROsNAHA3Sd7CEQE/axlZoRxaD0LLHHenDTZMYA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797371657; c=relaxed/relaxed;
	bh=hI2l/spf3cMgMx4gb8YKPyG/S5wFcS36QLoVkZQEf44=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=owg4k9ENyFSSKO6AHs4eZanvJydJLauUGmIc8iLb5AQNqF6cj/37B5oVyQJ6T0wDMrpQLVtE6IZeOOmEO93kffMpaiOO2yKxCX4Ile0Sg/phY0wLpGPhrQe9UZjhufYMd0bqOE4nJoLmU6d54xNMUcI1u4ZLKqgvub39L4NZNxTBOsswecP0KvDF1i8LNc95kdqFuPt0QkV0DY840731yOMevN0rL3neycVtSeGBlY09OkXQBBsuMhYiBVG2NgboRHckG/3OQoY+PeWqicybWNMG9ZsQP9ar9doyuo+ZOy6g4gMkci9L1cfRoALgIyxiQS/Mywy8uw9IHbYku91Rjw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lmYEXeeP; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::c48; helo=mail-oo1-xc48.google.com; envelope-from=3bbchawgkdfo5e2ld24c8gg8d6.4gedafmphh4-56ndaklk.grd23k.gj8@flex--dmatlack.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lmYEXeeP;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--dmatlack.bounces.google.com (client-ip=2607:f8b0:4864:20::c48; helo=mail-oo1-xc48.google.com; envelope-from=3bbchawgkdfo5e2ld24c8gg8d6.4gedafmphh4-56ndaklk.grd23k.gj8@flex--dmatlack.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-oo1-xc48.google.com (mail-oo1-xc48.google.com [IPv6:2607:f8b0:4864:20::c48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jprRX2zLRz3cNB
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 08:54:16 +1100 (AEDT)
Received: by mail-oo1-xc48.google.com with SMTP id 006d021491bc7-71c22aea877so1646455eaf.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 13:54:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371654; x=1797976454; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hI2l/spf3cMgMx4gb8YKPyG/S5wFcS36QLoVkZQEf44=;
        b=lmYEXeePc8mznPzdgNRLew5MXFuQ24PLGO7RVlVKLWXgzztMS9OAY084NsBojA1DH5
         /9U9I/OpQxWbl8hEWtasomAnXXISCwnkIJK6pIzlymU7zCXqjCqDhrl/MQGCQmLDtQGh
         OYiUYMFRZEHNx5QS8y/sYR2gSHiJS8absfPBBGSQipbV8VQboMzaY6NMZMiNsl9inkWn
         zK8jnYR4mu34QsNRrBrZDD9tmqv2dAFcw2ILQ7DhNGaXmjy6xJNdxUyOtdpZ0OGagUp6
         vIEkR6pkQkLjL5nauWO1BjZ1kVDThMPfMQTlaPftuJUqUaP4nJ6tiRQgdpsYKLGc6gJf
         g5Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371654; x=1797976454;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hI2l/spf3cMgMx4gb8YKPyG/S5wFcS36QLoVkZQEf44=;
        b=Bt5w6er9z2RS+iebWMePS/DGw+5TY9mG5+o4D/VcUMWI79lnjVRmcHRWWMEV/fb7Fe
         yyJC2avIehhaD7X2EjYJhP7oC8+X7Qj5YK9e6dvKNIir1o9limR3RNGeqCtzEnct8N4/
         3PqEx2cVZ2isLyL1Nhu4Uj9jkgu96IZqWrVXjYV7SEc/bU+JU6R0JYasbOn3gjq85EeL
         YyuGAFZczt2zViaC2cooklzaMOzbb69r7+DrvCZ34liuj4l1q5uFp1V1vJd4SDhArSYc
         3QiN0EHM3gUC6bmO4FX57K04N/3c0nOLqHu7YopBDTx+nm/nkuI9l7yOBbTAI/P8cGDg
         t5gA==
X-Forwarded-Encrypted: i=1; AL+hErF9XKnox+DDV3TgAzLBR5rH4Q7NF5U62BKWU40FYz1TSjY+bVj/SY5qzDA4fMfUwLbbSk3sTZWckX7zD6s=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFqBLkl215Abt+/TRq+T2R3gVCXmEYvvykPvVBr7g4RCoa1ZOZa
	52aVJzZv1+M6QJK8HPy8ubfE3Myu4eo6TFULAY++Sq+Ls3fwas7oFnMpVvJ7AKfvzV6ciEIxdKj
	dUDgMFc3WZh8ZNg==
X-Received: from ioit2-n2.prod.google.com ([2002:a05:6602:89c2:20b0:9c7:75ad:5e7b])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:603:b0:71b:7a73:de5d with SMTP id 006d021491bc7-71ffc569c50mr35825eaf.17.1797371653657;
 Tue, 15 Dec 2026 13:54:13 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:50 +0000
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
Message-ID: <20261215215406.985352-5-dmatlack@google.com>
Subject: [PATCH v3 04/20] PCI: Move the saved config space header into struct pci_saved_config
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

Add struct pci_saved_config, embedded in struct pci_dev as saved_config,
and move the saved configuration space header from
pci_dev.saved_config_space[] into its header[] array. Convert
pci_save_state(), pci_restore_config_space_range(),
pci_store_saved_state(), pci_load_saved_state() and the saved
configuration space accessors to it.

struct pci_saved_config will hold everything the PCI core saves from a
device's configuration space, starting with the header. The header stays
embedded in struct pci_dev, as before, so that saving it cannot fail.

No code outside the PCI core accesses saved_config_space[] directly any
more, so nothing else needs to change.

No functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pci.c          | 10 +++++-----
 drivers/pci/saved-config.c |  4 ++--
 include/linux/pci.h        | 14 +++++++++++++-
 3 files changed, 20 insertions(+), 8 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index f3d58b5e7a5d..2b685df92a89 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -1968,9 +1968,9 @@ int pci_save_state(struct pci_dev *dev)
 	int i;
 	/* XXX: 100% dword access ok here? */
 	for (i = 0; i < 16; i++) {
-		pci_read_config_dword(dev, i * 4, &dev->saved_config_space[i]);
+		pci_read_config_dword(dev, i * 4, &dev->saved_config.header[i]);
 		pci_dbg(dev, "save config %#04x: %#010x\n",
-			i * 4, dev->saved_config_space[i]);
+			i * 4, dev->saved_config.header[i]);
 	}
 	dev->state_saved = true;
 
@@ -2013,7 +2013,7 @@ static void pci_restore_config_space_range(struct pci_dev *pdev,
 
 	for (index = end; index >= start; index--)
 		pci_restore_config_dword(pdev, 4 * index,
-					 pdev->saved_config_space[index],
+					 pdev->saved_config.header[index],
 					 force);
 }
 
@@ -2102,7 +2102,7 @@ struct pci_saved_state *pci_store_saved_state(struct pci_dev *dev)
 	if (!state)
 		return NULL;
 
-	memcpy(state->config_space, dev->saved_config_space,
+	memcpy(state->config_space, dev->saved_config.header,
 	       sizeof(state->config_space));
 
 	cap = state->cap;
@@ -2132,7 +2132,7 @@ int pci_load_saved_state(struct pci_dev *dev,
 	if (!state)
 		return 0;
 
-	memcpy(dev->saved_config_space, state->config_space,
+	memcpy(dev->saved_config.header, state->config_space,
 	       sizeof(state->config_space));
 
 	cap = state->cap;
diff --git a/drivers/pci/saved-config.c b/drivers/pci/saved-config.c
index 8c0addc496c4..26ffba2c7980 100644
--- a/drivers/pci/saved-config.c
+++ b/drivers/pci/saved-config.c
@@ -34,7 +34,7 @@ u32 pci_saved_config_get_dword(struct pci_dev *dev, unsigned int off)
 	if (!pci_saved_config_valid_off(off))
 		return 0;
 
-	return dev->saved_config_space[off / sizeof(u32)];
+	return dev->saved_config.header[off / sizeof(u32)];
 }
 EXPORT_SYMBOL_GPL(pci_saved_config_get_dword);
 
@@ -52,5 +52,5 @@ void pci_saved_config_set_dword(struct pci_dev *dev, unsigned int off, u32 val)
 	if (!pci_saved_config_valid_off(off))
 		return;
 
-	dev->saved_config_space[off / sizeof(u32)] = val;
+	dev->saved_config.header[off / sizeof(u32)] = val;
 }
diff --git a/include/linux/pci.h b/include/linux/pci.h
index a8075a246b18..1385ac94845c 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -334,6 +334,18 @@ struct pci_vpd {
 	u8		cap;
 };
 
+/**
+ * struct pci_saved_config - a device's saved configuration space
+ * @header: the configuration space header
+ *
+ * Private to the PCI core, defined here only so that it can be embedded in
+ * struct pci_dev. The header is embedded so that saving it cannot fail. Use
+ * pci_saved_config_get_dword() to read a saved value.
+ */
+struct pci_saved_config {
+	u32		header[PCI_STD_HEADER_SIZEOF / sizeof(u32)];
+};
+
 struct irq_affinity;
 struct pcie_bwctrl_data;
 struct pcie_link_state;
@@ -522,7 +534,7 @@ struct pci_dev {
 	atomic_t	enable_cnt;	/* pci_enable_device has been called */
 
 	spinlock_t	pcie_cap_lock;		/* Protects RMW ops in capability accessors */
-	u32		saved_config_space[16]; /* Config space saved at suspend time */
+	struct pci_saved_config saved_config; /* Saved config space */
 	struct hlist_head saved_cap_space;
 
 #ifdef CONFIG_HOTPLUG_PCI_PCIE
-- 
2.98.0.rc1.299.g237ac43ce3-goog


