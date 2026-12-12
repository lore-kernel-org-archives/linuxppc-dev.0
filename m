Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FEE9606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:51:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4qSlFoN
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmjt86JjFz3c3x;
	Sat, 12 Dec 2026 21:51:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797072688;
	cv=none; b=cq8YWKajG4dAYoIaS/jqbkYVssIiFf3k8KtKqR7HF5N4pp/rOPagomGELsVkfFZqIBG43IQvTDAoOBMgAnFekc1OaMOB5tJlF0Mzs78xtbV8EDgw6uB3QyTs7aJc1iSVPjD9CJLeDcmC0Zb/cWOrqPhrHbWEyReDF7ubXZaGcz93QKSuWbu5Z+7GJQhNG9vRcjQLEsdHjYb+FqGQ/LtldyqC5hIa5pMiXMQLN21APz95ZQhj7zXQYMzNvmr4KC2tUgITNszmSwcQtbHRErA5cOvxNOgR0cMTx2m2sWC2VEA+pwebOENaN39irCd7BLM785kq9WerEKHtgsVlqgz0JQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797072688; c=relaxed/relaxed;
	bh=OYznSgND0Fb/j5kKb+XylvTnPbU8BE7KjJHiqIv6e98=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=W7bnc22OAxtXIVKYydKUWLKSvvI6h0TtWXXpEOdymSc4AeLgtgfip6tqSOMtmqU5kP7NnbGiHI+FqmrtczIz9YpyuQel1k+cuqVFkXwvdDh3kC+89kAS6EuxJSqNbhlVlGxLFiN9W3SYrroyadZ0VI7aksyy9DS+QhtiNBObpdGPMgFvuZ6DVWGLb2/qJA47zewrqyexCNZQsR4JA55JIIey3wQ6PCxGONWOZxyJKTylQtiFCvql2p+yqbrONTDHlhwcEGy/TMb8My4FwXNGRe4sc68SeWXG8ka5N+NH4f1rPUiZhO2L6F2LGhJrO5ASxCANzUTYBHolPvz+GHGtRg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4qSlFoN; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4qSlFoN;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmjt76mBYz3c3l
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:51:27 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B76A34508A;
	Sat, 12 Dec 2026 10:51:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ADE81F00936;
	Sat, 12 Dec 2026 10:51:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797072685;
	bh=OYznSgND0Fb/j5kKb+XylvTnPbU8BE7KjJHiqIv6e98=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=B4qSlFoNw4MxjUQBWvGFikTuXtKrZeYq5/m6VyyazlGkcqVVoBlBCpsqcQr8L90AK
	 v1qUN3IhWQhB18kolMZIyJ3Bzb9x70cBJ6VYp5LOzmm+NodgF1SMD7tzoppQUD5EUe
	 k50iJsxZmFC10Z6k3C242vEFRhwwxHeiAlDUxIJ27QPHg/TwuMiBJO5CPGjzFRXTKs
	 aJpoohfIvEVl+ckkmYKlplf13J6xz/z1IiAJ9tLXswz+ERNYYAavllsPOts/s/DrzU
	 i9lt8YIWm5qlsbkHW07nCBFEO5LFQVi8UnrQq7yl5YpDnt/QM6qGgC/y1dcer4mqRe
	 fR0HhXoD6dl9Q==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id E752E3774FCA; Sat, 12 Dec 2026 10:50:59 +0000 (GMT)
Date: Sat, 12 Dec 2026 10:50:59 +0000
From: Mark Brown <broonie@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: imx-pcm-rpmsg: fix workqueue use-after-free on
 unbind
Message-ID: <ac5ee74d-e74c-41ee-813e-241d1ae722c4@sirena.org.uk>
References: <20261212092952.2753714-1-haojiang@stu.pku.edu.cn>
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
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="Cn6+tNbpGf61VTHW"
Content-Disposition: inline
In-Reply-To: <20261212092952.2753714-1-haojiang@stu.pku.edu.cn>
X-Cookie: snafu = Situation Normal All F%$*ed up
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--Cn6+tNbpGf61VTHW
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sat, Dec 12, 2026 at 05:29:52PM +0800, Hao Jiang wrote:
> imx_rpmsg_pcm_remove() destroys the workqueue that probe() allocated while
> the ASoC component registered by devm_snd_soc_register_component() is still
> registered.  The component is only unregistered by devres after remove()
> returns, and that unregistration leads to snd_soc_unbind_card() and then

This doesn't apply against current code, please check and resend.

--Cn6+tNbpGf61VTHW
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCax0nEwAKCRAv73Ows9A4
iTiEAQDy2YgOXRpc7x8BzVFZBuZ198BwB1kXHCOW/Z+pITnAtwEA4yD7uzyQ5e4l
gTecTfDnhwohOtmYyYh8BnMn8TtRvAM=
=xhh3
-----END PGP SIGNATURE-----

--Cn6+tNbpGf61VTHW--

