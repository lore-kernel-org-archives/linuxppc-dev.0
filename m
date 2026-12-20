Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 829A9606A32F
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 01:13:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aWAdNSi4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsNdx6VGGz3bt2;
	Sun, 20 Dec 2026 12:12:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797729125;
	cv=none; b=JeexlgiL7VhWWogVhwfDBoyxgdHApFHfosQnhs98yJgMCSk0arTuXJKdPtxZ8DECXpZzuiNUbf8d1h/nOZoUFbdWlefmVwu2UqhGJ13Xaga7UWRnkLGzHnTETQJx/LHNe1h/a40FVfAtHfE3MHW6kBqVhpoX1fUx8OX/fU9vE6MIq0LPie4axJzbAV3tvLF7D5QXTicEVOnC3H2j/Q1jNF60e0Eqrn+RM4b7S6RSYXhIXCQXmO6LW12zQ9DiM69pIFaz7lTE63mVTGTI6IEuuPsl8zveLPufmM00f3J3LKjxAm/8wTW+6NJ+3DmE2Hev54KLvnpkAekjaipmdNEeoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797729125; c=relaxed/relaxed;
	bh=6hr2ohcXBxQA6VApytx3lK/o6f287PCFLMPaqjXwRHk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=oyyzdFHWFK8BU/T71Acd7BNGYd/sqaEzuq+08nSbEnD9tAGJjrlPS/3jWX228kGZa6vRS3MVinvE4vHeTqgicjjfDo0I0Zq8fvnyWcPm1ZP6Rh8OOvjK9IHPrcIXths/c3wN92GMiGYmhpllgSftFKFOvLgTrzDaFzLmzclb4biUyjAlWqFRfFtGE2EcWCSLwSZanC3BooL/jPq01n+7tXdXPvUZabQM2Yo8lfOxALK8o46gE1omZAy/+NPdZGgkv+uSsxH8M3HhJDpTN1+yFDX7evZx5BE3vYmBcHbs7kLvES6CHv4D960JAcKXVp0n9vsNR+WEXpUqSOo2R9VMGA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aWAdNSi4; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aWAdNSi4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jsNdw5lVMz3bsT
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 12:12:04 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 4A143447A4;
	Sun, 20 Dec 2026 01:12:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 905DC1F000DA;
	Sun, 20 Dec 2026 01:12:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729123;
	bh=6hr2ohcXBxQA6VApytx3lK/o6f287PCFLMPaqjXwRHk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aWAdNSi4yvwBTzf7yGDdDSt9ODntuaBKV5x1iL0ZUZdEaPlYcmYGH7BQ69dwh2U+G
	 3dVHGz0wocrJSsMnN9urhiYMX8luOIT+oaS9iCr/qKB2YkGIDrybygGsSGsA4R2JbV
	 0kHJKk8wo75puGI5e+cvLtKRqZBxwat2lCLzCsJCGHmRroQygwq5PMeayQcGocQ/QF
	 dRMOAtTnFkW1IGb0hU8hp5mHOu4+Yt0r8NK3D1gF6hvL+Lcj99AtXyvK+z/oQ1imxO
	 x36HoLPGhyJaVtVC6g2URY2xBa7chxEmUEQttxus/obKuiUUiEcURlAvA4ezPul9Bw
	 /4kNjr0+5XgHg==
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
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: [PATCH 20/25] tpm-buf: Make tpm_buf_read*() fallible
Date: Sun, 20 Dec 2026 03:10:31 +0200
Message-ID: <20261220011037.1461168-21-jarkko@kernel.org>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

The fallible cases of zero-length field and a truncated length both read as
zero. Return false on truncation, and fall early so that callers can decide
the next action.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm-buf.c                |  72 +++-----
 drivers/char/tpm/tpm.h                    |  29 +++
 drivers/char/tpm/tpm2-sessions.c          | 208 +++++++++++++---------
 include/linux/tpm_buf.h                   |   7 +-
 security/keys/trusted-keys/trusted_tpm2.c |  10 +-
 5 files changed, 182 insertions(+), 144 deletions(-)

diff --git a/drivers/char/tpm/tpm-buf.c b/drivers/char/tpm/tpm-buf.c
index 926aafe4e46d..284f4d6a0292 100644
--- a/drivers/char/tpm/tpm-buf.c
+++ b/drivers/char/tpm/tpm-buf.c
@@ -107,62 +107,25 @@ void tpm_buf_append_u32(struct tpm_buf *buf, const u32 value)
 }
 EXPORT_SYMBOL_GPL(tpm_buf_append_u32);
 
-/**
- * tpm_buf_read() - Read from a TPM buffer
- * @buf:	&tpm_buf instance
- * @offset:	offset within the buffer
- * @count:	the number of bytes to read
- * @output:	the output buffer
- */
-static void tpm_buf_read(struct tpm_buf *buf, off_t *offset, size_t count, void *output)
-{
-	off_t next_offset;
-
-	if (buf->flags & TPM_BUF_INVALID)
-		return;
-
-	next_offset = *offset + count;
-	if (next_offset > buf->length) {
-		WARN(1, "tpm_buf: read out of boundary\n");
-		buf->flags |= TPM_BUF_INVALID;
-		return;
-	}
-
-	memcpy(output, &buf->data[*offset], count);
-	*offset = next_offset;
-}
-
-/**
- * tpm_buf_read_u8() - Read 8-bit word from a TPM buffer
- * @buf:	&tpm_buf instance
- * @offset:	offset within the buffer
- *
- * Return: next 8-bit word
- */
-u8 tpm_buf_read_u8(struct tpm_buf *buf, off_t *offset)
-{
-	u8 value = 0;
-
-	tpm_buf_read(buf, offset, sizeof(value), &value);
-
-	return value;
-}
-EXPORT_SYMBOL_GPL(tpm_buf_read_u8);
-
 /**
  * tpm_buf_read_u16() - Read 16-bit word from a TPM buffer
  * @buf:	&tpm_buf instance
  * @offset:	offset within the buffer
+ * @value:	returns the 16-bit word
  *
- * Return: next 16-bit word
+ * Return: true on success, and @offset is advanced, or false if the read
+ * would cross the end of the buffer.
  */
-u16 tpm_buf_read_u16(struct tpm_buf *buf, off_t *offset)
+bool __must_check tpm_buf_read_u16(const struct tpm_buf *buf, off_t *offset,
+				   u16 *value)
 {
-	u16 value = 0;
+	__be16 value_be;
 
-	tpm_buf_read(buf, offset, sizeof(value), &value);
+	if (!tpm_buf_read(buf, offset, sizeof(value_be), &value_be))
+		return false;
 
-	return be16_to_cpu(value);
+	*value = be16_to_cpu(value_be);
+	return true;
 }
 EXPORT_SYMBOL_GPL(tpm_buf_read_u16);
 
@@ -170,16 +133,21 @@ EXPORT_SYMBOL_GPL(tpm_buf_read_u16);
  * tpm_buf_read_u32() - Read 32-bit word from a TPM buffer
  * @buf:	&tpm_buf instance
  * @offset:	offset within the buffer
+ * @value:	returns the 32-bit word
  *
- * Return: next 32-bit word
+ * Return: true on success, and @offset is advanced, or false if the read
+ * would cross the end of the buffer.
  */
-u32 tpm_buf_read_u32(struct tpm_buf *buf, off_t *offset)
+bool __must_check tpm_buf_read_u32(const struct tpm_buf *buf, off_t *offset,
+				   u32 *value)
 {
-	u32 value = 0;
+	__be32 value_be;
 
-	tpm_buf_read(buf, offset, sizeof(value), &value);
+	if (!tpm_buf_read(buf, offset, sizeof(value_be), &value_be))
+		return false;
 
-	return be32_to_cpu(value);
+	*value = be32_to_cpu(value_be);
+	return true;
 }
 EXPORT_SYMBOL_GPL(tpm_buf_read_u32);
 
diff --git a/drivers/char/tpm/tpm.h b/drivers/char/tpm/tpm.h
index 80581b23c18c..1e5351735d44 100644
--- a/drivers/char/tpm/tpm.h
+++ b/drivers/char/tpm/tpm.h
@@ -22,6 +22,7 @@
 #include <linux/delay.h>
 #include <linux/hex.h>
 #include <linux/mutex.h>
+#include <linux/overflow.h>
 #include <linux/sched.h>
 #include <linux/platform_device.h>
 #include <linux/io.h>
@@ -63,6 +64,34 @@ int tpm_get_timeouts(struct tpm_chip *);
 int tpm_auto_startup(struct tpm_chip *chip);
 void tpm_dev_exit(struct tpm_chip *chip);
 
+/**
+ * tpm_buf_read() - Read from a TPM buffer
+ * @buf:	&tpm_buf instance
+ * @offset:	offset within the buffer
+ * @count:	the number of bytes to read
+ * @output:	the output buffer
+ *
+ * Return: true on success, and @offset is advanced by @count bytes, or false
+ * if the read would cross the end of the buffer.
+ */
+static inline bool __must_check tpm_buf_read(const struct tpm_buf *buf,
+					     off_t *offset, size_t count,
+					     void *output)
+{
+	if (range_end_overflows_t(size_t, *offset, count, buf->length))
+		return false;
+
+	memcpy(output, &buf->data[*offset], count);
+	*offset += count;
+	return true;
+}
+
+static inline bool __must_check tpm_buf_read_u8(const struct tpm_buf *buf,
+						off_t *offset, u8 *value)
+{
+	return tpm_buf_read(buf, offset, sizeof(*value), value);
+}
+
 int tpm1_pm_suspend(struct tpm_chip *chip, u32 tpm_suspend_pcr);
 int tpm1_auto_startup(struct tpm_chip *chip);
 int tpm1_do_selftest(struct tpm_chip *chip);
diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index 5c73ba4f0d62..aec4fe34b333 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -177,6 +177,7 @@ int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name)
 	enum tpm2_mso_type mso = tpm2_handle_mso(handle);
 	off_t offset = TPM_HEADER_SIZE;
 	int rc, name_size_alg;
+	u16 size;
 
 	if (mso != TPM2_MSO_PERSISTENT && mso != TPM2_MSO_VOLATILE &&
 	    mso != TPM2_MSO_NVRAM) {
@@ -192,27 +193,22 @@ int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name)
 		return tpm_ret_to_err(rc);
 
 	/* Skip TPMT_PUBLIC: */
-	offset += tpm_buf_read_u16(buf, &offset);
+	if (!tpm_buf_read_u16(buf, &offset, &size))
+		return -EIO;
 
-	/*
-	 * Ensure space for the length field of TPM2B_NAME and hashAlg field of
-	 * TPMT_HA (the extra four bytes).
-	 */
-	if (offset + 4 > tpm_buf_length(buf))
+	offset += size;
+
+	/* name_size() reads the algorithm ID at the start of the Name. */
+	if (!tpm_buf_read_u16(buf, &offset, &size) ||
+	    offset + sizeof(u16) > tpm_buf_length(buf))
 		return -EIO;
 
-	rc = tpm_buf_read_u16(buf, &offset);
 	name_size_alg = name_size(&buf->data[offset]);
 	if (name_size_alg < 0)
 		return name_size_alg;
 
-	if (rc != name_size_alg)
+	if (size != name_size_alg || !tpm_buf_read(buf, &offset, size, name))
 		return -EIO;
-
-	if (offset + rc > tpm_buf_length(buf))
-		return -EIO;
-
-	memcpy(name, &buf->data[offset], rc);
 	return name_size_alg;
 }
 EXPORT_SYMBOL_GPL(tpm2_read_public);
@@ -581,7 +577,7 @@ static int tpm_buf_append_salt(struct tpm_buf *buf, struct tpm_chip *chip,
 int tpm_buf_fill_hmac_session(struct tpm_chip *chip)
 {
 	struct tpm_buf *buf = tpm_chip_buf(chip);
-	u32 cc, handles, val;
+	u32 cc, handles, auth_size;
 	struct tpm2_auth *auth = chip->auth;
 	int i;
 	struct tpm_header *head = (struct tpm_header *)buf->data;
@@ -591,12 +587,9 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip)
 	u8 cphash[SHA256_DIGEST_SIZE];
 	struct sha256_ctx sctx;
 	struct hmac_sha256_ctx hctx;
-	int ret;
 
-	if (!auth) {
-		ret = -EIO;
+	if (!auth)
 		goto err;
-	}
 
 	/* save the command code in BE format */
 	auth->ordinal = head->ordinal;
@@ -606,35 +599,35 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip)
 	i = tpm2_find_cc(chip, cc);
 	if (i < 0) {
 		dev_err(&chip->dev, "command 0x%08x not found\n", cc);
-		ret = -EIO;
 		goto err;
 	}
 
 	attrs = chip->cc_attrs_tbl[i];
 
 	handles = tpm2_cmd_handles(attrs);
-	if (handles > AUTH_MAX_NAMES) {
-		ret = -EIO;
+	if (handles > AUTH_MAX_NAMES)
 		goto err;
-	}
 	offset_s += handles * sizeof(u32);
 
-	val = tpm_buf_read_u32(buf, &offset_s);
-	/* point offset_p to the start of the parameters */
-	offset_p = offset_s + val;
+	if (!tpm_buf_read_u32(buf, &offset_s, &auth_size))
+		goto err;
+
+	offset_p = offset_s + auth_size;
 	for (i = 1; offset_s < offset_p; i++) {
-		u32 handle = tpm_buf_read_u32(buf, &offset_s);
+		u32 handle;
 		u16 len;
-		u8 a;
+		u8 session_attrs;
 
-		/* nonce (already in auth) */
-		len = tpm_buf_read_u16(buf, &offset_s);
-		offset_s += len;
+		if (!tpm_buf_read_u32(buf, &offset_s, &handle) ||
+		    !tpm_buf_read_u16(buf, &offset_s, &len))
+			goto err;
+		offset_s += len; /* nonce */
 
-		a = tpm_buf_read_u8(buf, &offset_s);
+		if (!tpm_buf_read_u8(buf, &offset_s, &session_attrs) ||
+		    !tpm_buf_read_u16(buf, &offset_s, &len))
+			goto err;
 
-		len = tpm_buf_read_u16(buf, &offset_s);
-		if (handle == auth->handle && auth->attrs == a) {
+		if (handle == auth->handle && session_attrs == auth->attrs) {
 			hmac = &buf->data[offset_s];
 			/*
 			 * save our session number so we know which
@@ -647,12 +640,10 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip)
 	}
 	if (offset_s != offset_p) {
 		dev_err(&chip->dev, "session length is incorrect\n");
-		ret = -EIO;
 		goto err;
 	}
 	if (!hmac) {
 		dev_err(&chip->dev, "could not find HMAC session\n");
-		ret = -EIO;
 		goto err;
 	}
 
@@ -666,13 +657,13 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip)
 			  auth->tpm_nonce, AES_KEY_BYTES + AES_BLOCK_SIZE,
 			  auth->scratch);
 
-		len = tpm_buf_read_u16(buf, &offset_p);
+		if (!tpm_buf_read_u16(buf, &offset_p, &len))
+			goto err;
+
 		aes_prepareenckey(&auth->aes_key, auth->scratch, AES_KEY_BYTES);
 		aescfb_encrypt(&auth->aes_key, &buf->data[offset_p],
 			       &buf->data[offset_p], len,
 			       auth->scratch + AES_KEY_BYTES);
-		/* reset p to beginning of parameters for HMAC */
-		offset_p -= 2;
 	}
 
 	sha256_init(&sctx);
@@ -699,7 +690,7 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip)
 
 err:
 	tpm2_end_auth_session(chip);
-	return ret;
+	return -EIO;
 }
 EXPORT_SYMBOL(tpm_buf_fill_hmac_session);
 
@@ -740,7 +731,10 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, int rc)
 	struct sha256_ctx sctx;
 	struct hmac_sha256_ctx hctx;
 	u16 tag = be16_to_cpu(head->tag);
-	int parm_len, len, i, handles;
+	u8 session_attrs;
+	u32 parm_len;
+	u16 len;
+	int i, handles;
 
 	if (!auth)
 		return rc;
@@ -770,28 +764,40 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, int rc)
 
 	/* point to area beyond handles */
 	offset_s = TPM_HEADER_SIZE + handles * 4;
-	parm_len = tpm_buf_read_u32(buf, &offset_s);
+	if (!tpm_buf_read_u32(buf, &offset_s, &parm_len) ||
+	    parm_len > tpm_buf_length(buf) - offset_s)
+		goto out;
+
 	offset_p = offset_s;
 	offset_s += parm_len;
 	/* skip over any sessions before ours */
 	for (i = 0; i < auth->session - 1; i++) {
-		len = tpm_buf_read_u16(buf, &offset_s);
+		if (!tpm_buf_read_u16(buf, &offset_s, &len))
+			goto out;
+
 		offset_s += len + 1;
-		len = tpm_buf_read_u16(buf, &offset_s);
+		if (!tpm_buf_read_u16(buf, &offset_s, &len))
+			goto out;
+
 		offset_s += len;
 	}
 	/* TPM nonce */
-	len = tpm_buf_read_u16(buf, &offset_s);
+	if (!tpm_buf_read_u16(buf, &offset_s, &len))
+		goto out;
+
 	if (offset_s + len > tpm_buf_length(buf))
 		goto out;
 	if (len != SHA256_DIGEST_SIZE)
 		goto out;
 	memcpy(auth->tpm_nonce, &buf->data[offset_s], len);
 	offset_s += len;
-	attrs = tpm_buf_read_u8(buf, &offset_s);
-	if (attrs != auth->attrs)
+	if (!tpm_buf_read_u8(buf, &offset_s, &session_attrs) ||
+	    session_attrs != auth->attrs)
 		goto out;
-	len = tpm_buf_read_u16(buf, &offset_s);
+
+	if (!tpm_buf_read_u16(buf, &offset_s, &len))
+		goto out;
+
 	if (offset_s + len != tpm_buf_length(buf))
 		goto out;
 	if (len != SHA256_DIGEST_SIZE)
@@ -833,8 +839,9 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, int rc)
 			  auth->our_nonce, AES_KEY_BYTES + AES_BLOCK_SIZE,
 			  auth->scratch);
 
-		len = tpm_buf_read_u16(buf, &offset_p);
-		if (offset_p + len > tpm_buf_length(buf)) {
+		if (parm_len < sizeof(len) ||
+		    !tpm_buf_read_u16(buf, &offset_p, &len) ||
+		    len > parm_len - sizeof(len)) {
 			rc = -EINVAL;
 			goto out;
 		}
@@ -890,7 +897,7 @@ static int tpm2_parse_start_auth_session(struct tpm2_auth *auth,
 	struct tpm_header *head = (struct tpm_header *)buf->data;
 	u32 tot_len = be32_to_cpu(head->length);
 	off_t offset = TPM_HEADER_SIZE;
-	u32 val;
+	u16 val;
 
 	/* we're starting after the header so adjust the length */
 	tot_len -= TPM_HEADER_SIZE;
@@ -899,8 +906,12 @@ static int tpm2_parse_start_auth_session(struct tpm2_auth *auth,
 	if (tot_len != 4 + 2 + sizeof(auth->tpm_nonce))
 		return -EINVAL;
 
-	auth->handle = tpm_buf_read_u32(buf, &offset);
-	val = tpm_buf_read_u16(buf, &offset);
+	if (!tpm_buf_read_u32(buf, &offset, &auth->handle))
+		return -EIO;
+
+	if (!tpm_buf_read_u16(buf, &offset, &val))
+		return -EIO;
+
 	if (val != sizeof(auth->tpm_nonce))
 		return -EINVAL;
 	memcpy(auth->tpm_nonce, &buf->data[offset], sizeof(auth->tpm_nonce));
@@ -1057,25 +1068,28 @@ EXPORT_SYMBOL(tpm2_start_auth_session);
  * * -errno	- A system error
  * * TPM_RC	- A TPM error
  */
-static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
+static int tpm2_parse_create_primary(struct tpm_chip *chip,
+				     const struct tpm_buf *buf,
 				     u32 *handle, u32 hierarchy, u8 *name)
 {
-	struct tpm_header *head = (struct tpm_header *)buf->data;
+	const struct tpm_header *head = (const void *)buf->data;
 	off_t offset_r = TPM_HEADER_SIZE, offset_t;
 	u32 total_len = be32_to_cpu(head->length);
 	u8 resp_name[TPM2_NULL_NAME_SIZE];
-	u32 val, param_len, keyhandle;
+	u32 val32, param_len, keyhandle;
 	const u8 *ec_x, *ec_y;
-	u16 len;
+	int rc = -EIO;
+	u16 val, len;
 
-	if (tpm_buf_length(buf) < TPM_HEADER_SIZE + 4)
+	if (!tpm_buf_read_u32(buf, &offset_r, &keyhandle))
 		return -EIO;
-	keyhandle = tpm_buf_read_u32(buf, &offset_r);
-	if (total_len < TPM_HEADER_SIZE + 8 || total_len > tpm_buf_length(buf))
-		goto err_inval;
-	param_len = tpm_buf_read_u32(buf, &offset_r);
-	if (param_len > total_len - TPM_HEADER_SIZE - 8)
+
+	if (!tpm_buf_read_u32(buf, &offset_r, &param_len))
+		goto err;
+	if (total_len < TPM_HEADER_SIZE + 8 ||
+	    param_len > total_len - TPM_HEADER_SIZE - 8)
 		goto err_inval;
+
 	/*
 	 * param_len doesn't include the header, but all the other
 	 * lengths and offsets do, so add it to parm len to make
@@ -1083,7 +1097,8 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
 	 */
 	param_len += TPM_HEADER_SIZE;
 
-	len = tpm_buf_read_u16(buf, &offset_r);
+	if (!tpm_buf_read_u16(buf, &offset_r, &len))
+		goto err;
 	offset_t = offset_r;
 	offset_r += len;
 	if (offset_r > param_len || offset_r > tpm_buf_length(buf))
@@ -1093,64 +1108,79 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
 	sha256(&buf->data[offset_t], len, resp_name + 2);
 
 	/* validate the public key */
-	val = tpm_buf_read_u16(buf, &offset_t);
+	if (!tpm_buf_read_u16(buf, &offset_t, &val))
+		goto err;
 
 	/* key type (must be what we asked for) */
 	if (val != TPM_ALG_ECC)
 		goto err_inval;
-	val = tpm_buf_read_u16(buf, &offset_t);
+
+	if (!tpm_buf_read_u16(buf, &offset_t, &val))
+		goto err;
 
 	/* name algorithm */
 	if (val != TPM_ALG_SHA256)
 		goto err_inval;
-	val = tpm_buf_read_u32(buf, &offset_t);
+
+	if (!tpm_buf_read_u32(buf, &offset_t, &val32))
+		goto err;
 
 	/* object properties */
-	if (val != TPM2_OA_NULL_KEY)
+	if (val32 != TPM2_OA_NULL_KEY)
 		goto err_inval;
 
 	/* auth policy (empty) */
-	val = tpm_buf_read_u16(buf, &offset_t);
+	if (!tpm_buf_read_u16(buf, &offset_t, &val))
+		goto err;
 	if (val != 0)
 		goto err_inval;
 
 	/* symmetric key parameters */
-	val = tpm_buf_read_u16(buf, &offset_t);
+	if (!tpm_buf_read_u16(buf, &offset_t, &val))
+		goto err;
 	if (val != TPM_ALG_AES)
 		goto err_inval;
 
 	/* symmetric key length */
-	val = tpm_buf_read_u16(buf, &offset_t);
+	if (!tpm_buf_read_u16(buf, &offset_t, &val))
+		goto err;
 	if (val != AES_KEY_BITS)
 		goto err_inval;
 
 	/* symmetric encryption scheme */
-	val = tpm_buf_read_u16(buf, &offset_t);
+	if (!tpm_buf_read_u16(buf, &offset_t, &val))
+		goto err;
 	if (val != TPM_ALG_CFB)
 		goto err_inval;
 
 	/* signing scheme */
-	val = tpm_buf_read_u16(buf, &offset_t);
+	if (!tpm_buf_read_u16(buf, &offset_t, &val))
+		goto err;
 	if (val != TPM_ALG_NULL)
 		goto err_inval;
 
 	/* ECC Curve */
-	val = tpm_buf_read_u16(buf, &offset_t);
+	if (!tpm_buf_read_u16(buf, &offset_t, &val))
+		goto err;
 	if (val != TPM2_ECC_NIST_P256)
 		goto err_inval;
 
 	/* KDF Scheme */
-	val = tpm_buf_read_u16(buf, &offset_t);
+	if (!tpm_buf_read_u16(buf, &offset_t, &val))
+		goto err;
 	if (val != TPM_ALG_NULL)
 		goto err_inval;
 
 	/* extract public key (x and y points) */
-	val = tpm_buf_read_u16(buf, &offset_t);
+	if (!tpm_buf_read_u16(buf, &offset_t, &val))
+		goto err;
 	if (val != EC_PT_SZ || offset_t + val > offset_r)
 		goto err_inval;
 	ec_x = &buf->data[offset_t];
 	offset_t += val;
-	val = tpm_buf_read_u16(buf, &offset_t);
+
+	if (!tpm_buf_read_u16(buf, &offset_t, &val))
+		goto err;
 	if (val != EC_PT_SZ || offset_t + val > offset_r)
 		goto err_inval;
 	ec_y = &buf->data[offset_t];
@@ -1161,30 +1191,35 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
 		goto err_inval;
 
 	/* creation data (skip) */
-	len = tpm_buf_read_u16(buf, &offset_r);
+	if (!tpm_buf_read_u16(buf, &offset_r, &len))
+		goto err;
 	offset_r += len;
 	if (offset_r > param_len)
 		goto err_inval;
 
 	/* creation digest (must be sha256) */
-	len = tpm_buf_read_u16(buf, &offset_r);
+	if (!tpm_buf_read_u16(buf, &offset_r, &len))
+		goto err;
 	offset_r += len;
 	if (len != SHA256_DIGEST_SIZE || offset_r > param_len)
 		goto err_inval;
 
 	/* TPMT_TK_CREATION follows */
 	/* tag, must be TPM_ST_CREATION (0x8021) */
-	val = tpm_buf_read_u16(buf, &offset_r);
+	if (!tpm_buf_read_u16(buf, &offset_r, &val))
+		goto err;
 	if (val != TPM2_ST_CREATION || offset_r > param_len)
 		goto err_inval;
 
 	/* hierarchy */
-	val = tpm_buf_read_u32(buf, &offset_r);
-	if (val != hierarchy || offset_r > param_len)
+	if (!tpm_buf_read_u32(buf, &offset_r, &val32))
+		goto err;
+	if (val32 != hierarchy || offset_r > param_len)
 		goto err_inval;
 
 	/* the ticket digest HMAC (might not be sha256) */
-	len = tpm_buf_read_u16(buf, &offset_r);
+	if (!tpm_buf_read_u16(buf, &offset_r, &len))
+		goto err;
 	offset_r += len;
 	if (offset_r > param_len)
 		goto err_inval;
@@ -1193,9 +1228,12 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
 	 * finally we have the name, which is a sha256 digest plus a 2
 	 * byte algorithm type
 	 */
-	len = tpm_buf_read_u16(buf, &offset_r);
+	if (!tpm_buf_read_u16(buf, &offset_r, &len))
+		goto err;
 	if (offset_r + len != param_len + 8 || len != sizeof(resp_name))
 		goto err_inval;
+	if (offset_r + len > tpm_buf_length(buf))
+		goto err;
 
 	if (memcmp(resp_name, &buf->data[offset_r], sizeof(resp_name)) != 0) {
 		dev_err(&chip->dev, "primary key name comparison failed\n");
@@ -1221,8 +1259,10 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
 	return 0;
 
 err_inval:
+	rc = -EINVAL;
+err:
 	tpm2_flush_context(chip, keyhandle);
-	return -EINVAL;
+	return rc;
 }
 
 /**
diff --git a/include/linux/tpm_buf.h b/include/linux/tpm_buf.h
index 89733bb7cfff..bb09eed4f8ef 100644
--- a/include/linux/tpm_buf.h
+++ b/include/linux/tpm_buf.h
@@ -49,8 +49,9 @@ void tpm_buf_append(struct tpm_buf *buf, const void *new_data, u16 new_length);
 void tpm_buf_append_u8(struct tpm_buf *buf, const u8 value);
 void tpm_buf_append_u16(struct tpm_buf *buf, const u16 value);
 void tpm_buf_append_u32(struct tpm_buf *buf, const u32 value);
-u8 tpm_buf_read_u8(struct tpm_buf *buf, off_t *offset);
-u16 tpm_buf_read_u16(struct tpm_buf *buf, off_t *offset);
-u32 tpm_buf_read_u32(struct tpm_buf *buf, off_t *offset);
+bool __must_check tpm_buf_read_u16(const struct tpm_buf *buf, off_t *offset,
+				   u16 *value);
+bool __must_check tpm_buf_read_u32(const struct tpm_buf *buf, off_t *offset,
+				   u32 *value);
 
 #endif
diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index 564749028eda..ae0d91521d88 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -248,6 +248,7 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
 	u16 parent_name_size = 0;
 	int blob_len = 0;
 	u32 flags;
+	u32 size;
 	int hash;
 	int rc;
 
@@ -329,18 +330,17 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
 	if (rc)
 		goto out;
 
-	blob_len = tpm_buf_read_u32(buf, &offset);
-	if (buf->flags & TPM_BUF_INVALID) {
-		rc = -E2BIG;
+	if (!tpm_buf_read_u32(buf, &offset, &size)) {
+		rc = -EIO;
 		goto out;
 	}
 
-	if (buf->length - offset < blob_len) {
+	if (buf->length - offset < size) {
 		rc = -EFAULT;
 		goto out;
 	}
 
-	blob_len = tpm2_key_encode(payload, options, &buf->data[offset], blob_len);
+	blob_len = tpm2_key_encode(payload, options, &buf->data[offset], size);
 	if (blob_len < 0)
 		rc = blob_len;
 
-- 
2.47.3


