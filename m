Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B301C606A685
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 11:12:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AnFUStmN
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkGX83FMvz2yRP;
	Tue, 08 Dec 2026 22:12:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::52b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796728344;
	cv=none; b=mNy/QKUh63z7F/ReocTGZ9TbYKjYjqFf47DjYwIlmBPgmU2+SkynU8XTnEkRzhdddgWoqcF3ls4dnfopENX5UI22jiJpwTHow+5Uh3sQjTFF/h4hdsqd4WaO6nkL8hQqgc7LY+MBmjhgGw1FlRb41D2/LuUiaUG6uNneFp2F/VHMozEwyU7//2Du8V9X0Og7SGs/0UsITA2H9uNHRh/jkzuCNQtRJHV8gl28EuSRuyOpGT13pRSxhidGFLewxz+0MCFDxhx8qwAi9QA8VUN+5GBQ65czb9YShjAguZIuWc+TkmevHEyfsBCBBJiJ89WkaJG0noXxwqM3ARmnBRYLSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796728344; c=relaxed/relaxed;
	bh=awJGb9H82Gy4cz+2v97YagVZhyJIIXP3aAdSSYCzozs=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=XMpgOuoqWtg8IzNzFnY5/4LCchiXDql9ZMN5Vny/lmlckWkeQ2iMrJqD0JhnBB39VXXQy8LoHeTFklOGuHTt10+g+c1YxOu6iV77n4UjdSZdQ5T9RFt6Rc5EaX8ArAyeexNXDfyglpY7vUeTvJ+bIitc+PUzv9Wybge7Gugb8EBdozc+apVQh3ibw2zTRNHQbzZXI0yvmthfSUrDY+XKJSMaF7+LfCXx5PknuMsH7RhdRA+TSdtpsWkOeBqA7z0WSO7ULluErOziThaQp67H6na1zLK3n50ZFykV4Nu1UVe5KYqX0W4CwinHZ8zfhcOLNWL9ypdW8HvQy2p91OJjSA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AnFUStmN; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::52b; helo=mail-pg1-x52b.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AnFUStmN;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::52b; helo=mail-pg1-x52b.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x52b.google.com (mail-pg1-x52b.google.com [IPv6:2607:f8b0:4864:20::52b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkGX75w1Zz2xqL
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 22:12:23 +1100 (AEDT)
Received: by mail-pg1-x52b.google.com with SMTP id 41be03b00d2f7-cded3aee68bso468845a12.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 03:12:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728341; x=1797333141; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=awJGb9H82Gy4cz+2v97YagVZhyJIIXP3aAdSSYCzozs=;
        b=AnFUStmNrfjErLemrZIbiYhfbumndyQIvTGI4TPtGyh2FnGS0XS6HYCBarfGo1ZG/c
         KLbTV1kGe9T0tPb0bgLiF7kiZnAhSPDqy96bF+bJibxts4r2j6l5VZTjrOakZyMvni0y
         5lQD4KzeY8rzxzoEfKOyWTC0b4ag8iEPx8flKAZt0/h33fv0PKvQUl7fdQx8sUTajkyB
         EheLvLMjd3hjPMX9Zt3WGYpMv3VWiX3VSw3YSOF+CoNTisvrd16M5TeXd7fpCFTdsSiG
         2zQeHTiC1oWInCa1s/XHyygUqwC97Wg1b5k6eShtikz+j9pkw/noLHv2n4CqYHz0sent
         66pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728341; x=1797333141;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=awJGb9H82Gy4cz+2v97YagVZhyJIIXP3aAdSSYCzozs=;
        b=Qs0szWU+m1XB0NOGHHItJsOJAk+6+KuOwbwfdjLFW3CKEdF01Tpq5mWRbjZZbswsvH
         TrAAJbbS/rs3fucjarM1/YIHh0tmp5LVhhBXs/0eWe4VKL+0EHAzUO8okMzVlDgq2Fx4
         gPfOkHYXRinAQwaPZQsLUKR4hbMs/0s/U1f2QDtNn8LSrO6IaHTT3SHDjhsNE0KHTcH0
         yKd9TDrq1HSOX1KtuoFRA8DTtHjDf/tfBc/ZVismvGXcb3qpWtxXZpccaiHGi+A9f9qg
         BKm5xqWHmPaz1nZozriQFMUuuXRaIfvJ1JaRdpjFzGQL4ibKRMD86GXYfDjtHPQDw6IB
         NB9w==
X-Forwarded-Encrypted: i=1; AL+hErFs9uDtalB8CokUWEKXVbOgBXWsjRdJvkMUtvDGTpRUfMQGyVZXx9Q3qpvp7bjbsdaeprBDCdiJkD+T+kg=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEbsGxInBR+2oK4YuoomEZ+e/qxQu8QsziH8opr5sHrWpK6D7dH
	qdKl1wXW1TEreeNpWwxDKNUIsQLZHcPHUckNGMPUYFhSyOxAmM4bRmGv
X-Gm-Gg: AZFdTZdd6nPvAL2pV73QBv8VMF2ykVgQ1QyUT8Jf58lG7/gcrFeUdLZXNw8JNwze7TS
	bSqztN2kNPxIHiZTmJOy6InziaXquJj0/sxHccbUOT1HW+64WfIDIs/pLiauTKptAvxnPW94PqO
	bI4oM+v0fiLvDIyAwVI+GY73A6amq2Dc8oBjERGQY6XY721CpMqSvaQfPsvmjD3oJ3eC9oqal2T
	9GDGoJACK1Q4KIiyCnn17fVVhtF9X6ECMEDCPdmmGsu8UNN01gjulmcEp/WLX9oi/TEbbzcgPOK
	PRRXmdClBxxcZVR80jQvLlaephxSRIQnLL47bLfsyMp5r8Zi2CyUIWJZG397Dz0PJdJQEKf11Ob
	7kH/833yUgylJ6jigW8uW4Zd2t6NfyblyXwzAot7PjXtNHL7mmLx//cK7bNRH2wPr/PpWlEgDIK
	ILUskfFWsh9vb6w6w1yuOICWI+E2KohR9yJ0KOfn1mVjI7wdDv4TqESAs9DOmlgfk9N/a2GkMzQ
	6mUR5s8Q6BHGuLQ8vYJFgY27U8L9hQ4Fzl10lWrIJy5oQ1CIsvOHKRFoEFPD70OLJZf87oNc0Jz
	9m04OmeQUPfTgFzEKz16iVR7On096gUHmuiGq1FKwOJpeE5klm5DyfVCWYh20ajrWrwod98W4W1
	5KQYU6CCZqwBgFwfQ1BgbD8XTgs5lnYhKRO9f6JGTwmpT
X-Received: by 2002:a17:90b:4a4c:b0:3b5:29e:11aa with SMTP id 98e67ed59e1d1-3b84bd9b89bmr1333650a91.43.1796728341490;
        Tue, 08 Dec 2026 03:12:21 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd8c7c8sm3845968a91.6.2026.12.08.03.12.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:12:21 -0800 (PST)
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
Subject: [PATCH v2 0/6] ASoC: fsl_micfil: Fix runtime PM and resource handling
Date: Tue,  8 Dec 2026 18:12:02 +0700
Message-ID: <20261208111208.58926-1-phucduc.bui@gmail.com>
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

Fix several runtime PM and clock handling issues in the
MICFIL driver, simplify probe error handling, and improve
error handling in IRQ handlers.

Link v1: 
https://lore.kernel.org/all/20261207114143.491580-1-phucduc.bui@gmail.com/

Changes since v1:
 - Updated the Fixes tags based on Sashiko's review.
 - Checked all volatile register reads in interrupt handlers.

Compile-tested only.

Best regards,
Phuc
bui duc phuc (6):
  ASoC: fsl_micfil: Fix regmap stuck in cache-only mode without runtime
    PM
  ASoC: fsl_micfil: Fix clock leak on probe error path
  ASoC: fsl_micfil: Fix clock leak on remove with CONFIG_PM=n
  ASoC: fsl_micfil: Simplify probe error handling
  ASoC: fsl_micfil: Use devm_pm_runtime_enable()
  ASoC: fsl_micfil: Check regmap_read() return value in IRQ handlers

 sound/soc/fsl/fsl_micfil.c | 108 ++++++++++++++++++-------------------
 1 file changed, 51 insertions(+), 57 deletions(-)

-- 
2.43.0


