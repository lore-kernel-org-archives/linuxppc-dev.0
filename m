Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2442606A332
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 12:17:27 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgr921h6Qz2y2f;
	Fri, 04 Dec 2026 23:17:26 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=144.76.133.104
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796386646;
	cv=none; b=dpseNERMN3RqlLt5llv2nDHizCOvmEeazGMx5DBkCEybo5QHXf8Y6x3wyikj0uFmuNRM0Dmo05areiIe1LBp2n4m0oMp2NJa7TA6CFdKYEg9uMq8QDkegD5/J2CELozUDveNizRwwrXzi7rhfXwHlM4zbsUJbUKB5du1w9N+yZSBIL3WAtgj5MCOPGl+sezxtFzImmyX1raMAahbzw8uUrpbtGoJ17OI/JW2aIygA9uqcTJl7ROSCwAbWQuQetnZkq23vRkKHjE+dOxhRK6b8ayK/l1Z6Jo8vKrzlCKkK2qew917DMzE/1vfeihAbtFLqN03fenbwrEwqnjkzSyjNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796386646; c=relaxed/relaxed;
	bh=HsSL0dNVgFyhwKDcqnqpCfcbtzGsxtEHom96x1UNREs=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=RaD+ohg+1aGcZq4exd9oLHpksohQKPFexLlBkGHmjflI2q5NNqGnsgbWvN/s0z6DQSiFy5RhWO4Xix4vPQJfVeJ44MpATmBhLFZYLJD7o9blTstqPFMSeqhcsEVMCFW95AK5w8JUrJQDmMEruXKfpE3TCgLlWIb0ysdS9Nl/W8zmNeEii0Y1xjdR9df5CP1ssP/STx5ZwoRUWSmxtmEMZtTOvmQ9tzu4FmHyuP/kHogVAKFMy//e/h7k0D3Zl9CkjUctQHTRGjVkvCvyD7l9YxRQhNGBEM7CWSQq/AHz/78anhoX54OYjIgkfg3FGvDqrbmivm4JUgSbXfp4hkUeww==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wunner.de; spf=pass (client-ip=144.76.133.104; helo=mailout3.hostsharing.net; envelope-from=lukas@wunner.de; receiver=lists.ozlabs.org) smtp.mailfrom=wunner.de
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wunner.de (client-ip=144.76.133.104; helo=mailout3.hostsharing.net; envelope-from=lukas@wunner.de; receiver=lists.ozlabs.org)
Received: from mailout3.hostsharing.net (mailout3.hostsharing.net [144.76.133.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgr913mqCz2xmV
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 23:17:25 +1100 (AEDT)
Received: from h08.hostsharing.net (h08.hostsharing.net [83.223.95.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
	by mailout3.hostsharing.net (Postfix) with ESMTPS id 05CC7C91;
	Fri, 04 Dec 2026 13:17:20 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id BC679600E3FE; Fri,  4 Dec 2026 13:17:19 +0100 (CET)
Date: Fri, 4 Dec 2026 13:17:19 +0100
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
Message-ID: <axKvTxQBpof4aS5u@wunner.de>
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 06, 2026 at 12:42:03AM +0000, David Matlack wrote:
> Embed the bitmap in struct pci_dev rather than allocating it. Every
> device needs one during enumeration, so allocating it separately saves
> nothing and only adds a failure path that every caller has to tolerate.
> The values remain the one allocation, since their number is not known
> until enumeration is complete.

Pardon for being dense, but I don't understand the last sentence
in that paragraph at all.

> +++ b/include/linux/pci.h
> @@ -334,6 +334,35 @@ struct pci_vpd {
>  	u8		cap;
>  };
>  
> +/*
> + * Reservations are tracked for the largest configuration space a device can
> + * have, since quirks can still change pci_dev.cfg_size after the device has
> + * been enumerated.
> + */
> +#define PCI_CFG_SPACE_EXP_DWORDS	(PCI_CFG_SPACE_EXP_SIZE / sizeof(u32))
[...]
> +	unsigned long	dword_map[BITS_TO_LONGS(PCI_CFG_SPACE_EXP_DWORDS)];
> +};
> +
>  struct irq_affinity;
>  struct pcie_bwctrl_data;
>  struct pcie_link_state;
> @@ -521,6 +550,7 @@ struct pci_dev {
>  	spinlock_t	pcie_cap_lock;		/* Protects RMW ops in capability accessors */
>  	u32		saved_config_space[16]; /* Config space saved at suspend time */
>  	struct hlist_head saved_cap_space;
> +	struct pci_saved_caps saved_caps; /* Saved capability registers */

A few thoughts:

* The first 64 bytes of config space (the Type 0 or Type 1 Configuration
  Space Header) are already stored in saved_config_space[].
  Yet saved_caps allocates bits for those dwords.  It would be nice
  to replace saved_config_space[] with the new store for consistency
  and to avoid wasting those bits in saved_caps.

* Conventional PCI and PCI-X Mode 1 devices only have 256 bytes of
  config space.  Can we somehow avoid allocating the extra
  (4096 - 256) / 4 = 960 bits = 120 bytes?  Or do you think that's
  not worth it?  If you think it's not worth it, maybe document that
  design decision in the commit message?

Thanks,

Lukas

