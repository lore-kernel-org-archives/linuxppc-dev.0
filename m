Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73499606A33C
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 06:14:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LiB45HRR
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jt7Jr56d5z30hr;
	Mon, 21 Dec 2026 17:14:52 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797833692;
	cv=none; b=h+hzEd1ZOU1qGVKfd6obBbFKzvoYPZFdYDBGjwVwEIOtUhsPHznCSedhMbZjrzxFsjiF5tAiehHtw3ojlRHrl8pLKVJBEjmA6zOhn1wX60sgk3MeDxtXsVi/FDiEZeSMtAU1K2sScxs7LrC8eoRWVj4TCGBTssK1GWKe55x3Xa/Cxr3OZqwOZ241gx8FC/cNaR9kfDTalEf8VFE10miQILpYw3NZ2UG/G5FVJ30Bl0fnj7lDAj+PgBxf+HmUfF3Q2zcGkQGvNM27ddBn6v9F80NmznMMmsBHrQ3ZaIjOZ3ryJNPbdGmwOD+wkHpx4vOYYqGs4aEm0VJI1+qFqgB0ZA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797833692; c=relaxed/relaxed;
	bh=NQ+7/BfE/mJzdl5siDY/MZhExnuY0ugWVT+HoWBRqlM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=KGzOkHzmJ+xvgbg23LIyPpbtK30ZtHdLM1ScE75bMjtlGAzlJO/m1WvDDvsHknbzxGm3MoXwXaSQODwh8QYvDmxjWHqs2qq08F1xPdRK36o8TCscevPILwTqBckocme7DvCh70ClwP8ABnoou7IcagAZdR2jkpPShkPPfkgmklu6XokVYrUH5ufFn217gVkDRNodgHagr3LrFU/axdjCJZSR8/5QERRFDKuN/PUq3KMzgEbE9slWM7ZOuy+JWtahp4FIbs15OGXNAHkHXb2MltfjjoYzcXS+RGpS/X1RL+5pziEX2nIi62uilymeFt0MpWEHIRsYYvv6tuJJZl065g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LiB45HRR; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LiB45HRR;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jt7Jq6pgwz2y1Y
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 17:14:51 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id D130B6124C;
	Mon, 21 Dec 2026 06:14:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 0874C1F000D9;
	Mon, 21 Dec 2026 06:14:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797833688;
	bh=NQ+7/BfE/mJzdl5siDY/MZhExnuY0ugWVT+HoWBRqlM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LiB45HRR82TJyC/2zd7gm2QxMTcLhHtQfMCKXIPhPGIvXsPfgzz5UWNt3vfAKxrCW
	 sfIvUr9/odOJBUD/4z78XVXywNbvA6SRRESo62arntsNek9w7YG8OPvn4s3EcAQFyV
	 Ybb/4ngnpnATXloduYlSRrMTfcF3MkETWFagjL3zO70LaH60c7dOS5fA22v9pB0hQN
	 0OaBafzOmrqQfU15PsLxhiE+Kmq6hZMQL/dtilSQKcyRFJL07FlZCEqlrutpaqOiEs
	 06ZIRb0TqmO35/qal/Uo6KBK7rKWmBZFQa6/lZ9auF+HkUlLZjRDQlA90GMuvlpiDN
	 jpK7xX+xXR9wQ==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	keyrings@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-security-module@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	Arun Menon <armenon@redhat.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan McDowell <noodles@meta.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>,
	Stefan Berger <stefanb@linux.vnet.ibm.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: [PATCH 1/7] tpm: Drain callbacks when cdev registration fails
Date: Mon, 21 Dec 2026 08:14:16 +0200
Message-ID: <20261221061422.2218551-2-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221061422.2218551-1-jarkko@kernel.org>
References: <20261221061422.2218551-1-jarkko@kernel.org>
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

Removing a cdev after failed registration does not close files that
are already open. TPM callbacks can still run while probe releases
the transport.

Drain callbacks and clear chip->ops before returning the error. Call
tpm_tis_clkrun_enable() directly in the TIS probe unwind so it does not
depend on chip->ops.

Fixes: d972b0523fa9 ("tpm: fix call order in tpm-chip.c")
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm-chip.c     | 5 +++++
 drivers/char/tpm/tpm_tis_core.c | 3 +--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/char/tpm/tpm-chip.c b/drivers/char/tpm/tpm-chip.c
index 0be5dbfaa72e..b5cc885c10a3 100644
--- a/drivers/char/tpm/tpm-chip.c
+++ b/drivers/char/tpm/tpm-chip.c
@@ -593,6 +593,11 @@ int tpm_chip_register(struct tpm_chip *chip)
 out_hwrng:
 	if (tpm_is_hwrng_enabled(chip))
 		hwrng_unregister(&chip->hwrng);
+
+	/* A file opened before cdev removal can still hold a chip reference. */
+	down_write(&chip->ops_sem);
+	chip->ops = NULL;
+	up_write(&chip->ops_sem);
 out_ppi:
 	tpm_bios_log_teardown(chip);
 
diff --git a/drivers/char/tpm/tpm_tis_core.c b/drivers/char/tpm/tpm_tis_core.c
index 143ef160820e..1751a0cc283a 100644
--- a/drivers/char/tpm/tpm_tis_core.c
+++ b/drivers/char/tpm/tpm_tis_core.c
@@ -1334,8 +1334,7 @@ int tpm_tis_core_init(struct device *dev, struct tpm_tis_data *priv, int irq,
 	dev_err(dev, "TPM vid 0x%X, did 0x%X init failed with error %d\n",
 		vendor_id, device_id, rc);
 
-	if (chip->ops->clk_enable != NULL)
-		chip->ops->clk_enable(chip, false);
+	tpm_tis_clkrun_enable(chip, false);
 
 	tpm_tis_remove(chip);
 
-- 
2.47.3


