Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8123606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 14:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EN1hfz0V
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf2jf4mF1z3dKL;
	Wed, 02 Dec 2026 01:05:58 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796130964;
	cv=none; b=RT1iwsdJAOa2i5fuP33gnuxGto4PFIZ9I655aIDKtcKX5EJIxdBsTdAqW/CC8SsWkdxahbhWbmFXjUCkiCE35o52+8O4n51Hp3761+UZki4UrDCP3aYJdqdHn3u/SnG40wC9EwU3JVq0kG+T1oCdPGmcoOC1VEZOc+SrS0i/BqL5J6A/70BewstMdnNfSvwvVDSnl/uLRIA5iQ8rgrX/rbx0wS5W6jxlAadLRJ2Hgl/SH9s/0OTXX64et7k5lmrIHAL+QlaFp0TC73rBRELAN4m+WAlP3h74CuiPvgOEgNNADaeMazCx671eKdXOg6M4ruTHB54SkUQrlDm7J1YPEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796130964; c=relaxed/relaxed;
	bh=zJOm0i4qwoOsP8Wk2TjFAnB7gEMxoMypkMV7rmAwWtY=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=Qz93CJ2HdrmdJlmw+mzeW/efTyt1/W86RG2w0eDLPIt4CQJZhIX4+Qyf/6zLqQx09U8fxZfQM/ErP6B82SZ/R7LHIEOph3LTEvP45vjBu1USP5eJ5qIEYku0PgqEzjeXWqON6K82J4O+GGDPi5zL1Xto3S1jtOteGlnNMW/eZywhfKeqUb/xsPX7nGJMrLdoBaQhAcHCCTCiZa24OLnRjpqJkfw7NxMs/i9B0Ti4W2Z4F5qyEktSEXmerSSkK+qb1Evsfy+gFuEZa8kPX9n+FrhibxQ0luziQp/vHGxL/4rltoPZgmcqBzWepIELLLAqxmeb3Ym/50Ii6eYD4Ho9XQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com; dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EN1hfz0V; dkim-atps=neutral; spf=pass (client-ip=117.135.210.5; helo=m16.mail.163.com; envelope-from=fuwh1120@163.com; receiver=lists.ozlabs.org) smtp.mailfrom=163.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EN1hfz0V;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=163.com (client-ip=117.135.210.5; helo=m16.mail.163.com; envelope-from=fuwh1120@163.com; receiver=lists.ozlabs.org)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf1c250T2z3cmx
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 00:16:01 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=zJ
	Om0i4qwoOsP8Wk2TjFAnB7gEMxoMypkMV7rmAwWtY=; b=EN1hfz0V3OzhEjokbN
	eByxqAAAqg2VlrTS7FOoSD/qhsDZWWA1raJ/1sINHD0XpbX39FuuVyDjNd87UJHj
	kYJq+iTs+e5ZDizUenQDnaTZtiR5kGCQms5TRTf3kMS2kx702Mdlx4Iq6swBch6H
	3O5kfrUKDBF18h54HGgKH5kIo=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgC33z5ayA5rXTmJJQ--.10181S5;
	Tue, 01 Dec 2026 21:15:10 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: nkapron@google.com,
	gregkh@linuxfoundation.org,
	johan@kernel.org,
	u.kleine-koenig@baylibre.com,
	balbi@ti.com
Cc: linux-usb@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH 3/3] usb: gadget: fsl_udc: Register IRQ after allocating controller resources
Date: Tue,  1 Dec 2026 21:15:01 +0800
Message-Id: <20261201131501.3418743-4-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261201131501.3418743-1-fuwh1120@163.com>
References: <20261201131501.3418743-1-fuwh1120@163.com>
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
X-CM-TRANSID:PigvCgC33z5ayA5rXTmJJQ--.10181S5
X-Coremail-Antispam: 1Uf129KBjvJXoWxAFy3KF4rtrykZr1DuFWxZwb_yoW5XF45pa
	13Gay3JrW0qFn3JFWUGw18ZF1fXrZrt3W8KrZrKr1fWr4Sy3s8Ary8AryFyay8JF93Kr12
	kFs5tFs7AF1DurUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jY-erUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7h6nR2sOyF4xcQAA3j
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The interrupt handler can access endpoint state and the DMA descriptor
pool. However, the IRQ is currently requested before these resources are
allocated, complicating the probe error handling.

Move request_irq() after struct_udc_setup() and dma_pool_create() so
that the resources can be released in reverse acquisition order.

Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/usb/gadget/udc/fsl_udc_core.c | 29 +++++++++++++--------------
 1 file changed, 14 insertions(+), 15 deletions(-)

diff --git a/drivers/usb/gadget/udc/fsl_udc_core.c b/drivers/usb/gadget/udc/fsl_udc_core.c
index bf30c64e4983..398a4c19e86d 100644
--- a/drivers/usb/gadget/udc/fsl_udc_core.c
+++ b/drivers/usb/gadget/udc/fsl_udc_core.c
@@ -2451,22 +2451,14 @@ static int fsl_udc_probe(struct platform_device *pdev)
 	}
 	udc_controller->irq = ret;
 
-	ret = request_irq(udc_controller->irq, fsl_udc_irq, IRQF_SHARED,
-			driver_name, udc_controller);
-	if (ret != 0) {
-		dev_err(&pdev->dev, "cannot request irq %d err %d\n",
-				udc_controller->irq, ret);
-		goto err_exit;
-	}
-
 	/* Initialize the udc structure including QH member and other member */
 	if (struct_udc_setup(udc_controller, pdev)) {
 		dev_err(&pdev->dev, "Can't initialize udc data structure\n");
 		ret = -ENOMEM;
-		goto err_free_irq;
+		goto err_exit;
 	}
 
-	/* Allocate the pool before programming the queue head address. */
+	/* Acquire the pool and IRQ before programming the queue head address. */
 	udc_controller->td_pool = dma_pool_create("udc_td", &pdev->dev,
 						  sizeof(struct ep_td_struct),
 						  DTD_ALIGNMENT,
@@ -2476,6 +2468,14 @@ static int fsl_udc_probe(struct platform_device *pdev)
 		goto err_free_setup;
 	}
 
+	ret = request_irq(udc_controller->irq, fsl_udc_irq, IRQF_SHARED,
+			  driver_name, udc_controller);
+	if (ret) {
+		dev_err(&pdev->dev, "cannot request irq %d err %d\n",
+			udc_controller->irq, ret);
+		goto err_destroy_pool;
+	}
+
 	if (IS_ERR_OR_NULL(udc_controller->transceiver)) {
 		/* initialize usb hw reg except for regs for EP,
 		 * leave usbintr reg untouched */
@@ -2518,18 +2518,17 @@ static int fsl_udc_probe(struct platform_device *pdev)
 
 	ret = usb_add_gadget(&udc_controller->gadget);
 	if (ret)
-		goto err_free_setup;
+		goto err_free_irq;
 
 	create_proc_file();
 	return 0;
 
-err_free_setup:
+err_free_irq:
 	free_irq(udc_controller->irq, udc_controller);
+err_destroy_pool:
 	dma_pool_destroy(udc_controller->td_pool);
+err_free_setup:
 	struct_udc_cleanup(udc_controller);
-	goto err_exit;
-err_free_irq:
-	free_irq(udc_controller->irq, udc_controller);
 err_exit:
 	if (pdata->exit)
 		pdata->exit(pdev);
-- 
2.25.1


