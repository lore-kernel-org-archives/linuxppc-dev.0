Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31DF3606A33A
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 08:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=gpp5s2nD;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=NC98ej4Y
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjbWh5ck4z30V2;
	Mon, 07 Dec 2026 19:54:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796633680;
	cv=none; b=cxWcVnV7UzsAcnwnHoBGwQZ4ySMRBMUvTezDKh1ugrCz8UTVRNMcPgD2ot2Nwn0FEh/HAdwuRMmvqynzLo/TwuVqOc8qUNaPIhfNkUdTdu4+LmFQo10yzMhFt0S7yJLjXAVWBq7Pgud4lt+H/Vm4dgVuZRwE0UsTJyYsquX92pYgPYYz5kQ2ti1YdANm19tKbPwma/DDth78Klc79ccgilEBPbe+sYQM+M4QEL2x7mvIvTrw0/AY2mpX5XiWpPY3b8BlEE86QEvf74SAhi2900qlZevaBMVEibURUEftsIp/1DSHfKieTPOi/8vJXzhme/L9TCRwnNDzxJhwNlRT3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796633680; c=relaxed/relaxed;
	bh=5wKpznLPtl5heXbwB8vzBVBgUuRJI7aL2fZukuhynV4=;
	h=From:Subject:Date:Message-Id:MIME-Version:Content-Type:To:Cc; b=KpU4zilH9CCkz+J6YMgliHzZ6ENUaAu61OaAOKkV/CBCDg6T5C7DB5C00LwxjqeinT1sym6FRN05WeF75qUkf8g/ppfVmKl6ndYe8TB8SnyDou2F0kz3Uk9Ds3PkzZ/KGajeoRNOZ8ImvpW7HSNsw+gN9Yj0cq9BusWWWW3Z9JNbnHvtIKEO4fhRNmlsdepbU3E7jFQCgo0gZzwOYq4GkvP7VnsGmjb2vv2rCPn8IDLJ7vSLATny62CF2ESMrlFDiGB2VJHOyc0KY/rdWGWUqAM6pAoPdHsaIxTmwiTn2nliEQpYOG60hzv7bBepSLthXl/nNQAtlXTamUkVkRV2YQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linutronix.de; dkim=pass (2048-bit key; secure) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=gpp5s2nD; dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=NC98ej4Y; dkim-atps=neutral; spf=pass (client-ip=193.142.43.55; helo=galois.linutronix.de; envelope-from=t-8ch@linutronix.de; receiver=lists.ozlabs.org) smtp.mailfrom=linutronix.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=gpp5s2nD;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=NC98ej4Y;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linutronix.de (client-ip=193.142.43.55; helo=galois.linutronix.de; envelope-from=t-8ch@linutronix.de; receiver=lists.ozlabs.org)
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjbWg0WJRz2ylm
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 19:54:39 +1100 (AEDT)
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796633673;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=5wKpznLPtl5heXbwB8vzBVBgUuRJI7aL2fZukuhynV4=;
	b=gpp5s2nDqqvuXCqLCBtXIQHbF20HlbwgpE2Y6CZ1twsTmE/7p41maa8j6f719AE5Kr4Fpm
	tjj0+NRwMdD1nPdKZv9IrDFxDGT3Jhxt6mqm9TIEDPmb0EED38+k8EX1I0NYtmnYUhHJOP
	yvoJQfIN/E41uV+N3slBvw4J6ZXU+/7NjBnu2eLLnpcnHT7rt6/sonWvxmgcKG1PaP9QA2
	fKpGB19ffXv182LoKoK+fKBMVoy6Ns6HUmNADRTYbfi/lQhlY6Vc+jhDlgdgXwZkgxGaCg
	TEhIwV6cpXLrdJ4YlsgaJmsAO0p8+sMosDOToUW3o8LtbTJnAz9R3ZYf4t8e+g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796633673;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=5wKpznLPtl5heXbwB8vzBVBgUuRJI7aL2fZukuhynV4=;
	b=NC98ej4YW+vKzgofKcEZVq1ZgaWFLEraIU/3Kf+F4E2jEp8K+5TgSOPA8HIzLXEliX5trC
	oJSNRW/bORNnHrBQ==
Subject: [PATCH v2 0/4] clocksource: Drop the inclusion of
 asm/clocksource.h
Date: Mon, 07 Dec 2026 09:54:19 +0100
Message-Id: <20261207-vdso-asm-clocksource-v2-0-b18f58d1758b@linutronix.de>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NQQ6CMBBFr0JmbU07mAZdeQ/DAtupTMSWtNBgC
 He3krhz+V7y318hUWRKcKlWiJQ5cfAF8FCB6Tv/IMG2MKBErVDWItsURJdewgzBPFOYoyEhtXZ
 no9CitFCmYyTHy569tYV7TlOI7/0lq6/9BU//g1kJKbTrqKm1w0bfrwP7eYrB83K0BO22bR9w2
 s63vAAAAA==
X-Change-ID: 20261203-vdso-asm-clocksource-066f9c12d20d
To: Thomas Gleixner <tglx@kernel.org>, John Stultz <jstultz@google.com>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-csky@vger.kernel.org, 
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 sparclinux@vger.kernel.org, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796633668; l=1953;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=EJE7Hp0Zs4E9OtpjG0d2WLeLidLniaLUVkhWAs/ypp4=;
 b=ov3Jc3eSQWEbTWaEpe1CaWuAAabA6AGVxFERRjiWPNHqRZ8wVGVRBWkfaZkBA8Ve+w9db5F85
 2V2OQ5MIYCABfyKCykNOO65qw3ICNchlXgBiHks/zey8HKXSIQiAqYU
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Only x86 requires asm/clocksource.h. As the generic vDSO infrastructure
includes this header all other architectures are force to provide it.
But on x86 all users of the header already include it explicitly,
making the inclusion from linux/clocksource.h unnecessary.

Drop the inclusion of asm/clocksource.h from linux/clocksource.h.

Also remove all the now unused architecture-specific files.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
Changes in v2:
- Avoid build breakage for hyperv_timer.c with a new commit.
- Pick up Reviewed-by from Christophe.
- Link to v1: https://patch.msgid.link/20261204-vdso-asm-clocksource-v1-0-6fae836f286b@linutronix.de

---
Thomas Weißschuh (4):
      MIPS: vdso: Drop the inclusion of asm/clocksource.h
      x86/vdso: Drop the inclusion of asm/vdso/clocksource.h
      clocksource: hyper-v: Explicitly include asm/clocksource.h
      clocksource: Drop the inclusion of asm/clocksource.h

 arch/arm/include/asm/clocksource.h        |  7 -------
 arch/arm64/include/asm/clocksource.h      |  7 -------
 arch/csky/include/asm/clocksource.h       |  8 --------
 arch/loongarch/include/asm/clocksource.h  | 12 ------------
 arch/mips/include/asm/clocksource.h       | 11 -----------
 arch/mips/include/asm/vdso/gettimeofday.h |  1 -
 arch/powerpc/include/asm/clocksource.h    |  7 -------
 arch/riscv/include/asm/clocksource.h      |  7 -------
 arch/s390/include/asm/clocksource.h       |  7 -------
 arch/sparc/include/asm/clocksource.h      |  8 --------
 arch/x86/include/asm/clocksource.h        |  2 --
 drivers/clocksource/hyperv_timer.c        |  1 +
 include/linux/clocksource.h               |  4 ----
 13 files changed, 1 insertion(+), 81 deletions(-)
---
base-commit: 58729932fae6f6c2c326b82f4cf1ad5489a7ff96
change-id: 20261203-vdso-asm-clocksource-066f9c12d20d

Best regards,
--  
Thomas Weißschuh <thomas.weissschuh@linutronix.de>


