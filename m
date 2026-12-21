Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BADA4606A31A
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 07:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DRzkvLL4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jt9Bd5LMgz3bWX;
	Mon, 21 Dec 2026 18:39:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797838777;
	cv=none; b=FdHkUblPymVMCRcjJ9di8rBUtzYLNjQ1bTKH8loCluUx0PWh3gX7w7fOsX+a48ri36iMFXABalR74QMz9S3FNPwyxHZ+oEWpmrWWH81fKg8Pm9STgJjF+gPhSB02YNgSVNljlFsDp1LTKOhhPm3HvU6dIyWn6kTZss36ybYrRGrBtEDSXHrzwjLO8WBI++RgNvOmMFq/taQRhn88yQj2HAnioNLRrKFmV97uTSggOiR3Lop/UiTYgmet8/0aooVy7nOteAo+sIGKZKlwFSAoW4Ca4DD2AGUvOh94dL6i05ZyKSxagAdpHXN+JRGp6xIssT9Qa48SfdhJr/djuYyWIg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797838777; c=relaxed/relaxed;
	bh=EErfe2ogPSbNaD+yzvmGjwqISao4C4fqd682nfJeJtw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=cVp6pQ+ddINDeqk+vt7T0iSIZTDCTwN1f/c4Gu+DTsIgzxFtA3MPxC/PdsoaydEYHrtFYn0q95+B1GnRejFzZuD+kPCyICnkkKHZ0Xl/t9qDP5TEMawoAPcGApIA30iButKBD3gf8h83e8ZtScoR2cHqSAVM3pkvZE2NB0i8ecVKGuwtEeHETp9JHxXWSHtxPeIRsWnC75kdcjNQB6o3abN9ZpTADNN7aJlfymGJF03308p4wjx2Wpjshcv86Jb1prWtOQm7ysqkf9GUfDHfWe4H9uG7qvSLj1pTMifEv2KY2H4eE7nJvGVCYw3oh3BKFNuylwKLwY07YJiyUrphlQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DRzkvLL4; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DRzkvLL4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jt9Bd0Z9Mz2yf5
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 18:39:37 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 905E4423CE;
	Mon, 21 Dec 2026 07:39:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E28A81F000DB;
	Mon, 21 Dec 2026 07:39:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838775;
	bh=EErfe2ogPSbNaD+yzvmGjwqISao4C4fqd682nfJeJtw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DRzkvLL4IBH/M5pl9T8SNd5/KnTX/mSkTLSBZNsPWyOvUezWzOFZ9/Dk59EqOItGK
	 yXK+J5iPk0D7NpkJLJ53gK9xoZjMV9DAA5w+5Ulqrsfm6GOLX1l86nDRuPrYC1jixM
	 ymFxg/72IwCJ/ZZurMWc6N+OqoqtpV3X5ijrfv2H6d55EPhw2DyQGeOjI98NJ1kOB3
	 OBlsriG44s9SLiphgfc8p64Vp2eaac/q+nRc7BcM+b5+YNZur/OPZOcdAnQ5klOmTa
	 EztMR9Agj/sWKH6PR7rM4QKKZx7z4Sopy7VCV+BZ5yg9jURloYBs6qcEGO9S1meS48
	 wSuykwvPQ2vjw==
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
Subject: [PATCH v4 13/17] tpm-buf: Remove buf->handles
Date: Mon, 21 Dec 2026 09:38:36 +0200
Message-ID: <20261221073841.3407880-14-jarkko@kernel.org>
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

chip->cc_attrs_tbl already gives the number of handles for each TPM 2.0
command. Use it to locate the authorization area instead of counting
handles in buf->handles.

The TPM supplies the handle count. Before updating an existing session
area, check that its size field fits and that the area accounts for all
bytes after the handles. Reject invalid buffers before transmission.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm-buf.c                | 18 -----------
 drivers/char/tpm/tpm-interface.c          |  2 ++
 drivers/char/tpm/tpm2-cmd.c               |  2 +-
 drivers/char/tpm/tpm2-sessions.c          | 37 ++++++++++++++++++-----
 include/linux/tpm_buf.h                   |  6 ++--
 security/keys/trusted-keys/trusted_tpm2.c |  2 +-
 6 files changed, 36 insertions(+), 31 deletions(-)

diff --git a/drivers/char/tpm/tpm-buf.c b/drivers/char/tpm/tpm-buf.c
index 47f8e70335ba..ce8177643615 100644
--- a/drivers/char/tpm/tpm-buf.c
+++ b/drivers/char/tpm/tpm-buf.c
@@ -19,7 +19,6 @@ static void __tpm_buf_reset(struct tpm_buf *buf, u16 tag, u32 ordinal)
 	buf->flags = 0;
 	buf->length = sizeof(*head);
 	buf->capacity = sizeof(buf->data);
-	buf->handles = 0;
 	head->tag = cpu_to_be16(tag);
 	head->length = cpu_to_be32(sizeof(*head));
 	head->ordinal = cpu_to_be32(ordinal);
@@ -109,23 +108,6 @@ void tpm_buf_append_u32(struct tpm_buf *buf, const u32 value)
 }
 EXPORT_SYMBOL_GPL(tpm_buf_append_u32);
 
-/**
- * tpm_buf_append_handle() - Add a handle
- * @buf:	&tpm_buf instance
- * @handle:	a TPM object handle
- *
- * Add a handle to the buffer, and increase the count tracking the number of
- * handles in the command buffer.
- */
-void tpm_buf_append_handle(struct tpm_buf *buf, u32 handle)
-{
-	if (buf->flags & TPM_BUF_INVALID)
-		return;
-
-	tpm_buf_append_u32(buf, handle);
-	buf->handles++;
-}
-
 /**
  * tpm_buf_read() - Read from a TPM buffer
  * @buf:	&tpm_buf instance
diff --git a/drivers/char/tpm/tpm-interface.c b/drivers/char/tpm/tpm-interface.c
index d90643aecb94..4bdaec22ec06 100644
--- a/drivers/char/tpm/tpm-interface.c
+++ b/drivers/char/tpm/tpm-interface.c
@@ -309,6 +309,8 @@ ssize_t tpm_transmit_cmd(struct tpm_chip *chip, size_t min_rsp_body_length, cons
 	ssize_t len;
 	int err;
 
+	if (buf->flags & TPM_BUF_INVALID)
+		return -E2BIG;
 	len = tpm_transmit(chip, buf->data, sizeof(buf->data));
 	if (len < 0)
 		return len;
diff --git a/drivers/char/tpm/tpm2-cmd.c b/drivers/char/tpm/tpm2-cmd.c
index 7fb2d867a533..20573fa84bb9 100644
--- a/drivers/char/tpm/tpm2-cmd.c
+++ b/drivers/char/tpm/tpm2-cmd.c
@@ -186,7 +186,7 @@ int tpm2_pcr_extend(struct tpm_chip *chip, u32 pcr_idx,
 			return rc;
 		tpm_buf_append_hmac_session(chip, 0, NULL, 0);
 	} else {
-		tpm_buf_append_handle(buf, pcr_idx);
+		tpm_buf_append_u32(buf, pcr_idx);
 		tpm_buf_append_auth(chip, NULL, 0);
 	}
 
diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index 714bd40f2c1a..7fc3e0f176b8 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -244,7 +244,7 @@ int tpm_buf_append_name(struct tpm_chip *chip, u32 handle, u8 *name,
 #endif
 
 	if (!tpm2_chip_auth(chip)) {
-		tpm_buf_append_handle(buf, handle);
+		tpm_buf_append_u32(buf, handle);
 		return 0;
 	}
 
@@ -282,14 +282,37 @@ void tpm_buf_append_auth(struct tpm_chip *chip, u8 *passphrase,
 			 int passphrase_len)
 {
 	struct tpm_buf *buf = tpm_chip_buf(chip);
-	/* offset tells us where the sessions area begins */
-	int offset = buf->handles * 4 + TPM_HEADER_SIZE;
+	const struct tpm_header *head = (const void *)buf->data;
+	u32 cc = be32_to_cpu(head->ordinal);
 	u32 len = 9 + passphrase_len;
+	size_t offset;
+	int i;
+
+	i = tpm2_find_cc(chip, cc);
+	if (i < 0) {
+		dev_err(&chip->dev, "command 0x%08x not found\n", cc);
+		buf->flags |= TPM_BUF_INVALID;
+		return;
+	}
+
+	/* The sessions area begins after the command handles. */
+	offset = TPM_HEADER_SIZE + sizeof(u32) * tpm2_cmd_handles(chip->cc_attrs_tbl[i]);
 
 	if (tpm_buf_length(buf) != offset) {
-		/* not the first session so update the existing length */
-		len += get_unaligned_be32(&buf->data[offset]);
-		put_unaligned_be32(len, &buf->data[offset]);
+		u32 size;
+
+		/* The TPM supplies the handle count, not the caller. */
+		if (offset + sizeof(size) > buf->length) {
+			buf->flags |= TPM_BUF_INVALID;
+			return;
+		}
+
+		size = get_unaligned_be32(&buf->data[offset]);
+		if (size < 9 || size != buf->length - offset - sizeof(size)) {
+			buf->flags |= TPM_BUF_INVALID;
+			return;
+		}
+		put_unaligned_be32(size + len, &buf->data[offset]);
 	} else {
 		tpm_buf_append_u32(buf, len);
 	}
@@ -600,7 +623,7 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip)
 
 	attrs = chip->cc_attrs_tbl[i];
 
-	handles = (attrs >> TPM2_CC_ATTR_CHANDLES) & GENMASK(2, 0);
+	handles = tpm2_cmd_handles(attrs);
 	if (handles > AUTH_MAX_NAMES) {
 		ret = -EIO;
 		goto err;
diff --git a/include/linux/tpm_buf.h b/include/linux/tpm_buf.h
index 57d770887b05..5f386968630f 100644
--- a/include/linux/tpm_buf.h
+++ b/include/linux/tpm_buf.h
@@ -36,11 +36,10 @@ enum tpm_buf_flags {
  * A buffer for constructing and parsing TPM commands and responses.
  */
 struct tpm_buf {
-	u8 flags;
-	u8 handles;
+	u16 flags;
 	u16 length;
 	u16 capacity;
-	u8 data[TPM_BUFSIZE - 2 * sizeof(u8) - 2 * sizeof(u16)];
+	u8 data[TPM_BUFSIZE - 3 * sizeof(u16)];
 } __aligned(4);
 
 static_assert(sizeof(struct tpm_buf) == TPM_BUFSIZE);
@@ -57,6 +56,5 @@ void tpm_buf_append_u32(struct tpm_buf *buf, const u32 value);
 u8 tpm_buf_read_u8(struct tpm_buf *buf, off_t *offset);
 u16 tpm_buf_read_u16(struct tpm_buf *buf, off_t *offset);
 u32 tpm_buf_read_u32(struct tpm_buf *buf, off_t *offset);
-void tpm_buf_append_handle(struct tpm_buf *buf, u32 handle);
 
 #endif
diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index b7df2cad983a..564749028eda 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -533,7 +533,7 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 			tpm_buf_append_hmac_session(chip, TPM2_SA_ENCRYPT,
 						    NULL, 0);
 		} else  {
-			offset = buf->handles * 4 + TPM_HEADER_SIZE;
+			offset = TPM_HEADER_SIZE + sizeof(blob_handle);
 			head = (struct tpm_header *)buf->data;
 			if (tpm_buf_length(buf) == offset)
 				head->tag = cpu_to_be16(TPM2_ST_NO_SESSIONS);
-- 
2.47.3


