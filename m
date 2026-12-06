Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BB68606A31F
	for <linuxppc-dev@archiver.kernel.org>; Sun,  6 Dec 2026 21:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ATHaCbxS
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjJYz6Qwrz2xKx;
	Mon, 07 Dec 2026 08:40:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:36::1"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796593239;
	cv=none; b=PvwuETmmbkujQKCoeV2BbmSExBgVUlMXE3an88ia53poNdyj/hq7GcSZZmOV/Gzem0E5JvmvwPKY1i7UzI5GLr8IeHgN7QnlUtV6ucZ+Pb4Rs/j+elTwMpOmYdg7igv9SW4dI8T1h/VGr4QFYzYgbtNb6y7AMUh41NNUuNLDAMEjWuddm5PiEpcJFiSxhXF76O3EN29wd/JtyfObrboOn7d2HfJ8YYVhgCM1FhfFS7qHIuZlJXW1QVVk4DAXEY5cV7JOZA65mA7/sR2ciadpgHttrjlpnL+EEACOTj/Q0tv9PDBPzuMSwqp1/83/LnarxZV8nR9Pmq5xx7KpM7Fh4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796593239; c=relaxed/relaxed;
	bh=QqzB/LG5Qllv8agq7GUHGoiLtzSf0CFVfMf4XuFiheA=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=O/q3JyCYMIO2dq+OgTfOoHSr07d+xcAuZ6//EeVqNQr1SU2w+VLWDuKHHiEhSZ1TFc3rmWDKvzJewND90d0Q38XJnDhtUFSmavkkAFcJnQ9AcQ6PBrZBVQsCVK12GCrnXuo1gembEuGOKiMwxVCh8PlMIv6b9/jvhTWQv/R7RJ8e+6xNlEx3zC7WcqRIaqSgwJubvEV+UZVo0SUDLTMJypBCKWvAJ3I8D4CPmXTiIf5Wo3CTUOVHrtptZPEoqqzBVcNZBiRyE1jeBjBZOpHfwVjn8iiCArJzn+INRtB8W2EZRFgjm0fRMHFf3Ce7/9tanMuBzPXBthi1zcu8fkwrkw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ATHaCbxS; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:36::1; helo=mail-dy2-x01.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ATHaCbxS;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:36::1; helo=mail-dy2-x01.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy2-x01.google.com (mail-dy2-x01.google.com [IPv6:2607:f8b0:4864:36::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjJYy71vbz2xBb
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 08:40:38 +1100 (AEDT)
Received: by mail-dy2-x01.google.com with SMTP id 5a478bee46e88-38753d0732aso1087181eec.1
        for <linuxppc-dev@lists.ozlabs.org>; Sun, 06 Dec 2026 13:40:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796593237; x=1797198037; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QqzB/LG5Qllv8agq7GUHGoiLtzSf0CFVfMf4XuFiheA=;
        b=ATHaCbxS1W6M0ZV6UigfhVk1Oommi0fz4tMJC4+KTvEc4BmBncbTme1l6teJs8roCr
         be1Fn3U63wzkzsB3dHAdFS9f8aXKPGz1vtwvpl5GxyvEGGKyKQ6ZD6YRiaaGlR+v/080
         s9nablU0FvHbvyYkP2BafWpmpGVg/8V4ipFjJgv5mBwXpmaALxEBb/2vCQlnkZrLkaK9
         +kLNIlWn79BoS8HUjHUag3TFLLlICsCOHvCqol9aZkkVZAF8SjzYN/heZRZ7ji8iY4L4
         Fnd4/4BRavJqbo5/l+WQv9PEPRluzuXehzdeZwnWxpFJmTWMyjlQXobiehucVx0HQ2zf
         txdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796593237; x=1797198037;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QqzB/LG5Qllv8agq7GUHGoiLtzSf0CFVfMf4XuFiheA=;
        b=mDxUijvu+xTeZWeZCFz565Vlb2znxMacGip0Ot7ru6T1zN1c3LHfvPvW9aBOxs5tH0
         4D/xPtGkhROVU2z0LVXMWYVRT/aw2NHhiSinssV04CBHXt65oJvkvBZ/4LtvfWjEkN6Y
         gsQRPVl0j3Rm/SgEG3Iy0F8beZR02Ksvogyx2UnS9BeQi4xMFfNo2DKUyVZmhMtMw4zR
         buN9wO3x331TEd1GchdQ1QG42uvROu3MuxH5iZGX2fxcahE/AfY8szaZdgt553dgUXgh
         qlCHqGBRQwGeiqcE8DyoQkl14DgWarShcQAOoRFv6otEz5KeKqcyMcxoWv5aUrBlqp2B
         yQBg==
X-Forwarded-Encrypted: i=1; AL+hErGA8tveR/7lWKqlp1/s4PhPDMiY03qPpJT9fv1pw7uhIxZVMxQNutw0ezYOYCxVSBVxT4LB4e8cFE9lia4=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/lSVd0+ubZiq9vIVwxeL6kIXzWvnO2gDrTBxhAnDa/zsRM5J8V
	exYiWeqFCN0YixVhLRh+2mK36FJBGS9rouCXQRyPlCoMDLy+KRGCS+jx
X-Gm-Gg: AZFdTZeGm3Os4wWMmT4RIEcpiVzV1/pEuKyvGsMPkL9qdxEnVGriXFyJooVEfj7KVYX
	nMv9oLS2mBOB7fgSsr1PyFrhYLVLC3fs/ypvU/c38hTXxOBja73UyOHEN/2ZjSaoPmj9+hcuiUD
	l7gj3hBmQDvIfSjQnqNEm5ruIMHyKiPirTPz77wsLISjhGcYx/Ib7CXot2xoZdoHjEmY4wCla4h
	tY+vF2GByn+pjFoUK0irmI9T+e0RpX+HbLpkzWR3BIzFADTQVezLx+AQxWGseNtAEjq0n5GDLqd
	8aOCkktaLeu/1/psLrQNMBK8w+hBa9+M/2ILoGk6NuhX5XRhUuRh59GKEbyUqdtQsF0854Lzpx0
	+RtI3wunZGAMJ1cR1x8J8dXlEjAYwDaydDWKsgZU0Ln8bHokn+ajZPa6lTnWwmvGN4AkmIuTGoe
	1etmy4QM484LIaEhw/iLEWalZWbI3s+O/kHlcRLz2+cBkOw0kC6mkbH67G27X27un3sU0XFLd0g
	590b+hsUOpy++gY1cDWFbDIMSOYh5ysaIRw5ELB5TECcy/uQgs9LrKw8Zcla4qciyUL50+NVqrv
	ZLTUlB8KhEeYNFbHkowrR7M3RMKJCIZqJuroV3RSv6OJz4wU/whGWzZnng8OPOccBnvgYnpObTB
	GUpfmzAkJ8bmluDJYvhm6alqsQm/z4oHGnU0xAxWY/0fMx3zcoxoIc2aRsShBLtIhYbc4lpmqWU
	oAFWTQjgnHExJPSxWHgIou
X-Received: by 2002:a05:7022:b1d5:10b0:1b5:88bc:820f with SMTP id a92af1059eb24-1b5d70cee21mr7456262c88.9.1796593236501;
        Sun, 06 Dec 2026 13:40:36 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6455949sm28903887c88.9.2026.12.06.13.40.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:40:36 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	=?UTF-8?q?Miquel=20Sabat=C3=A9=20Sol=C3=A0?= <mikisabate@gmail.com>,
	linuxppc-dev@lists.ozlabs.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Subject: [PATCH] powerpc: {include,lib}: replace GPLv2 license headers with SPDX-License-Identifier
Date: Sun,  6 Dec 2026 13:40:13 -0800
Message-ID: <20261206214031.196317-1-enelsonmoore@gmail.com>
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

Several files in arch/powerpc/{include,lib} contain GPLv2 boilerplate
text in their header comments. Replace this text with
SPDX-License-Identifier comments. Also take the opportunity to fix a
few formatting issues noticed while reviewing these changes, and remove
the (outdated) file path from the header of one file, which is bad form.

These changes were largely scripted.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 arch/powerpc/include/asm/edac.h        | 7 +++----
 arch/powerpc/include/asm/ehv_pic.h     | 5 +----
 arch/powerpc/include/asm/kgdb.h        | 8 +++-----
 arch/powerpc/include/asm/mpc52xx.h     | 5 +----
 arch/powerpc/include/asm/mpc52xx_psc.h | 8 +-------
 arch/powerpc/include/asm/rheap.h       | 8 ++------
 arch/powerpc/lib/rheap.c               | 7 +++----
 7 files changed, 14 insertions(+), 34 deletions(-)

diff --git a/arch/powerpc/include/asm/edac.h b/arch/powerpc/include/asm/edac.h
index 5571e23d253e..5a0a4c3883d7 100644
--- a/arch/powerpc/include/asm/edac.h
+++ b/arch/powerpc/include/asm/edac.h
@@ -1,13 +1,12 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
  * PPC EDAC common defs
  *
  * Author: Dave Jiang <djiang@mvista.com>
  *
- * 2007 (c) MontaVista Software, Inc. This file is licensed under
- * the terms of the GNU General Public License version 2. This program
- * is licensed "as is" without any warranty of any kind, whether express
- * or implied.
+ * 2007 (c) MontaVista Software, Inc.
  */
+
 #ifndef ASM_EDAC_H
 #define ASM_EDAC_H
 /*
diff --git a/arch/powerpc/include/asm/ehv_pic.h b/arch/powerpc/include/asm/ehv_pic.h
index dc7d48e3ea90..7a50bb424ced 100644
--- a/arch/powerpc/include/asm/ehv_pic.h
+++ b/arch/powerpc/include/asm/ehv_pic.h
@@ -1,11 +1,8 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
  * EHV_PIC private definitions and structure.
  *
  * Copyright 2008-2010 Freescale Semiconductor, Inc.
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2.  This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
  */
 #ifndef __EHV_PIC_H__
 #define __EHV_PIC_H__
diff --git a/arch/powerpc/include/asm/kgdb.h b/arch/powerpc/include/asm/kgdb.h
index ab5af235832d..efbf53da22f9 100644
--- a/arch/powerpc/include/asm/kgdb.h
+++ b/arch/powerpc/include/asm/kgdb.h
@@ -1,3 +1,4 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
  * The PowerPC (32/64) specific defines / externs for KGDB.  Based on
  * the previous 32bit and 64bit specific files, which had the following
@@ -8,15 +9,12 @@
  * PPC Mods (C) 2003 John Whitney (john.whitney@timesys.com)
  * PPC Mods (C) 1998 Michael Tesch (tesch@cs.wisc.edu)
  *
- *
  * Copyright (C) 1995 David S. Miller (davem@caip.rutgers.edu)
  * Author: Tom Rini <trini@kernel.crashing.org>
  *
- * 2006 (c) MontaVista Software, Inc. This file is licensed under
- * the terms of the GNU General Public License version 2. This program
- * is licensed "as is" without any warranty of any kind, whether express
- * or implied.
+ * 2006 (c) MontaVista Software, Inc.
  */
+
 #ifdef __KERNEL__
 #ifndef __POWERPC_KGDB_H__
 #define __POWERPC_KGDB_H__
diff --git a/arch/powerpc/include/asm/mpc52xx.h b/arch/powerpc/include/asm/mpc52xx.h
index d7ffbd06797d..896e1e178403 100644
--- a/arch/powerpc/include/asm/mpc52xx.h
+++ b/arch/powerpc/include/asm/mpc52xx.h
@@ -1,13 +1,10 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
  * Prototypes, etc. for the Freescale MPC52xx embedded cpu chips
  * May need to be cleaned as the port goes on ...
  *
  * Copyright (C) 2004-2005 Sylvain Munaut <tnt@246tNt.com>
  * Copyright (C) 2003 MontaVista, Software, Inc.
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2. This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
  */
 
 #ifndef __ASM_POWERPC_MPC52xx_H__
diff --git a/arch/powerpc/include/asm/mpc52xx_psc.h b/arch/powerpc/include/asm/mpc52xx_psc.h
index ec995b289280..2753430d4195 100644
--- a/arch/powerpc/include/asm/mpc52xx_psc.h
+++ b/arch/powerpc/include/asm/mpc52xx_psc.h
@@ -1,11 +1,9 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
- * include/asm-ppc/mpc52xx_psc.h
- *
  * Definitions of consts/structs to drive the Freescale MPC52xx OnChip
  * PSCs. Theses are shared between multiple drivers since a PSC can be
  * UART, AC97, IR, I2S, ... So this header is in asm-ppc.
  *
- *
  * Maintainer : Sylvain Munaut <tnt@246tNt.com>
  *
  * Based/Extracted from some header of the 2.4 originally written by
@@ -13,10 +11,6 @@
  *
  * Copyright (C) 2004 Sylvain Munaut <tnt@246tNt.com>
  * Copyright (C) 2003 MontaVista, Software, Inc.
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2. This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
  */
 
 #ifndef __ASM_MPC52xx_PSC_H__
diff --git a/arch/powerpc/include/asm/rheap.h b/arch/powerpc/include/asm/rheap.h
index 8e83703d6736..f4b64d46fd25 100644
--- a/arch/powerpc/include/asm/rheap.h
+++ b/arch/powerpc/include/asm/rheap.h
@@ -1,14 +1,10 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
- * include/asm-ppc/rheap.h
- *
  * Header file for the implementation of a remote heap.
  *
  * Author: Pantelis Antoniou <panto@intracom.gr>
  *
- * 2004 (c) INTRACOM S.A. Greece. This file is licensed under
- * the terms of the GNU General Public License version 2. This program
- * is licensed "as is" without any warranty of any kind, whether express
- * or implied.
+ * 2004 (c) INTRACOM S.A. Greece.
  */
 
 #ifndef __ASM_PPC_RHEAP_H__
diff --git a/arch/powerpc/lib/rheap.c b/arch/powerpc/lib/rheap.c
index d6d72719801b..92a32a3528c8 100644
--- a/arch/powerpc/lib/rheap.c
+++ b/arch/powerpc/lib/rheap.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * A Remote Heap.  Remote means that we don't touch the memory that the
  * heap points to. Normal heap implementations use the memory they manage
@@ -7,11 +8,9 @@
  *
  * Author: Pantelis Antoniou <panto@intracom.gr>
  *
- * 2004 (c) INTRACOM S.A. Greece. This file is licensed under
- * the terms of the GNU General Public License version 2. This program
- * is licensed "as is" without any warranty of any kind, whether express
- * or implied.
+ * 2004 (c) INTRACOM S.A. Greece.
  */
+
 #include <linux/types.h>
 #include <linux/errno.h>
 #include <linux/kernel.h>
-- 
2.43.0


