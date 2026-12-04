Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A880606A32C
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 07:31:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=PNrF7soJ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Qkzx5MnF
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgjpS6wkMz3bdQ;
	Fri, 04 Dec 2026 18:30:56 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796369456;
	cv=none; b=FSZ9ciP/HTjPrHKnHs0WZIAihDYzoNCjBMheW4BJDkMVBK2VfYevAc3kwrYYEpSsHNroZXpxZ3N+uCaFQeYfLm0m+Ek4umHoq95iNIWhIQ2wAA6O6mdhB0bhj2AP5zz0KiU56q/eRGvYBpLCJPqQ4yS227R2bqELbsukrR5OQexTdj4KdlBQmoql/wWgK0MJxdu5R6F8NTc8C3E1Tq5olRXoFg4iej6AEJokEwtM3pIf3a5TXGJMP+DylwSlbI6f+ULRodZfYusBu/e/Ct6ecWRJ8K7QINXETas85fWGY5BK+n+p3hlfc7zOu6YTyi31bZBF6rIVFx3OWLOBKcjMsg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796369456; c=relaxed/relaxed;
	bh=1j4B1ERY4ZS/O/7sB8x3a0Pg9yV2kr2CWauDoHcJ3U0=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=HZk/RQ8QClYsz+FewUHsms/9PanryvDM2an2gQH2ZY0HCq8vR6CS2mJrnAFsxEZLmCUn4P6Kh30oa6e+5OXsgDIvJnvVAzRANhHSxUN9HBrJhmnXfK1D5/q9TRNEDHgXmp79vXHiz5+gJxki91IUe6AVffRhKgUbKzFHqELtnZSpy4EhLHZ8CyW0l21KXK2RYJq9QFPcJMgjuTQAqJNVognn7sW4XZO0fRl78LS4pOJqvXtZQUsf8w+dAIrLwjxmiraVwaZqJfkSoZ9xWjA98xE6z44CGKkwYWTczAuBBfk+bqGSAm8IGzZsy+ZZYvpvSuvnGL1fk5pSEcW1NfU33g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linutronix.de; dkim=pass (2048-bit key; secure) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=PNrF7soJ; dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Qkzx5MnF; dkim-atps=neutral; spf=pass (client-ip=193.142.43.55; helo=galois.linutronix.de; envelope-from=t-8ch@linutronix.de; receiver=lists.ozlabs.org) smtp.mailfrom=linutronix.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=PNrF7soJ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Qkzx5MnF;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linutronix.de (client-ip=193.142.43.55; helo=galois.linutronix.de; envelope-from=t-8ch@linutronix.de; receiver=lists.ozlabs.org)
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgjpR2Svkz3bX3
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 18:30:55 +1100 (AEDT)
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369450;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1j4B1ERY4ZS/O/7sB8x3a0Pg9yV2kr2CWauDoHcJ3U0=;
	b=PNrF7soJ3U8OGsldTdofjcHFa9HOZpif5xfN0w4bdzIoCbK/119FGzVvMmLdp+8S1uD3AW
	fAMuGlVSAhALopbOqN3RJyQBpXq1Tkf+K9PHzQCQh8TKEBSX5r6FEux0Caqa0Y1LRH2e72
	bUwf8DaItR/Fu8MUUnnlXQYLsvSw/AUdGDlBPVsY2isCV/py2ajkGnIyBASy4DCIFqLvLC
	CrWbFJVHd0DQZsgMFZ3UziiwHQY+Pyv+tt9w+mP0h92ACoCsQPW3Zsqc/MZ8aS8zvX0b7y
	s1H2gVoZDowTjtYefoCJMZ49S0O4TnnHTk73XDuMKnbs4RKPZ6SORnvWZGp62g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369450;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1j4B1ERY4ZS/O/7sB8x3a0Pg9yV2kr2CWauDoHcJ3U0=;
	b=Qkzx5MnF+xyUXLAeXpy0ELiftBnLoDGWVBX0P69cYMlrIWfXRVtO0qf4UrZ0veBsQ6Mv3h
	8m9YjdS9YC0bXkBw==
Date: Fri, 04 Dec 2026 08:30:32 +0100
Subject: [PATCH 5/9] powerpc/vdso: Directly include the generic vDSO
 implementations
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
Message-Id: <20261204-vdso-generic-include-v1-5-8f4ed31bfbbd@linutronix.de>
References: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
In-Reply-To: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
To: Thomas Gleixner <tglx@kernel.org>, Andy Lutomirski <luto@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: linux-csky@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369447; l=2610;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=XEfc4F7KLKzRKhBCdfvKkyGNifLGyAsJ3Yp9Q/iFCps=;
 b=QFpeJa7YFwC+bJg/gPXnPi8K2ah7TBed7kyJBFKNoH1uf7Tn8X3X4N3N4YPHZseI4sfdmpVlR
 7G/IBBRqvsmAUpWClBr1QvPh7ZMFDPpe9+FF/3xLGcXHKrPld5CajQO
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The inclusion of the generic vDSO implementation through compiler
arguments is complicated and non-obvious.

Directly include the .c files instead.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
 arch/powerpc/kernel/vdso/Makefile        | 10 +---------
 arch/powerpc/kernel/vdso/vgetrandom.c    |  2 ++
 arch/powerpc/kernel/vdso/vgettimeofday.c |  2 ++
 3 files changed, 5 insertions(+), 9 deletions(-)

diff --git a/arch/powerpc/kernel/vdso/Makefile b/arch/powerpc/kernel/vdso/Makefile
index 0d1a49529885..386eb3778934 100644
--- a/arch/powerpc/kernel/vdso/Makefile
+++ b/arch/powerpc/kernel/vdso/Makefile
@@ -11,19 +11,11 @@ obj-vdso64 = sigtramp64-64.o gettimeofday-64.o datapage-64.o cacheflush-64.o not
 obj-vdso32 += getrandom-32.o vgetrandom-chacha-32.o
 obj-vdso64 += getrandom-64.o vgetrandom-chacha-64.o
 
-ifneq ($(c-gettimeofday-y),)
-  CFLAGS_vgettimeofday-32.o += -include $(c-gettimeofday-y)
 # Go prior to 1.16.x assumes r30 is not clobbered by any VDSO code. That used to be true
 # by accident when the VDSO was hand-written asm code, but may not be now that the VDSO is
 # compiler generated. To avoid breaking Go tell GCC not to use r30. Impact on code
 # generation is minimal, it will just use r29 instead.
-  CFLAGS_vgettimeofday-64.o += -include $(c-gettimeofday-y) $(call cc-option, -ffixed-r30)
-endif
-
-ifneq ($(c-getrandom-y),)
-  CFLAGS_vgetrandom-32.o += -include $(c-getrandom-y)
-  CFLAGS_vgetrandom-64.o += -include $(c-getrandom-y)
-endif
+CFLAGS_vgettimeofday-64.o += $(call cc-option, -ffixed-r30)
 
 # Build rules
 
diff --git a/arch/powerpc/kernel/vdso/vgetrandom.c b/arch/powerpc/kernel/vdso/vgetrandom.c
index cc79b960a541..e164e2052615 100644
--- a/arch/powerpc/kernel/vdso/vgetrandom.c
+++ b/arch/powerpc/kernel/vdso/vgetrandom.c
@@ -7,6 +7,8 @@
 #include <linux/time.h>
 #include <linux/types.h>
 
+#include "../../../../lib/vdso/getrandom.c"
+
 ssize_t __c_kernel_getrandom(void *buffer, size_t len, unsigned int flags, void *opaque_state,
 			     size_t opaque_len)
 {
diff --git a/arch/powerpc/kernel/vdso/vgettimeofday.c b/arch/powerpc/kernel/vdso/vgettimeofday.c
index 4b712fb01a3f..11a69411e04a 100644
--- a/arch/powerpc/kernel/vdso/vgettimeofday.c
+++ b/arch/powerpc/kernel/vdso/vgettimeofday.c
@@ -5,6 +5,8 @@
 #include <linux/time.h>
 #include <linux/types.h>
 
+#include "../../../../lib/vdso/gettimeofday.c"
+
 #ifdef __powerpc64__
 int __c_kernel_clock_gettime(clockid_t clock, struct __kernel_timespec *ts,
 			     const struct vdso_time_data *vd)

-- 
2.56.1


