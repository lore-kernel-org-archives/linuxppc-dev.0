Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BB01606A330
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 10:32:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fwgcuQXs
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgnrP6L9Pz2yD3;
	Fri, 04 Dec 2026 21:32:53 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796351545;
	cv=none; b=QzxChs9/ez0Wb0kY82kUoc9uVvSdpFmMHWNp+3MhH1NPvFXb5mw4OqXVutcvvHHFwUoDR5CahluXdvjRyf76zwuWwiB3Zorrua4q+cVOJgT8KtubqVajUg7MrpsNu6AK0leQ2VUWHpcYE2mfe2xG6A8ouFvb9YCi+i4yTH2iMNfNVjmfEKnycox64+lLPhGUWWT9NYfrol2XyGNokftW6xNorIllCLFp/6OpLZz3LNtbSkLJbBBd4RitKWCQJnTRKK0o0rXg8YerkAfEF7Hr5gbi/VO+0qXcLHdHBeVwaPlfQxdqc+lsnGvBQoZFXN+TfLMSoHoAbB0X3lCURFaQSA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796351545; c=relaxed/relaxed;
	bh=l5vZ4+p/Wr593gyedbDt/99R9BVZPwbam1YfqOTM+n4=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=QXBh+/j7PMr2XfPC0Tc1oie0pz1tNbl1rpW1MhXEBxdc2azNvLsH+OoVGjopFIVKNC8s8V4xYFbL1THUY+i53gWzjAAeBANeJpRjqHPvDK46ZSX56f7uaBeMbqwM/hMRA9gvEqLNWsqvRfvKjetyCF/Fl+mQu8ncCqaqx0La856XH+KMrddpW70uyz1HcKhxcJQg5LYOsg4XwkpJEMzYOVq/FT4X4oOh3orxwpFftT24V3voA8xRRIIQEuAUiN+BbwafxM2K72prRMzZ42sEZ77LUcLOdmncSQZNF06Eu50tfmz70prmQI3MJORZO2cGRwx9V40BdYaziuiUtyU1vA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com; dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fwgcuQXs; dkim-atps=neutral; spf=pass (client-ip=220.197.31.5; helo=m16.mail.163.com; envelope-from=hppiscas@163.com; receiver=lists.ozlabs.org) smtp.mailfrom=163.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fwgcuQXs;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=163.com (client-ip=220.197.31.5; helo=m16.mail.163.com; envelope-from=hppiscas@163.com; receiver=lists.ozlabs.org)
X-Greylist: delayed 1087 seconds by postgrey-1.37 at boromir; Fri, 04 Dec 2026 13:32:21 AEDT
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgb9x6xS7z2xmV
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 13:32:18 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=l5
	vZ4+p/Wr593gyedbDt/99R9BVZPwbam1YfqOTM+n4=; b=fwgcuQXsQ4ow8AdTAJ
	dO2FpS8B4lAHg5pS8FJB4KSWrhB44RQJ2+mcyeIIQkx90cZQy0s6a/9ibHc1SH0Z
	ivQHpfh9yTxe7syPGiExJ+4c8VN1nhXhQHLR3orA/LMIYTaU4iSYDI3u/tEfeTz2
	wGM1eN2OG/G5Gace2R1kNUhlI=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wAnLZYYJhJrQ7PfLQ--.39270S2;
	Fri, 04 Dec 2026 10:31:53 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	Pengpeng Hou <hppiscas@163.com>,
	Jochen Friedrich <jochen@scram.de>,
	Andi Shyti <andi.shyti@kernel.org>,
	linux-i2c@vger.kernel.org
Subject: [PATCH] powerpc/82xx: km82xx: use IS_ENABLED(CONFIG_I2C_CPM)
Date: Fri,  4 Dec 2026 10:31:50 +0800
Message-ID: <179635151046.74470.3710088250720310471@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wAnLZYYJhJrQ7PfLQ--.39270S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uryfKr18KFW7Cr1xKw1kGrg_yoW8WryDpF
	Z3Gr4kGr1kGr4xJay7tFWUWrWUJws5XryUKa1j93s2v3ZxXFyIvFs5KF4DAr48AryIqw4v
	qrZFkrnY9FZxCwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRPEf5UUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7hnut2sSJhnjNgAA39
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The KM82xx board pin table omits the CPM I2C pin setup for a modular
I2C_CPM driver. The later controller driver still needs the board's
open-drain pin configuration.

Include those pin entries for both enabled settings. Do not change the
pin configuration of other boards.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 9239c89bc9c5 ("powerpc/82xx: mgcoge - updates for 2.6.32")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Built km82xx.o for the MGCOGE PowerPC configuration with Clang 18 and
W=1 and I2C_CPM=m. The preprocessed km82xx_pins initializer gained both
port D entries, 14 and 15. No I2C transfer was performed.

 arch/powerpc/platforms/82xx/km82xx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/powerpc/platforms/82xx/km82xx.c b/arch/powerpc/platforms/82xx/km82xx.c
index 4ad223525e893c0de15540db2b2c4d239d6d841e..2c4a80eef938bc4222ee8221b5a348af6783e8e3 100644
--- a/arch/powerpc/platforms/82xx/km82xx.c
+++ b/arch/powerpc/platforms/82xx/km82xx.c
@@ -106,7 +106,7 @@ static __initdata struct cpm_pin km82xx_pins[] = {
 	/* MDC */
 	{0, 13, CPM_PIN_OUTPUT | CPM_PIN_GPIO},
 
-#if defined(CONFIG_I2C_CPM)
+#if IS_ENABLED(CONFIG_I2C_CPM)
 	/* I2C */
 	{3, 14, CPM_PIN_INPUT | CPM_PIN_SECONDARY | CPM_PIN_OPENDRAIN},
 	{3, 15, CPM_PIN_INPUT | CPM_PIN_SECONDARY | CPM_PIN_OPENDRAIN},

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106


