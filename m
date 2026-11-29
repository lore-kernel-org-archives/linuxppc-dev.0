Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0C23606A31C
	for <linuxppc-dev@archiver.kernel.org>; Sun, 29 Nov 2026 16:29:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=RGgr6Pcm
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jcszz2VtDz2xSl;
	Mon, 30 Nov 2026 03:29:19 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1795969759;
	cv=none; b=S3kG3Ax8nDcIXCTk4K5trRgxdplJPiJNIdDckw2XRKazy+wYRm6Z975BbnowMrZYFYM/JmWkDfbt+txhmrPfQnCrfunNktC7aGKt2Wqdeqgd51CSJB1PcIYrpG5epIejurGInpQPBMQW+CEK16BVqANDFSce79hGCp4M6+wkiaSwREicXUsh9Dsoo99XxhlInbnaFMHDRyncaw6UlMQn6Y6C+9ZHxh69b4tYwTbqkrXErUDyy+0D9/ES1Oo09qihqB0ntSn9tfKEwFGJHuoDy8OMJW/aWdE/ru1zmrB5O1WpKaoz7qJ+obDJd0aFx1TYSR3iF0af+XNwitrELSzWkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1795969759; c=relaxed/relaxed;
	bh=3wj089gH1NYmhzCxnDyTUgPSJGhM5/g94iaEBn+OzHs=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=gE68ysWo+vimGCcYwnW25+/GEphN+Xv1UruRTth+CGP8xNmOUpgUmyz7F5mo/uMatfW5erAg4UjADLVDIriR/0fi8w3boa84tIaIdCxZU6pJFLMDv/ihTXRbQLVC7kuVcJ0rsaXYfN0ZlIGJdTMTWX1UInffrfPA2xJeOQUOottkShyplI8c2Iot2uGhKOO/SzqI+So6Fcnva4BnUa6hWDeO68OMKmnxRay/3bbSZJeBwmycHc+8P5aqmPGewt0678XtrQlECybpTp/FtXqCjPFmiUWYEkqKWge7nu+sLb7zyBI6mI8FaFG4QY3WXz51o4/AEh4N9uimlv2ERutIww==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn; dkim=pass (1024-bit key; unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=RGgr6Pcm; dkim-atps=neutral; spf=pass (client-ip=45.254.49.197; helo=mail-m49197.qiye.163.com; envelope-from=liguangshuo@mail.sdu.edu.cn; receiver=lists.ozlabs.org) smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=RGgr6Pcm;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=mail.sdu.edu.cn (client-ip=45.254.49.197; helo=mail-m49197.qiye.163.com; envelope-from=liguangshuo@mail.sdu.edu.cn; receiver=lists.ozlabs.org)
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jcszx15G8z2xGF
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 03:29:16 +1100 (AEDT)
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 566456069;
	Mon, 30 Nov 2026 00:29:05 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: qiang.zhao@nxp.com,
	chleroy@kernel.org,
	leoyang.li@nxp.com,
	linux@rasmusvillemoes.dk,
	timur@kernel.org
Cc: linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] soc: fsl: qe: Disable manual unbind of the interrupt controller
Date: Mon, 30 Nov 2026 00:29:03 +0800
Message-ID: <20261130-7242f82796-u42-0@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa22823832203a1kunme8f6892d4a2c7d
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDQxpCVh0eGhhCTx5DS08fTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=RGgr6PcmyKMOsUjmuoZXwh8JIKLtWQm8gmNHd5jW+8fNK2fiVYuhYBgYZXKXpc8Z8ekqBuefK4ITaxXq/mYZvFc/cUKVePNtxY3G15m2BAXfKXfqeEHfKMaowDQ1WlICfsyvxdNDOeNveyjth1MXKOQFy86AlaeAa3zuNDQkJm8=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=3wj089gH1NYmhzCxnDyTUgPSJGhM5/g94iaEBn+OzHs=;
	h=date:mime-version:subject:message-id:from;
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The built-in QUICC Engine interrupt controller leaves its cascaded
handlers and interrupt domain active when manually unbound. Suppress the
sysfs bind and unbind attributes so that they cannot outlive the
controller they dispatch through.

This issue was found by our static analysis tool under development.

Fixes: 4e0e161d3cc4 ("soc: fsl: qe: move calls of qe_ic_init out of arch/powerpc/")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/soc/fsl/qe/qe_ic.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soc/fsl/qe/qe_ic.c b/drivers/soc/fsl/qe/qe_ic.c
index f9fc976a1dd4..71cb44e7d942 100644
--- a/drivers/soc/fsl/qe/qe_ic.c
+++ b/drivers/soc/fsl/qe/qe_ic.c
@@ -466,6 +466,7 @@ static struct platform_driver qe_ic_driver =
 {
 	.driver	= {
 		.name		= "qe-ic",
+		.suppress_bind_attrs = true,
 		.of_match_table	= qe_ic_ids,
 	},
 	.probe	= qe_ic_init,

base-commit: 9592e3c9af2c97cd7220c22ecab97e0875a0f51a
-- 
2.43.0


