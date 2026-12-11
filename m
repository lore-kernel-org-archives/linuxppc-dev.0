Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55B1B606A31A
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 11:47:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OENMeyyN
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jm78h5Tcgz30DZ;
	Fri, 11 Dec 2026 22:47:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::636"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796989620;
	cv=none; b=Vxse84hj8P/IMvYfHbESnGXPHydu7OWSWKb/GLXV8mrmq//lgOX/4f3jabWVbztsBY6rN9UO9PoCU6uZutYUBDZOAuNSLyqInD02E9xEKGjka8LtPjWRVC1u1yE1d6wFHyogFmEoUieima1uaAvhAGtWNIS9NCVIhNd3dsZVR03FzOkoQrP5JJvBnUU4hlRvZZYTWNB2iLHIQYPH1Gs4mf4mo1RxhdrdBSNP91+Nr5V2lNULH5wy5dYEKb7C/d17eRkU3w0IFQAFW0NwEuJZ/5WDouxXTLl4X0enTZNOOmjDCyA2sRLV48zmhaATQMe36GTQnzYWV30L0ojezaC6HQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796989620; c=relaxed/relaxed;
	bh=MDW6R4xLovaFNce8nvVQeJCTGGFZHrCy9QVKoYomjTY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=VW+OY0q09qwuX3Jcb48e1KswySyohY0vJ/v6YM7Br1G2i0x2ixd383A1t8WIYM6r08Z7RxRzBKsduaJQv0esyvXQ4cJiFOTYQHNu4pykT94MssX7fyqpGeXfUvlLoT0iN5ifEUTpNsjix9tNVAc2mKhHh80UN59XwhY7Kyk+seQCe+olsuUGQk5gVqDsh/b1stvr7tXpq8K8W6YWY8cAw4vbW1lnK5/rrRFYAVSUp9rV9NEn7W/2UeRWmbIZelOQNq9vHmPjZkxqQhwdW2LgZzrq2stcGpXUxTz5b1GFj6PlVsC1DFHVaRkKlV1O5LeNP0ZXLl52YwKfQs74bpuK9g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OENMeyyN; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::636; helo=mail-pl1-x636.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OENMeyyN;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::636; helo=mail-pl1-x636.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x636.google.com (mail-pl1-x636.google.com [IPv6:2607:f8b0:4864:20::636])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jm78h15LBz2yYY
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 22:47:00 +1100 (AEDT)
Received: by mail-pl1-x636.google.com with SMTP id d9443c01a7336-2f0918f9e6cso3433385ad.1
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 03:46:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796989618; x=1797594418; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MDW6R4xLovaFNce8nvVQeJCTGGFZHrCy9QVKoYomjTY=;
        b=OENMeyyNY7CK9+L2Rne+KhejHS3In9c5CnvWvDtBhM/2KK6NZ0i+CfFCP21JT2PNyO
         49mYlstbhhZQmC1/F84m8Ewl9yog1RsWA95OHcMs7KsETRuZMzCw9hzqmCZsmSKnch+J
         g1b/yENztp9iMT70zenfWZneKN1UB7KesdKSAu7jxvVV05pcs2x3ZQWG32u0wzXdy5u2
         I98HyVchhW4PVE7fN6otBVfw7kktylety6xZ6mk+aQGnk//gLBZ/iGuQvPbbkyf3Yga1
         SQIDlKaQjkEB9otev8NTZn6aX8phwXQSKleURuUINPDEyIVlA1WS8jMEkFDAf+hq/oTP
         JUEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989618; x=1797594418;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MDW6R4xLovaFNce8nvVQeJCTGGFZHrCy9QVKoYomjTY=;
        b=fj16WPyw4MeHd1WAQsKTqB3OXGZvlo/hYLHC7Dk1LDy5ehkaP5wBXxyrzAA16eY6Gq
         xOdSR6Mum5dqGSogm2aWQCosV6pVGn2lUXWcLbmw/e4x2S9p4CKDZFsNkeTru7FoX2dp
         VWq08izNoL2I+H7frFOb/kctJXQ9ZUXPXB1ZI6/NmLiXnmaDk3dqKVPuEktd2K1x4L5M
         ytAy2hZzCFMOGNyGsuijza3LZUKQfHYWLIZRLG0Bm8KdoGPlgE7lv3qLtbpsijOyVJc0
         /lwUpiV7i4UHgqKOUw4y3MOpP2gjIl96BIwhxrbONVmCELUxqf1l/tPpl5/CsaSwood7
         7L6w==
X-Forwarded-Encrypted: i=1; AL+hErF+KnpvAVXdJMmJNWuZPlJOyDg5A5sk4wDWOX8KSSQjHYFDmNlHkcDHrk7y/5KCcepXuLJX2XlHr3yOUiY=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHt7BIJtZw1Ljw2E7l1Ra0KgvoeGesVa/w/74G4lwDq4TPQXhA7
	0Z7yfoVYA6xkh0neAHT7RxQRas7h3o/Z6OV2BO50rfrD000J+mN91+T+
X-Gm-Gg: AZFdTZfroDkFIoC+Fam+8DxxcJD3DuKB3bml2ATM3EQpHX4a3dSRw8cRcb9pB8rC/zp
	A0IPP6Ugs4rzIXbl/UKMPECwWPGFW9fBbxGL17cW7WH3pobpF3qZ7ovuTEh5ZIx0ntuDLVGp8gR
	mMAVIGSSR/YylcVBqCG8gt+KkiRxFwfTAjApin+Xy0jrLBHEs0jZJlVgjZE6ZxipRTzIWHty/xc
	lOXj7N/0CCo/8ra8TamGwPwNO3r2AdwySxI/vgGlCyCaFiPJdi820I8x8Lc2fUMwKCptyZvUDXo
	6XGj8ijD2MVQvVjFArsqlM/K9DMOeEuht0PHLY4Jo8tWSVaL1gVWMBb3JvGiiT02RounXVJTyih
	aMdD5mLk1wZAca3ipue16BkVLI6g7VhgRaO5kkkCWJtOSB3rhJb2DOYYYLovl/tqcYKf5YM6yrH
	P4snKkbMSIfSKNLL+V+XLfa96AtCZF1ViK/uyrctU6ZevXfuQ8gzn3ChMFTeeXqs1fvvjJnH0Sa
	itEupmyFvFrcl7igJ4iWiIxrkNApsHmPKItTQ2nvSrqrt7T7jt4uWHefR6ftsTklBTd8Le0F0ZT
	QpWbOMyTuf7mgLhnf6eB5DzL7j35EynBdkMKz/YtoVhvK3zoPpkkoRxiLmIeN4XEABHvRIo6VA1
	3ggqD5rbj6IdWIa8SyU5huSMcuJsrAp9uByl4RHQL/HXJ
X-Received: by 2002:a17:903:350d:b0:2f0:6055:33e8 with SMTP id d9443c01a7336-2f47bb17c80mr21317585ad.64.1796989617923;
        Fri, 11 Dec 2026 03:46:57 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d97710fsm16234885ad.20.2026.12.11.03.46.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:46:57 -0800 (PST)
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
Subject: [PATCH v4 4/5] ASoC: fsl_micfil: Use devm_pm_runtime_enable()
Date: Fri, 11 Dec 2026 18:46:01 +0700
Message-ID: <20261211114602.787526-5-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211114602.787526-1-phucduc.bui@gmail.com>
References: <20261211114602.787526-1-phucduc.bui@gmail.com>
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


