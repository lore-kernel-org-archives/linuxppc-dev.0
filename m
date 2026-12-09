Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DB2E606A31D
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 13:39:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C7DpeLgu
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkxlR1Yn4z309w;
	Thu, 10 Dec 2026 00:39:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1330"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796823571;
	cv=none; b=iHwpEf+Nst5GB75GCRS1paBvozMMSOkgflZhTvxZe2pk5nzMRQV60ubBvIoqa8xHldkv+W6PQ5fuHReX/L47d7Fw1Y9EcG4BFgXs78NlT/8hflPkTT+QY6AuKwZAsK9nyZNyKALlCWSYaKwIBX96tuOEBLykrtr2EqgDfjPUon7f9a1BhlJXpoAgAcbW1yjMysbhZ2TA2342EUW6lQkmEhTmsXsbCCnum9WquYqrXchnp/X6usWzHNYzXToJFqqXRQY5DkUqJ+3XSfEiSPBDQY4h4fDSyRHRjQN+KnWoENMSzHXJkk2eAWtEaHftr4zg/fRIg2nmfjL9uFxRUxQhqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796823571; c=relaxed/relaxed;
	bh=v3TrNpbXPobUyxjoBapN3wLYqEBNB14OB+LYIKbxRSA=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=JQoJOJzOOFOAs3YnRpqtEAuhD+cd6+pMOxEdZ50PSV6fQpbkDSJ0qOAqSQ5/84PFgLrVQQmgZckL5ln57mhhw9VUZlr5sz4gWJsM5GAfGhot44H6ESpd8SYBHn0ZNNIi7nHrbxvW4QqR+JvSNvQR1U/En2YdnFlFqeE37iCJm8trSVDuOP1h6zbHnKdfjCo0eESjVuJKh0ozUHuGr/BCiHnLB1g6+9ybtEtaxyDUj8pTLOhlh+B0cQ7Q50G7i+fdkVEfMyw59XWSOPOCBrvjsWzjgvNY/dT7avqRqc0jTOCE4FPnTaWm9nUMgo4BD73yZf1K2hLnjGI4PkcgC2AuLw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C7DpeLgu; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1330; helo=mail-dy1-x1330.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C7DpeLgu;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1330; helo=mail-dy1-x1330.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1330.google.com (mail-dy1-x1330.google.com [IPv6:2607:f8b0:4864:20::1330])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkxlQ4NWlz2xqv
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 00:39:30 +1100 (AEDT)
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-385c497bf94so1914888eec.1
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 05:39:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823568; x=1797428368; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v3TrNpbXPobUyxjoBapN3wLYqEBNB14OB+LYIKbxRSA=;
        b=C7DpeLgucOHErCigQjDndcVSP/YM8aAWLgDc2nhYYmj6kprYZSvIvfKZufyk/Tn2+D
         UgG8mi4cGGPRu01p0s/vB7vF6KAoTVt20TFj7eNxbJ/wIkG2mQ9C0CbO7j24jKDCRgB4
         EP393zVVVR7Waa6k0Xqz9uhRXfyCujitHw7OFdmK0SW0hbRmSY0AsoXR99PUySlTxtYm
         t1PUujApnfuBMylbh0Ct7OeSqhcc87sG8Gawusa1XSBKGdpw94RAEO6B+yRpJpU8r6O7
         UYADlysG5qc8aiy3/P6VEqHcDe14CPmuSRNa7WBP4hhupNiIJv6Wm0EnOY/pbN3jIXlc
         Q6IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823568; x=1797428368;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v3TrNpbXPobUyxjoBapN3wLYqEBNB14OB+LYIKbxRSA=;
        b=S6xN0xnjycGKYs3AwFVHRIQE881yqkMtLNnspkp5ByxNcpnBUlV5cTOx2HHc1Q+BEh
         Zmc1VAFDO8K492yiePPYOaK4kfAJjXJwvf7cuFxou4RNf9qibxws3uYkwYGRdK9cdBhb
         29f4sX37uGIZtqD9hcbVEZQ6Q1e8rjZ0NlQ8DXV4nBAJWKeLBvxPMy0LTOZJYlb00Gyt
         O0P4tO+Ii620MItWzxAoXcXj3c3WBrx5uih+FhbNNcW6hCgkYXcX7cFdwkyAA10H07Yq
         qSxOOmgubnCUp3s/C9hdvl5YYDkbedntCtawjwUZJtXLHr1o3k94AgFV6sqIhv5O3Ilh
         cIQQ==
X-Forwarded-Encrypted: i=1; AL+hErFOXe+GiAt1GHKNsh+YSjMC09oIYoatrs87t50jJJrkU2Wt/4M59q679zcpX6woPJOFbKltpm1A5YAfZgU=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHr2rSbr7NiC4YUHK/rl25F/nWXw6/MsS5L9MQyoe63yB3bc/wi
	pvxlIjY+sMDJsutDqmPSTAp3CDJf3clj+/F9b99aKW307Rwa1J3nNdzd
X-Gm-Gg: AZFdTZdw730YOpUvCmLwjx8qI6sAnpxkLp1ykN9M6ku7ftSnZqhvdRt/fVnOjFqNCpJ
	6a1avIhnRMA2yyGgw20Z8YQQVDoHdbZiIWjErRu13kMTQlOt9QKgCQYUyDmykcURIxDlJmOhsZ3
	NaFKJZskiaKJNn++kO0C2ofCmMc9O0cVuKpyr7XcDekN+gFqfU5Doo3EeQKbEc3p7qpEHILyP7y
	N1r4S93QafmhVLHa4O7OW6r+7+4RjUQg7r5S6t/UREwkaGCT1jeCltmJRn1lVFpsskTC4T74ctP
	yV5VGaRU7DL1Sf+q6XCs4PPHWNMry3U5rMN/w/NceasMc6X1rgARbLSQ8wdNfccA0j7RZtduQCD
	I8ypnl5sjYYi4ZO31LgbMc3Ev4VW2iku+EHOudA49WjiZaLwcTo/WmzzSDYKo0U+vN7g1tmLi+f
	yK31GJmHOyfnd9/3fCtjM6slyhsF2jRbWuIs/tAxOklkLmauP0MU5eeJiJmtwJLdpvc1mY/kvq5
	jb2HJIYY12EKGnYiWL/Zf8otVKCvvtxHVsM/CtMLeRkO36IrC//pwKjTcMmyYL17ptQUJ72RwGA
	AAGYRFLBzsH1453nQ3mOmOJUIeCAF1mDtZXpJrtgfU6eOqo86/NlLdCgjHiaMlRD9SmQfCcy0cV
	gHhjL0Szp9mq5v+bgHFrVvq4opC3F2Ah1K0G7rdvl4Rip9a1xd+Hd7EEWiIsZ+r79WeMVoFJjyO
	hb
X-Received: by 2002:a05:7300:ce86:b0:386:119b:731c with SMTP id 5a478bee46e88-389bc566d15mr2941679eec.35.1796823568402;
        Wed, 09 Dec 2026 05:39:28 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm19051573eec.3.2026.12.09.05.39.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:39:28 -0800 (PST)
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
Subject: [PATCH v3 4/6] ASoC: fsl_micfil: Simplify probe error handling
Date: Wed,  9 Dec 2026 20:38:49 +0700
Message-Id: <20261209133851.1244-5-phucduc.bui@gmail.com>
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


