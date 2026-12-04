Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E46BC606A332
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 11:43:20 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgqPg4WnPz2y2f;
	Fri, 04 Dec 2026 22:43:19 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=83.223.95.204
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796384599;
	cv=none; b=BH7VQnNB7PvUk4q+Bb7G9FZSPbU7nLMS8L+uhkgaBTBay4DygVk2sY3hKk0XLzLiHNLZuua7G3iYJ2BomgKW5hQ8WqBvBcX1xPN8DLM2vkwZHX7S/VjUsMHrkOuLw0QKjoQTVvyM9ZnMOz1RYAR1LHwXKNob65VTexArO15IyuU4d7/oQFL/EaD7mRe3p/0dFrPzn5ppVE7RpCB6HKgIVLAgCTIn8B1BnUg/Q0CFFcDhzSFGrfP42R4+y5RSxsJifV/WSBnZHS97Tx7y5K5H4HKYV94+aQjygUsx5M1T7H3xu+p1yMoQwfIyr5sBD/1tTKeUKKgss8IcJTMR6L+ZAg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796384599; c=relaxed/relaxed;
	bh=+dvOMN7/1x7H3mXptIwNA2qZe/3rfFD6HJcVgqdu23c=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=hmmHyNWrtxk5VUksn8NyJP8jflLDfhNyf9Zq1ue9Fc4USrYqDsX2ChcNnQRErWHrFAqaDaNXEkGBw6v8HBJUebL5KPcjjbpUOjVAuGBsrt8YlKryU1UrxRoDRw/V6QJzOThRViDhioCzWZra+qv9EZy0Ev8bpnpDN0ZgH/RTF3A8hEpDInMhbqPo4+2jZ96hkeOxvexbqyHyiNgwWFr/mluXyRQtEHTKk/7RMk4E6chwEbw59lexJtTObrUAheYWTAjenSpSCSV+84E/OfNe/i7qWnCooKpsfK0FfudnkOknBp4ADfk3fwYpts+88ZmijPIGnW+Q1R6HtvcvuC5Lvg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wunner.de; spf=pass (client-ip=83.223.95.204; helo=mailout1.hostsharing.net; envelope-from=lukas@wunner.de; receiver=lists.ozlabs.org) smtp.mailfrom=wunner.de
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wunner.de (client-ip=83.223.95.204; helo=mailout1.hostsharing.net; envelope-from=lukas@wunner.de; receiver=lists.ozlabs.org)
Received: from mailout1.hostsharing.net (mailout1.hostsharing.net [83.223.95.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgqPf2s6Bz2xmV
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 22:43:15 +1100 (AEDT)
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
	by mailout1.hostsharing.net (Postfix) with ESMTPS id D31953A4;
	Fri, 04 Dec 2026 12:43:10 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id BD45E60CF5CC; Fri,  4 Dec 2026 12:43:10 +0100 (CET)
Date: Fri, 4 Dec 2026 12:43:10 +0100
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
Message-ID: <axKnTqO7TXbMx43H@wunner.de>
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-2-dmatlack@google.com>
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
In-Reply-To: <20261106004218.604799-2-dmatlack@google.com>
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 06, 2026 at 12:42:02AM +0000, David Matlack wrote:
> Allocate the DPC capability's save buffer in pci_dpc_init() rather than
> in dpc_probe(), and report an allocation failure, which dpc_probe()
> ignored.

Good catch, could you amend dpc_probe() to handle the allocation failure?

> 
> dpc_probe() runs when the portdrv DPC service binds to a port, which is
> long after the device has been added, and does not happen at all if the
> service is not enabled. Until then pci_save_dpc_state() silently saves
> nothing, so a reset in that window loses the DPC Control register.

That shouldn't hurt.  I think the expectation is that until the
DPC port service driver binds, the DPC Extended Capability is in
power-on reset state and it's not managed by the kernel.  So the
kernel doesn't have to care about restoring it.

Moreover according to PCI Firmware Spec r3.3 table 4-6 bit 7,
the kernel is not supposed to modify the DPC Extended Capability
unless it has been granted control by platform firmware.
It seems this is violated by moving the allocation to pci_dpc_init().

Note that dpc_probe() is gated by the rules applied in
get_port_device_capability(), which checks whether DPC control
was granted by the platform.  pci_dpc_init() doesn't perform those
checks.

> Allocating during device setup makes buffer existence depend only on the
> capability being present, which is what the save and restore paths
> already assume. It also puts every capability save buffer in one phase
> of a device's life, which a later patch relies on.

pci_save_dpc_state() and pci_restore_dpc_state() become no-ops if
no saved_state has been allocated, which never happens if platform
firmware hasn't granted control.

So my impression is that this patch isn't needed, but a fixup to
handle the allocation failure in dpc_probe() is.

Thanks,

Lukas

