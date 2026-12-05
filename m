Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76234606A691
	for <linuxppc-dev@archiver.kernel.org>; Sat,  5 Dec 2026 08:46:34 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jhMRD5VDVz2xwP;
	Sat, 05 Dec 2026 19:46:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a01:37:3000::53df:4ee9:0"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796460392;
	cv=none; b=E49JpcFgB6E/oSny90nf0Smpwm1IOYIyApSZ24uCzPHnl/s8wHgNY38BJuYEDztTz0pXJEvFDn3gsFPleRnHRZTWcMKa1pYyc3la2m14tDuSRpHnlbHexZLw7Hrlh58WxWzo0xsEU6OswrT88pFiQdicKJaIRedg7A+oCNPmA525uzgTrdzpTeE/y6iUPJKxQx3M378XkE/nCYZsKyqff51u3US1omIucINsZbnjZKhm0HssbcXkUU7QGzb8aG4dzWFpATeM6GfRCQgdKZJmdq4b6VcbkXHToli0SE7bxcDk5lMXtClwBGC+tglA5E/UVly1LrGVf7POvOnfBYsVqg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796460392; c=relaxed/relaxed;
	bh=E+/iwkFEFcAnD3ceGuz3yy41Z8UefgoL5pmYtry0+0M=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=OpqWU+p1Z0eRP7MvFe3nj4iuTzLd/46YY4ljpoe/0Q74tt/dqbQ5fSLQo3jkgWh6gafg+JaszX1M1WtfEIqNq7J11kzVmkjFvLK67Nbbodfn+ISW6F72TnJ0gAKUwte82vL63egR/4NHyTlcGPgKcwze1jIFeJaTx6+XkXb9iPSCs1L4XMusLg+E4lJsVJpvlL/kYfPiIxpugQ3huBQxkA7KvrqDsXL5FToqaSjtsTUGMEP0ttr994FHTO4BoMsirNRoCHz+9InaOZZuIEd+CAzReg9nuKbUlV+JwFKdqOVKeuQcQKSxmjVJG/R+rKNhawJaukEO78yzp61H3o9/6Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wunner.de; spf=pass (client-ip=2a01:37:3000::53df:4ee9:0; helo=mailout2.hostsharing.net; envelope-from=lukas@wunner.de; receiver=lists.ozlabs.org) smtp.mailfrom=wunner.de
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wunner.de (client-ip=2a01:37:3000::53df:4ee9:0; helo=mailout2.hostsharing.net; envelope-from=lukas@wunner.de; receiver=lists.ozlabs.org)
Received: from mailout2.hostsharing.net (mailout2.hostsharing.net [IPv6:2a01:37:3000::53df:4ee9:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jhMRC0zl3z2xLF
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 19:46:28 +1100 (AEDT)
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
	by mailout2.hostsharing.net (Postfix) with ESMTPS id B0C0510610;
	Sat, 05 Dec 2026 09:46:19 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 87BB8603191F; Sat,  5 Dec 2026 09:46:19 +0100 (CET)
Date: Sat, 5 Dec 2026 09:46:19 +0100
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
Message-ID: <axPPWzneNOTaBbiA@wunner.de>
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-2-dmatlack@google.com>
 <axKnTqO7TXbMx43H@wunner.de>
 <DNCBFUE7MLMO.3UIPJ2Q4IDPXT@google.com>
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
In-Reply-To: <DNCBFUE7MLMO.3UIPJ2Q4IDPXT@google.com>
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 02:53:07PM -0800, David Matlack wrote:
> My plan is to keep reserving DPC Control in pci_dpc_init()

I'd be fine with that.  An alternative approach would be to allow
multiple calls to pci_saved_caps_finalize() and have it reallocate
the buffer if necessary.

> and have
> pci_restore_dpc_state() skip the write unless the kernel owns DPC, via a
> flag set in dpc_probe() and cleared in dpc_remove(). That keeps today's
> behavior of restoring DPC Control only after the DPC service has bound
> to the port.

We've changed this cycle how the kernel decides whether to instantiate
a DPC port service:  The check at the top of dpc_probe() is gone.
There's now only a check in get_port_device_capability() and it's very
small:

	if (pci_find_ext_capability(dev, PCI_EXT_CAP_ID_DPC) &&
	    host->native_dpc)
		services |= PCIE_PORT_SERVICE_DPC;

So you don't need a new flag.  You can just check for "pdev->dpc_cap &&
pci_find_host_bridge(pdev->bus)->native_dpc".

Those changes are queued on the pci/aer branch:

https://web.git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git/log/?h=aer

> The one difference is that pci_save_state() would read DPC Control on
> every port with a DPC capability, since saving reads every reserved
> register. My understanding is that a read doesn't count as modifying the
> capability, but I could gate the save on the same flag if you'd prefer.

Either way is fine, but perhaps checking the flag is more consistent
since you have to check it in pci_restore_state() as well.

Thanks,

Lukas

