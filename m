Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 115F0606A31F
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 10:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L3oYjsmp
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jq9KH5frrz3cdM;
	Wed, 16 Dec 2026 21:34:59 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797417299;
	cv=none; b=S54rvbs+AAho9+i4PN8ZfxuR7+kTFtc/+mUeKzkhA6pGa+60n73C5sqhfBRiC+bgbTfkjJOg5OTiiHveOA6mIndOdlUlxqjvl5dNHzD1iSxTQuaPdXl+TF/Kq0428w9fLCn0jQOTavYCGJyDhZ8kf3YOsLV5yoFbF3sEJFsvUalmhZf0vbSVxwURqjEdsMNUj3nm13snHPdl7W4bEgxGAZqmNDkA7jOpEOXslfKpewgbsa11M2EP5coY2x24y2jTNbAwP5AjlBa72J1SJv11FLjcnEIjC81FwMRhdZ3c/q0LKy0TW4aeEpa/UdHh+rJwGtaThoKj0pxUzh5hgdUSfA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797417299; c=relaxed/relaxed;
	bh=78i6G2762Q2kCzNAYXprwqidNauq6Z5OW6QrQLwu+W0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=McsH1OAZ4XXt5ellcJIfbBfe11BaDn90OiIIMVq66wJpHHw/HfLXak5vyviKj1qj4Me+MIgDoutG+0Cv3iyeHT6IYhZ9iZ41OyaFQEP/9rE3LDuykx6WDWwf1jpTLLc6Fsu3Exm4ZiQPM189pwLEpg9gLbgNo3xmk/+7sfRyiTFjsc7WEH/y5VqBFjLAXTOXxzLkMd+MP3OpDpEkJ7g221BYmnVXV8cT2+/ZuuGJhzILobPpM3h/zIvt+JVCyzTe69rdHfdDczbnsQIeqQwSbsjsJd2Gz8CbdEPJNeal4gyrcI2PR3H57Nlo+PgOospM2v0dIl0poua08TMkV1YmfA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L3oYjsmp; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L3oYjsmp;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jq9KH1VWnz3cdD
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 21:34:59 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 56C9E62739;
	Wed, 16 Dec 2026 10:34:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DD411F00936;
	Wed, 16 Dec 2026 10:34:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417297;
	bh=78i6G2762Q2kCzNAYXprwqidNauq6Z5OW6QrQLwu+W0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=L3oYjsmpTOQ/q6wtPTvGdJmSOeQl+yyQqYXK+N5QfGpZgfWchqZ9vvs3t4B/TVS2V
	 +NuqymQ7/EpWR+5F2awiJvrRezNyv0Ufw+Y+hJ2pquFhTfeDvbhpIihyf4F6JINWmS
	 aKNvbWUGmnOySqZu1+E3XGP7fbTbKi/H3LZIosjRLn7fHrQhnmYHKQbDo+pz1GD3p8
	 IdaV0EyJCxKiQlMAfS7QRwhwPg7cuThZez8aF9IoRRTFuTL/urO1zCDFhXBeOdiYhp
	 a50C5t1IwvR5JEVArUf5ZITlnZi2iMJRIZyeIS6NDXmmjsszsc0h3p0PRcIOg5SKPs
	 N+UpOoHuWSRyg==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Shengjiu Wang <shengjiu.wang@gmail.com>, 
 Xiubo Li <Xiubo.Lee@gmail.com>, Fabio Estevam <festevam@gmail.com>, 
 Nicolin Chen <nicoleotsuka@gmail.com>, 
 Chancel Liu <chancel.liu@oss.nxp.com>
Cc: linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 Chancel Liu <chancel.liu@nxp.com>
In-Reply-To: <20261210-for-next-v1-1-b084a86ce982@nxp.com>
References: <20261210-for-next-v1-1-b084a86ce982@nxp.com>
Subject: Re: [PATCH] ASoC: fsl_rpmsg: Add sample rate constraints
Message-Id: <179735201698.5619.543535482082422003.b4-ty@b4>
Date: Tue, 15 Dec 2026 16:26:56 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1105; i=broonie@kernel.org;
 h=from:subject:message-id; bh=2ivWO+w+Zs8R7F1lBlEW0bpJNJuIc8fnjtnqSYTskq8=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKVMn1nOYfPqji43UQ8IJFJ6jPfJ5+9h2z3/zeeXObWy
 vXcSnhORykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACbygZ2RYWmOrvuzLDXR8O+M
 zL/jRWe+Wly34dBBsfwALuG7PXbncxj+e9R/ma0dG5SsJ7ZlikGN3/WpHeEmvO8ju/SOpxscs5/
 JCQA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 15:07:28 +0900, Chancel Liu wrote:
> ASoC: fsl_rpmsg: Add sample rate constraints

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: fsl_rpmsg: Add sample rate constraints
      https://git.kernel.org/broonie/sound/c/d417d36dc929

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


