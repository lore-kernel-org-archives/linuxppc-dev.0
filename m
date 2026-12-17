Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD38606A323
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 12:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brS9xajP
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqrCl6gyQz3bl5;
	Thu, 17 Dec 2026 23:47:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797511651;
	cv=none; b=OYfoGTgSqO5GLsIDDsXRkWHmS6/eY6+1ZB+RMaUaCOGLxSkRdHYQCdVAEBDvRXslEx09aitPfKRnI7X1SPWAMm/0e1QPoQ8m78fCwrg5bf7ByPprr/g6ARlkjcAiEKhna73VT2WRS/TWJebVyPDSFK+84KK7vKdqZLcmAnmPIIhvWnCY9sv2j4jal90IcODdbrN32o6+dcIXSUTlxqytMFvxtC80PGGqmWrbz8gsvWXrxutDIzCIpmoK20DzPED6XYavVF0Y4MmpaWJ8OLI0wup5Z7gs+WDU3Uy3FUi15zHZHo+vfiAH+Tg9K4ByFVOgY5zm31Emp7EqCuWI002spQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797511651; c=relaxed/relaxed;
	bh=cofrl0W7SxOE8YCh2STXfNfB0CM7QQ6V4JLFydOomVk=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=N2gvuCie2DVAFfSzbwAYqgVrV2NrgCncgy5APJoSphhiJrd8la08GPF23wFuAZk+ZMRYf9Ev0+VJY0Rnuxs50H+Qg2kyn6BTJS+jNgSvDzP3z0P1Rx0qA3/5Q10rZWj7EY55V1SzERbavTgrpQRg8TU76qUJ9gHr8uGxhIJ/uHrebptsGAai2a2FPvmXj0s1JIrzrE+uQMcBsMVzpgu4k6L41IBgfxG+VG8q5qh3VUt7Ijt1byD68vFh8krAz5nkikGiiWfxQaZ7mHpsz6TcU5xNQb3QphPkyCqwA1BBGdsPL4mpA5M6+FKwL4kz3WLrVTFbmu6CqzNszBgUme6AgA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brS9xajP; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brS9xajP;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqrCl2Cddz3bjG
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 23:47:31 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D86B9457BA;
	Thu, 17 Dec 2026 12:47:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D04B1F00936;
	Thu, 17 Dec 2026 12:47:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797511648;
	bh=cofrl0W7SxOE8YCh2STXfNfB0CM7QQ6V4JLFydOomVk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=brS9xajPzurza/mFs+91WzOo5zFAzw604FoFOvF+9Th1IVIeKbQrBzhe0PqIv4Es1
	 kX+b03ohj6MHGafMxcN70SZASL8yHOM1QHC8ZznhOB2pivitMr48c9VTJR2kzXNiVT
	 LOCFVZCW+uIzolw8oaFbPAHsUoRl+swp5gPmr7Y2kehwliPDvsNZXX/Bm/AzRbql7A
	 P6VeH/gAwSwIFjEcG5KjkLeMliXvr1ucPSo2rBbEGiHdpQITgAfqB3PdDWJ3HeQ6j5
	 /JXPJZ0C9SvHRS5G/tTtHCttIQeMlEl4t+qiHWMAN81hnZxE6H7PylZ137/qhIhfYS
	 GhqEgcyij2o3A==
Date: Thu, 17 Dec 2026 12:47:23 +0000
From: Mark Brown <broonie@kernel.org>
To: phucduc.bui@gmail.com
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>, Xiubo Li <Xiubo.Lee@gmail.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Viorel Suman <viorel.suman@nxp.com>,
	Chancel Liu <chancel.liu@nxp.com>, linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH v5 0/4] ASoC: fsl_micfil: Fix runtime PM and resource
 handling
Message-ID: <397ee82e-6993-4f5c-862e-2d3e926b73aa@sirena.org.uk>
References: <20261217001049.1309-1-phucduc.bui@gmail.com>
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
	protocol="application/pgp-signature"; boundary="OAIPaYHcsLit2KN2"
Content-Disposition: inline
In-Reply-To: <20261217001049.1309-1-phucduc.bui@gmail.com>
X-Cookie: You are magnetic in your bearing.
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--OAIPaYHcsLit2KN2
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 07:10:45AM +0700, phucduc.bui@gmail.com wrote:
> From: bui duc phuc <phucduc.bui@gmail.com>
>=20
> Hi all,
>=20
> Fix several runtime PM and clock handling issues in the
> MICFIL driver, simplify probe error handling.

This doesn't apply against current code, please check and resend.

--OAIPaYHcsLit2KN2
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsj2doACgkQJNaLcl1U
h9DxYgf9H7iWl420fr/UoRf7WER3Cchx9oVmmwJi3Jk6GrZgO7iUmxTlMnKKSF0E
Zw97Y5JegR8FThbVLImCDAdsraz6VwUkIrKze8F+b/cJoazLZIZnH4dm4xhrYFYL
PcIRpjwi9ClePwB2Wlvsd7I+STBsz6+ZxvyEq1CsSW+036OeFCW+iVioloVvmJBf
oJs8kc9Ma6QH1h5ZM6uOPzAwu9GkvECr4RYB8esQlRzYKrHONwWAxoNUQQ1ra7I+
RvxPdcdSGNCrgsNsKZOHRKsgDq93KCqblILA2JKiVHl+H3+8I746ulZSf+X+fde5
Czum+a98/y/Q5AIyCCMH75s85cOXRA==
=+2tt
-----END PGP SIGNATURE-----

--OAIPaYHcsLit2KN2--

