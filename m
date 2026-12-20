Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AF0D606A684
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 01:11:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UhkwzM7V
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsNcn3dDqz30fh;
	Sun, 20 Dec 2026 12:11:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797729065;
	cv=none; b=VVmrtg6SC5RNs/bXPgMwnUsLAE/FuHHVO+73sdNqNKEmIEUj//D+/L3wRpNXdgPUMsrEw3x9yR8c8B+FpT0VEEdQdy+G6R4skXAzuUSISwvS/GTEjprnGZU+MQWCUmYGa7Vx9uVpNYVxOdicbyXjYA45JxyBVba19g5phbz0GGbGNHL11CZQ1cv4EvXRTYAwNM1F6FtocGNlqCbEaRPX5SuPw5W3XOINP/Cu2ofOVM0WhSIypI+YEirUH9yCdIPpRzk5U5nnS7GWllj0nrLrBC8K7LPe+C9Du83SKBVMaIy1s95WVHRorM9IC2ac19bVtqBB5/V1QAsGcKcNTAOWTA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797729065; c=relaxed/relaxed;
	bh=d5Tq4BTwQdORTFLEFayjFeVFFHG52a5O1SRjDVhad3g=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=apv9ecjFct5ehPTl5u1CJP1XMP5tgaBrP02WP/Sx/lLIjU8G3sQtl+V6rK73TOIxnEq9ydb41uNB7RT2DLXzPryyrotDMmoO4Hh9SiygJtn5EnN+ZHX6b8dBBgCPezIgADbE8a0YZuVO/P/b2grKy84RXDsqKQv0lihtTYoIxkG8wqdCQ2ntdhIF0t0sisb6tbtv5VNCJaApMGuCfnlYEHHRx24cgfdMMUaQnRK6fYeUQYxJs2bDOuFkM3trTwD5wez3Bv96a9dd6eXflfPSQzP7XODmSlX6i8kxmjvTqTpF/wdtn9h0zkM0x22jDtt8GwHUsfZIwsPPsD9B+BPUCg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UhkwzM7V; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UhkwzM7V;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jsNcm5tCfz30WX
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 12:11:04 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id D47A943B64;
	Sun, 20 Dec 2026 01:11:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 2B2F61F000E4;
	Sun, 20 Dec 2026 01:11:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729062;
	bh=d5Tq4BTwQdORTFLEFayjFeVFFHG52a5O1SRjDVhad3g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UhkwzM7VvxRAgWWjDRPTfPKHDDkcjBJYWjyH9g9LZfILjNGdTm4L6ABkJ/UStbu5t
	 ovo6VBuxBwKx9gUoEH/KGPIQJbn0kDK29zYbFn9Zq3HYDErtTYH0BDjs0/fhWtqd2Y
	 +/6oS1SetWaMDVX4TvT7MB1k69MrS1VyxMx9BUPfVVsoOVfh4G84CGVIoOlmG92Zbv
	 2mf7loNGOr7/pFhPzOPc1aWYFBEyAkn/0hiAIQ3A2Lp/ZoSFNBMeqRXXtaK8u6Wvym
	 WCm+wjpfRCxQhvoepbGBtqtqzs/4udsN8lVk7M04gZFVy32iug5JUhYYtPq1nE3Fun
	 /bYUNkCbic+Ww==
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
Subject: [PATCH 04/25] tpm: ibmvtpm: Release resources when probe fails
Date: Sun, 20 Dec 2026 03:10:15 +0200
Message-ID: <20261220011037.1461168-5-jarkko@kernel.org>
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

tpm_ibmvtpm_probe() returns a tpm_chip_register() error without
releasing the IRQ, CRQ or DMA buffers. The other failures after
request_irq() also leave the IRQ registered.

Route those failures through free_irq() before releasing the CRQ and
DMA buffers. Return the original probe error.

Fixes: afb5abc262e9 ("tpm: two-phase chip management functions")
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm_ibmvtpm.c | 51 +++++++++++++++++++++-------------
 1 file changed, 31 insertions(+), 20 deletions(-)

diff --git a/drivers/char/tpm/tpm_ibmvtpm.c b/drivers/char/tpm/tpm_ibmvtpm.c
index 98e0fea94b59..e0e08e1b9509 100644
--- a/drivers/char/tpm/tpm_ibmvtpm.c
+++ b/drivers/char/tpm/tpm_ibmvtpm.c
@@ -618,7 +618,7 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
 	ibmvtpm = kzalloc_obj(struct ibmvtpm_dev);
 	if (!ibmvtpm) {
 		dev_err(dev, "kzalloc for ibmvtpm failed\n");
-		goto cleanup;
+		goto out_free_state;
 	}
 
 	ibmvtpm->dev = dev;
@@ -628,7 +628,7 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
 	crq_q->crq_addr = (struct ibmvtpm_crq *)get_zeroed_page(GFP_KERNEL);
 	if (!crq_q->crq_addr) {
 		dev_err(dev, "Unable to allocate memory for crq_addr\n");
-		goto cleanup;
+		goto out_free_state;
 	}
 
 	crq_q->num_entry = CRQ_RES_BUF_SIZE / sizeof(*crq_q->crq_addr);
@@ -639,7 +639,7 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
 
 	if (dma_mapping_error(dev, ibmvtpm->crq_dma_handle)) {
 		dev_err(dev, "dma mapping failed\n");
-		goto cleanup;
+		goto out_free_crq_page;
 	}
 
 	rc = plpar_hcall_norets(H_REG_CRQ, vio_dev->unit_address,
@@ -649,20 +649,20 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
 
 	if (rc) {
 		dev_err(dev, "Unable to register CRQ rc=%d\n", rc);
-		goto reg_crq_cleanup;
+		goto out_unmap_crq;
 	}
 
 	rc = request_irq(vio_dev->irq, ibmvtpm_interrupt, 0,
 			 tpm_ibmvtpm_driver_name, ibmvtpm);
 	if (rc) {
 		dev_err(dev, "Error %d register irq 0x%x\n", rc, vio_dev->irq);
-		goto init_irq_cleanup;
+		goto out_free_crq;
 	}
 
 	rc = vio_enable_interrupts(vio_dev);
 	if (rc) {
 		dev_err(dev, "Error %d enabling interrupts\n", rc);
-		goto init_irq_cleanup;
+		goto out_free_irq;
 	}
 
 	init_waitqueue_head(&ibmvtpm->wq);
@@ -675,42 +675,53 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
 
 	rc = ibmvtpm_crq_send_init(ibmvtpm);
 	if (rc)
-		goto init_irq_cleanup;
+		goto out_free_irq;
 
 	rc = ibmvtpm_crq_get_version(ibmvtpm);
 	if (rc)
-		goto init_irq_cleanup;
+		goto out_free_irq;
 
 	rc = ibmvtpm_crq_get_rtce_size(ibmvtpm);
 	if (rc)
-		goto init_irq_cleanup;
+		goto out_free_irq;
 
 	if (!wait_event_timeout(ibmvtpm->crq_queue.wq,
 				ibmvtpm->rtce_buf != NULL,
 				HZ)) {
 		rc = -ENODEV;
 		dev_err(dev, "CRQ response timed out\n");
-		goto init_irq_cleanup;
+		goto out_free_irq;
 	}
 
-
 	if (!strcmp(id->compat, "IBM,vtpm20"))
 		chip->flags |= TPM_CHIP_FLAG_TPM2;
 
-	return tpm_chip_register(chip);
-init_irq_cleanup:
+	rc = tpm_chip_register(chip);
+	if (!rc)
+		return 0;
+
+out_free_irq:
+	free_irq(vio_dev->irq, ibmvtpm);
+out_free_crq:
 	do {
 		rc1 = plpar_hcall_norets(H_FREE_CRQ, vio_dev->unit_address);
 	} while (rc1 == H_BUSY || H_IS_LONG_BUSY(rc1));
-reg_crq_cleanup:
+
+	/* The IRQ handler may have allocated the RTCE buffer. */
+	if (ibmvtpm->rtce_buf) {
+		dma_unmap_single(dev, ibmvtpm->rtce_dma_handle,
+				 ibmvtpm->rtce_size, DMA_BIDIRECTIONAL);
+		kfree(ibmvtpm->rtce_buf);
+	}
+out_unmap_crq:
 	dma_unmap_single(dev, ibmvtpm->crq_dma_handle, CRQ_RES_BUF_SIZE,
 			 DMA_BIDIRECTIONAL);
-cleanup:
-	if (ibmvtpm) {
-		if (crq_q->crq_addr)
-			free_page((unsigned long)crq_q->crq_addr);
-		kfree(ibmvtpm);
-	}
+out_free_crq_page:
+	free_page((unsigned long)crq_q->crq_addr);
+out_free_state:
+	dev_set_drvdata(dev, NULL);
+	dev_set_drvdata(&chip->dev, NULL);
+	kfree(ibmvtpm);
 
 	return rc;
 }
-- 
2.47.3


