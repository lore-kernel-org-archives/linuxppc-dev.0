Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 130F7606A322
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 08:54:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=SE3itLr/;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=V7wRV7Am
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjbWh5sS4z30V6;
	Mon, 07 Dec 2026 19:54:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796633680;
	cv=none; b=J41y0E0jzSZekt2KMc7caVN75sEfGM8E1cFshuNPEFjy2/majez2zPy1KcmJMPn0CTz21JEajkUzBFdkd9zPYKBm2hLBYcl62YJAAVBpGZ9tEQoFN/TdiEz6iRK6L50WHraemQ1SGteBEmz/cwcKgRyvT4D+1fGoPbg8o/s3vG90R0HEPDeTBVg4pvVZfB3lt8A66llxHfJ673P88LKUVDJMf0HQCRF4dT46bqnLeUYjPJYD1KIeprDFXErKioEZn3LF/FZj8IuCvgw6Gb2xrGchZax1mGfR51fcaa4l8lVVF/pGzAJZBDV2f+9X33778gwoPsNBxdTv1XPeAAQwSg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796633680; c=relaxed/relaxed;
	bh=nUEbUgScUx+4oa/OqEm63sQwC1XDg/XuHzI/oC7Az5o=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=BJjOKg5FeKo6JVOKcXmdzKcSDL3P5clvGzSCCTwfTwSuHQZAuQLCpHBNLXgG8bMUwx+fq370vJaDu0L9TujfGfur2zQLpsUMc1ye7x0elYLGY7NWvyUIY7VmJybsfG9wDp7Y7UnRn/RBQlnlDGNlDh92NDhCTpxy+k93nLGqoSSlB3E74TR8jJA8nndGLx0HIjcaLv3+VC3B31b82J36I4PzNyCK0+7wHAOzQuVfoYeE5GGYBf3AmDel8BlH8Pca7FfdvTYJqeCrkMN2az4TWeQ3HrHJ5J0fyiUw83EqlH2G+dNiP0oDgycm8nnOKNwsjM4cwMEAypuosI00gU6VKA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linutronix.de; dkim=pass (2048-bit key; secure) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=SE3itLr/; dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=V7wRV7Am; dkim-atps=neutral; spf=pass (client-ip=193.142.43.55; helo=galois.linutronix.de; envelope-from=t-8ch@linutronix.de; receiver=lists.ozlabs.org) smtp.mailfrom=linutronix.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=SE3itLr/;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=V7wRV7Am;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linutronix.de (client-ip=193.142.43.55; helo=galois.linutronix.de; envelope-from=t-8ch@linutronix.de; receiver=lists.ozlabs.org)
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjbWg1HBtz2yrN
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 19:54:39 +1100 (AEDT)
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796633674;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nUEbUgScUx+4oa/OqEm63sQwC1XDg/XuHzI/oC7Az5o=;
	b=SE3itLr/Kps8zInA26K7kUhb7BHFBFz3o3dHnkv/WykbcXDoTMo3+efgEsfNIzfngea1XU
	mFC75gdtmPvXiH4eiB6VwkrtYThUq7U1uLwvUSQ00bZt8kR4n/1HoA6SDamvCKJn3VrD9u
	MxFYyH3rfC6cwi7E9HP3fALbazvx56y4j9oYk+3qGXNvJCJ7OOJLCU0coew7Gjb9O1bJdF
	kDcR5A0FKeuJ1LQKZsL3kyodvBTvKW0b/ZuQIuZwZef4jZ9osn5gGv4PZOUHNyg/5/DW0V
	D38Fw8nJVLNHuf7fv7EzgHTxtaE/Nva6yQnB2qcxRRJ/vW/zgXq+9QAGSZ+hqg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796633674;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nUEbUgScUx+4oa/OqEm63sQwC1XDg/XuHzI/oC7Az5o=;
	b=V7wRV7Am4jShfVSlP+VX7fn2Y46GgDhcwQ1EIX9XjN/UaUGrvpgNqXDHK0nIIORZ7pB4XA
	RMa2Pi0pYZDYEmCg==
Date: Mon, 07 Dec 2026 09:54:20 +0100
Subject: [PATCH v2 1/4] MIPS: vdso: Drop the inclusion of asm/clocksource.h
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
Message-Id: <20261207-vdso-asm-clocksource-v2-1-b18f58d1758b@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796633668; l=668;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=WE29pet8h+o4xZqtkKxjV2F6rLOE3Oyw81OfjeLep7Q=;
 b=1wmmvt5YzWqQUuMAqGDW6CDYE+pWzJ46PqK+4gSt008nV6O6Cfd1bBTL81Ezh2O89GNz278Jy
 noJDwvIfHwsByxNvqX1JYC/bp7mbWwCPDThPgsIrsqO/MZsdjjlb0NJ
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The inclusion is not necessary.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
Reviewed-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>
---
 arch/mips/include/asm/vdso/gettimeofday.h | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/mips/include/asm/vdso/gettimeofday.h b/arch/mips/include/asm/vdso/gettimeofday.h
index 32d2d173fdc0..807cddd090ce 100644
--- a/arch/mips/include/asm/vdso/gettimeofday.h
+++ b/arch/mips/include/asm/vdso/gettimeofday.h
@@ -14,7 +14,6 @@
 #ifndef __ASSEMBLER__
 
 #include <asm/vdso/vdso.h>
-#include <asm/clocksource.h>
 #include <asm/unistd.h>
 #include <asm/vdso.h>
 

-- 
2.56.1


