Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0322D60A262B
	for <linuxppc-dev@archiver.kernel.org>; Fri, 25 Dec 2026 00:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JEatMamz
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jwS6c5BQ8z30V2;
	Fri, 25 Dec 2026 11:59:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::332"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798160344;
	cv=none; b=l6gwxkJqAqmEZ+bkHdbCo/tvg8AcItCxcbVc+EnQtLTEj/clqTfFVhKGRo4AvlGFU0a1bsmWgie1Edp/mLA5eUYYm8/IS8RAe85SQLDd6F7eGsiGauFeVhZdF6XFbmJ+M4i016DhgNW/IXeZQ0++ob7/gbixVHx7Tnx9vE5gljMQf5+y+KdvUFuguzGwjs0oOKhRu1TugZA9vfu7/Pt/B0+zu9je01b2BtHDyZr99TFAh/Cvbk+1l1wUrjE3gYdM4CTj/7l5QgtDhwl+goo1AtEz5nQ1R/pZU+/OdTHGRxxVDh8Ouw7tfsLEloUU3Rv5eTB/5kgvVzI9iXW0BlXZfA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798160344; c=relaxed/relaxed;
	bh=XJGvGOh1BM3IVflvvNJ8uokldNsvO66clg5ui8wj35M=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=NUD5oBzkru7QlEbewGeTk9NQ4NPesSIPfksW7g+b6Lb3a50Fpc4p5S1ZINt5NWp4SEPF04DjQ0LDrxqAsZjptLr8R4RFDaIXn+uqJ3ZN05egmaNQNwJQkqRB9KC06R4Vl1Jvrb/9AUX9GoMLUTeISFg0fywimzb8X8Ae600o+ma+FiiGVHAqCVjfnBYdVXyKXF1qGCtwO2bbr1ecuY1EZf5v1eK3i/stJSg8OlL0Z7AyRzDeDME5GUYUkn7cHc0ylJ80qYCTERvI1f0Sj97HPV9P3kzkmSqUeHwsEwiUXRHQy8PlQ0CfxtXyTEfBC0/KLp/9A/sE2etS4S9Kf+adVw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JEatMamz; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JEatMamz;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com [IPv6:2a00:1450:4864:20::332])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jwS6Z33cRz2yTH
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 25 Dec 2026 11:59:01 +1100 (AEDT)
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso29850505e9.0
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 24 Dec 2026 16:59:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798160338; x=1798765138; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XJGvGOh1BM3IVflvvNJ8uokldNsvO66clg5ui8wj35M=;
        b=JEatMamzCuc87qKvOHCmiD+wU2wFxRMEv84HiSaOXoAsGis6kbUMQuXC12Gtlzgvhk
         H+dM5K1cLGOjSJwL9f1p9Dml25EKwsalccVcRiVx3GSHaAmfnmzRVeuCqxe7HS4TXYbI
         Fbyp2bOQ/phG6ynvVGYZqEYnIbEHIzbRy6E5lgJDQ135fSRIq3DGTKMt2oSV2JPl0C/R
         YNOxSn17pwBDBr+z5IDRyc+0vWKoAczU8C1EDpWJFDEJZM4J3ZpvlVHe825cNXLaDfEi
         c8AQA33i5o0oYIwtYMSf7pgk3fjSMmADDoZOqGrcplVS+e4+cvmeZk9y8dRKchWtiwTs
         Ujuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798160338; x=1798765138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XJGvGOh1BM3IVflvvNJ8uokldNsvO66clg5ui8wj35M=;
        b=as381ir6VvxyxKZ544mZU84qcvuYFn7E1ePklUplNnV4SwpnkiT7Hqldt7BsIjXKgk
         k/Og82WKY3iMGox4ftwgXMyTLNg3ZGX9c5aY4A8ENUDisZ2lhk3CLdXTEZdxHvs2tvm3
         YUK8A3o3GnHlLOobmuuH9CR0cGMI/NUN7jejH2jDb1aDxoUgCVD5rLOxthRmQ6Tl7DGW
         Wbc1/BosdKRr2cobsB1J74uY4cEt5MyaU8EkuoET1FyiNF+siGTJSvudFMsRlou4aQz1
         1kQkh0yK7F4xGvLYqRAP7gqxj8k35SjXQSwhF8U6VovpUOqSgRff9a3J0rNmcSm9nSwY
         xHIg==
X-Forwarded-Encrypted: i=1; AL+hErFOSaJV9ImYhyBhLMG+m+CMS/1+BkoakfZr76kI0J8J+VQqNOH4qTtaz11OC0I/nPJLFFiBu2jMnRI37IE=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEWRKIom2IPlZnHdsVQEQ53wvgkHkrE+yo7Flw/4s5h6fpM87u1
	x5tPwq46Orz5FsZ9MchT3i6YF1lDPWVVlE+a9r3wv0hKBMkXu43kAqUL
X-Gm-Gg: AZFdTZdzS56wFfJjpuCNL5utvWJhCOSrIkhFNE8KapEM1GRendutSdIyDasEvygs1sr
	S+iFFFp8ro9WMFNYvXI+kTvcA2fNf7HYds1P5gDadfU7Fie5T042gB6LFnhoMuXZj1pUlrMdJOy
	BRyci2ALgpeTQj3sv9dQde1GiO2vxcplsUdy46zDZse7IzdAU9sUEAn2g0OThDxo9hF56XSBaVB
	AZiOzJ3LSR4nFE/bPqr7EiWec/v8XnIHUmqxj0LU83RL4IGJ2B4Q111Z0dUJHufIfzEUz9OQffH
	M7PT/xwTpTw9zbTY1tbPxIldvgVe+DdoAnxTWxeJba4gOQ2NcERm0EsyGv67e6AELAwExX5qKc1
	HGknLzaZ3QRT2GPXlRzIZ5deBxzZotnX1IN/X/L/d3RL2hcpwmnMH8ZtLMZZays7Ja8/0tfCkaQ
	oExjONCE4zeQswKEXqcK2s4hmjL3qjTVV8QSqwk3ih8C53G8QucSSumHkbSGPKe29ai3GRK7jXk
	/AeTr+1plOFq14JQKkL5yvVe/3bHcG06lyyOUOc/jbOQkJszXqXl0z4tQDhzzYep9i7QAZguAX7
	3QuFuRqm5jbrKNbE4OIQ8jHX9OtB2v6HBPXj1rIPW+wYJEq2Pvu+kaaurkhn1WPU6nUILTMFgCu
	/2rFsyE+JO9VzDZMJmXJYTLkWyb9rTvyqC+TQWGCeQzdoKK5FBwuQ8WZMt8eyiBKNCvXSARZ6LS
	TAmMSCpTC1mfdmpYSTwavbPS1yJpD01MDTUUY5FdQek1BvNDRgSmuXq0x9a8Wd17o6dv4Qo7iih
	aw=
X-Received: by 2002:a05:600c:1f95:b0:4bd:c97c:c886 with SMTP id 5b1f17b1804b1-4bdcf8dba74mr184944005e9.27.1798160338228;
        Thu, 24 Dec 2026 16:58:58 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm511480135e9.3.2026.12.24.16.58.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 16:58:58 -0800 (PST)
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
Subject: [PATCH v2 2/4] powerpc: Use cmpwi, cmplwi and cmpw instead of 3-argument forms
Date: Fri, 25 Dec 2026 01:58:52 +0100
Message-ID: <20261225005854.61216-3-pepe.schlehofer@gmail.com>
In-Reply-To: <20261225005854.61216-1-pepe.schlehofer@gmail.com>
References: <20261225005854.61216-1-pepe.schlehofer@gmail.com>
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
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


