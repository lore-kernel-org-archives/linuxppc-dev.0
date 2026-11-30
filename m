Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C75A7606A31C
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 08:28:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fu-berlin.de header.i=@fu-berlin.de header.a=rsa-sha256 header.s=fub01 header.b=PF4xLLI2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdHGs3J4Zz2xnQ;
	Mon, 30 Nov 2026 19:28:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=130.133.4.66
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796027317;
	cv=none; b=bx9H4Q02wf9BStIS3CUSgs3WETD/pBQnV3Ms6V3XUwGca2GcWyiOjs8jvwYIo2t6jJjLLGEkPRuri7oI/3+I5oeOecgtELf3v/1l0DSe2h0wmHPH+H2QZitvYQSo/drpw1oNpS+wH8yCMdA4h3l5GxgX7aqTf6+I3lZqS/IrqWZRfm1T9/X1vCqzdBVdcKbha+7C4SRe+6r7Xg2AQI72k5NW1GFISzuQxPE7ZNBmIlL/LjnWfPYCq+5X72W2kT2TgcqdmzfjjDFFqLhCqmSt1YGDuHNrgeoI2UZgRUvNt6oiGiCet3fDyW2AjP20vYNqxcF7BYLrC0HpyaZsOoRn5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796027317; c=relaxed/relaxed;
	bh=zfBxi44AiFoYeL/a7xUAwShRp1wC+oBy6RRv17SFU7E=;
	h=Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:MIME-Version; b=jDPUlnlXbkMVK5Nsk2hDvCIVa1abwSZXJTlRvrjggYqcsa4YlFiY/OvZMLfjP9Blrfyln/ppqEZ8uZr0yooWEQXR22RcxWu1cDgvr/5398nTbg+Gat5aQRTNI2Tuvxtif9aJrc5KNJ9Ml0c9YOQVZv0C4nkAulLR5z6Iu/yI1XdLpVFIJr7be6iSukKW7TKvOOX4sSwrQkE7tIes5ld4njUcYln3KX/ht056wBicy12zdt70J7/mKwI7qK+T8Ef+2O9r42r7J8sQLZKytqfxVyPKyfTTdDSrSZuF0PcQZ8azmsOM+nfovKbdvPlop/59SEc4FAIY5pYmw3xPUJNZdA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=physik.fu-berlin.de; dkim=pass (2048-bit key; unprotected) header.d=fu-berlin.de header.i=@fu-berlin.de header.a=rsa-sha256 header.s=fub01 header.b=PF4xLLI2; dkim-atps=neutral; spf=pass (client-ip=130.133.4.66; helo=outpost1.zedat.fu-berlin.de; envelope-from=glaubitz@zedat.fu-berlin.de; receiver=lists.ozlabs.org) smtp.mailfrom=zedat.fu-berlin.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=physik.fu-berlin.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=fu-berlin.de header.i=@fu-berlin.de header.a=rsa-sha256 header.s=fub01 header.b=PF4xLLI2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=zedat.fu-berlin.de (client-ip=130.133.4.66; helo=outpost1.zedat.fu-berlin.de; envelope-from=glaubitz@zedat.fu-berlin.de; receiver=lists.ozlabs.org)
Received: from outpost1.zedat.fu-berlin.de (outpost1.zedat.fu-berlin.de [130.133.4.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdHGn5ggnz2xH7
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 19:28:31 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=fu-berlin.de; s=fub01; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:From:
	Reply-To:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:In-Reply-To:
	References; bh=zfBxi44AiFoYeL/a7xUAwShRp1wC+oBy6RRv17SFU7E=; t=1796027313;
	x=1796632113; b=PF4xLLI2PZhO1e0ptEY6kGDLN5qUXXfbLqxpSa75pGCR6aNmjwU7zzQmhNHFO
	xrDpxvR0ouabLsjsSflHSOScmyBZmOePqP2mmpw+xVY8ETdn/fsanFAVQkJRsLw0Td29WlXg839uS
	Ri3kJCF5tgDPu15XP2gBTRrGxGSL8j2fKR484mkSGylPQ4tvbxSk5m57+Vllz3QtHOUG7St1YmSEY
	L1Iwh6uSbi9uOOabBXEFIX45I2OqiEIsoM13ORBXOnhH2zor50k+onmEAny2bN8AGB/XRKQQ+d5H3
	eaJXgZDeY1ZQ7QAHIJpDM4c5ZWAtUtX8okxtmIwR2IpItFsMjA==;
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
          by outpost.zedat.fu-berlin.de (Exim 4.100)
          with esmtps (TLS1.3)
          tls TLS_AES_256_GCM_SHA384
          (envelope-from <glaubitz@zedat.fu-berlin.de>)
          id 1xXwkK-00000002JUk-2aaL; Mon, 30 Nov 2026 09:28:24 +0100
Received: from p57bd95b5.dip0.t-ipconnect.de ([87.189.149.181] helo=suse-laptop.fritz.box)
          by inpost2.zedat.fu-berlin.de (Exim 4.100)
          with esmtpsa (TLS1.3)
          tls TLS_AES_256_GCM_SHA384
          (envelope-from <glaubitz@physik.fu-berlin.de>)
          id 1xXwkK-00000003nhq-1TyH; Mon, 30 Nov 2026 09:28:24 +0100
Message-ID: <a67cd71c3a9304c627fc6c6a35ca790a3f79436c.camel@physik.fu-berlin.de>
Subject: Re: Should the community reconsider their efforts on PowerPC?
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: Segher Boessenkool <segher@kernel.crashing.org>
Cc: debian-powerpc <debian-powerpc@lists.debian.org>, gentoo-powerpc	
 <gentoo-powerpc@lists.gentoo.org>, linuxppc-dev
 <linuxppc-dev@lists.ozlabs.org>
Date: Mon, 30 Nov 2026 09:28:23 +0100
In-Reply-To: <awiuWDTdFq4Wel-o@gate>
References: 
	<5793bff62d5995d322659d4a1d311bc4c795a829.camel@physik.fu-berlin.de>
	 <awiuWDTdFq4Wel-o@gate>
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

Hello Segher,

On Thu, 2026-11-26 at 16:10 -0600, Segher Boessenkool wrote:
> On Thu, Nov 26, 2026 at 10:04:36PM +0100, John Paul Adrian Glaubitz wrote=
:
> > as some of you may know, IBM has been pushing to deprecate any PowerPC
> > platforms that they aren't earning money with anymore. This includes
> > mainly POWER platforms before POWER8 and big-endian PowerPC.
>=20
> Yup.  Those of course are still the most-used PowerPC targets.  And they
> still will be for a long time, you can still buy second-hand Apple
> PowerPC boxes.  There just were very many made!

Yes, this is why these are so widely available and used for PowerPC hacking=
.

IBM's own POWER boxes are usually very heavy and/or very expensive which
is why most open source hackers don't have these at home. There are some
people with Raptor machines, but I think those are rare as opposed to Power=
Macs.

> > Recently, IBM engineers have remove JIT support in OpenJDK after sendin=
g
> > an email for feedback to a non-public, unmonitored Debian email address=
 [1].
>=20
> Bah.  All Open-Source development should be done on public, publicly
> archived mailing lists, of course.  The way everything was always done
> since time immemorial.

Yes, that's why I was so upset about this. Especially since I am an OpenJDK
project member myself and at least some people within the project know that
I am hacking on old targets.

> > Since IBM engineers have also killed off support for big-endian PowerPC
> > in Golang, V8 and also don't look after LLVM on big-endian PowerPC anym=
ore,
> > I wonder what is left for the community working on PowerPC.
> >=20
> > I personally feel that IBM thinks they own the PowerPC platform in the
> > open-source world and can single-handedly decide whether a certain proj=
ect
> > will support older PowerPC targets or not. And I'm starting to feel tha=
t
> > this will sooner or later also happen to the kernel parts, GCC and binu=
tils.
>=20
> This will never happen to those projects!  Not as long as I have any say
> in it, anyway.

OK, this gives me at least some peace of mind then.

> That they decide to not invest any more time for BE or older uarchs for
> Golang (or any other project where they are the main investor) is well
> defendable (albeit in some ways quite lazy, and it hurts the communities
> of course, you get much better code if your code work in any endianness
> by design!  And how much does it cost to once in a while do a test
> build?  It does not have to work on real hardware, just test that it
> builds!)

Well, their argument is that once the platforms are no longer supported by
commercial enterprise Linux distributions, they should remove it because
they can no longer test it.

However, they can just easily install Gentoo or Debian for big-endian Power=
PC
any time. Both distributions are taking great care to take these ports aliv=
e.

> > As someone who has invested endless hours of my free time into working
> > Linux and open-source software on PowerPC, I feel really let down by
> > how IBM is handling this and currently I feel like it's starting to bec=
ome
> > pointless to invest my free time working on PowerPC support in Linux
> > and open-source projects.
>=20
> I understand your worries!

Thanks! I wish I could somehow communicate this to IBM's management.

I fully understand that they don't want to keep too cruft around. However,
the silent agreement in the open-source world has always been that code
that is actively being used should not be dropped.

And while I understand that maintaining support for older POWER targets
will mean some more work for IBM engineers, I'm myself assisting IBM
engineers as well in my free time to maintain some PowerPC-related
packages in Debian.

> It will be a really cold day in hell before the kernel will remove
> powerpc-linux or powerpc64-linux, it is the usual target people use to
> test BE with, after all.  s390 and Sparc people will hate it if it all
> is shoved onto their plates :-)

I fully agree. Since s390x is certainly not going anywhere, IBM should be
more than happy that the community is hacking on big-endian PowerPC and
getting big-endian bugs ironed out.

Adrian

--=20
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer
`. `'   Physicist
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

