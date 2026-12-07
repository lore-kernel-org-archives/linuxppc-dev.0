Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7C86606A324
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 11:43:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uTRa+VyM
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjgGq0Nzdz2yDc;
	Mon, 07 Dec 2026 22:43:47 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::436"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796643827;
	cv=none; b=g9kMbMJAEbVMGWwdy8C8wlWnLEYedUB32hM/fmYta4oqyX4ctUiC2om0zlNI1yJcTFMuBJBJ3Mf9Py/CElfUV6FfhszStMkghjJL7Vq/Em1KQJCvhdh1bTQEx3T73F6q7u2Kz2wA+Ab9mvHI/DZYsYFDR5IqDCptWQ7187qoPoyNcxNlu7oA3Hc9com1zX/3ZSSrbVlbjXBrP4PUknBtv/88VdSXtVSJs8+hzbPs99uZEufMbFVfq+kCQxFzJqsrGbwHO9AxFGoBB9nfvzdgFJXmtgddOVjxyWGpR6ysWD6/AXFw6oCStvlfGTM+Ev20fTvcHmHw1ByHDpL+lp5t6A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796643827; c=relaxed/relaxed;
	bh=jeNxZAl0eGGV4cNfZK6DRrAtirKK+oF0D942+1vYMLU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=cyViPJLDBmI+L8OFuu3kXVsXj5T20rQ/4dx+wzDALx+oGzZqUQDX39sOVPKp8JxR0LZfn6lUW5xbrWIoUj8h2qTz/JcZcfrkVsRqPoM/7p9ne8NMULnMli9YlOh1ZK2w4GVfyagT+8Hecc6pVHvhYCofdSNT+JwRUWlgXGQtE8iPASpiuvkrv+H2+/pr8kMUmWm1WFcTQg1i0CwJIVkXxsB+FEV7CqyxYjybLNFgUIFawnvbXMyKPJRI1aH38RKkt5Iy7ctotdSQjaerSN5zjA2T/cJBKHesZ3Li804LI7S+g0Mkk+Vx3wwAxawpe4+DwoqWH1KlKpw7qK+uFeC3wQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uTRa+VyM; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::436; helo=mail-pf1-x436.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uTRa+VyM;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::436; helo=mail-pf1-x436.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x436.google.com (mail-pf1-x436.google.com [IPv6:2607:f8b0:4864:20::436])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjgGp31cNz2xjN
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 22:43:46 +1100 (AEDT)
Received: by mail-pf1-x436.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso1250690b3a.2
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 03:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643824; x=1797248624; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jeNxZAl0eGGV4cNfZK6DRrAtirKK+oF0D942+1vYMLU=;
        b=uTRa+VyM0bon9T3viwRCdFeNXLmRhrH167IMNMImdLMkVvRDfuEaMn6ZBFM4B6ejYs
         ZFViagLlJBtKe0u3Wgp2gT5S5MfCqxnke+vEM50f32drXBONGmU1NZDEhrwAFO5oistY
         7N/8JLKNZmqPXgFv+13nbu61xRQ3pszPrOoF4+p4uj8Uuc7zvwsTiOLAozgLi0XBBfDU
         YudX0NGu8oY00AZG4RgJXFNCpcksZHy4ujY8t9Vek0vcZWX/YZnnW/HRYejtoDhwTqyE
         ATkeSyPj0LE7rQtQZ9qWV8v6kWP+L0/afvBmBN4O0ut91ojP0mkPLIFZAmBqJxpojpL9
         hkLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643824; x=1797248624;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jeNxZAl0eGGV4cNfZK6DRrAtirKK+oF0D942+1vYMLU=;
        b=yuNSDA62UmUIE1Ac7+ZhqLEL+Fs5pGtWrchwFCbXjBzz9lLLi09un2jMUvWbVvK1PC
         I9kzxRYuMt5q8/Ca1k5m00iHdGv78XBLqTd3f1FCQBGz13L3IsSnIH0tfdnOKeHO/4ax
         6/I13dfYJojq8xleNlA97lo7qa8YZsqx16XPdUcKjDfLlFd1p0YUDxka5FY6lbsWM13m
         1v4eaTimXi5rNY8m/PCcvhbzJa6pdW0TxnfEjJXivGFM6aXApYtxG8h9v6gB3r3yrnK6
         QUutjw9nnjqg4ZfmhbZyJQQy5+l4ip8NDJccrc1Dce1a339al4DwpKQ39LVm2tiWBE2Z
         yDwg==
X-Forwarded-Encrypted: i=1; AL+hErHB0WE1bPrrl9VQ6KyV4YlAqnib9GW4MeMz1SOGyBVl5veIFRUkLyLvxVr9+Q674VZdURp1oa8M7J8Hz4k=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFsbaNd1O0sJBwQCVVNy1qpbbvkoVr6YMRKVBJtuecz4FrsJBdO
	nJ1k205iux7Nc8TIr6vUpt0zkbhSNP1d1KC1lz9PhTsRoyyFW/9o51ju
X-Gm-Gg: AZFdTZccUhwDiVq4I/8PlFE1+kEiO2PyjXqSeucO56ESrsXwhey/qx9kgDHf0XGW/Cr
	fZhVs9jqfUPbsMHpMCc7IdyDbrBJ8HrHc7/VxeWF/yZs3dwifozx3VpgPlwLTYk1UClpd0GmC+Y
	DIMdPq7ibPQsL756jRHiQbCdJCjWk4Vk1/tRxn357y7m8WO99vpwcXC5b70AvsWx2Qrjx3zsPww
	vAsGSNYQiT/rG1mcdjm400M9fCkBmkWqfX+DYErjKVL85wrSif15QyDg0uzh7VTcIk+efm3fn+V
	ge4UBoZX39OzaDj6jwjX2QMHqoeHTsWqpuCjT8V4+KghOYj7yc2h4qOzofFTDbQf5LDX/GDxXOB
	pR+ohxotsEu6ATkPEg7SaKi90JlBJoN4CPQzYqEHZdGOIwu8OpLYbCBlARW6up/TToHWws8S/nl
	ulpm9+MpcnE1QkcaUK5hRDUfDmp/uR8sjmipfaoC5BPqkVOWm6Bb+QC2uIXRZyMBJ911qCDs2DI
	PB7yqS+d+otRVHWZ/8ANX0omNtpuhU6eyEVOR5dOX1G5z4qa1oblWeU2TaCdnYAfvkcYsRtgU18
	Zi1TsdOzlXVXFARx8sUz709Ow+eyiYKY+Hqzkej5vYpWTsVibYh9MS/Fo2SVCzA06KUwYND+Rko
	JhBywbGWXci3QCaSbuhXWhS5yv9biqWewcFz5vUmIDRvb
X-Received: by 2002:a17:90b:5186:b0:3b5:35eb:5e85 with SMTP id 98e67ed59e1d1-3b5e0539971mr8842719a91.2.1796643824074;
        Mon, 07 Dec 2026 03:43:44 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166c7c72sm7574903a91.3.2026.12.07.03.43.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:43:43 -0800 (PST)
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
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 1/2] ASoC: fsl: fsl_aud2htx: Use devm_pm_runtime_enable()
Date: Mon,  7 Dec 2026 18:43:21 +0700
Message-ID: <20261207114322.491638-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207114322.491638-1-phucduc.bui@gmail.com>
References: <20261207114322.491638-1-phucduc.bui@gmail.com>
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

Replace pm_runtime_enable() with devm_pm_runtime_enable()
and remove the redundant remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/fsl/fsl_aud2htx.c | 24 ++++++------------------
 1 file changed, 6 insertions(+), 18 deletions(-)

diff --git a/sound/soc/fsl/fsl_aud2htx.c b/sound/soc/fsl/fsl_aud2htx.c
index 06b25ced91bc..fee8da3f3582 100644
--- a/sound/soc/fsl/fsl_aud2htx.c
+++ b/sound/soc/fsl/fsl_aud2htx.c
@@ -228,7 +228,9 @@ static int fsl_aud2htx_probe(struct platform_device *pdev)
 	aud2htx->dma_params_tx.addr = res->start + AUD2HTX_WR;
 
 	platform_set_drvdata(pdev, aud2htx);
-	pm_runtime_enable(&pdev->dev);
+	ret = devm_pm_runtime_enable(&pdev->dev);
+	if (ret)
+		return ret;
 
 	regcache_cache_only(aud2htx->regmap, true);
 
@@ -239,25 +241,12 @@ static int fsl_aud2htx_probe(struct platform_device *pdev)
 	ret = devm_snd_dmaengine_pcm_register(&pdev->dev, NULL, 0);
 	if (ret) {
 		dev_err(&pdev->dev, "failed to pcm register\n");
-		pm_runtime_disable(&pdev->dev);
 		return ret;
 	}
 
-	ret = devm_snd_soc_register_component(&pdev->dev,
-					      &fsl_aud2htx_component,
-					      &fsl_aud2htx_dai, 1);
-	if (ret) {
-		dev_err(&pdev->dev, "failed to register ASoC DAI\n");
-		pm_runtime_disable(&pdev->dev);
-		return ret;
-	}
-
-	return ret;
-}
-
-static void fsl_aud2htx_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return devm_snd_soc_register_component(&pdev->dev,
+					       &fsl_aud2htx_component,
+					       &fsl_aud2htx_dai, 1);
 }
 
 static int fsl_aud2htx_runtime_suspend(struct device *dev)
@@ -294,7 +283,6 @@ static const struct dev_pm_ops fsl_aud2htx_pm_ops = {
 
 static struct platform_driver fsl_aud2htx_driver = {
 	.probe = fsl_aud2htx_probe,
-	.remove = fsl_aud2htx_remove,
 	.driver = {
 		.name = "fsl-aud2htx",
 		.pm = pm_ptr(&fsl_aud2htx_pm_ops),
-- 
2.43.0


