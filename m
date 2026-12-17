Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EBE6606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 00:11:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tEMu4wcC
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqWRL2zlTz3bYG;
	Thu, 17 Dec 2026 11:11:26 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::636"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797466286;
	cv=none; b=QZBJJ8VtyE+ukywwZuNQ0C2xQqgWFgJ47mX2cDzK8SGDOIX4u1Ly8fwusMFz3tTSwdv49bNqMvPjssc4w2iIkd1kQEtmgvfbCMD48quW8VFfMkURov+Dw/8nNDTpjq9eS3OZDs3ururmh3rDB6QrABT50MsD7oQKPzYa8hZ1FxeHiUkBRLVVk/kCx3dx2JEeRqB3G1somAhi1PEzaQOS40PtdeSrkm5O7gySaWVnPSzYLS9sQ1XOiH0lig1HJF8eEey1nXTCmvvg/0an1Fb/pLJlK7aYvKVKoooysKw+gjUp17wQ4OLKIvnWUBp8dkiLYU+cR/e7UQ/mBkW/VRaJGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797466286; c=relaxed/relaxed;
	bh=uW+c3jkfV508JrKQEvSrkdoXge6Yhq9JBj4Q/m+IGYc=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=i7Ht3JiLfkBIcBhy1SZN5noj9o3n33fwPfdBqYA8lon2IoBUjXNhJVWjU6h28l6g3mERCA7eyog90zZy7IT9QyIm9K/5MFatLlzXJT4iev5K1fnH3GfBlW/9ikCWsuwq4bwpJOGFeoTjKWRHOboGZrzZm298SmY1u0HPrxBbWtIg8rTfosSnx+trl0LYlXnDf8Cz0dLQt3qo+/dTT4Boj96vw7W1LF/c9iUmk7R3dld37E3YNMNI6CE+RpMOwVxieo9yet7f+nMqtf9nB8vx4oh0uwdK+QVogqT2pcIHCMhGfls+V9ae8i00xyqKqNyfBrIkju2i++ZBOvoEdlhEmg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tEMu4wcC; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::636; helo=mail-pl1-x636.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tEMu4wcC;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::636; helo=mail-pl1-x636.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x636.google.com (mail-pl1-x636.google.com [IPv6:2607:f8b0:4864:20::636])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqWRK5HK7z3bWX
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 11:11:25 +1100 (AEDT)
Received: by mail-pl1-x636.google.com with SMTP id d9443c01a7336-2f045b921caso1027195ad.3
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 16:11:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466283; x=1798071083; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uW+c3jkfV508JrKQEvSrkdoXge6Yhq9JBj4Q/m+IGYc=;
        b=tEMu4wcCiMzYWnm+oltbD1Nri56bVIOW7TJ2Zz36NHu9G7iKmOz+UZNNeeZW+tWUP7
         YWzZfUsSxnq5I8pXgRtMGlWeH94/40HoSdkViWuPSdKIBgTdBYr4n8IhaQ27Mu7DxVsu
         D68X5T3VVSM+WseM/hWPFf/n7mjRPDGz/Fy1k5mYz37H0jHAFJap+r5Tb5KbZrQHBwBt
         u146DjdNqhH7J2iyZWzvEAXkcx0wpgie4Q6wXZ0i5kWPGoTbeC7c/0oNeTd0XbYtXCSV
         BSzV3J2bhVGYN/R/trGu5jx1BDAWIEv70PC5lNvGgnjDWTjlExhxLWRj57x9tUkId9IP
         zIhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466283; x=1798071083;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uW+c3jkfV508JrKQEvSrkdoXge6Yhq9JBj4Q/m+IGYc=;
        b=Xoksy+dssrkqZghOI/qacPFaGo+bIVKSuU4+TpKS4BSv4Vqzz7V/aWv7C30tA6O7Pd
         v3Eaz/3xY2InL1eZvWWxoPzDxOrGGCppt2HFqSbdIgW9B7UyF52ydyYqGMxktuUPAc2A
         TW1r/TIaC9AyMEvzunaGJ6M5+V0zmGwyMXFXUWzrgLf5DjSKZ4bropUPUfA5412sxE9N
         rdurNjb4G/3VbJ+0WY2Kq3TVXW9YWvnJ/yhQAetsMXeNrBXU++eUO3epYE9RcDUlWblN
         NfDReWHm10IKI47t8ETHbh11vvWRL1K0NF/STDA+fT+qmRyxP3q/8rBGVwS8o0GM5JNK
         iuUQ==
X-Forwarded-Encrypted: i=1; AL+hErEFzA93HqgtAowK8Vr1TWoU1pD3zHB+hIWxnewhJlcR46YL2WzuJZMJrKndSSENCrgAoimSmMZQCJ/10jI=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHTrdEYmoTjfewG77e5kJRp9VNkDi+mezyBiVAc0oIy3KvTHeZo
	LI9gAsvXsKojC31vV66lfNOeLR7hKgLi+lWwWhL7jYAIaO4pr7xYaAt+
X-Gm-Gg: AZFdTZebMpAoV3xXrkKxtGnxXtJ/k/BIReartkXm72ly9V9r2NmlHeeRV2hJRQhc+ux
	kmgRjxCLRclTaio8UKDxdQysh7wOgOqosywlEXvldRi7y6onpKRCyf2JuAteGVQL1O9qQ0nNkVH
	kQT8BFKLH+NBxTgF9y93mxCJkEmVlvMdsrudddTCvsJKglV7kik3fMGY5j3SDcaobaMIO48gaCA
	45wzXYNlzxawkYvN6VcXnwBXU+efORHOUIE5GqBxf6uzKFBKNNMlobDJS2MStOVuUCFwH2++qFr
	qMHUTJia88uNiqjaD37+zWO2NtifDYmbxaa4Meq5KhQL2KQWRNqz5HVhus4BOy9AUwJUhXuenHL
	Ka7L42hDylIfnQmVQFZf3nb1N2k+GM1cwkKD8Qy/JqUt2oexD+XElnGBWq0sQUtRHXx4KFfeg/K
	sECJsLw/fIw5pTvW5kPaTKuIm3tE8BoMG/3a9w9A51v/1T5H/WMme6f8XnnE9An+N8u46nDzNfM
	25bWk3xPem34a82XyWkpqF0wVjn6PECDJVDNy3sePnj6bLf8R3mXwAzVzf8txs9MJp0TYyNw8uq
	4WAu/QdtMExBKxfT8GJzr7j2aGos/z5Rjqyek78pxxt/FsAelFJYo8THjT+xEVmm1CIMXcACMsw
	EaHqMJmtM7O23j7KaGkBOXrl4j8A8z7JDekloi3jPzm46MXN64bRwfNyeOcDTik15ieX/sUyEGL
	Ju0DXO4QClW+SaU7F6pVRnCpi7+Ds=
X-Received: by 2002:a17:903:1acc:b0:2f1:9012:79fb with SMTP id d9443c01a7336-2f5488e2420mr1498225ad.7.1797466283529;
        Wed, 16 Dec 2026 16:11:23 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:cc19:40b8:6400:d405])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f54078ff43sm4516735ad.18.2026.12.16.16.11.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 16:11:23 -0800 (PST)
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
Subject: [PATCH v5 3/4] ASoC: fsl_micfil: Simplify probe error handling
Date: Thu, 17 Dec 2026 07:10:48 +0700
Message-Id: <20261217001049.1309-4-phucduc.bui@gmail.com>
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

Use dev_err_probe() for clock errors and remove redundant
error messages when requesting IRQs. The existing IRQ error
messages also report incorrect IRQ numbers.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/fsl/fsl_micfil.c | 36 ++++++++++--------------------------
 1 file changed, 10 insertions(+), 26 deletions(-)

diff --git a/sound/soc/fsl/fsl_micfil.c b/sound/soc/fsl/fsl_micfil.c
index 976cac4ba383..0ed6f3152754 100644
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


