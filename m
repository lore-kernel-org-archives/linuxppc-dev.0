Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D7F2606A31D
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 13:39:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TeeBiy5D
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkxlY1bR6z30DY;
	Thu, 10 Dec 2026 00:39:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::132c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796823577;
	cv=none; b=R+MoP7DNE0V6z9EkgsmQ5FS8fVRWE4aCG56yOnmXIj0pOWuS7IDEvJptbClGqyKmW5qUi+rhj/gHuEC9HuklVo6HSrdnp7gc52gK3TakA2SFKGO6aLcwuQ6lJ1rvpZcPOQLQcxGTVR8xOEm5cWrfB4BoBEr/4Glj5BOtYW/FLhwOpZHS8woP8++ym3uJS8Djhd8qoEkqu4KZIxXlFaAZsHrWBA0znofsnHf8x2I3DPLFHp/I4w6l4H+DDHsuBj0pnYR8Jq4y6+DBgPd8oohzNZNkQg4IbvXb5fW5dHXcVnp19cRU20sjl2i1gPOKsIqf9MNX1YUNscTL4VXVnl9CJg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796823577; c=relaxed/relaxed;
	bh=rwcEG6PTLa2fNcDCUhcU3CucZG7RLxFAM3ZxYsH26y4=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=chunYJ1n96QCB1nGsbYN1HgmJNM+f0xyj7VUsHu6ybFMKgNsISPBB7iX5vGdL9dbzU3sxHfNSqla15YQzlsgvisLb/7XN5VTbI/ZL83UZdUPQVrYdwKiPr7KsFwLsqcV+EtY+eRqVf4F1kUDgppmiSQA1mSTqEhWPGRdtjt58UD6GrQMLx2sI1nhComMOsdrqHQ0qqelbYrS80rg5YgEdXBlDX5uKgH7v498CC+zSDZKY8oHdFlgT4/6jQd5IinIJ8BEOy/Ens32dXz48phQUNHxqbFhtjR3TwGKXzxU5/raPTO/Y+fM+joxrlY4hewH9A3Z7f9XMY8dJnsdIdatsg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TeeBiy5D; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::132c; helo=mail-dy1-x132c.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TeeBiy5D;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::132c; helo=mail-dy1-x132c.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x132c.google.com (mail-dy1-x132c.google.com [IPv6:2607:f8b0:4864:20::132c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkxlX3rVwz2xqv
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 00:39:36 +1100 (AEDT)
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-3874cf7625cso1232474eec.0
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 05:39:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823575; x=1797428375; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rwcEG6PTLa2fNcDCUhcU3CucZG7RLxFAM3ZxYsH26y4=;
        b=TeeBiy5D2FVggztmqzO1JuuOcb8Ju14cdqh9K43Ind4sCCDj9BU0HqsNQGeP3TjOW8
         tHYid6QCJn1peYF3Dee838715XTohf0VLqGtMx18i5opab72lqLW/TMbMsoFN1yvRxjc
         La3++SO4D9/dnQXzdueBLQTI0AFdzSeNfw1GviU/aQY3y4Mu7CgNZGLwLug0coXJH+Ee
         YV/+qbpDzHs5LtpFqW5nRqHXQ17N59bg9Eecj0b+74KL5yelw0LcZ2KX9HBdok3GD4I1
         hCqdisMYNCXrYx6p2d8+3omP3RQriUHMQFJ4FFvsaMs3UMVrNcHywTr2pr0OV6xkWAhZ
         PGMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823575; x=1797428375;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rwcEG6PTLa2fNcDCUhcU3CucZG7RLxFAM3ZxYsH26y4=;
        b=acm321CQ29vSeirzY5oGibMRljIESt83hdbLif/yx0vr9XltWgQdTNzEqRQcYq6TP5
         V4EOj8KjrpaJzNe8rWVsdJ42yT6L5/w5DrNcZ4lLdnJuZCymF4dks7uhY+EJqzlFbUx8
         f5Rh4ch6fxfrNbgEEmdJv2XDQJBL1PKqj/Rn45TdjsKbhUx0g6Bhx2c5iBGNw5wRp4tC
         Sq6p0F7BTleEV7lgxQS6Dvh2BIZkXmaDOxvW9E0sZmolMsa/HpBEtj6HvfMB7DEEGTmp
         Qjs+E/6KhUZeHzxIssiiBiQAzjC7cyQecnVp0jjGliykrN0K4nDqbHzJpLMK+qbAyFDz
         E9uw==
X-Forwarded-Encrypted: i=1; AL+hErGdEdQJXGPsCi+pydx7+wzqddNRTfYJaPZJAy8rELo5wX6e8SmSlF79sekpQDpSIvZWVMKZgXUsoICTf7k=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFN9GSIYQZzXJVOywqKNHfrrwvq/qE2Kpxov2w/XdXUlunC6yMw
	r9qpepMz9kNLaiqEqbJB/ptajyP99Q3MwsYiByy/kYscmLlNQeGOBw31
X-Gm-Gg: AZFdTZe1hmFKNDF4fPZ/LXQ+vHQc/4K1ZXHeLbV1l5psHoK8ICr9T8nfH1MLF9fzurB
	JSSyDGLVZ24qCwZEkSWLKMZtOpMlNsUqa9DGNI8QVzi/5Dz9mpdL4x5fsJzdZGS0A+DXqGA1yOD
	t2Td2D+VuncT57Lf9HkbovpVuaSJoujpDxyBpWy9M9u1ajsOSNcoQVdXjy4wI4BN0H64lEPh4SV
	Axjr8OKlu2VdrIaafTJeoVBc8txZb4NK0CDOIXiCF2UaW/n2VFIQy2LN3mHcNGuUpJVDI0toGfD
	foSy9Rl6AtJdxebzWWf5NqtMn7jlBQkks0QtPFiOrpeY2IMsqx667w+6oSyFpCUFJwDNPqf391T
	RFpuI6giA1r6rIGln0Sjdv+oQoA7Y8STOIVUzqCM9uowgmJB2VQYe2I07xFk83erdNUP7gSkB2Y
	lWD3vtAGVI8TJLUkaByFmn9ia/k9jU8LzkSRICu4xYi3sYqXdUaKP+dTndwYa2CdAY4zQnuq3yL
	v1QkJFxtkhFcEctndlPDX7+zCM4RD52SqYjnw5O5YHUDyk/1/FXTjTpU8RptcP7ImQtUBY87Deg
	cyam3p00+cqW6Bpm2x3Sa9YtNPDE4OLdc1BONm00wkD/AkKkK6hiM/8OHBuh4D2vVJObqt8HyAw
	ZXGsLHNV8UluAQ7pMLxXUyt5oFLhIgvSArZTFYXvz+yWnXEMTdWJVxyfvgK4LC0R8kqg03kljHe
	Sz
X-Received: by 2002:a05:7300:c9a:b0:389:c2f3:b1c1 with SMTP id 5a478bee46e88-389c2f3b45cmr2213439eec.7.1796823574683;
        Wed, 09 Dec 2026 05:39:34 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm19051573eec.3.2026.12.09.05.39.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:39:34 -0800 (PST)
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
Subject: [PATCH v3 5/6] ASoC: fsl_micfil: Use devm_pm_runtime_enable()
Date: Wed,  9 Dec 2026 20:38:50 +0700
Message-Id: <20261209133851.1244-6-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261209133851.1244-1-phucduc.bui@gmail.com>
References: <20261209133851.1244-1-phucduc.bui@gmail.com>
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


