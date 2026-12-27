Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D661606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sun, 27 Dec 2026 19:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mpUhGQRC
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jy8lz4tfvz2xlq;
	Mon, 28 Dec 2026 06:33:51 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798400031;
	cv=none; b=eJ/RerJFz3ulmpJ5yzqIA88uBqrgVAN0GiaIqz4LVb7Ni99x7jGUNnVnxJJF5d4GOviRJ9/AqYuRh5h+8w+WObnAYi1YGGVwpbdu8w8M7jxxxxGliiuTt+07XG0Dt1tQ3UqAhvRqqtpbZFnM3i0/rt64q76mP0cPTmbczm3tg97D7ySF7juGmXoJpgWxqzvRixG5AQoZNDhhUpWaJUWqd0ugFtkn9RXz4yEDphqf957eZFM4jHCPQYKp8O6P3ofqxyDNgrbSmm1B3DBd76r15Ba9ldhduEoHvVy309tQyihRVYuztuCNCl1fCWfmD3NgNz31WAORWzeCsCy+/1uGmw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798400031; c=relaxed/relaxed;
	bh=C8pXYYsZ/wdBY1Cxhl56LC1/nxvayMq61tBy7oQZUSI=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=KkI5grvC5p4mipQz3nN66Gm+BLWn8rwKjAz7U8AA7zVZeC4AcGdSiDJ5fy/8XM1OwDgD6nICtGPfLS0mFh8towwYLudb3zNa1uzv8mxhm1f7/Jvg9UTUBiek+ieRgNauz9CB23ADEjOZLKbERc7HSW22FfB2NF1XRjK1OXgsND/W7pFf4JCHorWcyrXgXNuGDHqfp3L9ipZTv1GAHypc+zfVjLpQOGeFFqUlpsne67OvqFe0O5FvlYxJ6mstndaj63/meguF6WbUrRX4lDcPuwU5P4qKf71QPL0NYwahDXXBiJdfkBSEPz4ANLjw6qn2Tdqf6msi1OUlZqHutB1QZQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mpUhGQRC; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mpUhGQRC;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jy8ly1JLYz2xLm
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 06:33:50 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D3D0741898;
	Sun, 27 Dec 2026 19:33:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FFDF1F000D9;
	Sun, 27 Dec 2026 19:33:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798400026;
	bh=C8pXYYsZ/wdBY1Cxhl56LC1/nxvayMq61tBy7oQZUSI=;
	h=From:To:Cc:Subject:Date;
	b=mpUhGQRCdwFVI31vh6dIUb13MppYZEpEOLhrvHVywvZknOBqJmmLHZ3kt/Vv63Sgx
	 LXRDE2fZM/P7O8Xc/yJdDzUAZip/CSsR2vrJdIfhz7HlNRwYkb6HyyOlnOz3dBk1Kw
	 CHcZTB+3YBfW7NeoCvRi+2CnLdOMQmVBI4CtOO5GdaTNOY5lB5Nm5zWSmr+N10yBHa
	 n1QP7iKwKV1RnsHWlWFN7EKaCvDtRBAk1KxTNuj7wSC0vO5UU3bysEWtF2Y7F5IowB
	 UAhWf/oE4voEBpYSWMcuTKaA4JLP21z/DEYkQsBU3yc5gtvf75z2Uf1x+OkfzTGZ+x
	 EUA3gutLIUKAA==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	linuxppc-dev@lists.ozlabs.org,
	Eric Biggers <ebiggers@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] crypto: powerpc/p10-aes-gcm - Avoid TOC-relative loads in assembly
Date: Sun, 27 Dec 2026 11:32:13 -0800
Message-ID: <20261227193213.75229-1-ebiggers@kernel.org>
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

This patch is targeting libcrypto-fixes.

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

base-commit: a79bf1f88dfcc4669a7b8c8dd1dcf354deda32bc
-- 
2.98.0


