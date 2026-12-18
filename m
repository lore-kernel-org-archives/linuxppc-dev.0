Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 762D7606A331
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 11:28:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CSWcyRqb
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrQPc6H9gz3bqZ;
	Fri, 18 Dec 2026 22:28:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::634"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797553301;
	cv=none; b=MsBjzVP0+aKqaRi5AYqEjzz+OJDTaCRVwhbCERUCPivRWo7W9qXhYeGRiK0n0wCgYjzz80XlIljupWqJPX73+U6VvPUfdP1+6wZmJI+R4jebWc7BOrGMl3gS7VDUVJKIk1cnTNUfAs+r1T2MJpah/8KgkTTobd0MX4/V9RIoM52SHVnzP7K36TfLNdcGDj3i7wTkWD41hhm5WFGNH3HDt9nHDqhKuVGE0BPV8fJdOXT0dbnc0bU9I9RLJ6Yq0ShSEDxd3q4N3MM2vbzDPu86uFSjF/D3axrM2Rpfx6Mqk0d9JtIQveS4EDMT4LTkab9xjkCRZXMCwbihlyVWG2Q2AA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797553301; c=relaxed/relaxed;
	bh=8PbdYpqzFT12jmfkHAZRqmxhjFatPuikHsCUngkati4=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=aTg+si9KV4Ag8nfg3zu8o5Va+STI8YBoizn55OPqoRz41G0V5XmHXRZkESHvkExYlbwVoKxWwpfiqdhflVJgByRjJwROJCKJTkoPGFaqAzN4CQnwaHSEJxHWNtX51guOBxEKQKVSErZ0ePYpIDIdJGjFY/DNAFNIuEuNiExmc4kF/8oh5SuQUfgs8U/JxJIAYPM8nnKCh9QyHnRWo7uZGe8yNTfSbv/XAkxDOBiFygqev5Y4xjTqMLMkaNFvlfOfL7T1LwCUS3cAZupaYEAcRwfy/9LFETuDiGbrJYRUlqLDyqJDqpco+Aw3yCLLJyf6Xeik8ZbH70qfi06u6HL+Xg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CSWcyRqb; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::634; helo=mail-pl1-x634.google.com; envelope-from=vipinsh@google.com; receiver=lists.ozlabs.org) smtp.mailfrom=google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CSWcyRqb;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=google.com (client-ip=2607:f8b0:4864:20::634; helo=mail-pl1-x634.google.com; envelope-from=vipinsh@google.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x634.google.com (mail-pl1-x634.google.com [IPv6:2607:f8b0:4864:20::634])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jr7ch1Hfwz2yfN
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 11:21:39 +1100 (AEDT)
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f146d5607aso36235ad.0
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 16:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797553297; x=1798158097; darn=lists.ozlabs.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8PbdYpqzFT12jmfkHAZRqmxhjFatPuikHsCUngkati4=;
        b=CSWcyRqbxZXrx1x83RmAcXuKLgDE+yj0ZaoFOi64+cnqVk4DhDMIL095i9xAC/i3nB
         ODB90A/r/9g4kOrkk9SaEI4xt7UFVsCoysyKy8NjudDj9snt4HkUUG+Sycs8OiMSzBzP
         a1vv7rtAoYM6e7dNmiZXo9tMTX4TenH7FYroWk6Lp48NnLDQDlelspPu6t4Xl2tlvE6W
         jqTCrvjSbrEH65OXE2ehAeyFew4yCBfWTpHIQc7BB82g1WfaV3VGaBUtbmoE0egbhAS0
         F5rKwORTg6Ggj2tjfOCh1gPrSO7JmXkXe9JzNe9H3ufno7AiXRh38PkQgFfdVbCj2QC/
         ZCJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797553297; x=1798158097;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8PbdYpqzFT12jmfkHAZRqmxhjFatPuikHsCUngkati4=;
        b=LaPyK3QPtHC9BFJQ+bS8RZVhSpisKV5o0mqJ3p4ZZtGFqaDM30Kba7c3X542/UVrKw
         YHCiz/8GG9dB198X0/eDoLtQ60X+ySoj4NxfWML4J/W4ucgoRCCmdHVcAoVSK4B7g7ye
         IOxUI+j0Fu1Gy8KOqoeQfsBfozMZk9OXASSVadlY3SWFuKSAeEk8dKgv+lb7HJ1K7lhV
         aPBRNnF8KYP7CGmPw85+FJ+OcFhoPquseI92HCDkM5GnkenUphBZhoJRd9u8FNs02pQ9
         VRu332RnqFNRSo1vtsaoZu/VP7wkknZsATq8HQRkZPslfEjkb8KAb2eUg3RGNz0atEDl
         rL4A==
X-Forwarded-Encrypted: i=1; AL+hErHt/7c2dskvaJJmg+1G1RYJ5JVPfpwrNhsvybAMCkDNh6gZzqA+w/rkWr2xw0Z7oMJ6smGSdcclFQ77JAQ=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHV+enpfljihGC4HPh/OjDtRsOVA2dd+hHJESwQGFphoXHJl3eC
	U3BwI3w0wQjlu81d0QAvybxq77JQKoSFhA04NC4O0B+BJ8AgOyhvGtZl77vw2dWkBQ==
X-Gm-Gg: AZFdTZcL5xCpv3P+ljL9KZyhBBGr6sih535X59fuozmBJdZ8FVgq8lGW5y+hyoUpOUy
	iPYHn/yG6ZOhiP5AoH6fIq9o5haHWGTGcZaO3HzqFyd+bRnOFPqv7xB8glu9WrW/N5LCcwwE/bt
	CeNCXLwXfKWGBGZirG0g/GUAeVdD9Cq9MuZR7SLZXmZmDbGf7ZLOOpbRdrkmQMR7s61tUA6EaMf
	rwnLCMpxNi4vemcZTiIu31AvJ280sldIqUhFZujjy7ija2vid50DKqUi3/XUhUBOI38j1dOlOXR
	J9ba4EA3PCMFwfQQL1XdeMidYSAtMoW8/r7q+x6nxJY6TlBeq2uOXo8uPcIOg6BU36gJPV0L1AC
	BUuLKr9eFAKW0HakOnRzq/ZibmJ8LpYU/PDrloe9Xe0I4D5hUkPYYfieUycn+qiBwbTMgNVprn/
	cVJ4e4Qpbk3VEh9w/oiY4esK9EcJy1KDtDM1qTzKpw6nTiSU0ODkliCzP442fTOuVTZIUBaaYvA
	IS/n3kcehiP9sW4LeB4s7jdgIZZjSosCqXxl8aQZbsMNNcwug3oQKBXvetEsnu4eCjlFeKEybqZ
	m8tt2pPxLQpbV59IkpnRI498ohXJxuE3u2pTEUgmaYAkGFIAgGb+iZ/zMp6X0EzWxrzkc15rj03
	DWNsYpBxnG338
X-Received: by 2002:a17:903:38c5:b0:2f1:b890:506e with SMTP id d9443c01a7336-2f56cffab20mr249065ad.21.1797553296242;
        Thu, 17 Dec 2026 16:21:36 -0800 (PST)
Received: from google.com (176.13.105.34.bc.googleusercontent.com. [34.105.13.176])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9893b2baasm853756a91.1.2026.12.17.16.21.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:21:35 -0800 (PST)
Date: Thu, 17 Dec 2026 16:21:30 -0800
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
Subject: Re: [PATCH v3 01/20] scsi: stex: Don't use
 pci_dev.saved_config_space as a scratch buffer
Message-ID: <20261218001952.GA3725165.vipinsh@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-2-dmatlack@google.com>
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
In-Reply-To: <20261215215406.985352-2-dmatlack@google.com>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 09:53:47PM +0000, David Matlack wrote:
> Save the configuration space header in a local buffer around the
> secondary bus reset in stex_hard_reset(), instead of in
> pci_dev.saved_config_space.
> 
> saved_config_space holds the header that the PCI core saved with
> pci_save_state() and restores with pci_restore_state().
> stex_hard_reset() only needs somewhere to keep the header while the bus
> is reset, but borrowing saved_config_space overwrites the PCI core's
> saved copy and ties the driver to a field that the PCI core is about to
> replace.
> 
> The device sees the same configuration accesses as before.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> ---
>  drivers/scsi/stex.c | 11 +++++------
>  1 file changed, 5 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/scsi/stex.c b/drivers/scsi/stex.c
> index d4899816f7dc..7f14eeab6d18 100644
> --- a/drivers/scsi/stex.c
> +++ b/drivers/scsi/stex.c
> @@ -1306,14 +1306,14 @@ static int stex_abort(struct scsi_cmnd *cmd)
>  
>  static void stex_hard_reset(struct st_hba *hba)
>  {
> +	u32 config[PCI_STD_HEADER_SIZEOF / sizeof(u32)];
>  	struct pci_bus *bus;
>  	int i;
>  	u16 pci_cmd;
>  	u8 pci_bctl;
>  
> -	for (i = 0; i < 16; i++)
> -		pci_read_config_dword(hba->pdev, i * 4,
> -			&hba->pdev->saved_config_space[i]);
> +	for (i = 0; i < ARRAY_SIZE(config); i++)
> +		pci_read_config_dword(hba->pdev, i * 4, &config[i]);
>  
>  	/* Reset secondary bus. Our controller(MU/ATU) is the only device on
>  	   secondary bus. Consult Intel 80331/3 developer's manual for detail */
> @@ -1338,9 +1338,8 @@ static void stex_hard_reset(struct st_hba *hba)
>  	}
>  
>  	ssleep(5);
> -	for (i = 0; i < 16; i++)
> -		pci_write_config_dword(hba->pdev, i * 4,
> -			hba->pdev->saved_config_space[i]);
> +	for (i = 0; i < ARRAY_SIZE(config); i++)
> +		pci_write_config_dword(hba->pdev, i * 4, config[i]);
>  }
>  
>  static int stex_yos_reset(struct st_hba *hba)

Reviewed-by: Vipin Sharma <vipinsh@google.com>


