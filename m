Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F973606A329
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 18:10:27 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdXB92L4kz2y8F;
	Tue, 01 Dec 2026 05:10:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a01:37:1000::53df:5fcc:0"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796062225;
	cv=none; b=HGoOK0bbrBodsvC7yuwhrfp1HMyIVCsxZmcOEJhGCBSdoR9nanG/mzuOfo07fd+ytMyiyKs291YXEzB4F58OqorikvAFWOKrbkBDRwy69PFFf8E31So/yNlVcOV33q7htR1Qo7ihw0NMdyuQehDHSw5SQSvg4A9B5o/2D9eW+gioO6n/2PvK1ucjUtyPfR3WqgDVU6IQQRqUNWzPOjBj/v2aEg/wJ1lu9YSMuiSs+d9jgGeqJqUf2FuQMteGHkQXwVT5pT1FkqqIqQCW4Tk4bqqJAA+u3A0dkqQGZz541pkjWijjaCFXZqbWg7QOl8TLu3rBPAFZh7LDMtDwc/O9BA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796062225; c=relaxed/relaxed;
	bh=9uN4q63nCxv9f5QnHSueFw6rj3Vt0lkkJ5Q+spp9pmA=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=KpxaGfVtmIOciQl+Z+JpwZEi2uoKZpaY6BYeabWMeI9vg0KlS/oVC5WXf3H4OwQbyOhtNgnpy+qYVqOFWyWh1t7dTu1r1rs8L1Gs3o3sfGS/bSiq2Q9Ec3cus3U7kudUtCwldvXbLBXIiXPnmOsV3lBeipDhZYlc+4bCvsU5pcfbVdUHqisVMP04DeHfegEQhnvqQRyWXsYMe1EpQ8h6xeV3xI8Vh2NqvQE8+5pluiOMRej/SK8dD7DUUCf481tNh7DSpnSt7L02kEhB6Bg+opuiKKD6vUN/6VLJ2ZzktmJMyqZnba25QRDzcbMBfN/MHPWImP/qGl13Ge0jg2MZaw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wunner.de; spf=pass (client-ip=2a01:37:1000::53df:5fcc:0; helo=mailout1.hostsharing.net; envelope-from=lukas@wunner.de; receiver=lists.ozlabs.org) smtp.mailfrom=wunner.de
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wunner.de (client-ip=2a01:37:1000::53df:5fcc:0; helo=mailout1.hostsharing.net; envelope-from=lukas@wunner.de; receiver=lists.ozlabs.org)
Received: from mailout1.hostsharing.net (mailout1.hostsharing.net [IPv6:2a01:37:1000::53df:5fcc:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdXB80llFz2xnv
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 05:10:23 +1100 (AEDT)
Received: from h08.hostsharing.net (h08.hostsharing.net [83.223.95.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
	by mailout1.hostsharing.net (Postfix) with ESMTPS id BBA2F36D;
	Mon, 30 Nov 2026 19:10:18 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id A74B46029EE2; Mon, 30 Nov 2026 19:10:18 +0100 (CET)
Date: Mon, 30 Nov 2026 19:10:18 +0100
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
Message-ID: <aw28Cti0aTZlvzOH@wunner.de>
References: <1ddc35c51b5317988bbf235c467a9534218c6ea4.1795717157.git.lukas@wunner.de>
 <20261130161857.GA14048@yaz-khff2.amd.com>
 <aw2trLVDTkS3UIoM@wunner.de>
 <20261130180248.GA212336@yaz-khff2.amd.com>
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
In-Reply-To: <20261130180248.GA212336@yaz-khff2.amd.com>
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 01:02:48PM -0500, Yazen Ghannam wrote:
> On Mon, Nov 30, 2026 at 06:09:00PM +0100, Lukas Wunner wrote:
> > On Mon, Nov 30, 2026 at 11:18:57AM -0500, Yazen Ghannam wrote:
> > > Can a device send ERR_* messages before it is initialized?
> > 
> > As an example, at any point in time can an Endpoint raise a Receiver
> > Error due to signaling issues at the physical layer.  That could occur
> > prior to the Endpoint receiving its initial device Configuration Write
> > Request from which it learns its bus, device and function number.
> > 
> > So yes I do believe that an error message could be generated with
> > a zero Requester ID.  The reason for referencing sec 2.2.9.1 is to
> > make it clear that the device learns its BDF from the first Config
> > Write Request and prior to that, the device uses zero as its ID.
[...]
> The device *should not* send ERR_* messages before the enable bits are
> set. And those require a config write, which means the device should be
> initialized. So basically, the premise is not possible according to the
> spec.
> 
> **BUT, I think your point is that a device *could* send spurious ERR_*
> messages before it is actually initialized. IMO, this seems more like a
> busted device rather than race condition gap in the spec.
> 
> All that to say, I agree this could happen, but it's not clear to me
> that it is "valid" vs broken device behavior.

Ah you're right.  I'm not sure we need to expect such broken devices
and handle them correctly.  I'll leave the decision to Bjorn, but
from my side, this fixup is optional based on your argument.

Thanks,

Lukas

