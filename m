Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFD42606A31A
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 11:46:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H1oQXlLO
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jm78P2XmDz30V1;
	Fri, 11 Dec 2026 22:46:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::534"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796989605;
	cv=none; b=lXG/Q7IcAP7tetxR4TA/gVfmIvYoDv2nsG0fX4C5wH0bJmbY0AoCWg9c4skx6c3tniZYCab4dJ4xlDSSnDWl0g/79XwrC80m4OztXdsCg2lDMIKKChJLShCG4fPTNOZLxEbubT4KEDWJl3di+3FceZVGWShFEvy563c/ttZvIufVjVbqdU5Pae37iJGPz1bba1JhFclCjWZKpScYFTqb1L7AnfkI0UsIL+2IZYYqhQ0ohv7RYnJRofP5mgfKRhT3WlloBkeXPH2E06wZbyJb+49VkRa/FFJDSqrRtx2MBFMr86CDVsaxRtlkexWP4i2qZeCsUtr8nwfNRiFiEKo3Cg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796989605; c=relaxed/relaxed;
	bh=d/DNfBA5Fh4BXeh5vtryxiqh4fHckeMgaERzK9jivn4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Ka26hpOXc6RYP8pdkrUe5uGoUWxrA36Nj6bWAh8JDV6DJCpUJ0h7A3W41Yohcf4Ts+Ee2vMDSRvKvXsnOrAHA5ZJZdQd9vqmJONRSgu+nHbg5I6YIUtTy+apf6TVlHz09oYqnfYTlxNxOQPp4cxLob4AChf00MB1XdmPi2lHJVoIqwpXj6SVL67JZGdaMCDBKK6sjkCPERUCeacvTaqaLR+hMPwXQLssEhor3OuOZvn4SRN0LC81QAHPMBwqwbMtVavVxezn9jSaT9tIkOaL1a6r4DKopeiUvv9KuqXPeVn6TPG4r/v9Itpr9kw1iHEGQ1qrsGBB2QXv/q4pUlAlAg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H1oQXlLO; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::534; helo=mail-pg1-x534.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H1oQXlLO;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::534; helo=mail-pg1-x534.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x534.google.com (mail-pg1-x534.google.com [IPv6:2607:f8b0:4864:20::534])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jm78N4wtDz2yYY
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 22:46:44 +1100 (AEDT)
Received: by mail-pg1-x534.google.com with SMTP id 41be03b00d2f7-ce1991bec28so223196a12.1
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 03:46:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796989602; x=1797594402; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d/DNfBA5Fh4BXeh5vtryxiqh4fHckeMgaERzK9jivn4=;
        b=H1oQXlLOLDlHd9aZBQEcM/UKoQ/yMRZgAbB6JdT//Lw23N6RaYal6jGTFeryfFX/aj
         RrIVWm5Xni9zPBlzuVSATtlzzCCwd8GeLAeoQI+kyTi/EfMf2YvdOtBq61mQyw07S0eJ
         72F1iXhtaXddyxUikzD8RbcfnZsiHRjUI275HnvtVk6zoZ9RT3mHroB9GhWk2YWJioMZ
         frM7mZ4aTlFosHlIHiqoduL/MZGq37zCF6ivqNLofEbaKvmT5dVaVCYdtqvPLF6wJMcE
         BImfCNNzMU4ZsNERKTiiK4qjQCwcwOY4c6WdN8wvFC5oUu9aOR/EQzUb3sEA/mNkRLPC
         +4hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989602; x=1797594402;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d/DNfBA5Fh4BXeh5vtryxiqh4fHckeMgaERzK9jivn4=;
        b=1uwBe6f/pybyUme25c6KnRE5Mvs2YlymiEoZAM6lmuomRezye/rPM1sXN+P5ruxN/q
         BPG267dz0NUqOnvROU2ig81E1b8ntx+wIDuvOXzNe7ZcwI5zIzy/wqdkA/EKt4sBkRQa
         9gbneXUiEOBcVHsH84xh5IAiTqjKpPd8ly4GC8OfEHSJrspVS7GUbui1z7rp54cXicnG
         tjEI2JTqN1YfcjjuMlHGpIfUcfLm/TS+4QoyUVxdIHp9A1kA45V2E/mX+bBa4k9mSEJe
         ra/Ac/JjmFaD2XVm9BnqWcY8cjv6ByKlR/InTH1PLEsg/lSN99pvtDJ0Ds3dcJNpky63
         xP0A==
X-Forwarded-Encrypted: i=1; AL+hErG+Ic3Ys3AzyMUJGElScqCNSxXDWeJfAcaPClbbO12fVVrmUt03bL1HKVJ7WVJzvHdrRcKk/IeUbm1DGms=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFe272V4JgDaZt2TqjT/DXCkU9BazhCfGmJyXuhQUgLSWD0KqPf
	LwrWLgUWjJyJm+z7f6BQM7SjskEi+KzIBzWsZc9R12vkmpzbiteW9zkG
X-Gm-Gg: AZFdTZfOJ2Xp7p1ZDKXt4D+hNNkAyrdNc1XnpGgwu7+f0aXwWfy9Cb0MJe9Gy0QlMQm
	s825DDkwtQLvPOIljW9MW+HYcKuH8E3rIMDvBHN2v45VdUoq6InJodr0sdaml6/CB1GzVsLxc/e
	eW+vzdcAh+eBqJz7Y+5xfP99Sl4LHpd4JH/ZcfCykaAkPL3r/ObRL5ksALbo0XYfKYZMNMFLiEu
	o64mUtmpTYLPEF6q5fQDtsBEmzSwN8LvkjTbBQ91bF8FnHLBCespQh+N4B7ZxljFA+rGTHeqEqo
	oRrvQSCLpc3r1B32yqeFgR84DN2V/LezgNWpPYrAWm56Zy2GS3cX2Wx1HduaY0ZoJByNC5xrWWU
	L5GrvvCAZm9nON073gl9NgRYA9Qtv6O3QvKu7VBcHebd8lO9YtPWtFcpVN7cX3Thk4emblb98Ra
	JN2NPGBwQJB7SCFqwj9L4LriMKHYwLtxVuCfc2qh0lKxJsIDStcGFEewVq5hBO03pkF17kUIxy3
	LafKFWVKIsOuXyGuiepKl3O7Dutzp8kPT7KLtgFQIMt135ES5E7KA9/x3/81mN/4cz7bohmRkfl
	XOnn1w7fvxabsSJimyFU13GGhKsMaOpysP0JtVIZkY1+YMSUjR1kbK/HBTq17Ih9FPYg7O7eUVB
	BBOt9il+hpGRI9PG4aTIVSFrym6HzTPIEWQX1doLQk2hHtMZejV5EAvKrCzVYkn3zBw==
X-Received: by 2002:a17:90b:4d05:b0:3ac:8897:7ba5 with SMTP id 98e67ed59e1d1-3b8ba8023ecmr2092685a91.59.1796989602391;
        Fri, 11 Dec 2026 03:46:42 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d97710fsm16234885ad.20.2026.12.11.03.46.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:46:42 -0800 (PST)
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
Subject: [PATCH v4 1/5] ASoC: fsl_micfil: Fix regmap stuck in cache-only mode without runtime PM
Date: Fri, 11 Dec 2026 18:45:58 +0700
Message-ID: <20261211114602.787526-2-phucduc.bui@gmail.com>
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

The probe function explicitly enables regmap cache-only mode after
pm_runtime_put_sync(), but cache-only mode is only disabled again in
fsl_micfil_runtime_resume().

With CONFIG_PM=n, fsl_micfil_runtime_resume() is called only once,
manually in probe, and never again afterwards. The regmap therefore
stays in cache-only mode and all register writes never reach the
hardware.

The explicit call is redundant when runtime PM is enabled, as
fsl_micfil_runtime_suspend() already enables cache-only mode. Remove
it so that the regmap stays writable with CONFIG_PM=n.

Fixes: 367365051b06 ("ASoC: fsl_micfil: Add fsl_micfil_use_verid function")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v1:
 - Updated the Fixes tags based on Sashiko's review.

 sound/soc/fsl/fsl_micfil.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/sound/soc/fsl/fsl_micfil.c b/sound/soc/fsl/fsl_micfil.c
index 588b3b8b68c5..00711900b2c1 100644
--- a/sound/soc/fsl/fsl_micfil.c
+++ b/sound/soc/fsl/fsl_micfil.c
@@ -1658,8 +1658,6 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 	if (ret < 0 && ret != -ENOSYS)
 		goto err_pm_get_sync;
 
-	regcache_cache_only(micfil->regmap, true);
-
 	/*
 	 * Register platform component before registering cpu dai for there
 	 * is not defer probe for platform component in snd_soc_add_pcm_runtime().
-- 
2.43.0


