Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1045606A31A
	for <linuxppc-dev@archiver.kernel.org>; Fri, 25 Dec 2026 01:03:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h99gZRZB
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jwSD051ytz30P3;
	Fri, 25 Dec 2026 12:03:44 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::430"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798160624;
	cv=none; b=niNZVy1GNeEXAx4rwEQbb4DeLudGg6grY4Xfkx+xMw0C8CtcW3oFtc9+OnMDJyc6wx9oy9RfgNHe96uIe1qqxxz9Tm+plMzMBtUOjQ5m46RhUqLThXvU2hHTE4bnxO2bLs6mMB+kZaIqWXHR4rM2SBuyXGwJ1oatBun+Q2MPrVLL9jaswIKew6wnFVroqPXaZ7wxmrX9B41uC2cbk2ZIH+C188WLD3ELdbnHO+CtQdGGFji6btYvHoyGYbvrM2RBaY9DqnJ/jJJh4v/IuMgoAnyG2hniouEjAhZFrjXAqPWoZ+51WpuiXey2DA9+bhXk/dantivaKcTslN3XS1U6/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798160624; c=relaxed/relaxed;
	bh=kOOK+bsD1VxgzGpirHLCvh5mi/JJpKg+rHJv1aMBJno=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=mTOB7sONLNHemR0/spF5cBvGdNY6LadUOn/MFk5QsyL+6Nvum2HWhMPepOjwagqoQRNxSoyGobZkTOBcpgfNshz28Tnaet1QhfFPQAdTLDH9mFgVotSWxZ9/oNRqVW2M7FX7uw+s4izGcqxKkStcls9HBmNyVhWHHoreTwezveWttCxa3eqeDFkVOmmKqpF3JIXNm8jD+Bnj1Mz0dEaO6fMWRENNu0fmSSrGHnp78qsb0ITMZ8THNz2pJnOl9fJPyzBlB2e5YelvmgplJjbHlWM/ROd3sn+uTkUmb6fLpXBbv3KXlrpNGuR0JIElWsKRrlfPf7zgvnvv3hvBr6Bi1Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h99gZRZB; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h99gZRZB;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x430.google.com (mail-wr1-x430.google.com [IPv6:2a00:1450:4864:20::430])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jwSCz5rfGz2yf0
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 25 Dec 2026 12:03:43 +1100 (AEDT)
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso1373398f8f.1
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 24 Dec 2026 17:03:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798160620; x=1798765420; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kOOK+bsD1VxgzGpirHLCvh5mi/JJpKg+rHJv1aMBJno=;
        b=h99gZRZBvB7F90dQFRNN6Eks8nHfFJdSqTxP/CRKhOh/LnmLuOPM2dFNmesjFDSDpW
         YDQv0qvH6v/vdbpjCYVv+2eyn9wc1GPgp1cicQW4/BvJUe0qa3hyKBtfsG3mlwk4P6Nn
         DIOZkJk8i9EuGxXiuZCFzXYDnJRAFB3cdh6ANPWQu4DJP4HbJWTwB06QOHS2GZ3FFCd4
         tZz/kur7otE/q+LHvbHSWaio3N3CNUAjVZzDpHR2P/YfnaOEkR+2BoMuOddKHLXFAQmw
         I74f20hGBXJ4BiCrMaFl16Zn1sNJ0pKv4YYRk72RE6YEYWPwRNJkA0FpjH/brc5QZLfY
         7l0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798160620; x=1798765420;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kOOK+bsD1VxgzGpirHLCvh5mi/JJpKg+rHJv1aMBJno=;
        b=rHPgSHoAQO3660Rs4qBJd82mOk/K5uxncCDclA6eRzgUeulQ+bgiVNmSSjZpjSh8GV
         9Vu4TA975zfyUmz/CtmnjkinDRwzC9BtqFjoxJFDG0uu1/TYK0Uk14cdXfHKrlFKhCRI
         0zcoWDQFOGEN2AnAwRkGXw03Eovvtvwo78o5lQCWujpT/6u7SFa/RLhRjTdsrEsffXbH
         LxMi8PAknm71fu58L7cDrDxunMt7qJG0nd2wDxtFp9JAZ6i7eUiR4wGQq8HNP8cvUQMS
         +Rxl3XZx3dKviqnaHjFqGtLXfypwJyyFPDZgXoP9lZGXN6HLPlJ94y+owLntqmcltCHZ
         NsMg==
X-Forwarded-Encrypted: i=1; AL+hErExTNUd3OE39mL9ihC1JvGpiV6/weWCU+nccS0hclrdY1NWQAdriEG6fYPyxOGEyKiDIGtHqk8QXotdtyc=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHPwoMzKQsL9ics6n2JWnlfBcIi8LgOPlNbiQaSruJayhWLxB9H
	CAUfOyPwuMxOZ+J5w6vNG3lH2xDKTZ2y7nWONSgpknJlmYR9QEkUaVrM
X-Gm-Gg: AZFdTZeo2cInirfo4/CqKRFJEPpHgeqF2sy3hP1t0ykAQ7iAbzSzFEA9aDJ57c8y+mz
	zQLBfSw/LzyMEyJmjL4yU/DLZnd8Cbo4EBU6iG9YQK5wQRSnfFZI8Hn+qbrzvcg5EEw/fvj1b21
	z9WO6idVjSnObcnYSxWAf4iwjSUkJ6PxQsPiR5Ti4MOsyndgcPEtnEsIP3gJrogMQBzl7nK+tbM
	FQEq9zHETIRZdHIRPS3KZc+xtSRnmGQ1Q+FWyqnxe84xNlQF95P/nlto4vxW75eG2VgxAdBJCgJ
	G1mkqBYjZl2EHwOVfwq+YEc88HMJJ1zRTkwT3nrkwVAi0GBMYqOG3Q4aRuISTHbfn1xObW13k6V
	mUl4bSy1MLNudNI9T+Bkt6CtcDe4eJgk6QyMPDw0hyMQtWOhE53A75i+3jQBfBiOxsLZGE827fP
	pgqNRxU8e2NjaYxCqk/r7mQoQYBgz7GcTbCjvzzLhyg2CNUry7NcwpVZIM+i991JHV+v4OPkzwt
	h3U8rUZZSSr5eEej0o43coFw4c3S57jI/tjQlDpPhqr1B36jARKeQhA3RnpGeeJRbvL5P5Gpr+Z
	H7TyGMkbOO1vzhNZlykinwnq19tOKA5onId47+ZnSoAqYO4t3I5wFkNFhR8KPyalNig7uLHY2vD
	W7TDETOc3WQc8nm7mgJROgfRpRb3ayJOdCfKawNbrR3Dsll2HUApDYHXovgRy1SavRB41m2SAyB
	XrrnLOSylHKBOE0iRH92Eh928L9P53buLrj6YfQMkWIL8sPd+dZAWCSdJo9KfbI0hBdZIqMjl2J
	7A=
X-Received: by 2002:adf:e008:0:10b0:4a7:1428:13dd with SMTP id ffacd0b85a97d-4effe7bd25fmr12479050f8f.21.1798160620293;
        Thu, 24 Dec 2026 17:03:40 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm14423675f8f.35.2026.12.24.17.03.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 17:03:40 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Anatolij Gustschin <agust@denx.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linuxppc-dev@lists.ozlabs.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] powerpc/52xx: Remove duplicate labels from mpc52xx_sleep.S
Date: Fri, 25 Dec 2026 02:03:38 +0100
Message-ID: <20261225010338.65986-1-pepe.schlehofer@gmail.com>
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

_GLOBAL() already defines the label, and mpc52xx_sleep.S defines the five
labels once more. GNU as accepts that, because the address is the same.
The LLVM assembler does not:

  error: symbol 'mpc52xx_deep_sleep' is already defined

Remove the second labels. With GNU as, only the line numbers in the debug
info change.

Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
To build mpc5200_defconfig with clang, "powerpc: Use cmpwi, cmplwi and
cmpw instead of 3-argument forms" from my e500 series [1] is needed too.
The two patches do not depend on each other.

[1] https://lore.kernel.org/linuxppc-dev/20261225005854.61216-3-pepe.schlehofer@gmail.com/

 arch/powerpc/platforms/52xx/mpc52xx_sleep.S | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/arch/powerpc/platforms/52xx/mpc52xx_sleep.S b/arch/powerpc/platforms/52xx/mpc52xx_sleep.S
index a66eb311b..4d3b165c5 100644
--- a/arch/powerpc/platforms/52xx/mpc52xx_sleep.S
+++ b/arch/powerpc/platforms/52xx/mpc52xx_sleep.S
@@ -7,7 +7,7 @@
 .text
 
 _GLOBAL(mpc52xx_deep_sleep)
-mpc52xx_deep_sleep: /* args r3-r6: SRAM, SDRAM regs, CDM regs, INTR regs */
+	/* args r3-r6: SRAM, SDRAM regs, CDM regs, INTR regs */
 
 	/* enable interrupts */
 	mfmsr	r7
@@ -64,7 +64,6 @@ mpc52xx_deep_sleep: /* args r3-r6: SRAM, SDRAM regs, CDM regs, INTR regs */
 
 
 _GLOBAL(mpc52xx_ds_sram)
-mpc52xx_ds_sram:
 	/* put SDRAM into self-refresh */
 	lwz	r8, 0x4(r4)	/* sdram->ctrl */
 
@@ -116,13 +115,11 @@ mpc52xx_ds_sram:
 
 	blr
 _GLOBAL(mpc52xx_ds_sram_size)
-mpc52xx_ds_sram_size:
 	.long $-mpc52xx_ds_sram
 
 
 /* ### interrupt handler for wakeup from deep-sleep ### */
 _GLOBAL(mpc52xx_ds_cached)
-mpc52xx_ds_cached:
 	mtspr	SPRN_SPRG0, r7
 	mtspr	SPRN_SPRG1, r8
 
@@ -151,5 +148,4 @@ mpc52xx_ds_cached:
 
 	rfi
 _GLOBAL(mpc52xx_ds_cached_size)
-mpc52xx_ds_cached_size:
 	.long $-mpc52xx_ds_cached

base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.54.0 (Apple Git-157)


