Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F79606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 11:42:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IAvAGDrr
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjgFF49l5z2yLY;
	Mon, 07 Dec 2026 22:42:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::635"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796643745;
	cv=none; b=a0m+ExUwaMkqE+BK3B1rA1wZu2huIJk9YcQwOvXK7nHp9thhdGEArXdDUrBs5L2u5OKByI7Zmx2YOAaUdcxXYWWN5IhPNvDiqXE0n5xZpUUEr1Fv3B7OuLd2ZlWb+FWZRpy5wtbk7aXhIKhIxqoJ0NfeFUcd1dAUwLetCj6euqTxaZ5aHd+C28PvTvTcvRP4sHUP58oPAGfULBEAVLUQ4oHTq+IiK/HR7mZOAz1nKla8cX8f2Sdwd/3pAMfdkxuZ7hzx0NNavfDy4yny+/mJekfbcMeEpXA9+m6UtoPOX9KvV++Dbq8NZlKo3m8GUJFjTAJOT220NTdEUhmQusFXDw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796643745; c=relaxed/relaxed;
	bh=v3TrNpbXPobUyxjoBapN3wLYqEBNB14OB+LYIKbxRSA=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=NuXIaxRbZZcqJle8gL/nG6i11wN4SvkEnSoP9vlC5nRVOllZGa/6PCRZpV9cA1EXlGArNyNnbPXZrL3ocWqrGreof360C4lZL5zdGeWHDcKuYZoARCYGdJtdRI8aHyqeq4/r9tcLp3NCbyuYLdvV6FlpKbP2Z3pYput8zfudNaRuvpNMJNBUXpIPqLc204+3Rz1A+1Bvl2hsnguqmRx7NZAkQHmLXFpsLCuzw9xy92lMV5nxcRbRka8sfsNPYLQ5EwnBndhuBUjReDkox41zmq/kvuEEVhidBDyGvZmaQ4/KF6r8HDgmt1KAcxIF8yFkcbw3NU5COn8nVkWuuLZcGw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IAvAGDrr; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::635; helo=mail-pl1-x635.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IAvAGDrr;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::635; helo=mail-pl1-x635.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x635.google.com (mail-pl1-x635.google.com [IPv6:2607:f8b0:4864:20::635])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjgFD6mtSz2xNC
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 22:42:24 +1100 (AEDT)
Received: by mail-pl1-x635.google.com with SMTP id d9443c01a7336-2f0458cc9easo32131805ad.3
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 03:42:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643743; x=1797248543; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v3TrNpbXPobUyxjoBapN3wLYqEBNB14OB+LYIKbxRSA=;
        b=IAvAGDrr1cWtA/QLrGpdXWIQiNQr5Y8lqMoQizRwa4KW7kyjG33MM1wunX0JSxY8iE
         wmqYyYKsK1dGs5S8mHmm04IggI6AJSjwl6C0oMYxAR1vsaPIMkSZXU3DSgVAo0NZe+i1
         QfPWZkI7Y7lXaS10HBz8KEPTPZlHw+fUjt186Qq/55J2R2HAvsb8nCStrmoRmJh6rf9g
         /LMFEbIC24svqWpkiqdyGFEWCETSlcnHgCm2OxhWDmP+GxXiuNoZkltx5/A2IH+a7HI5
         ghaJRsPU9fz0A52kxFtjOg1yBybaE9AMOv/fsxVJDVrisJ32gt8ndmfDrJr+BGr4DHe1
         WRcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643743; x=1797248543;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v3TrNpbXPobUyxjoBapN3wLYqEBNB14OB+LYIKbxRSA=;
        b=b9Hc+Dxzj8ZF34aM7C0sT1b8dlFWef7tSEcc+cmb6X5Y24Gz3Sf4Nys2daU7a0M/fL
         KmNAe8nN31yYuxSuc8YXVUlisETXos++i5tjuWaXlSN/zNmwiJ7hiL7MhUePg++SzonK
         25vOnaDNW/cUF5U2bCIwxojbbBifyLIHtrqaheVzj6u4IDd/e+cdSAPdPCegT8oMI85N
         WtuYhbnCrMSj3sW/VwsjW1+n5dJH+MD9lpnX/06n1iI42jJxuRc62JZIu53VHTclLAEF
         X2z5a/SoH9HPsaIQlzzHjQIxDWoSeFXX8zifGYKDtETzmfawvL5dnIOnIGak09Yfi/b0
         mR1Q==
X-Forwarded-Encrypted: i=1; AL+hErHPcYNtAuw4yFJWH9TK8NFJYeOJcyB6GG9m0AN4qDSqVBe/zuQh1piKV3c8w6vszQ2T+x6RH9jkHH5L4W8=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFDw+/E+y5B5SllkJdcElGFIF7WiMliZq/iiGbq4CpPHmyKWicT
	ZBSDi9HqDRejTRct8ZU2Aeis8uMI4BzqpAcDwoWDk4bLV2iOXQ07cd6K
X-Gm-Gg: AZFdTZcNPIAgNB1nZZ4Rq5Hp4kEk9xxQo/eE1iakmVpWco19ibYt6H4AWahL/BM3wT9
	bxqGTG/pY2EQI5bpwnLYj04oaHyD1+AjZkqyR6k8jKIOKGE8vCTr+vHvcwQvyRtpaI8cYIJld2r
	pWGB3JVg1ptPeHMIGGpwmeNyqBdlAhhzv+xK6RPIc3S42r28XfBHbZz7q1G03NjqQg2ePp2sSRf
	9xdnz0+ILihMwbt1GvCXNQg2OIfyBlq1gZrMRpWt8KdCb5/6Wc3lPuiniDLuwnH/BDVRchjSxmW
	ZjXAnO817ImJ582zdyxoV0EDluW3mtiAg9qp6uAV3EuTf+wLSnzR+IRze2c+v87B9ZBjZOnfpwd
	ZdUuM372U8hRrL4PeuVx+1C4RfYvLn8dH4z7T4Tjts00/ZNWbBgHZlFq0oKxI8Ksir69qQveQLa
	MU62U2jQ7h25aYkQglWgRLtnUh+uZoLthYI7h2GFOP+ZkQTo7hJPyb8mGGdEfhmUvvFP3EkpsgC
	rnKFfo6/+vS0P1qbf3jwiV+OAzXFrtNPBEL99+AWLq79QYYYjMWWFD4Dk5EKP7IzZkKpH4li/zy
	irnci2Yb8Q7oCflKh4eSM7b4zHFcMU8kMij5BOZgbWN/z7uSjPqSkQUEmQpxNJpR+kx8mAK5QKk
	XWaSVz9eiAVmKOKgxq/ILw7achbONQssVyCm4Bjyje70ZN+zstgUpKBGv7uWbhIqHEA==
X-Received: by 2002:a17:902:e5c2:b0:2f0:44b2:645c with SMTP id d9443c01a7336-2f1b9eb5361mr105171935ad.2.1796643742680;
        Mon, 07 Dec 2026 03:42:22 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da61sm48491605ad.1.2026.12.07.03.42.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:42:22 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Shengjiu Wang <shengjiu.wang@nxp.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Viorel Suman <viorel.suman@nxp.com>,
	Chancel Liu <chancel.liu@nxp.com>,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 4/6] ASoC: fsl_micfil: Simplify probe error handling
Date: Mon,  7 Dec 2026 18:41:41 +0700
Message-ID: <20261207114143.491580-5-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207114143.491580-1-phucduc.bui@gmail.com>
References: <20261207114143.491580-1-phucduc.bui@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

Use dev_err_probe() for clock errors and remove redundant
error messages when requesting IRQs. The existing IRQ error
messages also report incorrect IRQ numbers.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/fsl/fsl_micfil.c | 36 ++++++++++--------------------------
 1 file changed, 10 insertions(+), 26 deletions(-)

diff --git a/sound/soc/fsl/fsl_micfil.c b/sound/soc/fsl/fsl_micfil.c
index e5eec68d0d91..206a587a0df3 100644
--- a/sound/soc/fsl/fsl_micfil.c
+++ b/sound/soc/fsl/fsl_micfil.c
@@ -1523,18 +1523,14 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 	 * ipg_clk_app is used to operate the filter
 	 */
 	micfil->mclk = devm_clk_get(&pdev->dev, "ipg_clk_app");
-	if (IS_ERR(micfil->mclk)) {
-		dev_err(&pdev->dev, "failed to get core clock: %ld\n",
-			PTR_ERR(micfil->mclk));
-		return PTR_ERR(micfil->mclk);
-	}
+	if (IS_ERR(micfil->mclk))
+		return dev_err_probe(&pdev->dev, PTR_ERR(micfil->mclk),
+				     "failed to get core clock\n");
 
 	micfil->busclk = devm_clk_get(&pdev->dev, "ipg_clk");
-	if (IS_ERR(micfil->busclk)) {
-		dev_err(&pdev->dev, "failed to get ipg clock: %ld\n",
-			PTR_ERR(micfil->busclk));
-		return PTR_ERR(micfil->busclk);
-	}
+	if (IS_ERR(micfil->busclk))
+		return dev_err_probe(&pdev->dev, PTR_ERR(micfil->busclk),
+				     "failed to get ipg clock\n");
 
 	fsl_asoc_get_pll_clocks(&pdev->dev, &micfil->pll8k_clk,
 				&micfil->pll11k_clk);
@@ -1596,41 +1592,29 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 	ret = devm_request_irq(&pdev->dev, micfil->irq[0],
 			       micfil_isr, IRQF_SHARED,
 			       micfil->name, micfil);
-	if (ret) {
-		dev_err(&pdev->dev, "failed to claim mic interface irq %u\n",
-			micfil->irq[0]);
+	if (ret)
 		return ret;
-	}
 
 	/* Digital Microphone interface error interrupt */
 	ret = devm_request_irq(&pdev->dev, micfil->irq[1],
 			       micfil_err_isr, IRQF_SHARED,
 			       micfil->name, micfil);
-	if (ret) {
-		dev_err(&pdev->dev, "failed to claim mic interface error irq %u\n",
-			micfil->irq[1]);
+	if (ret)
 		return ret;
-	}
 
 	/* Digital Microphone interface voice activity detector event */
 	ret = devm_request_threaded_irq(&pdev->dev, micfil->irq[2],
 					hwvad_isr, voice_detected_fn,
 					IRQF_SHARED, micfil->name, micfil);
-	if (ret) {
-		dev_err(&pdev->dev, "failed to claim hwvad event irq %u\n",
-			micfil->irq[0]);
+	if (ret)
 		return ret;
-	}
 
 	/* Digital Microphone interface voice activity detector error */
 	ret = devm_request_irq(&pdev->dev, micfil->irq[3],
 			       hwvad_err_isr, IRQF_SHARED,
 			       micfil->name, micfil);
-	if (ret) {
-		dev_err(&pdev->dev, "failed to claim hwvad error irq %u\n",
-			micfil->irq[1]);
+	if (ret)
 		return ret;
-	}
 
 	micfil->dma_params_rx.chan_name = "rx";
 	micfil->dma_params_rx.addr = res->start + REG_MICFIL_DATACH0 + micfil->soc->fifo_offset;
-- 
2.43.0


