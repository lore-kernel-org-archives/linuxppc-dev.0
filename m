Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40BD5606A6A3
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 02:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSueObCP
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsQZ92p8wz3bt2;
	Sun, 20 Dec 2026 13:38:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797734337;
	cv=none; b=ZBdvUniAKW+kpPt+jjxV9/It01Eg0bJi5XhgRXlBoa0qtV0DHfryiomNbLOKBqE1L/ngG41OuaCHifXeOdU/m5ecJMrntMCFRnk4bCBcuv4lCUXM1U8ltzmHRq2ViA9gwgbVLhXw4BJr/npzdbehtySxR8P1Llp5lJciRB1Xb3tKalmQaAP7YHNj1xMZXW5aG5+pij7zF1u++kbidDr1Mro9RBPMW+me9gwrdUmJsvWSUgc97eb4lKnpNeut+0rgWjDVJP4woT43sGVgBYRd1O3blkoSurJ7ramvCB3sZEnu4LnVble0XtOtxL5iW4Sh25A45sRre5gKj2YztWBhug==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797734337; c=relaxed/relaxed;
	bh=IAZs+ZwIBdpP9zrjnPxepDWw0JserzKI9gP5AUOhgnQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=R3KX1/Og4bS1ahUXpntRP4uB43lF8Y6uBI4+sWQT3PaR8/BK4KnUVYhWhRiLUoUb8tzIxMshCpJbtOMDis1SGxUPhC1VpkoimSHh5LJ+i7//8DYLtI4hsA37z5AA2MiLHzZ8+JZA7O/g/3HYJfi2f4WDKNA/iflm2SOTlHgaOJSKXqtVMnZcoTb/OM/AqdfEwjrPJf9/4il/IpMN9rx+ydlIsq+yW2ywAzKpgnOxAQ4mbq6J7CIWSLA99pkQTgeuDmSjRMP5Eyf0zvw93rsOjgZ8pBdTxLupf0rvNSmDqM27B/bLGdhlX8cS7zEgNXjulU92Jgr0iVPGIJmweN2Dbw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSueObCP; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSueObCP;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jsQZ84rjjz3bZf
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 13:38:56 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 0455F401C9;
	Sun, 20 Dec 2026 02:38:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 55F061F00ACA;
	Sun, 20 Dec 2026 02:38:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734334;
	bh=IAZs+ZwIBdpP9zrjnPxepDWw0JserzKI9gP5AUOhgnQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OSueObCP9shurSjTcmSe6Auv/lhkWQAwlBqL07t7UaGhRXq6yX1nZdHgFejQ3QKFq
	 xJOBKK5567lmbem/LehVNogVJH+UDUsaamSC8tnJEnjwVbm+iaxKqnXU5E4wn/VlgR
	 J7gDC/R9HeyqAMOtTbmLq5HH5Qj0s9XdemvPaODYrJPOHhE1KgkzMAbf4Ixfys7Bzf
	 XLD0kpa2IqW04vTokT2+w2n7cinu6xYkwiJ7/GwVQHvrNB+k6Tfiy36VEXlRlUWanG
	 31mGCAv4i0NTh41Tj9CfbvZhXBYLJKNm2lrGYvy1J83URlE4yOCMr3UdP5bHawNXIG
	 mVmb7Au17g9tA==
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
Subject: [PATCH v2 13/25] tpm: Allocate work_space only for /dev/tpmrmX
Date: Sun, 20 Dec 2026 04:37:36 +0200
Message-ID: <20261220023749.2382873-14-jarkko@kernel.org>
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

tpm_chip_alloc() allocates two 16 KiB buffers for chip->work_space
even when the chip does not expose /dev/tpmrmX.

Allocate the buffers before publishing either cdev, and only if the
chip will expose /dev/tpmrmX. This saves 32 KiB per TPM 1.2 chip and
per TPM2 chip in firmware-upgrade mode.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm-chip.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/drivers/char/tpm/tpm-chip.c b/drivers/char/tpm/tpm-chip.c
index 4fa6b23d14af..8c79d56438c9 100644
--- a/drivers/char/tpm/tpm-chip.c
+++ b/drivers/char/tpm/tpm-chip.c
@@ -311,12 +311,6 @@ struct tpm_chip *tpm_chip_alloc(struct device *pdev,
 	cdev_init(&chip->cdev, &tpm_fops);
 	chip->cdev.owner = THIS_MODULE;
 
-	rc = tpm2_space_init(&chip->work_space);
-	if (rc) {
-		rc = -ENOMEM;
-		goto out;
-	}
-
 	chip->locality = -1;
 	return chip;
 
@@ -362,8 +356,16 @@ EXPORT_SYMBOL_GPL(tpmm_chip_alloc);
 
 static int tpm_add_char_device(struct tpm_chip *chip)
 {
+	bool add_rm = (chip->flags & TPM_CHIP_FLAG_TPM2) &&
+		      !tpm_is_firmware_upgrade(chip);
 	int rc;
 
+	if (add_rm) {
+		rc = tpm2_space_init(&chip->work_space);
+		if (rc)
+			return rc;
+	}
+
 	rc = cdev_device_add(&chip->cdev, &chip->dev);
 	if (rc) {
 		dev_err(&chip->dev,
@@ -373,7 +375,7 @@ static int tpm_add_char_device(struct tpm_chip *chip)
 		return rc;
 	}
 
-	if (chip->flags & TPM_CHIP_FLAG_TPM2 && !tpm_is_firmware_upgrade(chip)) {
+	if (add_rm) {
 		dev_t devt = MKDEV(MAJOR(tpm_devt), chip->dev_num + TPM_NUM_DEVICES);
 		struct device *dev;
 
-- 
2.47.3


