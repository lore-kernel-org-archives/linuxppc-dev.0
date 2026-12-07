Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65E7A606A32F
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 11:42:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xIdMqjUx
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjgFK5GH7z2yCR;
	Mon, 07 Dec 2026 22:42:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::635"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796643749;
	cv=none; b=Ikk/yIX3FRdxsaLQf7or9zJCzm+71hG5/BBUty8652teqetLecEQXwQ7FYTTZSvGzo6PkKkuxHkQR3UyYuPGRUu+MCTdxs5kFoXXgLQ18urlxd7apu3mOtHtK1wHnAiBvzeYkhTxnMMdbXRGtz6Fucc/k3mLp2aRaJlLRjxPSM1bQrYb4zFXb3qUy3Yaq38h2aQffrjQpY+Prq3UqLM5jUyip6qiQy0wp7io25nDBdeED2IDmnKBIOAlRvGbK8ZfMLjL17UjdVsaFziKHF2JOudJn3BL03yd+3vhMluLt8VG8rRgfbxrCZkwkysNHloovk5O8elS9khHbgrlggnH7w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796643749; c=relaxed/relaxed;
	bh=rwcEG6PTLa2fNcDCUhcU3CucZG7RLxFAM3ZxYsH26y4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=MYT7hfs7CTabVL0ivYChyGbPyTm4GOCS6I9n5IkwV18RWy3zrUBiG3KibX7m46hPm2ososTozQ12rlq0Wg+k42GNlPoy1zGhTmX/woW5Ks0ijyzkdn38ektUjFU3TdV6zqanpi9zaX+0N6gGvHatkQs/0rkt1UHdpCr2PC93UMwm8pgL0TVv69i6h2MFpsZEigMW/O0Rmx0w990HMzudtWYwkb68DdHQXfXPID0jC+W9GmbaTlFl8N//iHBABCaeefKvRc+4+Ademu/5aPFUD6Yuxj2u46eMl1Qwk5KQBZwfLmAyvghmg0AzvyMriqN60apM9GeZ+qtagoBDFZowCQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xIdMqjUx; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::635; helo=mail-pl1-x635.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xIdMqjUx;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::635; helo=mail-pl1-x635.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x635.google.com (mail-pl1-x635.google.com [IPv6:2607:f8b0:4864:20::635])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjgFK0cjlz2xNC
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 22:42:29 +1100 (AEDT)
Received: by mail-pl1-x635.google.com with SMTP id d9443c01a7336-2f04b676219so20199395ad.0
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 03:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643747; x=1797248547; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rwcEG6PTLa2fNcDCUhcU3CucZG7RLxFAM3ZxYsH26y4=;
        b=xIdMqjUxLo6jULYdkqAy7zr4cIIx9YiCHEBlzu0dcZJ8Ykbq8Bt/XfovwPpIV9aJvw
         UMoHDb39atce68X1hH+EX3LMw0SW4GlJHzd88Ov0miwUb2wmR/bf3NMLuk0fjSR/dhew
         C0uxfMJohnnp6zi60MXvdFxNmprCazylixHEj5LSCcWiJo1ha42ba8U6C78mn7Ev8j+x
         eDK8JJa51dj86779GkcfJDebdwrHHxEEqvXH1s+kUtSkxw+w3EvxL1/n6+5wtQCI0rsW
         EjkUkC3Ews6QEHnZK8KNkV1QUeQckFJl50z0tpfryrfdA7b6dR0sKPOduWdVee7yT7yo
         3liA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643747; x=1797248547;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rwcEG6PTLa2fNcDCUhcU3CucZG7RLxFAM3ZxYsH26y4=;
        b=E4dfhPiACSqtfHMiM+1ZX0VNbICw8E0Do3KnWvi56pozGaulxjyVuOMWs1KwUPOxrd
         dpSP+pLBgB/19Jo02kkxaDQKkKsKEhtrP9CRFyA+4bYFnTfmoIfbLoR3xZLoXxWfF2Et
         MpkCjbbsFY4v8nb+KXWOeJmMveIzVrAzjEy/Q38EKmhwksj2vUzOSFHbh0FfGRBqmyaW
         O2mW3+4me+rJZrp4xDrREtN2x528pP5+ENypNiFNJ8RBhX5jiMfvD5c7s2WQjxIAeE2F
         cQHMmxIxudUkk2Ak92YzXxCOYlAhLkqH6EtXql95eS7pAloRqau3PUE7luiL1XaA8AGs
         bOAA==
X-Forwarded-Encrypted: i=1; AL+hErGJQxtEor5V4d2gaGmxd+B78PLojs+YFrPa661+Cj5waKhJjlf079E3SVRTa/CosI7VwrXUtcWPsRU7D4k=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEk9kYYXpBuQ9bdWZrSPCtuSMvMsi1RFe3mFJr71Zg4dnX0lRSZ
	D9hdoRzqDdcFRkMOK6fdST4U+PBHOEPK0NCQZqXE4U/mJ/arZ7s65yFG
X-Gm-Gg: AZFdTZfjR7sz8TC42Smme3K3aEjYxhYFqZ5Fs0FicAJleRgTW2Td+A3pEQUWCRdM5Gl
	OoTyVAE0HgymiMevF/3ZttoTYeFWybOliR5n6whdqGCiUxmsISprQI/vPvIimazIaDx5p8aNqqm
	CCNTt7Il5S+scsAqammgTaBB4ADEVGPmqMtQ/MY3IS2N6CjxXPWKuu+x/RrEJzXIpuJz7LBXc63
	sAvwl++NuVpXESAJklkW959DSc2kvuRiR+xhGElVOIn0yJ6iThJMX5+/cG5sgDCuZh8zX2W6JE+
	rNFDjL1eYtFC8QaNM0xb3mJf03HuPUNN6X2jR+WIcsoBG3jx+VjEtize/XXsYqQyEgigLEJ5MsF
	4xMiT+FmezFhKv1Lm15PulsnTz99m0Tp3dSSj8GzVmqXMvxdv/JEaIYXQNy73qyRPt+GfhuTc8q
	8kQDELTC5N5/zCGcx0cbTCp4grfEvR4nSNhHMncFMiiDnYeOwF6gyEDHtuWbIAliGNaW+R5Kc56
	iEkEGVrQ167jlLwZqBnf6uXVa+FqBkvqfmVCqTqHsphuBNC0Ij4HgTbwCQqpTili2tFlidORp8L
	r9Vq8kPpuHNfMhqLwFsOZtc2Yc9sT2XHfuxNBeoB1owScytjdR+gFkubQqLEDX7yihF5TLO7KnC
	CRtz1dO+6e3iAX8a1AAxafZsgX9SqokZrKX93S+8FskNM
X-Received: by 2002:a17:903:2304:b0:2e9:3f41:4212 with SMTP id d9443c01a7336-2f1ba12cf1emr100594535ad.13.1796643747095;
        Mon, 07 Dec 2026 03:42:27 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da61sm48491605ad.1.2026.12.07.03.42.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:42:26 -0800 (PST)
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
Subject: [PATCH 5/6] ASoC: fsl_micfil: Use devm_pm_runtime_enable()
Date: Mon,  7 Dec 2026 18:41:42 +0700
Message-ID: <20261207114143.491580-6-phucduc.bui@gmail.com>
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


