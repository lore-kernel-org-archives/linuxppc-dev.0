Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8D2760A262D
	for <linuxppc-dev@archiver.kernel.org>; Fri, 25 Dec 2026 00:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lxyt3U1A
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jwS6c5FY8z30V6;
	Fri, 25 Dec 2026 11:59:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::329"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798160344;
	cv=none; b=K/jqvWnOSJybcL+WVtAsiYIgHX+1aDGzGFZbSMg9AlIbWivvf9ozuX9EWkEdjae2fO11fFk6hxTzOw6zhXVsR+ahyZ+VGOVfUhC4lIQ22HV3cdGm+oHrYfML0DwBHpiGSGquDSw8Ot6jfjbJV7OAJFyh51N5MY9dOOfy9TDQN0u2RnhpONKUiPHhxV7CaB/QLZdHIP+3CHtCpQlYBFVBrhXp43/c7qfg0kXqu9bHNG7Eme4m4cDVlSsPc1KfTEKcbcGF7NESlGgSvHP1JeW9DAOt60P5sc8xXcxB3OaVwmuzB5D3bu9pcMqMKRrZ4zWE2jMvUKYRMMX1x0Xyo2DdFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798160344; c=relaxed/relaxed;
	bh=JiZiucWRul39ZIziBkagdd+6WcbpXfwSi8lF0fpvLCc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=BkSUGq5xULkLvuTjpAWgYUG4+rGuuE/C1jhddob8AmjXUIKETz2vIyx/oUknfCMz4H9DPwejDN+6cKTQ4wQq/ZCbj/A4ibpNZqE8lv8zSPo7MfKETB2uPiYnc2HmamXPJ3bU24au+tK+6rNZAvi5TPXmll2Zu2yYdXro8+Ii4n46kIiye59kY0I31Rt1GArJcB2ksbjT/kNps0BQuAd+844SoLu5oFF+Drch2vG45pfcz13ut1JTnPegv0y9GgyzOSfj4q00BAklPQhrByZVB7Trrj37ub0ON0k3vl5llkaihq6kGIg7SGnBaDaXLbrT4zNV6HaXaXuLTGYGBjWGzw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lxyt3U1A; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lxyt3U1A;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com [IPv6:2a00:1450:4864:20::329])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jwS6Z35FSz30P3
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 25 Dec 2026 11:59:01 +1100 (AEDT)
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bd84544573so22924515e9.0
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 24 Dec 2026 16:59:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798160337; x=1798765137; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JiZiucWRul39ZIziBkagdd+6WcbpXfwSi8lF0fpvLCc=;
        b=lxyt3U1Au5/ixR6V3LFOL+Wc3N1AJquLI0jIM+ETBff70vvpsxfBHq7UyaOJY6UOI6
         SPhGfpcXzniCDMVNms+Izgv+HxJ0iajH7rIDm7jTq3Fk7xulYrnnBXA4BI40MPrm0UZa
         xYBZTJqaw841KLrsl+LYr52B1YsZ+g5BpbwHrXiVNVmUFuzBU+hhoKjI7fMnxVyzPG0/
         I2/PehO8Ae5FVKGEjiQsl5elg53kW5HBwgq3i+PlX5m9sr7eYugu7JDzVv/aMYxkOZ9v
         PF/Qz3UXYIUjWfQZGq0mJI8DYbIf73QtplFp8tcMLTzi6XV8MDsP9x/wCmRoDMB/vfsF
         mhwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798160337; x=1798765137;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JiZiucWRul39ZIziBkagdd+6WcbpXfwSi8lF0fpvLCc=;
        b=Pnc5uvmrybcuQMYaMALa90aXy2AeQ9Fkz9CkIHMQlwEcM8EgrR6j43ZDdyHmUmu6Ss
         /I+1CRp1dpSyOwGcrwfXMYOK0bGv9jbJiULFjm/URMuIvJGF0WR7RrEy/QduBLSFiF8W
         AFvWNF9n/veCLDHNdO3WWO8IOg8ow/Fok0ay/2L5NUrXjzmDJxAwJz9FkYC/NubvdSq/
         D7fKVjEU9i7fmX77uYmqeRV8rBZ83vIz1yJLXejSX+S/L9MRpTbiojB9LK7JKRwJ0LHo
         smjFSKq+Pb7sUPbLzcuknb4z3lnQo7wTkclN+gw0nhlCW/XHe5G3h5GjmvyV+81mLrK2
         X57Q==
X-Forwarded-Encrypted: i=1; AL+hErFOgjZ2hSArDEoFlpy1Ha0QDEuH+yGm32q6EfhrmcQqIg+dW+Lf8yKV8zGS7VxS4CFYvz+CdPvM6LagdCc=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uF6+ZOJ7zgfC86fc1PftYLKkatB6GoHT+StZQowVPhHRom0M8F2
	WMGUa/cBylO9bghQChIySi2EplBlh2G3DVmV+NtwEYkXxo+6HwmEC0Fl
X-Gm-Gg: AZFdTZfYgNFo0NU+IM3r10qXgyhKOtXmvlEkrSobUZfZPyNRwN1IqrP5aa1TA+RNLs0
	vRMEp1tA58EbXTeF0bkNFuf9e5UTfgn3XjYrXj7MI3vXB32cVXHPO08tXJba7K0NMvQXCTfcXi5
	W9+G0250W4Muqhh9btmIM3z5lkI2vWkZJxjn1O/ANW8+y4llZo482/XtaWaSd7/1wB0yzpwQw66
	DxdZC/mbL5CvHRBJVn2HmkHZv+fyqPUcTeKmfZrNTInQ941qESL7n5CdZAe49ATRgDmlIFbdpCw
	MMIN2I6ZVB2KpL1gSw/sSXdvKOd64o+IJswEqM4tiNLS5uCdTkD6m1AVvkuNF3wthJLqmBWGK+G
	dzpCNTvzx8IIWSDojdGC3IH+WRNTmVfRVp0ty//ib3sQoYr+KjS2O4dIIw72t61vd7s4xp3DUYs
	+AcfmDlWA6xuK4eKnRIKY/7dEeUwoAp/yc1LLTWVVsUfgHlhyH/1MxHIbhuNZIZoavkpy3L5FCk
	6x5CFfYRTUkuyPdZbrqs9A+MkEinhfVyFNy+WtIEYr+XiT2+RSIV7ouSpeKsXGd48Jvals4diJ1
	RBLJDgxOrePK78MA7sZg7EJQOBsgpzM2ptK8IGf3bZPntVyj91KXB/uviihqRd7z7MWDe8bQxBF
	52EsnWQOIqkrYmZLaeDC/MV1VDkh3ohAcR519wdT1DskJ8OwEkTvr2UcNaH1n6B4796wyU12rPB
	OGApgV/8f5l81kuqAjFzQceq7rsziIITR+A9ilQtajEk0WVbOkyWSRFLf29IMZZN7f3KzuFtUFX
	J5SGdNtvhOpSKToFFl8nbNk
X-Received: by 2002:a05:600c:6287:b0:4bc:19d3:778a with SMTP id 5b1f17b1804b1-4bdcf80af8bmr180131915e9.0.1798160337470;
        Thu, 24 Dec 2026 16:58:57 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm511480135e9.3.2026.12.24.16.58.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 16:58:57 -0800 (PST)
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
	stable@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Breno Leitao <leitao@debian.org>,
	Nayna Jain <nayna@linux.ibm.com>,
	Paulo Flabiano Smorigo <pfsmorigo@gmail.com>,
	linux-crypto@vger.kernel.org
Subject: [PATCH v2 1/4] powerpc/85xx: Use -mcpu=8548 to build for e500 cores
Date: Fri, 25 Dec 2026 01:58:51 +0100
Message-ID: <20261225005854.61216-2-pepe.schlehofer@gmail.com>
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

Since commit 45f7091aac35 ("powerpc/64: Set default CPU in Kconfig"),
clang stops with an error when it builds a kernel for e500v1 and e500v2
cores, because it does not know the 8540 CPU:

  error: unknown target CPU '8540'

Commit 4b10306e9845 ("powerpc: Disable CPU unknown by CLANG when
CC_IS_CLANG") took care of the other unknown names, but missed this one.

Both compilers know 8548 and clang maps it to its e500 model, so use that
name. The 8540 has an e500v1 core and the 8548 an e500v2 core, which adds
double precision floating point. This does not affect the kernel, which
is built with -msoft-float and does not let the compiler use SPE
instructions. With mpc85xx_smp_defconfig, GCC 8.4 and 16.2 generate the
same code for both names in arch/powerpc, kernel, mm and lib.

Change the prompt too, because the option covers both cores, and the help
text of CRYPTO_AES_PPC_SPE, which names it.

Fixes: 45f7091aac35 ("powerpc/64: Set default CPU in Kconfig")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/crypto/Kconfig            | 2 +-
 arch/powerpc/platforms/Kconfig.cputype | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/powerpc/crypto/Kconfig b/arch/powerpc/crypto/Kconfig
index b247f7ed9..28ab15a4e 100644
--- a/arch/powerpc/crypto/Kconfig
+++ b/arch/powerpc/crypto/Kconfig
@@ -15,7 +15,7 @@ config CRYPTO_AES_PPC_SPE
 
 	  SPE is available for:
 	  - Processor Type: Freescale 8500
-	  - CPU selection: e500 (8540)
+	  - CPU selection: e500 (e500v1 and e500v2)
 
 	  This module should only be used for low power (router) devices
 	  without hardware AES acceleration (e.g. caam crypto). It reduces the
diff --git a/arch/powerpc/platforms/Kconfig.cputype b/arch/powerpc/platforms/Kconfig.cputype
index f0adbf7ec..0b566f2e9 100644
--- a/arch/powerpc/platforms/Kconfig.cputype
+++ b/arch/powerpc/platforms/Kconfig.cputype
@@ -222,7 +222,7 @@ config G4_CPU
 	select ALTIVEC
 
 config E500_CPU
-	bool "e500 (8540)"
+	bool "e500 (e500v1 and e500v2)"
 	depends on PPC_85xx && !PPC_E500MC
 
 config E500MC_CPU
@@ -259,7 +259,7 @@ config TARGET_CPU
 	default "e300c2" if E300C2_CPU
 	default "e300c3" if E300C3_CPU
 	default "G4" if G4_CPU
-	default "8540" if E500_CPU
+	default "8548" if E500_CPU
 	default "e500mc" if E500MC_CPU
 	default "powerpc" if POWERPC_CPU
 
-- 
2.54.0 (Apple Git-157)


