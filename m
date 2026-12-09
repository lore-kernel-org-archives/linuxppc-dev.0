Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BF21606A32D
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 13:39:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c9xHSwsC
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkxlB3jBSz2xsW;
	Thu, 10 Dec 2026 00:39:18 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::132c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796823558;
	cv=none; b=msrtWk6vRgzAg6CtTm59z5LZo/YqIsxVD6IlK4bYnP66LcKWQTAW0UidIcrYzR0po+8trLUDT1aITxM7PLZ4Ig8RvJ0Dlha4mBV348wdCdmrWBOXUIFqsl4Q7DsU7ifWYv/1xpHabnWiu8C5umMh8QSQjL7Cgh85kEi0GWRUhoEMoGaeOjiw+Bw6Reh3nCnuAwdsP03gEsvd6mfVBVES5nb3HrC+w1ootvN5gF0TEosM9LY+xmnLs30qkZObkhkMHjzVY8ow8ZI9W1UlLV6DcPJQ38mQkgve5E91vLBjCBKryjLwlv9QqeEsVHlGK0oY1W/8G/GgJCWCdpaCFYbppQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796823558; c=relaxed/relaxed;
	bh=ZdjAa6uGg3P5ZNFmV3QzX3LLCKifcCZ2KYZeXyk/Nwk=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=nr8h7yqBWl1HAvVAThlL65DUrOQsnXKTN662uQBYESwzRslqAvdbyiVYyMDnTNeCvoG6jVKd3uvUaw8KmTRGmvaCWva6RuOr+QA8z6M6vc0A8XNET8qzdn5oInYaRD7Za9YLhjTLuUF6fx3fsTDFA7/Izq0izA2jsyW3QdLSnoOExVcPnQllTDsMvVcktArvypyb9neGdTlMIURakle9CRgUcXJZ+MGIdHabICB+foveLvv1IQGm7wtBdJoWnQK2B7UuoFotwsdSlD8nJiKFDs8INX4+35+MW+P8Nj13gNupANbBxw0VAvbLZeWLdvsm8WlKSMrljKFnPvXSZqOSgQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c9xHSwsC; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::132c; helo=mail-dy1-x132c.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c9xHSwsC;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::132c; helo=mail-dy1-x132c.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x132c.google.com (mail-dy1-x132c.google.com [IPv6:2607:f8b0:4864:20::132c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkxl96chMz2xqv
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 00:39:17 +1100 (AEDT)
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-387609bc451so1760967eec.1
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 05:39:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823556; x=1797428356; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZdjAa6uGg3P5ZNFmV3QzX3LLCKifcCZ2KYZeXyk/Nwk=;
        b=c9xHSwsCICnb1bDpNSnqCLTmCn0xj44s09wYl0WJPfitHsvp0i5JijNpOQh4EhrCT+
         fZNFgiREchfNfWmn2lRYVr4J+HbVjKkoaMTP6vhIEngHtSUSwcYuZ3WDVtCE5QxTyC+N
         VjxiDlfoItc7d8enEyMgzIx8JJSRcQ+aQHWTWvROgJkFRk/FYQv4nZcXAOxHDKXDVBRF
         sov9vDt0PrzP8+RM93ccsw/7bI9knjWtWfE6g+BMfJVcay5Tuuhc7AZuXKuhuSeT5D13
         0KQguj6nuUTqO1bx/zpFkt3BHPC2CZh9n7N2+kPAVX8uD6J4VPnhcFxg7D94WuoeGHXj
         Sr1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823556; x=1797428356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZdjAa6uGg3P5ZNFmV3QzX3LLCKifcCZ2KYZeXyk/Nwk=;
        b=xGKeV6WGFU1y8dIsKRxxmZ9idpCf2VL4SFugczQhVcnSM1KU9TQnXA853mjVrp3imR
         O26ffiIAtB0++k2rPce0iJJyzznkq4Yp7aK+my1bEHkSsWet/rHUFfHUj9QwMNkprLoJ
         96fV7AgTTI9VT9dIaIzXlwmIe63fSII1eyRULMfiR9YvFR0EX+wJRaC/b1AbYqae6lyx
         0jTA02+XnsiaTqPDaWhozc5zOxKTX13Jw4RKFS4SlMI3RpzK3ei5p4nwkANQKfx9fepe
         5s6v4GJBWAc9k5gJJB5SPY4sSgW7LyGCeVN4erA1Sdxq5HvuV/ZpltAU1H8catCGgFIc
         sw8g==
X-Forwarded-Encrypted: i=1; AL+hErExhpVjmMjtKbpxDMKTOQUl6h5gJm8KMf9IGh5Vz7klmEdY2bzVLOhOaLTKFqYgoAFlg2v40OToHTLxDW0=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHbd4Mthkxd8O/rMyYSmtsX+xp1Tf7NswGkVjgsbrPDBzB6JU44
	1RQg0Q3t3cQtkpiXno415kW+4RRjGJ+53xUdYah/SMrmuLinT2mAo6tK
X-Gm-Gg: AZFdTZdcvLNI6Lm6585Yq6P5WW587lCW0ozAHnrK2ho+CMG9k0ma/XGoP1ePOEvimCc
	BBhe/Pf+iRnPPetHUZDb28pWhmUf9FlMQMDSIhzkzqNbhO1sLGnHcUvZOGJFm7PHhSznsx9cskd
	jX2ARru7p4TT/DYQcoo/K0GbubUjXxbV9xw0ZbZE9k3nda6XVFJEhqPKwcX36DG9G4bFq0bQ+sb
	aBExUO6xjuKRDfjP2WpH4TxFvMH1Sx6yrp2M0zRQ7qEWw9lo5mzxeON0q1+ku02Ilca9jCAurSw
	IKDFC33H+0u7aIKSSvyLhJ8nz38fSFcUxqAW9WA1/Hr/HTlTpNB+mv+RCn8h519a7p9Rz2salVf
	Tc6RDecRLhKlOMxghxCwj42HBYX1qYzHPi9XG7v90kANEIIwVaAiZjIt47va16feUwm+8JuVMdM
	Ab03Ie9UwkTUEGZrkMPFLoyIavVxLjIver9MqUDvWs2/zdbz7UtSIBVCwShBPpQOgs4geaKBzmU
	Ni+hQWr6C+5x52XX7191K5vsHfiq7+1EkUVBBZSaETJx9el6jLs1g4Ul/2ZL4ne/CIQqgYBvOtj
	9Z3ELWyEiQmRjTH/MBzlJRWij2zzVoznXzlnmmZasEVqkAHIcS2qvhuBbhiR2ozU4Er8/AibeDD
	W6wKjY3Qg4TyIDbPwwsB3RmoR+5pSOcCw4huOYwsgD9YkR5vZF3yRM76k1YC1qe0J2bCdV3QoSh
	nx9Gr9CWWFxylBW0B6fsO3PA==
X-Received: by 2002:a05:7300:430a:b0:382:2ae3:b1d0 with SMTP id 5a478bee46e88-389abf83f66mr8187874eec.13.1796823555760;
        Wed, 09 Dec 2026 05:39:15 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm19051573eec.3.2026.12.09.05.39.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:39:15 -0800 (PST)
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
Subject: [PATCH v3 2/6] ASoC: fsl_micfil: Fix clock leak on probe error path
Date: Wed,  9 Dec 2026 20:38:47 +0700
Message-Id: <20261209133851.1244-3-phucduc.bui@gmail.com>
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


