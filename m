Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51FB7606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 11:42:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P+lq+244
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjgF01xRTz2ySY;
	Mon, 07 Dec 2026 22:42:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::62d"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796643732;
	cv=none; b=MirEQXjgikIbhSMSSGjPnBhThKXpncxTNEjkjbeAlUoHQHPMGBWA+7swE9+pIr1QTy9AbBAJP2FjIl8DAKRdyhg1adDnU+bJ3jHfOeaAHat206MRb1/JEhkgGWQDP+Wov62oXd1w5u428WICI3HGACPpj5jv6DeVqjo6+w6MjZzzANDcm9wA++GWmDCBRsOF2dSRkeRqKDyMefUTnNhAU91+ZebN5yVoNPS6sX9XMpbwR8q8RKGnMbuEk0RNK0HONF1z5HPFIEcATln+U6gpY9QfSs5c84V2SZEcVlfJw0oTCQQoOMNO/BLsNWsIZItm1d5NLwl2Jt3hTLms8CIrpA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796643732; c=relaxed/relaxed;
	bh=3ncE0+YqUZ2n8QSfvNVP+u8pCFUe7HpWOeXQcsEZAN0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=XBTPFIe4Tv67c9t0SR+kVwSg0m/sP5stXltHn63Jk5WvF1H2ylvaP0q5CeI90rKlzJ8OJz3gM++E0bX+gdu6Tzrs++gR0NY5pcUBMLP6X6E7kLJaliknjHYQJaEIXvsE+kt3oKll3/VzFJbBVZoH+JkYwczVyjE0iNrxQvdiVo/3x90y8Kykr3yZ7EvX3TLdGhtjpJFqWs2SDPeY2Xmudcj/N2iW8eqHT/ht/TcK+OO8FGs0QpRSrCmg37f/RdBs3nq3mXTQ8IifflB44SaUEgKUeL1wqjBgyDcSFSZgVNkPwceM4yqBMtYIGnjbgZ6qFBSrcDTzxAiQxrIbMJD3jA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P+lq+244; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::62d; helo=mail-pl1-x62d.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P+lq+244;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::62d; helo=mail-pl1-x62d.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x62d.google.com (mail-pl1-x62d.google.com [IPv6:2607:f8b0:4864:20::62d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjgDz3vHmz2xNC
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 22:42:11 +1100 (AEDT)
Received: by mail-pl1-x62d.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso21183255ad.0
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 03:42:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643729; x=1797248529; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3ncE0+YqUZ2n8QSfvNVP+u8pCFUe7HpWOeXQcsEZAN0=;
        b=P+lq+244auvc05opOL+e7snQtV7LNNUIfahSHPJT3xfBj6rcXQYLc/eBSl5VarizPK
         gSk4ch9gIb1CGCI8bxDfVKcPw24hFgweCYz0zAMdMI0UtkEUg94Dvy3fKs/IJPEWLBUQ
         UU5+JRpXNLfFuODStuOP7Z7beSqPMhovBftPt1nZFhe/uePa5CUgF9IPySRWEQxZdLE2
         +yHgqbmXdeD/u8eKa0odyvMQTyk4UPHOU8m4yjK0AxBfgkQN181hGhhEHv/FQgbUkWVz
         RITzfqJoO3MIBSdHWR2o2t/UwglZYr97kZS0YYD0k5sXwUAXqkPAStpzylRnEG7PvWdv
         Dsnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643729; x=1797248529;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3ncE0+YqUZ2n8QSfvNVP+u8pCFUe7HpWOeXQcsEZAN0=;
        b=1Vj8mojYI1XVazkKZ16oLdcf1KkfPpQvfP4PjVgqysGP5qaGjPqSqNDn+O7y30TFJ7
         y/22pP0Vt8i9fiQWjsmBeSljOccvDiMM4fY43HzWD+KvvUtWyDIvOaA3CGnWCexHoSLL
         mtpak5UUn81DYjD+z9CHZ1Rt9UYtENdcLaRQD6jDqUZQ1BZabDVfPYiIGcb9jrRelX58
         N1Krs/GecToPgR6GnKezCMgNpAqQaPSzkt70jJ7zpUEqKMsrVU72PLub4b2QZcG8oJ/X
         wqi0gXLJEA9hn6BAqTu4g3xXBcGas/R+2m3h/6rH2LqBs83LjYqL/3PD5mjO+Au1xIwG
         RZPw==
X-Forwarded-Encrypted: i=1; AL+hErG9kJyT9YY7T3/cuS80BVN/IR+J7L6ECcitBjS00/U5VpmYv6QkWac9EQBOBxaHP7kpQaeyIBTH3ZwPEGY=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uElWs/2xEnHi/nZ+QcBhspip23hqKHHsmX7veRTn+CnrqT3EtVw
	fId0wW3axNDYVUWxutHpaIjbYIgqdC+4/+CjugMG2SaAFnFJ0kMGUEHJ
X-Gm-Gg: AZFdTZfP098h8HvtqEZgJLjAI0HGaYCN1MR+VKCSc/gTXgedpnS5X84Dz63Z0ajKhHi
	+0E8K124duafc3HzsgEEQ4OEmDjJcTGPzS3RjqYs3gXS3XJtvolHX39QZ1DMPFJvEnTfwxJnX2r
	mrohG/YVZ/YCKIZnBzmQMh6Ug3mO54m9oxebwcJ4+JriQHhyqcbM71YCgah6bxPhaAQnt4fXmFn
	N0LVpGxPSbL8wSUm1Uv0a1L9u9B0PnvpPW20F2UAvB2cYPydOW1ajc1r7Z1CFBME38OUP89N6a4
	nfj7w2fBrnjv6ivQO8OVxW4++Ehb1I/Yx0f29tjPTfwLyp6BeCjfd8R1Xy0H0wQEljRIU0Kc/7I
	A1wLWxJXFPeQ2TwTg1X3+IUEZdwXwQNoQRaoZJ5AloknZqWxASakbxX9NDjna5dXkEcl7OPk9Zu
	a2JzNJpYZ+B9TjfbDY93JvHk97R28ZKu6B1sipagA8INLZ/aUzpIHgEDoaAAluczlqO9S/EuWHf
	kL9Qbsty5SF22fuTCXRcdkZLjyNsPCuu8huoF6WlD7rt9sh30o/ckr5sdycs6t4Mo0f6XZVBwxN
	TvoVISKKy1tL1/CCrgX+62leassoG0/C6YijHXw6oYa+nESpA8dH1FZL7wRx9rXr8LT8dbDX86p
	0qsP5UoJBEs6vRHsTcmEUwifwzE3iabxaytwWCQClkqESDg==
X-Received: by 2002:a17:902:f60c:b0:2f0:94be:2224 with SMTP id d9443c01a7336-2f19717f66bmr94065115ad.26.1796643729286;
        Mon, 07 Dec 2026 03:42:09 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da61sm48491605ad.1.2026.12.07.03.42.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:42:09 -0800 (PST)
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
Subject: [PATCH 1/6] ASoC: fsl_micfil: Fix regmap stuck in cache-only mode without runtime PM
Date: Mon,  7 Dec 2026 18:41:38 +0700
Message-ID: <20261207114143.491580-2-phucduc.bui@gmail.com>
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

Fixes: b5cf28f7a890 ("ASoC: fsl_micfil: Don't use devm_regmap_init_mmio_clk")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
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


