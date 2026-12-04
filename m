Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5461E606A32F
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 07:31:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Pu+tqwWV;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=FiXo5bgF
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgjpQ44wtz2yTK;
	Fri, 04 Dec 2026 18:30:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a0a:51c0:0:12e:550::1"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796369454;
	cv=none; b=mWecBuMcQ9eqqv6C3wvLxxQKydgRAwvYaJmdb48xl6GSYy6izcAWWx/R5G+tst09fXHy9cd44nrlO3/xGluIn8pDVGmwsYiRcgOMXv/QNEIoCVoZ/HZF1yRM/rlAYVs6B5D3chXDAXgUhq1wJQj4kG3rrdHKn/stYA/OnWlII7ApPCBOXsoiSUJRxmDOqrgAfMo9dEdgekjh64/I9JQ/Ex5JguaZiPLISSecEOw4kJP5bVGOd0Zvy3pr0Nb9nmZpBmxCxds5+Pn+cZ7cRwI++LgzzPu+RPr79PzAfnFexhIOVYxpfeqSsQke/RZ6YAc4iFMPeUw9PQNF017prW2/aw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796369454; c=relaxed/relaxed;
	bh=F+ET2vfkBj+K8Or5+/M3VT/lYmlDSCbRsvYIMkuHGAA=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=kFhc7POXy1/sU/de8NCBQpbtKyzz89eA58alv4QJgB3BijHjunS+d9Go/myex83ENQ8eMWBA3BDdQllLqaVn1zw5fnC0Iuj3qYuSRh6lHXKuVeAbb1DHfIpsfkUpiizVD7ivIxokiE7t9FmylsNb3g2O+5/jyXHB572t/HI3+85fln3GMk1ARwRPaZ8eFACUn7xMwmKwcNjHc6Qf7qET6H4M2PLkqZZotGiwMQTa4qkSQY3nbGTtHw87qIQQGbbO0GSR7akY2iZp7udlRayUt5xNkeMHjJT2KU1Y0cwJxoYyIJZe6tkFf3pVugpXpjsRHDJuP9+7lflBBAb++TOAoA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linutronix.de; dkim=pass (2048-bit key; secure) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Pu+tqwWV; dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=FiXo5bgF; dkim-atps=neutral; spf=pass (client-ip=2a0a:51c0:0:12e:550::1; helo=galois.linutronix.de; envelope-from=t-8ch@linutronix.de; receiver=lists.ozlabs.org) smtp.mailfrom=linutronix.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Pu+tqwWV;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=FiXo5bgF;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linutronix.de (client-ip=2a0a:51c0:0:12e:550::1; helo=galois.linutronix.de; envelope-from=t-8ch@linutronix.de; receiver=lists.ozlabs.org)
Received: from galois.linutronix.de (Galois.linutronix.de [IPv6:2a0a:51c0:0:12e:550::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgjpP4LK9z2yPq
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 18:30:53 +1100 (AEDT)
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369450;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=F+ET2vfkBj+K8Or5+/M3VT/lYmlDSCbRsvYIMkuHGAA=;
	b=Pu+tqwWVe7WE8U8QwI+xQADpO37GDAAT+O7ugSLCDdqC07N3CndpHYpZ9Vfac86Ks1gV3u
	4BLPEos5DXZyiL4C6zPTFgdQH0Lh911naZkTmXqpGWCGzZWSxhyodvfXFixdBYk7jwqEcR
	GS+OR3CFEmPoKVwqKpyrVspM0fwsiFHRZqaaH0OuJ4VIbzfGYqVa2QdKT88Pc8PyASF41M
	9VBmNNFLCRqOEZ165vbaKuCzkKMf3GvxcJzq4rs8u/p4mhj/8QTa+YvATRHCFVbAq2Ozv1
	31qKNx0TXkRbmdW3swl80iv28xYMlLkPsoaEuWDOhtmTL3xQMBwLDklLz1ICPA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369450;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=F+ET2vfkBj+K8Or5+/M3VT/lYmlDSCbRsvYIMkuHGAA=;
	b=FiXo5bgFE3yWMTEjUajqg6j1PORldx10MPus73+oCrCYFxkKsJrRutw/2Xmtbxp9iEyeow
	AAZXNLl/09lXexCQ==
Date: Fri, 04 Dec 2026 08:30:31 +0100
Subject: [PATCH 4/9] LoongArch: vDSO: Directly include the generic vDSO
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
Message-Id: <20261204-vdso-generic-include-v1-4-8f4ed31bfbbd@linutronix.de>
References: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
In-Reply-To: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
To: Thomas Gleixner <tglx@kernel.org>, Andy Lutomirski <luto@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: linux-csky@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369447; l=2054;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=liUdTD3LeIWDg9uYZteMpzTzYtMli2R6jkA62MhZML8=;
 b=tg7QCJHnrPAJWlq64fErqBkPSVzwiyfIYxHjqM2zZ3mANSxXrddWoBTYJ5YD+krVOCtjFdw81
 UP7bpKbtQuwAchYQjybzT0hsaioDnc9S0Jwm1Z5RPt38er6cuKNr9Sp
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
 arch/loongarch/vdso/Makefile        | 8 --------
 arch/loongarch/vdso/vgetrandom.c    | 2 ++
 arch/loongarch/vdso/vgettimeofday.c | 2 ++
 3 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/arch/loongarch/vdso/Makefile b/arch/loongarch/vdso/Makefile
index 0b84892d084b..7244c6b157a4 100644
--- a/arch/loongarch/vdso/Makefile
+++ b/arch/loongarch/vdso/Makefile
@@ -34,14 +34,6 @@ cflags-vdso := $(ccflags-vdso) \
 aflags-vdso := $(ccflags-vdso) \
 	-D__ASSEMBLY__ -Wa,-gdwarf-2
 
-ifneq ($(c-gettimeofday-y),)
-  CFLAGS_vgettimeofday.o += -include $(c-gettimeofday-y)
-endif
-
-ifneq ($(c-getrandom-y),)
-  CFLAGS_vgetrandom.o += -include $(c-getrandom-y)
-endif
-
 # VDSO linker flags.
 ldflags-y := -Bsymbolic --no-undefined -soname=linux-vdso.so.1 \
 	$(filter -E%,$(KBUILD_CFLAGS)) -shared --build-id --eh-frame-hdr -T
diff --git a/arch/loongarch/vdso/vgetrandom.c b/arch/loongarch/vdso/vgetrandom.c
index d5f258ac4a36..e72cdde0b8db 100644
--- a/arch/loongarch/vdso/vgetrandom.c
+++ b/arch/loongarch/vdso/vgetrandom.c
@@ -4,6 +4,8 @@
  */
 #include <linux/types.h>
 
+#include "../../../lib/vdso/getrandom.c"
+
 ssize_t __vdso_getrandom(void *buffer, size_t len, unsigned int flags, void *opaque_state, size_t opaque_len)
 {
 	return __cvdso_getrandom(buffer, len, flags, opaque_state, opaque_len);
diff --git a/arch/loongarch/vdso/vgettimeofday.c b/arch/loongarch/vdso/vgettimeofday.c
index 0885c1f3a89d..250d188b65af 100644
--- a/arch/loongarch/vdso/vgettimeofday.c
+++ b/arch/loongarch/vdso/vgettimeofday.c
@@ -7,6 +7,8 @@
 #include <linux/types.h>
 #include <vdso/gettime.h>
 
+#include "../../../lib/vdso/gettimeofday.c"
+
 int __vdso_clock_gettime(clockid_t clock, struct __kernel_timespec *ts)
 {
 	return __cvdso_clock_gettime(clock, ts);

-- 
2.56.1


