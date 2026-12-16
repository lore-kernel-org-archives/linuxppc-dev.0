Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 223E1606A327
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 21:31:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TglH9Pi6
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqRtN3khSz3cds;
	Thu, 17 Dec 2026 08:31:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797456668;
	cv=none; b=m/zqpO3O1nmXp2qCa/owkWerB5AO82HpjBQpR6DNa5z3bpKLY2KWA5Z6Bt0ZtPYBBm4qd01oMINUa79sn4N8vjH2L5JsChf/nKXi+/EXGT6I7JV7hB7Sxxa94j6NpT+6APBEK2rXdf01dDewxSgpOmfdPrVp92ZgM7FA1iReqBU3nyP4SiCAKAIz7cScSl6SKcLFzFUpq5RXgHq0FjzSUX0Be1ANk2g8OVzPNg93Re38jEdJf+nLDYt9j0GO3TO5Xc1tyHTIYwdCmGaN2iSK8onl3PclvyZ5VUv8mObf732iUEcjm3atylKDSGKl/q+AtMEKTKT9bUNG9IWgCEXtVw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797456668; c=relaxed/relaxed;
	bh=QEWEsnBehL2L8ESsho5LbOHLbx91DySCm3QSB1Tqiqg=;
	h=From:To:Cc:Subject:Date:Message-ID:Content-Type:MIME-Version; b=ZTW2SvKNSCALSiB7+cCaKgxyrjdB7XSxoni3XRon3rLmT2GDZuzbznqVAI/n0Mfb/XcKqOghLI7QdYRdJYxD3J78oVRrhHa5MRFb8D+PAFvsjF4nS85XvRkHLBXm1u8oEbFH9Wc9VWtYVXeOSOAyeQy8f7eo8Cafjyi1ktsSJPO79XvuKK7avqRLm2hAfb6ZSvLaBMJrWe185LiZKcoZDPE+K/lceYyGWzDX3cj3Qk7cBxL7JtPmy6lsZelXRV0ijbJgimyP3DGTeSMHXS1RponjCU4KzmjlkcuIrh155NX/dW2J/87uRhB/NzYzH9BeduD1kcMTYYg2y9toK19Ddg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TglH9Pi6; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TglH9Pi6;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqRtM3t66z3cdT
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 08:31:07 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 782A9446E8;
	Wed, 16 Dec 2026 21:31:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF1C61F00936;
	Wed, 16 Dec 2026 21:31:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797456664;
	bh=QEWEsnBehL2L8ESsho5LbOHLbx91DySCm3QSB1Tqiqg=;
	h=From:To:Cc:Subject:Date;
	b=TglH9Pi6ZU3AdGutWFcnGpP1aFlxP1FR65WETUW5vIkRXmGLHmolqp+bH8/JCu8PZ
	 od4o47kICXsjtvXxOF2pCPQDIPX+d12QRgfGsSvf40cArANXnqyVJfViJ2XnRGySwM
	 6gykG0JhkCQQ53mhS1MsCCvHui+UNF2s0GVA4urTeQaMuqzbpur9XLdD1vE2KyTZyo
	 n/LgF+L0IU7FxYOv0Rx2waPNSxluYDXEga9VW8qjsx7lDckUrdTnTZvdKqOT32SrqL
	 94dcYh2KZxQ1wERqesllyiL8/fUUzsCPsg+PtOPHjje6nwdplSv8oJ9YdOjgb7zlPa
	 F78xsLir3NPqA==
From: Helge Deller <deller@kernel.org>
To: sparclinux@vger.kernel.org,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Chris Zankel <chris@zankel.net>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Arnd Bergmann <arnd@arndb.de>,
	Max Filippov <jcmvbkbc@gmail.com>,
	linux-parisc@vger.kernel.org,
	Andreas Schwab <schwab@linux-m68k.org>,
	TAKANO Mitsuhiro <takano32@gmail.com>,
	linux-mips@vger.kernel.org
Cc: deller@gmx.de
Subject: [PATCH v2 0/6] Drop architecture-specific msgbuf.h header files
Date: Wed, 16 Dec 2026 22:30:53 +0100
Message-ID: <20261216213059.23508-1-deller@kernel.org>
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Helge Deller <deller@gmx.de>

The msgbuf.h header file holds the msqid64_ds struct.
Fix the generic header to support 32-bit big endian architectures
which then allows to drop the architecture-specifc headers.

v2: (based on feedback Arnd Bergmann <arnd@arndb.de>)
- drop "defined(__BIG_ENDIAN)" as it breaks existing BE targets that use the
  low/high layout
- add comment that powerpc uses high/low layout for both big-endian and
  little-endian userland
- rephrase commit message in patch #1

Helge Deller (6):
  uapi: Fix struct msqid64_ds for big-endian architectures
  parisc: Use generic uapi/asm/msgbuf.h header file
  xtensa: Use generic uapi/asm/msgbuf.h header file
  sparc: Use generic uapi/asm/msgbuf.h header file
  powerpc: Use generic uapi/asm/msgbuf.h header file
  mips: Use generic uapi/asm/msgbuf.h header file

 arch/mips/include/uapi/asm/msgbuf.h    | 68 --------------------------
 arch/parisc/include/uapi/asm/msgbuf.h  | 40 ---------------
 arch/powerpc/include/uapi/asm/msgbuf.h | 36 --------------
 arch/sparc/include/uapi/asm/msgbuf.h   | 37 --------------
 arch/xtensa/include/uapi/asm/msgbuf.h  | 50 -------------------
 include/uapi/asm-generic/msgbuf.h      | 17 +++++--
 6 files changed, 12 insertions(+), 236 deletions(-)
 delete mode 100644 arch/mips/include/uapi/asm/msgbuf.h
 delete mode 100644 arch/parisc/include/uapi/asm/msgbuf.h
 delete mode 100644 arch/powerpc/include/uapi/asm/msgbuf.h
 delete mode 100644 arch/sparc/include/uapi/asm/msgbuf.h
 delete mode 100644 arch/xtensa/include/uapi/asm/msgbuf.h

-- 
2.54.0


