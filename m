Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E3CD606A32F
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 01:12:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3FL6AB0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsNdM5h3qz3bjN;
	Sun, 20 Dec 2026 12:11:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797729095;
	cv=none; b=W1psqraxpUXX8Qp9bKil6rNQKe9VeYRCYxNqzftNDCbGco44GOUGmDA0STS9+16BF1sdW78YBm7sYnMtU571zA5qB8oUibdgBYDzqDtjQpyr1cdFwotHBDx14DsECn9maRUVs7gG2PfN4UOjCn2NSyE3URiny7IFJPBC6Ek/M2S8bMtZv6opICfLkDljWsb8zq/KzeiR58ip9568NJanNQmrEwzlWYL9tcRT3e+CG28rULQYGLh0axS07FqF9LFqx196tr9sFwIs3wylcuSpHg6S0N+NI7a04b1pbqSwUdotkOIG9hDFKrRXzBy11heyjQaLsTSgA0gsBdJwbWRTdg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797729095; c=relaxed/relaxed;
	bh=o5IBTuK52G4aI93sElzLAOJJZVVkg7eDTnayY63PGWg=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=nYs2eca0sK35lRRYtidDJCePek6RZmUmpyfvMajOKsMT0+pcq7rkEW1aARQj2d3HSwHaO1n/T1dkTdxy1DjwAYhc9cIiTRuSywWaK+y64JhEQ0M4q2ogJlynFmFnoNjYnJfgFtjSQ0bOR2RKfAygImlXsm8o1nWZ9ydVpnx8Xk2t8TkwRvVEhcs5E0/u0f9JTnEYWK4ty1EtIocOgpgtw8Qg7WKY0wmuhAEZ2rMz+20hcYzLm+1renyx2ek/1FHUvnTAMVJrABrNf+3ukL3Ku4THGNFyjC43ONzb+eNO1v+yXmAK5hvncIAIGFprSNVAdv99+nK5en6XGPrEZirp3w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3FL6AB0; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3FL6AB0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jsNdL5ZDpz3bgq
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 12:11:34 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id CC78D61535;
	Sun, 20 Dec 2026 01:11:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1AAAF1F000DB;
	Sun, 20 Dec 2026 01:11:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729092;
	bh=o5IBTuK52G4aI93sElzLAOJJZVVkg7eDTnayY63PGWg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m3FL6AB0mAAemgfRnoT5N4mTXUPzX3B+emp5HfP5OCpu7iI2/KpKUBuYSn/4RR5og
	 KTblB0pzbYc36KUeXwNiczKOL3B6MKhvGKxO031XZyBDhADK/VIQ2AdzijKc0CyG0u
	 OZpougESoOJBmu+WktCIlFcb7M5sGcX7FQQ1hesl+qnohlpqxpNtJQio3Qg6/NBVdi
	 3WN5YQIM+Mqq/YBbwgAApbl/VQG6/C7IA1S3C+wZXFVReDZgOjbLjD3pRCOzAeG6Sg
	 mPWu99yf4S0AvhZB3eCGxSHwia/V9sSVjgVXN9fNU9IelT8V9WUqXqrX286L0Hmr18
	 WKGqkf5LWFQpA==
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
Subject: [PATCH 12/25] tpm: Simplify TPM2 space setup and /dev/tpmrmX cleanup
Date: Sun, 20 Dec 2026 03:10:23 +0200
Message-ID: <20261220011037.1461168-13-jarkko@kernel.org>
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

Both callers of tpm2_init_space() allocate two 16 KiB buffers. Use a
constant instead of passing the size and storing it in each tpm_space.
Pair tpm2_space_init() with tpm2_space_free() so that the chip and each
open file release the buffers in the same way. Flush the sessions before
freeing the buffers in tpmrm_release().

Store the device returned by device_create() in chip->rm_dev and call
device_unregister() instead of device_destroy(). Use tpm_dev_exit() in
tpm-dev.c for registration failure and unbind.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm-chip.c   | 14 +++++--------
 drivers/char/tpm/tpm-dev.c    | 11 ++++++++++
 drivers/char/tpm/tpm.h        |  6 ++++--
 drivers/char/tpm/tpm2-space.c | 38 +++++++++++++----------------------
 drivers/char/tpm/tpmrm-dev.c  | 14 +++++++++----
 include/linux/tpm.h           |  4 ++--
 include/linux/tpm_command.h   |  3 ---
 7 files changed, 46 insertions(+), 44 deletions(-)

diff --git a/drivers/char/tpm/tpm-chip.c b/drivers/char/tpm/tpm-chip.c
index 1a8a5d9034c7..4fa6b23d14af 100644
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
@@ -649,10 +649,6 @@ void tpm_chip_unregister(struct tpm_chip *chip)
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
index c0361801566c..a58bbcba993d 100644
--- a/drivers/char/tpm/tpm.h
+++ b/drivers/char/tpm/tpm.h
@@ -61,6 +61,7 @@ extern struct idr dev_nums_idr;
 ssize_t tpm_transmit(struct tpm_chip *chip, u8 *buf, size_t bufsiz);
 int tpm_get_timeouts(struct tpm_chip *);
 int tpm_auto_startup(struct tpm_chip *chip);
+void tpm_dev_exit(struct tpm_chip *chip);
 
 int tpm1_pm_suspend(struct tpm_chip *chip, u32 tpm_suspend_pcr);
 int tpm1_auto_startup(struct tpm_chip *chip);
@@ -124,8 +125,9 @@ unsigned long tpm2_calc_ordinal_duration(u32 ordinal);
 int tpm2_probe(struct tpm_chip *chip);
 int tpm2_get_cc_attrs_tbl(struct tpm_chip *chip);
 int tpm2_find_cc(struct tpm_chip *chip, u32 cc);
-int tpm2_init_space(struct tpm_space *space, unsigned int buf_size);
-void tpm2_del_space(struct tpm_chip *chip, struct tpm_space *space);
+int tpm2_space_init(struct tpm_space *space);
+void tpm2_space_free(struct tpm_space *space);
+void tpm2_space_flush(struct tpm_chip *chip, const struct tpm_space *space);
 void tpm2_flush_space(struct tpm_chip *chip);
 int tpm2_prepare_space(struct tpm_chip *chip, const struct tpm_space *space,
 		       u8 *cmd, size_t cmdsiz);
diff --git a/drivers/char/tpm/tpm2-space.c b/drivers/char/tpm/tpm2-space.c
index 61abe8d6011b..9a6120a94248 100644
--- a/drivers/char/tpm/tpm2-space.c
+++ b/drivers/char/tpm/tpm2-space.c
@@ -12,10 +12,13 @@
  */
 
 #include <linux/gfp.h>
+#include <linux/sizes.h>
 #include <linux/unaligned.h>
 #include "tpm.h"
 
-static void tpm2_flush_sessions(struct tpm_chip *chip, struct tpm_space *space)
+#define TPM2_SPACE_BUFFER_SIZE	SZ_16K
+
+void tpm2_space_flush(struct tpm_chip *chip, const struct tpm_space *space)
 {
 	int i;
 
@@ -25,32 +28,22 @@ static void tpm2_flush_sessions(struct tpm_chip *chip, struct tpm_space *space)
 	}
 }
 
-int tpm2_init_space(struct tpm_space *space, unsigned int buf_size)
+int tpm2_space_init(struct tpm_space *space)
 {
-	space->context_buf = kzalloc(buf_size, GFP_KERNEL);
-	if (!space->context_buf)
+	u8 *context_buf __free(kfree) = kzalloc(TPM2_SPACE_BUFFER_SIZE, GFP_KERNEL);
+	if (!context_buf)
 		return -ENOMEM;
 
-	space->session_buf = kzalloc(buf_size, GFP_KERNEL);
-	if (space->session_buf == NULL) {
-		kfree(space->context_buf);
-		/* Prevent caller getting a dangling pointer. */
-		space->context_buf = NULL;
+	space->session_buf = kzalloc(TPM2_SPACE_BUFFER_SIZE, GFP_KERNEL);
+	if (!space->session_buf)
 		return -ENOMEM;
-	}
 
-	space->buf_size = buf_size;
+	space->context_buf = no_free_ptr(context_buf);
 	return 0;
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
 	kfree(space->context_buf);
 	kfree(space->session_buf);
 }
@@ -148,14 +141,11 @@ void tpm2_flush_space(struct tpm_chip *chip)
 	struct tpm_space *space = &chip->work_space;
 	int i;
 
-	if (!space)
-		return;
-
 	for (i = 0; i < ARRAY_SIZE(space->context_tbl); i++)
 		if (space->context_tbl[i] && ~space->context_tbl[i])
 			tpm2_flush_context(chip, space->context_tbl[i]);
 
-	tpm2_flush_sessions(chip, space);
+	tpm2_space_flush(chip, space);
 }
 
 static int tpm2_load_space(struct tpm_chip *chip, const struct tpm_space *src)
@@ -464,7 +454,7 @@ static int tpm2_save_space(struct tpm_chip *chip, struct tpm_space *dst)
 			continue;
 
 		rc = tpm2_save_context(chip, space->context_tbl[i],
-				       space->context_buf, space->buf_size,
+				       space->context_buf, TPM2_SPACE_BUFFER_SIZE,
 				       &context_size);
 		if (rc == -ENOENT) {
 			space->context_tbl[i] = 0;
@@ -481,7 +471,7 @@ static int tpm2_save_space(struct tpm_chip *chip, struct tpm_space *dst)
 			continue;
 
 		rc = tpm2_save_context(chip, space->session_tbl[i],
-				       space->session_buf, space->buf_size,
+				       space->session_buf, TPM2_SPACE_BUFFER_SIZE,
 				       &session_size);
 		if (rc == -ENOENT) {
 			/* handle error saving session, just forget it */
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
index f272ca7b174a..f1a3dbf0f347 100644
--- a/include/linux/tpm.h
+++ b/include/linux/tpm.h
@@ -75,10 +75,9 @@ enum tpm_duration {
 
 struct tpm_space {
 	u32 context_tbl[3];
-	u8 *context_buf;
 	u32 session_tbl[3];
+	u8 *context_buf;
 	u8 *session_buf;
-	u32 buf_size;
 };
 
 struct tpm_bios_log {
@@ -109,6 +108,7 @@ struct tpm_chip {
 	struct device dev;
 	struct cdev cdev;
 	struct cdev cdevs;
+	struct device *rm_dev;
 
 	/* A driver callback under ops cannot be run unless ops_sem is held
 	 * (sometimes implicitly, eg for the sysfs code). ops becomes null
diff --git a/include/linux/tpm_command.h b/include/linux/tpm_command.h
index 900bb30482a2..7a957efc9d6f 100644
--- a/include/linux/tpm_command.h
+++ b/include/linux/tpm_command.h
@@ -165,9 +165,6 @@ struct tpm1_get_random_out {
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


