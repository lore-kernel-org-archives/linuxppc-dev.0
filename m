Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E12F606A32C
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 07:26:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ll0HqO8q;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=b3o/jYFF
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgjjP06DVz2yRC;
	Fri, 04 Dec 2026 18:26:33 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a0a:51c0:0:12e:550::1"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796369192;
	cv=none; b=QeuYVDPhcNiO79uBRpiIYaGHEDx2Qv6QdYDfT4fWH/ZROcryCYBqIBBFznaXFmgEvsMiavihfx2IWYDN36Df7tnPROXITCrKsYxzvqgPbSg9//1llExlfowitc0YtwT7fVDQajOHxZ3tDBIAzKzYaVJIvFheZyY6x+VPu58kAVNIdPdgUDKdYsLCmKkhEJzqrbwvXKfz1V6vIkTH0g5gZk23WwhKSk82ugp9ZREt9djbp6KbSMWsYWw5AAUQQVHfUhJiX2jYOEb3P/Z1IAgk3v9D5BufRN80khYUY673YAqZ3f4urKc3y5z67HTl+8ZplZEAtSavYODEWSaO0etmjg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796369192; c=relaxed/relaxed;
	bh=ubMwKxo5fvFMCwQLXSCSOnV7giXXWePlqgqSb+TTIJI=;
	h=From:Subject:Date:Message-Id:MIME-Version:Content-Type:To:Cc; b=fUv3mqlaP8ZMAMNJJpqkyXSVIlc0oaMDOA8OPtasfaVR6/uaCk65ZPbutZ6fBvJckd3+Ra0vvHMFM8rDNUTZjZeXBIu9l84tS1DNV5uF7TY5KPS13TZfBNymRnAFcaaKKJl5m9ZoSCh7hkC86lygOHZXk17IFrHjFY4PkhjSkpZot24HW4GvQVLGzEG7uOLkYX5msgWecJ5hTAtBgiIynvxSEToARIui0ouM/eaF6ZOrhL3hpb1iJH5iZWjw2qYZhJ4Jti5HSg8ux2L9U/cV4DEEMZeqPIHaWckb8DP2hFaQ6DPI60q8pSAHJEe1A2kdpvQmpE38fJ63jNBebIzlPw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linutronix.de; dkim=pass (2048-bit key; secure) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ll0HqO8q; dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=b3o/jYFF; dkim-atps=neutral; spf=pass (client-ip=2a0a:51c0:0:12e:550::1; helo=galois.linutronix.de; envelope-from=t-8ch@linutronix.de; receiver=lists.ozlabs.org) smtp.mailfrom=linutronix.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ll0HqO8q;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=b3o/jYFF;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linutronix.de (client-ip=2a0a:51c0:0:12e:550::1; helo=galois.linutronix.de; envelope-from=t-8ch@linutronix.de; receiver=lists.ozlabs.org)
Received: from galois.linutronix.de (Galois.linutronix.de [IPv6:2a0a:51c0:0:12e:550::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgjjL3M0vz2yD3
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 18:26:30 +1100 (AEDT)
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369182;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=ubMwKxo5fvFMCwQLXSCSOnV7giXXWePlqgqSb+TTIJI=;
	b=ll0HqO8qQ9fxCVX/diYfUt8nUwIcD5trztRyfVmdbKkiUBW2uXBnk6Pj6bXHmGC196VnBr
	/hfV61jn2J9q2Vzom/g6CUQK+KD9nwH+i7JlLNZvmqPcYb2ZsGybg6jnIJG5BcpYUaHd+T
	V6PXW+8UL01qpXmn1hSgBywfn2lNtQ08Y/ZHiBNBjZY+zL3Vp1oRMnI4+F9PkLNmIQlrtU
	RTXlGJOFxmyH25c4eZvVOtG0SmIWnB3FwfvH9ehK3K3mW4wgTuTP1jPWufMdPVAcywgv0L
	xjLqYDt/R6ptkyweb3npN+RCVpUwm+Oxc9nFt6nPUOYrulYbDcNLeKKzlIxSSA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369182;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=ubMwKxo5fvFMCwQLXSCSOnV7giXXWePlqgqSb+TTIJI=;
	b=b3o/jYFFYGqzPCHis8E/hNFKATGhYUTXWqKz/9qs3NK7YYNQeiuzjS6Z+uOxJJuhpqym1S
	twtLDPHAVbD8shCw==
Subject: [PATCH 0/3] clocksource: Drop the inclusion of asm/clocksource.h
Date: Fri, 04 Dec 2026 08:26:06 +0100
Message-Id: <20261204-vdso-asm-clocksource-v1-0-6fae836f286b@linutronix.de>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MwQqDMAyA4VcpOS/QZlCYryI7SJpqmNrRsCKI7
 27Z8Tv8/wkmVcVgcCdUaWpa9o7wcMDLtM+CmrqBPMVA/oktWcHJNuS18MfKr7KgjzG/OFAin6C
 n3ypZj/92fF/XDWtzK1JmAAAA
X-Change-ID: 20261203-vdso-asm-clocksource-066f9c12d20d
To: Thomas Gleixner <tglx@kernel.org>, John Stultz <jstultz@google.com>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-csky@vger.kernel.org, 
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 sparclinux@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369181; l=1589;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=UN8saOYIdccXe5JDbV2Nc/exupgJ4bqmYkC1E7FVvdI=;
 b=DJLoe9y2QL82vYYlnrkT7rF71wnMe1mZQFshHrL6wfh+64gzGa96kCZmfPbBpdgaYMYwehYq1
 ubx4dWtxi1SC+1N3DDnqn6aAZYg50CRAIIKVz5u3sFyGWsr4hlBqDrB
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
Thomas Weißschuh (3):
      MIPS: vdso: Drop the include of asm/clocksource.h
      x86/vdso: Drop the include of asm/vdso/clocksource.h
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
 include/linux/clocksource.h               |  4 ----
 12 files changed, 81 deletions(-)
---
base-commit: 13ce64b722d15fc70ba54dd5d4bafc99f2a1bc11
change-id: 20261203-vdso-asm-clocksource-066f9c12d20d

Best regards,
--  
Thomas Weißschuh <thomas.weissschuh@linutronix.de>


