Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32E9E606A320
	for <linuxppc-dev@archiver.kernel.org>; Thu, 24 Dec 2026 20:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qdPMraNW
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jwLkC3HbPz30Tf;
	Fri, 25 Dec 2026 07:56:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::429"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798145763;
	cv=none; b=B5N6h+ThKQBHtyFPfFX4nm591hJ/9NVDUxaVO9bufl9sSdEoZyZPcFLhDS7zcU8KAb2yoxIEakv3xzNn7UumazEQzB+edU/+sNshIhpPad4vOsDnCdrz1E5QcaqjnSEbXf8bxN7GPIzMEx6/nj+I/p8mNl7zDrgNQv3sM/DVReAru7VBAWZlowvGdKd7LgXaVIWHeAzp1bRbeIT/BT74hR4EweeceYk/7wx7O7E+gnSrmNF6XbGeGSY/D60Hs4ou3IXPIz208Y0g1qG5xDwjs9LJHA7gCpAxO2EriKybASap7g93iwoHBPevtZHFnPD5SKAkPfTMgjV/TgmUMfm6Mw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798145763; c=relaxed/relaxed;
	bh=XJGvGOh1BM3IVflvvNJ8uokldNsvO66clg5ui8wj35M=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=YgUoel76y+mLeVsTzxUFyadG/UN5eMXKeyf7zOaISnLdV7u3b5GgYNZRNGQAH5fr+BlpMcGbPAZLit3sA7UOiua3vBVJtQqz9uLWQymrxYzmpRFts2mXsyd3MJOCpeRRLYxhwoycmwsf7pvIE2I/eIeLbZNBxDINFg2MxxpYKEzxB28xqD8rgWF5Fr1fC2/CcxexZ3CxO2VIqVmjxt7af0yK6de9gtoq014OQcl7d1bh8aVDCpN5qvnmRgHZz6JKv9t4p1pvuLRVtnqugN7wBHCq4eHWMxfTmpTLivTiuAn2OHBhPdy8GYM7kSG3wHkDLQQQgIatI2mGsSdA4i21Ag==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qdPMraNW; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qdPMraNW;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com [IPv6:2a00:1450:4864:20::429])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jwLkB0hpxz30Pp
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 25 Dec 2026 07:56:01 +1100 (AEDT)
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so519132f8f.1
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 24 Dec 2026 12:56:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798145757; x=1798750557; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XJGvGOh1BM3IVflvvNJ8uokldNsvO66clg5ui8wj35M=;
        b=qdPMraNWxIFSVuUaMGZtQrjVFYPDK+MdLHsi5cQZYIERq6Q/gIjKcFVdfY1AyBOdaq
         ds0KvQW+10U947Ncpuq42rUQnEHRmDbRo8plctiKcXsS8SWjVjbyPCi9xXFBnLcVQhIU
         CGaTyVDG4VzYbYTUDC5KYxZaPiVSZoEUns8ashjJqCko2EThi4gLAYb0EW6wNF9IT/Yh
         eZMIjbRNZX/X7f/gkyNyqCDHe9La3f4ktCYkRtautoyX6AGYUeSeZZ4bng01LPp85/gs
         LbcUllynNPLQ7SYoayj8cPTna4AKVaxcJjYY4u9W2zgKdtXtq6Je1NiRrKiSJgoFARSi
         UiyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145757; x=1798750557;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XJGvGOh1BM3IVflvvNJ8uokldNsvO66clg5ui8wj35M=;
        b=aHq/FxhiT4SO5yO3jOymEj9lwVkz9lIjvarKIo3EJzQSMm6w/5Ccd5VHluFAwKtjvh
         p3d9ODbL6jMNanxhy3yv+KpjfPM/btBXYcoUFaIItXoomuvp+5fSYujDTKNG/WD2HA2m
         g3Y92rf1vDqkED0Mg7EWzLom6zWD80YNP6BjigoBz+HEYwo5MzpcAzZ5E64zNjeyL4mn
         bSxZrfL4WiCQJVuQ8UM/ZXEwq0g8sN0uMLLVvCAjRN44kwDC21HnaCOqCO/Ef8mKWJDr
         bRo0tu9Q+is7wsh1AnUNU0eXXspCcBjwcc9elreFSZxcIHONQcNhgxJKw70p8cmm0fJZ
         ZQCw==
X-Forwarded-Encrypted: i=1; AL+hErGCT0YG1dOKCSYdKqtt3gtOPuQJyQCSh7vD7ZfQa1UwwEa/GoT1vTmbinLCUU41eaVKp5BZ80rneyRJ3ts=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFDlm/ly6DJZB1W11SXAutQgKQA1i5o27E1n2tP/7TTiE8yg152
	vZxB7YecooQrD78400JSWhZwBS79/ORTFYw6mExSQZKiGp5Lg0oPFv/1
X-Gm-Gg: AZFdTZcItR53fXD+0mouSVbWAGsVFaDZnyeZ94XH0FeUwgOBWHm0oAEeCCDVBmFotfz
	LzgCR1yCdNabGLJPue+h0B3V6dYQSBSY4yYODzGt51+iX8zU2DU8Trg0K9VVJDtSuDR0myq87n0
	NP/gCYzarXcSGs1LTqqTg0Ge8hY8NJE55IPTLj3t3NKIX2MCcY9R8KvhFZZIPHMBTrkD7bR9Zbm
	PRMEQhcQrNiYyk7RHT2x5NKXG7OoblOd3eVCB1fYFGiK9QVr0DfZb/jWUV4skzYUcQ3CN9+MV1f
	UKsUtCVUf+Iug8B2IraI0/jx94z/GinicCPzvMfbsd8FZyfJ6h9rdrXcmd7emskioDYaW8lfi1W
	jX2+W+9zNJxp5PeKGfHyi0o3p+LCwR5VSSlOqLTSmZGOP2k3VwgBN43RkR+SWsS9FDrDjwcXmJJ
	X4Ijdjl9B4x9b9VN2UujZI77ksyPsUn9+YW9EwGbslLT66B2Qv5SxXHBjnTDN+PczI8TvbfvAsb
	TsJE2XkMLMdSwN+b3hjSKQv/8arx46uJWxKX9/3Zp7wAw+1Bp4GZ8a3T4b7Xm5IFTmw36j0ImN3
	RMx56mE16DSvhFjh8eMdweFtnFcu8touHpod64pj+y96OmHJ8Wdc4pyilhfCLf70GrzJxGl6p3t
	S5hdvrjuVX3wVu0frs5RO3kJlgf+LkHSwhLookrEdMCJWAIZgiB7YU7R4iigZ2gVdHqPSlD5edh
	iptaxwr7hvxalbWk8UIAjSEHS7A6btFUBqKrT0Gm4IFqRz1Abib2Stx5OCC06HJuY20VCnV1s2v
	a8=
X-Received: by 2002:adf:f384:0:b0:4ef:8dee:8ae5 with SMTP id ffacd0b85a97d-4f00deeded2mr13796762f8f.40.1798145756828;
        Thu, 24 Dec 2026 12:55:56 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm19283151f8f.15.2026.12.24.12.55.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 12:55:56 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Anatolij Gustschin <agust@denx.de>,
	David Howells <dhowells@redhat.com>,
	Scott Wood <oss@buserror.net>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/4] powerpc: Use cmpwi, cmplwi and cmpw instead of 3-argument forms
Date: Thu, 24 Dec 2026 21:55:50 +0100
Message-ID: <20261224205552.40369-3-pepe.schlehofer@gmail.com>
In-Reply-To: <20261224205552.40369-1-pepe.schlehofer@gmail.com>
References: <20261224205552.40369-1-pepe.schlehofer@gmail.com>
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The LLVM assembler does not accept cmpi, cmpli and cmp with three
arguments:

  arch/powerpc/kernel/head_85xx.S:909:9: error: invalid operand for instruction
   cmpi 0,%r5,0
          ^

Use cmpwi, cmplwi and cmpw in the six places that are left, like commit
fef071be57dc ("powerpc/dcr: Use cmplwi instead of 3-argument cmpli") did.
With GNU as, the object files do not change.

Cc: stable@vger.kernel.org # 6.1.x
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/kernel/head_85xx.S              | 2 +-
 arch/powerpc/kernel/head_8xx.S               | 2 +-
 arch/powerpc/kvm/booke_interrupts.S          | 4 ++--
 arch/powerpc/platforms/52xx/lite5200_sleep.S | 2 +-
 arch/powerpc/platforms/52xx/mpc52xx_sleep.S  | 2 +-
 5 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/powerpc/kernel/head_85xx.S b/arch/powerpc/kernel/head_85xx.S
index 8e17c8642..029f1d868 100644
--- a/arch/powerpc/kernel/head_85xx.S
+++ b/arch/powerpc/kernel/head_85xx.S
@@ -906,7 +906,7 @@ _GLOBAL(__setup_ehv_ivors)
 _GLOBAL(__giveup_spe)
 	addi	r3,r3,THREAD		/* want THREAD of task */
 	lwz	r5,PT_REGS(r3)
-	cmpi	0,r5,0
+	cmpwi	r5,0
 	SAVE_32EVRS(0, r4, r3, THREAD_EVR0)
 	evxor	evr6, evr6, evr6	/* clear out evr6 */
 	evmwumiaa evr6, evr6, evr6	/* evr6 <- ACC = 0 * 0 + ACC */
diff --git a/arch/powerpc/kernel/head_8xx.S b/arch/powerpc/kernel/head_8xx.S
index 393e19ee1..93b065be2 100644
--- a/arch/powerpc/kernel/head_8xx.S
+++ b/arch/powerpc/kernel/head_8xx.S
@@ -397,7 +397,7 @@ FixupDAR:/* Entry point for dcbx workaround. */
 	mfspr	r10, SPRN_SRR0
 	mtspr	SPRN_MD_EPN, r10
 	rlwinm	r11, r10, 16, 0xfff8
-	cmpli	cr1, r11, TASK_SIZE@h
+	cmplwi	cr1, r11, TASK_SIZE@h
 	mfspr	r11, SPRN_M_TWB	/* Get level 1 table */
 	blt+	cr1, 3f
 
diff --git a/arch/powerpc/kvm/booke_interrupts.S b/arch/powerpc/kvm/booke_interrupts.S
index 205545d82..ec468ff05 100644
--- a/arch/powerpc/kvm/booke_interrupts.S
+++ b/arch/powerpc/kvm/booke_interrupts.S
@@ -515,7 +515,7 @@ KVM_HANDLER_END /*Always keep this in end*/
 
 #ifdef CONFIG_SPE
 _GLOBAL(kvmppc_save_guest_spe)
-	cmpi	0,r3,0
+	cmpwi	r3,0
 	beqlr-
 	SAVE_32EVRS(0, r4, r3, VCPU_EVR)
 	evxor   evr6, evr6, evr6
@@ -525,7 +525,7 @@ _GLOBAL(kvmppc_save_guest_spe)
 	blr
 
 _GLOBAL(kvmppc_load_guest_spe)
-	cmpi	0,r3,0
+	cmpwi	r3,0
 	beqlr-
 	li      r4,VCPU_ACC
 	evlddx  evr6,r4,r3
diff --git a/arch/powerpc/platforms/52xx/lite5200_sleep.S b/arch/powerpc/platforms/52xx/lite5200_sleep.S
index 0ec2522ee..d6d3e871e 100644
--- a/arch/powerpc/platforms/52xx/lite5200_sleep.S
+++ b/arch/powerpc/platforms/52xx/lite5200_sleep.S
@@ -187,7 +187,7 @@ SYM_FUNC_START_LOCAL(udelay)
 	add	r12, r13, r12 /* end */
     1:
 	mftb	r13	/* current */
-	cmp	cr0, r13, r12
+	cmpw	cr0, r13, r12
 	blt	1b
 	blr
 SYM_FUNC_END(udelay)
diff --git a/arch/powerpc/platforms/52xx/mpc52xx_sleep.S b/arch/powerpc/platforms/52xx/mpc52xx_sleep.S
index a66eb311b..c87f0ec51 100644
--- a/arch/powerpc/platforms/52xx/mpc52xx_sleep.S
+++ b/arch/powerpc/platforms/52xx/mpc52xx_sleep.S
@@ -31,7 +31,7 @@ mpc52xx_deep_sleep: /* args r3-r6: SRAM, SDRAM regs, CDM regs, INTR regs */
 
 	/* wait for it to happen */
 1:
-	cmpi	cr0, r10, 1
+	cmpwi	cr0, r10, 1
 	bne	cr0, 1b
 
 	/* lock icache */
-- 
2.54.0 (Apple Git-157)


