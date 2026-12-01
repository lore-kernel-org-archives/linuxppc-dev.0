Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB7E606A330
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 14:34:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E8Lf24OJ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf3Lp4S1lz3br2;
	Wed, 02 Dec 2026 01:34:42 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1229"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796135682;
	cv=none; b=VLl4a9Hm48X5itzhCKnJDWyuVLnY6OqNeTf0iX/5QhmeSWWulYqjkSbX1Z53qOYzcsEPtbMVQNHERVqi3TU9suwi0nzuax4Kc39NDUQLHxp/RJ06rha2o4LnheCQ/zwH+PnZW163HwmgK8uXgGxu9m09+03ZmCAnQSNM1CtKPk1uKsF583IhmCx20/S8dEv2JNW00XBMyzhGbc79AHL+svCTPtSgz0se5p2TilWQuqlaNxe5jf2sKmJrhNaQT1bwyhfJNUA2yFBNv8LVJYotVPa+Hxhqd34DA/1Zk5XxaJ+adu/Tf6ZI8Pw+rdn21nfTYbhZDK/tM8DDiLLJIH0Iug==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796135682; c=relaxed/relaxed;
	bh=fFmBtQEerznrBEGGzFgJb2iyTJehWoNQRms0rQnQDhw=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=U6HiOdiWGxkudZRIHUHdxaHAe4tlLqpTMtxrEd5m753sDqOq88piL2xT+A/g1RrL6JKns4w9aZm+v+vtLF67mVKpiaRzao7lR9eFwQ2QCEflHYrvDk4la+CRwW3ghPBhDaMAl/rrYdP3i4epJTEtSwOCy9JM5GZuFv1AS5PS1rIJe8BTAB19Iq+/SM5Gc0t50dHad9qTtOPx87l2fcrMBbSThkfE0fie+08vsyXC51sHrxtCHvQCccNl+IlCZCZlQX1qLT0xO1l2F6U6wL3MN3BclCRV7eN4ljE7SDLakEZVTbutv3WKu9zxixQQQfbPO12vHHGa9FvO+xeMj7KVQw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E8Lf24OJ; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1229; helo=mail-dl1-x1229.google.com; envelope-from=sammiee5311@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E8Lf24OJ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1229; helo=mail-dl1-x1229.google.com; envelope-from=sammiee5311@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x1229.google.com (mail-dl1-x1229.google.com [IPv6:2607:f8b0:4864:20::1229])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf3Ln1jNhz3bmR
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 01:34:41 +1100 (AEDT)
Received: by mail-dl1-x1229.google.com with SMTP id a92af1059eb24-1b5bbedcdbeso1462714c88.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 06:34:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796135678; x=1796740478; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fFmBtQEerznrBEGGzFgJb2iyTJehWoNQRms0rQnQDhw=;
        b=E8Lf24OJ3NjbTB3XdnZNX5nVB6vNJ0oOgvocTAanSf19k0Rpg4YLIzV6hYC35pm61t
         7+tmTmW5chKuJH05WxVP2UpzF31y/XrTpoElWulgeesRc12DKgYzTMedLr728OKd3AvA
         0VdOyiwlWbNjzpR9xwb7CJotcEwj6ND/A9izX9RaAQd/yMH7sM0JaCH6WqoPi4OnPirC
         lRcziSkEO0DVpY3xBtu8KaaLCC9XGQGwcruEm7zgAet3BAFWlRpYrrU76VfXR+6PHwKo
         gfTyUmTeWuPJFUCwmnLeADKNISQxpUNJH5XGCjbO5Bknwyyde1fsI1Kue27ATFsBNj8Y
         1Fgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135678; x=1796740478;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fFmBtQEerznrBEGGzFgJb2iyTJehWoNQRms0rQnQDhw=;
        b=uj2KQaEDdzR1xV0eM8hwB+BNnSO39gPdDCmplZ/Z+a2OM5YZJuspUUWuHvu70zNR7X
         s6RkVyw3tlPZW0ws+gNsObJAbJBb9Ux7DppHB3a30e4afW04FGSiwzxI2eiLBqvAztwO
         Z0S5hlFcuSETJBTgFhZzxMeHdBPZriHIdGLma77nW9Z8mhnm3QHksTinAiQzttaYH7Ud
         cyJ5vyQHjN++fvA1VtzRolA7dXT0HT3dQAf4n3PpqTIBNXmIkxGAtBQccvklAe/hfgZ1
         TG65jbQyJQ2jM/pxGazRh0evppbuZg4vU9MCtOOTQh4cwi+xeSxXjn/RHtxBV+dL/g7a
         TZtQ==
X-Forwarded-Encrypted: i=1; AL+hErGLfjDECYkFmemL2uyhrsNzEQu8fzjDmhBBI0GWt06R/ZV0cdW8rRFUxjSEpy2axDNeKK8medGmpqrdJlQ=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+2dBlVNXceiRfrZ1ZUMAOk1exU27EaqTDBv9Of8yzqBFIr5COj
	Q5l92mlLAkllV5HsxbVsudrPLfGwhccp1NhMfB098OeBW6lQlEwMfcBi
X-Gm-Gg: AZFdTZcxQ+1hyFqsCNIyH2N8oVsOnSoMxAGSIlrgLZWKdq/oe1UQqdvediGTAj6Z1st
	x0hyw8IDf5hkpAnit7aKmjRQVW8s+2CkywFwHmbxs46PhZXQQC0CIZPDLVGzgTgTR1DSYUTZ0D5
	QOUcpwWFlDQbl1+XxQhaJMPWqzrHhA0xD6sA0T4GHgQcvkoIdQeQzPvahjrcKNp8efyB80+ggvd
	c5WaL1JC+v3o3xJtEDoR+S+vyenxb+uKWy19VN635QERO6L74M5qQFE3BvyhZV13dCPjQr8BisO
	q5CfPHxR53GzTQSAQ0m2K11Cc7HYeJKRKEXdBSma/KuI+9roV/ZdTIyUwIpnwTualgqgXvE5M2w
	iwVV3O+Z5yfv7a2WA1c5TZT/njwdIOPdDXXcAOyT00nEUw4F51qrdjrIRYGKDfMx1JYug5Hd14y
	I2Wf8Rl8c7bCBU9/naEDi413PiHEECFQNIn7Mpv+jj1CYQMW2mM4vsW5l9sHnmX+q9M9JgqdInR
	AOg0RgotZ8RcmSGL0uxZrxH3294J1KsHfi+3z+B1JG44eoTunekdxysXdOwNg0U1UdiGKDo1aOZ
	y3IqeYvbpUCOtsEWlSyGOPGVJZY6Fh0spyLRXwKuaY8KG5RLZfVbLI830ksUV8PUkHEn7CtHiRz
	s8+UIGeeLpDCgclmnEfSmUqmfyFeSxxOdLKm5Yplo
X-Received: by 2002:a05:7022:e886:b0:1ac:2f6d:e1c6 with SMTP id a92af1059eb24-1b5568a4f42mr49154497c88.6.1796135677783;
        Tue, 01 Dec 2026 06:34:37 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm84738042c88.1.2026.12.01.06.34.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:34:37 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: shengjiu.wang@gmail.com,
	broonie@kernel.org
Cc: Xiubo.Lee@gmail.com,
	festevam@gmail.com,
	nicoleotsuka@gmail.com,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: [PATCH] ASoC: fsl_easrc: Set firmware_loaded only after a successful resume
Date: Tue,  1 Dec 2026 23:33:57 +0900
Message-ID: <20261201143357.2034973-1-sammiee5311@gmail.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The fsl_easrc_runtime_resume() sets firmware_loaded before it requests
the firmware, and leaves it set when the request fails. The next resume
then returns early without the firmware, and a down-sampling hw_params
reads the NULL firmware_hdr.

A failed resume is retried since commit eef1d74bf88f ("PM: runtime:
Only set runtime_error on suspend callback failures"), so this now
happens on an i.MX8MP board without the firmware file. The KernelCI
kselftest-alsa runs on imx8mp-evk hit it in pcm-test:

  Internal error: Oops: 0000000096000004 [#1]  SMP
  pc : fsl_easrc_config_context+0x6ac/0xa70 [snd_soc_fsl_easrc]
  Call trace:
   fsl_easrc_config_context+0x6ac/0xa70 [snd_soc_fsl_easrc] (P)
   fsl_easrc_hw_params+0xdc/0x1e0 [snd_soc_fsl_easrc]

Set the flag only once the firmware is loaded and the coefficients are
written, so a failed resume is tried again in full.

Fixes: 955ac624058f ("ASoC: fsl_easrc: Add EASRC ASoC CPU DAI drivers")
Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
---
The crash shows in four kselftest-alsa runs on imx8mp-evk in the LAVA
lab, for example https://lava.sirena.org.uk/scheduler/job/300907
Each time one open of the EASRC PCM fails with -ENOENT and the next
one crashes in hw_params. With this patch every open fails instead.

Built for arm64. Not tested on hardware.

Prepared with Claude Code (Claude Opus 5.5).

 sound/soc/fsl/fsl_easrc.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/sound/soc/fsl/fsl_easrc.c b/sound/soc/fsl/fsl_easrc.c
index b7a429170794f..1765e46ba5a47 100644
--- a/sound/soc/fsl/fsl_easrc.c
+++ b/sound/soc/fsl/fsl_easrc.c
@@ -2386,7 +2386,6 @@ static int fsl_easrc_runtime_resume(struct device *dev)
 	scoped_guard(spinlock_irqsave, &easrc->lock) {
 		if (easrc_priv->firmware_loaded)
 			return 0;
-		easrc_priv->firmware_loaded = 1;
 	}
 
 	ret = fsl_easrc_get_firmware(easrc);
@@ -2435,6 +2434,9 @@ static int fsl_easrc_runtime_resume(struct device *dev)
 			goto disable_mem_clk;
 	}
 
+	scoped_guard(spinlock_irqsave, &easrc->lock)
+		easrc_priv->firmware_loaded = 1;
+
 	return 0;
 disable_mem_clk:
 	clk_disable_unprepare(easrc->mem_clk);
-- 
2.43.0


