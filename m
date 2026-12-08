Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40BAC606A32D
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 11:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZgbDH8O6
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkGXb5rwsz2ygL;
	Tue, 08 Dec 2026 22:12:47 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::430"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796728367;
	cv=none; b=Sw5Ccb1G6Hb+I2CY0Rw/tRNauMUdAqo7YHIzDDQdOJh5fyKQdw0TzDmUYt9W2zFehppARX/cTb9wAJCQgfd2nXID4YKlRmpTxOR+Kg4vLn7eeZZECWjGg3fl47LFda4MWmqXSGmNvpEXpv9tMZUINBzwgi405XL/NrDjDtcR5vwOJLOVhPJFJsHmYolR1/ijMYgZlt6jJJoQ/yyFIPn4NDt11v/lIh6ulBKKBfUyXUYcoRPAjPHe/FG9kXBDH42KeEcUhPCDsnJLj5qIN5p30yOeT3CUz6b9crE9q8ozTWZA2trVM66vq7zPupir+2dxQ9ujR93/2vQXosqM29Jo8g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796728367; c=relaxed/relaxed;
	bh=rwcEG6PTLa2fNcDCUhcU3CucZG7RLxFAM3ZxYsH26y4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=ApaFxUe7LElWPnmM2BU8aG7IBFEbjnZzD2VlzkKqskkNKfVdMm/FD0N1T/S4GVyFR/9DAIplIGxPfPHMxG1sV//DbeBpMBS0Moq0HKet0to1XpWmwtmswmyfNlJrtQwPuOaiBZdawa4YKXyMjPmgQNfkE776S3gv1DqgYUSuXQdvIYsv7jJvhoZdIQBTfkffvQT0QaDbOt4jz6yKUKMYKhGCnVSwXBYgQvYd/3wSytYHRTBhFZBNQVrLuGTVZgy6v/ED0b22sNM9iXEAvBRIpRY+MfzAQTAxNvC3Q3cD0G7AE0JUBijk2R/Hl42oKRyM43i4mbvPxwkwL2fH2N46Kg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZgbDH8O6; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::430; helo=mail-pf1-x430.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZgbDH8O6;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::430; helo=mail-pf1-x430.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x430.google.com (mail-pf1-x430.google.com [IPv6:2607:f8b0:4864:20::430])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkGXb1nQDz3092
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 22:12:47 +1100 (AEDT)
Received: by mail-pf1-x430.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so384466b3a.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 03:12:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728365; x=1797333165; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rwcEG6PTLa2fNcDCUhcU3CucZG7RLxFAM3ZxYsH26y4=;
        b=ZgbDH8O6dMMdGy4GGSXwoJDVCchac+PniYgVEzAsxzq2VGw/ssiFAsrJQdHUGceZpX
         FqtPxV1sTPLWze0utAo86GZfn7OdXIGjuSIOffi+tMPuxskQ5Io3PCc11fEHVqrWUh++
         uDvwtibZQmHKkD65PiLVrvh2cyqIgui+7vNMKVwRMnvytxbr5cDABaENm4eKvUnsYYKm
         bVVV1NW3kyEftRWDedLBKGWU0VRMot9OPEU9RtKr1ztsnO/4/usfYy6gK8akvR4B89TZ
         bi0KHn9XBLSw/rrQ28jqEE3tsx/wNOXsKiG2DmqFteK5o74rH7hXWV7YjrUa2kj7Lg0c
         P44w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728365; x=1797333165;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rwcEG6PTLa2fNcDCUhcU3CucZG7RLxFAM3ZxYsH26y4=;
        b=F2r30im7Qov/j8u5yaauX4RDHR9V2PcpzZcK9WmS/RMuD8AyDE28b159k7fUpeGkPp
         pB+Z3+ewRUwXLDDM9my+OUmKZOxU3lKjRcGHhCBtm/d8wZ2zp3cRw2+KL8rVrJ2izNMP
         7ssxAN+DQfOizkhEJE67wmgYG0ycamOOetL/UDTHUNO3v9zfjFEj3z4mAaeXVRow6AGq
         vXHdWPNNN/UCHDxSBX9uhoRNTPUS+Tgc/80XA4N2tnSNBbSum17Dcw2hB3isK3GZh6ej
         y6PZO24SxlUhGMzWeB+xwxEp9D8i+GQkD4A8VVuSSYig+6uxUREl8+uoilzip7+0H7Hu
         PoPA==
X-Forwarded-Encrypted: i=1; AL+hErHQVqy1zI/LaQeOoZwjoC96cVRIAGynX3JZA0FYn78A2vf95jU5fqVgXEJpPqhIzxPL2Ux4Z3Qp9tNknaQ=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEuPWt/zCs4PB0dgSITXDzti/J2Dmlqo1I7TCdiy4qbMxvh7uHk
	eirrctZqzHKCchBo0iNX/Z2bXjAuj0C99xSDpXVtiP3hxNLlBQPYSCrf
X-Gm-Gg: AZFdTZeOtYHAT1ALrxI7OvrL+tnX0dEA8ydkzJtQ2JVdrJomG1RAGTGtYI23YrM6aSa
	GZkGjVgtqdlof82kLPpYmxnPJlI3scYfLVxVzIiaE82PPvI+u/FQ3FmAjoKH9+G/XfUx/DVk1UI
	TDG3SZHdiDJM/yInM/THL4WbwRAD7ePu8u19dPkQPk3toFglfR6qHh/dvIR6AZAcvY1xpHs127J
	dZvhe7Ke5WGyM9OhBO1GYsRdmFnWD9aIuwRoK3fj6pUUqHu6opXiF3fvuQqZK0CM+h7MUfJkqT5
	OE9Dk3M2mhePwK2BvhZuphKPDT19PrNVxG6vjNO1j7omwtiTrUtPeQYdXT9VnJrY75t2hE0ClDx
	1T/pzUnx0G7CYY5KdQaIecCcDl2/CNhCKNcW+eBONUcCcpkNu4ExNrrOSk1Voeo7pRUCy/d8Zj2
	ObhcCwkli8ANdwavhoMppIy2hezD/bI62QuJLE6tacCwUxmXCG5QtgnbWipuwNRNrsz4ALiiaUF
	Ot/PO0Z4XqVDsVsKZ2t5RmLllL7cvojgCuyAfIiolZWmKtMWKcftY05snodUN+pEojOWXxJutWJ
	cXrRkrBWZVqVj/qw7BKrrYOuXsSd5wXz2f5tinySr7UbapuHSWkJ1YJCPUwPnlkEipoIvlaJG78
	H5f+Z81MmJVtkj1BQEx0CRsSPKHhkD2uv2X5YZUHEuGJ/
X-Received: by 2002:a17:90b:5242:b0:3b5:728d:2d1f with SMTP id 98e67ed59e1d1-3b5e06a64c3mr12527357a91.35.1796728365219;
        Tue, 08 Dec 2026 03:12:45 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd8c7c8sm3845968a91.6.2026.12.08.03.12.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:12:44 -0800 (PST)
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
Subject: [PATCH v2 5/6] ASoC: fsl_micfil: Use devm_pm_runtime_enable()
Date: Tue,  8 Dec 2026 18:12:07 +0700
Message-ID: <20261208111208.58926-6-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208111208.58926-1-phucduc.bui@gmail.com>
References: <20261208111208.58926-1-phucduc.bui@gmail.com>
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

Replace pm_runtime_enable() with devm_pm_runtime_enable(), register a
devm action to runtime-suspend the device on teardown when not already
suspended, and drop the redundant fsl_micfil_remove() callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/fsl/fsl_micfil.c | 51 ++++++++++++++++++++------------------
 1 file changed, 27 insertions(+), 24 deletions(-)

diff --git a/sound/soc/fsl/fsl_micfil.c b/sound/soc/fsl/fsl_micfil.c
index 206a587a0df3..972ddf3a81a6 100644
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
@@ -1622,16 +1630,27 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, micfil);
 
-	pm_runtime_enable(&pdev->dev);
+	ret = devm_add_action(&pdev->dev, fsl_micfil_runtime_suspend_action,
+			      &pdev->dev);
+	if (ret)
+		return ret;
+
+	ret = devm_pm_runtime_enable(&pdev->dev);
+	if (ret)
+		return ret;
 	if (!pm_runtime_enabled(&pdev->dev)) {
 		ret = fsl_micfil_runtime_resume(&pdev->dev);
-		if (ret)
-			goto err_pm_disable;
+		if (ret) {
+			devm_remove_action(&pdev->dev,
+					   fsl_micfil_runtime_suspend_action,
+					   &pdev->dev);
+			return ret;
+		}
 	}
 
 	ret = pm_runtime_resume_and_get(&pdev->dev);
 	if (ret < 0)
-		goto err_pm_get_sync;
+		return ret;
 
 	/* Get micfil version */
 	ret = fsl_micfil_use_verid(&pdev->dev);
@@ -1640,7 +1659,7 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 
 	ret = pm_runtime_put_sync(&pdev->dev);
 	if (ret < 0 && ret != -ENOSYS)
-		goto err_pm_get_sync;
+		return ret;
 
 	/*
 	 * Register platform component before registering cpu dai for there
@@ -1649,7 +1668,7 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 	ret = devm_snd_dmaengine_pcm_register(&pdev->dev, NULL, 0);
 	if (ret) {
 		dev_err(&pdev->dev, "failed to pcm register\n");
-		goto err_pm_get_sync;
+		return ret;
 	}
 
 	fsl_micfil_dai.capture.formats = micfil->soc->formats;
@@ -1659,25 +1678,10 @@ static int fsl_micfil_probe(struct platform_device *pdev)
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
-	if (!pm_runtime_status_suspended(&pdev->dev))
-		fsl_micfil_runtime_suspend(&pdev->dev);
+	return 0;
 }
 
 static int fsl_micfil_runtime_suspend(struct device *dev)
@@ -1724,7 +1728,6 @@ static const struct dev_pm_ops fsl_micfil_pm_ops = {
 
 static struct platform_driver fsl_micfil_driver = {
 	.probe = fsl_micfil_probe,
-	.remove = fsl_micfil_remove,
 	.driver = {
 		.name = "fsl-micfil-dai",
 		.pm = pm_ptr(&fsl_micfil_pm_ops),
-- 
2.43.0


