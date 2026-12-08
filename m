Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E15B3606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 11:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OUpCcDYd
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkGXL4B6rz2ylp;
	Tue, 08 Dec 2026 22:12:34 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::102e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796728354;
	cv=none; b=Vj6BO8cxqoNx2IigQ+5oLtygTIRTPHb6KwR/qBC9O66Dym6HqooJFh4AphMbNJr05jW+zNK1VMN2m5yvn+P4us6XRq9qegbgWqZazkTgITqFq+idhZuyGpJy0V0GczMx/O93eAQHWu9l0R2ABAhFWQUt3Uv12vzl56bL32metvUfnGQ3Kns47FSx9lwYDNJZSfbK3oKcjQ2oIf3Isjp7IblPaos8BBEYN+bIWCLHxHxtmZjFou0A1QOZUrVzKPP2yZ3RvvpZH7M3KXI1r5HsX/fbAEj1oYiXWOtohhjSpS77sN4C4oMTNmd4dkbyDzLpCVEJ5ol9VgKknH5uqaBOSA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796728354; c=relaxed/relaxed;
	bh=ZdjAa6uGg3P5ZNFmV3QzX3LLCKifcCZ2KYZeXyk/Nwk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=SjKY+N3Ut9S9Azcx3v474kCG6YWK7hQsIeYsYWmG3ndkunuqktdHrNfezjBwpb2LJ5/dS0oLF7J1n94+yu09F9vAr1OkDqAYKwAfYtOXPnGAit9695vybV1LyGPdn/f+yLIQyJnnoJqg0V8N8vq9iq3ygXBMwPtdqPDBZpejb6tQDhh7ozi7ICxo8zeqXo1EnTs5zvyWYeyAo/wBWApzfjZLd0z7tVL1Xj55lpMy2KfeZgnTxii/IME3Fntubb1siTPagy9Sxu/0FoerQrZv86bf7EUOQwf0KibmJBmnQ3VHPuFr7OCwkGGD+viRfzYZk0I38EZCna9RD0HXaJzglQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OUpCcDYd; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::102e; helo=mail-pj1-x102e.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OUpCcDYd;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::102e; helo=mail-pj1-x102e.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x102e.google.com (mail-pj1-x102e.google.com [IPv6:2607:f8b0:4864:20::102e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkGXK6QgDz2ybQ
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 22:12:33 +1100 (AEDT)
Received: by mail-pj1-x102e.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so461535a91.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 03:12:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728352; x=1797333152; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZdjAa6uGg3P5ZNFmV3QzX3LLCKifcCZ2KYZeXyk/Nwk=;
        b=OUpCcDYdIDoWstcT5Y/urLqh50S/yURbdniEG0ac4aku5jMp6cVXIxz2ZzxICRR6H6
         lUAPNbwOXsliZC4qS+Kfc/fRKgvkkZ4Nqrpezj5l66ShDRXQJ2jknIDhRq6WDhCSh9IM
         VboT8iWJWksEd8s0WZsoqW3A5nhD1C6xhoFLTvLhZ1hQpZhdtAOCEIO9Eke+G2F+k84r
         nApOjnTWf85tPp9+rHQ72hIrZTJj8UaxcdH2NgeIciwmrjij5gHMWx83o7ieDhFcqxWi
         0WuiokTPOdL8ZHQ4/zqNdCl1TcG1lTK+OatGVSejPY8Cz+g6YAxDeXaXI5YrpxF4tGhF
         tchg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728352; x=1797333152;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZdjAa6uGg3P5ZNFmV3QzX3LLCKifcCZ2KYZeXyk/Nwk=;
        b=lsJH0/GGATOMpi+jVgk9O8OMr1jWp4VnoHCBxkM3+x5u24dJj0/0O8MqOyyG6zRIzx
         qdTQ38zvkQdDQjhr9EnO/wjvHgYyBbejDkM38+dmVZJBJbw4ef0eYyZ3VjoOOqk+JVbq
         4KfknKwd/+a+a92WbqxHLGcWznxs02Ym+OaPzU1xqslBuOPCIGI2stc11TJ5qIoZEzG3
         Hff8qxbUt1isRTa0x2WsFFOXvMPvNLPR7F3r9myVxXfK2La+DLgzzCpCaxX1QLo57lNd
         9hbmyDrJc4y2UpAdts0kq1IO0XOYHLX4xS6ufEygsr0FYdRGrgu/YHiFOSSAaLRAnF40
         qtbw==
X-Forwarded-Encrypted: i=1; AL+hErG3WGNN6OE1dKY6HHfOJqjT/uWjS736UAKVmi+lRPiRY5KNf2w3PXEei1vCG5M1cuoHKQIoaV6A4bCt16E=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEdr8xU1b9XpkGIObQo0dlem93Be6u5uKDotJmo6baIPXuCdA+U
	NrKc66NyQ6i/X4olX7wQ54NnNCkXu5i0iwB95+QhqkzyFrBx2XqqRXHu
X-Gm-Gg: AZFdTZdxaz5p/+1TB/ZlAra6ldDZpnCqfI2OhNj7pDRi2y4UJgutEIjoOCYnZCL7uRq
	Pd79FCc5Q1aJOgFltRbTFrGnOspCiWmFtEi7zU0O9MXCbIOh9KoZXh+Fh32FtG9PuPdYWEepD2+
	6fgcAPE2zMxDUxShSwkMQgQmJQfZX+Bb8h75v6wdwjuSmzJz3FuTGm183Mk/i1er0QiJq/8qrZ0
	WJ05xFtnKefZzC2+NOtJueCtnzt+WecSgaSalG0ZLbe6DIUVXHlFyQAp929aOF21AtPN0Cz9YLN
	gmsdfzNHiI4ekOJM/KiIDlVj4UsiHOeAecZ6zVTOLV04dLDXfnNNkZybNkzEi0qsAEAk04aS68f
	QRITocNA1yZPBr6PZEvjbR8i3gUFawyCQWdCPss6iqySywNj1hhObzmDj3XDiD6Hre9A1ENU9mS
	vNY73hgSMLpBUhphcjWxvZN3JpI1/ifRWX0Ax3AX19MW0NtXgQzbn/6YyK4PUQpvwFxJECvthNn
	89EHu1q7ZAb++T+pOjBj3D8kDeQ8UQiIHciX6G/n0+gdxe9CZ8gn/VTA6zXfvZJqdH6OXggf6nS
	5IhQo67iL/QISM+Fu9wZuwWceDkBEzwWJMttj47uxghq//7tQD0W8Oeg5Hd/itCUGVrQU87qM1I
	9FFaXl8vysfrb8f4aCG1gBuAT/TpSFNhxruAXlP1qIFIX
X-Received: by 2002:a17:90b:3bc8:b0:3b7:e55d:1fc7 with SMTP id 98e67ed59e1d1-3b7e55d3068mr6611274a91.32.1796728351910;
        Tue, 08 Dec 2026 03:12:31 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd8c7c8sm3845968a91.6.2026.12.08.03.12.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:12:31 -0800 (PST)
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
Subject: [PATCH v2 2/6] ASoC: fsl_micfil: Fix clock leak on probe error path
Date: Tue,  8 Dec 2026 18:12:04 +0700
Message-ID: <20261208111208.58926-3-phucduc.bui@gmail.com>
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


