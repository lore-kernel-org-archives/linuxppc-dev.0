Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75D89606A32D
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 11:12:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LjZXlpmi
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkGXG1RcNz2yjx;
	Tue, 08 Dec 2026 22:12:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::102e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796728350;
	cv=none; b=gEpoBsi6L95hUnbajozgAzCzYiDNPOB4Vlvr64195gdbwWtBhZvMif2zn9kT7ZB5Fdi2C0qF6zIL/E7N5wTrqAC3e45UopjJlOeG5sXBe94lgyJJT1Jt7q/zjbZOK4k/9uDSJlvHoE/srvpm0Qub1zfiOYI2Re779pbmLjcqwhRF9B1vbOEIFVbN+I6eG866UHL65LRRF3SVMV/8oDmgq9iPGKX0bSb1WVGLJnwxZSsN3yO7pG81K6i8iXbuTwd3g9AZgEQqoy0vYqUpzTbfzY7MJHwQaChm1ZgDb3FMA1LM2JhN3MTV29sAHu4+U9qB0qywkQ6oSkso50NxPjRWwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796728350; c=relaxed/relaxed;
	bh=d/DNfBA5Fh4BXeh5vtryxiqh4fHckeMgaERzK9jivn4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=FB2tqv5Km0j6SuGiM2GmMKZvHq4xdf9Ya4Pz4Pu6MF0XbcEefT/xafpGey8oHuFI9fKz6sJ6D8KnrDBs4j46ZSGITa60bnKgTdB2+R8wHZFF9mGoWgyiDwaO/UCUoBExFqe07CV2eHm/sjXlLJykCMoxY3w1RhmsLAUO3b59QH8KgIoC3qeLCg2HQw4oznjMPRRbgKcOdWfTphTSIfSKyip6eLRa9nlsQwMwPkAOObKQDMG+Nx6zGHNZUpiiQ7upeTSjs3VFhTNIfAyKE/89Ulrf+OG9kCVueH58QbmUlC882QCpKAhuGEwcG/WVqDPbTrym21ulBPGkN0eJqKKTVQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LjZXlpmi; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::102e; helo=mail-pj1-x102e.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LjZXlpmi;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::102e; helo=mail-pj1-x102e.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x102e.google.com (mail-pj1-x102e.google.com [IPv6:2607:f8b0:4864:20::102e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkGXF38xKz2yYq
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 22:12:29 +1100 (AEDT)
Received: by mail-pj1-x102e.google.com with SMTP id 98e67ed59e1d1-3b439e37813so2990325a91.3
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 03:12:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728347; x=1797333147; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d/DNfBA5Fh4BXeh5vtryxiqh4fHckeMgaERzK9jivn4=;
        b=LjZXlpmi4NftgOvEuFhP1UD336HoqqaR0ZJlTzOqiPdHISTiD5E46b6A6pNQJISlde
         x6PXEpHwPs3MYJX0bH5+W5jrW95moDzZwuNixS6N0tYG2xSFyLgxYHiN/z5ZrOn/gEWh
         pgCkBrb2aVgPrd97Y4XXu7iE3Ul0agC3owznVjF8V5hAHtrFp2OrSgeBAUacD3KExYOR
         4p/LZ70TSMB9UTfiuSpSlKW8Z4PFJcYTmqZ0Odb5nYRzQ6+oifU/vlUqTC5Rl9MOYv/r
         xDaDWmddW9oLuRQSpzCch39fMphl6EhgqGDGvlRLly1MakeT9ZC5/4CcHSlzw+Oq0r+2
         aS/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728347; x=1797333147;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d/DNfBA5Fh4BXeh5vtryxiqh4fHckeMgaERzK9jivn4=;
        b=YxFu2YNZ83+uaGRd83AOX9ZEdxvpEoGvD2zt+jcEnX28eyzasZ7AraLBs+sbNbqOC2
         g7Qy/EunbVy7RpaWNqhnkU6HwivRLun5nXWORj1hW+AE8Beroick/aL6l/bWaC8j+S/2
         ZywiQqwuuiMLQMbjm6/3Vr++8sCjoEh+SGaJRc6vMouxDL/9VCBpyLaDUb+ZfUDrGqje
         eu6XAf/Ksoh+coVsGlcDkpImpTpZ9cP3KMmmU2MZYvtKmP8uANoLoG6zpqQYxstLc+Em
         jShJ7+qi/bywSnPeI1oEVGlYDXBGAzsVhYoAjpEfRx1c5oWEhjJJEUOTE/Kn78kZD564
         9ukQ==
X-Forwarded-Encrypted: i=1; AL+hErFf1fqDwRXt3eDhI7cYI6Em57PsUnMOxFZuthUonIV0oR95HAWlO+b1GEsj05em+BIl/3Fc4EnZPItqtGk=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFvyczyNjQ2fVGbX9CQjrUGwiSRkG6S6aa9bIW42XsGhVzT7iYa
	VG2F5qfjUgP/JycIoYb+hOZHf4NaOTO44LiNNk3HNoANvUefwjlj4ITk
X-Gm-Gg: AZFdTZdXn8PSUL94OsGOFWxWXDWDwf7kEeqtcRL/ZcYsHxQ7GSa3jabOqiT/pejvJSh
	4rJhgl442mzA36xd4BDO4CBWhita8Ug34l9oAFXbFrN/TprVQJpNjv2rkPAR6gNMQIc61hf6Fl/
	iFs1CqGjBtgli/dYlaATMy50rQebpHDjORgt9d18NjVhggdQx66i3/FFzVqPgkLw+XMf68++iHI
	9wfsMpyz9m9hfaCja0K4faLzCsKKmGFVO8+38WP8mHem8wplSE363YupV6kYxNiMT8L8Dfjsa9S
	YKilIl6OouodNYiw4yyyr4f8iIArdR+q6M1E3DRGQgM7l0Aqe/JJDONcU2LKpgYh5LiUdNmfxXl
	dxKIFW6AzK3jP5V9Yq+4ag9AFAaOomGqkpXcR4rPWtbm4reOwo+JnopB32aW0P5bZF1aezHWmlG
	6Vdkgf5m/75yFdwZjPh1qy5Dj2RJJQGFngDKdfCJV+pJAVpg84QMwUo1uyzgiP7h0zj4QnM7/xA
	CO7zpWp/C8FIc0a5Z8lsHCfKNeko9red0V5mpJ/ud5HK2Dug1yFQu9z9hn6Qq2/+KDGZ9cMX856
	CULxtIwKW2/NVdqqkmtUsybuS4puCH9oQ5Vtvj1oL/ztr58ze6Z/NnbdMDqxuvJGqbangawBSXq
	FjHVoZdvssYmOWjmkbCg3xJC8xqMSzzKybPyptbD/Yltl
X-Received: by 2002:a17:90b:4d8a:b0:3b5:cf2c:bec with SMTP id 98e67ed59e1d1-3b5e0639774mr7510569a91.44.1796728347303;
        Tue, 08 Dec 2026 03:12:27 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd8c7c8sm3845968a91.6.2026.12.08.03.12.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:12:27 -0800 (PST)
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
Subject: [PATCH v2 1/6] ASoC: fsl_micfil: Fix regmap stuck in cache-only mode without runtime PM
Date: Tue,  8 Dec 2026 18:12:03 +0700
Message-ID: <20261208111208.58926-2-phucduc.bui@gmail.com>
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


