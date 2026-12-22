Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D528E606A33B
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 23:05:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=ftf9pFc9
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jv9h045Wqz3c9b;
	Wed, 23 Dec 2026 10:05:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::629"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797980704;
	cv=none; b=NE+Hkfn8qjPtzqfVIVvybFGaAyEz/FkOtJ04PZTbxBZQIRO4GCeKSqcBmTJ/JS3PclXw33MK/YxPcYb58JnS9cm8RVNFs1B8MLZePX61YrOhQy4HtxI9idVr55SEaBtPGojoZsQGqFxDkZIq+VkzRbLQzYbY8bF0GzvICQc4HSNj4c+a8jKVw2tS647IEdQL2Ny20dqsjEhasiwF+LjLWI+IVLbuPbqMUvGHMcriGxQOA5JjY7xgEBADbhHWLGqhFjz/1S1po1MZ4yjx6aP2jij2OPfEfaUIElKm7UA9Ho5ooa/jBnJ535L3qjtZ6E4ccOwZxNt/7m/wxFXG2XJ8QQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797980704; c=relaxed/relaxed;
	bh=Uu3B7mT5BN61ZamvuzGyLg4zdLJWrvFXwbUb8SqxmT0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=O+iO6iL5ZBeeyFbsBy0n028iFeslfsSz1vWqxw00DfGy6QP3+HSxhj3mV+hlIm9x2OMfUBaXuxD2x8Bv5qv6hDH0y0ThfOjGqPKCIBHLrhTCP/tRg3/Y7jTRra+FOxMfIYqvIN3ViDzdJReW4SnF774WXfHyoqtRtj6P63dsLsbXTTcQlyG+LRdpxBUi9AndoowXsT4bBoYHjOXo/CHBpTAa0hQfL/Nju68vh4nGXyQ4lu3mTNNGHt+sI9G0XJb8iHPFGhyFr6nAYSIynP94QfnHqIrO9zkW4OGjjSCzS8I3Td4PypBOgDU28rYK//SrunffnG1fwQkvbDnNspyHiA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au; dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=ftf9pFc9; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::629; helo=mail-pl1-x629.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org) smtp.mailfrom=tle.id.au
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=ftf9pFc9;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=tle.id.au (client-ip=2607:f8b0:4864:20::629; helo=mail-pl1-x629.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org)
Received: from mail-pl1-x629.google.com (mail-pl1-x629.google.com [IPv6:2607:f8b0:4864:20::629])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jv9gz5f0Wz30RN
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 10:05:03 +1100 (AEDT)
Received: by mail-pl1-x629.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso9313145ad.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 15:05:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797980702; x=1798585502; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Uu3B7mT5BN61ZamvuzGyLg4zdLJWrvFXwbUb8SqxmT0=;
        b=ftf9pFc9TGwqXo7R1bb+OhYh3D7OT6h9ohApEaN/z2hzw4v2GsMR85IXTISSwUxfNH
         9WrjYmrWUkdhGF/q05+Ow57fY2dHpEivF7rl24RhWsV59D3GC3y4O1BErrNaBwM8d4co
         n05QtPg2FUCCHDBfmdt4K4yKUDZvRUnw/HE6QunDzAZLVedTUt2B2/+dwCiWRjWmlX7R
         T0wFq9RtoNWTx+JbPdeH+F+pEJTCdeA7DeQE/jLuClWA75oGHfIA0OyWV88T6jFIHkHb
         4iPoixdJ4ou7n/VxHz0UpBba5vsxF5xvPSVchyX7QSMgSSID2n3GlHIzTpaxCgy92Y+q
         rfuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980702; x=1798585502;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uu3B7mT5BN61ZamvuzGyLg4zdLJWrvFXwbUb8SqxmT0=;
        b=MCpIPqO7lv+S7Zd1SllF5+KhMn2w1Z1ftf5hMGZwd2JLCJqbbxk5bPvYBqgd7ytXgh
         SG+x5DOY7PqvZEdmYJyROGncv7YSPrgkG9NjfINHPi4FBMLJdA/7RhxFti524TNdh8Q4
         lPmSgSuy9d2cMy61VCyviq0IsuJpgUuL6SLqhr4PZzFGwFBaLNPv/RgKQud/GiTucYXD
         1wpX9RFyRiloW3zpMYo94L8Ykkw1Y9zNUMa+bayUOBrP3phlmoDfYgSWPEboAWEZ2c/a
         9tiApQVhwnrhL18NQ/w9oofQ+dm8fZ8O2VqcCukAHTXUdOIOHZJxYoBrkUQNrTaZplvn
         9zPA==
X-Gm-Message-State: AB4q+uGBBNWADJgf7xgoBys9mo9AusnnugzXW682U/aNhJsUN5e+ObdX
	vscn34Ybg2qLFzfcHIBqz+csxfgYRWHIBmcnSAv4I7hwrnPAEIhUP8qhzTJPJryGjQmXpa+IKEJ
	0aF16dl4aBw==
X-Gm-Gg: AZFdTZfZdTdWpo0ByOX8MyJ/Xuja9r12Ze/yiO+pCbnrHCoVSzyh07JAdZXS92IVDui
	ovuS48BJV9oonPr4USSN/fNI4y4UM253DMjLxOl1ItjZvLtO/3bZejw7/WLyFYRGHNCh/8CbAAI
	dwvEDVyecvGJmtuhVPez3YbHLkCv9Ca0qP5Qxz/KOOoKpLEWm90tBDr37QPtg5w7h/PSCkdo4/o
	JFwZphY2pYUKKL7QktxrPeEctCYJAMFsjklfnRYIASss6IipV6+TS8rfOY2E3K7lwmvs8MVvDnU
	6a8s0abrHKzl9XJnZcxc0uP3pkvEcZ4zptfwYfIYsuEHXR44DuCQFIxojyhz4yB5gL09DZ4K4Pm
	4W9C/MEMzjJ54oeQ0IjJQxKZ+lcu74OMfUwD/QLgsSbz1dJxXpbBpEOp7qY0tdwRwc8USE8S4hb
	zXMtMSirRt6ci+ZEcZLCO4gOrxxEupQf8Pey7OGpG84t2jININqlu4TAYIY/8MW0qDGLVsivEDn
	KMmV8EhuDh0gtc8RqBQnpy8j32BMUBHeem0+pRi4ZZG518iQ/ghQY2MBZFcV5H9MNaaXh98OnPq
	JLQwBGQZ+dyWZGmzxTzKgMmadvckDumqC/TF8hbWabvPVDIRRe5qlOGO9Kjw9ZteS/rdX5Y8sIg
	hzkKfJFOihFKRVpqJ8QzTNJg3BUwyE8PNXxAX7sPLaFp4aPdxZpFF9lQ9iYId/QWOoXAHhkwJCd
	Js29V7nXQMwNXKb0g=
X-Received: by 2002:a17:903:98f:b0:2f4:984d:5757 with SMTP id d9443c01a7336-2f7720fd402mr33557545ad.2.1797980701692;
        Tue, 22 Dec 2026 15:05:01 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-a4e5-8a22-4475-4a35.sta.dodo.net.au. [2403:4800:34cf:9200:a4e5:8a22:4475:4a35])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm79063215ad.19.2026.12.22.15.04.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 15:05:01 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Laurent Dufour <ldufour@linux.ibm.com>,
	Nathan Lynch <nathanl@linux.ibm.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 1/6] powerpc/swsusp: Don't run hash MMU flushes on resume under radix
Date: Wed, 23 Dec 2026 10:04:40 +1100
Message-ID: <20261222230445.35663-2-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222230445.35663-1-8@tle.id.au>
References: <20261222230445.35663-1-8@tle.id.au>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

After copying the image back, swsusp_arch_resume() flushes the TLB with
the tlbia macro and then calls slb_flush_and_restore_bolted(). Both are
for the hash MMU.

tlbia expands to a loop of old-format tlbie instructions. A radix
pseries guest under QEMU's TCG takes a program check on the first one:

  Oops: Exception in kernel mode, sig: 4 [#1]
  NIP [c0000000001538d4] nothing_to_copy+0x38/0x108
  LR [c00000000033d690] resume_target_kernel+0x190/0x230

slb_flush_and_restore_bolted() has no business running under radix
either, where there is no SLB.

Keep tlbia for hash on bare metal only. Move the rest to
do_after_copyback() and choose there: tlbiel_all() under radix, the SLB
flush under hash.

Under KVM HV on a POWER9 the same guest executes the loop without
trapping, and stops at the next problem. The loop does nothing useful
for it there either.

What hash executes on bare metal is unchanged. A hash guest no longer
executes the tlbie, but I do not expect it to resume: hash is not
tested at all, in a guest or on bare metal.

With this patch the guest under TCG gets as far as the one under KVM,
to the next problem, which a later patch deals with.

Signed-off-by: Trung Lê <8@tle.id.au>
---
 arch/powerpc/kernel/swsusp_64.c    |  9 +++++++++
 arch/powerpc/kernel/swsusp_asm64.S | 10 +++++++---
 2 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/arch/powerpc/kernel/swsusp_64.c b/arch/powerpc/kernel/swsusp_64.c
index 50fa8fc9ef95..6cbeea748d3b 100644
--- a/arch/powerpc/kernel/swsusp_64.c
+++ b/arch/powerpc/kernel/swsusp_64.c
@@ -10,11 +10,20 @@
 #include <linux/sched.h>
 #include <linux/interrupt.h>
 #include <linux/nmi.h>
+#include <asm/mmu.h>
+#include <asm/tlbflush.h>
 
 void do_after_copyback(void);
 
 void do_after_copyback(void)
 {
+#ifdef CONFIG_PPC_BOOK3S_64
+	/* Drop the translations of the kernel that loaded the image */
+	if (radix_enabled())
+		tlbiel_all();
+	else
+		slb_flush_and_restore_bolted();
+#endif
 	iommu_restore();
 	touch_softlockup_watchdog();
 	mb();
diff --git a/arch/powerpc/kernel/swsusp_asm64.S b/arch/powerpc/kernel/swsusp_asm64.S
index d977cc44a6ce..68a7aaef2933 100644
--- a/arch/powerpc/kernel/swsusp_asm64.S
+++ b/arch/powerpc/kernel/swsusp_asm64.S
@@ -13,6 +13,8 @@
 #include <asm/ppc_asm.h>
 #include <asm/asm-offsets.h>
 #include <asm/feature-fixups.h>
+#include <asm/firmware.h>
+#include <asm/mmu.h>
 
 /*
  * Structure for storing CPU registers on the save area.
@@ -178,7 +180,12 @@ nothing_to_copy:
 
 	sync
 
+	/* The old-format tlbie is for hash, and traps in a guest */
+BEGIN_MMU_FTR_SECTION
+BEGIN_FW_FTR_SECTION_NESTED(96)
 	tlbia
+END_FW_FTR_SECTION_NESTED(FW_FEATURE_LPAR, 0, 96)
+END_MMU_FTR_SECTION_IFCLR(MMU_FTR_TYPE_RADIX)
 #endif
 
 	LOAD_REG_ADDR(r11, swsusp_save_area)
@@ -253,9 +260,6 @@ END_FW_FTR_SECTION_IFCLR(FW_FEATURE_LPAR)
 	sync
 
 	addi	r1,r1,-128
-#ifdef CONFIG_PPC_BOOK3S_64
-	bl	slb_flush_and_restore_bolted
-#endif
 	bl	do_after_copyback
 	addi	r1,r1,128
 
-- 
2.56.1


