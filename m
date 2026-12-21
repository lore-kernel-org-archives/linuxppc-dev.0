Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 436A4606A681
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 06:52:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lhtu8HLG
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jt8873wygz3bxL;
	Mon, 21 Dec 2026 17:52:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797835943;
	cv=none; b=VCTzulgdPsmu2TeIQ7yvgtOVaTAgcRfmTGMeO0CPoYyAbyZoIIPo6D0iXkxXS2s5RCoh/J4rgHCJBT1wgirEK7VbdMhifcXgew2ys1gWv+Xr+XMYFQsj/C0lGrHIBphKp51WEF6Y8fgL9i5r2speQ46cDQQ/eqmB1Z+uitgpIM80gKmqWJ7uNlI0dj2yv9Pq26kWtB5Doq5xvIObRudm0nTEN8cHsj59SzmGo+pS3eSzqaCh3OfCpB8p1YHoftxErb7qVq3I8ykyezDycikZg9gTXzoSR7GAEMhEg8NGvo630T4DCpJBmYNuBSHAPp1QKGcbrFCwc0jjGuVw03gJ3g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797835943; c=relaxed/relaxed;
	bh=ncftUmSUol7SVMQ0NNX9xv+2XeddRD1ffyeRHPr+l9s=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=VQuVfNQxhyi7xCfw/Ae27U5Geh3lOZMSZaAdr52ZgHZAm0e43A3xH9YFUon3xIMntUeIEJD2freggwTmGw8S/Xelngfn6Jq6P0U52PxtjNbFLKZI8Wqz9bCfAGt4W+7uIQFCnaRWk1C0JsWbvuXkQelKzUy5YxtwvJfq9ZMcYd2CMDU+2ng33M4AFkinef1iamP8vp+Y1pPAIz1mUOBG4LNLBjm99Yp1Aj8FmdI4oLtcP9pxFn4oF9grqj0+zcq/v6HeXRedFXzKD38+qmcHvNdkUmzlCDwHJsHtjW1prdqafBBmrdQe/boyoehnmlM/OV5uUXh4lSLBKfvVHhueOg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lhtu8HLG; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lhtu8HLG;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jt88608Nnz2ybQ
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 17:52:22 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id B5FEE6183D;
	Mon, 21 Dec 2026 06:52:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id ED8621F000DC;
	Mon, 21 Dec 2026 06:52:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797835939;
	bh=ncftUmSUol7SVMQ0NNX9xv+2XeddRD1ffyeRHPr+l9s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lhtu8HLG4rvNXh7mCNwq4fdiUoCrmH1O1G5MlA3LQoDdPwtF0OrQxnN2+l0Tpvamn
	 kFhbHfC+omywDrEOEPiHLK7wA4MSKKmuS7bR4oNBpU3VcL2E33pxljAtBVrF8/HLuV
	 JCipzZhNEilS8MQfDM3MzjBYV1HtU8SQBO3MQehAaGECKJVEW3lPJujs1N/iaZ/Eg4
	 6x4Ba6vaSFjc2TVdJhhNKlEQYIpEP4He9wKU96nRUD8yntLsDX8qGLzVfFFl+hU9k8
	 Ww3JoVN5Js4uY65xvFL/I8Wcpzg7YbG07r8EhE5nWhMNgaWYaHnlG/ALFw50P04Gen
	 3GsHmQSLZe4VQ==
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
Subject: [PATCH v3 04/15] tpm: Simplify TPM2 space setup and /dev/tpmrmX cleanup
Date: Mon, 21 Dec 2026 08:51:38 +0200
Message-ID: <20261221065150.3010904-5-jarkko@kernel.org>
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

The two 16 KiB buffers in a TPM space have the same lifetime. Allocate
both in one object with kvzalloc_obj() so they need not be physically
contiguous. Group the handle tables separately so copying them cannot
overwrite the pointer to the buffers.

Pair tpm2_space_init() with tpm2_space_free() for the chip and each
open file. Flush sessions before freeing the buffers in tpmrm_release().

Store the device returned by device_create() in chip->rm_dev and call
device_unregister() instead of device_destroy(). Use tpm_dev_exit() in
tpm-dev.c for registration failure and unbind.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm-chip.c   |  14 ++--
 drivers/char/tpm/tpm-dev.c    |  11 +++
 drivers/char/tpm/tpm.h        |   6 +-
 drivers/char/tpm/tpm2-space.c | 134 +++++++++++++++-------------------
 drivers/char/tpm/tpmrm-dev.c  |  14 +++-
 include/linux/tpm.h           |  11 +--
 include/linux/tpm_command.h   |   3 -
 7 files changed, 94 insertions(+), 99 deletions(-)

diff --git a/drivers/char/tpm/tpm-chip.c b/drivers/char/tpm/tpm-chip.c
index 136880f4b1d9..610bb0a23c6a 100644
--- a/drivers/char/tpm/tpm-chip.c
+++ b/drivers/char/tpm/tpm-chip.c
@@ -220,8 +220,7 @@ static void tpm_dev_release(struct device *dev)
 	idr_remove(&dev_nums_idr, chip->dev_num);
 	mutex_unlock(&idr_lock);
 
-	kfree(chip->work_space.context_buf);
-	kfree(chip->work_space.session_buf);
+	tpm2_space_free(&chip->work_space);
 #ifdef CONFIG_TCG_TPM2_HMAC
 	kfree_sensitive(chip->auth);
 #endif
@@ -312,7 +311,7 @@ struct tpm_chip *tpm_chip_alloc(struct device *pdev,
 	cdev_init(&chip->cdev, &tpm_fops);
 	chip->cdev.owner = THIS_MODULE;
 
-	rc = tpm2_init_space(&chip->work_space, TPM2_SPACE_BUFFER_SIZE);
+	rc = tpm2_space_init(&chip->work_space);
 	if (rc) {
 		rc = -ENOMEM;
 		goto out;
@@ -393,6 +392,7 @@ static int tpm_add_char_device(struct tpm_chip *chip)
 			cdev_del(&chip->cdevs);
 			goto err_del_cdev;
 		}
+		chip->rm_dev = dev;
 	}
 
 	/* Make the chip available. */
@@ -403,13 +403,13 @@ static int tpm_add_char_device(struct tpm_chip *chip)
 	return 0;
 
 err_del_cdev:
-	cdev_device_del(&chip->cdev, &chip->dev);
+	tpm_dev_exit(chip);
 	return rc;
 }
 
 static void tpm_del_char_device(struct tpm_chip *chip)
 {
-	cdev_device_del(&chip->cdev, &chip->dev);
+	tpm_dev_exit(chip);
 
 	/* Make the chip unavailable. */
 	mutex_lock(&idr_lock);
@@ -644,10 +644,6 @@ void tpm_chip_unregister(struct tpm_chip *chip)
 	if (tpm_is_hwrng_enabled(chip))
 		hwrng_unregister(&chip->hwrng);
 	tpm_bios_log_teardown(chip);
-	if (chip->flags & TPM_CHIP_FLAG_TPM2 && !tpm_is_firmware_upgrade(chip)) {
-		device_destroy(&tpmrm_class, chip->cdevs.dev);
-		cdev_del(&chip->cdevs);
-	}
 	tpm_del_char_device(chip);
 }
 EXPORT_SYMBOL_GPL(tpm_chip_unregister);
diff --git a/drivers/char/tpm/tpm-dev.c b/drivers/char/tpm/tpm-dev.c
index 9c2f0ad826be..e3b6dc75e46b 100644
--- a/drivers/char/tpm/tpm-dev.c
+++ b/drivers/char/tpm/tpm-dev.c
@@ -67,3 +67,14 @@ const struct file_operations tpm_fops = {
 	.poll = tpm_common_poll,
 	.release = tpm_release,
 };
+
+void tpm_dev_exit(struct tpm_chip *chip)
+{
+	if (chip->rm_dev) {
+		device_unregister(chip->rm_dev);
+		chip->rm_dev = NULL;
+		cdev_del(&chip->cdevs);
+	}
+
+	cdev_device_del(&chip->cdev, &chip->dev);
+}
diff --git a/drivers/char/tpm/tpm.h b/drivers/char/tpm/tpm.h
index 557bda0e3b41..b33da8f4be6c 100644
--- a/drivers/char/tpm/tpm.h
+++ b/drivers/char/tpm/tpm.h
@@ -61,6 +61,7 @@ extern struct idr dev_nums_idr;
 ssize_t tpm_transmit(struct tpm_chip *chip, u8 *buf, size_t bufsiz);
 int tpm_get_timeouts(struct tpm_chip *);
 int tpm_auto_startup(struct tpm_chip *chip);
+void tpm_dev_exit(struct tpm_chip *chip);
 
 int tpm1_pm_suspend(struct tpm_chip *chip, u32 tpm_suspend_pcr);
 int tpm1_auto_startup(struct tpm_chip *chip);
@@ -130,8 +131,9 @@ static inline unsigned int tpm2_cmd_handles(u32 attrs)
 	return (attrs >> TPM2_CC_ATTR_CHANDLES) & GENMASK(2, 0);
 }
 
-int tpm2_init_space(struct tpm_space *space, unsigned int buf_size);
-void tpm2_del_space(struct tpm_chip *chip, struct tpm_space *space);
+int tpm2_space_init(struct tpm_space *space);
+void tpm2_space_free(struct tpm_space *space);
+void tpm2_space_flush(struct tpm_chip *chip, const struct tpm_space *space);
 void tpm2_flush_space(struct tpm_chip *chip);
 int tpm2_prepare_space(struct tpm_chip *chip, const struct tpm_space *space,
 		       u8 *cmd, size_t cmdsiz);
diff --git a/drivers/char/tpm/tpm2-space.c b/drivers/char/tpm/tpm2-space.c
index 9d5186e52146..1e2c2f904daa 100644
--- a/drivers/char/tpm/tpm2-space.c
+++ b/drivers/char/tpm/tpm2-space.c
@@ -12,47 +12,34 @@
  */
 
 #include <linux/gfp.h>
+#include <linux/sizes.h>
 #include <linux/unaligned.h>
 #include "tpm.h"
 
-static void tpm2_flush_sessions(struct tpm_chip *chip, struct tpm_space *space)
+struct tpm_space_buffers {
+	u8 context[SZ_16K];
+	u8 session[SZ_16K];
+};
+
+void tpm2_space_flush(struct tpm_chip *chip, const struct tpm_space *space)
 {
 	int i;
 
-	for (i = 0; i < ARRAY_SIZE(space->session_tbl); i++) {
-		if (space->session_tbl[i])
-			tpm2_flush_context(chip, space->session_tbl[i]);
+	for (i = 0; i < ARRAY_SIZE(space->handles.session); i++) {
+		if (space->handles.session[i])
+			tpm2_flush_context(chip, space->handles.session[i]);
 	}
 }
 
-int tpm2_init_space(struct tpm_space *space, unsigned int buf_size)
+int tpm2_space_init(struct tpm_space *space)
 {
-	space->context_buf = kzalloc(buf_size, GFP_KERNEL);
-	if (!space->context_buf)
-		return -ENOMEM;
-
-	space->session_buf = kzalloc(buf_size, GFP_KERNEL);
-	if (space->session_buf == NULL) {
-		kfree(space->context_buf);
-		/* Prevent caller getting a dangling pointer. */
-		space->context_buf = NULL;
-		return -ENOMEM;
-	}
-
-	space->buf_size = buf_size;
-	return 0;
+	space->buffers = kvzalloc_obj(*space->buffers);
+	return space->buffers ? 0 : -ENOMEM;
 }
 
-void tpm2_del_space(struct tpm_chip *chip, struct tpm_space *space)
+void tpm2_space_free(struct tpm_space *space)
 {
-
-	if (tpm_try_get_ops(chip) == 0) {
-		tpm2_flush_sessions(chip, space);
-		tpm_put_ops(chip);
-	}
-
-	kfree(space->context_buf);
-	kfree(space->session_buf);
+	kvfree(space->buffers);
 }
 
 int tpm2_load_context(struct tpm_chip *chip, const u8 *buf,
@@ -149,11 +136,11 @@ void tpm2_flush_space(struct tpm_chip *chip)
 	struct tpm_space *space = &chip->work_space;
 	int i;
 
-	for (i = 0; i < ARRAY_SIZE(space->context_tbl); i++)
-		if (space->context_tbl[i] && ~space->context_tbl[i])
-			tpm2_flush_context(chip, space->context_tbl[i]);
+	for (i = 0; i < ARRAY_SIZE(space->handles.context); i++)
+		if (space->handles.context[i] && ~space->handles.context[i])
+			tpm2_flush_context(chip, space->handles.context[i]);
 
-	tpm2_flush_sessions(chip, space);
+	tpm2_space_flush(chip, space);
 }
 
 static int tpm2_load_space(struct tpm_chip *chip, const struct tpm_space *src)
@@ -163,38 +150,38 @@ static int tpm2_load_space(struct tpm_chip *chip, const struct tpm_space *src)
 	int i;
 	int rc;
 
-	for (i = 0, offset = 0; i < ARRAY_SIZE(space->context_tbl); i++) {
-		if (!space->context_tbl[i])
+	for (i = 0, offset = 0; i < ARRAY_SIZE(space->handles.context); i++) {
+		if (!space->handles.context[i])
 			continue;
 
 		/* sanity check, should never happen */
-		if (~space->context_tbl[i]) {
+		if (~space->handles.context[i]) {
 			dev_err(&chip->dev, "context table is inconsistent");
 			return -EFAULT;
 		}
 
-		rc = tpm2_load_context(chip, src->context_buf, &offset,
-				       &space->context_tbl[i]);
+		rc = tpm2_load_context(chip, src->buffers->context, &offset,
+				       &space->handles.context[i]);
 		if (rc)
 			return rc;
 	}
 
-	for (i = 0, offset = 0; i < ARRAY_SIZE(space->session_tbl); i++) {
+	for (i = 0, offset = 0; i < ARRAY_SIZE(space->handles.session); i++) {
 		u32 handle;
 
-		if (!space->session_tbl[i])
+		if (!space->handles.session[i])
 			continue;
 
-		rc = tpm2_load_context(chip, src->session_buf, &offset, &handle);
+		rc = tpm2_load_context(chip, src->buffers->session, &offset, &handle);
 		if (rc == -ENOENT) {
-			space->session_tbl[i] = 0;
+			space->handles.session[i] = 0;
 			continue;
 		}
 		if (rc)
 			return rc;
-		if (handle != space->session_tbl[i]) {
+		if (handle != space->handles.session[i]) {
 			dev_warn(&chip->dev, "session restored to wrong handle\n");
-			space->session_tbl[i] = handle;
+			space->handles.session[i] = handle;
 			return -EFAULT;
 		}
 	}
@@ -217,9 +204,9 @@ static int tpm2_map_command(struct tpm_chip *chip, u32 attrs, u8 *cmd)
 			continue;
 
 		slot = 0xFFFFFF - (handle & 0xFFFFFF);
-		if (slot >= ARRAY_SIZE(space->context_tbl) || !space->context_tbl[slot])
+		if (slot >= ARRAY_SIZE(space->handles.context) || !space->handles.context[slot])
 			return -EINVAL;
-		put_unaligned_be32(space->context_tbl[slot], p);
+		put_unaligned_be32(space->handles.context[slot], p);
 	}
 
 	return 0;
@@ -269,10 +256,7 @@ int tpm2_prepare_space(struct tpm_chip *chip, const struct tpm_space *space,
 	if (rc)
 		return rc;
 
-	memcpy(chip->work_space.context_tbl, space->context_tbl,
-	       sizeof(space->context_tbl));
-	memcpy(chip->work_space.session_tbl, space->session_tbl,
-	       sizeof(space->session_tbl));
+	chip->work_space.handles = space->handles;
 
 	rc = tpm2_load_space(chip, space);
 	if (rc)
@@ -295,14 +279,14 @@ static bool tpm2_add_session(struct tpm_chip *chip, u32 handle)
 	struct tpm_space *space = &chip->work_space;
 	int i;
 
-	for (i = 0; i < ARRAY_SIZE(space->session_tbl); i++)
-		if (space->session_tbl[i] == 0)
+	for (i = 0; i < ARRAY_SIZE(space->handles.session); i++)
+		if (space->handles.session[i] == 0)
 			break;
 
-	if (i == ARRAY_SIZE(space->session_tbl))
+	if (i == ARRAY_SIZE(space->handles.session))
 		return false;
 
-	space->session_tbl[i] = handle;
+	space->handles.session[i] = handle;
 	return true;
 }
 
@@ -310,17 +294,17 @@ static u32 tpm2_map_to_vhandle(struct tpm_space *space, u32 phandle, bool alloc)
 {
 	int i;
 
-	for (i = 0; i < ARRAY_SIZE(space->context_tbl); i++) {
+	for (i = 0; i < ARRAY_SIZE(space->handles.context); i++) {
 		if (alloc) {
-			if (!space->context_tbl[i]) {
-				space->context_tbl[i] = phandle;
+			if (!space->handles.context[i]) {
+				space->handles.context[i] = phandle;
 				break;
 			}
-		} else if (space->context_tbl[i] == phandle)
+		} else if (space->handles.context[i] == phandle)
 			break;
 	}
 
-	if (i == ARRAY_SIZE(space->context_tbl))
+	if (i == ARRAY_SIZE(space->handles.context))
 		return 0;
 
 	return TPM2_HT_TRANSIENT | (0xFFFFFF - i);
@@ -417,45 +401,46 @@ static int tpm2_map_response_body(struct tpm_chip *chip, u8 *rsp, size_t len)
 static int tpm2_save_space(struct tpm_chip *chip, struct tpm_space *dst)
 {
 	struct tpm_space *space = &chip->work_space;
+	struct tpm_space_buffers *buffers = space->buffers;
 	unsigned int context_size = 0;
 	unsigned int session_size = 0;
 	int i;
 	int rc;
 
-	for (i = 0; i < ARRAY_SIZE(space->context_tbl); i++) {
-		if (!(space->context_tbl[i] && ~space->context_tbl[i]))
+	for (i = 0; i < ARRAY_SIZE(space->handles.context); i++) {
+		if (!(space->handles.context[i] && ~space->handles.context[i]))
 			continue;
 
-		rc = tpm2_save_context(chip, space->context_tbl[i],
-				       space->context_buf, space->buf_size,
+		rc = tpm2_save_context(chip, space->handles.context[i],
+				       buffers->context, sizeof(buffers->context),
 				       &context_size);
 		if (rc == -ENOENT) {
-			space->context_tbl[i] = 0;
+			space->handles.context[i] = 0;
 			continue;
 		} else if (rc)
 			return rc;
 
-		tpm2_flush_context(chip, space->context_tbl[i]);
-		space->context_tbl[i] = ~0;
+		tpm2_flush_context(chip, space->handles.context[i]);
+		space->handles.context[i] = ~0;
 	}
 
-	for (i = 0; i < ARRAY_SIZE(space->session_tbl); i++) {
-		if (!space->session_tbl[i])
+	for (i = 0; i < ARRAY_SIZE(space->handles.session); i++) {
+		if (!space->handles.session[i])
 			continue;
 
-		rc = tpm2_save_context(chip, space->session_tbl[i],
-				       space->session_buf, space->buf_size,
+		rc = tpm2_save_context(chip, space->handles.session[i],
+				       buffers->session, sizeof(buffers->session),
 				       &session_size);
 		if (rc == -ENOENT)
-			space->session_tbl[i] = 0;
+			space->handles.session[i] = 0;
 		else if (rc)
 			return rc;
 	}
 
 	if (context_size)
-		memcpy(dst->context_buf, space->context_buf, context_size);
+		memcpy(dst->buffers->context, buffers->context, context_size);
 	if (session_size)
-		memcpy(dst->session_buf, space->session_buf, session_size);
+		memcpy(dst->buffers->session, buffers->session, session_size);
 
 	return 0;
 }
@@ -483,10 +468,7 @@ int tpm2_commit_space(struct tpm_chip *chip, struct tpm_space *space,
 
 	*bufsiz = be32_to_cpu(header->length);
 
-	memcpy(space->context_tbl, chip->work_space.context_tbl,
-	       sizeof(space->context_tbl));
-	memcpy(space->session_tbl, chip->work_space.session_tbl,
-	       sizeof(space->session_tbl));
+	space->handles = chip->work_space.handles;
 
 	return 0;
 
diff --git a/drivers/char/tpm/tpmrm-dev.c b/drivers/char/tpm/tpmrm-dev.c
index 0c8c1a1b0b3b..89ee37550130 100644
--- a/drivers/char/tpm/tpmrm-dev.c
+++ b/drivers/char/tpm/tpmrm-dev.c
@@ -18,13 +18,13 @@ static int tpmrm_open(struct inode *inode, struct file *file)
 
 	chip = container_of(inode->i_cdev, struct tpm_chip, cdevs);
 	priv = kzalloc_obj(*priv);
-	if (priv == NULL)
+	if (!priv)
 		return -ENOMEM;
 
-	rc = tpm2_init_space(&priv->space, TPM2_SPACE_BUFFER_SIZE);
+	rc = tpm2_space_init(&priv->space);
 	if (rc) {
 		kfree(priv);
-		return -ENOMEM;
+		return rc;
 	}
 
 	tpm_common_open(file, chip, &priv->priv, &priv->space);
@@ -36,9 +36,15 @@ static int tpmrm_release(struct inode *inode, struct file *file)
 {
 	struct file_priv *fpriv = file->private_data;
 	struct tpmrm_priv *priv = container_of(fpriv, struct tpmrm_priv, priv);
+	struct tpm_chip *chip = fpriv->chip;
 
 	tpm_common_release(file, fpriv);
-	tpm2_del_space(fpriv->chip, &priv->space);
+	if (tpm_try_get_ops(chip) == 0) {
+		tpm2_space_flush(chip, &priv->space);
+		tpm_put_ops(chip);
+	}
+
+	tpm2_space_free(&priv->space);
 	kfree(priv);
 
 	return 0;
diff --git a/include/linux/tpm.h b/include/linux/tpm.h
index f272ca7b174a..dae6d369e28c 100644
--- a/include/linux/tpm.h
+++ b/include/linux/tpm.h
@@ -74,11 +74,11 @@ enum tpm_duration {
 #define TPM_PPI_VERSION_LEN		3
 
 struct tpm_space {
-	u32 context_tbl[3];
-	u8 *context_buf;
-	u32 session_tbl[3];
-	u8 *session_buf;
-	u32 buf_size;
+	struct {
+		u32 context[3];
+		u32 session[3];
+	} handles;
+	struct tpm_space_buffers *buffers;
 };
 
 struct tpm_bios_log {
@@ -109,6 +109,7 @@ struct tpm_chip {
 	struct device dev;
 	struct cdev cdev;
 	struct cdev cdevs;
+	struct device *rm_dev;
 
 	/* A driver callback under ops cannot be run unless ops_sem is held
 	 * (sometimes implicitly, eg for the sysfs code). ops becomes null
diff --git a/include/linux/tpm_command.h b/include/linux/tpm_command.h
index 5f8cc0feb5f8..dbf89175aa6b 100644
--- a/include/linux/tpm_command.h
+++ b/include/linux/tpm_command.h
@@ -166,9 +166,6 @@ struct tpm1_get_random_out {
  * https://trustedcomputinggroup.org/resource/tpm-library-specification/
  */
 
-/* TPM2 specific constants. */
-#define TPM2_SPACE_BUFFER_SIZE		16384 /* 16 kB */
-
 enum tpm2_timeouts {
 	TPM2_TIMEOUT_A		= 750,
 	TPM2_TIMEOUT_B		= 4000,
-- 
2.47.3


