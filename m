Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76A4F606A333
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 17:55:17 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgzfq4h0Gz2y2f;
	Sat, 05 Dec 2026 04:55:15 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=83.223.95.204
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796406915;
	cv=none; b=g+YooZQ7oV8QL4mPliPzoYi1t8C3al6SFBTmVRR5CD4p2AqmVqgQUB1gL+7AzhM4VE7Ki78DKGbfqmVYuiZ3inOFezRj0xcL34xAsfwvDxrfVwuazdQmazX/eamaK681GqKb2l7C4tgrHEUOPab8dtSWOptujXtul8N9zMWU9S88aDe9Eo70MSafJEE9FCoPoIjRE1DFMtB/j6vs2yE7mFraXYLSiib/sxyLBGx4WgAIn2rfIK1T/mchNPc8vlJcaFiBDHWZ6KuqmDhPiykWa3qqd1L6952OJElBkhAncODDmQTwT3jfBOUebSu6/eWNwRFgaMlO/u4BOHYfzcwfcw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796406915; c=relaxed/relaxed;
	bh=WPIAYRjODngETi9UrJJ6Yzm4HP4CnBT2Fpn0K3XJScc=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=HVPel6rX9HYbd2QikvsBeAeWFQUqpW0LF4kA5PqYmLWzN+X3wRtT0lbWquW9iMISQwhGfvpo5c/zJDRCFz5edV0RtEo5kd1YYKEQMVgCNGDfTsifUz6GaNT8JOf0YXZ/sT01OHo2LaGkpAhIu6lNt7e5GsGkseQXldarjM8x+lQ6v52LVklFdTA5vsRJOVFD+BxK8BOnpfI4FUUIjRYh0kjGFkEp7otB9J2U49mUO7BujQEmIRBbCGmsDbyWPWUMOpBpwfgCLq6GazAl18zRGitgP40uFkbiXD4R9aT+ah6l2AqOiEU2FYTlPzj8h6MH6v5RmWZ5SULcxJpmLs+hzA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wunner.de; spf=pass (client-ip=83.223.95.204; helo=mailout1.hostsharing.net; envelope-from=lukas@wunner.de; receiver=lists.ozlabs.org) smtp.mailfrom=wunner.de
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wunner.de (client-ip=83.223.95.204; helo=mailout1.hostsharing.net; envelope-from=lukas@wunner.de; receiver=lists.ozlabs.org)
Received: from mailout1.hostsharing.net (mailout1.hostsharing.net [83.223.95.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgzfp3DV9z2y2J
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 04:55:11 +1100 (AEDT)
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
	by mailout1.hostsharing.net (Postfix) with ESMTPS id 43BDD361;
	Fri, 04 Dec 2026 18:55:07 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 26A6960CF5F4; Fri,  4 Dec 2026 18:55:07 +0100 (CET)
Date: Fri, 4 Dec 2026 18:55:07 +0100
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
Message-ID: <axL-e_DkBm68Osg4@wunner.de>
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-3-dmatlack@google.com>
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
In-Reply-To: <20261106004218.604799-3-dmatlack@google.com>
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 06, 2026 at 12:42:03AM +0000, David Matlack wrote:
> The store holds capability registers only. The configuration space header
> continues to be saved in pci_dev.saved_config_space, which is embedded in
> struct pci_dev so that saving it cannot fail.

I'd prefer moving saved_config_space to the new store as well
for consistency and simplicity.  As an optional optimization,
the saved-caps library could skip the hweight and test_bit
operations for the lowest 16 dwords.

> +/*
> + * Return the slot holding the value saved for the DWORD containing @off, or
> + * NULL if there is nowhere to save it. Reservations that do not fit in the
> + * device's configuration space and a failure to allocate the values were
> + * reported during setup, so return NULL quietly for those. Reaching any other
> + * register that was not reserved is a kernel bug.
> + */
> +static u32 *pci_saved_cap_slot(struct pci_dev *dev, unsigned int off)

Documentation should be kerneldoc-formatted so that it's recognized
by cross referencers such as elixir.

The "slot" terminology is a little unfortunate as it sounds as if
there's a connection with struct pci_slot. 

> +/**
> + * pci_write_saved_cap_word - change the saved value of a 16-bit register
> + * @dev: the PCI device
> + * @off: offset of the register in configuration space
> + * @val: value to save
> + */
> +void pci_write_saved_cap_word(struct pci_dev *dev, unsigned int off, u16 val)

Another naming issue:  "write" sounds like something is written to
config space.  You're actually updating the saved config store.

Same for pci_read_saved_cap_word().  Maybe "store" / "retrieve"?

Aside from the issues mentioned, this looks pretty good!

Thanks,

Lukas

