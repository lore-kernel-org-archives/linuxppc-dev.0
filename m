Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEB86606A683
	for <linuxppc-dev@archiver.kernel.org>; Thu, 31 Dec 2026 19:19:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f2+BzTes
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k0cF46SRpz30WT;
	Fri, 01 Jan 2027 06:19:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1047"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798744744;
	cv=none; b=YpyMxGE4yGFQC1/6c6O9+zJmD8p3K84OzYx4RgnZRON2bo+lHQx3olpOwFtN7QmWYdZPZjfxaMvITQtMwJs+NCQ1sljyduYt1j+oh98lb1yHIu2gml8k186S674M/pyHWf/217JFNgu+fR7PBymemxXdm4kJB2fmInTvfk78DHR98nhrCOu4fzLSiC8XweBfdXVk7xZ7nBQlKYlVZzxbUJnmPS6Tg9QgwWEV0QuD4k1RcLTkFDeVPfICosCOBnZfqd4nzEfeQCwof6CfKwAwRT2L2ovVVxIBK7fpdjfCWK24QHSJrQ6DuxodfFHUJ5J/Dpwy5Cxp4oCnEvyq5SN/1w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798744744; c=relaxed/relaxed;
	bh=iIgfZdc3Tr9icjdG6a3D65BBq6NQM+k9Hg/Rg3YEa8w=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=ZPwCclpq4aihZ2FG6HxnswaPCayO/UOUFvKLUT2Fpu0bY9VcdUHwcSUFtZHXwDViTAbW0uNZn4kHxvtp5ysnnNwVzz3n9BSDYD+eNRqiFS0ypPOfS/ywIcUUg4/bj1uhMqpBZoN8raCH4pxFMMrj2LMxkRmcv5Op7BI1xO3byLne58Uf9ZnZpXFDXhYQorX3XrwF7WUVBxCR+lFgVz++HKuRsPa0nRkhvApZKK/ObQf1bkbJ/fFP3WKha7QFo+HcvCSKNHf8TgYWZpL15qSw1niLTnGAO0zYqLhhd4iuuB8HC/C3OfwN5kq6F498O2CoMkKD2zv2IyAkyGSvKn/ZRg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f2+BzTes; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1047; helo=mail-pj1-x1047.google.com; envelope-from=3pko2aw0kdduirkyfugizprebxffxcv.tfdczeloggt-uvmczjkj.fqcrsj.fix@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f2+BzTes;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--rathodpriyank.bounces.google.com (client-ip=2607:f8b0:4864:20::1047; helo=mail-pj1-x1047.google.com; envelope-from=3pko2aw0kdduirkyfugizprebxffxcv.tfdczeloggt-uvmczjkj.fqcrsj.fix@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1047.google.com (mail-pj1-x1047.google.com [IPv6:2607:f8b0:4864:20::1047])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k0cF33fQtz2ySH
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 01 Jan 2027 06:19:03 +1100 (AEDT)
Received: by mail-pj1-x1047.google.com with SMTP id 98e67ed59e1d1-3bb93a6b92eso9986750a91.0
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 31 Dec 2026 11:19:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798744741; x=1799349541; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iIgfZdc3Tr9icjdG6a3D65BBq6NQM+k9Hg/Rg3YEa8w=;
        b=f2+BzTesJvE2CiJZQx6yChKNKN3pjzM4SLpWMOZq7BZZ2+n16eVu10xlor8wSuFap/
         XBrp8C2arIUOaIYIKQdwSoLJP8UHxUW906kgbV+6MMmQ1G4adHgrPvYWjC1eK71If1CE
         PZDJAS+yc/S+ioafzpk5JMJZ9jTKvX7bLQwCwFd7v+2K1TN3RifUfCdxppZeB54xJU8T
         eVSMA//4JQ+YqwvQ580xu1l3oQCZ2U7Tb2a6zqOXwsAps7sqB0JUvWjBTKmKeAQow0fR
         hpJDrMui+CTkvS9WwAf9VKiyUnlbL6/OODLGWguuy923PIK9tRA1pmr9XXjqhmc25QQo
         njBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798744741; x=1799349541;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iIgfZdc3Tr9icjdG6a3D65BBq6NQM+k9Hg/Rg3YEa8w=;
        b=WSBeOKasNMAjmLsF5sR6yvdbAh9slIyeSqbLm4kDopkqxd0QyWFx4sf90eJ7EHgsKM
         B9180CrzxdX7IxA67A/AOVWewyPAoczDsdr6Hf6wWDDLdoTs3S7cB7//DJc/J1PE8sGf
         depO68o65J1M0luX4+g48DPFTSiLkItOX+ff2bxbtv50EYhun7ZUby+aRe1UisRBAHGc
         xtN6yZcIPO9hzknj5FQ3cxW2IO6Gc3qgVXaqH43DXbq6tXj15LqLdz/u31aBzjQzEm8B
         Q5kWdG1P2n5avBK+m32xBl2kHJa2a7XmYRN/m6odG/yYJSonJXTmPoemgU5F0d6IyfLP
         m/5A==
X-Forwarded-Encrypted: i=1; AL+hErG1QYxKxWoNH7C6KDItFSbPI/fZQjcXi9zzR1PFX+/Uo08aPz/QseCC9Ve5kYaOoF+EpGsHau+v9C93bu8=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uH6WU0EuJhOTXxUtD3op0laKfJ6RUPArKpPD8tJlMZF33ZDoNru
	DI/uBzqXtWjN/kKG9uZ1mhNnT0lC41fADRzfeYU64CT5Oc9dRHuE6vEgTJvkYFnCjSLHG4Gmv2X
	femavkxeX1gdhC3JwwCFtHk0A68685q0niA==
X-Received: from pjbbb13.prod.google.com ([2002:a17:90b:8d:b0:3b9:6e27:3839])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2886:b0:3bd:268b:b314 with SMTP id 98e67ed59e1d1-3bd268bbe33mr846970a91.59.1798744740907;
 Thu, 31 Dec 2026 11:19:00 -0800 (PST)
Date: Thu, 31 Dec 2026 19:18:59 +0000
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
Message-ID: <20261231191856.396318-6-rathodpriyank@google.com>
Subject: [PATCH 2/2] PCI/AER: Update saved state when unmasking internal errors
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

pci_aer_unmask_internal_errors() clears the Uncorrectable and Correctable
Internal Error mask bits without holding pci_cfg_access_lock() or updating
the saved AER state, so a concurrent reset or later pci_restore_state()
may re-mask them or lose updates.

Cache the saved AER state buffer in struct aer_info when allocated, use it
in pci_save_aer_state() and pci_restore_aer_state(), and add
aer_rmw_locked() to update only the modified bits in the saved AER state
from the flushed readback under aer_info->lock.  Convert
pci_aer_unmask_internal_errors() to hold pci_cfg_access_lock() around
aer_info->lock and skip disconnected or D3cold devices.

Fixes: b7e9392d5d46 ("PCI/AER: Unmask RCEC internal errors to enable RCH downstream port error handling")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/pcie/aer.c | 97 +++++++++++++++++++++++++++++++++++++-----
 1 file changed, 86 insertions(+), 11 deletions(-)

diff --git a/drivers/pci/pcie/aer.c b/drivers/pci/pcie/aer.c
index bf47d01307f0..29c980c06c4e 100644
--- a/drivers/pci/pcie/aer.c
+++ b/drivers/pci/pcie/aer.c
@@ -28,6 +28,7 @@
 #include <linux/interrupt.h>
 #include <linux/delay.h>
 #include <linux/kfifo.h>
+#include <linux/lockdep.h>
 #include <linux/ratelimit.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
@@ -57,6 +58,15 @@ struct aer_rpc {
 	DECLARE_KFIFO(aer_fifo, struct aer_err_source, AER_ERROR_SOURCES_MAX);
 };
 
+/* Indices of the AER registers in the saved capability state */
+enum pci_aer_save_idx {
+	AER_SAVE_UNCOR_MASK,
+	AER_SAVE_UNCOR_SEVER,
+	AER_SAVE_COR_MASK,
+	AER_SAVE_CAP,
+	AER_SAVE_ROOT_COMMAND,
+};
+
 /*
  * AER info for the device.  pci_aer_init() allocates it before setting
  * dev->aer_cap, and it is only freed when the pci_dev is released, so it is
@@ -100,6 +110,9 @@ struct aer_info {
 	struct ratelimit_state correctable_ratelimit;
 	struct ratelimit_state nonfatal_ratelimit;
 
+	/* Saved AER state buffer, allocated before the device is added */
+	struct pci_cap_saved_state *save_state;
+
 	/*
 	 * Serializes AER register RMWs with the saved AER capability state.
 	 * pci_restore_state() may run in softirq context, so use
@@ -377,7 +390,7 @@ void pci_save_aer_state(struct pci_dev *dev)
 	if (!aer)
 		return;
 
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_ERR);
+	save_state = dev->aer_info->save_state;
 	if (!save_state)
 		return;
 
@@ -402,7 +415,7 @@ void pci_restore_aer_state(struct pci_dev *dev)
 	if (!aer)
 		return;
 
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_ERR);
+	save_state = dev->aer_info->save_state;
 	if (!save_state)
 		return;
 
@@ -444,6 +457,56 @@ void pci_aer_load_saved_state(struct pci_dev *dev,
 	spin_unlock_irqrestore(&info->lock, flags);
 }
 
+static void pci_aer_update_saved_reg_locked(struct pci_dev *dev,
+					    enum pci_aer_save_idx idx,
+					    u32 mask, u32 val)
+{
+	struct aer_info *info = dev->aer_info;
+
+	lockdep_assert_held(&info->lock);
+
+	if (!info->save_state ||
+	    (idx == AER_SAVE_ROOT_COMMAND && !pcie_cap_has_rtctl(dev)))
+		return;
+
+	info->save_state->cap.data[idx] =
+		(info->save_state->cap.data[idx] & ~mask) | (val & mask);
+}
+
+/*
+ * Read-modify-write an AER register and mirror the updated bits from the
+ * readback into the saved state.
+ */
+static int aer_rmw_locked(struct pci_dev *dev, int reg,
+			  enum pci_aer_save_idx idx, u32 clear, u32 set)
+{
+	u32 val;
+	int ret;
+
+	lockdep_assert_held(&dev->aer_info->lock);
+
+	ret = pci_read_config_dword(dev, dev->aer_cap + reg, &val);
+	if (ret)
+		return pcibios_err_to_errno(ret);
+	if (PCI_POSSIBLE_ERROR(val))
+		return -ENODEV;
+
+	ret = pci_write_config_dword(dev, dev->aer_cap + reg,
+				     (val & ~clear) | set);
+	if (ret)
+		return pcibios_err_to_errno(ret);
+
+	/* Flush the posted write and catch a surprise removal mid-update */
+	ret = pci_read_config_dword(dev, dev->aer_cap + reg, &val);
+	if (ret)
+		return pcibios_err_to_errno(ret);
+	if (PCI_POSSIBLE_ERROR(val))
+		return -ENODEV;
+
+	pci_aer_update_saved_reg_locked(dev, idx, clear | set, val);
+	return 0;
+}
+
 void pci_aer_init(struct pci_dev *dev)
 {
 	int n;
@@ -473,6 +536,8 @@ void pci_aer_init(struct pci_dev *dev)
 	 */
 	n = pcie_cap_has_rtctl(dev) ? 5 : 4;
 	pci_add_ext_cap_save_buffer(dev, PCI_EXT_CAP_ID_ERR, sizeof(u32) * n);
+	dev->aer_info->save_state =
+		pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_ERR);
 
 	/*
 	 * Advisory Non-Fatal Errors are masked by default (PCIe r7.0, sec
@@ -1337,23 +1402,33 @@ static bool find_source_device(struct pci_dev *parent,
  * @dev: pointer to the pci_dev data structure
  *
  * Unmask internal errors in the Uncorrectable and Correctable Error
- * Mask registers.
+ * Mask registers and update the saved AER state.
+ *
+ * Context: Process context. May sleep. Takes pci_cfg_access_lock(@dev);
+ * callers must ensure @dev is accessible (not in D3cold) and must not hold
+ * pci_cfg_access_lock(@dev), a child device_lock(), or
+ * pci_rescan_remove_lock when @dev is a bridge with subordinate devices.
  *
  * Note: AER must be enabled and supported by the device which must be
  * checked in advance, e.g. with dev->aer_cap && pcie_aer_is_native(dev).
  */
 void pci_aer_unmask_internal_errors(struct pci_dev *dev)
 {
-	int aer = dev->aer_cap;
-	u32 mask;
+	unsigned long flags;
 
-	pci_read_config_dword(dev, aer + PCI_ERR_UNCOR_MASK, &mask);
-	mask &= ~PCI_ERR_UNC_INTN;
-	pci_write_config_dword(dev, aer + PCI_ERR_UNCOR_MASK, mask);
+	if (!dev->aer_cap || pci_dev_is_disconnected(dev))
+		return;
 
-	pci_read_config_dword(dev, aer + PCI_ERR_COR_MASK, &mask);
-	mask &= ~PCI_ERR_COR_INTERNAL;
-	pci_write_config_dword(dev, aer + PCI_ERR_COR_MASK, mask);
+	pci_cfg_access_lock(dev);
+	if (!pci_dev_is_disconnected(dev) && dev->current_state != PCI_D3cold) {
+		spin_lock_irqsave(&dev->aer_info->lock, flags);
+		aer_rmw_locked(dev, PCI_ERR_UNCOR_MASK, AER_SAVE_UNCOR_MASK,
+			       PCI_ERR_UNC_INTN, 0);
+		aer_rmw_locked(dev, PCI_ERR_COR_MASK, AER_SAVE_COR_MASK,
+			       PCI_ERR_COR_INTERNAL, 0);
+		spin_unlock_irqrestore(&dev->aer_info->lock, flags);
+	}
+	pci_cfg_access_unlock(dev);
 }
 
 /*
-- 
2.98.0.rc2.307.g244b56dba8-goog


