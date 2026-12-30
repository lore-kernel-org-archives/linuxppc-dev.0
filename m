Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5996B606A31F
	for <linuxppc-dev@archiver.kernel.org>; Wed, 30 Dec 2026 12:08:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=anonq3Xp
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzpl13Dmnz2xwL;
	Wed, 30 Dec 2026 23:08:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798632525;
	cv=none; b=HzujRqbowDzOhBl8tEKIiq/EEO5p/a6wGHFNfZrzYSUtYgDY3OWckKP0RqZdsx2YGe2S0/Oy+FcJj/o3wR6EJqaVYttZeCs4Rhd8bRQu0rJh0gV5FgIdCpMvA/34waoNV96eByAd9HnVKC656C6Si4nP5ixPGO2AoYcrUbc1hYHLyqi8h8j5PEdjhZVt/2nT9dCUiZV5kNqeVMtfw5yJqI0tWPhZm9izuz9Nhkqptc5KYTX69rIRKYNvzJ23kSKO85ZM1dOBM26WrKsBzwuE84piPJLEHA0TiSJ8qbXu3pKZAS7C6tWVOYf1RXI/+qw8cq2aEFjMKcPLnv4nIQGJ0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798632525; c=relaxed/relaxed;
	bh=19f3BDBjwXkVNRFD6S1+sMJaMifErZVQNpeTdT/RtSs=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=BclHfCTf6SJeXW92H0ClzYY6nrgVGCOWwpitvhHduMKoeg/ZPfCyQoeXJQ1AgXuSvfZCBVddLYzQ9bBQ8uBJaa/uc3c1wYgDgIhJzs7Tm7W3N6I9zqHKDbSEMUHo/gb7w1c43TxoF2tRXAJvFz1a7dqq8jkXKIsR5y1ZX9PPqX+P6Qug7xBV7Z8WnTbDLPSRXu+fv4ke5UPhSvibVFwxykjpaelyqOY0EoFJEIq8gVmohgtImuDSFxR/dSV9nWBhBkeBfslRYPqCDS9X/pMFAsOicxIKvzee8hR3bzKY4B0Txy2OR19RhIj8vHZqVBM4XPzvMVwSYq/Fti5uD4J2aQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com; dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=anonq3Xp; dkim-atps=neutral; spf=pass (client-ip=117.135.210.2; helo=m16.mail.163.com; envelope-from=make_ruc2021@163.com; receiver=lists.ozlabs.org) smtp.mailfrom=163.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=anonq3Xp;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=163.com (client-ip=117.135.210.2; helo=m16.mail.163.com; envelope-from=make_ruc2021@163.com; receiver=lists.ozlabs.org)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzpkt3zWFz2xr2
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 30 Dec 2026 23:08:34 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=19
	f3BDBjwXkVNRFD6S1+sMJaMifErZVQNpeTdT/RtSs=; b=anonq3Xp8b6x0pv6yW
	ka1SWRQn8HWPVE3nUNdc1c8RJCYBtPtK2fCqnSPfyVU4bQj7U/MMVAH0qwIYJFvn
	b/4BxWejiV1jWkkrI/lWD0qjHpPl5UDh6U8KUbY3VtTDV47cXGXYJ1YHU3KqKTYM
	btQUcZkiWe6knKKCVWpEL2cwY=
Received: from ubuntu.. (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgCHpiT18zRrNikJPA--.60459S4;
	Wed, 30 Dec 2026 20:07:29 +0800 (CST)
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
Subject: [PATCH v2] tpm: ibmvtpm: Fix IRQ and resource leaks on probe failure
Date: Wed, 30 Dec 2026 20:07:15 +0800
Message-ID: <20261230120715.1005297-1-make_ruc2021@163.com>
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
X-CM-TRANSID:PigvCgCHpiT18zRrNikJPA--.60459S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxXF1kXr45ZF1Duw4fGw18AFb_yoW5Ar4kpF
	4vgF90yrW0qanYgrsIq3WkuF1xGFWIgrW0krW2kwnrZFn0kr4F9r18Ary2vF4UJrWkCF4k
	W39YvF4fuFyDuF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pi8hLrUUUUU=
X-CM-SenderInfo: 5pdnvshuxfjiisr6il2tof0z/xtbC1AElMGs09AGbowAA3S
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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

Fixes: afb5abc262e9 ("tpm: two-phase chip management functions")
Cc: stable@vger.kernel.org
Signed-off-by: Ma Ke <make_ruc2021@163.com>
---
Changes in v2:
- Drop the last sentence as suggested by Jarkko.
---
 drivers/char/tpm/tpm_ibmvtpm.c | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/drivers/char/tpm/tpm_ibmvtpm.c b/drivers/char/tpm/tpm_ibmvtpm.c
index 98e0fea94b59..f0b6d573d5f3 100644
--- a/drivers/char/tpm/tpm_ibmvtpm.c
+++ b/drivers/char/tpm/tpm_ibmvtpm.c
@@ -662,7 +662,7 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
 	rc = vio_enable_interrupts(vio_dev);
 	if (rc) {
 		dev_err(dev, "Error %d enabling interrupts\n", rc);
-		goto init_irq_cleanup;
+		goto free_irq_cleanup;
 	}
 
 	init_waitqueue_head(&ibmvtpm->wq);
@@ -675,15 +675,15 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
 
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
@@ -697,7 +697,14 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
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
@@ -707,6 +714,11 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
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


