Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 656E1606A330
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 07:31:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=uSOyOSCv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=0nyOZQHv
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgjpQ0tF6z2yRM;
	Fri, 04 Dec 2026 18:30:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a0a:51c0:0:12e:550::1"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796369453;
	cv=none; b=CngPf/jmxwbFcFtMax7XH4S03tLxtM6VHgylYX3jClhOOwh1eB0D++5pbKoUxBeIs817Iiy1BT4C323yoRSFhfjsDqtfFnGg+xsdBEV6rf7OVpHc91EGr75sYNcmK5WSMwK7IhzP3bjm+qSPv1SWIaUkXIOtHp/bp+1DMMfgUpk78OaxokuqMmVGOThertPIzRzjh1vvpq5iR46gTuv2rerr/pBDOZ85Egxjb5wU4CKepPLRgnPEyUWs8CJbRLwKD57yXgoSBRl4YYf5YRKrMDL/S17DoZdVwQ0k3A1eW2+mkPMnpNEmLQV/eFlXx7ECH1PfZB8wA2V6lRaf+EhyJw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796369453; c=relaxed/relaxed;
	bh=xJOeRkgceIUdpzYP9G/bZ6yca3yDzgtqmhsXCy54I34=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=gY1OvNK3jANVTAMjtLjMrz9fXp7a6TKl/1SsvLX8DQRhatD/3YqHcOjNMT7kjJCoL3L+JJUE3CN/nKsVzMpIlHXc3EMaBRVpQ5MvvTz37DKx2rfhmOBsTjVCJfMLVTh01wxO+jWRf2SqvDLwizB0kVz2kD3no/ZCPqHYyK7cW9VQmEkY4ff/fVZ+HVKN+igodKH9JF99Yqop/hsycGr7kaQcVoKQQbfbN/JsW40luK58weUELb5deuudh88NldYfcxWl+HHGVpl1QB0ldvH9r1dcy7wkMTHWwAgtJoZvY2hQYj905oa0ZYIUxDvttx9HaBEGkLOBghD0J5KVk8j28g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linutronix.de; dkim=pass (2048-bit key; secure) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=uSOyOSCv; dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=0nyOZQHv; dkim-atps=neutral; spf=pass (client-ip=2a0a:51c0:0:12e:550::1; helo=galois.linutronix.de; envelope-from=t-8ch@linutronix.de; receiver=lists.ozlabs.org) smtp.mailfrom=linutronix.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=uSOyOSCv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=0nyOZQHv;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linutronix.de (client-ip=2a0a:51c0:0:12e:550::1; helo=galois.linutronix.de; envelope-from=t-8ch@linutronix.de; receiver=lists.ozlabs.org)
Received: from galois.linutronix.de (Galois.linutronix.de [IPv6:2a0a:51c0:0:12e:550::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgjpP0GP6z2yLY
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 18:30:52 +1100 (AEDT)
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369449;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xJOeRkgceIUdpzYP9G/bZ6yca3yDzgtqmhsXCy54I34=;
	b=uSOyOSCvdf6WyiRhOsv3oENIDqTV5i1JOyUv/VBiMvLYS2SO1MdBLe7YAd22gix+V3bMch
	hwp/oYogG0F7oXj9Z8vFhC/QKIp2Q9dMIQXKm4I5e7I02+sJZqDTDZW36oLiERPQmny6cZ
	/f13yH/pNhvN6OwujeJ4tGLL8rg6yIz9ij9e1+m6Tg3qsKdzKNoFCYzECDKQ7EwkQO5C6Z
	b26YxZf7ZWrktZXm76DMpmZYVz3EhvBnDEP9/SK7Eh2C8jbkojFJ/9NtvSzqCbUqItDQgY
	EW2SCGqmdQXf8EdVJcW2+inJptM8RBp9bZrTF/wqIeyeWC3qIr3mWBnMXOaL9A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369449;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xJOeRkgceIUdpzYP9G/bZ6yca3yDzgtqmhsXCy54I34=;
	b=0nyOZQHvGy2Uut7mKjdMcTUnev5Nnl7EfuhEtZfItJrtN4nCX1EAJ/gtR88PlyXYSxEZnv
	DJk7dCwMqZZY94Ag==
Date: Fri, 04 Dec 2026 08:30:30 +0100
Subject: [PATCH 3/9] ARM: vdso: Directly include the generic vDSO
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
Message-Id: <20261204-vdso-generic-include-v1-3-8f4ed31bfbbd@linutronix.de>
References: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
In-Reply-To: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
To: Thomas Gleixner <tglx@kernel.org>, Andy Lutomirski <luto@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: linux-csky@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369447; l=1359;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=F6UZtDu8SROXoRnM7acOTn3rnASk7trOXcE0iDERwiQ=;
 b=lvJ/odU8deKS6hPBuV4T5pp/33RMReQ4znzsIYvbQnGHzqEwMKlNIePKGplPLVuJrntVu2xPt
 YXKFTMNQk8JBZ1goQzPBdu2F5t9iCc8aEwT8CFj23Yi1C53UiDfz+B3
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
 arch/arm/vdso/Makefile        | 4 ----
 arch/arm/vdso/vgettimeofday.c | 2 ++
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/arch/arm/vdso/Makefile b/arch/arm/vdso/Makefile
index cf8cd39ab804..c1dc650672bf 100644
--- a/arch/arm/vdso/Makefile
+++ b/arch/arm/vdso/Makefile
@@ -27,11 +27,7 @@ CFLAGS_REMOVE_vdso.o = -pg
 
 # Force -O2 to avoid libgcc dependencies
 CFLAGS_REMOVE_vgettimeofday.o = -pg -Os $(RANDSTRUCT_CFLAGS) $(KSTACK_ERASE_CFLAGS) $(GCC_PLUGINS_CFLAGS)
-ifeq ($(c-gettimeofday-y),)
 CFLAGS_vgettimeofday.o = -O2
-else
-CFLAGS_vgettimeofday.o = -O2 -include $(c-gettimeofday-y)
-endif
 
 # Force dependency
 $(obj)/vdso.o : $(obj)/vdso.so
diff --git a/arch/arm/vdso/vgettimeofday.c b/arch/arm/vdso/vgettimeofday.c
index 3eebeddbfd18..610f09301f39 100644
--- a/arch/arm/vdso/vgettimeofday.c
+++ b/arch/arm/vdso/vgettimeofday.c
@@ -10,6 +10,8 @@
 #include <asm/unwind.h>
 #include <vdso/gettime.h>
 
+#include "../../../lib/vdso/gettimeofday.c"
+
 #ifdef CONFIG_COMPAT_32BIT_TIME
 int __vdso_clock_gettime(clockid_t clock,
 			 struct old_timespec32 *ts)

-- 
2.56.1


