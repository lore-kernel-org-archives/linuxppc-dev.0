Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F2A4606A321
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 11:44:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jY0TkjDM
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjgHK3Wnnz3bTj;
	Mon, 07 Dec 2026 22:44:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::62b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796643853;
	cv=none; b=hToHYy5yZ9ocqNzqlBUZ7LpegMJz3undLUozaZMg8bgHCQrluafQuqEp5kuQJZkupVfosgCdeyHDTs0t1INYA8LT7YND59xoVh7Zq5YAvh2tD2InC0bcRDHdJttM4vgohsdo5BWVA0Dj6VMXr9Jqn06xpUH09nshR1nxBGybWrpNGt5MEaqyTH8ss4PZCIayo2Fxy/bovlLMl927XnxqW0opWvOUnNy6tEb1xlAfXH0pj2cBS0gRlODemYm/DfHM1wIzrUtA9nTzzwJzSles0+wtUL0g1zSLEQ7FYnANP03tQzwZbwnV+MNc0+79WbrkfRhJcmfY/ABMCrU28dGWTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796643853; c=relaxed/relaxed;
	bh=5V+MPeFo5O3bjOKAd7fteOO236iVYMZE+qeTVPoZ4bs=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=CgrlHQyHYs62/LbaBYbwsKdXD0AbLx2H2BvIWlgO5/AI55sd64AEleF3TekbyK+4LHpqIYNglwqazmm4YKosDq09lrhkapFxkYFnFHy4mc5mibNNzm+t0WlWJw6etIygX+VVg1ny2jGU36R46tZQaKU4/lNlQ/fPEb4v+GtqJkwEeW5bB2/Ot48cpaT6L0dC0dlgbnQcwEEKu+yuROfd12VHq4RQpa4Eatbsj96zGSAy2MY0bLgFlM1jvSnu5LCF7QpsVGGzyK1QfIBMc9g7yj7QRgjLamM3d9tb0IiZJSZWZwIlJ0Qxk5/Gp26EFbPxNw48x84h3SObB9obDitFyw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jY0TkjDM; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::62b; helo=mail-pl1-x62b.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jY0TkjDM;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::62b; helo=mail-pl1-x62b.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x62b.google.com (mail-pl1-x62b.google.com [IPv6:2607:f8b0:4864:20::62b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjgHJ6HtYz2yLY
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 22:44:12 +1100 (AEDT)
Received: by mail-pl1-x62b.google.com with SMTP id d9443c01a7336-2f046b0adc0so21340825ad.1
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 03:44:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643851; x=1797248651; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5V+MPeFo5O3bjOKAd7fteOO236iVYMZE+qeTVPoZ4bs=;
        b=jY0TkjDM3yI2XyHjjgei/B2LgC6K5hQQTnO6qSziJP95W4Yic0rz69J7G+aeI4jfdS
         LQ4OlfEewCxRrUta9DSamgZxnxxgBEanW2wZgbW5qEyzUwR8KCJjHu9VA5qAmtNHg0ey
         qkic7BXSLbhe8myS3VQMKPScWL091w6cJu+6VFkcZ3m4ntI3EgUOhuQLxoEzzqHWvhlr
         ByJIrtrpNbepBG8l8aDZ+IXSmvQ4bku965s9bhBTM3lNs0WidIRJqcVgHZqI6CwRt/N5
         LnodBpiCug1LjCV5tmwxsdMeu26o6MEKamgsb1xYDZHNfhBv+fTQQAk4RpRoxLTCFLLR
         hLXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643851; x=1797248651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5V+MPeFo5O3bjOKAd7fteOO236iVYMZE+qeTVPoZ4bs=;
        b=oSPMHbUADWwwr/tQ4iCZ8Y4Iyr7ynYghivnOMFCr5bxsbpFKuMXVX3lpHW81v9wCYy
         Me6hwHJ7YQjvcN3MNoFGI5a70qRziLyYtbna0vxww/uNOuOATmVDltdGYUK66M/DEAgh
         y/vPl4izjPnbtmIN5AHYskmZcK9hW0gFhGB3FoaQhaJo9nWhHRi/Q6jMImYAwuQYFBc+
         GbD4siXRgR9WdE9GkaPSSzZKYlX/7aNA5jpq2nKD1jwo1kzW9A2H9lIZ/B7IZatvBfZd
         OfCcZo3xM1BG8BGlCPve+nE8c6QGccJIg7rlVs1LOqSlwEJtj+TYfFDsFwNvSRQqrdJ+
         0Nxw==
X-Forwarded-Encrypted: i=1; AL+hErH/QUbMysBJGAHKJSknL/hHk6R1lspT/O+RVq4f66+oeT+nb5ZazH+6+wfw/lTwLgxduXSQEq2clCrNPHM=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uH4EkVoHJEK79/CCYlVjqYLJQltx20KkwgSkgO15bFIs4l2qwXX
	nEHXJSMPLSw27HEe0v/qCG5dUiiC5+MWiO1OdqEaXD0gki8aGWfCmFBZ
X-Gm-Gg: AZFdTZdpzgraqkuvw2rH2hVYBE74BDinQMSGfe320/IROnXwjkUFikjqC844cdJyX0w
	WGLXzPStw1PXWrxGjVxvFCbvX4W87dxJ4rl+d29AHzVBV6UWFUEFvCMxQYEluIY5nL8ItgqzM9R
	6q+EyPE1aTpWQ3v1kH9YcowKb2rwzCcJ6pfnT0T27dz410W2seCsVj6R5G/GXeD7lk+bz2XPFHC
	Re8DLKnkAoMhDTGLiWGEiK4k7H1KTKhBaQhg43YLO4m6Kis2cFw/+I0nJS31xx+54YwfFoANTkP
	XrxcC+o5f/LKlc/R0nwA5Mkz4gjsHKU91ARe0WBpMCpf/xSWmHVqgZYFfSa0JomBen+f5xs/v5s
	xzFntDPPH7NkeGV2foaBQcCIQ6IutzOIGUuM19NbpBe8Mj7qwfuXIG47ZDuGH/E8Jojzn2bzQUc
	ztWhsMaSswALVxurVnQJ3LQHONkq87NP3Ar9OsyZKpQig4OlK/gMLdffPjhQD2LWg918lu8XQPb
	b0ppnacHkEo3fXIF425PX/fVm8/ghi6Y9MngT3R5QtlAYAaAWEAWJ8zqwuMkJXHtNJ5AwgkXHwB
	Qpuale7ORLV85dAQbed+Fj2uO0LjFQa4YxO46ZpGAe2QQJ3egUc7qBGlb4asMkIL5aFOTmIBZZC
	q6PHPi7d2ieYQcppEekkJRRJauoHhkBoWDgZbQwdAOmukBKFhDe0jtXLHkNyaj0HvbQ==
X-Received: by 2002:a17:902:ebc2:b0:2dd:ad73:5b68 with SMTP id d9443c01a7336-2f1ba16ba1amr90243895ad.24.1796643850816;
        Mon, 07 Dec 2026 03:44:10 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da61sm48522865ad.1.2026.12.07.03.44.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:44:10 -0800 (PST)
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
Subject: [PATCH 1/2] ASoC: fsl_mqs: Use dev_err_probe() for clock errors
Date: Mon,  7 Dec 2026 18:43:52 +0700
Message-ID: <20261207114353.491662-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207114353.491662-1-phucduc.bui@gmail.com>
References: <20261207114353.491662-1-phucduc.bui@gmail.com>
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

Use dev_err_probe() when getting clocks to avoid unnecessary
error messages on -EPROBE_DEFER.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/fsl/fsl_mqs.c | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/sound/soc/fsl/fsl_mqs.c b/sound/soc/fsl/fsl_mqs.c
index b171120952aa..d916abfa246a 100644
--- a/sound/soc/fsl/fsl_mqs.c
+++ b/sound/soc/fsl/fsl_mqs.c
@@ -292,19 +292,15 @@ static int fsl_mqs_probe(struct platform_device *pdev)
 		}
 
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


