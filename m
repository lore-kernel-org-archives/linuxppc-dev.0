Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC88F606A322
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 07:31:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=FPmb3o6E;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=I/Zxn/KZ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgjpW07rYz3bl6;
	Fri, 04 Dec 2026 18:30:59 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a0a:51c0:0:12e:550::1"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796369458;
	cv=none; b=HYp99UG3bBBci03QX5Ov+tas/nMJyoncwxg/js8j+El8RZMwSzA/LVBTqQ3nY0Gd+XJbKdj48lCnMzyAwXR8uy79VwBqy05c32F5RAJyesmBlODM6fd6y4LETGHLa97LqHnzI2CGug1+sO3pVFmYj1O5Lk7CW6N5wldrio06jJbo2U+PfzrxPVbagkopqWwLdW66ikCZWrc38C6KpRK7WMQyX418fuzcsJUEJIC7yhfYT5xdKHVes2FoDuIQ9Z1MjU6LVvMD+peBcfv3aL5gIqWqV8JPQ2X4Ezf/6mV6dCbPCjkShK1CV7NSr5YZvpe39bogWXOEDNfsgY9nSUz1xQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796369458; c=relaxed/relaxed;
	bh=2zdkSpqYJqAMVYTIQ4ZKQ2AeSNwFaFz5e14AZwa4bYQ=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=CNCpGAtNzjEuoLqAI9jHS4czSV2SuP6aAqQIWUN8P5EPI800qT6i7rHi0VdM5irkck8C802wIA1TIJJGDxcw/kvo8JmEm7E5l70FIl4gaG9qWZGgNfR6tQogxEerR0RjVxD/lcCQSATxFuX/7MWRhE4QgsViNr/U3fCKMzAZLy/Lrj0ztceGT49/XEt8aQn+5AQkp2dZUcz6tCeNr0MBlc6NDkfY5HZb/yaeTFSLoRGXS2cbMPZEqlQhzax++96VIvW93zinbJ4xTWDiWuUf2Cm4d/IGKuZ5eJRarz8n4Mz7x4BlKQ63rIZe8+uV0bxOuzrT4lmjH1hJFD5cARQBEQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linutronix.de; dkim=pass (2048-bit key; secure) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=FPmb3o6E; dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=I/Zxn/KZ; dkim-atps=neutral; spf=pass (client-ip=2a0a:51c0:0:12e:550::1; helo=galois.linutronix.de; envelope-from=t-8ch@linutronix.de; receiver=lists.ozlabs.org) smtp.mailfrom=linutronix.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=FPmb3o6E;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=I/Zxn/KZ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linutronix.de (client-ip=2a0a:51c0:0:12e:550::1; helo=galois.linutronix.de; envelope-from=t-8ch@linutronix.de; receiver=lists.ozlabs.org)
Received: from galois.linutronix.de (Galois.linutronix.de [IPv6:2a0a:51c0:0:12e:550::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgjpS31fDz3bd0
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 18:30:56 +1100 (AEDT)
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369452;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2zdkSpqYJqAMVYTIQ4ZKQ2AeSNwFaFz5e14AZwa4bYQ=;
	b=FPmb3o6EO8sxfPofGI646mVNhpzjpqnAjGtKyej71uXIrQhwzyt5Cb2S55XTkw1YU6QR31
	8sodCc7j5ySG68b+H1LsSJh7P+IOy+xRBIq8DcoYiZZlfGoriPLbm+pEZyoG5fe4cR5mzY
	NMstGT0ofXJBLfHnQlSDtVSMAOm1+0ChrUOAxdZInj2rZ7yyqbGWrtzBtXrn9C2z0JaD5r
	hbkqy/vemeCsL9/LOzYKpNi690e6iBRxLPxx6Fe9tUganH3Dg8KgoyuVKydVIu/nRR5iN3
	0+bVmlcdVLArD1+ZsGi9FFNewQtZvw1lruXIAivI3mE3/+wFmJvg4ZuU426jCQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369452;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2zdkSpqYJqAMVYTIQ4ZKQ2AeSNwFaFz5e14AZwa4bYQ=;
	b=I/Zxn/KZr41/ExQKYDoR8YVGwyssuSm/bFKIrdzJWBECxZ1CLjLjYFXTw3n3UGjU0mF1Mw
	Z6AE5VtoZwil91DA==
Date: Fri, 04 Dec 2026 08:30:36 +0100
Subject: [PATCH 9/9] vdso: Drop the old inclusion machinery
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
Message-Id: <20261204-vdso-generic-include-v1-9-8f4ed31bfbbd@linutronix.de>
References: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
In-Reply-To: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
To: Thomas Gleixner <tglx@kernel.org>, Andy Lutomirski <luto@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: linux-csky@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369447; l=940;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=IfXcrhU1ofRFzs4gxXq+r0Md0wfWBE8lh1+UpnK7xfI=;
 b=dqQGpccIvixgvbjlHLDVKqWaHFEnMGW3O6QTbl/zh9wEbHIYe8q6lHFtMa9vndqA5bFGx0wQy
 hbWkGIRoc0yDKUsBM8p7/FgJNX9XZ5K8XJUkCG0dYWTbiK31irLZTk8
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

All users have been replaced by direct inclusions.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
 lib/vdso/Makefile.include | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/lib/vdso/Makefile.include b/lib/vdso/Makefile.include
index cedbf15f8087..25aa53cfdc3b 100644
--- a/lib/vdso/Makefile.include
+++ b/lib/vdso/Makefile.include
@@ -1,11 +1,5 @@
 # SPDX-License-Identifier: GPL-2.0
 
-GENERIC_VDSO_MK_PATH := $(abspath $(lastword $(MAKEFILE_LIST)))
-GENERIC_VDSO_DIR := $(dir $(GENERIC_VDSO_MK_PATH))
-
-c-gettimeofday-$(CONFIG_GENERIC_GETTIMEOFDAY) := $(addprefix $(GENERIC_VDSO_DIR), gettimeofday.c)
-c-getrandom-$(CONFIG_VDSO_GETRANDOM) := $(addprefix $(GENERIC_VDSO_DIR), getrandom.c)
-
 # This cmd checks that the vdso library does not contain dynamic relocations.
 # It has to be called after the linking of the vdso library and requires it
 # as a parameter.

-- 
2.56.1


