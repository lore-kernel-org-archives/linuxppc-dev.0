Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE69606A320
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 08:53:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fu-berlin.de header.i=@fu-berlin.de header.a=rsa-sha256 header.s=fub01 header.b=Kp+3sS0E
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdHq632TPz2xNC;
	Mon, 30 Nov 2026 19:53:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=130.133.4.66
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796028786;
	cv=none; b=FiqigxeLIBAA93aDv0pdiQKV0tUWwH+s445kk9Tc/i2SS+0d/jAxCveMwkHsFKsIYsadsC39IUrSYVx2x6JzC/LM9/32SjMS6wH4vYo884SDVWKVtTQ3as6+g+l6DK+udi5mBzUT2rE51Y38JtunfjcYI0HVqUO4nkUS/gp5L3lL44k5ie5DuMdSCzYIL6iQr/TxEik2bIW5fMv3QHqMWkzRpQBzDCNFRZwXkBdnuAfwi0uxIGbrSa6F9z5GcL2K28lvQwvA2wmpItQ112d0EHjqskwWlu6Zfq8BDAmp0xNfWcem1BS+7Boy+vorFH5QNdV7+GBOHuj8PYtP3D6Q3g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796028786; c=relaxed/relaxed;
	bh=4a7wp7A5Zq8RxGKJa364PAZoTUJrR1pGa0zQ62dna2Y=;
	h=Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:MIME-Version; b=enhWUotZ7KoqkjY+pJLD0Ch8L3fGY28UJPU7eL5yT/G8JOjux7eDaL3NuCsHnyx1env3Zof+3gHBKfEHU4P3QeU88eW1CM0NjJRySYvdB4v8ssAUmM+PLrugWJ8eNP3sVON2ytpqwkLO5SBKDks3ju6S50N+NptuSqyHC3iSQSvsKKPOKUKj+4NiLsKXaIadqV/QAxxXUK5+K2M5EeTmb73N/xOblJYadeKHa5O6TwdzoKyrm8TqpviUi5QpaemnFp9E4paJqjI9HtYXQp7zPGXZpGFHsQNCOjsonxdC2W/NtR6MubsObs+/X8lxneVjSyvfTxv4gHazxq25NhKwlw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=physik.fu-berlin.de; dkim=pass (2048-bit key; unprotected) header.d=fu-berlin.de header.i=@fu-berlin.de header.a=rsa-sha256 header.s=fub01 header.b=Kp+3sS0E; dkim-atps=neutral; spf=pass (client-ip=130.133.4.66; helo=outpost1.zedat.fu-berlin.de; envelope-from=glaubitz@zedat.fu-berlin.de; receiver=lists.ozlabs.org) smtp.mailfrom=zedat.fu-berlin.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=physik.fu-berlin.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=fu-berlin.de header.i=@fu-berlin.de header.a=rsa-sha256 header.s=fub01 header.b=Kp+3sS0E;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=zedat.fu-berlin.de (client-ip=130.133.4.66; helo=outpost1.zedat.fu-berlin.de; envelope-from=glaubitz@zedat.fu-berlin.de; receiver=lists.ozlabs.org)
Received: from outpost1.zedat.fu-berlin.de (outpost1.zedat.fu-berlin.de [130.133.4.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdHq53t9Qz2xLG
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 19:53:05 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=fu-berlin.de; s=fub01; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:From:
	Reply-To:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:In-Reply-To:
	References; bh=4a7wp7A5Zq8RxGKJa364PAZoTUJrR1pGa0zQ62dna2Y=; t=1796028785;
	x=1796633585; b=Kp+3sS0EpofNF1GU/qt3CPchT3JF8e5idrjGag0ptUTv8Xy/79oVmXyzQjxxg
	ZcieeUuu68vkg0+48selMpkLFMI24VUptV2/te1aa7J9SRoak/yU3qDPpRZP18FYfTg6dts2Vt4Rj
	TgOILjEBCRhNfLKZGUBBm3lVCOqJ9fdMo5oCiumxb8GyBHPMK6T9oJQuhdJfzNww6eEQzpAytow36
	coeuDBk9c1gPh+010poyhZQTNzqbARrNUCSuX9HNt+m1iYWNNbXx9NziHfOhXQWPJzhFR8x4qr3Wx
	WkJLfrP5vH0EE3nMrkCoAzqvCIeH4uPNh9XwNbSZa25c3o7hnA==;
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
          by outpost.zedat.fu-berlin.de (Exim 4.100)
          with esmtps (TLS1.3)
          tls TLS_AES_256_GCM_SHA384
          (envelope-from <glaubitz@zedat.fu-berlin.de>)
          id 1xXx8A-00000002Yo8-2aB0; Mon, 30 Nov 2026 09:53:02 +0100
Received: from p57bd95b5.dip0.t-ipconnect.de ([87.189.149.181] helo=suse-laptop.fritz.box)
          by inpost2.zedat.fu-berlin.de (Exim 4.100)
          with esmtpsa (TLS1.3)
          tls TLS_AES_256_GCM_SHA384
          (envelope-from <glaubitz@physik.fu-berlin.de>)
          id 1xXx8A-00000003tJA-1NW5; Mon, 30 Nov 2026 09:53:02 +0100
Message-ID: <281bd3d8af5b5869ddbdbc611ab06849c26066f2.camel@physik.fu-berlin.de>
Subject: Re: Should the community reconsider their efforts on PowerPC?
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: Thomas Grzybowski <tomgrzybow@protonmail.com>, Dan Whitehouse
	 <drw@dim-sum.org>
Cc: debian-powerpc <debian-powerpc@lists.debian.org>, gentoo-powerpc	
 <gentoo-powerpc@lists.gentoo.org>, linuxppc-dev
 <linuxppc-dev@lists.ozlabs.org>
Date: Mon, 30 Nov 2026 09:53:01 +0100
In-Reply-To: <5HJPHLEATDG843styfhcwgdprq49njzb8oUg3r2TrzD6FP0G-4j-GCi50HWN4xFE1WywTkebXjn-2xmyao1N7AVCc17_S7w2YbaPTBuXCQE=@protonmail.com>
References: 
	<5793bff62d5995d322659d4a1d311bc4c795a829.camel@physik.fu-berlin.de>
	 <86799B87-DFD3-44F3-8A04-00972FBADF9C@dim-sum.org>
	 <5HJPHLEATDG843styfhcwgdprq49njzb8oUg3r2TrzD6FP0G-4j-GCi50HWN4xFE1WywTkebXjn-2xmyao1N7AVCc17_S7w2YbaPTBuXCQE=@protonmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 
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
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-ZEDAT-Hint: PO
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

On Sat, 2026-11-28 at 03:50 +0000, Thomas Grzybowski wrote:
> I would like to suggest that we put together a PowerPC release which
> largely works, and simply support that static release, ad infinitum.

Creating such an LTS release is not really something the community has
the manpower for. The reason why we are maintaining a current port is
that this is the only way the software is receiving security updates and
improvements.

Adrian

--=20
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer
`. `'   Physicist
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

