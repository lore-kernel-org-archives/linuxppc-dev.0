Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA47606A327
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 10:27:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iwdojq41
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jq98F59zvz3cfy;
	Wed, 16 Dec 2026 21:27:09 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797416829;
	cv=none; b=eyDe+slStGUGW6C9TaufLsqegweQOPe3y8GZeycBooJ0OKkA8SliA0qobuhXM/PDsLi7bI6bIynucBLlkcWZQhvnuQqv9mPkFOw3g5Sr1/1bTtf2w+FXua0Xzx5WolXdYnmyUrWug4e+Xt7egHXCcH/mP2a+j1uXxrIkKw82y3prTstRtVZyu36MUqkM70YOrmcLPFTlLwIqs5x/MjKqgXkDb4IReCwtPuuR0FZ2UjHeeidJht6En5dkweZix7XhNUyagj1ttzdGt5rfbHgg7cOc0VpOirtJmHom29DWt0e6TM0+DbUz5EtniIQRCk1D1Mtzw3eXf5yvSiUTho90yQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797416829; c=relaxed/relaxed;
	bh=ZjwRRisA7SKTLEeEPZSgN7BZOmzyAN94NJ4gDVIExG8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=W81QuDfydjkw0YixXMNAXY/LCULLe/5vtAZKUTH+l7+acZLLz+99W12qZWSTijuUA3Q8ZHwbA/Ovn5ELwAA4DvzgzaFnOlL7XcJEBvxsB/38gKWGuAXib63/6G7C47SA00l5NE052S6TocQkAdLQ286EEvXJWDdlAG9zHIi3vh8D0ns8c2Y+G4oIt2gyK+fmWoAWZgayf5a9FVc6e5u34TrBfmjqCnRC3B72618BpK/IE3P57fZNectFigMKz7CE8eM/sJBihjaQJnrJzf61AsKqNTwpqEhoGinMjDuT4Ql/EfsWzkrgLqauWyHz6dzjmgAp6cJQ4Kht1qTjuxYC2w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iwdojq41; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iwdojq41;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jq98F0VP3z3cMc
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 21:27:09 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7A97C61E3D;
	Wed, 16 Dec 2026 10:27:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0F4E1F00936;
	Wed, 16 Dec 2026 10:27:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416826;
	bh=ZjwRRisA7SKTLEeEPZSgN7BZOmzyAN94NJ4gDVIExG8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Iwdojq41W4MUfC/gXVF3GzXUHOMeJJ9RJ6YKc4GgOYpq9yVxnoD4nUewHLhhNelPm
	 r6scJMaho2LwIDYr8P3ufUuwr2suZxUk4hj8olhCVYF5BGqa5O6acVItS8YY0vhw5k
	 Hv31a0y2J6YSDXy/LKMqba3pgfm87q0p/VJJW1J5NGGinGEa9xjR27HKZcVGHPldW5
	 oSh2E0zXZfVEJr24eGDX2ZOYT1KXtzMzD6DihKV8ubOOKbSL9FzT+N6CiRm2GHkUH9
	 3Fba4HO496qKdpVk5XJ2At5JB0wtNHru6glS9YU9EH8/gyCKs/qE//HyKNn+7HzjjQ
	 giZIn1BidXaMg==
From: Mark Brown <broonie@kernel.org>
To: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Daniel Baluta <daniel.baluta@nxp.com>, 
 Adrian Alonso <adrian.alonso@nxp.com>, Mihai Serban <mihai.serban@nxp.com>, 
 Viorel Suman <viorel.suman@nxp.com>, linux-sound@vger.kernel.org, 
 linuxppc-dev@lists.ozlabs.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, shengjiu.wang@oss.nxp.com
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>
In-Reply-To: <20261215092317.3027652-1-shengjiu.wang@oss.nxp.com>
References: <20261215092317.3027652-1-shengjiu.wang@oss.nxp.com>
Subject: Re: [PATCH linux-next] ASoC: imx-card: Release DAI link node
 references on teardown
Message-Id: <179734874674.5619.8789027787340221702.b4-ty@b4>
Date: Tue, 15 Dec 2026 15:32:26 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1151; i=broonie@kernel.org;
 h=from:subject:message-id; bh=63LJDywrdLcRohdHr1+pRm6l0Ez6v6v9viW8hPQB6AA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKV0ksU+FctCmKK2y/FVqPXNr1b8YUpx9bGp/c9eNbvT
 HWesNi+o5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABPxzWL4K57Z9ko1pMXxbcKe
 hUWL8synFBW7u595or58jib38UaleQx/hf7xLJqTrBLbLfXEtmn5m0Re77cH+A75Fa93eOT053E
 MFwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 17:23:16 +0800, shengjiu.wang@oss.nxp.com wrote:
> ASoC: imx-card: Release DAI link node references on teardown

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: imx-card: Release DAI link node references on teardown
      https://git.kernel.org/broonie/sound/c/c70ce28c7a90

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


