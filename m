Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 292EE606A322
	for <linuxppc-dev@archiver.kernel.org>; Sat,  5 Dec 2026 21:23:10 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jhhDD32tBz2xRm;
	Sun, 06 Dec 2026 08:23:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=83.223.95.204
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796505788;
	cv=none; b=cABJONNMncea5bIIhdrthI1DlH+Lu6xSwZ3Nr814DY9av/UdGWRLKX52p6gEOwPCDrOj8a425M7iFP6hyBbhnLGHwTaFfLm/lskYKqX4Rr51GSWEUZ+OARbn0+fShWkjpMs+xiqnI4DnJO8gQLOla1CSNxeiqjQg+r9WumWKOa01AZON5aYQdwb/MFhRXfY2cecnbMfSIxJFa1dRYnEIIkx1/YAP+WTxyvhx9nnDAI2B/lJztoiIv+WS0tLqUl9yUoB053u/0eaHZqTqjw8FW4M+HxdgJ3rf6R8LAJ7XDZTXs33+j2zqtVsbXiZtiywuRp56x21C1e+Yooq2sTKJPg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796505788; c=relaxed/relaxed;
	bh=qDo+XyOX7XeNlBnkIuGp67YTov2fCVcIaVArAHDHB38=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=ffupyaU9cS2fXzPNoBo91iQejNi45FWz8U+a6PuMJL1lp/DTuVs0RixaSAhMeBvwzTaKcO0ZptIwNT0B26JXLWUQCvsu6eGmyuWlfEWsefd7kzwTsAaH3Yd+IMtDNKavS2pTIR9IyCRYSEOvIL+IOVQzs9ElbKU4s/26TvJXcQEs5pzTlUNUrbL4ZaxcREhdH41ENPWH6DaNNapKhtInRKLkA1M2OOrxUTuSFQgtmGD4SimknXVI9KEAyZilYBS4o5ZIBMmrkvK6AjUkkvvkwbMDUvpQytcwNnEY4/IOG96cXcbmZTE981EGEc0yHeBsyWkf6w42pxOWWm4quOabwQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wunner.de; spf=pass (client-ip=83.223.95.204; helo=mailout1.hostsharing.net; envelope-from=lukas@wunner.de; receiver=lists.ozlabs.org) smtp.mailfrom=wunner.de
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wunner.de (client-ip=83.223.95.204; helo=mailout1.hostsharing.net; envelope-from=lukas@wunner.de; receiver=lists.ozlabs.org)
Received: from mailout1.hostsharing.net (mailout1.hostsharing.net [83.223.95.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jhhDC0Pq6z2xQr
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 06 Dec 2026 08:23:04 +1100 (AEDT)
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
	by mailout1.hostsharing.net (Postfix) with ESMTPS id 1ACD434E;
	Sat, 05 Dec 2026 22:22:59 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id EB8DC606FACF; Sat,  5 Dec 2026 22:22:58 +0100 (CET)
Date: Sat, 5 Dec 2026 22:22:58 +0100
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
Subject: Re: [PATCH v2 04/17] PCI: Save PCIe state in the saved capability
 store
Message-ID: <axSAst7RrbhjpzKg@wunner.de>
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-5-dmatlack@google.com>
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
In-Reply-To: <20261106004218.604799-5-dmatlack@google.com>
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 06, 2026 at 12:42:05AM +0000, David Matlack wrote:
> +static void pci_reserve_pcie_state(struct pci_dev *dev)
> +{
> +	unsigned int i;
> +	int rc;
> +
> +	if (!pci_is_pcie(dev))
> +		return;
> +
> +	for (i = 0; i < ARRAY_SIZE(pcie_saved_regs); i++) {
> +		unsigned int off = dev->pcie_cap + pcie_saved_regs[i];
> +
> +		rc = pci_reserve_saved_cap(dev, off, sizeof(u16));
> +		if (rc) {
> +			pci_err(dev, "unable to reserve PCI Express save state (%pe)\n",
> +				ERR_PTR(rc));
> +			return;
> +		}
> +	}
>  }

The code comment in pci_reserve_saved_cap() says that in the
"off + len > PCI_CFG_SPACE_EXP_SIZE" case, the function fails
"silently", but here it fails with an error message?

The other two error cases in pci_reserve_saved_cap() are both
caused by programming errors which result in a WARN splat.
An additional error message probably doesn't add much value.

So maybe get rid of the error message?

> @@ -1873,14 +1891,13 @@ static void pci_restore_pcie_state(struct pci_dev *dev)
>  	 */
>  	pci_bridge_reconfigure_ltr(dev);
>  
> -	cap = (u16 *)&save_state->cap.data[0];
> -	pcie_capability_write_word(dev, PCI_EXP_DEVCTL, cap[i++]);
> -	pcie_capability_write_word(dev, PCI_EXP_LNKCTL, cap[i++]);
> -	pcie_capability_write_word(dev, PCI_EXP_SLTCTL, cap[i++]);
> -	pcie_capability_write_word(dev, PCI_EXP_RTCTL, cap[i++]);
> -	pcie_capability_write_word(dev, PCI_EXP_DEVCTL2, cap[i++]);
> -	pcie_capability_write_word(dev, PCI_EXP_LNKCTL2, cap[i++]);
> -	pcie_capability_write_word(dev, PCI_EXP_SLTCTL2, cap[i++]);
> +	for (i = 0; i < ARRAY_SIZE(pcie_saved_regs); i++) {
> +		u16 reg = pcie_saved_regs[i];
> +		u16 val;
> +
> +		if (pci_read_saved_cap_word(dev, dev->pcie_cap + reg, &val))
> +			pcie_capability_write_word(dev, reg, val);
> +	}
>  }

The API would be more fun to use if the return value wouldn't have
to be checked, e.g. if the following was possible:

	pcie_capability_write_word(dev, reg,
				   pci_read_saved_cap_word(dev,
							   dev->pcie_cap + reg);

Or alternatively:

	val = pci_read_saved_cap_word(dev, dev->pcie_cap + reg);
	pcie_capability_write_word(dev, reg, val);

Naively, one would assume that the purpose of the if-condition is to
check whether the word has actually been saved before.  But that's
not what the if-condition does.  It once again checks for programming
errors or a nonsensical location of the PCIe Capability.  Perhaps
it's okay to just return 0 in that case and emit a WARN splat
(or fail silently for the nonsensical location).

> +++ b/drivers/pci/quirks.c
> @@ -5561,27 +5556,6 @@ static void quirk_intel_qat_vf_cap(struct pci_dev *pdev)
>  		ret = pci_read_config_dword(pdev, PCI_CFG_SPACE_SIZE, &status);
>  		if ((ret != PCIBIOS_SUCCESSFUL) || (PCI_POSSIBLE_ERROR(status)))
>  			pdev->cfg_size = PCI_CFG_SPACE_SIZE;
> -
> -		if (pci_find_saved_cap(pdev, PCI_CAP_ID_EXP))
> -			return;
> -
> -		/* Save PCIe cap */
> -		state = kzalloc(sizeof(*state) + size, GFP_KERNEL);
> -		if (!state)
> -			return;
> -
> -		state->cap.cap_nr = PCI_CAP_ID_EXP;
> -		state->cap.cap_extended = 0;
> -		state->cap.size = size;
> -		cap = (u16 *)&state->cap.data[0];
> -		pcie_capability_read_word(pdev, PCI_EXP_DEVCTL, &cap[i++]);
> -		pcie_capability_read_word(pdev, PCI_EXP_LNKCTL, &cap[i++]);
> -		pcie_capability_read_word(pdev, PCI_EXP_SLTCTL, &cap[i++]);
> -		pcie_capability_read_word(pdev, PCI_EXP_RTCTL,  &cap[i++]);
> -		pcie_capability_read_word(pdev, PCI_EXP_DEVCTL2, &cap[i++]);
> -		pcie_capability_read_word(pdev, PCI_EXP_LNKCTL2, &cap[i++]);
> -		pcie_capability_read_word(pdev, PCI_EXP_SLTCTL2, &cap[i++]);
> -		hlist_add_head(&state->next, &pdev->saved_cap_space);
>  	}
>  }

Took me a while to understand why these lines are no longer needed
(the explanation is buried in the commit message) but this is a neat
simplification.  Same for the ASPM changes.

Thanks,

Lukas

