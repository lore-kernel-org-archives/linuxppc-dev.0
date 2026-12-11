Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07892606A31A
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 11:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qs1DDm58
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jm78V5jLmz30Wh;
	Fri, 11 Dec 2026 22:46:50 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::634"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796989610;
	cv=none; b=gwfCU+zYRvmkrc6AIjK48P+Qg12qWX+Ddx3+7vb9+GMFlRVBBRfCEbXt50E5a6aFd/2/HOwPi53b83LBY3glxtczzlw4K+H0+y/eJQaTyK3C2YY0MfyzZZheYhZMSslMDedh8wuU3fS9e4t8Fk1B7G7edQ7rJVwTWaPNZj8i0npMTg6s3VxxnZBLpRzCqjwR1kyocmljvDXFpBrxnx7FWtEbhnhxyWOl9GBjbZ0oNGxHURikv6Exi4JwT7FEyjFzh/7CPc1wjjh9zxCbQLrpDDavyl6dufgMf3zp75sneRvdbh+l3Ee52Ut82dUD5B+0frKxdYMfoYTCL4kzVkEy4g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796989610; c=relaxed/relaxed;
	bh=ZdjAa6uGg3P5ZNFmV3QzX3LLCKifcCZ2KYZeXyk/Nwk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=RFytf4arSSAD3dnHKqq+r3sHqXcfCroJ/fFsiBGplaMUdP3EzSi0rUIdfOZM0rMm0FpoMX60PK6TG1r3a9WqPaLCxg4/fUF0baPLPrSRsxxG+rppX9jKnrmWda7gNwuYYtSW8vpby79qWCUeYvfdnCklwNJ8waQRBJ62GSR4MkKBZF/4jmmoK/fFaG0GzDDTHETU/i411hmfVhr4m240E1ePXUZH9/NfK0dd946pIpS7Nmr43ST3D03HlMINfvDk0rM2Bfzrula/LVXNaoQiyClWLqmBKhaaNAjPKkAyw7axNGZBzQp3auecIKETxOjVwbctt/fpCLUrG1SBQfpNtw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qs1DDm58; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::634; helo=mail-pl1-x634.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qs1DDm58;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::634; helo=mail-pl1-x634.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x634.google.com (mail-pl1-x634.google.com [IPv6:2607:f8b0:4864:20::634])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jm78V0YZPz30Wd
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 22:46:50 +1100 (AEDT)
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f0213202fdso4733055ad.3
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 03:46:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796989608; x=1797594408; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZdjAa6uGg3P5ZNFmV3QzX3LLCKifcCZ2KYZeXyk/Nwk=;
        b=qs1DDm58hxKjG2mECSyQyl+R9FYbUhB4LAo/EmTRgJ7FfFB7Z2MJY3UisJTwOHg4yo
         erSsDmWFe/FadBoOwjNM4eBbdG76sF7Xqj936geaJumrWFECbYB27dP+XnHjlJyfI4LH
         5vBjbnjoEphV8pdLlYLg5iy61OnlAvKjXJefDLnpUEA1qWhfVrjA9tI1SeW6CRQYN1zV
         Q6JtdFzf0+ayzNUW4uwUNODUxpPWhhZy4ppDCMtF5RmhdSCUNvc0SPDGah/QVSvkMycU
         W4vuUqCV2v4Jz1leXzimxvTOhykO67y57vVBra0L6ULZ6QHBAfK2TjbSMjlqf4ycLoR/
         sd8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989608; x=1797594408;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZdjAa6uGg3P5ZNFmV3QzX3LLCKifcCZ2KYZeXyk/Nwk=;
        b=HvBt6XIkUFqZDct0WwnhfGkoFvh7PbtqxAfMhW8+xU/myBSw+YiQRAwVMrF8ieI9D2
         ubdl9NYWmKQbAhP7J6cN22Et3wx0akRA9PtuGBgRnyubUcS1HUKfHz0YklBQEKfMLdr7
         qhucrLfDFPHx22aVBs12/ISIhWnD5PIl31PfnhqXcWYAd9Bq0CEHdvDDc1jQdn6ShwOe
         KQoAk0DZoa1SneMbGb1yIWkUd8lKkOL96SoDJJy4Zh2psSfvLtB8pTMintpLimQJ9NEa
         55jS+u0zDFQtnTeW9Ujy7ODMh4Js232rjrhxKbguOXhdmL3+n0VzSC53bdifk4wx1vXF
         D2vA==
X-Forwarded-Encrypted: i=1; AL+hErGmn/akubAA4HqIuJ4BqejZEqj+EVj5QCUkF279El+7makoaWzv6WVSup1Q9RrHq/++z3seGd/8cV6DBsc=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEEqs3dLGre/943aHGgFCerwzxezWtIIh1vWUv/QVVqO3gAMqPJ
	8ReD5ZKtyx8SgqW4NlQPHxszVqL32mpOCguykOdXnbyj+Jk/FaV2YSaU
X-Gm-Gg: AZFdTZdJDXatxfet87+L9Nf91guMjL1bs9Y2rhoXcR+ijvCZtHSyGWAV71ysMC/OAMj
	TiziPmNFypMsBMlF6Pi7fA2Ar5PfSQxGbKU365kq4N6kcPb2wk6K0YnZ7gaPPIuydUONqLYHmZK
	u3maQHGg98meFsBbZg0YYsXNMnCAnQ2KdnAE4n2PE3mXZqpflGIeqA5O1a99CvPa/VESbmIGLPa
	2PhM/i2b7mDgloTrGAkftMKtTVm6814HAHVghC/+OVh8X8ZahCgOGds+b+YXBd2ApzV/wEQit3O
	wDLL0R3ItcIMeUkz6xoRqSnG+Bav2YlEohYjIuv6km4BCrDsGIjKdfHP1qO/yoARMGYqsTTsr1y
	uFRQK2fEjppPIVXqeFG1HcQ3Dar3oQhmyyIxcakFC1gr+vU7ihRwTRGQ1aAA1Le+MhKD3RDngT1
	F2QHxNZzJNFd+K6u/qtFw9Jcn0Twa12FP3GMDEHpxwk/uqTgetY9DgUoiTX1p8AWQsQBRjR0dtB
	ZdY03+PQzdhQ60LtsVE+8LAdpLR2d2d0+SIEw56QbiMFv9SQZNC8DydVvpC9Dhnhtff4+1Y+W8H
	sqL3Mms9a/8oo9CCIPttOO8H3JMsf7mkzASUkP0oqFawC4po7gF4zsVJStS8jrLD1Uur9pKNlwv
	GE78VcRIuGTBX11cpN+MTbOBTdpumzXYrhvTfUE2Ko48T
X-Received: by 2002:a17:903:3c63:b0:2f0:a8b5:431d with SMTP id d9443c01a7336-2f47bc38863mr23737465ad.21.1796989607788;
        Fri, 11 Dec 2026 03:46:47 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d97710fsm16234885ad.20.2026.12.11.03.46.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:46:47 -0800 (PST)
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
Subject: [PATCH v4 2/5] ASoC: fsl_micfil: Fix clock leak on probe error path
Date: Fri, 11 Dec 2026 18:45:59 +0700
Message-ID: <20261211114602.787526-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211114602.787526-1-phucduc.bui@gmail.com>
References: <20261211114602.787526-1-phucduc.bui@gmail.com>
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


