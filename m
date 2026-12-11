Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8338606A339
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 11:47:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ntsUQTxI
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jm78p1MKXz3bkg;
	Fri, 11 Dec 2026 22:47:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::630"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796989626;
	cv=none; b=nlTCLUWNPQPyjurSbvj1fDrPdw1k4b8FkJrsX2o7l2SZowNcnJXcbZCVEZKDIbTnzPEUtPUg72MAU6CxtBwsJzfeZscBOzpxSAJahyV8PnvY3pgL4EccSL77hcQmgucPifRMQ6zrsJXBwLJ2/V2WbfD277dkbLIc29mNZbThjjjzMmrr4Iya1Yl/d0KRQ+nQm8BJ3f770BHWs2BOCWVYaiiKx8pTQrzzqpnrrqeZc+HvbOfn7uK9QpEhygRgseYwgxqD75PLEBPfBlFOjbuUC9PfzalSZa3HO10nDFoyPngd0JGsrfz8M7xPIhHEuArW2hy0bf1mGjh8Btj8oU1ZGw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796989626; c=relaxed/relaxed;
	bh=KY7vAoLvWwkpmyJMQ8ILCPjyD16v8gwwPZOs6flUA3c=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Z48VZ7+X/2AckhmsJ+nVgk7HgvUFVu88xXNI/zuW8cO190NnOINlqLkpVpzKOovUPkYQUycr8DJxssi9qVXraINJDrxoKLfEyk/QySxESobIz7Lq5z7dhW7qSc4fGJUiiw3trUg8DyS5SuoNwm78XIWa0Su2tp84LyuFMj5MhrsHUTGToHys1CGa/SlDvY62e4QxRb3aJ0/p0hogaAT+xrt6rSGDAy6DRFYADPfleQNgMW6SoZbqAbMOMZTlPZOEATZFlx7SzaFe4Oavv8nbDN0c7Pcl5WX/7uqVTKLEIh6aWuvwNtWzoRkGeULg5dvxl0ek20E0waq+1desHLkmOw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ntsUQTxI; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::630; helo=mail-pl1-x630.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ntsUQTxI;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::630; helo=mail-pl1-x630.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x630.google.com (mail-pl1-x630.google.com [IPv6:2607:f8b0:4864:20::630])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jm78n38Hwz30P3
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 22:47:05 +1100 (AEDT)
Received: by mail-pl1-x630.google.com with SMTP id d9443c01a7336-2f04e3bf46dso6804245ad.2
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 03:47:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796989623; x=1797594423; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KY7vAoLvWwkpmyJMQ8ILCPjyD16v8gwwPZOs6flUA3c=;
        b=ntsUQTxIFzaiBpoCdYmcZmju7EB0gepSKwgN3br2sLOkwDAghpFM+9nXX/PHFRa7H+
         papwvwV6sbpV/2dOERsGrZErPJgRKxnbycpy1Mxqz7EO2JiUMwdDnZalBTRCn0cUvozO
         A45LQRlwXLllSqbKNoMATb5O475pUZ+wAjS4XFypQh+oMTJ78z8uRNzIwyvPh0XTitiE
         PSwVsf9rF6bH9lROPv+i2qkLPhbO7dfhJk+il0m9lSQgpT9Gx1YlhRLMmnUqYr3+Qt+8
         wVYyNt6r6Eoh3aVOC+8mNJvtvcTxXm8UWXPY5xV0ha6kQcD2UEV5gwhtT9uPjDunOA6m
         xAVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989623; x=1797594423;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KY7vAoLvWwkpmyJMQ8ILCPjyD16v8gwwPZOs6flUA3c=;
        b=dxscz65Lw2KX/J3MwN2x4sD8JrlCtN9R7/ljSVwKal8NIHjw6A1yOwxyB1dE7jQqy8
         +SSYxCadVjTpD/Tq/gj0Bld0lZgHIBwomGUHpbOSjzXSu8rtq1TVNgD0ZLHHmxKc2fUY
         WhCqpXa0rCC/UoNGGrm7eVa9wiDvEHuhuEZN+sTFRWfEhuFl8OQXs2bE/BZ3HuLssyhM
         MJUJfkg7RhGkID6JyfkZiNBErlZAM1nNbVlJgM9nS7K855rtVbo0gFrkf9uJ7uNx4ql8
         6OgJA5zhrnW8YPDNMwkVk0egQCP/SCgqT37I04g2gNauOLsG4Uu9/ffpuOy4+ohaaiaZ
         Aogg==
X-Forwarded-Encrypted: i=1; AL+hErFtnzVEC47Lb+Z1UoZ2VTIkg+Yy79Yv9Jptj/z0cgz+wxOIEc7ys4f8RvwwJdL+s/cWOTCWux2iDz4cgPU=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEpdXWVOm07f3FJ6SQltQ52uabrRK/ghA9Laqo6Ni8bS5nIhPO7
	G3+KYc3WDmEA6F5lZgtYEVwvD3OoLNi1YtC04eKmue+8Y/njlKE1xNTY
X-Gm-Gg: AZFdTZcGaReRNAuYeltKtfwUTuh/tWWzFrsKOKEO+kPY74SJEZe6hjZoSco1rkxkcZm
	GoPAYhTWGD5Td6kb6eHmySqCEa4TN+ECVoBkn9QTlDVxbJ4jHompRCtHgaj9vo1A/thHHB8/Ssu
	/nTSIa2W/P9ICMzij6vwBOMJPAY0xlJj1OII9ebe3dm0eRJdCoLpr1hKco6n3Xx97jem55TBay9
	e7IujnROkSKHGLzQ6yKSDQZ3KcEjI5eRiRvla273kqwzXn7JYYJ5b+4Wud+1oAHVboDKX3wpkY2
	3rO4nKZ1HtFwDzPpiJ0LbdGR0g7QMR5XLFcNnZ/Ey1HQThZatLEGiO3wbq/hnIJltruuq+rV7dX
	cBvgmSMEYdIGqml9kncTfj6PS+uOET1yjWr1s7VycE2VZIfAfo8jgaYWta54lY+mZ+BOvW45EQV
	quwqeVTGsXBAegq2sVszMdtRRHdFv4RNoGPa2/mxxtJzsJRXN3bfDxJhRocMMPj4sGZer5eL+r9
	mnOh/Jo6E2xMjvxnFj65d4RlbM/w8AgG/iS+oOljCUGj1EZTUBBk7yPEtX2gggrDmXwHxn2XYZD
	knuay9tEmiHEdxFuKmV/4lDAmhxHdKXLVKH+8AsEH4n3w+5luYdUPRUKj9lN/7gXKDTkcVv/M5N
	WEGoz7wWbBj07t43FXcAAKXixD4EEcwhSOxnP+RM1SnscJ2c2acU+SLj945mo1ySIHQ==
X-Received: by 2002:a17:903:2c9:b0:2ef:e28e:8f15 with SMTP id d9443c01a7336-2f47ba0d0f0mr25727975ad.53.1796989623369;
        Fri, 11 Dec 2026 03:47:03 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d97710fsm16234885ad.20.2026.12.11.03.46.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:47:03 -0800 (PST)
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
Subject: [PATCH v4 5/5] ASoC: fsl_micfil: Hold a runtime PM reference in IRQ handlers
Date: Fri, 11 Dec 2026 18:46:02 +0700
Message-ID: <20261211114602.787526-6-phucduc.bui@gmail.com>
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

The MICFIL IRQs are shared, so the handlers may run while the device
is runtime suspended, when the regmap is cache-only.

Take a runtime PM reference with pm_runtime_get_if_active() in each
handler and return IRQ_NONE if the device is not active. This also
prevents the device from suspending while a handler is running.

Fixes: 47a70e6fc9a8 ("ASoC: Add MICFIL SoC Digital Audio Interface driver.")
Fixes: cc3ae21f360b ("ASoC: fsl_micfil: Enable micfil error interrupt")
Fixes: 29dbfeecab85 ("ASoC: fsl_micfil: Add Hardware Voice Activity Detector support")
Suggested-by: Mark Brown <broonie@kernel.org>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
Changes since v3:
 - Fix the condition used to check the return value of 
   pm_runtime_get_if_active().
Changes since v2:
 - Hold a runtime PM reference in the IRQ handlers instead of checking
   regmap_read() return values, as suggested by Mark Brown.
 - Updated the Fixes tags based on Sashiko's review.
Changes since v1:
 - Updated the Fixes tags based on Sashiko's review.
 - Checked all volatile register reads in interrupt handlers.

 sound/soc/fsl/fsl_micfil.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/sound/soc/fsl/fsl_micfil.c b/sound/soc/fsl/fsl_micfil.c
index f70b82794b4e..ec6a6a0448fb 100644
--- a/sound/soc/fsl/fsl_micfil.c
+++ b/sound/soc/fsl/fsl_micfil.c
@@ -1364,6 +1364,11 @@ static irqreturn_t micfil_isr(int irq, void *devid)
 	u32 ctrl1_reg;
 	bool dma_enabled;
 	int i;
+	int pm_ret;
+
+	pm_ret = pm_runtime_get_if_active(&pdev->dev);
+	if (IS_ENABLED(CONFIG_PM) && pm_ret <= 0)
+		return IRQ_NONE;
 
 	regmap_read(micfil->regmap, REG_MICFIL_STAT, &stat_reg);
 	regmap_read(micfil->regmap, REG_MICFIL_CTRL1, &ctrl1_reg);
@@ -1398,6 +1403,9 @@ static irqreturn_t micfil_isr(int irq, void *devid)
 				i);
 	}
 
+	if (pm_ret > 0)
+		pm_runtime_put(&pdev->dev);
+
 	return IRQ_HANDLED;
 }
 
@@ -1408,6 +1416,11 @@ static irqreturn_t micfil_err_isr(int irq, void *devid)
 	u32 fifo_stat_reg;
 	u32 out_stat_reg;
 	u32 stat_reg;
+	int pm_ret;
+
+	pm_ret = pm_runtime_get_if_active(&pdev->dev);
+	if (IS_ENABLED(CONFIG_PM) && pm_ret <= 0)
+		return IRQ_NONE;
 
 	regmap_read(micfil->regmap, REG_MICFIL_STAT, &stat_reg);
 
@@ -1431,6 +1444,9 @@ static irqreturn_t micfil_err_isr(int irq, void *devid)
 	regmap_write_bits(micfil->regmap, REG_MICFIL_OUT_STAT,
 			  out_stat_reg, out_stat_reg);
 
+	if (pm_ret > 0)
+		pm_runtime_put(&pdev->dev);
+
 	return IRQ_HANDLED;
 }
 
@@ -1460,6 +1476,11 @@ static irqreturn_t hwvad_isr(int irq, void *devid)
 	struct device *dev = &micfil->pdev->dev;
 	u32 vad0_reg;
 	int ret;
+	int pm_ret;
+
+	pm_ret = pm_runtime_get_if_active(dev);
+	if (IS_ENABLED(CONFIG_PM) && pm_ret <= 0)
+		return IRQ_NONE;
 
 	regmap_read(micfil->regmap, REG_MICFIL_VAD0_STAT, &vad0_reg);
 
@@ -1482,6 +1503,9 @@ static irqreturn_t hwvad_isr(int irq, void *devid)
 	if (ret)
 		dev_err(dev, "Failed to disable hwvad\n");
 
+	if (pm_ret > 0)
+		pm_runtime_put(dev);
+
 	return IRQ_WAKE_THREAD;
 }
 
@@ -1490,12 +1514,20 @@ static irqreturn_t hwvad_err_isr(int irq, void *devid)
 	struct fsl_micfil *micfil = (struct fsl_micfil *)devid;
 	struct device *dev = &micfil->pdev->dev;
 	u32 vad0_reg;
+	int pm_ret;
+
+	pm_ret = pm_runtime_get_if_active(dev);
+	if (IS_ENABLED(CONFIG_PM) && pm_ret <= 0)
+		return IRQ_NONE;
 
 	regmap_read(micfil->regmap, REG_MICFIL_VAD0_STAT, &vad0_reg);
 
 	if (vad0_reg & MICFIL_VAD0_STAT_INSATF)
 		dev_dbg(dev, "voice activity input overflow/underflow detected\n");
 
+	if (pm_ret > 0)
+		pm_runtime_put(dev);
+
 	return IRQ_HANDLED;
 }
 
-- 
2.43.0


