Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 690F8606A684
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 16:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Mo2XiaPq
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf6Qn1g0Fz3bgd;
	Wed, 02 Dec 2026 03:53:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::432"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796144001;
	cv=none; b=Hq0FeKmei4qVcQym8QG5PxBD0YMRHkV+RvTex5z+epYKsZh3Ao0axykTaO5ZsWHURD6+tdqsjJ2Nyv4SFNycWGoYViE4yLddQ6zk9zrDmeTY2zCCXBNPDumR0Ls54Sfv9ePuCX1zJbdXT/LL0jg6GOkXfZhe/gPyrabw8CM6L4KqpG7T54j7/5NfFZ/riNr8Um4cgqj13NN/+ONkU+DZ4Qyq/9tTMsAeFpDOR1wdxjZT6sC/TFNRSnebCG1y1J9QnTSKSyrEMoMgmHpwSG33e8uy3vOdhE10ovPHoH/C8UzMZOKakU7l1YtV9t5d/rd31W8oiv6qnwALWCIuDmQ+VA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796144001; c=relaxed/relaxed;
	bh=/d7pOIPpcrjY+njTT94gOCJ4guEpJHr0pg7HQa4J8JU=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=Wl+vkNV/IUhI/I4KXD4noCcL9TpPj8yxGupTSIG6GI8/KrvPJ16889POiK89XQq3NxRx17AbabUsx2psm6FjXpoDh3/kYetwMoY/dB1m3fz0hpfilTn/ABLAsJpuQPcTdT6orS4ObS2RUWCDyydEmH4PTs300NmJ+etiGIKoDIk86CKhvGin6yoBF7B9Sez+u2frIfz5mBM+Iq44BSf4bR+gA08TiiR16Cx5rzIsaxJFsfUoyOyuXJwezgDmAJ9mKcUDIIdYWc9WVhI6zXkAatkRXuwTQptPLuyKiaBP5wDQnRiN7rtI6vfVGVrXxwKffdRyn61SZ4mK97jS/MQamg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=lukasstockner.de; dkim=pass (2048-bit key; unprotected) header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Mo2XiaPq; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::432; helo=mail-wr1-x432.google.com; envelope-from=lukas@lukasstockner.de; receiver=lists.ozlabs.org) smtp.mailfrom=lukasstockner.de
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=lukasstockner.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Mo2XiaPq;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=lukasstockner.de (client-ip=2a00:1450:4864:20::432; helo=mail-wr1-x432.google.com; envelope-from=lukas@lukasstockner.de; receiver=lists.ozlabs.org)
Received: from mail-wr1-x432.google.com (mail-wr1-x432.google.com [IPv6:2a00:1450:4864:20::432])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf6Ql37BZz3bcb
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 03:53:18 +1100 (AEDT)
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so8129734f8f.3
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 08:53:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lukasstockner-de.20260707.gappssmtp.com; s=20260707; t=1796143995; x=1796748795; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/d7pOIPpcrjY+njTT94gOCJ4guEpJHr0pg7HQa4J8JU=;
        b=Mo2XiaPq7RpWG06ATY9zYWaQ8+07+Ne5KjOH1lgJYuyskuWGlejjEZT0Ih4vu6q783
         gXvs8UmBTJsNwj83f/lHGhpJU/yDrHTmiJORd7eaMoTZRPX3apRkQgpmMv41AqjeDrNr
         L1/4/zOgNvzXTih5rkrIhWID9VdMUZLS+VFze8zIrLSRVom11rMOpdY8QkynX5BLshEs
         w/GORmiKPQqdcew5+/s1TZTWBwwZj1S1f+sj/K68lMnqTFySwrOmZ1Jaz44WJdaU4xeC
         aIITmsbEJf42TsMFF6U7/Q81Lti/l1Dd5n8dN/39/OWEWpMp0/k4Ds1UpahMN7bTMaxy
         heKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143995; x=1796748795;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/d7pOIPpcrjY+njTT94gOCJ4guEpJHr0pg7HQa4J8JU=;
        b=PWYshb5vNH96D7/kJUbiD7j8TSWPAGlsUTGSz4DbO7TvGwQz+VjicvMxxDUiEMk2Os
         gqXvjFieEi7jTc0/oVV9uMNsG6KCrLsvJjjJRJD9SOWNb0qX6uOQSPmcYy0BagDvNaIc
         6Ta8I8efRU0zOex/MYDu5I/ot6MLUUVywxumnF3ssKUej5puyYX8HZIfZHcxEkCypdjJ
         kk6W2RbCLj3NvrcoR5i6NlDkKXOjjppB6bg3cL0KI0zgIBuO0ME05S9i426xz2nL3jdv
         rypJc5i06TpkbkxtlpJ+8lHCtLnX8NmDC2k+UzhmhRJdrMwXcIJ8YJ2sGyaXl1mhvPtA
         8Otg==
X-Forwarded-Encrypted: i=1; AL+hErGzEpISlSr4E84MQuNwAaBOfm37gdcAkSYGYvQI+c3F6rssTVShiEtRJfhjdYEgyZ8DePMabWr8x6YX9/c=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/M7QXEhwaIYYq0Gt2dH4mtuQb8etXonkjDO63nsdVwQSOXjh/q
	12tDU8ad2Uc3n5be+1mibH9iy1e9Sq8+P2i4vAF9VBPuJXvbkw+atVs73cNN3jw7YU0=
X-Gm-Gg: AZFdTZdDOthkwbF0QXrsi2LLy0j/DTn0R7nUW8OV11K/1MUKFaZhOUmi5C8QGfarGK5
	Tdb8dHzQeJALSn6TR77WJtTuMhTi5Mry4+ecAR2N99K9SHL449D9hD/qPrLAXtCjr/pyIV8QAMb
	G1TuBRt+zVrKxdXhmWaZDqzwPXvCbqrFWX4BnYU+XH3DWQVx4beRWfvYrOtQXUrOvxuGDN/TJlc
	VlEU/5PTqjec0onoHQ+PxH8tF71gAGQH5+/B4Em3sznQex9UP1OBq+ZWRAzFZGZBCfYeO5CIzDE
	Jc0YmKblF5Q/ExLM36j8Iab52K1NkqL/qP1zQ0DgANawtSLZVD13e4BzpkfnnrKUdS6udKEuGt0
	COf/Dbl0gtbp6ISQVKKIMp12A6nLnfxhr7JzbZe5U2BTsF+pUIgDSNFyNv2oMMIxYqSY8XwwpBM
	WYTFepBtQSXog7Qg7GZ039ypdPb6QaYuGHbJrKBNn1mK8uHAWmVBztXQh5q9cnLAtU84GMTB/rD
	6RAE2eVqW4F9NBTlt1ppIU9NoncrChlMDnQlWw5UQflFZpn5Q8Vg3sQW8rKmkPePEGZ2M9uQzCi
	E8CNGJ5rr0QEhOgdYE6tymDg45JRqcnT2HIJHyNSMKG7uiEmYXjL0uTX3SXqjnNGM7iE1EdUPpE
	gCKBAPdU+8jUolbcm3ovE
X-Received: by 2002:a05:6000:2c0a:b0:498:1a65:50ce with SMTP id ffacd0b85a97d-4abb1ab5d1amr76776291f8f.22.1796143994593;
        Tue, 01 Dec 2026 08:53:14 -0800 (PST)
Received: from lukas-laptop (p200300feff05c900f3466834a17f39d0.dip0.t-ipconnect.de. [2003:fe:ff05:c900:f346:6834:a17f:39d0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm71207855f8f.1.2026.12.01.08.53.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:53:14 -0800 (PST)
From: Lukas Stockner <lukas@lukasstockner.de>
To: Hari Bathini <hbathini@linux.ibm.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Naveen N Rao <naveen@kernel.org>,
	bpf@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Lukas Stockner <lukas@lukasstockner.de>
Subject: [PATCH v2 0/7] powerpc32/bpf: fix BPF-to-BPF calls and instruction folding
Date: Tue,  1 Dec 2026 17:53:06 +0100
Message-ID: <20261201165313.413960-1-lukas@lukasstockner.de>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes several bugs in the 32-bit PowerPC eBPF JIT.

The current function prologue/epilogue assumes the calling convention for
main programs, while generated calls follow helper calling convention.
Therefore, patch 1 makes it generate a helper-style prologue/epilogue for
subprograms instead.

Patch 2 and 3 are needed to fix the additional arguments in subprograms.
Currently, the fifth argument is not being loaded in the prologue, and
all of them may be overwritten by register reallocation logic when they're
only passed on to another call.

Patch 4-7 are for the 3-operand folding logic.
First, the code wasn't updated when MOVSX was added, so it currently gets
folded away as if it was a regular MOV. Patch 4 adds a check for this.
When the second instruction uses the same source and destination register,
the current folding doesn't work because it will end up using the previous
value of the register, even though it should have been written by the
first instruction. We encountered this for the case of verifier-inserted
zero-extension MOVs, but it also affects other ops. Patch 5 fixes this.
Additionally, several ALU operations currently don't handle the folded
second operand correctly, so Patch 6 fixes them.
Finally, Patch 7 prevents the JIT from folding instructions if the second
one is a jump target, since the jump would otherwise target the folded
result and incorrectly also execute the MOV.

Testing:
We found these bugs in an eBPF-based CLAT program on various WiFi APs,
where it would trigger kernels panics on PPC32 hardware (e.g. Enterasys
WS-AP3715i with Freescale P1010 CPU).
While working on the fixes, I tested in QEMU on g3beige using small
reproducers (generated by GLM 5.3 Flash).
Afterwards, we backported v1 of this series to v6.6 and tested it on the
WS-AP3715i, and with the fixes applied the CLAT program now works fine.
A WIP version of this series has also been deployed on several APs in
production without problems.

Lukas Stockner (7):
  powerpc32/bpf: fix argument passing for subprograms
  powerpc32/bpf: fetch fifth argument in BPF subprograms
  powerpc32/bpf: mark all argument registers seen in function calls
  powerpc32/bpf: don't fold MOVSX into following instruction
  powerpc32/bpf: fix MOV folding with in-place operations
  powerpc32/bpf: use src2_reg for all ALU operations
  powerpc32/bpf: don't fold MOV into jump targets

---
v1 -> v2: Reworked MOV folding patch to fix additional issues
v1: https://lore.kernel.org/bpf/20261122194205.218543-1-lukas@lukasstockner.de/

 arch/powerpc/net/bpf_jit.h        |  4 +-
 arch/powerpc/net/bpf_jit_comp.c   |  8 +--
 arch/powerpc/net/bpf_jit_comp32.c | 83 ++++++++++++++++++++++++++-----
 arch/powerpc/net/bpf_jit_comp64.c |  5 +-
 include/linux/bpf.h               |  2 +
 kernel/bpf/core.c                 |  9 ++++
 6 files changed, 90 insertions(+), 21 deletions(-)

-- 
2.56.0


