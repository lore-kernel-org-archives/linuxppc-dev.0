Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 841F4606A32F
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 10:58:44 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkGDL5pQfz2xSF;
	Tue, 08 Dec 2026 21:58:42 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a01:37:1000::53df:5fcc:0"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796727522;
	cv=none; b=Y6Jm2w3M/C2HGPdtefw1IaXuhTuu+4fNAbLQCIuHGRo77wRjaZadz4qGN3fmUQesRPTJlmBgFVvGVBNrSW0L8sH2Cyf0jGsh6yNbLe90Phwq1jCoeRJS+yIkzML/H7/neHjMqO8Z5U0tT05hwoV6nMESi1lRgUhgPIKgCe2S4G+6o7vBmj5vnK9pjy6+5fF2LW1BhRGpari7dxJIIImdS2RWRIy77V0Iq1tx73NbBM12Gdj9HGrCD4Yz0YqcozOIUx7CW/gRbMm0SMfcEnZpAfFb761ea1zOydP0XhC23vYJ1GZl1RPsuwEopQXLCEtLiOBIZJ+nSMT/Gd5B4cb8EA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796727522; c=relaxed/relaxed;
	bh=BINqbohSRmvFXw9R10STpPZXSHqh6gaeq7V1idW8bnk=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=YNZ8k7zYegCtwpe5cibMtPcwNKgu4D60Zd0JD09W/jdV47ppPbSugRLpCZusrZd5VymshjTQu8pIUKOKjhyRCLV/9JiKJKWh9r1oHVza8wuD3isgNKdLUt9rsuAKd+8X+x3w1/xi9oHmt7OSahHmhXIYctG+GGP3sE+4LEkC3NBTQyAT+CcvTlRuSjYHghweYXm+gY2/Nwy9PSHy1dZlDf5xH1tn271EnsktYIHms4MkEPTsAMRmY/LEsCKEEOev6KQwbiK8ZgXeHKS25whDWkJBImVwq9GiK+nQiUaJnWbtIp6N0f0oyji7e9uVdhgtYtbcT41DEzQ995j9nfjR5Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wunner.de; spf=pass (client-ip=2a01:37:1000::53df:5fcc:0; helo=mailout1.hostsharing.net; envelope-from=lukas@wunner.de; receiver=lists.ozlabs.org) smtp.mailfrom=wunner.de
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wunner.de (client-ip=2a01:37:1000::53df:5fcc:0; helo=mailout1.hostsharing.net; envelope-from=lukas@wunner.de; receiver=lists.ozlabs.org)
Received: from mailout1.hostsharing.net (mailout1.hostsharing.net [IPv6:2a01:37:1000::53df:5fcc:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkGDK0Y2Pz2xGr
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 21:58:38 +1100 (AEDT)
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
	by mailout1.hostsharing.net (Postfix) with ESMTPS id 65E76F4F;
	Tue, 08 Dec 2026 11:58:29 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 5A38E606F4D1; Tue,  8 Dec 2026 11:58:29 +0100 (CET)
Date: Tue, 8 Dec 2026 11:58:29 +0100
From: Lukas Wunner <lukas@wunner.de>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
	Alexander Graf <graf@amazon.com>,
	Alex Williamson <alex@shazbot.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jason Gunthorpe <jgg@nvidia.com>, Jonathan Corbet <corbet@lwn.net>,
	Josh Hilke <jrhilke@google.com>,
	Mahesh J Salgaonkar <mahesh@linux.ibm.com>,
	Mike Rapoport <rppt@kernel.org>,
	Oliver O'Halloran <oohall@gmail.com>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Samiullah Khawaja <skhawaja@google.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Vipin Sharma <vipinsh@google.com>
Subject: Re: [PATCH v2 01/17] PCI/DPC: Allocate the DPC save buffer during
 device setup
Message-ID: <axfi1ZbP0jth4yl9@wunner.de>
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-2-dmatlack@google.com>
 <axKnTqO7TXbMx43H@wunner.de>
 <DNCBFUE7MLMO.3UIPJ2Q4IDPXT@google.com>
 <axPPWzneNOTaBbiA@wunner.de>
 <DNEPYWARLRC9.UNUN3Z0Y9OQD@google.com>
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
In-Reply-To: <DNEPYWARLRC9.UNUN3Z0Y9OQD@google.com>
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 10:41:35AM -0800, David Matlack wrote:
> On Sat Dec 5, 2026 at 12:46 AM PST, Lukas Wunner wrote:
> > On Fri, Dec 04, 2026 at 02:53:07PM -0800, David Matlack wrote:
> >> My plan is to keep reserving DPC Control in pci_dpc_init()
> >
> > I'd be fine with that.  An alternative approach would be to allow
> > multiple calls to pci_saved_caps_finalize() and have it reallocate
> > the buffer if necessary.
> 
> I'd prefer to keep a single finalize.

Fair enough.

> Eventually I'd like to fail
> creating the pci_dev if allocating the saved state fails, so that no
> code has to handle the saved state sometimes not being there.

Hm, I'm skeptical about that.  Limping on with no saved state
(as we do now) is probably better than not having a pci_dev at all.

> >> The one difference is that pci_save_state() would read DPC Control on
> >> every port with a DPC capability, since saving reads every reserved
> >> register. My understanding is that a read doesn't count as modifying the
> >> capability, but I could gate the save on the same flag if you'd prefer.
> >
> > Either way is fine, but perhaps checking the flag is more consistent
> > since you have to check it in pci_restore_state() as well.
> 
> At the end of the series, the saving becomes dead simple: one pass that
> reads every reserved DWORD. I'd prefer to keep it that way without any
> per-capability logic if possible.

That's fair.

> But since native_dpc is set when the host bridge is created, before any
> devices below it are enumerated, I think I can get the consistency you
> want by applying the check at reservation time instead. pci_dpc_init()
> would reserve DPC Control only if the host bridge has native_dpc set.
> Then the register is neither saved nor restored on ports where firmware
> kept control of DPC, and save and restore need no DPC-specific checks at
> all.

Perfect!

Thanks,

Lukas

