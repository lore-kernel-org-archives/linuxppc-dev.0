Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD749606A325
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 03:47:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=IryhhuEu
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmXT90Bbcz30WX;
	Sat, 12 Dec 2026 14:47:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797047260;
	cv=none; b=fFMOtAeU8KroBBu7J7AVkGLJ/VSEx5RrU9n7SlinFQO9xaMJG4KPevw+HzOGXnldLTr2es2uJdNznO3+qlGfd2It2H9BJKlNdzf7PnynyoMSltGsxOwWh5zz7eZ1F6tYB78lLzoHQNWcWeXlyHebVm0cVEeC1ZGr7fy+PNPI+fX1fbLT+3cl1g4NLpaI5/Ytzkq6ZmTQODj4H2GsS1RxmaltiR5DIS9RFChVO+yCjOSRCUUmGyVhCiM2i8RfIDr9IZXB82C2ZlOOqBVFoje+gXQYI66y2ReVKXBa1yQj837g0DtAn5Ncse5YzKP/mPRaytpyIjTEX+J4cMNAuz6J7g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797047260; c=relaxed/relaxed;
	bh=lEdpwKpo/AttIQWuP5+ObNcS3ufQidq99bw8pX+ApxA=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=m1Q3AQTygHl6z+tQOXzNurRX64i9nTBq9z2+bicu92nBMkYmFhHRPxrBnJ8sS2RHDSfoB4kdwnL6alRIIBR9AJWN3vBWE9A/VLiQgLCat+AieVRRwZGyaVyweOOFpArtx+0theIE/ogvWyoidwCjdNIey64MilX+LHkNtiwt+nIMBa93so0Ve1XmvLfQSTWhCsWG2UwbBKstuqSBuKyz7jLaHHHxpb3No6ficOFJg1Se9qw8wlKEq3OsBc1+/XY1e9PKFHvtqQWkLe4kwKdq8SlYJK1a0Bki+3pJUUiItnSe9hjHaTyPRfDPuMqDUS4VEaRc/mNEML48g1Z8L0wkVw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn; dkim=pass (1024-bit key; unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=IryhhuEu; dkim-atps=neutral; spf=pass (client-ip=45.254.49.198; helo=mail-m49198.qiye.163.com; envelope-from=yuanfuxie@stu.pku.edu.cn; receiver=lists.ozlabs.org) smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=IryhhuEu;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=stu.pku.edu.cn (client-ip=45.254.49.198; helo=mail-m49198.qiye.163.com; envelope-from=yuanfuxie@stu.pku.edu.cn; receiver=lists.ozlabs.org)
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmXT46RmNz30WJ
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 14:47:32 +1100 (AEDT)
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a9729a2;
	Sat, 12 Dec 2026 11:47:25 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Jochen Friedrich <jochen@scram.de>,
	Andi Shyti <andi.shyti@kernel.org>,
	linuxppc-dev@lists.ozlabs.org,
	linux-i2c@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] i2c: cpm: request the IRQ after mapping the registers
Date: Sat, 12 Dec 2026 11:47:22 +0800
Message-ID: <20261212034723.2882734-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2685cd9bd03a1kunm05f9c89210083e
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHkpNVhhPThofHx8ZGh8fSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=IryhhuEuS4fy4vOPi2C2NUEi/woNp7Zvofh9JjWKjK0KkGAQRyH8e/W5/a2vaqOuCmrXKuvBCK4efo9Iz2FhVAluMCZ8/uepmzwsjcg0zrHWMAuYjmRdT5kLA/HL6+zkxkh4z4lZtPDLZCDtpsS9Xf12nFLaW8hzXRGc7f1gNYM=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=lEdpwKpo/AttIQWuP5+ObNcS3ufQidq99bw8pX+ApxA=;
	h=date:mime-version:subject:message-id:from;
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

cpm_i2c_setup() calls request_irq() at drivers/i2c/busses/i2c-cpm.c:442
before cpm->i2c_reg is assigned at :486, while the handler dereferences
it: cpm_i2c_interrupt() loads cpm->i2c_reg at :125 and reads
in_8(&i2c_reg->i2cer) at :128, an access to offset 0x10.

The line is not left masked by request_irq().  __setup_irq() runs
irq_startup() at kernel/irq/manage.c:1773 unless IRQF_NO_AUTOEN is set,
which on the CPM1 PIC ends in cpm_unmask_irq() setting the vector's
mask bit back (arch/powerpc/platforms/8xx/cpm1-ic.c:26-32), and installs
the action at :1796 before returning.  cpm comes from kzalloc_obj(), so
cpm->i2c_reg is NULL throughout the window between :442 and :486.  An
I2C interrupt that is pending or arrives inside that window reaches
cpm_i2c_interrupt(), which has no NULL check on the pointer, and the
read at NULL + 0x10 faults in interrupt context.

Request the interrupt at the end of cpm_i2c_setup(), after the parameter
RAM setup, the register mapping and the writes that clear i2cmr and
i2cer.  Everything request_irq() needs is already set up at that point:
cpm->irq, cpm->adap and cpm->i2c_wait are ready earlier in the function.
As the request is now the last step, the two failure paths above it have
no interrupt to release and return directly, a failed request goes to
out_muram so the mURAM/DPRAM buffer allocated before it is released, and
the out_irq label is removed.

With the unmodified driver, the fault reads:

  BUG: kernel NULL pointer dereference, address: 0000000000000010
  #PF: supervisor read access in kernel mode
  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
  CPU: 1 UID: 0 PID: 80 Comm: repro Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
  RIP: 0010:cpm_i2c_interrupt+0x38/0x70 [i2c_cpm_driver]
  RAX: 0000000000000010 RBX: ffff88800bce8000 RCX: ffffffffc001006d
  CR2: 0000000000000010
  Call Trace:
   <IRQ>
   __handle_irq_event_percpu+0x115/0x430
   handle_irq_event+0x59/0xc0
   handle_level_irq+0x120/0x250
   </IRQ>

RAX holds the NULL pointer plus 0x10, the offset of i2cer in struct
i2c_reg, and CR2 matches it.

Fixes: 61045dbe9d8d ("i2c: Add support for I2C bus on Freescale CPM1/CPM2 controllers")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/i2c/busses/i2c-cpm.c | 23 +++++++++--------------
 1 file changed, 9 insertions(+), 14 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep.  The
driver was built from an unmodified v7.3 source file; on x86_64 the
PowerPC MMIO accessors were mapped to the generic raw helpers, and the
device came from a synthetic "fsl,cpm1-i2c" node with a fake IRQ
domain.  A kretprobe held request_irq() for 3 s and a test module
injected the I2C interrupt in that window: the unmodified driver
reported the oops above in 5 of 5 runs.  With this patch applied the
same test gave no report in 3 of 3 runs and the probe completed.
checkpatch --strict is clean, and the patch applies to master
b3b75d4f18c4.

A reproducer is available privately on request.

diff --git a/drivers/i2c/busses/i2c-cpm.c b/drivers/i2c/busses/i2c-cpm.c
index 2cb6a233d313..4ccc5dd79ef2 100644
--- a/drivers/i2c/busses/i2c-cpm.c
+++ b/drivers/i2c/busses/i2c-cpm.c
@@ -438,18 +438,10 @@ static int cpm_i2c_setup(struct cpm_i2c *cpm)
 	if (!cpm->irq)
 		return -EINVAL;
 
-	/* Install interrupt handler. */
-	ret = request_irq(cpm->irq, cpm_i2c_interrupt, 0, "cpm_i2c",
-			  &cpm->adap);
-	if (ret)
-		return ret;
-
 	/* I2C parameter RAM */
 	i2c_base = of_iomap(ofdev->dev.of_node, 1);
-	if (i2c_base == NULL) {
-		ret = -EINVAL;
-		goto out_irq;
-	}
+	if (!i2c_base)
+		return -EINVAL;
 
 	if (of_device_is_compatible(ofdev->dev.of_node, "fsl,cpm1-i2c")) {
 
@@ -478,8 +470,7 @@ static int cpm_i2c_setup(struct cpm_i2c *cpm)
 
 	} else {
 		iounmap(i2c_base);
-		ret = -EINVAL;
-		goto out_irq;
+		return -EINVAL;
 	}
 
 	/* I2C control/status registers */
@@ -576,6 +567,12 @@ static int cpm_i2c_setup(struct cpm_i2c *cpm)
 	out_8(&cpm->i2c_reg->i2cmr, 0);
 	out_8(&cpm->i2c_reg->i2cer, 0xff);
 
+	/* Install interrupt handler. */
+	ret = request_irq(cpm->irq, cpm_i2c_interrupt, 0, "cpm_i2c",
+			  &cpm->adap);
+	if (ret)
+		goto out_muram;
+
 	return 0;
 
 out_muram:
@@ -595,8 +592,6 @@ out_ram:
 		iounmap(cpm->i2c_ram);
 	if (cpm->version == 2)
 		cpm_muram_free(cpm->i2c_addr);
-out_irq:
-	free_irq(cpm->irq, &cpm->adap);
 	return ret;
 }
 
-- 
2.43.0


