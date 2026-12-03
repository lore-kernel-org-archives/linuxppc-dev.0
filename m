Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9760F606A32C
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 08:56:27 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jg7lY6Hhxz2xNT;
	Thu, 03 Dec 2026 19:56:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=83.223.78.233
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796288185;
	cv=none; b=ZUfHQ1pL4lQvDl+fAqobgriSqXmzFpHClNiPcf74mhhwXbUjBKJnZPgRC9xkcH1irzsYa6KW2TCtbYvHYjqk6he/uNXLuxpEDSp+27jbTCsyKbfj7Y7SuS8UU48CBuMjBsaVjLiUW6eCPnjW2FVT99EOqGLS9RpkxhkeYU5MR5OYdoYo/5gi9f8HkkleReFouWwcT7w5Wpt7a2jXbHClQB8pTZDmoKoPqoX4cvykn/D9HhksUb7B2gtG9CvuM74gF9VzP8hxeAA/54IeBVBCMoHVG4hHTBXRGfWK7OTwdqHQCTlGX1dBaxJFUL6gFsFLjCkSDCptkWdXlaDCc2+xUg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796288185; c=relaxed/relaxed;
	bh=shwnyD8i4m1+2Q9GyIBoyOBBX0io17m/e2r8viY1Tqw=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=iF2BDBm2vx1s+kovG6mablN/xBICRMmg/sBESJYrIBP8QTt0i0fGBJ1YM6LMlQ+YW53ltTqwXYUcfYHDleVASJH/m4IVKPgTE37eU0EMbiYDUIteeMNBeMtifZvu9yk48qCQc45j+rDuvA7nvv3dlwVqOtXEjnKl8xRRLwdzKEyAE4uCXN0B43XUhnR59itqAU0Qt3ksfE7hs1geRtiKrrxJmg+xzRY4Uk58vDxOz6USYrw8wbiZApQG5iksGwKrefaEoestIIsBSe/6gl3EVFh6NgWqz2GqW4YEcfv3B+RzFpvD4Ow1gs9959ACECbiFcAqPnoARqJQZAjnigMn3A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wunner.de; spf=pass (client-ip=83.223.78.233; helo=mailout2.hostsharing.net; envelope-from=lukas@wunner.de; receiver=lists.ozlabs.org) smtp.mailfrom=wunner.de
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wunner.de (client-ip=83.223.78.233; helo=mailout2.hostsharing.net; envelope-from=lukas@wunner.de; receiver=lists.ozlabs.org)
Received: from mailout2.hostsharing.net (mailout2.hostsharing.net [83.223.78.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jg7lX5Nzdz2xKv
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 19:56:22 +1100 (AEDT)
Received: from h08.hostsharing.net (h08.hostsharing.net [83.223.95.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
	by mailout2.hostsharing.net (Postfix) with ESMTPS id 5F63378EB;
	Thu, 03 Dec 2026 09:56:17 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 4372560CFB50; Thu,  3 Dec 2026 09:56:17 +0100 (CET)
Date: Thu, 3 Dec 2026 09:56:17 +0100
From: Lukas Wunner <lukas@wunner.de>
To: Yazen Ghannam <yazen.ghannam@amd.com>
Cc: Bjorn Helgaas <helgaas@kernel.org>, linux-pci@vger.kernel.org,
	Smita Koralahalli <Smita.KoralahalliChannabasappa@amd.com>,
	Sathyanarayanan Kuppuswamy <sathyanarayanan.kuppuswamy@linux.intel.com>,
	Keith Busch <kbusch@kernel.org>,
	Maciej Grochowski <Maciej.Grochowski@sony.com>,
	Sizhe Liu <liusizhe5@huawei.com>,
	Yicong Yang <yangyicong@hisilicon.com>,
	Sourabh Jain <sourabhjain@linux.ibm.com>,
	Oliver OHalloran <oohall@gmail.com>, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH] PCI/DPC: Document spec update on Surprise Down errors
Message-ID: <axEusX-2CN2VEmjM@wunner.de>
References: <b52d25c02c4268d2f832b74c1abbcb20a01691f3.1796212287.git.lukas@wunner.de>
 <20261202202612.GA10528@yaz-khff2.amd.com>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202202612.GA10528@yaz-khff2.amd.com>
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 03:26:12PM -0500, Yazen Ghannam wrote:
> On Wed, Dec 02, 2026 at 01:04:00PM +0100, Lukas Wunner wrote:
> > The PWG recently approved the
> > following new language for sec 6.7.6 as erratum B157, which will appear in
> > the next revision, either r7.1.1 or r7.2:
> > 
> >    "Async removal may result in a transition from DL_Active to DL_Inactive
> >     in the Downstream Port.  Error handling for this transition is defined
> >     in Section 3.2.1."
[...]
> > Document the spec update in the code comment introduced by the commit to
> > make it clear that the old spec language should not be followed by new
> > hardware implementations.
[...]
> > Fixes: 2ae8fbbe1cd4 ("PCI/DPC: Ignore Surprise Down error on hot removal")
> > Signed-off-by: Lukas Wunner <lukas@wunner.de>
> > Cc: stable@vger.kernel.org # v6.9+
> 
> Why does a code comment change need to be backported as a fix?

It doesn't have to be, I don't mind if the Fixes and Cc tag are stripped
if/when the patch is applied.

One motivation for the stable designation is that I've seen silicon
validation engineers use older kernels.  If they see the old code
comment, they'll probably go "this is fine" when observing the
legacy behavior of sec 6.7.6.  Not a strong argument I guess. :)

Another motivation was that I expected sashiko to flag a missing
stable designation.  Not a strong argument either. :)

Thanks,

Lukas

