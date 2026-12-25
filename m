Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C32D3606A31F
	for <linuxppc-dev@archiver.kernel.org>; Fri, 25 Dec 2026 00:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S8cy2byk
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jwS6f586jz3blc;
	Fri, 25 Dec 2026 11:59:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::329"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798160346;
	cv=none; b=GSXBtOdq404QiUzk9TTfnVzeKc6QjTCubL46e0FVHAfhgFVrPdEsLbOgM6HyOzFhgUEhiiH2R8OpSP74/BmaxIH8DAUUOTZWTrLILQoYajXwnf/ZDYnnumWRWHBkkWx8kYMHA+Q3HzSCdYPdkfph/WJWMfZea/Y0SgWEU3o8PlaNTdALfOuftMOPV8lrJDMM1vaCODSPcj2UEbZAXzPgz1anjIpkGIyQG6MQnuFgEjJF9PHGbOubkFuBQ7nApjhET6BRQrCAvfmOJfs8ylnJ2AMG7mD24TI+AiqNJ7mTxn3DXlnGGAFofzzQ8oF/OuWwVU5/N1vam9lhpDuFxh1dyA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798160346; c=relaxed/relaxed;
	bh=0DucJQN7mWwB9Gu0TopWKmQHvcW6eHcK8aUEldYH1+A=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=CHLM+CaENdTiOhNrZhRVeBfnfe+yAZIx/d/omILs3nQEegx21DjYCRS1GuwO1WUWsn7oaI82c25xwP/Ehp8psH7Km7ACh4lNScnk2ihnF0sYq1dLWragbU7Ezfz5Oa9hpG0pe8FWpuU96HdCTNh524r5XArVHqezEiW0Jjd8zGqYznbT0QCVXcCtskiNVScD5UFEDKo15iWZd2ntcdT8nbXaa+tQAqicmaIH7pyBA+5d1ldsaE5lVXFH0VLVKOOlTvliltkyZFfUboEYrfKyEQ3Ow8RhIL6O3SwRbbnLV89tJsy98D7o4P6Ih+ltnQyKL8Io6sIFdRyiwV/dvWwZAQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S8cy2byk; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S8cy2byk;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com [IPv6:2a00:1450:4864:20::329])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jwS6d2cpGz3bNw
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 25 Dec 2026 11:59:04 +1100 (AEDT)
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso23625495e9.3
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 24 Dec 2026 16:59:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798160337; x=1798765137; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0DucJQN7mWwB9Gu0TopWKmQHvcW6eHcK8aUEldYH1+A=;
        b=S8cy2bykq3cEHdjEKOn/xc6TBcwqYN2lgVnfxL36QWlTXYL7RRbcQMtlg4HuSrh3/y
         QaehtZy3FohlWX2ynFON4zbfx10ib7g5IllqyvG9ME1X0/EnnugMZOGMqehAKvkxL/A2
         oy6wwjYH1E5KgyI/CawKNdnT2T6mc1vLsS0P0nH6E4XTDawxYbE59fzwbMgA4wt6LkZH
         n5gSYE/uvr/saPmEavOA23xTQbXag8Ok9rErm3QiHuWPFO+uWkHTqPB9KoD7VCoxyi//
         PcVp3DMPiqFms1gdPYuyVb+SB+fappOEHsGVPcTD7smlNQQk6EsBGOnk3BpNBaBAzuE1
         fmOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798160337; x=1798765137;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0DucJQN7mWwB9Gu0TopWKmQHvcW6eHcK8aUEldYH1+A=;
        b=FCMBpu7LdlbCFDVbt8zChQsevwuBKnKetDIE3O6eNSogd7162CuGbN/5hKRHpVMo42
         /z2IOS3avHmXVIIXF6LpDt5dOtZD3Lqp9pHQgXCdB0y7qvLS5tOaQ6WRz6rbTBnaQUFL
         GvFoiVAK4Lxs/We0SXDGk1wqloHs57LG7xb0NwdGmLEWQN49G82TiseqiW2cY9E80S2G
         R9ASMJnPIGOeGbOmlRTTv3F8s1lMDrbW6D4p1virMMHRLO+NWEuntqFEvSCo+h/A+jlH
         cCbyM+wIO2D86iPls22pAtlowg/Kg5MkVi/olztZurWK/oxWxhoOJQxZ88pOwKOXAZHT
         DUxw==
X-Forwarded-Encrypted: i=1; AL+hErHcALFn9h0EEo27c48Br+f+X4TmfYVYw5ae5AY02FDWWXgJRO/mdRWFqQwq6ubdNYFVcZSIRLA2Pf9iKJ4=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHx08ONmbG7quPvM4uHnODMR/aqgQZD06y0pVoe9EZXKKh321IG
	HhFOKxQEvwraTi+tZxWpkaqnz00Ju6FAIzrgTc6FwY+/iC5/Z23DxOdo
X-Gm-Gg: AZFdTZezYpdWKo85p/p7qWt5sZoAZ+dSaxtWuNNpBU86v3St6XXiqWuYCuv0jDQqogD
	22C8jC01oaiHnYix5cYPpZwLANuMiZbWnURiH0J57gnL3IxGdnbpAvxQtPwjcl3tWFee3zXsitr
	WueZxcndQFuhpNHCgNRFxgV5cxFRo5FwOgeEXY7BHdLCR5aYsbr6bm9/hV62PaC0ilk4KtbsKsE
	hA0CvW1cqyZYH7RoEfQthmhFg9XBd5P81EAnG9s66kpl+rld32pt11ccXw82IrABYNpjPMKpA+f
	yD+vOy40qb0gr2Xkc7GxN3ngSXf6oidsjxxY+He0BnyCz4C+upZPuRRLFALbJyQe9CqPwZtbVGJ
	JBfdd+XUCBD21HpVOzltwviG75c5KroqhTLgA9rWHayqEboBBzHu9ekSuC8nUCAmH1RFeEm9/wz
	6WWbQ09avncP32hgWI3r/ZHYer3KmRc53WbmYpFqtnPk72Plx8oHnEB9Y/zcozbAP3PLLukV4EH
	TmBQ0w5lvIeydljrU6+vGYlnx3dpkUEsIWty/gWuxK7qx2QXbd3KvQnHCSCWY7+bkCI9g0oI7jn
	1O1+jtKaoQ67X/dgmlrPeb9hN+0gtYuXsMR8NTVLTDIYV+tsyAzE+9WGVncDJYaXs66J0U7HH7y
	D9lO4NmxLMJfkYwS7AXo29Qvwq9jKaB84+8tLS9ssmIeUOU83XReCt9G5vMY25Y8MAz3vHODKr6
	jsrYWmfh6CwLSmPc8kg0+bYtNYp4PS7JKODRR1geE3S6Y0B4HFBov6kQR/aIjW6RdjZUI/CFgSG
	d8=
X-Received: by 2002:a05:600c:620b:b0:4bb:7347:d5df with SMTP id 5b1f17b1804b1-4bdcf8bfb23mr188946825e9.13.1798160336573;
        Thu, 24 Dec 2026 16:58:56 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm511480135e9.3.2026.12.24.16.58.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 16:58:56 -0800 (PST)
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
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Breno Leitao <leitao@debian.org>,
	Nayna Jain <nayna@linux.ibm.com>,
	Paulo Flabiano Smorigo <pfsmorigo@gmail.com>,
	linux-crypto@vger.kernel.org
Subject: [PATCH v2 0/4] powerpc/85xx: Fix building and running e500 kernels with Clang
Date: Fri, 25 Dec 2026 01:58:50 +0100
Message-ID: <20261225005854.61216-1-pepe.schlehofer@gmail.com>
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Building a kernel for e500v1 or e500v2 with Clang fails because Clang
does not recognize -mcpu=8540 and its integrated assembler does not
accept cmpi, cmpli and cmp with three arguments. The first two patches
fix these build failures.

The third patch fixes an early boot crash caused by an lwsync
instruction, which these cores do not have. QEMU executes it anyway, so
the crash only shows up on real hardware. The last patch fixes loading
modules linked with LLD, which marks the .plt section as both writable
and executable.

I tested all four patches on a Turris 1.1 (P2020) running OpenWrt with
Linux 6.18.68, built with Clang 23.1.8 and LLD. The kernel boots, loads
modules, and both networking and the SD card work.

I also tested the series on top of powerpc/next, using
mpc85xx_smp_defconfig with debug info disabled and a few test modules
enabled. Kernels built with Clang and GNU ld, and with GCC 16.2 and GNU
ld, both boot and load modules in QEMU (mpc8544ds, e500v2).

LLD still fails to link vmlinux with this configuration.
CONFIG_CRASH_DUMP selects CONFIG_RELOCATABLE, and LLD rejects the
dynamic text relocations needed by a relocatable 32-bit PowerPC
kernel [1]:

  ld.lld: error: relocation R_PPC_ADDR16_LO cannot be used against local symbol

With both options disabled, the kernel built with Clang and LLD also
boots and loads modules in QEMU.

[1] https://github.com/llvm/llvm-project/issues/255879

Changes in v2, both found by Sashiko:
- Patch 1: Update the help text of CRYPTO_AES_PPC_SPE too.
- Patch 3: Test CONFIG_PPC64 in asm/synch.h, because the 32-bit vDSO of
  64-bit kernels got sync instead of lwsync. Nothing changes for 32-bit
  kernels, so the test on the Turris 1.1 was not repeated.

v1: https://lore.kernel.org/linuxppc-dev/20261224205552.40369-1-pepe.schlehofer@gmail.com/

Josef Schlehofer (4):
  powerpc/85xx: Use -mcpu=8548 to build for e500 cores
  powerpc: Use cmpwi, cmplwi and cmpw instead of 3-argument forms
  powerpc/barrier: Include asm/synch.h for LWSYNC
  powerpc/module_32: Set the type and the flags of the .plt sections

 arch/powerpc/crypto/Kconfig                  |  2 +-
 arch/powerpc/include/asm/barrier.h           |  1 +
 arch/powerpc/include/asm/synch.h             |  2 +-
 arch/powerpc/kernel/head_85xx.S              |  2 +-
 arch/powerpc/kernel/head_8xx.S               |  2 +-
 arch/powerpc/kernel/module_32.c              | 20 +++++++++++++++-----
 arch/powerpc/kvm/booke_interrupts.S          |  4 ++--
 arch/powerpc/platforms/52xx/lite5200_sleep.S |  2 +-
 arch/powerpc/platforms/52xx/mpc52xx_sleep.S  |  2 +-
 arch/powerpc/platforms/Kconfig.cputype       |  4 ++--
 10 files changed, 26 insertions(+), 15 deletions(-)


base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.54.0 (Apple Git-157)


