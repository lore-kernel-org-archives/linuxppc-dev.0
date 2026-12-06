Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80A7C606A324
	for <linuxppc-dev@archiver.kernel.org>; Sun,  6 Dec 2026 23:41:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OT+bV0Rs
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjMFP5F2kz2y7r;
	Mon, 07 Dec 2026 10:41:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796600489;
	cv=none; b=eL+QdN/WL3twAT9wz/g/dikyuZCreyWigGvf0d65B9uy+eyHSPhrgutbhMu4b0VjSEpsqGsWLodZgrayVTDbnf2pIx2/3efu8+7HdpIPSkeNvXAeCkjoivEfdwmizFCk4bVbABwh7kImGHBKxFd98w/GUmXF8uzgnXPXIhNUuql4JXL/Exl72S/e9fbVAB+z/cXaXbA9R05VAY4LhUp9fV1BtrSD9vZaALwGQxMsq+la2UJKRSSU0JiG3+JOeiWSfOvtMI1QbE8MO05P+1fWWBrHAyzVQCscLNJNclkyDcPb0AyUr5TUEdA18rxn+EVGZWXo8LYSM7C2v5ZQcPFN5g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796600489; c=relaxed/relaxed;
	bh=0Ku9ESS+3ZPwL9JTLtVr4ISYd1AQW6PrGeeLr4mJS+o=;
	h=Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To; b=hi2pXA7rzf7ilKpULdNiQOoYTxT1MXWBjtTg61jZ3vgyID2g1W3fBrupTJjBhRmTYivoXxIj/2QyhrtpGbdm1EVFj+te0pD+HpiYyHElYMRKcZte+oewwjwiYXRGDkX4wnxQWjz4FyzXKuGoC7EMue+W5HD56nD9o1Y6qwCU2SIL4lNrdWRlWGo8rYam20dXoz+FXhtSqw8jcMPibJBmANarcbcg3/7hPTkIPgCARmhD7hM15kb3GFF0WaYYPQE+8azMbcb+3JLOnOLPZ/bSpWZvAdvef4yZXG64JL2JnIzDBQxXrWOdjSQJAdGoTU8LONOtSqrY6e3ZXUco8+dQHw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OT+bV0Rs; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=helgaas@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OT+bV0Rs;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=helgaas@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjMFN4vl4z2xNC
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 10:41:28 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2DE2342A56;
	Sun,  6 Dec 2026 23:41:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1BB41F0092B;
	Sun,  6 Dec 2026 23:41:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796600486;
	bh=0Ku9ESS+3ZPwL9JTLtVr4ISYd1AQW6PrGeeLr4mJS+o=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=OT+bV0RsZ9fz6w2y9PDRY/CHfvf3Z8iZWEVVeinGjsPrYMv3YDSG59Ld3pHtQXS9t
	 xk6+JTuOULLwoZSWUlxNSf4mIY6vqXNbaa+hh9Lk4NtJQQmqzSA2G4MvyCFifFqgaC
	 Io9xDfrDOUNLBCT4h0VG8dVv3zxTIRok47r8ncJSmPhLa1dx1HiwrZEJAKpqQudhK3
	 R9xqjo6+gMgT2ZZvpbwSbdZDfYYvwIXPQDVOhBYsOoynLlVyGJ0FaJs82XNoWyWvVG
	 e+JYTk3x24n5iAqGZa/sjk5gJ8EsGsaAyvNdL4R6B2LYZTI7nQgXN+pU0MrIkQ6r1P
	 FBSyv7ayc9M2Q==
Date: Sun, 6 Dec 2026 17:41:24 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Ahmed Tiba <ahmed.tiba@arm.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Tony Luck <tony.luck@intel.com>, Borislav Petkov <bp@alien8.de>,
	Hanjun Guo <guohanjun@huawei.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Shuai Xue <xueshuai@linux.alibaba.com>, Len Brown <lenb@kernel.org>,
	Saket Dumbre <saket.dumbre@intel.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dan Williams <djbw@kernel.org>, Ira Weiny <iweiny@kernel.org>,
	Li Ming <ming.li@zohomail.com>,
	Mahesh J Salgaonkar <mahesh@linux.ibm.com>,
	Oliver O'Halloran <oohall@gmail.com>,
	Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux-kernel@vger.kernel.org, linux-acpi@vger.kernel.org,
	acpica-devel@lists.linux.dev, linux-cxl@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org, linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org, linux-edac@vger.kernel.org,
	linux-doc@vger.kernel.org, pawel.chmielewski@intel.com,
	rdunlap@infradead.org, justin.he@arm.com, David.Hu2@arm.com,
	Michael.Zhao2@arm.com, icheng@nvidia.com, Dmitry.Lamerov@arm.com,
	maciej.wieczor-retman@intel.com, sourabhjain@linux.ibm.com
Subject: Re: [PATCH v8 22/22] RAS: add firmware-first CPER provider
Message-ID: <20261206234124.GA1292060@bhelgaas>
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
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-22-157aac88560b@arm.com>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 01:40:27PM +0000, Ahmed Tiba wrote:
> Add a firmware-first CPER provider that reuses the shared
> GHES helpers, wire it into the RAS Kconfig/Makefile and
> document it in the admin guide.
> 
> Update MAINTAINERS now that the driver exists.
> 
> Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
> ---
>  Documentation/admin-guide/RAS/main.rst |  15 ++
>  MAINTAINERS                            |   1 +
>  drivers/Makefile                       |   1 +
>  drivers/acpi/Kconfig                   |   5 +
>  drivers/acpi/acpi_extlog.c             |   7 +-
>  drivers/acpi/apei/Kconfig              |   1 +
>  drivers/acpi/apei/Makefile             |   1 -
>  drivers/acpi/apei/ghes.c               |   9 +-
>  drivers/acpi/apei/ghes_cper.c          |  46 +++--
>  drivers/pci/pcie/aer.c                 |   4 +-
>  drivers/ras/Kconfig                    |  13 ++
>  drivers/ras/Makefile                   |   1 +
>  drivers/ras/cper-esource.c             | 356 +++++++++++++++++++++++++++++++++
>  include/acpi/ghes_cper.h               |  23 ++-
>  include/cxl/event.h                    |   2 +-
>  15 files changed, 456 insertions(+), 29 deletions(-)
> 
> diff --git a/Documentation/admin-guide/RAS/main.rst b/Documentation/admin-guide/RAS/main.rst
> index c1040e5a5b35..b75c27f1e3c1 100644
> --- a/Documentation/admin-guide/RAS/main.rst
> +++ b/Documentation/admin-guide/RAS/main.rst
> @@ -205,6 +205,21 @@ Architecture (MCA)\ [#f3]_.
>  .. [#f3] For more details about the Machine Check Architecture (MCA),
>    please read Documentation/arch/x86/x86_64/machinecheck.rst at the Kernel tree.
>  
> +Firmware-first CPER providers
> +-----------------------------
> +
> +Some systems expose Common Platform Error Record (CPER) data through
> +platform firmware, with the error source described in DeviceTree.
> +Enable ``CONFIG_RAS_CPER_ESOURCE`` to support those providers. The
> +current in-tree binding is
> +``Documentation/devicetree/bindings/firmware/arm,ras-cper.yaml``.
> +
> +The DeviceTree node describes the firmware-owned status buffer and ack
> +buffer used to exchange CPER data with the OS. The driver reuses the
> +shared GHES CPER handling helpers, so parsing, logging, notifier
> +delivery, and memory failure handling follow the same paths as ACPI
> +GHES whether the error source is described by ACPI or DeviceTree.

I think "CPER" is defined by UEFI, and "GHES" is an ACPI thing; maybe
there should be some pointers so readers can learn about them?

"Firmware-first" is also an ACPI concept and I don't know how it
applies in a DeviceTree platform.  Maybe some sketch of how this works
would be useful?

> +++ b/drivers/acpi/acpi_extlog.c
> @@ -235,9 +235,10 @@ static int extlog_print(struct notifier_block *nb, unsigned long val,
>  			struct cxl_cper_sec_prot_err *prot_err =
>  				acpi_hest_get_payload(gdata);
>  
> -			cxl_cper_post_prot_err(prot_err,
> -					       gdata->error_severity,
> -					       gdata->error_data_length);
> +			if (IS_ENABLED(CONFIG_ACPI_APEI_PCIEAER))
> +				cxl_cper_post_prot_err(prot_err,
> +						       gdata->error_severity,
> +						       gdata->error_data_length);

This change doesn't look obviously related to a DeviceTree CPER
provider.  Maybe this and similar changes could be separate
preliminary patches to make things easier to review?

