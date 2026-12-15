Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EB99606A68B
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 14:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jEnjEIAN
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpflN43vMz30Tm;
	Wed, 16 Dec 2026 01:37:20 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797345440;
	cv=none; b=ZASdZFNoiThnPM5N+0oU01AhxtTEiFbJjXGDMa8GpIpbjPXpYRRkKlfcSU6xq3ZNy+ewkv+VG7Eia/X6qfDYAR/yUgRJySwCJqdT/ozqZyYHDWRVJqr39P7lTMuaSA3MrAVektXjuTUoLb1KY7gop/C0Gv8dFcXTqKXxfKdyMIqg5zr4ZZp4gS5IJG7d7EI+FwcpxZ5OuRmXy3Kzg+bC2S3rLXAia6slFudfIDs2V4F/go/dnIlw9yJRPUKy0+t9GhEPpryRXRMlSAo6rnrGAOCxiWjl50RmiUvUYL3tmBW0Jrkk1Tvd1YGZWPJjG3vmRWVQaUL68IVDmfSznLxdIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797345440; c=relaxed/relaxed;
	bh=5qiaiY9xR3cwyytdFVXEVAmCMlJPZ5sfoFkH+OBqSCU=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=Be1/FAuHrPLdDGqt3f43r1vJBOWICe2BnoPuLowr2OMKD+4h0CfpNHnrKmGKXLa6S80Pzfzgckwywv4+KrTMjquHgpSKaoSWe3Jd3cxOEtVEVpvJ9vkfzU8EVqWncPNJHBOxbur7paPKVRfyJ1sViKLGuRKy8LNT+qhWh+UKJcMpMelfeVD+aVDKxTGCRAYNMkQ7KaNV1D57XGYoetaAPGU/lBQvUdL/QjHThA0dpJ/DmVnB3sJvP39VShnLQLXnk4Kho+MZ8MtBVJ7akygozh0KwhIn/XJq9y9v8vG3LmsyP/si12fhQHtmob92dkw5xzXKJuZi27sMOalYXIWyvw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jEnjEIAN; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jEnjEIAN;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpflM3M26z30DK
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 01:37:19 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 941CA605C6;
	Tue, 15 Dec 2026 14:37:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9ACE41F01564;
	Tue, 15 Dec 2026 14:37:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345436;
	bh=5qiaiY9xR3cwyytdFVXEVAmCMlJPZ5sfoFkH+OBqSCU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jEnjEIAN96LK8emRuJHqDuENtrZ1y86O4XlA/V3JtW2ZRjBuEUAPWvkUC7i9FTGyF
	 67gVKXxnjDlQAGRy2PRoA6wHh6smrLQeYYoe1GTWOXmzWfG92hz3Z7pfBA81NqIhh2
	 NK0c6xtqpg3a+dExFeGJD2cNaIufe9MbaRiC7PP/fy7iwZoj0eRso4iCXdXgzGA/yN
	 qRJ57olP6eMUAkHIcEaI7ms4+abS6TLqfzuoIvWVzbHcg3cGT3KLKYk+L40OGPhO/t
	 V73yndQRqKi+03Wx+vs80JsriPjj0XkFuL5IzkEgUcxYXXS5lT0knsW7+qIZ48Joak
	 2b/F/JCczdykg==
Date: Tue, 15 Dec 2026 14:37:11 +0000
From: Mark Brown <broonie@kernel.org>
To: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>, Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>, linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH 2/2] ASoC: fsl-asoc-card: handle MR-NAVQ95 quirk
Message-ID: <f4a7e4b5-42b7-4c31-9113-fdf1bf9e6634@sirena.org.uk>
References: <20261215105811.704-1-laurentiumihalcea111@gmail.com>
 <20261215105811.704-3-laurentiumihalcea111@gmail.com>
 <179734231025.5619.2118020483690926953.b4-review@b4>
 <9136d0fc-5863-457d-b440-0189e9a3ca5c@gmail.com>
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
	protocol="application/pgp-signature"; boundary="bS6AZMEn1wFo1rCp"
Content-Disposition: inline
In-Reply-To: <9136d0fc-5863-457d-b440-0189e9a3ca5c@gmail.com>
X-Cookie: Slow day.  Practice crawling.
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--bS6AZMEn1wFo1rCp
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 15, 2026 at 04:27:41PM +0200, Laurentiu Mihalcea wrote:
> On 12/15/2026 3:45 PM, Mark Brown wrote:

> > The sashiko reports suggest a probably accurate bug in WM8962_FLL_OSC
> > over system suspend, that should be fixed in the wm8962 driver though.

> ACK - are you OK to have this fixed as a follow-up?

> This seems to be an already existing issue with the codec driver.

Yes, like you say it's an existing bug in separate code.

--bS6AZMEn1wFo1rCp
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmshUJYACgkQJNaLcl1U
h9Cb6wf/eOQoH0pni7T448d/eIR0gz+LTaknMv/BReRcXBqvfj+FqzqJkjbfMh2u
pdOgNUbuDGV39rcxC96NZ4Ia+FbhMm0y5SvJiplSLHz1UJFFUgQiDUaYeF55A/qh
4+ei7e8qzKq+9TkashXczVLgNz5Gff3KAjnHHW78Lf7xZ1FejtFkL/CqmS4Szxsb
fjn9b7uMagEGipaoq7ljLsg5f34GkcNXSAjUjZcpvkcv4kHPyxia5GF//u0Xke9m
0XephPUJ/ROexjUR+JlwBWkPuMTQJ0SLSmtrk9aFNHI6SULmcFIcAADemNrcL+7w
IvZQkfu15riV3kwjUTEZ8hj/bVcL0A==
=tbcS
-----END PGP SIGNATURE-----

--bS6AZMEn1wFo1rCp--

