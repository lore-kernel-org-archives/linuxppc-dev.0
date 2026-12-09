Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 533BD606A687
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 13:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vl9nK9oa
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkxl34GGdz30M6;
	Thu, 10 Dec 2026 00:39:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1332"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796823551;
	cv=none; b=Ui6zcfcqyvtrMyWRjPr0WeVnfjKH8AO2oHKiCHPe8E+Pdk/Jif+dUXf+m38pFlF0kSJkL69pjgJeouzDs3yqFCVJwyNiCdn+iYtw3zsjD0j9U0yxdj0r9FQhJSzkXtktNaVN9sAE9Q7Ha+xmF/JEWVzyb6ghQ6oyvuJAlHw7hHSCGYTLzmO4jtV7U4c/ad4qUbB91r77nTnsvEJFZtoPkZGV4Doi3AZcJhZErYUGzmdybMGD9ypLC564Tsnjz/tnnsGhtLj2GQ9iu8ub+WaJHOIqnUpBfW3Xfexp+UeEW2t6m8FtatOps1DgYAP05jSPksGQybdCRuGznyJfsWlsKA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796823551; c=relaxed/relaxed;
	bh=d/DNfBA5Fh4BXeh5vtryxiqh4fHckeMgaERzK9jivn4=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=iyzkQmRo2hr84Y64VlNRSTz9tvxJJXKSc1yPDvTkz2H4lJCOh0ywFF/rOET9pK6GowiSUsAfQ4pWqtjbC/m+eWuakaemYa5Z8A4ebqlcXyGeIRBC4DtNc2CJLf2G2kl9Pu9rCuglFtQe5k3u5vEPBV2lOOtfQxkbMVrjJay8i84yd0u88IU+jnaAIRdox6KM8Q2JS+5keCtAP8ewSduZrJsaURhxG+zGq7Y5vrtMvHz8FJwCVo4MNKF7410WJ7LhjdoGqFTo4cbS/X2LsaRdXlXUy8lrdZJvt8c+zgavOofpWRq+v5a1o9ehz34kWCUNdozXVUoa7k6/+EdCi86NDg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vl9nK9oa; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1332; helo=mail-dy1-x1332.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vl9nK9oa;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1332; helo=mail-dy1-x1332.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1332.google.com (mail-dy1-x1332.google.com [IPv6:2607:f8b0:4864:20::1332])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkxl26F0Hz2xqv
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 00:39:10 +1100 (AEDT)
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-38692f62b22so1881344eec.0
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 05:39:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823549; x=1797428349; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d/DNfBA5Fh4BXeh5vtryxiqh4fHckeMgaERzK9jivn4=;
        b=vl9nK9oaqRkzLJIRRA6sjtNQzvFFKVUHyQlncXD6RAcY92odCqiU7Fm6TBrVoNQAdZ
         1FtwhjVLiZY3sQuPy19Wn2sHbZ9gAqpfJuuEEwjfTjkuMrDdmfVJdxs8XOQrJUQ3bnit
         V5pYPH2PgfAUZ9zdScrSLV4uDDUxwMlhA0u7Pk0fXyjJcijZQ5ckQp0/8HjMay34FbBW
         XMEEfAOCtumuikCLNY2kBtiApeckK3a3Hzxq0Yfp/1uZA7/LeO9NPvj51wkTxRBp7nI2
         SvMCoHQ+UCNSe9Orq1NdvG9HYidmy3PWDbYHUBwW8NbWouXb0RE+ADgE6ud0kvOE1EPB
         63cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823549; x=1797428349;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d/DNfBA5Fh4BXeh5vtryxiqh4fHckeMgaERzK9jivn4=;
        b=V4ASLYXYYMcYU6JbMoKUYT5hFZ3EW0uC9tBGFPU3mFINmbaS4qNAgzpMPTv60gKfjO
         6o7FHaup8C/l+PuNHejq9K248AwYNksk0db+W4JDMSUHty2Bt+O1NL3S/ymfgzDUvn5o
         iErWq8FdViQ4GdT7nNX59Kt7gD9NhIkR6xhnOUFY60RLtXG28e1rU//dAtsjLGVW1ZLb
         YpmdZ6Jx2785SJKj7vKyHyS+x0TFvyvA7475uReULGKKLUsKatXqz6TPjtkH5Q4Q4RaP
         FnC62+vKImH/X61C8/KEkWUFwCavb/4UsipaGizOUqbaFh6WENiBWSYcF04S/yfCFIc5
         MpTQ==
X-Forwarded-Encrypted: i=1; AL+hErHl7SWFcqPLw419l63vL484Bx0r+p9+LqQKu6TJYAVNsX0m1iIBPKcAcgZIQT3BoW4o3yALi467M9XR9pM=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHcSx1ev29mYx+SiKAxsHxTZnegYSy9dCH5aEy0jmzd8DGnIyLj
	wjCU2+Cn7q8n52iDJHpu+LungLQXiB0qwE7rVismoRuE6PQA3gzyPbKV
X-Gm-Gg: AZFdTZcKoIkEYuBwhLY/8+LafpgBG51Eu/hhMUwDZa+0zToNMUDvie5ip1D62M4xS/G
	Ad82eFz5nBvQgSBjTDtMqdhjSYw5ErVrWfaBGF8KqqwVXXb6hV5RG/Z/jbeD7ONxy5n/Twzcj+8
	C1dbrpqAvLB5i9axk1Z5TZ67lGI2yZ2CioZYQIQdwe6jTigUYCjhh4iF6ElySCGpHYJL0ZidJf5
	f0kQCv9YnnKgAvxo3JKXIlu8SiXOHhlLfragE8XsSEbxZWRkiBLH116qnOw14nqk4+K/uQxVWk+
	a6+I8zSpIWH5HSEL1K4D3ZvqzQz0wzzxAoeZGk+QRe+zPm0WYMiBwRZGg5TNfICe2X93S3Czg3T
	lGO9hmFCtaYZBNCqkHnj9zIBVKhM1SoM4qtnEyHZKD47pHLGKMYGFzcGisIGag/XdQy/2i4WODp
	DSRnzuC1PXJlZvWPdelBaKp/F0y3DM2GMo4w65DilHq9j5egb4CkoQVAvcBo8k/3N4xlGzX4h/Z
	h2J0Ie51btDdJOH/e7afV/idJYyTLTCnNEqgZFpyX8unWwciylQu6w1eKrtG6jr3XXuBKkovdhF
	FOvBhy3dCf8qQ+aic54xsPkEXcOQKugPfEvvgTjzqNPvzC2WFXh01blNpHlIprdjeMVTYU1xaVj
	X9CirxMPiY+2TJngBJrmwk7SZ00wxfQBeZJw7ab2XecYS/Cf/03An4UbRi5sFcuPdlpcqAyqWTY
	tV
X-Received: by 2002:a05:7301:a08:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-389bc521176mr2726722eec.14.1796823548740;
        Wed, 09 Dec 2026 05:39:08 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm19051573eec.3.2026.12.09.05.39.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:39:08 -0800 (PST)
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
Subject: [PATCH v3 1/6] ASoC: fsl_micfil: Fix regmap stuck in cache-only mode without runtime PM
Date: Wed,  9 Dec 2026 20:38:46 +0700
Message-Id: <20261209133851.1244-2-phucduc.bui@gmail.com>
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


