Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1152A606A336
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 06:52:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nq73H3Hl
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jt88B2TYTz3c6S;
	Mon, 21 Dec 2026 17:52:26 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797835946;
	cv=none; b=arJlyDkhU3LorZOWoiicM6Tv1osYNFqwTuROKyKzw4B4Bb1SN9MpjGSsxNFkZfdV8RH5hwLsstY6Bu9pf3sLbPX6qx+BZ3SmB+BKQhllH+pantDMFnIUYKqKkzxzFztRyf7wzlF1PkJwfmWAzvJxC9Dnr06VYgoitYdjWR4Be6layOAk24ARlGJsPBJjtkTAjYGvxJpq7AswGSCShKwFQOPYt7DUOY0wXbK0fnvKyAKkNmaTkhigBuQN5tQIY72Ez2svR4oFmAdla0RapYpLspqNivOnReq7dnxB4bhNRjf9BAQ5mI9CywQAsqzXkoUaM3wZbC+REns48kp9Bl3m+w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797835946; c=relaxed/relaxed;
	bh=kUctIbJ+ZmF9oT91Q8zW2D1QiiBbRyjJbe9doLR3axU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=RpRcNN+UIqZbxWP8MqTTqXF8T8KFukwrD05c5D/E19Cc2z8TU4N59ogzdA/DQPw/dDg4eB2edYyDgTNSXI9rIDjjd2VA3/E3+F14j7TILZHLI3TPkVH5alDmJkBZVGnPOWEJNTGPCLIUT5uOmpmrzhzDD6LqNeB54T+M1nAQ9QPmRVMaitohmc0/keGiIFgWqVUr0ZxlUyWJqm1yfHRSE/omWoYP9EYeIEJOt8LMbE7WVRUDdwINOtezaDdNWzjotNMLfRShIYi7TdXpAlrdaJSeemif3+5NpXziD2UOidcKJ09W+ZmbJKhx3ylLFbT5TOX8XG87PJBQi8lyIUkZNQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nq73H3Hl; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nq73H3Hl;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jt88943p2z2ybQ
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 17:52:25 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 7BFDE61810;
	Mon, 21 Dec 2026 06:52:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id CA9691F000D9;
	Mon, 21 Dec 2026 06:52:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797835943;
	bh=kUctIbJ+ZmF9oT91Q8zW2D1QiiBbRyjJbe9doLR3axU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nq73H3HlICH5ddtUhgUzfhnzIlzR2/ltoZUw2ZZITkAGE+j8u9dwQq0iI+Uo8DUyg
	 IggrbqwFsE6EGJu8K/SCr/fWkCwMAZbKbROelhtQIUcyahgbfONUd7eP3JIrF8aQsb
	 D7jaEqSLfbJUDkNaJ2H56YebX6UPJ8OYDozzOWffQs1p0DxT0h7BqA6HoUUfrfkekO
	 QNEmOt/YxUfZ4rjwJLKR33e9fMbBeVKPqhq6AU1eeUCnBJDMjAa2VMMbsQ+ICO0/h+
	 LJ7fUtGEZygbErEt0Uv8KEGJ266ReJtf7MaN5dz7FHy/J+iviyZzx1tLBt8OlwrJ+I
	 tfwH9JZxP7bEA==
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
Subject: [PATCH v3 05/15] tpm: Allocate work_space only for /dev/tpmrmX
Date: Mon, 21 Dec 2026 08:51:39 +0200
Message-ID: <20261221065150.3010904-6-jarkko@kernel.org>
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
index 610bb0a23c6a..634db653c46b 100644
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


