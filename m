Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D04606A686
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 18:10:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Ig4L0Ync
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqMR31nkjz3cfn;
	Thu, 17 Dec 2026 05:10:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=185.70.43.19
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797429512;
	cv=none; b=HiXf7vZUj97tkvT0pR2H1vbA0RLk+i+mvJB9FS9h964l0ZOZN/LsPELQ+Gixk0Lc5lBvkedz55g/i58ZqVlApc+twiRhTXjGaYOCDNXKa8vawafwRAOpd8dj1oN77AatRn5vuOcUm1p7+aXv1vpBqJUmwkyGwL9bbbTUwkNU45FReccos7Rp2qLWPUMAhMy1U03X0YoezcXGeGw71MBvNFIO49vApeBzVRvx3e/NizPTxJJI4rrvivJfnyILBrtddmpH1oOVTKTMN09ZUZD94P5Srbd+9Jab4jOj3Fgn3/DjX0KGW31Nz2kpcBR7sac4szOcBLyIe2W2l1C3eAiWgw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797429512; c=relaxed/relaxed;
	bh=73y+bAw5hHk3XhMHuWJ234qljucNZ7eWjhJ85AbMpss=;
	h=Date:To:From:Cc:Subject:Message-ID:MIME-Version:Content-Type; b=C2VxwrjHFgeduXgmJQcFIGUASwXfZ30K7NCMnriync5gV1B3+kAyVN1gR+ojfCxeWeKHFG2HFtf9Zvgp0iBt3c/vp1SkEG5fQe5s6rzAhAQXPNnBrVsvZ5isDNR6Z+gFqGIowylDqtg00u43LUHpbye0Iab0pdDqTJ4F9JQ0GuOoAu5+S3oDYlxS3+VGu1Y99AvpHDwRjgTEsFOoLRFT3ahzT9OfN9RbpBO2/ATPEm3zj8PancVL2ykh9lPvMEm6mPOgmv8eCDQWDzyGWriwKgXF+vFtVdOJdsGNM7v2+0SAU29nKpeLPNFI8S6eQMQEZCdWis7KwiUOVO7/cVJnlw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me; dkim=pass (2048-bit key; secure) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Ig4L0Ync; dkim-atps=neutral; spf=pass (client-ip=185.70.43.19; helo=mail-4319.protonmail.ch; envelope-from=binast.c@proton.me; receiver=lists.ozlabs.org) smtp.mailfrom=proton.me
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Ig4L0Ync;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=proton.me (client-ip=185.70.43.19; helo=mail-4319.protonmail.ch; envelope-from=binast.c@proton.me; receiver=lists.ozlabs.org)
Received: from mail-4319.protonmail.ch (mail-4319.protonmail.ch [185.70.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bit raw public key) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqFr40JHlz3cdh
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 00:58:27 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797429502; x=1797688702;
	bh=73y+bAw5hHk3XhMHuWJ234qljucNZ7eWjhJ85AbMpss=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Ig4L0YncpDjybDRxX4WcneiYWdYnA4I4vtj2ZXgvwW8lrguBg6DQlRQ4sJJSR0NXK
	 xjyYKlmQhcIE1BgFxHhz3uEZe3Q/S9H+F0BHJK278ZyNN7l+vDAhCCb+kwfXSlZGwh
	 kwaR+nWO83ULnT4Mz+KRlDD/5aBcXfGr/9B3VVlMefID0Tcx3HLbWEbzgT0uHmwW7J
	 JM5xBMSf+y2eOCSLoL5UHRn3wegaPWGisXBpRMu/AAXYdo90dlifDeIi++CM/LcFHv
	 L7owb7m1a9PHXnT2/83dgN9esrdvqWWbqQjj3q+M6y4QcBy0YlJASIlPD1EU0R4KuS
	 NzGGVZuqBvd4w==
Date: Wed, 16 Dec 2026 13:58:19 +0000
To: Shengjiu Wang <shengjiu.wang@gmail.com>
From: Minwoo Choi <binast.c@proton.me>
Cc: Xiubo Li <Xiubo.Lee@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, Pengutronix Kernel Team <kernel@pengutronix.de>, "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>, "linuxppc-dev@lists.ozlabs.org" <linuxppc-dev@lists.ozlabs.org>, "imx@lists.linux.dev" <imx@lists.linux.dev>, "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>
Subject: [PATCH] ASoC: fsl: imx-rpmsg: Release codec OF node after card teardown
Message-ID: <BBvyHAMYgveeNEeXY7pj48ExWZevWszFG9UeTmTUGTdlrjEb7yrBaHBAWVerxhh0bzgY_8vkLRp2Csic5M8i37od6DOYy-1rVImzzMdcLoA=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: b02f945fc3343ab3564fa3a794f7acaca3a5c68a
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
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RPMsg machine driver retains a referenced codec node after phandle
parsing. A deferred codec lookup and normal card removal both leave that
reference behind.

Register a managed node put before card registration. The node remains
available to the DAI link until the card is torn down. A QEMU KUnit test
checks the deferred lookup path.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 39f8405c3e50 ("ASoC: imx-rpmsg: Add machine driver for audio base on=
 rpmsg")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 sound/soc/fsl/imx-rpmsg.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/sound/soc/fsl/imx-rpmsg.c b/sound/soc/fsl/imx-rpmsg.c
index f6a2633bb812d26b705db4a4a233350044fd4f5d..bab0417ed447aaeff06e28d1786=
86b144ae8b7ce 100644
--- a/sound/soc/fsl/imx-rpmsg.c
+++ b/sound/soc/fsl/imx-rpmsg.c
@@ -23,6 +23,11 @@ struct imx_rpmsg {
 =09struct simple_util_jack hp_jack;
 };
=20
+static void imx_rpmsg_put_codec_node(void *data)
+{
+=09of_node_put(data);
+}
+
 static struct dev_pm_ops lpa_pm;
=20
 static const struct snd_soc_dapm_widget imx_rpmsg_dapm_widgets[] =3D {
@@ -210,6 +215,12 @@ static int imx_rpmsg_probe(struct platform_device *pde=
v)
 =09} else {
 =09=09struct clk *clk;
=20
+=09=09/* Keep the node until the card using the codec is unregistered. */
+=09=09ret =3D devm_add_action_or_reset(&pdev->dev,
+=09=09=09=09=09       imx_rpmsg_put_codec_node, args.np);
+=09=09if (ret)
+=09=09=09goto fail;
+
 =09=09ret =3D snd_soc_get_dlc(&args, data->dai.codecs);
 =09=09if (ret) {
 =09=09=09dev_err(&pdev->dev, "Unable to get codec_dai_name\n");

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)



