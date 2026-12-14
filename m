Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E47606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 14:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGKF8nvr
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp2Ty1XNkz2xwN;
	Tue, 15 Dec 2026 01:23:34 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797258214;
	cv=none; b=YY2MB81IF/70VBXVRGFSxnFdhMXe6QuIDCFzlLCINU61ZGze4Vv5uDt+r5zLl7oM+GfH11zCOuaksvGS7zseC7t1bmt9yuo0vzKpf+BTMgT3ZozG/76yiEqH9XdP7lO0lw+aE4Zu89dgzxt4kUD+4bDJuwsx8InRvWdRE78a9vWMmThvROKwk2bKKTTkEruq3FvYrB1L/v4jgweNdMiTvenCR/Dkkw7wswRhlNHNFifPFfEI81AVowYXKIW0+iVxr0bXx5sxI6cNJ2Tu6P0LKF0yISDihTy4Tej6fDqUOYt7bo+Swt+fsmoRLzqomBqt3z77SoQoMomr5GfMvptPdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797258214; c=relaxed/relaxed;
	bh=H502CNpYRyDw6ey1hXBxUReMXuZQkLGH4cJhj4VJzDk=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=QFNzLrKRXJC0wZCjXY8YT2LuDatV9NhuflcT5mDpoAFc5/j7T3G2ZE9C6WnLNOmTW3I1fIgn4SA7jse2PLtDQwBsmprJVtD1/EHI5mXBKna5C03lLKmXJKxT5GfwbRD44V1IRYk3ZaITr9bFnI4kX1qYlgH/wPn1Fry9+UsxVxZEryzNCkDi2liDnSuw2Ir/E64VxyJx7dFUWikCtIo6Ws3QeFXYlf2yMr5ECma1S71+fPgQFqostoBAM7OO1VWMQ9ROwu8uPVng/B1+InsztdKhuOftLxG+1dXv8w9XjdDq0DMuNlkLEuij0iHPMsCvsfk9AoDZJq+f/Slxg/trVg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGKF8nvr; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=nsc@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGKF8nvr;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=nsc@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jp2Tx2vp1z2xtC
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 01:23:33 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 8F763609EC;
	Mon, 14 Dec 2026 14:23:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C4B2D1F00936;
	Mon, 14 Dec 2026 14:23:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258210;
	bh=H502CNpYRyDw6ey1hXBxUReMXuZQkLGH4cJhj4VJzDk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QGKF8nvrz+VDtiiGbpGKGCVAww1WAgPHFGSXD0kykNbSUThm46pUAqQQAjmo07/AK
	 vj36aGnveP8nuFVHCPOdvDDefMlZ4zEHR5v2kEM0X2OCGkoxEM8GfEdSfDipq1QFPx
	 6o9+Sv12jDstHnNfpQc51xh7HMCkoUFo9/YiSYmGDWH+wVXS+ZZiAMdcLwKdff3vX5
	 vOIY18s+SElPxuBg99y+lAy+bwZUDk/5rG3kJLtZhkIWJPxT227VvbF5QwQiVy2fyB
	 7Kblwg0tg8+T2zXDsvGTcnzaR/MC1i7fL04t2487jRf9sW9K8USnAZkKv7ic3/ETkx
	 ipHNuLNrtCjZA==
Date: Mon, 14 Dec 2026 15:16:59 +0100
From: Nicolas Schier <nsc@kernel.org>
To: Thorsten Blum <blum@kernel.org>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Thomas Huth <thuth@redhat.com>, Ard Biesheuvel <ardb@kernel.org>,
	Helge Deller <deller@gmx.de>, Arnd Bergmann <arnd@arndb.de>,
	Masahiro Yamada <yamada.masahiro@socionext.com>,
	linuxppc-dev@lists.ozlabs.org, Andrew Delgadillo <adelg@google.com>
Subject: Re: [PATCH] powerpc/boot: Avoid creating arch/powerpc/boot/arch and
 subdirs
Message-ID: <ax_6W0KLDKcPNu_6@levanger>
References: <20261210214621.85392-2-blum@kernel.org>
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
	protocol="application/pgp-signature"; boundary="cTghTL1Gu/artbPh"
Content-Disposition: inline
In-Reply-To: <20261210214621.85392-2-blum@kernel.org>
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--cTghTL1Gu/artbPh
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 10:46:22PM +0100, Thorsten Blum wrote:
> The boot Makefile includes $(obj)/ in its always-y entries. Kbuild adds
> the prefix again, creating an empty arch/powerpc/boot/arch/powerpc/boot
> directory.
>=20
> Use paths relative to $(obj) in always-y so Kbuild adds the prefix once.
> In wrapperbits, reuse hostprogs for the host tools and prefix both lists
> with $(obj)/. Prefix the always-y entries in extra-installed with
> $(DESTDIR)$(WRAPPER_OBJDIR)/.
>=20
> Fixes: 8a78756eb545 ("kbuild: create object directories simpler and faste=
r")

Did you pick the correct hash?  I do not think this is the correct
reference.

Acked-by: Nicolas Schier <nsc@kernel.org>

--=20
Nicolas

--cTghTL1Gu/artbPh
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEh0E3p4c3JKeBvsLGB1IKcBYmEmkFAmsf+lMACgkQB1IKcBYm
EmlYmw//YrROm1ZRhtYg9nM4q0D4nS2OcdBVxW3iRsGSHMk92pkcg5A2euPnuL+j
h61LEyr7RQflfhvZiYrlj4r3WbYV1rni61f0uBkIpL4+AcOFX0NGVa3PjYF7T8mQ
HM0E1uLZ08HzdxXMfhpnig06lqHVppgyYMyPoe5yxjfE8qUohv5VMBIhckUJl4LL
UP2oyeUhPHIoELf/qbKacab4LPwjGtXYxzUSB/Pb2IeJzfgwdYJgfrUQGM+R0YeK
SWKFWRBnMhQrnH0YozXDUTcspIm5FXe9LVg1fIlkn8fpBKIvP7CaeizLS/XDHp0d
GgL9xu0za4Otud7tK2LlyTCPWj9873W/6970lU2ALYIoTSJ/Sg/0B6/a4RMAW6u1
6/SgvTTLEeZvKFELovvuZEyCyofKe2gHQ6hyrJV7M6Bhwtx84xKKXV5FXSvVScaY
MA0U/6nNrncL251Ajq7JDo05Yu6/VdonYZ4Ujj/VV7yebrwN/lMLt5g6XEugsKuF
3OA1O35w4DFFIgyHG+0TyvHZqdtB9t2zCHuK5Ga8c+utVkpGbOMihMGFiAMZaRX4
s/D02CSzq/k0NjJuePK8bExngPhfZH7q/LUgSv4LbnZowX9l0r4ALVlHZ4TL+N7m
+pMb9U1rBwe0Bbktt8LCA1GU6J4nO3k9KybyxbV4NH4BIJLcePg=
=NtQb
-----END PGP SIGNATURE-----

--cTghTL1Gu/artbPh--

