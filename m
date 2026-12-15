Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9DD1606A320
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 10:34:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YIlQ48eZ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jq9K71xVkz3cdM;
	Wed, 16 Dec 2026 21:34:51 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797417291;
	cv=none; b=S3ZaiyCE+jINBz8rhA19Cfv+joDtVZSX+PRnIPQ8O3lOIRfVnxQF7wGQR8mGpu3kMTlylqRtnZ3C0eKjtf9wMO+WKuTEXf+gb7RwAcm62iuMAo2aHUVuBZTH2v3sXkivccGpgU8QQNgMPX60+qZsFlCdlmu8j8AYN0Yvge0mj0HGPbm5M96/SawQZ0MTYWX2ESslaL7gcMb8E35z4touliCnnK2mXLTAEc2EIwqG4jVuixPxKhMzhzO5HqZcA5FfjFjpgNM+2q2ZdcZrDVsui+MRcjsicmVqDDGJ0zoQjaTAAMU3be0/+CY56vVE4Iwe2ojjzU8DSHkAlIDyLBI1Pg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797417291; c=relaxed/relaxed;
	bh=fZa5HMkag4l4sV9cVkZL+mzpXQ2gTJLcnU0VgAxB0JQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=AAPUIj5OKz/au78qY2ruxcfWoTD1psubeO1X+Mrd8Kv5MKY1O472zwLpNrioLPEfAFUiaX5veWKa/ihlMNwDj9ufanaDGsPQWwM5K9lfdfriDWhwOfREH6zu5OypDEKtzrQiWWU6HBbIA7ktcYq3xa500FWWF2SuAbiMzHMEMA7eVGJNdqIhKsDOtSyimQZWdxsyaj3RGIr0ag9QRi9VjaATk+dEVKy621EwnP/4lIauSAynJo1IBk9us8Ekg4B7PX4Yx+FiZZ6gvX2QTllDC2RWGkz5EHveLBfltTJTRnqkc3wTXmS1SOKBh6B/vBw/3jRSfGcyRuxE+o4m6zaOpA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YIlQ48eZ; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YIlQ48eZ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jq9K628qkz3cdD
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 21:34:50 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2D0346274F;
	Wed, 16 Dec 2026 10:34:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADB901F01566;
	Wed, 16 Dec 2026 10:34:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417287;
	bh=fZa5HMkag4l4sV9cVkZL+mzpXQ2gTJLcnU0VgAxB0JQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=YIlQ48eZvMPX0HR07VerwDRaCZKXP7e4chm9ozJVdeoYLdV1TeXu0RSlmX+A9+JvY
	 bK/ZJ6tTLw4xNOFDr6YezjEiljMkqfpXjJg1pmY0sRbSf0n5tlzcPwOWXVbwpcWnIb
	 i6bUVCQkn5j8kMJFGX+wyGmA8SnZ/4P0evEUsmbP3Q8kcoYddsCJRAM1rvfm4RoSzP
	 BbvRjcwUIb1qOzg9P2VZQAGGQT6OPpi9iWgA/vY3mx3HK4uk63+020UB12PKrcN/7H
	 7ZlTQk3jk9jZ6QQ7NZdUr42b+256/hagu5furQj5naeyUAEuuOirb8XnXeYQ2ABZ8W
	 popaUY1xZbCtg==
From: Mark Brown <broonie@kernel.org>
To: Shengjiu Wang <shengjiu.wang@nxp.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 phucduc.bui@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Shengjiu Wang <shengjiu.wang@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, 
 Chancel Liu <chancel.liu@gmail.com>, linux-sound@vger.kernel.org, 
 linuxppc-dev@lists.ozlabs.org
In-Reply-To: <20261208111121.58855-1-phucduc.bui@gmail.com>
References: <20261208111121.58855-1-phucduc.bui@gmail.com>
Subject: Re: [PATCH v2 0/2] ASoC: fsl_mqs: Improve resource management and
 error handling
Message-Id: <179735516188.5619.14160799489425190759.b4-ty@b4>
Date: Tue, 15 Dec 2026 17:19:21 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1493; i=broonie@kernel.org;
 h=from:subject:message-id; bh=kWg65iK9ffHYJfAu9OOppdDbpYIl+UxHaxrHhS6CvtY=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKVMl3mmW3+OfmHzoys9d/5PNd6XPRJX9B3rkru4fQvZ
 0NPPHMN6ShlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBEHvMxMqycKMfwMrtKOWU7
 I18w/86vZTtv/1T6NEHoBytboXCb73JGhsW2tixP3k94Jb3nPoP77gnBbefqrrqd2jZVUaGll+/
 OQl4A
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 08 Dec 2026 18:11:19 +0700, phucduc.bui@gmail.com wrote:
> ASoC: fsl_mqs: Improve resource management and error handling
> 
> From: bui duc phuc <phucduc.bui@gmail.com>
> 
> Hi all,
> 
> Use dev_err_probe() for initialization errors and
> devm_pm_runtime_enable() to simplify error handling and
> runtime PM cleanup in the MQS driver.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: fsl_mqs: Use dev_err_probe() for initialization errors
      https://git.kernel.org/broonie/sound/c/c772ae418602
[2/2] ASoC: fsl_mqs: Use devm_pm_runtime_enable()
      https://git.kernel.org/broonie/sound/c/9311c874e368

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


