Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C193E606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 24 Dec 2026 20:56:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yLQjQC0i
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jwLkF4bD5z30Pp;
	Fri, 25 Dec 2026 07:56:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::434"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798145765;
	cv=none; b=Ja2NN7yPWF8MZDM5YbkOJIDJoboTxsCrOJoWcWctZsj3YYEJixjG98m9BAGMlkOIuWNF2VD/FxnArnIZRtz9BJk0aoNtxQA3NQ21pulCXtQq/Ij/eaF0WJh4i2RinWvWfvDxwi8BPCD8b+sJLb20O//4e4wvy3LbPxtILmq2MjiEffTCV+fper3KmgCm0ZI02Z/oDCoKgL1oHoWonOzNndgo1H8K1Q63fVJVvYxkHkrQ5fDoGFwKx2k85rwFfiMfndp2RoPkA2pIq3q3Y86g7ty93Fd//Tw+XcwIdggn9IApA52MH0N0vVZZeQs4+xNE++ww/gouXYwv8n4Juz+uBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798145765; c=relaxed/relaxed;
	bh=mSFBN3eumY9dXdvCdbkWpycFj/ZhNRdd5XHBX15IPq4=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=NiunL13zRrQ7pXC1iu49ramn5cvAEA/BhoLpcVCrflXt0TQZJLn7vTK7icCpqKRcaz4EZmBdH9YoTyQzfFLo6kkTo/DxDUniaJCT0PwvRcyUPDXnUMs+YD1Z9GGZtxFZyRSVS9kH0NkmG1XuEHLcT7sqKl0vt/JN+OxogsrLQCyVrrh6leb0w7QOpApJtlXWP000sGd2K5BOP1SuEM+cjm9yTPOmy7B6kMvwumWyzeZHm13HeTsVHIuDyROwx/tADgqchV8ssQsiIevBJWh9p0M20KY5MjlqpQFkc9JBWc1EaXDDkmdgFvz+ThR8+Ra0J3fwXamO/HRWBAabJ51p6w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yLQjQC0i; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yLQjQC0i;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com [IPv6:2a00:1450:4864:20::434])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jwLkD2Nssz3bTj
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 25 Dec 2026 07:56:03 +1100 (AEDT)
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4f151f8c807so661038f8f.3
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 24 Dec 2026 12:56:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798145755; x=1798750555; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mSFBN3eumY9dXdvCdbkWpycFj/ZhNRdd5XHBX15IPq4=;
        b=yLQjQC0iIqvr10OsnQ++cMb8ZsX8yp1VB7qiDIJe5WzTgBORJIekfXxgJdHsvd6wtx
         c9xm9o5NCw3XOnWvamVufuyosGDD1peZ6OObGJl7xIWE2yoBPhHujhsPhN3fMmCPiWKR
         txUC0kJwF4jg1EHd7w9jtRqljMsb1JZ2Misnc1LCQq9bPiGxG8v2IXqIJpDQAIHbwMks
         yBp05lQeqroQ5TGjKDBwjkZSvFf71Hkvbei18Yo/8nWtfG5CRbIV9XGX5o7NGro8QiV8
         i6Da9eB2FbplnqWOrDWq3UqVVciMkCEXkXMzB6IP53G8bCzdr4MX4EwOHpsmxl+dNUv5
         Pp2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145755; x=1798750555;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mSFBN3eumY9dXdvCdbkWpycFj/ZhNRdd5XHBX15IPq4=;
        b=dI4in9jZ3HuEScYpJA5rg11c0nWyeXxxEFcso2mC3XClCLhMpDPmaUn1VD0S8+y9jz
         hXbPpS8Ax21dyOMZD/l+A5MBrMOWaQdYK+AlzjvtQ9I0iskjzCKOxQUrLFeLsHIlW/9m
         AXFG/DMszopnN/iwzBC9ryQS5/TDtasvtOhL3qJed04ug2aXEh957FLygWep1bRp8IKO
         k+n4NzWFWWYkk1ZcWMgOxc1wrAGV0t9d2cM4b+p6Cm3lxXuMoq/a/sZVwo9DMVLfrZQL
         mpCqVqgk997sVxly4Nma2roofvoib5aKi61LOUoh3f819h2aF0qZofwJYlsyFibPWqP4
         niwg==
X-Forwarded-Encrypted: i=1; AL+hErHf1CLZs6QtGiJIgwMVxJcCsPIwg8ZSAp+wiXPaTpguyElwfAgZIDXG5dkXG0zM75FK4XEUl8lTGH1LoFk=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHW9nutQnDUd7sapU6Ab4Wz5N8TsfjtkUFDiCGZ0UlXp4DnQipQ
	AMF7SNUT0K9GEy4N5FuWz0kStfqklPc/GdPAVEB26PMKRIC0ZOVRm0iU
X-Gm-Gg: AZFdTZdv0HbH1jQgOVJfSY3ry0ti+hiaAUUVxIY9fNBOI6OeYDthSKReVKkiY65c9LM
	cLqkhpoF+aUEgCn3gLtODCmwCzNffgPAVXs2XqAkyGWMA4qEB925N6bhUA/vO2FMea9y1vvp7T1
	PkLgMdBR/fga/YW9cSMT9z+BxNaCybPA1ecpV8sSrYJEAHDXfLP0JkXR4M59qH3zAO1KhCVfXX7
	CyGkOeUo7FaU7PpKAf4morO+DGc/M4wg6S4ZpJh7yWkUlHMXItyWeJu+lu3WK8lGC66xrERWCLD
	x9teRJ95BS2S2RBbcKX15sJP4z33QEPTvmNsa+bFdZkRgQ3bSGQGgs6IQPKgsneug/mMtGxMxNY
	cuZQmAirocohhLcyln4DUb4zkSCXf38ACcbdQFYPxi0GqidxdVGhmejUNN64hiCtUFOXGe4wTPy
	nDPCzMc2V5YcJbLhQEKYbK+eWiVCqunaRkra/F0SeH/PqLr+tSf7+WaV7xjvhuKWw7eZ9OEgDPL
	xuk9Y2LWOyMsmPnggal4fVFMAzij8e+OhtqO6NmMNNYpKve7uVA5Mt00u7pZClzDVG8bLo3Xduy
	74+HQX23bSlOmoN3yoLee88uuWH2FxwaJm3AYWnwkbYRhMAMaGWKvfPebGWlPVm+X3J8f10zTeL
	CzTQwlqpW2ElIyDkC1zNH2H++W+UgSpku5X4jEgYE/vCNmHk9ScVgWL+XNmU4aOa/J0dXVKHMK8
	bZgmjZ1B74WEpqeRcsRj+3vn1OuWBIM5EheGxjE99c1wBEqjOZ5k4c0My0doaBZiq3z4VpGhagb
	mQ=
X-Received: by 2002:a05:6000:1868:b0:49f:eb4b:faa3 with SMTP id ffacd0b85a97d-4effe8ba48fmr18077639f8f.9.1798145755069;
        Thu, 24 Dec 2026 12:55:55 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm19283151f8f.15.2026.12.24.12.55.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 12:55:54 -0800 (PST)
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
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] powerpc/85xx: Fix building and running e500 kernels with Clang
Date: Thu, 24 Dec 2026 21:55:48 +0100
Message-ID: <20261224205552.40369-1-pepe.schlehofer@gmail.com>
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

Josef Schlehofer (4):
  powerpc/85xx: Use -mcpu=8548 to build for e500 cores
  powerpc: Use cmpwi, cmplwi and cmpw instead of 3-argument forms
  powerpc/barrier: Include asm/synch.h for LWSYNC
  powerpc/module_32: Set the type and the flags of the .plt sections

 arch/powerpc/include/asm/barrier.h           |  1 +
 arch/powerpc/kernel/head_85xx.S              |  2 +-
 arch/powerpc/kernel/head_8xx.S               |  2 +-
 arch/powerpc/kernel/module_32.c              | 20 +++++++++++++++-----
 arch/powerpc/kvm/booke_interrupts.S          |  4 ++--
 arch/powerpc/platforms/52xx/lite5200_sleep.S |  2 +-
 arch/powerpc/platforms/52xx/mpc52xx_sleep.S  |  2 +-
 arch/powerpc/platforms/Kconfig.cputype       |  4 ++--
 8 files changed, 24 insertions(+), 13 deletions(-)


base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.54.0 (Apple Git-157)


