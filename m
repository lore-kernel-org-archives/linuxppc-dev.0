Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F54E606A322
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 10:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OL7WyQq7
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgnr10M8Nz2yD3;
	Fri, 04 Dec 2026 21:32:33 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796351751;
	cv=none; b=lIeOaSEFPivORfi7tMcCznr638rZVjcrxuVRjEIyrVyS/jtgY4sIociNgrhtiLHKhDbHBWAU7/YGKl73Sict5mmg3o9oc/XxZiga1rO0Mb4z2vaN9NsUjuHxFhKnLDhNZgARU92QaTV8uy49PX27qwlOX02ZYUaUJF6R6cr2FmyX4853SYeOC0nk6zq8POf3FSu0V0iSg0k04vsuBOrbjCNBKnyNDf8/IlW/YZnc9aKOJzriw138A8CxPOxz8SwEJDw2Fnt3dNyGPuV6DE6A+BT5Jyf6XTpmB9f1b+kNsj7OTNUB2gzsx991sgysFluD3iVji9xnvrPkQPNNV2/06g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796351751; c=relaxed/relaxed;
	bh=VMSvcaWZ588mFrN3Z3tOP+znB5stkmTcrb84RaOms9E=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=BiRhfkVA2WUXN6llUIM3eoQRkq7Mv5UFxZ6xK4qGfSev8HNbb3cv4pN6o0SfL3vrsoOTIHpLaKdbWSYkW508b7PGfGP2nNuPUimInFE3ueHninxxFk2UhmrRXYof92S4/6EqYquGpXz7R39DWleAyPKF9PZDnocQxY2MPy205Cjh2oMzYsrQoVtqkxlIeXP3Gelfxkkpbp3BlkJxhBM/n8GDH/B4uEXJhMdQBkyijNSf2ozf86UxteDnRtP6PzeKIGspIbZoPqg//DknmvfEozHGFa6rPvO4IuqQp1SG2zl8374te40zB/dCK6kv04RnWhO1zYux5JNFTb0IbU2StA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com; dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OL7WyQq7; dkim-atps=neutral; spf=pass (client-ip=220.197.31.4; helo=m16.mail.163.com; envelope-from=hppiscas@163.com; receiver=lists.ozlabs.org) smtp.mailfrom=163.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OL7WyQq7;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=163.com (client-ip=220.197.31.4; helo=m16.mail.163.com; envelope-from=hppiscas@163.com; receiver=lists.ozlabs.org)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgbFw1NKfz2xmV
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 13:35:45 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=VM
	SvcaWZ588mFrN3Z3tOP+znB5stkmTcrb84RaOms9E=; b=OL7WyQq7p9UPojahUL
	rEvS62pC3rEeYNkygevtPDzZmIrX9BLFdm2Q7F5eYVZrG4n7b9yZD82IJ9ILTxFB
	oXKCEoPukvuZ9ZpMDERwYbh1/Jmtgt2NAGZgySjgcn1NTZ1IMO7bzZS63Ezi8Ehc
	Pmnr1uh529qQ5QIQXvByeEtLk=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3VyDbJhJr00m3MQ--.23147S2;
	Fri, 04 Dec 2026 10:35:08 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH] powerpc/booke: use IS_ENABLED(CONFIG_BOOKE_WDT) for WatchdogException
Date: Fri,  4 Dec 2026 10:35:05 +0800
Message-ID: <179635170533.74470.14039483594135636314@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wD3VyDbJhJr00m3MQ--.23147S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCr4xWFW7ZF13Kr13WrW7urg_yoWrZry8pr
	1vkF90yw10gF10va47tF1kXrWfGw4kJr12ga1kA395ZF1aqr9FqrnYyF9rXryqgrWrWa1F
	vFnYy34Iyw1fCwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRCJPtUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7Rwg6GsSJtwTkQAA34
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A modular Book E watchdog driver can enable watchdog interrupts, but the
exception vectors and kernel handler currently depend on the built-in
spelling of the driver option.

Include the matching exception handling for module configurations too.
Keep the vector, C handler and KVM dispatch guards consistent.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 609af38f8fc0 ("powerpc/booke64: Critical and machine check exception support")
Fixes: 6328e593c3df ("booke/bookehv: Add host crit-watchdog exception support")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The patch was prepared with Gemini and revised with Codex assistance
(Assisted-by: gpt 5).

Built the PowerPC watchdog exception paths with Clang 18.1.3 and
BOOKE_WDT=m. On 44x, traps.o and head_44x.o gained WatchdogException; on
85xx the change was visible in traps.o, kvm/booke.o and the preprocessed
head_85xx.s; on 64e it was visible in traps.o and exceptions-64e.o. It
was absent in those checks before the patch. No watchdog interrupt was
triggered.

 arch/powerpc/kernel/exceptions-64e.S | 2 +-
 arch/powerpc/kernel/head_44x.S       | 2 +-
 arch/powerpc/kernel/head_85xx.S      | 2 +-
 arch/powerpc/kernel/traps.c          | 2 +-
 arch/powerpc/kvm/booke.c             | 2 +-
 5 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/powerpc/kernel/exceptions-64e.S b/arch/powerpc/kernel/exceptions-64e.S
index 63f6b9f513a43c6c07078918af141bd9b55f19b8..4a47ad68e825a35a4f2cd1d1e5eecfcd6cb5358f 100644
--- a/arch/powerpc/kernel/exceptions-64e.S
+++ b/arch/powerpc/kernel/exceptions-64e.S
@@ -648,7 +648,7 @@ END_FTR_SECTION_IFSET(CPU_FTR_ALTIVEC)
 	bl	special_reg_save
 	CHECK_NAPPING();
 	addi	r3,r1,STACK_INT_FRAME_REGS
-#ifdef CONFIG_BOOKE_WDT
+#if IS_ENABLED(CONFIG_BOOKE_WDT)
 	bl	WatchdogException
 #else
 	bl	unknown_nmi_exception
diff --git a/arch/powerpc/kernel/head_44x.S b/arch/powerpc/kernel/head_44x.S
index 25642e802ed3da4397ce18537e828d0149bc0d69..3b3c4837bb74140fc010dbd5882a462252adab33 100644
--- a/arch/powerpc/kernel/head_44x.S
+++ b/arch/powerpc/kernel/head_44x.S
@@ -294,7 +294,7 @@ interrupt_base:
 
 	/* Watchdog Timer Interrupt */
 	/* TODO: Add watchdog support */
-#ifdef CONFIG_BOOKE_WDT
+#if IS_ENABLED(CONFIG_BOOKE_WDT)
 	CRITICAL_EXCEPTION(0x1020, WATCHDOG, WatchdogTimer, WatchdogException)
 #else
 	CRITICAL_EXCEPTION(0x1020, WATCHDOG, WatchdogTimer, unknown_exception)
diff --git a/arch/powerpc/kernel/head_85xx.S b/arch/powerpc/kernel/head_85xx.S
index 8867596d35adc8197f07bb04971c16aa8f6485a2..8e17c8642b2f549e58a0c0121b855e49b6ce44f7 100644
--- a/arch/powerpc/kernel/head_85xx.S
+++ b/arch/powerpc/kernel/head_85xx.S
@@ -404,7 +404,7 @@ interrupt_base:
 	EXCEPTION(0x3100, FIT, FixedIntervalTimer, unknown_exception)
 
 	/* Watchdog Timer Interrupt */
-#ifdef CONFIG_BOOKE_WDT
+#if IS_ENABLED(CONFIG_BOOKE_WDT)
 	CRITICAL_EXCEPTION(0x3200, WATCHDOG, WatchdogTimer, WatchdogException)
 #else
 	CRITICAL_EXCEPTION(0x3200, WATCHDOG, WatchdogTimer, unknown_exception)
diff --git a/arch/powerpc/kernel/traps.c b/arch/powerpc/kernel/traps.c
index 3a8f5416e3f6e1edbb654a763dc82060682549ae..bc780c7c198d8541a9fffc4158b142082dc3a71e 100644
--- a/arch/powerpc/kernel/traps.c
+++ b/arch/powerpc/kernel/traps.c
@@ -2240,7 +2240,7 @@ void __noreturn unrecoverable_exception(struct pt_regs *regs)
 		;
 }
 
-#ifdef CONFIG_BOOKE_WDT
+#if IS_ENABLED(CONFIG_BOOKE_WDT)
 DEFINE_INTERRUPT_HANDLER_NMI(WatchdogException)
 {
 	printk (KERN_EMERG "PowerPC Book-E Watchdog Exception\n");
diff --git a/arch/powerpc/kvm/booke.c b/arch/powerpc/kvm/booke.c
index bda86a076f7217e785c566d3f625fa41f86c650c..46cedbfe5268e5e62f91c1c6e2d923e29510061b 100644
--- a/arch/powerpc/kvm/booke.c
+++ b/arch/powerpc/kvm/booke.c
@@ -960,7 +960,7 @@ static void kvmppc_restart_interrupt(struct kvm_vcpu *vcpu,
 		break;
 	case BOOKE_INTERRUPT_WATCHDOG:
 		kvmppc_fill_pt_regs(&regs);
-#ifdef CONFIG_BOOKE_WDT
+#if IS_ENABLED(CONFIG_BOOKE_WDT)
 		WatchdogException(&regs);
 #else
 		unknown_exception(&regs);

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106


