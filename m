Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97CAA606A6B3
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 08:21:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=H4MkI6/J
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnGVq2kYLz2yks;
	Sun, 13 Dec 2026 19:21:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797150099;
	cv=none; b=EURNEY1XC7kLy/OjuGJDObQe7NEi1OHOqA+XpQZFxWkwC94yyzwOZlSMbmGNEwfetSzHEJg+w/3OZQIDAP0JF47K3/SMpYDa7CWSrOdiJRU1Y0ZIOFb29efO035h1ReHsxp+FdHx8zniKKkmCmkPCupdQwiIImFnpb5bGPsYr4JRVYVEkcCzYuiUdfU0R1ldR9rEIRyRBGPpc7eadmHQtz5GPtjqKHmDqUzu6jP0xhbLLZz6UGdEU1qrE3xaJy7t7ddXcJDn7AoXiuhBkCwIZ2XKw3CmMFXQgXQb49SMWC4agEw0Ux2OIF1YB6z5b4fDHpqJkGq+ulICsf37NUn0JQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797150099; c=relaxed/relaxed;
	bh=3vPLyZyhuXjXFu44j4P7n9DsPBri4L2cBSzrbfSZeC8=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:Cc; b=UymjQTkquj/47BiCn6NtHj/GcXt/3uqVt7AgeCAT7ZTJ30p/DiVyk1QSYxNbdn65zZtdznFc7Pnly8sj/zXGaI+TfAts/6AHTLyW2SzaMpCn4LpSntaO1Oijc1h18waJBXf6mxrpepBoAyqFPuWlnmdMCQReJ/yHOjM8W8cqzzDP47Z416QUqIDJVt0YyGmMSWTTVKLma1Ra3KlAckxLiW6CjIQk+0GP2EVf8QtXYvEVLulxwsCU/FIwjVeNWYYnfpWzMoFV78MRwaEy5sfh5D2dpwZvTfFQAY4NT13ts5hWzZp1ER0fSxu/CS+C7JArsgSjaPZSGMRzJLvv0yqD3g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn; dkim=pass (1024-bit key; unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=H4MkI6/J; dkim-atps=neutral; spf=pass (client-ip=101.71.155.101; helo=mail-m155101.qiye.163.com; envelope-from=yuanfuxie@stu.pku.edu.cn; receiver=lists.ozlabs.org) smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=H4MkI6/J;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=stu.pku.edu.cn (client-ip=101.71.155.101; helo=mail-m155101.qiye.163.com; envelope-from=yuanfuxie@stu.pku.edu.cn; receiver=lists.ozlabs.org)
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnGVl3kMwz2yDm
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 19:21:33 +1100 (AEDT)
Received: from [127.0.1.1] (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b842b57;
	Sun, 13 Dec 2026 16:21:25 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Date: Sun, 13 Dec 2026 16:21:25 +0800
Subject: [PATCH v2] i2c: cpm: request the IRQ after mapping the registers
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-b182-v2-v2-1-3567d531b3d9@stu.pku.edu.cn>
X-B4-Tracking: v=1; b=H4sIAIRVHmsC/z3MQQqDMBCF4avIrJvgTKTarnqP4iLVsQ6FKIkRR
 XL3pi66/B+P74DAXjjAvTjA8ypBJpeDLgV0o3VvVtLnBirpioSkXtiQWknxcOtrtIyGLOT37Hm
 Q7ZSebe5RwjL5/YRX/K1/ozRVTUZT01BtKoVqj9YNcRN+hCXq+RM191F3DtqU0hcT5DoZowAAA
 A==
To: Jochen Friedrich <jochen@scram.de>, Andi Shyti <andi.shyti@kernel.org>, 
 linuxppc-dev@lists.ozlabs.org, linux-i2c@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.13.0
X-HM-Tid: 0aa26e7e10b303a1kunm32395bba14afe6
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQ08fVkIdSENOGRhJSUwYT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=H4MkI6/J34pgq7DKwQ+dwEL1LUvZ4svSDTKTg0wrIgRXm6jw2tqOC4xl9/5ifjYqnRjtjZk8vfl7V1d3vwa4f5b+mCiWH6dS9LAjOQaaPOyoyNprqEVfZoDBV9WGCofIkORlokFAYx7fNAgTTaIZ+ZLeggYZLjAzyECpZ2HiqGE=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=3vPLyZyhuXjXFu44j4P7n9DsPBri4L2cBSzrbfSZeC8=;
	h=date:mime-version:subject:message-id:from;
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

cpm_i2c_setup() enables the interrupt before cpm->i2c_reg is assigned,
and the handler dereferences that pointer.  Move request_irq() after
the register setup.

Fixes: 61045dbe9d8d ("i2c: Add support for I2C bus on Freescale CPM1/CPM2 controllers")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Request the I2C interrupt after the register mappings are initialized.
---
 drivers/i2c/busses/i2c-cpm.c | 23 +++++++++--------------
 1 file changed, 9 insertions(+), 14 deletions(-)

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
@@ -595,8 +592,6 @@ static int cpm_i2c_setup(struct cpm_i2c *cpm)
 		iounmap(cpm->i2c_ram);
 	if (cpm->version == 2)
 		cpm_muram_free(cpm->i2c_addr);
-out_irq:
-	free_irq(cpm->irq, &cpm->adap);
 	return ret;
 }
 

---
base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
change-id: 20261212-b182-v2-ef9d71ae132a

Best regards,
-- 
Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>


