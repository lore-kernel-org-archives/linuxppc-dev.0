Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B7F5606A321
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 00:11:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d6h1CT6B
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqWR65TxHz3bdQ;
	Thu, 17 Dec 2026 11:11:14 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::631"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797466274;
	cv=none; b=MCUz5eQ2L2yLH9WQ+2ewIT9tf3UyTT+nT40EsB7YnZmQ6y+XxV8N/5UgETJI5qT6e1CB3mDVp8U/jsFzm+MjQUhgAIDQY9PFnhc8JzenBl97k1G7qOGRDvI6Qnm96wp132Dx+rQEQgqBAGr6qxVMl5Swu1KxpCgXnvMzJb/T3VNt/LZBLhamqI7wKqK1t0l0RXnsEkdbaietAOgZPeSPEUSuUhy8uhHHxT6r8Kq2CLiWhhxUQSg4S8eKZqo4XGPTztT+VG3XqV1nVuFO9Ubv+edei9EPFVnZosE8G18SkeldLLgwJxlhFAIvHH7CR+zXwn8Pk4yYo+xAD1aXB/rN2A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797466274; c=relaxed/relaxed;
	bh=d/DNfBA5Fh4BXeh5vtryxiqh4fHckeMgaERzK9jivn4=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=Bxc5QJpDR2H8gSoiKBu8cmWE/wUgaVQRxkzGJ8MfUDYX0jxju03jGpMNHff2sLIevi+UWsam3msTz53ZPBzFIOtpe6y3bKj+hSqurFZUwSYNOViuL8KoSQBh0FIlhVV4SEHl5jpbrRCcY+cNO+ruxtLntEqxW2cMxflcGhksZE+vsJ/LE9TKjbBAj7ZVljNMXn0BFvzr3WH/bnjpk3/Q2FXCHAwLQKFPwXF+JgcvVFs3gbuU4OulHXZJp5M7zGx4eqApeQhnfXOCuukdhySFOM+0nGtTH17tyq39mlU7vwhxZTpkDOxnS7nbyll40IdmWL985YjKWeh6V5zM0QgjKw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d6h1CT6B; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::631; helo=mail-pl1-x631.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d6h1CT6B;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::631; helo=mail-pl1-x631.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x631.google.com (mail-pl1-x631.google.com [IPv6:2607:f8b0:4864:20::631])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqWR60CQZz3bV5
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 11:11:14 +1100 (AEDT)
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f04e3bf46dso1164085ad.2
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 16:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466272; x=1798071072; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d/DNfBA5Fh4BXeh5vtryxiqh4fHckeMgaERzK9jivn4=;
        b=d6h1CT6Bpia3b0CQGHOdjlz/sg/HAj0XJRkB+tWLo6rHaYNtMRnmOot5M0PpMbvG2S
         YyCECbYwV3qSd6Ib6mKXdj0Z7RJ75BkGU3pQY74p9tpUb2S2cUHKKOPV1TuK/QhPnG4f
         V0Wld7O2vaEBTfZTHArJhJ25QXmNc69QcI5HP2yyCoEvIlwfDJsRgd/kekMumg01egTb
         rGTcZGgr0z3yu1SIh9j7Pcp846e2e7IQ3kJKx+stYQds4+w8Yw9CGa3/XQFmlzyVUjcV
         eO7q8Ju60J9d9kxis5Sqd4yCw0NblbvZRdJoGf67e1Q4T9ORjsr4W3A1QpNMYzYU+MUT
         qsbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466272; x=1798071072;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d/DNfBA5Fh4BXeh5vtryxiqh4fHckeMgaERzK9jivn4=;
        b=MlKACYzm0IPQpJ0EDT9EDC/om3Neua8b9PaQTv8j0oo+ljkCPjwBAoyJZk8ArBkWzB
         gS+4u40CMOpnKC8MYCndBMfN2dgRhEpRH3xJeadCfVmf0yAQUx5Fnnrrjt8GFpS4lAEq
         wJfM156scsKZaC+OYRrGOooehwogQ5ve9GakeZGU2HzI7luCD/JWfyrD4Hc3SdS0Sjqi
         WLvJicvnKAqudk0zZJ0JVRhBNoH5xDxhcvjJvbPyuSvZ6+1gdY2HUL4NgmpQ7Pi1cOrD
         YRewJLMhVhsRO0MBY6Nv71M6fpDEvf/sArsee6ihYgcdevvkzlqyK7xTo2rHP3RVbmsi
         kaLg==
X-Forwarded-Encrypted: i=1; AL+hErEe/HEfqtQJ+me4lDc7sSOJR2NC0hzCY71HbjSIJhMdDmKaJse+A622ZZyfmD9TO+LSJQphlyo+9HVh4Vw=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFfr/PNsn3ofNeTE+LBa+m7/EQKIIQX336IvaTgvnGab8KY6EGI
	PcQ6JujrLwsLVUbqJUKNrIKTC71C0fSLYUbUTWQdWYhQz7BOkNjEqdgq
X-Gm-Gg: AZFdTZeguItswyFQQM92UIa24Z+0LceV0Xxlcc1OD52pRg2DuAk83qti3kHyfKx0p7e
	8jZKtwSl2Jn75ux/0ynKenJS0pO7W0NAccUhQ81O78oHglafpu3WWgNAp04slI/4U6YnflH0Oh4
	9aWZzENNKZ1cEtuBUHE/IjYSRRO2VdWAuggyz44LhKo8zR5rUx5Pb8XoTByyB6LRy+ygDmwlqWV
	1jH//9U1E26CB/8f5akYhON2CBsWXa/rznwwytnkRbE/Xb+CiMpLS7ePbBlF3m/5HrM0vwbNtKr
	6GP4SoMuvE28zjfszcUKD5cjSK757HubseS5CpG16MfvGRS2b5r0BEfk2YuKFro1JaZZ2Q1V6+P
	Xj3zneqDnaZH816hzsiSDoxyKXbVSuLaThPIk7x/uL1N+qH7zG1dv0BispS1m4RTiztWUjJ4EIA
	ZHfwrKCGBZb+nXQ5N0gX95e0O85TByb3/tCscB8MMVELyxyAbVHDti1PHhGyd9dX7yT6BhNivoZ
	6uC64q2e5cNjG2oHvypTyW2czKyyqeBY8ugH/8wcnE6kMcxXt39rZlp34+tW3Jwrxlthbg4+4PZ
	dGCQZMnBoOwgir2y9CJmNVdid9FuM7sef1hl2ktFipU2ZswIa9cQsZWpgUGx8+lPZJbEdFru/ib
	ri4HjjM1M1z2YvKJOmzLheGfxDNgGYj0osZ3S8s5DU2rBJ+OyGDK6zolbLmeIfBE7FSrO2Qed0l
	FdBZdXzVDASse1e/gIJ0fkP41LLOo=
X-Received: by 2002:a17:902:fd83:b0:2f5:3364:7270 with SMTP id d9443c01a7336-2f548cc7b6fmr1152565ad.41.1797466271902;
        Wed, 16 Dec 2026 16:11:11 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:cc19:40b8:6400:d405])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f54078ff43sm4516735ad.18.2026.12.16.16.11.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 16:11:11 -0800 (PST)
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
Subject: [PATCH v5 1/4] ASoC: fsl_micfil: Fix regmap stuck in cache-only mode without runtime PM
Date: Thu, 17 Dec 2026 07:10:46 +0700
Message-Id: <20261217001049.1309-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261217001049.1309-1-phucduc.bui@gmail.com>
References: <20261217001049.1309-1-phucduc.bui@gmail.com>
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


