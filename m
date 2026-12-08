Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC5EA606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 11:12:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iptfQl9x
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkGXQ72CNz2yf5;
	Tue, 08 Dec 2026 22:12:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1036"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796728358;
	cv=none; b=Su+Q8+Hx598lubKJ4UWAhiRWqiLCHUTkZo828WwlSStyIZl37fWDevYU33g/17jmXUCUGXp+3Y4QZ3rqIIla3IEdKBTz2g8NOQHRcl/3p2C6w2aNFWBXqd5EADYZ9gDat392ccXYq635TvyhAyPwglf+mtCui8g/hA9fHgjxxZys0kzUehmR+NI6Er4Oc++xZlD0ugnihbufv/bdIv2c+3qygNZXqQ351tO0yAaiiHk1OU11/UCUPRKk0VqkoDs/PzwLpyyOd17dU/yXUCPCM58Zn3YwkM7o+odaXw8PCDpe7x4l0Y03xe36RwQdQ+YXhfQbI/9xA22h5J6FIH98nA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796728358; c=relaxed/relaxed;
	bh=rda8deqWZcOl0HxPSeZO/YHZ/soztbALbYf/JV4OrYw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Y7HwGioCYCHBQuzX+09g+z6TvDeQaURLYy0gJ+HWk4n49JW3U5r/8PoDTAwge7z79HUQec9JZn8/ekkAWc+mD/PwTzzaF5GehM2EZXhptt272PVJdIFn8C6nvkVmAF0gwEW0xsikLYlsiWR9dYrKdYKSWeWYbLpjpfBSRHMEqh80mZzAF7tmMBWenVv+O2efCRU15zgCLe9q3ifJ2s86LFTPIVbKFAczugL/AlGl2zT7+61x3hAb+Uhj9PEuDRnOB6wt2CQ6BDYhqY2IxlpjFRKFSNrq5zeumC1nTDzo8HaTHHFt84u9qx/d6ulHCiOGPirbA1oysc1BKqvRSTEOWQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iptfQl9x; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1036; helo=mail-pj1-x1036.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iptfQl9x;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1036; helo=mail-pj1-x1036.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1036.google.com (mail-pj1-x1036.google.com [IPv6:2607:f8b0:4864:20::1036])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkGXQ26Z7z2ybQ
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 22:12:38 +1100 (AEDT)
Received: by mail-pj1-x1036.google.com with SMTP id 98e67ed59e1d1-3b3a42a4bcdso2142194a91.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 03:12:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728356; x=1797333156; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rda8deqWZcOl0HxPSeZO/YHZ/soztbALbYf/JV4OrYw=;
        b=iptfQl9xLEVhyg+WjjYfJIkn3A5RvoCDXECCxYhCtzZ7ze4JwTm6BfpDOGpUOyuNPY
         05rtJWL8ZunrjyVvz7lrw7Y+8t+5oKOJ04bjRvGPY+gfit6SADC3hemyNpghMZhhMmlR
         UufH0haqnNT1NU7G5KsLCetIVOqbf6vyArYKOB5olYdZOojlQxNu4niytycH/dR6aEOz
         6mm62P4ysJqRoRLJE9nXZKDBbv/cs6d5ym8xCo5F2Odt1mi/oKt5/JqF8ekaQslwnUP5
         UiyeJVrYnEtl86ERpb1wOpxSJahpWKpk5CMYZwTuVI7dcWjuehh1MgWk4+GwsWAxIi7d
         pElg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728356; x=1797333156;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rda8deqWZcOl0HxPSeZO/YHZ/soztbALbYf/JV4OrYw=;
        b=ltYMKisFqDRrIWY/n5PCQK79xx/qp8v4iHviER+DAGN9KzCYcxf7uNoCbzK8Y0W1JI
         5hmcJv4kwO0E0d/xpPm3nVg8oT36FqtfhXdtW3c4c1HZFSoF4hrC28KkSBspg8tnbdQP
         /ewy7d0cKlegY0ZRALZ1bK1n8pWrde9CCCew9h1eGuYPMZM6NRxg7HAd9qSrVaRhPGih
         Y99fdsk5nb8ozEKqxBySl8fjEnT1sA8fKXIjliQHgFv/vw1SSWYVT248vrimml6373x5
         y98lO+GwL10Pqfn2FXfBsbN9Q2LgVeVtF4RaSnWICelnH2fzIeCk1DVlwMU0ApLPeJGG
         ApRg==
X-Forwarded-Encrypted: i=1; AL+hErGSh0hi0YGHEn8uUNhUp0Ea5zH8h4RwxWGqv8dH9iOD8lF4Gj1qZIqtvccp4XJJhJ/bR9zBgTDsP4fpJp0=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGUtvOGlHvOaFSNjIfXYSBOwhZ5PUPVTFFiK97uRnUwThCp+8wz
	ZuG6YBkxUC64QGMalQ2f7sUyzjyoDke/onZDUVR2itX18GRCFd4GKn5/9tXBeQ==
X-Gm-Gg: AZFdTZfR2uMerXxr7LcbUhGv5Q28KyLA1N4Fnr5xLK6owbz5IvQ3ra/8c2xOoFP3nmS
	48eqvH6DthLenmvxMq2P6nqg7iqFcGCl7hfzZe/TeK7ndCcB3E6yExoAEJpvDA/jJl+4+vfAhfx
	jPKHDFfsQod/XMSpPLpehGgMaglBRmw7+opYc0CqdJyvznhan2YqPyJf9O0v0wWjkElUgOayxGT
	xdFQOD+rdSu3wWoYvvfJNMSRX/DSZdH5BYVP9XNsWV/gwNtl75ISnFXXDyrqJvnrc5WFNl6yQVz
	jfR4xC852dAxmDtcg5eFjdIlLVHo+iNt02QPepD/NqkeVveurP2qguZseg5RWLl6JTY+RLOgXbr
	cEK44FUnfBl2ap8V+pTwD45ABRVCmReNZ16nD1pgGujkomIa3J3spoGxbcc/EnMV0l4bhO7nY6s
	f7tvCQOAPd44ZKWf86uiYeEw+oNa6m2me3BsvCInh4p447ywvZk/WgxOsj7f3if7rwl8rVqpUCa
	qu4o5ifeQ6+LbtXlMC514LUV1wgZrmpQeE1zNrJysFiigSECF/3aJVgnQoU9s8/RkKQEg1s8/1H
	tbfTQKPiGyr5fKeecRUwhcPB5QRuluJjVqL2EdhPHChtOYxT3HsM1QKHYknGtKI3xGk+4Ajeaox
	l+qwhY5C28xXSFy4P/cqHLoyXlLiN0CgDFTQ3iIPVLhv9hUlHkYvD6xfUk3QKzlgFLA==
X-Received: by 2002:a17:90b:3909:b0:3b0:ae41:2711 with SMTP id 98e67ed59e1d1-3b5e063ee26mr11642132a91.24.1796728356124;
        Tue, 08 Dec 2026 03:12:36 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd8c7c8sm3845968a91.6.2026.12.08.03.12.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:12:35 -0800 (PST)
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
Subject: [PATCH v2 3/6] ASoC: fsl_micfil: Fix clock leak on remove with CONFIG_PM=n
Date: Tue,  8 Dec 2026 18:12:05 +0700
Message-ID: <20261208111208.58926-4-phucduc.bui@gmail.com>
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


