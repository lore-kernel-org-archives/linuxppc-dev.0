Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55C24606A322
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 07:31:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=x3eLvFn+;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=cz/jm35y
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgjpV4G0pz3bjb;
	Fri, 04 Dec 2026 18:30:58 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796369458;
	cv=none; b=WqwUFdm2j14PczDHJ3agwx8++tk3QWlq3h/Kxs59Vg2X/y0XztFaozk0YjwMItHoyHB652uSvLk223LmkG+dQTh2SaU8dPgPUqR6Px28b9yAldUcb8VO1jPdWoDN38xnQPKt0kZ7oXXbZJ9mwTvwJpAey7bNM7Puw1aKKXUGv+Ki13UyRxRvHegjXwBmL0qGiPGDLnKLpUxmgyj6bQq1NuvSRh8c+ltBZnYewE5rc31/wVLZhcjC1Sr56llAaUsoxK/1nbDuH9BmmivMdKcgUPUK7NbkNvN5ZeoLaLimeRecp2qlCb8KS5qzzZynDVBT9G/InyCqL1YoUQGqKV6+bg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796369458; c=relaxed/relaxed;
	bh=MVTXOIHzLTcZXFdF3HvGCxl3S0VskmQrsJPxiFE5y34=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=UN6n1Tb0gXBSzqRYU5yw19TR/IlUVphlZhKkVnvD/wPPjAWfgYU17KBIQqUt/VC4K5KcOCZWUvrKRvKO2eUsYcRqbV0PM/usiBca48gRXDAn5OjiEf/YFbIFyguKrw93jV45aAciyWCTFFZ6gmlf7SX0+AAvGjPSO0iat3qm/XmfDPU+63u/N23FzHQIYgFfUi2avhtLr/A5NDuMJ+SXhB0Fp66MYZVR3QUVCRy4lR8gSE4WhbLdlFthz3OjliUm1BN+d+/C0rK6cLwH5MUp5pIGVqOMA/0C2cvuWkeUUrALeaUtIpwvGo8wHifJxyAffoEyK+jTAr6jf5keiEMYUg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linutronix.de; dkim=pass (2048-bit key; secure) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=x3eLvFn+; dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=cz/jm35y; dkim-atps=neutral; spf=pass (client-ip=193.142.43.55; helo=galois.linutronix.de; envelope-from=t-8ch@linutronix.de; receiver=lists.ozlabs.org) smtp.mailfrom=linutronix.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=x3eLvFn+;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=cz/jm35y;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linutronix.de (client-ip=193.142.43.55; helo=galois.linutronix.de; envelope-from=t-8ch@linutronix.de; receiver=lists.ozlabs.org)
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgjpS0BFyz3bcb
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 18:30:55 +1100 (AEDT)
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369452;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MVTXOIHzLTcZXFdF3HvGCxl3S0VskmQrsJPxiFE5y34=;
	b=x3eLvFn+dkH9mDWlXPQZBOa/Ta7Uh7zvI2xXk/BuuYBxgrNRuM9kLAVw5UnZgKsYBTgwgU
	pO33HOLEJr7YCClOLKNyPmjKXEGqAYFfR6uqVOVNzIZQt7ODC7sqjdfrfSorqmnGDOl/q+
	Mno6APHZMsI9k2RXVcPPwARqoFHuNNEp0BHZQ1KYZRATPCEj9C6Z399uChaoCrbrRiPrke
	kVgu0GlETqvdrinU8OikqAEqemkYCBIiW2dGf9V6KRLAdTqoo1UdoqcJyyuQHKZTpiqrDx
	I/PQq91pc4qix6XnW+c8ICsKC5xV2qjZCdSnWi6FBbi22GGe2xB7Fp2jqp1gzA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369452;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MVTXOIHzLTcZXFdF3HvGCxl3S0VskmQrsJPxiFE5y34=;
	b=cz/jm35yt4DAyfb0DK7txCtDF+ACuMLCfQ/Xvj8fShShAPHjinXk+N9v1nkPHRgJpVaO5/
	alT63MDHG4qeOCBA==
Date: Fri, 04 Dec 2026 08:30:35 +0100
Subject: [PATCH 8/9] s390/vdso: Directly include the generic vDSO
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
Message-Id: <20261204-vdso-generic-include-v1-8-8f4ed31bfbbd@linutronix.de>
References: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
In-Reply-To: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
To: Thomas Gleixner <tglx@kernel.org>, Andy Lutomirski <luto@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: linux-csky@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369447; l=1454;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=JnGOR5wxBu2+iTye6zNKrBN6FfyPJ7tt7LorDpwShBw=;
 b=Gh8oLyHCQBTRV9H8Gfv2Uc+94wl5JgOn/yxA2FXTyL6Zivs2qLn1Buip9+GJjOo0Fi1Ysgji0
 LGDOFl2nXVbA94USXpV0b/VwasIbUZS087PtRFdDG/uFulg5TcpOuXr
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

gettimeofday.c already used this pattern.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
 arch/s390/kernel/vdso/Makefile     | 4 ----
 arch/s390/kernel/vdso/vgetrandom.c | 2 ++
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/arch/s390/kernel/vdso/Makefile b/arch/s390/kernel/vdso/Makefile
index 54bcf2984ca1..8c43fde99151 100644
--- a/arch/s390/kernel/vdso/Makefile
+++ b/arch/s390/kernel/vdso/Makefile
@@ -10,10 +10,6 @@ CFLAGS_REMOVE_getcpu.o = $(VDSO_CFLAGS_REMOVE)
 CFLAGS_REMOVE_vgetrandom.o = $(VDSO_CFLAGS_REMOVE)
 CFLAGS_REMOVE_vdso_generic.o = $(VDSO_CFLAGS_REMOVE)
 
-ifneq ($(c-getrandom-y),)
-	CFLAGS_vgetrandom.o += -include $(c-getrandom-y)
-endif
-
 # Build rules
 
 targets := $(obj-vdso) $(obj-cvdso) vdso.so vdso.so.dbg
diff --git a/arch/s390/kernel/vdso/vgetrandom.c b/arch/s390/kernel/vdso/vgetrandom.c
index b5268b507fb5..dd7e0fd50d44 100644
--- a/arch/s390/kernel/vdso/vgetrandom.c
+++ b/arch/s390/kernel/vdso/vgetrandom.c
@@ -4,6 +4,8 @@
 #include <uapi/asm-generic/errno.h>
 #include "vdso.h"
 
+#include "../../../../lib/vdso/getrandom.c"
+
 ssize_t __kernel_getrandom(void *buffer, size_t len, unsigned int flags, void *opaque_state, size_t opaque_len)
 {
 	if (test_facility(129))

-- 
2.56.1


