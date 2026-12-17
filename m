Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 006BD606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 00:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jg34BfTu
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqWRS1Xxtz3bWX;
	Thu, 17 Dec 2026 11:11:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::636"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797466292;
	cv=none; b=HMzdce5soGe9rJt0jm0iawdIsMCqnKsQ/mD1CyGuiomDVOdNnGZbaH12kTzGdSUn6NtuUhoITumiX5aJxkxqCWlngwcQDv2A/mcyFzQx/7AT2WOYDN1AE85RzNrhBspHKfAsjyKgREwG7rkGje2Lc8QDgD3dNKrXbE7+gYs42r9lGdrEc/sXNzxOoDUTQZ2PV2NThbzREQao02xBKTKrSY7a44a4A5BAtHU+wt0nachyYYtIwOJ1rosHEtJECH0xQptP2gOWrh6wlsWdSu90K2L45LGj8cA1K8zxtN5O7bbwnkVbAnSrJ0s4eh7kSxbZ0ngI6Y6jNA/Jti+E6nrZQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797466292; c=relaxed/relaxed;
	bh=MDW6R4xLovaFNce8nvVQeJCTGGFZHrCy9QVKoYomjTY=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=CeaLfnuZ4Ff60RZXVTYKFzfs7JlgrGbvF1fBDF/vzmliFBQNHmjNpD4HAf+H6O3DCn0juslk3XxSIRuBFk3EfKYvarSvDWeU/sc1tQyemvmR79pKYKcTQBB4DD+kF+/t0wBFdDG6H4PaqBpRrscXDuQ42csGrRwCdMsLuQZ3m9YDL/Ppvc80BT+5Iuq1ZWjMjqpBWB934cts/gSf38vW38EIFJfIu4/Y+N1odeSK6tddb/I4mkVdDPyT5J1mYjjExen/gUo6N+6qWuweDlt3GGaYyp29/hXfypkPBJHCKyK311INvGt6g80w29QZZu5N5Mi0PL++KjdBGNL5IavPgg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jg34BfTu; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::636; helo=mail-pl1-x636.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jg34BfTu;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::636; helo=mail-pl1-x636.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x636.google.com (mail-pl1-x636.google.com [IPv6:2607:f8b0:4864:20::636])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqWRR3TL6z3bX3
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 11:11:31 +1100 (AEDT)
Received: by mail-pl1-x636.google.com with SMTP id d9443c01a7336-2f533bc59c2so1030655ad.0
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 16:11:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466289; x=1798071089; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MDW6R4xLovaFNce8nvVQeJCTGGFZHrCy9QVKoYomjTY=;
        b=Jg34BfTuHKQjpkH6bfCnnOUIXwyFbmcxedpvjppAOE6iDlK3XpRl8Ns9/mUuXvqnQS
         377A8NNatkFIwlKdROwkHyYrXi4yz8xVYxoECUiw2Z3V9Z448ctHt2GlP9IvAaftG7AZ
         Ri3hbc20kCabBoD4DMlub0XYG7G+D9euJNSwHEK3wguRJJrJrmTi1CV2sCMoXVyko5L5
         Ph3BVKEu57b7gmWDeBfm034pPLhsDM6efOE622a/PEfMh+jsqRmqua1/cen+bNOTt2b5
         GFmrZFTI4EJqiR3jcDI/Cx3vC24Ug4I0cNfGjNusH3JE2ayjrzk2DcgtU0QF5327zfIS
         x1+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466289; x=1798071089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MDW6R4xLovaFNce8nvVQeJCTGGFZHrCy9QVKoYomjTY=;
        b=FV7IHMhRxF5ijw99hHQ2S8i4d5gNHI3iMHbDHhIuhxL8pLTDwuOFTFGX63wnrTqXav
         encEhf1kpf3pThaKfcBcbej9qCQJLOx7Z5nqrXwlEkjjywt4x5lqsumnnf0SIs5ju069
         IfAYXo9GalcSj6jHgmSq4PQYf7J7X21mpAl0c3zQrwGUtaSLn7ql766+BpLgpYyxQccy
         xPhCsoV546O28LAxW04w3T4mw/1p0u9W1sUo0Uyp/n4MTa4MAGwT7zXAdybB+pdDhIUL
         A15P7ayewmqLsKSerWalXvrOZpkLVRBSUx0nvaRRZoSP3mhsZL41rsjWIDcTH1DFx7Hx
         J6Jg==
X-Forwarded-Encrypted: i=1; AL+hErHUDUdwM8JlhlBdpHBBTvftPNfjwBDmKlTe7hLrxnCRgONo/iBxqUvq9CuaBGWTNJ+TBi6ahEq/WgzmFtI=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uG6HrGqD6YiIBqj+ny1KhxD1TTN7h6Mx4IBwfU2Cty2A4JsXwY9
	+4hLiDASBFWcDzxzSlPk3p0qqqLF3U6EO//yGiAvgnnPfXYVJ0fhVRKj
X-Gm-Gg: AZFdTZd52lx9Q4lzaWGTro3HeavIt77byg9qlhmmTmBFamD1p8257LXrDzOI+pZih7T
	Pu4Sjqz6r1uu1n7+0znsbpQ/tnEgZSfhSDEc0i5BIXhAksFFQ8eEggqiHEoRupbxuY+Oqe6VPSW
	1Ig1t5sVcuzl8u3goGnY6FmE+brBdLFBdC6/jX6Wy3rU7sW0DHZU7xnSAFqq23VkUxI7jdtci30
	TILxsz497dhmNr6VrvsrHWhu4gtE8accxmwqfATC7kqotpeVoBaasdrMM89xEAzsOmjcnF/YNvy
	yb/9+ExlglyBy8pI3pOVn+u2u6JovyGfXIHJcdNfJ9RaZQCwKHxzmWwL2Xj5mRSNED3MPmCazh5
	vuCEdX0qC4Em/x++pDM+3dwj7XkyaQaWtzPzdPi9MoY/pbYB/dwpYLzmTFyEZNoajMWulaUD+Wo
	Ftb7huR0+u5tfnCHf/qTCex1a55iVeJwH6j/as3MeiJ8iNw9cx0XoOBH4FI1HLKlgoOALGKb/A4
	Adm+rPyqcFaJ9WDnJWUeEXcaQV0j21/0HTlwjevz8sr+cdQiK2qQTSvQP+MtmRgrvXFlir+hVXq
	I2VdX+XITAx182IDXySNLvsCbaTTqZWV4kyk/9fd4WXt+DOiLyzSh+IuZZ9nZWuHDdETT+0FiXv
	3ZV9VIapykAveKEflI5+lhtASYlY/nSwljZL0KcdcuUi92FUdIiGWcetPfMhONgsBt9oxNdKVlG
	FEYG7v0zS21T6+I8z7hrJmzQx/jN0=
X-Received: by 2002:a17:902:fc48:b0:2ed:1e82:ab81 with SMTP id d9443c01a7336-2f548ca1a01mr1063675ad.57.1797466289476;
        Wed, 16 Dec 2026 16:11:29 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:cc19:40b8:6400:d405])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f54078ff43sm4516735ad.18.2026.12.16.16.11.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 16:11:29 -0800 (PST)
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
Subject: [PATCH v5 4/4] ASoC: fsl_micfil: Use devm_pm_runtime_enable()
Date: Thu, 17 Dec 2026 07:10:49 +0700
Message-Id: <20261217001049.1309-5-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261217001049.1309-1-phucduc.bui@gmail.com>
References: <20261217001049.1309-1-phucduc.bui@gmail.com>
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

Replace pm_runtime_enable() with devm_pm_runtime_enable() and
register a devm action to runtime-suspend the device on teardown
when not already suspended.

This also fixes a clock leak with CONFIG_PM=n, where the clocks
enabled by the manual runtime resume in probe are not disabled
on remove.

Move runtime PM initialization before IRQ registration to ensure
the IRQs are released before the device is runtime-suspended
during teardown.

Drop the redundant fsl_micfil_remove() callback.

Fixes: 367365051b06 ("ASoC: fsl_micfil: Add fsl_micfil_use_verid function")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v3:
 - Merge patch 3 into patch 5.
 - Move IRQ registration after enabling runtime PM.

 sound/soc/fsl/fsl_micfil.c | 91 ++++++++++++++++++++------------------
 1 file changed, 48 insertions(+), 43 deletions(-)

diff --git a/sound/soc/fsl/fsl_micfil.c b/sound/soc/fsl/fsl_micfil.c
index 0ed6f3152754..f70b82794b4e 100644
--- a/sound/soc/fsl/fsl_micfil.c
+++ b/sound/soc/fsl/fsl_micfil.c
@@ -1502,6 +1502,14 @@ static irqreturn_t hwvad_err_isr(int irq, void *devid)
 static int fsl_micfil_runtime_suspend(struct device *dev);
 static int fsl_micfil_runtime_resume(struct device *dev);
 
+static void fsl_micfil_runtime_suspend_action(void *data)
+{
+	struct device *dev = data;
+
+	if (!pm_runtime_status_suspended(dev))
+		fsl_micfil_runtime_suspend(dev);
+}
+
 static int fsl_micfil_probe(struct platform_device *pdev)
 {
 	struct device_node *np = pdev->dev.of_node;
@@ -1588,6 +1596,43 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 			return micfil->irq[i];
 	}
 
+	micfil->dma_params_rx.chan_name = "rx";
+	micfil->dma_params_rx.addr = res->start + REG_MICFIL_DATACH0 + micfil->soc->fifo_offset;
+	micfil->dma_params_rx.maxburst = MICFIL_DMA_MAXBURST_RX;
+
+	platform_set_drvdata(pdev, micfil);
+
+	ret = devm_add_action(&pdev->dev, fsl_micfil_runtime_suspend_action,
+			      &pdev->dev);
+	if (ret)
+		return ret;
+
+	ret = devm_pm_runtime_enable(&pdev->dev);
+	if (ret)
+		return ret;
+	if (!pm_runtime_enabled(&pdev->dev)) {
+		ret = fsl_micfil_runtime_resume(&pdev->dev);
+		if (ret) {
+			devm_remove_action(&pdev->dev,
+					   fsl_micfil_runtime_suspend_action,
+					   &pdev->dev);
+			return ret;
+		}
+	}
+
+	ret = pm_runtime_resume_and_get(&pdev->dev);
+	if (ret < 0)
+		return ret;
+
+	/* Get micfil version */
+	ret = fsl_micfil_use_verid(&pdev->dev);
+	if (ret < 0)
+		dev_warn(&pdev->dev, "Error reading MICFIL version: %d\n", ret);
+
+	ret = pm_runtime_put_sync(&pdev->dev);
+	if (ret < 0 && ret != -ENOSYS)
+		return ret;
+
 	/* Digital Microphone interface interrupt */
 	ret = devm_request_irq(&pdev->dev, micfil->irq[0],
 			       micfil_isr, IRQF_SHARED,
@@ -1616,32 +1661,6 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
-	micfil->dma_params_rx.chan_name = "rx";
-	micfil->dma_params_rx.addr = res->start + REG_MICFIL_DATACH0 + micfil->soc->fifo_offset;
-	micfil->dma_params_rx.maxburst = MICFIL_DMA_MAXBURST_RX;
-
-	platform_set_drvdata(pdev, micfil);
-
-	pm_runtime_enable(&pdev->dev);
-	if (!pm_runtime_enabled(&pdev->dev)) {
-		ret = fsl_micfil_runtime_resume(&pdev->dev);
-		if (ret)
-			goto err_pm_disable;
-	}
-
-	ret = pm_runtime_resume_and_get(&pdev->dev);
-	if (ret < 0)
-		goto err_pm_get_sync;
-
-	/* Get micfil version */
-	ret = fsl_micfil_use_verid(&pdev->dev);
-	if (ret < 0)
-		dev_warn(&pdev->dev, "Error reading MICFIL version: %d\n", ret);
-
-	ret = pm_runtime_put_sync(&pdev->dev);
-	if (ret < 0 && ret != -ENOSYS)
-		goto err_pm_get_sync;
-
 	/*
 	 * Register platform component before registering cpu dai for there
 	 * is not defer probe for platform component in snd_soc_add_pcm_runtime().
@@ -1649,7 +1668,7 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 	ret = devm_snd_dmaengine_pcm_register(&pdev->dev, NULL, 0);
 	if (ret) {
 		dev_err(&pdev->dev, "failed to pcm register\n");
-		goto err_pm_get_sync;
+		return ret;
 	}
 
 	fsl_micfil_dai.capture.formats = micfil->soc->formats;
@@ -1659,23 +1678,10 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 	if (ret) {
 		dev_err(&pdev->dev, "failed to register component %s\n",
 			fsl_micfil_component.name);
-		goto err_pm_get_sync;
+		return ret;
 	}
 
-	return ret;
-
-err_pm_get_sync:
-	if (!pm_runtime_status_suspended(&pdev->dev))
-		fsl_micfil_runtime_suspend(&pdev->dev);
-err_pm_disable:
-	pm_runtime_disable(&pdev->dev);
-
-	return ret;
-}
-
-static void fsl_micfil_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return 0;
 }
 
 static int fsl_micfil_runtime_suspend(struct device *dev)
@@ -1722,7 +1728,6 @@ static const struct dev_pm_ops fsl_micfil_pm_ops = {
 
 static struct platform_driver fsl_micfil_driver = {
 	.probe = fsl_micfil_probe,
-	.remove = fsl_micfil_remove,
 	.driver = {
 		.name = "fsl-micfil-dai",
 		.pm = pm_ptr(&fsl_micfil_pm_ops),
-- 
2.43.0


