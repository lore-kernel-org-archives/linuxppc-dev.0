Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FA82606A326
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 12:55:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Je98p0cH
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjhsl2BVYz2yCR;
	Mon, 07 Dec 2026 23:55:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796648139;
	cv=none; b=IZqCDkPbCtTASahOVxQXVYyqsWN+WuFxbIss0VJHHTFRAw3kbfF/KGHSdyFKLK2dENzdpFRWFtwqAIQwDWGY6KHsrp2ChB9AtBwEo03+45wvRnLYhcsmrGtTYzMSvBvH8zGXzGSr3kgpCp2hroSidDelMh/nCd0OCyWvYo88YBo14CCCumSj7Ey9rObriMgGD7iLDFUae+rD23ih9uuZ01dqFC5J3V0tJX1GTB/pviBrv4IKWDzw69HV0VxnFFXXDYgfxSXVs5NM4knYw60HtREuihKJTu61pBf1h1wsIbY4JSst15+zo7yPgvFIqoCy0OWVhNuINGr4cCWWfSB+3w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796648139; c=relaxed/relaxed;
	bh=aRbtAu+JPezrP05JjUNZ8CFyVDlneX8/Y7Snps2lfF0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=V83N7BhktXeQFOJkCV0ko8RExqSm0YejIZUE/U9gv1k9dyexcEQNs+7M4hLpHZbMurdrUMypCK6GZJI+4l+HlQa6mR5pqYzDVd3R8ICVIuaLbmYp1owRwOPpMDn8PD53l1pMgTGrsaVd2yRvmo/W10Iw13x9Lclz2tTgkOKBlqkXSaSsrNpqzJinE4fFJGJEz5XrqIb/gUk4Vl8e+vvtJlmk+UkCmm8s2xedAbGT5oDyKSew4tAQMXR8FcvjwUL+xablyA4k66gvqwS4L53QNk9EHCSeqohLSh28i/mFUUUHIZRBehy2FEhhIy/EF96w1Gjqus41bkRMzC52DbuJ/g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Je98p0cH; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Je98p0cH;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjhsk5Tjqz2xNC
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 23:55:38 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AFF5D43279;
	Mon,  7 Dec 2026 12:55:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87FAE1F00936;
	Mon,  7 Dec 2026 12:55:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648136;
	bh=aRbtAu+JPezrP05JjUNZ8CFyVDlneX8/Y7Snps2lfF0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Je98p0cH23L/uxrRmv8DT5syuUzx8WQvKVvzwpInGmeikQPfLdLWpoi1RwjJWiDHQ
	 aQFcytdadT05GAGkJ8p7szQR9qIIT4fIpF05QnmkyNYOBqEjba4mBjjkc/HyY3KOpg
	 oxBdm08mTCDdTyK2oIAdhbmzFDYlnJjoffrZCrDxomYdFOPm97F2v2Jkfx+eTLmkrT
	 Ne9BdRTbmWwHPNOC6AnsO+BA/aWpys2GII1rAQBaGka+1c31Oa+9CK6idHrNnKpOwt
	 4PlROv0Q5CGRSwrVNVwVboDwEGwlY+iXcFkwInaW0hCH46u693N6PHHYOdgfuU5uOr
	 jKWJiTt4kqLcw==
From: Mark Brown <broonie@kernel.org>
To: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, 
 Cosmin-Gabriel Samoila <cosmin.samoila@nxp.com>, 
 linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 shengjiu.wang@oss.nxp.com
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>
In-Reply-To: <20261130102711.1855818-1-shengjiu.wang@oss.nxp.com>
References: <20261130102711.1855818-1-shengjiu.wang@oss.nxp.com>
Subject: Re: [PATCH] ASoC: fsl_easrc: select prefilter stage when restoring
 coefficients
Message-Id: <179640985353.164407.7304575056228496509.b4-ty@b4>
Date: Fri, 04 Dec 2026 18:44:13 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1165; i=broonie@kernel.org;
 h=from:subject:message-id; bh=sajFhBJQs2ySUkQshs8blRmc13wlZOO4b01DyfbfFNM=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1hyZuEPi+KNFR3/4C0t9T4//Yu3XOPdnju+eY8zZ0
 9y2zxQw6ShlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBEJjszMszarzK/ZqPr+SzR
 ey72fMrXPq5LVYv74By8wMHZ6/1PyaMM/6yblv9ZFL92Y3FDlpgUe0tpxXzX8mv9eiq1WZJL9b4
 7MAIA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DATE_IN_PAST_48_96,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 18:27:11 +0800, shengjiu.wang@oss.nxp.com wrote:
> ASoC: fsl_easrc: select prefilter stage when restoring coefficients

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: fsl_easrc: select prefilter stage when restoring coefficients
      https://git.kernel.org/broonie/sound/c/4be7e6b1c5da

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


