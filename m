Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 455F4606A320
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 14:06:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LIVfnik9
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf2js72rQz3dL1;
	Wed, 02 Dec 2026 01:06:09 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796130966;
	cv=none; b=dtXnXKpESVmtLxYjsXb6hdcGRKEC55UCsfmPZY91fk09N3etCGkYF7iDdD1eBfduAU9/YIYuW10/yhPXkYXwiiFOYKstofbS8BPZIaBT7Cyt9e7eqchk1u4yy1IMxci1EOJjOYqUmNqrtB04ulPLV8Uv31dBVW3r5JMGwT4NlmaNZfGaE4lfPAVhkNGqmswI21bxNW7qv5QKnjCVa3D3pjoaWP5CFL8rubytwklo1jPvF259pr90vFX3vII/5a/pj0o4RhY8cIag2Cw1GzuOPNOAe1rCRKnVxIHSrX9CIl3g1gfSg2Ru9pI8UIxXnJnb3GlAs9yhcU3ZsLdsjoy4wA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796130966; c=relaxed/relaxed;
	bh=HDgm14SVGREKc6pwiHagd6ej+EnLzCqDzmn3g3N32GY=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=QN19LRN2qckhMo1yRToFo6dP3n4o0NRK6t5aS4teQVIVXmjsTH/IDXJ15yP/Q7VjqN0f4fNV78uwjy1c1U3h2BhBaheS0Nv6q1ssMyIhEFEZi9fdvco800bBVLmT1AG54gr8bTIOVj2aOuM2gicBGAWYtO7I6gm5NrQVYv7nC6djQrn2xboJYh6xMz/6D/RnsxcgsBGhAiaYIaMMLMCWoDoZjkW56HQO1f6Jgw8fJZ0o6x5UhiIOnebLu5DTg8RC1YcO+2kRvCT8q/9vnrTESR1PklNkN7dkPfyvXnquBEc0X/COW44b7abaLjxYD6U7aJp9XvdNiM3lz9DTdMbLUQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com; dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LIVfnik9; dkim-atps=neutral; spf=pass (client-ip=117.135.210.4; helo=m16.mail.163.com; envelope-from=fuwh1120@163.com; receiver=lists.ozlabs.org) smtp.mailfrom=163.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LIVfnik9;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=163.com (client-ip=117.135.210.4; helo=m16.mail.163.com; envelope-from=fuwh1120@163.com; receiver=lists.ozlabs.org)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf1c43mv1z3clw
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 00:16:04 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=HD
	gm14SVGREKc6pwiHagd6ej+EnLzCqDzmn3g3N32GY=; b=LIVfnik9MQHisW/CCD
	ezQtIlyxNrxZrGyaWOAprA5NUaz5ePaC74mrdjCi0afe83F0POh2Z6WpB+G0f1DE
	kRMk2Iec/vX8DHHl0UCJNM6/9gbG5+Qa3kltKnDP4vYf8UeWt77KgoaU+s8lhxbB
	Vy5oyDnRf9k6Nl2MKN6/eFxRM=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgC33z5ayA5rXTmJJQ--.10181S3;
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
Subject: [PATCH 1/3] usb: gadget: fsl_udc: Fix incorrect freeing of DMA queue heads
Date: Tue,  1 Dec 2026 21:14:59 +0800
Message-Id: <20261201131501.3418743-2-fuwh1120@163.com>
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
X-CM-TRANSID:PigvCgC33z5ayA5rXTmJJQ--.10181S3
X-Coremail-Antispam: 1Uf129KBjvdXoWrtryUtFWrur4fGw4ruFyDKFg_yoWkWFb_C3
	48Wr17Wr1Yqw1akr17W345ZryI9r18Xrs5uFnYkF43AFyYga12qw17Xr95Wa15ZFWDZFs5
	Cw4kJay2yw4IvjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUb_Ma5UUUUU==
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7h2nR2sOyF0xNAAA3m
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

struct_udc_setup() allocates queue heads using dma_alloc_coherent(),
but frees them using kfree() if a subsequent allocation fails.

Use dma_free_coherent() instead to correctly release the DMA memory.

Found it by code inspection. Compile-test passed.

Fixes: 4ab2b48c98f2 ("usb: gadget: fsl_udc_core: check allocation return value and cleanup on failure")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/usb/gadget/udc/fsl_udc_core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/udc/fsl_udc_core.c b/drivers/usb/gadget/udc/fsl_udc_core.c
index 878d70b55530..ae65ff89e4a7 100644
--- a/drivers/usb/gadget/udc/fsl_udc_core.c
+++ b/drivers/usb/gadget/udc/fsl_udc_core.c
@@ -2290,7 +2290,8 @@ static int struct_udc_setup(struct fsl_udc *udc,
 udc_req_buf_alloc_failed:
 	kfree(udc->status_req);
 udc_status_alloc_failed:
-	kfree(udc->ep_qh);
+	dma_free_coherent(&pdev->dev, udc->ep_qh_size,
+			  udc->ep_qh, udc->ep_qh_dma);
 	udc->ep_qh_size = 0;
 ep_queue_alloc_failed:
 	kfree(udc->eps);
-- 
2.25.1


