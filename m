Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22186606A325
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 08:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fu-berlin.de header.i=@fu-berlin.de header.a=rsa-sha256 header.s=fub01 header.b=QgDSyHt0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdHTT5Y7yz2y8F;
	Mon, 30 Nov 2026 19:37:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=130.133.4.66
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796027869;
	cv=none; b=WY4jP6jUkff4xub0mwEr0zUoZGYSNwrMMCeJA89tW2wtwn7hfUBXe1VXkfXYDTwPhtzZMWuW6VC6GALsJZxQLXp+8rEcaxvMI/nVjV/06yLxb980VNJ6N0zxQsq+TjtQJWxHUAB0hrO9X+1Uq41Bvdgo24VmjllB/GY/FVM1Y6mFwzh3KL6Ct/5X0RvCNEPrN3o7hjF1Pzcr6SpkiFfiCwWBEasULp6eq9y+WZqspMk1V2u/WBStbB8LPQhDmhsW5muWGc6ErfINZa508CIrhg/8XL3plAZ7bn2m3y9D0lKJhBfN7S1F+duW0w0DrI4Oj+7RaLOo/dodHHKXtAAlmw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796027869; c=relaxed/relaxed;
	bh=z3sqtDYztD76b6MHr/SLibweq5QACKjibMdxB/ruzoY=;
	h=Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:MIME-Version; b=LjFWXSindtrp1EGVzrO46C0Bs0dBhP/9fXZG5XE31++0tqOCm4oib1CyNUbgr7dRyoaoZebclmw7tlTByfjKx9kdW2mBMQKtXQZSaFfqxakYKA6QZStL9DRwLLabx3NIVdXAu3AUWCTi9t8N3EObEKO4i3HL44oiV3Tx6FJtWQ8YXif3V/bNI755gc2ugpZU07M3aq4s/cQoihsooMB0I9ou5BGTzoexZpcQZ10m5HDKr6mcoIwXzk5eMxoLu/+rtxw8oM0qkWgZwWVr/ln2ho+gz7yqsLxvEYQa6ptAXb5IQIWui0rKvExF3QDbe3CkldBThuqYE5gPSJIrjqM0Xw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=physik.fu-berlin.de; dkim=pass (2048-bit key; unprotected) header.d=fu-berlin.de header.i=@fu-berlin.de header.a=rsa-sha256 header.s=fub01 header.b=QgDSyHt0; dkim-atps=neutral; spf=pass (client-ip=130.133.4.66; helo=outpost1.zedat.fu-berlin.de; envelope-from=glaubitz@zedat.fu-berlin.de; receiver=lists.ozlabs.org) smtp.mailfrom=zedat.fu-berlin.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=physik.fu-berlin.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=fu-berlin.de header.i=@fu-berlin.de header.a=rsa-sha256 header.s=fub01 header.b=QgDSyHt0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=zedat.fu-berlin.de (client-ip=130.133.4.66; helo=outpost1.zedat.fu-berlin.de; envelope-from=glaubitz@zedat.fu-berlin.de; receiver=lists.ozlabs.org)
Received: from outpost1.zedat.fu-berlin.de (outpost1.zedat.fu-berlin.de [130.133.4.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdHTS5r5nz2xns
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 19:37:48 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=fu-berlin.de; s=fub01; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:From:
	Reply-To:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:In-Reply-To:
	References; bh=z3sqtDYztD76b6MHr/SLibweq5QACKjibMdxB/ruzoY=; t=1796027868;
	x=1796632668; b=QgDSyHt00o8nY/Ad+gFrwUErgqsJfbqMd7tn0HsrjuEWYRQMxLQ2nu8uPoydg
	C4J1+ovH3V6ZBTU7Jn2iWEJvo555FvuJDL8X0GGcOqIZ+jONZYCwC0pHrwbQIO3CmARi6ic86BPip
	7EupXxT9SzeO0T6W0dOBBw8v5dQfLItBoDI6hldeKu+nAnkESkJXsQIlxqW/qe5sjwT8yEfc+soqw
	vfR+5dj9tbRcpK8cmJuVTUzZdWh6EYAM/H1F6phMtG3S9VrQPRzeUzk0FWc7kMYj6o7X4HuhzDAF2
	V9YT0CxVU+Eh/p7B4Sxi6QivRSaqPQaeWWpPqEUSAxOAEznZEQ==;
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
          by outpost.zedat.fu-berlin.de (Exim 4.100)
          with esmtps (TLS1.3)
          tls TLS_AES_256_GCM_SHA384
          (envelope-from <glaubitz@zedat.fu-berlin.de>)
          id 1xXwtN-00000002OK3-2Hye; Mon, 30 Nov 2026 09:37:45 +0100
Received: from p57bd95b5.dip0.t-ipconnect.de ([87.189.149.181] helo=suse-laptop.fritz.box)
          by inpost2.zedat.fu-berlin.de (Exim 4.100)
          with esmtpsa (TLS1.3)
          tls TLS_AES_256_GCM_SHA384
          (envelope-from <glaubitz@physik.fu-berlin.de>)
          id 1xXwtN-00000003pm2-1FWO; Mon, 30 Nov 2026 09:37:45 +0100
Message-ID: <c8f4a84690eeb17ecab2a846c5e807af2901e34a.camel@physik.fu-berlin.de>
Subject: Re: Should the community reconsider their efforts on PowerPC?
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: Dan Whitehouse <drw@dim-sum.org>
Cc: debian-powerpc <debian-powerpc@lists.debian.org>, gentoo-powerpc	
 <gentoo-powerpc@lists.gentoo.org>, linuxppc-dev
 <linuxppc-dev@lists.ozlabs.org>
Date: Mon, 30 Nov 2026 09:37:44 +0100
In-Reply-To: <86799B87-DFD3-44F3-8A04-00972FBADF9C@dim-sum.org>
References: 
	<5793bff62d5995d322659d4a1d311bc4c795a829.camel@physik.fu-berlin.de>
	 <86799B87-DFD3-44F3-8A04-00972FBADF9C@dim-sum.org>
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dan,

On Thu, 2026-11-26 at 22:57 +0000, Dan Whitehouse wrote:
> Before I write anything else on this subject I would like you to know
> that I=E2=80=99m extremely grateful for your efforts. I cannot possibly e=
xpress
> how much I appreciate the hard work you have put in to not only the PPC
> ports, but all the work you do not only for the Debian project, but also
> free software in general.

I really appreciate for the kind and warm words! Thanks a lot! Made me smil=
e.

> Selfishly I would like you to continue working on PPC however I=E2=80=99v=
e witnessed
> things like kvm-pr wither on the vine and seen Red Hat deprecate kvm on I=
BM=E2=80=99s
> PPC platforms.

I'm certainly not going away, but I also had to vent. It just frustrates me=
 that
some IBM engineers don't seem to see the value of interacting with the comm=
unity.

They get people working on their platforms for free and all that the commun=
ity
wants in return is being able to continue running Linux distributions on th=
eir
old consumer PowerPC hardware.

> To make a long story short, speaking selfishly, I would answer your quest=
ion
> with a resounding =E2=80=9CNO!=E2=80=9D. However, that doesn=E2=80=99t me=
an that I don=E2=80=99t (at some level)
> understand the challenges you face and would not understand if you decide=
d to
> call it a day. If it=E2=80=99s not fun anymore and is more trouble than i=
ts worth,
> I won=E2=80=99t begrudge you putting it to bed. I=E2=80=99ll still be app=
reciative of all the
> work you have done and I won=E2=80=99=E2=80=99t begrudge you spending you=
r efforts on other ports.

Don't worry. I have too much old iron lying around here that I cannot stop =
tinkering
with. So even if IBM keeps making my life harder, I'm going to continue wor=
king on
these ports.

On the bright side, new contributors have shown up in the SPARC community a=
nd we
have really made some great progress fixing many issues as can be seen on t=
he
SPARC issue tracker [1].

I have also tried to make the PowerPC issues tracker [2] more popular, but =
it seems
it's not so actively used by IBM engineers.

Adrian

> [1] https://github.com/sparclinux/issues/issues
> [2] https://github.com/linuxppc/issues/issues

--=20
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer
`. `'   Physicist
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

