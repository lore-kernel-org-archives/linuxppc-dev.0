Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D65606A31F
	for <linuxppc-dev@archiver.kernel.org>; Sun,  6 Dec 2026 21:36:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHwOyns8
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjJSg5Hr9z2xKx;
	Mon, 07 Dec 2026 08:36:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:36::7"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796592963;
	cv=none; b=h2G2q6iIapU8rZKmBzn5mMrKseZ7T3cGRbcuDR1JrhSkLLZ4VSXxLAHXd6flsF72nZDZ+RhqI5awyXlXWzixAvwl1y4bRSKfj3t6hKHHx5cXWJdXdgMpju6O8L7PlLVuw/oMj2BipI3L3cGuetYgYun9oeEkGL/VSvbw16YmHgtM48S0/CzBGdOUG0jDCABXxWIuschHsl8JIuBfhF1oWtWPsQ6obBYe27nUyr28JIyIYGAL5l6tYyjqqAXlm7xWbmL1XshxFi8DPnR++zpMyLbayZAYLzBNbptsQi/1zdXvb0Maxh4yHATwe7t8c07M4bItIEsK/KLtiEzrukI53g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796592963; c=relaxed/relaxed;
	bh=jFKXXmj/zMJT76Qna7k8NPrntdoZftUDTayxxe4XDQs=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=N3OUPA+/Y7TpjJYghHtldaZcZ44Dk1WtPuLVIWHtNzwkET4yeU+QqKzTobWrKTyLB6q+qOFi/KGyEsJX5ADmnelVz86nmVuQf0xBJVzeV+LsRCYIE2tg2hk0L1HDbX09DtctwHqE/SPRDD9Ilmi1KWacDhIoQI6AbbC2T+2O3p9uj0dgW/XK/tQt/8JkkQjGQU6Cmx7ZlXxm66sP+cP5HWNm3pKI16wTnIPCbBSleYjqUgMLt3iENQty3iXDS3RFDvPbcdgQ57AvVlQFMCGROJ+PQXj6qYM088QueKfTiquo9gpW2s36uH6Um/Q1gUqFG74ykFyF0EvcqCeIUv07MA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHwOyns8; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:36::7; helo=mail-dy2-x07.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHwOyns8;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:36::7; helo=mail-dy2-x07.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy2-x07.google.com (mail-dy2-x07.google.com [IPv6:2607:f8b0:4864:36::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjJSf2gjCz2x9N
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 08:36:01 +1100 (AEDT)
Received: by mail-dy2-x07.google.com with SMTP id 5a478bee46e88-38991f2f4a4so248303eec.1
        for <linuxppc-dev@lists.ozlabs.org>; Sun, 06 Dec 2026 13:36:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796592959; x=1797197759; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jFKXXmj/zMJT76Qna7k8NPrntdoZftUDTayxxe4XDQs=;
        b=bHwOyns8vvagM0Be53uRXYfZ00xXVMJQCkaGB5pNH4TwTWUUDPec8NI+q0JpvOD9/9
         0oSMSj20PEq4v24rezTovG234hxahRIKeB7w8RZkBW5JKcw4PvuIkvNHvi2ikG+v7GMd
         FWb/NLUhpI31vuuRMJ26p15sPtEKCg1HX+wIzn2dlKpIhCn0D88dWbJqoKV+pqLdRh9Z
         UHr9oL+q/aAFgN79BcNrhER3p9W8pUFD9qsovcqdtYdRaQFlKJhKTwfpfIE3SNuY8cLt
         4lcosLiKP/HmaZLeWMyM7LaGmiJ5miJKdsFGWaSt4iF0c09hJcveRZJu1CTbV2Ls8ODZ
         GhzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592959; x=1797197759;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jFKXXmj/zMJT76Qna7k8NPrntdoZftUDTayxxe4XDQs=;
        b=eBYCzb3Uvy/1YKzZQYRjUrp6i6l8ElnYLbLKqP9pHf+8g9Vadti1NFyrp6VmfZaP7d
         WiW9wNCfMxzv0GgvTpevPDar2C5YGrX6XHGUTsx3JAIsr187KIkZBDubIazE5ajWp474
         nZryycIVxtMnIfKEyiaxiJT9qAlZ50CfAHOprzJFnwt37Qp7JUNjn4zqpD61HjoB0uXt
         m/Osren9d6HUCRb5iE9TKlsZWi067uN2bvSLm6ZzGYjA5VX6gDTc5AxriHI0WhXW2/OV
         Oadk8rjvvMtW98WSWxez1+Js0Mn/v+8qJJ3tGnNqDgrIKJpfRlF9+4AAx4MBIY16clnK
         jQ2A==
X-Forwarded-Encrypted: i=1; AL+hErFbzqMCL/ji8AiZnVelQQR4HnghAWGD+I66vF+TxztRC7VO1KLrJ7bIVJIvDSP5t5UsZlab9eWNwMS4Vk0=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+kGr31VOjAl/fqxyJZSZ32th3NJk2BjcSRWV/uzfkhso7fiP73
	HRLLNFunDtH1GFs7Amlon/Kk03Ka36UOYTNd7m2CmJy3TpT+BhDXAmsJ
X-Gm-Gg: AZFdTZduTexAHOqhmF1HbMFEkTj7+cIM8NSAQuEMNaNm2/+NKS1O5E7PbXlYBtvNbgy
	zBVmvBt/FpiLj+8yKS5PZD/2jqEbPwNm9d2jTrCqKGtvGbUiMTEMrl874B3HS+Kk99xR5LfgUvy
	a5dudbABHvV4/NCyE7lZRI6oJGCVA39GMGtoBrrQ4EWlDNo2PDAP1TPLiJArYx26J8oBdI510F+
	x3t5uGPYa8NS8tp9WA+jZQv3IzN/mfKhJoRMyZTzhVYkq8hvXEL91OHJwdDmkWQCvjeb617/GK3
	5MoqgAFSNYIwluwrtQudONtSqipHk/m6pnYLY7d1sQ4V6N9YDOnsGkdq+L5ZosWehQhZHM6lU6H
	qAo+NHkbC+Xgax48amZ/Irwv3DrTYjZjZwaRwdWHd8ScHe1zBgnEjtI8HbCc/f3C4L+vrvM4B3d
	Cq4v1mhF5xJxw35pfL0ar/gqW2f63plmM7+CBewgsS8789+6ffxD3sseaYtSzyS8pEJWUzWb00m
	7VjydOIu8hBh1F8yHVYWR8P1rYWvRgF71/h7MoYG2ZVyRbkBfS9nwS95lzgu7nedyB/lDqla8GI
	6va9j8EjD1UNP9zgjEj80jx1sEWJr0+l9i/DY1VVcZsXTAGpBfpBOAqfIVJxwT+8ccZH0Fm3kGU
	zXB4qgTVXbMFTUlck+HfLo30ZTeSJlw5uMKzw9xFzdPqfl9wlBrWhMJMqMoaOC/8AW5+5MV+tZm
	z/yrgAymcNDNfRcCdZ8no=
X-Received: by 2002:a05:693c:41d3:20b0:387:2e08:8085 with SMTP id 5a478bee46e88-387521f255bmr9816118eec.31.1796592958824;
        Sun, 06 Dec 2026 13:35:58 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm57637062eec.18.2026.12.06.13.35.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:35:58 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Anatolij Gustschin <agust@denx.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Scott Wood <oss@buserror.net>
Subject: [PATCH] powerpc: platforms: replace GPLv2 license headers with SPDX-License-Identifier
Date: Sun,  6 Dec 2026 13:35:02 -0800
Message-ID: <20261206213532.181433-1-enelsonmoore@gmail.com>
X-Mailer: git-send-email 2.43.0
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
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Many files in arch/powerpc/platforms contain GPLv2 boilerplate text in
their header comments. Replace this text with SPDX-License-Identifier
comments. Also take the opportunity to fix a few formatting issues
noticed while reviewing these changes, and remove the file path from
the header of one file, which is bad form.

These changes were largely scripted.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 arch/powerpc/platforms/52xx/efika.c              | 5 +----
 arch/powerpc/platforms/52xx/mpc52xx_common.c     | 7 +------
 arch/powerpc/platforms/52xx/mpc52xx_pci.c        | 5 +----
 arch/powerpc/platforms/52xx/mpc52xx_pic.c        | 7 +------
 arch/powerpc/platforms/85xx/ksi8560.c            | 7 ++-----
 arch/powerpc/platforms/85xx/p1022_ds.c           | 5 +----
 arch/powerpc/platforms/85xx/p1022_rdk.c          | 5 +----
 arch/powerpc/platforms/8xx/ep88xc.c              | 5 +----
 arch/powerpc/platforms/8xx/mpc86xads.h           | 5 ++---
 arch/powerpc/platforms/8xx/mpc86xads_setup.c     | 8 ++------
 arch/powerpc/platforms/8xx/mpc885ads.h           | 5 ++---
 arch/powerpc/platforms/8xx/mpc885ads_setup.c     | 5 +----
 arch/powerpc/platforms/8xx/mpc8xx.h              | 5 +----
 arch/powerpc/platforms/8xx/tqm8xx_setup.c        | 5 +----
 arch/powerpc/platforms/embedded6xx/linkstation.c | 5 +----
 arch/powerpc/platforms/embedded6xx/ls_uart.c     | 6 ++----
 arch/powerpc/platforms/embedded6xx/mpc10x.h      | 7 +++----
 arch/powerpc/platforms/embedded6xx/storcenter.c  | 5 +----
 18 files changed, 25 insertions(+), 77 deletions(-)

diff --git a/arch/powerpc/platforms/52xx/efika.c b/arch/powerpc/platforms/52xx/efika.c
index a7172f9ebaad..9494b7801c61 100644
--- a/arch/powerpc/platforms/52xx/efika.c
+++ b/arch/powerpc/platforms/52xx/efika.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Efika 5K2 platform code
  * Some code really inspired from the lite5200b platform.
  *
  * Copyright (C) 2006 bplan GmbH
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2. This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
  */
 
 #include <linux/init.h>
diff --git a/arch/powerpc/platforms/52xx/mpc52xx_common.c b/arch/powerpc/platforms/52xx/mpc52xx_common.c
index 253421ffb4e5..7844e91c70e6 100644
--- a/arch/powerpc/platforms/52xx/mpc52xx_common.c
+++ b/arch/powerpc/platforms/52xx/mpc52xx_common.c
@@ -1,13 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
- *
  * Utility functions for the Freescale MPC52xx.
  *
  * Copyright (C) 2006 Sylvain Munaut <tnt@246tNt.com>
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2. This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
- *
  */
 
 #undef DEBUG
diff --git a/arch/powerpc/platforms/52xx/mpc52xx_pci.c b/arch/powerpc/platforms/52xx/mpc52xx_pci.c
index 0ca4401ba781..c4cdb0fc594c 100644
--- a/arch/powerpc/platforms/52xx/mpc52xx_pci.c
+++ b/arch/powerpc/platforms/52xx/mpc52xx_pci.c
@@ -1,13 +1,10 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * PCI code for the Freescale MPC52xx embedded CPU.
  *
  * Copyright (C) 2006 Secret Lab Technologies Ltd.
  *                        Grant Likely <grant.likely@secretlab.ca>
  * Copyright (C) 2004 Sylvain Munaut <tnt@246tNt.com>
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2. This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
  */
 
 #undef DEBUG
diff --git a/arch/powerpc/platforms/52xx/mpc52xx_pic.c b/arch/powerpc/platforms/52xx/mpc52xx_pic.c
index eb6a4e745c08..f81d8ef77d8b 100644
--- a/arch/powerpc/platforms/52xx/mpc52xx_pic.c
+++ b/arch/powerpc/platforms/52xx/mpc52xx_pic.c
@@ -1,5 +1,5 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
- *
  * Programmable Interrupt Controller functions for the Freescale MPC52xx.
  *
  * Copyright (C) 2008 Secret Lab Technologies Ltd.
@@ -9,11 +9,6 @@
  *
  * Based on the code from the 2.4 kernel by
  * Dale Farnsworth <dfarnsworth@mvista.com> and Kent Borg.
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2. This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
- *
  */
 
 /*
diff --git a/arch/powerpc/platforms/85xx/ksi8560.c b/arch/powerpc/platforms/85xx/ksi8560.c
index 1b6326a4b0f2..58dd8fe88194 100644
--- a/arch/powerpc/platforms/85xx/ksi8560.c
+++ b/arch/powerpc/platforms/85xx/ksi8560.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Board setup routines for the Emerson KSI8560
  *
@@ -5,11 +6,7 @@
  *
  * Based on mpc85xx_ads.c maintained by Kumar Gala
  *
- * 2008 (c) MontaVista, Software, Inc.  This file is licensed under
- * the terms of the GNU General Public License version 2.  This program
- * is licensed "as is" without any warranty of any kind, whether express
- * or implied.
- *
+ * 2008 (c) MontaVista, Software, Inc.
  */
 
 #include <linux/stddef.h>
diff --git a/arch/powerpc/platforms/85xx/p1022_ds.c b/arch/powerpc/platforms/85xx/p1022_ds.c
index adc3a2ee1415..0cb3450d315b 100644
--- a/arch/powerpc/platforms/85xx/p1022_ds.c
+++ b/arch/powerpc/platforms/85xx/p1022_ds.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * P1022DS board specific routines
  *
@@ -10,10 +11,6 @@
  * This file is taken from the Freescale P1022DS BSP, with modifications:
  * 2) No AMP support
  * 3) No PCI endpoint support
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2.  This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
  */
 
 #include <linux/fsl/guts.h>
diff --git a/arch/powerpc/platforms/85xx/p1022_rdk.c b/arch/powerpc/platforms/85xx/p1022_rdk.c
index 6198299d95b1..135df86af54f 100644
--- a/arch/powerpc/platforms/85xx/p1022_rdk.c
+++ b/arch/powerpc/platforms/85xx/p1022_rdk.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * P1022 RDK board specific routines
  *
@@ -6,10 +7,6 @@
  * Author: Timur Tabi <timur@freescale.com>
  *
  * Based on p1022_ds.c
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2.  This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
  */
 
 #include <linux/fsl/guts.h>
diff --git a/arch/powerpc/platforms/8xx/ep88xc.c b/arch/powerpc/platforms/8xx/ep88xc.c
index fc276a29d67f..d91c66bd1259 100644
--- a/arch/powerpc/platforms/8xx/ep88xc.c
+++ b/arch/powerpc/platforms/8xx/ep88xc.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Platform setup for the Embedded Planet EP88xC board
  *
  * Author: Scott Wood <scottwood@freescale.com>
  * Copyright 2007 Freescale Semiconductor, Inc.
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2. This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
  */
 
 #include <linux/init.h>
diff --git a/arch/powerpc/platforms/8xx/mpc86xads.h b/arch/powerpc/platforms/8xx/mpc86xads.h
index 17b1fe75e0b2..81fc6395f167 100644
--- a/arch/powerpc/platforms/8xx/mpc86xads.h
+++ b/arch/powerpc/platforms/8xx/mpc86xads.h
@@ -1,3 +1,4 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
  * A collection of structures, addresses, and values associated with
  * the Freescale MPC86xADS board.
@@ -6,9 +7,7 @@
  * Author: MontaVista Software, Inc.
  *         source@mvista.com
  *
- * 2005 (c) MontaVista Software, Inc.  This file is licensed under the
- * terms of the GNU General Public License version 2.  This program is licensed
- * "as is" without any warranty of any kind, whether express or implied.
+ * 2005 (c) MontaVista Software, Inc.
  */
 
 #ifdef __KERNEL__
diff --git a/arch/powerpc/platforms/8xx/mpc86xads_setup.c b/arch/powerpc/platforms/8xx/mpc86xads_setup.c
index e4192c0a3c0c..b54c8f458c05 100644
--- a/arch/powerpc/platforms/8xx/mpc86xads_setup.c
+++ b/arch/powerpc/platforms/8xx/mpc86xads_setup.c
@@ -1,5 +1,5 @@
-/*arch/powerpc/platforms/8xx/mpc86xads_setup.c
- *
+// SPDX-License-Identifier: GPL-2.0-only
+/*
  * Platform setup for the Freescale mpc86xads board
  *
  * Vitaly Bordug <vbordug@ru.mvista.com>
@@ -8,10 +8,6 @@
  *
  * Heavily modified by Scott Wood <scottwood@freescale.com>
  * Copyright 2007 Freescale Semiconductor, Inc.
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2. This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
  */
 
 #include <linux/init.h>
diff --git a/arch/powerpc/platforms/8xx/mpc885ads.h b/arch/powerpc/platforms/8xx/mpc885ads.h
index 19412f76fa3b..fdc2003ad810 100644
--- a/arch/powerpc/platforms/8xx/mpc885ads.h
+++ b/arch/powerpc/platforms/8xx/mpc885ads.h
@@ -1,3 +1,4 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
  * A collection of structures, addresses, and values associated with
  * the Freescale MPC885ADS board.
@@ -6,9 +7,7 @@
  * Author: MontaVista Software, Inc.
  *         source@mvista.com
  *
- * 2005 (c) MontaVista Software, Inc.  This file is licensed under the
- * terms of the GNU General Public License version 2.  This program is licensed
- * "as is" without any warranty of any kind, whether express or implied.
+ * 2005 (c) MontaVista Software, Inc.
  */
 
 #ifdef __KERNEL__
diff --git a/arch/powerpc/platforms/8xx/mpc885ads_setup.c b/arch/powerpc/platforms/8xx/mpc885ads_setup.c
index 2d899be746eb..cdfd6325800a 100644
--- a/arch/powerpc/platforms/8xx/mpc885ads_setup.c
+++ b/arch/powerpc/platforms/8xx/mpc885ads_setup.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Platform setup for the Freescale mpc885ads board
  *
@@ -7,10 +8,6 @@
  *
  * Heavily modified by Scott Wood <scottwood@freescale.com>
  * Copyright 2007 Freescale Semiconductor, Inc.
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2. This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
  */
 
 #include <linux/init.h>
diff --git a/arch/powerpc/platforms/8xx/mpc8xx.h b/arch/powerpc/platforms/8xx/mpc8xx.h
index 79fae3324866..2d8f246db9b2 100644
--- a/arch/powerpc/platforms/8xx/mpc8xx.h
+++ b/arch/powerpc/platforms/8xx/mpc8xx.h
@@ -1,12 +1,9 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
  * Prototypes, etc. for the Freescale MPC8xx embedded cpu chips
  * May need to be cleaned as the port goes on ...
  *
  * Copyright (C) 2008 Jochen Friedrich <jochen@scram.de>
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2. This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
  */
 #ifndef __MPC8xx_H
 #define __MPC8xx_H
diff --git a/arch/powerpc/platforms/8xx/tqm8xx_setup.c b/arch/powerpc/platforms/8xx/tqm8xx_setup.c
index d97a7910c594..a86e0a12f2cb 100644
--- a/arch/powerpc/platforms/8xx/tqm8xx_setup.c
+++ b/arch/powerpc/platforms/8xx/tqm8xx_setup.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Platform setup for the MPC8xx based boards from TQM.
  *
@@ -11,10 +12,6 @@
  *
  * Heavily modified by Scott Wood <scottwood@freescale.com>
  * Copyright 2007 Freescale Semiconductor, Inc.
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2. This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
  */
 
 #include <linux/init.h>
diff --git a/arch/powerpc/platforms/embedded6xx/linkstation.c b/arch/powerpc/platforms/embedded6xx/linkstation.c
index 4012f206ec63..f56eb5066ee6 100644
--- a/arch/powerpc/platforms/embedded6xx/linkstation.c
+++ b/arch/powerpc/platforms/embedded6xx/linkstation.c
@@ -1,13 +1,10 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Board setup routines for the Buffalo Linkstation / Kurobox Platform.
  *
  * Copyright (C) 2006 G. Liakhovetski (g.liakhovetski@gmx.de)
  *
  * Based on sandpoint.c by Mark A. Greer
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2.  This program is licensed "as is" without any warranty of
- * any kind, whether express or implied.
  */
 
 #include <linux/kernel.h>
diff --git a/arch/powerpc/platforms/embedded6xx/ls_uart.c b/arch/powerpc/platforms/embedded6xx/ls_uart.c
index 6c1dbf8ae718..db6ec3add396 100644
--- a/arch/powerpc/platforms/embedded6xx/ls_uart.c
+++ b/arch/powerpc/platforms/embedded6xx/ls_uart.c
@@ -1,14 +1,12 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * AVR power-management chip interface for the Buffalo Linkstation /
  * Kurobox Platform.
  *
  * Author: 2006 (c) G. Liakhovetski
  *	 g.liakhovetski@gmx.de
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2.  This program is licensed "as is" without any warranty of
- * any kind, whether express or implied.
  */
+
 #include <linux/workqueue.h>
 #include <linux/string.h>
 #include <linux/delay.h>
diff --git a/arch/powerpc/platforms/embedded6xx/mpc10x.h b/arch/powerpc/platforms/embedded6xx/mpc10x.h
index ebc258fa4858..e2179edd038d 100644
--- a/arch/powerpc/platforms/embedded6xx/mpc10x.h
+++ b/arch/powerpc/platforms/embedded6xx/mpc10x.h
@@ -1,3 +1,4 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
  * Common routines for the Motorola SPS MPC106/8240/107 Host bridge/Mem
  * ctlr/EPIC/etc.
@@ -5,11 +6,9 @@
  * Author: Mark A. Greer
  *         mgreer@mvista.com
  *
- * 2001 (c) MontaVista, Software, Inc.  This file is licensed under
- * the terms of the GNU General Public License version 2.  This program
- * is licensed "as is" without any warranty of any kind, whether express
- * or implied.
+ * 2001 (c) MontaVista, Software, Inc.
  */
+
 #ifndef __PPC_KERNEL_MPC10X_H
 #define __PPC_KERNEL_MPC10X_H
 
diff --git a/arch/powerpc/platforms/embedded6xx/storcenter.c b/arch/powerpc/platforms/embedded6xx/storcenter.c
index e49880e8dab8..d069c7401134 100644
--- a/arch/powerpc/platforms/embedded6xx/storcenter.c
+++ b/arch/powerpc/platforms/embedded6xx/storcenter.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Board setup routines for the storcenter
  *
@@ -5,10 +6,6 @@
  * Copyright 2007 Andy Wilcox, Jon Loeliger
  *
  * Based on linkstation.c by G. Liakhovetski
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2.  This program is licensed "as is" without any warranty of
- * any kind, whether express or implied.
  */
 
 #include <linux/kernel.h>
-- 
2.43.0


