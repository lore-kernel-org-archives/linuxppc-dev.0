Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2960606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 13:53:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QeN9JVHv
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjk832Twsz2xNC;
	Tue, 08 Dec 2026 00:53:07 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796651587;
	cv=none; b=XSGvVPc0NW7HJ96xG0qBG6zYctXmuNXuVki9+kyV5InJXQIzrlhBo49wuqWJxQc0W7304JjwsV33qIsQqnRrgYOIyvB0JafXY6qTJmMEd0yWWJeFEdkAnYHjpuRnoChi1gEvh3b0SeQJDBLSh1jCEEO5SE288swLnTyeoyf8MQfed2JtKzt7L/oPMCsN5s4P0WL5+67CASZlIDmXq9TiRb+BUdT+LobbFjcMvSaAALaxMi2ubwY2cxSMzBCWkpYFy6pN9NDjkU8bOyf9Rn5yUhp5+8ktcia4QYHDCd1aYeYAK6F+TN3s1CGHkHvBLawWfmdG0ZipA/WfE8+3c6ykEw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796651587; c=relaxed/relaxed;
	bh=NRaMxRv5LafXuULOG7I9uRSSwg4vF0x+oKX7NskXuxc=;
	h=Date:From:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition; b=kc5fK2AtSHfnNk66gQoU7ZVGqn2ctapG3NvjrhF3pG0cS2tF8Ms+dv5l3LQRbAzB/u4iJtIVEneT8RdrGtsiKVWKgu4IXzhnJhu7MWx+z5Y3Z++AXGKsoMP9Rk821ogQyGaUyUzNjwIZ3pNrp+k5LI0OgUE1aTlO+ey3F5WAyA4rq2oMKbfaEbHXy28wc4tjHOqZKRYvUZCJ8JuX5N2rFLQLiK8WU8PWJ/BXEzrCmkldE6IcVrhdybZUM/TAGwV15e557YFOmEgrx08lEBokRvYj9Zevs/gXS2CH0zoZLc03RGEfreTr6C9sUV2SplfGpy1uLI2X5XMR/J/XLFW15Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QeN9JVHv; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QeN9JVHv;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjk825VY7z2xLh
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 00:53:06 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EFDF2400B0;
	Mon,  7 Dec 2026 13:53:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28EB31F0093B;
	Mon,  7 Dec 2026 13:53:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651584;
	bh=NRaMxRv5LafXuULOG7I9uRSSwg4vF0x+oKX7NskXuxc=;
	h=Date:From:Cc:Subject;
	b=QeN9JVHvqfExl+dn3WwQUqToV2vQRSuYh/ZQLIkLalJaA3L4BCrjdvQqLx4+rABnj
	 85wEONHHvDgPfaDZjMwxkA3X2BFc04wwgbsZg7CMfUTomtsXX+Rjt75hPYGj53CkDC
	 xknN3YdQcPdwGVnroEOonyRaW4hjeqdvKbxrBIMCOjp761oyO+B/i5ESyE99fqg2wy
	 jjWOOnmiWzzplFLcX1d/5K1oyJjID0Qm4MYx4wxW23fvqG0B5t5rAgGBadHIuwRbL0
	 kcvnIQfGhNfr8sYd7Vwgp5nGNf9ht8dhwe/rL9xYVw6RarTTDkwWxbt75c796THyWO
	 IMe8QO6FF4COA==
Date: Mon, 7 Dec 2026 13:53:00 +0000
From: Mark Brown <broonie@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	PowerPC <linuxppc-dev@lists.ozlabs.org>,
	Thorsten Blum <blum@kernel.org>,
	Thorsten Blum <thorsten.blum@linux.dev>
Subject: linux-next: manual merge of the fs-next tree with the powerpc tree
Message-ID: <axa6PEdeL1kMoX9p@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="neFNrXgF21x/yxnf"
Content-Disposition: inline
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--neFNrXgF21x/yxnf
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the fs-next tree got a conflict in:

  arch/powerpc/kernel/rtas_flash.c

between commit:

  1e39e928fdf37 ("powerpc/rtas_flash: Use scnprintf() in rtas_flash_read_nu=
m()")

=66rom the powerpc tree and commit:

  26b921a819466 ("powerpc/rtas: let procfs copy out reads")

=66rom the fs-next tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc arch/powerpc/kernel/rtas_flash.c
index b442937cda310,5ebaee7683efb..0000000000000
--- a/arch/powerpc/kernel/rtas_flash.c
+++ b/arch/powerpc/kernel/rtas_flash.c
@@@ -299,8 -298,8 +299,8 @@@ static ssize_t rtas_flash_read_num(stru
  	mutex_unlock(&rtas_update_flash_mutex);
 =20
  	/* Read as number */
 -	sprintf(msg, "%d\n", status);
 -	return memory_read_from_buffer(buf, count, ppos, msg, strlen(msg));
 +	len =3D scnprintf(msg, sizeof(msg), "%d\n", status);
- 	return simple_read_from_buffer(buf, count, ppos, msg, len);
++	return memory_read_from_buffer(buf, count, ppos, msg, len);
  }
 =20
  /* We could be much more efficient here.  But to keep this function

--neFNrXgF21x/yxnf
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsWujsACgkQJNaLcl1U
h9CEAwf/Wpt5tSdOKFvloqjvYJmgHZu0Zyfgd7wObV/Ly+8poy8Y9/cZILbNeckB
XnaViPuGp9oCRtCCaTQ7qgTEyeWva0euXpljdyu6f2GI5v0K7hPVK6a+fqLZwSso
63yVkYvAHzXPrLNlZ+qeUMpWJqlayFV0kQCTm/Gy6vdETkoy3D5OQa65AjzO0SjM
9OHSTgX71GXqtHXoyiqCNesjSd4WEgCncohjc51UP1dJ8pQfR39/yzTwrrC/CAF/
yZG50smWnLk1lknI7q0TRDa1BFaGzN18h6VAp0s4MVVDLh8+4EQDf6jByNdzOOE0
HBcHYBBG3GbUd6tUXaX9tr5d7ZSq8Q==
=xrey
-----END PGP SIGNATURE-----

--neFNrXgF21x/yxnf--

