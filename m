Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2CA3606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 11:11:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n/aa6QBf
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkGWX3Hxlz2yR1;
	Tue, 08 Dec 2026 22:11:52 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::430"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796728312;
	cv=none; b=lkG73gwIPAb5FqJyyxL0i1nS3jY/VB7SqWBOadjkWx0KVOs+2zpjcUp9juypsZMIYayhIdpNvxy3hlxrD0kYBljftp7jn3jbyZR1nC9G9NZKy4KChC2TV0luyRHrtqcjX5PynevGqz490x3UvI3dQywt+tRnoOfdJG7UVPZcBQPpKNsMj9lgZtREXsjij5W9a0FMpHDPaDJ4ui+WtijZfdZuslndrdjVDMJ7hc5CBIAj6iu7xgC51m430+9+VGtJyyNj7gmbN29F8fGwpSLJrdeslsXSp6k/nXEmahAnDYYpF1Za4eRgI+fUM0UFGn49PnXkZi1r4xHZMWnfvTHAeg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796728312; c=relaxed/relaxed;
	bh=LjKJ95bqd7k+sKEhHaz+DFshyPpkY7liQKWEOpkPy4g=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=lfVx95l5+vOlBpXwoTwjNN+6kksn1q8lcTgCpt25OeJHngOtd6iLXqCb29QFY5/4djkXvI1Lf4Rr/n9ugcIhkxDsO/B1uQQdnTsb+C8WT+X9Q+aACTsFCXM30bxmvib3ts10xYFQQ5uLcRr81RuhJ7Fi6LwbqlUkuRwj7yA0mUXlNDhSMlS7IfCUaROP71micZwy9UWAD3/0VWl3zK9X6lT2hDqB4EzMWpfRFwp3u1A8ip7L52Ke77oFRH/UzmYd9R06vdmn8CkhJlsxMGVUbs58miSd3i2sG4vGr4X0sdSC6PKg56jdXHs3NScZ9K+Nko8BpsQ4yipw/I62fOHPDQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n/aa6QBf; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::430; helo=mail-pf1-x430.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n/aa6QBf;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::430; helo=mail-pf1-x430.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x430.google.com (mail-pf1-x430.google.com [IPv6:2607:f8b0:4864:20::430])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkGWW50HLz2xqL
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 22:11:51 +1100 (AEDT)
Received: by mail-pf1-x430.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so1893230b3a.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 03:11:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728310; x=1797333110; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LjKJ95bqd7k+sKEhHaz+DFshyPpkY7liQKWEOpkPy4g=;
        b=n/aa6QBfdIv7Lln3+442sj6BDgkbZTzVFkvKASVWmSUlt5bMzAlJ0Kb6WlJ0ogYjfo
         i/H7RV8j9khXVaHt5XKv+zzLR3fTQfxTnf65SyZXzADH1/GEI1Pqq+PgrLNY7Zdle/o/
         +O5YPBSQTGYsxKbwD8D67osNdYMQ71oL86BUnYLWWAB6O+EE8rp8lK/jJafxvqWJ/jKb
         iklchTAToesXcWUPBRg3Nij2MtMC9k6jVLXae8XbkNzi2qTzgbTF8N6WPKiOvNjDexs/
         JXtaYrYJkzXpcK6qoO0IXNVngQN/Kr3ycJTTehDJCRqOZ86u0SAAQg6uMZs6XMKV4JI5
         qWhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728310; x=1797333110;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LjKJ95bqd7k+sKEhHaz+DFshyPpkY7liQKWEOpkPy4g=;
        b=pHcnXfAy6eOoEQZ9B5A50sQ1khLxDKeiO55C0t1vCFWBW25TYIXGCbnenf4BACZCnQ
         PaPNZa8Oxmus6D/5MN43PazhKvegljeznBL9/Ur1nxzk45nxm1JY5X4EHc80Om4A6jng
         Xdgpflnlod5soZgruShW8O8ewf8lidu3ronLxV8OBmnXRwUwg1YB0sRPRXL2SxnV7kxQ
         amtKGa8ZxJD8Bwqm5cWcgsXodX5QdS8XKueIhqCrk6QpoEFDiEgJW62X/m7LqRze0rYL
         teuhfQgK9zYGaAONe4wx990m6x7Os5cHH7v/0V5EO4zgxVB2dGV7WvVZUyyd4rlXlFtM
         qX0w==
X-Forwarded-Encrypted: i=1; AL+hErHKP6u7hjKnPzRWrKxW5XRexV64YmolWURzt8NVU/UPcrNwKfl7wkr2U8DLxZaqJVeSl1dySF+QV6ROPPU=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uELrCFLcxPsz3VuSkfOsTt5/xQMvEWNQ/WPyLVgWTay8QhLMelm
	bLxd/rpK4smWq8Ghoxh0Fm4ntJMh55m2RaSE4NC2z1jE5/oeQb3GD2OC
X-Gm-Gg: AZFdTZdYQ8dtT8GUOJxlcVMxgBMshF5xJmTy2FVr40VtwPJTBdR5tEnN2WZcF11KzUe
	QaALSLIrdqQ231ppBBkxkPTTJcSeo+MMng6APGc2QsLNZcAm6fTy3zIKssdcUL2JV8VeV7F0DlR
	Txw0xN/GLWOpM6NHJiD2CCzzQbW77R2ovVdnFXSClCkiwSvWBdsaoD6Yq0/62if4M2vLEGUYwLO
	pT/QgbbMMgDxm1n6ChNclFaNMWhoi0TPyesiVnl8I/leerWnGvx0xbh66E5SqAoDxGcbsF7Co+u
	tk6AKH/6EVkPOYDh86dkg/egEq7riEqmXq4ARXgInES5TLuzMHR9e0ecUU7o2jvIg+z0kU8SCtW
	Or1dDEnNYsQVKOxEonowsw7V6eLjQnsHfDxxY4QGELKJmpJteHA3E4PL75RPrzSScs6Xww1FJZG
	EnJmbeNpMGBQv+PqU48Gwj2D21pTnAYqBROUlgoFEJ2/EdtzXAna4I35FLzfika+aAWrK73SCXK
	h1pTsR+5i9DDAQiWSQAK8khgZG6qDt7CYpQ4x03NHflKqsZZsyMRLLlLgPXwV2EFY/MxwaakDVG
	3wyh9EBFXvd1+vbyNKgJ7Zlo2hT4pp+gHywyxNmuRRHsE9ixcLV0/C+LOMj5V6oufPOmxyOykhs
	E+3WArEkhsey65K1sUZdfFUoXMdEXh+Z/BOgJ3eajoO7wKpi5RDMUwJPm9pQNA/n9pg==
X-Received: by 2002:a17:90b:2812:b0:3b4:e3e:647 with SMTP id 98e67ed59e1d1-3b5e047e6d0mr12313317a91.0.1796728309636;
        Tue, 08 Dec 2026 03:11:49 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e0daf71c7asm4237726b3a.47.2026.12.08.03.11.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:11:49 -0800 (PST)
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
Subject: [PATCH v2 2/2] ASoC: fsl_mqs: Use devm_pm_runtime_enable()
Date: Tue,  8 Dec 2026 18:11:21 +0700
Message-ID: <20261208111121.58855-3-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() to handle runtime PM cleanup
automatically and remove the redundant remove callback.

Reviewed-by: Chancel Liu <chancel.liu@gmail.com>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/fsl/fsl_mqs.c | 21 ++++-----------------
 1 file changed, 4 insertions(+), 17 deletions(-)

diff --git a/sound/soc/fsl/fsl_mqs.c b/sound/soc/fsl/fsl_mqs.c
index d1a91b6f217a..cae27ad7405f 100644
--- a/sound/soc/fsl/fsl_mqs.c
+++ b/sound/soc/fsl/fsl_mqs.c
@@ -300,24 +300,12 @@ static int fsl_mqs_probe(struct platform_device *pdev)
 				     "failed to get the mclk clock\n");
 
 	dev_set_drvdata(&pdev->dev, mqs_priv);
-	pm_runtime_enable(&pdev->dev);
-
-	ret = devm_snd_soc_register_component(&pdev->dev, &soc_codec_fsl_mqs,
-			&fsl_mqs_dai, 1);
+	ret = devm_pm_runtime_enable(&pdev->dev);
 	if (ret)
-		goto err_pm_disable;
+		return ret;
 
-	return 0;
-
-err_pm_disable:
-	pm_runtime_disable(&pdev->dev);
-
-	return ret;
-}
-
-static void fsl_mqs_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return devm_snd_soc_register_component(&pdev->dev, &soc_codec_fsl_mqs,
+					       &fsl_mqs_dai, 1);
 }
 
 static int fsl_mqs_runtime_resume(struct device *dev)
@@ -467,7 +455,6 @@ MODULE_DEVICE_TABLE(of, fsl_mqs_dt_ids);
 
 static struct platform_driver fsl_mqs_driver = {
 	.probe		= fsl_mqs_probe,
-	.remove		= fsl_mqs_remove,
 	.driver		= {
 		.name	= "fsl-mqs",
 		.of_match_table = fsl_mqs_dt_ids,
-- 
2.43.0


