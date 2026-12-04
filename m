Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF5C606A695
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 07:31:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=lNZmLmkB;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=sdJNLDsD
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgjpP6DJ9z2yQl;
	Fri, 04 Dec 2026 18:30:53 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796369453;
	cv=none; b=OAqXnHlub5q7KBI2EeB9n48eiDlZiQraufTAQyUWmo8MvGoGJ0v3ZMyoryweGmoeh7Wr9HaxgDIwboe9H4TjdQmDms8JAoYDAc9XaWi+6AnmJJwmbpBl16eJSHZm4WO7yTbly2hB9n6nrjm8WfPJIx2BMopmmH1qy2x+EUHiBYWYvVtWFugtWGh0ndjuTIv0ZZlLDNTeSxE7WvFrVKUx3oWiwjbxhMmqbHD3RqVB/j3HUCbi/Xft/Xma/lUbf8I1MNmwwfPAjzha6T7kxV1NsHSznU9OsN10KWJeQBbr/Bt79pNh7bValKlFsFSTgJC761dCdsdb4JQyYwKz4qFCAw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796369453; c=relaxed/relaxed;
	bh=L0aGZ4Fso3870MXqX0Efn+lHPPoTGBz8PKP3XNBU+WQ=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=JO/XKNvbC/evqCB8m/5imLt/+9YrNxCY2u+7+QhgFvmk53J5xq8aHVM0F8LvxXDhnSioJ2CAceHCAH1MB/FhYAzhlAfZy5xnn5q99WGMRKb68KB7vnVhzf7uTFJfHEG7RmlqpZjJT2xu4YbGWEmzJtznRhVN3GUoxLyguL+FCo6IdNbWvTdDosfVO+KXPWFcEpJjl5Do6NE1KmJssBDXPrc8I5k4DNk7b3Usxzo7+XqA3im7RY+yXQr///PlQyXwZSKn12jHCQi+5vqDcO7q1dp8Kdci4ZlnsnjCy400mXzdj7WOer20qu7X2OyYD0U8+3i2Ssff524wBqymh1FlrQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linutronix.de; dkim=pass (2048-bit key; secure) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=lNZmLmkB; dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=sdJNLDsD; dkim-atps=neutral; spf=pass (client-ip=193.142.43.55; helo=galois.linutronix.de; envelope-from=t-8ch@linutronix.de; receiver=lists.ozlabs.org) smtp.mailfrom=linutronix.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=lNZmLmkB;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=sdJNLDsD;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linutronix.de (client-ip=193.142.43.55; helo=galois.linutronix.de; envelope-from=t-8ch@linutronix.de; receiver=lists.ozlabs.org)
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgjpN2jSSz2y89
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 18:30:52 +1100 (AEDT)
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369449;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=L0aGZ4Fso3870MXqX0Efn+lHPPoTGBz8PKP3XNBU+WQ=;
	b=lNZmLmkB9nSxbZNeFrYHKQG4lD7GX0cSzdou+shIcwCx9N9jn6LncSiSnWunbt3oJRfLDw
	G5k8bDkL0Gsa6Ss+Qe8hvgGpzYKmxao/LX6lnQiLxqqjTl0khhGhdwRcvRfLEdPIBjRktC
	ZysADIOLL7eKCpJH1YhG00GlHBf/YGssSbd5Awn8fXcQrZ0yaOuE72CoKxqDiQUGQ6CR0O
	kCZpAfPxC+tdhOvzy3XKel968pJLxsRC7K+9Tk08Jivr/ypUTraL6MtXnUGLHrqlwcFir5
	7Hsy3K4SNc5DNTVADErUkw2Zcs+DieacRHeFqbCXlmTKB4I50euGz5o7JnaY9w==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369449;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=L0aGZ4Fso3870MXqX0Efn+lHPPoTGBz8PKP3XNBU+WQ=;
	b=sdJNLDsDB2neCBenccDIhQ9XYGxaryhqBoS8SfM1YELa5L8aaA+lDozYWdqOXLGvaqwm+p
	WqPTKAgg9d/OJgCg==
Date: Fri, 04 Dec 2026 08:30:29 +0100
Subject: [PATCH 2/9] arm64/vdso: Directly include the generic vDSO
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
Message-Id: <20261204-vdso-generic-include-v1-2-8f4ed31bfbbd@linutronix.de>
References: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
In-Reply-To: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
To: Thomas Gleixner <tglx@kernel.org>, Andy Lutomirski <luto@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: linux-csky@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369447; l=3195;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=TmZxgfp85eUyCPXrgd/WTq83PKEDLMiFmJdPM41y5Fw=;
 b=ZRXgacTK48Te7Fjyj5UzpuRd7X6ZqUOXa3Cs0Z8BVFFkQeZYk1gceL1OQR3gboBOpALIfA8kr
 TvSkPPnlZ93BZJblQNtKDD1h3sbfg+PpMEaB0DcGZmuOLTBKSubwnOa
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
 arch/arm64/kernel/vdso/Makefile          | 8 --------
 arch/arm64/kernel/vdso/vgetrandom.c      | 2 ++
 arch/arm64/kernel/vdso/vgettimeofday.c   | 2 ++
 arch/arm64/kernel/vdso32/Makefile        | 4 ----
 arch/arm64/kernel/vdso32/vgettimeofday.c | 2 ++
 5 files changed, 6 insertions(+), 12 deletions(-)

diff --git a/arch/arm64/kernel/vdso/Makefile b/arch/arm64/kernel/vdso/Makefile
index f6619e1cb2ce..b119f08a14da 100644
--- a/arch/arm64/kernel/vdso/Makefile
+++ b/arch/arm64/kernel/vdso/Makefile
@@ -49,14 +49,6 @@ CFLAGS_REMOVE_vgetrandom.o = $(CC_FLAGS_REMOVE_VDSO)
 CFLAGS_vgettimeofday.o = $(CC_FLAGS_ADD_VDSO)
 CFLAGS_vgetrandom.o = $(CC_FLAGS_ADD_VDSO)
 
-ifneq ($(c-gettimeofday-y),)
-  CFLAGS_vgettimeofday.o += -include $(c-gettimeofday-y)
-endif
-
-ifneq ($(c-getrandom-y),)
-  CFLAGS_vgetrandom.o += -include $(c-getrandom-y)
-endif
-
 targets += vdso.lds
 CPPFLAGS_vdso.lds += -P -C -U$(ARCH)
 
diff --git a/arch/arm64/kernel/vdso/vgetrandom.c b/arch/arm64/kernel/vdso/vgetrandom.c
index 832fe195292b..e77f45e1fa1d 100644
--- a/arch/arm64/kernel/vdso/vgetrandom.c
+++ b/arch/arm64/kernel/vdso/vgetrandom.c
@@ -2,6 +2,8 @@
 
 #include <uapi/asm-generic/errno.h>
 
+#include "../../../../lib/vdso/getrandom.c"
+
 typeof(__cvdso_getrandom) __kernel_getrandom;
 
 ssize_t __kernel_getrandom(void *buffer, size_t len, unsigned int flags, void *opaque_state, size_t opaque_len)
diff --git a/arch/arm64/kernel/vdso/vgettimeofday.c b/arch/arm64/kernel/vdso/vgettimeofday.c
index 9941c5b04f15..090e6a45751d 100644
--- a/arch/arm64/kernel/vdso/vgettimeofday.c
+++ b/arch/arm64/kernel/vdso/vgettimeofday.c
@@ -6,6 +6,8 @@
  *
  */
 
+#include "../../../../lib/vdso/gettimeofday.c"
+
 int __kernel_clock_gettime(clockid_t clock, struct __kernel_timespec *ts);
 int __kernel_gettimeofday(struct __kernel_old_timeval *tv, struct timezone *tz);
 int __kernel_clock_getres(clockid_t clock_id, struct __kernel_timespec *res);
diff --git a/arch/arm64/kernel/vdso32/Makefile b/arch/arm64/kernel/vdso32/Makefile
index 00efdc5d2354..f521d5e4b5cd 100644
--- a/arch/arm64/kernel/vdso32/Makefile
+++ b/arch/arm64/kernel/vdso32/Makefile
@@ -95,10 +95,6 @@ hostprogs := $(munge)
 c-obj-vdso := note.o
 c-obj-vdso-gettimeofday := vgettimeofday.o
 
-ifneq ($(c-gettimeofday-y),)
-VDSO_CFLAGS_gettimeofday_o += -include $(c-gettimeofday-y)
-endif
-
 VDSO_CFLAGS_REMOVE_vgettimeofday.o = $(CC_FLAGS_FTRACE) -Os
 
 # Build rules
diff --git a/arch/arm64/kernel/vdso32/vgettimeofday.c b/arch/arm64/kernel/vdso32/vgettimeofday.c
index 12d0255cc2cf..1e3f141f0fd4 100644
--- a/arch/arm64/kernel/vdso32/vgettimeofday.c
+++ b/arch/arm64/kernel/vdso32/vgettimeofday.c
@@ -8,6 +8,8 @@
 #define BUILD_VDSO32_64
 #include <vdso/gettime.h>
 
+#include "../../../../lib/vdso/gettimeofday.c"
+
 #ifdef CONFIG_COMPAT_32BIT_TIME
 int __vdso_clock_gettime(clockid_t clock,
 			 struct old_timespec32 *ts)

-- 
2.56.1


