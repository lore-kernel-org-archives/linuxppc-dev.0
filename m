Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4FF2606A31A
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 06:53:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IHPoz38o
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jt88Y3j8rz3cD7;
	Mon, 21 Dec 2026 17:52:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797835965;
	cv=none; b=ODAWxvPQ0je5WdGMwsUZYbTdcwRWkF0OgITXrjecGn0HPd7OjX/tkgOQrRb9z67E9PAZwC0iiDc1EylOyzBbMFF/NKnJT37Hult89p8uUvXlXU1rI/LgY4Sq7nVUY9YZ29k4HKiDmXzNG8eumN9ti+L24f1Gbn4tR3oDervahAocBAqKCC4zC9KRjMasCWn6Y4pstTJTO0+155rh+MGz06psV1c+glW35hgYZEpR9j3rMwbWH+3yGFfnEm/TXz2pXz2vy6rdMYk19eMQb5mTzbbm+5QARSOSitUZR76t/kaQdf/wg260azxy3nVCGU0bfaxSUgWDfJkVFHOqhGUN9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797835965; c=relaxed/relaxed;
	bh=EUBlOXVThSdehYWNElYSMaywnz44m8e7XqkJiJlo3bM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=aE3Us/iN0jCtQo+zktUmkWzgi08d0+nkAnR9VLfZM3j/80P6i9ufKqSb23P7I6603jSiCatu2Wma1nZCm1FnxA36sE0TyIgaFAlH7nwlXz/ovVWNWmntK/HxAgVp+eljyPCJgEH03o4pdgK+hOT9orOHdJh5F7Eyg9MxrcrDFL6cCJaMoxJrT5mrpc2nF+FN9sHphRHFrMdwWSSEs80Z74p2j+IZcFYxIjQG+6rBySrkVYNrDx7PEEVmK9bieev9K7vb9Tbuj8y/cNfSosDT1pMZpELHZQqKB8E3WL8DkVbZi4C6+og52dkV4o6tOU9XrXNIjDc1XzRtWzbltOzuFA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IHPoz38o; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IHPoz38o;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jt88X62D8z3bSK
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 17:52:44 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 5850641F2F;
	Mon, 21 Dec 2026 06:52:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id AA6DD1F000DE;
	Mon, 21 Dec 2026 06:52:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797835963;
	bh=EUBlOXVThSdehYWNElYSMaywnz44m8e7XqkJiJlo3bM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IHPoz38ohYu320uF01yCcCpLsIzMrNgQkDa2/DTPVnWo0jeqb4miIvEhsNKjAj0nP
	 7Z+w4tCcMGg/OEWnkMTSIJZO/sPWb8HNXSgBZhNV/xEuZyPwTcz1RnqKuTKa3z49Gk
	 /MRHupqJhqSzliyhPOnYH6mxXSOGKcpnImwAIDzZFtdARTl7Og383ehBXBGBpCHg21
	 yVblmYRT3O8p9FjBnR+SqCkrLdEGdb54bhDazswaKNvBMl54gC9xInta2Yk09JZ3MK
	 bIwiG0HihczE7+v1tS95VJrBDt46q0Cqk9byP137smhjdZzwFyMcBvxq5P1lpqsvQy
	 YK9PWG/fTR7lg==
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
Subject: [PATCH v3 10/15] tpm-buf: Remove sized buffer support
Date: Mon, 21 Dec 2026 08:51:44 +0200
Message-ID: <20261221065150.3010904-11-jarkko@kernel.org>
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

tpm2_create_primary() was the last user of tpm_buf_init_sized() and
now builds its parameters from a static body. Remove the function, the
TPM_BUF_TPM2B flag and the TPM2B branches in tpm_buf_append() and
tpm_buf_append_handle().

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm-buf.c | 26 ++------------------------
 drivers/char/tpm/tpm.h     |  1 -
 include/linux/tpm_buf.h    |  7 ++-----
 3 files changed, 4 insertions(+), 30 deletions(-)

diff --git a/drivers/char/tpm/tpm-buf.c b/drivers/char/tpm/tpm-buf.c
index 48e2611cf524..47f8e70335ba 100644
--- a/drivers/char/tpm/tpm-buf.c
+++ b/drivers/char/tpm/tpm-buf.c
@@ -38,18 +38,6 @@ void tpm_buf_init(struct tpm_buf *buf, u16 tag, u32 ordinal)
 }
 EXPORT_SYMBOL_GPL(tpm_buf_init);
 
-/**
- * tpm_buf_init_sized() - Initialize a sized buffer
- * @buf:	A &tpm_buf
- */
-void tpm_buf_init_sized(struct tpm_buf *buf)
-{
-	memset(buf, 0, sizeof(*buf));
-	buf->flags = TPM_BUF_TPM2B;
-	buf->length = 2;
-	buf->capacity = sizeof(buf->data);
-}
-
 /**
  * tpm_buf_reset() - Re-initialize a TPM command
  * @buf:	A &tpm_buf
@@ -95,11 +83,7 @@ void tpm_buf_append(struct tpm_buf *buf, const void *new_data, u16 new_length)
 
 	memcpy(&buf->data[buf->length], new_data, new_length);
 	buf->length = total_length;
-
-	if (buf->flags & TPM_BUF_TPM2B)
-		((__be16 *)buf->data)[0] = cpu_to_be16(buf->length - 2);
-	else
-		((struct tpm_header *)buf->data)->length = cpu_to_be32(buf->length);
+	((struct tpm_header *)buf->data)->length = cpu_to_be32(buf->length);
 }
 EXPORT_SYMBOL_GPL(tpm_buf_append);
 
@@ -131,19 +115,13 @@ EXPORT_SYMBOL_GPL(tpm_buf_append_u32);
  * @handle:	a TPM object handle
  *
  * Add a handle to the buffer, and increase the count tracking the number of
- * handles in the command buffer. Works only for command buffers.
+ * handles in the command buffer.
  */
 void tpm_buf_append_handle(struct tpm_buf *buf, u32 handle)
 {
 	if (buf->flags & TPM_BUF_INVALID)
 		return;
 
-	if (buf->flags & TPM_BUF_TPM2B) {
-		WARN(1, "tpm-buf: invalid type: TPM2B\n");
-		buf->flags |= TPM_BUF_INVALID;
-		return;
-	}
-
 	tpm_buf_append_u32(buf, handle);
 	buf->handles++;
 }
diff --git a/drivers/char/tpm/tpm.h b/drivers/char/tpm/tpm.h
index 0c3789d83826..80581b23c18c 100644
--- a/drivers/char/tpm/tpm.h
+++ b/drivers/char/tpm/tpm.h
@@ -59,7 +59,6 @@ extern const struct file_operations tpmrm_fops;
 extern struct idr dev_nums_idr;
 
 ssize_t tpm_transmit(struct tpm_chip *chip, u8 *buf, size_t bufsiz);
-void tpm_buf_init_sized(struct tpm_buf *buf);
 int tpm_get_timeouts(struct tpm_chip *);
 int tpm_auto_startup(struct tpm_chip *chip);
 void tpm_dev_exit(struct tpm_chip *chip);
diff --git a/include/linux/tpm_buf.h b/include/linux/tpm_buf.h
index 9d0ed29570cc..57d770887b05 100644
--- a/include/linux/tpm_buf.h
+++ b/include/linux/tpm_buf.h
@@ -28,15 +28,12 @@
 #include <linux/types.h>
 
 enum tpm_buf_flags {
-	/* TPM2B format: */
-	TPM_BUF_TPM2B		= BIT(0),
 	/* The buffer is in invalid and unusable state: */
-	TPM_BUF_INVALID		= BIT(1),
+	TPM_BUF_INVALID		= BIT(0),
 };
 
 /*
- * A buffer for constructing and parsing TPM commands, responses and sized
- * (TPM2B) buffers.
+ * A buffer for constructing and parsing TPM commands and responses.
  */
 struct tpm_buf {
 	u8 flags;
-- 
2.47.3


