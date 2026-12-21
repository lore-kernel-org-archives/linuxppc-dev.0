Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20308606A688
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 07:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i6vgs1UT
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jt9B10fDXz3c4h;
	Mon, 21 Dec 2026 18:39:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797838745;
	cv=none; b=bwQFcGhUur3Fm3/zHaYaBkP+gVMmS8ZsmzmKQzCPjPukQtDjYE/PufdUyxqCsWtFjjrWiwOFkbgz73X6m1Ajulwk4mlgyHnnKPd9l6x3jGiH9Q9D4zPWEqNZ9kNgXB34iXD3nGUymDbYc0UsyOCigXK+zCnBlI0R6x53WbEIXStzSEFB9OnMBCLeLmiCHWWUPZcyHA4uJgOO/4J+8P2oBDsswTNZCrgFS/nysZnDTGkzYgfS7xXLvSnayf5DlKAwGInR4+nMCjUyo58rVHZlS2RyfOFc0VmrDTmS+MjsX9vaiN8y9PvkKG2saKzLSAwo0mdeTQFWuSQEmTugAjz0kA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797838745; c=relaxed/relaxed;
	bh=e9GNNbZjRKD3JSNOiCBwLt3ng9kGbKyt0pmJ+zMdms8=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=T9+yW1wYP7GLMWXIHLrceRGqEPVgGsdU/o4quJJKvQ1VDgL6GdqEaCoMAbrK6z7yne0XGw+z3fZRrCYHKjCEY8zmOwLNLhM2vB9WfXbmneyn7nSnL3TYV61lL6Cn7Q/FzevHe6VEzTQSXphiIBcPVBuTu6XN5oDP/sBGHaINinCDmKwnwo2u+2VM5iAepQxh8WN1J5UFH08LZ7ORSgskHrZNBzZrPW0QSCTkF79WUjlM603s7pdsS5zbkEIHM9OhcCR07pe3Eubf6d6cxPTg+11yZzGG9XzZkrDKY/RiPyQulg2M5okBO7zIOteugSqcvCmHLAZyPItoEhgHkaJ5Vw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i6vgs1UT; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i6vgs1UT;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jt9B02J2qz2yb9
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 18:39:04 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 71F04618C3;
	Mon, 21 Dec 2026 07:39:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B0F091F000DA;
	Mon, 21 Dec 2026 07:39:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838742;
	bh=e9GNNbZjRKD3JSNOiCBwLt3ng9kGbKyt0pmJ+zMdms8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i6vgs1UTF00jBFf82B/1qrSIpWQd68ADPlWfdMfJCHf+x8+Res+bRjTxglCjXroRl
	 XrqwOPlB1uZfqTxvV6721f4EnINEm4LwIEwvODU+MevLdZasLLPXhhq/tWssMvoJJJ
	 x+xCiLZHRK7IKU0TAeg00I+wZMqWaZqDem2+oOP1Kb6D3g50lWo43UkYW0bD0YIf2d
	 59vc69GWKelgyUTMNRNrDNW2X5JdYNJPY45Wy4SfTbJ7KECD/0EKZIDsPhxZfyL1DV
	 9AuhlgQJSsmiOwZNnDI0rKntM5T+b8AM6h3TK+hHb5By8NCKCwYnflLVr8BsIWQGxP
	 4aGmVkKjVgBbA==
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
Subject: [PATCH v4 04/17] tpm: Copy only modified data in tpm2_save_space()
Date: Mon, 21 Dec 2026 09:38:27 +0200
Message-ID: <20261221073841.3407880-5-jarkko@kernel.org>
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

Even a single live context costs two 16 KiB buffer copies in each
direction. Load directly from the per-file buffers. After saving both
objects and sessions, copy back only the bytes written to the workspace.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm.h        |  6 +--
 drivers/char/tpm/tpm2-space.c | 98 ++++++++++++++++-------------------
 2 files changed, 47 insertions(+), 57 deletions(-)

diff --git a/drivers/char/tpm/tpm.h b/drivers/char/tpm/tpm.h
index 2e74efbc652e..15e8da519a3f 100644
--- a/drivers/char/tpm/tpm.h
+++ b/drivers/char/tpm/tpm.h
@@ -133,15 +133,15 @@ static inline unsigned int tpm2_cmd_handles(u32 attrs)
 int tpm2_init_space(struct tpm_space *space, unsigned int buf_size);
 void tpm2_del_space(struct tpm_chip *chip, struct tpm_space *space);
 void tpm2_flush_space(struct tpm_chip *chip);
-int tpm2_prepare_space(struct tpm_chip *chip, struct tpm_space *space, u8 *cmd,
-		       size_t cmdsiz);
+int tpm2_prepare_space(struct tpm_chip *chip, const struct tpm_space *space,
+		       u8 *cmd, size_t cmdsiz);
 int tpm2_commit_space(struct tpm_chip *chip, struct tpm_space *space, void *buf,
 		      size_t *bufsiz);
 int tpm_devs_add(struct tpm_chip *chip);
 void tpm_devs_remove(struct tpm_chip *chip);
 int tpm2_save_context(struct tpm_chip *chip, u32 handle, u8 *buf,
 		      unsigned int buf_size, unsigned int *offset);
-int tpm2_load_context(struct tpm_chip *chip, u8 *buf,
+int tpm2_load_context(struct tpm_chip *chip, const u8 *buf,
 		      unsigned int *offset, u32 *handle);
 
 void tpm_bios_log_setup(struct tpm_chip *chip);
diff --git a/drivers/char/tpm/tpm2-space.c b/drivers/char/tpm/tpm2-space.c
index 9a9f6cb9767f..d9e92e371c8a 100644
--- a/drivers/char/tpm/tpm2-space.c
+++ b/drivers/char/tpm/tpm2-space.c
@@ -55,10 +55,10 @@ void tpm2_del_space(struct tpm_chip *chip, struct tpm_space *space)
 	kfree(space->session_buf);
 }
 
-int tpm2_load_context(struct tpm_chip *chip, u8 *buf,
+int tpm2_load_context(struct tpm_chip *chip, const u8 *buf,
 		      unsigned int *offset, u32 *handle)
 {
-	struct tpm2_context *ctx;
+	const struct tpm2_context *ctx;
 	unsigned int body_size;
 	int rc;
 
@@ -69,7 +69,7 @@ int tpm2_load_context(struct tpm_chip *chip, u8 *buf,
 	tpm_buf_init(tbuf, TPM_BUFSIZE);
 	tpm_buf_reset(tbuf, TPM2_ST_NO_SESSIONS, TPM2_CC_CONTEXT_LOAD);
 
-	ctx = (struct tpm2_context *)&buf[*offset];
+	ctx = (const struct tpm2_context *)&buf[*offset];
 	body_size = sizeof(*ctx) + be16_to_cpu(ctx->blob_size);
 	tpm_buf_append(tbuf, &buf[*offset], body_size);
 
@@ -149,9 +149,6 @@ void tpm2_flush_space(struct tpm_chip *chip)
 	struct tpm_space *space = &chip->work_space;
 	int i;
 
-	if (!space)
-		return;
-
 	for (i = 0; i < ARRAY_SIZE(space->context_tbl); i++)
 		if (space->context_tbl[i] && ~space->context_tbl[i])
 			tpm2_flush_context(chip, space->context_tbl[i]);
@@ -159,7 +156,7 @@ void tpm2_flush_space(struct tpm_chip *chip)
 	tpm2_flush_sessions(chip, space);
 }
 
-static int tpm2_load_space(struct tpm_chip *chip)
+static int tpm2_load_space(struct tpm_chip *chip, const struct tpm_space *src)
 {
 	struct tpm_space *space = &chip->work_space;
 	unsigned int offset;
@@ -176,7 +173,7 @@ static int tpm2_load_space(struct tpm_chip *chip)
 			return -EFAULT;
 		}
 
-		rc = tpm2_load_context(chip, space->context_buf, &offset,
+		rc = tpm2_load_context(chip, src->context_buf, &offset,
 				       &space->context_tbl[i]);
 		if (rc)
 			return rc;
@@ -188,8 +185,7 @@ static int tpm2_load_space(struct tpm_chip *chip)
 		if (!space->session_tbl[i])
 			continue;
 
-		rc = tpm2_load_context(chip, space->session_buf,
-				       &offset, &handle);
+		rc = tpm2_load_context(chip, src->session_buf, &offset, &handle);
 		if (rc == -ENOENT) {
 			space->session_tbl[i] = 0;
 			continue;
@@ -266,8 +262,8 @@ static int tpm_find_and_validate_cc(struct tpm_chip *chip, const void *cmd,
 	return 0;
 }
 
-int tpm2_prepare_space(struct tpm_chip *chip, struct tpm_space *space, u8 *cmd,
-		       size_t cmdsiz)
+int tpm2_prepare_space(struct tpm_chip *chip, const struct tpm_space *space,
+		       u8 *cmd, size_t cmdsiz)
 {
 	u32 attrs;
 	int rc;
@@ -279,29 +275,25 @@ int tpm2_prepare_space(struct tpm_chip *chip, struct tpm_space *space, u8 *cmd,
 	if (rc)
 		return rc;
 
-	memcpy(&chip->work_space.context_tbl, &space->context_tbl,
+	memcpy(chip->work_space.context_tbl, space->context_tbl,
 	       sizeof(space->context_tbl));
-	memcpy(&chip->work_space.session_tbl, &space->session_tbl,
+	memcpy(chip->work_space.session_tbl, space->session_tbl,
 	       sizeof(space->session_tbl));
-	memcpy(chip->work_space.context_buf, space->context_buf,
-	       space->buf_size);
-	memcpy(chip->work_space.session_buf, space->session_buf,
-	       space->buf_size);
 
-	rc = tpm2_load_space(chip);
-	if (rc) {
-		tpm2_flush_space(chip);
-		return rc;
-	}
+	rc = tpm2_load_space(chip, space);
+	if (rc)
+		goto err_flush;
 
 	rc = tpm2_map_command(chip, attrs, cmd);
-	if (rc) {
-		tpm2_flush_space(chip);
-		return rc;
-	}
+	if (rc)
+		goto err_flush;
 
 	chip->last_cc_attrs = attrs;
 	return 0;
+
+err_flush:
+	tpm2_flush_space(chip);
+	return rc;
 }
 
 static bool tpm2_add_session(struct tpm_chip *chip, u32 handle)
@@ -428,20 +420,21 @@ static int tpm2_map_response_body(struct tpm_chip *chip, u8 *rsp, size_t len)
 	return 0;
 }
 
-static int tpm2_save_space(struct tpm_chip *chip)
+static int tpm2_save_space(struct tpm_chip *chip, struct tpm_space *dst)
 {
 	struct tpm_space *space = &chip->work_space;
-	unsigned int offset;
+	unsigned int context_size = 0;
+	unsigned int session_size = 0;
 	int i;
 	int rc;
 
-	for (i = 0, offset = 0; i < ARRAY_SIZE(space->context_tbl); i++) {
+	for (i = 0; i < ARRAY_SIZE(space->context_tbl); i++) {
 		if (!(space->context_tbl[i] && ~space->context_tbl[i]))
 			continue;
 
 		rc = tpm2_save_context(chip, space->context_tbl[i],
 				       space->context_buf, space->buf_size,
-				       &offset);
+				       &context_size);
 		if (rc == -ENOENT) {
 			space->context_tbl[i] = 0;
 			continue;
@@ -452,62 +445,59 @@ static int tpm2_save_space(struct tpm_chip *chip)
 		space->context_tbl[i] = ~0;
 	}
 
-	for (i = 0, offset = 0; i < ARRAY_SIZE(space->session_tbl); i++) {
+	for (i = 0; i < ARRAY_SIZE(space->session_tbl); i++) {
 		if (!space->session_tbl[i])
 			continue;
 
 		rc = tpm2_save_context(chip, space->session_tbl[i],
 				       space->session_buf, space->buf_size,
-				       &offset);
+				       &session_size);
 		if (rc == -ENOENT)
 			space->session_tbl[i] = 0;
 		else if (rc)
 			return rc;
 	}
 
+	if (context_size)
+		memcpy(dst->context_buf, space->context_buf, context_size);
+	if (session_size)
+		memcpy(dst->session_buf, space->session_buf, session_size);
+
 	return 0;
 }
 
 int tpm2_commit_space(struct tpm_chip *chip, struct tpm_space *space,
 		      void *buf, size_t *bufsiz)
 {
-	struct tpm_header *header = buf;
+	const struct tpm_header *header = buf;
 	int rc;
 
 	if (!space)
 		return 0;
 
 	rc = tpm2_map_response_header(chip, buf);
-	if (rc) {
-		tpm2_flush_space(chip);
-		goto out;
-	}
+	if (rc)
+		goto err_flush;
 
 	rc = tpm2_map_response_body(chip, buf, *bufsiz);
-	if (rc) {
-		tpm2_flush_space(chip);
-		goto out;
-	}
+	if (rc)
+		goto err_flush;
 
-	rc = tpm2_save_space(chip);
-	if (rc) {
-		tpm2_flush_space(chip);
-		goto out;
-	}
+	rc = tpm2_save_space(chip, space);
+	if (rc)
+		goto err_flush;
 
 	*bufsiz = be32_to_cpu(header->length);
 
-	memcpy(&space->context_tbl, &chip->work_space.context_tbl,
+	memcpy(space->context_tbl, chip->work_space.context_tbl,
 	       sizeof(space->context_tbl));
-	memcpy(&space->session_tbl, &chip->work_space.session_tbl,
+	memcpy(space->session_tbl, chip->work_space.session_tbl,
 	       sizeof(space->session_tbl));
-	memcpy(space->context_buf, chip->work_space.context_buf,
-	       space->buf_size);
-	memcpy(space->session_buf, chip->work_space.session_buf,
-	       space->buf_size);
 
 	return 0;
-out:
+
+err_flush:
+	tpm2_flush_space(chip);
 	dev_err(&chip->dev, "%s: error %d\n", __func__, rc);
 	return rc;
 }
-- 
2.47.3


