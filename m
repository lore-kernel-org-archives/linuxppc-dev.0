Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE2A606A32C
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 11:51:36 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgqbB4NJHz2y32;
	Fri, 04 Dec 2026 22:51:34 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=83.223.78.233
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796385094;
	cv=none; b=clRj/qpWTAdPzpVuDCXzkKlJMWnZfEY6jcJUuoK7ojfAAbQl/tIIucy8YPkLAD5c22BKecV1zm/FVNVNiSMQAmMV8JZ/zytBvPwh6PqzRhMT16U3FA73eoXPlJ34uB6xlXQi2Q9ES8D4W7QvZNLPa8SFrk0xP3Sjwl8jqlFQFiUucpfApQc/Hwv8L6EbTugOVsxjvTSxKh1C0lK9wcHCt9PKc6xJdfuhpmopYO58U+9vg36X6TZVDIustWEyacYVBjnWWCDS8xIsmIcUJdsxJ2FY8tTmGL/B61zzotXdZKYBAgm7HpqDJnf2VrLXuiemgHLjp2hJuHplB8DcBFl2PA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796385094; c=relaxed/relaxed;
	bh=ZoPvCtXc3NVc0GPzIHitfHV6h+XapQ6zBeUlOIxpmDM=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=XzdwE9m7Y7oR4BtcpK2NU+50ET8gHTilCSvGnXsKvuYkHJlcgNHgPnegCkncjqREGIYs2/xzOEtYtN5iveGovt5GCq6q/Sb+44PPJginiIaDOJGVTdGjpLy8zIGJJ9wRzQI89CxZNmAhunKaVnIgD2os/gGpF461H0reDZly+ie0Y+twcWJApYR0PjFSuHKnXHCpsp1Th0pWLUoAO1QfmKTRNGfqdqUlP3H5dN1wZ+XwcjkO7Ppr1VAOSIiMFBF6iW6HRmj32JFzBDu6xjSBORSzFuXwSbp+HSxk9o5glud9quv61obSAZMp3s+QmWeclPVRI785HtP4herkiqWGSA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wunner.de; spf=pass (client-ip=83.223.78.233; helo=mailout2.hostsharing.net; envelope-from=lukas@wunner.de; receiver=lists.ozlabs.org) smtp.mailfrom=wunner.de
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wunner.de (client-ip=83.223.78.233; helo=mailout2.hostsharing.net; envelope-from=lukas@wunner.de; receiver=lists.ozlabs.org)
Received: from mailout2.hostsharing.net (mailout2.hostsharing.net [83.223.78.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgqb96rmwz2y2f
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 22:51:33 +1100 (AEDT)
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
	by mailout2.hostsharing.net (Postfix) with ESMTPS id 29DAF10F5A;
	Fri, 04 Dec 2026 12:51:29 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 1251760CF5CC; Fri,  4 Dec 2026 12:51:29 +0100 (CET)
Date: Fri, 4 Dec 2026 12:51:29 +0100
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
Message-ID: <axKpQb6kjwNRIn2w@wunner.de>
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-2-dmatlack@google.com>
 <axKnTqO7TXbMx43H@wunner.de>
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
In-Reply-To: <axKnTqO7TXbMx43H@wunner.de>
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 12:43:10PM +0100, Lukas Wunner wrote:
> On Fri, Nov 06, 2026 at 12:42:02AM +0000, David Matlack wrote:
> > Allocate the DPC capability's save buffer in pci_dpc_init() rather than
> > in dpc_probe(), and report an allocation failure, which dpc_probe()
> > ignored.
> 
> Good catch, could you amend dpc_probe() to handle the allocation failure?

Oh I realize now, the failure mode is that save/restore of the
DPC Extended Capability isn't performed.  I guess that's all we
can do.

In patch [02/17] of this series, you're writing that this happens
silently, but I don't think that's true.  The user does get a splat
when kzalloc() fails in _pci_add_cap_save_buffer().  So they know
that something went awry and that they'll have to live with reduced
functionality.

Thanks,

Lukas

