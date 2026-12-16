Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5492606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 11:25:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bCwnlOyv
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqpPL4LYwz3bl5;
	Thu, 17 Dec 2026 22:25:42 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797506742;
	cv=none; b=QbjPmPhZgOMWND4xsfnb/W3dEqHdqI0rt/bkN+WPihy8DYwWDYFN3ZcfGMfDSzE2WicShkxlDFUT4VB/pTbUYW/GVOV3Zz+Kidm9009YbdVxbX8o6L3CUxeDPX8dF/MEZWDfO8scQgKNTJRIp5symadkAWIOj9GYT2XvgwtuF5v/9b5wVB7K/uEvZRjAo1svEsudd5m/m/qA7Pks+HnldpSdAuF4xM25NJPwhmcY4c7+WUkFaADtY5FYgOR/+lzuWVqLx2F1bfMr70TZ+8QaLOZJfoOyNsaMJNGHkRP9QZMRpzsY50xjPs6Ogdyv0F4Cfnn/mmOybe9QEvmnZnM0Ug==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797506742; c=relaxed/relaxed;
	bh=qltwpEZ5Xk7H+fWo94kSpiFur1htz0Bnj0uMEMI36aE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=Ol72jRhGHkKFVAt6fOSVP5BsSTqIMYaPFO/mVcJ63oA9c3qQ8V4hpkX/gmeYWjezBN85u/tuLI7LjR4CyNoZSrb677F4smGSPgPaZIx6OuajWx+ngAo9VS2X8R+UVGRt1amoj81dN4j0Nev/IMK3wbgyjn00puKPg59HmypOAxcNA0vID+de4LhTF1Ds2MfCgwdmJYw+1GXulI4MuB8Qs2++jCF52Q2/GnRDdGbZx5wEFpdWNCmHSzdx0XFzfERi9ZqEuMFtakwX3wCDAxFKX2R9C5/fpV8C1DUUqd+T9b39yleDQ47raL7JsUeKVDigQbhYPsedIgeu2gdXnKLiFw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bCwnlOyv; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bCwnlOyv;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqpPL0BMVz3bfY
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 22:25:41 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 88E7640DED;
	Thu, 17 Dec 2026 11:25:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 503C21F00936;
	Thu, 17 Dec 2026 11:25:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506739;
	bh=qltwpEZ5Xk7H+fWo94kSpiFur1htz0Bnj0uMEMI36aE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=bCwnlOyv3jkyjNfkH3D2tLGoQ7PaaArieGdl86+lDe7aYnZRpzCw0wT5YNMv+QgD8
	 N8lYbEHubL3+p7pRemVSYjmPzFiql/VcbWlAOR41HnSllGe3qHTKuJOM2aifLqStHr
	 8YqSWnucxx/74QHrot18BKYaU6mUEW/OjNCG87fOr+HofvvzPmG3SIYxNv3egtHqoB
	 DeJsbZWpTHVu2BRdh+Mq/PYh0UxChWpX4hvRNiNQ8TfyEXEf7oeUp4v4RcUO1O3v2V
	 gWo2j4Je4CPCAcC78VH05bYGQVNGWaI4C9DxvUfB1OK/kp+5jj58jQnHfs2wAgsVfi
	 PkoofzdDthb+A==
From: Mark Brown <broonie@kernel.org>
To: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, 
 Cosmin-Gabriel Samoila <cosmin.samoila@nxp.com>, 
 linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 shengjiu.wang@oss.nxp.com
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>
In-Reply-To: <20261216130130.3155711-1-shengjiu.wang@oss.nxp.com>
References: <20261216130130.3155711-1-shengjiu.wang@oss.nxp.com>
Subject: Re: [PATCH] ASoC: fsl_easrc: Restore cache-only mode on resume
 failure
Message-Id: <179742946100.5654.8016471363156454451.b4-ty@b4>
Date: Wed, 16 Dec 2026 13:57:41 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1147; i=broonie@kernel.org;
 h=from:subject:message-id; bh=JbD1+dcOo2sOQMt2yRYxbxWXb8ZsF2lPLqnyWNNfO2A=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKVj62/mVd+dqHUrBnZt4p3G93r22Ym+6iaWSyiK6RhR
 7Pfp436HaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZhI3U5GhmmPOvyiC2eHXLDS
 V711YDK7MPMFv4mB9heubvHO0jIzbWBkWL7XtTn4wIvWlVHzS9c9cY9+rHv9QwfzJaFL7VLi0wS
 3sAAA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 21:01:30 +0800, shengjiu.wang@oss.nxp.com wrote:
> ASoC: fsl_easrc: Restore cache-only mode on resume failure

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: fsl_easrc: Restore cache-only mode on resume failure
      https://git.kernel.org/broonie/sound/c/a76172907c17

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


