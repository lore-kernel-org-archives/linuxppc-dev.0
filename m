Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C59606A337
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 06:52:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cT/FnX83
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jt88M6jFnz2yf0;
	Mon, 21 Dec 2026 17:52:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797835955;
	cv=none; b=BC+8XoveicmDsCAleDOLl7GMC9IXTV6aIyEYrPIeSLbvOsKY4TuGIMD/ebKQtdsAYbEplm91tQxlye/uNVq0etDVQfsdlAouYoxlrGyF3fQyPdznOH2HN6IVwAEQ1PNkMLuFZQ/UcJdWfbiQPtGFSJHySltVLU5OtViD0/Pj1fIE2QRGEX9SAy9zwrU4hrLftgXUvnai2Mo49qUm4PUvbHzl5vviQ4Pk5NOGCNx5ZBVgmFkkBy96aO3bKlH/wirReXKenxnp/rZ+DXPqCbkUKES6QVpymptEBx22FqUHkTTugIeLHXaD8fLQjMa+7v7u7+MkoZi+/Ip2cVwboVX4Mw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797835955; c=relaxed/relaxed;
	bh=R1mUcaDpFeocOE0IDeZBU/MztvXtsHpiDOohLA5xiLE=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=SBhJAvFvU8h5xIbhpmEaw8BcaSAYoPoEE5A2TOyTJ1rAWGC9z2Q02VJ6qmBQt+llhv5e9UazFYFc/Uk5LbbUqPwicNedybTu5XsZYVuF5GPpQyo5XRLH1z11CpELlSnWUktpuVHXkfZKGwwt3nAwbStA14ZCKJ//uckgGJrKFHEbMOoTr/ftTOULgNE4kyg1QuBicIq2nftwdAQ2vIjtQQm7D4o6Qxu3uqVossNJC8fVNwpX+IzuIxth5XnHVlLU1dY191AZGy0zUel9U9Fak0it9FIHxwWCukVY3lzPovBeohDlqclm5ZnmLJMaAxx7ITC+tkA3GFQzOrEnOCmxsQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cT/FnX83; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cT/FnX83;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jt88K64CDz2ybQ
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 17:52:33 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id C8C88615E2;
	Mon, 21 Dec 2026 06:52:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 90E1E1F000E7;
	Mon, 21 Dec 2026 06:52:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797835951;
	bh=R1mUcaDpFeocOE0IDeZBU/MztvXtsHpiDOohLA5xiLE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cT/FnX83hEmwyAgIG96Cl+sC9Az6urlT7tigQdXTXv5iUJTQxII0w6vaWzlfYjLQu
	 hY782EgT+IDbpogrQA2PtHDCdyJFWODfi2et77I9oSwt4xcxzVbdm34wReUHDBt4oR
	 CNE1i3xcIcg+UDGyGKeLW+rJXUM5V3r3adzqx1i6ZmXH6Uogc1e6YEdyipPucSdequ
	 jL7dBHGi0xO2SBTfWYbP1SgcH/dHv9uROKhqMgIJ9e8wlAgK4utd6mP5Nu3fgcwC/v
	 EuBZcEUdO3XNUU+IGXY36OtH4pj0URxX5p7dorWL50SEEmCZoG0MP/Km60x10kBUWI
	 6nIdk19vadBsw==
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
Subject: [PATCH v3 07/15] tpm: Reuse a per-chip command buffer
Date: Mon, 21 Dec 2026 08:51:41 +0200
Message-ID: <20261221065150.3010904-8-jarkko@kernel.org>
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

An 8 KiB allocation failure can silently skip TPM2_Shutdown or leave a
context loaded. Allocate one buffer per chip, hold chip->tpm_mutex through
response parsing and wipe the buffer before unlocking in tpm_put_ops().
Serialize the ST33ZP24 and TIS resume paths with the same mutex.

Each command replaces the previous reply. For example, collect all PCR
bank IDs from TPM2_GetCapability before the first TPM2_PCR_Read.

Embed struct tpm_buf in struct tpm_chip and keep its size at TPM_BUFSIZE.
Retain the six-byte prefix so that the first handle after the ten-byte
TPM header stays aligned on a four-byte boundary. Set buf->capacity from
sizeof(buf->data) and drop the buffer size arguments.

Build both TPM2_Create areas in place. Pass the chip to tpm_transmit_cmd()
and reserve tpm_buf_reset() for retries and subsequent commands.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/st33zp24/st33zp24.c      |   4 +-
 drivers/char/tpm/tpm-buf.c                | 104 ++-----
 drivers/char/tpm/tpm-chip.c               |   4 +-
 drivers/char/tpm/tpm-interface.c          |  26 +-
 drivers/char/tpm/tpm-sysfs.c              |  45 ++-
 drivers/char/tpm/tpm.h                    |   5 +-
 drivers/char/tpm/tpm1-cmd.c               |  88 ++----
 drivers/char/tpm/tpm2-cmd.c               | 327 ++++++++--------------
 drivers/char/tpm/tpm2-sessions.c          | 105 +++----
 drivers/char/tpm/tpm2-space.c             |  20 +-
 drivers/char/tpm/tpm_tis_core.c           |  17 +-
 drivers/char/tpm/tpm_vtpm_proxy.c         |  17 +-
 include/linux/tpm.h                       |  44 +--
 include/linux/tpm_buf.h                   |  25 +-
 include/linux/tpm_command.h               |   2 +-
 security/keys/trusted-keys/trusted_tpm1.c | 138 ++++-----
 security/keys/trusted-keys/trusted_tpm2.c | 109 +++-----
 17 files changed, 405 insertions(+), 675 deletions(-)

diff --git a/drivers/char/tpm/st33zp24/st33zp24.c b/drivers/char/tpm/st33zp24/st33zp24.c
index 91d1278fe95a..b3f78798a1ec 100644
--- a/drivers/char/tpm/st33zp24/st33zp24.c
+++ b/drivers/char/tpm/st33zp24/st33zp24.c
@@ -574,8 +574,10 @@ int st33zp24_pm_resume(struct device *dev)
 				&tpm_dev->read_queue, false);
 	} else {
 		ret = tpm_pm_resume(dev);
-		if (!ret)
+		if (!ret && !tpm_try_get_ops(chip)) {
 			tpm1_do_selftest(chip);
+			tpm_put_ops(chip);
+		}
 	}
 	return ret;
 }
diff --git a/drivers/char/tpm/tpm-buf.c b/drivers/char/tpm/tpm-buf.c
index 233e81d3f149..48e2611cf524 100644
--- a/drivers/char/tpm/tpm-buf.c
+++ b/drivers/char/tpm/tpm-buf.c
@@ -3,122 +3,72 @@
  * Handling of TPM command and other buffers.
  */
 
-#include <linux/module.h>
-#include <linux/tpm_command.h>
-#include <linux/tpm_buf.h>
+#include "tpm.h"
 
-static void __tpm_buf_size_invariant(struct tpm_buf *buf, u16 buf_size)
-{
-	u32 buf_size_2 = (u32)buf->capacity + (u32)sizeof(*buf);
-
-	if (!buf->capacity) {
-		if (buf_size > TPM_BUFSIZE) {
-			WARN(1, "%s: size overflow: %u\n", __func__, buf_size);
-			buf->flags |= TPM_BUF_INVALID;
-		}
-	} else {
-		if (buf_size != buf_size_2) {
-			WARN(1, "%s: size mismatch: %u != %u\n", __func__,
-			     buf_size, buf_size_2);
-			buf->flags |= TPM_BUF_INVALID;
-		}
-	}
-}
-
-static void __tpm_buf_reset(struct tpm_buf *buf, u16 buf_size, u16 tag,
-			    u32 ordinal)
+static void __tpm_buf_reset(struct tpm_buf *buf, u16 tag, u32 ordinal)
 {
 	struct tpm_header *head = (struct tpm_header *)buf->data;
 
-	__tpm_buf_size_invariant(buf, buf_size);
-
 	if (buf->flags & TPM_BUF_INVALID)
 		return;
 
-	WARN_ON(tag != TPM_TAG_RQU_COMMAND && tag != TPM2_ST_NO_SESSIONS &&
+	WARN_ON(tag != TPM_TAG_RQU_COMMAND && tag != TPM_TAG_RQU_AUTH1_COMMAND &&
+		tag != TPM_TAG_RQU_AUTH2_COMMAND && tag != TPM2_ST_NO_SESSIONS &&
 		tag != TPM2_ST_SESSIONS && tag != 0);
 
 	buf->flags = 0;
 	buf->length = sizeof(*head);
-	buf->capacity = buf_size - sizeof(*buf);
+	buf->capacity = sizeof(buf->data);
 	buf->handles = 0;
 	head->tag = cpu_to_be16(tag);
 	head->length = cpu_to_be32(sizeof(*head));
 	head->ordinal = cpu_to_be32(ordinal);
 }
 
-static void __tpm_buf_reset_sized(struct tpm_buf *buf, u16 buf_size)
-{
-	__tpm_buf_size_invariant(buf, buf_size);
-
-	if (buf->flags & TPM_BUF_INVALID)
-		return;
-
-	buf->flags = TPM_BUF_TPM2B;
-	buf->length = 2;
-	buf->capacity = buf_size - sizeof(*buf);
-	buf->handles = 0;
-	buf->data[0] = 0;
-	buf->data[1] = 0;
-}
-
 /**
  * tpm_buf_init() - Initialize a TPM command
  * @buf:	A &tpm_buf
- * @buf_size:	Size of the buffer.
+ * @tag:	TPM command tag
+ * @ordinal:	A command ordinal
  */
-void tpm_buf_init(struct tpm_buf *buf, u16 buf_size)
+void tpm_buf_init(struct tpm_buf *buf, u16 tag, u32 ordinal)
 {
-	memset(buf, 0, buf_size);
-	__tpm_buf_reset(buf, buf_size, TPM_TAG_RQU_COMMAND, 0);
+	memset(buf, 0, sizeof(*buf));
+	__tpm_buf_reset(buf, tag, ordinal);
 }
 EXPORT_SYMBOL_GPL(tpm_buf_init);
 
 /**
  * tpm_buf_init_sized() - Initialize a sized buffer
  * @buf:	A &tpm_buf
- * @buf_size:	Size of the buffer.
  */
-void tpm_buf_init_sized(struct tpm_buf *buf, u16 buf_size)
+void tpm_buf_init_sized(struct tpm_buf *buf)
 {
-	memset(buf, 0, buf_size);
-	__tpm_buf_reset_sized(buf, buf_size);
+	memset(buf, 0, sizeof(*buf));
+	buf->flags = TPM_BUF_TPM2B;
+	buf->length = 2;
+	buf->capacity = sizeof(buf->data);
 }
-EXPORT_SYMBOL_GPL(tpm_buf_init_sized);
 
 /**
  * tpm_buf_reset() - Re-initialize a TPM command
  * @buf:	A &tpm_buf
- * @tag:	TPM_TAG_RQU_COMMAND, TPM2_ST_NO_SESSIONS or TPM2_ST_SESSIONS
+ * @tag:	TPM command tag
  * @ordinal:	A command ordinal
  */
 void tpm_buf_reset(struct tpm_buf *buf, u16 tag, u32 ordinal)
 {
-	u16 buf_size = buf->capacity + sizeof(*buf);
-
-	__tpm_buf_reset(buf, buf_size, tag, ordinal);
+	__tpm_buf_reset(buf, tag, ordinal);
 }
 EXPORT_SYMBOL_GPL(tpm_buf_reset);
 
-/**
- * tpm_buf_reset_sized() - Re-initialize a sized buffer
- * @buf:	A &tpm_buf
- */
-void tpm_buf_reset_sized(struct tpm_buf *buf)
-{
-	u16 buf_size = buf->capacity + sizeof(*buf);
-
-	__tpm_buf_reset_sized(buf, buf_size);
-}
-EXPORT_SYMBOL_GPL(tpm_buf_reset_sized);
-
 /**
  * tpm_buf_length() - Return the number of bytes consumed by the data
  * @buf:	A &tpm_buf
  *
  * Return: The number of bytes consumed by the buffer
  */
-u16 tpm_buf_length(struct tpm_buf *buf)
+u16 tpm_buf_length(const struct tpm_buf *buf)
 {
 	return buf->length;
 }
@@ -130,21 +80,21 @@ EXPORT_SYMBOL_GPL(tpm_buf_length);
  * @new_data:	A data blob
  * @new_length:	Size of the appended data
  */
-void tpm_buf_append(struct tpm_buf *buf, const u8 *new_data, u16 new_length)
+void tpm_buf_append(struct tpm_buf *buf, const void *new_data, u16 new_length)
 {
-	u32 total_length = (u32)buf->length + (u32)new_length;
+	size_t total_length = buf->length + new_length;
 
 	if (buf->flags & TPM_BUF_INVALID)
 		return;
 
-	if (total_length > (u32)buf->capacity) {
+	if (total_length > buf->capacity) {
 		WARN(1, "tpm_buf: write overflow\n");
 		buf->flags |= TPM_BUF_INVALID;
 		return;
 	}
 
 	memcpy(&buf->data[buf->length], new_data, new_length);
-	buf->length += new_length;
+	buf->length = total_length;
 
 	if (buf->flags & TPM_BUF_TPM2B)
 		((__be16 *)buf->data)[0] = cpu_to_be16(buf->length - 2);
@@ -155,23 +105,23 @@ EXPORT_SYMBOL_GPL(tpm_buf_append);
 
 void tpm_buf_append_u8(struct tpm_buf *buf, const u8 value)
 {
-	tpm_buf_append(buf, &value, 1);
+	tpm_buf_append(buf, &value, sizeof(value));
 }
 EXPORT_SYMBOL_GPL(tpm_buf_append_u8);
 
 void tpm_buf_append_u16(struct tpm_buf *buf, const u16 value)
 {
-	__be16 value2 = cpu_to_be16(value);
+	__be16 value_be = cpu_to_be16(value);
 
-	tpm_buf_append(buf, (u8 *)&value2, 2);
+	tpm_buf_append(buf, &value_be, sizeof(value_be));
 }
 EXPORT_SYMBOL_GPL(tpm_buf_append_u16);
 
 void tpm_buf_append_u32(struct tpm_buf *buf, const u32 value)
 {
-	__be32 value2 = cpu_to_be32(value);
+	__be32 value_be = cpu_to_be32(value);
 
-	tpm_buf_append(buf, (u8 *)&value2, 4);
+	tpm_buf_append(buf, &value_be, sizeof(value_be));
 }
 EXPORT_SYMBOL_GPL(tpm_buf_append_u32);
 
diff --git a/drivers/char/tpm/tpm-chip.c b/drivers/char/tpm/tpm-chip.c
index 634db653c46b..655ac9c33586 100644
--- a/drivers/char/tpm/tpm-chip.c
+++ b/drivers/char/tpm/tpm-chip.c
@@ -167,11 +167,13 @@ EXPORT_SYMBOL_GPL(tpm_try_get_ops);
  * tpm_put_ops() - Release a ref to the tpm_chip
  * @chip: Chip to put
  *
- * This is the opposite pair to tpm_try_get_ops(). After this returns chip may
+ * This is the opposite pair to tpm_try_get_ops(). Wipe chip->buf, which may
+ * hold secrets from the last command or response. After this returns chip may
  * be kfree'd.
  */
 void tpm_put_ops(struct tpm_chip *chip)
 {
+	memzero_explicit(&chip->buf, sizeof(chip->buf));
 	tpm_chip_stop(chip);
 	mutex_unlock(&chip->tpm_mutex);
 	up_read(&chip->ops_sem);
diff --git a/drivers/char/tpm/tpm-interface.c b/drivers/char/tpm/tpm-interface.c
index 01c921507c4f..d90643aecb94 100644
--- a/drivers/char/tpm/tpm-interface.c
+++ b/drivers/char/tpm/tpm-interface.c
@@ -292,9 +292,8 @@ ssize_t tpm_transmit(struct tpm_chip *chip, u8 *buf, size_t bufsiz)
 }
 
 /**
- * tpm_transmit_cmd - send a tpm command to the device
+ * tpm_transmit_cmd - send a TPM command to the device
  * @chip:			a TPM chip to use
- * @buf:			a TPM command buffer
  * @min_rsp_body_length:	minimum expected length of response body
  * @desc:			command description used in the error message
  *
@@ -303,22 +302,22 @@ ssize_t tpm_transmit(struct tpm_chip *chip, u8 *buf, size_t bufsiz)
  * * -errno	- A system error
  * * TPM_RC	- A TPM error
  */
-ssize_t tpm_transmit_cmd(struct tpm_chip *chip, struct tpm_buf *buf,
-			 size_t min_rsp_body_length, const char *desc)
+ssize_t tpm_transmit_cmd(struct tpm_chip *chip, size_t min_rsp_body_length, const char *desc)
 {
-	const struct tpm_header *header = (struct tpm_header *)buf->data;
-	int err;
+	struct tpm_buf *buf = tpm_chip_buf(chip);
+	const struct tpm_header *header;
 	ssize_t len;
+	int err;
 
-	len = tpm_transmit(chip, buf->data, buf->capacity);
-	if (len <  0)
+	len = tpm_transmit(chip, buf->data, sizeof(buf->data));
+	if (len < 0)
 		return len;
 
+	header = (const struct tpm_header *)buf->data;
 	err = be32_to_cpu(header->return_code);
 	if (err != 0 && err != TPM_ERR_DISABLED && err != TPM_ERR_DEACTIVATED
 	    && err != TPM2_RC_TESTING && desc)
-		dev_err(&chip->dev, "A TPM error (%d) occurred %s\n", err,
-			desc);
+		dev_err(&chip->dev, "%s: TPM error %d\n", desc, err);
 	if (err)
 		return err;
 
@@ -436,8 +435,7 @@ int tpm_pcr_extend(struct tpm_chip *chip, u32 pcr_idx,
 		goto out;
 	}
 
-	rc = tpm1_pcr_extend(chip, pcr_idx, digests[0].digest,
-			     "attempting extend a PCR value");
+	rc = tpm1_pcr_extend(chip, pcr_idx, digests[0].digest);
 
 out:
 	tpm_put_ops(chip);
@@ -474,8 +472,9 @@ int tpm_pm_suspend(struct device *dev)
 
 	rc = tpm_try_get_ops(chip);
 	if (rc) {
-		/* Can be safely set out of locks, as no action cannot race: */
+		mutex_lock(&chip->tpm_mutex);
 		chip->flags |= TPM_CHIP_FLAG_SUSPENDED;
+		mutex_unlock(&chip->tpm_mutex);
 		goto out;
 	}
 
@@ -516,6 +515,7 @@ int tpm_pm_resume(struct device *dev)
 	if (chip == NULL)
 		return -ENODEV;
 
+	guard(mutex)(&chip->tpm_mutex);
 	chip->flags &= ~TPM_CHIP_FLAG_SUSPENDED;
 
 	return 0;
diff --git a/drivers/char/tpm/tpm-sysfs.c b/drivers/char/tpm/tpm-sysfs.c
index d915307ae833..e6fbbe573d7b 100644
--- a/drivers/char/tpm/tpm-sysfs.c
+++ b/drivers/char/tpm/tpm-sysfs.c
@@ -12,6 +12,7 @@
  *
  * sysfs filesystem inspection interface to the TPM
  */
+
 #include <linux/device.h>
 #include "tpm.h"
 
@@ -32,30 +33,23 @@ struct tpm_readpubek_out {
 static ssize_t pubek_show(struct device *dev, struct device_attribute *attr,
 			  char *buf)
 {
-	struct tpm_readpubek_out *out;
-	int i;
-	char *str = buf;
 	struct tpm_chip *chip = to_tpm_chip(dev);
+	struct tpm_readpubek_out *out;
+	struct tpm_buf *tpm_buf;
 	char anti_replay[20];
-	struct tpm_buf *tpm_buf __free(kfree) = NULL;
+	char *str = buf;
+	int i;
 
 	memset(&anti_replay, 0, sizeof(anti_replay));
 
 	if (tpm_try_get_ops(chip))
 		return 0;
 
-	tpm_buf = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!tpm_buf) {
-		tpm_put_ops(chip);
-		return 0;
-	}
-
-	tpm_buf_init(tpm_buf, TPM_BUFSIZE);
-	tpm_buf_reset(tpm_buf, TPM_TAG_RQU_COMMAND, TPM_ORD_READPUBEK);
+	tpm_buf = tpm_chip_buf(chip);
+	tpm_buf_init(tpm_buf, TPM_TAG_RQU_COMMAND, TPM_ORD_READPUBEK);
 	tpm_buf_append(tpm_buf, anti_replay, sizeof(anti_replay));
 
-	if (tpm_transmit_cmd(chip, tpm_buf, READ_PUBEK_RESULT_MIN_BODY_SIZE,
-			     "attempting to read the PUBEK")) {
+	if (tpm_transmit_cmd(chip, READ_PUBEK_RESULT_MIN_BODY_SIZE, "TPM_ReadPubek")) {
 		tpm_put_ops(chip);
 		return 0;
 	}
@@ -96,8 +90,7 @@ static ssize_t pcrs_show(struct device *dev, struct device_attribute *attr,
 		return 0;
 
 	if (tpm1_getcap(chip, TPM_CAP_PROP_PCR, &cap,
-			"attempting to determine the number of PCRS",
-			sizeof(cap.num_pcrs))) {
+			"TPM_GetCapability(TPM_CAP_PROP_PCR)", sizeof(cap.num_pcrs))) {
 		tpm_put_ops(chip);
 		return 0;
 	}
@@ -129,8 +122,7 @@ static ssize_t enabled_show(struct device *dev, struct device_attribute *attr,
 		return 0;
 
 	if (tpm1_getcap(chip, TPM_CAP_FLAG_PERM, &cap,
-			"attempting to determine the permanent enabled state",
-			sizeof(cap.perm_flags)))
+			"TPM_GetCapability(TPM_CAP_FLAG_PERM)", sizeof(cap.perm_flags)))
 		goto out_ops;
 
 	rc = sprintf(buf, "%d\n", !cap.perm_flags.disable);
@@ -151,8 +143,7 @@ static ssize_t active_show(struct device *dev, struct device_attribute *attr,
 		return 0;
 
 	if (tpm1_getcap(chip, TPM_CAP_FLAG_PERM, &cap,
-			"attempting to determine the permanent active state",
-			sizeof(cap.perm_flags)))
+			"TPM_GetCapability(TPM_CAP_FLAG_PERM)", sizeof(cap.perm_flags)))
 		goto out_ops;
 
 	rc = sprintf(buf, "%d\n", !cap.perm_flags.deactivated);
@@ -173,8 +164,7 @@ static ssize_t owned_show(struct device *dev, struct device_attribute *attr,
 		return 0;
 
 	if (tpm1_getcap(to_tpm_chip(dev), TPM_CAP_PROP_OWNER, &cap,
-			"attempting to determine the owner state",
-			sizeof(cap.owned)))
+			"TPM_GetCapability(TPM_CAP_PROP_OWNER)", sizeof(cap.owned)))
 		goto out_ops;
 
 	rc = sprintf(buf, "%d\n", cap.owned);
@@ -195,8 +185,7 @@ static ssize_t temp_deactivated_show(struct device *dev,
 		return 0;
 
 	if (tpm1_getcap(to_tpm_chip(dev), TPM_CAP_FLAG_VOL, &cap,
-			"attempting to determine the temporary state",
-			sizeof(cap.stclear_flags)))
+			"TPM_GetCapability(TPM_CAP_FLAG_VOL)", sizeof(cap.stclear_flags)))
 		goto out_ops;
 
 	rc = sprintf(buf, "%d\n", cap.stclear_flags.deactivated);
@@ -219,7 +208,7 @@ static ssize_t caps_show(struct device *dev, struct device_attribute *attr,
 		return 0;
 
 	if (tpm1_getcap(chip, TPM_CAP_PROP_MANUFACTURER, &cap,
-			"attempting to determine the manufacturer",
+			"TPM_GetCapability(TPM_CAP_PROP_MANUFACTURER)",
 			sizeof(cap.manufacturer_id)))
 		goto out_ops;
 
@@ -228,16 +217,14 @@ static ssize_t caps_show(struct device *dev, struct device_attribute *attr,
 
 	/* TPM 1.2 */
 	if (!tpm1_getcap(chip, TPM_CAP_VERSION_1_2, &cap,
-			 "attempting to determine the 1.2 version",
-			 sizeof(cap.version2))) {
+			 "TPM_GetCapability(TPM_CAP_VERSION_1_2)", sizeof(cap.version2))) {
 		version = &cap.version2.version;
 		goto out_print;
 	}
 
 	/* TPM 1.1 */
 	if (tpm1_getcap(chip, TPM_CAP_VERSION_1_1, &cap,
-			"attempting to determine the 1.1 version",
-			sizeof(cap.version1))) {
+			"TPM_GetCapability(TPM_CAP_VERSION_1_1)", sizeof(cap.version1))) {
 		goto out_ops;
 	}
 
diff --git a/drivers/char/tpm/tpm.h b/drivers/char/tpm/tpm.h
index b33da8f4be6c..0c3789d83826 100644
--- a/drivers/char/tpm/tpm.h
+++ b/drivers/char/tpm/tpm.h
@@ -59,6 +59,7 @@ extern const struct file_operations tpmrm_fops;
 extern struct idr dev_nums_idr;
 
 ssize_t tpm_transmit(struct tpm_chip *chip, u8 *buf, size_t bufsiz);
+void tpm_buf_init_sized(struct tpm_buf *buf);
 int tpm_get_timeouts(struct tpm_chip *);
 int tpm_auto_startup(struct tpm_chip *chip);
 void tpm_dev_exit(struct tpm_chip *chip);
@@ -68,8 +69,7 @@ int tpm1_auto_startup(struct tpm_chip *chip);
 int tpm1_do_selftest(struct tpm_chip *chip);
 int tpm1_get_timeouts(struct tpm_chip *chip);
 unsigned long tpm1_calc_ordinal_duration(struct tpm_chip *chip, u32 ordinal);
-int tpm1_pcr_extend(struct tpm_chip *chip, u32 pcr_idx, const u8 *hash,
-		    const char *log_msg);
+int tpm1_pcr_extend(struct tpm_chip *chip, u32 pcr_idx, const u8 *hash);
 int tpm1_pcr_read(struct tpm_chip *chip, u32 pcr_idx, u8 *res_buf);
 ssize_t tpm1_getcap(struct tpm_chip *chip, u32 subcap_id, cap_t *cap,
 		    const char *desc, size_t min_cap_length);
@@ -123,7 +123,6 @@ int tpm2_auto_startup(struct tpm_chip *chip);
 void tpm2_shutdown(struct tpm_chip *chip, u16 shutdown_type);
 unsigned long tpm2_calc_ordinal_duration(u32 ordinal);
 int tpm2_probe(struct tpm_chip *chip);
-int tpm2_get_cc_attrs_tbl(struct tpm_chip *chip);
 int tpm2_find_cc(struct tpm_chip *chip, u32 cc);
 
 static inline unsigned int tpm2_cmd_handles(u32 attrs)
diff --git a/drivers/char/tpm/tpm1-cmd.c b/drivers/char/tpm/tpm1-cmd.c
index e4e1f0799da1..3cd4f586d0bd 100644
--- a/drivers/char/tpm/tpm1-cmd.c
+++ b/drivers/char/tpm/tpm1-cmd.c
@@ -14,7 +14,6 @@
  */
 
 #include <linux/poll.h>
-#include <linux/slab.h>
 #include <linux/mutex.h>
 #include <linux/spinlock.h>
 #include <linux/freezer.h>
@@ -318,18 +317,13 @@ unsigned long tpm1_calc_ordinal_duration(struct tpm_chip *chip, u32 ordinal)
  */
 static int tpm1_startup(struct tpm_chip *chip)
 {
-	struct tpm_buf *buf __free(kfree) = NULL;
+	struct tpm_buf *buf = tpm_chip_buf(chip);
 
 	dev_info(&chip->dev, "starting up the TPM manually\n");
 
-	buf = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!buf)
-		return -ENOMEM;
-
-	tpm_buf_init(buf, TPM_BUFSIZE);
-	tpm_buf_reset(buf, TPM_TAG_RQU_COMMAND, TPM_ORD_STARTUP);
+	tpm_buf_init(buf, TPM_TAG_RQU_COMMAND, TPM_ORD_STARTUP);
 	tpm_buf_append_u16(buf, TPM_ST_CLEAR);
-	return tpm_transmit_cmd(chip, buf, 0, "attempting to start the TPM");
+	return tpm_transmit_cmd(chip, 0, "TPM_Startup");
 }
 
 int tpm1_get_timeouts(struct tpm_chip *chip)
@@ -346,7 +340,7 @@ int tpm1_get_timeouts(struct tpm_chip *chip)
 			return rc;
 
 		rc = tpm1_getcap(chip, TPM_CAP_PROP_TIS_TIMEOUT, &cap,
-				 "attempting to determine the timeouts",
+				 "TPM_GetCapability(TPM_CAP_PROP_TIS_TIMEOUT)",
 				 sizeof(cap.timeout));
 	}
 
@@ -408,8 +402,7 @@ int tpm1_get_timeouts(struct tpm_chip *chip)
 	chip->timeout_d = usecs_to_jiffies(timeout_eff[3]);
 
 	rc = tpm1_getcap(chip, TPM_CAP_PROP_TIS_DURATION, &cap,
-			 "attempting to determine the durations",
-			  sizeof(cap.duration));
+			 "TPM_GetCapability(TPM_CAP_PROP_TIS_DURATION)", sizeof(cap.duration));
 	if (rc)
 		return rc;
 
@@ -452,32 +445,24 @@ int tpm1_get_timeouts(struct tpm_chip *chip)
 	return 0;
 }
 
-int tpm1_pcr_extend(struct tpm_chip *chip, u32 pcr_idx, const u8 *hash,
-		    const char *log_msg)
+int tpm1_pcr_extend(struct tpm_chip *chip, u32 pcr_idx, const u8 *hash)
 {
-	struct tpm_buf *buf __free(kfree) = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!buf)
-		return -ENOMEM;
+	struct tpm_buf *buf = tpm_chip_buf(chip);
 
-	tpm_buf_init(buf, TPM_BUFSIZE);
-	tpm_buf_reset(buf, TPM_TAG_RQU_COMMAND, TPM_ORD_PCR_EXTEND);
+	tpm_buf_init(buf, TPM_TAG_RQU_COMMAND, TPM_ORD_PCR_EXTEND);
 	tpm_buf_append_u32(buf, pcr_idx);
 	tpm_buf_append(buf, hash, TPM_DIGEST_SIZE);
 
-	return tpm_transmit_cmd(chip, buf, TPM_DIGEST_SIZE, log_msg);
+	return tpm_transmit_cmd(chip, TPM_DIGEST_SIZE, "TPM_Extend");
 }
 
 ssize_t tpm1_getcap(struct tpm_chip *chip, u32 subcap_id, cap_t *cap,
 		    const char *desc, size_t min_cap_length)
 {
+	struct tpm_buf *buf = tpm_chip_buf(chip);
 	int rc;
 
-	struct tpm_buf *buf __free(kfree) = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!buf)
-		return -ENOMEM;
-
-	tpm_buf_init(buf, TPM_BUFSIZE);
-	tpm_buf_reset(buf, TPM_TAG_RQU_COMMAND, TPM_ORD_GET_CAP);
+	tpm_buf_init(buf, TPM_TAG_RQU_COMMAND, TPM_ORD_GET_CAP);
 
 	if (subcap_id == TPM_CAP_VERSION_1_1 ||
 	    subcap_id == TPM_CAP_VERSION_1_2) {
@@ -494,7 +479,7 @@ ssize_t tpm1_getcap(struct tpm_chip *chip, u32 subcap_id, cap_t *cap,
 		tpm_buf_append_u32(buf, subcap_id);
 	}
 
-	rc = tpm_transmit_cmd(chip, buf, min_cap_length, desc);
+	rc = tpm_transmit_cmd(chip, min_cap_length, desc);
 	if (!rc)
 		*cap = *(cap_t *)&buf->data[TPM_HEADER_SIZE + 4];
 
@@ -514,26 +499,20 @@ EXPORT_SYMBOL_GPL(tpm1_getcap);
  */
 int tpm1_get_random(struct tpm_chip *chip, u8 *dest, size_t max)
 {
+	u32 num_bytes = min_t(u32, max, TPM_MAX_RNG_DATA);
+	struct tpm_buf *buf = tpm_chip_buf(chip);
 	struct tpm1_get_random_out *out;
-	struct tpm_buf *buf __free(kfree) = NULL;
-	u32 num_bytes =  min_t(u32, max, TPM_MAX_RNG_DATA);
-	u32 total = 0;
 	int retries = 5;
+	u32 total = 0;
 	u32 recd;
 	int rc;
 
-	buf = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!buf)
-		return -ENOMEM;
-
-	tpm_buf_init(buf, TPM_BUFSIZE);
-	tpm_buf_reset(buf, TPM_TAG_RQU_COMMAND, TPM_ORD_GET_RANDOM);
+	tpm_buf_init(buf, TPM_TAG_RQU_COMMAND, TPM_ORD_GET_RANDOM);
 
 	do {
 		tpm_buf_append_u32(buf, num_bytes);
 
-		rc = tpm_transmit_cmd(chip, buf, sizeof(out->rng_data_len),
-				      "attempting get random");
+		rc = tpm_transmit_cmd(chip, sizeof(out->rng_data_len), "TPM_GetRandom");
 		if (rc) {
 			if (rc > 0)
 				rc = -EIO;
@@ -566,18 +545,13 @@ int tpm1_get_random(struct tpm_chip *chip, u8 *dest, size_t max)
 
 int tpm1_pcr_read(struct tpm_chip *chip, u32 pcr_idx, u8 *res_buf)
 {
+	struct tpm_buf *buf = tpm_chip_buf(chip);
 	int rc;
 
-	struct tpm_buf *buf __free(kfree) = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!buf)
-		return -ENOMEM;
-
-	tpm_buf_init(buf, TPM_BUFSIZE);
-	tpm_buf_reset(buf, TPM_TAG_RQU_COMMAND, TPM_ORD_PCR_READ);
+	tpm_buf_init(buf, TPM_TAG_RQU_COMMAND, TPM_ORD_PCR_READ);
 	tpm_buf_append_u32(buf, pcr_idx);
 
-	rc = tpm_transmit_cmd(chip, buf, TPM_DIGEST_SIZE,
-			      "attempting to read a pcr value");
+	rc = tpm_transmit_cmd(chip, TPM_DIGEST_SIZE, "TPM_PcrRead");
 	if (rc)
 		return rc;
 
@@ -598,13 +572,10 @@ int tpm1_pcr_read(struct tpm_chip *chip, u32 pcr_idx, u8 *res_buf)
  */
 static int tpm1_continue_selftest(struct tpm_chip *chip)
 {
-	struct tpm_buf *buf __free(kfree) = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!buf)
-		return -ENOMEM;
+	struct tpm_buf *buf = tpm_chip_buf(chip);
 
-	tpm_buf_init(buf, TPM_BUFSIZE);
-	tpm_buf_reset(buf, TPM_TAG_RQU_COMMAND, TPM_ORD_CONTINUE_SELFTEST);
-	return tpm_transmit_cmd(chip, buf, 0, "continue selftest");
+	tpm_buf_init(buf, TPM_TAG_RQU_COMMAND, TPM_ORD_CONTINUE_SELFTEST);
+	return tpm_transmit_cmd(chip, 0, "TPM_ContinueSelfTest");
 }
 
 /**
@@ -716,25 +687,20 @@ int tpm1_auto_startup(struct tpm_chip *chip)
  */
 int tpm1_pm_suspend(struct tpm_chip *chip, u32 tpm_suspend_pcr)
 {
+	struct tpm_buf *buf = tpm_chip_buf(chip);
 	u8 dummy_hash[TPM_DIGEST_SIZE] = { 0 };
 	unsigned int try;
-	struct tpm_buf *buf __free(kfree) = NULL;
 	int rc;
 
 	/* for buggy tpm, flush pcrs with extend to selected dummy */
 	if (tpm_suspend_pcr)
-		rc = tpm1_pcr_extend(chip, tpm_suspend_pcr, dummy_hash,
-				     "extending dummy pcr before suspend");
-	buf = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!buf)
-		return -ENOMEM;
+		rc = tpm1_pcr_extend(chip, tpm_suspend_pcr, dummy_hash);
 
-	tpm_buf_init(buf, TPM_BUFSIZE);
-	tpm_buf_reset(buf, TPM_TAG_RQU_COMMAND, TPM_ORD_SAVESTATE);
+	tpm_buf_init(buf, TPM_TAG_RQU_COMMAND, TPM_ORD_SAVESTATE);
 
 	/* now do the actual savestate */
 	for (try = 0; try < TPM_RETRY; try++) {
-		rc = tpm_transmit_cmd(chip, buf, 0, NULL);
+		rc = tpm_transmit_cmd(chip, 0, NULL);
 		/*
 		 * If the TPM indicates that it is too busy to respond to
 		 * this command then retry before giving up.  It can take
diff --git a/drivers/char/tpm/tpm2-cmd.c b/drivers/char/tpm/tpm2-cmd.c
index dcf2321dace8..7fb2d867a533 100644
--- a/drivers/char/tpm/tpm2-cmd.c
+++ b/drivers/char/tpm/tpm2-cmd.c
@@ -106,14 +106,13 @@ unsigned long tpm2_calc_ordinal_duration(u32 ordinal)
 int tpm2_pcr_read(struct tpm_chip *chip, u32 pcr_idx,
 		  struct tpm_digest *digest, u16 *digest_size_ptr)
 {
-	int i;
-	int rc;
-	struct tpm2_pcr_read_out *out;
 	u8 pcr_select[TPM2_PCR_SELECT_MIN] = {0};
-	u16 digest_size;
+	struct tpm_buf *buf = tpm_chip_buf(chip);
+	const struct tpm2_pcr_read_out *out;
 	u16 expected_digest_size = 0;
-
-	struct tpm_buf *buf __free(kfree) = NULL;
+	u16 digest_size;
+	int rc;
+	int i;
 
 	if (pcr_idx >= TPM2_PLATFORM_PCR)
 		return -EINVAL;
@@ -129,26 +128,20 @@ int tpm2_pcr_read(struct tpm_chip *chip, u32 pcr_idx,
 		expected_digest_size = chip->allocated_banks[i].digest_size;
 	}
 
-	buf = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!buf)
-		return -ENOMEM;
-
-	tpm_buf_init(buf, TPM_BUFSIZE);
-	tpm_buf_reset(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_PCR_READ);
+	tpm_buf_init(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_PCR_READ);
 
 	pcr_select[pcr_idx >> 3] = 1 << (pcr_idx & 0x7);
 
 	tpm_buf_append_u32(buf, 1);
 	tpm_buf_append_u16(buf, digest->alg_id);
 	tpm_buf_append_u8(buf, TPM2_PCR_SELECT_MIN);
-	tpm_buf_append(buf, (const unsigned char *)pcr_select,
-		       sizeof(pcr_select));
+	tpm_buf_append(buf, pcr_select, sizeof(pcr_select));
 
-	rc = tpm_transmit_cmd(chip, buf, 0, "attempting to read a pcr value");
+	rc = tpm_transmit_cmd(chip, 0, "TPM2_PCR_Read");
 	if (rc)
 		return rc;
 
-	out = (struct tpm2_pcr_read_out *)&buf->data[TPM_HEADER_SIZE];
+	out = (const void *)&buf->data[TPM_HEADER_SIZE];
 	digest_size = be16_to_cpu(out->digest_size);
 	if (digest_size > sizeof(digest->digest) ||
 	    (!digest_size_ptr && digest_size != expected_digest_size))
@@ -173,7 +166,7 @@ int tpm2_pcr_read(struct tpm_chip *chip, u32 pcr_idx,
 int tpm2_pcr_extend(struct tpm_chip *chip, u32 pcr_idx,
 		    struct tpm_digest *digests)
 {
-	struct tpm_buf *buf __free(kfree) = NULL;
+	struct tpm_buf *buf = tpm_chip_buf(chip);
 	int rc;
 	int i;
 
@@ -183,45 +176,37 @@ int tpm2_pcr_extend(struct tpm_chip *chip, u32 pcr_idx,
 			return rc;
 	}
 
-	buf = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!buf) {
-		if (!disable_pcr_integrity)
-			tpm2_end_auth_session(chip);
-		return -ENOMEM;
-	}
-
-	tpm_buf_init(buf, TPM_BUFSIZE);
-	tpm_buf_reset(buf, TPM2_ST_SESSIONS, TPM2_CC_PCR_EXTEND);
+	tpm_buf_init(buf, TPM2_ST_SESSIONS, TPM2_CC_PCR_EXTEND);
 
 	if (!disable_pcr_integrity) {
 		__be32 pcr_idx_be = cpu_to_be32(pcr_idx);
 
-		rc = tpm_buf_append_name(chip, buf, pcr_idx, (u8 *)&pcr_idx_be, sizeof(pcr_idx_be));
+		rc = tpm_buf_append_name(chip, pcr_idx, (u8 *)&pcr_idx_be, sizeof(pcr_idx_be));
 		if (rc)
 			return rc;
-		tpm_buf_append_hmac_session(chip, buf, 0, NULL, 0);
+		tpm_buf_append_hmac_session(chip, 0, NULL, 0);
 	} else {
 		tpm_buf_append_handle(buf, pcr_idx);
-		tpm_buf_append_auth(chip, buf, NULL, 0);
+		tpm_buf_append_auth(chip, NULL, 0);
 	}
 
 	tpm_buf_append_u32(buf, chip->nr_allocated_banks);
 
 	for (i = 0; i < chip->nr_allocated_banks; i++) {
 		tpm_buf_append_u16(buf, digests[i].alg_id);
-		tpm_buf_append(buf, (const unsigned char *)&digests[i].digest,
+		tpm_buf_append(buf, digests[i].digest,
 			       chip->allocated_banks[i].digest_size);
 	}
 
 	if (!disable_pcr_integrity) {
-		rc = tpm_buf_fill_hmac_session(chip, buf);
+		rc = tpm_buf_fill_hmac_session(chip);
 		if (rc)
 			return rc;
 	}
 
-	rc = tpm_transmit_cmd(chip, buf, 0, "attempting extend a PCR value");
+	rc = tpm_transmit_cmd(chip, 0, "TPM2_PCR_Extend");
 	if (!disable_pcr_integrity)
-		rc = tpm_buf_check_hmac_response(chip, buf, rc);
+		rc = tpm_buf_check_hmac_response(chip, rc);
 
 	return rc;
 }
@@ -239,17 +224,17 @@ int tpm2_pcr_extend(struct tpm_chip *chip, u32 pcr_idx,
  */
 int tpm2_get_random(struct tpm_chip *chip, u8 *dest, size_t max)
 {
-	struct tpm2_get_random_out *out;
+	struct tpm_buf *buf = tpm_chip_buf(chip);
+	const struct tpm2_get_random_out *out;
 	struct tpm_header *head;
-	u32 recd;
 	u32 num_bytes = max;
-	int err;
-	int total = 0;
-	int retries = 5;
 	u8 *dest_ptr = dest;
+	int retries = 5;
+	int total = 0;
 	off_t offset;
-
-	struct tpm_buf *buf __free(kfree) = NULL;
+	u32 recd;
+	u16 tag;
+	int err;
 
 	if (!num_bytes || max > TPM_MAX_RNG_DATA)
 		return -EINVAL;
@@ -258,39 +243,25 @@ int tpm2_get_random(struct tpm_chip *chip, u8 *dest, size_t max)
 	if (err)
 		return err;
 
-	buf = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!buf) {
-		tpm2_end_auth_session(chip);
-		return -ENOMEM;
-	}
+	tag = tpm2_chip_auth(chip) ? TPM2_ST_SESSIONS : TPM2_ST_NO_SESSIONS;
+	tpm_buf_init(buf, tag, TPM2_CC_GET_RANDOM);
 
-	tpm_buf_init(buf, TPM_BUFSIZE);
-
-	do {
-		tpm_buf_reset(buf, TPM2_ST_SESSIONS, TPM2_CC_GET_RANDOM);
-		if (tpm2_chip_auth(chip)) {
-			tpm_buf_append_hmac_session(chip, buf,
+	for (;;) {
+		if (tag == TPM2_ST_SESSIONS)
+			tpm_buf_append_hmac_session(chip,
 						    TPM2_SA_ENCRYPT |
 						    TPM2_SA_CONTINUE_SESSION,
 						    NULL, 0);
-		} else  {
-			offset = buf->handles * 4 + TPM_HEADER_SIZE;
-			head = (struct tpm_header *)buf->data;
-			if (tpm_buf_length(buf) == offset)
-				head->tag = cpu_to_be16(TPM2_ST_NO_SESSIONS);
-		}
 		tpm_buf_append_u16(buf, num_bytes);
-		err = tpm_buf_fill_hmac_session(chip, buf);
+		err = tpm_buf_fill_hmac_session(chip);
 		if (err) {
 			tpm2_end_auth_session(chip);
 			return err;
 		}
 
-		err = tpm_transmit_cmd(chip, buf,
-				       offsetof(struct tpm2_get_random_out,
-						buffer),
-				       "attempting get random");
-		err = tpm_buf_check_hmac_response(chip, buf, err);
+		err = tpm_transmit_cmd(chip, offsetof(struct tpm2_get_random_out, buffer),
+				       "TPM2_GetRandom");
+		err = tpm_buf_check_hmac_response(chip, err);
 		if (err) {
 			if (err > 0)
 				err = -EIO;
@@ -304,7 +275,7 @@ int tpm2_get_random(struct tpm_chip *chip, u8 *dest, size_t max)
 		if (be16_to_cpu(head->tag) == TPM2_ST_SESSIONS)
 			offset += 4;
 
-		out = (struct tpm2_get_random_out *)&buf->data[offset];
+		out = (const void *)&buf->data[offset];
 		recd = min_t(u32, be16_to_cpu(out->size), num_bytes);
 		if (tpm_buf_length(buf) <
 		    offset +
@@ -318,7 +289,10 @@ int tpm2_get_random(struct tpm_chip *chip, u8 *dest, size_t max)
 		dest_ptr += recd;
 		total += recd;
 		num_bytes -= recd;
-	} while (retries-- && total < max);
+		if (!num_bytes || !retries--)
+			break;
+		tpm_buf_reset(buf, tag, TPM2_CC_GET_RANDOM);
+	}
 
 	return total ? total : -EIO;
 }
@@ -330,18 +304,12 @@ int tpm2_get_random(struct tpm_chip *chip, u8 *dest, size_t max)
  */
 void tpm2_flush_context(struct tpm_chip *chip, u32 handle)
 {
-	struct tpm_buf *buf __free(kfree) = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!buf) {
-		dev_warn(&chip->dev, "0x%08x was not flushed, out of memory\n",
-			 handle);
-		return;
-	}
+	struct tpm_buf *buf = tpm_chip_buf(chip);
 
-	tpm_buf_init(buf, TPM_BUFSIZE);
-	tpm_buf_reset(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_FLUSH_CONTEXT);
+	tpm_buf_init(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_FLUSH_CONTEXT);
 	tpm_buf_append_u32(buf, handle);
 
-	tpm_transmit_cmd(chip, buf, 0, "flushing context");
+	tpm_transmit_cmd(chip, 0, "TPM2_FlushContext");
 }
 EXPORT_SYMBOL_GPL(tpm2_flush_context);
 
@@ -359,22 +327,17 @@ EXPORT_SYMBOL_GPL(tpm2_flush_context);
 ssize_t tpm2_get_tpm_pt(struct tpm_chip *chip, u32 property_id,  u32 *value,
 			const char *desc)
 {
-	struct tpm2_get_cap_out *out;
+	struct tpm_buf *buf = tpm_chip_buf(chip);
+	const struct tpm2_get_cap_out *out;
 	int rc;
 
-	struct tpm_buf *buf __free(kfree) = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!buf)
-		return -ENOMEM;
-
-	tpm_buf_init(buf, TPM_BUFSIZE);
-	tpm_buf_reset(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_GET_CAPABILITY);
+	tpm_buf_init(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_GET_CAPABILITY);
 	tpm_buf_append_u32(buf, TPM2_CAP_TPM_PROPERTIES);
 	tpm_buf_append_u32(buf, property_id);
 	tpm_buf_append_u32(buf, 1);
-	rc = tpm_transmit_cmd(chip, buf, 0, NULL);
+	rc = tpm_transmit_cmd(chip, 0, NULL);
 	if (!rc) {
-		out = (struct tpm2_get_cap_out *)
-			&buf->data[TPM_HEADER_SIZE];
+		out = (const void *)&buf->data[TPM_HEADER_SIZE];
 		/*
 		 * To prevent failing boot up of some systems, Infineon TPM2.0
 		 * returns SUCCESS on TPM2_Startup in field upgrade mode. Also
@@ -402,14 +365,11 @@ EXPORT_SYMBOL_GPL(tpm2_get_tpm_pt);
  */
 void tpm2_shutdown(struct tpm_chip *chip, u16 shutdown_type)
 {
-	struct tpm_buf *buf __free(kfree) = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!buf)
-		return;
+	struct tpm_buf *buf = tpm_chip_buf(chip);
 
-	tpm_buf_init(buf, TPM_BUFSIZE);
-	tpm_buf_reset(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_SHUTDOWN);
+	tpm_buf_init(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_SHUTDOWN);
 	tpm_buf_append_u16(buf, shutdown_type);
-	tpm_transmit_cmd(chip, buf, 0, "stopping the TPM");
+	tpm_transmit_cmd(chip, 0, "TPM2_Shutdown");
 }
 
 /**
@@ -427,21 +387,14 @@ void tpm2_shutdown(struct tpm_chip *chip, u16 shutdown_type)
  */
 static int tpm2_do_selftest(struct tpm_chip *chip)
 {
+	struct tpm_buf *buf = tpm_chip_buf(chip);
 	int full;
 	int rc;
 
 	for (full = 0; full < 2; full++) {
-		struct tpm_buf *buf __free(kfree) = NULL;
-
-		buf = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-		if (!buf)
-			return -ENOMEM;
-
-		tpm_buf_init(buf, TPM_BUFSIZE);
-		tpm_buf_reset(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_SELF_TEST);
+		tpm_buf_init(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_SELF_TEST);
 		tpm_buf_append_u8(buf, full);
-		rc = tpm_transmit_cmd(chip, buf, 0,
-				      "attempting the self test");
+		rc = tpm_transmit_cmd(chip, 0, "TPM2_SelfTest");
 		if (rc == TPM2_RC_TESTING)
 			rc = TPM2_RC_SUCCESS;
 		if (rc == TPM2_RC_INITIALIZE || rc == TPM2_RC_SUCCESS)
@@ -465,19 +418,15 @@ static int tpm2_do_selftest(struct tpm_chip *chip)
  */
 int tpm2_probe(struct tpm_chip *chip)
 {
+	struct tpm_buf *buf = tpm_chip_buf(chip);
 	struct tpm_header *out;
 	int rc;
 
-	struct tpm_buf *buf __free(kfree) = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!buf)
-		return -ENOMEM;
-
-	tpm_buf_init(buf, TPM_BUFSIZE);
-	tpm_buf_reset(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_GET_CAPABILITY);
+	tpm_buf_init(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_GET_CAPABILITY);
 	tpm_buf_append_u32(buf, TPM2_CAP_TPM_PROPERTIES);
 	tpm_buf_append_u32(buf, TPM_PT_TOTAL_COMMANDS);
 	tpm_buf_append_u32(buf, 1);
-	rc = tpm_transmit_cmd(chip, buf, 0, NULL);
+	rc = tpm_transmit_cmd(chip, 0, NULL);
 	/* We ignore TPM return codes on purpose. */
 	if (rc >=  0) {
 		out = (struct tpm_header *)buf->data;
@@ -515,108 +464,85 @@ static int tpm2_init_bank_info(struct tpm_chip *chip, u32 bank_index)
 	return tpm2_pcr_read(chip, 0, &digest, &bank->digest_size);
 }
 
+struct tpm2_cap_list {
+	u8 more_data;
+	__be32 capability;
+	__be32 count;
+	u8 entries[];
+} __packed;
+
 ssize_t tpm2_get_pcr_allocation(struct tpm_chip *chip)
 {
-	struct tpm2_pcr_selection pcr_selection;
-	void *marker;
-	void *end;
-	void *pcr_select_offset;
-	u32 sizeof_pcr_selection;
-	u32 nr_possible_banks;
+	struct tpm_buf *buf = tpm_chip_buf(chip);
+	const struct tpm2_cap_list *list;
+	const u8 *p, *end;
 	u32 nr_alloc_banks = 0;
-	u16 hash_alg;
-	u32 rsp_len;
-	int rc;
-	int i = 0;
-	int j;
-
-	struct tpm_buf *buf __free(kfree) = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!buf)
-		return -ENOMEM;
+	u32 nr_possible_banks;
+	int i, j, rc;
 
-	tpm_buf_init(buf, TPM_BUFSIZE);
-	tpm_buf_reset(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_GET_CAPABILITY);
+	tpm_buf_init(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_GET_CAPABILITY);
 	tpm_buf_append_u32(buf, TPM2_CAP_PCRS);
 	tpm_buf_append_u32(buf, 0);
 	tpm_buf_append_u32(buf, 1);
 
-	rc = tpm_transmit_cmd(chip, buf, 9, "get tpm pcr allocation");
+	rc = tpm_transmit_cmd(chip, sizeof(*list), "TPM2_GetCapability(TPM2_CAP_PCRS)");
 	if (rc)
 		return rc;
 
-	nr_possible_banks = be32_to_cpup(
-		(__be32 *)&buf->data[TPM_HEADER_SIZE + 5]);
+	list = (const struct tpm2_cap_list *)&buf->data[TPM_HEADER_SIZE];
+	if (list->capability != cpu_to_be32(TPM2_CAP_PCRS))
+		return -EFAULT;
+	nr_possible_banks = be32_to_cpu(list->count);
 	if (nr_possible_banks > TPM2_MAX_PCR_BANKS) {
 		pr_err("tpm: out of bank capacity: %u > %u\n",
 		       nr_possible_banks, TPM2_MAX_PCR_BANKS);
 		return -ENOMEM;
 	}
 
-	marker = &buf->data[TPM_HEADER_SIZE + 9];
-
-	rsp_len = be32_to_cpup((__be32 *)&buf->data[2]);
-	end = &buf->data[rsp_len];
-
+	p = list->entries;
+	end = buf->data + buf->length;
 	for (i = 0; i < nr_possible_banks; i++) {
-		pcr_select_offset = marker +
-			offsetof(struct tpm2_pcr_selection, size_of_select);
-		if (pcr_select_offset >= end) {
-			rc = -EFAULT;
-			break;
-		}
+		const struct tpm2_pcr_selection *sel = (const void *)p;
+		u16 hash_alg;
 
-		memcpy(&pcr_selection, marker, sizeof(pcr_selection));
-		hash_alg = be16_to_cpu(pcr_selection.hash_alg);
-
-		pcr_select_offset = memchr_inv(pcr_selection.pcr_select, 0,
-					       pcr_selection.size_of_select);
-		if (pcr_select_offset) {
-			for (j = 0; j < nr_alloc_banks; j++) {
-				if (chip->allocated_banks[j].alg_id == hash_alg)
-					break;
-			}
+		if (end - p < sizeof(*sel))
+			return -EFAULT;
+		p += sizeof(*sel);
+		if (end - p < sel->size_of_select)
+			return -EFAULT;
+		p += sel->size_of_select;
+		if (!memchr_inv(sel->pcr_select, 0, sel->size_of_select))
+			continue;
 
-			/*
-			 * The TPM protocol does not allow the same hash
-			 * algorithm twice.  A duplicate means this device
-			 * is not behaving; do not enable it.
-			 */
-			if (j != nr_alloc_banks) {
-				pr_err("tpm: duplicate PCR bank for algorithm 0x%04x\n",
-				       hash_alg);
-				rc = -EIO;
-				break;
+		hash_alg = be16_to_cpu(sel->hash_alg);
+		for (j = 0; j < nr_alloc_banks; j++) {
+			if (chip->allocated_banks[j].alg_id == hash_alg) {
+				pr_err("tpm: duplicate PCR bank for algorithm 0x%04x\n", hash_alg);
+				return -EIO;
 			}
-
-			chip->allocated_banks[nr_alloc_banks].alg_id = hash_alg;
-
-			rc = tpm2_init_bank_info(chip, nr_alloc_banks);
-			if (rc < 0)
-				break;
-
-			nr_alloc_banks++;
 		}
+		chip->allocated_banks[nr_alloc_banks++].alg_id = hash_alg;
+	}
 
-		sizeof_pcr_selection = sizeof(pcr_selection.hash_alg) +
-			sizeof(pcr_selection.size_of_select) +
-			pcr_selection.size_of_select;
-		marker = marker + sizeof_pcr_selection;
+	/* TPM2_PCR_Read overwrites the list, so collect all bank IDs first. */
+	for (i = 0; i < nr_alloc_banks; i++) {
+		rc = tpm2_init_bank_info(chip, i);
+		if (rc)
+			return rc;
 	}
 
 	chip->nr_allocated_banks = nr_alloc_banks;
-
-	return rc;
+	return 0;
 }
 
-int tpm2_get_cc_attrs_tbl(struct tpm_chip *chip)
+static int tpm2_get_cc_attrs_tbl(struct tpm_chip *chip)
 {
+	struct tpm_buf *buf = tpm_chip_buf(chip);
+	const struct tpm2_cap_list *list;
 	u32 nr_commands;
-	__be32 *attrs;
 	u32 cc;
-	int i;
 	int rc;
-
-	struct tpm_buf *buf __free(kfree) = NULL;
+	int i;
 
 	rc = tpm2_get_tpm_pt(chip, TPM_PT_TOTAL_COMMANDS, &nr_commands, NULL);
 	if (rc)
@@ -627,40 +553,27 @@ int tpm2_get_cc_attrs_tbl(struct tpm_chip *chip)
 		goto out;
 	}
 
-	chip->cc_attrs_tbl = devm_kcalloc(&chip->dev, 4, nr_commands,
-					  GFP_KERNEL);
-	if (!chip->cc_attrs_tbl) {
-		rc = -ENOMEM;
-		goto out;
-	}
-
-	buf = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!buf) {
-		rc = -ENOMEM;
-		goto out;
-	}
-
-	tpm_buf_init(buf, TPM_BUFSIZE);
-	tpm_buf_reset(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_GET_CAPABILITY);
+	tpm_buf_init(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_GET_CAPABILITY);
 	tpm_buf_append_u32(buf, TPM2_CAP_COMMANDS);
 	tpm_buf_append_u32(buf, TPM2_CC_FIRST);
 	tpm_buf_append_u32(buf, nr_commands);
 
-	rc = tpm_transmit_cmd(chip, buf, 9 + 4 * nr_commands, NULL);
+	rc = tpm_transmit_cmd(chip, sizeof(*list) + nr_commands * sizeof(__be32), NULL);
 	if (rc)
 		goto out;
 
-	if (nr_commands !=
-	    be32_to_cpup((__be32 *)&buf->data[TPM_HEADER_SIZE + 5])) {
-		rc = -EFAULT;
-		goto out;
-	}
+	list = (const struct tpm2_cap_list *)&buf->data[TPM_HEADER_SIZE];
+	if (list->capability != cpu_to_be32(TPM2_CAP_COMMANDS) ||
+	    be32_to_cpu(list->count) != nr_commands)
+		return -EFAULT;
 
+	chip->cc_attrs_tbl = devm_kmalloc_objs(&chip->dev, *chip->cc_attrs_tbl, nr_commands);
+	if (!chip->cc_attrs_tbl)
+		return -ENOMEM;
 	chip->nr_commands = nr_commands;
 
-	attrs = (__be32 *)&buf->data[TPM_HEADER_SIZE + 9];
-	for (i = 0; i < nr_commands; i++, attrs++) {
-		chip->cc_attrs_tbl[i] = be32_to_cpup(attrs);
+	for (i = 0; i < nr_commands; i++) {
+		chip->cc_attrs_tbl[i] = get_unaligned_be32(list->entries + i * sizeof(__be32));
 		cc = chip->cc_attrs_tbl[i] & 0xFFFF;
 
 		if (cc == TPM2_CC_CONTEXT_SAVE || cc == TPM2_CC_FLUSH_CONTEXT) {
@@ -675,7 +588,6 @@ int tpm2_get_cc_attrs_tbl(struct tpm_chip *chip)
 		rc = -ENODEV;
 	return rc;
 }
-EXPORT_SYMBOL_GPL(tpm2_get_cc_attrs_tbl);
 
 /**
  * tpm2_startup - turn on the TPM
@@ -690,18 +602,13 @@ EXPORT_SYMBOL_GPL(tpm2_get_cc_attrs_tbl);
 
 static int tpm2_startup(struct tpm_chip *chip)
 {
-	struct tpm_buf *buf __free(kfree) = NULL;
+	struct tpm_buf *buf = tpm_chip_buf(chip);
 
 	dev_info(&chip->dev, "starting up the TPM manually\n");
 
-	buf = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!buf)
-		return -ENOMEM;
-
-	tpm_buf_init(buf, TPM_BUFSIZE);
-	tpm_buf_reset(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_STARTUP);
+	tpm_buf_init(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_STARTUP);
 	tpm_buf_append_u16(buf, TPM2_SU_CLEAR);
-	return tpm_transmit_cmd(chip, buf, 0, "attempting to start the TPM");
+	return tpm_transmit_cmd(chip, 0, "TPM2_Startup");
 }
 
 /**
diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index b963d9a7d361..5b6cb8e258d7 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -173,9 +173,9 @@ static int name_size(const u8 *name)
  */
 int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name)
 {
+	struct tpm_buf *buf = tpm_chip_buf(chip);
 	enum tpm2_mso_type mso = tpm2_handle_mso(handle);
 	off_t offset = TPM_HEADER_SIZE;
-	struct tpm_buf *buf __free(kfree) = NULL;
 	int rc, name_size_alg;
 
 	if (mso != TPM2_MSO_PERSISTENT && mso != TPM2_MSO_VOLATILE &&
@@ -184,15 +184,10 @@ int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name)
 		return sizeof(u32);
 	}
 
-	buf = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!buf)
-		return -ENOMEM;
-
-	tpm_buf_init(buf, TPM_BUFSIZE);
-	tpm_buf_reset(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_READ_PUBLIC);
+	tpm_buf_init(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_READ_PUBLIC);
 	tpm_buf_append_u32(buf, handle);
 
-	rc = tpm_transmit_cmd(chip, buf, 0, "TPM2_ReadPublic");
+	rc = tpm_transmit_cmd(chip, 0, "TPM2_ReadPublic");
 	if (rc)
 		return tpm_ret_to_err(rc);
 
@@ -226,7 +221,6 @@ EXPORT_SYMBOL_GPL(tpm2_read_public);
 /**
  * tpm_buf_append_name() - Append a handle and store TPM name
  * @chip:	TPM chip to use.
- * @buf:	TPM buffer containing the TPM command in-transit.
  * @handle:	TPM handle to be appended.
  * @name:	TPM name of the handle.
  * @name_size:	Size of the TPM name.
@@ -240,9 +234,10 @@ EXPORT_SYMBOL_GPL(tpm2_read_public);
  *
  * Return: 0 on success or ``-EIO`` on failure.
  */
-int tpm_buf_append_name(struct tpm_chip *chip, struct tpm_buf *buf,
-			u32 handle, u8 *name, u16 name_size)
+int tpm_buf_append_name(struct tpm_chip *chip, u32 handle, u8 *name,
+			u16 name_size)
 {
+	struct tpm_buf *buf = tpm_chip_buf(chip);
 #ifdef CONFIG_TCG_TPM2_HMAC
 	struct tpm2_auth *auth;
 	unsigned int slot;
@@ -283,9 +278,10 @@ int tpm_buf_append_name(struct tpm_chip *chip, struct tpm_buf *buf,
 }
 EXPORT_SYMBOL_GPL(tpm_buf_append_name);
 
-void tpm_buf_append_auth(struct tpm_chip *chip, struct tpm_buf *buf,
-			 u8 *passphrase, int passphrase_len)
+void tpm_buf_append_auth(struct tpm_chip *chip, u8 *passphrase,
+			 int passphrase_len)
 {
+	struct tpm_buf *buf = tpm_chip_buf(chip);
 	/* offset tells us where the sessions area begins */
 	int offset = buf->handles * 4 + TPM_HEADER_SIZE;
 	u32 len = 9 + passphrase_len;
@@ -311,7 +307,6 @@ void tpm_buf_append_auth(struct tpm_chip *chip, struct tpm_buf *buf,
 /**
  * tpm_buf_append_hmac_session() - Append a TPM session element
  * @chip: the TPM chip structure
- * @buf: The buffer to be appended
  * @attributes: The session attributes
  * @passphrase: The session authority (NULL if none)
  * @passphrase_len: The length of the session authority (0 if none)
@@ -334,18 +329,18 @@ void tpm_buf_append_auth(struct tpm_chip *chip, struct tpm_buf *buf,
  * will be caused by an incorrect programming model and indicated by a
  * kernel message.
  */
-void tpm_buf_append_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf,
-				 u8 attributes, u8 *passphrase,
-				 int passphrase_len)
+void tpm_buf_append_hmac_session(struct tpm_chip *chip, u8 attributes,
+				 u8 *passphrase, int passphrase_len)
 {
 #ifdef CONFIG_TCG_TPM2_HMAC
+	struct tpm_buf *buf = tpm_chip_buf(chip);
 	u8 nonce[SHA256_DIGEST_SIZE];
 	struct tpm2_auth *auth;
 	u32 len;
 #endif
 
 	if (!tpm2_chip_auth(chip)) {
-		tpm_buf_append_auth(chip, buf, passphrase, passphrase_len);
+		tpm_buf_append_auth(chip, passphrase, passphrase_len);
 		return;
 	}
 
@@ -559,10 +554,9 @@ static int tpm_buf_append_salt(struct tpm_buf *buf, struct tpm_chip *chip,
 /**
  * tpm_buf_fill_hmac_session() - finalize the session HMAC
  * @chip: the TPM chip structure
- * @buf: The buffer to be appended
  *
  * This command must not be called until all of the parameters have
- * been appended to @buf otherwise the computed HMAC will be
+ * been appended to the command buffer otherwise the computed HMAC will be
  * incorrect.
  *
  * This function computes and fills in the session HMAC using the
@@ -572,8 +566,9 @@ static int tpm_buf_append_salt(struct tpm_buf *buf, struct tpm_chip *chip,
  *
  * Ends the authorization session on failure.
  */
-int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
+int tpm_buf_fill_hmac_session(struct tpm_chip *chip)
 {
+	struct tpm_buf *buf = tpm_chip_buf(chip);
 	u32 cc, handles, val;
 	struct tpm2_auth *auth = chip->auth;
 	int i;
@@ -699,23 +694,22 @@ EXPORT_SYMBOL(tpm_buf_fill_hmac_session);
 /**
  * tpm_buf_check_hmac_response() - check the TPM return HMAC for correctness
  * @chip: the TPM chip structure
- * @buf: the original command buffer (which now contains the response)
  * @rc: the return code from tpm_transmit_cmd
  *
- * If @rc is non zero, @buf may not contain an actual return, so @rc
+ * If @rc is non zero, the buffer may not contain an actual return, so @rc
  * is passed through as the return and the session cleaned up and
  * de-allocated if required (this is required if
  * TPM2_SA_CONTINUE_SESSION was not specified as a session flag).
  *
  * If @rc is zero, the response HMAC is computed against the returned
- * @buf and matched to the TPM one in the session area.  If there is a
+ * buffer and matched to the TPM one in the session area.  If there is a
  * mismatch, an error is logged and -EINVAL returned.
  *
  * The reason for this is that the command issue and HMAC check
  * sequence should look like:
  *
  *	rc = tpm_transmit_cmd(...);
- *	rc = tpm_buf_check_hmac_response(&buf, auth, rc);
+ *	rc = tpm_buf_check_hmac_response(chip, rc);
  *	if (rc)
  *		...
  *
@@ -723,9 +717,9 @@ EXPORT_SYMBOL(tpm_buf_fill_hmac_session);
  *
  * Returns: 0 on success or an error.
  */
-int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
-				int rc)
+int tpm_buf_check_hmac_response(struct tpm_chip *chip, int rc)
 {
+	struct tpm_buf *buf = tpm_chip_buf(chip);
 	struct tpm_header *head = (struct tpm_header *)buf->data;
 	struct tpm2_auth *auth = chip->auth;
 	off_t offset_s, offset_p;
@@ -954,8 +948,7 @@ static int tpm2_load_null(struct tpm_chip *chip, u32 *null_key)
  */
 int tpm2_start_auth_session(struct tpm_chip *chip)
 {
-	struct tpm_buf *buf __free(kfree) = NULL;
-	struct tpm2_auth *auth;
+	struct tpm_buf *buf = tpm_chip_buf(chip);
 	u32 null_key;
 	int rc;
 
@@ -964,26 +957,17 @@ int tpm2_start_auth_session(struct tpm_chip *chip)
 		return 0;
 	}
 
-	auth = kzalloc_obj(*auth);
+	struct tpm2_auth *auth __free(kfree_sensitive) = kzalloc_obj(*auth);
 	if (!auth)
 		return -ENOMEM;
 
 	rc = tpm2_load_null(chip, &null_key);
-	if (rc) {
-		kfree_sensitive(auth);
+	if (rc)
 		return rc;
-	}
 
 	auth->session = TPM_HEADER_SIZE;
 
-	buf = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!buf) {
-		kfree_sensitive(auth);
-		return -ENOMEM;
-	}
-
-	tpm_buf_init(buf, TPM_BUFSIZE);
-	tpm_buf_reset(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_START_AUTH_SESS);
+	tpm_buf_init(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_START_AUTH_SESS);
 	/* salt key handle */
 	tpm_buf_append_u32(buf, null_key);
 	/* bind key handle */
@@ -997,7 +981,6 @@ int tpm2_start_auth_session(struct tpm_chip *chip)
 	rc = tpm_buf_append_salt(buf, chip, auth);
 	if (rc) {
 		tpm2_flush_context(chip, null_key);
-		kfree_sensitive(auth);
 		return rc;
 	}
 	/* session type (HMAC, audit or policy) */
@@ -1013,18 +996,13 @@ int tpm2_start_auth_session(struct tpm_chip *chip)
 	/* hash algorithm for session */
 	tpm_buf_append_u16(buf, TPM_ALG_SHA256);
 
-	rc = tpm_ret_to_err(tpm_transmit_cmd(chip, buf, 0, "StartAuthSession"));
-	tpm2_flush_context(chip, null_key);
-
-	if (rc == TPM2_RC_SUCCESS)
+	rc = tpm_ret_to_err(tpm_transmit_cmd(chip, 0, "TPM2_StartAuthSession"));
+	if (!rc)
 		rc = tpm2_parse_start_auth_session(auth, buf);
+	tpm2_flush_context(chip, null_key);
 
-	if (rc == TPM2_RC_SUCCESS) {
-		chip->auth = auth;
-		return 0;
-	}
-
-	kfree_sensitive(auth);
+	if (!rc)
+		chip->auth = no_free_ptr(auth);
 	return rc;
 }
 EXPORT_SYMBOL(tpm2_start_auth_session);
@@ -1064,14 +1042,9 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
 	off_t offset_r = TPM_HEADER_SIZE, offset_t;
 	u16 len = TPM_HEADER_SIZE;
 	u32 total_len = be32_to_cpu(head->length);
-	u32 val, param_len, keyhandle;
-
-	keyhandle = tpm_buf_read_u32(buf, &offset_r);
-	if (handle)
-		*handle = keyhandle;
-	else
-		tpm2_flush_context(chip, keyhandle);
+	u32 val, param_len;
 
+	*handle = tpm_buf_read_u32(buf, &offset_r);
 	param_len = tpm_buf_read_u32(buf, &offset_r);
 	/*
 	 * param_len doesn't include the header, but all the other
@@ -1240,20 +1213,15 @@ static int tpm2_create_primary(struct tpm_chip *chip, u32 hierarchy,
 			       u32 *handle, u8 *name)
 {
 	struct tpm_buf *template __free(kfree) = NULL;
-	struct tpm_buf *buf __free(kfree) = NULL;
+	struct tpm_buf *buf = tpm_chip_buf(chip);
 	int rc;
 
-	buf = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!buf)
-		return -ENOMEM;
-
 	template = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
 	if (!template)
 		return -ENOMEM;
 
-	tpm_buf_init(buf, TPM_BUFSIZE);
-	tpm_buf_reset(buf, TPM2_ST_SESSIONS, TPM2_CC_CREATE_PRIMARY);
-	tpm_buf_init_sized(template, TPM_BUFSIZE);
+	tpm_buf_init(buf, TPM2_ST_SESSIONS, TPM2_CC_CREATE_PRIMARY);
+	tpm_buf_init_sized(template);
 
 	/*
 	 * create the template.  Note: in order for userspace to
@@ -1324,8 +1292,7 @@ static int tpm2_create_primary(struct tpm_chip *chip, u32 hierarchy,
 	/* creation PCR (none) */
 	tpm_buf_append_u32(buf, 0);
 
-	rc = tpm_transmit_cmd(chip, buf, 0,
-			      "attempting to create NULL primary");
+	rc = tpm_transmit_cmd(chip, 0, "TPM2_CreatePrimary");
 
 	if (rc == TPM2_RC_SUCCESS)
 		rc = tpm2_parse_create_primary(chip, buf, handle, hierarchy,
diff --git a/drivers/char/tpm/tpm2-space.c b/drivers/char/tpm/tpm2-space.c
index 1e2c2f904daa..69db63fe71e1 100644
--- a/drivers/char/tpm/tpm2-space.c
+++ b/drivers/char/tpm/tpm2-space.c
@@ -45,22 +45,18 @@ void tpm2_space_free(struct tpm_space *space)
 int tpm2_load_context(struct tpm_chip *chip, const u8 *buf,
 		      unsigned int *offset, u32 *handle)
 {
+	struct tpm_buf *tbuf = tpm_chip_buf(chip);
 	const struct tpm2_context *ctx;
 	unsigned int body_size;
 	int rc;
 
-	struct tpm_buf *tbuf __free(kfree) = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!tbuf)
-		return -ENOMEM;
-
-	tpm_buf_init(tbuf, TPM_BUFSIZE);
-	tpm_buf_reset(tbuf, TPM2_ST_NO_SESSIONS, TPM2_CC_CONTEXT_LOAD);
+	tpm_buf_init(tbuf, TPM2_ST_NO_SESSIONS, TPM2_CC_CONTEXT_LOAD);
 
 	ctx = (const struct tpm2_context *)&buf[*offset];
 	body_size = sizeof(*ctx) + be16_to_cpu(ctx->blob_size);
 	tpm_buf_append(tbuf, &buf[*offset], body_size);
 
-	rc = tpm_transmit_cmd(chip, tbuf, 4, NULL);
+	rc = tpm_transmit_cmd(chip, 4, NULL);
 	if (rc < 0) {
 		dev_warn(&chip->dev, "%s: failed with a system error %d\n",
 			 __func__, rc);
@@ -96,18 +92,14 @@ int tpm2_load_context(struct tpm_chip *chip, const u8 *buf,
 int tpm2_save_context(struct tpm_chip *chip, u32 handle, u8 *buf,
 		      unsigned int buf_size, unsigned int *offset)
 {
+	struct tpm_buf *tbuf = tpm_chip_buf(chip);
 	unsigned int body_size;
 	int rc;
 
-	struct tpm_buf *tbuf __free(kfree) = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!tbuf)
-		return -ENOMEM;
-
-	tpm_buf_init(tbuf, TPM_BUFSIZE);
-	tpm_buf_reset(tbuf, TPM2_ST_NO_SESSIONS, TPM2_CC_CONTEXT_SAVE);
+	tpm_buf_init(tbuf, TPM2_ST_NO_SESSIONS, TPM2_CC_CONTEXT_SAVE);
 	tpm_buf_append_u32(tbuf, handle);
 
-	rc = tpm_transmit_cmd(chip, tbuf, 0, NULL);
+	rc = tpm_transmit_cmd(chip, 0, NULL);
 	if (rc < 0) {
 		dev_warn(&chip->dev, "%s: failed with a system error %d\n",
 			 __func__, rc);
diff --git a/drivers/char/tpm/tpm_tis_core.c b/drivers/char/tpm/tpm_tis_core.c
index 143ef160820e..e4cb11c0073a 100644
--- a/drivers/char/tpm/tpm_tis_core.c
+++ b/drivers/char/tpm/tpm_tis_core.c
@@ -15,6 +15,8 @@
  * This device driver implements the TPM interface as defined in
  * the TCG TPM Interface Spec version 1.2, revision 1.0.
  */
+
+#include <linux/cleanup.h>
 #include <linux/init.h>
 #include <linux/module.h>
 #include <linux/moduleparam.h>
@@ -659,14 +661,12 @@ static void tpm_tis_update_durations(struct tpm_chip *chip,
 
 	/* Try to get a TPM version 1.2 or 1.1 TPM_CAP_VERSION_INFO */
 	rc = tpm1_getcap(chip, TPM_CAP_VERSION_1_2, &cap,
-			 "attempting to determine the 1.2 version",
-			 sizeof(cap.version2));
+			 "TPM_GetCapability(TPM_CAP_VERSION_1_2)", sizeof(cap.version2));
 	if (!rc) {
 		version = &cap.version2.version;
 	} else {
 		rc = tpm1_getcap(chip, TPM_CAP_VERSION_1_1, &cap,
-				 "attempting to determine the 1.1 version",
-				 sizeof(cap.version1));
+				 "TPM_GetCapability(TPM_CAP_VERSION_1_1)", sizeof(cap.version1));
 
 		if (rc)
 			goto out;
@@ -919,7 +919,8 @@ static void tpm_tis_gen_interrupt(struct tpm_chip *chip)
 	if (chip->flags & TPM_CHIP_FLAG_TPM2)
 		ret = tpm2_get_tpm_pt(chip, 0x100, &cap2, desc);
 	else
-		ret = tpm1_getcap(chip, TPM_CAP_PROP_TIS_TIMEOUT, &cap, desc, 0);
+		ret = tpm1_getcap(chip, TPM_CAP_PROP_TIS_TIMEOUT, &cap,
+				  "TPM_GetCapability(TPM_CAP_PROP_TIS_TIMEOUT)", 0);
 
 	if (ret)
 		chip->flags &= ~TPM_CHIP_FLAG_IRQ;
@@ -1371,6 +1372,7 @@ int tpm_tis_resume(struct device *dev)
 	struct tpm_chip *chip = dev_get_drvdata(dev);
 	int ret;
 
+	guard(mutex)(&chip->tpm_mutex);
 	ret = tpm_chip_start(chip);
 	if (ret)
 		return ret;
@@ -1386,10 +1388,7 @@ int tpm_tis_resume(struct device *dev)
 		tpm1_do_selftest(chip);
 
 	tpm_chip_stop(chip);
-
-	ret = tpm_pm_resume(dev);
-	if (ret)
-		return ret;
+	chip->flags &= ~TPM_CHIP_FLAG_SUSPENDED;
 
 	return 0;
 }
diff --git a/drivers/char/tpm/tpm_vtpm_proxy.c b/drivers/char/tpm/tpm_vtpm_proxy.c
index b81fd2a537df..6bb7e098e004 100644
--- a/drivers/char/tpm/tpm_vtpm_proxy.c
+++ b/drivers/char/tpm/tpm_vtpm_proxy.c
@@ -395,25 +395,22 @@ static bool vtpm_proxy_tpm_req_canceled(struct tpm_chip  *chip, u8 status)
 
 static int vtpm_proxy_request_locality(struct tpm_chip *chip, int locality)
 {
-	int rc;
-	const struct tpm_header *header;
 	struct proxy_dev *proxy_dev = dev_get_drvdata(&chip->dev);
+	struct tpm_buf *buf = tpm_chip_buf(chip);
+	const struct tpm_header *header;
+	int rc;
 
-	struct tpm_buf *buf __free(kfree) = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!buf)
-		return -ENOMEM;
-
-	tpm_buf_init(buf, TPM_BUFSIZE);
 	if (chip->flags & TPM_CHIP_FLAG_TPM2)
-		tpm_buf_reset(buf, TPM2_ST_SESSIONS, TPM2_CC_SET_LOCALITY);
+		tpm_buf_init(buf, TPM2_ST_SESSIONS, TPM2_CC_SET_LOCALITY);
 	else
-		tpm_buf_reset(buf, TPM_TAG_RQU_COMMAND, TPM_ORD_SET_LOCALITY);
+		tpm_buf_init(buf, TPM_TAG_RQU_COMMAND, TPM_ORD_SET_LOCALITY);
 
 	tpm_buf_append_u8(buf, locality);
 
 	proxy_dev->state |= STATE_DRIVER_COMMAND;
 
-	rc = tpm_transmit_cmd(chip, buf, 0, "attempting to set locality");
+	rc = tpm_transmit_cmd(chip, 0, chip->flags & TPM_CHIP_FLAG_TPM2 ?
+			      "TPM2_SetLocality" : "TPM_SetLocality");
 
 	proxy_dev->state &= ~STATE_DRIVER_COMMAND;
 
diff --git a/include/linux/tpm.h b/include/linux/tpm.h
index 9c1702015359..1dccc157360a 100644
--- a/include/linux/tpm.h
+++ b/include/linux/tpm.h
@@ -132,6 +132,7 @@ struct tpm_chip {
 	struct hwrng hwrng;
 
 	struct mutex tpm_mutex;	/* tpm is processing */
+	struct tpm_buf buf;
 
 	unsigned long timeout_a; /* jiffies */
 	unsigned long timeout_b; /* jiffies */
@@ -174,6 +175,20 @@ struct tpm_chip {
 #endif
 };
 
+/**
+ * tpm_chip_buf() - Return chip->buf
+ * @chip: TPM chip
+ *
+ * Hold chip->tpm_mutex while using chip->buf. Each command overwrites the
+ * previous response. tpm_put_ops() wipes chip->buf before unlocking.
+ *
+ * Return: A pointer to the chip's command and response buffer.
+ */
+static inline struct tpm_buf *tpm_chip_buf(struct tpm_chip *chip)
+{
+	return &chip->buf;
+}
+
 static inline enum tpm2_mso_type tpm2_handle_mso(u32 handle)
 {
 	return handle >> 24;
@@ -246,8 +261,8 @@ static inline ssize_t tpm_ret_to_err(ssize_t ret)
 extern int tpm_is_tpm2(struct tpm_chip *chip);
 extern __must_check int tpm_try_get_ops(struct tpm_chip *chip);
 extern void tpm_put_ops(struct tpm_chip *chip);
-extern ssize_t tpm_transmit_cmd(struct tpm_chip *chip, struct tpm_buf *buf,
-				size_t min_rsp_body_length, const char *desc);
+ssize_t tpm_transmit_cmd(struct tpm_chip *chip, size_t min_rsp_body_length,
+			 const char *desc);
 extern int tpm_pcr_read(struct tpm_chip *chip, u32 pcr_idx,
 			struct tpm_digest *digest);
 extern int tpm_pcr_extend(struct tpm_chip *chip, u32 pcr_idx,
@@ -307,21 +322,19 @@ static inline struct tpm2_auth *tpm2_chip_auth(struct tpm_chip *chip)
 #endif
 }
 
-int tpm_buf_append_name(struct tpm_chip *chip, struct tpm_buf *buf,
-			u32 handle, u8 *name, u16 name_size);
-void tpm_buf_append_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf,
-				 u8 attributes, u8 *passphrase,
-				 int passphraselen);
-void tpm_buf_append_auth(struct tpm_chip *chip, struct tpm_buf *buf,
-			 u8 *passphrase, int passphraselen);
+int tpm_buf_append_name(struct tpm_chip *chip, u32 handle, u8 *name,
+			u16 name_size);
+void tpm_buf_append_hmac_session(struct tpm_chip *chip, u8 attributes,
+				 u8 *passphrase, int passphraselen);
+void tpm_buf_append_auth(struct tpm_chip *chip, u8 *passphrase,
+			 int passphraselen);
 
 #ifdef CONFIG_TCG_TPM2_HMAC
 
 int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name);
 int tpm2_start_auth_session(struct tpm_chip *chip);
-int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf);
-int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
-				int rc);
+int tpm_buf_fill_hmac_session(struct tpm_chip *chip);
+int tpm_buf_check_hmac_response(struct tpm_chip *chip, int rc);
 void tpm2_end_auth_session(struct tpm_chip *chip);
 #else
 #include <linux/unaligned.h>
@@ -338,15 +351,12 @@ static inline void tpm2_end_auth_session(struct tpm_chip *chip)
 {
 }
 
-static inline int tpm_buf_fill_hmac_session(struct tpm_chip *chip,
-					    struct tpm_buf *buf)
+static inline int tpm_buf_fill_hmac_session(struct tpm_chip *chip)
 {
 	return 0;
 }
 
-static inline int tpm_buf_check_hmac_response(struct tpm_chip *chip,
-					      struct tpm_buf *buf,
-					      int rc)
+static inline int tpm_buf_check_hmac_response(struct tpm_chip *chip, int rc)
 {
 	return rc;
 }
diff --git a/include/linux/tpm_buf.h b/include/linux/tpm_buf.h
index f8c105d8b8bf..9d0ed29570cc 100644
--- a/include/linux/tpm_buf.h
+++ b/include/linux/tpm_buf.h
@@ -1,7 +1,7 @@
 /* SPDX-License-Identifier: GPL-2.0-only */
 /*
- * Following copyright information was take from the original file
- * <include/linux/tpm.h> where the definitions were moved from:
+ * The following copyright information comes from <linux/tpm.h>,
+ * where these definitions originally appeared:
  *
  * Copyright (C) 2004,2007,2008 IBM Corporation
  *
@@ -21,8 +21,11 @@
 #ifndef __LINUX_TPM_BUF_H__
 #define __LINUX_TPM_BUF_H__
 
-#include <linux/types.h>
 #include <linux/bits.h>
+#include <linux/build_bug.h>
+#include <linux/stddef.h>
+#include <linux/tpm_command.h>
+#include <linux/types.h>
 
 enum tpm_buf_flags {
 	/* TPM2B format: */
@@ -40,15 +43,17 @@ struct tpm_buf {
 	u8 handles;
 	u16 length;
 	u16 capacity;
-	u8 data[];
-};
+	u8 data[TPM_BUFSIZE - 2 * sizeof(u8) - 2 * sizeof(u16)];
+} __aligned(4);
+
+static_assert(sizeof(struct tpm_buf) == TPM_BUFSIZE);
+/* The first handle follows the 10-byte TPM header. */
+static_assert((offsetof(struct tpm_buf, data) + TPM_HEADER_SIZE) % sizeof(u32) == 0);
 
-void tpm_buf_init(struct tpm_buf *buf, u16 buf_size);
-void tpm_buf_init_sized(struct tpm_buf *buf, u16 buf_size);
+void tpm_buf_init(struct tpm_buf *buf, u16 tag, u32 ordinal);
 void tpm_buf_reset(struct tpm_buf *buf, u16 tag, u32 ordinal);
-void tpm_buf_reset_sized(struct tpm_buf *buf);
-u16 tpm_buf_length(struct tpm_buf *buf);
-void tpm_buf_append(struct tpm_buf *buf, const u8 *new_data, u16 new_length);
+u16 tpm_buf_length(const struct tpm_buf *buf);
+void tpm_buf_append(struct tpm_buf *buf, const void *new_data, u16 new_length);
 void tpm_buf_append_u8(struct tpm_buf *buf, const u8 value);
 void tpm_buf_append_u16(struct tpm_buf *buf, const u16 value);
 void tpm_buf_append_u32(struct tpm_buf *buf, const u32 value);
diff --git a/include/linux/tpm_command.h b/include/linux/tpm_command.h
index dbf89175aa6b..b52f03442418 100644
--- a/include/linux/tpm_command.h
+++ b/include/linux/tpm_command.h
@@ -413,7 +413,7 @@ struct tpm2_get_cap_out {
 struct tpm2_pcr_selection {
 	__be16 hash_alg;
 	u8 size_of_select;
-	u8 pcr_select[3];
+	u8 pcr_select[] __counted_by(size_of_select);
 } __packed;
 
 struct tpm2_context {
diff --git a/security/keys/trusted-keys/trusted_tpm1.c b/security/keys/trusted-keys/trusted_tpm1.c
index 3b7af11d30c4..4c36a189d28c 100644
--- a/security/keys/trusted-keys/trusted_tpm1.c
+++ b/security/keys/trusted-keys/trusted_tpm1.c
@@ -314,31 +314,16 @@ static int TSS_checkhmac2(unsigned char *buffer,
 	return 0;
 }
 
-/*
- * For key specific tpm requests, we will generate and send our
- * own TPM command packets using the drivers send function.
- */
-static int trusted_tpm_send(struct tpm_buf *buf)
+static int trusted_tpm_send(const char *desc)
 {
+	struct tpm_buf *buf = tpm_chip_buf(chip);
 	int rc;
 
-	if (!chip)
-		return -ENODEV;
-
-	rc = tpm_try_get_ops(chip);
-	if (rc)
-		return rc;
-
 	dump_tpm_buf(buf->data);
-	rc = tpm_transmit_cmd(chip, buf, 4, "sending data");
+	rc = tpm_transmit_cmd(chip, 4, desc);
 	dump_tpm_buf(buf->data);
 
-	if (rc > 0)
-		/* TPM error */
-		rc = -EPERM;
-
-	tpm_put_ops(chip);
-	return rc;
+	return rc > 0 ? -EPERM : rc;
 }
 
 /*
@@ -358,9 +343,9 @@ static int pcrlock(const int pcrnum)
 /*
  * Create an object specific authorisation protocol (OSAP) session
  */
-static int osap(struct tpm_buf *tb, struct osapsess *s,
-		const unsigned char *key, uint16_t type, uint32_t handle)
+static int osap(struct osapsess *s, const u8 *key, u16 type, u32 handle)
 {
+	struct tpm_buf *tb = tpm_chip_buf(chip);
 	unsigned char enonce[TPM_NONCE_SIZE];
 	unsigned char ononce[TPM_NONCE_SIZE];
 	int ret;
@@ -372,20 +357,27 @@ static int osap(struct tpm_buf *tb, struct osapsess *s,
 	if (ret != TPM_NONCE_SIZE)
 		return -EIO;
 
-	tpm_buf_reset(tb, TPM_TAG_RQU_COMMAND, TPM_ORD_OSAP);
+	ret = tpm_try_get_ops(chip);
+	if (ret)
+		return ret;
+
+	tpm_buf_init(tb, TPM_TAG_RQU_COMMAND, TPM_ORD_OSAP);
 	tpm_buf_append_u16(tb, type);
 	tpm_buf_append_u32(tb, handle);
 	tpm_buf_append(tb, ononce, TPM_NONCE_SIZE);
 
-	ret = trusted_tpm_send(tb);
-	if (ret < 0)
+	ret = trusted_tpm_send("TPM_OSAP");
+	if (ret < 0) {
+		tpm_put_ops(chip);
 		return ret;
+	}
 
 	s->handle = LOAD32(tb->data, TPM_DATA_OFFSET);
 	memcpy(s->enonce, &(tb->data[TPM_DATA_OFFSET + sizeof(uint32_t)]),
 	       TPM_NONCE_SIZE);
 	memcpy(enonce, &(tb->data[TPM_DATA_OFFSET + sizeof(uint32_t) +
 				  TPM_NONCE_SIZE]), TPM_NONCE_SIZE);
+	tpm_put_ops(chip);
 	return TSS_rawhmac(s->secret, key, SHA1_DIGEST_SIZE, TPM_NONCE_SIZE,
 			   enonce, TPM_NONCE_SIZE, ononce, 0, 0);
 }
@@ -393,22 +385,23 @@ static int osap(struct tpm_buf *tb, struct osapsess *s,
 /*
  * Create an object independent authorisation protocol (oiap) session
  */
-static int oiap(struct tpm_buf *tb, uint32_t *handle, unsigned char *nonce)
+static int oiap(u32 *handle, u8 *nonce)
 {
+	struct tpm_buf *tb = tpm_chip_buf(chip);
 	int ret;
 
-	if (!chip)
-		return -ENODEV;
-
-	tpm_buf_reset(tb, TPM_TAG_RQU_COMMAND, TPM_ORD_OIAP);
-	ret = trusted_tpm_send(tb);
-	if (ret < 0)
+	ret = tpm_try_get_ops(chip);
+	if (ret)
 		return ret;
 
-	*handle = LOAD32(tb->data, TPM_DATA_OFFSET);
-	memcpy(nonce, &tb->data[TPM_DATA_OFFSET + sizeof(uint32_t)],
-	       TPM_NONCE_SIZE);
-	return 0;
+	tpm_buf_init(tb, TPM_TAG_RQU_COMMAND, TPM_ORD_OIAP);
+	ret = trusted_tpm_send("TPM_OIAP");
+	if (!ret) {
+		*handle = LOAD32(tb->data, TPM_DATA_OFFSET);
+		memcpy(nonce, &tb->data[TPM_DATA_OFFSET + sizeof(uint32_t)], TPM_NONCE_SIZE);
+	}
+	tpm_put_ops(chip);
+	return ret;
 }
 
 struct tpm_digests {
@@ -423,13 +416,11 @@ struct tpm_digests {
  * Have the TPM seal(encrypt) the trusted key, possibly based on
  * Platform Configuration Registers (PCRs). AUTH1 for sealing key.
  */
-static int tpm_seal(struct tpm_buf *tb, uint16_t keytype,
-		    uint32_t keyhandle, const unsigned char *keyauth,
-		    const unsigned char *data, uint32_t datalen,
-		    unsigned char *blob, uint32_t *bloblen,
-		    const unsigned char *blobauth,
-		    const unsigned char *pcrinfo, uint32_t pcrinfosize)
+static int tpm_seal(u16 keytype, u32 keyhandle, const u8 *keyauth,
+		    const u8 *data, u32 datalen, u8 *blob, u32 *bloblen,
+		    const u8 *blobauth, const u8 *pcrinfo, u32 pcrinfosize)
 {
+	struct tpm_buf *tb = tpm_chip_buf(chip);
 	struct osapsess sess;
 	struct tpm_digests *td;
 	unsigned char cont;
@@ -448,7 +439,7 @@ static int tpm_seal(struct tpm_buf *tb, uint16_t keytype,
 		return -ENOMEM;
 
 	/* get session for sealing key */
-	ret = osap(tb, &sess, keyauth, keytype, keyhandle);
+	ret = osap(&sess, keyauth, keytype, keyhandle);
 	if (ret < 0)
 		goto out;
 	dump_sess(&sess);
@@ -498,7 +489,11 @@ static int tpm_seal(struct tpm_buf *tb, uint16_t keytype,
 		goto out;
 
 	/* build and send the TPM request packet */
-	tpm_buf_reset(tb, TPM_TAG_RQU_AUTH1_COMMAND, TPM_ORD_SEAL);
+	ret = tpm_try_get_ops(chip);
+	if (ret)
+		goto out;
+
+	tpm_buf_init(tb, TPM_TAG_RQU_AUTH1_COMMAND, TPM_ORD_SEAL);
 	tpm_buf_append_u32(tb, keyhandle);
 	tpm_buf_append(tb, td->encauth, SHA1_DIGEST_SIZE);
 	tpm_buf_append_u32(tb, pcrinfosize);
@@ -510,9 +505,9 @@ static int tpm_seal(struct tpm_buf *tb, uint16_t keytype,
 	tpm_buf_append_u8(tb, cont);
 	tpm_buf_append(tb, td->pubauth, SHA1_DIGEST_SIZE);
 
-	ret = trusted_tpm_send(tb);
+	ret = trusted_tpm_send("TPM_Seal");
 	if (ret < 0)
-		goto out;
+		goto out_put;
 
 	/* calculate the size of the returned Blob */
 	sealinfosize = LOAD32(tb->data, TPM_DATA_OFFSET + sizeof(uint32_t));
@@ -531,6 +526,8 @@ static int tpm_seal(struct tpm_buf *tb, uint16_t keytype,
 		memcpy(blob, tb->data + TPM_DATA_OFFSET, storedsize);
 		*bloblen = storedsize;
 	}
+out_put:
+	tpm_put_ops(chip);
 out:
 	kfree_sensitive(td);
 	return ret;
@@ -539,12 +536,10 @@ static int tpm_seal(struct tpm_buf *tb, uint16_t keytype,
 /*
  * use the AUTH2_COMMAND form of unseal, to authorize both key and blob
  */
-static int tpm_unseal(struct tpm_buf *tb,
-		      uint32_t keyhandle, const unsigned char *keyauth,
-		      const unsigned char *blob, int bloblen,
-		      const unsigned char *blobauth,
-		      unsigned char *data, unsigned int *datalen)
+static int tpm_unseal(u32 keyhandle, const u8 *keyauth, const u8 *blob,
+		      int bloblen, const u8 *blobauth, u8 *data, u32 *datalen)
 {
+	struct tpm_buf *tb = tpm_chip_buf(chip);
 	unsigned char nonceodd[TPM_NONCE_SIZE];
 	unsigned char enonce1[TPM_NONCE_SIZE];
 	unsigned char enonce2[TPM_NONCE_SIZE];
@@ -557,12 +552,12 @@ static int tpm_unseal(struct tpm_buf *tb,
 	int ret;
 
 	/* sessions for unsealing key and data */
-	ret = oiap(tb, &authhandle1, enonce1);
+	ret = oiap(&authhandle1, enonce1);
 	if (ret < 0) {
 		pr_info("oiap failed (%d)\n", ret);
 		return ret;
 	}
-	ret = oiap(tb, &authhandle2, enonce2);
+	ret = oiap(&authhandle2, enonce2);
 	if (ret < 0) {
 		pr_info("oiap failed (%d)\n", ret);
 		return ret;
@@ -589,7 +584,11 @@ static int tpm_unseal(struct tpm_buf *tb,
 		return ret;
 
 	/* build and send TPM request packet */
-	tpm_buf_reset(tb, TPM_TAG_RQU_AUTH2_COMMAND, TPM_ORD_UNSEAL);
+	ret = tpm_try_get_ops(chip);
+	if (ret)
+		return ret;
+
+	tpm_buf_init(tb, TPM_TAG_RQU_AUTH2_COMMAND, TPM_ORD_UNSEAL);
 	tpm_buf_append_u32(tb, keyhandle);
 	tpm_buf_append(tb, blob, bloblen);
 	tpm_buf_append_u32(tb, authhandle1);
@@ -601,11 +600,9 @@ static int tpm_unseal(struct tpm_buf *tb,
 	tpm_buf_append_u8(tb, cont);
 	tpm_buf_append(tb, authdata2, SHA1_DIGEST_SIZE);
 
-	ret = trusted_tpm_send(tb);
-	if (ret < 0) {
-		pr_info("authhmac failed (%d)\n", ret);
-		return ret;
-	}
+	ret = trusted_tpm_send("TPM_Unseal");
+	if (ret < 0)
+		goto out_put;
 
 	*datalen = LOAD32(tb->data, TPM_DATA_OFFSET);
 	ret = TSS_checkhmac2(tb->data, ordinal, nonceodd,
@@ -616,10 +613,12 @@ static int tpm_unseal(struct tpm_buf *tb,
 			     0);
 	if (ret < 0) {
 		pr_info("TSS_checkhmac2 failed (%d)\n", ret);
-		return ret;
+		goto out_put;
 	}
 	memcpy(data, tb->data + TPM_DATA_OFFSET + sizeof(uint32_t), *datalen);
-	return 0;
+out_put:
+	tpm_put_ops(chip);
+	return ret;
 }
 
 /*
@@ -631,19 +630,12 @@ static int key_seal(struct trusted_key_payload *p,
 	struct trusted_key_tpm *private = o->private;
 	int ret;
 
-	struct tpm_buf *tb __free(kfree) = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!tb)
-		return -ENOMEM;
-
-	tpm_buf_init(tb, TPM_BUFSIZE);
-
 	/* include migratable flag at end of sealed key */
 	p->key[p->key_len] = p->migratable;
 
-	ret = tpm_seal(tb, o->keytype, private->keyhandle, private->keyauth,
+	ret = tpm_seal(o->keytype, private->keyhandle, private->keyauth,
 		       p->key, p->key_len + 1, p->blob, &p->blob_len,
-		       private->blobauth, private->pcrinfo,
-		       private->pcrinfo_len);
+		       private->blobauth, private->pcrinfo, private->pcrinfo_len);
 	if (ret < 0)
 		pr_info("srkseal failed (%d)\n", ret);
 
@@ -659,13 +651,7 @@ static int key_unseal(struct trusted_key_payload *p,
 	struct trusted_key_tpm *private = o->private;
 	int ret;
 
-	struct tpm_buf *tb __free(kfree) = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!tb)
-		return -ENOMEM;
-
-	tpm_buf_init(tb, TPM_BUFSIZE);
-
-	ret = tpm_unseal(tb, private->keyhandle, private->keyauth, p->blob,
+	ret = tpm_unseal(private->keyhandle, private->keyauth, p->blob,
 			 p->blob_len, private->blobauth, p->key, &p->key_len);
 	if (ret < 0)
 		pr_info("srkunseal failed (%d)\n", ret);
diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index 6532c5a69e9a..b7df2cad983a 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -242,8 +242,7 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
 		      struct trusted_key_options *options)
 {
 	struct trusted_key_tpm *private = options->private;
-	struct tpm_buf *sized __free(kfree) = NULL;
-	struct tpm_buf *buf __free(kfree) = NULL;
+	struct tpm_buf *buf = tpm_chip_buf(chip);
 	u8 parent_name[TPM2_MAX_NAME_SIZE];
 	off_t offset = TPM_HEADER_SIZE;
 	u16 parent_name_size = 0;
@@ -274,64 +273,40 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
 	if (rc)
 		goto out_put;
 
-	buf = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!buf) {
-		rc = -ENOMEM;
-		tpm2_end_auth_session(chip);
-		goto out_put;
-	}
+	tpm_buf_init(buf, TPM2_ST_SESSIONS, TPM2_CC_CREATE);
 
-	tpm_buf_init(buf, TPM_BUFSIZE);
-	tpm_buf_reset(buf, TPM2_ST_SESSIONS, TPM2_CC_CREATE);
-
-	sized = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!sized) {
-		rc = -ENOMEM;
-		tpm2_end_auth_session(chip);
-		goto out_put;
-	}
-
-	tpm_buf_init_sized(sized, TPM_BUFSIZE);
-
-	rc = tpm_buf_append_name(chip, buf, private->keyhandle, parent_name, parent_name_size);
+	rc = tpm_buf_append_name(chip, private->keyhandle, parent_name, parent_name_size);
 	if (rc)
 		goto out;
 
-	tpm_buf_append_hmac_session(chip, buf, TPM2_SA_DECRYPT,
+	tpm_buf_append_hmac_session(chip, TPM2_SA_DECRYPT,
 				    private->keyauth, TPM_DIGEST_SIZE);
 
 	/* sensitive */
-	tpm_buf_append_u16(sized, private->blobauth_len);
-
-	if (private->blobauth_len)
-		tpm_buf_append(sized, private->blobauth, private->blobauth_len);
-
-	tpm_buf_append_u16(sized, payload->key_len);
-	tpm_buf_append(sized, payload->key, payload->key_len);
-	tpm_buf_append(buf, sized->data, sized->length);
+	tpm_buf_append_u16(buf, 2 * sizeof(u16) + private->blobauth_len + payload->key_len);
+	tpm_buf_append_u16(buf, private->blobauth_len);
+	tpm_buf_append(buf, private->blobauth, private->blobauth_len);
+	tpm_buf_append_u16(buf, payload->key_len);
+	tpm_buf_append(buf, payload->key, payload->key_len);
 
 	/* public */
-	tpm_buf_reset_sized(sized);
-	tpm_buf_append_u16(sized, TPM_ALG_KEYEDHASH);
-	tpm_buf_append_u16(sized, hash);
+	tpm_buf_append_u16(buf, 5 * sizeof(u16) + sizeof(u32) + private->policydigest_len);
+	tpm_buf_append_u16(buf, TPM_ALG_KEYEDHASH);
+	tpm_buf_append_u16(buf, hash);
 
 	/* key properties */
 	flags = 0;
 	flags |= private->policydigest_len ? 0 : TPM2_OA_USER_WITH_AUTH;
 	flags |= payload->migratable ? 0 : (TPM2_OA_FIXED_TPM | TPM2_OA_FIXED_PARENT);
-	tpm_buf_append_u32(sized, flags);
+	tpm_buf_append_u32(buf, flags);
 
 	/* policy */
-	tpm_buf_append_u16(sized, private->policydigest_len);
-	if (private->policydigest_len)
-		tpm_buf_append(sized, private->policydigest,
-			       private->policydigest_len);
+	tpm_buf_append_u16(buf, private->policydigest_len);
+	tpm_buf_append(buf, private->policydigest, private->policydigest_len);
 
 	/* public parameters */
-	tpm_buf_append_u16(sized, TPM_ALG_NULL);
-	tpm_buf_append_u16(sized, 0);
-
-	tpm_buf_append(buf, sized->data, sized->length);
+	tpm_buf_append_u16(buf, TPM_ALG_NULL);
+	tpm_buf_append_u16(buf, 0);
 
 	/* outside info */
 	tpm_buf_append_u16(buf, 0);
@@ -345,12 +320,12 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
 		goto out;
 	}
 
-	rc = tpm_buf_fill_hmac_session(chip, buf);
+	rc = tpm_buf_fill_hmac_session(chip);
 	if (rc)
 		goto out;
 
-	rc = tpm_transmit_cmd(chip, buf, 4, "sealing data");
-	rc = tpm_buf_check_hmac_response(chip, buf, rc);
+	rc = tpm_transmit_cmd(chip, 4, "TPM2_Create");
+	rc = tpm_buf_check_hmac_response(chip, rc);
 	if (rc)
 		goto out;
 
@@ -397,7 +372,7 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
 			 u32 *blob_handle)
 {
 	struct trusted_key_tpm *private = options->private;
-	struct tpm_buf *buf __free(kfree) = NULL;
+	struct tpm_buf *buf = tpm_chip_buf(chip);
 	u8 *decoded_blob __free(kfree) = NULL;
 	u8 parent_name[TPM2_MAX_NAME_SIZE];
 	u16 parent_name_size = 0;
@@ -462,20 +437,13 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
 	if (rc)
 		return rc;
 
-	buf = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!buf) {
-		tpm2_end_auth_session(chip);
-		return -ENOMEM;
-	}
-
-	tpm_buf_init(buf, TPM_BUFSIZE);
-	tpm_buf_reset(buf, TPM2_ST_SESSIONS, TPM2_CC_LOAD);
+	tpm_buf_init(buf, TPM2_ST_SESSIONS, TPM2_CC_LOAD);
 
-	rc = tpm_buf_append_name(chip, buf, private->keyhandle, parent_name, parent_name_size);
+	rc = tpm_buf_append_name(chip, private->keyhandle, parent_name, parent_name_size);
 	if (rc)
 		return rc;
 
-	tpm_buf_append_hmac_session(chip, buf, 0, private->keyauth,
+	tpm_buf_append_hmac_session(chip, 0, private->keyauth,
 				    TPM_DIGEST_SIZE);
 
 	tpm_buf_append(buf, blob, blob_len);
@@ -485,12 +453,12 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
 		return -E2BIG;
 	}
 
-	rc = tpm_buf_fill_hmac_session(chip, buf);
+	rc = tpm_buf_fill_hmac_session(chip);
 	if (rc)
 		return rc;
 
-	rc = tpm_transmit_cmd(chip, buf, 4, "loading blob");
-	rc = tpm_buf_check_hmac_response(chip, buf, rc);
+	rc = tpm_transmit_cmd(chip, 4, "TPM2_Load");
+	rc = tpm_buf_check_hmac_response(chip, rc);
 	if (!rc)
 		*blob_handle = be32_to_cpup(
 			(__be32 *)&buf->data[TPM_HEADER_SIZE]);
@@ -517,7 +485,7 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 {
 	struct trusted_key_tpm *private = options->private;
 	struct tpm_header *head;
-	struct tpm_buf *buf __free(kfree) = NULL;
+	struct tpm_buf *buf = tpm_chip_buf(chip);
 	u8 blob_name[TPM2_MAX_NAME_SIZE];
 	u16 blob_name_size = 0;
 	u16 data_len;
@@ -536,21 +504,14 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 	if (rc)
 		return rc;
 
-	buf = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!buf) {
-		tpm2_end_auth_session(chip);
-		return -ENOMEM;
-	}
-
-	tpm_buf_init(buf, TPM_BUFSIZE);
-	tpm_buf_reset(buf, TPM2_ST_SESSIONS, TPM2_CC_UNSEAL);
+	tpm_buf_init(buf, TPM2_ST_SESSIONS, TPM2_CC_UNSEAL);
 
-	rc = tpm_buf_append_name(chip, buf, blob_handle, blob_name, blob_name_size);
+	rc = tpm_buf_append_name(chip, blob_handle, blob_name, blob_name_size);
 	if (rc)
 		return rc;
 
 	if (!private->policyhandle) {
-		tpm_buf_append_hmac_session(chip, buf, TPM2_SA_ENCRYPT,
+		tpm_buf_append_hmac_session(chip, TPM2_SA_ENCRYPT,
 					    private->blobauth,
 					    private->blobauth_len);
 	} else {
@@ -569,7 +530,7 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 				     NULL /* nonce */, 0, 0,
 				     private->blobauth, private->blobauth_len);
 		if (tpm2_chip_auth(chip)) {
-			tpm_buf_append_hmac_session(chip, buf, TPM2_SA_ENCRYPT,
+			tpm_buf_append_hmac_session(chip, TPM2_SA_ENCRYPT,
 						    NULL, 0);
 		} else  {
 			offset = buf->handles * 4 + TPM_HEADER_SIZE;
@@ -579,12 +540,12 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 		}
 	}
 
-	rc = tpm_buf_fill_hmac_session(chip, buf);
+	rc = tpm_buf_fill_hmac_session(chip);
 	if (rc)
 		return rc;
 
-	rc = tpm_transmit_cmd(chip, buf, 6, "unsealing");
-	rc = tpm_buf_check_hmac_response(chip, buf, rc);
+	rc = tpm_transmit_cmd(chip, 6, "TPM2_Unseal");
+	rc = tpm_buf_check_hmac_response(chip, rc);
 
 	if (!rc) {
 		data_len = be16_to_cpup(
-- 
2.47.3


