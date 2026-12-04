Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B52AF606A33F
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 07:30:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=U8zj+5Bv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=2fAXk9qh
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgjpN6bj6z2yLP;
	Fri, 04 Dec 2026 18:30:52 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796369452;
	cv=none; b=EcjYw373zUsONOZW9QjUo7THfa6LEcLSTi87VFmMVCGLNtUTLwR+9OpU25a4qLkRIHxUHddliEDt6oA/snRFSR2MmOHILDx+RCzCxBKGsJwgMAJkR5VKPF+s3tF9YEtMvpr8oRy6Z1QlKqCK7vx8fcoB9pQwwYLXOd8ms1uXz2jHOWMsdflquBA24fE56ylaIOGOeD05z2KllUPA0/MP63DYByc97nV/yw94Ptl8eMM3NPQwtTNFQVLZMvv7A3Ah39WOxWVTgGNLQ3fomLRxtWiKG4pQOSCuLGAutZA2A/6+Ps1vE+lF+cSgVoiUxeGeiDMkiSA6ZuL17Ian6LK8Qg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796369452; c=relaxed/relaxed;
	bh=RNDLLKuKLdQNk5Xf7B3o/7BU7gcyIBEKNBgnkS8I6+U=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=XjgsL2ziI7RMxBjU08G7ogmNBxwWRHwWTV+nv9TQphGwPWiWh8rI6z+1Kc9VXCnMBJ7bRMQFq9mOnij2cWnPiqgZtNrZ5S3GcR9cuwx2pzy+nfYnuheQMwlVI//MqczqcSVPBDIKSQH9KkygTuO3kxi9X8DE5zWbPi3U42V8oZHTTE379q2u0NCyjXGkrytOZA+td3budnP+vSp2ptS5t4ZJY1WU/Qqtg9PO9nFK0IReMzTDiE2LxbvlzO/3nGl9KY9TBsGn1IRLLORvxVZF9k3X1Zu90vS8wlDuK+saWbYGR0iDuep6X1bNHOe988Hy6Mb+qMqGIKy+eC1vE4nuHQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linutronix.de; dkim=pass (2048-bit key; secure) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=U8zj+5Bv; dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=2fAXk9qh; dkim-atps=neutral; spf=pass (client-ip=193.142.43.55; helo=galois.linutronix.de; envelope-from=t-8ch@linutronix.de; receiver=lists.ozlabs.org) smtp.mailfrom=linutronix.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=U8zj+5Bv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=2fAXk9qh;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linutronix.de (client-ip=193.142.43.55; helo=galois.linutronix.de; envelope-from=t-8ch@linutronix.de; receiver=lists.ozlabs.org)
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgjpM5sQGz2y2J
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 18:30:51 +1100 (AEDT)
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369448;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RNDLLKuKLdQNk5Xf7B3o/7BU7gcyIBEKNBgnkS8I6+U=;
	b=U8zj+5BvQsPpZP9hVXy5CFUPx8mYNQ2hRKp+Ev2Pge+KOrJeQkrNkIer/6PHYomdvJQYck
	cioi/5v8Ef/iPhZR1htYyzVF6oYNhWaBb4gJ/cXzHZ+cXVd5DY4dzRkYPmCtOsK3YHq7B7
	w0Vkmj773+DESRQsVnxtrR7ocfaiddqsrUd8fpcdsBTvwni+9rkRVzCg629P7yJ1c8bZQW
	3XinIj8nLg6x4Iim2kX8yjuQ4aTao5vFlkQiuq5sEpoDrD+gkuihxnnnG/ZHdlHA9XFXF4
	U+SjsH3FZz46IviRmFqLR56j/iW0g+7hSW7fWWreZsty5fLLrqwF2eryqLvKMw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369448;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RNDLLKuKLdQNk5Xf7B3o/7BU7gcyIBEKNBgnkS8I6+U=;
	b=2fAXk9qheEKyFNhsoikmbnFbZRSjGo88zzoFWGjCumrxQb1Bu2mCjT8dgYfxqkNciiBDrQ
	304l5LQ87Xu20RDg==
Date: Fri, 04 Dec 2026 08:30:28 +0100
Subject: [PATCH 1/9] csky/vdso: Remove all gettimeofday() remnants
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
Message-Id: <20261204-vdso-generic-include-v1-1-8f4ed31bfbbd@linutronix.de>
References: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
In-Reply-To: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
To: Thomas Gleixner <tglx@kernel.org>, Andy Lutomirski <luto@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: linux-csky@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369447; l=1166;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=P1bBpiVY/SEYbt+H7ZyVFUAWqX0Sm2B4mUcTfRXPTUs=;
 b=Voh8OOp7KZwfrG2/WkL1FQEysLk7Wf9RYNRDs+QiqmHzmIhX94uP61uksM0WxNS0DlisG+3by
 g+mWwXmMc1HCe+X/bBt6cY6OJJRuJvYyRjuEa8jBATI8Xjw2GqyCPel
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The CSKY vDSO does not support gettimeofday() anymore.

Remove the remaining, dead build integrations.

Fixes: cf12469600fe ("csky/vdso: Remove gettimeofday() and friends from VDSO")
Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
 arch/csky/kernel/vdso/Makefile | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/arch/csky/kernel/vdso/Makefile b/arch/csky/kernel/vdso/Makefile
index a3042287a070..77c70851318a 100644
--- a/arch/csky/kernel/vdso/Makefile
+++ b/arch/csky/kernel/vdso/Makefile
@@ -1,19 +1,12 @@
 # SPDX-License-Identifier: GPL-2.0-only
 
-# Include the generic Makefile to check the built vdso.
-include $(srctree)/lib/vdso/Makefile.include
-
 # Symbols present in the vdso
 vdso-syms  += rt_sigreturn
 
 # Files to link into the vdso
 obj-vdso = $(patsubst %, %.o, $(vdso-syms)) note.o
 
-ifneq ($(c-gettimeofday-y),)
-	CFLAGS_vgettimeofday.o += -include $(c-gettimeofday-y)
-endif
-
-ccflags-y := -fno-stack-protector -DBUILD_VDSO32
+ccflags-y := -fno-stack-protector
 
 # Build rules
 targets := $(obj-vdso) vdso.so vdso.so.dbg vdso.lds vdso-dummy.o

-- 
2.56.1


