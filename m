Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 567AB60A263F
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 02:39:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oCCCOcRz
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsQZ21XlMz3bqZ;
	Sun, 20 Dec 2026 13:38:50 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797734330;
	cv=none; b=WxQKSMsF8FN4c1V4Qt1xIEiCpo9Dz36xhCCokOcyCCXUQ7PvyH9+uqNog1mQ20BSnFOm+zvYXTJvlVN+pksufTOdB1sYhKbVnvFPBRBl0cOa8H4bWOFdieq1WbgfBOx3j7c6Epou7eJUQ8au8X54VCVXiCYYDEiifU34GCnQvkcl5qwcgTSxtjIp3wpoeYLelDUkkaZDqoVsHghe+V9U4Dwbsplwl2K4psrJWnYuuT+4kj+w/jVF42z6S62EW9zICZoVs0DsbfvgT4KGrrjzPAT5X/XdBG4G+SD1PFj26F5/r6NjuRvjm5OPT4RnII78B7LM3z1kARVZjMXQICP24A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797734330; c=relaxed/relaxed;
	bh=zVmrW2jbmilTpgmXmy7jnUxKhDxYliix0L4YnkXXvqE=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=dpJjTkdX8pAyzwYOp1ZCbVFiNepsXEsZg6rSzOHroZDiGaHAnt2mQetn00DekveuqZ09XsK6mOw2Y39QeyQMktcsDaplXpHGvQNTYQ4AiRGYQoQaPIwo5edvZQwSxAm8Tpt5+vAU5FOB5PrfeY8ZEPQTNI9Cz8jOPuNtqdoIhsiOm3ruV3Z2Yjigqezi8eUwtcUMPgOu8qdlQn6Clwo3GDZmnllv70fgvLLTi3+us39w93oe1vVu7+cVtaDQM4xnVAkbLCV7f2PdrSFuP77dHiodf9vvTAbvXA3eODZyTyKQvn00qhBJWJHo9X0pgd83EPGA2FsnCOZUcG8zLmXpKA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oCCCOcRz; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oCCCOcRz;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jsQZ13L2tz3bZf
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 13:38:49 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 94E5E615A2;
	Sun, 20 Dec 2026 02:38:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id BDD341F000DC;
	Sun, 20 Dec 2026 02:38:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734327;
	bh=zVmrW2jbmilTpgmXmy7jnUxKhDxYliix0L4YnkXXvqE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oCCCOcRzFSUoiBF2kyTTdjvMh9B+cCiD5FZdWTVIzK0DgzJBqQWSJHxPJLMZ1nwY2
	 BdksvA6fe9XCpQ0pGrl7phuwL4UWSAcgna9w6bbquTcOXDvq0nJLjMaxyPg4vDsM+3
	 CiH7YqLbi0V5GfUUmVZw6lcPjUv8wX0ac/9Km34uBkJXowhtR/+BFbe5YWxJPNVt/i
	 6fPLKq9FVmjIQzvhclecwqFPPIdnilEKjcOEewbB1dUrT5DrH8XZaQj++H3/WZmtsa
	 p6d1TCu6+cZpDbSLmY6heHx/Oz1BL8mi4zaNhpzahBMye6scD7vZL2ggmyU9iQyvs/
	 F3q6J8n+z8lkg==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-crypto@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org,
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
Subject: [PATCH v2 11/25] tpm: Make chip->dev the parent of the /dev/tpmrmX cdev
Date: Sun, 20 Dec 2026 04:37:34 +0200
Message-ID: <20261220023749.2382873-12-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220023749.2382873-1-jarkko@kernel.org>
References: <20261220023749.2382873-1-jarkko@kernel.org>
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

An open /dev/tpmrmX file pins chip->dev indirectly through the embedded
class device, chip->devs. Use cdev_set_parent() to pin chip->dev directly
and drop chip->devs and its release callback.

Use cdev_add() and cdev_del() for the cdev and device_create() and
device_destroy() for the class device. Keep chip->dev.parent as the
sysfs parent.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm-chip.c   | 23 +++++++++++--
 drivers/char/tpm/tpm.h        |  2 --
 drivers/char/tpm/tpm2-space.c | 65 -----------------------------------
 include/linux/tpm.h           |  1 -
 4 files changed, 20 insertions(+), 71 deletions(-)

diff --git a/drivers/char/tpm/tpm-chip.c b/drivers/char/tpm/tpm-chip.c
index b5cc885c10a3..1a8a5d9034c7 100644
--- a/drivers/char/tpm/tpm-chip.c
+++ b/drivers/char/tpm/tpm-chip.c
@@ -375,9 +375,24 @@ static int tpm_add_char_device(struct tpm_chip *chip)
 	}
 
 	if (chip->flags & TPM_CHIP_FLAG_TPM2 && !tpm_is_firmware_upgrade(chip)) {
-		rc = tpm_devs_add(chip);
+		dev_t devt = MKDEV(MAJOR(tpm_devt), chip->dev_num + TPM_NUM_DEVICES);
+		struct device *dev;
+
+		cdev_init(&chip->cdevs, &tpmrm_fops);
+		chip->cdevs.owner = THIS_MODULE;
+		cdev_set_parent(&chip->cdevs, &chip->dev.kobj);
+
+		rc = cdev_add(&chip->cdevs, devt, 1);
 		if (rc)
 			goto err_del_cdev;
+
+		dev = device_create(&tpmrm_class, chip->dev.parent, devt, NULL,
+				    "tpmrm%d", chip->dev_num);
+		if (IS_ERR(dev)) {
+			rc = PTR_ERR(dev);
+			cdev_del(&chip->cdevs);
+			goto err_del_cdev;
+		}
 	}
 
 	/* Make the chip available. */
@@ -634,8 +649,10 @@ void tpm_chip_unregister(struct tpm_chip *chip)
 	if (tpm_is_hwrng_enabled(chip))
 		hwrng_unregister(&chip->hwrng);
 	tpm_bios_log_teardown(chip);
-	if (chip->flags & TPM_CHIP_FLAG_TPM2 && !tpm_is_firmware_upgrade(chip))
-		tpm_devs_remove(chip);
+	if (chip->flags & TPM_CHIP_FLAG_TPM2 && !tpm_is_firmware_upgrade(chip)) {
+		device_destroy(&tpmrm_class, chip->cdevs.dev);
+		cdev_del(&chip->cdevs);
+	}
 	tpm_del_char_device(chip);
 }
 EXPORT_SYMBOL_GPL(tpm_chip_unregister);
diff --git a/drivers/char/tpm/tpm.h b/drivers/char/tpm/tpm.h
index 6bc996fe42ca..c0361801566c 100644
--- a/drivers/char/tpm/tpm.h
+++ b/drivers/char/tpm/tpm.h
@@ -131,8 +131,6 @@ int tpm2_prepare_space(struct tpm_chip *chip, const struct tpm_space *space,
 		       u8 *cmd, size_t cmdsiz);
 int tpm2_commit_space(struct tpm_chip *chip, struct tpm_space *space, void *buf,
 		      size_t *bufsiz);
-int tpm_devs_add(struct tpm_chip *chip);
-void tpm_devs_remove(struct tpm_chip *chip);
 int tpm2_save_context(struct tpm_chip *chip, u32 handle, u8 *buf,
 		      unsigned int buf_size, unsigned int *offset);
 int tpm2_load_context(struct tpm_chip *chip, const u8 *buf,
diff --git a/drivers/char/tpm/tpm2-space.c b/drivers/char/tpm/tpm2-space.c
index d52bfc480a8a..61abe8d6011b 100644
--- a/drivers/char/tpm/tpm2-space.c
+++ b/drivers/char/tpm/tpm2-space.c
@@ -535,68 +535,3 @@ int tpm2_commit_space(struct tpm_chip *chip, struct tpm_space *space,
 	dev_err(&chip->dev, "%s: error %d\n", __func__, rc);
 	return rc;
 }
-
-/*
- * Put the reference to the main device.
- */
-static void tpm_devs_release(struct device *dev)
-{
-	struct tpm_chip *chip = container_of(dev, struct tpm_chip, devs);
-
-	/* release the master device reference */
-	put_device(&chip->dev);
-}
-
-/*
- * Remove the device file for exposed TPM spaces and release the device
- * reference. This may also release the reference to the master device.
- */
-void tpm_devs_remove(struct tpm_chip *chip)
-{
-	cdev_device_del(&chip->cdevs, &chip->devs);
-	put_device(&chip->devs);
-}
-
-/*
- * Add a device file to expose TPM spaces. Also take a reference to the
- * main device.
- */
-int tpm_devs_add(struct tpm_chip *chip)
-{
-	int rc;
-
-	device_initialize(&chip->devs);
-	chip->devs.parent = chip->dev.parent;
-	chip->devs.class = &tpmrm_class;
-
-	/*
-	 * Get extra reference on main device to hold on behalf of devs.
-	 * This holds the chip structure while cdevs is in use. The
-	 * corresponding put is in the tpm_devs_release.
-	 */
-	get_device(&chip->dev);
-	chip->devs.release = tpm_devs_release;
-	chip->devs.devt = MKDEV(MAJOR(tpm_devt), chip->dev_num + TPM_NUM_DEVICES);
-	cdev_init(&chip->cdevs, &tpmrm_fops);
-	chip->cdevs.owner = THIS_MODULE;
-
-	rc = dev_set_name(&chip->devs, "tpmrm%d", chip->dev_num);
-	if (rc)
-		goto err_put_devs;
-
-	rc = cdev_device_add(&chip->cdevs, &chip->devs);
-	if (rc) {
-		dev_err(&chip->devs,
-			"unable to cdev_device_add() %s, major %d, minor %d, err=%d\n",
-			dev_name(&chip->devs), MAJOR(chip->devs.devt),
-			MINOR(chip->devs.devt), rc);
-		goto err_put_devs;
-	}
-
-	return 0;
-
-err_put_devs:
-	put_device(&chip->devs);
-
-	return rc;
-}
diff --git a/include/linux/tpm.h b/include/linux/tpm.h
index be042af1135d..f272ca7b174a 100644
--- a/include/linux/tpm.h
+++ b/include/linux/tpm.h
@@ -107,7 +107,6 @@ struct tpm_chip_seqops {
 
 struct tpm_chip {
 	struct device dev;
-	struct device devs;
 	struct cdev cdev;
 	struct cdev cdevs;
 
-- 
2.47.3


