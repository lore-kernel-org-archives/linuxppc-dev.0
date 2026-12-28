Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A0E2606A69C
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:22:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HEM2BVqd
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrRv5C69z30Vb;
	Tue, 29 Dec 2026 09:22:19 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496539;
	cv=none; b=cZU/CBWDrTMQ2psKB39ia0c4z93pOrPekOWIOovTfnbaI68HAJrpRzQXuH3KSKP1vxvF9LmwsDKce62O+K1dRX01eyeO3YFZcPtlWRmaQ1vSt8MbZqkzn70INar4WEIVpRD7MuifaOqK/Dbh+NRZEzGnDlB+mBNAJlCXNTEwDt4XE3jNZOAwRQCmZQM8h5YZ6VgH0kjrovGxUNjf015Im4OKvyTzRROFzkfTxbAmBKZ6FbwEsajvv2ZVI56YrD9S68FNnU9ZFoV1R4LJgfBEllMDhy0VL9aXM9Bsrz/fmTHIcTG1GnGiwzqo52BEsWon/gIgsj2pcsF85sHl6fmtlw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496539; c=relaxed/relaxed;
	bh=c5g2CUkfh1v0ER5Ue/HGdqa8TlDCt95kCswYJW8wotA=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=bUcgAWNlVeCb+XFX41btiGCwpNyxHQTsolfZLB9OEQIAe6TmV1ktpER2Xnil4QnjwDbwOyGTS0FWeQdCsxzccc8xDAvi3TPol0BmK7K6pK2Yd7JjecgGZDcX6mwzhn7BFoeb9FFgw6KMFBgaLaF4GS8MEeEAkcr1jZY0SDAacR0fAmXa0p/IGtLsrATVsWlOfOk890z+qx6LtdHuiyQ25Tf2tc5dW25QuMNKiz1ieWUAMNDNIK41008N3JUI288p66uq3coqFotsAQwqrCO7OzYfq+9Ec2Kb/RNtbL2ONTWFWHuJtkonAKz1rqyfcaY4ClB4a4hL+skA4PAmppUr/A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HEM2BVqd; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HEM2BVqd;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrRr0y7Zz2ySN
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:15 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5CA074150C;
	Mon, 28 Dec 2026 22:22:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D82651F000D9;
	Mon, 28 Dec 2026 22:22:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496533;
	bh=c5g2CUkfh1v0ER5Ue/HGdqa8TlDCt95kCswYJW8wotA=;
	h=From:To:Cc:Subject:Date;
	b=HEM2BVqdxV6kdas7c8PHE/Jozc/E7xsvAD56QaFMeonTsAxUbxJUl2lgpwkGVCvr7
	 aX3lhx6OS3+fs5ON/vCrcDO+uyqyB77ZmnXuoocQAhZrztpBEmNxqVnhI+pDlAQTje
	 owUuHU/XQp4eLjwiswlIcLAIeM9Hv/g5qONYyQPfeN/8fjn0+fqHoLuuQdQe65LW5a
	 HbRNZSaSTIGV63wkgQ9Dv0MVESWcdXaZGRCJkmmBGf9DrF2Ovw043S0Nt8y5zk9Nxr
	 44/y6Q/Vr/S8/il94EWsJxBkM1qAvPMJ+tuIY2HfiAZhPHyZNArKJpSWo6CtVVHgUw
	 /9RXrtur2lalg==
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
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 00/40] Migrate remaining arch-optimized AES modes into lib/crypto/
Date: Mon, 28 Dec 2026 14:21:03 -0800
Message-ID: <20261228222145.1157409-1-ebiggers@kernel.org>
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patchset applies to mainline commit ec4bfec84a86f.  It is targeting
libcrypto-next for 7.6.  It can also be retrieved from:

    git fetch https://git.kernel.org/pub/scm/linux/kernel/git/ebiggers/linux.git aes-migrate-remaining-v1

(Sorry for the very long patchset!  However, sending all this out will
get Sashiko to review the patches, and it helps ensure the different
architectures are handled consistently.  Patches 1-4 are resends of
already-applied prerequisites, included so the series applies cleanly.)

This series migrates all remaining architecture-optimized AES mode and
GHASH implementations from arch/{arm64,arm,s390,powerpc}/crypto/ into
libaes and libgf128hash, removing ~4500 lines of code.

This completes the work started by the x86, riscv, and sparc migrations.

Previously, optimized AES modes on arm64, arm, s390, and powerpc existed
only as arch/*/crypto/ skcipher and aead drivers gated by arch-specific
Kconfig options.  As a result:

- Direct libaes callers fell back to generic or single-block AES.

- Kernels without the arch Kconfig symbols silently ran unoptimized
  code.

- The architectures duplicated traditional crypto API integration,
  scatterlist walking, partial blocks, CTS, RFC4106, and fallback logic.

After this series:

- All clear-key AES modes and GHASH implementations live in lib/crypto/.

- In-kernel users can start using the simpler and easier-to-use library
  APIs without regressing performance compared to crypto_skcipher /
  crypto_aead.  For some planned conversions, see patches 14-33 of
  https://lore.kernel.org/linux-crypto/20260707053503.209874-1-ebiggers@kernel.org/T/#u

- crypto/aes.c provides the traditional crypto API registrations on all
  architectures with fixed priorities, similar to the hash algorithms.
  Existing crypto_skcipher and crypto_aead users immediately benefit
  from avoiding skcipher_walk on linear inputs and from direct
  cts(cbc(aes)), ccm(aes), gcm(aes), and rfc4106(gcm(aes)), whereas
  before those often went through inefficient templates.

- arch/arm/crypto/ and arch/powerpc/crypto/ are removed completely.

Notable changes as part of the migration:

  Common:
  - Allow architecture AES-XTS hooks to skip tweak writeback on final
    chunks, keeping single-shot fast paths on s390 MSA10 and POWER8+.
  - Add stitched AES-CCM data update hooks (for arm64) by keeping the
    CBC-MAC accumulator unencrypted on block boundaries.

  arm64:
  - Speed up standalone GHASH in libgf128hash using 64-bit PMULL instead
    of 8-bit ASIMD.
  - Hash AAD in the same kernel-mode NEON section as payload and tag in
    one-shot AES-GCM, reducing NEON transitions.
  - On CPUs without AES instructions, convert bit-sliced NEON keys on
    demand into per-CPU buffers instead of bloating struct aes_enckey by
    1.7 KiB on all arm64 CPUs.
  - Keep the stitched CE AES-CCM full-block loop while delegating AAD,
    partial blocks, and tag finalization to lib/crypto/aes.c.
  - Use lib/crypto/aes.c for XTS ciphertext stealing instead of custom
    assembly (in-kernel XTS users operate on whole blocks).
  - Remove the dedicated essiv(cbc(aes),sha256) implementations in favor
    of crypto/essiv.c (which still uses accelerated AES-CBC and SHA-256).
  - Fix AAPCS64 32-bit 'int rounds' and length handling.
  - Fix AES-GCM 32-bit bit-length overflows.

  arm:
  - Accelerate single-block AES with CE, also speeding up CMAC, XCBC,
    and CCM.
  - Speed up standalone GHASH in libgf128hash using 64-bit PMULL.
  - Fix 64-bit PMULL GHASH and AES-GCM on big-endian kernels.
  - On CPUs without AES instructions, convert bit-sliced NEON keys on
    demand into per-CPU buffers instead of bloating struct aes_enckey by
    1.7 KiB on all arm CPUs.
  - Use lib/crypto/aes.c for XTS ciphertext stealing instead of custom
    assembly (in-kernel XTS users operate on whole blocks).
  - Fix AES-GCM 32-bit bit-length overflows.
  - Fix the missing HWCAP2_AES check in AES-GCM.

  s390:
  - Replace the semaphore-locked 4 KiB CTR page with a lockless 512-byte
    stack buffer, eliminating lock contention and single-block fallbacks.
  - Keep MSA10 CPACF_KM_XTS_*_FULL for single-chunk whole-block requests
    such as disk sectors, and use MSA4 CPACF_KM_XTS_* for multi-chunk
    and CTS requests (avoiding the old fallback skcipher).
  - Encrypt initial MSA4 XTS tweaks with KM instead of PCC.
  - Speed up contiguous AES-GCM (and add direct rfc4106(gcm(aes))) by
    reusing precomputed H via CPACF_KMA_HS in a single cpacf_kma() call.
  - Keep nonlinear AES-GCM accelerated using cpacf_kma() for full blocks
    and CPACF KIMD/KM via lib/crypto/aes.c for AAD, tails, and tags.
  - Fix AES-GCM 32-bit bit-length overflows.

  powerpc:
  - Keep the stitched Power10 AES-GCM full-block loop (replacing divdu
    with shifts) while delegating partial-block handling to
    lib/crypto/aes.c.
  - Speed up Power10 AES-GCM on short and medium messages by
    precomputing the 13-entry GHASH key table per key instead of per
    request.
  - Handle < 64-byte Power10 AES-GCM messages directly in libaes instead
    of via a fallback crypto_aead.
  - Eliminate Power10 AES-GCM's per-request kmalloc() for multi-segment
    AAD.
  - Reuse the existing POWER8 AES and GHASH perlasm instead of duplicate
    Power10 copies that used no Power10 instructions.
  - Advance POWER8 CTR counters in O(1) instead of per-block
    crypto_inc().
  - Keep POWER8 XTS's single-call fast path up to 4 KiB.
  - Build GHASH H^1 in C without entering VSX.
  - Bound preemption-disabled VSX sections to 4 KiB in AES modes and
    GHASH.
  - Preserve 32-bit e500 SPE ECB/CBC/CTR/XTS in lib/crypto/powerpc/.
  - Fix the Power10 AES-GCM 32-bit bit-length overflow.

The removed arch-specific Kconfig options are superseded by CRYPTO_AES
plus the standard mode options for crypto API users, or CRYPTO_LIB_* for
library users.  Arch-optimized code is now enabled automatically.

All migrated implementations are now directly exercised by the KUnit
suites in lib/crypto/tests/, including randomized multi-chunk,
alignment, and buffer-guard tests.

Almost everything has been tested in QEMU.  A known gap is that QEMU
still does not support the MSA10 CPACF_KM_XTS_*_FULL, MSA4
CPACF_KIMD_GHASH, or MSA8 CPACF_KMA_GCM_AES_* instructions.  Until that
is fixed, someone will need to test those on a real z/Architecture
mainframe (or else that code will need to be dropped as untestable).

Eric Biggers (40):
  crypto: aes - Prioritize library modes over template instances
  crypto: arm/ghash-ce - Disable on big-endian kernels
  crypto: powerpc/p10-aes-gcm - Avoid TOC-relative loads in assembly
  lib/crypto: tests: Add long-length incremental AEAD and skcipher tests
  lib/crypto: aes-xts: Pass flags to indicate whether more chunks follow
  lib/crypto: aes-ccm: Keep CBC-MAC accumulator unencrypted
  lib/crypto: aes-ccm: Add architecture hooks for stitched
    implementations
  crypto: arm64/aes-neonbs - Use 32-bit registers for 'int rounds'
  crypto: arm64/ghash-ce - Use 32-bit register for 'int rounds'
  crypto: arm64/aes - Remove dedicated essiv(cbc(aes),sha256)
    implementations
  lib/crypto: arm64/aes: Move aes-neonbs-core.S into library
  lib/crypto: arm64/aes-ecb: Migrate optimized code into library
  lib/crypto: arm64/aes-cbc: Migrate optimized code into library
  lib/crypto: arm64/aes-ctr: Migrate optimized code into library
  lib/crypto: arm64/aes-xts: Migrate optimized code into library
  lib/crypto: arm64/aes-ccm: Migrate optimized code into library
  lib/crypto: arm64/gf128hash: Add 64-bit PMULL accelerated GHASH
  lib/crypto: arm64/aes-gcm: Migrate optimized code into library
  lib/crypto: arm/aes: Move aes-ce-core.S and aes-neonbs-core.S into
    library
  lib/crypto: arm/aes: Add CE key expansion and single-block AES
  lib/crypto: arm/aes-ecb: Migrate optimized code into library
  lib/crypto: arm/aes-cbc: Migrate optimized code into library
  lib/crypto: arm/aes-ctr: Migrate optimized code into library
  lib/crypto: arm/aes-xts: Migrate optimized code into library
  lib/crypto: arm/gf128hash: Add 64-bit PMULL accelerated GHASH
  lib/crypto: arm/aes-gcm: Migrate optimized code into library
  lib/crypto: s390/aes-ecb: Migrate optimized code into library
  lib/crypto: s390/aes-cbc: Migrate optimized code into library
  lib/crypto: s390/aes-ctr: Migrate optimized code into library
  lib/crypto: s390/aes-xts: Migrate optimized code into library
  lib/crypto: s390/aes-gcm: Migrate optimized code into library
  lib/crypto: powerpc/aes: Split SPE code into aes-spe.h
  lib/crypto: powerpc/aes-ecb: Migrate optimized code into library
  lib/crypto: powerpc/aes-cbc: Migrate optimized code into library
  lib/crypto: powerpc/aes-ctr: Migrate optimized code into library
  lib/crypto: powerpc/aes-xts: Migrate optimized code into library
  lib/crypto: powerpc/gf128hash: Precompute Power10 GHASH key table
  lib/crypto: powerpc/gf128hash: Limit VSX sections to 4 KiB
  lib/crypto: powerpc/aes-gcm: Migrate optimized code into library
  crypto: aes - Drop obsolete per-architecture priority adjustments

 Documentation/filesystems/fscrypt.rst         |    6 -
 MAINTAINERS                                   |   11 +-
 arch/arm/Kbuild                               |    1 -
 arch/arm/configs/exynos_defconfig             |    1 -
 arch/arm/configs/milbeaut_m10v_defconfig      |    3 -
 arch/arm/configs/multi_v7_defconfig           |    3 -
 arch/arm/configs/omap2plus_defconfig          |    3 +-
 arch/arm/crypto/.gitignore                    |    5 -
 arch/arm/crypto/Kconfig                       |   63 -
 arch/arm/crypto/Makefile                      |   13 -
 arch/arm/crypto/aes-ce-glue.c                 |  648 ----------
 arch/arm/crypto/aes-neonbs-glue.c             |  414 -------
 arch/arm/crypto/ghash-ce-glue.c               |  446 -------
 arch/arm64/configs/defconfig                  |    7 +-
 arch/arm64/crypto/Kconfig                     |   84 --
 arch/arm64/crypto/Makefile                    |   15 -
 arch/arm64/crypto/aes-ce-ccm-core.S           |  142 ---
 arch/arm64/crypto/aes-ce-ccm-glue.c           |  324 -----
 arch/arm64/crypto/aes-glue-ce.c               |    2 -
 arch/arm64/crypto/aes-glue-neon.c             |    1 -
 arch/arm64/crypto/aes-glue.c                  |  726 -----------
 arch/arm64/crypto/aes-neonbs-glue.c           |  464 -------
 arch/arm64/crypto/ghash-ce-glue.c             |  400 ------
 arch/powerpc/Kbuild                           |    1 -
 arch/powerpc/configs/powernv_defconfig        |    2 +-
 arch/powerpc/configs/ppc64_defconfig          |    3 +-
 arch/powerpc/crypto/.gitignore                |    5 -
 arch/powerpc/crypto/Kconfig                   |   65 -
 arch/powerpc/crypto/Makefile                  |   35 -
 arch/powerpc/crypto/aes-gcm-p10-glue.c        |  512 --------
 arch/powerpc/crypto/aes-spe-glue.c            |  445 -------
 arch/powerpc/crypto/aes_cbc.c                 |  137 ---
 arch/powerpc/crypto/aes_ctr.c                 |  153 ---
 arch/powerpc/crypto/aes_xts.c                 |  166 ---
 arch/powerpc/crypto/aesp10-ppc.pl             |  585 ---------
 arch/powerpc/crypto/aesp8-ppc.h               |    7 -
 arch/powerpc/crypto/ghashp10-ppc.pl           |  370 ------
 arch/powerpc/crypto/vmx.c                     |   53 -
 arch/s390/configs/debug_defconfig             |    1 -
 arch/s390/configs/defconfig                   |    1 -
 arch/s390/crypto/Kconfig                      |   20 -
 arch/s390/crypto/Makefile                     |    1 -
 arch/s390/crypto/aes_s390.c                   | 1069 -----------------
 crypto/Kconfig                                |    6 -
 crypto/aes.c                                  |   97 +-
 include/crypto/aes-ccm.h                      |   11 +-
 include/crypto/aes-xts.h                      |   56 +-
 include/crypto/aes.h                          |  111 --
 include/crypto/gf128hash.h                    |   42 +-
 lib/crypto/Makefile                           |   27 +-
 lib/crypto/aes.c                              |  197 ++-
 .../crypto => lib/crypto/arm}/aes-ce-core.S   |  151 +--
 .../crypto/arm/aes-ce-gcm.S                   |  234 ++--
 .../crypto/arm}/aes-neonbs-core.S             |   57 +-
 lib/crypto/arm/aes.h                          |  897 +++++++++++++-
 lib/crypto/arm/gf128hash.h                    |   72 +-
 lib/crypto/arm/ghash-ce-core.S                |  202 ++++
 lib/crypto/arm64/aes-ce-ccm.S                 |   99 ++
 .../crypto/arm64/aes-ce-gcm.S                 |  205 +---
 lib/crypto/arm64/aes-ce.S                     |    3 -
 lib/crypto/arm64/aes-modes.S                  |  275 ++---
 lib/crypto/arm64/aes-neon.S                   |    5 -
 .../crypto/arm64}/aes-neonbs-core.S           |   73 +-
 lib/crypto/arm64/aes.h                        |  868 ++++++++++++-
 lib/crypto/arm64/gf128hash.h                  |   66 +-
 lib/crypto/arm64/ghash-ce-core.S              |  176 +++
 lib/crypto/gf128hash.c                        |   16 -
 .../crypto/powerpc}/aes-gcm-p10.S             |  490 ++------
 lib/crypto/powerpc/aes-spe.h                  |  263 ++++
 lib/crypto/powerpc/aes.h                      |  392 ++++--
 lib/crypto/powerpc/aesp8-ppc.pl               |    1 -
 lib/crypto/powerpc/gf128hash.h                |  107 +-
 lib/crypto/powerpc/ghashp8-ppc.pl             |   49 -
 .../crypto/powerpc}/ppc-xlate.pl              |    0
 lib/crypto/riscv/aes.h                        |   21 +-
 lib/crypto/s390/aes.h                         |  512 +++++++-
 lib/crypto/s390/gf128hash.h                   |    2 +-
 lib/crypto/sparc/aes.h                        |   24 +-
 lib/crypto/tests/aead-test-template.h         |  146 +++
 lib/crypto/tests/aes_cbc_cts_kunit.c          |    5 +-
 lib/crypto/tests/aes_cbc_kunit.c              |    4 +-
 lib/crypto/tests/aes_ctr_kunit.c              |    4 +-
 lib/crypto/tests/aes_ecb_kunit.c              |    4 +-
 lib/crypto/tests/aes_xctr_kunit.c             |    2 +-
 lib/crypto/tests/aes_xts_kunit.c              |    2 +
 lib/crypto/tests/skcipher-test-template.h     |  678 +++++++----
 lib/crypto/x86/aes.h                          |   20 +-
 87 files changed, 4787 insertions(+), 9298 deletions(-)
 delete mode 100644 arch/arm/crypto/.gitignore
 delete mode 100644 arch/arm/crypto/Kconfig
 delete mode 100644 arch/arm/crypto/Makefile
 delete mode 100644 arch/arm/crypto/aes-ce-glue.c
 delete mode 100644 arch/arm/crypto/aes-neonbs-glue.c
 delete mode 100644 arch/arm/crypto/ghash-ce-glue.c
 delete mode 100644 arch/arm64/crypto/aes-ce-ccm-core.S
 delete mode 100644 arch/arm64/crypto/aes-ce-ccm-glue.c
 delete mode 100644 arch/arm64/crypto/aes-glue-ce.c
 delete mode 100644 arch/arm64/crypto/aes-glue-neon.c
 delete mode 100644 arch/arm64/crypto/aes-glue.c
 delete mode 100644 arch/arm64/crypto/aes-neonbs-glue.c
 delete mode 100644 arch/arm64/crypto/ghash-ce-glue.c
 delete mode 100644 arch/powerpc/crypto/.gitignore
 delete mode 100644 arch/powerpc/crypto/Kconfig
 delete mode 100644 arch/powerpc/crypto/Makefile
 delete mode 100644 arch/powerpc/crypto/aes-gcm-p10-glue.c
 delete mode 100644 arch/powerpc/crypto/aes-spe-glue.c
 delete mode 100644 arch/powerpc/crypto/aes_cbc.c
 delete mode 100644 arch/powerpc/crypto/aes_ctr.c
 delete mode 100644 arch/powerpc/crypto/aes_xts.c
 delete mode 100644 arch/powerpc/crypto/aesp10-ppc.pl
 delete mode 100644 arch/powerpc/crypto/aesp8-ppc.h
 delete mode 100644 arch/powerpc/crypto/ghashp10-ppc.pl
 delete mode 100644 arch/powerpc/crypto/vmx.c
 delete mode 100644 arch/s390/crypto/aes_s390.c
 rename {arch/arm/crypto => lib/crypto/arm}/aes-ce-core.S (87%)
 rename arch/arm/crypto/ghash-ce-core.S => lib/crypto/arm/aes-ce-gcm.S (67%)
 rename {arch/arm/crypto => lib/crypto/arm}/aes-neonbs-core.S (95%)
 create mode 100644 lib/crypto/arm/ghash-ce-core.S
 create mode 100644 lib/crypto/arm64/aes-ce-ccm.S
 rename arch/arm64/crypto/ghash-ce-core.S => lib/crypto/arm64/aes-ce-gcm.S (67%)
 rename {arch/arm64/crypto => lib/crypto/arm64}/aes-neonbs-core.S (93%)
 create mode 100644 lib/crypto/arm64/ghash-ce-core.S
 rename {arch/powerpc/crypto => lib/crypto/powerpc}/aes-gcm-p10.S (65%)
 create mode 100644 lib/crypto/powerpc/aes-spe.h
 rename {arch/powerpc/crypto => lib/crypto/powerpc}/ppc-xlate.pl (100%)


base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.98.0


