Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BC14606A320
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 18:41:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=VOgpeuOW
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdXtP2Stxz2yFb;
	Tue, 01 Dec 2026 05:41:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:67c:2050:0:465::201"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796064109;
	cv=none; b=iaulUtTkPujj+TKnwFnhiVJalMTkN45XfGBMsr+YRL8k3H8XX25Woq+vS5e5ToJQRk9LD9OpqXy7v8c6J7X89v0680rSdEwNeJaPnZ6ZXUmqf9aMDN3kCMhIt3Bqx5USVADjgxTr6Lx6LDiuO/jmtbSb50o9phy7sh8+2fJutKoR+vsIOdozGkFpxrxcVFA0r0U8oY0cz/jGDh3nVlB1Mngee3seiMdg2t9wA+JTW5XJud6EbY/aOhk8bzoLpKro7MOOxAUXwA4/NQmDoc4dgGlxsIXChEOIptMLhdkTVzlxHBv5V6B45udvayIr+e6vU6ldo3Ja4l5I0dF/mRHN3g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796064109; c=relaxed/relaxed;
	bh=Q5VnP6BOSItfP/us081GIDFSrlXZTqbf4TIifNBhwDM=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=B/q+XMRuUrgds/QDRl+ROb7ueybIPdfl4JYKj5jNXq/S2cFz+Xt/HTREjs0j1sVZJym++QpFRvw7VTZCmHZAMDRCUrWxZHu1u+EivaReQBQBtLrsFf4dtIC3Eav9cgW6mCrMh0R2s8EOADvc9u3vVkS4wF9TgxdkyuoR7BAhStacOYZZM8gyoYAd2JObY3U4y4SG74ktcwAodSSvoCmWeiGTlE0AGQ4/h2iTPlgs0pN6PeMW/q4Nh4hR/SCT8+e30GxKXJ9NY4ijWuoVbWd+MmBM5VBZXnfLOPU78jfQuLwKOLmQ89A6ly429RNLIt0uIBLtSgg6oE2fz6Ky9os3eg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org; dkim=pass (2048-bit key; secure) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=VOgpeuOW; dkim-atps=neutral; spf=pass (client-ip=2001:67c:2050:0:465::201; helo=mout-p-201.mailbox.org; envelope-from=manuelebnerli@mailbox.org; receiver=lists.ozlabs.org) smtp.mailfrom=mailbox.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=VOgpeuOW;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=mailbox.org (client-ip=2001:67c:2050:0:465::201; helo=mout-p-201.mailbox.org; envelope-from=manuelebnerli@mailbox.org; receiver=lists.ozlabs.org)
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [IPv6:2001:67c:2050:0:465::201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bit raw public key) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdXtM62Vvz2y8F
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 05:41:46 +1100 (AEDT)
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jdXt81xDszMlm5;
	Mon, 30 Nov 2026 19:41:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796064096;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Q5VnP6BOSItfP/us081GIDFSrlXZTqbf4TIifNBhwDM=;
	b=VOgpeuOWeO9bO/raX0m5g6512tn+bA1ijd7dawefFVcRcfcpTwUweZATRoYYVK6ozKXXXO
	1HU3r+1TaO/ZkLJbkpbaejA2sT+0i1035GVOe+qSzcYOT6DjHLiUpgHHHYBBw7bk3uCPK4
	wE35AeBDhmW1/oT7aZa1JlNvtBpxXMjZtBcarLQog7URuwxov3HBbeLl4q4C0kxUNQj6cL
	v/7pcRuIfx97D8+oKzqz5OrYq5CI0baM5gv7qubXK598c1NVWoyEVSxDD7aHKhMW6Uepzc
	3470l0FFvNTS5EdnPQ6OAywqIasnWyFhiiNkqcGQ+ezn5KgddtGAG55+zxFr0Q==
From: Manuel Ebner <manuelebnerli@mailbox.org>
To: Shengjiu Wang <shengjiu.wang@gmail.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Manuel Ebner <manuelebnerli@mailbox.org>,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: fsl_aud2htx: Fix kernel-doc
Date: Mon, 30 Nov 2026 19:41:24 +0100
Message-ID: <20261130184125.1824415-1-manuelebnerli@mailbox.org>
X-Mailer: git-send-email 2.56.0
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
X-MBO-RS-ID: 37376e412edc07f2eba
X-MBO-RS-META: ed8u3wu4w7rhnyyy78et1tjsu7yeu5rr
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add 'struct' to kernel-doc, fixing:
  $ ./scripts/kernel-doc --none sound/soc/fsl/fsl_aud2htx.h
  Warning: sound/soc/fsl/fsl_aud2htx.h:58 cannot understand function prototype: 'struct fsl_aud2htx'

Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>
---
 sound/soc/fsl/fsl_aud2htx.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/fsl/fsl_aud2htx.h b/sound/soc/fsl/fsl_aud2htx.h
index cf292e3ccc..51e48ae603 100644
--- a/sound/soc/fsl/fsl_aud2htx.h
+++ b/sound/soc/fsl/fsl_aud2htx.h
@@ -48,7 +48,7 @@
 #define AUD2HTX_MAXBURST         0x10
 
 /**
- * fsl_aud2htx: AUD2HTX private data
+ * struct fsl_aud2htx: AUD2HTX private data
  *
  * @pdev: platform device pointer
  * @regmap: regmap handler
-- 
2.56.0


