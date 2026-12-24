Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8202B606A33B
	for <linuxppc-dev@archiver.kernel.org>; Thu, 24 Dec 2026 05:57:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eREjrlO0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvynF4mr3z2ySY;
	Thu, 24 Dec 2026 16:57:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798087412;
	cv=none; b=MusPCTU6rMhNggTPfCWllAtxrMxHCJ/Sxhwhe8GhfrS3Ic8AN/ukaFp+x8qcfwRTBPVYttXdH5wigEqBVSZEeCscXOIeECeW8q4O54E18c6cG+DkU7e3jIbpS8yD574MLfWDIAZBXVmtTHXrPMRjWUCFCK2KVzByz5KDfQSnuti87K/NmYOLTF3o6zNHQGFGKB+yoGtpkHFT0owk7f7qMrYiDfUQ5+jrzaKECMNaXaO0xUvCnGYQsdJIZK2qiIOOBlaYFq38+tUYKidlz5MlrhbKNiGCyTvhLzovAiAzGBZSBUmTI1JigMgjnpoxMcGyIumdf6A6IDzJ8sf+z/yb3A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798087412; c=relaxed/relaxed;
	bh=5csSmL+WG92MZMul/D6R5vWozRnuBSA0R9bWZzAafQk=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=WxEMsor0QJxZJbWo1IfansBF/ldxF+yDqedsSGmK5rSolPDJ9HybgEBkJg4h7GI0+tgk5oqhRWVkLolO+iwv4d+EkHNDKXpdnGkboxaYcMHmW/N36Ms4CyNMoehIypAFBuGUhht5MPCBpyvYOHwiAeax0C7jzpPoAxE38BjowBGcAZYKw+k3UOx6HIasPgqz8sqoxpQh0IBErzijDRDUTQOC2ytL3HYNnKusKFa0lOjTWAzcH5gaJ9+t+isJtEMoccU78yxMO9c+Jkol5wZkVE3HyWsxc016rsk+3BkVoEFUbPucG4r9dfspmSCz10Edln6MFLqqec5E4ASndePO6w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com; dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eREjrlO0; dkim-atps=neutral; spf=pass (client-ip=117.135.210.5; helo=m16.mail.163.com; envelope-from=make_ruc2021@163.com; receiver=lists.ozlabs.org) smtp.mailfrom=163.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eREjrlO0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=163.com (client-ip=117.135.210.5; helo=m16.mail.163.com; envelope-from=make_ruc2021@163.com; receiver=lists.ozlabs.org)
X-Greylist: delayed 230 seconds by postgrey-1.37 at boromir; Thu, 24 Dec 2026 15:43:29 AEDT
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvx813SL6z2yTK
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 24 Dec 2026 15:43:26 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=5c
	sSmL+WG92MZMul/D6R5vWozRnuBSA0R9bWZzAafQk=; b=eREjrlO0v4ux9tQ5I7
	5VIU8BpNnRRh9fgiVqlqjnSfewTcdqz2C0belTeHF0pqMW+ZUbI1Xw3VVsCOWtoq
	lmfFB/cmy5J42k6A1Lp+DScdYpXgu/EZziU6NzwgYtYiY6I8vqe3PF1BWhYfiJPv
	LtDjwKhwfST2E8D02r9q6j/3o=
Received: from ubuntu.. (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wDnT6TUoSxrxuQmRQ--.54261S4;
	Thu, 24 Dec 2026 12:38:51 +0800 (CST)
From: Ma Ke <make_ruc2021@163.com>
To: maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	peterhuewe@gmx.de,
	jarkko@kernel.org,
	jgg@ziepe.ca,
	stefanb@linux.vnet.ibm.com,
	jason.gunthorpe@obsidianresearch.com
Cc: linuxppc-dev@lists.ozlabs.org,
	linux-integrity@vger.kernel.org,
	akpm@linux-foundation.org,
	Ma Ke <make_ruc2021@163.com>,
	stable@vger.kernel.org
Subject: [PATCH] tpm: ibmvtpm: Fix IRQ and resource leaks on probe failure
Date: Thu, 24 Dec 2026 12:38:42 +0800
Message-ID: <20261224043843.2826441-1-make_ruc2021@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wDnT6TUoSxrxuQmRQ--.54261S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxXF1kXr45ZryfCr4UAryrJFb_yoW5Ww15pF
	4vgF98ArW0qwsYgrsIq3WkuF1xGFy8Kr40krZ2kwnrZrn0kF4Y9r18Ary2vF4UJrW8CF4k
	W39YvF4fuFyDuF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0z_D737UUUUU=
X-CM-SenderInfo: 5pdnvshuxfjiisr6il2tof0z/xtbC9RuEj2ssoduFPAAA3h
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tpm_ibmvtpm_probe() requests the VIO IRQ and stores ibmvtpm as the
handler cookie. If probe fails after request_irq(), the error path
jumps to init_irq_cleanup. This happens in vio_enable_interrupts(),
the CRQ init/version/RTCE-size commands, or the CRQ response timeout.
The cleanup frees CRQ memory and kfree()s ibmvtpm. It does not call
free_irq(). The IRQ handler can then run with a dangling pointer.
This causes a use-after-free. A failed tpm_chip_register() also
returns without running any cleanup.

Route all post-request_irq failures through a new label. This includes
tpm_chip_register() failure. The new label calls free_irq() before
releasing the CRQ, DMA mapping, RTCE buffer and ibmvtpm. Keep the
request_irq() failure path free of free_irq().

Found by code review.

Fixes: afb5abc262e9 ("tpm: two-phase chip management functions")
Cc: stable@vger.kernel.org
Signed-off-by: Ma Ke <make_ruc2021@163.com>
---
 drivers/char/tpm/tpm_ibmvtpm.c | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/drivers/char/tpm/tpm_ibmvtpm.c b/drivers/char/tpm/tpm_ibmvtpm.c
index 51c7e2add3d2..389a93be758a 100644
--- a/drivers/char/tpm/tpm_ibmvtpm.c
+++ b/drivers/char/tpm/tpm_ibmvtpm.c
@@ -655,7 +655,7 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
 	rc = vio_enable_interrupts(vio_dev);
 	if (rc) {
 		dev_err(dev, "Error %d enabling interrupts\n", rc);
-		goto init_irq_cleanup;
+		goto free_irq_cleanup;
 	}
 
 	init_waitqueue_head(&ibmvtpm->wq);
@@ -668,15 +668,15 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
 
 	rc = ibmvtpm_crq_send_init(ibmvtpm);
 	if (rc)
-		goto init_irq_cleanup;
+		goto free_irq_cleanup;
 
 	rc = ibmvtpm_crq_get_version(ibmvtpm);
 	if (rc)
-		goto init_irq_cleanup;
+		goto free_irq_cleanup;
 
 	rc = ibmvtpm_crq_get_rtce_size(ibmvtpm);
 	if (rc)
-		goto init_irq_cleanup;
+		goto free_irq_cleanup;
 
 	if (!wait_event_timeout(ibmvtpm->crq_queue.wq,
 				ibmvtpm->rtce_buf != NULL,
@@ -690,7 +690,14 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
 	if (!strcmp(id->compat, "IBM,vtpm20"))
 		chip->flags |= TPM_CHIP_FLAG_TPM2;
 
-	return tpm_chip_register(chip);
+	rc = tpm_chip_register(chip);
+	if (rc)
+		goto free_irq_cleanup;
+
+	return 0;
+
+free_irq_cleanup:
+	free_irq(vio_dev->irq, ibmvtpm);
 init_irq_cleanup:
 	do {
 		rc1 = plpar_hcall_norets(H_FREE_CRQ, vio_dev->unit_address);
@@ -700,6 +707,11 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
 			 DMA_BIDIRECTIONAL);
 cleanup:
 	if (ibmvtpm) {
+		if (ibmvtpm->rtce_buf) {
+			dma_unmap_single(dev, ibmvtpm->rtce_dma_handle,
+					ibmvtpm->rtce_size, DMA_BIDIRECTIONAL);
+			kfree(ibmvtpm->rtce_buf);
+		}
 		if (crq_q->crq_addr)
 			free_page((unsigned long)crq_q->crq_addr);
 		kfree(ibmvtpm);
-- 
2.43.0


