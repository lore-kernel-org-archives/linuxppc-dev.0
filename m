Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E2DF606A334
	for <linuxppc-dev@archiver.kernel.org>; Sat,  5 Dec 2026 08:59:23 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jhMk168Hxz2xwP;
	Sat, 05 Dec 2026 19:59:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=83.223.78.233
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796461161;
	cv=none; b=TZ3V6JOtRzDFLemon72PfLn7f1l/VyBlCNTU9oAhztBxKB1AmLr4/SIix5bYTArm5+rjdZz5m/bsTWe49c07VpmBsv6avH1r9HZJGtDu3xyhec+13hM4Wf3k4zif0NgziGwja3z5DRsefVkTAfy/jMUvPbbwPtH20zfdJLUZNilBcUM3IBMOEcVDqUU1ebIPg4cJr5jbAf5eKfk4Z0HFqWiy+lVYxavFfGRaJkcEfp2M8LKknmiKxLOovEl0/UXv7Lhzu5AMEln04FTzzplGzWWL2CVAt8j+vwW5dBByOyD3tk8fMzYXgeSRX3EOKrRwF5lWxP6v3FkmujkkjjrNWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796461161; c=relaxed/relaxed;
	bh=agcXenA3WQkAklD3Y3bzBipOip2lPc+pJDXXsMiPiik=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=IS+lTOKMNY8//NPTut8Fp3zKTfWK5j9weykbFCaUu/rnpme8Mt0YbT6gOMF3edFpiZ7XI1N+yavZPmNJEtZaPAfJzXT/wa1e5xtKyipj22ztBVRtcQplseBRfRCE2hK0EefmZZo76lLgSL2ftvMD03XqT08Pn1cHrani1c1I87cqm6vfqjLUbsIzgwz9HFfs7A8i89iPb1hyMtXjA6Emn18vdDn4DDIVZTvZDkcIX2KGOsJvhHTaSCVgaiFLgOZ57WpD09dlKxvB1ob6Qm8XYGI2e0bnAQ00jk12KlHQ62SMaf2nqzkugWA3+M3thuibtcVn86+bc15CfRG/WlTOeA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wunner.de; spf=pass (client-ip=83.223.78.233; helo=mailout2.hostsharing.net; envelope-from=lukas@wunner.de; receiver=lists.ozlabs.org) smtp.mailfrom=wunner.de
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wunner.de (client-ip=83.223.78.233; helo=mailout2.hostsharing.net; envelope-from=lukas@wunner.de; receiver=lists.ozlabs.org)
Received: from mailout2.hostsharing.net (mailout2.hostsharing.net [83.223.78.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jhMk11Z99z2xLF
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 19:59:21 +1100 (AEDT)
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
	by mailout2.hostsharing.net (Postfix) with ESMTPS id 0FEEC10610;
	Sat, 05 Dec 2026 09:59:17 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id ECD68602D623; Sat,  5 Dec 2026 09:59:16 +0100 (CET)
Date: Sat, 5 Dec 2026 09:59:16 +0100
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
Subject: Re: [PATCH v2 02/17] PCI: Add an offset-indexed store for saved
 capability registers
Message-ID: <axPSZBcskpnb6LxA@wunner.de>
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-3-dmatlack@google.com>
 <axL-e_DkBm68Osg4@wunner.de>
 <DNCC2J72O3PV.1QZM3C8BV4RFQ@google.com>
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
In-Reply-To: <DNCC2J72O3PV.1QZM3C8BV4RFQ@google.com>
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 03:22:45PM -0800, David Matlack wrote:
> On Fri Dec 4, 2026 at 9:55 AM PST, Lukas Wunner wrote:
> > On Fri, Nov 06, 2026 at 12:42:03AM +0000, David Matlack wrote:
> >> +/**
> >> + * pci_write_saved_cap_word - change the saved value of a 16-bit register
> >> + * @dev: the PCI device
> >> + * @off: offset of the register in configuration space
> >> + * @val: value to save
> >> + */
> >> +void pci_write_saved_cap_word(struct pci_dev *dev, unsigned int off, u16 val)
> >
> > Another naming issue:  "write" sounds like something is written to
> > config space.  You're actually updating the saved config store.
> >
> > Same for pci_read_saved_cap_word().  Maybe "store" / "retrieve"?
> 
> How about get/set?
> 
> I'd like to avoid "retrieve" since patch 17 already uses it for Live
> Update, where it means something else
> (pci_liveupdate_retrieve_saved_state()).

get/set seems fine.  My thesaurus otherwise only lists "fetch" (for
"retrieve") and "stash", "cache" (for "store") as viable alternatives.

Thanks,

Lukas

