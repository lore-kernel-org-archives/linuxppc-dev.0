Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96393606A320
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 12:26:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CnIpItcz
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf0Vm23F9z3cbQ;
	Tue, 01 Dec 2026 23:26:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796127984;
	cv=none; b=RGZvK+Eq8V/HEqbm82NvuKgkweZGznIeY3rZNxZddMJQ1hhqP33ykWrvqriFRvsOliQM1Gnakc2zdp6GHMAmnGrY0BTHJRXXP8tYGv8gELWwEOia+wGt7jXH2qSJgE4Im1wlAuFLjHNugh8tS76iG4RnOgDnuir7oPIEhGs+RurG+VH07gIMhm4/nxSq37PMYU4um6cRIHEXD8Tbs4Nl2aXAezjAWXFH8ONUXWfglpO0fTrqiyweueHkNZvhEorkrL6FHhZLcXYkxIZPr2dFA4jugL6Jx62b0XNKu6f1HAgSmlgBaVZpfAHxMqUWqoGC9UmUpQ01r3HQe4qhnXA6kw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796127984; c=relaxed/relaxed;
	bh=zFHjUXA7dznXZmjFF3JAr6S/j8fwQp4d5elV7Xhis9U=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=CS6PfAF25LEwgQY4/HChyNR1enk8c9d3jf/1sSv5gMWNlG3euhFhPNSbPKwe2yQHjGSGXfRrK0J57gi8E0SsEfLOa+K2Aw1t8MO5+jbOgZ69WpCa/0xQX8r6kvsDiSiTR9t7CW+me136JpXWDwE5IoN2Bnu7/KZbiJ9efdtRqrX6x7V23tbHEIvjkA2+IwIFBJgAU5QEEm4SiUWrfjd5qjGzMKHy4EWMWY/ZUIh3UmHdu9d5IA2c3gxUKtsM8JEqOpDetdjblYd0T/ac7hN/JRI743UPJ2qFPY9iEkM1DLe591LGM0AZfqvLirUCc05cqpjcE06mhdFwSZi24aOEzA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CnIpItcz; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CnIpItcz;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf0Vl2Y84z3cbH
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 23:26:23 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 61F8661E10;
	Tue,  1 Dec 2026 12:26:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CE791F00893;
	Tue,  1 Dec 2026 12:26:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796127979;
	bh=zFHjUXA7dznXZmjFF3JAr6S/j8fwQp4d5elV7Xhis9U=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=CnIpItczJwSFyzqNW1RdZJTlipn9nfOjs/+/TADx673NI5jxvVmNRxWcDdq6OhRGQ
	 ngi/B8/cpf+nAPgkffpnOcjQ9pYnjwulYNNS3kMxSJsEE1p+6ICn/O4HwQUU+4O0vu
	 WQ7TCSdCM8y3S0jQugRvJaxL0FJCEWPXXBAuoF55nnyVKR+Enf/PFdIsSZ/BFi57XR
	 R8yf0muyhZeemnEnH8rERAdTw26T8Ow/ThVT7ZHzxt3iMK04+gTvY8ypennaviox+s
	 TWoggWO3cIWJp5zPqnpZfJlhF9pAO05U4wuPFYg9/TG5F7XVSOZWuXLt0ozaoEQ2yX
	 7LjiuPMdAtcsQ==
From: Mark Brown <broonie@kernel.org>
To: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Chancel Liu <chancel.liu@oss.nxp.com>
Cc: linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-kernel@vger.kernel.org, Chancel Liu <chancel.liu@nxp.com>
In-Reply-To: <20261130-for-next-v1-0-378732659693@nxp.com>
References: <20261130-for-next-v1-0-378732659693@nxp.com>
Subject: Re: [PATCH 0/2] ASoC: fsl_mqs: Minor driver cleanups
Message-Id: <179606600833.253439.2380207207535845917.b4-ty@b4>
Date: Mon, 30 Nov 2026 19:13:28 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1402; i=broonie@kernel.org;
 h=from:subject:message-id; bh=rwzB2Y19zUjpazy11R2nTIBsT7gNvE9OkMFofNGtSPY=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL59jzXNVKRkp57Wtb9UUjFtM6MbQE71a94RVyV/rHj9
 Y/6oNKEjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEzkxitGhuYGT2u5BSuvu7T1
 OdwSj5XMY9J7KLP+m+ODrzUCz+ZlXGL4Z7J08rVXV53DbvmfTysx4bugGvBI6MivdxVVCS3WayV
 TGQE=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 10:54:43 +0900, Chancel Liu wrote:
> ASoC: fsl_mqs: Minor driver cleanups
> 
> Clean up minor issues in the fsl_mqs driver. Remove unnecessary
> semicolons after function definitions and disable runtime PM if
> component registration fails.
> 
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: fsl_mqs: Remove unnecessary semicolons
      https://git.kernel.org/broonie/sound/c/16ff7b03696f
[2/2] ASoC: fsl_mqs: Disable runtime PM on probe failure
      https://git.kernel.org/broonie/sound/c/4c09bd928bfa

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


