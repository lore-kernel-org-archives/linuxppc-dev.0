Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F31D3606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 02:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=knDiEVcy
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsQZj3LcRz3c2G;
	Sun, 20 Dec 2026 13:39:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797734365;
	cv=none; b=Lg7/bOVK2SsBjzki+npYyCI6ors2JpEhOS3e2Y+1KGDRXpQ5OmBYWJKYKhks5rUR8rO5KfoPEVSiGayWqvlA9Ign+uaUW3mn8CEgVVUXbljssNKLpWf0G4wVDuY86MnYm5G7bjV5pPnAkZEj1ow5ZehqvTcSw4hPUr5yjQusTJCRqV43kUcoEe0KfypWQ9eCeeq7Z22wyKICHC7cujIihMk2c3qnPxhganG4b+kWU7dThswbAXLhHAlBYUG8rzYZ4RKKWHJ8IO1HtGHVRTFkTJsiiyPcCXWjaaD1kOiBq1fh6allOib4EO0XgZczpVn67yUDU4QAYPWbPQYKEkYcCg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797734365; c=relaxed/relaxed;
	bh=SADSc49vNjw6iwwlIITBNZchMBUwdcI5IxriyM7KT+M=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=AvSFfriF4cd9QY6Sie02yXAENy3JBCt726YTlTG239hXJLDJznFM9Q5ezT6ZpjieUxe6tbeHUy3HHzcacLZ7uWlGIWBREWR0QDP5CGy5Ljpj0ittF2x6wt6zVv3Klct1yHIVLRUPMYx+ccpBPVnkKWpITQfL4X1+MHqnCr3SPgkqvdGbloEMaLcWAHjfeUmZNKexR8GehhJv0FSLzDZ3dMNosJLYRbjilBxTiFLD8k7ada4pj3745PYtnkpvklwJBt/X8U7e1hNT/DM1aMW/tNqWFv945SBnHxY6ekaVvlqX6Ki0F7SuR2xfmqCPy2v1gLxzRN9zjn8Cp4NkDULWzA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=knDiEVcy; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=knDiEVcy;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jsQZh22xJz3c1B
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 13:39:24 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 56197618D2;
	Sun, 20 Dec 2026 02:39:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 72EE51F000E4;
	Sun, 20 Dec 2026 02:39:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734362;
	bh=SADSc49vNjw6iwwlIITBNZchMBUwdcI5IxriyM7KT+M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=knDiEVcyRdKen6ZC4RNQgiKpAKwqLW+8dizVilzvSf5Jj8soX7bja0dUHmc2V5hDZ
	 ElbZB/qdIsdbZYQseK0fVUx7A+HKvgK0LSrNRl8OojdrPQWB8S/SL3JaNrwpTB9bO1
	 LM3l6XOO9L+SAK/WQvzh5/K6cjrzAiof6UzJWgzBahLcEVE75LZ2WN8u5zgVP4vg4Q
	 bk+rNMHzQW5a1tsKpvm5R1euTsf/sLit5zOw/qEi/BAJ3sZPB1A3+D9UJT0BlnJqli
	 kgJQgXUxVUrYJ+36p1N0VpX2G4x6d/OWIv8uDQJWTnnpJwB/dZSANPtn3Qri3RokaF
	 MPjvYt8naU2eg==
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
	Stefan Berger <stefanb@linux.vnet.ibm.com>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: [PATCH v2 20/25] tpm-buf: Make tpm_buf_read*() fallible
Date: Sun, 20 Dec 2026 04:37:43 +0200
Message-ID: <20261220023749.2382873-21-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220023749.2382873-1-jarkko@kernel.org>
References: <20261220023749.2382873-1-jarkko@kernel.org>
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
index ce8177643615..f506734d696c 100644
--- a/drivers/char/tpm/tpm-buf.c
+++ b/drivers/char/tpm/tpm-buf.c
@@ -108,62 +108,25 @@ void tpm_buf_append_u32(struct tpm_buf *buf, const u32 value)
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
 
@@ -171,16 +134,21 @@ EXPORT_SYMBOL_GPL(tpm_buf_read_u16);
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
index 32f05913d78b..ed4f9556eef7 100644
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
@@ -592,7 +588,7 @@ static int tpm_buf_append_salt(struct tpm_buf *buf, struct tpm_chip *chip,
 int tpm_buf_fill_hmac_session(struct tpm_chip *chip)
 {
 	struct tpm_buf *buf = tpm_chip_buf(chip);
-	u32 cc, handles, val;
+	u32 cc, handles, auth_size;
 	struct tpm2_auth *auth = chip->auth;
 	int i;
 	struct tpm_header *head = (struct tpm_header *)buf->data;
@@ -602,12 +598,9 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip)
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
@@ -617,35 +610,35 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip)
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
@@ -658,12 +651,10 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip)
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
 
@@ -677,13 +668,13 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip)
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
@@ -710,7 +701,7 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip)
 
 err:
 	tpm2_end_auth_session(chip);
-	return ret;
+	return -EIO;
 }
 EXPORT_SYMBOL(tpm_buf_fill_hmac_session);
 
@@ -751,7 +742,10 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, int rc)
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
@@ -781,28 +775,40 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, int rc)
 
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
@@ -844,8 +850,9 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, int rc)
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
@@ -901,7 +908,7 @@ static int tpm2_parse_start_auth_session(struct tpm2_auth *auth,
 	struct tpm_header *head = (struct tpm_header *)buf->data;
 	u32 tot_len = be32_to_cpu(head->length);
 	off_t offset = TPM_HEADER_SIZE;
-	u32 val;
+	u16 val;
 
 	/* we're starting after the header so adjust the length */
 	tot_len -= TPM_HEADER_SIZE;
@@ -910,8 +917,12 @@ static int tpm2_parse_start_auth_session(struct tpm2_auth *auth,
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
@@ -1068,25 +1079,28 @@ EXPORT_SYMBOL(tpm2_start_auth_session);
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
@@ -1094,7 +1108,8 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
 	 */
 	param_len += TPM_HEADER_SIZE;
 
-	len = tpm_buf_read_u16(buf, &offset_r);
+	if (!tpm_buf_read_u16(buf, &offset_r, &len))
+		goto err;
 	offset_t = offset_r;
 	offset_r += len;
 	if (offset_r > param_len || offset_r > tpm_buf_length(buf))
@@ -1104,64 +1119,79 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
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
@@ -1172,30 +1202,35 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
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
@@ -1204,9 +1239,12 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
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
@@ -1232,8 +1270,10 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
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
index 5f386968630f..e762d71b0fe0 100644
--- a/include/linux/tpm_buf.h
+++ b/include/linux/tpm_buf.h
@@ -53,8 +53,9 @@ void tpm_buf_append(struct tpm_buf *buf, const void *new_data, u16 new_length);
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


