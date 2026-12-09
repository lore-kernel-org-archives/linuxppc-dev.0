Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B786606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 21:16:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=coZsqpsb
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jl7tJ6KwPz2xsW;
	Thu, 10 Dec 2026 08:16:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796850968;
	cv=none; b=ZEFQp3pU3Bf1NnWGKrxmoxysOBebRyccOPBzq7tm/FwA+pEZgrUuDW2ORq7B603oh7LBapH0jMkiSm9vGGsB4E3CXFFp3Lq1o5Jl+yifbG5tpzpPnwsjdaDwwRzBUF94KTZSShBYjViaGjTK6ktwo7wcm3BRpEpq+EWoXfx+vv/rSp35IK/ax/fUqy9RWTdwtWFQGSeC0RDE+Env8Xvgubr1elLl/f3EvGQzMzpS+M7WwtM4yi7IVTplr2m5fyPIB44TmOYueMwAHgHbT9d6oW0gx9+PwxVjE2A+TeF7WLqZYeDgEpuLPUFpxcYy/dO2rEYIVMhI5JVQvivP36rnGw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796850968; c=relaxed/relaxed;
	bh=UFJjiB+9iyHyE6APjE17BJ308Q4WDwE41GhwRpLQx2I=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=TegdZC6owt42utmmxeHByQV24ZoayCSYKoc4l2W/6b+tCjazm245IO1L830ZSTJ9K8go/uI9ldP9ZBWSsrISgr/XceJg5mGtvuTFSuaZiVANHCUO/7AewB2+pLZwQ5CowWZwrtphRejdm6j8/xWhQ7YqDT/6km4AMXLavR7Pn3gooOrBhfunM6tF4aFaBA2NfL0FooyV03aijaTcouvheF3PVPmK63D20q7+AXYaOppgl8tdUTy7fd82l91HvPGNwqh3Fw2Wq/hiyyHm47VvbrA1cjc/hpUO9tgQUZ0yDT5QAVk9J5CQaSS3lk71V3c+K+FwZ/tvLABBZw/fgtjyUw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=coZsqpsb; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=coZsqpsb;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jl7tJ1JnSz2xnW
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 08:16:08 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7009C61153;
	Wed,  9 Dec 2026 21:16:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3794C1F00A04;
	Wed,  9 Dec 2026 21:16:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850965;
	bh=UFJjiB+9iyHyE6APjE17BJ308Q4WDwE41GhwRpLQx2I=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=coZsqpsbRzib3V7YKndBb5e8n408F5rvrmnunnZfG+QjBh2CMeHnoA5eFLcezOmiC
	 XxanTmKksoydA7hVUr/D9aYF6LgPElT9y9cVaPhtmEujnNBXpr6Av1gD1y9nAdNGDU
	 iZe1xMW8zQV1XS6r2+TfX2huL1mfyggPe8c/rGDKKe8tyOKBP7nJ6t+LTirMx0okrC
	 I8wkd3xAosYQbB4z/cR98QjTFpXGjeQF2ygFVTvxxs2hMmVZsHf9/CtR6DKN9wZl+R
	 /N43JJlOo30VB2tAA2p5woUoKlibZ0O8l/eP52kZZMukbk+n8VJrRRxILbh5fyLCT/
	 wFcBc/BFC+KdQ==
From: Mark Brown <broonie@kernel.org>
To: Shengjiu Wang <shengjiu.wang@nxp.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 phucduc.bui@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Shengjiu Wang <shengjiu.wang@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, 
 linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
In-Reply-To: <20261207114322.491638-1-phucduc.bui@gmail.com>
References: <20261207114322.491638-1-phucduc.bui@gmail.com>
Subject: Re: [PATCH 0/2] ASoC: fsl: fsl_aud2htx: Simplify resource
 management and error handling
Message-Id: <179684280915.65207.13567673868567982370.b4-ty@b4>
Date: Wed, 09 Dec 2026 19:00:09 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1461; i=broonie@kernel.org;
 h=from:subject:message-id; bh=3+qpwL7D+hCxqv03lZIQ4qS0pWkujRFzarvVVN40qbA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIljwqeWrJaQ3lP7y2rkwtCj5ao1t685iSXGaTeZHTqG
 dvrsNS9HaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZiITA4jw2s7/vOCJ588ZfKf
 L/mJ51s/J9uKBl2+k1YPe2/8KfX56MDI0NP1e5m6RNL8LlervRa1Ir3LsmVPHr+xV36veNhizwR
 BHgA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 07 Dec 2026 18:43:20 +0700, phucduc.bui@gmail.com wrote:
> ASoC: fsl: fsl_aud2htx: Simplify resource management and error handling
> 
> From: bui duc phuc <phucduc.bui@gmail.com>
> 
> Hi all,
> 
> Use devm_pm_runtime_enable() to handle runtime PM cleanup
> automatically and simplify probe error handling.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: fsl: fsl_aud2htx: Use devm_pm_runtime_enable()
      https://git.kernel.org/broonie/sound/c/22cebd48f093
[2/2] ASoC: fsl: aud2htx: Simplify probe error handling
      https://git.kernel.org/broonie/sound/c/697eead7a423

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


