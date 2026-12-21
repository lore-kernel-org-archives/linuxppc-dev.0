Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF3B7606A33A
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 06:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOSn/f+g
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jt88d1ktSz2yfN;
	Mon, 21 Dec 2026 17:52:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797835969;
	cv=none; b=EN8s+5Cez2GAcMlFPkVottomPkx3NNtGMtmojuSWAMhdYFAPVW7YH8rSAv0/K6hdk3dxom3U6LTLj0yUY+riSjERZoxIBZAMjtPyEXSUimsijF2jonmMeKpWeU9x8krsM0S9eDMp4KZp3rjqNmf2nC1VdTR6mJfqBr99R20UAby2PCGTHzxBPBUfrG8WTGp8GNfop51YUgsibAvt4eId2zzNGaxgVBYfrR7asT/RkGHRcZ7tqff/GxOM+MtIM0S9wSAn23GcGEV0WKKUK9O9UGaPy4LhV4sW9Uv4d2oxVLlqW9rktpHzgqK7/CfenOEq5jWNusUh65FiCVyZMUUtwA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797835969; c=relaxed/relaxed;
	bh=EErfe2ogPSbNaD+yzvmGjwqISao4C4fqd682nfJeJtw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=ZeslIbSF052ECdHnk6rlW/Xm9kfBOLhcjLDo8WM72Pkjwr5bCqqqNJO0x6QYPqKNXykaB2N2PVZmygR4eIH7O1w2lXo1MgIQh2XvMa4blmK9XRDoHFf5K+24JXG+maTYI+EGy6AQ/dkjTWJzo8zbfY/ceqCGjQIbgM7d7nFR0UT2FFj9uXs3MjfbngncLDMS8at6aMnfzsrMxNy16WQg1SjJkGKbhTCdOHZYZVnSg1EN7ZAZ+2JgypMCk72RbWegdoxrhHMGdknm956aDzE1DFUO1gfoJfUYPSUFWO7Ig9h8kIueHAakYN5E/ld1picLwJ1PmNnhdz6ci3buGJIapA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOSn/f+g; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOSn/f+g;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jt88c46q7z2ybK
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 17:52:48 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 163BA43D9B;
	Mon, 21 Dec 2026 06:52:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 763EC1F000D9;
	Mon, 21 Dec 2026 06:52:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797835967;
	bh=EErfe2ogPSbNaD+yzvmGjwqISao4C4fqd682nfJeJtw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cOSn/f+gULFFboOogBwjnz9QIdHt54Q1Hup9qPPnb3LFqRMIEJoCgZ4i7Fm9YC9yf
	 fkqVdNSqAdMHBRGmYp4kmXBAIlIjaBCoBkHLD8BU2k2m5RAGu7Q8PkqqLzyqZxeax6
	 DRX7a3I9l0eDpMe0zKaJGsy534BCxKBY2nCcqAERZLwilAoFHnZE9mPj5jOysyP5eT
	 6StaQdJzuy4xPceo2Em6fvd7z0/OdcY8t9esQ2XVI+DZ1Kj/gKH2590HHkOw4FI0aS
	 Y0Tvo+ql1kfAv4XdqXiaD91bUdvnXQUFtROg7lUNhFhY5ZVpO8gkIa29VPz6Z4X3+M
	 eBKuNvYm2Gk9w==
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
Subject: [PATCH v3 11/15] tpm-buf: Remove buf->handles
Date: Mon, 21 Dec 2026 08:51:45 +0200
Message-ID: <20261221065150.3010904-12-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221065150.3010904-1-jarkko@kernel.org>
References: <20261221065150.3010904-1-jarkko@kernel.org>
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


