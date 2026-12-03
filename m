Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C25A5606A332
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 16:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZiLbNbN9
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgK8d2TClz2xLF;
	Fri, 04 Dec 2026 03:00:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796313617;
	cv=none; b=QjZzypmrCJfxhJZz5FNizTBst5zRJMMmbcd0V2G2SG2AzbWDCENXgIBPyEwKU2YW/mK6ubp0aHTrUvspkDmbRSNSmjhPd/IYQ16WnG8B+MRrwgNiHEkZQvIg6e2iOtD/UBjyFSM2M5aI+43IyuJslCAhGGqnDpLZW4zQjs+TWeZTuVnUKuimODTxBFliU9+kL7Tc9XZO6mD52jcmpTjS+OKhqyD9JljJ635VGU+yvcsxLNZXH34xBCJjngcCQBgXfuRNZ6/HBkiLk8C1KwUL8253Mvadt2v7NtgHjL7/k1dNLyldJeZnO3BMdHsHgyiwCsP1sEY5CSJMozvcIC+0KQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796313617; c=relaxed/relaxed;
	bh=LEZ4Gk6+MTMVkPlk0atZ9ZFFcSGG57HqUuwzGdwYTLM=;
	h=Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To; b=BRU34kS4KbyUw1g7y9KSdlbUS4cu2arXZ3myV/7F6FOHkWqnR4XbJPkPOAd/zT6nLDj0P+aWnaeQTeI4JdtWnMeNMwZyUJg123fBVtSekik1KSEqk444YnFXMKv+Xy2X/C1pDShMkvRIlXSFcM/hkh7qDCzPzbRN/U26zvspT6GyxQTDIRdIhPFQkMOm5aWF7qwxwG1t/BxMwKIAcKaM5SGcfJo58MhUzXxMV8KTdK+0BgLGFDlisoSrY4RFH2gWVbtlSlXRBQge9T95KTrjrIi1qizONHjb3I47CQfgcLTKXH8GHpgdwZvDm07549uB21XskHRAENmy8ZPOKFLwOQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZiLbNbN9; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=helgaas@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZiLbNbN9;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=helgaas@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgK8b29ctz2xL4
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 03:00:15 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0540A61173;
	Thu,  3 Dec 2026 16:00:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 488841F00898;
	Thu,  3 Dec 2026 16:00:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796313611;
	bh=LEZ4Gk6+MTMVkPlk0atZ9ZFFcSGG57HqUuwzGdwYTLM=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=ZiLbNbN9CeRZwYoo5PRPwVvLN62rvcNMGxbs7QBXcCwXIEnWlfU8S6pFpGdW3TNTH
	 7maYzs8F2ijNOVonMfb9HfqyCjV4X/VMRH9+LZkOud2361Mc1J4uZlsaxiGFojAApQ
	 zW6NDHKRajQN4MOxYLHLfku3n0ThnfDjX45FR/BezeICiiuSwOx8M29mbiYcKHCRQ0
	 8L8eAPlbxsDhBE7gQn+F1MLz4/W6/0kUwfULzs1On6uCP6j4EcgZdpXgR+edyNvixQ
	 neqLbWi8Qp0h5wwAo5Z5QYBl39C54v1v836eAtF6zWpj9Mb5qXuMwXllTBbkZgInVh
	 /j8meYMO9KhRw==
Date: Thu, 3 Dec 2026 10:00:10 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: Damien Le Moal <dlemoal@kernel.org>, Niklas Cassel <cassel@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Philipp Stanner <phasta@kernel.org>, linux-ide@vger.kernel.org,
	linux-kernel@vger.kernel.org, Weidong Wang <weidongw@illinois.edu>,
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
	Vaibhav Gupta <vaibhavgupta40@gmail.com>
Subject: Re: [PATCH] ata: pata_macio: Do not disable the PCI device on suspend
Message-ID: <20261203160010.GA809615@bhelgaas>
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
In-Reply-To: <20261201-s2p-d104-v1-1-df4a9ef2b79d@mbzuai.ac.ae>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

[+cc Vaibhav]

On Tue, Dec 01, 2026 at 11:17:11PM +0400, Arina Kharlamova wrote:
> pata_macio_suspend() disables the PCI device with pci_disable_device(),
> and pata_macio_reset_hw() enables it again on resume with
> pcim_enable_device(). Since commit f748a07a0b64 ("PCI: Remove legacy
> pcim_release()") every pcim_enable_device() call adds a
> pcim_disable_device() devres action, so each suspend and resume leaves
> one more action behind. On unbind they all run, and every one after
> the first warns about disabling an already disabled device.
> 
> The device is enabled with pcim_enable_device() in probe and stays
> managed until unbind, so the driver should not disable and enable it by
> hand. On suspend, clear only the bus master bit, which is all that
> pci_disable_device() did on this hardware, and set it again on resume
> without enabling the device.
> 
> Fixes: f748a07a0b64 ("PCI: Remove legacy pcim_release()")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---
> I found this while checking the other drivers that call
> pcim_enable_device() again on resume, after the discussion of the t7xx
> fix:
> https://lore.kernel.org/all/20261201-s2p-d64-v1-1-c9147b2eedb0@mbzuai.ac.ae/
> 
> Weidong Wang's patch for ata_pci_device_do_resume() fixes the same
> problem in libata core by switching resume to pci_enable_device():
> https://lore.kernel.org/all/20261128-kbug-l080-v1-1-90f7309990ea@illinois.edu/
> Philipp replied there that a driver should either use only pcim_ and
> never undo it, or use only the pci_ functions. This patch takes the
> first way, so the device is no longer disabled on suspend.
> 
> With the help of an AI coding assistant (Claude); I reviewed the
> analysis and the fix. Not triggered at runtime. Compile-tested only
> (powerpc pmac32_defconfig), not tested on hardware.
> ---
>  drivers/ata/pata_macio.c | 12 ++----------
>  1 file changed, 2 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/ata/pata_macio.c b/drivers/ata/pata_macio.c
> index a11a1eae2ae8..ba946a4116c3 100644
> --- a/drivers/ata/pata_macio.c
> +++ b/drivers/ata/pata_macio.c
> @@ -788,16 +788,8 @@ static void pata_macio_reset_hw(struct pata_macio_priv *priv, int resume)
>  
>  	/* If resuming a PCI device, restore the config space here */
>  	if (priv->pdev && resume) {
> -		int rc;
> -
>  		pci_restore_state(priv->pdev);
> -		rc = pcim_enable_device(priv->pdev);
> -		if (rc)
> -			dev_err(&priv->pdev->dev,
> -				"Failed to enable device after resume (%d)\n",
> -				rc);
> -		else
> -			pci_set_master(priv->pdev);
> +		pci_set_master(priv->pdev);
>  	}
>  
>  	/* On Kauai, initialize the FCR. We don't perform a reset, doesn't really
> @@ -898,7 +890,7 @@ static int pata_macio_do_suspend(struct pata_macio_priv *priv, pm_message_t mesg
>  	 */
>  	if (priv->pdev) {
>  		pci_save_state(priv->pdev);
> -		pci_disable_device(priv->pdev);
> +		pci_clear_master(priv->pdev);
>  	}
>  
>  	/* Disable the bus on older machines and the cell on kauai */

This driver uses legacy PCI power management, i.e.,
pci_driver.suspend() and .resume().  If converted to generic power
management (pci_driver.driver.pm hooks), it probably wouldn't need any
of the pci_save_state() and related gunk because the PCI core would
take care of it.

For example:

  d5376026f926 ("gpio: bt8xx: use generic power management")
  892bb0740b02 ("firewire: ohci: use generic power management")
  0aeddbd0cb07 ("via-agp: convert to generic power management")

Bjorn

