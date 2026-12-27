Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30E62606A324
	for <linuxppc-dev@archiver.kernel.org>; Sun, 27 Dec 2026 19:34:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WrZYN1q1
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jy8m86Xffz2xlq;
	Mon, 28 Dec 2026 06:34:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798400040;
	cv=none; b=OpNCz9CIpYQF1HyHHvyh8KAaiiTiw+1EdREsLWhCOL6fV3nXghCwvnKMFWvs1MwW8DNEbwrN4DSuo26SlsDKpK0YMnbOM4YU26F1vSh6AhjK6bI0h9gaPiRu/zGOSSDNWu84143wsn8XoiXnQudQ0TKopoMbquVZi0IJSeHX2kg05aNSEZEmVJGHAouP2IvBd9ZvioIMBkd/FpI5HHwEkv2AtDFqwMsMZkn+8b1lfU4BKGYgnG9wdjrBZtaoDq9PGEvpIYjzjDDsf0vc1La8DchSqQGhKAvHWzreONRVVPyDu7vVN2g5WrzWvHcgGdI5IM8st0YiKi527iXLbap55g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798400040; c=relaxed/relaxed;
	bh=TuUtWe8KYycDPVsn3zIFtI6AYT0FMzTRYIxpo3JyFZU=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=JCj/pao1qlAY1WyO93LSHe+WT3wnfIZmyQqm7PDCaL6tA1cA5ZynkAhO2hrQYo7PwhZtYB6LGPMqteMa0zHS7fiLNaVOuDZKIybcHU7+RCAh4fY6cw5LpsOlzXQUg2l+pPzyXGRhmeyU2EgXgvbcXPMZfO2AeGTh40daNn1mnfpH1bURdADVWztNiNxeB96Okd7cPKV74Iq9XklNKWO3XFWDvTs9SsaV2cYd/BWK26t05JwlNUdNYYdNFOQi6z//5P8/qSCTd0llz0m41Q0FixuGqc/DKy9RRJT3rFex3XiNBmUQI+rdO7vciuu7m9uA/bqcClLlOcIfynmphpQqHA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WrZYN1q1; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WrZYN1q1;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jy8m72Jyvz2xLm
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 06:33:59 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BC8B960A52;
	Sun, 27 Dec 2026 19:33:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26ADC1F000D9;
	Sun, 27 Dec 2026 19:33:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798400036;
	bh=TuUtWe8KYycDPVsn3zIFtI6AYT0FMzTRYIxpo3JyFZU=;
	h=From:To:Cc:Subject:Date;
	b=WrZYN1q1LSu6mkiNXHV8XgbXCVQ2JgIR20ubCCY+OvKwJZSNkQbVPRxf652eBnTnL
	 alvev4TVHjZi3oTWIM6oIh65FbVtCU6biVqg8B5kIpX+F6bNH0mIvbMTUtLzEHrzki
	 hQFF/T5h5IKv5dgaatxePgZnynHoHIfYNvhc4F///TxfrREJ4OiTv6EnEk06BMdWY0
	 BkNGt4KhDIx0qeUQYaZD1310I4rgZuHPNHoTHwedoAt1v8vGytJCwhgLtFk5mSMOYn
	 4+c7mYCs2UwRGB5Hl8gBLPejTmsTTIeY6s2AnuUrdKxTMdaQB4DCpmO8g3+6sVsrLm
	 HMdjl1kd5ZdcA==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	linuxppc-dev@lists.ozlabs.org,
	Eric Biggers <ebiggers@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] lib/crypto: powerpc/chacha: Avoid TOC-relative loads in assembly
Date: Sun, 27 Dec 2026 11:33:51 -0800
Message-ID: <20261227193351.75442-1-ebiggers@kernel.org>
X-Mailer: git-send-email 2.98.0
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

chacha-p10le-8x.S loads the vpermxor control vectors 'permx' using
TOC-relative relocations permx@toc@ha and permx@toc@l against r2.  This
is broken when CONFIG_PPC_KERNEL_PCREL=y:

- When built as a module, loading libchacha.ko fails with -ENOEXEC
  because arch/powerpc/kernel/module_64.c omits R_PPC64_TOC16*
  relocation handling.

- When built into vmlinux, the linker resolves the relocations, but r2
  is no longer a TOC pointer.  The kernel poisons r2 with -1 at boot and
  exception entry, and C code may use it as a caller-saved register.  So
  a ChaCha call with len >= 256 reads from a bogus address, typically
  causing a kernel page fault or loading garbage data.

This went unnoticed because CONFIG_PPC_KERNEL_PCREL defaults to n and
requires CONFIG_POWER10_CPU=y, whereas distro kernels typically target
POWER8 or POWER9.

Replace the TOC-relative loads with PC-relative loads using 'bcl 20, 31,
$+4'.  LR has already been saved by SAVE_REGS at both call sites.  Also
drop the SYM_DATA_START_LOCAL(PERMX) / SYM_DATA_END(PERMX) wrappers and
rename permx to the local label .Lpermx.

Tested in QEMU with CONFIG_POWER10_CPU=y and CONFIG_PPC_KERNEL_PCREL=y.

Fixes: 62d9e4750655 ("crypto: chacha20-p10 - An optimized Chacha20 implementation with 8-way unrolling for ppc64le")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---

This patch is targeting libcrypto-fixes.

 lib/crypto/powerpc/chacha-p10le-8x.S | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/lib/crypto/powerpc/chacha-p10le-8x.S b/lib/crypto/powerpc/chacha-p10le-8x.S
index 7a32fc6493f12..5d30b2e17ba5e 100644
--- a/lib/crypto/powerpc/chacha-p10le-8x.S
+++ b/lib/crypto/powerpc/chacha-p10le-8x.S
@@ -619,8 +619,10 @@ SYM_FUNC_START(chacha_p10le_8x)
 	vspltisw 21, 12
 	vspltisw 23, 7
 
-	addis	11, 2, permx@toc@ha
-	addi	11, 11, permx@toc@l
+	bcl	20, 31, $+4
+1:
+	mflr	11
+	addi	11, 11, .Lpermx - 1b
 	lxvw4x	32+20, 0, 11
 	lxvw4x	32+22, 17, 11
 
@@ -766,8 +768,10 @@ Loop_last:
 
 	vspltisw 21, 12
 	vspltisw 23, 7
-	addis	11, 2, permx@toc@ha
-	addi	11, 11, permx@toc@l
+	bcl	20, 31, $+4
+1:
+	mflr	11
+	addi	11, 11, .Lpermx - 1b
 	lxvw4x	32+20, 0, 11
 	lxvw4x	32+22, 17, 11
 
@@ -832,9 +836,7 @@ Out_no_chacha:
 	blr
 SYM_FUNC_END(chacha_p10le_8x)
 
-SYM_DATA_START_LOCAL(PERMX)
 .align 5
-permx:
+.Lpermx:
 .long 0x22330011, 0x66774455, 0xaabb8899, 0xeeffccdd
 .long 0x11223300, 0x55667744, 0x99aabb88, 0xddeeffcc
-SYM_DATA_END(PERMX)

base-commit: a79bf1f88dfcc4669a7b8c8dd1dcf354deda32bc
-- 
2.98.0


