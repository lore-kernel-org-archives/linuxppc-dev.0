Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28168606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 24 Dec 2026 20:56:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u+Jv2keN
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jwLkF6jkfz3bnB;
	Fri, 25 Dec 2026 07:56:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::435"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798145765;
	cv=none; b=lqurEve0FRmNDX9FLqvmFrH9JHvk76BFTeMklKyJGQmmdxJuwtzFJBAubDtnVZmRTt7Hr5NxF7+Egef3wcGJNZy7ZJNo5Q5WPVpQSI54dVARvXqlxiRQyXDbaVSgdodd1MjGrBaVjvC9hq7HhR0r6wDPbRZj+Z2OiNduCP1iaUxsWGGotRVjZ+1Kf3YDBi4CUun7/mC3/++tbqXRiqhwKMxZ0DQHXmE0X73sxdw7xoyt1kjkPY4LQ9Ieh2cpjGxo1mlNI4uYA3o/PC4bVO6Za+29QcNpPZAWvH1yswgSNljWonTgHusXJe9VF0dfRtM4tV17fKinwUe/QRaHQRL8kg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798145765; c=relaxed/relaxed;
	bh=Ef8kUIlmHIKwQ9ElpQtF9rF2nkkEI2DZ5DqY3mHnChY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=NPBE6mr1VayW55+U5LBLCiiSckXY2VUpG94IR8a77eltqe1PgPz+ZWw2ETT3cQSXxxocdYp3l6vKj2ZwYFLTvobQdsST9mL1HFQHrUmEOdyuOoOFzGzsEwtU0BbkIVc5yWJv7ifvw1TEbapgoOEULxe7sn1gnSDxOtKdZQV0sSaWHAcP4E8EfDi0GKQyceP64kicmy6+MHmoqxAlhhDInYTTy6Hy95N1F8yhkkeFUCkxl4x47atGPWHzyOe7x3HLtRZ/2YwDu80ei5qQhQsfxw+icpv6mCuLJ7iYXj/ixL2BfEJ2N7pDBLVkOBaPsWpKvcQ70NnM2GpguGoI7hyjNA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u+Jv2keN; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u+Jv2keN;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com [IPv6:2a00:1450:4864:20::435])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jwLkD42wNz3bcf
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 25 Dec 2026 07:56:04 +1100 (AEDT)
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso2763204f8f.1
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 24 Dec 2026 12:56:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798145756; x=1798750556; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ef8kUIlmHIKwQ9ElpQtF9rF2nkkEI2DZ5DqY3mHnChY=;
        b=u+Jv2keNIjbyWfHpirdNwa5blVu88JPq7rhGghHqdHrMms3op69bQG3XMWlNqygWkB
         e9sesiQoiPd3hNcuiNjgMjCHrMM3JbFKaHkgZA97yNeKbCPnH5perhlDLFf88ljmmbO0
         C8frWVHm2A5Kjxca9ucPpB0gNLKLyIM84lGazcuTFKVtnyfcxz+3W4gCEpT4mX588D0W
         Eg4DIrT4As1dCVJBbcWuLFshwG27tXRCeIEygGOHmdldpw6mu+AGVnoKgNvIUDu85VH1
         KLtqTav4jetpy2vlSRy6r9Zfvm9DJJM5c/31UPbsEmCe2Cip7NYnTbruWaOGid11X/st
         yaSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145756; x=1798750556;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ef8kUIlmHIKwQ9ElpQtF9rF2nkkEI2DZ5DqY3mHnChY=;
        b=vsMe0AN+eSWtEb9UgonU9CPPCQA26FhpvR8Xlug5ZxQ/uiuewSrnYKKY4D3kJxiolT
         pKLdSV/07yEbzIlACo65tVobDELdUCZD7uhgH0bm67CyrL972W3foJTb6V6TmAX77t92
         PVPDghqDyHJZv52xMfjosfuKqkFbrjPzDuOR6dHcZG3kyKL/iwHNlBEHbnX38jKukLCo
         sYVZJqRLkoEr0sRsFC2LynaqE4vvuHjtPLT++xBUdp97uFc89TEdNVQnY5ouvLyc7d87
         AUlKjirkGywfDbPpQKEmIy119y3sv0O86Ija2ppj9JhRFqjKoI17GKdCJWsJdtCVlj8E
         ArLw==
X-Forwarded-Encrypted: i=1; AL+hErFcl/JfkTScZujuhwX3hVTiZty0j57SSutehH2KORgjaqMmzseY3v1rOQag/M7jqLlZbUGwAGa/WBbdDJM=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uG6uBk4Ylmf74B0AJArHFe8YgSFS5DN0dNqg6Yd24Amd+ayPz6g
	9Bi923pw97G3gBpKucU7zbUL83etDa95voA8cUnCON1DnKp0ZPFYAanA
X-Gm-Gg: AZFdTZdpkNeSEGvLmcnw6MVwRcV5Xh09NCmXqlYaMF8upp2DsGT3eX1Mn+9wg3P0v+r
	KC1/teajxOYzGmaIsR9agn0s1zw14hiTWv8V/WNi6o+23Ys7YnVnOSo2iJhc+4r9oECSLBxwiOz
	kvV3P57dpwbZA+LYzIH8nLasxVbQq9TUOt26GDIVUbJcDSvJQ/eNFnmu7O4NjuINMpTcdcN1cdc
	xjIjF4lqOWQORGQW/9hsAOujFrKgFcWH3ufV/aFWuDY9WBKEtgqh/m5BzBS5zQaEs2jam75m1Bt
	JW+n0WD1JBK5aznXbw9fMY6gtX4g3NbC0aEkxOGaMGgAkXyhgJ2HBI+U7jqeiHptkp6cvdJi3rt
	nAuxSq4q8+Ot+KQsk9xYumGGhd2gI3DVyQ/G9T+oX8ltK5D8GM4ymKVMZxce3scFgBFixE2BOF9
	DdTjY2YcWSH9VRdQ8Zrn6n/OQ1YI+GgwVl4EQnPjOy7pC0r8AYEXcYNloWGP/ufesS+77W6NSJ/
	yoJJzu9rmu+InV+fvy2ChyXEeYOIQDFHn885x8lDu9tHlmsh+w3nAkl/yzd7kMS2VShGsSTp2PO
	0+qxqr1P+vwF+1eSt8ozwTdjwrIhWg6yHxpVtgjeUK6oCTiYyf0s62iIBeqljO/9i13W9sVOYas
	LrMkeVZq0L/VYua+qjSX7tJqZ7qyYlgGaCYJm/eREekRljo6p10Ke89aNXK1t1RnBI1rafYtr+T
	bEyJUg//nM2TS05gpTiw+MQZoOd4GLOlqleitZbGpoE1nhuo9x5/Ecpllc7mwy7qSMFPMZeAgPf
	fM=
X-Received: by 2002:a05:6000:2886:b0:4f1:515c:6e8b with SMTP id ffacd0b85a97d-4f1515c7304mr4457252f8f.41.1798145755965;
        Thu, 24 Dec 2026 12:55:55 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm19283151f8f.15.2026.12.24.12.55.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 12:55:55 -0800 (PST)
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
Subject: [PATCH 1/4] powerpc/85xx: Use -mcpu=8548 to build for e500 cores
Date: Thu, 24 Dec 2026 21:55:49 +0100
Message-ID: <20261224205552.40369-2-pepe.schlehofer@gmail.com>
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

Change the prompt too, because the option covers both cores.

Fixes: 45f7091aac35 ("powerpc/64: Set default CPU in Kconfig")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/platforms/Kconfig.cputype | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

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


