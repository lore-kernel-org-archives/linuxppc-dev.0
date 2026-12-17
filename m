Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F0A606A322
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 00:11:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RbGEOQOL
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqWRD5q7rz3bWn;
	Thu, 17 Dec 2026 11:11:20 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::62e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797466280;
	cv=none; b=CLx/G9L6ShRq/rbeMeNgKfhpXKWGRxQD6FVv+S0vkmiFXooDyBRfx0yA8WbhnHsEjtmjvlFsk5OyLOPaSxasT0BcCR0U0L5fj9s+wUSjQx7j4M5RxZoY74DYwP+zTuNHAOnlDzDhY3VY4LTHfaSptTP6o6eNnYTOnDgIGtfTnXEbFizcXp+zVD6jOEu7pyioY0ETeYtB8lTvQYfghCzWXdGXWp9ZIBKRSfHGp80mrJ7L3faKeEMdGpW5x/KBWYXbCmlrxZD43FRzQJYDsyXXG7KOwXEvZDBQtBBFsypzCKug5DMQq5mv/4px34oRuVED1rx9D+emYKZxAtnJA7l8Kw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797466280; c=relaxed/relaxed;
	bh=ZdjAa6uGg3P5ZNFmV3QzX3LLCKifcCZ2KYZeXyk/Nwk=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=crM7GLSL8vA0Drf9PNz0OwExwlotok057B9ofBc2tCGgvg6zy1KBnXUFjh1zeYCPPbsqrajn0oNeEhDDaMMXnigcAM6z79gaYIG6adfcAnR5Zw3omVy0tUDbIIRcjhiAXqAbjKas5butssiL7rr6gNH2nw/Wp58IQ518eYdCu9+BF4OiUIG6kDwT9GF55aXSoaSuBn+nd1a//G5l0Nv5ON6Ps7/UvT0uRz8RPqmFiNgbzdo0uAwJUXmT28pJYikStcEnlMHPZYhB+H0qrZzCqZZnXEofSRFg2GQdMj11o5IqhKLpGeJ0bBo0OtCuVQC02/QQM6ZR8wrpXwcynm7h2g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RbGEOQOL; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::62e; helo=mail-pl1-x62e.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RbGEOQOL;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::62e; helo=mail-pl1-x62e.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x62e.google.com (mail-pl1-x62e.google.com [IPv6:2607:f8b0:4864:20::62e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqWRD00yzz3bWX
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 11:11:19 +1100 (AEDT)
Received: by mail-pl1-x62e.google.com with SMTP id d9443c01a7336-2f1d18fbb98so1308785ad.3
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 16:11:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466278; x=1798071078; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZdjAa6uGg3P5ZNFmV3QzX3LLCKifcCZ2KYZeXyk/Nwk=;
        b=RbGEOQOLfTjCud1gfJwzRlU4EojF6emGtE8Z72sAIJXhZhJyV3FlYD2CSo3IBDwjSP
         yTC2WnjWqMJK2rIcQhg8EyuMwb9VtxArG4E05A7/y5shB8Gsg+nZ7d1DFRORmvIFWEwR
         iUTcsuKOhxS4h+YPlpppqLj5jB2qh8O9aGTQNlV1QKOwqZIWt/yvSXCw2/IRXGVlYsX2
         iReJgvk5KMHBPhDu3wMVDRm9RqVZNAgCzVWAuE0jHkdo17hZ/ZKL5IGxRKwhC8zGqjYC
         yMhRRT9zvx5//APTWtWHbueKDr5qqwKp5CyBdckaVef7iMLYlgufd4ssUwFuzFw/6SmO
         j0fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466278; x=1798071078;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZdjAa6uGg3P5ZNFmV3QzX3LLCKifcCZ2KYZeXyk/Nwk=;
        b=QxRI50h5VSQB7QZHflRB5ZgvWK90uAivG88y8fHmazSFfniCGiwKvq+B7YvsNtKEXH
         7bAoKfCNRie6avnGgQnvXaXgstELtBW0nDfHDY5YDAoSu9U8rOaHjw9DugPCLgXshFj2
         UmY9b4peAkyWIN6QZlu+7yNffKjN80mNk/ACoQ5mYoFB2LAy5DYZArw4xQNSS159+6Id
         uAC25zMbwtiyUQNGwiJ3oNi8IKT0m9RK59Gp0f1SNBoPxQ63jlCrluePS3Y7CqC2+Tbq
         0ijeP7CVn2eehWyJqWGjTnCNiiQOFcfoFzczmpGMjj/xGoadw7cH19B2544f/yJ8i16d
         +xCQ==
X-Forwarded-Encrypted: i=1; AL+hErF3Ln1ps6p2cCYnGe6Pgnzf229HRDL5cdl73xEvEKL8cpGxmSdlImEkqW0EHjSvxUL0p4AD604AKVxW/Dg=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEi/t8dfepzAZiUIhrgFxMd8MKT9G0vlLVOL5SuceFRwaE5Epx+
	1dni4jhVs+WfXYf3r+do2+jOeyAqFdplVWahuYv7MgMCLFqQdXFv36JA
X-Gm-Gg: AZFdTZdL30ZCf0NjEfqFUT0fbOW4sBwZCGgSEatufZ7zochdAa3Oa0QftPx//lW5srD
	g4cl2p2lqNnCFBV9Dg4YrSsxcUfa6mR0+WWi9L/tKiqpLSxy8SLIyjeM5O1FBvA9Nq6yXS+xp9f
	JTU+tHQnrGdSn46/JBr1wm76AImD1HXH8o0o409mjLxEQ2/L36Y4KhQ5Wp5Pj0l4ZiKVB2sK9NI
	oSseHf6kU84cISSuha9plLnKFzcYrr3751wDjyHmSarsK8LKuCOTiEsdpP/uN3sxC0PgCwyGSaW
	Kz3/Ihd1BGw55jpUfr8GoNWlCKLbM7smA4VijISJgERDuqkqj4IuWHK67ejpDVGD5tiUmdVFiCn
	YklNcC06PYRO7ZkpQFMAWrVbJfdZVFh9mWh9T8tpVp5zYt8wCNISnHrYztIuU9xJBlpqH26J2sO
	qikjQ0Cw8YYLyTEzU1hcdiM8AvUoJL6Z3ckv9WYFYMEe75QtZYwfrV8ACbXvTSnDIx1rOyAuzbe
	ANGkbk2LoQY4qpRskFBY7rETfhNX4edtDP/u7TxrFMVzo/wm4PSFQO5mnLSbZ7y41N1Hcssj+hk
	LaVnRWfoUwXMm/i/8Ifi+vivwSjkEbeBvUpwFD97t7Z5xn8zVIMLJfGM+ckbLMTCAU3Bx4Ihpe4
	ynPdrEOmNqfRvhyMeuz+6/1MenToqX1ToW+j70GuU0LXqaSVAqAMHZEzWhAH5HID7o3DPGcS05Z
	XeFzYhhVI7VS28XODSRfNonLkYjl0=
X-Received: by 2002:a17:902:f791:b0:2df:991b:4368 with SMTP id d9443c01a7336-2f54902677emr1183585ad.53.1797466277782;
        Wed, 16 Dec 2026 16:11:17 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:cc19:40b8:6400:d405])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f54078ff43sm4516735ad.18.2026.12.16.16.11.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 16:11:17 -0800 (PST)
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
Subject: [PATCH v5 2/4] ASoC: fsl_micfil: Fix clock leak on probe error path
Date: Thu, 17 Dec 2026 07:10:47 +0700
Message-Id: <20261217001049.1309-3-phucduc.bui@gmail.com>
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

With CONFIG_PM=n, the clocks enabled by the manual call to
fsl_micfil_runtime_resume() must be disabled by calling
fsl_micfil_runtime_suspend() manually if probe fails.

However, if registering the PCM or the component fails, the error
path jumps to the wrong label (err_pm_disable) and skip this step.

Jump to err_pm_get_sync instead.

Fixes: 367365051b06 ("ASoC: fsl_micfil: Add fsl_micfil_use_verid function")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v1:
 - Updated the Fixes tags based on Sashiko's review.

 sound/soc/fsl/fsl_micfil.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/soc/fsl/fsl_micfil.c b/sound/soc/fsl/fsl_micfil.c
index 00711900b2c1..976cac4ba383 100644
--- a/sound/soc/fsl/fsl_micfil.c
+++ b/sound/soc/fsl/fsl_micfil.c
@@ -1665,7 +1665,7 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 	ret = devm_snd_dmaengine_pcm_register(&pdev->dev, NULL, 0);
 	if (ret) {
 		dev_err(&pdev->dev, "failed to pcm register\n");
-		goto err_pm_disable;
+		goto err_pm_get_sync;
 	}
 
 	fsl_micfil_dai.capture.formats = micfil->soc->formats;
@@ -1675,7 +1675,7 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 	if (ret) {
 		dev_err(&pdev->dev, "failed to register component %s\n",
 			fsl_micfil_component.name);
-		goto err_pm_disable;
+		goto err_pm_get_sync;
 	}
 
 	return ret;
-- 
2.43.0


