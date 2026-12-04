Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 427E2606A6AA
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 07:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=imf4gRdL;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=BJHxzVKy
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgjpN4MFWz2yD3;
	Fri, 04 Dec 2026 18:30:52 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a0a:51c0:0:12e:550::1"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796369452;
	cv=none; b=Ua1lilhQbHVouua/lD629qMJn/aQiUQfpFWy31oNkfb3h2zr9yE7o9mrxvUFD4mn10SK1W5MMPj//BtlbKnbRAdR+ClyK4U03dqMCLTp6T7g+EtcMMnlzRDQiQaWlcdV9xIy/YuIvIdciWSjhCpwdbm22pKqRYqLHonYvJfGAh/733onP1ZK7VL3EtZcdra2ZecS5gW+RFcXKsZCTo+K+Cek993hRJcuvV6cb3ER2UO2pcp5+n7IVcdTFjqGa9Z2kUudY6jXF86llSgotaPgi5hZdOQAVsO8vFr+ldqD1G6SkKfWNtNSGUsgwV/BDZCHk3m1NcWHl3/Ndis0lWst/w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796369452; c=relaxed/relaxed;
	bh=fNN0YD2/SLBbaIe1ElgUrDm1XI6BK37nYQz0KTrzjm8=;
	h=From:Subject:Date:Message-Id:MIME-Version:Content-Type:To:Cc; b=TGW+cpVtbZESatONMWZLewVHGkadaaKuZ0yexLoXuj68T6irbTuJErLoiUmqWqg2oUf90+HvQF/CeZZk2VBCO8Anvus9xBxiUkAhhSUEt93+nPm9Kmvpz9ty78xweWBUOA3avaFlQeuiGujaFKArtDybZXfGxBfr5KMoV+WzN9zd5KFN9uM5ZeNX2nOKu7U+UZVkXlJ851WG40RSPLyACkU9UYkp167CpaLA+4RKg3o9zRgizcBsZ9nCW09V+JZqpxY1bOrSTSrR21O+pRbZU6X0TNy3ubwJ8CeW6OrX43Q/W6ZfaSl0u54lzWolu5tFeAWqPg9EtBq4kwrA1v5W/g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linutronix.de; dkim=pass (2048-bit key; secure) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=imf4gRdL; dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=BJHxzVKy; dkim-atps=neutral; spf=pass (client-ip=2a0a:51c0:0:12e:550::1; helo=galois.linutronix.de; envelope-from=t-8ch@linutronix.de; receiver=lists.ozlabs.org) smtp.mailfrom=linutronix.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=imf4gRdL;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=BJHxzVKy;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linutronix.de (client-ip=2a0a:51c0:0:12e:550::1; helo=galois.linutronix.de; envelope-from=t-8ch@linutronix.de; receiver=lists.ozlabs.org)
Received: from galois.linutronix.de (Galois.linutronix.de [IPv6:2a0a:51c0:0:12e:550::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgjpM1Q9Yz2xmV
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 18:30:51 +1100 (AEDT)
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369448;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=fNN0YD2/SLBbaIe1ElgUrDm1XI6BK37nYQz0KTrzjm8=;
	b=imf4gRdLPkNSEgpdqgUVlDLe468KybcdnyC3wez9t0qUE2iDkrsSpm4OYGXaqOmPPNuGxY
	RPnFpOYFNpxYQR+f14XjkcBU7Pf0l9WfFvZ360BBwx1u+H9PasJSHv+p6V1ypaH5Nsk296
	NdzTjoseO6q9PN3E4/zLEJEwfvf1e+erPBsTqJBksyve/1PoXgtMojWU7og15G8Cc7FWeN
	TJDhHShhpuu5dw2a38AfCom2bbeM8ueM5x/86m9tihKTSM4Tsu0x3tcnCuv4AQ+oOLCVM8
	QQybrCEResvfmBQerECN90LUb4mLm3rjOxuCaF1sT8vhutAtGZdxd9G2jxkeng==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369448;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=fNN0YD2/SLBbaIe1ElgUrDm1XI6BK37nYQz0KTrzjm8=;
	b=BJHxzVKyAYN0+yI7rns6AB4c1x//soTyJs0xxee+ZrPBreAzTHRK3kMStHy25PQ9//z0N1
	p4kIfBH/cztpQ6CQ==
Subject: [PATCH 0/9] vdso: Directly include the generic vDSO
 implementations
Date: Fri, 04 Dec 2026 08:30:27 +0100
Message-Id: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MOwqAMBAFryJbu5APWHgVsdDkqQsSJUERJHd3s
 RmYYualgiwo1DcvZdxS5Egqtm0obFNawRLVyRnXWQXfsRy8ImkWWFLYrwjuvDeTmz1gHWl6Ziz
 y/NthrPUDpTEmQmYAAAA=
X-Change-ID: 20261202-vdso-generic-include-6330a2b3ee12
To: Thomas Gleixner <tglx@kernel.org>, Andy Lutomirski <luto@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: linux-csky@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369447; l=2294;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=ULQvjIh8REXByvfQnwYSVApqh4zThFcRzhYZGZfBznI=;
 b=eFcIAkzpRFJ5AF1L8nIZ4nfdwrBQ4I0p+ejezRQtNDyl4mXZ8hhuVXipZwNgrlsArchusk+4+
 pmuIr5DTa1LBGGEtvEoqrIgwi3GlB4DoCZRn+hGTzxQWVcuQUFlSOB9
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

Directly include the .c files instead, like it is done on x86 already.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
Thomas Weißschuh (9):
      csky/vdso: Remove all gettimeofday() remnants
      arm64/vdso: Directly include the generic vDSO implementations
      ARM: vdso:  Directly include the generic vDSO implementations
      LoongArch: vDSO: Directly include the generic vDSO implementations
      powerpc/vdso: Directly include the generic vDSO implementations
      MIPS: VDSO: Directly include the generic vDSO implementations
      riscv: vdso: Directly include the generic vDSO implementations
      s390/vdso: Directly include the generic vDSO implementations
      vdso: Drop the old inclusion machinery

 arch/arm/vdso/Makefile                   |  4 ----
 arch/arm/vdso/vgettimeofday.c            |  2 ++
 arch/arm64/kernel/vdso/Makefile          |  8 --------
 arch/arm64/kernel/vdso/vgetrandom.c      |  2 ++
 arch/arm64/kernel/vdso/vgettimeofday.c   |  2 ++
 arch/arm64/kernel/vdso32/Makefile        |  4 ----
 arch/arm64/kernel/vdso32/vgettimeofday.c |  2 ++
 arch/csky/kernel/vdso/Makefile           |  9 +--------
 arch/loongarch/vdso/Makefile             |  8 --------
 arch/loongarch/vdso/vgetrandom.c         |  2 ++
 arch/loongarch/vdso/vgettimeofday.c      |  2 ++
 arch/mips/vdso/Makefile                  | 10 +++-------
 arch/mips/vdso/vgettimeofday.c           |  2 ++
 arch/powerpc/kernel/vdso/Makefile        | 10 +---------
 arch/powerpc/kernel/vdso/vgetrandom.c    |  2 ++
 arch/powerpc/kernel/vdso/vgettimeofday.c |  2 ++
 arch/riscv/kernel/vdso/Makefile          | 10 ++--------
 arch/riscv/kernel/vdso/getrandom.c       |  2 ++
 arch/riscv/kernel/vdso/vgettimeofday.c   |  2 ++
 arch/s390/kernel/vdso/Makefile           |  4 ----
 arch/s390/kernel/vdso/vgetrandom.c       |  2 ++
 lib/vdso/Makefile.include                |  6 ------
 22 files changed, 31 insertions(+), 66 deletions(-)
---
base-commit: c18138e0f879f98b30de2e6e1ffa916d28630c0a
change-id: 20261202-vdso-generic-include-6330a2b3ee12

Best regards,
--  
Thomas Weißschuh <thomas.weissschuh@linutronix.de>


