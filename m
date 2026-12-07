Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA9B606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 11:42:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wpNZigWw
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjgF91yLkz2y7r;
	Mon, 07 Dec 2026 22:42:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::62f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796643741;
	cv=none; b=ov8ZXmjlXB1EaOHccMePVVg+jgGZJ+8dKfu3cO9VAeGU/Wz//yE5zr9SgT4Qe1GzHtOzMlBk2hd2TiTJIbuHFfWvU0xDeKl6pR8I6O9++QLLQJNLwBEuYuwUhUM7O7gZoD5oiWTGknGPFVv/ZvGKRK/MWN60AznbDeu0M+xJgYMirgtCWLXnMWtz6364MPHVjNKUHnfDKaPBSGFksuWjxo4cYn5/QfJJ/z3bHbFx2PABsaq5eVPb/uTobGnu7n77k+HX2210xjdzptuWsLuUK4O8hyYj1RmKNp1CpNyiuXshnS9lSwqshHtLtMK/YisKUfFA9WbNJS3zYwjzXnbiwg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796643741; c=relaxed/relaxed;
	bh=rda8deqWZcOl0HxPSeZO/YHZ/soztbALbYf/JV4OrYw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=N7UteJUJCMQQUuc6JJ7HsbiiXtrxa6tm1McDQmlvwF+xZ56N4yWY/hF2OOQkmR5YYLsVJpzpTKCFSBs9pM/OORemiiJzCHojPB0itIMJNb+P/+V35w8BbOKAe9rDzcOli8gjY9J4AcLGETgZV/dy50fnXcJksx9T+jvvlkUEq0mrZSTN4llX4U+LRe+YXTBH04CDKDTAui2juO5v8/EPm2YSPa/AwnL9+eNHF9xlW0ikVSAbT8RBB3wimrX5NNM+2TnqpXZfWtFanXzH5AP+c5uS0v5VW9CjHisZQDcIkxiCL/esSn5B6oSXmtcPZ2J8spmYGCej9mtLyrhhTGlzow==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wpNZigWw; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::62f; helo=mail-pl1-x62f.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wpNZigWw;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::62f; helo=mail-pl1-x62f.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x62f.google.com (mail-pl1-x62f.google.com [IPv6:2607:f8b0:4864:20::62f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjgF841r7z2xNC
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 22:42:20 +1100 (AEDT)
Received: by mail-pl1-x62f.google.com with SMTP id d9443c01a7336-2f03920c477so28085455ad.2
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 03:42:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643738; x=1797248538; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rda8deqWZcOl0HxPSeZO/YHZ/soztbALbYf/JV4OrYw=;
        b=wpNZigWwhE59lOkXKZQ/o4ac7e3wwwRcPloOZfnFlLydp5NbbV+Df2ncoO6hw/oOfa
         E4o7dD3JOFrKttrOFKZ9pdLCfp2t3ZFB2uhwJoJZuPQeNxV/x0XNhjasLefdPgeoK8jf
         2RayKpuAJe3rdym9haYc1eV3bNxF4MlyIT8+y+ZRrKlRQrv11GKrgUlxWsXZAbUwzbnG
         7OCZDBXwdnvYI0krKJL7KPUZ7F9RcoXzsFFDcgm30SnGYt7LnhhbApjop1vSKriAuQVQ
         JyyX2wIbJ6WZ0XxPCpi45LqF3G5oqlI5T5R548gLG1Zh0AdaDj4CSC8S90llu2MX4J9m
         so9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643738; x=1797248538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rda8deqWZcOl0HxPSeZO/YHZ/soztbALbYf/JV4OrYw=;
        b=LfMQRbmCMBDx+T7Ze35D00xR+8GtvcRoohnOuAC6ghG3iGyV1vpmjjLX1thB403r3S
         yUklL0dLoe715yphmzsRt0mMBDeA6j7aBw1I35K6mpiqcg9uQHEcRXbKiXwXfPsJhrlT
         ABvWeTi0W2Qu+Lp8wBCkmPzBRRy6BONOEg3aCg2OsyurMX4PxGQ8KUvZYL6miYcJ/xAk
         dcl09QpkUUxP+c51IXyDH6CHX66vpJbPiLiFc8oKMrWvSWVG8r6LXpizwSFDtf0UPLw0
         OOMHGNlfxXXGoVvs+j70vbADRPeHvrwrhGsuEDYHimKWJ8Mbrzev+bgnTc6wM0St05mm
         xRpQ==
X-Forwarded-Encrypted: i=1; AL+hErHuWiOaXs3Ol9HkhkvFQzBVL+oosUAxe4NDWxAXOpv8TuC9HGkViR72+NrWzpQXKo7ot4E8w18YdL8vwRI=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEzvFY9Lh1yRSREMW5yo/oAib19GYH19PJZ55gqnNvp5dVckicd
	mMKSXetYZwdqQnkqz8wku+7N2BC6izvRaFhnzj1U6XDXTzlWtmtumBNi
X-Gm-Gg: AZFdTZea7s3ibEnisLpYVOxFzRvh5ToqADRqrW830YsRjUkaaG8qY3KzoT97LxbNzdN
	SLTWzVOpK48FvkLzkeyQ8lm8vWm9yvyVCqRHGDkeYdgOGmkDZokYmUHWNIV3YAGMTeEfgYdM0IU
	3zwu+CNEWpKXzEY5uAaPH8H1jbqc/Dazh7mOIrLECBLwsLponFvEDPSUm0p9t/OSYKyqc+gjEMG
	/UfFPY5SuUZNYPAq6IceetPDMNvC6klLDrUk2kdDibYn8DOdTr9ag8fxA8aALwNvj8ZTmzoJEHm
	w9h/MSjoitTRD0onUnVmylx/aK5FTBoZA5rA3gTKgVSWMlgMZrB4OeDckQ57DRzWWrZQC4NMRUk
	JDUffp4AGWeS9UGlM7qgis9wjUNjY1jORIm9KFKxRw9P20XT4yfpJImLj1mvlmG4N+be/otssf5
	G4CZ5tOpq1N9+mVS3QPJ1V9T/KhptZ7NUjAGhwaRp9oJFb1aWSUdy70enP4oEK79um/Gu/+vFrh
	6Ppx9hJVLxXyzqtqg1n7p9DaivLHxDRZTIlEKjYOhLvKcbOzVSP0yxtwrm9Lp0dvCND8DirdQN8
	6rITmrtq4DDfZEoJpASNRJj36U130sWqnSuN2676ZpC8XNv7R8R+VoeuospIx5u/oH2NANJsAYy
	L+6AeUTsA6Ew3JUg5OZcPddgCYPfWapGz5C5WTdhvbAmj
X-Received: by 2002:a17:902:e551:b0:2f1:4efb:5636 with SMTP id d9443c01a7336-2f1ba25a8damr106716505ad.61.1796643738350;
        Mon, 07 Dec 2026 03:42:18 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da61sm48491605ad.1.2026.12.07.03.42.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:42:18 -0800 (PST)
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
Subject: [PATCH 3/6] ASoC: fsl_micfil: Fix clock leak on remove with CONFIG_PM=n
Date: Mon,  7 Dec 2026 18:41:40 +0700
Message-ID: <20261207114143.491580-4-phucduc.bui@gmail.com>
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
fsl_micfil_runtime_resume() in probe are never disabled, because
fsl_micfil_remove() only calls pm_runtime_disable().

Call fsl_micfil_runtime_suspend() on remove if the device is not
already suspended.

Fixes: 367365051b06 ("ASoC: fsl_micfil: Add fsl_micfil_use_verid function")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/fsl/fsl_micfil.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/fsl/fsl_micfil.c b/sound/soc/fsl/fsl_micfil.c
index 976cac4ba383..e5eec68d0d91 100644
--- a/sound/soc/fsl/fsl_micfil.c
+++ b/sound/soc/fsl/fsl_micfil.c
@@ -1692,6 +1692,8 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 static void fsl_micfil_remove(struct platform_device *pdev)
 {
 	pm_runtime_disable(&pdev->dev);
+	if (!pm_runtime_status_suspended(&pdev->dev))
+		fsl_micfil_runtime_suspend(&pdev->dev);
 }
 
 static int fsl_micfil_runtime_suspend(struct device *dev)
-- 
2.43.0


