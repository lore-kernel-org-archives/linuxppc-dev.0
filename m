Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDE66606A33F
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 01:12:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fzoT0sz6
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsNdC35Lnz3bcr;
	Sun, 20 Dec 2026 12:11:27 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797729087;
	cv=none; b=EzNwAYncY+Mp7KhGk8+J42fBe9ZptsTzIdNSX7PC+GI22+qZ+hAhECLVdfuvr+hkXqq3/rLp0ozYOLLUqBoo0LDFrYlMT0j4RpiWu0wu7WDA/WfYXK2cdbdFDfraJx8V0+tS3V8P2MaGrICwVMcBdko+k9riml9sW82Zzc1OYeZaLInFRY4RrYIj3TM/7ReNg8wwgklv/93UOTtzhHJLNZlhcJaIUs7trV6uoj4woNRIXdoYUy2ZBkd4cADayBAd6YgAunEr1CFfc9LLRWblzA1qgwA8V1DcFOX7QJQczl2iX3bDe1ss81wg2PJ2ghPsY0A8aX1ptHt/q2uCUIrYcA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797729087; c=relaxed/relaxed;
	bh=wf22quikJ6urU8bIGCKTeVJQ3BjsI/yPvgVH48z/cDE=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=EOiEG8LxgXFfwab/mOKLs7YP3gTZl7s6ulvxcR9jpfqTb6PDFuwXnPDZr7AnyLoZbv55lwa5InRM3tWwR6hRe1x3FCBCvv0lL84jTDh8XhJS0KK+gJ+YvTO/C+hdI8z/0aoTQUzDtyaaGVc8WgZbuHxYo9SUSYTyTb4KTwLNJ/l8gQIVaVM+tQWK/7MrigoIRU/tL3wQg+0VoIHKcppbwapPfs7bL7e/vT4ObK1LM6jRLIP8hqqrxYxy2Ib+glCHJp0xsRgU03IAg2uTcmfT2OUL7NbsEle63m2GYU0sHKUu7NORNj5281k+fzlO097NxEW+VqTT0HnLKWkXwE5Czg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fzoT0sz6; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fzoT0sz6;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jsNdB4yq2z3cDt
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 12:11:26 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 35A1140538;
	Sun, 20 Dec 2026 01:11:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 84A831F000E7;
	Sun, 20 Dec 2026 01:11:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729085;
	bh=wf22quikJ6urU8bIGCKTeVJQ3BjsI/yPvgVH48z/cDE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fzoT0sz6oYU3PNzD9Hs4lVvQMS9qLODmSb3s7vkwMxzAs9JkzrLm23suP8YANgWEL
	 X13zJLMfFQ2c8kw+ebMO1EC/wetd/jf43mHCvMm2FoOpUln7t3I91kPkmIpnQpNjgd
	 MOC+bGPfpga3Zdn1MxqiswsfEr3qpH8M9ToNhV3ctloiDXHXQw3TSaDZXFi+BoBYtN
	 qA/f9BKgxlqF5v2YSlJxF7uxmMrTOVjIpJZOQHiOW9ABW5Di0dK/wfHP4S04KQH/7H
	 ZBoPI6yQctYb94JMweQiWot+pfeVZVjcf9bDZeYH8tmeDNbGrnEbeBFYNH3IrKLSrm
	 aIzyLCkO4he+g==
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
Subject: [PATCH 10/25] tpm: Copy only modified data in tpm2_save_space()
Date: Sun, 20 Dec 2026 03:10:21 +0200
Message-ID: <20261220011037.1461168-11-jarkko@kernel.org>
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

Even a single live context costs two 16 KiB buffer copies in each
direction. Load directly from the per-file buffers. After saving both
objects and sessions, copy back only the bytes written to the workspace.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm.h        |  6 +--
 drivers/char/tpm/tpm2-space.c | 95 ++++++++++++++++-------------------
 2 files changed, 47 insertions(+), 54 deletions(-)

diff --git a/drivers/char/tpm/tpm.h b/drivers/char/tpm/tpm.h
index 212ca2410c93..6bc996fe42ca 100644
--- a/drivers/char/tpm/tpm.h
+++ b/drivers/char/tpm/tpm.h
@@ -127,15 +127,15 @@ int tpm2_find_cc(struct tpm_chip *chip, u32 cc);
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
index a3e893e85462..d52bfc480a8a 100644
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
 
@@ -158,7 +158,7 @@ void tpm2_flush_space(struct tpm_chip *chip)
 	tpm2_flush_sessions(chip, space);
 }
 
-static int tpm2_load_space(struct tpm_chip *chip)
+static int tpm2_load_space(struct tpm_chip *chip, const struct tpm_space *src)
 {
 	struct tpm_space *space = &chip->work_space;
 	unsigned int offset;
@@ -175,7 +175,7 @@ static int tpm2_load_space(struct tpm_chip *chip)
 			return -EFAULT;
 		}
 
-		rc = tpm2_load_context(chip, space->context_buf, &offset,
+		rc = tpm2_load_context(chip, src->context_buf, &offset,
 				       &space->context_tbl[i]);
 		if (rc)
 			return rc;
@@ -187,8 +187,7 @@ static int tpm2_load_space(struct tpm_chip *chip)
 		if (!space->session_tbl[i])
 			continue;
 
-		rc = tpm2_load_context(chip, space->session_buf,
-				       &offset, &handle);
+		rc = tpm2_load_context(chip, src->session_buf, &offset, &handle);
 		if (rc == -ENOENT) {
 			/* load failed, just forget session */
 			space->session_tbl[i] = 0;
@@ -273,8 +272,8 @@ static int tpm_find_and_validate_cc(struct tpm_chip *chip, const void *cmd,
 	return 0;
 }
 
-int tpm2_prepare_space(struct tpm_chip *chip, struct tpm_space *space, u8 *cmd,
-		       size_t cmdsiz)
+int tpm2_prepare_space(struct tpm_chip *chip, const struct tpm_space *space,
+		       u8 *cmd, size_t cmdsiz)
 {
 	u32 attrs;
 	int rc;
@@ -286,29 +285,25 @@ int tpm2_prepare_space(struct tpm_chip *chip, struct tpm_space *space, u8 *cmd,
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
@@ -456,20 +451,21 @@ static int tpm2_map_response_body(struct tpm_chip *chip, u8 *rsp, size_t len)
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
@@ -480,13 +476,13 @@ static int tpm2_save_space(struct tpm_chip *chip)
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
 		if (rc == -ENOENT) {
 			/* handle error saving session, just forget it */
 			space->session_tbl[i] = 0;
@@ -496,49 +492,46 @@ static int tpm2_save_space(struct tpm_chip *chip)
 		}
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


