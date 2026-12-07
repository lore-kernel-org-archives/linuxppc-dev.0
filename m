Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17658606A322
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 11:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mCR8rk6b
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjgHD5pGPz3bV5;
	Mon, 07 Dec 2026 22:44:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::62e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796643848;
	cv=none; b=k1uOX0APgnzrR9LsykbKltmPjNWAOuoE10NZMGQMVBcLQuctwHWgwmmspn11YxNyReeeJhZwJkL930J1SJEKIKIrK5b4kNY95m+CHiPDCmg3nWghu8vPuoFk3dBv7m94f2Lyj0sgX55thsM9eNEZt2C9epg5UNk85lds01kH35/+s0hfOBq7+DdUGc1dFX0yrOL7E0FbrHKGR19BenCNV/j4oxGABncGLnK8mSFErOuAkdwBbDKFX2NHdCrkEIhVo6XY1FGGuEObgcC6T4hdSM6yrNgW8s+GHdnJYd/dOZ/FcSUAgdxHV30fZ4vaUr9SOjkWFnzEheHDQtOtEht58w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796643848; c=relaxed/relaxed;
	bh=Ootd4KUNxyWjv1tNvi+7NDa9PFhLMUgbwroaVATxNdg=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=MFXNjtqv2E8IqQCK3t8eUYvdtQGazpaFDLEurweR9ORpSHB7BZLYMjr1k8O2t62+KA3QiSfTH/lpB53Zd0IQV5InTpAksKTa5vRXptDfn1VzmLEOCSd7triWCoTFWN/LYXh7B1pMjlgai6Z9uG8UPLn8+76lnBqAb3lxMPzB+9p6lz4z4FUInxKIUzhDcOYWZibywZcKtGx3dStne0MQfGXjm0pK/ujM/NXGcjSKh8H7M20nW3XkfOOeYQ1XlO1OOHmauwwXjvTJP/8xSWRCizDGfjt6GJsRuzb9maijScjJTwPDCOiHvv/YYQrqalZJLDlt/8MBc0dmR2dvAaGs6A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mCR8rk6b; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::62e; helo=mail-pl1-x62e.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mCR8rk6b;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::62e; helo=mail-pl1-x62e.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x62e.google.com (mail-pl1-x62e.google.com [IPv6:2607:f8b0:4864:20::62e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjgHD18Kdz3bTj
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 22:44:08 +1100 (AEDT)
Received: by mail-pl1-x62e.google.com with SMTP id d9443c01a7336-2f0464dd6b6so19396305ad.1
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 03:44:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643846; x=1797248646; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ootd4KUNxyWjv1tNvi+7NDa9PFhLMUgbwroaVATxNdg=;
        b=mCR8rk6brivd7D3aDCR8tFXD/TnIv2CrFVA7ZRi6PxMcSEvBehj1fnwHXtU78tOTSw
         9H9SjdvRKWh6pkiN3k+/j/GJYX9VJvxyuexbj9phNf+/BA6Z2F64Z2YkPsNJTvcpIGG1
         FSo/nkmIiqeCF3xLC9oGvt/Bz6K7LcBTxUzuEHQ8xlQCNxVy409hM0/TbAueqKZJfnMz
         gklA4XqBmik3fQXWry1JavwfybTQQPMnh5yWDdffJdaPNVyadIofl2F4UusWZLcYSTGe
         5K0CCBsPyznxMD9hXrJwh2vRK5SW3E6ia3eaftkwY37qt47js3kuHBLdn1Yll+M+1zEK
         iLiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643846; x=1797248646;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ootd4KUNxyWjv1tNvi+7NDa9PFhLMUgbwroaVATxNdg=;
        b=YBTbjeBZ/K9cqlAlP2m50/+BB0rRDnwV8v6If2ienq14PGjYPGau7tB4U2yCcwxr5b
         P2y6fbfyHst6Wv2T73t7QqatrgV2Osj1+571jRQZ0cyYgu+572DJ8s4NRy6g+Wc0Irmo
         D0ghIynGNNuxAHOrtnliqmVMluPfaAu3DsZufxyR8uPEwCRYytdvxbPg123FVPxmUaCR
         7U0FKAU44NiOn0Bx6DF0n4YFukMcHavT6wqrBAMurHhV6I9ziZ0Bc/eXA/kiZpqO3oam
         XzFFbw98fedl0GZLRJBS4xgd+n4MEn5T1CsUKA5vkg+FEHqwv1pggTOlivoOfgTXIQ0W
         9CWQ==
X-Forwarded-Encrypted: i=1; AL+hErE/nqv27i7Lg7upBMVcdQindqR3PnRyQ+vUfaF8pmfE/0JmnjI6nKOrzGDng5pSRtg5dygBsJMFCtwqFAE=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGBBhxsC4QuTJ0gUGRthFR62hExB+eJoQtWKXhRi1mUCL04rMrg
	eUfzYYH8SnZTiw/QV+FCiPN6ITb4Js8RdnJ5FmWUOzwf0j62FCdsnzlA
X-Gm-Gg: AZFdTZddhU+on5fK6Tr2bew8sOisRs/zng229dNKnTnafg5zTL0+6n9yhb6uWziBBeM
	M2rjo9s/fB/7GblyhQjxcQb9rBz2+j2McdEOKgZedO23swP7TsZmq/rlbUJ32m/wRU5WJFhXsXs
	R4ihJzSYIQdko7/ImScUFpzWPci0hAlenuyYutL+XRgf92hnWCR77svQ/Sa1hj57o4k4nFf2mA/
	qJsMG4dY8t1aOh7f55i/vrYjHJm/Wxv+RZSb/fUpVYHcLb3K51WGsT3EEumfgRODAZYtdeEuRb1
	uDsWthncAUzbszvLb9uyX//U1FycmeftgXu/prPFTEH3smJ9+dXwu4pguXThl/lZuHSGTOsqY+E
	2SOUIpY8CRhufTtUp49EVwKtY31He9ltq/kOygwUkp+eQLpIBv2udAwyzzcw2r4+Z2X2xeFiknr
	MyPXXS5DXJ09doIRPsos7QYFwIbrLtchRfx5KUTMDnOECurIZNHeRgqkH76/Of/Uyi6n0/SCwm3
	ehZs1PYcFW46cdiOahK2xm6CNCrhX6WtFmRcUuRktwMqXe3oVQmjzH0Db4VnG3NIjJcXD3x25WS
	kW6TiLbLJK95+VItLlvac/mVK/v20eFGB0wA+8o7HYnctR/ASM/vjwIDwUFEV/vOBdk0LRFk5tw
	+KkYlZRaFhUWqTwHTGEx2wb+il9xGoRfIkg6DWXBy5MxoNg==
X-Received: by 2002:a17:903:b86:b0:2ef:f312:b842 with SMTP id d9443c01a7336-2f1ba1c0f76mr100875495ad.46.1796643846019;
        Mon, 07 Dec 2026 03:44:06 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da61sm48522865ad.1.2026.12.07.03.44.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:44:05 -0800 (PST)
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
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 0/2] ASoC: fsl_mqs: Improve resource management and error handling
Date: Mon,  7 Dec 2026 18:43:51 +0700
Message-ID: <20261207114353.491662-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all,

Use dev_err_probe() for clock errors and devm_pm_runtime_enable()
to simplify error handling and runtime PM cleanup in the
MQS driver.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (2):
  ASoC: fsl_mqs: Use dev_err_probe() for clock errors
  ASoC: fsl_mqs: Use devm_pm_runtime_enable()

 sound/soc/fsl/fsl_mqs.c | 37 ++++++++++---------------------------
 1 file changed, 10 insertions(+), 27 deletions(-)

-- 
2.43.0


