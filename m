Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E80606A339
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 07:39:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b77I75V9
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jt9BJ2tX0z2yb9;
	Mon, 21 Dec 2026 18:39:20 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797838760;
	cv=none; b=i/LY+3cmPtc8v4T5562LSf34Dy8DQB1CV4Q6vol6sAl3ImLprsp8Wllob52RcLDyL/w8+NJmPoHZb6Iz6rHddBERW/n/+DdQL7xBvNei8Xhtjb+T0JaoDvaCtfWDX1GQVnlsUvM4jO+dPpGEMpaKohWeH8UkvV/aZ7tqchXwT6+5NDWGMbK22ulXMsui8yy5F3/agYHwXaeKlgU+5bsGFc6KyqIqOKd5FcsoKLE4nLL8Gg2ma1sOzJoJiZ9/Cls2WXwTvmfCUfxWpA3cGP2TUvSuxs2K+Qpkvj8TZnl89ePiGwf3cT87t+zH24gvDyLYTsjtNv+d+H9KK/aS6GL2BA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797838760; c=relaxed/relaxed;
	bh=TrC8+ZQUbaaHReKPz3bgRC4XapnDRNg0Z7AR6Ya40Xw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=bR9uztkUMve7ZrVwT8wp1cBxZXsHbj04mAlXqQAZinPL11XVB0TBl5NdJirqoi7k6iO6qLzafvjD3Pr24sGfLECmOL1XSwK0esaaLxi1fuLFgMKcA1ZX1lFIRnLqw5EsMcqIE2OFfM41ndbWZX39IBFdMRlDXpUUh9Zo0lFX4tqSB+fwiNhZvawhRSGiZK6NxqWlhT5Q224lFy+gAcX+bPHAQfGxygvQ1j++WCoxDWgNCB0XSvO3eF2p5fUgt5zlvekvdo97dIGl988aOMG42sXclUbM9Je5B+1oSvbqKAj798kYint6qpx9ZXZS6yc9Rai7rf5rFA8I6c2M9k+5Mg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b77I75V9; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b77I75V9;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jt9BH2pfVz3cBZ
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 18:39:19 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id E963643F2C;
	Mon, 21 Dec 2026 07:39:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 45AFA1F000DB;
	Mon, 21 Dec 2026 07:39:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838756;
	bh=TrC8+ZQUbaaHReKPz3bgRC4XapnDRNg0Z7AR6Ya40Xw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b77I75V9F/2zpxwLMIzpw5uyzBAMw/X65xQfdASAitG+G0wCQpIQsnBr3njc373nH
	 7HGkYw79ouEP72NY/bVilU5zrh3Bw7bgcYUq57Tq0dSoK7mWqJW1jF718leIvApgYI
	 jkRZXjr0Kus9PP6ikZvzSvjeudJd2VwKf6Iyypn5Ow8iDXDMF2EU7dms9SUZvcoOQx
	 M8tG+SQ3AYABEndZPbtTI+BJckkwdIdCKS6d64ODqe6SV3iP+4RAepgtNUKTG/myNH
	 BbDzi4uegBqEXgGTQ9m9KXii9HheNnWmE40zm5BM8ueAinjDvqLcviC7bRWLleSQgj
	 yASJmfFWNfN3A==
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
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: [PATCH v4 08/17] tpm2-sessions: Resolve handle names before building commands
Date: Mon, 21 Dec 2026 09:38:31 +0200
Message-ID: <20261221073841.3407880-9-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221073841.3407880-1-jarkko@kernel.org>
References: <20261221073841.3407880-1-jarkko@kernel.org>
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

Looking up a Name while building a command requires another TPM command.
Resolve Names first and pass them to tpm_buf_append_name(). For example:

	TPM2_Load:        read the storage parent's Name with TPM2_ReadPublic
	TPM2_PCR_Extend:  use the four-byte big-endian PCR index

Export tpm2_read_public() for trusted keys and provide an -EOPNOTSUPP
stub when CONFIG_TCG_TPM2_HMAC is disabled. Skip Name lookups in that
configuration because no command HMAC needs them. Check the handle
count before indexing the Name arrays.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm2-cmd.c               |   8 +-
 drivers/char/tpm/tpm2-sessions.c          | 148 ++++++++--------------
 include/linux/tpm.h                       |   8 +-
 security/keys/trusted-keys/trusted_tpm2.c |  46 +++++--
 4 files changed, 98 insertions(+), 112 deletions(-)

diff --git a/drivers/char/tpm/tpm2-cmd.c b/drivers/char/tpm/tpm2-cmd.c
index 431f4fa6111b..dcf2321dace8 100644
--- a/drivers/char/tpm/tpm2-cmd.c
+++ b/drivers/char/tpm/tpm2-cmd.c
@@ -194,11 +194,11 @@ int tpm2_pcr_extend(struct tpm_chip *chip, u32 pcr_idx,
 	tpm_buf_reset(buf, TPM2_ST_SESSIONS, TPM2_CC_PCR_EXTEND);
 
 	if (!disable_pcr_integrity) {
-		rc = tpm_buf_append_name(chip, buf, pcr_idx, NULL);
-		if (rc) {
-			tpm2_end_auth_session(chip);
+		__be32 pcr_idx_be = cpu_to_be32(pcr_idx);
+
+		rc = tpm_buf_append_name(chip, buf, pcr_idx, (u8 *)&pcr_idx_be, sizeof(pcr_idx_be));
+		if (rc)
 			return rc;
-		}
 		tpm_buf_append_hmac_session(chip, buf, 0, NULL, 0);
 	} else {
 		tpm_buf_append_handle(buf, pcr_idx);
diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index 9608e545602c..b963d9a7d361 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -1,7 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
-
 /*
  * Copyright (C) 2018 James.Bottomley@HansenPartnership.com
+ * Copyright (C) 2026 Opinsys Oy
  *
  * Cryptographic helper routines for handling TPM2 sessions for
  * authorization HMAC and request response encryption.
@@ -131,13 +131,11 @@ struct tpm2_auth {
 	u8 attrs;
 	__be32 ordinal;
 
-	/*
-	 * memory for three authorization handles.  We know them by
-	 * handle, but they are part of the session by name, which
-	 * we must compute and remember
-	 */
-	u32 name_h[AUTH_MAX_NAMES];
-	u8 name[AUTH_MAX_NAMES][2 + SHA512_DIGEST_SIZE];
+	/* Command handle Names in the order used to compute cpHash. */
+	struct {
+		u16 size;
+		u8 data[TPM2_MAX_NAME_SIZE];
+	} names[AUTH_MAX_NAMES];
 };
 
 #ifdef CONFIG_TCG_TPM2_HMAC
@@ -163,16 +161,26 @@ static int name_size(const u8 *name)
 	}
 }
 
-static int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name)
+/**
+ * tpm2_read_public() - Resolve TPM name for a handle
+ * @chip:	TPM chip to use.
+ * @handle:	TPM handle.
+ * @name:	Buffer for returning the name blob. Must have a capacity of at
+ *		least %TPM2_MAX_NAME_SIZE bytes.
+ *
+ * Context: Sleepable context with chip operations held via tpm_try_get_ops().
+ * Return: Size of the TPM name on success or a negative error code.
+ */
+int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name)
 {
-	u32 mso = tpm2_handle_mso(handle);
+	enum tpm2_mso_type mso = tpm2_handle_mso(handle);
 	off_t offset = TPM_HEADER_SIZE;
 	struct tpm_buf *buf __free(kfree) = NULL;
 	int rc, name_size_alg;
 
 	if (mso != TPM2_MSO_PERSISTENT && mso != TPM2_MSO_VOLATILE &&
 	    mso != TPM2_MSO_NVRAM) {
-		memcpy(name, &handle, sizeof(u32));
+		put_unaligned_be32(handle, name);
 		return sizeof(u32);
 	}
 
@@ -212,41 +220,32 @@ static int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name)
 	memcpy(name, &buf->data[offset], rc);
 	return name_size_alg;
 }
+EXPORT_SYMBOL_GPL(tpm2_read_public);
 #endif /* CONFIG_TCG_TPM2_HMAC */
 
 /**
- * tpm_buf_append_name() - add a handle area to the buffer
- * @chip: the TPM chip structure
- * @buf: The buffer to be appended
- * @handle: The handle to be appended
- * @name: The name of the handle (may be NULL)
+ * tpm_buf_append_name() - Append a handle and store TPM name
+ * @chip:	TPM chip to use.
+ * @buf:	TPM buffer containing the TPM command in-transit.
+ * @handle:	TPM handle to be appended.
+ * @name:	TPM name of the handle.
+ * @name_size:	Size of the TPM name.
  *
  * In order to compute session HMACs, we need to know the names of the
- * objects pointed to by the handles.  For most objects, this is simply
- * the actual 4 byte handle or an empty buf (in these cases @name
- * should be NULL) but for volatile objects, permanent objects and NV
- * areas, the name is defined as the hash (according to the name
- * algorithm which should be set to sha256) of the public area to
- * which the two byte algorithm id has been appended.  For these
- * objects, the @name pointer should point to this.  If a name is
- * required but @name is NULL, then TPM2_ReadPublic() will be called
- * on the handle to obtain the name.
+ * objects pointed to by the handles. For permanent and PCR handles this is
+ * the 4-byte big-endian handle; for volatile objects, persistent objects
+ * and NV areas this is the name resolved with tpm2_read_public().
  *
- * As with most tpm_buf operations, success is assumed because failure
- * will be caused by an incorrect programming model and indicated by a
- * kernel message.
+ * An invalid name or authorization area ends the session.
  *
- * Ends the authorization session on failure.
+ * Return: 0 on success or ``-EIO`` on failure.
  */
 int tpm_buf_append_name(struct tpm_chip *chip, struct tpm_buf *buf,
-			u32 handle, u8 *name)
+			u32 handle, u8 *name, u16 name_size)
 {
 #ifdef CONFIG_TCG_TPM2_HMAC
-	enum tpm2_mso_type mso = tpm2_handle_mso(handle);
 	struct tpm2_auth *auth;
-	u16 name_size_alg;
-	int slot;
-	int ret;
+	unsigned int slot;
 #endif
 
 	if (!tpm2_chip_auth(chip)) {
@@ -255,53 +254,31 @@ int tpm_buf_append_name(struct tpm_chip *chip, struct tpm_buf *buf,
 	}
 
 #ifdef CONFIG_TCG_TPM2_HMAC
-	slot = (tpm_buf_length(buf) - TPM_HEADER_SIZE) / 4;
+	slot = (tpm_buf_length(buf) - TPM_HEADER_SIZE) / sizeof(handle);
 	if (slot >= AUTH_MAX_NAMES) {
 		dev_err(&chip->dev, "too many handles\n");
-		ret = -EIO;
 		goto err;
 	}
 	auth = chip->auth;
 	if (auth->session != tpm_buf_length(buf)) {
-		dev_err(&chip->dev, "session state malformed");
-		ret = -EIO;
+		dev_err(&chip->dev, "session state malformed\n");
 		goto err;
 	}
-	tpm_buf_append_u32(buf, handle);
-	auth->session += 4;
-
-	if (mso == TPM2_MSO_PERSISTENT ||
-	    mso == TPM2_MSO_VOLATILE ||
-	    mso == TPM2_MSO_NVRAM) {
-		if (!name) {
-			ret = tpm2_read_public(chip, handle, auth->name[slot]);
-		} else {
-			ret = name_size(name);
-		}
-
-		if (ret < 0)
-			goto err;
-
-		name_size_alg = ret;
-	} else {
-		if (name) {
-			dev_err(&chip->dev, "handle 0x%08x does not use a name\n",
-				handle);
-			ret = -EIO;
-			goto err;
-		}
+	if (name_size > sizeof(auth->names[slot].data)) {
+		dev_err(&chip->dev, "name too long: %u\n", name_size);
+		goto err;
 	}
-
-	auth->name_h[slot] = handle;
-	if (name)
-		memcpy(auth->name[slot], name, name_size_alg);
+	tpm_buf_append_u32(buf, handle);
+	auth->session += sizeof(handle);
+	memcpy(auth->names[slot].data, name, name_size);
+	auth->names[slot].size = name_size;
 #endif
 	return 0;
 
 #ifdef CONFIG_TCG_TPM2_HMAC
 err:
 	tpm2_end_auth_session(chip);
-	return tpm_ret_to_err(ret);
+	return -EIO;
 #endif
 }
 EXPORT_SYMBOL_GPL(tpm_buf_append_name);
@@ -629,22 +606,12 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 	attrs = chip->cc_attrs_tbl[i];
 
 	handles = (attrs >> TPM2_CC_ATTR_CHANDLES) & GENMASK(2, 0);
-
-	/*
-	 * just check the names, it's easy to make mistakes.  This
-	 * would happen if someone added a handle via
-	 * tpm_buf_append_u32() instead of tpm_buf_append_name()
-	 */
-	for (i = 0; i < handles; i++) {
-		u32 handle = tpm_buf_read_u32(buf, &offset_s);
-
-		if (auth->name_h[i] != handle) {
-			dev_err(&chip->dev, "invalid handle 0x%08x\n", handle);
-			ret = -EIO;
-			goto err;
-		}
+	if (handles > AUTH_MAX_NAMES) {
+		ret = -EIO;
+		goto err;
 	}
-	/* point offset_s to the start of the sessions */
+	offset_s += handles * sizeof(u32);
+
 	val = tpm_buf_read_u32(buf, &offset_s);
 	/* point offset_p to the start of the parameters */
 	offset_p = offset_s + val;
@@ -705,23 +672,8 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 	/* ordinal is already BE */
 	sha256_update(&sctx, (u8 *)&head->ordinal, sizeof(head->ordinal));
 	/* add the handle names */
-	for (i = 0; i < handles; i++) {
-		enum tpm2_mso_type mso = tpm2_handle_mso(auth->name_h[i]);
-
-		if (mso == TPM2_MSO_PERSISTENT ||
-		    mso == TPM2_MSO_VOLATILE ||
-		    mso == TPM2_MSO_NVRAM) {
-			ret = name_size(auth->name[i]);
-			if (ret < 0)
-				goto err;
-
-			sha256_update(&sctx, auth->name[i], ret);
-		} else {
-			__be32 h = cpu_to_be32(auth->name_h[i]);
-
-			sha256_update(&sctx, (u8 *)&h, 4);
-		}
-	}
+	for (i = 0; i < handles; i++)
+		sha256_update(&sctx, auth->names[i].data, auth->names[i].size);
 	if (offset_s != tpm_buf_length(buf))
 		sha256_update(&sctx, &buf->data[offset_s],
 			      tpm_buf_length(buf) - offset_s);
diff --git a/include/linux/tpm.h b/include/linux/tpm.h
index dae6d369e28c..9c1702015359 100644
--- a/include/linux/tpm.h
+++ b/include/linux/tpm.h
@@ -14,6 +14,7 @@
  * Device driver for TCG/TCPA TPM (trusted platform module).
  * Specifications at www.trustedcomputinggroup.org
  */
+
 #ifndef __LINUX_TPM_H__
 #define __LINUX_TPM_H__
 
@@ -307,7 +308,7 @@ static inline struct tpm2_auth *tpm2_chip_auth(struct tpm_chip *chip)
 }
 
 int tpm_buf_append_name(struct tpm_chip *chip, struct tpm_buf *buf,
-			u32 handle, u8 *name);
+			u32 handle, u8 *name, u16 name_size);
 void tpm_buf_append_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf,
 				 u8 attributes, u8 *passphrase,
 				 int passphraselen);
@@ -316,6 +317,7 @@ void tpm_buf_append_auth(struct tpm_chip *chip, struct tpm_buf *buf,
 
 #ifdef CONFIG_TCG_TPM2_HMAC
 
+int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name);
 int tpm2_start_auth_session(struct tpm_chip *chip);
 int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf);
 int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
@@ -324,6 +326,10 @@ void tpm2_end_auth_session(struct tpm_chip *chip);
 #else
 #include <linux/unaligned.h>
 
+static inline int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name)
+{
+	return -EOPNOTSUPP;
+}
 static inline int tpm2_start_auth_session(struct tpm_chip *chip)
 {
 	return 0;
diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index 30188a0ec676..6532c5a69e9a 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -2,6 +2,7 @@
 /*
  * Copyright (C) 2004 IBM Corporation
  * Copyright (C) 2014 Intel Corporation
+ * Copyright (C) 2026 Opinsys Oy
  */
 
 #include <linux/asn1_encoder.h>
@@ -241,12 +242,14 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
 		      struct trusted_key_options *options)
 {
 	struct trusted_key_tpm *private = options->private;
-	off_t offset = TPM_HEADER_SIZE;
-	struct tpm_buf *buf __free(kfree) = NULL;
 	struct tpm_buf *sized __free(kfree) = NULL;
+	struct tpm_buf *buf __free(kfree) = NULL;
+	u8 parent_name[TPM2_MAX_NAME_SIZE];
+	off_t offset = TPM_HEADER_SIZE;
+	u16 parent_name_size = 0;
 	int blob_len = 0;
-	int hash;
 	u32 flags;
+	int hash;
 	int rc;
 
 	hash = tpm2_find_hash_alg(private->hash);
@@ -260,6 +263,13 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
 	if (rc)
 		return rc;
 
+	if (IS_ENABLED(CONFIG_TCG_TPM2_HMAC)) {
+		rc = tpm2_read_public(chip, private->keyhandle, parent_name);
+		if (rc < 0)
+			goto out_put;
+		parent_name_size = rc;
+	}
+
 	rc = tpm2_start_auth_session(chip);
 	if (rc)
 		goto out_put;
@@ -283,7 +293,7 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
 
 	tpm_buf_init_sized(sized, TPM_BUFSIZE);
 
-	rc = tpm_buf_append_name(chip, buf, private->keyhandle, NULL);
+	rc = tpm_buf_append_name(chip, buf, private->keyhandle, parent_name, parent_name_size);
 	if (rc)
 		goto out;
 
@@ -386,15 +396,17 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
 			 struct trusted_key_options *options,
 			 u32 *blob_handle)
 {
-	u8 *blob_ref __free(kfree) = NULL;
 	struct trusted_key_tpm *private = options->private;
 	struct tpm_buf *buf __free(kfree) = NULL;
+	u8 *decoded_blob __free(kfree) = NULL;
+	u8 parent_name[TPM2_MAX_NAME_SIZE];
+	u16 parent_name_size = 0;
 	unsigned int private_len;
 	unsigned int public_len;
 	unsigned int blob_len;
 	u8 *blob, *pub;
-	int rc;
 	u32 attrs;
+	int rc;
 
 	rc = tpm2_key_decode(payload, options, &blob, &blob_len);
 	if (rc) {
@@ -404,7 +416,7 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
 		payload->old_format = 1;
 	} else {
 		/* Bind for cleanup: */
-		blob_ref = blob;
+		decoded_blob = blob;
 	}
 
 	/* new format carries keyhandle but old format doesn't */
@@ -439,6 +451,13 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
 	if (blob_len > payload->blob_len)
 		return -E2BIG;
 
+	if (IS_ENABLED(CONFIG_TCG_TPM2_HMAC)) {
+		rc = tpm2_read_public(chip, private->keyhandle, parent_name);
+		if (rc < 0)
+			return rc;
+		parent_name_size = rc;
+	}
+
 	rc = tpm2_start_auth_session(chip);
 	if (rc)
 		return rc;
@@ -452,7 +471,7 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
 	tpm_buf_init(buf, TPM_BUFSIZE);
 	tpm_buf_reset(buf, TPM2_ST_SESSIONS, TPM2_CC_LOAD);
 
-	rc = tpm_buf_append_name(chip, buf, private->keyhandle, NULL);
+	rc = tpm_buf_append_name(chip, buf, private->keyhandle, parent_name, parent_name_size);
 	if (rc)
 		return rc;
 
@@ -499,11 +518,20 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 	struct trusted_key_tpm *private = options->private;
 	struct tpm_header *head;
 	struct tpm_buf *buf __free(kfree) = NULL;
+	u8 blob_name[TPM2_MAX_NAME_SIZE];
+	u16 blob_name_size = 0;
 	u16 data_len;
 	int offset;
 	u8 *data;
 	int rc;
 
+	if (IS_ENABLED(CONFIG_TCG_TPM2_HMAC)) {
+		rc = tpm2_read_public(chip, blob_handle, blob_name);
+		if (rc < 0)
+			return rc;
+		blob_name_size = rc;
+	}
+
 	rc = tpm2_start_auth_session(chip);
 	if (rc)
 		return rc;
@@ -517,7 +545,7 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 	tpm_buf_init(buf, TPM_BUFSIZE);
 	tpm_buf_reset(buf, TPM2_ST_SESSIONS, TPM2_CC_UNSEAL);
 
-	rc = tpm_buf_append_name(chip, buf, blob_handle, NULL);
+	rc = tpm_buf_append_name(chip, buf, blob_handle, blob_name, blob_name_size);
 	if (rc)
 		return rc;
 
-- 
2.47.3


