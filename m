Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A96C3606A32F
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 11:11:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nIfBovul
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkGWS2Mjxz2yXj;
	Tue, 08 Dec 2026 22:11:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::636"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796728308;
	cv=none; b=TQPQl3tDKq8JtgUro2Fde4k3cABdhBT1Clpd4KOiavxg8/5DuX0mQTotl34dJZggwUZlh6qscferuyyUMw/en7mJjuoVuVoVIktWrPWtzSljB1b59pgV6sMx8v6hwoR8khrJjjByep6sDnRN9lRbWKxu3MTi9VgusD9jPhFOgVKAX00fLmpHekVAcHmI6WJqcCYtL79D/Q75Qkk2R8LEDybwB1dGe+HkASZGzrK+gQV0u7lzH2CXrLMoNnkoQ/7udeAdfQ75GYCjF3hf6mkxDhAkxmkWpTg83eJBDyzeKBoHrPl1Mi5rmAtc1FHfKt0/eSAWEmFiWLNrEMMLdVN58g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796728308; c=relaxed/relaxed;
	bh=SN/6yLDjAyOoRElmZJi0DaV5zb/bis93aa/vzxqstWU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=IS9kQP4fjFRRV58+buIAY9bo1pkz3OVb3WTB7f6bEEgDBKIe9Aw/9Dfjd1Gs5CUiBh9L+EJgIlBKFXT+QDB/ZtWcBsT/wBX5l1bGRT5ns6gwdk9K/CqyI1HfVijJ5tizcipRn8kh3VTOldp8ObdWts6IEHhb6euQo34efDrCnoJvuQRqden8RRicjvBX4llhSye0RRh6nUA/kpT8v9maOvydGqBVhVQhEKfwY+Nxv+flndxsgtNaO4nB62/bnAkEtp+O1bzts82w7r2esar2rdWSDLx9lucfSqOHpGT0B0YOGky02zbUOVbsC5wqMUn2oXCwpXpfG7ext0jSqdfGUQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nIfBovul; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::636; helo=mail-pl1-x636.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nIfBovul;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::636; helo=mail-pl1-x636.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x636.google.com (mail-pl1-x636.google.com [IPv6:2607:f8b0:4864:20::636])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkGWR54kZz2xSF
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 22:11:47 +1100 (AEDT)
Received: by mail-pl1-x636.google.com with SMTP id d9443c01a7336-2f0458cc9easo44465665ad.3
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 03:11:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728305; x=1797333105; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SN/6yLDjAyOoRElmZJi0DaV5zb/bis93aa/vzxqstWU=;
        b=nIfBovulo+V09sWov0G8fhVTYKL0cVh2egM0dltCHNckOz/06JZpguNk3o+L/+0tg5
         Ena53/hjuP/5OYn+RJ0jygnkZEDeBGMsfsvsvcjMPSgX3Wrat1R/mkP6B+fKgofyFqpZ
         p9ypBo+hp17h5BQkGmfIB0YeScEbStovXwecAzAMqYdoHaYpHOjLsHOUC3DttI4H1xSx
         QkP0nWlwNaWS3AoSwobJPyL8q/ORBEV1J2HO4OiOy/e/KFQLuo9KFEObV5HXnBKh6K+M
         IfMIsE90qnd3wfpP3UUy7cIUpAHFDSCgXx+U0iIf1W7hdwd4bviJNau9MYqayU9kWSoA
         Stmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728305; x=1797333105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SN/6yLDjAyOoRElmZJi0DaV5zb/bis93aa/vzxqstWU=;
        b=J/sV6bV9aATHza2RzKa8ZxrBOH/L00IxyKTuYs2U3vgVbvYwpnuwKOEM0ZfyUf6NQP
         x6qNvNBRegTlWczI7XZJRuuZvPJbVUFQGtvp6ciOTeQaq6t55K2XB3+Onr75QTnXUS7G
         HypkrJmyncq8OsZSNaaS0WgpxPp1bR2fN3cUAipsQ6WbihZglJ1o1aSE3I+g4JzAjfrS
         bMOtugirG544drHgLbwRDagq/zl//DEa5aD+TjJT2pdbaExWVaXL4ttE3u2p0ZAQli7y
         Ku8OETR0yZR3a6Nt4471Tioty8j4eMVm5ezKKorBRTd2I24C2NdmfOOSaWJoX3vXVge4
         oIQw==
X-Forwarded-Encrypted: i=1; AL+hErH/htcR5G/nxzDeuBXbUDgNJlShjtzcbZtYh2t1II2DJyHQpnhFwXO1GCcv4SJsEMa3XfwsB33EH3ECoA0=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHmDCQceHTSrYe6kna50tpeqcrRtU20/UgfJZ+SbQX3GWlyBg4r
	A/5PZmDhPJyjF3Fa/N9x8pSFXysk6H+YCmmgQ8g0s3YwlG7h80JhYLAZ
X-Gm-Gg: AZFdTZciMJOrnM5/lLpTWWK1v4Bz0DmqocqRlRR5tf9GfyZddWaArmyFH3iYCl1zFL+
	LHyrRrwgfiySdQyH4r+Yv56KGoL7haOED7/TllfreOmhb0xKH9Pp8QQ1Has2vypS0YJEm3W5MZ2
	efnLdUWRZLeg3mEQnvusDD4ssoOibNm7KWbWqs8ALKJTQ2+A8AVbQhXz6zGFQ4IG7PqE03P724v
	dLz5BaWnfnpARUZoFFkm7HBL/hJXFbhjPC3p0wQcxRMM742AYPYMih6AS4iiucxKv7o1r4SV5xz
	fMrTAsqe8R4oKPCkGWFl3natc1hTWQg1UGAykpFtdP11hukt3usRGtbiZcikDyLH9CQ/qidxJZO
	KIvnTGoNuJugEVeAnVxZruJ4bTuD2Za+fV2e+tTrHmYoKyGOOeiCDbqDQH/AaQE8ZrcPBwnufB/
	tPW7DIXS7ZGbgV7WvOnrNY0CU/7wlKYUEWvLMOtAqpIK5rvBEQf/nfccMqDVJyWGTLCYIujFimL
	pdDwXQycm2JBXBIH9goqk6uVwl6txMPQslaDvN/8gfKvLdM1v5+BuI12SHU+kEozDMy174/oAEZ
	8Cbc9r1ONd3DEVP0bKaVUkYolTfd4HslrTfLRywkLmBl6gItiyhxQnpLE7U7tgzN6RZbqkGtBIA
	I2tGQwsm/Ls/3KaVnPG5kUSq2jc+kkzuOOrECO0MR56/LA6jsdV48PcZz2lBfe0wYcw==
X-Received: by 2002:a17:90b:5866:b0:3b0:9deb:d994 with SMTP id 98e67ed59e1d1-3b5e06887b3mr11627750a91.64.1796728305256;
        Tue, 08 Dec 2026 03:11:45 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e0daf71c7asm4237726b3a.47.2026.12.08.03.11.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:11:44 -0800 (PST)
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
	Chancel Liu <chancel.liu@gmail.com>,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 1/2] ASoC: fsl_mqs: Use dev_err_probe() for initialization errors
Date: Tue,  8 Dec 2026 18:11:20 +0700
Message-ID: <20261208111121.58855-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208111121.58855-1-phucduc.bui@gmail.com>
References: <20261208111121.58855-1-phucduc.bui@gmail.com>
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

Use dev_err_probe() for initialization errors to avoid
unnecessary error messages on -EPROBE_DEFER.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/fsl/fsl_mqs.c | 31 ++++++++++++-------------------
 1 file changed, 12 insertions(+), 19 deletions(-)

diff --git a/sound/soc/fsl/fsl_mqs.c b/sound/soc/fsl/fsl_mqs.c
index b171120952aa..d1a91b6f217a 100644
--- a/sound/soc/fsl/fsl_mqs.c
+++ b/sound/soc/fsl/fsl_mqs.c
@@ -262,10 +262,9 @@ static int fsl_mqs_probe(struct platform_device *pdev)
 
 		mqs_priv->regmap = syscon_node_to_regmap(gpr_np);
 		of_node_put(gpr_np);
-		if (IS_ERR(mqs_priv->regmap)) {
-			dev_err(&pdev->dev, "failed to get gpr regmap\n");
-			return PTR_ERR(mqs_priv->regmap);
-		}
+		if (IS_ERR(mqs_priv->regmap))
+			return dev_err_probe(&pdev->dev, PTR_ERR(mqs_priv->regmap),
+					     "failed to get gpr regmap\n");
 	} else if (mqs_priv->soc->type == TYPE_REG_SM) {
 		mqs_priv->regmap = devm_regmap_init(&pdev->dev,
 						    NULL,
@@ -285,26 +284,20 @@ static int fsl_mqs_probe(struct platform_device *pdev)
 							     "core",
 							     regs,
 							     &fsl_mqs_regmap_config);
-		if (IS_ERR(mqs_priv->regmap)) {
-			dev_err(&pdev->dev, "failed to init regmap: %ld\n",
-				PTR_ERR(mqs_priv->regmap));
-			return PTR_ERR(mqs_priv->regmap);
-		}
+		if (IS_ERR(mqs_priv->regmap))
+			return dev_err_probe(&pdev->dev, PTR_ERR(mqs_priv->regmap),
+					     "failed to init regmap\n");
 
 		mqs_priv->ipg = devm_clk_get(&pdev->dev, "core");
-		if (IS_ERR(mqs_priv->ipg)) {
-			dev_err(&pdev->dev, "failed to get the clock: %ld\n",
-				PTR_ERR(mqs_priv->ipg));
-			return PTR_ERR(mqs_priv->ipg);
-		}
+		if (IS_ERR(mqs_priv->ipg))
+			return dev_err_probe(&pdev->dev, PTR_ERR(mqs_priv->ipg),
+					     "failed to get the core clock\n");
 	}
 
 	mqs_priv->mclk = devm_clk_get(&pdev->dev, "mclk");
-	if (IS_ERR(mqs_priv->mclk)) {
-		dev_err(&pdev->dev, "failed to get the clock: %ld\n",
-			PTR_ERR(mqs_priv->mclk));
-		return PTR_ERR(mqs_priv->mclk);
-	}
+	if (IS_ERR(mqs_priv->mclk))
+		return dev_err_probe(&pdev->dev, PTR_ERR(mqs_priv->mclk),
+				     "failed to get the mclk clock\n");
 
 	dev_set_drvdata(&pdev->dev, mqs_priv);
 	pm_runtime_enable(&pdev->dev);
-- 
2.43.0


