Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 504DB606A32F
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 01:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d3fH683s
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsNf916V0z3byh;
	Sun, 20 Dec 2026 12:12:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797729137;
	cv=none; b=m5tD5do8ua+ZznV3XBfeNZ0PhED26U+xtD+tg/Eqzm4dkhBtRDHmg5wLA2SuyVWqZXjEFokFf1GcdImq5gaDFakhqQvrfDnqlELgbBYI1uTihWy6Guemg2jAxzIGMZUth5YoNj7dIW8Pwm7cIaJ1e3A3yoUhF5wnT6w8UUfFk7NvxzhOn0omybbkTTYEjahgFNHRgeqka0KoW5aXXmP1V+CAg+VB6rMzBTXWUs+ImW5R4+xOJ9B5fZVKQcTHfwisbnlx10u6AiRQGxSoH4IL6irvERY++6IRWMVdZA7L9lsZCM5gIcDJhRU3tVWxbV4g4STo7T1laA2a5n0VEeCQxw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797729137; c=relaxed/relaxed;
	bh=HJTgPyh7oiEssMHnaRnaW4aB0kWCyKYMTtRVFTi7bic=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=JU4GJnsUU3G9+cXh0zx/w+TjBKvQ13Ai877FKDWfbu5pbgZV+c7C7OYfo4cXwDh512h7SogIBh4bhmuNIRvJNtNfcP2TEG/UmIJiLCbadRu46KUUOxP9HhwSabLYOwvCNpeFgW0m64Z8OHzI79FRshtdfYnfvlt15EfpbWE6Ym4x3i+SX6qS5Masev4qZTDwEUyI6txRjdHEIlp3BKRH6i05ntbeAKHOiu07meHk2JlPrkFd/679KopSd+19ALJx3cxSn30f2A7yRTqJYEbx4tEfkneam/vc4fA8R68dt1yRNZJr8cN6EbRf9krqKcVED/zzgXoUsSOyz3ED2dD0ZQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d3fH683s; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d3fH683s;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jsNf81cTPz3bbx
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 12:12:16 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 93415438F2;
	Sun, 20 Dec 2026 01:12:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id DA75D1F00AEB;
	Sun, 20 Dec 2026 01:12:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729134;
	bh=HJTgPyh7oiEssMHnaRnaW4aB0kWCyKYMTtRVFTi7bic=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d3fH683sO95fiu5GZC/waA0yfQOI+Z6f5r8/owqQic186BBgmRqEVMnDSF8mWa7PH
	 /OtH5N3s/OUeAc8yyFAyhaXCr9URnJtNbqbTQLXHqCK7fI2sxocs4U+0V6LyeluU1H
	 a5zN0FRTD/+eNUfv/VJJNAWcgDLNoDApaKBYnf2fi+p4qgIrdBCsr18/QboDykfnOJ
	 2498q+xpbhBEmMOqqRlwfRK34w1k+5afUbc5Io423aWOQOIlRN7456wfVFqoWywMk7
	 Y49Yb0PP9yNyN3X+FREcaElvrEqKBXo/VKT4MmMA2sO1YhYB+n6xT0AEVvxcE25c0i
	 mrk7tLTT0LZDg==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	linux-hardening@vger.kernel.org,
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
	Stefan Berger <stefanb@linux.vnet.ibm.com>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>,
	Jonathan McDowell <noodles@meta.com>
Subject: [PATCH 23/25] tcg: Move algorithm identifiers to linux/tcg.h
Date: Sun, 20 Dec 2026 03:10:34 +0200
Message-ID: <20261220011037.1461168-24-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220011037.1461168-1-jarkko@kernel.org>
References: <20261220011037.1461168-1-jarkko@kernel.org>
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
X-Spam-Status: No, score=-25.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

The TCG Algorithm Registry assigns identifiers used by both TPM commands
and measured boot. Users of these identifiers should not have to include
the TPM command definitions.

Move the assigned values to a standalone header and use the TCG_ALG_
prefix from Table 2 of the registry. Keep the TPM-specific error value
and PCR bank limit in <linux/tpm_command.h>.

In addition, add TCG_ALG_RSASSA, TCG_ALG_RSAPSS and TCG_ALG_ECDS. They
are required for supporting TPM 2.0 authorization policies.

Link: https://www.trustedcomputinggroup.org/resources/documents/tcg-algorithm-registry
Link: https://lore.kernel.org/r/20261211203945.GL2497031@ziepe.ca
Reviewed-by: Jonathan McDowell <noodles@meta.com>
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 MAINTAINERS                               |  1 +
 drivers/char/tpm/tpm-sysfs.c              | 24 +++++++-------
 drivers/char/tpm/tpm1-cmd.c               |  2 +-
 drivers/char/tpm/tpm2-cmd.c               | 10 +++---
 drivers/char/tpm/tpm2-sessions.c          | 40 +++++++++++------------
 include/linux/tcg.h                       | 24 ++++++++++++++
 include/linux/tpm_command.h               | 22 +++----------
 security/integrity/ima/ima_crypto.c       |  4 +--
 security/keys/trusted-keys/trusted_tpm2.c |  4 +--
 9 files changed, 70 insertions(+), 61 deletions(-)
 create mode 100644 include/linux/tcg.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 8eaabe2747c5..acd228dcfb60 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28941,6 +28941,7 @@ Q:	https://patchwork.kernel.org/project/linux-integrity/list/
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git
 F:	Documentation/devicetree/bindings/tpm/
 F:	drivers/char/tpm/
+F:	include/linux/tcg.h
 F:	include/linux/tpm*.h
 F:	include/uapi/linux/vtpm_proxy.h
 F:	tools/testing/selftests/tpm2/
diff --git a/drivers/char/tpm/tpm-sysfs.c b/drivers/char/tpm/tpm-sysfs.c
index 1606f6d85ea3..873569379b00 100644
--- a/drivers/char/tpm/tpm-sysfs.c
+++ b/drivers/char/tpm/tpm-sysfs.c
@@ -475,11 +475,11 @@ static ssize_t pcr_value_show(struct device *dev,
  * pcr-<hash>, so it must not clash with any other names already
  * in the sysfs directory.
  */
-PCR_ATTR_BUILD(TPM_ALG_SHA1, sha1);
-PCR_ATTR_BUILD(TPM_ALG_SHA256, sha256);
-PCR_ATTR_BUILD(TPM_ALG_SHA384, sha384);
-PCR_ATTR_BUILD(TPM_ALG_SHA512, sha512);
-PCR_ATTR_BUILD(TPM_ALG_SM3_256, sm3);
+PCR_ATTR_BUILD(TCG_ALG_SHA1, sha1);
+PCR_ATTR_BUILD(TCG_ALG_SHA256, sha256);
+PCR_ATTR_BUILD(TCG_ALG_SHA384, sha384);
+PCR_ATTR_BUILD(TCG_ALG_SHA512, sha512);
+PCR_ATTR_BUILD(TCG_ALG_SM3_256, sm3);
 
 
 void tpm_sysfs_add_device(struct tpm_chip *chip)
@@ -499,19 +499,19 @@ void tpm_sysfs_add_device(struct tpm_chip *chip)
 	/* add one group for each bank hash */
 	for (i = 0; i < chip->nr_allocated_banks; i++) {
 		switch (chip->allocated_banks[i].alg_id) {
-		case TPM_ALG_SHA1:
+		case TCG_ALG_SHA1:
 			chip->groups[chip->groups_cnt++] = &pcr_group_sha1;
 			break;
-		case TPM_ALG_SHA256:
+		case TCG_ALG_SHA256:
 			chip->groups[chip->groups_cnt++] = &pcr_group_sha256;
 			break;
-		case TPM_ALG_SHA384:
+		case TCG_ALG_SHA384:
 			chip->groups[chip->groups_cnt++] = &pcr_group_sha384;
 			break;
-		case TPM_ALG_SHA512:
+		case TCG_ALG_SHA512:
 			chip->groups[chip->groups_cnt++] = &pcr_group_sha512;
 			break;
-		case TPM_ALG_SM3_256:
+		case TCG_ALG_SM3_256:
 			chip->groups[chip->groups_cnt++] = &pcr_group_sm3;
 			break;
 		default:
@@ -529,9 +529,7 @@ void tpm_sysfs_add_device(struct tpm_chip *chip)
 	}
 
 	/*
-	 * This will only trigger if someone has added an additional
-	 * hash to the tpm_algorithms enum without incrementing
-	 * TPM_MAX_HASHES.
+	 * Adding a new PCR hash algorithm here requires updating TPM_MAX_HASHES.
 	 */
 	WARN_ON(chip->groups_cnt > TPM_MAX_HASHES + 1);
 }
diff --git a/drivers/char/tpm/tpm1-cmd.c b/drivers/char/tpm/tpm1-cmd.c
index 3cd4f586d0bd..b74d9eb323a6 100644
--- a/drivers/char/tpm/tpm1-cmd.c
+++ b/drivers/char/tpm/tpm1-cmd.c
@@ -740,7 +740,7 @@ int tpm1_pm_suspend(struct tpm_chip *chip, u32 tpm_suspend_pcr)
  */
 int tpm1_get_pcr_allocation(struct tpm_chip *chip)
 {
-	chip->allocated_banks[0].alg_id = TPM_ALG_SHA1;
+	chip->allocated_banks[0].alg_id = TCG_ALG_SHA1;
 	chip->allocated_banks[0].digest_size = hash_digest_size[HASH_ALGO_SHA1];
 	chip->allocated_banks[0].crypto_id = HASH_ALGO_SHA1;
 	chip->nr_allocated_banks = 1;
diff --git a/drivers/char/tpm/tpm2-cmd.c b/drivers/char/tpm/tpm2-cmd.c
index aec34741ff50..d6019a69b0f2 100644
--- a/drivers/char/tpm/tpm2-cmd.c
+++ b/drivers/char/tpm/tpm2-cmd.c
@@ -22,11 +22,11 @@ module_param(disable_pcr_integrity, bool, 0444);
 MODULE_PARM_DESC(disable_pcr_integrity, "Disable integrity protection of TPM2_PCR_Extend");
 
 static const struct tpm2_hash tpm2_hash_map[] = {
-	{HASH_ALGO_SHA1, TPM_ALG_SHA1},
-	{HASH_ALGO_SHA256, TPM_ALG_SHA256},
-	{HASH_ALGO_SHA384, TPM_ALG_SHA384},
-	{HASH_ALGO_SHA512, TPM_ALG_SHA512},
-	{HASH_ALGO_SM3_256, TPM_ALG_SM3_256},
+	{HASH_ALGO_SHA1, TCG_ALG_SHA1},
+	{HASH_ALGO_SHA256, TCG_ALG_SHA256},
+	{HASH_ALGO_SHA384, TCG_ALG_SHA384},
+	{HASH_ALGO_SHA512, TCG_ALG_SHA512},
+	{HASH_ALGO_SM3_256, TCG_ALG_SM3_256},
 };
 
 int tpm2_find_hash_alg(unsigned int crypto_id)
diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index e4a7d0da2995..30264f57f8e9 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -91,13 +91,13 @@ static int name_size(const u8 *name)
 	u16 hash_alg = get_unaligned_be16(name);
 
 	switch (hash_alg) {
-	case TPM_ALG_SHA1:
+	case TCG_ALG_SHA1:
 		return SHA1_DIGEST_SIZE + 2;
-	case TPM_ALG_SHA256:
+	case TCG_ALG_SHA256:
 		return SHA256_DIGEST_SIZE + 2;
-	case TPM_ALG_SHA384:
+	case TCG_ALG_SHA384:
 		return SHA384_DIGEST_SIZE + 2;
-	case TPM_ALG_SHA512:
+	case TCG_ALG_SHA512:
 		return SHA512_DIGEST_SIZE + 2;
 	default:
 		pr_warn("tpm: unsupported name algorithm: 0x%04x\n", hash_alg);
@@ -913,13 +913,13 @@ int tpm2_start_auth_session(struct tpm_chip *chip)
 
 	/* symmetric encryption parameters */
 	/* symmetric algorithm */
-	tpm_buf_append_u16(buf, TPM_ALG_AES);
+	tpm_buf_append_u16(buf, TCG_ALG_AES);
 	/* bits for symmetric algorithm */
 	tpm_buf_append_u16(buf, AES_KEY_BITS);
 	/* symmetric algorithm mode (must be CFB) */
-	tpm_buf_append_u16(buf, TPM_ALG_CFB);
+	tpm_buf_append_u16(buf, TCG_ALG_CFB);
 	/* hash algorithm for session */
-	tpm_buf_append_u16(buf, TPM_ALG_SHA256);
+	tpm_buf_append_u16(buf, TCG_ALG_SHA256);
 
 	rc = tpm_ret_to_err(tpm_transmit_cmd(chip, 0, "TPM2_StartAuthSession"));
 	if (!rc)
@@ -1000,7 +1000,7 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip,
 	if (offset_r > param_len || offset_r > tpm_buf_length(buf))
 		goto err_inval;
 
-	put_unaligned_be16(TPM_ALG_SHA256, resp_name);
+	put_unaligned_be16(TCG_ALG_SHA256, resp_name);
 	sha256(&buf->data[offset_t], len, resp_name + 2);
 
 	/* validate the public key */
@@ -1008,14 +1008,14 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip,
 		goto err;
 
 	/* key type (must be what we asked for) */
-	if (val != TPM_ALG_ECC)
+	if (val != TCG_ALG_ECC)
 		goto err_inval;
 
 	if (!tpm_buf_read_u16(buf, &offset_t, &val))
 		goto err;
 
 	/* name algorithm */
-	if (val != TPM_ALG_SHA256)
+	if (val != TCG_ALG_SHA256)
 		goto err_inval;
 
 	if (!tpm_buf_read_u32(buf, &offset_t, &val32))
@@ -1034,7 +1034,7 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip,
 	/* symmetric key parameters */
 	if (!tpm_buf_read_u16(buf, &offset_t, &val))
 		goto err;
-	if (val != TPM_ALG_AES)
+	if (val != TCG_ALG_AES)
 		goto err_inval;
 
 	/* symmetric key length */
@@ -1046,13 +1046,13 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip,
 	/* symmetric encryption scheme */
 	if (!tpm_buf_read_u16(buf, &offset_t, &val))
 		goto err;
-	if (val != TPM_ALG_CFB)
+	if (val != TCG_ALG_CFB)
 		goto err_inval;
 
 	/* signing scheme */
 	if (!tpm_buf_read_u16(buf, &offset_t, &val))
 		goto err;
-	if (val != TPM_ALG_NULL)
+	if (val != TCG_ALG_NULL)
 		goto err_inval;
 
 	/* ECC Curve */
@@ -1064,7 +1064,7 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip,
 	/* KDF Scheme */
 	if (!tpm_buf_read_u16(buf, &offset_t, &val))
 		goto err;
-	if (val != TPM_ALG_NULL)
+	if (val != TCG_ALG_NULL)
 		goto err_inval;
 
 	/* extract public key (x and y points) */
@@ -1226,18 +1226,18 @@ static int tpm2_create_primary(struct tpm_chip *chip, u32 hierarchy,
 		.in_sensitive.size = cpu_to_be16(sizeof(body.in_sensitive.sensitive)),
 		.in_public.size = cpu_to_be16(sizeof(body.in_public.public_area)),
 		.in_public.public_area = {
-			.object_type = cpu_to_be16(TPM_ALG_ECC),
-			.name_alg = cpu_to_be16(TPM_ALG_SHA256),
+			.object_type = cpu_to_be16(TCG_ALG_ECC),
+			.name_alg = cpu_to_be16(TCG_ALG_SHA256),
 			.object_attributes = cpu_to_be32(TPM2_OA_NULL_KEY),
 			.parameters = {
 				.symmetric = {
-					.algorithm = cpu_to_be16(TPM_ALG_AES),
+					.algorithm = cpu_to_be16(TCG_ALG_AES),
 					.key_bits = cpu_to_be16(AES_KEY_BITS),
-					.mode = cpu_to_be16(TPM_ALG_CFB),
+					.mode = cpu_to_be16(TCG_ALG_CFB),
 				},
-				.scheme = cpu_to_be16(TPM_ALG_NULL),
+				.scheme = cpu_to_be16(TCG_ALG_NULL),
 				.curve_id = cpu_to_be16(TPM2_ECC_NIST_P256),
-				.kdf = cpu_to_be16(TPM_ALG_NULL),
+				.kdf = cpu_to_be16(TCG_ALG_NULL),
 			},
 		},
 	};
diff --git a/include/linux/tcg.h b/include/linux/tcg.h
new file mode 100644
index 000000000000..21d237f0c255
--- /dev/null
+++ b/include/linux/tcg.h
@@ -0,0 +1,24 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/* Copyright (C) 2026 Opinsys Oy */
+
+#ifndef _LINUX_TCG_H
+#define _LINUX_TCG_H
+
+/* Trusted Computing Group (TCG) Algorithm Registry, v2.0, Table 2: TCG_ALG_ID */
+enum tcg_algorithm {
+	TCG_ALG_SHA1		= 0x0004,
+	TCG_ALG_AES		= 0x0006,
+	TCG_ALG_KEYEDHASH	= 0x0008,
+	TCG_ALG_SHA256		= 0x000B,
+	TCG_ALG_SHA384		= 0x000C,
+	TCG_ALG_SHA512		= 0x000D,
+	TCG_ALG_NULL		= 0x0010,
+	TCG_ALG_SM3_256		= 0x0012,
+	TCG_ALG_RSASSA		= 0x0014,
+	TCG_ALG_RSAPSS		= 0x0016,
+	TCG_ALG_ECDSA		= 0x0018,
+	TCG_ALG_ECC		= 0x0023,
+	TCG_ALG_CFB		= 0x0043,
+};
+
+#endif /* _LINUX_TCG_H */
diff --git a/include/linux/tpm_command.h b/include/linux/tpm_command.h
index 19a589b02da5..a6949f88a652 100644
--- a/include/linux/tpm_command.h
+++ b/include/linux/tpm_command.h
@@ -1,8 +1,10 @@
 /* SPDX-License-Identifier: GPL-2.0 */
+
 #ifndef __LINUX_TPM_COMMAND_H__
 #define __LINUX_TPM_COMMAND_H__
 
 #include <crypto/sha2.h>
+#include <linux/tcg.h>
 
 /*
  * == TPM 1 Family Chips ==
@@ -443,20 +445,7 @@ struct tpm2_context {
  */
 #define TPM2_MAX_PCR_BANKS	8
 
-/* If you add a new hash to this, increment TPM_MAX_HASHES below */
-enum tpm_algorithms {
-	TPM_ALG_ERROR		= 0x0000,
-	TPM_ALG_SHA1		= 0x0004,
-	TPM_ALG_AES		= 0x0006,
-	TPM_ALG_KEYEDHASH	= 0x0008,
-	TPM_ALG_SHA256		= 0x000B,
-	TPM_ALG_SHA384		= 0x000C,
-	TPM_ALG_SHA512		= 0x000D,
-	TPM_ALG_NULL		= 0x0010,
-	TPM_ALG_SM3_256		= 0x0012,
-	TPM_ALG_ECC		= 0x0023,
-	TPM_ALG_CFB		= 0x0043,
-};
+#define TPM_ALG_ERROR		0x0000
 
 /*
  * The locality (0 - 4) for a TPM, as defined in section 3.2 of the
@@ -481,10 +470,7 @@ struct tpm_bank_info {
 	u16 crypto_id;
 };
 
-/*
- * Maximum number of hashing algorithms a TPM can have.  This is
- * basically a count of every hash in tpm_algorithms above
- */
+/* Number of hash algorithms supported by the TPM PCR bank code. */
 #define TPM_MAX_HASHES		5
 
 struct tpm_digest {
diff --git a/security/integrity/ima/ima_crypto.c b/security/integrity/ima/ima_crypto.c
index 0d72b48249ee..bd8d40a9d711 100644
--- a/security/integrity/ima/ima_crypto.c
+++ b/security/integrity/ima/ima_crypto.c
@@ -342,7 +342,7 @@ int ima_calc_field_array_hash(struct ima_field_data *field_data,
 	if (rc)
 		return rc;
 
-	entry->digests[ima_sha1_idx].alg_id = TPM_ALG_SHA1;
+	entry->digests[ima_sha1_idx].alg_id = TCG_ALG_SHA1;
 
 	for (i = 0; i < NR_BANKS(ima_tpm_chip) + ima_extra_slots; i++) {
 		if (i == ima_sha1_idx)
@@ -466,7 +466,7 @@ static int ima_calc_boot_aggregate_tfm(char *digest, u16 alg_id,
 	 * in a typical PCR allocation. Registers 8-9 are only included in
 	 * non-SHA1 boot_aggregate digests to avoid ambiguity.
 	 */
-	if (alg_id != TPM_ALG_SHA1) {
+	if (alg_id != TCG_ALG_SHA1) {
 		for (i = TPM_PCR8; i < TPM_PCR10; i++) {
 			ima_pcrread(i, &d);
 			rc = crypto_shash_update(shash, d.digest,
diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index 5dcb6d13b718..5a9a4e1c9179 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -292,7 +292,7 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
 
 	/* public */
 	tpm_buf_append_u16(buf, 5 * sizeof(u16) + sizeof(u32) + private->policydigest_len);
-	tpm_buf_append_u16(buf, TPM_ALG_KEYEDHASH);
+	tpm_buf_append_u16(buf, TCG_ALG_KEYEDHASH);
 	tpm_buf_append_u16(buf, hash);
 
 	/* key properties */
@@ -306,7 +306,7 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
 	tpm_buf_append(buf, private->policydigest, private->policydigest_len);
 
 	/* public parameters */
-	tpm_buf_append_u16(buf, TPM_ALG_NULL);
+	tpm_buf_append_u16(buf, TCG_ALG_NULL);
 	tpm_buf_append_u16(buf, 0);
 
 	/* outside info */
-- 
2.47.3


