Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3918F606A335
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:22:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1RqD9PT
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrRx71P4z3bZs;
	Tue, 29 Dec 2026 09:22:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496541;
	cv=none; b=o3VxGX1G3zBL3DXG0SsfhyPo9/CXD/8t9mNxmyOgSkoMTuURLVMJXRDL15hvtY6RVEyBpwwMTjTWCTnU/fUsq77x4bHyshV+Q4lKliaRnoZ1mwJyk6fIyXrG7h10Iy4Cyx6nmNNyoLVJeBLKYKOVrN1zFga3gOGCEtBAdDpsMAyE+sTexzxnlq4NqYAtUv0ZsfGSYl0bv44TDROZQe835YhFGaZ746KnyB/H22LuqHZnjrUEFh7YgJ2rH0JU8cqjR+7PeNJejZQiGxvyld/nvtIpsvX3Tv845Q5AikgoN4BvEZ7WKQXNS+6/79Vwc/gtPhNKC3fu0idm1JhQyrr76g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496541; c=relaxed/relaxed;
	bh=7/bWEHkTbrQJTLfSHTkxoy4j8JR898SUKjW6qxGEppI=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=VxrnRdPzGf/RwGmr3FKGMocMQvP1XjS48GpeoyxxNarcKzuUIK2pa0L/Libl7+YjpUnyhS7E2FzaC69nBBBiShtcj+qW7EHnXplpaDlvd0b4JQqiEeViIfHvk1Y9s2aYL6z3ToS17ibCEJs04wc+rnFqKj3+UJqSau9ID9fNzOEs2JJIQi5VEC34dyhWmaThsxrcVdg3rMoHqqBImJmUImc+3TdFUzXsIoi4KBxZ14nX4NR5t6cI6j7L1YtHunAc0cAWVhyx7BY5hK7KO4l/fXGxnwhmu1uENrLC315jJVqz1RdeMm1JYxuxdeGdmXXvqw7g2grDnALQoqb6CrSctg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1RqD9PT; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1RqD9PT;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrRt6HJlz30DZ
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:18 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1198860D61;
	Mon, 28 Dec 2026 22:22:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78DE41F000DA;
	Mon, 28 Dec 2026 22:22:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496534;
	bh=7/bWEHkTbrQJTLfSHTkxoy4j8JR898SUKjW6qxGEppI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j1RqD9PTM7DWP1eolJenHKKd4vdMsfpjYykQk5y8sAweAMMSPykXeGrJt4yzjOkDv
	 IhCCp3AT7aT79xE9TcCUjECsrNhn34KIZYE43MJfD69I8Jgj+TZmQaaiewzZeIjoWS
	 mWf5ClX8EhgfXcgcmwMZFBMknO3bvMvCYE8OMTyYgdoNrO/ccdDI+CN1zIEk4w9gYY
	 xxAgp4e94+8aZhug6xRvI79NwqTnpOg8JfD8Dl++u/mXUA67OSTWL0MakKP9ZsIx/H
	 tOvNVblA8Od6xGP1NgznDNZ4mXCDZprFRZj0nP3Qykf3t+QttDJkCOm6m0r2hZ5TVQ
	 TnldDPiUYV9iw==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	linux-arm-kernel@lists.infradead.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-s390@vger.kernel.org,
	=?UTF-8?q?Breno=20Leit=C3=A3o?= <leitao@debian.org>,
	Nayna Jain <nayna@linux.ibm.com>,
	Paulo Flabiano Smorigo <pfsmorigo@gmail.com>,
	Harald Freudenberger <freude@linux.ibm.com>,
	Holger Dengler <dengler@linux.ibm.com>,
	Eric Biggers <ebiggers@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 03/40] crypto: powerpc/p10-aes-gcm - Avoid TOC-relative loads in assembly
Date: Mon, 28 Dec 2026 14:21:06 -0800
Message-ID: <20261228222145.1157409-4-ebiggers@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228222145.1157409-1-ebiggers@kernel.org>
References: <20261228222145.1157409-1-ebiggers@kernel.org>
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

aes-gcm-p10.S loads the vpermxor control vector 'permx' using
TOC-relative relocations permx@toc@ha and permx@toc@l against r2.  This
is broken when CONFIG_PPC_KERNEL_PCREL=y:

- When built as a module, loading aes-gcm-p10-crypto.ko fails with
  -ENOEXEC because arch/powerpc/kernel/module_64.c omits R_PPC64_TOC16*
  relocation handling.

- When built into vmlinux, the linker resolves the relocations, but r2
  is no longer a TOC pointer.  The kernel poisons r2 with -1 at boot and
  exception entry, and C code may use it as a caller-saved register.  So
  an AES-GCM call with cryptlen >= 64 reads from a bogus address,
  typically causing a kernel page fault or loading garbage data.

This went unnoticed because CONFIG_PPC_KERNEL_PCREL defaults to n and
requires CONFIG_POWER10_CPU=y, whereas distro kernels typically target
POWER8 or POWER9.

Replace the TOC-relative loads with PC-relative loads using 'bcl 20, 31,
$+4', preserving LR in gcm_update where SAVE_REGS is not used.  Also
drop the mismatched SYM_DATA_START_LOCAL(PERMX) / SYM_DATA_END(permx)
wrappers and rename permx to the local label .Lpermx.

Tested in QEMU with CONFIG_POWER10_CPU=y and CONFIG_PPC_KERNEL_PCREL=y.

Fixes: 7aa747edcb26 ("crypto: powerpc/p10-aes-gcm - Re-write AES/GCM stitched implementation")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 arch/powerpc/crypto/aes-gcm-p10.S | 24 +++++++++++++++---------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/arch/powerpc/crypto/aes-gcm-p10.S b/arch/powerpc/crypto/aes-gcm-p10.S
index 89f50eef35121..17f0444d0b565 100644
--- a/arch/powerpc/crypto/aes-gcm-p10.S
+++ b/arch/powerpc/crypto/aes-gcm-p10.S
@@ -598,8 +598,12 @@ SYM_FUNC_START(gcm_update)
 	li	10, 80
 	lxvd2x	5+32, 10, 4	# Hh
 
-	addis	11, 2, permx@toc@ha
-	addi	11, 11, permx@toc@l
+	mflr	0
+	bcl	20, 31, $+4
+1:
+	mflr	11
+	mtlr	0
+	addi	11, 11, .Lpermx - 1b
 	lxv	10, 0(11)	# vs10: vpermxor vector
 
 	li	9, 64
@@ -666,8 +670,10 @@ SYM_FUNC_START(aes_p10_gcm_encrypt)
 	vspltisb 22, 1
 	vsldoi	31, 31, 22,1	# counter 1
 
-	addis	11, 2, permx@toc@ha
-	addi	11, 11, permx@toc@l
+	bcl	20, 31, $+4
+1:
+	mflr	11
+	addi	11, 11, .Lpermx - 1b
 	lxv	10, 0(11)	# vs10: vpermxor vector
 	li	11, 0
 
@@ -944,8 +950,10 @@ SYM_FUNC_START(aes_p10_gcm_decrypt)
 	vspltisb 22, 1
 	vsldoi	31, 31, 22,1	# counter 1
 
-	addis	11, 2, permx@toc@ha
-	addi	11, 11, permx@toc@l
+	bcl	20, 31, $+4
+1:
+	mflr	11
+	addi	11, 11, .Lpermx - 1b
 	lxv	10, 0(11)	# vs10: vpermxor vector
 	li	11, 0
 
@@ -1228,9 +1236,7 @@ __Invalid_msg_len:
 	blr
 SYM_FUNC_END(aes_gcm_out)
 
-SYM_DATA_START_LOCAL(PERMX)
 .align 4
 # for vector permute and xor
-permx:
+.Lpermx:
 .long 0x4c5d6e7f, 0x08192a3b, 0xc4d5e6f7, 0x8091a2b3
-SYM_DATA_END(permx)
-- 
2.98.0


