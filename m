Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF8F606A331
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 17:09:11 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdVqT58Rrz2xyh;
	Tue, 01 Dec 2026 04:09:09 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=144.76.133.104
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796058549;
	cv=none; b=eCqTDHesEXU31H8r4roMykB1rls7fjUO5cqXYKiAGShOpwi/VtSQ0N4AQ9FEkIV2SPYJY536GJTLeUOq/kGOjkXWQbJeQnvBDi0F+4Ceq6w7st7g1swuYkMCDohgaC1pHy0JnfkXi5ff1kdDmLkGxtQ7CSN2I3RJeLL81hjurm9cPacpSHOObKv4wRsrwGPyOJpr3i0a8ZxtHdzFc5VRZ0XfdJUVGUJT1rRp7Yk4Oy0LZ10pieJcCeyU5APyavKPRF67pS5ESBa1e3i4bsD/VUT+PH+6JjRA010SXY/tXXK1KKWQAOoycIru1zOWvbp4lTtERHdglcObAZIrAKogBw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796058549; c=relaxed/relaxed;
	bh=FUwehRL3MLVerZsUroOiyXfcVSGvOMO0vf26kLyloug=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=FDuw3Fbw4wrwpB3/JsNRv0gC8zb811qMKzwJNjfihasVVo8uYc4o5EiIaVBjgyPBQVtBfA58hkmBnVqJUCJxGa89jA0+MlyKllmnEX9DHEH4MIvY7lRYHKeQ5jHONs0L9NlDTK5K1izUx3ilputFzEtxp+bVr5EIMgUANvR1lLb4xBYGnvTjkGNQoZ/4KhaMX+fHnZk0b3wnoQ+h9/NLJ0solmipBQAv0rjRmWhimyRvJ0gwJ+5Fu1p/9IRlVqq9RgUKUiBm4fRFgiC/sz+UVX2UWFdsHvJDPv8ObblaUpZ8tBDQQWXuzbdMv2MUBGQQ62DLn5L07ADXgvvqEPu7Uw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wunner.de; spf=pass (client-ip=144.76.133.104; helo=mailout3.hostsharing.net; envelope-from=lukas@wunner.de; receiver=lists.ozlabs.org) smtp.mailfrom=wunner.de
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wunner.de (client-ip=144.76.133.104; helo=mailout3.hostsharing.net; envelope-from=lukas@wunner.de; receiver=lists.ozlabs.org)
Received: from mailout3.hostsharing.net (mailout3.hostsharing.net [144.76.133.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdVqS46qrz2xjP
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 04:09:06 +1100 (AEDT)
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
	by mailout3.hostsharing.net (Postfix) with ESMTPS id CA85AC98;
	Mon, 30 Nov 2026 18:09:00 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 932F36024EDC; Mon, 30 Nov 2026 18:09:00 +0100 (CET)
Date: Mon, 30 Nov 2026 18:09:00 +0100
From: Lukas Wunner <lukas@wunner.de>
To: Yazen Ghannam <yazen.ghannam@amd.com>
Cc: Bjorn Helgaas <helgaas@kernel.org>, linux-pci@vger.kernel.org,
	Sourabh Jain <sourabhjain@linux.ibm.com>,
	Oliver OHalloran <oohall@gmail.com>, linuxppc-dev@lists.ozlabs.org,
	Sathyanarayanan Kuppuswamy <sathyanarayanan.kuppuswamy@linux.intel.com>,
	Keith Busch <kbusch@kernel.org>,
	Maciej Grochowski <Maciej.Grochowski@sony.com>
Subject: Re: [PATCH] PCI/AER: Check error status registers if Error Source ID
 is zero
Message-ID: <aw2trLVDTkS3UIoM@wunner.de>
References: <1ddc35c51b5317988bbf235c467a9534218c6ea4.1795717157.git.lukas@wunner.de>
 <20261130161857.GA14048@yaz-khff2.amd.com>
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
In-Reply-To: <20261130161857.GA14048@yaz-khff2.amd.com>
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 11:18:57AM -0500, Yazen Ghannam wrote:
> On Thu, Nov 26, 2026 at 07:35:00PM +0100, Lukas Wunner wrote:
> > However per PCIe r7.1 sec 2.2.9.1, devices may send Completions with a
> > zero Completer ID "prior to the initial device Configuration Write
> > Request".  Similarly, CXL r4.0 sec 8.1.5.1 states that a Component may
> > generate a CREDIT_RTN IP2PM message with a zero bus number after reset,
> > which can fail ACS Source Validation and trigger an ACS Violation Error.
> 
> The Error Source ID records the "Requester ID" of a device. So how does
> the "Completer ID" behavior relate here?
> 
> Can a device send ERR_* messages before it is initialized?

As an example, at any point in time can an Endpoint raise a Receiver
Error due to signaling issues at the physical layer.  That could occur
prior to the Endpoint receiving its initial device Configuration Write
Request from which it learns its bus, device and function number.

So yes I do believe that an error message could be generated with
a zero Requester ID.  The reason for referencing sec 2.2.9.1 is to
make it clear that the device learns its BDF from the first Config
Write Request and prior to that, the device uses zero as its ID.

I'm wondering if we should perform a single Config Write (e.g. to
the Vendor ID register) immediately after issuing a SBR, FLR or coming
out of D3hot/D3cold, to ensure the device gets its ID as early as
possible.  However that would only shrink, not eliminate the time window
within which the device uses a zero ID.  So we have to cope with a
zero ID regardless.

> >  static bool source_id_valid(struct pci_dev *root, u16 id)
> >  {
> > +	/* ID is zero prior to initial device config (PCIe r7.1 sec 2.2.9.1) */
> > +	if (id == 0)
> > +		return true;
> > +
> >
> 
> What is this hunk supposed to catch?

Without this, if the Root Port is not located at 00:00.0, users would
see a gratuitous " (invalid source)" message in dmesg for a zero
Error Source ID.  That message would not be correct because zero *is*
a valid Error Source ID if the device is uninitialized.

(The message was introduced by 6d69eeae8966, which is queued on pci/aer
and which is fixed by this patch.)

> >
> >  	/* The Root Port or RCEC can itself be a valid Error Source */
> >  	if (pci_dev_id(root) == id)
> >  		return true;
> 
> The ARM "RP 0:0.0" case would already be covered by this. ^^^

Right.

> >  	/* Some Root Ports report an invalid Error Source ID */
> > -	if (e_info->id_valid &&
> > +	if (e_info->id && e_info->id_valid &&
> >  	    !(dev->bus->bus_flags & PCI_BUS_FLAGS_NO_AERSID)) {
> >  		/* Device ID match? */
> >  		if (e_info->id == pci_dev_id(dev))
> > -- 
> 
> So adding the "e_info->id" check is to let the ARM "RP 0:0.0" case fall
> through and be double-checked, right?

Yes.

Thanks for taking a look!

Lukas

