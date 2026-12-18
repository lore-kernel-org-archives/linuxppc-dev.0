Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34AF3606A32E
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 23:57:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SRmWFrot
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrl1w32rvz3bQm;
	Sat, 19 Dec 2026 10:57:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::62a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797638228;
	cv=none; b=TxnAiH/Lg92vQNZIBHsXlihK2xZkFGlNKuI1mIgGDnxKfVB+C3NiNHE3Kt7G4pajasl+8UH6nnvJU+VeTO5tMAOb0159ptuflXgdV3klxUN1SgbtgXJz36HaMq3kBBaVc7pzvNYDwInCugog/oPrMy5xGJ5aOXlVmVGGuOhD4hGPZbTDpkgHZH9e7JfIvMrs2NW97KnQtv8rcLNtMpRaoAXrx8fdiE+EUGX5k2DaEUZtR25ARwaL8LkLEy42uhpX4T+FakZXO3Pi/SSpzLIC0GVG1C8Qu6xHhbvk6Urx4xyvoR3Oijp2pOLHncGboemQwrcJhNotuoxDf4EiU8kQFA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797638228; c=relaxed/relaxed;
	bh=xpu+A406ej5M6vvyjX6prlfKK5uMkHSI9q6VpRRmA18=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=f9A6N1GF91T8BQ7d7zZkUX8uMm0OPyQ0Kzq7oR7JsrHe8vLCqwrmbqR160jRtT9Eivx5hdKMoUHRS9mEgXNC87kDGh2+Rah4Z9H9IEMM75Vd2S+7SJtIc/bC2Y8kRPUB+xRlc3kz3QtK89iWmBFqszKD6gSKNVucPQGO37ov9PYs48oNdSJlV9KBUMBolPp/7ee+LWhHERhs56rwcc/5w5bPEntii4izRXQHxPUH3APgeXp2e46NGrRHcdIseOPZohYg1RtP28diRL7o+P2gMzqcHBOjNRmjKGHscBSpVBWvutOVRrGZcFUy0zsjRyqnL4Crehyy8qXJXKvWTBur4w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SRmWFrot; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::62a; helo=mail-pl1-x62a.google.com; envelope-from=vipinsh@google.com; receiver=lists.ozlabs.org) smtp.mailfrom=google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SRmWFrot;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=google.com (client-ip=2607:f8b0:4864:20::62a; helo=mail-pl1-x62a.google.com; envelope-from=vipinsh@google.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x62a.google.com (mail-pl1-x62a.google.com [IPv6:2607:f8b0:4864:20::62a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrl1v0q58z3bNw
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 10:57:06 +1100 (AEDT)
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so18955ad.1
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 15:57:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797638224; x=1798243024; darn=lists.ozlabs.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xpu+A406ej5M6vvyjX6prlfKK5uMkHSI9q6VpRRmA18=;
        b=SRmWFrot4tLwCQscmDIFzh44LC30oJjQ60u5w22GRBQIcPeP6HtUDjUth+S64mkR9L
         RBWCOHNB8zZ2yL3d0OjpdL54Mj25uBQ9peqU35DDiu64i4xLpwtvIugZ6E45gwo2yiHx
         PZaqMYVndO+KShBQM1ypXmdHWuPSkWlSc02XLW+6+/FREw1KJK/IX3ippr/CLUoIXYTo
         F641HMgQLTYNVtmYhidE7EFh+O/DybpT7LSYzsbsF33ljR2TqtHjmPCJnpyCBsVn4Fkr
         +EJp1GDjkpca2XyJjc/dYUB4J/oolclg39lL0mP47l3m4sCa4gOYJR5d8aoSzzFzD2SR
         V2zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638224; x=1798243024;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xpu+A406ej5M6vvyjX6prlfKK5uMkHSI9q6VpRRmA18=;
        b=PPoB/yhNc1LlrURzCmdPeztfn7eRkT1uRSVKEq0lifCNyoGQpX7rWmthYK61E5CxTC
         yy11vFipLrOeewqY+xG6U7GOFLWmD9bt8F/ENlQJdhqFCUunawQ7azfaK/W2unceyYJN
         Cy1j4cRcc+ZFCgVz8eqdeknXtu8QOdnr/KAwjs1UwX3OIuAO3zeRpsu/ZKJRpYfqYMkZ
         VNCc6WBtwX/GFWZLEg84f3Af6ER1MsWZ2KIIaYqUZQN/by3Ml8x4fq9e/njenMIlkSHK
         t5W0C5Wu8A1R31mBMofTKHnYN1HHp5K99E+DaodpOKpGgSrjHpCi5hRylA+WvI3WFvFF
         RP6Q==
X-Forwarded-Encrypted: i=1; AL+hErFs4nuqvDLa8tOT9wfmvPzcxekharnuJ7q5wP+BBZpfuonEj+3Cm05nfrGnVE5uH7QWHdI01uzRKA8lhjU=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHusrYvt/50u3chqqMufW/o+w8FFUIS2tRSohqRNFtrmX1R/YHH
	MgysB26Rpj8JN4vTbrgxwm0krS+JNewKfzUrTzPUg89V5mOXtBz9TlJzY5gM7Y0qyw==
X-Gm-Gg: AZFdTZfQ4nM/fMhIoB2vKzj4TDCExobFE5ZonuATHNq/LY2oPKV8yf8xHUgaEeJOrqT
	HUsZR9BXXlYAByOmVSIlSYKj5Z0v0Lczx4KwTTyyGipJ5N+lEoNyvPVYLhPfuDpm6grfhZUTZ8Y
	QhHKwI52BDw5n0KjopJTgxWgqMDDJh1xcGOkDjOrdh8cExRYj6FP/9a0sGVtRH7J8jZEe1WvIHV
	ZdDdbKrSkS2ONsE8yU65ZjYkb/L9VhF1NFqb1XPhUabrOXeVw8vsBKhjkQ5EtcHLgn584Ch8hd8
	WT8kictMBxwoyJGykasdyWYPw0O0MEln9dxz024mALlGR38mEsoyMDxUwAK40aWb50vS8hZ+oLz
	OBOCu2rYOEi9zsptMsuhsVXHklA6DxSod1uIF5r0Snp8+sVN55G0dhdozOd/KH1CscrQNFhBmat
	4vC3qURdyQAV5tMUskBmnhcahWOKJrZe4r2S9andV9AoCqTVyzo6fpLk7SKaurnkotNIxq+YNlY
	yOUvM6Rh0NBulkBrN1wP+RTzDtKzMwfl89rzzYk3+kDCt+/mC1SCMNbkRBXSg3vRzd70SR+15Vm
	tG18OUYQAnhY/AIwWcd/ZgcdfGpfqmrbkMLX8OQxx3BUVd44GfOwF17zkc1od9lngyFup4KiASf
	Ps8EEZ6OX/aZpGvHgZcKZPpFBZPV8aabf
X-Received: by 2002:a17:903:1a2c:b0:2dd:8958:f8d5 with SMTP id d9443c01a7336-2f581c84eadmr1105065ad.6.1797638223152;
        Fri, 18 Dec 2026 15:57:03 -0800 (PST)
Received: from google.com (60.89.247.35.bc.googleusercontent.com. [35.247.89.60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm321506a91.6.2026.12.18.15.57.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:57:02 -0800 (PST)
Date: Fri, 18 Dec 2026 15:56:57 -0800
From: Vipin Sharma <vipinsh@google.com>
To: David Matlack <dmatlack@google.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, linux-scsi@vger.kernel.org, 
	liveupdate@lists.linux.dev, Alexander Graf <graf@amazon.com>, 
	Alex Deucher <alexander.deucher@amd.com>, Alex Williamson <alex@shazbot.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, 
	David Airlie <airlied@gmail.com>, "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jonathan Corbet <corbet@lwn.net>, 
	Josh Hilke <jrhilke@google.com>, Kenneth Feng <kenneth.feng@amd.com>, 
	Lukas Wunner <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Oliver O'Halloran <oohall@gmail.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pasha Tatashin <tatashin@kernel.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <skhan@linuxfoundation.org>, 
	Simona Vetter <simona@ffwll.ch>, Sourabh Jain <sourabhjain@linux.ibm.com>
Subject: Re: [PATCH v3 02/20] PCI: Add accessors for the saved configuration
 space header
Message-ID: <20261218235326.GA2113214.vipinsh@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-3-dmatlack@google.com>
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
In-Reply-To: <20261215215406.985352-3-dmatlack@google.com>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 09:53:48PM +0000, David Matlack wrote:
> Add pci_saved_config_get_dword() and pci_saved_config_set_dword() to read
> and change the configuration space header that pci_save_state() saved,
> and use pci_saved_config_set_dword() in pci_std_update_resource() instead
> of writing pci_dev.saved_config_space[] directly.
> 
> The PCI core is about to change how it stores a device's saved
> configuration space, so code outside the PCI core must stop accessing
> saved_config_space[] directly. Export pci_saved_config_get_dword() for
> amdgpu, which writes the saved header back by hand after a reset.
> pci_saved_config_set_dword() is only needed inside the PCI core.
> 
> For now, both accept only DWORD-aligned offsets within the header and
> are backed by saved_config_space[].
> 
> No functional change intended.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> ---
>  drivers/pci/Makefile       |  3 +-
>  drivers/pci/pci.h          |  2 ++
>  drivers/pci/saved-config.c | 56 ++++++++++++++++++++++++++++++++++++++
>  drivers/pci/setup-res.c    |  4 +--
>  include/linux/pci.h        |  1 +
>  5 files changed, 63 insertions(+), 3 deletions(-)
>  create mode 100644 drivers/pci/saved-config.c
> 
> diff --git a/drivers/pci/Makefile b/drivers/pci/Makefile
> index e8d003cb6757..55a32db2566f 100644
> --- a/drivers/pci/Makefile
> +++ b/drivers/pci/Makefile
> @@ -5,7 +5,8 @@
>  obj-$(CONFIG_PCI)		+= access.o bus.o probe.o host-bridge.o \
>  				   remove.o pci.o pci-driver.o search.o \
>  				   rebar.o rom.o setup-res.o irq.o vpd.o \
> -				   setup-bus.o vc.o mmap.o devres.o
> +				   setup-bus.o vc.o mmap.o devres.o \
> +				   saved-config.o
>  
>  obj-$(CONFIG_PCI)		+= msi/
>  obj-$(CONFIG_PCI)		+= pcie/
> diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
> index 8fc4b18738bf..f703a00a3e41 100644
> --- a/drivers/pci/pci.h
> +++ b/drivers/pci/pci.h
> @@ -267,6 +267,8 @@ struct pci_cap_saved_state *pci_find_saved_cap(struct pci_dev *dev, char cap);
>  struct pci_cap_saved_state *pci_find_saved_ext_cap(struct pci_dev *dev,
>  						   u16 cap);
>  
> +void pci_saved_config_set_dword(struct pci_dev *dev, unsigned int off, u32 val);
> +
>  #define PCI_PM_D2_DELAY         200	/* usec; see PCIe r4.0, sec 5.9.1 */
>  #define PCI_PM_D3HOT_WAIT       10	/* msec */
>  #define PCI_PM_D3COLD_WAIT      100	/* msec */
> diff --git a/drivers/pci/saved-config.c b/drivers/pci/saved-config.c
> new file mode 100644
> index 000000000000..8c0addc496c4
> --- /dev/null
> +++ b/drivers/pci/saved-config.c
> @@ -0,0 +1,56 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Saved configuration space.
> + *
> + * pci_save_state() saves a device's configuration space header, and
> + * pci_restore_state() writes it back. Code that needs to read or change the
> + * saved values in between uses the accessors below, so that it does not
> + * depend on how the PCI core stores them.
> + */
> +
> +#include <linux/pci.h>
> +
> +#include "pci.h"
> +
> +static bool pci_saved_config_valid_off(unsigned int off)
> +{
> +	return !WARN_ON_ONCE(off >= PCI_STD_HEADER_SIZEOF ||
> +			     !IS_ALIGNED(off, sizeof(u32)));
> +}
> +

Nit: the triple negation 

 if (!pci_saved_config_valid_off()) -> !WARN_ON_ONCE(...|| !IS_ALIGNED(...)))

is a bit hard to read. Also, hiding WARN_ON_ONCE() inside the helper
shares a single once-latch between get and set.

Making pci_saved_config_valid_off() a positive check 

  (off < PCI_STD_HEADER_SIZEOF && IS_ALIGNED(off, sizeof(u32)))

and calling WARN_ON_ONCE(!pci_saved_config_valid_off(off)) at the two
call sites would be easier to follow.

Also +1 on Sashiko's note to include <linux/export.h> for
EXPORT_SYMBOL_GPL().

Reviewed-by: Vipin Sharma <vipinsh@google.com>

