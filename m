Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B87C0606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 17:29:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ih8n0imM
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf7DS3HG8z3f4Q;
	Wed, 02 Dec 2026 04:29:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796146168;
	cv=none; b=Yy6iZ58lww3zpRHwO1jncy3M399T79UXAjYgRPJZcOifwK5bNuYfK6FQm6NEbFy3qp3MHgAt0L4ZE9t4LnXdehoSRrcEEVam1ybKoqlJr+ICwQwCEFBQa4b+Be2NHml+aV8O8II4tDCs9qHReIkSMeGETP8q3zgv4ueiRX9ieGmeoFMBB+B1Ix2OR3M6/XpMohhgXlMtHCrZAM5MZK+fw1UObcAmPlE+5IuX8DcUHsA3bSsyB5/WudZAj8GpyOy/ugssda6nCZLNlUOfBMHZsoOrKZ5+ruFRK3hnL0UvUFCCAbXVrwOSlLVUYoEbuNhyCfWkzrG+z86BL2jZsX4cog==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796146168; c=relaxed/relaxed;
	bh=ikyFtKl+vrPnsjpbdtruJaZjgAnP72q5/0CiZRlSpqA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=Y9Zm7dKkJeD2y5EDeD9DL1Dc04NlVwP8B+65s0xXHxKWAp+qTGJi/HxkOzg23AN9QeOTHJUiy3g7eexRRT41EsMyfaQTCUF5x2GAiJgxuXUBcP/nRDsU/MDTrR7IW9AoiF2v8zGFPBkCxtEqvJR3v5gbVUcgDkZPNfwkhub2M6DiiRNOoy0i5VlLcxa9JrzDdSX1hucXRKSFhsBZFSSvkcYiqK8q0Ma9J8iUustzSj5WKDdk2xP44/BiWc1L/mrP3Rumo0OLmB6EYVbRkpsNNVlb5fa9t17e+oDZMihvC2l3sHg7cDuffMtzHpeu4pvbcS4hAJT6OmRyK3EWFp7eTA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ih8n0imM; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ih8n0imM;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf7DR1TJSz3f46
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 04:29:27 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4048460CCC;
	Tue,  1 Dec 2026 17:29:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02E7D1F000C1;
	Tue,  1 Dec 2026 17:29:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796146163;
	bh=ikyFtKl+vrPnsjpbdtruJaZjgAnP72q5/0CiZRlSpqA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ih8n0imMCN3bW+KeLJlYgL9bfZCrFKY3E3qeqwTdeQKkee5eYofEx+G1MqT4d1iM5
	 xUyZ3yrv/N9Hr1iVVjgi3UYakD2+0zDDYAhm69/wtwWv5i/g4J6zGOYwt+7Nexqnj9
	 Zbu1/A0GtQrHjHAA6hH/WC2eiPHi8cz87WinVSZa35af3OTwUw1ElhG7iuwaqb3wA1
	 fnxPc8GEWybxjOCzm/LUxVKioq7qOqKu87Bfx/WXXmv3Ozooyv55E5MF3qh22wd3vg
	 IYMJRzTSVIZLSVAZdF8Wr5ojNcNZgMbcXwyzVoRxrgaHezVRl/NYS6XxAFwjAYKVXj
	 X2B5J0v24GivQ==
From: Mark Brown <broonie@kernel.org>
To: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Manuel Ebner <manuelebnerli@mailbox.org>
Cc: linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261130184125.1824415-1-manuelebnerli@mailbox.org>
References: <20261130184125.1824415-1-manuelebnerli@mailbox.org>
Subject: Re: [PATCH] ASoC: fsl_aud2htx: Fix kernel-doc
Message-Id: <179613907585.59486.16374742681988639491.b4-ty@b4>
Date: Tue, 01 Dec 2026 15:31:15 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1084; i=broonie@kernel.org;
 h=from:subject:message-id; bh=V339YS8Deq6gv+0Nh85P8tc84DGN/GnCc5++35gDT5A=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL5mT+4nitOi1Q50b9H+lLLgtC/s+Y8j1z92E5y67JNx
 7L01l+a2FHKwiDGxSArpsgSl8X9sr7k9Rq+gwvbYOawMoEMYeDiFICJhNQxMuxReqL5+3dEUdam
 uV/SglTN5853e8k1W8paUzL/GdvCBeEM/9Nzbv/6Pm9nokVy+LxnC8NLMqJkXm6o/eGyfarCYqO
 tFgwA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 19:41:24 +0100, Manuel Ebner wrote:
> ASoC: fsl_aud2htx: Fix kernel-doc

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: fsl_aud2htx: Fix kernel-doc
      https://git.kernel.org/broonie/sound/c/1c25e5d16a8a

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


