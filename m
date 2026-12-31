Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBDEA606A6A7
	for <linuxppc-dev@archiver.kernel.org>; Thu, 31 Dec 2026 19:19:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XN1P8FOt
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k0cF40dwMz2yfN;
	Fri, 01 Jan 2027 06:19:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1046"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798744744;
	cv=none; b=TJoCkjpPKvb42LYFYfRnz+ud7JEBCKc8pd1TGl3t1lMv7oOgZRWOV5+KDW9XXL77etZZVCOdkfPlxro0QBm2nvtf5k6DU1zkfOyZoRfbQsYDrYT6Jng0rAqud3wYPU6ym1RoCBG1umBU2QDpISLhC8ZzBMwQkYHqAmjtkhmrWSJ9/tFtuIe3tovYOsmL3FbVseeFNahBwiXPacnA5Oz81+EoDje/L9slUZjmiSpWzeIZuQNiYm9Pr9hvdfhC2J0tBiGSnCCDdvEpxgT3w9Rf9sOviFoNmHEkLP5vY9ZulBMFiNymSvXtl4nAdkcDHcNjC9gDJjBvhFtXQPDQkS1daA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798744744; c=relaxed/relaxed;
	bh=DYw+yaD0x39gZ4wlaMu8y/t/CDzkKq5Q3ag943gzRxA=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=aEVjt9fp3JDDI/Q/hvgTXQN2KHLj34GjgbsjfwKD6pKmkmMAoG3f0jJInmfnYtAi9D4XL8o6mWZsYi2F4KRUFsXhf1Sqj0ovNdLuzslo9CjNTV8zokR2Q9Q77JIdDSww7ke2PLDGG0ymV49d/M26/gzWzSmGqKx+nwcqIOOHAY1MzEMsMzpoVygefi4tyzsFqzY21XSZzIjfYmMbLf1CmKl58bk3eaikcFR9VQYE6hDvLnRsN1L4ydoclG6DI3Cvy/xZQpLHRRbdEld3QCbXI2Zrs/rwv5+7Sp9perv6MNsKV8qiNlREPkaIuSNWm1TZ6JKjckw0oHIYtXb7RvPoAw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XN1P8FOt; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1046; helo=mail-pj1-x1046.google.com; envelope-from=3pko2aw0kdduirkyfugizprebxffxcv.tfdczeloggt-uvmczjkj.fqcrsj.fix@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XN1P8FOt;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--rathodpriyank.bounces.google.com (client-ip=2607:f8b0:4864:20::1046; helo=mail-pj1-x1046.google.com; envelope-from=3pko2aw0kdduirkyfugizprebxffxcv.tfdczeloggt-uvmczjkj.fqcrsj.fix@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1046.google.com (mail-pj1-x1046.google.com [IPv6:2607:f8b0:4864:20::1046])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k0cF26WsPz2yMk
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 01 Jan 2027 06:19:02 +1100 (AEDT)
Received: by mail-pj1-x1046.google.com with SMTP id 98e67ed59e1d1-3bbdf41fc50so8512273a91.3
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 31 Dec 2026 11:19:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798744740; x=1799349540; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DYw+yaD0x39gZ4wlaMu8y/t/CDzkKq5Q3ag943gzRxA=;
        b=XN1P8FOtKaExr40PkEwN4DMICU1Zn448TzvXDRhMoNwswpA8z8V9hIkm8kvcadE+8m
         7pPuU5lkdo7EwEaaFSGXZxeARIOh5biBl1Pf1lPeE6aIqPolitTXN2uhkEcL91ofqgzZ
         pEP6xmvnCY+zBxVnh+NUIe1r+Ux+TSH5AeLgPyQ5iyT5EAc9y06u2OVyNh3m64OKmdC4
         4VjQEoP/NTuL4vzGbHuWNOMTI2kh9ja4kyWUq7m6boX7YuQm0SQNLl+ngHanxl9yaHru
         3EJcSDHj+Qvtc53MrdrKb5kSMmKTdP+4cH82rh+/ZS8lkgUJG7GYysQb72ttxcXciWg+
         z8YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798744740; x=1799349540;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DYw+yaD0x39gZ4wlaMu8y/t/CDzkKq5Q3ag943gzRxA=;
        b=PfUr4Gdw1JjB30/u3yJcNrydoCITHp1qUkIgyhhdCHmcq4yw1/vdbMotaufuIP6PNS
         MiXMOp3qMCo2BCt57LVogATMEXkPteH/QKLhdE5ib1D0go9fEOtaOgBbdbwpOOYiRCEd
         iGjvkJocT7st4WbRQuCYmmS86ZKogBQ09A643W1Hl7bBSpzbEQuByt5/ryXbcp6G7u5c
         BoACJ1R/ibrCqVmwab/ZPXt+I6vMPGv0+dW2BVJygxZsC2III9T2BZmt+/LjrIhnaNgd
         +r8/HHyrdrq899grH+SNazq4d1I9G37IdSH0BRbTlAHB2zbldny/YqtDyQrrHW1LTA+X
         QceA==
X-Forwarded-Encrypted: i=1; AL+hErEUwxqANUkYvWyE5djJB+rnwxQE4FUMwVqbFQ1kFes55aqB6ivBcFHTneezUUj/i376zHc3pWxE51T2ARA=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHAgGVhGE+YHwj0EdiBvsJcuYK1U/kbxr45jqZkZ/5m3axERNyI
	edaWdvAxzx9OUG0VgnRP0WuZPnapHJb9TIGjMBvqTZaP5nj9ELN6recRHVk8l92IhvoGf9Tv4yL
	mD7HOjMWr8+3GG0nPwP87KuB9ZsoxAahD8Q==
X-Received: from pgha32-n2.prod.google.com ([2002:a05:6a02:8720:20b0:ce4:2d4:947f])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:48:b0:3b9:be4b:9850 with SMTP id 98e67ed59e1d1-3bbbb43f497mr22390787a91.14.1798744740124;
 Thu, 31 Dec 2026 11:19:00 -0800 (PST)
Date: Thu, 31 Dec 2026 19:18:58 +0000
In-Reply-To: <20261231191856.396318-4-rathodpriyank@google.com>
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
References: <20261231191856.396318-4-rathodpriyank@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261231191856.396318-5-rathodpriyank@google.com>
Subject: [PATCH 1/2] PCI/AER: Serialize AER register updates with saved state
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Lukas Wunner <lukas@wunner.de>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, Dan Williams <djbw@kernel.org>, 
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>, Dave Jiang <dave.jiang@intel.com>, 
	Terry Bowman <terry.bowman@amd.com>, Robert Richter <rrichter@amd.com>, 
	Sourabh Jain <sourabhjain@linux.ibm.com>, "Oliver O'Halloran" <oohall@gmail.com>, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pci_save_aer_state() and pci_restore_aer_state() access the AER registers
and the saved AER capability state without serialization, and
pci_store_saved_state() and pci_load_saved_state() copy the saved AER
state with a plain memcpy().  Upcoming runtime updates of AER registers
need to keep the hardware and the saved state consistent.

Add a spinlock to struct aer_info and hold it while saving or restoring
the AER registers and while copying the saved AER state.  Take it with
spin_lock_irqsave() because pci_restore_state() may run in softirq
context.

Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/pci.c      | 13 ++++++++++--
 drivers/pci/pci.h      |  6 ++++++
 drivers/pci/pcie/aer.c | 48 +++++++++++++++++++++++++++++++++++++++++-
 3 files changed, 64 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index ab4d40500bf9..bb5b10d30dc8 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -2086,7 +2086,12 @@ struct pci_saved_state *pci_store_saved_state(struct pci_dev *dev)
 	cap = state->cap;
 	hlist_for_each_entry(tmp, &dev->saved_cap_space, next) {
 		size_t len = sizeof(struct pci_cap_saved_data) + tmp->cap.size;
-		memcpy(cap, &tmp->cap, len);
+
+		if (IS_ENABLED(CONFIG_PCIEAER) && tmp->cap.cap_extended &&
+		    tmp->cap.cap_nr == PCI_EXT_CAP_ID_ERR)
+			pci_aer_store_saved_state(dev, cap, &tmp->cap);
+		else
+			memcpy(cap, &tmp->cap, len);
 		cap = (struct pci_cap_saved_data *)((u8 *)cap + len);
 	}
 	/* Empty cap_save terminates list */
@@ -2121,7 +2126,11 @@ int pci_load_saved_state(struct pci_dev *dev,
 		if (!tmp || tmp->cap.size != cap->size)
 			return -EINVAL;
 
-		memcpy(tmp->cap.data, cap->data, tmp->cap.size);
+		if (IS_ENABLED(CONFIG_PCIEAER) && cap->cap_extended &&
+		    cap->cap_nr == PCI_EXT_CAP_ID_ERR)
+			pci_aer_load_saved_state(dev, &tmp->cap, cap);
+		else
+			memcpy(tmp->cap.data, cap->data, tmp->cap.size);
 		cap = (struct pci_cap_saved_data *)((u8 *)cap +
 		       sizeof(struct pci_cap_saved_data) + cap->size);
 	}
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 339ecad8c191..704af574e896 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -1432,6 +1432,12 @@ static inline void of_pci_make_host_bridge_node(struct pci_host_bridge *bridge)
 static inline void of_pci_remove_host_bridge_node(struct pci_host_bridge *bridge) { }
 #endif
 
+void pci_aer_store_saved_state(struct pci_dev *dev,
+			       struct pci_cap_saved_data *dst,
+			       const struct pci_cap_saved_data *src);
+void pci_aer_load_saved_state(struct pci_dev *dev,
+			      struct pci_cap_saved_data *dst,
+			      const struct pci_cap_saved_data *src);
 #ifdef CONFIG_PCIEAER
 void pci_no_aer(void);
 void pci_aer_init(struct pci_dev *dev);
diff --git a/drivers/pci/pcie/aer.c b/drivers/pci/pcie/aer.c
index b657055772f9..bf47d01307f0 100644
--- a/drivers/pci/pcie/aer.c
+++ b/drivers/pci/pcie/aer.c
@@ -30,6 +30,7 @@
 #include <linux/kfifo.h>
 #include <linux/ratelimit.h>
 #include <linux/slab.h>
+#include <linux/spinlock.h>
 #include <linux/vmcore_info.h>
 #include <acpi/apei.h>
 #include <acpi/ghes.h>
@@ -56,7 +57,11 @@ struct aer_rpc {
 	DECLARE_KFIFO(aer_fifo, struct aer_err_source, AER_ERROR_SOURCES_MAX);
 };
 
-/* AER info for the device */
+/*
+ * AER info for the device.  pci_aer_init() allocates it before setting
+ * dev->aer_cap, and it is only freed when the pci_dev is released, so it is
+ * always valid when dev->aer_cap is set.
+ */
 struct aer_info {
 
 	/*
@@ -94,6 +99,13 @@ struct aer_info {
 	/* Ratelimits for errors */
 	struct ratelimit_state correctable_ratelimit;
 	struct ratelimit_state nonfatal_ratelimit;
+
+	/*
+	 * Serializes AER register RMWs with the saved AER capability state.
+	 * pci_restore_state() may run in softirq context, so use
+	 * spin_lock_irqsave().  Lock order: pci_cfg_access_lock -> lock.
+	 */
+	spinlock_t lock;
 };
 
 #define AER_ANFE			(PCI_ERR_UNC_UNX_COMP |		\
@@ -359,6 +371,7 @@ void pci_save_aer_state(struct pci_dev *dev)
 {
 	int aer = dev->aer_cap;
 	struct pci_cap_saved_state *save_state;
+	unsigned long flags;
 	u32 *cap;
 
 	if (!aer)
@@ -369,18 +382,21 @@ void pci_save_aer_state(struct pci_dev *dev)
 		return;
 
 	cap = &save_state->cap.data[0];
+	spin_lock_irqsave(&dev->aer_info->lock, flags);
 	pci_read_config_dword(dev, aer + PCI_ERR_UNCOR_MASK, cap++);
 	pci_read_config_dword(dev, aer + PCI_ERR_UNCOR_SEVER, cap++);
 	pci_read_config_dword(dev, aer + PCI_ERR_COR_MASK, cap++);
 	pci_read_config_dword(dev, aer + PCI_ERR_CAP, cap++);
 	if (pcie_cap_has_rtctl(dev))
 		pci_read_config_dword(dev, aer + PCI_ERR_ROOT_COMMAND, cap++);
+	spin_unlock_irqrestore(&dev->aer_info->lock, flags);
 }
 
 void pci_restore_aer_state(struct pci_dev *dev)
 {
 	int aer = dev->aer_cap;
 	struct pci_cap_saved_state *save_state;
+	unsigned long flags;
 	u32 *cap;
 
 	if (!aer)
@@ -391,12 +407,41 @@ void pci_restore_aer_state(struct pci_dev *dev)
 		return;
 
 	cap = &save_state->cap.data[0];
+	spin_lock_irqsave(&dev->aer_info->lock, flags);
 	pci_write_config_dword(dev, aer + PCI_ERR_UNCOR_MASK, *cap++);
 	pci_write_config_dword(dev, aer + PCI_ERR_UNCOR_SEVER, *cap++);
 	pci_write_config_dword(dev, aer + PCI_ERR_COR_MASK, *cap++);
 	pci_write_config_dword(dev, aer + PCI_ERR_CAP, *cap++);
 	if (pcie_cap_has_rtctl(dev))
 		pci_write_config_dword(dev, aer + PCI_ERR_ROOT_COMMAND, *cap++);
+	spin_unlock_irqrestore(&dev->aer_info->lock, flags);
+}
+
+/*
+ * The AER saved-state buffer is only allocated by pci_aer_init() after
+ * dev->aer_info, so dev->aer_info is valid here.
+ */
+void pci_aer_store_saved_state(struct pci_dev *dev,
+			       struct pci_cap_saved_data *dst,
+			       const struct pci_cap_saved_data *src)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&dev->aer_info->lock, flags);
+	memcpy(dst, src, sizeof(*src) + src->size);
+	spin_unlock_irqrestore(&dev->aer_info->lock, flags);
+}
+
+void pci_aer_load_saved_state(struct pci_dev *dev,
+			      struct pci_cap_saved_data *dst,
+			      const struct pci_cap_saved_data *src)
+{
+	struct aer_info *info = dev->aer_info;
+	unsigned long flags;
+
+	spin_lock_irqsave(&info->lock, flags);
+	memcpy(dst->data, src->data, dst->size);
+	spin_unlock_irqrestore(&info->lock, flags);
 }
 
 void pci_aer_init(struct pci_dev *dev)
@@ -410,6 +455,7 @@ void pci_aer_init(struct pci_dev *dev)
 	if (!dev->aer_info)
 		return;
 
+	spin_lock_init(&dev->aer_info->lock);
 	ratelimit_state_init(&dev->aer_info->correctable_ratelimit,
 			     DEFAULT_RATELIMIT_INTERVAL, DEFAULT_RATELIMIT_BURST);
 	ratelimit_state_init(&dev->aer_info->nonfatal_ratelimit,
-- 
2.98.0.rc2.307.g244b56dba8-goog


