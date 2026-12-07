Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E45CC606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 11:44:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZJrcl6e4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjgHP3zmFz3bYx;
	Mon, 07 Dec 2026 22:44:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::634"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796643857;
	cv=none; b=iugMJABslU+ZI7QO/MZo6uROVWGPqtlc/01SzS8wjMMG3Li+Q4v92zuSG8OOxnPv3y3EhTuUrhylGRoYVzomNrm2/sSQsk8jqaYX5rlStSeykJJa27aMHpSHYXDY40iVPFre3hGQcDWFzYoh++iJ7ir5c8N5tupQGhvICHwuof24JpsoOiwxrPvBcO5Y7XMee1rIQuYyACVvRtF0kUp37gW6dqfDWePOj8Ci1Se/iX1OphFWIzocQvELf+Nls3Hlr7Lb5lcIO6/OYda4GMQWD/belm2WxQVjpF/tyqKdaNHNXByuk4oq276ITn/MCpLZZMIg3NoE7S0ugSDs0LKmkA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796643857; c=relaxed/relaxed;
	bh=aC/nK1kJq61GELNhZcs4yk+BliqND4UXGYkuuJ4R0iU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=UlLJVSxHpFOONtpk9Kjv3aceQDKc7D0Z3OP8Ij0YWdRXR2GXccY02KQV6BpB6VZJFK9HoLuo3e7z1xArwSTUKZ09Wp1qOUrtjCpMmBooWhHQKsL4dIv0FrcvjuFYqlohtzKqmZS9Ot70G3imhgOiUXna7bTgARdRX7Va1GoDNm6eb5koobL8WZwSk8dmGUJwRsQnI9I3geihdnRMAUCXey/m5UQnf8pA0HPGqN2H7ki4s90t+joH04wIkkGff8db+ORypqsYWsC4AWs6ZtDGCMXfzT5M/Hfsgw6EvbXXGglUTPY/c+DjQmTaGiVYfXU0wkxowTPNMxvMBZ5HzVDNig==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZJrcl6e4; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::634; helo=mail-pl1-x634.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZJrcl6e4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::634; helo=mail-pl1-x634.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x634.google.com (mail-pl1-x634.google.com [IPv6:2607:f8b0:4864:20::634])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjgHN6PJHz2yLY
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 22:44:16 +1100 (AEDT)
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f04e3bf46dso28725715ad.2
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 03:44:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643855; x=1797248655; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aC/nK1kJq61GELNhZcs4yk+BliqND4UXGYkuuJ4R0iU=;
        b=ZJrcl6e4sDaEL9j67Lfdu6EIEMOMrPfGOxLOr/vZMxvP7PLDn/01h2pMvni3jVPZbI
         537ayKMmGXVad/wmz4b59/+0gOaFaD5D62uQLUYrml+zdt1EeT2KXzlbAlY65kD1ce3p
         d9bew7wHDqalAC4izHMwoDW+CA8iugpPbbKcCEM1CSgsbsu/2XY0gDYWbynVZ2MaBxKT
         OSt59UjE2umVeGGxdAoQ2MHWmGjdIAJXcxLyrYFR495hyIG2JQijqVL6+wxrGvLq/VkA
         bA8G+LgNDkURiZEkyQyrXCR52J9DhvKCxRWU6dwHMqDcaORmkBUxDvz2gmGLqa8oUJyn
         gYHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643855; x=1797248655;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aC/nK1kJq61GELNhZcs4yk+BliqND4UXGYkuuJ4R0iU=;
        b=aZNXS4MOuhcrfWhn7st7HHDV7GQJPO/RADUAkPawBDOXx+MzadJhNP4Jh/cXhsodIy
         r1ESCtYVaDR2huI4BtTA33PsiXSLPDhCXs9W5qJrWV84nOHdLWRfNACayMn3Shcx4AEL
         wSwJGfL5Hv3wImhfne3Bjkmch3vCcFsvEKRQRb/Iptn2taAklJoHUgsjKmI6qWL0f1Or
         kE1KKfSvEenvYyttSq26VyXvWOiKHJosYj7uS4K784YkbhIOiCI10VK987VOUOHENn1k
         X2tphVPuB43ne2tWOyIF029dcpPfkqsANJ5TCrdRI5H1Xuh5/JKxPLt/fezC+bEtJCZd
         fsOw==
X-Forwarded-Encrypted: i=1; AL+hErHuj5x/y8i5MHdj76etMTGPXv2icDMJDGJq0hgUnb3HHB/MmGZ9nnhCB7/AWr+FZBkC5Y1Gp9dfeWPe8x8=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEVwz6TtlQwUfw0twR4QhoD232D1YtyDqY4ADnjlF38qtB2/5wl
	Qh/bS3kxOE1diYHE4PdwQP5YRPhbjXc4e2befYQQGh3gsMSbQrXTf0ktJls1Og==
X-Gm-Gg: AZFdTZejjGWHxvDgrbHvbkh4FPBTT6E8Q1W9u7pD0PJ+0xeRQiUtcYgyPQtwMJWE8HR
	fqn3rDE2/bHsGgFRIswMwYsng28obqRSEzTiT32JyCT5gIc8RyecjXPZ4yjXcVoPFNwWNGPjZI3
	pr/4++mmN9sfBUOGz4eG1ToNrwz2oVM+ZCHiuTmcOoQlTiLbxc+3MQT9JuYxnLrRzFEOVYZ4Zdn
	x1RKph+ChcFvUZOnJl6RuBE7J4QWNK+0iW7sqd/RxbYnqkRQnSssZXjppT71/8J4B4T+2k9xbAB
	qBPntcQGuLq9vfLwLItYVMABIAkam0fF4HJhUCUkFzWto+08KzwutqylhGv0sRjPRPApryef9wU
	O7n1LR6OaWyaWaFfxuL4uUeBxon117SVuZg4aKxdad4eXf61md+HXcwPX56c9oLvgya82DsIXf2
	w1G9sUM6iPwXDsVhUoO5XRscmDAuz97up1L/h3sX433Fg0VRUN+99AejI43111aYNe+hK5nZZvg
	RbD5pZA8lRlFBJunPqZ4izYjwrwKFGzwLPCXwnZQOtc0otlmn6vmh1/F7+gYVNsNbRFAKBwoSHD
	Ni6MQ8l72wzvONPuZw87IiMQyCVl834Yof5owLI/gtRPXn9RmeODvH+oQdQAbtfYM8VNToD6Xux
	Fzf82ROQ6LiAUMVcr1ujw5RAvDGPoaXlVcIgpSahQrJAl
X-Received: by 2002:a17:90b:4a48:b0:3ac:4291:f569 with SMTP id 98e67ed59e1d1-3b5e053b0bcmr9499845a91.8.1796643854699;
        Mon, 07 Dec 2026 03:44:14 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da61sm48522865ad.1.2026.12.07.03.44.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:44:14 -0800 (PST)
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
Subject: [PATCH 2/2] ASoC: fsl_mqs: Use devm_pm_runtime_enable()
Date: Mon,  7 Dec 2026 18:43:53 +0700
Message-ID: <20261207114353.491662-3-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() to handle runtime PM cleanup
automatically and remove the redundant remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/fsl/fsl_mqs.c | 21 ++++-----------------
 1 file changed, 4 insertions(+), 17 deletions(-)

diff --git a/sound/soc/fsl/fsl_mqs.c b/sound/soc/fsl/fsl_mqs.c
index d916abfa246a..688146cad2dd 100644
--- a/sound/soc/fsl/fsl_mqs.c
+++ b/sound/soc/fsl/fsl_mqs.c
@@ -303,24 +303,12 @@ static int fsl_mqs_probe(struct platform_device *pdev)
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
@@ -470,7 +458,6 @@ MODULE_DEVICE_TABLE(of, fsl_mqs_dt_ids);
 
 static struct platform_driver fsl_mqs_driver = {
 	.probe		= fsl_mqs_probe,
-	.remove		= fsl_mqs_remove,
 	.driver		= {
 		.name	= "fsl-mqs",
 		.of_match_table = fsl_mqs_dt_ids,
-- 
2.43.0


