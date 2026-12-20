Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 743BA606A32F
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 01:13:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+k5H4vE
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsNdn5cl3z3cVg;
	Sun, 20 Dec 2026 12:11:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797729117;
	cv=none; b=LmTkgw2zEGZhAlk5dIiTJ31kfLhdEIGQb1Wi3KpU13l5Ukw9bg2HRob1xZmPFrSq5QjgLUri4zhTRZ44SJoUcUHGPk9hm/PF05IXnxhcJSD/Q30mkNIU+ue+EJ63LBl1BdVDPe6X4WYSHgOWnh1KtIa6RlkNmESzOX9LNviy1Xlwwgv7q7DMj4S566tM+SsHecoPUJX6GeRHJQODx3FiNxNBgExl/oQIb2m24pTr8doKib2x/s9DPa8hycESoCJJDjOXIa7sbxZLX7ezdlqaoj7DGL+MuUy6mowB3GSLmZYgOdA8shszWtvPsLfRzZj9LCtE6WY+VxPFrWK6Gx9IHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797729117; c=relaxed/relaxed;
	bh=Sm0ApeGeR2gzgkV6TJXBjpk6FMpz+kr/xVTBixt4TFU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Qwj+eYbCprxVLAb0YcsbwrXQFuD7Z8Uk1eQQm4bkV9WKJqNYjG025UId1VBtn6xXbrZCmovj9zOb/kqXYtSnkIlOcUMF5FJbNv+2ciws2AUT7pUTls7k0jvoaAZBkCkxVT/uoGNzdW4cNUL8/83exBmBKKeaRgUjg+U96Bpt8p4UowK2h4pks4jurkXFIIItKW6i9KqurBW6VZxZ9I1EaVIFIp4bP0adY1rizAR09bzHuUbOuUPZ0r2Sr6VIsKrGeIvVzw913bz1+Z3iXx4l0n6mO4o0aMzV9OlKe3nfQni8+DO9zyuBYa//vfXKK/PCjVfFwEs7a4d5Puv4sSV6yw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+k5H4vE; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+k5H4vE;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jsNdn0pMwz3brm
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 12:11:57 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 97C1344E33;
	Sun, 20 Dec 2026 01:11:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id EE36C1F000DC;
	Sun, 20 Dec 2026 01:11:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729115;
	bh=Sm0ApeGeR2gzgkV6TJXBjpk6FMpz+kr/xVTBixt4TFU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G+k5H4vE2al+by7RHiuNrR1++IvhisD7CNn9lZicR5KqrR64z9+0JN5a/9+EIxEgh
	 LQ2lA8rATa5iGF5XC0+n9LUXUSGAp1oesz00KrkzmD1Zp2FpVFfcJLBQe9jcj/ByfR
	 giLdIAgPFSm9h6Ne7pqC8J20hzX7q35T3N45lqJ5gCKoURfbAI3loEvEQcQn/HsYXz
	 LwBwP6NrBeLhz0vh0UTUOMW1I/Y9ISEOHtreERVxwf+LZoLX5MW5tDpOpWaNeWeWE2
	 0j6pbN7YhVNDHkO5PrzA993DlcKoM4TyEXtbfJrkvMHwtG0wlUFotN/lb6fbiD9Ro0
	 ZXC0snwSK2mRw==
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
Subject: [PATCH 18/25] tpm-buf: Remove sized buffer support
Date: Sun, 20 Dec 2026 03:10:29 +0200
Message-ID: <20261220011037.1461168-19-jarkko@kernel.org>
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

tpm2_create_primary() was the last user of tpm_buf_init_sized() and
now builds its parameters from a static body. Remove the function, the
TPM_BUF_TPM2B flag and the TPM2B branches in tpm_buf_append() and
tpm_buf_append_handle().

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm-buf.c | 25 ++-----------------------
 drivers/char/tpm/tpm.h     |  1 -
 include/linux/tpm_buf.h    |  7 ++-----
 3 files changed, 4 insertions(+), 29 deletions(-)

diff --git a/drivers/char/tpm/tpm-buf.c b/drivers/char/tpm/tpm-buf.c
index 37407aaddc77..5e9c5152349c 100644
--- a/drivers/char/tpm/tpm-buf.c
+++ b/drivers/char/tpm/tpm-buf.c
@@ -37,17 +37,6 @@ void tpm_buf_init(struct tpm_buf *buf, u16 tag, u32 ordinal)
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
-}
-
 /**
  * tpm_buf_reset() - Re-initialize a TPM command
  * @buf:	A &tpm_buf
@@ -93,11 +82,7 @@ void tpm_buf_append(struct tpm_buf *buf, const void *new_data, u16 new_length)
 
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
 
@@ -129,19 +114,13 @@ EXPORT_SYMBOL_GPL(tpm_buf_append_u32);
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
index ca91762c2f41..29affad08686 100644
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
index 459c0bc4b34d..04bfde893173 100644
--- a/include/linux/tpm_buf.h
+++ b/include/linux/tpm_buf.h
@@ -27,15 +27,12 @@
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


