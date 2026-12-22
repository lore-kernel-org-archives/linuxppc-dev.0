Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DE96606A681
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 23:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=eTj03lsO
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jv9hJ1hS3z2xLf;
	Wed, 23 Dec 2026 10:05:20 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::629"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797980720;
	cv=none; b=iltfySZGpx1nV3PMsQgYTqj13EMtR0/Jmw3MMV60IBkgmkgVeA1TwsiD8LyXl7o8yVzu0GR6fYXqmn/OzEuzoa28B0rxbbPgg0MTYvGOJDm39AZNJy1Q23Kq+oa4PWaco7f40+kPBvIGt6MWJtmgy8MSYnJ+4FTJTo/d5DbiohsMFgq3zB5o+l6UCKdnZHUoWwRV49z9h4ABYqr7D/dXwQWOmEyfvzKD0ODVN+SSAuOT1XaYUGTRGGbLPxqJB+46wa8vzG9HzfgdueYwFVpAGYlf3T294ulKc/FHt3J/OGY9qOTI8ujHA5EpkUqMMIbCLFbXhxV2FwCXvwfCuEgvVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797980720; c=relaxed/relaxed;
	bh=ezQKII7i+L7wyxOFUAYOC05/OhVw7LMNQj0kzCJJrGE=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=BzXRGpM4UJ/JXIREo6zTI8Gz5hZN2ihAoi6vXO9Zxr8deutb3YXVdM+MErUmmUFCaPrXo0i63eg2byWdpkigW5mQRpMcNmbpaYh2ut6FmZhG24aurnl7ENH2vsqhmeuJb83nXuo2pspkGWKnE5DnDTAR88BkhwSjrTAqvcSNuPv/2CGC04MRSf674bukZM9s7FP5H7maB5DfkCTttW+XoiDu8H9k0978AunYJ5Ap6h5Jh5r3mKt3QX9fVyrhdsUTOm3W/aS9j0gkuao7jmY84hgAj2eV6pXCQ8B5T50SkrFbqpREpgrTtMTa/eOczpP5HN0cx4FI7VI9KOJ9JvWvcQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au; dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=eTj03lsO; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::629; helo=mail-pl1-x629.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org) smtp.mailfrom=tle.id.au
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=eTj03lsO;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=tle.id.au (client-ip=2607:f8b0:4864:20::629; helo=mail-pl1-x629.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org)
Received: from mail-pl1-x629.google.com (mail-pl1-x629.google.com [IPv6:2607:f8b0:4864:20::629])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jv9hH3nTlz2xGw
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 10:05:19 +1100 (AEDT)
Received: by mail-pl1-x629.google.com with SMTP id d9443c01a7336-2f7309e15a4so11310975ad.3
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 15:05:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797980717; x=1798585517; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ezQKII7i+L7wyxOFUAYOC05/OhVw7LMNQj0kzCJJrGE=;
        b=eTj03lsOoRGgv16CtHLHMlwqfXlxO8655Ll+XMkJIca/8RJpKWqbhHVwd8AJ61YWwQ
         XUZZJ1msErmLGbli5v+atb57dqbBhHjOOvlzS2rkMslX1xx94Z7YdF/6hnbk1wGb4yhN
         S4e1VG+U4qXIkZrEnsphVs/b61EAYQT65zkbeBq9q7pyrw2eHUE/+H1qIAE1xzGA8GAM
         cayH0UiZHxjCZaEEe+5XB4/CYhcsSr1IrQdesu9S+Bg/FQkWp8s0lbbYwHDSo8WJhiTk
         mwMomDH14HroVZl7I7L6lnBSbZL1/WU32xU1DaevKa87FcozMVkqWfxfmX8PftsJmjEx
         QQ+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980717; x=1798585517;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ezQKII7i+L7wyxOFUAYOC05/OhVw7LMNQj0kzCJJrGE=;
        b=vEkdyzxkul+rKNXNJQH6hT2UXvzjNSHZmzLAVF24Gv8p59W/76XBts2ujK50JPcVHg
         O9TcfK9M7gVuQgHVapjc1l58Vv695d6hl76t1zI1bndHvHofGAbqYFnI17rvIakQMlIA
         lXtKh7nAwRgQvQIZ2EPL61CSDGjXKwO1S64q50yVVaBvDF0WLX7FwdhzsvJZRSBPLQjG
         lCs1yV+rJmIiuyrjL2Wrbf8QH/Cn6CmeD7uQTonux5OvXgDxZgVFx1IIbdA+vkTC1ia/
         TTf+vHZHZsZrgGzklqbWt4drx6YR4wyHOcPBAQUFPCDgnuFnxkAKOH12WUwMI2bGXdaz
         7kKw==
X-Gm-Message-State: AB4q+uFlnBlVIU9kXRz5bDdcDbcBV4aT4DpcKvhHzNlDo4wVY329xfYP
	8U9cYU/rCgD+yaRjO0HXibOxeFsYwH+vTJc3D/tQ/R/Tb1X2v8dC/oVQ7HoCx1TvbGy86RFtJRk
	zg9GkHbxMFA==
X-Gm-Gg: AZFdTZcCbw+K8iBmwSEb+2ETin1a3Dr4hcM7/jjvxnOY0ObEW+bGjRPlbfkg7Vog/aD
	ad50W5GmeKunKkQgUnuHYXTHVkF9muQzIbX5YMWiyW+3400qWwSmqjMz/NZuGgJm8CUNrJ3FPTl
	Rqa6t1t5btRL4W4hi0FMA+XsQflkjaMfyJ9FgSLFzoR2CvoExm+bX5Wvi6w+FEiGeUQ3TO5RoNc
	O1b9pUtauOJxa0dwf3QzMPmLGud2qiRAtyXdLlKssnJ0fYawf04emMrbBVGJl+YEzUBXWzbEgFD
	ffafVILzjv36rywdor4rcbYppB0SnGyAfX4aP+7zM7hECoD14LVuCXPHbt6L47jpmmy/Gle/g0P
	kjWl7VZA0X9GE3XqPzyQC4ZMFDJ3egaUBiLQbVZf17Ue5Tfqud21PwvRkkAkqYNNYeIFMZK5riI
	U9ukKxQrGKHLEX0ov4WgJxsPCO2XjYzK/gLE5Fvjb1Ke6G9RHcY9xg1gQcYHf7SiCB/ptUksRuS
	fwb5oLXZ4PZ1W0iYncT9wQPir/rRTqHeJIOmfdOU6P9eqNEs59YFUNVr+u1XeZhFVh6YEJ/Tw1u
	+hGDcFsTE9ZsKK2kw+JMzLVMSLb2NShfsedj5159bjgQjUP6ODHAgiPLNRh3gnNeTsW8YrQnfdK
	SM6i/N/1M+XdAv4+VJClOLRQw5xBjpi91avhZswcve/B7a/auvRFQoIesPurctpndw8uDdnL6o4
	dFfOs/xIBVez9GX2Y=
X-Received: by 2002:a17:903:98d:b0:2f7:1a51:56cf with SMTP id d9443c01a7336-2f7722ffedemr34541885ad.18.1797980717621;
        Tue, 22 Dec 2026 15:05:17 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-a4e5-8a22-4475-4a35.sta.dodo.net.au. [2403:4800:34cf:9200:a4e5:8a22:4475:4a35])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm79063215ad.19.2026.12.22.15.05.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 15:05:17 -0800 (PST)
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
Subject: [PATCH 4/6] powerpc/swsusp: Copy the image back in real mode under radix
Date: Wed, 23 Dec 2026 10:04:43 +1100
Message-ID: <20261222230445.35663-5-8@tle.id.au>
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

swsusp_arch_resume() copies the pages of the image to their places
with the MMU on, using the linear mapping of the kernel that loaded
the image. That mapping is not always complete. KFENCE keeps guard
pages and freed objects unmapped, and the image has contents for those
pages too. Each write to one faults:

  BUG: KFENCE: invalid write in copy_page_loop+0x4/0x1c
  BUG: KFENCE: out-of-bounds write in copy_page_loop+0x4/0x1c
  BUG: KFENCE: use-after-free write in copy_page_loop+0x4/0x1c

One resume of a 4 CPU QEMU pseries guest gave 274 of these under TCG
and 260 under KVM. KFENCE handles each by reporting it and mapping the
page, which means taking a stack trace, printing and allocating in the
middle of the copy, in a kernel whose memory is partly its own and
partly the image's. The page tables in use are themselves among the
pages being overwritten.

Under radix, switch to real mode for the copy loop and the cache flush
after it: both MSR[IR] and MSR[DR] off, by way of rfid, and on again
the same way. Every address used in between, and the code itself, is
in the linear mapping, and real mode ignores the top bits of those, so
between the two switches nothing depends on a page table.

Turning translation back on does depend on one: it uses the page
tables the image has just put in place, through the process table the
loading kernel registered. That works because the kernel that loads
the image is the kernel in the image, booted the same way, with its
tables in the same places. The code assumed as much before this
patch. The generic code checks that the two are the same version and
build; nothing checks where things are.

MSR[RI] has to be clear while SRR0 and SRR1 are loaded for each rfid.
It is left clear from the first one until MSR is restored from the
save area, further down. In between, the paca, the stacks and the
kernel data that a machine check or system reset handler uses are being
overwritten, and after the copy they are the image's while the
registers are not yet. Such an interrupt cannot be handled safely, and
with RI clear it is treated as unrecoverable instead of being returned
from. Under hash nothing changes here: MSR is not touched and RI stays
set, as before.

SRR0 and SRR1 are not part of the image. After the resume they hold
what the loading kernel left in them, which with this patch is what
the rfid used. Call srr_regs_clobbered() so that the resumed kernel
does not trust them.

Hash is left as it is: a hash guest cannot reach all of its memory in
real mode, and hash is not tested.

With the whole series there were no KFENCE reports during the resume:
see the cover letter for the runs. Taking the image still trips KFENCE
about 300 times (invalid, out-of-bounds and use-after-free reads in
copy_data_pages), because kernel_page_present() is a stub on powerpc.
That is a separate problem, not addressed here.
Signed-off-by: Trung Lê <8@tle.id.au>
---
 arch/powerpc/kernel/swsusp_64.c    |  7 ++++
 arch/powerpc/kernel/swsusp_asm64.S | 62 ++++++++++++++++++++++++++++++
 2 files changed, 69 insertions(+)

diff --git a/arch/powerpc/kernel/swsusp_64.c b/arch/powerpc/kernel/swsusp_64.c
index c569e11b69f1..562ea7e51f55 100644
--- a/arch/powerpc/kernel/swsusp_64.c
+++ b/arch/powerpc/kernel/swsusp_64.c
@@ -13,11 +13,18 @@
 #include <linux/nmi.h>
 #include <asm/mmu.h>
 #include <asm/tlbflush.h>
+#include <asm/interrupt.h>
 
 void do_after_copyback(void);
 
 void do_after_copyback(void)
 {
+	/*
+	 * SRR0/1 are not part of the image: they hold what the kernel that
+	 * loaded it left there.
+	 */
+	srr_regs_clobbered();
+
 #ifdef CONFIG_PPC_BOOK3S_64
 	/* Drop the translations of the kernel that loaded the image */
 	if (radix_enabled()) {
diff --git a/arch/powerpc/kernel/swsusp_asm64.S b/arch/powerpc/kernel/swsusp_asm64.S
index 68a7aaef2933..a9d7646799b5 100644
--- a/arch/powerpc/kernel/swsusp_asm64.S
+++ b/arch/powerpc/kernel/swsusp_asm64.S
@@ -12,6 +12,9 @@
 #include <asm/thread_info.h>
 #include <asm/ppc_asm.h>
 #include <asm/asm-offsets.h>
+#ifdef CONFIG_PPC_BOOK3S_64
+#include <asm/exception-64s.h>
+#endif
 #include <asm/feature-fixups.h>
 #include <asm/firmware.h>
 #include <asm/mmu.h>
@@ -147,6 +150,44 @@ END_FTR_SECTION_IFSET(CPU_FTR_ALTIVEC)
 	cmpdi	r12,0
 	beq-	nothing_to_copy
 	li	r15,PAGE_SIZE>>3
+
+#ifdef CONFIG_PPC_BOOK3S_64
+	/*
+	 * Copy in real mode. The pages being written include the page tables
+	 * in use, and pages of the linear mapping may be unmapped on purpose
+	 * (KFENCE), so with translation on the loop can fault, in a kernel
+	 * whose memory is half old and half new. Every address used from
+	 * here until translation is switched back on is in the linear
+	 * mapping, and real mode ignores the top bits of those.
+	 *
+	 * Radix only: a hash guest cannot reach all of its memory in real
+	 * mode.
+	 *
+	 * MSR[RI] is cleared here and stays clear until MSR is restored
+	 * from the save area below. A machine check or system reset taken
+	 * in between would run on a paca, stacks and kernel data that are
+	 * being overwritten, or that are the image's already while the
+	 * registers are not, and must not be taken for recoverable.
+	 *
+	 * Under hash MSR is not touched here and RI stays set, as before.
+	 */
+BEGIN_MMU_FTR_SECTION
+	mfmsr	r9
+	li	r0,MSR_RI
+	andc	r7,r9,r0
+	mtmsrd	r7,1			/* SRR0/1 are about to be used */
+	li	r0,(MSR_IR | MSR_DR)
+	andc	r8,r7,r0
+	bcl	20,31,$+4
+10:	mflr	r10
+	addi	r10,r10,(11f - 10b)
+	mtspr	SPRN_SRR0,r10
+	mtspr	SPRN_SRR1,r8
+	RFI_TO_KERNEL
+	b	.
+11:
+END_MMU_FTR_SECTION_IFSET(MMU_FTR_TYPE_RADIX)
+#endif
 copyloop:
 	ld	r13,pbe_address(r12)
 	ld	r14,pbe_orig_address(r12)
@@ -180,6 +221,27 @@ nothing_to_copy:
 
 	sync
 
+	/*
+	 * Translation on, whether or not it was switched off above, and
+	 * MSR[RI] still clear. Until do_after_copyback() the TLB is still
+	 * that of the loading kernel.
+	 */
+BEGIN_MMU_FTR_SECTION
+	mfmsr	r9
+	li	r0,MSR_RI
+	andc	r7,r9,r0
+	mtmsrd	r7,1
+	ori	r7,r7,(MSR_IR | MSR_DR)
+	bcl	20,31,$+4
+12:	mflr	r10
+	addi	r10,r10,(13f - 12b)
+	mtspr	SPRN_SRR0,r10
+	mtspr	SPRN_SRR1,r7
+	RFI_TO_KERNEL
+	b	.
+13:
+END_MMU_FTR_SECTION_IFSET(MMU_FTR_TYPE_RADIX)
+
 	/* The old-format tlbie is for hash, and traps in a guest */
 BEGIN_MMU_FTR_SECTION
 BEGIN_FW_FTR_SECTION_NESTED(96)
-- 
2.56.1


