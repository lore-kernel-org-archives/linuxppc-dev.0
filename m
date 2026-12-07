Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BFA7606A684
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 08:55:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=bSI4Ga/w;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=bg9S2XNe
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjbWm004gz3bhH;
	Mon, 07 Dec 2026 19:54:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a0a:51c0:0:12e:550::1"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796633683;
	cv=none; b=jHJ8v4OHnvikWetk7Zn17qD3h27IroZU+d7tLn3YJF7slbUvma0r0K3T3EFV7N2neVUbDDHbT2OjZxwf77/BPOmm5J9sffl7VcdtACtORUc95UdvEokEtHn0jD7M7Yad1pgUeyxUIVj24Bb1U160L2azhxi4NL6xhk+bVNI8yOtrSKAayHIxlOMrpP9JCoWtiOVuRZqO81FaBh30/3GlHSJha9x4jNQ899jABeuaCMPQjXg8X01YUFl0O2bSitKScTzzWLHPIf5n3ORQ6v/HHHftqFHebJ5wRiD4A8DA/zbxAa/io7RRwttRgRQxDxjc9qD6gKCKQUapICQ5WPxz6w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796633683; c=relaxed/relaxed;
	bh=njyrx0QUa00rmi8Nb8ic0T0LiuTOYvvOkpMDZjrkNCE=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=lgKSU+g354N9KWL6KhF1895/lPjWUqnYaWyoSo++uGSASwD6E+CfL8R7sLJ6LCy2l/ozwi8sG08FQuwwPr+OwuE0ynq3zJsNac/UHYqGK3VZcA/yfWP1gi5P4rlBTKjXUxBRDl3Oxj2yKpuq2MHr8cdkXNoGngsvO/ytK1sdcLKoTDBKWfVzV2K8miKRAYBz3o4FJ4+2Y91w/TUDU30qHPRE1oBZ1zevYGAoO5qGhZOxBHUvCJuBXeRlp9dHxxEP/53ZT8NtvKQyWoKPWWYAKGSdy+eRclBsduHHTpiH2LYmz6AJTt6CoXQQHk6H5uus+5AJ1ipCkruqNPmXp2NJkA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linutronix.de; dkim=pass (2048-bit key; secure) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=bSI4Ga/w; dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=bg9S2XNe; dkim-atps=neutral; spf=pass (client-ip=2a0a:51c0:0:12e:550::1; helo=galois.linutronix.de; envelope-from=t-8ch@linutronix.de; receiver=lists.ozlabs.org) smtp.mailfrom=linutronix.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=bSI4Ga/w;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=bg9S2XNe;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linutronix.de (client-ip=2a0a:51c0:0:12e:550::1; helo=galois.linutronix.de; envelope-from=t-8ch@linutronix.de; receiver=lists.ozlabs.org)
Received: from galois.linutronix.de (Galois.linutronix.de [IPv6:2a0a:51c0:0:12e:550::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjbWl2QVtz3bfP
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 19:54:43 +1100 (AEDT)
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796633675;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=njyrx0QUa00rmi8Nb8ic0T0LiuTOYvvOkpMDZjrkNCE=;
	b=bSI4Ga/wjPFwMEsqi/P5CAI3UAiB7OLCTdvPOWyCpx4S/HlR55k8fc+eSIBvo/TN42lBlx
	JoZxh+ss3zuMCdyOaMQR/JEJaPC/VYfRUl2nN4AIGvBm9xywg1DhqSDx0BYuXjVA8jte6G
	Tm/JAwwL1N+kPJYQuX5xrtmao+m/WHG9pB4eZBmf6rMgQoHnzbFZDFL9fIFBM4uFFT9B3p
	2Y98NMlfZm1jlNxpwee1U2Mi7M6VIBkWaOs/Gs6H8wTVHcoPM9pajFiwscPPV2TIjU08yo
	IDOi7Sr/HMK9ZzxX8p70IelTf0E7QhteBeQnkgyZ2DtZh9zyI5cumz2X75eH/A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796633675;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=njyrx0QUa00rmi8Nb8ic0T0LiuTOYvvOkpMDZjrkNCE=;
	b=bg9S2XNe3fZJ1wBguqGUrkGCs5sADVcUeFm8aOaCyDMlfueoOKo9FkLpDIZ0V8fLGkQpWN
	t6FWWVcAEl89GxAQ==
Date: Mon, 07 Dec 2026 09:54:22 +0100
Subject: [PATCH v2 3/4] clocksource: hyper-v: Explicitly include
 asm/clocksource.h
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
Message-Id: <20261207-vdso-asm-clocksource-v2-3-b18f58d1758b@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796633668; l=806;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=+PeVF8F4KZy2THd6xPfCEDSDJO37/2Adi89hMhXqZUg=;
 b=GCkitRxqWhQ2LmCdEZ94Ofn/jwPIjI/DwGzBz4/8WcEnDIO99ShPaQvosMfXDcp/CiTpGmQv6
 XBtC7410ufRAyoSxphH7NRQZJOyx3yBKiThnKX2Fzv8OH6xwQzy4hbC
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver needs vclock_set_used() from x86's asm/clocksource.h.
Currently this header is included transiently, but that inclusion is
about to go away.

Explicitly include the header.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
 drivers/clocksource/hyperv_timer.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clocksource/hyperv_timer.c b/drivers/clocksource/hyperv_timer.c
index dddfff458ebf..4abb98d97827 100644
--- a/drivers/clocksource/hyperv_timer.c
+++ b/drivers/clocksource/hyperv_timer.c
@@ -25,6 +25,7 @@
 #include <linux/export.h>
 #include <clocksource/hyperv_timer.h>
 #include <hyperv/hvhdk.h>
+#include <asm/clocksource.h>
 #include <asm/mshyperv.h>
 
 static struct clock_event_device __percpu *hv_clock_event;

-- 
2.56.1


