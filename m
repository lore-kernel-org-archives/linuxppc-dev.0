Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 321CD606A33D
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 13:41:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Ed8mp79X
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgG426LSKz2xLm;
	Fri, 04 Dec 2026 00:41:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796305266;
	cv=none; b=DBmc7ANe1CmSQnTRcwAJyKpRmuv/JXJmzOv3Mk3SwkK9BUvrEKFOpzZuP8BxbMYiRz0J7a3/x4mA1YJwv1KO2czWT+Xn17WpgqTHrSGsPtWWzD+IYl9sf+sj9MW+OtXPT4DqvzfNLO3yO4CLO4L1/FL03pBXvQVQg5n/DRuG6xwlV+GL6Dp2c1niJuDRhP4mviMq1UtJuRAIQzjPE4j3oUNZmCg2nIyKTT183f2tIYj15mobHiT0MpDK1AOGExTfv3RStqxQ8rOyvesweosjDzPfvuKYidcuexuHCT0Lcz1hWE5wUI7KgTYwiS6XcaFEMmwqu+ZMuc/2M/An/6pwXA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796305266; c=relaxed/relaxed;
	bh=Vdh63vGYem7q6ab7/rLqhGnzI/dYak6h8dHj6RawYh8=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=Fl2kbIGGyGw15bS1ZuXJZLn5nuGMivd6DYwMcihc7Eb84irvEqZdaVYvXUeYNuvhWUinFrxsQ7pvnhwW2iMPoqLREWmO7ooPVjStCg6O6pKWU3e7TxNdxqgMyZ3K1HhbJs/wHtBeymhoXZ3S1dp0+MhdK8RhZ0MhT0tQ9OiX1++Yj8c9vYLdDJu1ar1v/uD6TWx45nGJkJeIgQvCZ68GU+og4XhPfecihMJF5UtIE4KAaJHWSWRzakLV3J6Ejbjiad12HPQYSOVCiJBDuriAkFyEJXF3Xl/pYdYmNRpUKRm6aOm6DGqZ5jCFc8qOUCnfqFfBte5srZLBj+ZNA+OrOA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arm.com; dkim=pass (1024-bit key; unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Ed8mp79X; dkim-atps=neutral; spf=pass (client-ip=217.140.110.172; helo=foss.arm.com; envelope-from=ahmed.tiba@arm.com; receiver=lists.ozlabs.org) smtp.mailfrom=arm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Ed8mp79X;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=arm.com (client-ip=217.140.110.172; helo=foss.arm.com; envelope-from=ahmed.tiba@arm.com; receiver=lists.ozlabs.org)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgG420kw2z2xLF
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 00:41:05 +1100 (AEDT)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 168BB1570;
	Thu,  3 Dec 2026 05:40:32 -0800 (PST)
Received: from e134710.arm.com (e134710.arm.com [10.33.10.82])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 2E24C3F7D8;
	Thu,  3 Dec 2026 05:40:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796305234; bh=CcrvxayfpmTS89sLncwCozbzMAYlVnI0Al0l1srWlR0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=Ed8mp79XAjTy6P/8cidq1e+IcdK3iIhRNdRdES4X7h6A9W+iwRJ+baktTzAA3mazW
	 OXHdvqRz2UxUPhw5ZxLGomfBLGM/qh7N7xwr39v0NN411XjodIm/y7rQPkBk2S/CcC
	 8kxTOq41Dzzir9REH/OIUwwyAul7kN8EQAcmALEw=
From: Ahmed Tiba <ahmed.tiba@arm.com>
Date: Thu, 03 Dec 2026 13:40:07 +0000
Subject: [PATCH v8 02/22] EDAC: ghes: avoid traversing the GHES device list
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
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-2-157aac88560b@arm.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, Borislav Petkov <bp@alien8.de>, 
 Hanjun Guo <guohanjun@huawei.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Shuai Xue <xueshuai@linux.alibaba.com>, Len Brown <lenb@kernel.org>, 
 Saket Dumbre <saket.dumbre@intel.com>, Davidlohr Bueso <dave@stgolabs.net>, 
 Jonathan Cameron <jic23@kernel.org>, Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Vishal Verma <vishal.l.verma@intel.com>, Dan Williams <djbw@kernel.org>, 
 Ira Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>, 
 Mahesh J Salgaonkar <mahesh@linux.ibm.com>, 
 Oliver O'Halloran <oohall@gmail.com>, Bjorn Helgaas <bhelgaas@google.com>, 
 Ahmed Tiba <ahmed.tiba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, linux-acpi@vger.kernel.org, 
 acpica-devel@lists.linux.dev, linux-cxl@vger.kernel.org, 
 linuxppc-dev@lists.ozlabs.org, linux-pci@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-edac@vger.kernel.org, 
 linux-doc@vger.kernel.org, pawel.chmielewski@intel.com, 
 rdunlap@infradead.org, justin.he@arm.com, David.Hu2@arm.com, 
 Michael.Zhao2@arm.com, icheng@nvidia.com, Dmitry.Lamerov@arm.com, 
 maciej.wieczor-retman@intel.com, sourabhjain@linux.ibm.com, 
 sashiko-bot@kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796305213; l=3077;
 i=ahmed.tiba@arm.com; s=20260219; h=from:subject:message-id;
 bh=CcrvxayfpmTS89sLncwCozbzMAYlVnI0Al0l1srWlR0=;
 b=plvvkYtrIX/nKKOHwPJU4PAupV7m3QkZBVckyPtaPazvrcMfa78gxXVED8OMj4veBwLcWtAAX
 Q8U0JVjOiaXBL/e4Yja5MpqX8g4LHjCJ6wqrRMZye9P1v9U+uJ+eWaa
X-Developer-Key: i=ahmed.tiba@arm.com; a=ed25519;
 pk=xVOtd+Qklh/4tuM3tB+BEZD4jj5a6W59C3KCNX6v7OE=
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ghes_edac_init() and ghes_edac_exit() walk the global GHES device list
without the mutex used by GHES probe and removal. Concurrent device
removal can therefore invalidate an entry while EDAC is traversing it.

GHES EDAC exposes one logical memory controller and receives reports
through the global GHES notifier chain, so it only needs one GHES device
as the parent of the controller. Find a device bound to the built-in
GHES driver through the driver core and retain the device reference until
module exit. This removes the EDAC dependency on the lifetime of struct
ghes and the associated list entry.

Reported-by: sashiko-bot@kernel.org
Link: https://sashiko.dev/#/message/20260708141859.0FA971F000E9%40smtp.kernel.org
Fixes: 802e7f1dfed7 ("EDAC/ghes: Make ghes_edac a proper module")
Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
---
 drivers/edac/ghes_edac.c | 38 +++++++++++++++++++++-----------------
 1 file changed, 21 insertions(+), 17 deletions(-)

diff --git a/drivers/edac/ghes_edac.c b/drivers/edac/ghes_edac.c
index d80c88818691..df36b3b9d8dd 100644
--- a/drivers/edac/ghes_edac.c
+++ b/drivers/edac/ghes_edac.c
@@ -15,6 +15,8 @@
 #include "edac_module.h"
 #include <ras/ras_event.h>
 #include <linux/notifier.h>
+#include <linux/device/driver.h>
+#include <linux/platform_device.h>
 #include <linux/string.h>
 
 #define OTHER_DETAIL_LEN	400
@@ -57,7 +59,7 @@ static DEFINE_SPINLOCK(ghes_lock);
 
 static bool system_scanned;
 
-static struct list_head *ghes_devs;
+static struct device *ghes_dev;
 
 /* Memory Device - Type 17 of SMBIOS spec */
 struct memdev_dmi_entry {
@@ -505,7 +507,7 @@ static int ghes_edac_register(struct device *dev)
 	return rc;
 }
 
-static void ghes_edac_unregister(struct ghes *ghes)
+static void ghes_edac_unregister(void)
 {
 	struct mem_ctl_info *mci;
 	unsigned long flags;
@@ -541,32 +543,34 @@ static void ghes_edac_unregister(struct ghes *ghes)
 
 static int __init ghes_edac_init(void)
 {
-	struct ghes *g, *g_tmp;
+	struct device_driver *drv;
+	int ret;
 
-	ghes_devs = ghes_get_devices();
-	if (!ghes_devs)
+	if (!ghes_get_devices())
 		return -ENODEV;
 
-	if (list_empty(ghes_devs)) {
-		pr_info("GHES probing device list is empty\n");
+	/* GHES is built in, so the driver cannot be unloaded. */
+	drv = driver_find("GHES", &platform_bus_type);
+	if (!drv)
 		return -ENODEV;
-	}
 
-	list_for_each_entry_safe(g, g_tmp, ghes_devs, elist) {
-		ghes_edac_register(g->dev);
-	}
+	/* All GHES sources share one logical EDAC controller. */
+	ghes_dev = driver_find_next_device(drv, NULL);
+	if (!ghes_dev)
+		return -ENODEV;
 
-	return 0;
+	ret = ghes_edac_register(ghes_dev);
+	if (ret)
+		put_device(ghes_dev);
+
+	return ret;
 }
 module_init(ghes_edac_init);
 
 static void __exit ghes_edac_exit(void)
 {
-	struct ghes *g, *g_tmp;
-
-	list_for_each_entry_safe(g, g_tmp, ghes_devs, elist) {
-		ghes_edac_unregister(g);
-	}
+	ghes_edac_unregister();
+	put_device(ghes_dev);
 }
 module_exit(ghes_edac_exit);
 

-- 
2.43.0


