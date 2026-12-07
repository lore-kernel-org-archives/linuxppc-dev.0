Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A9C2606A326
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 11:42:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ri/2Jc0D
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjgF43hvmz2xjN;
	Mon, 07 Dec 2026 22:42:16 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::62d"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796643736;
	cv=none; b=D7xLaLfsZlhb2/5QHgcYg3Pgb2V/6VmI5XhqJow92ZZW9YNgZvgsCD1l7j5xJXbTFGpMREG6UPa01S2myOQhW9Ii1OAH/epgiftjNlvenZkBaQLel1wFTyp0jyTZ8rq4j+XFlSCmRMB+UmS02gUukm5pYvTd20h2D7UZoKrQv4+SRJiULWTs94HfhvgYk/Hqit8O+g8dJUzLkvhqj4CbWpXuwjmjjNyT1xzsC+JpyHoGKGiCejJE2xT5UbBxqoKJxzuC6VLbSL6LwyI4KUisETZ2NOz3ALv5xDBQt5aX4zfjTptehV/L7iICokhTooe+4rmepgNTew5BAia6GtaCqw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796643736; c=relaxed/relaxed;
	bh=BiqkYg5Foj2v66zIKtE7tWIdfMgQUTQuoXStEze0q48=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=U6pmHxoB3svrzFm0p1nu44nWsMNYyiEZCm5cqOZ7VCGfzLiDdV5fcg3CpjsVCx4sPVC2d6OEpcaTGj+P/FY7HAG7POFsmK72Pj8KN8PTEYDllbM0mvZFGc6Ysj+0XeUmg1CLB7sl12PR9rhoELRlfW0OqurJrElZLSujQsuZtXBWibI55jaZ2gUksl+LygSiMqOoA8Ozu7Sq+RTeK2SXAc1woerj6AFTAnSGuhBh+Yf2nvKbLISWLkODB3bcGDuY+ATn7Kk9iNg1UvTgjH/vvCqUY7kumI0NLNtHIWR9Qfy9DTz3h+LWbriqcFEqHhvFmAXk7qcebaQMdK4X2eiORg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ri/2Jc0D; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::62d; helo=mail-pl1-x62d.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ri/2Jc0D;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::62d; helo=mail-pl1-x62d.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x62d.google.com (mail-pl1-x62d.google.com [IPv6:2607:f8b0:4864:20::62d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjgF368vYz2xNC
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 22:42:15 +1100 (AEDT)
Received: by mail-pl1-x62d.google.com with SMTP id d9443c01a7336-2f048476ab9so25784685ad.0
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 03:42:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643734; x=1797248534; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BiqkYg5Foj2v66zIKtE7tWIdfMgQUTQuoXStEze0q48=;
        b=Ri/2Jc0Di3Ga0+mqNiJY/dCTdFPlhP3zzR4CuIsabuitm+qeItOVisO283d7YBIlPq
         9OLFxYVXfrgHlD5WwTmDD5Leq9YZN551QqLS2s4f1TxP3uyHOfb6ZIrH+L0qz0QAcMdd
         K2QWoGkM1pm7jSxNF3+dxSGXqkEMlakux9VMGnrNtICPNyUBfl36tX8tB4vc0Ft6BLV0
         tkolGZa0+TPQBP6dzPX4hxnn4Q3wzoJvbkQTsk3jGQo9xpH5NbgyDAKc28p8RCEMAGEt
         A9X9IN4HILb7D9IIgONiEqjuZE7OV0ezqg6vDZqCpTMNG+NXlzh9RUF6wCE7438QADpk
         1GAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643734; x=1797248534;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BiqkYg5Foj2v66zIKtE7tWIdfMgQUTQuoXStEze0q48=;
        b=1ZP7dtzW2BSw1x1+i5xbT+emN4dsbj2vf3ma+ssMBwzk5Mn6gROqpe64cgU/E0CmWk
         p9gaVIhnbBr8dl9Fkk9T/vWq1CO/3hHWiuxAvqTgwzbOEKRYfhiE9YtePG6DuFS1d9p2
         tBssO81HjBvf3cJNQ+ouEwMy5jwGdzu0nIQfCuN2cMbjaBNoKORx2eH8fS5DG0j4QCoh
         9ceHOJs8LQi/YWZ8JxZgDuf0bnbuO6vJTW+Tf66ZoksZu2aHyUFOO7c8pIFEjV8kpHM5
         NeV1ZpGhLT0gNettL9OR8vmYoYwlXgDKY6/dz5eX+TtaHyX8/24nbZyHdSjUQsjmbpoG
         mIaw==
X-Forwarded-Encrypted: i=1; AL+hErFfyWEaeHOO7qJyfXTcke4rOVryKVo/q/dIoQLOm31OdMDcpVraLJMTj7Yjdy23h9QGdha4FxDiwfqnxmM=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEOVkZGpbW9ceKefbSN86x854h3YehCwIBxdrD0tJxrpypIlyhS
	aHfozudu5h3lEfkyc1AygxgkZrJtBlvoIolqRu+bOe1L/d95npHp6Ku1
X-Gm-Gg: AZFdTZdLfuZ1Tbx7TNfV6UCsXJoWJY2pxG4q+rsNQXpwuWd3ppwASOwq6GkdHN3o/WT
	xsEtvGCSSgvhTLum0F4wUKJEZNF1d6uuz/92/Bc1lCTaa16a4ChZuD/INIedspQyumwIZRgq577
	l6ASF1P98zt30i/o5HkK/z8lLcTESEx6iep/Xq2Jao8c6olG0ZBhwd/Z0C/OQuGNdxZnoza6v7L
	Q/CGH6lchgTQ01Ivu4pCfWfkPs8WntzRhE1DTWm28wJ1Y31Ed06GczoLzQDFyu5Kr9PCKj2U9id
	eVP8hCzNDaIhE5DDopIuSLLGD8DePAU+jhNom+O28imVjOwO6VwWVUvWV3nMeZaG+wBZ5CmKoEh
	5oux+oc0lvmEnuL3MCBO/dQXxZfvlKn8BH70eVVd+ZagIT6sfOvisWXi22U6tiUO6j+xRQPd9C9
	XGZXUhU2qfbitx+R9FOE8Kyul3HJHkBPAvgC29N3fogKKpglqkHjHDQUxv+wsMcqmhvRm3EJ0so
	ebq/YkwVbVvA9Sl5DOUjz4jQJ/plu4hSAZICKYvsSNUtqSL4Sc9q/7cVGdwnCKthX/OJU1R5WiE
	GaBJC3dnCn4Im9F1fip2SxbFsuDTiWP7fDybll9STKEIlIWDnAmW9jrvu0yy9+Ko7IOa1HboODP
	l+4+hGAV9B4KTt0x7RDxBydFacHdYFS5MEYTbP7z5YYgD
X-Received: by 2002:a17:903:3c70:b0:2f0:4df4:8985 with SMTP id d9443c01a7336-2f1ba1d99e4mr101953695ad.42.1796643733682;
        Mon, 07 Dec 2026 03:42:13 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da61sm48491605ad.1.2026.12.07.03.42.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:42:13 -0800 (PST)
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
Subject: [PATCH 2/6] ASoC: fsl_micfil: Fix clock leak on probe error path
Date: Mon,  7 Dec 2026 18:41:39 +0700
Message-ID: <20261207114143.491580-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207114143.491580-1-phucduc.bui@gmail.com>
References: <20261207114143.491580-1-phucduc.bui@gmail.com>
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

Fixes: 17955aba7877 ("ASoC: fsl_micfil: Fix error handler with pm_runtime_enable")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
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


