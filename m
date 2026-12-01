Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85740606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 14:08:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YO//s0vG
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf2mf1wqjz3dLH;
	Wed, 02 Dec 2026 01:08:34 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796121671;
	cv=none; b=VXM4AOFqRSlFax1r9jnPpD7+5kcaegiT6c6bEa4mnt/KX2inKXkchTbsumU0d257eTNJSB5jud0qKa4lIBaYNppccqp7F+wTFca07m2olRY6g8sgfA2sc3tM/SX39Du6HnN4nGrbOAD5AOegbWhScMD1GSy6mwxX7qtsbmGLaQOeSsx0PK70Rwzj8QWyiZIu9+N5nZKD57sHmZXH8k3Cry/m6st99xSvgEQy4Np7w/yM5qOaG38R1oYpKnqAY/FViYykQpylMdXeAmQSIU2Z/yGFBbkL9H3wdikx/agQwT/cZTPl9GUxAfSApvV7OFuVQPxttOgUpJrE4ts+tAxtXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796121671; c=relaxed/relaxed;
	bh=sR1aIgiCnRcmZW3QgFD0GKCVAvaC1F8uCTcxTSHbUyM=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version; b=Rs1nrM8RzGFxa+o8zMzAmqw1I6mdpemoKXS/gHEwmfyC416azRYKf5Nl0u7RFfx3CRe77a5kTYW5R1C2QWUIChdIoHjCWllfNCfCdyH5tWtqguSJ06I+ph0j5iDDPGlw/T5TQajLB6R0FG9Rgph+Jh6pLFD+1la0bOgUx39RdoVAVhx5C5Ti8YVV2bvbT0vtBFxo+k5HfOtF8gEzzdl3LWNHJjQjgRyNcwA1akpTsiEoNLcO1SKl++zWOkvck0z2nmyaZ6M8/VVm/QUZ+G+CNvcCmhleK3gd83fGZ/4gega6VmQaVhKS8J0gz1vp3dnl87ANLGKGL3jlS4LNoQJQjg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com; dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YO//s0vG; dkim-atps=neutral; spf=pass (client-ip=220.197.31.4; helo=m16.mail.163.com; envelope-from=fuwh1120@163.com; receiver=lists.ozlabs.org) smtp.mailfrom=163.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YO//s0vG;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=163.com (client-ip=220.197.31.4; helo=m16.mail.163.com; envelope-from=fuwh1120@163.com; receiver=lists.ozlabs.org)
X-Greylist: delayed 9603 seconds by postgrey-1.37 at boromir; Tue, 01 Dec 2026 21:41:08 AEDT
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdy9J0phvz3cSP
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 21:41:04 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=sR
	1aIgiCnRcmZW3QgFD0GKCVAvaC1F8uCTcxTSHbUyM=; b=YO//s0vGcsV/x5CyMV
	mXF6UHKP3tXzsFkYwUzhqPZjDiA8zIYvJdKvT/fc1FZ9P1goVJ5t8YnJeJzMTjAn
	g20z3mQs90UkCm4PRR3U++65PfG+V8ohIt9AlIC4GHzpUVXfEs40ugDvW9OuCoyW
	zRzzGnIFJwzUth3JLU/kqey2w=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3X8bSow5rBggYLw--.15394S2;
	Tue, 01 Dec 2026 18:39:15 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: nkapron@google.com,
	gregkh@linuxfoundation.org,
	haoxiang_li2024@163.com,
	X.Xie@freescale.com,
	arnd@arndb.de,
	leoyang.li@nxp.com,
	balbi@ti.com,
	sebastian@breakpoint.cc
Cc: linux-usb@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH] usb: gadget: fsl_qe_udc: Fix gadget lifetime and probe resource leaks
Date: Tue,  1 Dec 2026 18:39:11 +0800
Message-Id: <20261201103911.3309038-1-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wD3X8bSow5rBggYLw--.15394S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJF48Gw4DGrW5JFWfWw4kJFb_yoW5ZF1DpF
	WkGayUtrWUAFWvva17Ar1kZ3WFyws7tryxKr4xKFWxZ3WrX34xXr1Utr1ayFW8XFW8uF42
	qanrK3WrtFZ7ZrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U16wtUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7RR8HGsOo9RQhAAA3f
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

qe_udc_config() allocates an endpoint parameter block in MURAM.
However, failures in qe_udc_probe() free the controller without
releasing this block.

Furthermore, usb_add_gadget_udc_release() drops the gadget
reference on registration failure, potentially invoking
qe_udc_release() before probe has finished unwinding. This can
result in a NULL pointer dereference in complete(), use-after-free
and double free. A similar lifetime issue exists on removal.

Initialize the gadget immediately after qe_udc_config() succeeds
and register it separately using usb_add_gadget(). Release the
initial gadget reference only after the remaining resources have
been cleaned up on probe failure and removal.

Found it by self-developed static analysis tool. Compile-test
passed.

Fixes: 3948f0e0c999 ("usb: add Freescale QE/CPM USB peripheral controller driver")
Fixes: d77c1198666d ("usb: gadget: fsl_qe_udc: convert to new style start/stop")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/usb/gadget/udc/fsl_qe_udc.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/drivers/usb/gadget/udc/fsl_qe_udc.c b/drivers/usb/gadget/udc/fsl_qe_udc.c
index 603c77ff129f..bca063882863 100644
--- a/drivers/usb/gadget/udc/fsl_qe_udc.c
+++ b/drivers/usb/gadget/udc/fsl_qe_udc.c
@@ -2461,14 +2461,14 @@ static int qe_ep_config(struct qe_udc *udc, unsigned char pipe_num)
 static void qe_udc_release(struct device *dev)
 {
 	struct qe_udc *udc = container_of(dev, struct qe_udc, gadget.dev);
-	int i;
+	struct completion *done = udc->done;
 
-	complete(udc->done);
 	cpm_muram_free(cpm_muram_offset(udc->ep_param[0]));
-	for (i = 0; i < USB_MAX_ENDPOINTS; i++)
-		udc->ep_param[i] = NULL;
 
 	kfree(udc);
+
+	if (done)
+		complete(done);
 }
 
 /* Driver probe functions */
@@ -2493,6 +2493,8 @@ static int qe_udc_probe(struct platform_device *ofdev)
 		return -ENOMEM;
 	}
 
+	usb_initialize_gadget(&ofdev->dev, &udc->gadget, qe_udc_release);
+
 	udc->soc_type = (unsigned long)device_get_match_data(&ofdev->dev);
 	udc->usb_regs = of_iomap(np, 0);
 	if (!udc->usb_regs) {
@@ -2579,8 +2581,7 @@ static int qe_udc_probe(struct platform_device *ofdev)
 		goto err4;
 	}
 
-	ret = usb_add_gadget_udc_release(&ofdev->dev, &udc->gadget,
-			qe_udc_release);
+	ret = usb_add_gadget(&udc->gadget);
 	if (ret)
 		goto err5;
 
@@ -2614,7 +2615,7 @@ static int qe_udc_probe(struct platform_device *ofdev)
 err2:
 	iounmap(udc->usb_regs);
 err1:
-	kfree(udc);
+	usb_put_gadget(&udc->gadget);
 	return ret;
 }
 
@@ -2637,9 +2638,8 @@ static void qe_udc_remove(struct platform_device *ofdev)
 	unsigned int size;
 	DECLARE_COMPLETION_ONSTACK(done);
 
-	usb_del_gadget_udc(&udc->gadget);
+	usb_del_gadget(&udc->gadget);
 
-	udc->done = &done;
 	tasklet_disable(&udc->rx_tasklet);
 
 	if (udc->nullmap) {
@@ -2679,6 +2679,8 @@ static void qe_udc_remove(struct platform_device *ofdev)
 
 	iounmap(udc->usb_regs);
 
+	udc->done = &done;
+	usb_put_gadget(&udc->gadget);
 	/* wait for release() of gadget.dev to free udc */
 	wait_for_completion(&done);
 }
-- 
2.25.1


