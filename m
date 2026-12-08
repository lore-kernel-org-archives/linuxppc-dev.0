Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9351606A682
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 11:12:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HxanL2jc
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkGXW6zwqz2yfR;
	Tue, 08 Dec 2026 22:12:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::102f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796728363;
	cv=none; b=mCfEQNSXUqT+ES9aplAwVEOnzwVNjIsMBDrEQBTUia5eCkyDyG7rQG7pk5iGCrQYurUiPGQ7Em3NszwkaqAP0FwJCbjx8OdC8Hu1VKWd63/uyC4+v9YHgeMM/cGwppO33ymfJdC+XR4E8jUluPWZTpeD8PKJa9jnrZEZqLhXXhnLTE9YiNBisJoQD6D4WQECLmv3Tgx4xnzt5Dj7vT2JAvyTcDr4rrtneMz9KIv/e9dli3Va2yidyVJ7I7fKzGWMDsJGs2hHH5gyB3AU28Ziovyod5BugGre0cbrNjJqdyBtGPQeSwJ6Yi4oSU6L3OiZoFh161q58VpbAjijBQn1VQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796728363; c=relaxed/relaxed;
	bh=v3TrNpbXPobUyxjoBapN3wLYqEBNB14OB+LYIKbxRSA=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=dEercSUtUFgrSqfDAr0dwt4meHAvEfvBWm/ABu3ocDOhSHIrzy/9L3QzrRM4qIjQggR3yShw15t3AyJbbJ/o5u29+mPD9JHIa4YJ40vGTQRDc8JNBImF9lhydu4qxqMUlfv7+Wuj91dVetRwUQNT4CO76L/N1Bn2S5Ek42erM8vIYT+kVcmHtroBClDMpL8UU2Qzw2hSOYhWjsu2w22wCiNruRr+6WeNOXRmPOIF8l3I6c+b/3cB0UzXbvaSLpTb9msCBM3WO0IhdV5BHZBDJJ2U3ZRo7APBN50FDRiZ2rB/hh4XbNkWndiCq/oNev+v5mkv/NQALE/KdOmmUCKU2g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HxanL2jc; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::102f; helo=mail-pj1-x102f.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HxanL2jc;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::102f; helo=mail-pj1-x102f.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x102f.google.com (mail-pj1-x102f.google.com [IPv6:2607:f8b0:4864:20::102f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkGXW2ckZz2ybQ
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 22:12:43 +1100 (AEDT)
Received: by mail-pj1-x102f.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so2707005a91.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 03:12:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728361; x=1797333161; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v3TrNpbXPobUyxjoBapN3wLYqEBNB14OB+LYIKbxRSA=;
        b=HxanL2jc0DFRA9FPMPJUAOYhzFh+xKWcwx8lqw8AqVslx8QJ06rbHVDBjXEQiHa7xl
         fuVsTRBRTQu97YkeFr/82QIZy+Pf4OhoBGqEphccpF+jrj23/G94q1gvVG3w2oUR3KVU
         Y9g8ZYioUP23yp4Q2bOkCrVOOBw5KRxOymvICNAtMVN6ksK3tehEWM4KViNLDPPeaZjP
         aRVwV3TmJsmqqzfktxjfLqzMkXKPYK+Op0AUZAyAk5EIGPEIfdNhIdp/sPvoyB8GMiAT
         2h2JKmgw2IDwrRwm4Hq2IC883OHGwWAAw0DECx35o9E7kkVAUQ9uSjgJyphq5TFHfTNe
         lZ1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728361; x=1797333161;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v3TrNpbXPobUyxjoBapN3wLYqEBNB14OB+LYIKbxRSA=;
        b=rf2SOgLJ/dq0tZ8qQZ3tg1EW9R/33SnaMOoi9h4f6fUoe5y33zZHkiSS7tuqh1mE4h
         koqx8xcWcqN/8dtYDvuR/ZaiTTuet2EQIDWwLp3v954HLHsHDImDozGEWY8Ya77rFzrc
         BBCWJ4cft0KbRrLyMvgHpj0AtrD7JYi4u9RTTlfUWRUghJbt/sZYZKAlY3Sw8VGAoEip
         HGeTZDCOTBTC0A8A7d/MXYyBppkpg2Y+Fu33C/jS2NNLuyf+e7d2f239w793IWhjm/jd
         IQERR0deNBMiLrTWqNyR0MWAe3Uqj39Mnper60oAOewAT7Xapls/h9WqaYiCn01avsIL
         BIyA==
X-Forwarded-Encrypted: i=1; AL+hErFKoPFVxzJPZDv1t5DsMufxE3MxMDh4YLTMSYFOo0Rwq97vFRQYZQVVk644k0pCm0Mhnax/QKIyFL2V3js=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGR8JI8tqYYptW46UW2nHQgCjxKDlrf3SbzHwPsYZSguTwv1wCv
	olpidEsRGgxjOsHu06oSO58HLwTjkEPgXOVIQklI/QVXDNvQf8i9qnOD
X-Gm-Gg: AZFdTZfbAeRxWMF7A8OUA94rtusQPASSTYwEnRzOCnx4YGJQFmBRpeRKrpHbZz/cW07
	N1sWJ/FMhbASZG+M+VmtmbLxz7J3NPvgDma4/AEy5KedOr6+LYHJ9MmSVXif/d6huf5Uu8ltP+i
	yNDrpLc0pZe9Neg/bJ4KmNLgIw4n9Es7yvGofO52low7UnYEgHG5V+9sKQu1Phj9hzfwrXx5bpZ
	/1clyu+QWWtBxgfaGTtGsXRFmDBWEPZvR8nfDCMWaIkg4He74UELNZg+KImNk9/0YYN3ZlFSPlL
	Zf2EWI1Qnt23yx9k6o2IkAy12ZsYkiFrp4JRHEg5tNhWOQ2pIir2KpY7JfWCPvXbbXrJ1kexzo5
	voLqCLExA8qg9BBJ+VhVhirA++Kcq7g9eTIA8yvfcXt7LJ05t7CFqTDNTeF3wdZyCAwr3TpQWcM
	1ovpwSD6vk9XW6vYpKL5YI03fVLu7Ciht15+c7DBG/X7jzvZSu9X2QdXmG6Rei0J0FPu9S9o+cI
	7oHgjtQwKWm27903xtqOJlR7sxr9Iq2bhOWvV0Pno9K+NMGr7BzZukhhif6rsqMUm3+9i3Gk80p
	i9xTnguN3MiHwdN8rAxsIIhJEN5Px5KKhTEAbiCd4XCxP+rXMRpmJBp0lXsEr74j1pXOlkR6lOO
	MAeV6EXFLEh/Ga7vaVBE59AN8ej0quEyJDYjwVWOftbvg
X-Received: by 2002:a17:90b:5906:b0:3a4:adea:50ad with SMTP id 98e67ed59e1d1-3b5e067c3a9mr11573839a91.27.1796728361126;
        Tue, 08 Dec 2026 03:12:41 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd8c7c8sm3845968a91.6.2026.12.08.03.12.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:12:40 -0800 (PST)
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
Subject: [PATCH v2 4/6] ASoC: fsl_micfil: Simplify probe error handling
Date: Tue,  8 Dec 2026 18:12:06 +0700
Message-ID: <20261208111208.58926-5-phucduc.bui@gmail.com>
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


