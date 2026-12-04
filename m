Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 789B6606A33D
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 07:26:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=OwqEsquH;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=uvBIECab
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgjjN0JQCz2yLH;
	Fri, 04 Dec 2026 18:26:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796369191;
	cv=none; b=cvUdk0AaD7sdpSk786kQGhD662CifjuHpviohvB0Njjeqj3VPj+ysYKDl0cIO0ICBG8fK4v5DRgQi8W7wilzuoPYtGWvDSO23VCHlCIdZ10yHsMNoB7AgtiTGkQyYCQj80JXnl3jfjYzHI1XjQe2+7yxfjTLQe1WhjAdfxVk24qNsK58uQvpUpQcsOL+sqaW2QPPxnUvmCvifga93zni274t3eICU7ctmLhxofQOMxk9+aWpb0d5/DGffYcBAwkwLaKzcpjVS++TjQaDzpPqNAlSor07LzouNm5Vp/7OK3C+OoSrdrB+c2VpLX4oozYHo/oL9FB2YqyJ7dtTCdB5fg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796369191; c=relaxed/relaxed;
	bh=WJ6HfB3PA2cKnG8gYHzf6VuHym9xnlLfMYptA/7HeeY=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=OesJSbR/Tp0U5h23BvozxpoNUDBJnDSONVHDPsXP4vedwXNtnfAOZqRRlp76Sb1LNT6dL3gvyV5nubgx2oy0kZN4oCdXCz6qfJCpd6jFOgwljuRdUBW++HwsIJaaLQDnXxiAyn4aO1xJ2nQNbA8E9+v5ud8QyIHnVOdnhnUG18Ph2aMYZp+1ChYFWxXCTmew/77UeAKvBpTwUJi2wRnNMwoPwo0EYdCWD8USZ0VHtEdKOHs/JQ/g1lp+lR/+228J+7vWYBA0Oo1LjzpQ+xu+HLpcZe3HhHs58A0ytYuDT+Y81KjDSg+YveF8AwTpEBL+2ceLItLC7WezF9H1bLrXgQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linutronix.de; dkim=pass (2048-bit key; secure) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=OwqEsquH; dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=uvBIECab; dkim-atps=neutral; spf=pass (client-ip=193.142.43.55; helo=galois.linutronix.de; envelope-from=t-8ch@linutronix.de; receiver=lists.ozlabs.org) smtp.mailfrom=linutronix.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=OwqEsquH;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=uvBIECab;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linutronix.de (client-ip=193.142.43.55; helo=galois.linutronix.de; envelope-from=t-8ch@linutronix.de; receiver=lists.ozlabs.org)
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgjjL2hZCz2y2J
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 18:26:30 +1100 (AEDT)
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369185;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WJ6HfB3PA2cKnG8gYHzf6VuHym9xnlLfMYptA/7HeeY=;
	b=OwqEsquHVwMv+IG5YE818EeaOqGhl3j/wJJOZ7duWNRtEEMzCyyAU5o1u7p44kgE3M/KV0
	BFg25ahJcmX1T/plhIHWPu6mP79LPYGgt2aWDJkkoX+KzD1OHBPisFf1AxPgl7MF1M3iqN
	NMfEIu6thI9SteZDExYKnApxToNlneMKx2JxYbQfENxOUmiyKmAnKVcuQeG8RyQRF+Jtqc
	yXCqdMuaP11CqRsBIbHapJJHHmYx84IlDmLiTzFw2z5D0WuqQ0STEQzr+TepPt7aKRmGt2
	FBIKvrfryzlm/zZIV4Du1KtYQxR1wLP8aBscS8OQoBLrM2gMzelTbTFCWugdIA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369185;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WJ6HfB3PA2cKnG8gYHzf6VuHym9xnlLfMYptA/7HeeY=;
	b=uvBIECabIP6w1B0tbKFRAFscgFSWJf8wsqrEcWoRLy7rTxLs2G52DYx+4FPfxRAnCsLF9W
	7LK7e9gyaCR5R+DA==
Date: Fri, 04 Dec 2026 08:26:07 +0100
Subject: [PATCH 1/3] MIPS: vdso: Drop the include of asm/clocksource.h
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
Message-Id: <20261204-vdso-asm-clocksource-v1-1-6fae836f286b@linutronix.de>
References: <20261204-vdso-asm-clocksource-v1-0-6fae836f286b@linutronix.de>
In-Reply-To: <20261204-vdso-asm-clocksource-v1-0-6fae836f286b@linutronix.de>
To: Thomas Gleixner <tglx@kernel.org>, John Stultz <jstultz@google.com>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-csky@vger.kernel.org, 
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 sparclinux@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369181; l=638;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=MHPPDGGVJpLEsrznQRM/BEAZGXldL5lY1EXw5Lwd44U=;
 b=gT3MA6tmqvmZLJXs935CEOvdIfqCrWsW1iVFeMC3DmOBmjo6AS0DKj9uzWd7j12CDNTHXaWIo
 4tnYbAyyBViDK1+LFw+Le6zfYKu5wr49U/GPo11fY1ikZLdu3QDdClD
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The inclusion is not necessary and the header will go away soon.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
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


