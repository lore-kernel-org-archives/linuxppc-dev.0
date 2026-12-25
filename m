Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C19F4606A324
	for <linuxppc-dev@archiver.kernel.org>; Fri, 25 Dec 2026 00:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PdJFYHeI
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jwS6d5L2vz3bV6;
	Fri, 25 Dec 2026 11:59:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::331"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798160345;
	cv=none; b=LZ3NzbNpLBvOvYuj6xHHsJ2imXqXpUr/OgTeOVFcpCrlFMqR3rwlBMxvc5QfCR82/9xfY8jCSYWx0Scv5iLiwSQheegBbwaLO5H630WAlMWA50sBDR42x1Fz5KHVj503FFQjnaAXiOwOGRdBsEaWbCrfFXxBxF8qq9LRTJxd5q1SH8ZLFarqYvbgIL20MTjtLdFFtomALgaROK5cFjRezsVr+V3d4HOdoxSHdqxYDmmxsEX83H3hBdpjW8/6uPDlvveGAcVZGtZGljf/YWTjmo5yWPZ4eO9IG1bQCnD0oKaxKMxK3+Ds+dOBsRPPKuYd2KhlMEKXKHE/jYG7IdQvkA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798160345; c=relaxed/relaxed;
	bh=lCVcwTMceMoYMUybILvcOt4/yqb9SsCpj5lZSeF9lwo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=omxeE/BQ2Dd5EqBb6kQdNY3yTIR8ODtfj3TnciRQf7m7hf0YTxaJuUb4ZgHX27y3/0Xr5aGPwqlWut0baxRAzOn9LXlbLY5hsNZApKb/CgAtZdHIpMZ0dVP8CeUt+QETP8HIl1QAwIfeQJyPn/KfC7rpALCugPFTtHeZzbTmvaXNsu77Zi3M4PibokE07DbM2pcvIeAvN68ryBrGgcUj6e6LsOnfvo7Dv085prqmJbAw62/OvHWDvvDyJf1OFxogBrCdzhsnFLUFfJEmVNK2FHUjGjE3RdlfngqgQGfY52CtxOiEd2mYhMiIexf0ZEpCraDu8Jgm9JE5KwhX0rd4Tg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PdJFYHeI; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PdJFYHeI;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com [IPv6:2a00:1450:4864:20::331])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jwS6Z58L0z30TL
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 25 Dec 2026 11:59:02 +1100 (AEDT)
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so26394035e9.3
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 24 Dec 2026 16:59:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798160339; x=1798765139; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lCVcwTMceMoYMUybILvcOt4/yqb9SsCpj5lZSeF9lwo=;
        b=PdJFYHeIPT4gV/x98B8//B+JKT13uMOgJSi5KkLIe+g0E/varZOq0mVEcUzDvZCaoF
         T2mz2EEUczNux65ytduECKBJRCdobjA1guMDZHESsfoIbV4EfuKPH0NgQjM0J0aSIz04
         HTtEGuvZSlbXcehsfKeSo0kCAvSj26/Ra74ofTS9wyepudLMBmNaZYtVnqqB+0gAacEj
         6TqyCMEjPwLLTMnmOu2J/TVdV4qX0gb/YYYR3wcaA3DRRQXlebxn3pL8wJLN+y3iIkSJ
         ncrtX1rHUBKef5oSo4w5uxIZXsRtel4C8v7WZDiAjyn4pyPMkTRD+BwitGbc0eYfHMCM
         PU4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798160339; x=1798765139;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lCVcwTMceMoYMUybILvcOt4/yqb9SsCpj5lZSeF9lwo=;
        b=LyGXMc0lMxgfU59mNVmTU3B1eDgWk+JgbUaJ7vy9m36x6nIJladUwT0Fv1C5lft531
         +aNF2JJhla7/AAeby8Xl7n03cyHq5BBRPJGMZSOHxQgJoMBKM4HbiciDj8uCUhbliO5J
         1hVN7gfIagPRUfwYM0hZ4/To2ots+4agTpRco9c5klsPTZt0Kp5yYVs+h/NGMpcPZL/V
         XHBFmeuIFczTu/oYdkp7VNJviAEPt8K4thD29KfmOYNYK2q2og0tl2XDBme1UIk5rypt
         9zEAlB/VtIKXfHBnzulIWHYN42iU6qkQSeL03CwjxLtkr3rAvxPyctu+5VJicR6Br1f1
         xEbQ==
X-Forwarded-Encrypted: i=1; AL+hErEbAEhvNaXAA1UXBQYbizb1C+Y0pb/McMoQXZtX80jz2/rQLliQWy2iX0KGVqnazf1CzbykGf3gZHihSLY=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHyPX4dmNOwrGoxSSRDo+MSaeKoE0ERvnvEVj8f8dDuHonPUHsw
	5H+wyFTC9UL1rprjRXdoc5C48aaQKwaUURhcL+vY7X6qZnWbXTqDU1RK
X-Gm-Gg: AZFdTZcGxcaJkunhP0aDuHLYMn9PMXpsNQeJ+c5MT5t6SpeS8M0osQY24ziVnv40tHE
	X+G0kARNTa2sTCZuhma/p1gnSQ8/K9QXec62jf2MQS5hb4cY7V33mX+NiwuVm5L1AF5wc5KB0PY
	SC3gFZw4n4L1QrEIth5hKvrqOqF20k3YqpwXLlotGNGJwo2XRIRTK/AN7WQQkNnRxXM9swUWcZe
	EENDkEHzZg8HKejoly7EaTIHZtERKxR+meDGAcZNBR0mQd2P2LOoXEAOWVgaPr8qTXJ/1c588dG
	ghDAZkEPrCcbILZcYt1aFKqnEctJfIeIM5he3DS2QSoOQQbFKYoNgAz5z8+j7YK2bodPZeTj2Ri
	maZUkmfdsAGMohaNSDAvUwuKGZDqRgJ+wbEoq6irv4pJ9dTELsD+QDVpKL5v3bJBgleMaZq/kok
	Xk43Gw25HiEKZPUAQDLgLEJ513lMWaz2jgsfISfJK4PGkkjdRShV6WnQ6fz1IbJvjKvvrv+pyWX
	PqYk9rgaV5K1AOtwPKiYiV1KJK2VRNJYlUfWjnGSx7bG4p7CGMPulBg4gH6vKyXSEMzZidn51sl
	5IVJecNd6OBZr6ALCmnyEHTw56bR5BWlzMom3vjm8aCVU7X2CwQxn1+nFoL62qqwVJO3FLCc6ZD
	V3WZxofi7SBkNOLHXhkDW7Fei0i5FXgN+9oXsYwdySPKf0SJGvjORpR61GhvCqeOKd4fbwJQvT7
	QWtOfmYYyo9HySjWBzatiecTl4Xeg8DNF9IFrAObenGOcOJ7xUG6JZRFmAZmgLpY/JQ28TY/Mka
	E8=
X-Received: by 2002:a05:600c:5704:b0:4bd:8348:62b1 with SMTP id 5b1f17b1804b1-4bdcf8aa300mr130769975e9.13.1798160339202;
        Thu, 24 Dec 2026 16:58:59 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm511480135e9.3.2026.12.24.16.58.58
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
Subject: [PATCH v2 3/4] powerpc/barrier: Include asm/synch.h for LWSYNC
Date: Fri, 25 Dec 2026 01:58:53 +0100
Message-ID: <20261225005854.61216-4-pepe.schlehofer@gmail.com>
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

asm/barrier.h uses LWSYNC, but it does not include asm/synch.h, which
defines it. Before barrier.h was split off, asm/system.h got that header
through linux/kernel.h. When linux/list.h is included before
asm/synch.h, list_empty_careful() passes the word LWSYNC to the
assembler.

GNU as takes it as the name of an instruction, and for e500 it turns it
into sync, so this works with GCC. The LLVM assembler makes a real lwsync
of it. The e500v1 and e500v2 cores do not have that instruction, and a
kernel built with clang stops early in the boot on a P2020:

  Oops: Exception in kernel mode, sig: 4 [#1]

The instruction is in finish_swait(). QEMU executes lwsync on these
cores, so the crash does not show there.

asm/synch.h tests __powerpc64__, which is not defined when the 32-bit
vDSO of a 64-bit kernel is built. With the include alone, that vDSO would
get sync instead of lwsync. Test CONFIG_PPC64 there, like commit
1f1676bb2dd5 ("powerpc/barrier: Use CONFIG_PPC64 for barrier selection")
did in asm/barrier.h. The code of 64-bit kernels stays the same.

With GCC, e500v1 and e500v2 still get a sync in these places, now with an
entry in the table of lwsync fixups like the other barriers. Other 32-bit
kernels now use the same instruction here as in their other barriers.

Fixes: ae3a197e3d0b ("Disintegrate asm/system.h for PowerPC")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/include/asm/barrier.h | 1 +
 arch/powerpc/include/asm/synch.h   | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/include/asm/barrier.h b/arch/powerpc/include/asm/barrier.h
index 9d2f612cf..ec9a3719f 100644
--- a/arch/powerpc/include/asm/barrier.h
+++ b/arch/powerpc/include/asm/barrier.h
@@ -9,6 +9,7 @@
 
 #ifndef __ASSEMBLER__
 #include <asm/ppc-opcode.h>
+#include <asm/synch.h>
 #endif
 
 /*
diff --git a/arch/powerpc/include/asm/synch.h b/arch/powerpc/include/asm/synch.h
index d0e9765de..ef5b941de 100644
--- a/arch/powerpc/include/asm/synch.h
+++ b/arch/powerpc/include/asm/synch.h
@@ -46,7 +46,7 @@ static inline void ppc_after_tlbiel_barrier(void)
 }
 #endif /* __ASSEMBLER__ */
 
-#if defined(__powerpc64__)
+#if defined(CONFIG_PPC64)
 #    define LWSYNC	lwsync
 #elif defined(CONFIG_PPC_E500)
 #    define LWSYNC					\
-- 
2.54.0 (Apple Git-157)


