Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1246F606A335
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 02:38:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kzCVOL4q
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsQYD2rq3z3bY7;
	Sun, 20 Dec 2026 13:38:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797734288;
	cv=none; b=TSsbZpiH+6v6/yUYuwZUwjldxYgwCHNABcjmNPsRApY33L/Ni0jrhYJDs/aqNBQZjLL29pqv2cI5WVNfp5Qsym/WPRv0wywMXbQjr+ZNhXTdiI6sIRfhBFAhelbhGgrM7L5Xn7P37AY3MF2/JupWgeQFtRW/fPKMeFIZ8k2Iyx3iqui+PyYzrEyiut+vx6S7Iz7+IC5BX/iD9qSHHQmD88rp5L5F0CUZVSRsL60N7Z6h8A9QUkj/8dt42jga7bwZQ0vQ67RS0/Nqur22W/dJau3M+9LTVT7r9wQTDkDPggtDxkqwzyRbA5ej+ZYka79iaDV6qxbtr47MsLXQINMEFA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797734288; c=relaxed/relaxed;
	bh=hKLz7DcoGCdwxLzBjaicES7Nme4qjx8AJzZ4+ZGnk9k=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=CPslUHu5nZTqqglPj9ByzqE+D2otS+M2aA4Ss3I/vTIzsg6EbwIBb/X6VyBigyTzcfVN/Wdd1FqBFFVNYcwZW9jqc2ulEbd25D1iioWdjM4Jr+mAcCrk/UJRqx/uF9DV06FXEeFiysH6uxTTuQYyYt0YuIcz36cABdTG52ZPlW2BlMV+l5+J5aEyLlf0/UaIW+8DZ2qSkuxLljQKDS6YEitOmeqhR4x/oA1UADXZDnAltb/vLDE5CwAgXvT5vyH9CY/3Dp0xERLg6+FZ3z/6aKOrgsYkt1NR5FxH1LUiBnDY7tvmwlmV44PmkMKbAoSU7qBEVaORx5exzxgV1jkxkQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kzCVOL4q; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kzCVOL4q;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jsQYC2BNmz3bVW
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 13:38:07 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 851D560F31;
	Sun, 20 Dec 2026 02:38:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B19131F000DA;
	Sun, 20 Dec 2026 02:38:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734283;
	bh=hKLz7DcoGCdwxLzBjaicES7Nme4qjx8AJzZ4+ZGnk9k=;
	h=From:To:Cc:Subject:Date;
	b=kzCVOL4qCbMqGvTuQyehb1uyA38Js1ozwkpGagyDxbs+oaJciuN4kB+orCV3vRCG2
	 /D+6n0KS8yKG8CvAB84NMKhgINFOyuxRrQqzjVX3aNFiuvcCBiz2FC+WW+gLb3xqZf
	 Fv4kkxS1LogPawLGHzRz8fjmckGkGdLvOF000oYeu/9PpPoctxOeUcLNOEjeBXlUdm
	 57WKW9yIdfXlHqAbHiHNjPl1Lx3G++3sgnNT40+gC8VqZxKrFpdwXbYQZEMdstOoal
	 I75EU0dvMvCkb168zM/HFP05Hhs/lKycyvBPRLChxEBqbwlG9FR3ntDbENzFKbW1Wc
	 a9U4nxwCbrdQw==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-crypto@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-security-module@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Kees Cook <kees@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Stefan Berger <stefanb@linux.vnet.ibm.com>
Subject: [PATCH v2 00/25] tpm: Refurbish tpm_transmit_cmd()
Date: Sun, 20 Dec 2026 04:37:23 +0200
Message-ID: <20261220023749.2382873-1-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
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

OVERVIEW
========

Two things motivated this series:

1. A failed 8 KiB allocation can cause the driver to skip TPM2_Shutdown
   or leave a context loaded. Reuse one command buffer per chip instead
   of allocating one for each command.
2. HMAC boilerplate obscures the TPM commands in five callers. Compute
   the command HMAC and verify the response HMAC in tpm_transmit_cmd().

BREAKDOWN
=========

01-06  Unsorted bug fixes.
07-08  TIS driver latency optimizations.
09-13  Refurbishment of tpm2-space (/dev/tpmrmX).
14-20  Reducing allocations with a shared chip->buf.
21-22  Migrating TPM 2.0 HMAC boilerplate to tpm_transmit_cmd().
23-25  Adding a new TCG subsystem.

CHANGES
=======

v2:
- Use atomic bit operations for the vTPM proxy state flags. Pair
  lockless reads of the request and response lengths with WRITE_ONCE().
- Include <linux/bits.h> in <linux/tpm_command.h> for BIT() and GENMASK().
- Clarify in the commit message that only the /dev/tpmrmX cdev changes
  parent. The sysfs hierarchy stays the same.
- Keep buf->capacity so that the first handle after the 10-byte TPM
  header stays aligned on a four-byte boundary. Check this at build time.
- Validate the size of the authorization area before appending another
  session. Reject invalid command buffers before transmission.
- Fix the spelling of TCG_ALG_ECDSA in the commit message.

VERSIONS
========

[v1] https://lore.kernel.org/r/20261220011037.1461168-1-jarkko@kernel.org/

Cc: keyrings@vger.kernel.org
Cc: linux-crypto@vger.kernel.org
Cc: linux-hardening@vger.kernel.org
Cc: linux-integrity@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linuxppc-dev@lists.ozlabs.org
Cc: linux-security-module@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: David Howells <dhowells@redhat.com>
Cc: Dmitry Kasatkin <dmitry.kasatkin@gmail.com>
Cc: Eric Biggers <ebiggers@kernel.org>
Cc: Eric Snowberg <eric.snowberg@oracle.com>
Cc: "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: James Bottomley <James.Bottomley@HansenPartnership.com>
Cc: James Morris <jmorris@namei.org>
Cc: Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Kees Cook <kees@kernel.org>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Mimi Zohar <zohar@linux.ibm.com>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: Paul Moore <paul@paul-moore.com>
Cc: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Cc: Roberto Sassu <roberto.sassu@huawei.com>
Cc: "Serge E. Hallyn" <serge@hallyn.com>
Cc: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Stefan Berger <stefanb@linux.vnet.ibm.com>

James Bottomley (1):
  tcg: Add hash and HMAC helpers for TCG algorithm identifiers

Jarkko Sakkinen (24):
  tpm: vtpm_proxy: Allow the emulator to retry reads and writes
  tpm: vtpm_proxy: Honor O_NONBLOCK on reads
  tpm: Drain callbacks when cdev registration fails
  tpm: ibmvtpm: Release resources when probe fails
  tpm: Validate the primary before returning its handle
  tpm2-sessions: Reject mismatched response session attributes
  tpm: tpm_tis: Avoid redundant TPM_STS reads after waiting for VALID
  tpm: tpm_tis: Defer the relinquish settling period
  tpm: Look up command attributes once per TPM space command
  tpm: Copy only modified data in tpm2_save_space()
  tpm: Make chip->dev the parent of the /dev/tpmrmX cdev
  tpm: Simplify TPM2 space setup and /dev/tpmrmX cleanup
  tpm: Allocate work_space only for /dev/tpmrmX
  tpm2-sessions: Resolve handle names before building commands
  tpm: Reuse a per-chip command buffer
  tpm2-sessions: Drop TPM2_NAME_SIZE
  tpm: Use a static parameter body in tpm2_create_primary()
  tpm-buf: Remove sized buffer support
  tpm-buf: Remove buf->handles
  tpm-buf: Make tpm_buf_read*() fallible
  tpm2-sessions: Trim away the out-of-date documentation
  tpm: Do HMAC computation in tpm_transmit_cmd()
  tcg: Move algorithm identifiers to linux/tcg.h
  MAINTAINERS: Add an entry for the TCG headers

 MAINTAINERS                               |  10 +
 drivers/char/tpm/st33zp24/st33zp24.c      |   4 +-
 drivers/char/tpm/tpm-buf.c                | 208 ++----
 drivers/char/tpm/tpm-chip.c               |  52 +-
 drivers/char/tpm/tpm-dev.c                |  11 +
 drivers/char/tpm/tpm-interface.c          |  73 +-
 drivers/char/tpm/tpm-sysfs.c              |  78 +-
 drivers/char/tpm/tpm.h                    |  74 +-
 drivers/char/tpm/tpm1-cmd.c               |  90 +--
 drivers/char/tpm/tpm2-cmd.c               | 357 +++------
 drivers/char/tpm/tpm2-sessions.c          | 867 ++++++++++------------
 drivers/char/tpm/tpm2-space.c             | 298 +++-----
 drivers/char/tpm/tpm_ibmvtpm.c            |  51 +-
 drivers/char/tpm/tpm_tis_core.c           |  80 +-
 drivers/char/tpm/tpm_tis_core.h           |   1 +
 drivers/char/tpm/tpm_vtpm_proxy.c         | 120 +--
 drivers/char/tpm/tpmrm-dev.c              |  14 +-
 include/linux/tcg.h                       |  24 +
 include/linux/tcg_hash.h                  | 157 ++++
 include/linux/tpm.h                       |  78 +-
 include/linux/tpm_buf.h                   |  44 +-
 include/linux/tpm_command.h               |  44 +-
 lib/crypto/Kconfig                        |   9 +
 security/integrity/ima/ima_crypto.c       |   4 +-
 security/keys/trusted-keys/trusted_tpm1.c | 138 ++--
 security/keys/trusted-keys/trusted_tpm2.c | 172 ++---
 26 files changed, 1393 insertions(+), 1665 deletions(-)
 create mode 100644 include/linux/tcg.h
 create mode 100644 include/linux/tcg_hash.h


base-commit: 0caf783ff13f7742f816097f9beab830026a5983
-- 
2.47.3


