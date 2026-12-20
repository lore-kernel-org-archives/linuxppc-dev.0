Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 027AD606A32F
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 01:13:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWBAzm5D
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsNf51mFcz3bxf;
	Sun, 20 Dec 2026 12:12:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797729133;
	cv=none; b=QsM06D/SRUpG2Ca6pfrRQuZQPB6iQ0SYafgZ9QVFtfuR7h/9sV8t5vkOjCK785QVxE8hA665peeS7ux4j/WBH4a+BCDqoFkbMiHms9KYY1b2NXTWjrCIyLc8jMh1l81QZfz+c1VjdlqmSMdxZ3E/6+Nb5xdM/UhCfi+9Rz+MJ4+Yy5x9qgOkMO0a0KPeiFC3gPVfXRVQdxmLNX8+tGc94+XkUML7zhSCJIobcDSbwwBqEQVmniChvJUElOJKxX3JsJ0YX8AmW4L9ywu+ymSo3RxS4UXaHGILCAXUYk1rKS9imS8DXtF+dhZl8SijRC0H/KWBBjIB7EribvvUO6eMDw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797729133; c=relaxed/relaxed;
	bh=KtYigaI59EKGNIp+Mj0CK/4deN5wTBxBkyFZ8A/xPjM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=YmSwHaN4r/Ouggto/0i94k/9nla0LNLfM8/XFol/2Gh2tf864Wqoy+rpew0qMlODeyEgLIOQw+bue/U8UUcyHb8ogk6RRaltLfYqmo8Ud1Nr7UddHph0Za+bVqY3fevCBY0UdbwZOsH6R6wK4hwzQuCXP9MEL4av1n9OzKskT71JdybrPkN2G5YiCxCSvqtpDGTbBWLt9UBbJHIZ78Dzu+7YoQTTVZ5azK7LLG19a+LVVT1WGBlG8Mk+hwu1y/Q6Z2E3sy43Z657CGlYy/BBYhkBJR+re2tkEt8XMTBYCKarwM+PJvSgfpyrCb6g1gzIceKIEbGxOxa2Sv+mI9UAug==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWBAzm5D; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWBAzm5D;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jsNf41Nyfz3bbx
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 12:12:12 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id AAEF043DC1;
	Sun, 20 Dec 2026 01:12:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 0FB1A1F000E8;
	Sun, 20 Dec 2026 01:12:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729130;
	bh=KtYigaI59EKGNIp+Mj0CK/4deN5wTBxBkyFZ8A/xPjM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hWBAzm5DiDJKSkdAGL40s961SlUGYHGWN8DrO/79BrtRZndSpyFpAPazLxg9vJp7i
	 Tm6O18T3m1OBEgpySQWrJlXr4aAE11TvxM5m/bq/ogKsu5wrSzh0Xx7/sFNFVSh7Il
	 4RYZIvNwtYt2nN7fbOBMp2/noRcoGHxaqK2bA9fn5OuuAI10cFXXVZevUTmtH0ppXc
	 C4qbLdIKpOKsC68egiEao5YIsPY70ep4xZ1QRATKOcEvlVFt1jf1Bhaof9svGqeFde
	 tQ3lqFPOa51BoKRIoGTo7+13XYL1sHacvnQ6rga9RpVgadPFMSu766ICSLmZtOFlew
	 D2Epw9zxG0ebQ==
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
Subject: [PATCH 22/25] tpm: Do HMAC computation in tpm_transmit_cmd()
Date: Sun, 20 Dec 2026 03:10:33 +0200
Message-ID: <20261220011037.1461168-23-jarkko@kernel.org>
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

Multiple (five in total) callers compute session HMACs independently.
Consolidate the HMAC calculation to tpm_transmit_cmd().

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm-interface.c          |  55 +++++++----
 drivers/char/tpm/tpm.h                    |  21 +++++
 drivers/char/tpm/tpm2-cmd.c               |  22 +----
 drivers/char/tpm/tpm2-sessions.c          | 109 ++++++----------------
 include/linux/tpm.h                       |  34 +------
 include/linux/tpm_buf.h                   |   1 +
 security/keys/trusted-keys/trusted_tpm2.c |  27 ------
 7 files changed, 96 insertions(+), 173 deletions(-)

diff --git a/drivers/char/tpm/tpm-interface.c b/drivers/char/tpm/tpm-interface.c
index d90643aecb94..8135741d91a6 100644
--- a/drivers/char/tpm/tpm-interface.c
+++ b/drivers/char/tpm/tpm-interface.c
@@ -292,40 +292,59 @@ ssize_t tpm_transmit(struct tpm_chip *chip, u8 *buf, size_t bufsiz)
 }
 
 /**
- * tpm_transmit_cmd - send a TPM command to the device
+ * tpm_transmit_cmd - send a TPM command and verify its response
  * @chip:			a TPM chip to use
  * @min_rsp_body_length:	minimum expected length of response body
  * @desc:			command description used in the error message
  *
- * Return:
- * * 0		- OK
- * * -errno	- A system error
- * * TPM_RC	- A TPM error
+ * If tpm_buf_append_hmac_session() added an HMAC session, finalize the
+ * command HMAC before transmission and verify the response before returning.
+ *
+ * Return: 0 on success, a positive TPM response code or a negative error code.
  */
 ssize_t tpm_transmit_cmd(struct tpm_chip *chip, size_t min_rsp_body_length, const char *desc)
 {
 	struct tpm_buf *buf = tpm_chip_buf(chip);
+	bool hmac = buf->flags & TPM_BUF_HMAC;
 	const struct tpm_header *header;
 	ssize_t len;
-	int err;
+	int rc;
+
+	if (buf->flags & TPM_BUF_INVALID) {
+		if (hmac)
+			tpm2_end_auth_session(chip);
+		return -E2BIG;
+	}
+
+	if (hmac) {
+		rc = tpm_buf_fill_hmac_session(chip);
+		if (rc)
+			return rc;
+	}
 
 	len = tpm_transmit(chip, buf->data, sizeof(buf->data));
-	if (len < 0)
-		return len;
+	if (len < 0) {
+		rc = len;
+		goto out;
+	}
 
 	header = (const struct tpm_header *)buf->data;
-	err = be32_to_cpu(header->return_code);
-	if (err != 0 && err != TPM_ERR_DISABLED && err != TPM_ERR_DEACTIVATED
-	    && err != TPM2_RC_TESTING && desc)
-		dev_err(&chip->dev, "%s: TPM error %d\n", desc, err);
-	if (err)
-		return err;
+	rc = be32_to_cpu(header->return_code);
+	if (rc) {
+		if (desc && rc != TPM_ERR_DISABLED && rc != TPM_ERR_DEACTIVATED &&
+		    rc != TPM2_RC_TESTING)
+			dev_err(&chip->dev, "%s: TPM error %d\n", desc, rc);
+		goto out;
+	}
 
 	if (len < min_rsp_body_length + TPM_HEADER_SIZE)
-		return -EFAULT;
-
-	buf->length = len;
-	return 0;
+		rc = -EFAULT;
+	else
+		buf->length = len;
+out:
+	if (hmac)
+		return tpm_buf_check_hmac_response(chip, rc);
+	return rc;
 }
 EXPORT_SYMBOL_GPL(tpm_transmit_cmd);
 
diff --git a/drivers/char/tpm/tpm.h b/drivers/char/tpm/tpm.h
index 1e5351735d44..226f4653e2dc 100644
--- a/drivers/char/tpm/tpm.h
+++ b/drivers/char/tpm/tpm.h
@@ -64,6 +64,15 @@ int tpm_get_timeouts(struct tpm_chip *);
 int tpm_auto_startup(struct tpm_chip *chip);
 void tpm_dev_exit(struct tpm_chip *chip);
 
+static inline void tpm_buf_append_empty_auth(struct tpm_buf *buf, u32 handle)
+{
+	tpm_buf_append_u32(buf, 9);		/* total length of auth */
+	tpm_buf_append_u32(buf, handle);
+	tpm_buf_append_u16(buf, 0);		/* nonce len */
+	tpm_buf_append_u8(buf, 0);		/* attributes */
+	tpm_buf_append_u16(buf, 0);		/* hmac len */
+}
+
 /**
  * tpm_buf_read() - Read from a TPM buffer
  * @buf:	&tpm_buf instance
@@ -178,11 +187,23 @@ void tpm_dev_common_exit(void);
 
 #ifdef CONFIG_TCG_TPM2_HMAC
 int tpm2_sessions_init(struct tpm_chip *chip);
+int tpm_buf_fill_hmac_session(struct tpm_chip *chip);
+int tpm_buf_check_hmac_response(struct tpm_chip *chip, int rc);
 #else
 static inline int tpm2_sessions_init(struct tpm_chip *chip)
 {
 	return 0;
 }
+
+static inline int tpm_buf_fill_hmac_session(struct tpm_chip *chip)
+{
+	return 0;
+}
+
+static inline int tpm_buf_check_hmac_response(struct tpm_chip *chip, int rc)
+{
+	return rc;
+}
 #endif
 
 #endif
diff --git a/drivers/char/tpm/tpm2-cmd.c b/drivers/char/tpm/tpm2-cmd.c
index 20573fa84bb9..aec34741ff50 100644
--- a/drivers/char/tpm/tpm2-cmd.c
+++ b/drivers/char/tpm/tpm2-cmd.c
@@ -181,13 +181,13 @@ int tpm2_pcr_extend(struct tpm_chip *chip, u32 pcr_idx,
 	if (!disable_pcr_integrity) {
 		__be32 pcr_idx_be = cpu_to_be32(pcr_idx);
 
-		rc = tpm_buf_append_name(chip, pcr_idx, (u8 *)&pcr_idx_be, sizeof(pcr_idx_be));
+		rc = tpm_buf_append_name(chip, pcr_idx, &pcr_idx_be, sizeof(pcr_idx_be));
 		if (rc)
 			return rc;
 		tpm_buf_append_hmac_session(chip, 0, NULL, 0);
 	} else {
 		tpm_buf_append_u32(buf, pcr_idx);
-		tpm_buf_append_auth(chip, NULL, 0);
+		tpm_buf_append_empty_auth(buf, TPM2_RS_PW);
 	}
 
 	tpm_buf_append_u32(buf, chip->nr_allocated_banks);
@@ -198,17 +198,7 @@ int tpm2_pcr_extend(struct tpm_chip *chip, u32 pcr_idx,
 			       chip->allocated_banks[i].digest_size);
 	}
 
-	if (!disable_pcr_integrity) {
-		rc = tpm_buf_fill_hmac_session(chip);
-		if (rc)
-			return rc;
-	}
-
-	rc = tpm_transmit_cmd(chip, 0, "TPM2_PCR_Extend");
-	if (!disable_pcr_integrity)
-		rc = tpm_buf_check_hmac_response(chip, rc);
-
-	return rc;
+	return tpm_transmit_cmd(chip, 0, "TPM2_PCR_Extend");
 }
 
 /**
@@ -253,15 +243,9 @@ int tpm2_get_random(struct tpm_chip *chip, u8 *dest, size_t max)
 						    TPM2_SA_CONTINUE_SESSION,
 						    NULL, 0);
 		tpm_buf_append_u16(buf, num_bytes);
-		err = tpm_buf_fill_hmac_session(chip);
-		if (err) {
-			tpm2_end_auth_session(chip);
-			return err;
-		}
 
 		err = tpm_transmit_cmd(chip, offsetof(struct tpm2_get_random_out, buffer),
 				       "TPM2_GetRandom");
-		err = tpm_buf_check_hmac_response(chip, err);
 		if (err) {
 			if (err > 0)
 				err = -EIO;
diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index f4d3e761fe86..e4a7d0da2995 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -72,6 +72,7 @@ struct tpm2_auth {
 	struct aes_enckey aes_key;
 	/* saved session attributes: */
 	u8 attrs;
+	bool has_rhandle;
 	__be32 ordinal;
 
 	/* Command handle Names in the order used to compute cpHash. */
@@ -173,8 +174,8 @@ EXPORT_SYMBOL_GPL(tpm2_read_public);
  *
  * Return: 0 on success or ``-EIO`` on failure.
  */
-int tpm_buf_append_name(struct tpm_chip *chip, u32 handle, u8 *name,
-			u16 name_size)
+int tpm_buf_append_name(struct tpm_chip *chip, u32 handle,
+			const void *name, u16 name_size)
 {
 	struct tpm_buf *buf = tpm_chip_buf(chip);
 #ifdef CONFIG_TCG_TPM2_HMAC
@@ -217,8 +218,8 @@ int tpm_buf_append_name(struct tpm_chip *chip, u32 handle, u8 *name,
 }
 EXPORT_SYMBOL_GPL(tpm_buf_append_name);
 
-void tpm_buf_append_auth(struct tpm_chip *chip, u8 *passphrase,
-			 int passphrase_len)
+static void tpm_buf_append_auth(struct tpm_chip *chip, const u8 *passphrase,
+				int passphrase_len)
 {
 	struct tpm_buf *buf = tpm_chip_buf(chip);
 	const struct tpm_header *head = (const void *)buf->data;
@@ -262,26 +263,13 @@ void tpm_buf_append_auth(struct tpm_chip *chip, u8 *passphrase,
  * @passphrase: The session authority (NULL if none)
  * @passphrase_len: The length of the session authority (0 if none)
  *
- * This fills in a session structure in the TPM command buffer, except
- * for the HMAC which cannot be computed until the command buffer is
- * complete.  The type of session is controlled by the @attributes,
- * the main ones of which are TPM2_SA_CONTINUE_SESSION which means the
- * session won't terminate after tpm_buf_check_hmac_response(),
- * TPM2_SA_DECRYPT which means this buffers first parameter should be
- * encrypted with a session key and TPM2_SA_ENCRYPT, which means the
- * response buffer's first parameter needs to be decrypted (confusing,
- * but the defines are written from the point of view of the TPM).
- *
- * Any session appended by this command must be finalized by calling
- * tpm_buf_fill_hmac_session() otherwise the HMAC will be incorrect
- * and the TPM will reject the command.
- *
- * As with most tpm_buf operations, success is assumed because failure
- * will be caused by an incorrect programming model and indicated by a
- * kernel message.
+ * Reserve space for the HMAC. tpm_transmit_cmd() computes it after all
+ * command parameters have been appended and verifies the response HMAC.
+ * TPM2_SA_DECRYPT encrypts the first command parameter and TPM2_SA_ENCRYPT
+ * decrypts the first response parameter.
  */
 void tpm_buf_append_hmac_session(struct tpm_chip *chip, u8 attributes,
-				 u8 *passphrase, int passphrase_len)
+				 const u8 *passphrase, int passphrase_len)
 {
 #ifdef CONFIG_TCG_TPM2_HMAC
 	struct tpm_buf *buf = tpm_chip_buf(chip);
@@ -290,12 +278,17 @@ void tpm_buf_append_hmac_session(struct tpm_chip *chip, u8 attributes,
 	u32 len;
 #endif
 
-	if (!tpm2_chip_auth(chip)) {
+	if (!IS_ENABLED(CONFIG_TCG_TPM2_HMAC)) {
 		tpm_buf_append_auth(chip, passphrase, passphrase_len);
 		return;
 	}
 
 #ifdef CONFIG_TCG_TPM2_HMAC
+	buf->flags |= TPM_BUF_HMAC;
+	auth = chip->auth;
+	if (!auth)
+		return;
+
 	/* The first write to /dev/tpm{rm0} will flush the session. */
 	attributes |= TPM2_SA_CONTINUE_SESSION;
 
@@ -306,7 +299,6 @@ void tpm_buf_append_hmac_session(struct tpm_chip *chip, u8 attributes,
 	while (passphrase && passphrase_len > 0 && passphrase[passphrase_len - 1] == '\0')
 		passphrase_len--;
 
-	auth = chip->auth;
 	auth->attrs = attributes;
 	auth->passphrase_len = passphrase_len;
 	if (passphrase_len)
@@ -317,6 +309,7 @@ void tpm_buf_append_hmac_session(struct tpm_chip *chip, u8 attributes,
 		len = get_unaligned_be32(&buf->data[auth->session]);
 		if (4 + len + auth->session != tpm_buf_length(buf)) {
 			WARN(1, "session length mismatch, cannot append");
+			buf->flags |= TPM_BUF_INVALID;
 			return;
 		}
 
@@ -532,7 +525,7 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip)
 	struct hmac_sha256_ctx hctx;
 
 	if (!auth)
-		goto err;
+		return -EIO;
 
 	/* save the command code in BE format */
 	auth->ordinal = head->ordinal;
@@ -546,6 +539,7 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip)
 	}
 
 	attrs = chip->cc_attrs_tbl[i];
+	auth->has_rhandle = attrs & BIT(TPM2_CC_ATTR_RHANDLE);
 
 	handles = tpm2_cmd_handles(attrs);
 	if (handles > AUTH_MAX_NAMES)
@@ -635,78 +629,41 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip)
 	tpm2_end_auth_session(chip);
 	return -EIO;
 }
-EXPORT_SYMBOL(tpm_buf_fill_hmac_session);
 
 /**
  * tpm_buf_check_hmac_response() - check the TPM return HMAC for correctness
  * @chip: the TPM chip structure
- * @rc: the return code from tpm_transmit_cmd
- *
- * If @rc is non zero, the buffer may not contain an actual return, so @rc
- * is passed through as the return and the session cleaned up and
- * de-allocated if required (this is required if
- * TPM2_SA_CONTINUE_SESSION was not specified as a session flag).
- *
- * If @rc is zero, the response HMAC is computed against the returned
- * buffer and matched to the TPM one in the session area.  If there is a
- * mismatch, an error is logged and -EINVAL returned.
- *
- * The reason for this is that the command issue and HMAC check
- * sequence should look like:
- *
- *	rc = tpm_transmit_cmd(...);
- *	rc = tpm_buf_check_hmac_response(chip, rc);
- *	if (rc)
- *		...
+ * @rc: transport or TPM status
  *
- * Which is easily layered into the current contrl flow.
- *
- * Returns: 0 on success or an error.
+ * Return: The original error, or the result of verifying the response.
  */
 int tpm_buf_check_hmac_response(struct tpm_chip *chip, int rc)
 {
 	struct tpm_buf *buf = tpm_chip_buf(chip);
 	struct tpm_header *head = (struct tpm_header *)buf->data;
 	struct tpm2_auth *auth = chip->auth;
-	off_t offset_s, offset_p;
+	u16 tag = be16_to_cpu(head->tag);
 	u8 rphash[SHA256_DIGEST_SIZE];
-	u32 attrs, cc;
-	struct sha256_ctx sctx;
 	struct hmac_sha256_ctx hctx;
-	u16 tag = be16_to_cpu(head->tag);
+	off_t offset_s, offset_p;
+	struct sha256_ctx sctx;
 	u8 session_attrs;
 	u32 parm_len;
 	u16 len;
-	int i, handles;
-
-	if (!auth)
-		return rc;
-
-	cc = be32_to_cpu(auth->ordinal);
-
-	if (auth->session >= TPM_HEADER_SIZE) {
-		WARN(1, "tpm session not filled correctly\n");
-		goto out;
-	}
+	int i;
 
-	if (rc != 0)
-		/* pass non success rc through and close the session */
+	if (rc)
 		goto out;
 
 	rc = -EINVAL;
+	if (WARN_ON_ONCE(auth->session >= TPM_HEADER_SIZE))
+		goto out;
 	if (tag != TPM2_ST_SESSIONS) {
 		dev_err(&chip->dev, "TPM: HMAC response check has no sessions tag\n");
 		goto out;
 	}
 
-	i = tpm2_find_cc(chip, cc);
-	if (i < 0)
-		goto out;
-	attrs = chip->cc_attrs_tbl[i];
-	handles = (attrs >> TPM2_CC_ATTR_RHANDLE) & 1;
-
-	/* point to area beyond handles */
-	offset_s = TPM_HEADER_SIZE + handles * 4;
+	offset_s = TPM_HEADER_SIZE + (auth->has_rhandle ? sizeof(u32) : 0);
 	if (!tpm_buf_read_u32(buf, &offset_s, &parm_len) ||
 	    parm_len > tpm_buf_length(buf) - offset_s)
 		goto out;
@@ -809,17 +766,13 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, int rc)
 
 	return rc;
 }
-EXPORT_SYMBOL(tpm_buf_check_hmac_response);
 
 /**
  * tpm2_end_auth_session() - kill the allocated auth session
  * @chip: the TPM chip structure
  *
- * ends the session started by tpm2_start_auth_session and frees all
- * the resources.  Under normal conditions,
- * tpm_buf_check_hmac_response() will correctly end the session if
- * required, so this function is only for use in error legs that will
- * bypass the normal invocation of tpm_buf_check_hmac_response().
+ * Flush the session started by tpm2_start_auth_session() and free its
+ * resources. Do nothing if there is no active session.
  */
 void tpm2_end_auth_session(struct tpm_chip *chip)
 {
diff --git a/include/linux/tpm.h b/include/linux/tpm.h
index e309cd52c59b..58aae889673f 100644
--- a/include/linux/tpm.h
+++ b/include/linux/tpm.h
@@ -264,16 +264,6 @@ extern int tpm_get_random(struct tpm_chip *chip, u8 *data, size_t max);
 extern struct tpm_chip *tpm_default_chip(void);
 void tpm2_flush_context(struct tpm_chip *chip, u32 handle);
 int tpm2_find_hash_alg(unsigned int crypto_id);
-
-static inline void tpm_buf_append_empty_auth(struct tpm_buf *buf, u32 handle)
-{
-	/* simple authorization for empty auth */
-	tpm_buf_append_u32(buf, 9);		/* total length of auth */
-	tpm_buf_append_u32(buf, handle);
-	tpm_buf_append_u16(buf, 0);		/* nonce len */
-	tpm_buf_append_u8(buf, 0);		/* attributes */
-	tpm_buf_append_u16(buf, 0);		/* hmac len */
-}
 #else
 static inline int tpm_is_tpm2(struct tpm_chip *chip)
 {
@@ -300,10 +290,6 @@ static inline struct tpm_chip *tpm_default_chip(void)
 {
 	return NULL;
 }
-
-static inline void tpm_buf_append_empty_auth(struct tpm_buf *buf, u32 handle)
-{
-}
 #endif
 
 static inline struct tpm2_auth *tpm2_chip_auth(struct tpm_chip *chip)
@@ -315,18 +301,14 @@ static inline struct tpm2_auth *tpm2_chip_auth(struct tpm_chip *chip)
 #endif
 }
 
-int tpm_buf_append_name(struct tpm_chip *chip, u32 handle, u8 *name,
-			u16 name_size);
+int tpm_buf_append_name(struct tpm_chip *chip, u32 handle,
+			const void *name, u16 name_size);
 void tpm_buf_append_hmac_session(struct tpm_chip *chip, u8 attributes,
-				 u8 *passphrase, int passphraselen);
-void tpm_buf_append_auth(struct tpm_chip *chip, u8 *passphrase,
-			 int passphraselen);
+				 const u8 *passphrase, int passphrase_len);
 
 #ifdef CONFIG_TCG_TPM2_HMAC
 
 int tpm2_start_auth_session(struct tpm_chip *chip);
-int tpm_buf_fill_hmac_session(struct tpm_chip *chip);
-int tpm_buf_check_hmac_response(struct tpm_chip *chip, int rc);
 void tpm2_end_auth_session(struct tpm_chip *chip);
 #else
 #include <linux/unaligned.h>
@@ -338,16 +320,6 @@ static inline int tpm2_start_auth_session(struct tpm_chip *chip)
 static inline void tpm2_end_auth_session(struct tpm_chip *chip)
 {
 }
-
-static inline int tpm_buf_fill_hmac_session(struct tpm_chip *chip)
-{
-	return 0;
-}
-
-static inline int tpm_buf_check_hmac_response(struct tpm_chip *chip, int rc)
-{
-	return rc;
-}
 #endif	/* CONFIG_TCG_TPM2_HMAC */
 
 int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name);
diff --git a/include/linux/tpm_buf.h b/include/linux/tpm_buf.h
index bb09eed4f8ef..094ed333868d 100644
--- a/include/linux/tpm_buf.h
+++ b/include/linux/tpm_buf.h
@@ -29,6 +29,7 @@
 enum tpm_buf_flags {
 	/* The buffer is in invalid and unusable state: */
 	TPM_BUF_INVALID		= BIT(0),
+	TPM_BUF_HMAC		= BIT(1),
 };
 
 /*
diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index ae0d91521d88..5dcb6d13b718 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -315,18 +315,7 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
 	/* creation PCR */
 	tpm_buf_append_u32(buf, 0);
 
-	if (buf->flags & TPM_BUF_INVALID) {
-		rc = -E2BIG;
-		tpm2_end_auth_session(chip);
-		goto out;
-	}
-
-	rc = tpm_buf_fill_hmac_session(chip);
-	if (rc)
-		goto out;
-
 	rc = tpm_transmit_cmd(chip, 4, "TPM2_Create");
-	rc = tpm_buf_check_hmac_response(chip, rc);
 	if (rc)
 		goto out;
 
@@ -448,17 +437,7 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
 
 	tpm_buf_append(buf, blob, blob_len);
 
-	if (buf->flags & TPM_BUF_INVALID) {
-		tpm2_end_auth_session(chip);
-		return -E2BIG;
-	}
-
-	rc = tpm_buf_fill_hmac_session(chip);
-	if (rc)
-		return rc;
-
 	rc = tpm_transmit_cmd(chip, 4, "TPM2_Load");
-	rc = tpm_buf_check_hmac_response(chip, rc);
 	if (!rc)
 		*blob_handle = be32_to_cpup(
 			(__be32 *)&buf->data[TPM_HEADER_SIZE]);
@@ -540,13 +519,7 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 		}
 	}
 
-	rc = tpm_buf_fill_hmac_session(chip);
-	if (rc)
-		return rc;
-
 	rc = tpm_transmit_cmd(chip, 6, "TPM2_Unseal");
-	rc = tpm_buf_check_hmac_response(chip, rc);
-
 	if (!rc) {
 		data_len = be16_to_cpup(
 			(__be16 *)&buf->data[TPM_HEADER_SIZE + 4]);
-- 
2.47.3


