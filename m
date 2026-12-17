Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5171E606A32D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 20:39:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lRtYR/SI
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jr2hq035zz2yrN;
	Fri, 18 Dec 2026 07:39:55 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797539994;
	cv=none; b=cnmCF9Y9HFNi3PqLsXJMupAFOiaNRh1Y/pkzhDKSVbSZ1KjMeAp3SaudMDVEbhXerIQA2ELcJ03alpymn8Fh5HxRbpFAczWZvL30iHNyj3pltuAY+HpOeYHk0+kpBVHbo60ngVPeCQWGSCeOH+4gUUtIpoOdJD7EbrqQqmi9J8eG8yZ/aXQmGC4/4ovKirmk/0YFDpqGvmzcbUNJ2DnoNgFaIOQHYmd7C8MT+PjksR2AY4+9bVY3AiNAUCAXHYpf0evdTvsHh3Wb1RD3JqdoLtnL61Oquk/7e0z0uNyaSKpmh79n69tmi6C+a9l6r6wktzGKfoPW8cgWCQSaEIgwAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797539994; c=relaxed/relaxed;
	bh=VFEXc8H03VVgvXBzugQuXirWW8HLvjFK4eRienzAruE=;
	h=From:To:Cc:Subject:Date:Message-ID:Content-Type:MIME-Version; b=AhoIm7m+xM+hk4JU2Lr6KAOgBabGVd1tQ+VempwiyYTaj68kGN7frcCHPiASWdtARy1DfNiKqZdDPkSHQiFjbYe0qTJJhlYXmi4CznInAx27890l9l7nUTkBrtVCNYzW5By1KlhiPYup+JNAxWY+OhTwOAxJnm8NKBMnw5XYfslG0oTR+ckko71YgmsQMrSagvdsK4sLlqdzTPBDkxKxpg1q6JmuzzAmsH9tJen/oaUwhRjQqiLoUw4rpwMj+TFgM74TcfWRCnu0se8NjTU4c/9bSoU//Mb/ppMzp/R/5OT705PSF5qF6aiY8sn32u8oSFIE1XjK0HnkpfHks7Ye7g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lRtYR/SI; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lRtYR/SI;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jr2hp1L93z2yr7
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 07:39:54 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 51D6240492;
	Thu, 17 Dec 2026 20:39:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 919101F000D9;
	Thu, 17 Dec 2026 20:39:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539991;
	bh=VFEXc8H03VVgvXBzugQuXirWW8HLvjFK4eRienzAruE=;
	h=From:To:Cc:Subject:Date;
	b=lRtYR/SIIpeey8rtSviZ38n7pK/5fVLQOEsBnq97yfdpEbcSUwyZAcUAP9VT5JkgW
	 qDzXzxGovO9sZukGNpzRlI5S0crhshiATpGUSRB0mNXu434PNlWUz6sl/P/L52/tSq
	 KN8M08to31JX9h/4/Dc7bNoA8mkPMifA0wMRvnVPgsEpEl1Rjrb0bfEa97z1Wz5PuY
	 icWpTsssWIfDk7sKGGky0w2BDCTpNOaGLxrxJYX+s7GrU6Xph/dy7m3y2wVdd6O2J8
	 kTBJ3FF2/1U5Pxi1CzxR0yTS0O3dYyF+ytYl+ML1b7hsURHO2Gu6Xr+7M9m9aDd56E
	 JLxn8T1Nbr/3g==
From: Helge Deller <deller@kernel.org>
To: Max Filippov <jcmvbkbc@gmail.com>,
	linux-kernel@vger.kernel.org,
	sparclinux@vger.kernel.org,
	Chris Zankel <chris@zankel.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-mips@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-parisc@vger.kernel.org,
	TAKANO Mitsuhiro <takano32@gmail.com>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	Andreas Schwab <schwab@linux-m68k.org>
Cc: Helge Deller <deller@gmx.de>
Subject: [PATCH v4 0/7] Drop architecture-specific msgbuf.h header files
Date: Thu, 17 Dec 2026 21:39:39 +0100
Message-ID: <20261217203946.4540-1-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
Content-Type: text/plain; charset="utf-8"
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
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Helge Deller <deller@gmx.de>

The msgbuf.h header file holds the msqid64_ds struct.
Fix the generic header to support 32-bit big endian architectures
which then allows to drop the architecture-specifc headers.

v4: (feedback by Thomas Weißschuh <linux@weissschuh.net>)
- integrate all x86 variants, specifically x32 which uses
  the same 64-bit layout as x86-64. Drop x86 header.

v3: (feedback by sashiko-bot)
- add defined(__mips64) to handle MIPS n32 target
- mention big-endian 32-bit targets m68k, openrisc, armeb, microblaze-be,
  sh-be, and arc-be which use the low/high layout

v2: (feedback by Arnd Bergmann <arnd@arndb.de>)
- drop "defined(__BIG_ENDIAN)" as it breaks existing BE targets that use the
  low/high layout
- add comment that powerpc uses high/low layout for both big-endian and
  little-endian userland
- rephrase commit message in patch #1

Helge Deller (7):
  uapi: Fix struct msqid64_ds for big-endian architectures
  parisc: Use generic uapi/asm/msgbuf.h header file
  xtensa: Use generic uapi/asm/msgbuf.h header file
  sparc: Use generic uapi/asm/msgbuf.h header file
  powerpc: Use generic uapi/asm/msgbuf.h header file
  mips: Use generic uapi/asm/msgbuf.h header file
  x86: Use generic uapi/asm/msgbuf.h header file

 arch/mips/include/uapi/asm/msgbuf.h    | 68 --------------------------
 arch/parisc/include/uapi/asm/msgbuf.h  | 40 ---------------
 arch/powerpc/include/uapi/asm/msgbuf.h | 36 --------------
 arch/sparc/include/uapi/asm/msgbuf.h   | 37 --------------
 arch/x86/include/uapi/asm/msgbuf.h     | 35 -------------
 arch/xtensa/include/uapi/asm/msgbuf.h  | 50 -------------------
 include/uapi/asm-generic/msgbuf.h      | 57 ++++++++++++---------
 7 files changed, 35 insertions(+), 288 deletions(-)
 delete mode 100644 arch/mips/include/uapi/asm/msgbuf.h
 delete mode 100644 arch/parisc/include/uapi/asm/msgbuf.h
 delete mode 100644 arch/powerpc/include/uapi/asm/msgbuf.h
 delete mode 100644 arch/sparc/include/uapi/asm/msgbuf.h
 delete mode 100644 arch/x86/include/uapi/asm/msgbuf.h
 delete mode 100644 arch/xtensa/include/uapi/asm/msgbuf.h

-- 
2.54.0


