Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72CB3606A32F
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 01:13:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VSUHiK9v
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsNdt3C80z3bsY;
	Sun, 20 Dec 2026 12:12:02 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797729122;
	cv=none; b=gTli9RF1u3vrT1OttYk9Yzjs+808Tmlgpung8TdWHJFR+V1cm4OJzJwQ0EmroETIxjZTkZ768nSPL6fzt3K7ZIB6xP3g6OYRzF7kN4/OPlNorkxprjOP+H7VXCWtZosm0szIymCoDxRN41UWJusZ5fxwQUrUxtZpMsneqPvwhT5dV2vAsIOH38xttkeeDmDfCgQ6x4rJQmAqtnv2jeZvtX2MwAxuF2maWUtCXcosUbFMeVlsptsm0CO5MEExSvtdhVL7B3JmKY3t3Hw5UmGjcac1dJorkUvwak/AvV4E2ZGxYSLHx3mQKPwcJY1t3//Ecygss1rzUha9S5Jtuyn71A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797729122; c=relaxed/relaxed;
	bh=VwzSmNg85gkrBwZnFhxgZrv+o79Xkiik2GO5vV3A6Sw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=CMh/UsbjZEPHTDESisWhciv6jS9NgDwaYT8QSv7fGFA0V4ZTab1tiA2SMKRssmoPX43KiOoimKFVvkP1vuiqY1GnT9dLkS8Hgu/5WK5T4VynQw1osbI102CFpaNP1s8fV1kzPO5mS5UhEMRu2USZp8vegDXfOxTZl3I4G3VHOmYr/8pRbPCVessN4ry9Yi+k9AZ5dA4pcfh2GCkSnDOca/6w/NNrpsMqO75gCSySJ0qEfCzl4isZkrPwJj+BG5jdOpuu0QebSnTgmRO+BjX+vIso0ekAYA05LX58v0eEmllSRci3Tiaat6zl27A4+tL2hcmRFSGXQEz+rQ7f1us7Bg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VSUHiK9v; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VSUHiK9v;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jsNds4gkNz3bsT
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 12:12:01 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 916D461518;
	Sun, 20 Dec 2026 01:11:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B250E1F000DA;
	Sun, 20 Dec 2026 01:11:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729119;
	bh=VwzSmNg85gkrBwZnFhxgZrv+o79Xkiik2GO5vV3A6Sw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VSUHiK9vwNdgt6PprsjLWQT3Ik7IsYJ88vJe89Pzwu2tvaqgwcudiZTGC39VUQeoX
	 Ck2Ncu/1YFaLOIwW2dVzaiB45ehSGHBS650zMPcyDUvSxq+J7h/19sUuDFcO0q6DXn
	 fCtNNlxICb5fV5uEV2997J+RfYoIsE9YTmr9hnvnFI2srUTiNFTJYIsc8yphV6k/WT
	 O2BzoLg93o+yA1kivcNti2V98uGj8cwFdjc+CplcaYHX3grNapKnhq7hPZ1DlZR0U2
	 171xTHsvdQE7gEm6TUK3HQhtCHzmv5TkEppM+9UMpuyqhlQowC5ttWpBAyknu3Tvek
	 qAuxK++ineJPA==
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
Subject: [PATCH 19/25] tpm-buf: Remove buf->handles
Date: Sun, 20 Dec 2026 03:10:30 +0200
Message-ID: <20261220011037.1461168-20-jarkko@kernel.org>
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

chip->cc_attrs_tbl provides the number of handles for TPM2 commands, making
the cached copy at buf->handles redundant.

Use the table, and acquire the count by masking with TPM2_CC_ATTR_CHANDLES,
instead of using buf->handles.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm-buf.c                | 18 ------------------
 drivers/char/tpm/tpm.h                    |  6 ++++++
 drivers/char/tpm/tpm2-cmd.c               |  2 +-
 drivers/char/tpm/tpm2-sessions.c          | 20 ++++++++++++++++----
 drivers/char/tpm/tpm2-space.c             |  9 ++++-----
 include/linux/tpm_buf.h                   |  6 ++----
 security/keys/trusted-keys/trusted_tpm2.c |  2 +-
 7 files changed, 30 insertions(+), 33 deletions(-)

diff --git a/drivers/char/tpm/tpm-buf.c b/drivers/char/tpm/tpm-buf.c
index 5e9c5152349c..926aafe4e46d 100644
--- a/drivers/char/tpm/tpm-buf.c
+++ b/drivers/char/tpm/tpm-buf.c
@@ -18,7 +18,6 @@ static void __tpm_buf_reset(struct tpm_buf *buf, u16 tag, u32 ordinal)
 
 	buf->flags = 0;
 	buf->length = sizeof(*head);
-	buf->handles = 0;
 	head->tag = cpu_to_be16(tag);
 	head->length = cpu_to_be32(sizeof(*head));
 	head->ordinal = cpu_to_be32(ordinal);
@@ -108,23 +107,6 @@ void tpm_buf_append_u32(struct tpm_buf *buf, const u32 value)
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
diff --git a/drivers/char/tpm/tpm.h b/drivers/char/tpm/tpm.h
index 29affad08686..80581b23c18c 100644
--- a/drivers/char/tpm/tpm.h
+++ b/drivers/char/tpm/tpm.h
@@ -123,6 +123,12 @@ void tpm2_shutdown(struct tpm_chip *chip, u16 shutdown_type);
 unsigned long tpm2_calc_ordinal_duration(u32 ordinal);
 int tpm2_probe(struct tpm_chip *chip);
 int tpm2_find_cc(struct tpm_chip *chip, u32 cc);
+
+static inline unsigned int tpm2_cmd_handles(u32 attrs)
+{
+	return (attrs >> TPM2_CC_ATTR_CHANDLES) & GENMASK(2, 0);
+}
+
 int tpm2_space_init(struct tpm_space *space);
 void tpm2_space_free(struct tpm_space *space);
 void tpm2_space_flush(struct tpm_chip *chip, const struct tpm_space *space);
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
index 0ccf7bb7497c..5c73ba4f0d62 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -244,7 +244,7 @@ int tpm_buf_append_name(struct tpm_chip *chip, u32 handle, u8 *name,
 #endif
 
 	if (!tpm2_chip_auth(chip)) {
-		tpm_buf_append_handle(buf, handle);
+		tpm_buf_append_u32(buf, handle);
 		return 0;
 	}
 
@@ -282,9 +282,21 @@ void tpm_buf_append_auth(struct tpm_chip *chip, u8 *passphrase,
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
 		/* not the first session so update the existing length */
@@ -600,7 +612,7 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip)
 
 	attrs = chip->cc_attrs_tbl[i];
 
-	handles = (attrs >> TPM2_CC_ATTR_CHANDLES) & GENMASK(2, 0);
+	handles = tpm2_cmd_handles(attrs);
 	if (handles > AUTH_MAX_NAMES) {
 		ret = -EIO;
 		goto err;
diff --git a/drivers/char/tpm/tpm2-space.c b/drivers/char/tpm/tpm2-space.c
index 4ad6ae69c413..8b69002c0fcb 100644
--- a/drivers/char/tpm/tpm2-space.c
+++ b/drivers/char/tpm/tpm2-space.c
@@ -209,7 +209,7 @@ static int tpm2_map_command(struct tpm_chip *chip, u32 attrs, u8 *cmd)
 	__be32 *handle;
 	int i;
 
-	nr_handles = (attrs >> TPM2_CC_ATTR_CHANDLES) & GENMASK(2, 0);
+	nr_handles = tpm2_cmd_handles(attrs);
 
 	handle = (__be32 *)&cmd[TPM_HEADER_SIZE];
 	for (i = 0; i < nr_handles; i++, handle++) {
@@ -226,7 +226,7 @@ static int tpm_find_and_validate_cc(struct tpm_chip *chip, const void *cmd,
 				    size_t len, u32 *cc_attrs)
 {
 	const struct tpm_header *header = cmd;
-	unsigned int nr_handles;
+	size_t handle_bytes;
 	u32 cc, attrs;
 	int i;
 
@@ -242,9 +242,8 @@ static int tpm_find_and_validate_cc(struct tpm_chip *chip, const void *cmd,
 	}
 
 	attrs = chip->cc_attrs_tbl[i];
-	nr_handles =
-		4 * ((attrs >> TPM2_CC_ATTR_CHANDLES) & GENMASK(2, 0));
-	if (len < TPM_HEADER_SIZE + 4 * nr_handles) {
+	handle_bytes = sizeof(u32) * tpm2_cmd_handles(attrs);
+	if (len < TPM_HEADER_SIZE + 4 * handle_bytes) {
 		dev_dbg(&chip->dev, "%s: insufficient command length %zu",
 			__func__, len);
 		return -EINVAL;
diff --git a/include/linux/tpm_buf.h b/include/linux/tpm_buf.h
index 04bfde893173..89733bb7cfff 100644
--- a/include/linux/tpm_buf.h
+++ b/include/linux/tpm_buf.h
@@ -35,10 +35,9 @@ enum tpm_buf_flags {
  * A buffer for constructing and parsing TPM commands and responses.
  */
 struct tpm_buf {
-	u8 flags;
-	u8 handles;
+	u16 flags;
 	u16 length;
-	u8 data[TPM_BUFSIZE - 2 * sizeof(u8) - sizeof(u16)];
+	u8 data[TPM_BUFSIZE - 2 * sizeof(u16)];
 };
 
 static_assert(sizeof(struct tpm_buf) == TPM_BUFSIZE);
@@ -53,6 +52,5 @@ void tpm_buf_append_u32(struct tpm_buf *buf, const u32 value);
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


