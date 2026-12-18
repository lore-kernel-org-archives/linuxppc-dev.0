Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C609B606A33E
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 13:01:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dc0jgs2z
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrSSt1Wl6z3bWX;
	Sat, 19 Dec 2026 00:01:02 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797598862;
	cv=none; b=kyigBA+/3VJvbiVqbQSC43Yxxb7vYCafmbhSJdrgV4ZlWJwfjpmP7UCUPQVmv8kS3aYiqig1Ntyz/Qy2oA1SPOx8YlY5NE2cJfMQCpeu9EhNUp8DC4iUQAh8odehtce5rjTo08X1DdJ4UlD9oD4fZ2i1miunFxogsj4KFPLoL6DnPMNLQVB565EYB7Hld8cWqtB8FZ4atdgvdHdKqSTXBFwTsihLVqF9IfiyGclJu3EzpqzI/3QCrpqPYrIAvMNo8cqw9o/OSNPElmW05dT8IREIgs3tIgx7BkbmvixAlxB13y95oQhIPwiMvrnO3BzBYPb9KTaJQw5dYldAdLjhDg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797598862; c=relaxed/relaxed;
	bh=t+ryPJD3liR7wCUo5UyhnNt2/Pl2vcrWNUNH8j7rfy0=;
	h=From:To:Cc:Subject:Date:Message-ID:Content-Type:MIME-Version; b=EviKoJAWB1Q/Hb2rnZmnzLmY2j8D3XqjOmwlWkku4o6aPdEHJXAE97TOouysUGeSYMQMjJcBDUsWAqNASmfHAHklo+lQOAXeasazi/KNU3Eb0m7LLFcS80mVqvHEMJE0VXJxvbeH0ClaCQWep9D1szkF7wOJHZTR6iG/XrwvGprXgoGmO8PjtdSJrmV18Mvh/vV+Iv6dm4tc4wXYqumEuS4acufdWuDfpsUSQCe4PRbTo8y0ySnpwEXYSe5aajbtNcQOQ0RtXMNtQ0PseDIojWH1libu5c8GsVhkOKmkIxklAw0CId+uA9sRrgCA6qg2WeTh57GEWUvnGeTvWI9rvA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dc0jgs2z; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dc0jgs2z;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrSSs2Q8Yz3bW7
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 00:01:01 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2CAE444D3A;
	Fri, 18 Dec 2026 13:00:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B9EA1F000DB;
	Fri, 18 Dec 2026 13:00:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598859;
	bh=t+ryPJD3liR7wCUo5UyhnNt2/Pl2vcrWNUNH8j7rfy0=;
	h=From:To:Cc:Subject:Date;
	b=dc0jgs2ziU4uBjefPs5QBQ44z1Vxtay01v6u+CceMIUlHNwFh+mu8HajvpIyTJsW8
	 ZDZCj9dkbuXyoSMwsnkFCmgq6ERH24rNuW7RfQPGOJ1IJG3wDAYilwvQoKIhS6zUtJ
	 8si3PER9ueb2rjHOQCdIVfOpDitspw7Oqux8IniK+aKTIzUF4YNLX5jORtJtPmJDKV
	 GSo5wqVthhSravXm+0nRVrkkYlfZZBCB5vwZioZEko6QtrLxXJAB5//kEGwkyGOVMc
	 1N88aGOpoOdFPB6X5UgKKDXR78fWsW4xVfF5Ff2SJgCNVPXM9UZlYyvZti9titeuSu
	 nJt6UtGhwu4+Q==
From: Helge Deller <deller@kernel.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-mips@vger.kernel.org,
	Andreas Schwab <schwab@linux-m68k.org>,
	linux-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	TAKANO Mitsuhiro <takano32@gmail.com>,
	Chris Zankel <chris@zankel.net>,
	Arnd Bergmann <arnd@arndb.de>,
	sparclinux@vger.kernel.org,
	linux-parisc@vger.kernel.org,
	Max Filippov <jcmvbkbc@gmail.com>
Cc: Helge Deller <deller@gmx.de>
Subject: [PATCH v5 0/7] Drop architecture-specific msgbuf.h header files
Date: Fri, 18 Dec 2026 14:00:47 +0100
Message-ID: <20261218130054.3105-1-deller@kernel.org>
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Helge Deller <deller@gmx.de>

The msgbuf.h header file holds the msqid64_ds struct.
Patch #1 fixes the generic header to support all 32- and 64-bit
architectures.
All other patches drop the architecture specifc headers, so that
all architectures then use the generic header going forward.

v5: (based on analysis from sashiko-bot)
- Drop defined(__mips64) check, which lets MIPS n64 use __BITS_PER_LONG == 64
  while MIPS n32 falls through to the paired 32-bit branches that match struct
  compat_msqid64_ds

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
 include/uapi/asm-generic/msgbuf.h      | 55 ++++++++++++---------
 7 files changed, 33 insertions(+), 288 deletions(-)
 delete mode 100644 arch/mips/include/uapi/asm/msgbuf.h
 delete mode 100644 arch/parisc/include/uapi/asm/msgbuf.h
 delete mode 100644 arch/powerpc/include/uapi/asm/msgbuf.h
 delete mode 100644 arch/sparc/include/uapi/asm/msgbuf.h
 delete mode 100644 arch/x86/include/uapi/asm/msgbuf.h
 delete mode 100644 arch/xtensa/include/uapi/asm/msgbuf.h

-- 
2.54.0


