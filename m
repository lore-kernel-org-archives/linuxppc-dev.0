Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A285606A32D
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 11:46:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOE/W+nV
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jm78J5s16z2yYs;
	Fri, 11 Dec 2026 22:46:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::62a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796989600;
	cv=none; b=a5AQAUvCPfZi1Pwr6Vdm2LITNUEZd+3vgVTFxzZuSz/OfQSQsbcV5Hj/EuIfvfJyuZDF1X1Jm8RLWlZdHTFTC07HiUkfKcioYGomJGIN9hsJtnI+2nbiX1noYlIAI9xMrRXNdyGAPXNg0/0oafDeSft/V/3lwh+siHMsoY4gXWJmeQRkk8otlSUvh3WnNEhkLNip6aIgTFNCwYA9E4nOrDUoQXVPREPlQfyeMIY+TZoCacyir59MC8Qm61GrDY70+HQF+OnELJHRgIulA22CfnxnDcYCjVU3jNZh9HteHTcFAY5i4sShFFK0r0W69FOjVOHd1m3a8bWaQ9nG0zYwdg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796989600; c=relaxed/relaxed;
	bh=2Q9zNGszRLh4ZWxiDK1ZU6y+bpw9T4OtKZMs9z6eR6A=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=Xj/7p2TyuERO25i20/QwOUmBGcf1VZmt9sXxpn5G5a8tTQLkpe6MdcHsZ+zICDEWUqedJzxTnhWZkvplS9QuZIDd/ZkX4qjIcRBYJUpTbNEGqLnfNDT/rekJB2nPSUlqRQnIfyvzQxguaFsrLiG1dVUP4k2nKt1vVxxIpnYMb2t1usClsRFIPZPYb9lkdWfJOOcRFwgjIKd48Uygm9W68Ud8DZIA5UfyCz0T6MCr9ZRhakyG/FwCnulS+yLq/eBeBZrV9otMADqSbdDwQON0gl46K4bfd2CBDBT1CUhrYfHqlvVtBHtc7225uqugVQl1jUE0GVtFj+Z13mpD72tOug==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOE/W+nV; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::62a; helo=mail-pl1-x62a.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOE/W+nV;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::62a; helo=mail-pl1-x62a.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x62a.google.com (mail-pl1-x62a.google.com [IPv6:2607:f8b0:4864:20::62a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jm78H42jpz2yYY
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 22:46:39 +1100 (AEDT)
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2f0481b35c9so3894775ad.0
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 03:46:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796989597; x=1797594397; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2Q9zNGszRLh4ZWxiDK1ZU6y+bpw9T4OtKZMs9z6eR6A=;
        b=xOE/W+nVYW6mVsoadeIclSiXjADAKd2mAmKDsB/HBItdZ66+c6BmFTvI+cm9Z1cZfa
         queR1h3ckomHXzmhlAhX4ZwRayDb6FAsgTvkY+6zVpRQKt6kjrQWo5HZ0SiGX9ExFdMk
         W0Qg98482Q6NzOrlTkwbc3dYkGTQM3HohMKFsq42A9VO88J77CRXHPByl7IsjxbzG1lh
         KKE4DhmDH4pb8kBZgZd1/o3jB8Ts2+WEy9ExnJtRO36549P9BgJPuVHOSNfRjEgyl4Mh
         9WGaxHBWWhuiLLWoUDWuG8VpYFZASF/bgAE6jh2K5ffsiIEotL5cPLc1fZ6nrnCJDcU0
         8CKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989597; x=1797594397;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Q9zNGszRLh4ZWxiDK1ZU6y+bpw9T4OtKZMs9z6eR6A=;
        b=J2uAcztDZLNoSSlBjv/hjnZNTRGgWymJbKo/sJZdlT7CNIvb+agAjagOwCdwv8fIBI
         a/L1D/U/Hdok2oENuDjdDh+x7Xww1cWpGgypCkVpPLMxaa+XMCmE+O2zlnX1CXwylUt7
         lRp+XYYKZFBGgXBHYRSVN0USnq+8G3hK7Q+7ajp86UR65ttqRQLdLOQcuj02WiRxOV61
         dOTAuiML6Cw8mL6UhEyO5dXXrxVz8DBnByAhySsyEH/C1hu1KT2BmD/BDsXhJ+VdvXLW
         PDJXwabbiSYPMBlB0op6A0wrzld78YYH3QEBLIkS6AozdB336xsa4dA4iUq9+nWZlbCF
         Y/aQ==
X-Forwarded-Encrypted: i=1; AL+hErFfjahFAy5h66E3VxWP2uS6Ff4/SVJyerRSxuoW1ZOK1D2v7WiTN/eCxwe4s17ioOogUVHKbt6fVSCf2oM=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uG3tTUXM7UePIZNGKphtmJWgwce9HJu8s3FPU3T9eITCwgeMVcW
	kDqkxrlF90h14BupLcR4FBRvzM/G7WhSTNVNzmuryOTILpv5ocMMgcpS
X-Gm-Gg: AZFdTZeNAaiCsy1Vfoqq3f85MqqhWhpz64C5/9Brmq7vMRci/GT5wBc4SbVnD6s+b3r
	1W+WhXsHFE8EtVJVZRi9Hf5fw+te03XHEDFLUB8CkxwfRDo8zlZ/j0z+SsOFaZdNhaxvsHI+/9k
	86zPSofXa7EMmU2mZpkHqA9IbAvCKuWIuhBeJmTf9leKXIcG76FBBfu4JFtjFvKQPVdNNQrAJVx
	twg4GEOY3TLYceOnHzgcEnv70y2APvh6r4BN22JSJP6KuplY80wjXC3vx9X5h+9B4CQAlACtTj5
	ju3CBbAdn3KXwzAxcGsXjpEuntjRwAGCPVV5GkHm+9SEMh1VgXrx105v8JcAOZUKAxVVv+l1p7l
	t7rS0NrgO90vn3Vj9DkarYUSfQk3zjXXXZYug+bb57lHs5u09YiQ3ShCpG3cnsxPEwRKgbLDRoB
	TtCZRZSDjdGfNkSmnTAt/Bj0OE0Cja9R6YaU0WxC+IkOgYSi/0FwiA4TqA+lWX0dWwg58vNa1LC
	KpYl0kzFyNUrKtZdRySvRojYkbZeCoLDg7GG4gWEyCnFhrsKAUYn1kJUoP2KFcBtgUEDTD5sAHr
	S5ZBcJqXpTQQhbeC6aHuq5CBXJXVxMUa8zOH6sPlD7Uf+ARBzXdkCgNdqpcAzV9/kDUv34alugN
	AO7im1Ax1REPVx7zPIbrGfvy5EoJCpKo4FEb+mECyYz9x
X-Received: by 2002:a17:903:1b6d:b0:2f0:53cd:8789 with SMTP id d9443c01a7336-2f47b8e770fmr23084965ad.21.1796989596840;
        Fri, 11 Dec 2026 03:46:36 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d97710fsm16234885ad.20.2026.12.11.03.46.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:46:36 -0800 (PST)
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
Subject: [PATCH v4 0/5] ASoC: fsl_micfil: Fix runtime PM and resource handling
Date: Fri, 11 Dec 2026 18:45:57 +0700
Message-ID: <20261211114602.787526-1-phucduc.bui@gmail.com>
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

Link v3:
https://lore.kernel.org/all/20261209133851.1244-1-phucduc.bui@gmail.com/
Changes since v3:
 - Merge patch 3 into patch 5.
 - Move IRQ registration after enabling runtime PM.
 - Fix the condition used to check the return value of 
   pm_runtime_get_if_active().

Link v2:
https://lore.kernel.org/all/20261208111208.58926-1-phucduc.bui@gmail.com/
Changes since v2:
 - Hold a runtime PM reference in the IRQ handlers instead of checking
   regmap_read() return values, as suggested by Mark Brown.
 - Updated the Fixes tags based on Sashiko's review.

Link v1: 
https://lore.kernel.org/all/20261207114143.491580-1-phucduc.bui@gmail.com/
Changes since v1:
 - Updated the Fixes tags based on Sashiko's review.
 - Checked all volatile register reads in interrupt handlers.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (5):
  ASoC: fsl_micfil: Fix regmap stuck in cache-only mode without runtime
    PM
  ASoC: fsl_micfil: Fix clock leak on probe error path
  ASoC: fsl_micfil: Simplify probe error handling
  ASoC: fsl_micfil: Use devm_pm_runtime_enable()
  ASoC: fsl_micfil: Hold a runtime PM reference in IRQ handlers

 sound/soc/fsl/fsl_micfil.c | 161 +++++++++++++++++++++----------------
 1 file changed, 90 insertions(+), 71 deletions(-)

-- 
2.43.0


