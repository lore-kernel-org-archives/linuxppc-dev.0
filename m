Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C98B606A326
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 13:45:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VKQAaHhF
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpdbM0FZ3z3c2h;
	Wed, 16 Dec 2026 00:45:19 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797342318;
	cv=none; b=deHMi0PH3dr7HCLRus7951WUzYPmSGs3Rf9oxHqL578SIQfH3UkMr0udmQPSWAEVLe0lmyUViW3ma1htum1eRI0T+hPrDJFQjbaKR8wF4KCE9RBWh5VXe3ACwpT8+FMf+P9xMf48f/am1tVVvyhLf8KA8k9iT/MqTMBPfrrXadhFzRHfOHbJiBrJwUKPl3gHLq54+ub5XCm93r26jHWStkEHmPYQ72z4BFPl/TsRs9boHrNhMSxBEmg50pl/qfDTP2yo3KGrTyASc3zEV2Sqr2+PVOVm2lXNslkpN68VsU/VzbKrp2oGHZm7GH0eXrgCR4WzgnhzI/3JSk702BLkqA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797342318; c=relaxed/relaxed;
	bh=nh3nsE5UxpWjp2sjzTA9qmAAXtgq8hls4vwW5RGKCrA=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=QT2t2bXdVdCGA1zP6/dEXiWjUUu66rAlchcJ0dsusnRYJ2zVQgRsSjntf1TH95UiPLJsbjFzarsW+fdxFP9ut3rmROMDBqEU7/904yQx7ro5zO7mow+MirnZJHG9FF65icqdYeH05fdbOvR1ZFf1CcQAx+VyxsLLnPkKs/oUE/iOb0bETQl59UaGVjUDJGyJP5a1eYw1atY5Frg/5H/AZ9YtUNnMvjhSskE60h0mX9qwrRjRDDt95RyZOdhpIbVkrGt52uSHCB5isQacbM7T0R9WB/yEqgZW4EEhs0hvU6OFZvLkRZHBJLIWYvfoAxjoPkpl45rUWTClye9PybhwZA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VKQAaHhF; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VKQAaHhF;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpdbL2pfYz3c1S
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 00:45:18 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 90AC662481;
	Tue, 15 Dec 2026 13:45:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE31F1F00936;
	Tue, 15 Dec 2026 13:45:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342315;
	bh=nh3nsE5UxpWjp2sjzTA9qmAAXtgq8hls4vwW5RGKCrA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=VKQAaHhFN/ldz2FSykr99Yz02A12qtKq1G/TfEqk+lLT3tNhr53IG2gU72umHwlpZ
	 8vZeMIEGQaHBS+OL2omzH2k2dUIOUPjLjaHVlLHRx4jZKqip0pnp/oVV9IXwF0xmLv
	 F9uMHYWXQ4zPZ10y/Wgi/INMbKqX5fuMSsnbNn/lIvaZXkXBmBfyhqoXKLDCbbne5p
	 QraofdYPeD/+GIKbh1E3lvuQrPMl9gcJ5Vyke6HvpaDg/uYsTxFweYZ7WhH3aPf5/z
	 sU/L6AQWfk/Rkvlva1S5xBITfpL3XniIBEoW8povZ5RvrTzSTeazBK2Bg6EPep201u
	 ULAMp8CwsBwpw==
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
Subject: Re: [PATCH 2/2] ASoC: fsl-asoc-card: handle MR-NAVQ95 quirk
From: Mark Brown <broonie@kernel.org>
To: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Shengjiu Wang <shengjiu.wang@gmail.com>, 
 Xiubo Li <Xiubo.Lee@gmail.com>, Fabio Estevam <festevam@gmail.com>, 
 Nicolin Chen <nicoleotsuka@gmail.com>, linux-sound@vger.kernel.org, 
 devicetree@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
In-Reply-To: <20261215105811.704-3-laurentiumihalcea111@gmail.com>
References: <20261215105811.704-1-laurentiumihalcea111@gmail.com>
 <20261215105811.704-3-laurentiumihalcea111@gmail.com>
Date: Tue, 15 Dec 2026 13:45:10 +0000
Message-Id: <179734231025.5619.2118020483690926953.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=748; i=broonie@kernel.org;
 h=from:subject:message-id; bh=7l7eXJaL7fbsj7pHCQMi7T3eflCyMaYTLj8pgR2XX4Y=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVXdJmSTv97vXukPDT1pjwSC3lrNof2Q+OX5Uv7V7E7
 B49S2RDRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACZyS4eRYfHFTTr9XGWJ75UE
 t4s6iU+6sItZaPW/FxcFthl7neI5oMrIcIv9WMx7jizWkiSWfTsmZlzOVomdLHPv46RDy0+mvBF
 4yQ4A
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> As opposed to other NXP WM8962-based boards, the WM8962 codec on the
> MR-NAVQ95 board has an external XTAL tied to the XTI/MCLK pin. As such,
> the PLL ID should be that of the XTAL and not the MCLK.

> +static const struct fsl_asoc_card_pdata fsl_asoc_navq95_wm8962_pdata = {
> +	.codec_dai_name      = "wm8962",
> +	.dai_fmt             = DAI_FMT_BASE | SND_SOC_DAIFMT_CBP_CFP,
> +	.codec_mclk_id       = WM8962_SYSCLK_MCLK,
> +	.has_pll             = true,
> +	.codec_fll_id        = WM8962_SYSCLK_FLL,
> +	.codec_pll_id        = WM8962_FLL_OSC,

The sashiko reports suggest a probably accurate bug in WM8962_FLL_OSC
over system suspend, that should be fixed in the wm8962 driver though.

-- 
Mark Brown <broonie@kernel.org>

