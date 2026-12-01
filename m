Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50A31606A32D
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 14:05:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=V+8Sw5mN
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf2jJ0Pscz3dJb;
	Wed, 02 Dec 2026 01:05:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796130963;
	cv=none; b=cMGc2EI0/kpDTW/EPkZtqB8AcZVxBf5C/L2vH+Lewbywjj1M6HOODPcPiSBNd4wXn3gRvROlM4b5aT0i0e5icjwxbQhOds+yvQLEJBUKfnHN+CRLjM2swFulFRasGOfHz2SxfeDjE3Bm9PK98zvHAtgw7R1jfKAJ2BYpBnc8OocshhclBwN0RLro9b8ZELk6cpOq9ZTuQFBijgNK5MEXPbHekJ+WB36KVjz5SB2WkVuMMS83qjb1X589cAL8B0qqCSWdt6TWyjyIoiXp9MwUSzVPgMm/Bpd+hj/rGiRyJCst6OTgYs+yGlIj3ifXOy7Qlcr1srGZUPpiv5BqSATX+A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796130963; c=relaxed/relaxed;
	bh=DrEarzHxEomLPYUzIo5SglixelCFhMOHUrRlWHacnvo=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=SJkuynpksmEcAgfWwuP2MTRih6p73LvkWSQuplIdHl6dvqXEI8jIBEbCeVqAoRWut0ArczVYLFTJOKR0btiT0P9DXqUfWOEuNyxHsHlHM6G6yJWvvNdlqKR3HRHXkOJwIeGo7LBDncF2yy6eqS8boU+V8VYt3dOTPLBO598lRT/svPxzRczozPeu8LrVXI5wVqFqISTD/7LPhtRDMG3cWNCBHzcxeYoxpL0xthCCBcU7ONvw04g27qftf5R0r/51lXt+4E4OnPWkt2l6jwE8gweIL2m2dVcZ7e4ckDRc5dRQMJ/qt+5QEI0RTMwTIZyLYH0rwr4Gi96aqnzqk8EdVA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com; dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=V+8Sw5mN; dkim-atps=neutral; spf=pass (client-ip=220.197.31.5; helo=m16.mail.163.com; envelope-from=fuwh1120@163.com; receiver=lists.ozlabs.org) smtp.mailfrom=163.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=V+8Sw5mN;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=163.com (client-ip=220.197.31.5; helo=m16.mail.163.com; envelope-from=fuwh1120@163.com; receiver=lists.ozlabs.org)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf1by4t9Hz3cm9
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 00:15:55 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Dr
	EarzHxEomLPYUzIo5SglixelCFhMOHUrRlWHacnvo=; b=V+8Sw5mNy3ymQCjidv
	3Pv/O1gXAb6vtozH2I6RT5bXsbeD4MSDXNmEEJdkrSQCMFftkuvpL0q+1vDqrYaZ
	gYOcGvF+WFljUYv25ktgqDWLXEF2SPAgBbPjGa0ROg7Btmhe4RmuE82Ycagbl3w3
	pgFVWW/o+aWz+ewyLSBVSqI7o=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgC33z5ayA5rXTmJJQ--.10181S4;
	Tue, 01 Dec 2026 21:15:09 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: nkapron@google.com,
	gregkh@linuxfoundation.org,
	johan@kernel.org,
	u.kleine-koenig@baylibre.com,
	balbi@ti.com
Cc: linux-usb@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH 2/3] usb: gadget: fsl_udc: Fix gadget lifetime and probe resource leaks
Date: Tue,  1 Dec 2026 21:15:00 +0800
Message-Id: <20261201131501.3418743-3-fuwh1120@163.com>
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
X-CM-TRANSID:PigvCgC33z5ayA5rXTmJJQ--.10181S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxKF4DZr4fuFW5Zr1DZr47Arb_yoWxCr4Upa
	13Ga13JrW8tFs5tF47Ca1kZF1fWw47tr1kGrZrGF4xWw1fZ34DJry8AryFyay8XF97tr13
	AF4ktF4fAFnrAFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UG1v-UUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7R2nR2sOyF2h7AAA3t
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If dma_pool_create() fails after struct_udc_setup() succeeds,
fsl_udc_probe() returns without freeing the endpoint state, queue heads,
status request or its buffer.

Furthermore, usb_add_gadget_udc_release() may invoke fsl_udc_release()
on registration failure before probe has finished accessing the
controller. A similar lifetime issue exists on removal.

Separate gadget initialization and registration, and retain the initial
gadget reference until the remaining resources have been released.

Introduce struct_udc_cleanup() to release the resources allocated by
struct_udc_setup() on both probe failure and removal. Move DMA pool
creation before hardware initialization and leave the controller
allocation to the gadget release callback.

Found it by a self-developed static analysis tool. Compile-test passed.

Fixes: eab35c4e6d95 ("usb: gadget: fsl_udc_core: let udc-core manage gadget->dev")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/usb/gadget/udc/fsl_udc_core.c | 77 ++++++++++++++++-----------
 1 file changed, 47 insertions(+), 30 deletions(-)

diff --git a/drivers/usb/gadget/udc/fsl_udc_core.c b/drivers/usb/gadget/udc/fsl_udc_core.c
index ae65ff89e4a7..bf30c64e4983 100644
--- a/drivers/usb/gadget/udc/fsl_udc_core.c
+++ b/drivers/usb/gadget/udc/fsl_udc_core.c
@@ -2217,10 +2217,12 @@ static int fsl_proc_read(struct seq_file *m, void *v)
 /* Release udc structures */
 static void fsl_udc_release(struct device *dev)
 {
-	complete(udc_controller->done);
-	dma_free_coherent(dev->parent, udc_controller->ep_qh_size,
-			udc_controller->ep_qh, udc_controller->ep_qh_dma);
-	kfree(udc_controller);
+	struct fsl_udc *udc = container_of(dev, struct fsl_udc, gadget.dev);
+	struct completion *done = udc->done;
+
+	kfree(udc);
+	if (done)
+		complete(done);
 }
 
 /******************************************************************
@@ -2301,6 +2303,15 @@ eps_alloc_failed:
 
 }
 
+static void struct_udc_cleanup(struct fsl_udc *udc)
+{
+	kfree(udc->status_req->req.buf);
+	kfree(udc->status_req);
+	dma_free_coherent(udc->dev, udc->ep_qh_size,
+			  udc->ep_qh, udc->ep_qh_dma);
+	kfree(udc->eps);
+}
+
 /*----------------------------------------------------------------
  * Setup the fsl_ep struct for eps
  * Link fsl_ep->ep to gadget->ep_list
@@ -2360,12 +2371,15 @@ static int fsl_udc_probe(struct platform_device *pdev)
 	int ret = -ENODEV;
 	unsigned int i;
 	u32 dccparams;
+	DECLARE_COMPLETION_ONSTACK(done);
 
 	udc_controller = kzalloc_obj(struct fsl_udc);
 	if (udc_controller == NULL)
 		return -ENOMEM;
 
 	udc_controller->dev = &pdev->dev;
+	usb_initialize_gadget(&pdev->dev, &udc_controller->gadget,
+			      fsl_udc_release);
 	pdata = dev_get_platdata(&pdev->dev);
 	udc_controller->pdata = pdata;
 	spin_lock_init(&udc_controller->lock);
@@ -2377,7 +2391,7 @@ static int fsl_udc_probe(struct platform_device *pdev)
 		if (IS_ERR_OR_NULL(udc_controller->transceiver)) {
 			dev_err(&pdev->dev, "Can't find OTG driver!\n");
 			ret = -ENODEV;
-			goto err_kfree;
+			goto err_put_gadget;
 		}
 	}
 #endif
@@ -2385,7 +2399,7 @@ static int fsl_udc_probe(struct platform_device *pdev)
 	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
 	if (!res) {
 		ret = -ENXIO;
-		goto err_kfree;
+		goto err_put_gadget;
 	}
 
 	if (pdata->operating_mode == FSL_USB2_DR_DEVICE) {
@@ -2393,7 +2407,7 @@ static int fsl_udc_probe(struct platform_device *pdev)
 					driver_name)) {
 			dev_err(&pdev->dev, "failed to request mem region\n");
 			ret = -EBUSY;
-			goto err_kfree;
+			goto err_put_gadget;
 		}
 	}
 
@@ -2452,6 +2466,16 @@ static int fsl_udc_probe(struct platform_device *pdev)
 		goto err_free_irq;
 	}
 
+	/* Allocate the pool before programming the queue head address. */
+	udc_controller->td_pool = dma_pool_create("udc_td", &pdev->dev,
+						  sizeof(struct ep_td_struct),
+						  DTD_ALIGNMENT,
+						  UDC_DMA_BOUNDARY);
+	if (!udc_controller->td_pool) {
+		ret = -ENOMEM;
+		goto err_free_setup;
+	}
+
 	if (IS_ERR_OR_NULL(udc_controller->transceiver)) {
 		/* initialize usb hw reg except for regs for EP,
 		 * leave usbintr reg untouched */
@@ -2492,25 +2516,18 @@ static int fsl_udc_probe(struct platform_device *pdev)
 		struct_ep_setup(udc_controller, i * 2 + 1, name, 1);
 	}
 
-	/* use dma_pool for TD management */
-	udc_controller->td_pool = dma_pool_create("udc_td", &pdev->dev,
-			sizeof(struct ep_td_struct),
-			DTD_ALIGNMENT, UDC_DMA_BOUNDARY);
-	if (udc_controller->td_pool == NULL) {
-		ret = -ENOMEM;
-		goto err_free_irq;
-	}
-
-	ret = usb_add_gadget_udc_release(&pdev->dev, &udc_controller->gadget,
-			fsl_udc_release);
+	ret = usb_add_gadget(&udc_controller->gadget);
 	if (ret)
-		goto err_del_udc;
+		goto err_free_setup;
 
 	create_proc_file();
 	return 0;
 
-err_del_udc:
+err_free_setup:
+	free_irq(udc_controller->irq, udc_controller);
 	dma_pool_destroy(udc_controller->td_pool);
+	struct_udc_cleanup(udc_controller);
+	goto err_exit;
 err_free_irq:
 	free_irq(udc_controller->irq, udc_controller);
 err_exit:
@@ -2521,8 +2538,10 @@ err_iounmap:
 err_release_mem_region:
 	if (pdata->operating_mode == FSL_USB2_DR_DEVICE)
 		release_mem_region(res->start, resource_size(res));
-err_kfree:
-	kfree(udc_controller);
+err_put_gadget:
+	udc_controller->done = &done;
+	usb_put_gadget(&udc_controller->gadget);
+	wait_for_completion(&done);
 	udc_controller = NULL;
 	return ret;
 }
@@ -2537,25 +2556,23 @@ static void fsl_udc_remove(struct platform_device *pdev)
 
 	DECLARE_COMPLETION_ONSTACK(done);
 
-	udc_controller->done = &done;
-	usb_del_gadget_udc(&udc_controller->gadget);
+	usb_del_gadget(&udc_controller->gadget);
 
 	/* DR has been stopped in usb_gadget_unregister_driver() */
 	remove_proc_file();
 
-	/* Free allocated memory */
-	kfree(udc_controller->status_req->req.buf);
-	kfree(udc_controller->status_req);
-	kfree(udc_controller->eps);
-
-	dma_pool_destroy(udc_controller->td_pool);
 	free_irq(udc_controller->irq, udc_controller);
+	dma_pool_destroy(udc_controller->td_pool);
+	struct_udc_cleanup(udc_controller);
 	iounmap(dr_regs);
 	if (res && (pdata->operating_mode == FSL_USB2_DR_DEVICE))
 		release_mem_region(res->start, resource_size(res));
 
 	/* free udc --wait for the release() finished */
+	udc_controller->done = &done;
+	usb_put_gadget(&udc_controller->gadget);
 	wait_for_completion(&done);
+	udc_controller = NULL;
 
 	/*
 	 * do platform specific un-initialization:
-- 
2.25.1


