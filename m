Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EFFD606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 08:01:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=gP4ouCE5
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlQBY2WVRz2ybQ;
	Thu, 10 Dec 2026 19:01:09 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796889669;
	cv=none; b=XTiGgwDoZ0lBRR+g1jLgorf/pukyW/UsRu47GBfy1VGTqJKfGyG+xBObktKLFxZro+tVDXcJlZy+ajiSOahFW/E/1rfz09wqu43NPNuVsvn8tGIlr3mjH3upTxbl8R13wzJHbOMu+yc33WfMVEFdVEYpNN1QCkKCIOF3eeNRNeJ5YB0nmJclzx/lAqMFmTytf2vIv8qeucJZN5CXJHE7Iq+n4Aj7vRn3blAD0S4z17CN89TtM4rkbmnRSD6IjrEcTYzA8yIGFpzp7Gwdq7x/F0YYs5kWi8jO8N1Jbyex/2kajqoWsYA0gmxn2OzmKZYTalMcZrCXFRjalQmiP3sLkA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796889669; c=relaxed/relaxed;
	bh=PVZ2xE9SQXPwdagyBjkxkkjYmXwtjCiQMe1vQQFFB5o=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=GZLVMmXid9O/XnzMDJxah1lB1tScF9ei6vB+ckjwaj3QqQxRXvsNm/WK0pSx/AccThb926kCalRLq/VxZPb7QRy/7iYTMmfC0x0G4bKkETr4s6VWkF7vi3aeiZtZEGLTRNVFtV9L549Q0+hJtH5CfVC0DZ/5oqw/Xm93Od+t2Hk0bgFZ0AU8pwhhq8STwnXWyBQR+gCOg5tRpXGC5fs6fzxpL+cz+0YG91sIn07GUXCKnGkjZMEzd4sogW8IyDN1M+C6TebJgsTVLt55ng+7OzsqI5atiNAt355Hj6/gWqZLYXOxe5voshVyg4+RTEo8sbQ253xUIG9XdRq6uzI1Qg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn; dkim=pass (1024-bit key; unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=gP4ouCE5; dkim-atps=neutral; spf=pass (client-ip=101.71.155.101; helo=mail-m155101.qiye.163.com; envelope-from=yuanfuxie@stu.pku.edu.cn; receiver=lists.ozlabs.org) smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=gP4ouCE5;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=stu.pku.edu.cn (client-ip=101.71.155.101; helo=mail-m155101.qiye.163.com; envelope-from=yuanfuxie@stu.pku.edu.cn; receiver=lists.ozlabs.org)
X-Greylist: delayed 306 seconds by postgrey-1.37 at boromir; Thu, 10 Dec 2026 19:01:02 AEDT
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlQBQ0xmbz2yXj
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 19:01:00 +1100 (AEDT)
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 706cece72;
	Thu, 10 Dec 2026 15:55:26 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	linuxppc-dev@lists.ozlabs.org,
	linux-integrity@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Kent Yoder <key@linux.vnet.ibm.com>,
	Ashley Lai <adlai@linux.vnet.ibm.com>
Subject: [PATCH] tpm: ibmvtpm: free irq on probe error paths
Date: Thu, 10 Dec 2026 15:55:18 +0800
Message-ID: <20261210075521.4174162-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa25ef3329703a1kunm6407fc5e824ab
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGk0dVklITUhKGh4ZTR8fHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=gP4ouCE57jjMTZ/5h0bZzAKIcN6LQTQMgsHYGng++iCBVW8n/kLBHVv9j/de6XgEr8ciYIIfOKp1yeE0NRqIRCr2u6iximaw2KZqxcYhzasZ666VEsrx0lL8s4C78Nj1YFW5ImS+l6CMnjtodff/C57zIWq7/4z/WEmGWs97ZIM=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=PVZ2xE9SQXPwdagyBjkxkkjYmXwtjCiQMe1vQQFFB5o=;
	h=date:mime-version:subject:message-id:from;
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

request_irq(vio_dev->irq, ibmvtpm_interrupt, 0, tpm_ibmvtpm_driver_name,
ibmvtpm) in tpm_ibmvtpm_probe() (drivers/char/tpm/tpm_ibmvtpm.c:648)
registers the interrupt handler with a pointer to the driver's
struct ibmvtpm_dev. When probe fails after this point -- failed
vio_enable_interrupts() at :655, failed ibmvtpm_crq_send_init(),
ibmvtpm_crq_get_version() or ibmvtpm_crq_get_rtce_size(), or the CRQ
response timeout at :681 -- the error paths jump to init_irq_cleanup
(:694), which frees crq_addr and kfree()s ibmvtpm (:704-705) without
ever calling free_irq(vio_dev->irq, ibmvtpm). The handler therefore
stays registered while holding a dangling pointer. A failed
tpm_chip_register() at :693 is worse in a different way: probe returns
directly without releasing anything, so the irq, the CRQ mapping, the
allocated rtce_buf and ibmvtpm itself are all left behind. The remove
path does call free_irq() (:353); only these probe failure paths miss
it.

An interrupt delivered after such a probe rollback reaches
ibmvtpm_interrupt() (tpm_ibmvtpm.c:569), which dereferences the freed
ibmvtpm_dev while draining the CRQ queue. With KASAN this reports a
slab-use-after-free read whose allocation and free stacks both land in
tpm_ibmvtpm_probe() and whose use stack starts at ibmvtpm_interrupt().

Add a free_irq_cleanup label that calls free_irq(vio_dev->irq,
ibmvtpm) and route the five failure paths after a successful
request_irq() there. Route a failed tpm_chip_register() there as well,
which also makes probe roll back on that path for the first time; that
is why the cleanup: label now releases ibmvtpm->rtce_buf and its DMA
mapping, which can already be allocated when that failure happens.
This mirrors what tpm_ibmvtpm_remove() already does and leaves the
successful probe path unchanged.

Gaosheng Cui posted a fix for this in November 2022, but it was not
merged; the error paths still lack free_irq() as of v7.4-rc6.

Fixes: 132f76294744 ("drivers/char/tpm: Add new device driver to support IBM vTPM")
Link: https://lore.kernel.org/r/20221119104642.3964551-1-cuigaosheng1@huawei.com
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on Linux v7.4-rc6 (commit 292ac9b693fa) with KASAN enabled.
Because CONFIG_TCG_IBMVTPM depends on PPC_PSERIES, the driver source is
unchanged but was built as an out-of-tree module on x86_64, with the
pSeries vio interface, the hcalls and the TPM core calls
(tpmm_chip_alloc(), tpm_chip_register()) provided by a stub module.
The stub allocates a virtual IRQ, calls tpm_ibmvtpm_probe() on a fake
vio device from a kernel thread, and injects one interrupt after probe
returns. The probe fails at the CRQ response timeout (:681) and
unwinds through init_irq_cleanup, and the injected interrupt then hits
the still-registered handler. Without the patch the KASAN
slab-use-after-free read in ibmvtpm_interrupt appeared in 3 of 3 runs;
the excerpt below is from one of them. With the patch applied and only
the ibmvtpm module swapped for the patched build (same script, same
IRQ injection), the probe rolled back the same way, no KASAN report,
WARNING or oops appeared, and the guest shut down cleanly, in 1 run.
Only this failure path was exercised; the stub's tpm_chip_register()
always succeeds, so the new register-failure branch and the rtce_buf
release were not run. scripts/checkpatch.pl --strict reports no errors
or warnings on the patch.

A reproducer is available privately on request.

[    9.663236] ==================================================================
[    9.663239] BUG: KASAN: slab-use-after-free in ibmvtpm_interrupt+0x2a/0x4d0 [ibmvtpm]
[    9.663244] Read of size 8 at addr ffff88800bb88810 by task swapper/0/0
	...
[    9.663323]  ibmvtpm_interrupt+0x2a/0x4d0 [ibmvtpm]
	...
[    9.663337]  __handle_irq_event_percpu+0x115/0x430
[    9.663346]  handle_irq_event+0x59/0xc0
[    9.663349]  handle_simple_irq+0xdf/0x100
	...
[    9.663654] Allocated by task 81:
[    9.663666]  tpm_ibmvtpm_probe+0xd3/0x7c0 [ibmvtpm]
	...
[    9.663684] Freed by task 81:
[    9.663695]  tpm_ibmvtpm_probe+0x4ef/0x7c0 [ibmvtpm]
	...
[    9.663708] The buggy address belongs to the object at ffff88800bb88800
[    9.663708]  which belongs to the cache kmalloc-512 of size 512
---
 drivers/char/tpm/tpm_ibmvtpm.c | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/drivers/char/tpm/tpm_ibmvtpm.c b/drivers/char/tpm/tpm_ibmvtpm.c
index 51c7e2add3d2..4ed49be5ad70 100644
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
@@ -668,29 +668,35 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
 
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
 				HZ)) {
 		rc = -ENODEV;
 		dev_err(dev, "CRQ response timed out\n");
-		goto init_irq_cleanup;
+		goto free_irq_cleanup;
 	}
 
 
 	if (!strcmp(id->compat, "IBM,vtpm20"))
 		chip->flags |= TPM_CHIP_FLAG_TPM2;
 
-	return tpm_chip_register(chip);
+	rc = tpm_chip_register(chip);
+	if (rc)
+		goto free_irq_cleanup;
+
+	return 0;
+free_irq_cleanup:
+	free_irq(vio_dev->irq, ibmvtpm);
 init_irq_cleanup:
 	do {
 		rc1 = plpar_hcall_norets(H_FREE_CRQ, vio_dev->unit_address);
@@ -700,6 +706,11 @@ reg_crq_cleanup:
 			 DMA_BIDIRECTIONAL);
 cleanup:
 	if (ibmvtpm) {
+		if (ibmvtpm->rtce_buf) {
+			dma_unmap_single(dev, ibmvtpm->rtce_dma_handle,
+					 ibmvtpm->rtce_size, DMA_BIDIRECTIONAL);
+			kfree(ibmvtpm->rtce_buf);
+		}
 		if (crq_q->crq_addr)
 			free_page((unsigned long)crq_q->crq_addr);
 		kfree(ibmvtpm);
-- 
2.43.0


