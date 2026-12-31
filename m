Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60EFC606A685
	for <linuxppc-dev@archiver.kernel.org>; Thu, 31 Dec 2026 19:19:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pEomJ6OX
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k0cF61RKgz3bcf;
	Fri, 01 Jan 2027 06:19:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1046"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798744746;
	cv=none; b=FqnvNaEu49DEILXXA4y1Rc5ommnLpyBLBIX9MYKIKsZteeF2J5HsLzUqK78PI6sDEAq8INlWUHjqjz/hvMxebZioeQYX602nx0JMolI+nqho8+1J+7WgaSnb7YraupJ7oBdN2rvzBAi8AzRAvijkbuOEt08mhcUiYVPvM/D7CuVW8jnBTrTmLfBMKipxmN+pack8lw3di30DlAkgju5WwE5hQBol1/z/d2XKYNQvF5RTmnwKta39SliKwIg+oh4t+e0m8738u6HJgGvqjj9r4+XCc93pJzHD751Cs51971yom43/G67EAIengEsYTTkJjhGOwHV+sNhMH/kpHg/JMw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798744746; c=relaxed/relaxed;
	bh=VTnguWvgytB/lzPiiGzbaonZ0FSJr+wjPQH5gPzxBPU=;
	h=Date:Mime-Version:Message-ID:Subject:From:To:Cc:Content-Type; b=GtMH/uWqyQNtwfBoBEIeG9jW9e8aWD6FXI2CM8VVpOOck65hK6sy6pEvX4nBDqr0o8M23EjOqqmfeDdDiTsUEijE8orCEb4z17amiVTg7HR+g7lkHA1P8CaZ7GfFOpxl5GYYM8mS5kZEn/L4tj4rBqB9otGRlJx+LXAdOA5s6PjHznKR/fIF0llQfE/VDX6v6SBXdcN8vpl1RuP1Yx0DL6atI/Nl2ukbrAZABZuBMmWyUiIQZL6BP+Raq+TRAQOSLeW3P0FibG8e1g45TbdJm5DTXLt8hH/A4eStKVUr/twxPJrOifNZcFLf7j4TJoDMuUnIyFtIW23mhq88Rj5TjQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pEomJ6OX; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1046; helo=mail-pj1-x1046.google.com; envelope-from=3pqo2aw0kddcktmahwikbrtgdzhhzex.vhfebgnqiiv-wxoeblml.hsetul.hkz@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pEomJ6OX;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--rathodpriyank.bounces.google.com (client-ip=2607:f8b0:4864:20::1046; helo=mail-pj1-x1046.google.com; envelope-from=3pqo2aw0kddcktmahwikbrtgdzhhzex.vhfebgnqiiv-wxoeblml.hsetul.hkz@flex--rathodpriyank.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1046.google.com (mail-pj1-x1046.google.com [IPv6:2607:f8b0:4864:20::1046])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k0cF51HHLz30gY
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 01 Jan 2027 06:19:04 +1100 (AEDT)
Received: by mail-pj1-x1046.google.com with SMTP id 98e67ed59e1d1-3bb93a6b92eso9986758a91.0
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 31 Dec 2026 11:19:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798744743; x=1799349543; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VTnguWvgytB/lzPiiGzbaonZ0FSJr+wjPQH5gPzxBPU=;
        b=pEomJ6OXoI+vBMBd4QYSUjNrMRQ/sUOnm+LtwP4DDA9/eLqDzecwWszTbdTF3GLlrk
         /XHg/NHGdl0rbF6ZKxx+knr3ujRoqN8F1cD8+0Qr0NF9pTOrbc/4oLDTxADY+mnBt5sI
         xwdf21bg/5SelhA6/cxWRMdO+bd+REXYx5EbDCRwkuxEY2+K95gI84PbetrbQZv3xHyD
         PN3kVaA10tRphlNm0NFD3T6jsWVeALy9kkpGz3qWDVfqsbcnsijC89fs25u20Z/SmI+y
         7X2vDiS1UlJ0hSYvs5Jsswr407yrFWCXgixGM1STk7ZYscZTSkEuYq6+hCwAckLryjQR
         En3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798744743; x=1799349543;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VTnguWvgytB/lzPiiGzbaonZ0FSJr+wjPQH5gPzxBPU=;
        b=iQghmWNBxRJ/85w5b63dlmy843H3amq/V7V4zJbVIJsa6V//wn/qqshvXPcGUPeAKc
         gFOQuUBN3B7oKy7LUq+ZBBev723Rtln8swFyV+xwryNCjDn2IQjw3pGMNlK3tyB+Zemm
         j91LMEt+kscpqZ7E5/pHsybBx4Us+0LMKtcuW2cbt3zkHTr94ChopsHcGa5trh43Pfe0
         eD4fc90rItbZPdjBzaS80ssZyeO+InyjpP+4gVJoYMvRpcRMXE6dzsXuhOFFl1+mKyj6
         StsqkREdIppPFYnYPhEHluNVVfSZz7AJlFI6UjoyVKOSaFi684GxS8OBqg9B86Bvl/+Q
         1HSA==
X-Forwarded-Encrypted: i=1; AL+hErFaMSyN9NIQ+JISroXEkIoSzswdDEkdD76QfPQvQUmQKAdq6TkgPkHRljU8F3W6IpfLAZOQnm9UnZuqBKc=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGIFXHnoOKQYC9RzXGoCH83kOfidkFSqrwLsElRUP3erJ9eLA1x
	NU/HgHxvuyfqqqisMmziyz/+JOeX5TZkrqUdmCk3Jkzblp03znWOkjp8UMdSo9hx0Ay7VjBG4Hc
	qxZC0zjrL5qJUURCkNW5j+aDHMENeOs8Wig==
X-Received: from pjbin17.prod.google.com ([2002:a17:90b:4391:b0:3b4:c0b:389d])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:52d0:b0:3bb:72b1:2445 with SMTP id 98e67ed59e1d1-3bbbb7d61demr24404471a91.46.1798744742647;
 Thu, 31 Dec 2026 11:19:02 -0800 (PST)
Date: Thu, 31 Dec 2026 19:19:02 +0000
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
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261231191901.396714-2-rathodpriyank@google.com>
Subject: [PATCH] PCI/AER: Expose AER mask and severity registers in sysfs
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Lukas Wunner <lukas@wunner.de>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, 
	Sourabh Jain <sourabhjain@linux.ibm.com>, "Oliver O'Halloran" <oohall@gmail.com>, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The AER Uncorrectable Error Mask, Uncorrectable Error Severity, and
Correctable Error Mask registers (PCIe r7.0, sec 7.8.4.3, 7.8.4.4, 7.8.4.6)
can currently only be inspected with setpci.

Add admin-only read-only uncorrectable_mask, uncorrectable_severity, and
correctable_mask attributes to /sys/bus/pci/devices/<dev>/aer/ for devices
with an AER Capability, along with their ABI documentation.  Reads follow
existing PCI config sysfs readers using pci_config_pm_runtime_get() and
pci_user_read_config_dword(), failing with -EACCES in D3cold and -ENODEV
after a surprise removal.

Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
Standalone patch on pci/next (82b2a2eebcde); has no dependency on the
saved-state serialization series and applies cleanly alongside it.

Testing:
  - Verified standalone build and boot in QEMU q35 (lockdep enabled) on
    pci/next (82b2a2eebcde): attributes appear with mode 0400 on
    AER-capable devices, return hardware register values, and reject
    writes with zero dmesg or lockdep splats.
  - Verified W=1 C=2 KCFLAGS="-Werror", get_abi.py validate,
    checkpatch.pl --strict, and Kconfig matrix (CONFIG_PCIEAER=n,
    CONFIG_PM=n, CONFIG_PCI_IOV=n, CONFIG_PCI=n).
 .../ABI/testing/sysfs-bus-pci-devices-aer     | 17 +++++
 drivers/pci/pcie/aer.c                        | 72 ++++++++++++++++++-
 2 files changed, 88 insertions(+), 1 deletion(-)

diff --git a/Documentation/ABI/testing/sysfs-bus-pci-devices-aer b/Documentation/ABI/testing/sysfs-bus-pci-devices-aer
index 1d7d91a564c1..ae6b7eddae12 100644
--- a/Documentation/ABI/testing/sysfs-bus-pci-devices-aer
+++ b/Documentation/ABI/testing/sysfs-bus-pci-devices-aer
@@ -178,3 +178,20 @@ Description:	Ratelimit burst for non-fatal uncorrectable error logs.
 
 		Writing 0, or any negative value, suppresses all logs
 		unless the interval attribute is also 0.
+
+PCIe AER register configuration
+-------------------------------
+
+These attributes show up under PCIe devices that have an AER Capability.
+
+What:		/sys/bus/pci/devices/<dev>/aer/uncorrectable_mask
+What:		/sys/bus/pci/devices/<dev>/aer/uncorrectable_severity
+What:		/sys/bus/pci/devices/<dev>/aer/correctable_mask
+Date:		December 2026
+KernelVersion:	7.5.0
+Contact:	linux-pci@vger.kernel.org
+Description:	Read the AER Uncorrectable Error Mask, Uncorrectable Error
+		Severity, and Correctable Error Mask registers (PCIe r7.0,
+		sec 7.8.4.3, 7.8.4.4, 7.8.4.6) as hexadecimal values.
+		Visible on devices with an AER Capability; reading requires
+		CAP_SYS_ADMIN.
diff --git a/drivers/pci/pcie/aer.c b/drivers/pci/pcie/aer.c
index b657055772f9..1afcd98c290c 100644
--- a/drivers/pci/pcie/aer.c
+++ b/drivers/pci/pcie/aer.c
@@ -16,6 +16,7 @@
 #define dev_fmt pr_fmt
 
 #include <linux/bitops.h>
+#include <linux/capability.h>
 #include <linux/cper.h>
 #include <linux/dev_printk.h>
 #include <linux/pci.h>
@@ -781,11 +782,63 @@ const struct attribute_group aer_stats_attr_group = {
 aer_ratelimit_attrs(correctable)
 aer_ratelimit_attrs(nonfatal)
 
+static int aer_config_read(struct pci_dev *pdev, int reg, u32 *val)
+{
+	int ret;
+
+	if (!capable(CAP_SYS_ADMIN))
+		return -EPERM;
+
+	if (!pdev->aer_cap || pci_dev_is_disconnected(pdev))
+		return -ENODEV;
+
+	pci_config_pm_runtime_get(pdev);
+	if (pci_dev_is_disconnected(pdev))
+		ret = -ENODEV;
+	else if (pdev->current_state == PCI_D3cold)
+		ret = -EACCES;
+	else
+		ret = pci_user_read_config_dword(pdev, pdev->aer_cap + reg,
+						 val);
+	pci_config_pm_runtime_put(pdev);
+	if (!ret && PCI_POSSIBLE_ERROR(*val))
+		return -ENODEV;
+
+	return ret;
+}
+
+static ssize_t aer_reg_show(struct device *dev, int reg, char *buf)
+{
+	u32 val;
+	int ret;
+
+	ret = aer_config_read(to_pci_dev(dev), reg, &val);
+	if (ret)
+		return ret;
+
+	return sysfs_emit(buf, "0x%08x\n", val);
+}
+
+#define AER_REG_ATTR(name, reg)						\
+static ssize_t name##_show(struct device *dev,				\
+			   struct device_attribute *attr, char *buf)	\
+{									\
+	return aer_reg_show(dev, PCI_ERR_##reg, buf);			\
+}									\
+static DEVICE_ATTR_ADMIN_RO(name)
+
+AER_REG_ATTR(uncorrectable_mask, UNCOR_MASK);
+AER_REG_ATTR(uncorrectable_severity, UNCOR_SEVER);
+AER_REG_ATTR(correctable_mask, COR_MASK);
+
 static struct attribute *aer_attrs[] = {
 	&dev_attr_correctable_ratelimit_interval_ms.attr,
 	&dev_attr_correctable_ratelimit_burst.attr,
 	&dev_attr_nonfatal_ratelimit_interval_ms.attr,
 	&dev_attr_nonfatal_ratelimit_burst.attr,
+	&dev_attr_uncorrectable_mask.attr,
+	&dev_attr_uncorrectable_severity.attr,
+	&dev_attr_correctable_mask.attr,
 	NULL
 };
 
@@ -796,7 +849,24 @@ static bool aer_group_visible(struct kobject *kobj)
 	return !!pdev->aer_info;
 }
 
-DEFINE_SIMPLE_SYSFS_GROUP_VISIBLE(aer);
+static umode_t aer_attr_visible(struct kobject *kobj,
+				struct attribute *a, int n)
+{
+	struct pci_dev *pdev = to_pci_dev(kobj_to_dev(kobj));
+
+	if (a == &dev_attr_correctable_ratelimit_interval_ms.attr ||
+	    a == &dev_attr_correctable_ratelimit_burst.attr ||
+	    a == &dev_attr_nonfatal_ratelimit_interval_ms.attr ||
+	    a == &dev_attr_nonfatal_ratelimit_burst.attr)
+		return a->mode;
+
+	if (!pdev->aer_cap)
+		return 0;
+
+	return a->mode;
+}
+
+DEFINE_SYSFS_GROUP_VISIBLE(aer);
 
 const struct attribute_group aer_attr_group = {
 	.name = "aer",

base-commit: 82b2a2eebcde98efd5791b269cb9b037b57da4f9
-- 
2.98.0.rc2.307.g244b56dba8-goog


