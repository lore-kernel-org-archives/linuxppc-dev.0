Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7ADD606A329
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 10:27:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fVPQCPB0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jq98719W9z3cdB;
	Wed, 16 Dec 2026 21:27:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797416823;
	cv=none; b=OhkcUEjj3AG1h2wZZrEYgGdzbVKgr5kH24cUsZqR39qH+xzkAzYNm4eun7AUFpu8Wu3149Qf53NVQoUOYLgmJvAYe1IE3T+jqBKxdTwEG+jf0DUZnCfQG8Nmv1rZUxr4pkhVmG9nvze2t1L9+gLzmhI2RnP8hadpn/dzk95TUAVO47cZViiSZCmU2ZKq01r48/UAFHjkox44A/M4jHSd28HMXvJKUbgK/3kzUS37Yj1xF+4Xvd6XaLZr1rGm+3PNtufVNWddviTbc49x0jHEbVjeTQKHiXfi2cv8GIzIHh3aIvFNdEW6uXVK8kT3mBlZfImhiVEPKYtzwpIP5Zjcpg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797416823; c=relaxed/relaxed;
	bh=59/IpzVdyvVVl8IHmFNZB2tss6WkcGRCReFOe7wGg0I=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=Q+q5zG6dChDSyE6Q5LltxeVNzCNYQlB9pEk2Wc9CyMbDZ4E+RmfmkMKcPCKu7XsaO8yt/T36w78rI2IJ0GDqOCXGF9rOyRM6PTFo+aDnAEMEHgPqR3kfJmR1GmCH4UvykzDlCrL9GSDFyNhp7SB2PZTQq1sN3yVqSPq/aIhf8NJJj/rRE83YLIe+VZQRvqEnNP/V0VdOjScvEFsovPHgDKLp06g7uzi1V+4iu9hy/O4vLLq3pjR1bx6mIRRuZr4HieMHaFYh7jZPo6UgccRV/lyvKUDp+FLlnUfAb/qlFV6hO/JxM4eg4h/47xDYQbL8+kgaSwS2j8xiiKGDkYlcVQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fVPQCPB0; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fVPQCPB0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jq9863Q3Xz3cMc
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 21:27:02 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 20EF1403D9;
	Wed, 16 Dec 2026 10:27:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF0E11F00936;
	Wed, 16 Dec 2026 10:26:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416820;
	bh=59/IpzVdyvVVl8IHmFNZB2tss6WkcGRCReFOe7wGg0I=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=fVPQCPB02yG3tDbcvXAZA5Ur9/DbJuP68i1HDepSshvBhZ/BKRdl5mXAnNYOeYh8T
	 P21u6c9NWZpOhOWpsxj/i8j5tSThcEmC5IMCmDQZ4mQT2dU6sgYQg6dN2omqH+lmyS
	 wOS7de1QFvTibFUldeOEMpzJDQyVmtPdvmgAiFv2Ky4E3wSwTug/BHl8fpQ/sLDQXC
	 0du/gwfEy33qjcLAqBOaPn7ddqGTC0bxU2CpJpzb68vvJY5lbCN8XOFq3bVrFWVhZx
	 ylK57J7gRqKSdV1kD6Y2+jmRF+LaMGw+Hy77McXBxO0mLCfRPv+ZPiv/SQcj1qre+Z
	 Rw7QkBJ/I3akg==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Shengjiu Wang <shengjiu.wang@gmail.com>, 
 Xiubo Li <Xiubo.Lee@gmail.com>, Fabio Estevam <festevam@gmail.com>, 
 Nicolin Chen <nicoleotsuka@gmail.com>, 
 Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linuxppc-dev@lists.ozlabs.org
In-Reply-To: <20261215105811.704-1-laurentiumihalcea111@gmail.com>
References: <20261215105811.704-1-laurentiumihalcea111@gmail.com>
Subject: Re: [PATCH 0/2] ASoC: fsl-asoc-card: add MR-NAVQ95 support
Message-Id: <179734272710.5619.9228932015360271364.b4-ty@b4>
Date: Tue, 15 Dec 2026 13:52:07 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1668; i=broonie@kernel.org;
 h=from:subject:message-id; bh=FAWvWFjq0b1dTt7jK2mKnGP57L4UpRkm5Z+3lMoH2oM=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKV0gv0/d/qadv5Zl2taEmQUL8V3F/7gtcz3TlWX+DZj
 f7NU393lLIwiHExyIopssRlcb+sL3m9hu/gwjaYOaxMIEMYuDgFYCIhhxj+ynoGpV/hDWwMZ2T7
 pfCiuzjf2fTr3l8RnJdPuK3qDWJQYPgrPjuuWPPKOvMVO8vlzKu2/NwZsPxwZXPSidwZ4ac3LH3
 GDAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 12:58:09 +0200, Laurentiu Mihalcea wrote:
> ASoC: fsl-asoc-card: add MR-NAVQ95 support
> 
> From: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>
> 
> This series adds support for the MR-NAVQ95 WM8962 codec integration in the
> FSL sound card. The codec's XTI/MCLK pin is tied to an external XTAL (as
> opposed to the SoC's SAI MCLK pin, which is what you'd normally see on the
> EVK boards), which is why we need to change the PLL ID in the sound card
> and why we also need a new compatible string.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: dt-bindings: add MR-NAVQ95 WM8962 compatible string
      https://git.kernel.org/broonie/sound/c/b15aeb325e02
[2/2] ASoC: fsl-asoc-card: handle MR-NAVQ95 quirk
      https://git.kernel.org/broonie/sound/c/74082fff3795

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


