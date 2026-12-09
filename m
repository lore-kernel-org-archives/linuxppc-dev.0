Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E81C7606A31D
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 20:59:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lwzNnsC1
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jl7Vy0jhjz2y32;
	Thu, 10 Dec 2026 07:59:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796849962;
	cv=none; b=E/Tb5KwxVPilmV92mB/XeC2hqAzbOTZrV428PbX18wwBvlLcbD2b2SJv7CJ0l/xxg3R6lewt4tI7Tnz+VJ4ziJyef9XYna4dEfivg4ZqJH53hGm31SB9qKCDJFm6Tf5lOEYs4oWEZGOhx/MkNM2GIHiW6PrRXjIA3ZOREB5doPwUK7ONDDU6m3Hbk6iSAXpPuEclGre26oUTF58tKiRL9oHoBQpVYX/KolgEl9FoKL3gNtI6LwMbH4KWoKnSWecDwTiJc3Btl4D0/zU+BTw9W7lkENv9/Jx/3Ttd91tV8Z7FM4Dh0olI0ZDPCy8WNfnwJqao3PZ/vl6WZ2NX6BfuJg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796849962; c=relaxed/relaxed;
	bh=/WKN2kVp5FEqh78e1omjzWZEmbMJ0SpvKxrd+836kf8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=Sm0GaMZDi3k0GdhdVIOmAdr23g7Surl7xtfiATgwxGhOnXRxXyE5deDd2A6CeweNjGycUcmcSbSvtWcemvznMmr7f6oqSh76U+woLa7k74F1cKUGfI0YZYDnRfcUCfnkLSJgtY4cJa/MwXwKs+pt+FXpqpcwFBlsrKhQPwwD7BDQAuj2BZUIhfweMpnlrSW1F7K+i4WxRodmlxGoqGwuAzkF35WV++2aQpcdT23DMND5Rvim/MOce/nyKJ9oo/SDVbD/cegWfruuxvh2jY6t75vveErdoBI8rrUASzgIBg/46U47Ne85Q1IidqVuo6eN2tuufI2KOwrFwtzv01afXg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lwzNnsC1; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lwzNnsC1;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jl7Vx2SyBz2xyh
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 07:59:21 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D7D0244204;
	Wed,  9 Dec 2026 20:59:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C7891F00A04;
	Wed,  9 Dec 2026 20:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796849957;
	bh=/WKN2kVp5FEqh78e1omjzWZEmbMJ0SpvKxrd+836kf8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=lwzNnsC1DBtra4yG0tNKstl3bfGSupOnDsy40kJyNlplB1Y4tczugDkPWlp9lxkQJ
	 tIWRu2/GJiE3ZNNIwKKwXz0YMP5u7c+jEUKuoYkzacVSQcBx0B5y7mWKc4gY8wEqFa
	 Q0dScIYr3U64FfZoMzL62YVIY3kxpwZFSMc3JcAeyaLwl95KLOpxQe+TzhUdZlXDJr
	 rPmKkODW0gBIWQPmYUEuOwMvT94YGCoL0yaiZ4GjQvwUVrm3YTOlhy7NXaaXF9IuS9
	 7BnvJ4iinCuAXHOPADy7XKcvwa26Y6L+bD8e05pnZrfWg+4KkaG1bqVvHBp6ShC4E2
	 ORRHwRU260skw==
From: Mark Brown <broonie@kernel.org>
To: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, 
 Cosmin-Gabriel Samoila <cosmin.samoila@nxp.com>, 
 linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 shengjiu.wang@oss.nxp.com
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>
In-Reply-To: <20261209071854.2456609-1-shengjiu.wang@oss.nxp.com>
References: <20261209071854.2456609-1-shengjiu.wang@oss.nxp.com>
Subject: Re: [PATCH] ASoC: fsl_easrc: retain and release the firmware image
Message-Id: <179683840503.65207.9354295864817620425.b4-ty@b4>
Date: Wed, 09 Dec 2026 17:46:45 +0000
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1139; i=broonie@kernel.org;
 h=from:subject:message-id; bh=xGkBw20qB1LBDyfqS07kaXXa8I2kR/mN7UWsA1Vq2c0=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlDyq+ur8hZGLYoYC3u7ZwMj39mqu9qm/Vto2W/WePh
 y6zEmZU7ChlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBEjFYy/I+bXXdE+rv0th/P
 Vv/LexihcPJ5grxeqvj+Faf4jZ7ETFBlZJi7LS5rptDJa/2Bb3R9rzTweqZdnSbu3H/0+2sF4TR
 5bm4A
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
X-Spam-Status: No, score=-13.2 required=3.0 tests=BAYES_00,DATE_IN_PAST_03_06,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 09 Dec 2026 15:18:53 +0800, shengjiu.wang@oss.nxp.com wrote:
> ASoC: fsl_easrc: retain and release the firmware image

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: fsl_easrc: retain and release the firmware image
      https://git.kernel.org/broonie/sound/c/47a98dada1b7

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark


