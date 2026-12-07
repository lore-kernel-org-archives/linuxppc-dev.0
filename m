Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F9A606A68E
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 08:55:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=TO0EmlOr;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=lAuJFsWC
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjbWl1Zdnz30V0;
	Mon, 07 Dec 2026 19:54:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a0a:51c0:0:12e:550::1"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796633683;
	cv=none; b=ZQybBvsb76bi8rLVzwk1vK21zaTgddjuW9J9uMHbETU7ndaEMtoqriEqUtWO47T0j8sXzUUZ6eqN60OvrIcfdRTut8oJYabOT+Xxc+OdLiCSV/mSZhu6Yk7vf6C3JQKCqZrJTK8q4nuz3K8lQ7jWZ7AzNq4DjlTmCFu+F1s6aNu1M7RRGnZieHdxvjAH7EeF1V665O+6+now5dfcgI3VujsanhdIfO2CCB9l28rLhRbg0yuDLbd0nT5Hu8MgHHP6dfNfnpRktM7+KSvu1nCeCgL1mhbkhAD/f6ewp+XUnnj4QoxvwBW/FfuI0Wz2QaI1rzUugDM2d8tiuQ6xLlsjHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796633683; c=relaxed/relaxed;
	bh=FLF8MzDHMxIi9gVQnwLayDy23WSRHRSRY3x89taFy6I=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=UUcopQZz55dVY6PelGhaRLvNcUx6UBgNpLK8y6qq957Fophrar0H6PdE7Xz4CEQTIJWHJiS2sVxkZNvGzGx9vnn5JVd4jllXg6ufKZFBWvPEMw/aRC4hA5gYnr/y0WIjQT3Wmx5zFY1jDCbI+BhjbmrhlTJlsnuXM5JG5r4qbmOXXzz3ddki0kmgpXD/OuNkmmzq6C2F+E8xpPpp++p4FlcVPQVf4DVXFchBfi+m3mvJMPPG7JjpaQAcZVmkSctLdjGOgjdGoZBxaaG8AFM94xlxijQTi7j35KSWMf2WVzq9JHANcKF523W4e3fMnDdK+RnotTeG2TVu9koW4fF3PQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linutronix.de; dkim=pass (2048-bit key; secure) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=TO0EmlOr; dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=lAuJFsWC; dkim-atps=neutral; spf=pass (client-ip=2a0a:51c0:0:12e:550::1; helo=galois.linutronix.de; envelope-from=t-8ch@linutronix.de; receiver=lists.ozlabs.org) smtp.mailfrom=linutronix.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=TO0EmlOr;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=lAuJFsWC;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linutronix.de (client-ip=2a0a:51c0:0:12e:550::1; helo=galois.linutronix.de; envelope-from=t-8ch@linutronix.de; receiver=lists.ozlabs.org)
Received: from galois.linutronix.de (Galois.linutronix.de [IPv6:2a0a:51c0:0:12e:550::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjbWk3qpdz3bdq
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 19:54:42 +1100 (AEDT)
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796633674;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FLF8MzDHMxIi9gVQnwLayDy23WSRHRSRY3x89taFy6I=;
	b=TO0EmlOrak7xp2MzOMrBSs5uZI/aTINyBiiD+53mSScOSlOiOnZBlL3EuhQEYG4UhDdg9K
	X5FTXidabP4yvjvg8ArbwVsRvzq6SJSihF6cXfymh7sGO+M3A582zUHUt1Vd3Im8RUVmfG
	TOHmCMH6GvrbUOwebRIr8fRlwvwOoufP/+JKzngbRsggk9CaRfjj0INrTYYkDQLGbXzvRi
	XsDBCjb1kRZScBnSjDl98DheevJR5B/5metZs3JPo35duVfXniOyEttBB1uDsM6ZY6HRhd
	+vXRkiO3WNc0aVBSp63FS6XXOjmIjIxkI+bo2Do57ojKg370KIaD8K3oq+28QQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796633674;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FLF8MzDHMxIi9gVQnwLayDy23WSRHRSRY3x89taFy6I=;
	b=lAuJFsWCYoJZe2opg78Fhmu29zXt9hEIRfW3t1ePp9MpJbuQxgPZgNQrc+GUeihrEI/0le
	yzTfR+nn4I0rbkAA==
Date: Mon, 07 Dec 2026 09:54:21 +0100
Subject: [PATCH v2 2/4] x86/vdso: Drop the inclusion of
 asm/vdso/clocksource.h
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261207-vdso-asm-clocksource-v2-2-b18f58d1758b@linutronix.de>
References: <20261207-vdso-asm-clocksource-v2-0-b18f58d1758b@linutronix.de>
In-Reply-To: <20261207-vdso-asm-clocksource-v2-0-b18f58d1758b@linutronix.de>
To: Thomas Gleixner <tglx@kernel.org>, John Stultz <jstultz@google.com>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-csky@vger.kernel.org, 
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 sparclinux@vger.kernel.org, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796633668; l=689;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=3RAP2xIRoMOitNJiQ/PWG0RPhPbv9zhUwuwhtnBbCFw=;
 b=/Sl09fz7Ij7VREMCHSkmyvRrhZWY6/dhWmvXLohFvGtOY75Lbe77pV1zRfL/z+uYAjM4qTWar
 MFmiLTBXRHpAQSuGQaNcfLH0m/NYUDpo4z8EDIiW+Pip4CWxDaZLgUJ
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The inclusion is not necessary.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
Reviewed-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>
---
 arch/x86/include/asm/clocksource.h | 2 --
 1 file changed, 2 deletions(-)

diff --git a/arch/x86/include/asm/clocksource.h b/arch/x86/include/asm/clocksource.h
index dc9dc7b3911a..70f0981d212c 100644
--- a/arch/x86/include/asm/clocksource.h
+++ b/arch/x86/include/asm/clocksource.h
@@ -4,8 +4,6 @@
 #ifndef _ASM_X86_CLOCKSOURCE_H
 #define _ASM_X86_CLOCKSOURCE_H
 
-#include <asm/vdso/clocksource.h>
-
 extern unsigned int vclocks_used;
 
 static inline bool vclock_was_used(int vclock)

-- 
2.56.1


