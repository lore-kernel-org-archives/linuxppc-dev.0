Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D4C6606A32D
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 13:39:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EmonE5a9
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkxky2Lf7z2xsW;
	Thu, 10 Dec 2026 00:39:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1331"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796823546;
	cv=none; b=UCh/oPpRZoUONq+2fL47gDM4myfL8r8ZAMx9HtXudDAAP25fbffW4mh00S4wOWqsd6hLCaPG/LoWQQKMiH3KsSGIOnlkUOaCGxrZgWcqNgdOi9Xaj0zwALOXvTnOBpoCVY9EtP+RsoIsUsoAuWhplftwjp9nDZXBaQwQO7IaiHF5YoFkyIYVLRIEJXPfSVk8WTM1XCpirbLPc1O8v0mnEKsCb8/1m12EK/voAVj81oLMCTFVCcE9q1IJaHGieiYG8VHJtf8aiOiAEXSF3ozvV8iDVIG3L2DwqUZ9RRebk+v6N8RKZKeNTv5s59coVygz7w9UsgXQaWzFsf6mR+hlgw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796823546; c=relaxed/relaxed;
	bh=p0Gj9LA0pmRtqZHvHnly/xquIoI4wPmL+/lWRDbE0Sc=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version; b=A8giSua341GyYj3xuj7XJZ1fgNA+Jz8sSuR7XkLx8onyHVj9zcn63AlOQslRv0P+qCBtZ8eJSrUrIlOk4S5jEh5oqWR9GpQhhY2uiaMPfcdsiamAEuTVXjN01uOiQNlwiaGNybGHVwdiaYO8dPRiT41YxEOuwblQ9din/BBfTuL+3I60m21bpKsyVK+DwsHSXx6R4EEJEbK3CWP1Vi9z/SxIOApBjX2W/zDudBMrTnf6a3It/f9W96A6j4dJT7zv6cHxZwcdPF7+eBhiI6BoOWLien0DoKMmNhDWeSdWTw1f3xauYXzNsCn2mhSMvGVgMy0l6XLY1lB5Aqj/29sRjw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EmonE5a9; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1331; helo=mail-dy1-x1331.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EmonE5a9;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1331; helo=mail-dy1-x1331.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1331.google.com (mail-dy1-x1331.google.com [IPv6:2607:f8b0:4864:20::1331])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkxkw5Ntxz2xqv
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 00:39:04 +1100 (AEDT)
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-3866a784546so1315794eec.0
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 05:39:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823542; x=1797428342; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p0Gj9LA0pmRtqZHvHnly/xquIoI4wPmL+/lWRDbE0Sc=;
        b=EmonE5a9WLPJ3N8R7UTPr42pD8O59LekbFekw/QzQC1GjXL78cnl3QKRIKgNn9N0IO
         LX4Vzb4QzrBXCh4q6rvUG+cEopyyPCcObsFquRZkrT8Ibtle2xx3fmT+r8f1uCYTdlMH
         gVJpe1tKtxcS8NIRsCoFEriO2wT4buiWWX/MatYQ+inQxSMhrHjnUJK52/yRrz/B4kPN
         XRSAgb1dl7eMDA962qT5r26ptFBivg4vsuzsUCPlo83C8i2mHlqFZEwuZ0mYQY5Rr/bw
         PEDa9zZU6ll908qd39PBXzFeIwOW0IIjeVzs73e9h+HuHh44SNTsIwdpk9BWnc98v+U7
         lykg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823542; x=1797428342;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0Gj9LA0pmRtqZHvHnly/xquIoI4wPmL+/lWRDbE0Sc=;
        b=y8ndwILsXK7EdrmH3QQvCl5mmjQ/TGgw03bBinu3ryK4XpS+Etx+haAwH0v9+TfF9P
         TIKH1rrx9xn2d37ExanZnWROCu5FduARw4sVQud7+MJKlWdJbl+PZvmC2B28Q2N4pOFQ
         2eYx4MawNT0reNfH5EFZF1G11VvWE0S9MZInxpeW0TAXkVjJhTToeyRliYNBob/Hn+5u
         b1MVGk2VAk7LWxxUfBK2zc0AfQ9SF2rRrZ7UeBXOVXLRng1nFlnfjM+OEoN6R9c0oJJk
         qLQu3lNCwp50tFDAxCWvP3IztULOqih8cCU1jAfsQd+9Jg0N/+wMJrVItMLEztO53G3J
         JxKw==
X-Forwarded-Encrypted: i=1; AL+hErGO8t/wlncwMngJxJT1BvFusc6Zdsqj9ADx891gpvd5ddNGk4+E0v7R/1UBiL0ynYuPEyAEWkFcbSPPirw=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGtnZgEBigMkprYdhvuvo4PS/+OYmow+INHlKIBSbaSlFQFQ2wB
	wrfxFWx7wc+CYyz6EA79DZW46gWMLKz4jRjJS6nygz5BDsUQkotbKI5F
X-Gm-Gg: AZFdTZcSQOIPcBCPQhCjUaFKlH0V6QMMtnsZf4ONtFj/xQ5utZ7wxeePt5No3uZaB5g
	q/rZCsnR6+rIrGRljUh/KoIVXaZiaeDA3xFVor2vJQKQrVG1cO00IBGwetpyxKcUrEyg8ho1/5m
	5J/kKtoxuoy7o4s/4dNjJD02OOVNADnQDqGnwt7EEAJHKWan8EsHxxYWkLZ2O1Zsr7xsg3DsG3K
	TmcpfGKrpr6pY4pvIuWQFCVrd9ven96q+q48qacKQU6V/pjSEUtEmrRt2a2SpRt44lo+cXKoIgp
	OP94/v1ag7SZURYbjo5A9kZBFUcHVC9IIAal/tPysdEGOlh9xmeHhFOaSURO0L8Cw8y8CXmiIz7
	za9fcAFB/y8SCu0v2Pzu/di+UW4cKXhraXRCL2fnclIjjd4qtir/11/USWPPvT66zhkiH/3My0n
	tiXut8wXhQiDVNT8EjRn5IPp/bP7EkbUF9iDhR1zTxjKCWXMXWNWpf827qbevGKEP2lfpXHY4nl
	35Ql/IU8LU+atkX3X3kD+oCr6c/z5nZkESooP6w04A8I8Ai8Z47GNUjuwbcsqHB1icHJYc9BAOp
	FeoyoH0L0/Yw2p3U3hx9dZnpHya8RZZSW/OdX8sSxUXBAmxYOUylY5UgoBrhCP3r+TS+9v0/fWA
	6BXklBRk0sVkywD3YWu9IPZDd/yTG7rhhPdpWzKmqO/tWnEXHqwBl/5oXzmmFZrPAbapZ08F2fs
	NN
X-Received: by 2002:a05:7300:8a9f:b0:386:548e:e533 with SMTP id 5a478bee46e88-389bc354d6fmr2252963eec.18.1796823541957;
        Wed, 09 Dec 2026 05:39:01 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm19051573eec.3.2026.12.09.05.38.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:39:01 -0800 (PST)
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
Subject: [PATCH v3 0/6] ASoC: fsl_micfil: Fix runtime PM and resource handling
Date: Wed,  9 Dec 2026 20:38:45 +0700
Message-Id: <20261209133851.1244-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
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

bui duc phuc (6):
  ASoC: fsl_micfil: Fix regmap stuck in cache-only mode without runtime
    PM
  ASoC: fsl_micfil: Fix clock leak on probe error path
  ASoC: fsl_micfil: Fix clock leak on remove with CONFIG_PM=n
  ASoC: fsl_micfil: Simplify probe error handling
  ASoC: fsl_micfil: Use devm_pm_runtime_enable()
  ASoC: fsl_micfil: Hold a runtime PM reference in IRQ handlers

 sound/soc/fsl/fsl_micfil.c | 119 +++++++++++++++++++++----------------
 1 file changed, 69 insertions(+), 50 deletions(-)

-- 
2.43.0


