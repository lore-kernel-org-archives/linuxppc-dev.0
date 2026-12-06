Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69D26606A321
	for <linuxppc-dev@archiver.kernel.org>; Sun,  6 Dec 2026 11:40:33 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jj3FW6jmYz2yCS;
	Sun, 06 Dec 2026 22:40:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=83.223.78.233
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796557231;
	cv=none; b=PocEdGIK5Gtegr8Y+4Oe+yi3Q/gLne/0+To1XCvRXTH9MnH72zYr4/s/DY7PNuINJztaKdL8WQYX2TnTUZ0N2TYE/mAweLeIbHR8rkXaLrInkBcjfHAfhkyYphZHbARRTqWuG5Q4XG//S6iyu7T19PB4GI2uexKvB1loDZK2jUlCHEiyuBVKWILiv5Z4AuVMP/h+ji3tROie48gjDO4vCk8WV/JiQr6htLr9IVUs2QwGSfHiB7xegm5jymSzl6+vPCn3p+XZDHtmXDt937pk4NdxonHQIwBdOR8XoZLMGVemHK2KsG/kq3h6WKGSLzNn2XdcRHzTzOAnwxq8cTK+yA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796557231; c=relaxed/relaxed;
	bh=XiWuagX0WuZLpnk92PhYRrN38pcaY0leP4evGn53wFg=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=D0AnLpb2zktaUL/0cOKYsfQSGk7l9XAuFlN0m/HcYXXrrIMPMsqisMbPcl12lPDIH+jVLLI38hH+ExArB3J06+4/2bgFQNke4EbpQUtL/yHLfdVHTfX9pnXFZA7bmYFroKRzCTe6qJORvLMoFJcuO+xhSeHetkc4XvvCvBXvPvnP198lvAtHX3tqCMZUgB641Q+jA02f0NebFICRzNIzqKpexAXU+93uLfkmCbPeUvAXYVmCw65oOzzDAk9bL3Cn3ckB5d3XbRVTUUhrgYzfS0CuYUxVaHBrnZzLfURcmoZc+XsU3vtw9Eq3CYXO23k97z/yRWOH5G5Es3I88N3AEA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wunner.de; spf=pass (client-ip=83.223.78.233; helo=mailout2.hostsharing.net; envelope-from=lukas@wunner.de; receiver=lists.ozlabs.org) smtp.mailfrom=wunner.de
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wunner.de (client-ip=83.223.78.233; helo=mailout2.hostsharing.net; envelope-from=lukas@wunner.de; receiver=lists.ozlabs.org)
Received: from mailout2.hostsharing.net (mailout2.hostsharing.net [83.223.78.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jj3FV5PGfz2y2B
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 06 Dec 2026 22:40:28 +1100 (AEDT)
Received: from h08.hostsharing.net (h08.hostsharing.net [83.223.95.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
	by mailout2.hostsharing.net (Postfix) with ESMTPS id 6E0E578C9;
	Sun, 06 Dec 2026 12:40:23 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 5573260208B4; Sun,  6 Dec 2026 12:40:23 +0100 (CET)
Date: Sun, 6 Dec 2026 12:40:23 +0100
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
Subject: Re: [PATCH v2 08/17] PCI/AER: Save AER state in the saved capability
 store
Message-ID: <axVJp-ZdbKErCpdd@wunner.de>
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-9-dmatlack@google.com>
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
In-Reply-To: <20261106004218.604799-9-dmatlack@google.com>
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 06, 2026 at 12:42:09AM +0000, David Matlack wrote:
>  void pci_restore_aer_state(struct pci_dev *dev)
>  {
> -	int aer = dev->aer_cap;
> -	struct pci_cap_saved_state *save_state;
> -	u32 *cap;
> +	unsigned int i;
>  
> -	if (!aer)
> +	if (!dev->aer_cap)
>  		return;
>  
> -	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_ERR);
> -	if (!save_state)
> -		return;
> +	for (i = 0; i < aer_nr_saved_regs(dev); i++)
> +		pci_restore_cap_dword(dev, dev->aer_cap + aer_saved_regs[i]);
> +}

I'd keep the local "aer" variable, both here and in pci_save_aer_state(),
it makes the diff smaller and easier to review and avoids multiple
dereferences of dev->aer_cap (unless the compiler avoids that
automatically).

> +static void pci_reserve_aer_state(struct pci_dev *dev)
> +{
> +	unsigned int i;
> +	int rc;
> +
> +	for (i = 0; i < aer_nr_saved_regs(dev); i++) {
> +		unsigned int off = dev->aer_cap + aer_saved_regs[i];
> +
> +		rc = pci_reserve_saved_cap(dev, off, sizeof(u32));
> +		if (rc) {
> +			pci_err(dev, "unable to reserve AER save state (%pe)\n",
> +				ERR_PTR(rc));
> +			return;
> +		}
> +	}
>  }

Same comment as before, the error message seems gratuitous because
either a WARN splat is emitted by pci_reserve_saved_cap() or it's
supposed to fail quietly per the code comment in pci_reserve_saved_cap().

Thanks,

Lukas

